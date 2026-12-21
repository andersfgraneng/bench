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

`AGENTS.md` tells the main agent when to delegate and names these subagents.
If you rename or remove one, update it there too.

## Sandbox kit

`agent.yaml` and `agent.dockerfile` make this directory a
[Docker Sandboxes kit](https://github.com/docker/sandbox-kit-spec) (schema v3,
`kind: mixin`) that adds this config to Copilot CLI or Claude Code in an `sbx`
sandbox. `sbx` builds it when the sandbox is created; nothing is published:

    sbx run copilot --kit ./agent .
    sbx run claude --kit ./agent .

    # or from Git, without a checkout
    sbx run copilot --kit "git+https://github.com/<you>/bench.git#ref=<commit>&dir=agent" .

The kit installs everything under `/usr/share/agent-kit`. Changes to
`AGENTS.md`, `skills/` or `agents/` reach new sandboxes only.

**Copilot**

- `AGENTS.md` and `skills/` are found through `COPILOT_CUSTOM_INSTRUCTIONS_DIRS`
  and `COPILOT_SKILLS_DIRS`, so new skills need no kit changes.
- `agents/` is copied into `~/.copilot/agents/` when the sandbox is created.

**Claude Code**

- `AGENTS.md` is imported with an `@` line appended to `~/.claude/CLAUDE.md`.
- Each skill needs an optional `agent-skill@1` entry in `agent.yaml` (see the
  template there). The build fails if a skill directory has none.
- `agents/` is copied into `~/.claude/agents/` when the sandbox is created.

To check the kit builds without `sbx`:

    docker buildx build --builder kit-builder agent -f agent/agent.yaml --output type=cacheonly

## Agent-specific config

Config that only one agent can use goes in a directory named after that agent,
e.g. `pi/settings.json`
([reference](https://github.com/badlogic/pi-mono/blob/main/packages/coding-agent/docs/settings.md)).
