Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B6B82606A69E
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 06:27:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IeSJYfG4
Received: by kanga.kvack.org (Postfix)
	id BEA5F6B05B6; Tue,  1 Dec 2026 01:27:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B9ACC6B05B7; Tue,  1 Dec 2026 01:27:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A63536B05B8; Tue,  1 Dec 2026 01:27:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 3E1E16B05B6
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 01:27:43 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id C0AB2120D6F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 06:27:42 +0000 (UTC)
X-FDA: 85494433164.28.F91B4E1
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by imf25.hostedemail.com (Postfix) with ESMTP id 0FA1EA000B
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 06:27:40 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=IeSJYfG4;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf25.hostedemail.com: domain of 32mgOawkKCEUwluno1hunnvvnsl.jvtspu14-ttr2hjr.vyn@flex--penghuang.bounces.google.com designates 74.125.82.199 as permitted sender) smtp.mailfrom=32mgOawkKCEUwluno1hunnvvnsl.jvtspu14-ttr2hjr.vyn@flex--penghuang.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796106461;
	b=ve90u5nATMkZ4c0UI02eCsKoydyle+cPdLsYX5mIhXZ4ak8VP3AL6ShCkFtpOISkU2k4K7
	ZNrXQjdckpRekivHZhHPQ1kCeIXZSvWaYpJETUPnNrZe5CyZYYxAdS+8IW9A2jxEwBBq8/
	J41a/ACsHwJz65kOm7dAgkMWlwniCAk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796106461;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=gaAdMvsQJ+ltnMOeIcImOwzh1HYapS4i4XHJCw+1vQI=;
	b=0myq74Ta+Q/zpTrmBOGbreH1KftGgJdnYg/D/mIRzGu7LiuHyTncqxCwtGpB0mfVtYnZPR
	ZE2cdH7qxh1iKPvwUJheGVe0L6KYxPWOxB8VdonLR1JQyoluAuD7HS5P9ys+T1Z8QYW1fw
	qhLMrV8dDV+cfyfyNrV58tT4tdWO84w=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=IeSJYfG4;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf25.hostedemail.com: domain of 32mgOawkKCEUwluno1hunnvvnsl.jvtspu14-ttr2hjr.vyn@flex--penghuang.bounces.google.com designates 74.125.82.199 as permitted sender) smtp.mailfrom=32mgOawkKCEUwluno1hunnvvnsl.jvtspu14-ttr2hjr.vyn@flex--penghuang.bounces.google.com
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38355b03cb8so10511012eec.0
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 22:27:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796106459; x=1796711259; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gaAdMvsQJ+ltnMOeIcImOwzh1HYapS4i4XHJCw+1vQI=;
        b=IeSJYfG4wAzQbn1cC3fXLR71ejThHbab1Q/EFlwFuA/w36ABNc1fpZq3tXtPJ+4GYU
         d2Efdf8p7+6cxYfzrEPM636+q0dmkgYzNxT4sbfBR3tOm0Iq22V4BfMwunylU/2A0MBl
         SHiTgwxqm5i4lQWYlxEZ4It5EMC9xOw/NSQyVqinql4xbldhz2MrbIAK+p527iMqtxvb
         0utCOjJyHqjdpYST5edgWyu56Z/MY+hXgzhhej3r93k5GbMGGdt2v39NcTAN6g5qI0Jl
         tfAMuCio6uUluI3h2DXZy8pdRoWNMkIZJ5N8TGYsks72zOo6oJxD6ASj6eOfw+qqUO8v
         VfTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796106459; x=1796711259;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gaAdMvsQJ+ltnMOeIcImOwzh1HYapS4i4XHJCw+1vQI=;
        b=Y4zroQIMM885l7Fd8IJ9HXNujCy+72Cn+DOz3EnjLYxhuRqR1rCPnejeuwdAFXt69p
         9kl4E6aLM6dCVwW0VQJizxaTfuYdXE70UELdwVAkCN4sqgPiu/0PGS95gCdHUmbq5NLP
         jrTRY7+8RYWG0Lz+OuFbJBRpjnmd4+ENYu3P3SNf3jPLzo2/yodjWweztXjmt4zuMOQR
         1u25RePxMl6RgkfgH5j40+DisuCag5y6enqBHn2eviBSp76GA/zI8Yl2n9Q6WTUzhkLs
         UbO1R6afux4DTe19TLUczaIgevYEz0cM++4bysXtczhaB4OuBO/boj3oWmmKWtq42ohG
         tCGw==
X-Forwarded-Encrypted: i=1; AL+hErEq/8Y+Y/qatr1BMINLZ+1vTEqn21bFoWVpIEAlic/ols9jpevwKRKgSdZs1rUOQ2Qxe/goU9lfeQ==@kvack.org
X-Gm-Message-State: APuU4Z8Vyg1Y8ePt1L55xbZJHvFA/IiN9LILCO00K3Wf52PwLYRkzXiN
	JguLDeVvVYP6lpyxVyIaoTScAQ9PDj4Uk3gNVkstcQ2afsXff8+68bE5Ne7p97xxFR8R+TDqG9B
	sx4aWwRUXB7BXKtj79Q==
X-Received: from dlbpv3.prod.google.com ([2002:a05:7023:903:b0:199:f7f6:16f2])
 (user=penghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:701b:2810:b0:192:74cf:1db2 with SMTP id a92af1059eb24-1b5568650b5mr30814912c88.11.1796106458991;
 Mon, 30 Nov 2026 22:27:38 -0800 (PST)
Date: Mon, 30 Nov 2026 22:27:27 -0800
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201062738.1047159-1-penghuang@google.com>
Subject: [RFC PATCH v2 0/6] rwsem: priority boost for holders blocking
 high-priority waiters
From: Peng Huang <penghuang@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Will Deacon <will@kernel.org>, Boqun Feng <boqun@kernel.org>, Juri Lelli <juri.lelli@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>
Cc: Waiman Long <longman@redhat.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	John Stultz <jstultz@google.com>, Suren Baghdasaryan <surenb@google.com>, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, Peng Huang <penghuang@google.com>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, 
	linux-rt-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: iguf44f873j583i8ydwm7rdc4eqz1ipo
X-Rspamd-Queue-Id: 0FA1EA000B
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-21.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796106460-145354
X-HE-Meta: U2FsdGVkX1/0lwVYXB3aWACESkFHBmq4BokdxIRmgues8/DvCi1cxqc2qugZ7LcrN+y6vOxp8S7xDXmqPM+lVDI8mDd9Obrsukn230pudR183MmLxkokGmW0YTMFcRrM7vpC+r28sFKPt9S+wMndsrCx+bIQ8AjiQREDSHR1LbtHWD2OCE0qKc6oDfKDyuRhG9qj/7Fgn2uXTgpbiCet5bOlxpfA7IFjgsVjpObK1dQIt/FXYvpugR4RNYIf/Y6xFma/IQlCVeWINOKQ3V8CNyu94ArStqKjzT6zL/eQGizn1aXgyKS9qY9Iv8Bpy8A69m/bscV4KOWgLM5Y2zc0lYWCg/40MFyVuFjMMzLvjnxJx9RIpt+Xvoag1QHvNDdPT/PMBNGJ3RW25JHdJVojh3dvYaVjqp7suJVkDL0/40JGP7KBWQLEKCONiCEuxKLlqzLGAQiDLie0n/P1Tfpu5LMdloh4azsIVgz1yHH/a9mfitpOGfCEUCV2+EUvW3ftuosj1XAG+hyCJzh4i2jo6/oPW5Sua9BkdbYHP9G6Jo5JiomQ0k9UT0m2DfnaLmNEYdMYAsCS00faJi5jSuBqtDHOHpHH/TRjokUxjpqRtqTwOS0GvjrMKzYtAxOg8a3DIIsCYkNsw1vZ3HcP+Im3D3pReheMzOQZPCe09zVgAXOiWk2H+XyRJ8lpuEdFexCHzEIdWs1E4+HnkaMOGbaF76Yfc598mOi2IofvY1moYthoJgvYw/0Z0PY8KwF1J8pbX12vlQneirquUtMlNQieJYnBuFRWh4p8Rni5E62tTl15ty3tb7y/XCVBT3a7sUqdw2c7BIOYCXxMRd6oKlRXtBQoAS6U4cKe40tjSxYwdWOc7Q/F2vc7WgVJAZy3BsdQ+ojFYLvFQYVeJxm0to/g0acAWYXnZeMgLH3bVcNw6hGNN4V6xtjTtDCt5bv7R1aexE87lV788YRJ4WAsThW
 1vETFIRD
 13eEgXI7sR+5DSp62idKAAxRYCUYa4s8uvWo5z0IELyYoGaAOyGzMMcpIcxZI/lThKgcwAfMJ+QVNQ0vBya06/zw8M91UiicZXBijaK75j1fVEHzKU1Xt8AIFsxhGdJM706G+OF2vM8jME/oE4oeP1Iig4xxlMbo7Jo3IvGwGD0UdDlKDRtAUMP39wE4vFrLbIwJtI7qH5P9WNyDPHQ5sj+6nkcTShPrPgT/h+KSV1eXolaRoYkbis5prC6SX2DeDTxdi1R/G1i1pc5px3PjGiQdRxUogzTkhJeNGL/70K8uGvLdnx/KWlvs5Uxs6wHSEVvn+j3goZB2lKxtGNlblo71gUDEZTe+w6gd0nJxlgi3/VrGQVMXtajOUmqjduIthuGocijchFkRqhX+qCrCUkqn0vuFm2GnjZ+mgcjsVwOEtJR/0kZM3o5VelYvBwq83J8tzHeXTL8/ZzbD8r69Og3dOrjY6Zu2b1IXJ6qwh4yQ6UTGpOH/yloPJcqG2ngQ9PsAtJLRfEXETz6iLNDGjE9S/jR69L1jk8VxJ3IpKo+zH2rbJr61swU9epQWw2wHPkBWPHlYLm54BgrkclCvDh9z6kET989cIXHahfq/C9SwSveFs75/QWXa9nXoc0P62zKYdqzFruK6u7rvgqcJM65jqmkEBelBEw0TcHNI90JleTAnbA/Ta/gz/2jUNTQ8GX5POgiSIuIGGSnsq0cfK895VOUH7xBjUKb9iEa0eWmuF4xXhvzCWKWhtv8Mg2tDc/nf4N1s/c917Yg78vlOGCAg1OSEQKZh7U2lhRgCIsfGVNHu+teXMMKAhbw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

High-priority threads (e.g. UI/render) can stall for tens to hundreds
of milliseconds on shared rw_semaphores like mmap_lock or i_rwsem when
preempted low-priority or SCHED_IDLE readers block a writer.  Outside
PREEMPT_RT, rwsems have no PI, Proxy Execution covers only mutexes,
and read-owners are anonymous.  This hits both servers (/proc/pid/
cmdline, background MADV_COLD) and phones (nice -10 UI vs. background
MADV_PAGEOUT on small cores, where we found it).

This RFC raises the fair load weight of contended rwsem holders:
- Patches 1-2: per-task tracking of up to 4 held rwsems (no atomics);
  btrfs untracks i_rwsem before cross-task io_uring completion.
- Patch 3: pack top waiter priority into sem->count bits 3..8 (no
  struct rw_semaphore growth).
- Patches 4-5: apply boost in set_load_weight() (p->prio and PI
  untouched); re-check queued holders on enqueue, preemption, and
  tick; drop on unlock.
- Patch 6: KUnit suite (16 cases, 20 tests).

Opt-in via CONFIG_RWSEM_SCHED_BOOST; disable at boot with
rwsem_sched_boost=0.

Questions for this RFC
----------------------
- Is per-task tracking + weight boost acceptable for readers, or
  should this wait for Proxy Execution to cover rwsems?
- Track readers and writers, or readers only (leaving writers to PE)?
- Raw pointer slots (+56 B/task, explicit untrack) or a hash table?
- Reweight via set_load_weight() (stays in cgroup share, moves PELT)
  or a floor on flattened EEVDF weight (crosses cgroups, skips PELT)?

Known limits
------------
- Weight is not PI; only runnable holders benefit (not I/O-blocked).
  Queued holders wait up to one tick; at most 4 rwsems/task tracked.
- Waiter priority is sampled on queue (so rwsem-to-rwsem propagates
  when a boosted holder queues, but not across mutexes or futexes);
  concurrent readers share the boost.
- Under FAIR_GROUP_SCHED, boost stays within the holder's cgroup
  share; a boosted SCHED_IDLE holder still yields to non-idle wakeups.
- Under Proxy Execution, a fair task running for a non-fair donor is
  linked only on its next enqueue or preemption.

Results (mean high-priority waiter latency)
-------------------------------------------
- KUnit (UML, nice +19 reader + 4 nice 0 hogs, nice -10 writer):
  1813 -> 50 ms (-97.2%, median of 3; control 1.77-1.81 s).
- QEMU x86_64 -smp 4 (TCG), mmap_lock, same setup (10 runs):
  445.8 -> 8.7 ms within one image (-98.1%, max 14.9 ms, 0/200 > 16 ms;
  BASE 394.4 ms, TCG shifts up to 20% across images).
- ARM64 phone (older 6.18 backport), mmap_lock, nice -10 vs. 7 hogs:
  46.95 -> 8.89 ms (-81.1%) unpinned, 229.5 -> 19.4 ms (-91.5%) mid.

Costs and non-results
---------------------
- UML uncontended fastpath (boost=0 -> 1, median of 3): read 16.9 ->
  20.2, write 17.1 -> 19.8, nested read 16.9 -> 21.8 ns/op; boosted
  holder cycling an unrelated rwsem: 28.5 ns/op.
- Tick scan: walks up to 16 queued holders per tick under rq->lock
  (round-robin, up to 4 sem->count reads each); not measured alone.
- Waiter prio rescan: O(1) when waiters share priority; losing a sole
  top waiter rescans remaining waiters under wait_lock (O(waiters)).
- QEMU (boost=0 -> 1, 10 runs): madvise +2.4%, mprotect +1.4% (+0.4%
  median); equal-priority contention -4.3% mean, -5.6% median
  (196-240 ms on vs. 195-268 ms off).
- ARM64 (same backport): madvise -2.2%, mprotect +0.2%; boot-time
  hackbench +6.6% and pipe +0.2% (settled -8.7% and -0.7%);
  equal-priority contention -10.6% mid-pinned, -2.8% mean / +12.1%
  median unpinned.
- Browser warm launch from zRAM (same backport, 22 vs. 23 runs):
  +2.4% (p=0.45); holders spent 91-96% of inversion in D state (I/O).
- Reader count loses 1 bit (22 bits on 32-bit, > PID_MAX_LIMIT).
  Memory: +56 B/task_struct, +16 B/rq.

Changes in v2
-------------
- Boost fair load weight only (leave p->prio, static_prio, PI alone).
- Pack waiter prio into sem->count (32 B rwsem); lockless drop check.
- Move all hooks into fair.c; drop idle-balance pull; handle Proxy
  Execution donors and delayed dequeue.
- Split into 6 patches, opt-in Kconfig, fixed 4 slots, 16 KUnit cases.

Based on tip/sched/core (74ce3843347b).
v1: https://lore.kernel.org/all/20261119224954.196990-1-penghuang@google.com/

Tool disclosure (Documentation/process/generated-content.rst): an
LLM-based coding assistant (Gemini, via Google-internal tooling) helped
draft parts of the code, changelogs, KUnit tests, and this letter, and
ran review, refactoring, and test passes.  I reviewed and edited all of
it and take full responsibility for the series.

Peng Huang (6):
  locking/rwsem: Track held rwsems per task
  btrfs: untrack i_rwsem before io_uring encoded read completion
  locking/rwsem: Publish the top waiter priority
  sched: Apply rwsem holder boost to the fair load weight
  sched/fair: Boost rwsem holders with contended high-priority waiters
  locking/rwsem: Add KUnit tests for scheduler priority boost

 .../admin-guide/kernel-parameters.txt         |    5 +
 fs/btrfs/ioctl.c                              |    7 +
 include/linux/rwsem.h                         |   46 +
 include/linux/sched.h                         |   34 +
 init/init_task.c                              |    6 +
 kernel/Kconfig.locks                          |   15 +
 kernel/locking/Makefile                       |    1 +
 kernel/locking/rwsem.c                        |  387 ++++-
 kernel/locking/rwsem_sched_boost_test.c       | 1468 +++++++++++++++++
 kernel/sched/core.c                           |   92 +-
 kernel/sched/fair.c                           |  326 ++++
 kernel/sched/sched.h                          |   59 +
 lib/Kconfig.debug                             |   17 +
 13 files changed, 2442 insertions(+), 21 deletions(-)
 create mode 100644 kernel/locking/rwsem_sched_boost_test.c


base-commit: 74ce3843347b0fe192e9bf29f46e1a266515defa
-- 
2.56.1.839.g22a8290db9-goog


