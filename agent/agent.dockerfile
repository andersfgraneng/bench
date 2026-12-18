# syntax=docker/dockerfile:1

# Each skill needs an agent-skill@1 entry in agent.yaml to reach Claude Code.
FROM busybox:1.37 AS skills
COPY agent.yaml /tmp/agent.yaml
COPY skills /skills
RUN set -e; \
    for d in /skills/*/; do \
      [ -d "$d" ] || continue; \
      name=$(basename "$d"); \
      grep -Eq "^ *path: /usr/share/agent-kit/skills/$name\$" /tmp/agent.yaml \
        || { echo "skills/$name has no agent-skill@1 entry in agent.yaml" >&2; exit 1; }; \
    done

FROM scratch
COPY AGENTS.md /usr/share/agent-kit/AGENTS.md
COPY --from=skills /skills /usr/share/agent-kit/skills
COPY agents /usr/share/agent-kit/agents
ENV COPILOT_CUSTOM_INSTRUCTIONS_DIRS=/usr/share/agent-kit
ENV COPILOT_SKILLS_DIRS=/usr/share/agent-kit/skills
