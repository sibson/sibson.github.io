---
title: RedBeat 0.12.0
date: 2018-12-06
author: marc
layout: post
categories:
  - redbeat
---
[RedBeat](https://github.com/sibson/redbeat) is a [Celery Beat Scheduler](http://celery.readthedocs.org/en/latest/userguide/periodic-tasks.html) that stores the scheduled tasks and runtime metadata in [Redis](http://redis.io/). With this release beat can survive losing its connection to Redis.

  - Set `retry_period` to reconnect to Redis after a connection error or timeout, rather than terminate, thanks @az-wegift
  - Better Celery 4 support, thanks @az-wegift
  - Fix saving rrule schedules under Celery 3, thanks @noamkush

The full list is in the [changelog](https://github.com/sibson/redbeat/blob/main/CHANGES.txt).
