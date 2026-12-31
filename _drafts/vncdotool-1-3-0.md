---
title: vncdotool 1.3.0
date: 2026-04-03
author: marc
layout: post
categories:
  - vncdotool
---
[vncdotool](https://pypi.org/project/vncdotool) is a command line VNC client and library. This release supports Python 3.12 and drops 3.7. Thanks again to @pmhahn, who did much of the work.

  - Fix mouse dragging and improve special key handling, thanks @pmhahn
  - `captureScreen` accepts an image format, thanks @erjiang
  - `typefile` and `pastefile` read stdin when given `-`, thanks @dromie
  - `keyPress` accepts `minus` for a literal `-`, thanks @astro-angelfish
  - Use cryptography instead of pycryptodomex, thanks @geofft

The full list is in the [CHANGELOG](https://github.com/sibson/vncdotool/blob/main/CHANGELOG.md).
