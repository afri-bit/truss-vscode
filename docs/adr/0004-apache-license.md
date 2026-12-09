# 0004. Apache License 2.0

- **Status**: Accepted (maintainer request, 2026-12-09)
- **Date**: 2026-12-09

## Context

The repository was created with an MIT `LICENSE`. The maintainer asked for the Apache License, which TRUSS itself uses (`LICENSE` and `NOTICE`).

## Options

### Option A: Keep MIT
Simple and permissive; no explicit patent grant; inconsistent with TRUSS.

### Option B: Apache-2.0
Permissive with an explicit patent grant and notice requirements; same as TRUSS.

## Decision

Option B. `LICENSE` is the unmodified Apache-2.0 text, `NOTICE` names the project, `package.json` declares `"license": "Apache-2.0"` (checked by a unit test), and contributions are accepted under the same license.

## Consequences

- Dependencies must be license-compatible (MIT, BSD, ISC, Apache-2.0); anything else needs the maintainer's approval.
- The packaged `.vsix` includes `LICENSE`; keep `NOTICE` current if bundled third-party code requires attribution.
