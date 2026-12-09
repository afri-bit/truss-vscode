/** Identifiers that must match the contributions in package.json (checked by a unit test). */

/** Display name used for the output channel. */
export const OUTPUT_CHANNEL_NAME = 'TRUSS';

/** Command ids contributed by the extension. */
export const COMMANDS = {
    showOutput: 'truss.showOutput',
} as const;

/** Activity bar container and the views inside it (declared under contributes.views in package.json). */
export const VIEW_CONTAINER_ID = 'truss';
export const VIEWS = {
    explorer: 'truss.explorer',
} as const;

/** Marketplace identifier: `<publisher>.<name>`. */
export const EXTENSION_ID = 'afri-bit.truss-vscode';
