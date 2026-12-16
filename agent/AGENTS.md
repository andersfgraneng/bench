# Global instructions

These apply in every project. Project-level `AGENTS.md` files take precedence.

## Working style

- Read the relevant code before changing it. Match the existing style and conventions.
- Keep changes small and focused on the task. Don't refactor unrelated code.
- Prefer simple, readable solutions over clever ones.
- If the request is ambiguous or a change is risky, ask before acting.

## Code

- Don't add comments that restate what the code does; explain *why* when it isn't obvious.
- Don't add new dependencies without a good reason.
- Run the project's formatter, linter and tests when they exist, and report failures honestly.

## Tools

- Use `rg` (ripgrep) and `fd` for searching; `jq` for JSON.
- Use `gh` for GitHub operations.
- Language runtimes are managed with `mise`; Python projects use `uv`.

## Git

- Never commit, push, or rewrite history unless asked.
- Never commit secrets (`.env`, credentials, tokens).
