import { execFile } from 'node:child_process';
import { readFile, writeFile } from 'node:fs/promises';
import path from 'node:path';
import { promisify } from 'node:util';

const execute = promisify(execFile);
async function brew(...args) {
    const result = await execute('brew', args, { maxBuffer: 8 * 1024 * 1024 });
    process.stdout.write(result.stdout);
    process.stderr.write(result.stderr);
    return result.stdout.trim();
}

const tapPath = (await execute('brew', ['--repository', 'simplygoodsoftware/tap'])).stdout.trim();
const formulaPath = path.join(tapPath, 'Formula', 'pyrus.rb');
const current = await readFile(formulaPath, 'utf8');
const previousVersion = '0.16.0';
const response = await fetch('https://pyrus.com/Binaries/pyrus-cli/' + previousVersion + '/SHA256SUMS',
    { signal: AbortSignal.timeout(60000) });
if (!response.ok) throw new Error('Cannot download previous release checksums: ' + response.status);
const byName = new Map((await response.text()).trim().split(/\r?\n/).map(line => {
    const [hash, name] = line.split('  ');
    return [name, hash];
}));
let count = 0;
const previous = current.replace(/^  version "[^"]+"$/m, '  version "' + previousVersion + '"')
    .replace(/url "https:\/\/pyrus\.com\/Binaries\/pyrus-cli\/[^/]+\/(pyrus-[^"]+)", using: :nounzip\n      sha256 "[^"]+"/g,
        (_, name) => {
            const hash = byName.get(name);
            if (!/^[a-f0-9]{64}$/.test(hash ?? '')) throw new Error('Missing previous checksum: ' + name);
            count++;
            return 'url "https://pyrus.com/Binaries/pyrus-cli/' + previousVersion + '/' + name
                + '", using: :nounzip\n      sha256 "' + hash + '"';
        });
if (count !== 4) throw new Error('Expected four platform downloads');
try {
    await writeFile(formulaPath, previous);
    await brew('install', 'simplygoodsoftware/tap/pyrus');
    const installed = await execute('pyrus', ['--version']);
    if (!installed.stdout.includes(previousVersion)) throw new Error('Previous version was not installed');
} finally {
    await writeFile(formulaPath, current);
}
await brew('upgrade', 'simplygoodsoftware/tap/pyrus');
await brew('test', 'simplygoodsoftware/tap/pyrus');
await brew('uninstall', 'pyrus');
