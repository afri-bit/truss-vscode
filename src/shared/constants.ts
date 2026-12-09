/** Identifiers that must match the contributions in package.json (checked by a unit test). */

/** Display name used for the output channel. */
export const OUTPUT_CHANNEL_NAME = 'TRUSS';

/** Command ids contributed by the extension. */
export const COMMANDS = {
    showOutput: 'truss.showOutput',
} as const;

/** Marketplace identifier: `<publisher>.<name>`. */
export const EXTENSION_ID = 'afri-bit.truss-vscode';
