FROM docker.io/library/node:26.15.1-alpine@sha256:5f34ae846dc28d3666d2929d94301a3cf79ca946c36f467525ee869dfb171e33

# This application has no npm runtime dependencies and invokes node directly.
RUN apk upgrade --no-cache \
    && rm -rf /usr/local/lib/node_modules/npm /opt/yarn* \
    && rm -f /usr/local/bin/npm /usr/local/bin/npx /usr/local/bin/yarn /usr/local/bin/yarnpkg

WORKDIR /app
ENV NODE_ENV=production
ENV HOST=0.0.0.0
ENV PORT=8090
ENV DATA_DIR=/data

COPY package.json state-store.js server.js index.html styles.css app.js career-ops-sources.js ./

COPY modules ./modules

EXPOSE 8090
VOLUME ["/data"]
CMD ["node", "server.js"]
