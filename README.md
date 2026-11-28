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
| [`graft-robotics`](https://graftrobotics.ai) | [`craigm26/antigravity-plugins`](https://github.com/craigm26/antigravity-plugins/tree/main/plugins/graft-robotics) (`git-subdir`) | Graft Robotics v0.5.0 deterministic ROS 2 pre-flight boundary, ISO 10218:2025 / EU 2023/1230 compliance suite, interactive Workbench MCP App, 19 MCP tools, 7 playbooks, 6-family Hand HAL, and Rust `graft-core` + MuJoCo 4.0.1 physics. |
| [`robot-md`](plugins/robot-md-full) | this repository | Connects a robot to Claude through its `ROBOT.md`. Bundles the `using-robot-md`, `bounded-embodiment` and `rrf-registry` skills, the `enable-dispatch` command, and the robot-md MCP server. The Claude plugin directory lists [plugins/robot-md](plugins/robot-md) instead: the same skills and commands without the MCP server, plus `/robot-md:connect-server` to add it yourself. Copies are kept in sync with their canonical sources by `scripts/sync-robot-md.sh` and CI. |
| [`bounded-embodiment`](plugins/bounded-embodiment) | this repository | Bundles the `bounded-embodiment` skill. It keeps AI-driven motion behind a gate, drafts envelopes for the integrator to decide, rehearses EV-03 and EV-10 in simulation with [bounded-embodiment-kit](https://github.com/RobotRegistryFoundation/bounded-embodiment), and prepares hardware commands for a person at the machine to run. Method v0.1 is a draft for comment, and a verdict is never a certification. |
| `market-validation` | [`craigm26/founder-skills`](https://github.com/craigm26/founder-skills/tree/main/plugins/market-validation) (`git-subdir`) | Cross-listed from `founder-skills`: multi-angle market research with live-URL verification, cited evidence pack, deck output, and build/integrate brief. |
| `build-options` | [`craigm26/founder-skills`](https://github.com/craigm26/founder-skills/tree/main/plugins/build-options) (`git-subdir`) | Cross-listed from `founder-skills`: divergent build options, weighted judge-panel decision matrix, and adversarial stress-test with kill criteria. |
| `prd` | [`craigm26/founder-skills`](https://github.com/craigm26/founder-skills/tree/main/plugins/prd) (`git-subdir`) | Cross-listed from `founder-skills`: self-clarifying Product Requirements Document generator. |
| `tasks` | [`craigm26/founder-skills`](https://github.com/craigm26/founder-skills/tree/main/plugins/tasks) (`git-subdir`) | Cross-listed from `founder-skills`: converts a PRD markdown file into a machine-verifiable `prd.json` task plan. |
