import * as assert from 'assert';
import * as vscode from 'vscode';
import { COMMANDS, EXTENSION_ID, VIEW_CONTAINER_ID } from '../../src/shared/constants';

suite('Extension host', () => {
    suiteSetup(async () => {
        const extension = vscode.extensions.getExtension(EXTENSION_ID);
        assert.ok(extension, `extension ${EXTENSION_ID} is installed in the test host`);
        await extension.activate();
    });

    // spec: extension-host/Show Output command
    test('registers the Show Output command', async () => {
        const commands = await vscode.commands.getCommands(true);
        assert.ok(commands.includes(COMMANDS.showOutput));
    });

    // spec: extension-host/Show Output command
    test('Show Output runs without error', async () => {
        await vscode.commands.executeCommand(COMMANDS.showOutput);
    });

    // spec: extension-host/TRUSS sidebar
    test('the TRUSS sidebar can be opened', async () => {
        await vscode.commands.executeCommand(`workbench.view.extension.${VIEW_CONTAINER_ID}`);
    });
});
