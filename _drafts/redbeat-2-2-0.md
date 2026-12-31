---
title: RedBeat 2.2.0
date: 2023-12-22
author: marc
layout: post
categories:
  - redbeat
---
[RedBeat](https://github.com/sibson/redbeat) is a [Celery Beat Scheduler](https://docs.celeryq.dev/en/stable/userguide/periodic-tasks.html) that stores the scheduled tasks and runtime metadata in [Redis](https://redis.io/). This release adds two more ways to connect to Redis.

  - Redis Cluster support, thanks @kkinder
  - SSL support with Redis Sentinel, thanks @cyberjunk

The full list is in the [changelog](https://github.com/sibson/redbeat/blob/main/CHANGES.txt).
