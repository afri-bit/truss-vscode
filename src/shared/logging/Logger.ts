import { formatUnknownError } from '../errors/errorUtils';

/** Where log lines go. The VS Code output channel satisfies this; tests use an array. */
export interface LogSink {
    appendLine(line: string): void;
}

export type LogLevel = 'debug' | 'info' | 'warn' | 'error';

const LEVEL_ORDER: Record<LogLevel, number> = { debug: 0, info: 1, warn: 2, error: 3 };

/**
 * Minimal structured logger. The clock is injected so output is deterministic in tests.
 * Format: `<ISO-8601 UTC> <LEVEL> <message>`.
 */
export class Logger {
    constructor(
        private readonly sink: LogSink,
        private readonly now: () => Date = () => new Date(),
        private readonly minLevel: LogLevel = 'info',
    ) {}

    debug(message: string): void {
        this.write('debug', message);
    }

    info(message: string): void {
        this.write('info', message);
    }

    warn(message: string): void {
        this.write('warn', message);
    }

    /** Logs an error. `cause` is rendered with {@link formatUnknownError}. */
    error(message: string, cause?: unknown): void {
        this.write(
            'error',
            cause === undefined ? message : `${message}: ${formatUnknownError(cause)}`,
        );
    }

    private write(level: LogLevel, message: string): void {
        if (LEVEL_ORDER[level] < LEVEL_ORDER[this.minLevel]) {
            return;
        }
        this.sink.appendLine(`${this.now().toISOString()} ${level.toUpperCase()} ${message}`);
    }
}
