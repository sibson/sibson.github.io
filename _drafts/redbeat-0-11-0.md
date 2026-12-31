---
title: RedBeat 0.11.0
date: 2017-10-18
author: marc
layout: post
categories:
  - redbeat
---
[RedBeat](https://github.com/sibson/redbeat) is a [Celery Beat Scheduler](http://celery.readthedocs.org/en/latest/userguide/periodic-tasks.html) that stores the scheduled tasks and runtime metadata in [Redis](http://redis.io/). This release adds recurrence rules and Redis Sentinel support.

  - SECURITY, the password is now redacted when logging the Redis URL
  - Recurrence rule (rrule) schedules, thanks Aric Huang
  - Redis Sentinel support, thanks Arthur Lutz

The full list is in the [changelog](https://github.com/sibson/redbeat/blob/main/CHANGES.txt).
