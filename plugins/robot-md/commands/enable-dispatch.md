---
name: enable-dispatch
description: Explain how to enable remote HTTP dispatch for this ROBOT.md robot with robot-md-gateway. Gives the user the commands to run; runs nothing itself.
---

Remote dispatch goes through `robot-md-gateway`, which writes bearer tokens to the user's disk. (It replaced `robot-md-dispatcher`, which is now a deprecated package that only pulls in the gateway.) This version of the plugin runs nothing on the user's machine, so give the user the steps below and let them run each command themselves.

Tell the user, in this order:

1. `ROBOT.md` must exist at the workspace root. If it doesn't, `robot-md init` creates one.
2. They need `robot-md-gateway`; it is on PyPI (https://pypi.org/project/robot-md-gateway/), which says how to install it. On a robot that runs it as a service, `robot-md install-gateway` sets that up instead, and the steps below don't apply.
3. From the workspace root they run:
   ```
   robot-md-gateway init --yes
   ```
   It writes `bearers.yaml`, `.env` and `dispatch-test.sh`, and prints the actuate-tier token once in their terminal. They keep it there; it doesn't belong in this conversation.
4. They start the gateway as the package's README says for their version.
5. They add `bearers.yaml`, `.env` and `dispatch-test.sh` to `.gitignore`.

Don't run these commands for the user, even if asked: issuing credentials that can move hardware is the user's decision, made at their machine. Never read, echo or repeat the contents of `bearers.yaml` or `.env` in this conversation, and if the user pastes a token, tell them to rotate it.
