---
title: RedBeat 0.13.0
date: 2019-04-15
author: marc
layout: post
categories:
  - redbeat
---
[RedBeat](https://github.com/sibson/redbeat) is a [Celery Beat Scheduler](http://celery.readthedocs.org/en/latest/userguide/periodic-tasks.html) that stores the scheduled tasks and runtime metadata in [Redis](http://redis.io/). This release adds support for redis-py 3.

  - Support redis-py 3, see [#108](https://github.com/sibson/redbeat/pull/108) for dependency issues, thanks @noamkush
  - Wheels are now published on PyPI, thanks @noamkush

The full list is in the [changelog](https://github.com/sibson/redbeat/blob/main/CHANGES.txt).
