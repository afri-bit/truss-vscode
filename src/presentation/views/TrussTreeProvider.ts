import * as vscode from 'vscode';

/**
 * Data provider of the TRUSS sidebar view.
 *
 * The contents of the view are not decided yet (docs/MILESTONE.md), so the tree is empty and the
 * view shows its welcome text from package.json. Replace `getChildren` when a spec defines nodes.
 */
export class TrussTreeProvider implements vscode.TreeDataProvider<vscode.TreeItem> {
    getTreeItem(element: vscode.TreeItem): vscode.TreeItem {
        return element;
    }

    getChildren(): vscode.TreeItem[] {
        return [];
    }
}
