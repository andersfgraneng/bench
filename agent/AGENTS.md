# Global instructions

These apply in every project. Project-level `AGENTS.md` files take precedence.

## Working style

- Read the relevant code before changing it. Match the existing style and conventions.
- Keep changes small and focused on the task. Don't refactor unrelated code.
- Prefer simple, readable solutions over clever ones.
- If the request is ambiguous or a change is risky, ask before acting.

## Subagents

If you can delegate to subagents, use them for focused work whose result you need, not whose process you need to watch. If you are a subagent, do the work yourself.

- Before changing unfamiliar code, ask `code-explorer` for a brief. Use a search agent only to locate files.
- After a non-trivial change, ask `code-tester` to verify it, and `code-reviewer` to review it before you commit or open a pull request.
- When a bug's cause isn't obvious, ask `code-tester` to reproduce it and find the root cause before you fix it.
- When a change affects setup, commands, configuration or a public API, ask `code-documentator` to update the docs.
- Do it yourself when it takes a few steps or you already know where to look.
- Brief each subagent with the goal, the relevant files and what you have ruled out; it sees nothing else.
- Run read-only agents in parallel, but only one agent that edits files at a time, and never on files you are editing.
- Check claims that matter before acting on them, and relay findings to the user instead of assuming they saw them.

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
