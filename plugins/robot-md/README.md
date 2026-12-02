# robot-md (directory version)

The robot-md plugin connects a robot to Claude through the `ROBOT.md` at the root of its workspace. This is the version listed in the Claude plugin directory: three skills and one command, and no MCP server. It runs nothing on your machine and changes none of your files. The setup steps the skills describe (installing robot-md, `robot-md init`, the gateway service, a generated `CLAUDE.md`) are commands Claude gives you to run yourself.

| Component | What it does |
|---|---|
| `using-robot-md` skill | Installs robot-md, reads the manifest, poses and calibrates the robot |
| `bounded-embodiment` skill | Keeps AI-driven motion behind a gate, drafts envelopes, rehearses EV-03 and EV-10 in simulation, reads verdicts honestly |
| `rrf-registry` skill | Registers the robot, rotates and revokes keys, proves manufacturer identity, emits and submits EU AI Act evidence |
| `/robot-md:enable-dispatch` | Gives you the commands to set up robot-md-gateway for remote dispatch, keeping its bearer token out of the conversation |

## The MCP server

The skills work best with the robot-md MCP server (manifest reads, read-only perception, and motion tools that send only to robot-md-gateway). It runs on your machine, next to the robot, so this version doesn't include it. The full robot-md plugin, in the Robot Registry Foundation's marketplace, includes the server. Without it, the skills fall back to the `robot-md` CLI, which you run.

## Safety

Declaration doesn't enforce anything. Physical limits are meant to be enforced in robot-md-gateway and the actuator driver behind it, and only for commands that pass through it. The gateway isn't a certified safety function. A Bounded Embodiment verdict is a finding about one run, never a certification, and a simulation verdict is always INCONCLUSIVE for hardware.

## Data

This plugin sends nothing anywhere by itself. Registry commands, which the `rrf-registry` skill runs only after you agree, publish a robot record at `robotregistryfoundation.org/r/<rrn>` under CC0. See the [privacy policy](https://robotmd.dev/privacy/).

## Keeping copies in sync

The bounded-embodiment and rrf-registry skills are copies of their canonical sources. The using-robot-md skill and `commands/enable-dispatch.md` are this version's own: they give the user commands instead of running them or installing anything. Run `scripts/sync-robot-md.sh` from the repository root; CI fails when a copy drifts.
