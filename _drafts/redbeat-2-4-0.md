---
title: RedBeat 2.4.0
date: 2026-03-26
author: marc
layout: post
categories:
  - redbeat
---
[RedBeat](https://github.com/sibson/redbeat) is a [Celery Beat Scheduler](https://docs.celeryq.dev/en/stable/userguide/periodic-tasks.html) that stores the scheduled tasks and runtime metadata in [Redis](https://redis.io/). This release adds support for Redis credential providers.

  - Drop support for Python 3.8
  - Redis credential providers and other redis-py options can be set in `redbeat_redis_options`, thanks @alaminopu
  - `redis-cluster://` URLs use redis-py's own cluster client instead of redis-py-cluster
  - Fix the Sentinel connection being wrapped for retries, [#309](https://github.com/sibson/redbeat/pull/309), thanks @victorlane

The full list is in the [changelog](https://github.com/sibson/redbeat/blob/main/CHANGES.txt).
