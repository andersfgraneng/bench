# agent

Agent-agnostic config for coding agents (Claude Code, pi, Codex, ...).

## AGENTS.md

Global instructions loaded in every project. Keep it free of tool-specific
names (say "search the codebase", not "use the Grep tool").

## Skills

Follows the [Agent Skills](https://agentskills.io) format. One directory per
skill, with a `SKILL.md`:

    skills/<name>/
      SKILL.md          # required
      scripts/          # optional, referenced from SKILL.md
      references/

```markdown
---
name: <name>            # lowercase, hyphens, must match the directory name
description: What it does and when to use it. Agents decide from this alone.
---

Instructions in plain markdown.
```

## Subagents

One markdown file per subagent. The frontmatter is the shared subset that
Claude Code and pi's subagent extension both understand. The body is the
subagent's system prompt.

```markdown
---
name: <name>            # must match the file name
description: When the main agent should delegate to this subagent.
---

You are a ... Your job is to ...
```

Leave out `tools` and `model`. Their values differ between agents, and when
they are left out the subagent inherits them from the main agent. pi has no
built-in subagents, so it needs a subagent extension to use these.

## Sandbox kits

`copilot/` and `claude/` are
[Docker Sandboxes kits](https://github.com/docker/sandbox-kit-spec) (schema v3,
`kind: mixin`) that add this config to the agent in an `sbx` sandbox. Both
copy `AGENTS.md`, `skills/` and `agents/` from this directory, so build them
with `agent/` as the build context, not their own folder:

    docker buildx build --builder kit-builder agent -f agent/<kit>/<kit>.yaml \
      --push -t <registry>/agent-<kit>-kit:1.0.0

    sbx run <kit> --kit <registry>/agent-<kit>-kit:1.0.0 .

Each kit installs into its own `/usr/share/agent-kit-<kit>`, so they can be
used in the same sandbox.

**Copilot**

- `AGENTS.md` and `skills/` are found through `COPILOT_CUSTOM_INSTRUCTIONS_DIRS`
  and `COPILOT_SKILLS_DIRS`, so new skills need no kit changes.
- `agents/` is copied into `~/.copilot/agents/` when the sandbox is created.

**Claude Code**

- `AGENTS.md` is imported with an `@` line appended to `~/.claude/CLAUDE.md`.
- Each skill needs an `agent-skill@1` entry in `claude/claude.yaml` (see the
  template there). The build fails if a skill directory has none.
- `agents/` is copied into `~/.claude/agents/` when the sandbox is created.

## Agent-specific config

Config that only one agent can use goes in a directory named after that agent,
e.g. `pi/settings.json`
([reference](https://github.com/badlogic/pi-mono/blob/main/packages/coding-agent/docs/settings.md)).
