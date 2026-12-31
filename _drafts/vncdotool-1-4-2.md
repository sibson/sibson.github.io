---
title: vncdotool 1.4.2
date: 2026-09-06
author: marc
layout: post
categories:
  - vncdotool
---
[vncdotool](https://pypi.org/project/vncdotool) is a command line VNC client and library. The 1.4 series makes failures visible, `vncdo` now exits non-zero when a command fails or the connection drops, instead of hanging or reporting success.

  - BREAKING CHANGES
    - Exit codes now say what went wrong, check any script that reads them
    - `vnclog --forever` is renamed `--file-per-client`
    - Python 3.10 or later is required
  - `vnclog --capture-raw` records a session to attach to a bug report, without the password exchange, and `vncdo-replay` plays it back
  - Fix black captures from servers like TightVNC, [#90](https://github.com/sibson/vncdotool/issues/90)
  - Fix `vnclog` with password protected servers, [#272](https://github.com/sibson/vncdotool/issues/272)

The full list is in the [CHANGELOG](https://github.com/sibson/vncdotool/blob/main/CHANGELOG.md).
