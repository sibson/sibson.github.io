---
title: RedBeat 2.3.2
date: 2025-02-23
author: marc
layout: post
categories:
  - redbeat
---
[RedBeat](https://github.com/sibson/redbeat) is a [Celery Beat Scheduler](https://docs.celeryq.dev/en/stable/userguide/periodic-tasks.html) that stores the scheduled tasks and runtime metadata in [Redis](https://redis.io/). This is a bug fix release, and the first of the 2.3 series on PyPI.

  - Follow changes to the primary when using Sentinel, thanks @Niccolum
  - Static entries honour their stored `last_run_at`, thanks @kchamz
  - `redbeat_lock_key = None` now disables the lock, as documented, [#101](https://github.com/sibson/redbeat/issues/101), thanks @YiSang665

The full list is in the [changelog](https://github.com/sibson/redbeat/blob/main/CHANGES.txt).
