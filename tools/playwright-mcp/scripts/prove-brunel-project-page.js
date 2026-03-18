#!/usr/bin/env node

const fs = require('fs');
const path = require('path');
const { spawn } = require('child_process');

const AI_SYSTEM_ROOT =
  process.env.AI_SYSTEM_ROOT || path.resolve(__dirname, '..', '..', '..');
const BRUNEL_BROWSER_URL =
  process.env.PLAYWRIGHT_MCP_CDP_ENDPOINT ||
  process.env.BRUNEL_BROWSER_URL ||
  null;
const BRUNEL_DIR = process.env.BRUNEL_APP_DIR || null;
const proofOutputDir =
  process.env.PLAYWRIGHT_MCP_PROOF_OUTPUT_DIR ||
  path.join(AI_SYSTEM_ROOT, 'output', 'playwright-mcp', 'proof-brunel-project-page');
const screenshotFileName = 'brunel-project-page.png';
const screenshotPath = path.join(proofOutputDir, screenshotFileName);
const devtoolsLauncher = path.join(
  AI_SYSTEM_ROOT,
  'tools',
  'chrome-devtools-electron-mcp',
  'scripts',
  'start-brunel-devtools.sh',
);
const playwrightLauncher = path.join(
  AI_SYSTEM_ROOT,
  'tools',
  'playwright-mcp',
  'scripts',
  'start-mcp-server.sh',
);
const verbose = process.env.PLAYWRIGHT_MCP_VERBOSE === '1';

function delay(ms) {
  return new Promise(resolve => setTimeout(resolve, ms));
}

async function waitFor(checkFn, { timeoutMs, intervalMs, label }) {
  const deadline = Date.now() + timeoutMs;
  let lastError;

  while (Date.now() < deadline) {
    try {
      const result = await checkFn();
      if (result) {
        return result;
      }
    } catch (error) {
      lastError = error;
    }
    await delay(intervalMs);
  }

  const suffix = lastError ? ` Last error: ${lastError.message}` : '';
  throw new Error(`Timed out waiting for ${label}.${suffix}`);
}

async function fetchJson(url) {
  const response = await fetch(url);
  if (!response.ok) {
    throw new Error(`${url} returned ${response.status}`);
  }
  return await response.json();
}

function bufferChildOutput(stream, sink, chunks) {
  if (!stream) {
    return;
  }
  stream.on('data', chunk => {
    const text = chunk.toString('utf8');
    chunks.push(text);
    if (verbose) {
      sink.write(text);
    }
  });
}

async function stopChild(child, signal = 'SIGINT') {
  if (!child || child.exitCode !== null || child.killed) {
    return;
  }

  child.kill(signal);
  const exited = await new Promise(resolve => {
    const timer = setTimeout(() => resolve(false), 5_000);
    child.once('exit', () => {
      clearTimeout(timer);
      resolve(true);
    });
  });

  if (!exited && child.exitCode === null) {
    child.kill('SIGKILL');
  }
}

function createJsonRpcClient(child) {
  let nextId = 1;
  const pending = new Map();
  let buffer = '';

  child.stdout.on('data', chunk => {
    buffer += chunk.toString('utf8');
    let newlineIndex;
    while ((newlineIndex = buffer.indexOf('\n')) !== -1) {
      const line = buffer.slice(0, newlineIndex).trim();
      buffer = buffer.slice(newlineIndex + 1);
      if (!line) {
        continue;
      }

      const message = JSON.parse(line);
      if (message.id && pending.has(message.id)) {
        const { resolve, reject } = pending.get(message.id);
        pending.delete(message.id);
        if (message.error) {
          reject(new Error(JSON.stringify(message.error)));
        } else {
          resolve(message.result);
        }
      }
    }
  });

  child.on('exit', code => {
    for (const { reject } of pending.values()) {
      reject(new Error(`Playwright MCP exited with code ${code}`));
    }
    pending.clear();
  });

  function send(message) {
    child.stdin.write(`${JSON.stringify(message)}\n`);
  }

  return {
    notify(method, params) {
      send({ jsonrpc: '2.0', method, params });
    },
    request(method, params) {
      const id = nextId++;
      send({ jsonrpc: '2.0', id, method, params });
      return new Promise((resolve, reject) => pending.set(id, { resolve, reject }));
    },
  };
}

function textContentFromToolResult(result) {
  return (result.content || [])
    .filter(item => item.type === 'text')
    .map(item => item.text)
    .join('\n');
}

function extractResultBlock(text) {
  const match = text.match(/### Result\n([\s\S]*?)(?:\n### |\s*$)/);
  return match ? match[1].trim() : '';
}

function parseJsonResult(text) {
  const resultBlock = extractResultBlock(text);
  if (!resultBlock) {
    throw new Error(`Could not parse result block.\n${text}`);
  }
  return JSON.parse(resultBlock);
}

function parseTabIndex(text) {
  const lines = text.split('\n');
  for (const line of lines) {
    if (line.includes('/ideas/browser/project') || line.includes('Interconnect Architect')) {
      const match = line.match(/- (\d+):/);
      if (match) {
        return Number(match[1]);
      }
    }
  }
  return null;
}

async function callTool(rpc, name, args = {}) {
  return rpc.request('tools/call', {
    name,
    arguments: args,
  });
}

async function main() {
  if (!BRUNEL_BROWSER_URL) {
    throw new Error(
      'PLAYWRIGHT_MCP_CDP_ENDPOINT or BRUNEL_BROWSER_URL must be configured before running the Playwright Brunel proof.',
    );
  }

  fs.mkdirSync(proofOutputDir, { recursive: true });

  const browserEndpoint = BRUNEL_BROWSER_URL.replace(/\/$/, '');
  const brunelStdout = [];
  const brunelStderr = [];
  const mcpStderr = [];
  let brunelProcess = null;
  let mcpProcess = null;
  let launchedBrunel = false;

  try {
    const versionInfo = await waitFor(
      () => fetchJson(`${browserEndpoint}/json/version`),
      {
        timeoutMs: 2_000,
        intervalMs: 250,
        label: `existing Brunel CDP endpoint at ${browserEndpoint}`,
      },
    ).catch(async () => {
      if (!fs.existsSync(devtoolsLauncher)) {
        throw new Error(`Brunel launcher not found: ${devtoolsLauncher}`);
      }

      brunelProcess = spawn('bash', [devtoolsLauncher], {
        cwd: AI_SYSTEM_ROOT,
        env: process.env,
        stdio: ['ignore', 'pipe', 'pipe'],
      });
      launchedBrunel = true;
      bufferChildOutput(brunelProcess.stdout, process.stdout, brunelStdout);
      bufferChildOutput(brunelProcess.stderr, process.stderr, brunelStderr);

      return waitFor(
        () => fetchJson(`${browserEndpoint}/json/version`),
        {
          timeoutMs: 30_000,
          intervalMs: 500,
          label: `Brunel CDP endpoint at ${browserEndpoint}`,
        },
      );
    });

    const pageInfo = await waitFor(
      async () => {
        const pages = await fetchJson(`${browserEndpoint}/json/list`);
        return pages.find(
          page =>
            page.type === 'page' &&
            typeof page.url === 'string' &&
            page.url.includes('/ideas/browser/project'),
        );
      },
      {
        timeoutMs: 30_000,
        intervalMs: 500,
        label: 'Brunel project renderer page',
      },
    );

    mcpProcess = spawn('bash', [playwrightLauncher], {
      cwd: proofOutputDir,
      env: {
        ...process.env,
        PLAYWRIGHT_MCP_CDP_ENDPOINT: browserEndpoint,
        PLAYWRIGHT_MCP_OUTPUT_DIR: proofOutputDir,
        PLAYWRIGHT_MCP_OUTPUT_MODE: process.env.PLAYWRIGHT_MCP_OUTPUT_MODE || 'file',
        PLAYWRIGHT_MCP_SAVE_TRACE: process.env.PLAYWRIGHT_MCP_SAVE_TRACE || '1',
        PLAYWRIGHT_MCP_SAVE_SESSION: process.env.PLAYWRIGHT_MCP_SAVE_SESSION || '1',
      },
      stdio: ['pipe', 'pipe', 'pipe'],
    });

    bufferChildOutput(mcpProcess.stderr, process.stderr, mcpStderr);
    const rpc = createJsonRpcClient(mcpProcess);

    const initResult = await rpc.request('initialize', {
      protocolVersion: '2024-11-05',
      capabilities: {},
      clientInfo: { name: 'playwright-brunel-proof', version: '0.0.1' },
    });
    rpc.notify('notifications/initialized', {});

    const toolsResult = await rpc.request('tools/list', {});
    const toolNames = new Set((toolsResult.tools || []).map(tool => tool.name));
    for (const requiredTool of ['browser_tabs', 'browser_run_code', 'browser_take_screenshot']) {
      if (!toolNames.has(requiredTool)) {
        throw new Error(`Playwright MCP did not expose required tool '${requiredTool}'`);
      }
    }

    const tabsText = textContentFromToolResult(
      await callTool(rpc, 'browser_tabs', { action: 'list' }),
    );
    const projectTabIndex = parseTabIndex(tabsText);
    if (projectTabIndex !== null) {
      await callTool(rpc, 'browser_tabs', { action: 'select', index: projectTabIndex });
    }

    const pageState = await waitFor(
      async () => {
        const result = await callTool(rpc, 'browser_run_code', {
          code:
            'async (page) => ({ title: await page.title(), href: page.url(), hasAppRoot: !!(await page.$("app-root")), hasProjectSelect: !!(await page.$(\'select[name="selectedIPVersion"]\')), hasTemplateSelect: !!(await page.$("app-project-drop-down select")) })',
        });
        const state = parseJsonResult(textContentFromToolResult(result));
        return state.hasAppRoot && state.hasProjectSelect && state.hasTemplateSelect ? state : false;
      },
      {
        timeoutMs: 20_000,
        intervalMs: 500,
        label: 'Brunel project page through Playwright MCP',
      },
    );

    await callTool(rpc, 'browser_take_screenshot', {
      type: 'png',
      filename: screenshotFileName,
    });

    console.log('PASS Playwright MCP attached to Brunel through the Electron CDP endpoint.');
    console.log(`Browser endpoint: ${browserEndpoint}`);
    console.log(`Browser version: ${versionInfo.Browser}`);
    console.log(`MCP server: ${initResult.serverInfo.name} ${initResult.serverInfo.version}`);
    console.log(`Renderer target: ${pageInfo.title || '<no title yet>'}`);
    console.log(`Page state: ${JSON.stringify(pageState)}`);
    console.log(`Screenshot: ${screenshotPath}`);
    console.log(`Output dir: ${proofOutputDir}`);
  } catch (error) {
    console.error(`FAIL ${error.message}`);
    if (!verbose) {
      if (brunelStdout.length) {
        console.error('\n[brunel stdout]');
        console.error(brunelStdout.join(''));
      }
      if (brunelStderr.length) {
        console.error('\n[brunel stderr]');
        console.error(brunelStderr.join(''));
      }
      if (mcpStderr.length) {
        console.error('\n[playwright-mcp stderr]');
        console.error(mcpStderr.join(''));
      }
    }
    process.exitCode = 1;
  } finally {
    await stopChild(mcpProcess);
    if (launchedBrunel) {
      await stopChild(brunelProcess);
    }
  }
}

main().catch(error => {
  console.error(`FAIL ${error.message}`);
  process.exit(1);
});
