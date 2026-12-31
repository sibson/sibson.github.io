---
title: RedBeat 2.4.2
date: 2026-07-26
author: marc
layout: post
categories:
  - redbeat
---
[RedBeat](https://github.com/sibson/redbeat) is a [Celery Beat Scheduler](https://docs.celeryq.dev/en/stable/userguide/periodic-tasks.html) that stores the scheduled tasks and runtime metadata in [Redis](https://redis.io/). The 2.4 series adds more ways to log in to Redis. If you're on 2.4.1, upgrade, as broker settings such as `visibility_timeout` could crash beat at startup.

  - Drop support for Python 3.8
  - Redis credential providers, thanks @alaminopu, and with Sentinel, thanks @rainsville
  - Redis usernames with Sentinel, thanks @rosszm
  - Fix the Sentinel connection being wrapped for retries, [#309](https://github.com/sibson/redbeat/pull/309), thanks @victorlane
  - Falling back to `broker_url` and `broker_transport_options` is deprecated, set `redbeat_redis_url` and `redbeat_redis_options` instead

The full list is in the [changelog](https://github.com/sibson/redbeat/blob/main/CHANGES.txt).
