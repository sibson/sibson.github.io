---
title: vncdotool 2.1.0
author: marc
layout: post
categories:
  - vncdotool
---
[vncdotool](https://pypi.org/project/vncdotool) is a CLI and Python library to automate and test anything that runs a VNC server. With 2.1 an AI agent can use it too: `vncdo-mcp` is an [MCP](https://modelcontextprotocol.io) server that lets an agent see and drive a desktop, and leave behind a script that replays without it.

There are a few breaking changes, listed below, check them before upgrading.

## Give an agent a desktop

The agent needs nothing installed on the machine it drives, only a VNC server to connect to. That covers virtual machines, hypervisor consoles and hardware with no other way in. For Claude Code, setup is one command:

```
claude mcp add vncdotool -- uvx --from 'vncdotool[mcp]' vncdo-mcp -s vncserver -C outputs --secret 'LOGIN=cmd:pass show lab/login'
```

Any other MCP client can start the same `uvx` command. The agent gets tools to click, drag, scroll, type, press keys and take screenshots, all on one connection.

  - Each click, drag, scroll or keypress waits for the screen to settle, then returns a screenshot, so the agent sees what its action did
  - Screenshots are scaled down to fit 1920x1080, and the agent's coordinates are mapped back, so a click lands where the model saw it. `--scale-down` changes the size
  - You choose the machine when you start the server, the agent can't pick another

## Passwords stay out of the chat

`--secret` declares a password by name, and says where to read it: an environment variable, a file, the OS keychain (with the `vncdotool[keyring]` extra) or a command like `pass` or `op`. The agent calls `type_secret` with the name, and never gets the value.

The one way back is the screen. A secret typed into a field that doesn't mask it will be in the next screenshot.

## Explore once, replay in CI

Paying a model to look at every screen on every CI run is slow and expensive. So each tool that acts also returns its step as a line of a `.vdo` script, the format `vncdo` already runs.

I tried it on a small login page, on a 2560x1440 desktop. These are the calls, and the `vdo` line each one returned:

| Tool call | `vdo` |
|---|---|
| `click(x=260, y=298)` | `click 1 260 298 stable 0.5` |
| `type(text="grace")` | `type grace stable 0.5` |
| `click(x=260, y=395)` | `click 1 260 395 stable 0.5` |
| `type_secret(name="LOGIN")` | `typesecret LOGIN stable 0.5` |
| `key(combo="enter")` | `key enter stable 0.5` |
| `screenshot(region=[0, 95, 640, 200], save="welcome.png")` | `rexpect welcome.png 0 95` |

Put those lines in `outputs/login.vdo`, under a first line of `scale-down auto`, and it's a test:

```
VNCDOTOOL_SECRET_LOGIN=... vncdo -s vncserver -C outputs login.vdo
```

No model, no API key. The replay took about 4 seconds and exits 0. With the wrong password the welcome screen never appears, and it exits 40. The script only holds the name `LOGIN`, so your laptop can read it from a password manager and CI from its own secrets.

## Or use the shell

An agent that only has a shell can use `vncdo` directly.

  - `--json` prints one object when the run ends: exit status, screen size, pointer, captures and what went wrong
  - `--scale-down auto`, or `VNCDOTOOL_SCALE_DOWN=auto` for every call, gives the same scaled screenshots and coordinates
  - `key` takes the names models like to send, `Return`, `Page_Down` or `ctrl+s`
  - The docs have an [llms.txt](https://vncdotool.readthedocs.io/en/latest/llms.txt)

If you have the choice, use MCP. In our [evals](https://github.com/sibson/vncdotool/blob/main/evals/RESULTS.md), Claude Haiku did five small browser tasks on a TigerVNC desktop, five times each. It finished 24 of 25 either way, but over MCP it averaged 19 seconds and $0.008 a task, against 30 seconds and $0.012 with the shell.

The [MCP guide](https://vncdotool.readthedocs.io/en/latest/mcp/) has the rest.

## Everything else

  - BREAKING CHANGES, see [Upgrading](https://vncdotool.readthedocs.io/en/latest/upgrading/)
    - `vncdo -i`/`--incremental-refreshes` is removed, it could save mostly black captures, closes [#201](https://github.com/sibson/vncdotool/issues/201)
    - `mouseDrag`'s `step` is now the number of steps, not pixels per step, closes [#616](https://github.com/sibson/vncdotool/issues/616)
    - `RFBClient.ardRequestCredentials` is renamed `requestCredentials`, and `vncdotool.command.VNCDoCLIClient` is gone
    - `vncdotool.command.TimeoutError` is gone, catch the builtin `TimeoutError`
    - TODO, only if #665 merges: `vnclog` listens on `127.0.0.1` by default, so other machines can't connect to it. To record from a viewer on another machine use `--bind 0.0.0.0`

  - `click`, `mousedown` and `mouseup` take a position, `click 1 640 400`
  - Add `dclick`, `scroll DIRECTION` and `pointer` commands, and `key KEY N` to repeat a key
  - `drag` takes 0.2 seconds whatever the distance, instead of 0.2 seconds per pixel
  - `typesecret` and `--secret` work in any `.vdo` script, closes [#615](https://github.com/sibson/vncdotool/issues/615)
  - `-C DIR` runs a script from the directory that holds it and its images
  - `expectScreen`, `captureScreen`, `stableScreen` and the other waits take `timeout=` from Python
  - Fix macOS Screen Sharing dropping the first few seconds of input, closes [#593](https://github.com/sibson/vncdotool/issues/593), thanks @Kolahzary for the report
  - Fix `api.connect()` clients stalling for good after one call timed out
  - Fix `vnclog -s` with a Unix socket, closes [#643](https://github.com/sibson/vncdotool/issues/643)
  - `--warp` of 0 or less is a usage error instead of a traceback, thanks @qixuancao
  - Docstring fixes, thanks @Beehtrix

The full list is in the [CHANGELOG](https://github.com/sibson/vncdotool/blob/main/CHANGELOG.md).
