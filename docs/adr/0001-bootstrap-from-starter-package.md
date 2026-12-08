# 0001. Bootstrap From starter-package

- **Status:** accepted
- **Date:** 2026-12-08

## Context and Problem Statement

drpx, the release CLI published as `@famiglio/drpx`, moves out of the famiglio/spellbook monorepo into its own repository. The repository holds one TypeScript package that is published to npm, and needs the same checks as the other Famiglio projects. The package already has version 2.0.0 on npm, so the next release must continue from it.

## Considered Options

1. famiglio/starter-package: one pnpm package, with ESLint, Prettier, CSpell, strict TypeScript, Vitest, Commitlint, Lefthook, and Changesets.
2. famiglio/starter-monorepo: pnpm workspaces with Turborepo and Changesets.
3. Keep drpx in famiglio/spellbook.

## Decision Outcome

Chosen option: **famiglio/starter-package**, because drpx is one package, and a monorepo adds a workspace layout and Turborepo that one package does not need.

### Consequences

- **Good:** drpx has its own issues, releases, and CI, and uses the same scripts and configurations as the other Famiglio packages.
- **Good:** the package keeps its name and continues from version 2.0.0.
- **Bad:** the source, the tests, and the history of drpx must be moved from famiglio/spellbook.
- **Bad:** where a starter file and a rede skill disagree, the repository follows the skill, such as the script names `lint:check` and `format:fix`, and the community files at the root.
