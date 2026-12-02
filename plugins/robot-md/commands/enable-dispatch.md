---
name: enable-dispatch
description: Explain how to enable remote HTTP dispatch for this ROBOT.md robot with robot-md-dispatcher. Gives the user the commands to run; runs nothing itself.
---

Remote dispatch is set up with `robot-md-dispatcher`, which writes bearer tokens to the user's disk. This version of the plugin runs nothing on the user's machine, so give the user the steps below and let them run each command themselves.

Tell the user, in this order:

1. `ROBOT.md` must exist at the workspace root. If it doesn't, `robot-md init` or `castor init` creates one.
2. They need `robot-md-dispatcher` 0.2.0 or newer; it is on PyPI (https://pypi.org/project/robot-md-dispatcher/), which says how to install it.
3. From the workspace root they run:
   ```
   robot-md-dispatcher init --yes --no-token-stdout
   ```
   It writes `bearers.yaml` (mode 0600), `.env` and `dispatch-test.sh`. The actuate-tier bearer token is in `bearers.yaml`; they read it there. `--no-token-stdout` keeps it out of the terminal and out of this conversation.
4. They start the dispatcher with:
   ```
   robot-md-dispatcher serve --bearers ./bearers.yaml --robot-md ./ROBOT.md
   ```
5. They add `bearers.yaml`, `.env` and `dispatch-test.sh` to `.gitignore`.

Don't run these commands for the user, even if asked: issuing credentials that can move hardware is the user's decision, made at their machine. Never read, echo or repeat the contents of `bearers.yaml` or `.env` in this conversation.
