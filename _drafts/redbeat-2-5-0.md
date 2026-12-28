---
title: RedBeat 2.5.0
author: marc
layout: post
categories:
  - redbeat
---
[RedBeat](https://github.com/sibson/redbeat) is a [Celery Beat Scheduler](https://docs.celeryq.dev/en/stable/userguide/periodic-tasks.html) that stores the scheduled tasks and runtime metadata in [Redis](https://redis.io/). 2.5 is mostly about reliability: tasks that ran at the wrong time, Sentinel and Cluster setups that didn't quite work, and beat telling you what's wrong instead of dying with a traceback.

Check these before upgrading.

  - Python 3.11 or later and redis-py 4.5 or later are required, Python 3.14 and 3.15 are supported, thanks @gavinwunz
  - Beat won't start if `redbeat_lock_timeout` isn't longer than `beat_max_loop_interval`, since it could lose its lock while sleeping. The defaults are fine, closes [#92](https://github.com/sibson/redbeat/issues/92)
  - With Sentinel, `broker_use_ssl = True` now turns on TLS for RedBeat too, set `redbeat_redis_use_ssl = False` if your Redis doesn't use it
  - With Sentinel and redis-py older than 8.0, set `socket_timeout`, or beat can hang when the master freezes. RedBeat logs a warning if it's missing
  - Falling back to `broker_url` and `broker_transport_options` still works, but goes away in the first release after 2027-01-27. Set `redbeat_redis_url` and `redbeat_redis_options` instead, see [#322](https://github.com/sibson/redbeat/issues/322)

What's new.

  - `clear_schedule(app)` removes every entry saved at runtime and leaves `beat_schedule` alone, closes [#98](https://github.com/sibson/redbeat/issues/98)
  - `RedBeatSchedulerEntry.from_name()` loads an entry by its task name, closes [#232](https://github.com/sibson/redbeat/issues/232), thanks @bensynapse
  - Beat reports at startup when Redis is configured to evict RedBeat's keys, which silently stops tasks, see [#291](https://github.com/sibson/redbeat/issues/291)
  - Celery's own `sentinel://` URLs work in `redbeat_redis_url`, closes [#199](https://github.com/sibson/redbeat/issues/199)
  - Sentinel connections are reused instead of opening a new one for nearly every command, closes [#374](https://github.com/sibson/redbeat/issues/374), thanks @patrick-immometrica
  - Fix `redis-cluster://` URLs failing at startup, and removed tasks that kept running with `'cluster': True`, closes [#373](https://github.com/sibson/redbeat/issues/373), thanks @patrick-immometrica
  - Fix daily tasks running an hour late on the day the clocks go back, closes [#349](https://github.com/sibson/redbeat/issues/349), thanks @yoch
  - Fix "last Friday of the month" turning into every Friday after a reload, thanks @Chorispora
  - Fix `redbeat_redis_options` being ignored with namespaced settings, which Django projects often use, closes [#347](https://github.com/sibson/redbeat/issues/347), thanks @makarovstas
  - Beat logs an error and exits 1 when it can't get its lock or loses it, instead of a traceback, closes [#230](https://github.com/sibson/redbeat/issues/230) and [#285](https://github.com/sibson/redbeat/issues/285), thanks @omarmohelal
  - Fix `generate_key()` and importing RedBeat under another scheduler raising `AttributeError`, closes [#342](https://github.com/sibson/redbeat/issues/342) and [#345](https://github.com/sibson/redbeat/issues/345), thanks @HardMax71 and @StayPirate

The full list is in the [changelog](https://github.com/sibson/redbeat/blob/main/CHANGES.txt), and the docs are on [Read the Docs](https://redbeat.readthedocs.io/en/latest/).
