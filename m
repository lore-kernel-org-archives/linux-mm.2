Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A6454606A329
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 17:09:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=c8LDJs3G
Received: by kanga.kvack.org (Postfix)
	id 891D36B05B9; Thu, 17 Dec 2026 12:09:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 841F36B05BA; Thu, 17 Dec 2026 12:09:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6E2936B05BD; Thu, 17 Dec 2026 12:09:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 278EB6B05B9
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:09:04 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id B6DC540363
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 17:09:03 +0000 (UTC)
X-FDA: 85554110166.20.F8B8CD6
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	by imf18.hostedemail.com (Postfix) with ESMTP id A98791C0019
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 17:09:01 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=c8LDJs3G;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf18.hostedemail.com: domain of 3LBckawkKCEs2r0tu7n0tt11tyr.p1zyv07A-zzx8npx.14t@flex--penghuang.bounces.google.com designates 209.85.167.197 as permitted sender) smtp.mailfrom=3LBckawkKCEs2r0tu7n0tt11tyr.p1zyv07A-zzx8npx.14t@flex--penghuang.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797527341;
	b=uYkF+dlaqLZo2NgzjW07sFQCLCntBezIUFEULbtQhzOGGVwvnJ2yz4UGKKPH5xBXi2RE+p
	6zMLPT7CINrkMDVPK6EUz9FwdPEuTVKnMwHlK5c2l8MjwJn63TkCGtE47TshFNsxE5Xz2q
	VqMjkrYOWppO4v3u3VpbDwJh4DJXx80=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797527341;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xeINmtoSlFcsyW8vwzCc3PPJObFoZr3+VJOerGioSUA=;
	b=L+IIB2Ixie19GwIMFbmQ9SMqHiLTwwxRis/UcwRlZvAhfGplY+WV1m7qQdRpEt9SMfDdPh
	jQT//nKX75pbuRpeio1aczHW2niPrXVlJsCBx1y2LHOZ7zRq+xs1MrtEN9NEwGajbQxZ1E
	64B613h/uBa/aMSQKQw5ynmpxN/oyKM=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=c8LDJs3G;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf18.hostedemail.com: domain of 3LBckawkKCEs2r0tu7n0tt11tyr.p1zyv07A-zzx8npx.14t@flex--penghuang.bounces.google.com designates 209.85.167.197 as permitted sender) smtp.mailfrom=3LBckawkKCEs2r0tu7n0tt11tyr.p1zyv07A-zzx8npx.14t@flex--penghuang.bounces.google.com
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4fb73e868aaso1180464b6e.0
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 09:09:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797527341; x=1798132141; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xeINmtoSlFcsyW8vwzCc3PPJObFoZr3+VJOerGioSUA=;
        b=c8LDJs3G5pdTkgNRNNBD63pj80gdzJ2QkHBkJWJj0xM3/x0Jq5m3N33Uu/TFDR/fkM
         66eaY7y8MWNV9h5K4WUrAUXmCmxtta5j4T5EqfAMmROM+osZmZmeiU7RNWArXtsBVqRA
         rLiVMWXMZBf6Xy5zbqth5jUw1rBtL5ziHj9C+sMFUumTnpJCy0QkxjOEv9gDumisZ6ET
         /liSJW7wJ3HZ2x9AqyK8vZ2Ud0LdxDY+BVdqyWcut9QeOTLQtHYXobREhe/eNXEBbYLS
         Tpe5wY9NoUW/+stqvvYCkHiNAJX1zDnGCbKR1Ka6/A1iG/d9E0akmYocQ28chtkMUDQT
         0+Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527341; x=1798132141;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xeINmtoSlFcsyW8vwzCc3PPJObFoZr3+VJOerGioSUA=;
        b=VMTFR1k5wNnHCvieq7vy17S3i8bBfg7gFNw41wP26nDpzoN72PK9n/A0dbRdxH8Yt+
         jjAt9Ajjda0aXSFcZzz2jA27ElDTiIa5HnCa6x1uzsSW26Ry4q5V1eiCiHvGryZc/Ev0
         gBnU19kNu5El5me1qpNAbGb56+fKAfphTM6Iht8+xK0FBc3qIZe2VJ/j9vUE8xIS7+pg
         k4hJQtjdu8j7CZC70Efj9KDb39zAUAPJaYS6epV//rlYPEIQcOuBJNxcR2Ep50p/G/jy
         hDB9BqggUhXQ4qUL2dYsKeHbXejKjjHDG/xxSzL8q+44bzswrvgT8GoLPO0+KBA22Dqi
         XUKA==
X-Forwarded-Encrypted: i=1; AL+hErFrE+j/LLju7UW+gon9Ko3BmRCCxLSROTb9UmApt44FPNRRm6Y2rFrPXQsdd2xeOyVi6fLgZKayfA==@kvack.org
X-Gm-Message-State: AB4q+uFH1f+Anl0QU4vRkLo5iZzfTuLPuEm7ZIQrPN8NBPGSdPiPtAGX
	TZt2a4jWcw3bU7OEdpaUpkBO9xICmAQkjr6epNEflKa5S0c1WOVcZLOUWq45HF5D+Tma4uqbiBy
	IuQFxWaLPbRDnRXaoIg==
X-Received: from iocrd2-n2.prod.google.com ([2002:a05:6602:a682:20b0:9c7:7dbd:f35a])
 (user=penghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:251a:b0:53a:65aa:152e with SMTP id 5614622812f47-582716e2881mr1708562b6e.35.1797527340465;
 Thu, 17 Dec 2026 09:09:00 -0800 (PST)
Date: Thu, 17 Dec 2026 09:08:44 -0800
In-Reply-To: <20261217170850.3003141-1-penghuang@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261217170850.3003141-1-penghuang@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217170850.3003141-6-penghuang@google.com>
Subject: [RFC PATCH v3 5/6] sched/fair: Boost rwsem holders with contended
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
	linux-btrfs@vger.kernel.org, Peng Huang <penghuang@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: wdsbmo7d1nfmqfhoi9d73mmkc3a9mx5h
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: A98791C0019
X-Rspamd-Server: rspam07
X-HE-Tag: 1797527341-976371
X-HE-Meta: U2FsdGVkX19A9ZT+a0otpP/pSlQdvy1lLJ64EYRNaGJ5uAyWVDA/lCKeEir8Vc/aNCM+tgntvNYJ8PRwPOqC/OBJS8mn2Jx2/N8DL7MpQppoGg4KyN1SXbH/zBV2btwsyjqgdwyyYZhTKDOm3fq+OUO3eA6wTT4vEpOMDsX4hFURNcLF19QVJ3NuoYX7amqEjDybDY8Cxkfl2Ik9lHK4CJKw9ZzTm6G3KwE3n3wiz4jtcUIe9esRcV9sdRkcLZz9rotprwAXd6yya92vbTiBOd2im15SmEHeE3DU6H+KOFPt1xpBj3jzv6YkaQOL0/oiTemV7SiC7BDpJZgKdegfwu9XWzcUcwHKpgZfE4waz82PCMgidpQRqvt9G48guMTyGzbiGuFvs8DejggfGRU9LbxZxW8AuloDitk/oF4MeTGmOs5FuRM6nh+ZztFJYwjWelWxHHjuq14tUndCtYvAq92MOzwDjrEsARCWxusTEq2r7t3n5TE4y0J3ig2Uw94ufiSO0A2ZpTeo1W1CVf41TSOhCt22JA5wbqcUbUMZS+N1KzpwhkYTUdop25h/pyfzH0MCo3KJuWvS41QgmxUh0ari3yDnBzOFwlPBZVXrOdC6wK8O/n5c9dIb1oszf+HYeLELljj4nqEGyCQqeuyPFUHod5f4mucob3ObSUM/aMY33IsSwXYxWmjmG9+aCblQbu2Iq+JB/T3qyBXeWJoR990bStFEN/hLtos6HPgN2iyMxtClyhVcXX6qrOFx2mCPi9VMepIKbtAhSHhHJyFwwK6VQHqn60q9s0E+K6bZKs38tAImezoBgVefePKvV9RY8loMJkTy4LfGoKkmrHXNt2bzQJy1h/NQ+8KTrcGhrplYZUkyVudJqRnVP+tn5E+f2EQa4sB8GiLFHIWMw2hn1htFzgFcA/5iZWB6aP9PzJn+TA9KP223IvcG83BzUI0dCevDsj4VG8hzS4amsd/
 7jyzkxGB
 lUFxwT67DRZmzI30m2ipMVw9tn3B8m0ns2dlUnd4uMoTOjw0d1GBJliCdVgt1bHFKdXi+EI7bNtogk0L5taVwABIok7+2MlxntqrkSJv5F4ivKM5SBC9uKQu85mxDOTudR1Ry3aTkh8f0CnkyxnE1596e8HbuLtjyxyrCt8YIgGbdq1rLHUgZmhvus1ChjMRhEKFKJzC6GCOt9ufes91bHCUeNDPiLObKTa2bzQVBwGvizGHCdVVY0LsxshF8uyaPMB7Gso7n5Cg01tEgQX8zEy4ECaiXEOZOCWkYoB25wBOVilLYzRBrsaPDUVhiV9e3QhBNfkbqGinGNI4p2RGFsfOqLC0cLSOQx1YC2eE6QcIgc22kbrqq7bkoim6KZFuVQmwHwIyoUNtC/ds6sYAgKtZzvLMXNdKz6GgaLzxpFLfASSJuD+yizyJwEu/6dhu2IhEto/bLUeNpuB3jHcv3JmxV3P+tsO/1uW41q47hv4pb4XGCxl4GYjXEyODQKUSUD/S3JB86IKVKKRu9TxnjDyzniBtbdbRlKvUUvp+bz1RBcfbURLSktrEYFe39wrWYp2jy8BQI6m6RE9qcyjXHSk0h4j4CVQBa9vYBG8svbaoTSz6SSkBHuV7RfhJSmb5zsnhxFMPaNU8ADe9eXETYu3C44/GWIHyGMU0od/FoXKIcbCZTbdGe8pVUk15R1EYejyuo+tU5tTuz4xsXJNns2YFUI1NIICSvda5pSB1rZiNcskXpmquhU4V1bPD4BHapBECicaqhGrA9hXLcG+dHWt9xnUHSbgWXihkiirNIej8QE7ESt+6LBbeCHByysBkkAYt2MxVgOEeY71P5jrenYB+xGShhMIyiOu4X35FhZG2Q7mNnv38CzLHBhQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A preempted fair task holding an rwsem keeps higher-priority waiters
blocked until it runs again, and for readers the waiters cannot even
tell whom to boost.

Track queued fair holders on per-CPU rq->cfs.rwsem_holders when
enqueued or preempted, unlink them when picked in set_next_task_fair(),
and refresh their boost on enqueue, preemption, and each tick, all
within fair.c so uncontended lock paths never touch the list.  A tick
that raises a queued holder's boost reschedules current if the holder
now outranks it and is eligible.

Another task's held[] is read only under its rq->lock while it is not
running elsewhere, so its rwsems cannot be released meanwhile.
Holders unlink on pick and on any dequeue (including delayed dequeue,
throttling, and class switches).  Tasks entering fair, mutex-blocked
Proxy Execution donors, and remotely running tasks are linked without
reweighting so the tick boosts them once runnable.  Under Proxy
Execution, put_prev_task() also links a fair execution context when
its donor is fair; under a non-fair donor, it waits for its next
enqueue or preemption.

Each tick scans at most 16 queued holders (rotating the list for
fairness) to keep rq->lock work bounded, so a queued holder normally
waits up to one tick.

Signed-off-by: Peng Huang <penghuang@google.com>
---
 include/linux/sched.h |   8 +-
 init/init_task.c      |   1 +
 kernel/sched/core.c   |   1 +
 kernel/sched/fair.c   | 259 ++++++++++++++++++++++++++++++++++++++++++
 kernel/sched/sched.h  |   8 ++
 5 files changed, 275 insertions(+), 2 deletions(-)

diff --git a/include/linux/sched.h b/include/linux/sched.h
index 55e9f624ab8c..8479a3d3617c 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -842,6 +842,7 @@ struct task_ipi_mask { };
  * @nr_held:	number of non-NULL entries in @held
  * @prio:	fair priority lent by waiters on @held, MAX_PRIO if none
  * @boost_slot:	@held slot that set @prio, or RWSEM_SCHED_BOOST_SLOTS
+ * @rq_node:	entry on rq->cfs.rwsem_holders, protected by rq->lock
  * @held:	rw_semaphores held, one slot per tracked acquisition
  *
  * Only the task itself writes @nr_held and @held, so the lock
@@ -850,13 +851,16 @@ struct task_ipi_mask { };
  * before the rwsem is released or the wait is abandoned, so a
  * non-NULL slot always names an rwsem the task holds or waits for.
  *
- * @prio and @boost_slot are written under rq->lock; the task itself
- * also reads them locklessly.
+ * Other tasks read @held only under the task's rq->lock while it is
+ * not running, so none of those rwsems can be released or freed
+ * meanwhile.  @prio and @boost_slot are written under rq->lock; the
+ * task itself also reads them locklessly.
  */
 struct rwsem_sched_boost {
 	u8				nr_held;
 	u8				prio;
 	u8				boost_slot;
+	struct list_head		rq_node;
 	struct rw_semaphore		*held[RWSEM_SCHED_BOOST_SLOTS];
 } ____cacheline_aligned;
 #endif
diff --git a/init/init_task.c b/init/init_task.c
index f0cb5e2c4bec..e88cbaa384b2 100644
--- a/init/init_task.c
+++ b/init/init_task.c
@@ -138,6 +138,7 @@ struct task_struct init_task __aligned(L1_CACHE_BYTES) = {
 	.rwsem_boost	= {
 		.prio		= MAX_PRIO,
 		.boost_slot	= RWSEM_SCHED_BOOST_SLOTS,
+		.rq_node	= LIST_HEAD_INIT(init_task.rwsem_boost.rq_node),
 	},
 #endif
 #ifdef CONFIG_SMP
diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 2e0e27641ed1..a3ac87d6fb6f 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -1571,6 +1571,7 @@ static inline void rwsem_boost_fork(struct task_struct *p)
 	memset(&p->rwsem_boost, 0, sizeof(p->rwsem_boost));
 	p->rwsem_boost.prio = MAX_PRIO;
 	p->rwsem_boost.boost_slot = RWSEM_SCHED_BOOST_SLOTS;
+	INIT_LIST_HEAD(&p->rwsem_boost.rq_node);
 
 	/*
 	 * dup_task_struct() copied current->se.load without rq->lock;
diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 1ef33739679f..500d7d1230e0 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -50,6 +50,7 @@
 #include <linux/profile.h>
 #include <linux/psi.h>
 #include <linux/ratelimit.h>
+#include <linux/rwsem.h>
 #include <linux/task_work.h>
 #include <linux/rbtree_augmented.h>
 
@@ -8319,6 +8320,32 @@ static inline bool rwsem_boost_should_resched_fair(struct rq *rq,
 	return best && best != &p->se;
 }
 
+/* Link runnable rwsem holder @p onto rq->cfs.rwsem_holders. */
+static inline void rwsem_boost_rq_add(struct rq *rq, struct task_struct *p)
+{
+	if (list_empty(&p->rwsem_boost.rq_node))
+		list_add_tail(&p->rwsem_boost.rq_node, &rq->cfs.rwsem_holders);
+}
+
+/* Unlink @p from rq->cfs.rwsem_holders when leaving the rq or picked. */
+static inline void rwsem_boost_rq_del(struct rq *rq, struct task_struct *p)
+{
+	if (!static_branch_likely(&rwsem_boost_used_key))
+		return;
+	/* Check CPU-local list head first to avoid loading p->rwsem_boost. */
+	if (likely(list_empty(&rq->cfs.rwsem_holders)))
+		return;
+	if (!list_empty(&p->rwsem_boost.rq_node))
+		list_del_init(&p->rwsem_boost.rq_node);
+}
+
+/* True if @p holds an rwsem and could still be boosted by the tick. */
+static inline bool rwsem_boost_needs_scan(const struct task_struct *p)
+{
+	return READ_ONCE(p->rwsem_boost.nr_held) != 0 &&
+	       rwsem_boost_has_headroom(p);
+}
+
 /*
  * Refresh running @p's boost.  Return true if it lost the boost while
  * other fair tasks wait, so the caller should reschedule.
@@ -8328,6 +8355,8 @@ static bool rwsem_boost_refresh_curr_fair(struct rq *rq,
 {
 	int old_prio = rwsem_boost_effective_prio(p);
 
+	if (!rwsem_boost_needs_scan(p))
+		rwsem_boost_rq_del(rq, p);
 	if (!rwsem_boost_reweight_fair(rq, p))
 		return false;
 	return rwsem_boost_should_resched_fair(rq, p, old_prio);
@@ -8339,9 +8368,226 @@ void rwsem_boost_drop_fair(struct rq *rq, struct task_struct *p)
 	if (rwsem_boost_refresh_curr_fair(rq, p))
 		rwsem_boost_resched_fair(rq, p);
 }
+
+/* True if @p holds any rwsem or still carries an active boost. */
+static inline bool rwsem_boost_holding_or_active(const struct task_struct *p)
+{
+	return unlikely(READ_ONCE(p->rwsem_boost.nr_held) != 0 ||
+			rwsem_boost_active(p));
+}
+
+/*
+ * True if @p is runnable on_rq, not sleeping-delayed, not proxy-blocked
+ * on a mutex, and not running remotely.  Test se.on_rq rather than
+ * task_on_rq_queued(): sched_change_begin() dequeues the task before
+ * put_prev_task() without clearing p->on_rq.
+ */
+static inline bool rwsem_boost_can_inspect_fair(struct rq *rq,
+						struct task_struct *p)
+{
+	if (!p->se.on_rq)
+		return false;
+	if (p->se.sched_delayed)
+		return false;
+	if (task_is_blocked(p))
+		return false;
+	if (p != current && task_on_cpu(rq, p))
+		return false;
+	return true;
+}
+
+/*
+ * Link queued holder @p onto rq->cfs.rwsem_holders without reweighting:
+ * a class switch before attach_task_cfs_rq(), a mutex-blocked proxy
+ * donor, or a proxy execution context that may run elsewhere.  Reads
+ * only @p's nr_held, never held[].
+ */
+static inline void rwsem_boost_link_fair(struct rq *rq, struct task_struct *p)
+{
+	if (!p->se.on_rq)
+		return;
+	if (p->se.sched_delayed)
+		return;
+	if (!rwsem_boost_needs_scan(p))
+		return;
+	rwsem_boost_rq_add(rq, p);
+}
+
+/* Sync @p on rq->cfs.rwsem_holders and refresh its boosted weight. */
+static bool rwsem_boost_update_fair(struct rq *rq, struct task_struct *p)
+{
+	if (rwsem_boost_needs_scan(p))
+		rwsem_boost_rq_add(rq, p);
+	else
+		rwsem_boost_rq_del(rq, p);
+	return rwsem_boost_reweight_fair(rq, p);
+}
+
+/* True if boosted, queued fair task @p should preempt @curr. */
+static inline bool
+rwsem_boost_should_preempt_fair(struct rq *rq, struct task_struct *p,
+				struct task_struct *curr,
+				unsigned long old_h_weight)
+{
+	if (p->rwsem_boost.prio >= rwsem_boost_effective_prio(curr))
+		return false;
+	/*
+	 * Verify @p's propagated EEVDF weight actually increased (not
+	 * cancelled by a cgroup cap) and its deadline beats @curr,
+	 * without comparing against @curr's stale h_load.weight.
+	 */
+	if (p->se.h_load.weight <= old_h_weight)
+		return false;
+	/* Only task entities are on the EEVDF timeline, &rq->cfs. */
+	if (!entity_eligible(&rq->cfs, &p->se))
+		return false;
+	return entity_before(&p->se, &curr->se) ||
+	       !entity_eligible(&rq->cfs, &curr->se);
+}
+
+/*
+ * Track held-rwsem task @p on enqueue and refresh its load weight;
+ * called at the end of enqueue_task_fair(), once PELT and a delayed
+ * requeue are settled.
+ */
+static inline void rwsem_boost_enqueue_fair(struct rq *rq,
+					    struct task_struct *p,
+					    int flags)
+{
+	if (!static_branch_likely(&rwsem_boost_used_key))
+		return;
+	if (!rwsem_boost_holding_or_active(p))
+		return;
+
+	/*
+	 * A class switch attaches PELT only in switched_to_fair(): link
+	 * the task now and let the tick apply the boost.
+	 */
+	if (flags & ENQUEUE_CLASS) {
+		rwsem_boost_link_fair(rq, p);
+		return;
+	}
+	/*
+	 * Link a mutex-blocked proxy donor or remotely running task
+	 * without reading held[], so the tick catches it once runnable.
+	 */
+	if (!rwsem_boost_can_inspect_fair(rq, p)) {
+		rwsem_boost_link_fair(rq, p);
+		return;
+	}
+
+	rwsem_boost_update_fair(rq, p);
+}
+
+/*
+ * Under PROXY_EXEC with a fair donor, @prev is the donor and rq->curr
+ * ran on its behalf.  Link that execution context if it took an rwsem
+ * while running, so the tick can boost it once it waits for the CPU.
+ * Non-fair donors dispatch put_prev_task() through their own class, so
+ * a fair proxy context waits for its next enqueue or own preemption.
+ */
+static inline void rwsem_boost_put_proxy_fair(struct rq *rq,
+					      struct task_struct *prev)
+{
+	struct task_struct *exec = rq->curr;
+
+	if (!sched_proxy_exec())
+		return;
+	if (exec == prev)
+		return;
+	if (exec->sched_class != &fair_sched_class)
+		return;
+	rwsem_boost_link_fair(rq, exec);
+}
+
+/*
+ * Track a preempted task that acquired an rwsem while running (so
+ * enqueue_task_fair() never saw nr_held > 0) and apply any boost.
+ */
+static inline void rwsem_boost_put_prev_fair(struct rq *rq,
+					     struct task_struct *prev)
+{
+	if (!static_branch_likely(&rwsem_boost_used_key))
+		return;
+	rwsem_boost_put_proxy_fair(rq, prev);
+
+	if (!rwsem_boost_holding_or_active(prev))
+		return;
+	/*
+	 * A PROXY_EXEC mutex-blocked task stays on_rq: link it without
+	 * reweighting, so the tick sees it after an in-place wakeup.
+	 */
+	if (task_is_blocked(prev)) {
+		rwsem_boost_link_fair(rq, prev);
+		return;
+	}
+	if (rwsem_boost_can_inspect_fair(rq, prev))
+		rwsem_boost_update_fair(rq, prev);
+}
+
+#define RWSEM_BOOST_TICK_BUDGET		16
+
+/* Refresh boost for running @curr and queued rwsem holders on tick. */
+static void rwsem_boost_tick_fair(struct rq *rq, struct task_struct *curr)
+{
+	int budget = RWSEM_BOOST_TICK_BUDGET;
+	struct task_struct *p, *next;
+	bool resched = false;
+
+	if (!static_branch_likely(&rwsem_boost_used_key))
+		return;
+
+	/*
+	 * Refresh running @curr without linking it: preemption links
+	 * it if it is preempted while still holding an rwsem.
+	 */
+	if (rwsem_boost_holding_or_active(curr) &&
+	    rwsem_boost_can_inspect_fair(rq, curr))
+		resched = rwsem_boost_refresh_curr_fair(rq, curr);
+
+	list_for_each_entry_safe(p, next, &rq->cfs.rwsem_holders,
+				 rwsem_boost.rq_node) {
+		unsigned long old_h_weight;
+		int old_prio;
+
+		if (budget-- == 0) {
+			/* Resume from @p next tick; keeps rq->lock O(1). */
+			list_rotate_to_front(&p->rwsem_boost.rq_node,
+					     &rq->cfs.rwsem_holders);
+			break;
+		}
+
+		if (unlikely(p == curr)) {
+			rwsem_boost_rq_del(rq, curr);
+			continue;
+		}
+		if (!rwsem_boost_can_inspect_fair(rq, p))
+			continue;
+
+		old_prio = p->rwsem_boost.prio;
+		old_h_weight = p->se.h_load.weight;
+		if (rwsem_boost_update_fair(rq, p) &&
+		    p->rwsem_boost.prio < old_prio &&
+		    !task_current(rq, p) &&
+		    rwsem_boost_should_preempt_fair(rq, p, curr, old_h_weight))
+			resched = true;
+	}
+
+	if (resched)
+		rwsem_boost_resched_fair(rq, curr);
+}
 #else
 static inline void rwsem_boost_clear_fair(struct rq *rq,
 					  struct task_struct *p) { }
+static inline void rwsem_boost_rq_del(struct rq *rq,
+				      struct task_struct *p) { }
+static inline void rwsem_boost_enqueue_fair(struct rq *rq,
+					    struct task_struct *p,
+					    int flags) { }
+static inline void rwsem_boost_put_prev_fair(struct rq *rq,
+					     struct task_struct *prev) { }
+static inline void rwsem_boost_tick_fair(struct rq *rq,
+					 struct task_struct *curr) { }
 #endif
 
 /*
@@ -8375,6 +8621,7 @@ enqueue_task_fair(struct rq *rq, struct task_struct *p, int flags)
 
 	if (flags & ENQUEUE_DELAYED) {
 		requeue_delayed_entity(cfs_rq, se);
+		rwsem_boost_enqueue_fair(rq, p, flags);
 		return;
 	}
 
@@ -8432,6 +8679,7 @@ enqueue_task_fair(struct rq *rq, struct task_struct *p, int flags)
 	assert_list_leaf_cfs_rq(rq);
 
 	hrtick_update(rq);
+	rwsem_boost_enqueue_fair(rq, p, flags);
 }
 
 static void dequeue_hierarchy(struct task_struct *p, int flags)
@@ -8563,6 +8811,9 @@ static bool __dequeue_task(struct rq *rq, struct task_struct *p, int flags)
  */
 static bool dequeue_task_fair(struct rq *rq, struct task_struct *p, int flags)
 {
+	/* Unlink first: throttled and delayed dequeues return early. */
+	rwsem_boost_rq_del(rq, p);
+
 	if (task_is_throttled(p)) {
 		dequeue_throttled_task(p, flags);
 		return true;
@@ -10562,6 +10813,8 @@ static void put_prev_task_fair(struct rq *rq, struct task_struct *prev, struct t
 	cfs_rq = &rq->cfs;
 	se = &prev->se;
 	WARN_ON_ONCE(cfs_rq->curr != se);
+	/* Reweight before enqueueing so reweight_eevdf() skips an rb round-trip. */
+	rwsem_boost_put_prev_fair(rq, prev);
 	cfs_rq->curr = NULL;
 	if (se->on_rq)
 		__enqueue_entity(cfs_rq, se);
@@ -15554,6 +15807,8 @@ static void task_tick_fair(struct rq *rq, struct task_struct *curr, int hrtick)
 	update_misfit_status(curr, rq);
 	check_update_overutilized_status(task_rq(curr));
 
+	rwsem_boost_tick_fair(rq, curr);
+
 	task_tick_core(rq, curr);
 }
 
@@ -15720,6 +15975,7 @@ static void set_next_task_fair(struct rq *rq, struct task_struct *p, enum snt_e
 	if (type == SNT_REPICK)
 		goto repick;
 
+	rwsem_boost_rq_del(rq, p);
 	clear_buddies(cfs_rq, se);
 
 	if (on_rq)
@@ -15784,6 +16040,9 @@ void init_cfs_rq(struct cfs_rq *cfs_rq)
 	cfs_rq->tasks_timeline = RB_ROOT_CACHED;
 	cfs_rq->zero_vruntime = (u64)(-(1LL << 20));
 	raw_spin_lock_init(&cfs_rq->removed.lock);
+#ifdef CONFIG_RWSEM_SCHED_BOOST
+	INIT_LIST_HEAD(&cfs_rq->rwsem_holders);
+#endif
 }
 
 #ifdef CONFIG_FAIR_GROUP_SCHED
diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
index dd6d5973cc44..22fe3e13e350 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -715,6 +715,14 @@ struct cfs_rq {
 	 * CFS load tracking
 	 */
 	struct sched_entity	*h_curr;
+#ifdef CONFIG_RWSEM_SCHED_BOOST
+	/*
+	 * Queued fair tasks holding rwsems on the root cfs_rq (rq->cfs),
+	 * protected by rq->lock.  Fits in the alignment hole before @avg
+	 * so it shares the tasks_timeline/curr cacheline at zero size cost.
+	 */
+	struct list_head	rwsem_holders;
+#endif
 	struct sched_avg	avg;
 #ifndef CONFIG_64BIT
 	u64			last_update_time_copy;
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


