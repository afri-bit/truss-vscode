# TRUSS for VS Code

VS Code support for [TRUSS](https://github.com/afri-bit/truss), the portable pipeline execution
platform: a CLI, a local daemon with scheduling, and TRUSS Desktop.

> **Status: scaffolding (0.0.x).** The extension activates in a workspace that contains a
> `truss.yaml`, adds an empty **TRUSS** sidebar to the activity bar and offers one command,
> **TRUSS: Show Output**. What the sidebar shows is still to be decided; see
> [docs/MILESTONE.md](docs/MILESTONE.md). Nothing else is promised yet.

## Requirements

- VS Code 1.110 or later.
- [TRUSS](https://github.com/afri-bit/truss) installed (needed by the features that come next, not by the current command).

## Try it from source

```bash
git clone https://github.com/afri-bit/truss-vscode.git
cd truss-vscode
npm install
npm run compile
```

Open the folder in VS Code and press **F5** (Run Extension). In the new window open a folder that
contains a `truss.yaml`, then run **TRUSS: Show Output** from the command palette.

## Develop

| Command | Does |
|---|---|
| `npm run compile` / `npm run watch` | Bundle to `dist/extension.js` |
| `npm run lint`, `npm run format` | ESLint, Prettier |
| `npm run test:unit` | Unit tests (no VS Code needed) |
| `npm run test:integration` | Tests in a real VS Code host |
| `npm run spec:validate` | Validate the OpenSpec specs |
| `bash scripts/verify.sh` | The whole quality gate |

How the project works: [CONTRIBUTING.md](CONTRIBUTING.md), [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md),
[docs/workflow/README.md](docs/workflow/README.md). Behavior is specified with
[OpenSpec](https://github.com/Fission-AI/OpenSpec) in [`openspec/`](openspec/). Contributing with Claude Code:
[docs/agents.md](docs/agents.md).

## License

[Apache License 2.0](LICENSE). See [NOTICE](NOTICE).
