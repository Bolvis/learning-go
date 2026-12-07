# Git workflow

## Branches

- `main` is always green and releasable. No direct pushes once CI exists
  (use pull requests, even when working alone; it gives CI a gate).
- Branch names: `<type>/<short-description>`, e.g. `feat/lesson-screen`,
  `fix/runner-timeout`, `docs/adr-code-execution`.

## Commits: [Conventional Commits](https://www.conventionalcommits.org/)

```text
<type>(<optional scope>): <imperative summary, ≤ 72 chars>

<optional body: why, not what>
```

Types: `feat`, `fix`, `docs`, `style`, `refactor`, `test`, `chore`,
`ci`, `build`, `perf`. Examples:

- `feat(lessons): show hints after two failed runs`
- `docs(adr): add ADR-0016 for local progress storage`

## Pull requests

- Small and focused (one feature or fix).
- Fill in the PR template checklist.
- CI (format, analyze with fatal infos, tests) must pass.
- Squash-merge, keeping a Conventional Commit title.

## ADRs in the workflow

A PR that makes an architecture decision includes the ADR. A PR that
contradicts an accepted ADR must supersede it with a new ADR in the same
PR.
