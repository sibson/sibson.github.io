---
title: vncdotool 2.1.0
author: marc
layout: post
categories:
  - vncdotool
---
[vncdotool](https://pypi.org/project/vncdotool) is a CLI and Python library to automate and test anything that runs a VNC server. With 2.1.0 an AI agent can use it too, through `vncdo-mcp`, an [MCP](https://modelcontextprotocol.io) server that lets an agent see and drive a desktop, and leaves behind a script that replays without it.

The machine needs nothing installed, only a VNC server, so it works on virtual machines, hypervisor consoles and hardware with no other way in. For Claude Code, setup is one command:

```
claude mcp add vncdotool -- uvx --from 'vncdotool[mcp]' vncdo-mcp -s vncserver -C outputs --secret 'LOGIN=cmd:pass show lab/login'
```

## Explore once, replay in CI

Paying a model to look at every screen on every CI run is slow and expensive. So each time the agent clicks or types, it also gets that step back as a line of a `vncdo` script. Ask it to log in to a web page and save the steps, and you have a test:

```
downscale 1920x1080
click 1 576 666 stable 0.5
type tomsmith stable 0.5
click 1 576 760 stable 0.5
typesecret LOGIN stable 0.5
key enter stable 0.5
rexpect welcome.png 230 440
```

Replaying it takes about 4 seconds, with no model or API key:

```
VNCDOTOOL_SECRET_LOGIN=... vncdo --video login.webm -s vncserver -C outputs login.vdo
```

The agent and the script only know the password as `LOGIN`, though it can still show up in a screenshot if the field doesn't mask it. `--video` is new too, and records the run so you can see what went wrong when it fails.

The [MCP guide](https://vncdotool.readthedocs.io/en/latest/mcp/) has the rest. If your agent only has a shell, point it at [llms.txt](https://vncdotool.readthedocs.io/en/latest/llms.txt) and it can use `vncdo` directly.

## Type checked Python

The Python library now ships its type annotations, so your editor can complete commands, and mypy or pyright can catch a typo before you connect to anything:

```
check.py:5: error: "ThreadedVNCClientProxy" has no attribute "keyPres"; maybe "keyPress"?  [attr-defined]
```

## Before you upgrade

A few things break, [Upgrading](https://vncdotool.readthedocs.io/en/latest/upgrading/) has the full list and what to do about each.

  - `vncdo -i`/`--incremental-refreshes` is removed
  - Pixels the server never sent are green instead of black, so some reference images need capturing again
  - `vnclog` only listens on `127.0.0.1` by default, use `--bind 0.0.0.0` for the old behaviour
  - Python code that subclasses the client, or calls `mouseDrag` with a `step`, may need changes

Thanks to @ashishdhillon, @qixuancao, @Kolahzary, @Beehtrix and @jeeth-kataria for their fixes, tests and docs. Everything else is in the [CHANGELOG](https://github.com/sibson/vncdotool/blob/main/CHANGELOG.md).
