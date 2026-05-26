FROM node:20-bookworm-slim

ENV DEBIAN_FRONTEND=noninteractive
WORKDIR /workspace

RUN npm install -g openclaw \
  && apt-get update \
  && apt-get install -y --no-install-recommends ca-certificates curl \
  && rm -rf /var/lib/apt/lists/*

COPY skills /workspace/skills
COPY README.md /workspace/README.md

CMD ["sh", "-lc", "mkdir -p \"$HOME/.openclaw/skills\" && cp -R /workspace/skills/* \"$HOME/.openclaw/skills/\" && openclaw gateway start"]
