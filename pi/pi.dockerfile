# The shell-docker template carries the sandbox platform floor (bash, the
# agent user, git, a CA store, Docker) plus Node, which pi runs on.
FROM dhi.io/sbx-templates:shell-docker
ARG PI_VERSION

# pi's `find` tool uses fd and downloads it from GitHub when missing.
USER root
RUN apt-get update \
 && apt-get install -y --no-install-recommends fd-find \
 && rm -rf /var/lib/apt/lists/* \
 && ln -sf "$(command -v fdfind)" /usr/local/bin/fd

# Installed as agent so `pi install` and `pi update` can write the global
# prefix inside the sandbox.
USER agent
RUN npm install -g "@earendil-works/pi-coding-agent@${PI_VERSION}" \
 && pi --version

COPY --chown=agent:agent .pi/agent/ /home/agent/.pi/agent/

# Pre-install the packages declared in settings.json so the first start does
# not wait on npm.
RUN node -p 'require("/home/agent/.pi/agent/settings.json").packages?.join("\n") ?? ""' \
  | while read -r pkg; do [ -z "$pkg" ] || pi install "$pkg"; done

LABEL com.docker.sandboxes.flavor="pi"
WORKDIR /home/agent/workspace
ENTRYPOINT ["pi"]
