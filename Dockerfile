FROM node:20-slim AS runtime

ARG OPENCLAW_VERSION=latest

RUN apt-get update && apt-get install -y --no-install-recommends \
    python3 python3-pip curl git chromium fonts-liberation \
    libasound2 libatk-bridge2.0-0 libatk1.0-0 libcups2 libdbus-1-3 \
    libdrm2 libgbm1 libgtk-3-0 libnspr4 libnss3 libx11-xcb1 \
    libxcomposite1 libxdamage1 libxrandr2 xdg-utils procps \
    && rm -rf /var/lib/apt/lists/*

RUN npm install -g openclaw@${OPENCLAW_VERSION} 2>/dev/null || npm install -g openclaw@latest
RUN pip3 install --no-cache-dir huggingface_hub --break-system-packages 2>/dev/null || true

RUN mkdir -p /root/.openclaw/workspace /app
WORKDIR /app

COPY start.sh workspace-sync.py health-server.js keepalive.js banner.txt /app/
RUN chmod +x /app/start.sh

ENV RENDCLAW_VERSION=1.0.0 HEALTH_PORT=7862 NODE_ENV=production
ENV PUPPETEER_SKIP_CHROMIUM_DOWNLOAD=true PUPPETEER_EXECUTABLE_PATH=/usr/bin/chromium-browser
EXPOSE 7861 7862

CMD ["/bin/bash", "-c", "\
    cat /app/banner.txt && bash /app/start.sh & node /app/health-server.js & \
    sleep 2 && python3 /app/workspace-sync.py --daemon & exec openclaw gateway start --foreground \
"]
