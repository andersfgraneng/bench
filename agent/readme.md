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

## Agent-specific config

Config that only one agent can use goes in a directory named after that agent,
e.g. `pi/settings.json`
([reference](https://github.com/badlogic/pi-mono/blob/main/packages/coding-agent/docs/settings.md)).
