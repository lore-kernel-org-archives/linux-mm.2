Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C27E6606A32E
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 17:09:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cee45xW/
Received: by kanga.kvack.org (Postfix)
	id 620356B05BA; Thu, 17 Dec 2026 12:09:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5D10A6B05BD; Thu, 17 Dec 2026 12:09:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4BF846B05BE; Thu, 17 Dec 2026 12:09:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 11DC46B05BA
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:09:06 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 32C96A7EC6
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 17:09:02 +0000 (UTC)
X-FDA: 85554110124.09.9E4AE2A
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by imf30.hostedemail.com (Postfix) with ESMTP id 637128000D
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 17:09:00 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="cee45xW/";
	spf=pass (imf30.hostedemail.com: domain of 3KhckawkKCEk0pyrs5lyrrzzrwp.nzxwty58-xxv6lnv.z2r@flex--penghuang.bounces.google.com designates 74.125.82.198 as permitted sender) smtp.mailfrom=3KhckawkKCEk0pyrs5lyrrzzrwp.nzxwty58-xxv6lnv.z2r@flex--penghuang.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797527340;
	b=GiocXiJtaXc8eLkQ2oZPqV91Xa/QUGHR0SQv7AFIbfYk5KW38KPQRFhdm5TAqKFHixbsHc
	MKVzol9BHQ6VvBlL9iQasDa648xf9ieQ4aJn8aDbzi4J+ZA8Wp0L7RK8lQ/DKwRqMAiAVN
	DJ25fsW1rYxrDjD1Ley1sTmECXLNR4I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797527340;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3hH2J0P8ovJRVPvRiihDgKuWLEO0Dz8418Q8A7P3rnI=;
	b=tc+mSbTPvQ8zwmepx2n/xjDYPuD6yJp6U6HL9Uq10gKsk4MAVBXbDfXRGGvwV/tJkbgIQ3
	qna/tkm/52zzCl8zucmi+PSDeJR/tVUtA97JWtoZvphvseNOqVB+OaT7NwiyHyXR5OR5tF
	G0eswCZvOZ/z3ZGIkGY9eRgIzMngoi8=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="cee45xW/";
	spf=pass (imf30.hostedemail.com: domain of 3KhckawkKCEk0pyrs5lyrrzzrwp.nzxwty58-xxv6lnv.z2r@flex--penghuang.bounces.google.com designates 74.125.82.198 as permitted sender) smtp.mailfrom=3KhckawkKCEk0pyrs5lyrrzzrwp.nzxwty58-xxv6lnv.z2r@flex--penghuang.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so1180519eec.1
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 09:09:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797527339; x=1798132139; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3hH2J0P8ovJRVPvRiihDgKuWLEO0Dz8418Q8A7P3rnI=;
        b=cee45xW/jugyc0K/zE8vuR5Mp8+vgrYYBuGkG+y0hiOCVnZ1l7ALqUbvtTQ/NDBWBc
         W654IifOo4D03krVutzXTlzN0PmKTjrQso3RKQb4TtQ266b7+Tt+vCVnPbXEiwqoNQgV
         NfB+Pb/L59L+ZsWTmKAE/ygi5aOEzwDMcoYWKSXNvK1pTqEqqjZI2NsXqUIci8ECiBVD
         9LfRMUacZAszpcsUhPzAwaGRmCzrd4j/G8xtzp3auL6+Fo08HwCRXxO70HE34U8jBVlG
         W0iaO9k0PyWz8iYyGRZ8L8dV0Nzdlyt/QIQq2mRriWDIx0axtkn3T8ba5nrRa0LbESbH
         h0lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527339; x=1798132139;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3hH2J0P8ovJRVPvRiihDgKuWLEO0Dz8418Q8A7P3rnI=;
        b=fZKHNxuFmx2yUV9fJkiYvGnEFQYLtUEmtpruq1p8BzbLExyGF3sBbW2oIS6I0iUuLO
         mTYZLVp3O6CNRMEtmzJuLIYPQkwXq8FVydZmuOLkAIouTrhfQm2sSr8LokfbwmkPXgfW
         9SznZRoslYFo4CYmgm70WwDc+Yt4V8ODiKUBNEMKHWUUtlVEibfu8j9k9Dx46SO0Kjhf
         Ayqh2iaD49GVd4jEI8IxUN33/2wnYUsbncbjFAUP6MT0z47SxeWkznzNrJLKfG15NSZ1
         T0jBXop4e8mD6/C+PYVuttTAO33W44vvzrV/wFSTS4DwbGjfgy6GH0ocFdU8x1Bo3wef
         S01w==
X-Forwarded-Encrypted: i=1; AL+hErHcBzWu3zjgm+SSJ4qxIfkCt9z/CberosxJXtr3ikJVLV6fkr7psWC07B2QbsoMjnpf84sUBdjVPA==@kvack.org
X-Gm-Message-State: AB4q+uEBfncbjV8a4Mkdssdy5tjpb4f+xLFRd9WfkBiPusVknQ37rCdU
	E41UjSWdsG1ZabMt1DTPu408FU1YE02Y77KrI51BmAP8cofoOXtVrzgu2qF5WGPvF1ngH9vbskS
	lTSN0gGHoaYSuELSWzQ==
X-Received: from dycqw14-n1.prod.google.com ([2002:a05:7300:c00e:10b0:38a:5131:792a])
 (user=penghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:cd93:b0:38a:3cd6:10ee with SMTP id 5a478bee46e88-38a7222300amr2972201eec.4.1797527338311;
 Thu, 17 Dec 2026 09:08:58 -0800 (PST)
Date: Thu, 17 Dec 2026 09:08:43 -0800
In-Reply-To: <20261217170850.3003141-1-penghuang@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261217170850.3003141-1-penghuang@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217170850.3003141-5-penghuang@google.com>
Subject: [RFC PATCH v3 4/6] sched: Apply rwsem holder boost to the fair load weight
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
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 637128000D
X-Rspam-User:
X-Stat-Signature: xqdkt7rprhgz6q7qgsz3ocm9t49rt4zt
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DIET_1,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797527340-287668
X-HE-Meta: U2FsdGVkX1+IhUiGPMOMGqzEmt5zGU2iIdZfqqXaxRxVuu6cjVtjkQ9fUeXk/MXBxwCohYopI1IwNINRgdvaMrY2u+FCX6bBpH2qPdRQJjnXsKWc4b+JjJc26kPM0PviyDiGBrmRggZXa+9dwy29JOko1NJ+/zYQe+E9Xe4tf41GL3n0r0oEbUVTcKdtjllHh8ceA8ONJkNmL5pMV+KHP8sh9CIiDVz9/qhZYE4O/DrLN0dirOtFXC5hQic+W+5AtKI57y1Rv/GrXxQrshofxax8kItkoGwePK9loYkYhNm2N43XpUHTu4Coxd+hy5AFtMtFiL5zAjcfBo4Zb7x2Xzr/GKtZAVglfN4uGKCPr9tovUoueOrASQy4nx5jTb283mBxHkYm2kp9wwOFAU/I7irOqy4YrW238BpAfuFZ8fnCeYipgS5P9Xqr6DS5QGwjP6hLitf8tI4+guMLBw6BWYkWVPgMNCI/641vUQMQQ35tYX9+QJJUHHZb44fypWv46QjmxC6gFRSKyxfyJYZbfdBmlp0Owr6o1QAKH/GMxDLsQj8/9yi9qffPJAlKyZQucMiRNs5FO0yZRAgn71EwEAVTTOEXSaQuovcX2y0wu1HVoaSBXF+2TZRDbwHX6t2KyZqkWKhqduBzBdSktNbHpfMyD0XZAx2rLtd/3V9hN9cVz65bHMgGTDmfGzVEs2RE3l8kY44bLobPJxEJkyRL6v9GGpy9C1P+5/0cwtVNd/mCiHdcAFEI1w3fBb8sQ/329FzlHTOxlDFjA8N/5kKNlifYYlIw+YED5aGtIxvIa7W60yY1rMalWTc4DV0mcGJT2oeuGKoMTZ75sjaLrN3tl4nKhh7gZkPgQxjn7Z+hAM84KkZV9cCCe9wBxa3wQ98+LhLP3+g38wIEOeWr03tECGfwUiz4AdeJJoW+SR/a6BesQRlFaxRxBIydoaHIA71KnvPgCe8EqZ2817hpWGH
 HIQasWdj
 cPeUGQfQ9JwMU+/sPCKs4k2bKvyL41gzpUqnNFsu8ew5zHCbaY+sbpCD24rKc1+B3rclv/1C7Uce9Sw3TrHT5e2WwW/AD7SWMjFsoGVsT949hh1Ux6Cu8AfW4IdrsL1lbM95eiE02YFQhK6uMSrah6wK5AgYmrtIHM6+QT86FAWWbM4WzypLfUXg7NtVa6R7nVFMkxJtHmtH2ArRFAND6AWA9dn/FlkdI2Z9b/thcbbS7OJI2O3tOtXBklJEx5x8M7XJfd8Q+TvwTIO4cTM5xCU0W6PouLNmNHQ9PSjy38h45J+EDIJjEvEmRm+8NSc9afX5h4pT26D1TEtC2bbVMEMJya37EuMhUS5euO+diQrBvBuJE9hKqWgEh6ztzut1txKsN4FzCqZNn4Hb/S/xzsorSb0cP8/84VFMXBXgs1N56hfrTI3O4mAdzE6Vy+4PlgzOe9772NNCXcV1prvTBtNliE4Vd83uRg2Mgc3wl1cTCiMEs/b5KCMqL1AsnwHZ7KFmLZThm0lIrBpmZEUiaOM5ZzgzIHJqnUSdlsNvy1eC2x0TiUQUh7VYpiFdp9rUX7VmycyzPLRp8K0V53DsLH/8YMOJxWqvC8fJqeuP/PnnQ4ol/O5xUnpjQNVafqeZkMMbdWIjlS59kAlmF5PEhqpcSQZsSWFsBx+HTJlYVnUki+6qEfTdb7T3aWUYyFiTieUJzL6dQCCA3LRxbYdqYnHPmBPE94Jp4nx7PV4SZ0851Lt2YDar2MT+B5UMf57kUWlKcwO6exB2iE9//c8iGCO2q3xI4ZQByAAMikujmKeO083gLiOEXVpdcn9q7o3Zwrx96Vn35/QtpGot3gipFZ/aA8g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The previous patch publishes how urgent an rwsem's waiters are, but a
preempted holder still runs at its own weight and keeps them blocked.

Add p->rwsem_boost.prio (MAX_PRIO when none) and feed it into
set_load_weight().  p->prio, static_prio and rt_mutex PI are never
touched: a boost only raises the fair load weight (capped at nice -20)
and never leaves the fair class.

rwsem_boost_calc_prio() scans the held slots via
rwsem_top_waiter_prio() and boosts only when a waiter outranks the
holder.  On unlock, downgrade_write(), or a signal-interrupted read
wait, a boosted task recomputes without locks and takes rq->lock only
if its boost dropped, rescheduling if other fair tasks are runnable on
its CPU.  Leaving the fair class clears the boost; queued waiters also
sample their own boost so it propagates across rwsem chains.

The next patch adds the fair-class paths that apply the boost.

Signed-off-by: Peng Huang <penghuang@google.com>
---
 include/linux/rwsem.h  |   1 +
 include/linux/sched.h  |   7 ++
 init/init_task.c       |   6 ++
 kernel/locking/rwsem.c | 103 ++++++++++++++++++++++++-----
 kernel/sched/core.c    | 113 ++++++++++++++++++++++++++++---
 kernel/sched/fair.c    | 146 +++++++++++++++++++++++++++++++++++++++++
 kernel/sched/sched.h   |  57 ++++++++++++++++
 7 files changed, 408 insertions(+), 25 deletions(-)

diff --git a/include/linux/rwsem.h b/include/linux/rwsem.h
index 9385a721ddcd..55c31f628097 100644
--- a/include/linux/rwsem.h
+++ b/include/linux/rwsem.h
@@ -375,6 +375,7 @@ DECLARE_STATIC_KEY_TRUE(rwsem_boost_used_key);
 void rwsem_boost_track_owned(struct rw_semaphore *sem);
 void rwsem_boost_untrack(struct rw_semaphore *sem);
 bool rwsem_boost_set(bool enable);
+void rwsem_boost_drop(void);
 #else
 static inline void rwsem_boost_track_owned(struct rw_semaphore *sem)
 {
diff --git a/include/linux/sched.h b/include/linux/sched.h
index 5e48ff58e7d0..55e9f624ab8c 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -840,6 +840,8 @@ struct task_ipi_mask { };
 /**
  * struct rwsem_sched_boost - per-task rw_semaphore boost state
  * @nr_held:	number of non-NULL entries in @held
+ * @prio:	fair priority lent by waiters on @held, MAX_PRIO if none
+ * @boost_slot:	@held slot that set @prio, or RWSEM_SCHED_BOOST_SLOTS
  * @held:	rw_semaphores held, one slot per tracked acquisition
  *
  * Only the task itself writes @nr_held and @held, so the lock
@@ -847,9 +849,14 @@ struct task_ipi_mask { };
  * be granted (a blocking reader fills it before it queues) and cleared
  * before the rwsem is released or the wait is abandoned, so a
  * non-NULL slot always names an rwsem the task holds or waits for.
+ *
+ * @prio and @boost_slot are written under rq->lock; the task itself
+ * also reads them locklessly.
  */
 struct rwsem_sched_boost {
 	u8				nr_held;
+	u8				prio;
+	u8				boost_slot;
 	struct rw_semaphore		*held[RWSEM_SCHED_BOOST_SLOTS];
 } ____cacheline_aligned;
 #endif
diff --git a/init/init_task.c b/init/init_task.c
index ce7c2b07d855..f0cb5e2c4bec 100644
--- a/init/init_task.c
+++ b/init/init_task.c
@@ -134,6 +134,12 @@ struct task_struct init_task __aligned(L1_CACHE_BYTES) = {
 		.time_slice	= RR_TIMESLICE,
 	},
 	.tasks		= LIST_HEAD_INIT(init_task.tasks),
+#ifdef CONFIG_RWSEM_SCHED_BOOST
+	.rwsem_boost	= {
+		.prio		= MAX_PRIO,
+		.boost_slot	= RWSEM_SCHED_BOOST_SLOTS,
+	},
+#endif
 #ifdef CONFIG_SMP
 	.pushable_tasks	= PLIST_NODE_INIT(init_task.pushable_tasks, MAX_PRIO),
 #endif
diff --git a/kernel/locking/rwsem.c b/kernel/locking/rwsem.c
index 15275a0822ed..1e311f7aceb2 100644
--- a/kernel/locking/rwsem.c
+++ b/kernel/locking/rwsem.c
@@ -132,35 +132,79 @@ static inline void rwsem_boost_track_trylock(struct rw_semaphore *sem)
  * another task can acquire or free @sem, scheduler inspection no
  * longer finds it.  Unlike tracking, ignore rwsem_boost_key and
  * irqs_disabled() so no slot outlives its lock; an acquire that was
- * not tracked can only end tracking early (losing boost).
+ * not tracked can only end tracking early (losing boost).  Unlock
+ * paths drop the boost themselves after the wakeup when a slot was
+ * cleared; rwsem_boost_untrack() does both for handoff callers.
  *
- * Return true if a tracked slot was cleared.
+ * Return the cleared slot index, or -1 if @sem was not tracked.
  */
-static inline bool __rwsem_boost_untrack(struct rw_semaphore *sem)
+static inline int __rwsem_boost_untrack(struct rw_semaphore *sem)
 {
 	struct rwsem_sched_boost *b;
 	u8 nr;
 	int i;
 
 	if (!static_branch_likely(&rwsem_boost_used_key))
-		return false;
+		return -1;
 
 	b = &current->rwsem_boost;
 	nr = b->nr_held;
 	if (nr == 0)
-		return false;
+		return -1;
 	/* IRQ/softirq unlocks pair with untracked trylocks. */
 	if (unlikely(!in_task()))
-		return false;
+		return -1;
 
 	for (i = 0; i < RWSEM_SCHED_BOOST_SLOTS; i++) {
 		if (b->held[i] == sem) {
 			WRITE_ONCE(b->held[i], NULL);
 			WRITE_ONCE(b->nr_held, nr - 1);
-			return true;
+			return i;
 		}
 	}
-	return false;
+	return -1;
+}
+
+static inline void rwsem_boost_maybe_drop_slot(int slot)
+{
+	struct rwsem_sched_boost *b;
+	u8 bslot;
+
+	if (slot < 0)
+		return;
+	if (!static_branch_likely(&rwsem_boost_used_key))
+		return;
+	b = &current->rwsem_boost;
+	if (likely(READ_ONCE(b->prio) == MAX_PRIO))
+		return;
+	/*
+	 * Skip unrelated inner unlocks while the boosting slot still
+	 * holds its rwsem, avoiding a bounce on the outer sem->count.
+	 */
+	bslot = READ_ONCE(b->boost_slot);
+	if (bslot < RWSEM_SCHED_BOOST_SLOTS && bslot != slot &&
+	    b->held[bslot])
+		return;
+	if (likely(in_task()))
+		rwsem_boost_drop();
+}
+
+static inline void rwsem_boost_maybe_drop_sem(struct rw_semaphore *sem)
+{
+	struct rwsem_sched_boost *b;
+	u8 bslot;
+
+	if (!static_branch_likely(&rwsem_boost_used_key))
+		return;
+	b = &current->rwsem_boost;
+	if (likely(READ_ONCE(b->prio) == MAX_PRIO))
+		return;
+	bslot = READ_ONCE(b->boost_slot);
+	if (bslot < RWSEM_SCHED_BOOST_SLOTS && b->held[bslot] != sem &&
+	    b->held[bslot])
+		return;
+	if (likely(in_task()))
+		rwsem_boost_drop();
 }
 
 /**
@@ -182,13 +226,16 @@ EXPORT_SYMBOL_GPL(rwsem_boost_track_owned);
  * @sem: rwsem that current holds
  *
  * Internal helper for rwsem_disown_read() and down_read_non_owner().
- * Task context only.
+ * Drops any boost that @sem gave current.  Task context only.
  */
 void rwsem_boost_untrack(struct rw_semaphore *sem)
 {
+	int slot;
+
 	preempt_disable();
-	__rwsem_boost_untrack(sem);
+	slot = __rwsem_boost_untrack(sem);
 	preempt_enable();
+	rwsem_boost_maybe_drop_slot(slot);
 }
 EXPORT_SYMBOL_GPL(rwsem_boost_untrack);
 #else
@@ -200,9 +247,17 @@ static inline void rwsem_boost_track_trylock(struct rw_semaphore *sem)
 {
 }
 
-static inline bool __rwsem_boost_untrack(struct rw_semaphore *sem)
+static inline int __rwsem_boost_untrack(struct rw_semaphore *sem)
+{
+	return -1;
+}
+
+static inline void rwsem_boost_maybe_drop_slot(int slot)
+{
+}
+
+static inline void rwsem_boost_maybe_drop_sem(struct rw_semaphore *sem)
 {
-	return false;
 }
 #endif
 
@@ -565,7 +620,8 @@ struct rwsem_waiter *next_waiter(const struct rw_semaphore *sem,
 /*
  * Sample current's priority for boost decisions before taking
  * wait_lock, so recalc never chases w->task.  SCHED_IDLE ranks below
- * nice 19 unless PI-boosted into RT, and nice -20 caps it to protect
+ * nice 19 unless PI-boosted into RT, a transitive rwsem boost counts
+ * without changing current->prio, and nice -20 caps it to protect
  * RT/DL.
  */
 static inline void rwsem_waiter_init_prio(struct rwsem_waiter *waiter)
@@ -579,6 +635,7 @@ static inline void rwsem_waiter_init_prio(struct rwsem_waiter *waiter)
 	prio = READ_ONCE(current->prio);
 	if (READ_ONCE(current->policy) == SCHED_IDLE && prio >= MAX_RT_PRIO)
 		prio = MAX_PRIO;
+	prio = min_t(int, prio, READ_ONCE(current->rwsem_boost.prio));
 	waiter->boost_prio = max_t(int, prio, MAX_RT_PRIO);
 }
 
@@ -1402,12 +1459,16 @@ rwsem_down_read_slowpath(struct rw_semaphore *sem, long count, unsigned int stat
 	long adjustment = -RWSEM_READER_BIAS;
 	long rcnt = (count >> RWSEM_READER_SHIFT);
 	struct rwsem_waiter waiter, *first;
+	int slot;
 	DEFINE_WAKE_Q(wake_q);
 
 	/*
+	 * Sample waiter priority before tracking @sem, so a tick cannot
+	 * boost current from @sem's own wait queue and poison it.
 	 * Track @sem before queueing, as rwsem_mark_wake() grants the
 	 * lock to queued readers before they run; out_nolock untracks.
 	 */
+	rwsem_waiter_init_prio(&waiter);
 	rwsem_boost_track(sem);
 
 	/*
@@ -1446,7 +1507,6 @@ rwsem_down_read_slowpath(struct rw_semaphore *sem, long count, unsigned int stat
 	waiter.type = RWSEM_WAITING_FOR_READ;
 	waiter.timeout = jiffies + RWSEM_WAIT_TIMEOUT;
 	waiter.handoff_set = false;
-	rwsem_waiter_init_prio(&waiter);
 
 	raw_spin_lock_irq(&sem->wait_lock);
 	first = sem->first_waiter;
@@ -1517,9 +1577,11 @@ rwsem_down_read_slowpath(struct rw_semaphore *sem, long count, unsigned int stat
 
 out_nolock:
 	/* Under wait_lock: drop the slot before @sem may be freed. */
-	__rwsem_boost_untrack(sem);
+	slot = __rwsem_boost_untrack(sem);
 	rwsem_del_wake_waiter(sem, &waiter, &wake_q);
 	__set_current_state(TASK_RUNNING);
+	/* Undo any boost that the signal wakeup took from the slot. */
+	rwsem_boost_maybe_drop_slot(slot);
 	lockevent_inc(rwsem_rlock_fail);
 	trace_contention_end(sem, -EINTR);
 	return ERR_PTR(-EINTR);
@@ -1782,13 +1844,14 @@ static inline int __down_write_trylock(struct rw_semaphore *sem)
  */
 static inline void __up_read(struct rw_semaphore *sem)
 {
+	int slot;
 	long tmp;
 
 	DEBUG_RWSEMS_WARN_ON(sem->magic != sem, sem);
 	DEBUG_RWSEMS_WARN_ON(!is_rwsem_reader_owned(sem), sem);
 
 	preempt_disable();
-	__rwsem_boost_untrack(sem);
+	slot = __rwsem_boost_untrack(sem);
 	rwsem_clear_reader_owned(sem);
 	tmp = atomic_long_add_return_release(-RWSEM_READER_BIAS, &sem->count);
 	DEBUG_RWSEMS_WARN_ON(tmp < 0, sem);
@@ -1800,6 +1863,9 @@ static inline void __up_read(struct rw_semaphore *sem)
 		rwsem_wake(sem);
 	}
 	preempt_enable();
+
+	/* Drop any boost after the wakeup, with preemption enabled. */
+	rwsem_boost_maybe_drop_slot(slot);
 }
 
 /*
@@ -1807,6 +1873,7 @@ static inline void __up_read(struct rw_semaphore *sem)
  */
 static inline void __up_write(struct rw_semaphore *sem)
 {
+	int slot;
 	long tmp;
 
 	DEBUG_RWSEMS_WARN_ON(sem->magic != sem, sem);
@@ -1818,7 +1885,7 @@ static inline void __up_write(struct rw_semaphore *sem)
 			    !rwsem_test_oflags(sem, RWSEM_NONSPINNABLE), sem);
 
 	preempt_disable();
-	__rwsem_boost_untrack(sem);
+	slot = __rwsem_boost_untrack(sem);
 	rwsem_clear_owner(sem);
 	tmp = atomic_long_fetch_add_release(-RWSEM_WRITER_LOCKED, &sem->count);
 	if (unlikely(tmp & RWSEM_FLAG_WAITERS)) {
@@ -1826,6 +1893,7 @@ static inline void __up_write(struct rw_semaphore *sem)
 		rwsem_wake(sem);
 	}
 	preempt_enable();
+	rwsem_boost_maybe_drop_slot(slot);
 }
 
 /*
@@ -1852,6 +1920,7 @@ static inline void __downgrade_write(struct rw_semaphore *sem)
 		rwsem_downgrade_wake(sem);
 	}
 	preempt_enable();
+	rwsem_boost_maybe_drop_sem(sem);
 }
 
 #else /* !CONFIG_PREEMPT_RT */
diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index ea89471d4743..2e0e27641ed1 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -39,6 +39,7 @@
 #include <linux/sched/nohz.h>
 #include <linux/sched/rseq_api.h>
 #include <linux/sched/rt.h>
+#include <linux/rwsem.h>
 
 #include <linux/context_tracking.h>
 #include <linux/cpuset.h>
@@ -1562,18 +1563,113 @@ int tg_nop(struct task_group *tg, void *data)
 }
 #endif
 
+#ifdef CONFIG_RWSEM_SCHED_BOOST
+static inline void rwsem_boost_fork(struct task_struct *p)
+{
+	BUILD_BUG_ON(MAX_PRIO > U8_MAX);
+
+	memset(&p->rwsem_boost, 0, sizeof(p->rwsem_boost));
+	p->rwsem_boost.prio = MAX_PRIO;
+	p->rwsem_boost.boost_slot = RWSEM_SCHED_BOOST_SLOTS;
+
+	/*
+	 * dup_task_struct() copied current->se.load without rq->lock;
+	 * it may be boosted or torn.  Recompute it so the child neither
+	 * inherits the boost nor seeds its PELT load_avg from it.
+	 */
+	set_load_weight(p, false);
+}
+
+/**
+ * rwsem_boost_calc_prio - Compute @p's rwsem boost priority
+ * @p: task whose held rwsems are inspected
+ * @best_slot: optional out-parameter for the slot supplying the boost
+ *
+ * Callers must ensure @p cannot run elsewhere (see struct
+ * rwsem_sched_boost).
+ *
+ * Return: the lowest fair priority of any waiter on @p's held rwsems
+ * if it outranks @p, or MAX_PRIO otherwise.
+ */
+int rwsem_boost_calc_prio(struct task_struct *p, u8 *best_slot)
+{
+	struct rwsem_sched_boost *b = &p->rwsem_boost;
+	int base_prio = rwsem_boost_base_prio(p);
+	u8 slot = RWSEM_SCHED_BOOST_SLOTS;
+	int best = MAX_PRIO;
+	int i;
+
+	if (best_slot)
+		*best_slot = RWSEM_SCHED_BOOST_SLOTS;
+
+	if (base_prio <= MAX_RT_PRIO)
+		return MAX_PRIO;
+
+	if (READ_ONCE(b->nr_held) == 0)
+		return MAX_PRIO;
+
+	for (i = 0; i < RWSEM_SCHED_BOOST_SLOTS; i++) {
+		struct rw_semaphore *sem = READ_ONCE(b->held[i]);
+		int wprio;
+
+		if (!sem)
+			continue;
+		wprio = rwsem_top_waiter_prio(sem);
+		if (wprio < best) {
+			best = wprio;
+			slot = i;
+			if (best <= MAX_RT_PRIO)
+				break;
+		}
+	}
+
+	/* Cap at nice -20; boost only if the waiter outranks @p. */
+	best = max_t(int, best, MAX_RT_PRIO);
+	if (best >= base_prio)
+		return MAX_PRIO;
+	if (best_slot)
+		*best_slot = slot;
+	return best;
+}
+
+/**
+ * rwsem_boost_drop - Drop current's rwsem boost after releasing a lock
+ *
+ * Only current writes its held[] and it still holds every rwsem listed
+ * there, so the boost can be recomputed without rq->lock.  Take the
+ * lock only if the boost dropped: releasing an rwsem that did not set
+ * it changes nothing, and upgrades are left to enqueue, preemption and
+ * the tick.
+ */
+void rwsem_boost_drop(void)
+{
+	struct task_struct *p = current;
+	struct rq_flags rf;
+	struct rq *rq;
+	u8 best_slot;
+	int new_prio;
+
+	new_prio = rwsem_boost_calc_prio(p, &best_slot);
+	if (new_prio <= READ_ONCE(p->rwsem_boost.prio) &&
+	    best_slot == READ_ONCE(p->rwsem_boost.boost_slot))
+		return;
+
+	rq = task_rq_lock(p, &rf);
+	if (p->sched_class == &fair_sched_class) {
+		update_rq_clock(rq);
+		rwsem_boost_drop_fair(rq, p);
+	}
+	task_rq_unlock(rq, p, &rf);
+}
+#else
+static inline void rwsem_boost_fork(struct task_struct *p) { }
+#endif
+
 void set_load_weight(struct task_struct *p, bool update_load)
 {
-	int prio = p->static_prio - MAX_RT_PRIO;
 	struct load_weight lw;
 
-	if (task_has_idle_policy(p)) {
-		lw.weight = scale_load(WEIGHT_IDLEPRIO);
-		lw.inv_weight = WMULT_IDLEPRIO;
-	} else {
-		lw.weight = scale_load(sched_prio_to_weight[prio]);
-		lw.inv_weight = sched_prio_to_wmult[prio];
-	}
+	calc_load_weight(p, &lw);
 
 	/*
 	 * SCHED_OTHER tasks have to update their load when changing their
@@ -4916,6 +5012,7 @@ int sched_fork(u64 clone_flags, struct task_struct *p)
 	 * Make sure we do not leak PI boosting priority to the child.
 	 */
 	p->prio = current->normal_prio;
+	rwsem_boost_fork(p);
 
 	uclamp_fork(p);
 
diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 2d9d3d686261..1ef33739679f 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -8199,6 +8199,151 @@ static inline void update_curr_eevdf(struct cfs_rq *cfs_rq)
 	update_curr(cfs_rq_of(cfs_rq->curr));
 }
 
+#ifdef CONFIG_RWSEM_SCHED_BOOST
+/*
+ * Recompute fair task @p's load weight from its held rwsems without
+ * touching p->prio, so rt_mutex PI and syscall priorities stay
+ * orthogonal.  Callers hold @rq->lock with @p attached to cfs_rq->avg
+ * and not running elsewhere (see struct rwsem_sched_boost).
+ */
+static bool rwsem_boost_reweight_fair(struct rq *rq, struct task_struct *p)
+{
+	struct sched_entity *se = &p->se;
+	struct cfs_rq *cfs_rq = cfs_rq_of(se);
+	struct load_weight lw;
+	u8 best_slot;
+	int new_boost;
+
+	lockdep_assert_rq_held(rq);
+
+	new_boost = rwsem_boost_calc_prio(p, &best_slot);
+	if (new_boost == p->rwsem_boost.prio) {
+		if (best_slot != p->rwsem_boost.boost_slot)
+			WRITE_ONCE(p->rwsem_boost.boost_slot, best_slot);
+		return false;
+	}
+
+	/* Sync @se and its cfs_rq PELT before reweight_entity(). */
+	update_load_avg(cfs_rq, se, UPDATE_TG);
+	WRITE_ONCE(p->rwsem_boost.prio, new_boost);
+	WRITE_ONCE(p->rwsem_boost.boost_slot, best_slot);
+	calc_load_weight(p, &lw);
+
+	if (se->on_rq)
+		update_curr_fair(rq);
+	reweight_entity(cfs_rq, se, lw.weight);
+	se->load.inv_weight = lw.inv_weight;
+
+	if (se->on_rq) {
+		struct sched_entity *gse = se;
+		struct cfs_rq *gcfs_rq;
+		unsigned long weight = NICE_0_LOAD;
+		bool has_parent = IS_ENABLED(CONFIG_FAIR_GROUP_SCHED) &&
+				  parent_entity(se);
+
+		for_each_sched_entity(gse, gcfs_rq) {
+			if (has_parent) {
+				update_load_avg(gcfs_rq, gse, UPDATE_TG);
+				update_cfs_group(gse);
+			}
+			weight = __calc_prop_weight(gcfs_rq, gse, weight);
+		}
+		reweight_eevdf(&rq->cfs, se, weight, true);
+	}
+	return true;
+}
+
+/*
+ * Clear @p's rwsem boost when it leaves fair_sched_class, so unlocking
+ * outside CFS never leaves a stale weight behind.  This runs before
+ * detach_task_cfs_rq(), so handle PELT like detach_entity_cfs_rq().
+ */
+static void rwsem_boost_clear_fair(struct rq *rq, struct task_struct *p)
+{
+	struct sched_entity *se = &p->se;
+
+	lockdep_assert_rq_held(rq);
+
+	if (!rwsem_boost_active(p))
+		return;
+
+	/*
+	 * Wakeup still pending: no cfs_rq holds this load yet, but
+	 * rescale se->avg.load_avg to the restored weight so a later
+	 * attach_entity_load_avg() does not inflate load_sum.
+	 */
+	if (se->avg.last_update_time == 0) {
+		WRITE_ONCE(p->rwsem_boost.prio, MAX_PRIO);
+		WRITE_ONCE(p->rwsem_boost.boost_slot, RWSEM_SCHED_BOOST_SLOTS);
+		set_load_weight(p, false);
+		se->avg.load_avg = div_u64(se_weight(se) * se->avg.load_sum,
+					   get_pelt_divider(&se->avg));
+		return;
+	}
+	/* Sync @se and its cfs_rq PELT before reweight_entity(). */
+	update_load_avg(cfs_rq_of(se), se, 0);
+	WRITE_ONCE(p->rwsem_boost.prio, MAX_PRIO);
+	WRITE_ONCE(p->rwsem_boost.boost_slot, RWSEM_SCHED_BOOST_SLOTS);
+	set_load_weight(p, true);
+}
+
+/*
+ * Cancel @curr's slice protection and resched it.  Not lazy: a boost
+ * change, like a priority change in prio_changed_fair(), should not
+ * wait for the next tick.
+ */
+static void rwsem_boost_resched_fair(struct rq *rq, struct task_struct *curr)
+{
+	cancel_protect_slice(&curr->se);
+	resched_curr(rq);
+}
+
+/* True if running @p lost weight and another eligible fair task beats it. */
+static inline bool rwsem_boost_should_resched_fair(struct rq *rq,
+						   struct task_struct *p,
+						   int old_prio)
+{
+	struct sched_entity *best;
+
+	if (rwsem_boost_effective_prio(p) <= old_prio)
+		return false;
+	if (!task_current_donor(rq, p))
+		return false;
+	if (rq->cfs.h_nr_runnable <= 1)
+		return false;
+
+	/* Dequeue any eligible sched_delayed sleepers like wakeup_preempt. */
+	do {
+		best = pick_next_entity(rq, false);
+	} while (unlikely(!best) && rq->cfs.h_nr_runnable > 1);
+	return best && best != &p->se;
+}
+
+/*
+ * Refresh running @p's boost.  Return true if it lost the boost while
+ * other fair tasks wait, so the caller should reschedule.
+ */
+static bool rwsem_boost_refresh_curr_fair(struct rq *rq,
+					  struct task_struct *p)
+{
+	int old_prio = rwsem_boost_effective_prio(p);
+
+	if (!rwsem_boost_reweight_fair(rq, p))
+		return false;
+	return rwsem_boost_should_resched_fair(rq, p, old_prio);
+}
+
+/* Refresh @p's boost weight after rwsem unlock or downgrade_write(). */
+void rwsem_boost_drop_fair(struct rq *rq, struct task_struct *p)
+{
+	if (rwsem_boost_refresh_curr_fair(rq, p))
+		rwsem_boost_resched_fair(rq, p);
+}
+#else
+static inline void rwsem_boost_clear_fair(struct rq *rq,
+					  struct task_struct *p) { }
+#endif
+
 /*
  * The enqueue_task method is called before nr_running is
  * increased. Here we update the fair scheduling stats and
@@ -15538,6 +15683,7 @@ static void switching_from_fair(struct rq *rq, struct task_struct *p)
 
 static void switched_from_fair(struct rq *rq, struct task_struct *p)
 {
+	rwsem_boost_clear_fair(rq, p);
 	detach_task_cfs_rq(p);
 }
 
diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
index 32f76551a0c5..dd6d5973cc44 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -4420,4 +4420,61 @@ void sched_push_current_non_preferred_cpu(struct rq *rq);
 static inline void sched_push_current_non_preferred_cpu(struct rq *rq) { }
 #endif
 
+#ifdef CONFIG_RWSEM_SCHED_BOOST
+static inline bool rwsem_boost_active(const struct task_struct *p)
+{
+	return p->rwsem_boost.prio < MAX_PRIO;
+}
+
+/*
+ * Base CFS prio for boost decisions.  SCHED_IDLE tasks keep
+ * static_prio == NICE_TO_PRIO(0) but rank below nice 19.
+ */
+static inline int rwsem_boost_base_prio(const struct task_struct *p)
+{
+	return idle_policy(READ_ONCE(p->policy)) ?
+	       MAX_PRIO : READ_ONCE(p->static_prio);
+}
+
+/* True if @p is below nice -20 and can still be boosted. */
+static inline bool rwsem_boost_has_headroom(const struct task_struct *p)
+{
+	return rwsem_boost_base_prio(p) > MAX_RT_PRIO;
+}
+
+/* Effective fair prio; MAX_PRIO for an unboosted SCHED_IDLE task. */
+static inline int rwsem_boost_effective_prio(const struct task_struct *p)
+{
+	return min_t(int, rwsem_boost_base_prio(p), p->rwsem_boost.prio);
+}
+
+int rwsem_boost_calc_prio(struct task_struct *p, u8 *best_slot);
+void rwsem_boost_drop_fair(struct rq *rq, struct task_struct *p);
+#else
+static inline bool rwsem_boost_active(const struct task_struct *p)
+{
+	return false;
+}
+
+static inline int rwsem_boost_effective_prio(const struct task_struct *p)
+{
+	return p->static_prio;
+}
+#endif
+
+static inline void calc_load_weight(struct task_struct *p,
+				    struct load_weight *lw)
+{
+	int prio = rwsem_boost_effective_prio(p) - MAX_RT_PRIO;
+
+	/* Boosted SCHED_IDLE holders use normal nice weights. */
+	if (task_has_idle_policy(p) && !rwsem_boost_active(p)) {
+		lw->weight = scale_load(WEIGHT_IDLEPRIO);
+		lw->inv_weight = WMULT_IDLEPRIO;
+	} else {
+		lw->weight = scale_load(sched_prio_to_weight[prio]);
+		lw->inv_weight = sched_prio_to_wmult[prio];
+	}
+}
+
 #endif /* _KERNEL_SCHED_SCHED_H */
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


