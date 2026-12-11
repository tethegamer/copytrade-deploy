#!/usr/bin/env bash
# Pulls the private tethegamer/copytrade-bot repo with a read-only deploy key (DEPLOY_KEY env var on Render), then installs it.
set -euo pipefail
umask 077
printf '%s\n' "$DEPLOY_KEY" > /tmp/deploy_key
rm -rf app
export GIT_SSH_COMMAND="ssh -i /tmp/deploy_key -o StrictHostKeyChecking=accept-new -o UserKnownHostsFile=/tmp/known_hosts"
if [ -n "${APP_REF:-}" ]; then
  mkdir app && git -C app init -q && git -C app remote add origin git@github.com:tethegamer/copytrade-bot.git
  git -C app fetch -q --depth 1 origin "$APP_REF" && git -C app checkout -q FETCH_HEAD
else
  git clone -q --depth 1 -b main git@github.com:tethegamer/copytrade-bot.git app
fi
rm -f /tmp/deploy_key
git -C app rev-parse HEAD > app/.build-sha
cd app && npm ci --omit=dev
