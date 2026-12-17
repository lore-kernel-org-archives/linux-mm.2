Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 78DC9606A69D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 17:08:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YppniGhl
Received: by kanga.kvack.org (Postfix)
	id 66EBE6B05B4; Thu, 17 Dec 2026 12:08:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 61E8D6B05B5; Thu, 17 Dec 2026 12:08:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 50DC96B05B6; Thu, 17 Dec 2026 12:08:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id DCF0C6B05B4
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:08:54 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 7CBC44038C
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 17:08:54 +0000 (UTC)
X-FDA: 85554109788.03.0687B22
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	by imf05.hostedemail.com (Postfix) with ESMTP id C4FEA10000D
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 17:08:52 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=YppniGhl;
	spf=pass (imf05.hostedemail.com: domain of 3IxckawkKCEItirklyerkksskpi.gsqpmry1-qqozego.svk@flex--penghuang.bounces.google.com designates 209.85.167.197 as permitted sender) smtp.mailfrom=3IxckawkKCEItirklyerkksskpi.gsqpmry1-qqozego.svk@flex--penghuang.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797527332;
	b=U9tkBZoEdxjxZIPS3SbnCrJS3lQwMeMd2oImky/RbGtb8GsOh08JlUCukqCkQa12F7kPi5
	4MvqjsXj2Ar54sH/9M+wu/3g87fYauJKf9Z5gWMFP5vCYK2I2oAS6i/q4cqdE25ma1h1T3
	6qW1L3CbTRiIZaa69KhcrGca/Xjm/zM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797527332;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=LFhF0HGn7K3hLiGiB4uT8JhclXQ0jOVzBzpQYD+BeuM=;
	b=AbnqLWdb3M5h2EFIL7nFg2fnVZthG9EYMAyF58YvBB8cn1RPKRSEuixu9JJc73hJM2mweO
	52q/QgXpK2FjCvHpq00jIa0wMiQbd5Hd7jEJ+xlWjjwPF/SjHDsEFADk6E6xrK4zPgaazU
	WFUK+tlA4/sSt/G9XKvI1pAzXW+ntsE=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=YppniGhl;
	spf=pass (imf05.hostedemail.com: domain of 3IxckawkKCEItirklyerkksskpi.gsqpmry1-qqozego.svk@flex--penghuang.bounces.google.com designates 209.85.167.197 as permitted sender) smtp.mailfrom=3IxckawkKCEItirklyerkksskpi.gsqpmry1-qqozego.svk@flex--penghuang.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4dab94dc3e7so1185092b6e.0
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 09:08:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797527332; x=1798132132; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LFhF0HGn7K3hLiGiB4uT8JhclXQ0jOVzBzpQYD+BeuM=;
        b=YppniGhlNHONm3Bz60y7KQuKBRM0+PUNazJv1dq9KcSedl+WKyP64ZiC16wkk0jPMr
         in9l98QS1mA1597fZVI56LJWscTEsNGkvM3Wxjv3yPSX9GnE8DfaY4XIf0VexzGEouCL
         u66By49kQtloQPw6cwtl0tZ2+1j8ftMQVlkLIy+XCGnxuu2a5gjCjE187mdPXxB6yZjB
         9DoxsBdAbSCPLYKgOxE958xXgOgcaWkSzmZJEJ1tBYU2pXYALrOD0Tw61SkqNG40lQi2
         3pbWyg6hTsGrXXXd3Sk4QNtyjBz7d4VxiZrAkOS5fVbAunn6xe80lB7lltAeahH+LkPc
         WtJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527332; x=1798132132;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LFhF0HGn7K3hLiGiB4uT8JhclXQ0jOVzBzpQYD+BeuM=;
        b=gHzFEn/KmX3L/ZJmqnUacZDOfBaje14yUf1Vi64H5yqOHSruIsDZ0NiTj3c67XyyXD
         G3Un3UmVP48UDKicXZ/WfpUAbcNVDQkEeLbe9qlcnvIZ+HkM0JJe+abanFUiBxCzRpR5
         27PgFt1cNf5ZzKMrkpAmM7u55It1WTZ5Uhn8rzxJ+w0uJIxTcFKinGJKo+8m5Oxbz9CX
         mDHaz8jXkdtw/uN4tJ/oL5oo+LxdpYF7GsRuL3d9Bt7uN0/XwvUcm4/a077V4i1syZDN
         4cXdSo5oDDL6UC7r2lENXzVVhenL3bCt0XyhdUNYMIisHU9hG05zbn6U6Bifb6fnf9Hs
         uK/w==
X-Forwarded-Encrypted: i=1; AL+hErEheFZnuha4LJrU4oW15EFtsjbrHikJVFqQlkMMeeAV/FX7k7Ayr6eghtCyWsQVXSCwQHFkmhO18A==@kvack.org
X-Gm-Message-State: AB4q+uEYeySMakx1UIEwoY1f8C/o8pfBARoZ3JtjH6WVJ9gyr8IoxM3K
	diUyyMdEKbbzgrlJzGjKbafCF1YZy8vpe8+smcGMTQRYREf6dyXmXKABBLS9i+8n2Kx6zkolQK9
	r+LxLZO0Y5SANo/tSOg==
X-Received: from iocrb22-n2.prod.google.com ([2002:a05:6602:a596:20b0:9c4:2037:88e2])
 (user=penghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:1481:b0:576:4595:982e with SMTP id 5614622812f47-58272b9cb7dmr1846280b6e.34.1797527331310;
 Thu, 17 Dec 2026 09:08:51 -0800 (PST)
Date: Thu, 17 Dec 2026 09:08:39 -0800
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217170850.3003141-1-penghuang@google.com>
Subject: [RFC PATCH v3 0/6] rwsem: priority boost for holders blocking
 high-priority waiters
From: Peng Huang <penghuang@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Will Deacon <will@kernel.org>, Boqun Feng <boqun@kernel.org>, Juri Lelli <juri.lelli@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>
Cc: Waiman Long <longman@redhat.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	John Stultz <jstultz@google.com>, Suren Baghdasaryan <surenb@google.com>, 
	Christoph Hellwig <hch@infradead.org>, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-btrfs@vger.kernel.org, Peng Huang <penghuang@google.com>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, 
	linux-rt-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: s3d6nbbqtno1z9cenrf136i3poauj1xe
X-Rspam-User:
X-Spam-Status: No, score=-21.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: C4FEA10000D
X-Rspamd-Server: rspam01
X-HE-Tag: 1797527332-612896
X-HE-Meta: U2FsdGVkX18ZLWVbM5KBZQ4G81MSGDpmBI4W5t38zbhq8Bq6uOsS46nbO/8eKfHWpMkQzbJ4XRo4hyAoUs1jhrLLhjzSaxOedGnObR4VfpbjFJDb/AzMPeSro5+u4QLYGqE3P447CXNH/9WhtU2j0Cb15tcjGmOA6i9VCkZcILyGCG0CdD4WfDhyIYxA/jh/plY5zDIpdHU5cyaRs5wzcCb7ylfagaMqmg7lS5RsRFpDTterUt2bkNsP5mOKeplMm97W2I0Ll3eq5FXcb6mEiac/xls4KfAghwqljE5w8M3GRlyM9faXa5j/2le4RjyeeEMfZyReXgvEl3OvQtKwiOrQ6JMcTz9Yn8ejLxgTVwMl5I7hy07/XT1lS4Pmeh423+FmzUy6qlVadzBUQsyr9wYZ7jstSolM1jESABbPihQQN8Bt+dU/Jh10ueYQRqvboapMFiEdZs4vG+4uvxgASHGvSQknhfccnUkVt2aFGnbE9txBynOTe1OvQdS9XrMFQ0thejJpWbgWMyghHQwO+XRCSUpKYBsze78bb3Glexp6+YIDvQnwDNF3cB13Y+KlL63MPXw/iKPg/MyQo8hh0EfHIhOSDVr2M75LCmjs26dSTN6BQv7DdCc9/jmx9Uh8IaER1hfM4CXtrt3bvWGgOt/bhPRfPCPMj50sXOgyK1fB1Sm47SDPdgTkazP/gRUzSgGmXiUEWMYYI25E2vGWbjms0dyfCEwFIGWCXn2J+ka9TmApM7TLCgw+a4ix1/31isX9VHs2jl+y9SDjSZBjZXxetHktB3iGSQ75oto1bv2BEVZ8aQdaog5G2sj7VEkt2JiqAQ5dTOHTf7kUQQMOxI3mQ4QEM6KcSosHSstT76SeX8gXfpF2k+cWI3xKW1zgShV+1OQR9Msj2peKdxnK++oBtyoHqoHhupx69JOaF3oMoLENF4DXy6N/iSm9p9j8igXDuTOj/Edz0/uT1hI
 wMJnGtLA
 aD299SNc2kljNmpNT7u0fad43ydJUJqURBVmXC+b/w13Cadl0206zjSXnfUt1sG28JktPrN2mBk4BJyD7CmYIXM0CMVVou89n67TADecjWc9GxQ9D6Z9ak/XOAdpMqVvlck36D7jj27ltpdivn6F/1GIuJkX4WdkzclHLvl48UPy9Yef3wFllB7NOnoPo1LQgmWEKKAJUUN4Kvwea6qqfFpNxGdrfWpJL6k7mleuK7KfbE0cLzYVEnhGVY959PVWgHQ7gCnxn/0Ctm6QtYY0gjoAmsCTYqNLbE9jlbv+eRIDn/6gF0+s5DLRzRHO/Uyl78Zj2UYP5SyFulOTUkK3Ywkfmf+GQifx4eo3SqYH5QU/qE5DKS9su48BVY4dlnr86/6DkCIgE0Usz3rPSlL7BKh+KQQM2E9578pzNGn4eYPyQhBYQYAJuxiOvmL6lU0mffjKO4XXujkat4WN2rQFxO2EpMflRAN5zUUF90ZuIhipEbkdtOqYLFeSgGtKsTOG4bXmTo8ro0aP/de2imkDzVrDTm2j2usxm5AYGxIzhY7Nmwy6i4CwiSV/zrU9aGWm1Zogx2BSYMmwGCQsGR+05kuMaC28iVEtlvdJKA4xFOALZtAg8Pvr5JHzVrNVI83l/TK6YB3sU5OTkJh1PKecd/yPrTZXhU38b6Kmm77tuaD9g5vUbQqijDhqlsItOVGu1xIkawXpOnz2aUAE/QZ2mXpDRzHiF0XOve33EBt32TP8h09CX9E7IG2zv5ORwTgZ5igjWwYJYE3yRlE3P41E+70WuMVm7agm4/MnrAk+VkrmRloSPPCMHTHWqdg==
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
- Patches 1-2: per-task tracking of up to 4 held rwsems (no atomics)
  plus rwsem_disown_read()/rwsem_own_read() for cross-task read
  handoff, used by btrfs io_uring encoded reads.
- Patch 3: pack top waiter priority into sem->count bits 3..8 (no
  struct rw_semaphore growth).
- Patches 4-5: apply boost in set_load_weight() (p->prio and PI
  untouched); re-check queued holders on enqueue, preemption, and
  tick; drop on unlock.
- Patch 6: KUnit suite (16 cases, 20 tests).

Opt-in via CONFIG_RWSEM_SCHED_BOOST; disable at boot with
rwsem_sched_boost=0 (sticky static key keeps CFS hotpaths untouched).

Questions for this RFC
----------------------
- Is per-task tracking + weight boost acceptable for readers, or
  should this wait for Proxy Execution to cover rwsems?
- Track readers and writers, or readers only (leaving writers to PE)?
- Raw pointer slots (+64 B/task cacheline-aligned, disown/own) or a
  hash table?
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

Results (mean high-priority waiter latency, measured on v2)
-----------------------------------------------------------
- KUnit (UML, nice +19 reader + 4 nice 0 hogs, nice -10 writer):
  1813 -> 50 ms (-97.2%, median of 3; control 1.77-1.81 s).
- QEMU x86_64 -smp 4 (TCG), mmap_lock, same setup (10 runs):
  445.8 -> 8.7 ms within one image (-98.1%, max 14.9 ms, 0/200 > 16 ms;
  BASE 394.4 ms, TCG shifts up to 20% across images).
- ARM64 phone (older 6.18 backport), mmap_lock, nice -10 vs. 7 hogs:
  46.95 -> 8.89 ms (-81.1%) unpinned, 229.5 -> 19.4 ms (-91.5%) mid.

Costs and non-results
---------------------
- UML uncontended fastpath (v2, boost=0 -> 1, median of 3): read
  16.9 -> 20.2, write 17.1 -> 19.8, nested read 16.9 -> 21.8 ns/op;
  boosted holder cycling an unrelated rwsem: 28.5 ns/op (v3 skips
  recomputation on unrelated inner unlocks via cached boost_slot).
- Tick scan: walks up to 16 queued holders per tick under rq->lock
  (round-robin, up to 4 sem->count reads each); not measured alone.
- Waiter prio rescan: O(1) when waiters share priority; losing a sole
  top waiter rescans at most 64 remaining waiters under wait_lock.
- QEMU (v2, boost=0 -> 1, 10 runs): madvise +2.4%, mprotect +1.4%
  (+0.4% median); equal-priority contention -4.3% mean, -5.6% median
  (196-240 ms on vs. 195-268 ms off).
- ARM64 (same backport): madvise -2.2%, mprotect +0.2%; boot-time
  hackbench +6.6% and pipe +0.2% (settled -8.7% and -0.7%);
  equal-priority contention -10.6% mid-pinned, -2.8% mean / +12.1%
  median unpinned.
- Browser warm launch from zRAM (same backport, 22 vs. 23 runs):
  +2.4% (p=0.45); holders spent 91-96% of inversion in D state (I/O).
- Reader count loses 1 bit (22 bits on 32-bit, > PID_MAX_LIMIT).
  Memory: +64 B/task_struct (cacheline-aligned), +0 B/rq
  (rwsem_holders fits in existing alignment padding in struct cfs_rq).

Changes in v3
-------------
- Add rwsem_disown_read()/rwsem_own_read() combining lockdep and boost
  slot handoff per Christoph Hellwig's review; convert btrfs io_uring
  encoded reads and drop btrfs_lockdep_inode_{release,acquire}().
- Cacheline-align struct rwsem_sched_boost (+64 B/task_struct); add a
  sticky rwsem_boost_used_key (serialized by rwsem_boost_lock) so
  rwsem_sched_boost=0 keeps CFS hotpaths untouched; move rwsem_holders
  into existing cfs_rq alignment padding (+0 B/rq, hot cacheline).
- Cap rwsem_waiter_prio_recalc_delta() at 64 waiters (lowering to
  prefix max on cap and O(1)-checking first_waiter when top_bits==0);
  coalesce waiter prio publishing in rwsem_down_write_slowpath() and
  rwsem_mark_wake(); set owner before __rwsem_del_waiter() in
  rwsem_try_write_lock().
- Cache boost_slot to skip unrelated inner unlocks; share
  calc_load_weight() for a single cgroup hierarchy walk and single
  reweight_eevdf() call; rescale load_avg when last_update_time==0 in
  rwsem_boost_clear_fair(); handle sched_delayed sleepers in
  rwsem_boost_should_resched_fair(); unlink on pick and reweight
  before __enqueue_entity() in put_prev_task_fair(); compare h_load
  weight in rwsem_boost_should_preempt_fair().
- Harden KUnit tests (disown/own coverage, tear-free 32-bit reads,
  KCSAN-clean helpers, Proxy Execution blocked-donor test, HZ=100
  margin, clean rwsem_sched_boost=0 skip) and document
  rwsem_sched_boost_test.benchmark= in kernel-parameters.txt.

Changes in v2
-------------
- Boost fair load weight only (leave p->prio, static_prio, PI alone).
- Pack waiter prio into sem->count (32 B rwsem); lockless drop check.
- Move all hooks into fair.c; drop idle-balance pull; handle Proxy
  Execution donors and delayed dequeue.
- Split into 6 patches, opt-in Kconfig, fixed 4 slots, 16 KUnit cases.

Based on tip/sched/core (74ce3843347b).
v2: https://lore.kernel.org/all/20261201062738.1047159-1-penghuang@google.com/
v1: https://lore.kernel.org/all/20261119224954.196990-1-penghuang@google.com/

Tool disclosure (Documentation/process/generated-content.rst): an
LLM-based coding assistant (Gemini, via Google-internal tooling) helped
draft parts of the code, changelogs, KUnit tests, and this letter, and
ran review, refactoring, and test passes.  I reviewed and edited all of
it and take full responsibility for the series.


Peng Huang (6):
  locking/rwsem: Track held rwsems per task
  btrfs: Use rwsem_disown_read()/rwsem_own_read() for io_uring reads
  locking/rwsem: Publish the top waiter priority
  sched: Apply rwsem holder boost to the fair load weight
  sched/fair: Boost rwsem holders with contended high-priority waiters
  locking/rwsem: Add KUnit tests for scheduler priority boost

 .../admin-guide/kernel-parameters.txt         |   11 +
 fs/btrfs/ioctl.c                              |   21 +-
 fs/btrfs/locking.h                            |   10 -
 include/linux/rwsem.h                         |   84 +
 include/linux/sched.h                         |   36 +
 init/init_task.c                              |    7 +
 kernel/Kconfig.locks                          |   15 +
 kernel/locking/Makefile                       |    1 +
 kernel/locking/rwsem.c                        |  546 +++++-
 kernel/locking/rwsem_sched_boost_test.c       | 1619 +++++++++++++++++
 kernel/sched/core.c                           |  114 +-
 kernel/sched/fair.c                           |  405 +++++
 kernel/sched/sched.h                          |   65 +
 lib/Kconfig.debug                             |   17 +
 14 files changed, 2890 insertions(+), 61 deletions(-)
 create mode 100644 kernel/locking/rwsem_sched_boost_test.c


base-commit: 74ce3843347b0fe192e9bf29f46e1a266515defa
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


