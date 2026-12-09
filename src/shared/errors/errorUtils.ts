/**
 * Renders anything that was thrown as a single line of text.
 * Caught values are `unknown`: never assume they are `Error` instances.
 */
export function formatUnknownError(value: unknown): string {
    if (value instanceof Error) {
        return value.message;
    }
    if (typeof value === 'string') {
        return value;
    }
    try {
        return JSON.stringify(value) ?? String(value);
    } catch {
        // Circular or otherwise unserializable value: fall back to the default string form.
        return String(value);
    }
}
