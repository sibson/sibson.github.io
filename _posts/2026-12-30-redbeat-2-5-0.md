---
title: RedBeat 2.5.0
author: marc
layout: post
categories:
  - redbeat
---
RedBeat 2.5.0 is mostly a bug fix release, focused on making Sentinel and Cluster setups work better, along with some task scheduling fixes and better error handling. As a reminder, [RedBeat](https://github.com/sibson/redbeat) is a [Celery Beat Scheduler](https://docs.celeryq.dev/en/stable/userguide/periodic-tasks.html) that stores its schedule in [Redis](https://redis.io/)/[Valkey](https://valkey.io/), so it starts fast even with a large task count. 

Some things to watch out for when upgrading:

  - Python 3.11 and redis-py 4.5 or later are required
  - To avoid broken configurations, beat won't start if [`redbeat_lock_timeout`](https://redbeat.readthedocs.io/en/latest/config/#redbeat_lock_timeout) isn't longer than `beat_max_loop_interval`. The defaults are fine.
  - If you use Sentinel, check the [TLS](https://redbeat.readthedocs.io/en/latest/config/#redbeat_redis_use_ssl) and [timeout](https://redbeat.readthedocs.io/en/latest/config/#sentinel-support) settings
  - Ensure you are using [`redbeat_redis_url`](https://redbeat.readthedocs.io/en/latest/config/#redbeat_redis_url) and `redbeat_redis_options`, rather than relying on the fallback broker settings, as the fallback will go away.

This release closes 11 reported issues, the oldest open since 2018, and brings the backlog of ancient bugs down to 3.

Thanks to @yoch for the clock change fix, @Chorispora for the "last Friday" fix, @patrick-immometrica for the Sentinel and Cluster fixes, @omarmohelal for a clean exit when beat can't get its lock, @HardMax71, @makarovstas and @StayPirate for fixes to startup and config handling, @gavinwunz for testing on Python 3.14 and 3.15, and @bensynapse for the docs on changing saved schedules.

The full list is in the [RedBeat changelog](https://github.com/sibson/redbeat/blob/main/CHANGES.txt).