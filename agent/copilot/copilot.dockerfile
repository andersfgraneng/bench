# syntax=docker/dockerfile:1
# Build with agent/ as the context: -f copilot/copilot.yaml
FROM scratch
COPY AGENTS.md /usr/share/agent-kit-copilot/AGENTS.md
COPY skills /usr/share/agent-kit-copilot/skills
COPY agents /usr/share/agent-kit-copilot/agents
ENV COPILOT_CUSTOM_INSTRUCTIONS_DIRS=/usr/share/agent-kit-copilot
ENV COPILOT_SKILLS_DIRS=/usr/share/agent-kit-copilot/skills
