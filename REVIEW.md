# REVIEW.md

Code review standards for Kromacut pull requests.

## What failure means here

A review failure means the PR must not be merged until the issue is resolved. Failure includes:

- Lint, type check, or unit tests fail (CI already blocks this)
- Meshing or 3MF export topology regressions (T-junctions, open boundaries, inverted winding, duplicate triangles, non-manifold edges)
- Changes to layer counts, layer ordering, material colors, or generated geometry without a matching regression test
- Persistence or data-format changes (`.kapp`, `localStorage` keys, profile schema) without a migration path
- Auto-paint behavior changes that alter physical filament stacks for the same input image

## Evidence required

When you flag an issue, cite the file and line number. General impressions without a file:line reference are not accepted.

## What to skip

Do not re-check what CI already verifies:

- Lint errors (`npm run lint`)
- Test failures (`npm test`)
- Build/type-check failures (`npm run build`)
- i18n consistency (`npm run check:i18n`)

Focus on domain correctness, printability, and architecture instead.

## Nit cap

Cap non-blocking nits at five per PR. If you find more than five nits, group them into a single comment or file a follow-up issue instead.

## Reviewer

On Team or Enterprise, the reviewer can be Claude Ship with Approvals in observe mode first. Its policy file lives in CODEOWNERS and a rule names "Code Review".
