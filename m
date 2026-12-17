Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8A0E1606A33B
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 17:08:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cbSsOGYd
Received: by kanga.kvack.org (Postfix)
	id 77F956B05B5; Thu, 17 Dec 2026 12:08:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 757996B05B7; Thu, 17 Dec 2026 12:08:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 61E676B05B8; Thu, 17 Dec 2026 12:08:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 371D96B05B5
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:08:58 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id B4EAE1403D9
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 17:08:56 +0000 (UTC)
X-FDA: 85554109872.21.781853D
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by imf25.hostedemail.com (Postfix) with ESMTP id C84B8A0014
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 17:08:54 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=cbSsOGYd;
	spf=pass (imf25.hostedemail.com: domain of 3JBckawkKCEMujslmzfsllttlqj.htrqnsz2-rrp0fhp.twl@flex--penghuang.bounces.google.com designates 74.125.82.199 as permitted sender) smtp.mailfrom=3JBckawkKCEMujslmzfsllttlqj.htrqnsz2-rrp0fhp.twl@flex--penghuang.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797527334;
	b=3MYNB2snG9zMY3rpSsZHiMjngLoQ6AAp8vd0Ud7bXcSfNRgJZWFYn/XgRrOsjjjTjqkpIe
	Ta8AQkGC88TU759etgW+BGQPOpazuUF1y/OLQR+o12mzg+DqfuuU2EoGyF/FXzJxpSw29G
	U9BdXJFBCVmnkI1zuA6HhqcNdAUBPCI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797527334;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6OvCSbiagCMeKILE6cKiKXyJa0x6WRJzqx+zy0aRo+U=;
	b=IQL4YGNTJa0Jhu9BfUpAIeIR1J8LsyhRTHu8oalARz9nxnY6hdKbhNrbIieo90F1bouXUt
	juixC8USHFPGMwRSWQnTTqjz8I9Fw4kH0mAhMgGb/2X1dFsR2jQbwgR475MalrXl7LAW33
	htg3C4zXxrR8LADaosHRJdeZL/Jz6o4=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=cbSsOGYd;
	spf=pass (imf25.hostedemail.com: domain of 3JBckawkKCEMujslmzfsllttlqj.htrqnsz2-rrp0fhp.twl@flex--penghuang.bounces.google.com designates 74.125.82.199 as permitted sender) smtp.mailfrom=3JBckawkKCEMujslmzfsllttlqj.htrqnsz2-rrp0fhp.twl@flex--penghuang.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38355b03cb8so971154eec.0
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 09:08:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797527333; x=1798132133; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6OvCSbiagCMeKILE6cKiKXyJa0x6WRJzqx+zy0aRo+U=;
        b=cbSsOGYdIChVgMOZWjZQO+BxadsbUC2dTjlseM75pxRohekDEIyMDWEICFOuov9mhE
         vQll9BZhlMwK88tyCS0WXXXzIVc+PJBe9pVBiTw8jGVlygysjWeWZgmRsOnefkeEvUZl
         rBoOySNkgnGud++vSiliiW+56/sTDUon7vlAy9IaVm8WdutQOwzKbIEMSJetDMRC1oFy
         Z0nVXe1FQmvuPI7xggrUGpFwt+cSRJa/bzj5RpXr8UWp+cQ2we4yLX4k1I2xF23MPOp7
         cHc8aTBRdOyFlBaQ/EAv6lz7cWONZSPxQEAmAzmgAVPwCQ7tVyV7OPaEmtm/zaRU2qFa
         haRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527333; x=1798132133;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6OvCSbiagCMeKILE6cKiKXyJa0x6WRJzqx+zy0aRo+U=;
        b=VdasbeWEmaOiXIM4GkTK3PlLvORREeby0igkcxI3IPl/f8KWaIj+ivooJPkbOK9Z6b
         cJaFBmAZNFk9NkDOCRh/X6mXpJCFX4a/UpECvFqCPpMFb72CRBs4CpKLUtUuTnUKKXjl
         IHTCu3eljeh89jbDOL/lKPwgb28LBS5L3IzqggzE26Hh5ZTsLBXahr7S6Q5xcJVfdPYA
         L1dRMGhLkiqtNVszrs7EaSPSSTDoQzwAak4ZGectpy7hX4NL65KHRnVfIHOXvbhNx1vI
         xgNLrWW7HkFDB2fCyFJSZTQJSBNvLxWDmZSLzzxKc+KrlWuXl37d1BUmPIrUOsWMF4Ur
         aCBA==
X-Forwarded-Encrypted: i=1; AL+hErHjimCNpPUV+6CLzbXS2Lmp1m+yiGoz+0Q8FfHPZS5X9Di2Zx4l9B3SdDANL0ljLflLbAI9Riq4ew==@kvack.org
X-Gm-Message-State: AB4q+uHdOyYTeGKHFmlZ+AHwTLSEIVETN7xqvRPCt9bCjhi6UGCqDlVc
	oiT3alYGOmqqWeJowsdXMjE9AXSwYrTZp83JYpuX+BBuSPdGksmSZvTkrjr6irvAN7ItuHz2xHb
	imk2sIyL4oYi3wlphzg==
X-Received: from dybts15.prod.google.com ([2002:a05:7300:f58f:b0:386:b9bf:ecab])
 (user=penghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:6d06:b0:38a:468a:3b4e with SMTP id 5a478bee46e88-38a72595bc4mr3418843eec.9.1797527332890;
 Thu, 17 Dec 2026 09:08:52 -0800 (PST)
Date: Thu, 17 Dec 2026 09:08:40 -0800
In-Reply-To: <20261217170850.3003141-1-penghuang@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261217170850.3003141-1-penghuang@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217170850.3003141-2-penghuang@google.com>
Subject: [RFC PATCH v3 1/6] locking/rwsem: Track held rwsems per task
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
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, linux-doc@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: C84B8A0014
X-Rspam-User:
X-Stat-Signature: 3soow1znetu1tptysw8ds69jkweb9fyf
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797527334-72179
X-HE-Meta: U2FsdGVkX18NmUlWdWoYjND6guk5uODRP76fPknuwvseeJLCT3j1B651/YbJBvxTaTNC3KqJuTeTdxWObkfHdnezmKO/gK7IAuYGRW6sT1yllIVS1gVcwnG4fY97Y0zfx6o3uIUTcAsk3bUpxdCNXnpGaIK/nBT5zH+j07tuqJtCCrr+QIS053ujy1btwfkcpr47wM06Rq0prCWmfj8jjwCm1ZvvZj1c7JfAFFBeGk78rhY/+DZVy+FE3nkE72a78ac4Mo59+n9R1D22alfVTGkPw0ozUgZCaJcwrhwe9G9avoyjeoVTiRnTdQz60RdM8yAw/qVTHG4zg2bGqTBeP/++ynCu0Iw9IsVCsVppE+AHYgY+ayh1r58k3Vwq5I0lucCsqc50Lf6nQ7mzHr8G8PTzARgLF8CTvsw2lSws0chPCZ/TqC3TXDSeHytdFsitnzzErI1CgPPcP/Yki335nSoGPh3iDMEAWO3POkOdYOhCrhjfAlA9OAAzESZdipUPfK6dBkFn7pzS1wyvX8mbxatffytxJCJWOkkxuMoAVvaI+IoQY0oPXwJX2FvqIwVdJzinkp/jdbCUIBSR/bnTrMe93KPcrmfJDBSZ/mMnIjz2z7azixGmJf4fdJOH33uuPvh8CMSkhaythZ0fWSViEQ26i9xEtLtUNsWbyUZUvOHC5fhkCir+7t9hw8JXCrG+bFtupOiVjbxByilaMp6CXc9aI0JM5E3LN+trjueehEP1Qt6e+aDQvK8yw1tAfA2DHvmA/0Ei9pOR+3RAbZvNPgf61qHC2BmbBSWn5TFyXEFBTUixlybnV1RruEaG9yxmfPkBFZA1q9vmLi+LYb3BOUw3+uIagokQvPa3jgD4g9TU4jtSszj2aqS4xouTKCilCraCc868XDBSlJN3lghhaA7OuQggdRXZBkRifR+zBQH0fcXgZzSm5njSrIlg0FMSE+C46JJKxORrTX+93Hz
 qMdK6qQ/
 EB/E46mZwb3zPvqLUn8SDFZbJLti30O0S8tPTm1StPj/rvTTuMNGyTdzcrFV+r5L3mrV4EeOIVZdy9ER62uXQ853zth7aZl/DJ1XQBC/1T8ll8Fw7t4sD3dcoQvObluc/v0AyrUH/5JxnaMqQvri6+NCscjPrjIOoFCzRrcLasACu3O7ZUebBtV63Yx8/9EaqF90Tu47n9h8ybrkEKpT/yIxkcrDSIa9fXveanDXSkij6gENX3bTfiyEisZk0c75cslIq0spy+cWDZbfqpNiTqVTrdr8Nkhqi7QUJVEOCxXrY2B+/NKoQc9alkcUCMrD9+FJPKqKNgNMcXN6cyHc7CZFu1Dku7g59jfONEBjDmFmfxrzhp503G59poYRD50U8UGC7BcVQ+opB1SjQrqjvVWfmeOZQe2kI9k4zEPQMiTGDwpKjSWk9NDlQ5m7izyfQFCSYdkZ9Q+DZcC+9cxnJrKqLYbLY/DQg+wVoMHOT1sw2zsNn9QRzc5REq7HVfCHvTppgboCI75GdQUvNdYd4pKP2vC0G8jXx/ynZCDNpZJlufo3XkjxQ0Ov3LnljPrxjrSaEhZD5sbyY4iOK3rFGXPymDf54UFuRGKtVVJFuJ9Ufa9IObd1al5/UzdlcQ3q/79T7aGcqIGLUpjphBxbqHDG6ZsGC/W4NajTR74skYPMgQQHumclN0C/6Zd3/Ji3BMIyxTjsYihVJlhfAX3TVB4E3SPslCUn8ZIGsUHVQsI07CvtljpAwIKb2bSJMkuRRNdpjfCbXZuyP4nRjvRGY9Tb2xplEcIxKwpEP4UvEuyTiN+mOYxlfyH89Kp8zgaPq9Fev/V6MrrjS7e13+I7pKA7VjQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An rw_semaphore does not track its readers: sem->owner keeps at most
the last reader as a hint, because tracking all readers in the lock
was considered too expensive.  Nothing can find the tasks holding an
rwsem for read.

Track the other way round: record up to RWSEM_SCHED_BOOST_SLOTS (4)
held rwsems per task in a cacheline-aligned struct rwsem_sched_boost
so later patches can boost preempted holders.

Only current writes held[] and nr_held, adding no atomics to the
fastpath.  Trylocks check the static branch first and skip IRQ or
irqs_disabled() callers (e.g. BPF helpers that defer unlock to
irq_work).  A blocking reader takes a slot before queueing, because
rwsem_mark_wake() grants the lock before the reader runs; an
interrupted wait drops it under wait_lock.  Slots are cleared before
sem->count is released, so they never outlive their lock.

down_read_non_owner() drops its slot immediately.  Add
rwsem_disown_read() and rwsem_own_read() for callers that hand off a
held read lock across tasks (wrapping both lockdep and per-task
tracking).  A v7.4-rc5 audit found one plain rwsem released
cross-task (btrfs io_uring encoded reads, converted next); all
*_non_owner() releases already pair with untracked acquisitions.

Add CONFIG_RWSEM_SCHED_BOOST (default n) and rwsem_sched_boost=.

Signed-off-by: Peng Huang <penghuang@google.com>
---
 .../admin-guide/kernel-parameters.txt         |   5 +
 include/linux/rwsem.h                         |  52 ++++
 include/linux/sched.h                         |  25 ++
 kernel/Kconfig.locks                          |  15 ++
 kernel/locking/rwsem.c                        | 232 ++++++++++++++++--
 5 files changed, 313 insertions(+), 16 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 176648941aec..2c5207dd9c53 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -6778,6 +6778,11 @@ Kernel parameters
 
 	rw		[KNL] Mount root device read-write on boot
 
+	rwsem_sched_boost=
+			[KNL] Enable or disable rwsem scheduler priority
+			boosting when CONFIG_RWSEM_SCHED_BOOST=y.
+			Defaults to 1 (enabled). Format: <bool>
+
 	S		[KNL] Run init in single mode
 
 	s390_iommu=	[HW,S390]
diff --git a/include/linux/rwsem.h b/include/linux/rwsem.h
index 6a1a7bae5f81..4bd533bc74f4 100644
--- a/include/linux/rwsem.h
+++ b/include/linux/rwsem.h
@@ -327,8 +327,60 @@ extern void up_read_non_owner(struct rw_semaphore *sem) __releases_shared(sem);
 # define down_write_nest_lock(sem, nest_lock)	down_write(sem)
 # define down_write_nested(sem, subclass)	down_write(sem)
 # define down_write_killable_nested(sem, subclass)	down_write_killable(sem)
+#ifdef CONFIG_RWSEM_SCHED_BOOST
+void down_read_non_owner(struct rw_semaphore *sem) __acquires_shared(sem);
+void up_read_non_owner(struct rw_semaphore *sem) __releases_shared(sem);
+#else
 # define down_read_non_owner(sem)		down_read(sem)
 # define up_read_non_owner(sem)			up_read(sem)
 #endif
+#endif
+
+#ifdef CONFIG_RWSEM_SCHED_BOOST
+#include <linux/jump_label.h>
+
+DECLARE_STATIC_KEY_TRUE(rwsem_boost_used_key);
+
+void rwsem_boost_track_owned(struct rw_semaphore *sem);
+void rwsem_boost_untrack(struct rw_semaphore *sem);
+bool rwsem_boost_set(bool enable);
+#else
+static inline void rwsem_boost_track_owned(struct rw_semaphore *sem)
+{
+}
+
+static inline void rwsem_boost_untrack(struct rw_semaphore *sem)
+{
+}
+#endif
+
+/**
+ * rwsem_disown_read - Hand off read ownership of @sem to another task
+ * @sem: rw_semaphore currently held for read by current
+ *
+ * Call before queuing asynchronous work whose completion may release
+ * @sem from another task.  Clears lockdep and per-task boost tracking
+ * in the submitting task.
+ */
+static inline void rwsem_disown_read(struct rw_semaphore *sem)
+	__no_context_analysis __releases_shared(sem)
+{
+	rwsem_boost_untrack(sem);
+	rwsem_release(&sem->dep_map, _THIS_IP_);
+}
+
+/**
+ * rwsem_own_read - Claim read ownership of a disowned @sem
+ * @sem: rw_semaphore previously disowned with rwsem_disown_read()
+ *
+ * Call at the start of the task context that will release @sem, or on
+ * synchronous submission failure to reclaim ownership in the caller.
+ */
+static inline void rwsem_own_read(struct rw_semaphore *sem)
+	__no_context_analysis __acquires_shared(sem)
+{
+	rwsem_acquire_read(&sem->dep_map, 0, 1, _THIS_IP_);
+	rwsem_boost_track_owned(sem);
+}
 
 #endif /* _LINUX_RWSEM_H */
diff --git a/include/linux/sched.h b/include/linux/sched.h
index 7cd8df8f463c..5e48ff58e7d0 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -78,6 +78,7 @@ struct rcu_node;
 struct reclaim_state;
 struct root_domain;
 struct rq;
+struct rw_semaphore;
 struct sched_attr;
 struct sched_dl_entity;
 struct seq_file;
@@ -833,6 +834,26 @@ struct task_ipi_mask {
 struct task_ipi_mask { };
 #endif
 
+#ifdef CONFIG_RWSEM_SCHED_BOOST
+#define RWSEM_SCHED_BOOST_SLOTS		4
+
+/**
+ * struct rwsem_sched_boost - per-task rw_semaphore boost state
+ * @nr_held:	number of non-NULL entries in @held
+ * @held:	rw_semaphores held, one slot per tracked acquisition
+ *
+ * Only the task itself writes @nr_held and @held, so the lock
+ * fastpaths need no atomics.  A slot is filled before the rwsem can
+ * be granted (a blocking reader fills it before it queues) and cleared
+ * before the rwsem is released or the wait is abandoned, so a
+ * non-NULL slot always names an rwsem the task holds or waits for.
+ */
+struct rwsem_sched_boost {
+	u8				nr_held;
+	struct rw_semaphore		*held[RWSEM_SCHED_BOOST_SLOTS];
+} ____cacheline_aligned;
+#endif
+
 struct task_struct {
 #ifdef CONFIG_THREAD_INFO_IN_TASK
 	/*
@@ -927,6 +948,10 @@ struct task_struct {
 	struct uclamp_se		uclamp[UCLAMP_CNT];
 #endif
 
+#ifdef CONFIG_RWSEM_SCHED_BOOST
+	struct rwsem_sched_boost	rwsem_boost;
+#endif
+
 	struct sched_statistics         stats;
 
 #ifdef CONFIG_PREEMPT_NOTIFIERS
diff --git a/kernel/Kconfig.locks b/kernel/Kconfig.locks
index 1c6423aafcd4..43202190dd97 100644
--- a/kernel/Kconfig.locks
+++ b/kernel/Kconfig.locks
@@ -279,3 +279,18 @@ config ARCH_HAS_MMIOWB
 config MMIOWB
 	def_bool y if ARCH_HAS_MMIOWB
 	depends on SMP
+
+config RWSEM_SCHED_BOOST
+	bool "Scheduler priority boost for contended rw_semaphores"
+	depends on !PREEMPT_RT
+	help
+	  Track held rw_semaphores per task and temporarily raise the load
+	  weight of fair holders that block higher-priority waiters, to
+	  mitigate reader and writer priority inversion.
+
+	  Every rwsem lock and unlock records or clears a per-task slot
+	  (no atomic operations), and task_struct grows by one cache line
+	  (64 bytes on x86_64/arm64).  Boot with rwsem_sched_boost=0 to
+	  turn the tracking off.
+
+	  If unsure, say N.
diff --git a/kernel/locking/rwsem.c b/kernel/locking/rwsem.c
index b9c180ac1eee..dbad91bb6f47 100644
--- a/kernel/locking/rwsem.c
+++ b/kernel/locking/rwsem.c
@@ -28,8 +28,184 @@
 #include <linux/rwsem.h>
 #include <linux/atomic.h>
 #include <linux/hung_task.h>
+#include <linux/jump_label.h>
+#include <linux/mutex.h>
 #include <trace/events/lock.h>
 
+#ifdef CONFIG_RWSEM_SCHED_BOOST
+static DEFINE_STATIC_KEY_TRUE(rwsem_boost_key);
+/*
+ * Sticky key: stays disabled if booted with rwsem_sched_boost=0 until
+ * rwsem_boost_set(true) enables it, so unlock and scheduler fastpaths
+ * avoid loading task_struct.rwsem_boost when disabled at boot, while a
+ * runtime rwsem_boost_set(false) still drains existing slots.
+ */
+DEFINE_STATIC_KEY_TRUE(rwsem_boost_used_key);
+static DEFINE_MUTEX(rwsem_boost_lock);
+
+static bool __rwsem_boost_set(bool enable)
+{
+	bool was_enabled = static_key_enabled(&rwsem_boost_key);
+
+	if (enable) {
+		static_branch_enable(&rwsem_boost_used_key);
+		static_branch_enable(&rwsem_boost_key);
+	} else {
+		static_branch_disable(&rwsem_boost_key);
+	}
+	return was_enabled;
+}
+
+/**
+ * rwsem_boost_set - Enable or disable rwsem holder boosting
+ * @enable: track held rwsems and publish waiter priorities if true
+ *
+ * Sleepable context only; serialized internally.
+ *
+ * Return: the previous state.
+ */
+bool rwsem_boost_set(bool enable)
+{
+	guard(mutex)(&rwsem_boost_lock);
+	return __rwsem_boost_set(enable);
+}
+
+static int __init rwsem_boost_cmdline(char *str)
+{
+	bool enable;
+
+	if (kstrtobool(str, &enable) != 0)
+		return 0;
+	__rwsem_boost_set(enable);
+	if (!enable && current->rwsem_boost.nr_held == 0)
+		static_branch_disable(&rwsem_boost_used_key);
+	return 1;
+}
+__setup("rwsem_sched_boost=", rwsem_boost_cmdline);
+
+static inline void __rwsem_boost_track(struct rw_semaphore *sem)
+{
+	struct rwsem_sched_boost *b = &current->rwsem_boost;
+	int i;
+
+	/* rwsems do not recurse; a recursive trylock takes a slot. */
+	for (i = 0; i < RWSEM_SCHED_BOOST_SLOTS; i++) {
+		if (!b->held[i]) {
+			WRITE_ONCE(b->held[i], sem);
+			WRITE_ONCE(b->nr_held, b->nr_held + 1);
+			return;
+		}
+	}
+}
+
+/*
+ * Record @sem in a free held[] slot so the scheduler can find the
+ * holders of a contended rwsem.  Blocking acquisitions call this
+ * directly: might_sleep() guarantees task context.
+ */
+static inline void rwsem_boost_track(struct rw_semaphore *sem)
+{
+	if (!static_branch_likely(&rwsem_boost_key))
+		return;
+	__rwsem_boost_track(sem);
+}
+
+/*
+ * Trylocks can run in IRQ context or with IRQs disabled, e.g. BPF
+ * helpers that defer the unlock to irq_work and release the lock
+ * with up_read_non_owner().  Leave those untracked.  Check the static
+ * branch first so rwsem_sched_boost=0 avoids reading IRQ flags.
+ */
+static inline void rwsem_boost_track_trylock(struct rw_semaphore *sem)
+{
+	if (!static_branch_likely(&rwsem_boost_key))
+		return;
+	if (unlikely(!in_task()))
+		return;
+	if (unlikely(irqs_disabled()))
+		return;
+	__rwsem_boost_track(sem);
+}
+
+/*
+ * Clear @sem from held[] before sem->count is released, so that once
+ * another task can acquire or free @sem, scheduler inspection no
+ * longer finds it.  Unlike tracking, ignore rwsem_boost_key and
+ * irqs_disabled() so no slot outlives its lock; an acquire that was
+ * not tracked can only end tracking early (losing boost).
+ *
+ * Return true if a tracked slot was cleared.
+ */
+static inline bool __rwsem_boost_untrack(struct rw_semaphore *sem)
+{
+	struct rwsem_sched_boost *b;
+	u8 nr;
+	int i;
+
+	if (!static_branch_likely(&rwsem_boost_used_key))
+		return false;
+
+	b = &current->rwsem_boost;
+	nr = b->nr_held;
+	if (nr == 0)
+		return false;
+	/* IRQ/softirq unlocks pair with untracked trylocks. */
+	if (unlikely(!in_task()))
+		return false;
+
+	for (i = 0; i < RWSEM_SCHED_BOOST_SLOTS; i++) {
+		if (b->held[i] == sem) {
+			WRITE_ONCE(b->held[i], NULL);
+			WRITE_ONCE(b->nr_held, nr - 1);
+			return true;
+		}
+	}
+	return false;
+}
+
+/**
+ * rwsem_boost_track_owned - Track an already-held @sem in current
+ * @sem: rwsem whose ownership current is claiming
+ *
+ * Internal helper for rwsem_own_read().  Task context only.
+ */
+void rwsem_boost_track_owned(struct rw_semaphore *sem)
+{
+	preempt_disable();
+	rwsem_boost_track(sem);
+	preempt_enable();
+}
+EXPORT_SYMBOL_GPL(rwsem_boost_track_owned);
+
+/**
+ * rwsem_boost_untrack - Stop tracking @sem as held by current
+ * @sem: rwsem that current holds
+ *
+ * Internal helper for rwsem_disown_read() and down_read_non_owner().
+ * Task context only.
+ */
+void rwsem_boost_untrack(struct rw_semaphore *sem)
+{
+	preempt_disable();
+	__rwsem_boost_untrack(sem);
+	preempt_enable();
+}
+EXPORT_SYMBOL_GPL(rwsem_boost_untrack);
+#else
+static inline void rwsem_boost_track(struct rw_semaphore *sem)
+{
+}
+
+static inline void rwsem_boost_track_trylock(struct rw_semaphore *sem)
+{
+}
+
+static inline bool __rwsem_boost_untrack(struct rw_semaphore *sem)
+{
+	return false;
+}
+#endif
+
 #ifndef CONFIG_PREEMPT_RT
 #include "lock_events.h"
 
@@ -255,6 +431,7 @@ static inline bool rwsem_read_trylock(struct rw_semaphore *sem, long *cntp)
 
 	if (!(*cntp & RWSEM_READ_FAILED_MASK)) {
 		rwsem_set_reader_owned(sem);
+		rwsem_boost_track(sem);
 		return true;
 	}
 
@@ -1021,6 +1198,12 @@ rwsem_down_read_slowpath(struct rw_semaphore *sem, long count, unsigned int stat
 	struct rwsem_waiter waiter, *first;
 	DEFINE_WAKE_Q(wake_q);
 
+	/*
+	 * Track @sem before queueing, as rwsem_mark_wake() grants the
+	 * lock to queued readers before they run; out_nolock untracks.
+	 */
+	rwsem_boost_track(sem);
+
 	/*
 	 * To prevent a constant stream of readers from starving a sleeping
 	 * writer, don't attempt optimistic lock stealing if the lock is
@@ -1125,6 +1308,8 @@ rwsem_down_read_slowpath(struct rw_semaphore *sem, long count, unsigned int stat
 	return sem;
 
 out_nolock:
+	/* Under wait_lock: drop the slot before @sem may be freed. */
+	__rwsem_boost_untrack(sem);
 	rwsem_del_wake_waiter(sem, &waiter, &wake_q);
 	__set_current_state(TASK_RUNNING);
 	lockevent_inc(rwsem_rlock_fail);
@@ -1327,6 +1512,7 @@ static inline int __down_read_trylock(struct rw_semaphore *sem)
 		if (atomic_long_try_cmpxchg_acquire(&sem->count, &tmp,
 						    tmp + RWSEM_READER_BIAS)) {
 			rwsem_set_reader_owned(sem);
+			rwsem_boost_track_trylock(sem);
 			ret = 1;
 			break;
 		}
@@ -1344,9 +1530,14 @@ static __always_inline int __down_write_common(struct rw_semaphore *sem, int sta
 
 	preempt_disable();
 	if (unlikely(!rwsem_write_trylock(sem))) {
-		if (IS_ERR(rwsem_down_write_slowpath(sem, state)))
+		sem = rwsem_down_write_slowpath(sem, state);
+		if (IS_ERR(sem)) {
 			ret = -EINTR;
+			goto out;
+		}
 	}
+	rwsem_boost_track(sem);
+out:
 	preempt_enable();
 	return ret;
 }
@@ -1368,6 +1559,8 @@ static inline int __down_write_trylock(struct rw_semaphore *sem)
 	preempt_disable();
 	DEBUG_RWSEMS_WARN_ON(sem->magic != sem, sem);
 	ret = rwsem_write_trylock(sem);
+	if (ret == 1)
+		rwsem_boost_track_trylock(sem);
 	preempt_enable();
 
 	return ret;
@@ -1384,6 +1577,7 @@ static inline void __up_read(struct rw_semaphore *sem)
 	DEBUG_RWSEMS_WARN_ON(!is_rwsem_reader_owned(sem), sem);
 
 	preempt_disable();
+	__rwsem_boost_untrack(sem);
 	rwsem_clear_reader_owned(sem);
 	tmp = atomic_long_add_return_release(-RWSEM_READER_BIAS, &sem->count);
 	DEBUG_RWSEMS_WARN_ON(tmp < 0, sem);
@@ -1413,6 +1607,7 @@ static inline void __up_write(struct rw_semaphore *sem)
 			    !rwsem_test_oflags(sem, RWSEM_NONSPINNABLE), sem);
 
 	preempt_disable();
+	__rwsem_boost_untrack(sem);
 	rwsem_clear_owner(sem);
 	tmp = atomic_long_fetch_add_release(-RWSEM_WRITER_LOCKED, &sem->count);
 	if (unlikely(tmp & RWSEM_FLAG_WAITERS)) {
@@ -1735,21 +1930,6 @@ void _down_write_nest_lock(struct rw_semaphore *sem, struct lockdep_map *nest)
 }
 EXPORT_SYMBOL(_down_write_nest_lock);
 
-void down_read_non_owner(struct rw_semaphore *sem)
-	__no_context_analysis
-{
-	might_sleep();
-	__down_read(sem);
-	/*
-	 * The owner value for a reader-owned lock is mostly for debugging
-	 * purpose only and is not critical to the correct functioning of
-	 * rwsem. So it is perfectly fine to set it in a preempt-enabled
-	 * context here.
-	 */
-	__rwsem_set_reader_owned(sem, NULL);
-}
-EXPORT_SYMBOL(down_read_non_owner);
-
 void down_write_nested(struct rw_semaphore *sem, int subclass)
 	__no_context_analysis
 {
@@ -1775,6 +1955,26 @@ int __sched down_write_killable_nested(struct rw_semaphore *sem, int subclass)
 }
 EXPORT_SYMBOL(down_write_killable_nested);
 
+#endif
+
+#if defined(CONFIG_DEBUG_LOCK_ALLOC) || defined(CONFIG_RWSEM_SCHED_BOOST)
+void down_read_non_owner(struct rw_semaphore *sem)
+	__no_context_analysis
+{
+	might_sleep();
+	__down_read(sem);
+	/* Another context releases it: leave no slot behind. */
+	rwsem_boost_untrack(sem);
+	/*
+	 * The owner value for a reader-owned lock is mostly for debugging
+	 * purpose only and is not critical to the correct functioning of
+	 * rwsem. So it is perfectly fine to set it in a preempt-enabled
+	 * context here.
+	 */
+	__rwsem_set_reader_owned(sem, NULL);
+}
+EXPORT_SYMBOL(down_read_non_owner);
+
 void up_read_non_owner(struct rw_semaphore *sem)
 	__no_context_analysis
 {
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


