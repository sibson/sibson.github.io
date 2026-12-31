---
title: RedBeat 2.1.0
date: 2023-05-17
author: marc
layout: post
categories:
  - redbeat
---
[RedBeat](https://github.com/sibson/redbeat) is a [Celery Beat Scheduler](https://docs.celeryq.dev/en/stable/userguide/periodic-tasks.html) that stores the scheduled tasks and runtime metadata in [Redis](https://redis.io/). This release is mostly fixes to locking.

  - BREAKING, drop support for Python older than 3.8
  - Fix tasks running more than once when beat fails to get its lock at startup, [#238](https://github.com/sibson/redbeat/issues/238), [#208](https://github.com/sibson/redbeat/issues/208), thanks @Junzki, @nicklyra and @nigel-gott
  - Check the lock is still owned before releasing it, [#223](https://github.com/sibson/redbeat/issues/223), thanks @michaelbukachi
  - `RedBeatSchedulerEntry` accepts task options, thanks @anton-petrov

The full list is in the [changelog](https://github.com/sibson/redbeat/blob/main/CHANGES.txt).
