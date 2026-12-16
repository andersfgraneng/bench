# syntax=docker/dockerfile:1
# Build with agent/ as the context: -f claude/claude.yaml

# Each skill needs an agent-skill@1 entry in claude.yaml to reach Claude.
FROM busybox:1.37 AS skills
COPY claude/claude.yaml /tmp/claude.yaml
COPY skills /skills
RUN set -e; \
    for d in /skills/*/; do \
      [ -d "$d" ] || continue; \
      name=$(basename "$d"); \
      grep -Eq "^ *path: /usr/share/agent-kit-claude/skills/$name\$" /tmp/claude.yaml \
        || { echo "skills/$name has no agent-skill@1 entry in claude/claude.yaml" >&2; exit 1; }; \
    done

FROM scratch
COPY AGENTS.md /usr/share/agent-kit-claude/AGENTS.md
COPY --from=skills /skills /usr/share/agent-kit-claude/skills
COPY agents /usr/share/agent-kit-claude/agents
