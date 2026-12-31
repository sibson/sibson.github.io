---
title: vncdotool 2.1.0
author: marc
layout: post
categories:
  - vncdotool
---
[vncdotool](https://pypi.org/project/vncdotool) is a CLI and Python library to automate and test anything that runs a VNC server. With 2.1.0 an AI agent can use it too, through AI friendly `vncdo` options or the new `vncdo-mcp`, an [MCP](https://modelcontextprotocol.io) server that lets an agent see and drive a desktop, and leave behind a script that replays without it. For Python users, the library now ships its type annotations.

There are a few breaking changes, listed below, check them before upgrading.

## Give an agent a desktop

The agent needs nothing installed on the machine it drives, only a VNC server to connect to. That covers virtual machines, hypervisor consoles and hardware with no other way in. For Claude Code, setup is one command:

```
claude mcp add vncdotool -- uvx --from 'vncdotool[mcp]' vncdo-mcp -s vncserver -C outputs --secret 'LOGIN=cmd:pass show lab/login'
```

Any other MCP client can start the same `uvx` command. The agent gets tools to click, drag, scroll, type, press keys and take screenshots, all on one connection.

  - Any click, drag, scroll or keypress can wait for the screen to settle and return a screenshot, so the agent sees what its action did
  - Screenshots are scaled down to reduce context usage, and the agent's coordinates are mapped back, so a click lands where the model saw it. They fit 1920x1080 by default, `--downscale=1280x800` changes the size
  - You choose the target machine when you start the server, the agent can't pick another

## Passwords stay out of the chat

`--secret` declares a password by name, and says where to read it: an environment variable, a file, the OS keychain (with the `vncdotool[keyring]` extra) or a command like `pass` or `op`. The agent calls `type_secret` with the name, and never gets the value.

The agent can still see it on the screen, though, because a secret typed into a field that doesn't mask it will be in the next screenshot.

## Explore once, replay in CI

Paying a model to look at every screen on every CI run is slow and expensive. So each tool that acts also returns its step as a line of a `.vdo` script, the format `vncdo` already runs.

Here it is on the login page of [The Internet](https://github.com/saucelabs/the-internet), a practice site, on a 2560x1440 desktop. These are the calls, and the `vdo` line each one returned:

| Tool call                                                      | `vdo`                         |
| -------------------------------------------------------------- | ----------------------------- |
| `click(x=576, y=666, stable=0.5)`                              | `click 1 576 666 stable 0.5`  |
| `type(text="tomsmith", stable=0.5)`                            | `type tomsmith stable 0.5`    |
| `click(x=576, y=760, stable=0.5)`                              | `click 1 576 760 stable 0.5`  |
| `type_secret(name="LOGIN", stable=0.5)`                        | `typesecret LOGIN stable 0.5` |
| `key(combo="enter", stable=0.5)`                               | `key enter stable 0.5`        |
| `screenshot(region=[230, 440, 1050, 200], save="welcome.png")` | `rexpect welcome.png 230 440` |

Put those lines in `outputs/login.vdo`, under a first line of `downscale 1920x1080`, and it's a test:

```
VNCDOTOOL_SECRET_LOGIN=... vncdo -s vncserver -C outputs login.vdo
```

The replay doesn't need a model or an API key, and here it took about 4 seconds and exited 0. With the wrong password the welcome screen never appears, and it exits 40 once the wait times out, after a minute unless you set `-t`. The script only holds the name `LOGIN`, so your laptop can read it from a password manager and CI from its own secrets.

## Watch what happened

When a CI run fails, an exit code and a log rarely say why. `--video` records the screen for the whole run, as a WebM file your browser can play:

```
VNCDOTOOL_SECRET_LOGIN=... vncdo --video login.webm -s vncserver -C outputs login.vdo
```

A red ring marks the pointer, and fills when a button is pressed. A failed run keeps the video up to that point, so you can see what was on the screen when an `rexpect` timed out. With `-C`, the last screen it compared is saved too, here as `outputs/welcome-actual.png`, next to the reference it didn't match. Over MCP the agent gets a `video` tool to start and stop a recording, just ask it to at the start of the task.

As with screenshots, a password typed into a field that doesn't mask it will be in the video. The [`--video` docs](https://vncdotool.readthedocs.io/en/latest/vncdo/#-video) cover file sizes and frame rate.

To see what the agent tried, start `vncdo-mcp` with `--session-log session.jsonl`. It adds a line of JSON for each tool call, with its arguments, result and how long it took:

```
{"time": "2026-12-28T04:26:24.097Z", "seqno": 5, "tool": "type_secret", "arguments": {"name": "LOGIN", "stable": 0.5}, "ok": true, "result": {"stable": true, "vdo": "typesecret LOGIN stable 0.5"}, "duration_ms": 605}
```

A secret is in the log only by name, but anything sent with plain `type` is there as typed.

## Or use the shell

An agent that only has a shell can use `vncdo` directly.

  - `--json` prints one object when the run ends: exit status, screen size, pointer, captures and what went wrong
  - `--downscale 1920x1080`, or `VNCDOTOOL_DOWNSCALE=1920x1080` for every call, gives the same scaled screenshots and coordinates
  - `key` takes the names models like to send, `Return`, `Page_Down` or `ctrl+s`
  - [llms.txt](https://vncdotool.readthedocs.io/en/latest/llms.txt) provides more usage hints specific to AI harnesses

If you have the choice, use MCP. In our [evals](https://github.com/sibson/vncdotool/blob/main/evals/RESULTS.md), Claude Haiku did 11 small browser tasks on a TigerVNC desktop, twice each. The baseline is Anthropic's own computer use tool on the plain API, running inside the desktop instead of over VNC. `vncdo-mcp` is there twice, because Claude Code's own prompt adds to the cost of every request:

| Surface      | Runs through | Tasks done | Model requests per task | Median time | Cost per task |
| ------------ | ------------ | ---------- | ----------------------- | ----------- | ------------- |
| `vncdo-mcp`  | plain API    | 22 of 22   | 4.4                     | 8 seconds   | $0.0015       |
| Computer use | plain API    | 22 of 22   | 4.4                     | 11 seconds  | $0.0015       |
| `vncdo-mcp`  | Claude Code  | 22 of 22   | 4.5                     | 9 seconds   | $0.0063       |
| `vncdo`      | Claude Code  | 22 of 22   | 8.2                     | 14 seconds  | $0.0095       |

On the plain API, MCP matches the built-in tool on requests and cost. Inside Claude Code, it needs about half as many requests as the shell.

The [MCP guide](https://vncdotool.readthedocs.io/en/latest/mcp/) has the rest.

## Type checked Python

The Python library now ships its type annotations, so your editor can complete the commands on a client, and mypy or pyright can catch a mistake before you connect to anything. Take this script, with a string for a coordinate, a typo and an argument that 2.0 removed:

```python
from vncdotool import api

with api.connect("vncserver") as client:
    client.mouseMove("100", 200)
    client.keyPres("enter")
    client.expectScreen("login.png", maxrms=10)
```

mypy finds all three:

```
check.py:4: error: Argument 1 has incompatible type "str"; expected "int"  [arg-type]
check.py:5: error: "ThreadedVNCClientProxy" has no attribute "keyPres"; maybe "keyPress"?  [attr-defined]
check.py:6: error: Unexpected keyword argument "maxrms"  [call-arg]
```

If you already run a type checker, it may report mistakes in your vncdotool calls that it couldn't see before. The [type checking docs](https://vncdotool.readthedocs.io/en/latest/library/#type-checking) cover subclassing the client.

## Before you upgrade

These are the changes most likely to break a script, [Upgrading](https://vncdotool.readthedocs.io/en/latest/upgrading/) has them all and what to do about each.

  - `vncdo -i`/`--incremental-refreshes` is removed, it could save mostly black captures
  - Pixels the server never sent are green instead of black, so a reference image with a gap in it needs capturing again
  - `vnclog` listens on `127.0.0.1` by default, use `--bind 0.0.0.0` to record from a viewer on another machine
  - On macOS Screen Sharing, `meta-x` now reaches the Mac as Option-x instead of typing a plain `x`
  - From Python, the client `api.connect()` returns has only the commands it declares, so a command from your own client class needs declaring with `api.blocking`
  - From Python, `mouseDrag`'s `step` is now the number of steps, and key and mouse methods on `VNCDoToolClient` return a Deferred. `api.connect()` callers don't need to change for the Deferred

Thanks to @ashishdhillon for the fix to clicks sent without a position, @qixuancao for catching bad `--warp` values and server addresses before connecting, @Kolahzary for getting Screen Sharing tests running on macOS, and @Beehtrix and @jeeth-kataria for improving the docs.

The full list is in the [CHANGELOG](https://github.com/sibson/vncdotool/blob/main/CHANGELOG.md).
