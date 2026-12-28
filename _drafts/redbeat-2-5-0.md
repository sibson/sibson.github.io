---
title: RedBeat 2.5.0
author: marc
layout: post
categories:
  - redbeat
---
[RedBeat](https://github.com/sibson/redbeat) is a [Celery Beat Scheduler](https://docs.celeryq.dev/en/stable/userguide/periodic-tasks.html) that stores the scheduled tasks and runtime metadata in [Redis](https://redis.io/). 2.5 is mostly about reliability: tasks run when they should, Sentinel and Cluster setups work better, and beat tells you what's wrong instead of dying with a traceback.

Check these before upgrading.

  - Python 3.11 and redis-py 4.5 or later are required
  - Beat won't start if [`redbeat_lock_timeout`](https://redbeat.readthedocs.io/en/latest/config/#redbeat_lock_timeout) isn't longer than `beat_max_loop_interval`, the defaults are fine
  - If you use Sentinel, check the [TLS](https://redbeat.readthedocs.io/en/latest/config/#redbeat_redis_use_ssl) and [timeout](https://redbeat.readthedocs.io/en/latest/config/#sentinel-support) settings
  - Set [`redbeat_redis_url`](https://redbeat.readthedocs.io/en/latest/config/#redbeat_redis_url) and `redbeat_redis_options`, falling back to the broker settings goes away in the first release after 2027-01-27

The highlights.

  - [`clear_schedule()`](https://redbeat.readthedocs.io/en/latest/tasks/#clearing-tasks) and [`from_name()`](https://redbeat.readthedocs.io/en/latest/tasks/#listing-tasks) to manage saved tasks
  - A report at startup if Redis is [configured to evict](https://redbeat.readthedocs.io/en/latest/config/#redis-requirements) RedBeat's keys, which silently stops tasks
  - Fixes for daily tasks running an hour late when the clocks go back, and "last Friday of the month" turning into every Friday

Thanks to @bensynapse, @Chorispora, @gavinwunz, @HardMax71, @makarovstas, @omarmohelal, @patrick-immometrica, @StayPirate and @yoch.

The full list is in the [changelog](https://github.com/sibson/redbeat/blob/main/CHANGES.txt).
