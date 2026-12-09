# Extension Host Specification

## Purpose
The extension's foundation: when it activates, the one command it contributes, and its diagnostic output. Everything else the extension will do builds on this. Source of truth for the manifest: `package.json`.

## Requirements

### Requirement: Activation in TRUSS workspaces
The extension SHALL activate when the opened workspace contains a `truss.yaml` at its root, and SHALL NOT activate on every VS Code start-up. VS Code also activates it when the user opens the TRUSS sidebar view, in any folder.

#### Scenario: Workspace with a TRUSS project
- **WHEN** the user opens a folder that contains `truss.yaml`
- **THEN** the extension activates and writes "TRUSS extension activated" to the TRUSS output channel

#### Scenario: Unrelated workspace
- **WHEN** the user opens a folder without `truss.yaml`, runs no TRUSS command and does not open the TRUSS view
- **THEN** the extension stays inactive

#### Scenario: TRUSS view opened without a project
- **WHEN** the user opens the TRUSS view in a folder without `truss.yaml`
- **THEN** the extension activates and the view shows its explanatory text

### Requirement: Show Output command
The extension SHALL contribute the command `TRUSS: Show Output` (id `truss.showOutput`) that reveals the TRUSS output channel without taking focus away from the editor.

#### Scenario: Command is available
- **WHEN** the user opens the command palette and types "TRUSS"
- **THEN** "TRUSS: Show Output" is listed

#### Scenario: Command runs
- **WHEN** the user runs "TRUSS: Show Output"
- **THEN** the TRUSS output channel is revealed and no error is shown

#### Scenario: Manifest and code agree
- **WHEN** the extension is built
- **THEN** every command declared in `package.json` is registered by the code, and every registered command is declared

### Requirement: Diagnostic log lines
Diagnostic output SHALL be written to the TRUSS output channel, one line per entry (line breaks inside a message are written as `\n`), formatted as `<ISO-8601 UTC timestamp> <LEVEL> <message>`. Debug entries SHALL be omitted at the default log level. An error entry SHALL include the message of its cause on the same line.

#### Scenario: Line format
- **WHEN** the extension logs the info message "hello" at 2026-12-09T10:00:00.000Z
- **THEN** the line is `2026-12-09T10:00:00.000Z INFO hello`

#### Scenario: Line breaks stay on one line
- **WHEN** the extension logs the error "truss failed" with a cause whose message is "a" and "b" on two lines
- **THEN** one line is written and it ends with `ERROR truss failed: a\nb`

#### Scenario: Debug is quiet by default
- **WHEN** the extension logs a debug message at the default log level
- **THEN** nothing is written

#### Scenario: Error with a cause
- **WHEN** the extension logs the error "could not start" with the cause `Error('boom')`
- **THEN** the line ends with `ERROR could not start: boom`

### Requirement: Workspace Trust
The extension SHALL declare that it does not support untrusted workspaces, so that nothing it does (now or later: running `truss`, reading flow files) happens in a workspace the user has not trusted.

#### Scenario: Restricted Mode
- **WHEN** the workspace is opened in Restricted Mode
- **THEN** the extension is disabled by VS Code until the user trusts the workspace

### Requirement: TRUSS sidebar
The extension SHALL contribute a TRUSS container in the activity bar holding one tree view, built from native VS Code UI (no webview). While the view has no items it SHALL show explanatory text instead of a blank panel. What the tree lists is specified by later changes.

#### Scenario: Sidebar is available
- **WHEN** the extension is installed and enabled
- **THEN** a TRUSS icon appears in the activity bar and opens a view named "Overview"

#### Scenario: Nothing to show yet
- **WHEN** the view has no items
- **THEN** it shows the text "The TRUSS view is being built. Flows and runs will appear here."

#### Scenario: Manifest and code agree on views
- **WHEN** the extension is built
- **THEN** every view declared in `package.json` is registered by the code, and every registered view is declared
