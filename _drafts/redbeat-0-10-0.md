---
title: RedBeat 0.10.0
date: 2017-05-10
author: marc
layout: post
categories:
  - redbeat
---
[RedBeat](https://github.com/sibson/redbeat) is a [Celery Beat Scheduler](http://celery.readthedocs.org/en/latest/userguide/periodic-tasks.html) that stores the scheduled tasks and runtime metadata in [Redis](http://redis.io/). This release adds support for Celery 4 and Python 3.

  - Minor breaking changes from a reworked API, test before deploying
  - Python 3 support, thanks Christopher Arndt
  - Improved configuration handling across Celery 3 and 4, thanks Jannis Leidel

The full list is in the [changelog](https://github.com/sibson/redbeat/blob/main/CHANGES.txt).
