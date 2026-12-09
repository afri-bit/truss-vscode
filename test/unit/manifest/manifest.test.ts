import * as assert from 'assert';
import * as fs from 'fs';
import * as path from 'path';
import { COMMANDS, EXTENSION_ID } from '../../../src/shared/constants';

interface Manifest {
    name: string;
    publisher: string;
    license: string;
    main: string;
    activationEvents: string[];
    capabilities?: { untrustedWorkspaces?: { supported: boolean | 'limited' } };
    contributes: { commands: { command: string; title: string; category?: string }[] };
}

// Compiled tests run from out/test/unit/manifest, the manifest sits at the repository root.
const manifest = JSON.parse(
    fs.readFileSync(path.resolve(__dirname, '../../../../package.json'), 'utf8'),
) as Manifest;

suite('package.json manifest', () => {
    // spec: extension-host/Activation in TRUSS workspaces
    test('activates when the workspace contains truss.yaml', () => {
        assert.ok(manifest.activationEvents.includes('workspaceContains:truss.yaml'));
    });

    // spec: extension-host/Activation in TRUSS workspaces
    test('does not activate on every start-up', () => {
        assert.ok(!manifest.activationEvents.includes('*'));
        assert.ok(!manifest.activationEvents.includes('onStartupFinished'));
    });

    // spec: extension-host/Show Output command
    // spec: extension-host/Workspace Trust
    test('does not support untrusted workspaces', () => {
        assert.strictEqual(manifest.capabilities?.untrustedWorkspaces?.supported, false);
    });

    // spec: extension-host/Show Output command
    test('declares exactly the commands the code registers', () => {
        const declared = manifest.contributes.commands.map((c) => c.command).sort();
        assert.deepStrictEqual(declared, Object.values(COMMANDS).sort());
    });

    test('groups every command under the TRUSS category', () => {
        for (const c of manifest.contributes.commands) {
            assert.strictEqual(c.category, 'TRUSS', c.command);
        }
    });

    test('extension id is publisher.name', () => {
        assert.strictEqual(EXTENSION_ID, `${manifest.publisher}.${manifest.name}`);
    });

    test('is licensed under Apache-2.0', () => {
        assert.strictEqual(manifest.license, 'Apache-2.0');
    });

    test('the entry point is the bundled extension', () => {
        assert.strictEqual(manifest.main, './dist/extension.js');
    });
});
