import * as vscode from 'vscode';
import { registerCommands } from './presentation/commands/registerCommands';
import { registerViews } from './presentation/views/registerViews';
import { OUTPUT_CHANNEL_NAME } from './shared/constants';
import { Logger } from './shared/logging/Logger';

/**
 * Activation: wire the layers outside-in (shared -> infrastructure -> application -> presentation).
 * Never block here; heavy work belongs in lazily created services.
 */
export function activate(context: vscode.ExtensionContext): void {
    const outputChannel = vscode.window.createOutputChannel(OUTPUT_CHANNEL_NAME);
    context.subscriptions.push(outputChannel);

    const logger = new Logger(outputChannel);
    registerCommands(context, outputChannel);
    registerViews(context);

    logger.info('TRUSS extension activated');
}

export function deactivate(): void {
    // Everything is disposed through context.subscriptions.
}
