# Conventional Commits Deep-Dive & Reference Guide

This reference provides detailed rules, types, scopes, and examples for writing commit messages under the Conventional Commits specification.

---

## 1. Structure Detail

```text
<type>[optional scope]: <description>

[optional body]

[optional footer(s)]
```

### Examples

#### Simple Feature Commit
```text
feat(auth): add OAuth2 provider for Google login
```

#### Bug Fix with Issue Reference
```text
fix(ui): prevent dropdown overflow on mobile viewports

Fixes #142
```

#### Breaking Change (Footer syntax)
```text
feat(api): change user response format

BREAKING CHANGE: The `user_id` field has been renamed to `id` in all API responses.
```

#### Breaking Change (Header syntax)
```text
feat(api)!: remove deprecated v1 search endpoint
```

#### Multi-paragraph Body with Co-authors
```text
refactor(db): migrate connection pooling to generic pool engine

Replaces custom connection pool manager with generic-pool to improve performance
and reduce memory leaks under high concurrent query loads.

Co-authored-by: Alex Developer <alex@example.com>
```

---

## 2. Commit Types Quick-Reference

| Type | Intended Usage | SemVer Trigger |
| :--- | :--- | :--- |
| `feat` | New user-facing or API capability | **MINOR** |
| `fix` | Correcting faulty behavior or bug | **PATCH** |
| `docs` | Documentation updates (README, docstrings, API docs) | None |
| `style` | Formatting, whitespace, linting (no code logic change) | None |
| `refactor` | Restructuring existing code without changing external behavior | None |
| `perf` | Optimizations that improve execution speed or memory | None / PATCH |
| `test` | Adding, updating, or fixing unit/integration tests | None |
| `build` | Changes affecting build scripts, compilation, or package manager | None |
| `ci` | Changes to CI/CD workflows (GitHub Actions, GitLab CI, Jenkins) | None |
| `chore` | Maintenance tasks, updating release scripts, updating tooling | None |
| `revert` | Reverting a previous commit (body should include commit hash) | Dependent |

---

## 3. Good vs. Bad Summaries

| Bad Summary | Good Summary | Reason |
| :--- | :--- | :--- |
| `fix: fixed the bug in login` | `fix(auth): resolve null check failure on login submit` | Imperative tense, specific scope, clear outcome |
| `feat: Added new dark mode UI.` | `feat(ui): add dark mode color palette` | Imperative mood, lowercase, no trailing dot |
| `chore: updated stuff` | `chore(deps): update react to v18.2.0` | Specific component and exact detail |
| `WIP` | `feat(cart): implement items summary calculations` | Descriptive and atomic |
