# Changelog

All notable changes to the **TRUSS for VS Code** extension are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added

- **Extension scaffold: activation, output channel and `TRUSS: Show Output`**  
  The extension activates in a workspace that contains a `truss.yaml`, writes diagnostics to a `TRUSS` output channel and offers the command **TRUSS: Show Output**. It is disabled in untrusted workspaces. Spec: [extension-host](openspec/specs/extension-host/spec.md).
- **TRUSS sidebar**  
  A **TRUSS** container in the activity bar with an empty **Overview** tree view and a short welcome text. It uses native VS Code UI only; there is no webview. Spec: [extension-host](openspec/specs/extension-host/spec.md).
- **Apache License 2.0**  
  The repository is licensed under Apache-2.0 (replacing the placeholder MIT text), with a `NOTICE` file.
