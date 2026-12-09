import * as assert from 'assert';
import { Logger } from '../../../src/shared/logging/Logger';

const FIXED = () => new Date('2026-12-09T10:00:00.000Z');

function capture(minLevel?: 'debug' | 'info' | 'warn' | 'error') {
    const lines: string[] = [];
    const logger = new Logger({ appendLine: (l) => lines.push(l) }, FIXED, minLevel);
    return { lines, logger };
}

suite('Logger', () => {
    // spec: extension-host/Diagnostic log lines
    test('writes timestamp, level and message', () => {
        const { lines, logger } = capture();
        logger.info('hello');
        assert.deepStrictEqual(lines, ['2026-12-09T10:00:00.000Z INFO hello']);
    });

    // spec: extension-host/Diagnostic log lines
    test('suppresses debug by default and shows it when asked', () => {
        const quiet = capture();
        quiet.logger.debug('hidden');
        assert.deepStrictEqual(quiet.lines, []);

        const verbose = capture('debug');
        verbose.logger.debug('shown');
        assert.deepStrictEqual(verbose.lines, ['2026-12-09T10:00:00.000Z DEBUG shown']);
    });

    // spec: extension-host/Diagnostic log lines
    test('renders the cause of an error on the same line', () => {
        const { lines, logger } = capture();
        logger.error('could not start', new Error('boom'));
        logger.error('odd cause', { code: 7 });
        assert.deepStrictEqual(lines, [
            '2026-12-09T10:00:00.000Z ERROR could not start: boom',
            '2026-12-09T10:00:00.000Z ERROR odd cause: {"code":7}',
        ]);
    });

    // spec: extension-host/Diagnostic log lines
    test('keeps one entry on one line even when the message has line breaks', () => {
        const { lines, logger } = capture();
        logger.error('truss failed', new Error('a\nb\r\nc\rd'));
        assert.deepStrictEqual(lines, [
            '2026-12-09T10:00:00.000Z ERROR truss failed: a\\nb\\nc\\nd',
        ]);
    });

    test('drops warnings when the minimum level is error', () => {
        const { lines, logger } = capture('error');
        logger.warn('w');
        logger.error('e');
        assert.deepStrictEqual(lines, ['2026-12-09T10:00:00.000Z ERROR e']);
    });
});
