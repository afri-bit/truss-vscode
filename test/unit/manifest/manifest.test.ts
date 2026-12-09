import * as assert from 'assert';
import * as fs from 'fs';
import * as path from 'path';
import { COMMANDS, EXTENSION_ID, VIEWS, VIEW_CONTAINER_ID } from '../../../src/shared/constants';

interface Manifest {
    name: string;
    publisher: string;
    license: string;
    main: string;
    activationEvents: string[];
    capabilities?: { untrustedWorkspaces?: { supported: boolean | 'limited' } };
    contributes: {
        commands: { command: string; title: string; category?: string }[];
        viewsContainers?: { activitybar?: { id: string; title: string; icon: string }[] };
        views?: Record<string, { id: string; name: string }[]>;
        viewsWelcome?: { view: string; contents: string }[];
    };
}

// Compiled tests run from out/test/unit/manifest, the manifest sits at the repository root.
const root = path.resolve(__dirname, '../../../..');
const manifest = JSON.parse(fs.readFileSync(path.join(root, 'package.json'), 'utf8')) as Manifest;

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

    // spec: extension-host/Workspace Trust
    test('does not support untrusted workspaces', () => {
        assert.strictEqual(manifest.capabilities?.untrustedWorkspaces?.supported, false);
    });

    // spec: extension-host/Show Output command
    test('declares exactly the commands the code registers', () => {
        const declared = manifest.contributes.commands.map((c) => c.command).sort();
        assert.deepStrictEqual(declared, Object.values(COMMANDS).sort());
    });

    // spec: extension-host/Show Output command
    test('titles the command "Show Output" in the TRUSS category', () => {
        const cmd = manifest.contributes.commands.find((c) => c.command === COMMANDS.showOutput);
        assert.strictEqual(cmd?.title, 'Show Output');
        assert.strictEqual(cmd?.category, 'TRUSS');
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

    // spec: extension-host/TRUSS sidebar
    test('contributes an activity bar container with an icon that exists', () => {
        const containers = manifest.contributes.viewsContainers?.activitybar ?? [];
        assert.deepStrictEqual(
            containers.map((c) => c.id),
            [VIEW_CONTAINER_ID],
        );
        assert.strictEqual(containers[0].title, 'TRUSS');
        assert.deepStrictEqual(
            (manifest.contributes.views ?? {})[VIEW_CONTAINER_ID].map((v) => v.name),
            ['Overview'],
        );
        assert.ok(fs.existsSync(path.join(root, containers[0].icon)), containers[0].icon);
    });

    // spec: extension-host/TRUSS sidebar
    test('declares exactly the views the code registers, inside the container', () => {
        const views = manifest.contributes.views ?? {};
        assert.deepStrictEqual(Object.keys(views), [VIEW_CONTAINER_ID]);
        assert.deepStrictEqual(
            views[VIEW_CONTAINER_ID].map((v) => v.id).sort(),
            Object.values(VIEWS).sort(),
        );
    });

    // spec: extension-host/Activation in TRUSS workspaces
    // VS Code activates an extension when one of its contributed views is opened (implicit
    // `onView` activation), so the sidebar needs no activation event of its own.
    test('contributes the sidebar view that activates the extension when opened', () => {
        const ids = Object.values(manifest.contributes.views ?? {})
            .flat()
            .map((v) => v.id);
        assert.ok(ids.includes(VIEWS.explorer));
        assert.ok(!manifest.activationEvents.some((e) => e.startsWith('onView:')));
    });

    // spec: extension-host/TRUSS sidebar
    test('every view has welcome text for its empty state', () => {
        const welcome = manifest.contributes.viewsWelcome ?? [];
        for (const id of Object.values(VIEWS)) {
            const entry = welcome.find((w) => w.view === id);
            assert.strictEqual(
                entry?.contents,
                'The TRUSS view is being built. Flows and runs will appear here.',
                id,
            );
        }
    });
});
