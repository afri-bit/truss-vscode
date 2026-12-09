import * as assert from 'assert';
import { formatUnknownError } from '../../../src/shared/errors/errorUtils';

suite('formatUnknownError', () => {
    test('uses the message of an Error', () => {
        assert.strictEqual(formatUnknownError(new Error('x')), 'x');
    });

    test('passes a string through', () => {
        assert.strictEqual(formatUnknownError('plain'), 'plain');
    });

    test('serializes plain objects', () => {
        assert.strictEqual(formatUnknownError({ a: 1 }), '{"a":1}');
    });

    test('survives circular values instead of throwing', () => {
        const loop: Record<string, unknown> = {};
        loop.self = loop;
        assert.strictEqual(formatUnknownError(loop), '[object Object]');
    });

    test('handles undefined', () => {
        assert.strictEqual(formatUnknownError(undefined), 'undefined');
    });
});
