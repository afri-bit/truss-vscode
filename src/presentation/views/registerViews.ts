import * as vscode from 'vscode';
import { VIEWS } from '../../shared/constants';
import { TrussTreeProvider } from './TrussTreeProvider';

/** Registers the views the extension contributes. Each id must be declared in package.json. */
export function registerViews(context: vscode.ExtensionContext): void {
    const explorer = vscode.window.createTreeView(VIEWS.explorer, {
        treeDataProvider: new TrussTreeProvider(),
    });
    context.subscriptions.push(explorer);
}
