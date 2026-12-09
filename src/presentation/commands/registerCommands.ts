import * as vscode from 'vscode';
import { COMMANDS } from '../../shared/constants';

/**
 * Registers every command the extension contributes.
 * Each command id must also be declared in package.json (checked by a unit test).
 */
export function registerCommands(
    context: vscode.ExtensionContext,
    outputChannel: vscode.OutputChannel,
): void {
    context.subscriptions.push(
        vscode.commands.registerCommand(COMMANDS.showOutput, () => {
            outputChannel.show(true);
        }),
    );
}
