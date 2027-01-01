---
title: vncdotool 2.1.0
author: marc
layout: post
categories:
  - vncdotool
---
vncdotool 2.1.0 lets an AI agent see and drive a desktop, through a new [MCP](https://modelcontextprotocol.io) server called `vncdo-mcp`. As a reminder, [vncdotool](https://github.com/sibson/vncdotool) is a CLI and Python library to automate and test anything that runs a VNC server, so that covers virtual machines, hypervisor consoles and hardware with no other way in.

As it works, the agent gets each step back as a line of a `vncdo` script, so what it worked out once can be replayed in CI without a model. Passwords can be typed by name, so the agent never gets the value, and `--video` records a run so you can see what went wrong. The [MCP guide](https://vncdotool.readthedocs.io/en/latest/mcp/) shows how to set it up.

The Python library also ships its type annotations now, so your editor, mypy or pyright can catch a mistake before you connect to anything.

Some things to watch out for when [upgrading](https://vncdotool.readthedocs.io/en/latest/upgrading/):

  - `vncdo -i`/`--incremental-refreshes` is removed
  - Pixels the server never sent are green instead of black, so some reference images need capturing again
  - `vnclog` only listens on `127.0.0.1` by default, use `--bind 0.0.0.0` for the old behaviour
  - Python code that subclasses the client, or calls `mouseDrag` with a `step`, may need changes

Thanks to @ashishdhillon for the fix to clicks sent without a position, @qixuancao for catching bad options and server addresses early, @Kolahzary for getting Screen Sharing tests running on macOS, and @Beehtrix and @jeeth-kataria for improving the docs.

The full list is in the [CHANGELOG](https://github.com/sibson/vncdotool/blob/main/CHANGELOG.md).
