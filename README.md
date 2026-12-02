# claude-code-plugins

Claude Code plugin marketplace for the [robot-md](https://robotmd.dev) ecosystem.

## Install

Inside Claude Code (defaults to `--scope user` — the recommended choice):

```
/plugin install robot-md --marketplace RobotRegistryFoundation/claude-code-plugins
```

On Claude Code before 2.1.275, add the marketplace first:

```
/plugin marketplace add RobotRegistryFoundation/claude-code-plugins
/plugin install robot-md
/reload-plugins
```

For a team-pinned install (`--scope project` on both commands), see the **Phase 1** table in the [robot-md plugin README](https://github.com/RobotRegistryFoundation/robot-md-mcp#claude-code-plugin--the-easiest-path).

After installing, launch Claude Code from a directory that contains a `ROBOT.md` at the root. Phase 2 of the plugin README walks through creating one with `robot-md init` if you don't have one yet.

To add the Bounded Embodiment skill from the same marketplace:

```
/plugin install bounded-embodiment@robotregistryfoundation
/reload-plugins
```

## Plugins

| Name | Source | What it does |
|---|---|---|
| [`robot-md`](plugins/robot-md-full) | this repository | Connects a robot to Claude through its `ROBOT.md`. Bundles the `using-robot-md`, `bounded-embodiment` and `rrf-registry` skills, the `enable-dispatch` command, and the robot-md MCP server. The Claude plugin directory lists [plugins/robot-md](plugins/robot-md) instead: the same skills without the MCP server, with a using-robot-md skill and enable-dispatch command that give the user commands to run instead of running or installing anything. Copies are kept in sync with their canonical sources by `scripts/sync-robot-md.sh` and CI. |
| [`bounded-embodiment`](plugins/bounded-embodiment) | this repository | Bundles the `bounded-embodiment` skill. It keeps AI-driven motion behind a gate, drafts envelopes for the integrator to decide, rehearses EV-03 and EV-10 in simulation with [bounded-embodiment-kit](https://github.com/RobotRegistryFoundation/bounded-embodiment), and prepares hardware commands for a person at the machine to run. Method v0.1 is a draft for comment, and a verdict is never a certification. |
| [`graft-robotics`](https://github.com/craigm26/robot-gate) | craigm26/robot-gate | Graft Robotics' robot-gate for Claude Code: a pre-flight check on each proposed move, signed ROBOT.md cells, signed change records and offline evidence packs. Software checks only; no PL or SIL. |
| [`market-validation`](https://github.com/craigm26/founder-skills/tree/main/plugins/market-validation) | craigm26/founder-skills | Checks whether there is a market for a product idea, with cited, live-verified web research. |
| [`build-options`](https://github.com/craigm26/founder-skills/tree/main/plugins/build-options) | craigm26/founder-skills | Picks what to build after a market is validated, with a scored decision matrix and kill criteria. |
| [`prd`](https://github.com/craigm26/founder-skills/tree/main/plugins/prd) | craigm26/founder-skills | Writes an implementation-ready product requirements document. |
| [`tasks`](https://github.com/craigm26/founder-skills/tree/main/plugins/tasks) | craigm26/founder-skills | Turns a PRD into a prd.json task plan with checkable acceptance criteria. |
