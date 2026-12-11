# copytrade-deploy
Public launcher only (no app code, no secrets). Render builds this; build.sh clones the private tethegamer/copytrade-bot repo with a read-only deploy key stored in the DEPLOY_KEY env var.
To ship a change: push to copytrade-bot, then set APP_REF in render.yaml to the new commit SHA and push here (auto-deploys).
