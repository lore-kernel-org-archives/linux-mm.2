Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2C205606A332
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 06:27:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nUcpCQ66
Received: by kanga.kvack.org (Postfix)
	id A89D66B05B7; Tue,  1 Dec 2026 01:27:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A14936B05B8; Tue,  1 Dec 2026 01:27:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 902816B05B9; Tue,  1 Dec 2026 01:27:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 93F4D6B05B7
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 01:27:44 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 15DEB1C4815
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 06:27:44 +0000 (UTC)
X-FDA: 85494433248.18.5B7B844
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by imf31.hostedemail.com (Postfix) with ESMTP id 43FDB20002
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 06:27:42 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=nUcpCQ66;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf31.hostedemail.com: domain of 33GgOawkKCEcynwpq3jwppxxpun.lxvurw36-vvt4jlt.x0p@flex--penghuang.bounces.google.com designates 74.125.82.197 as permitted sender) smtp.mailfrom=33GgOawkKCEcynwpq3jwppxxpun.lxvurw36-vvt4jlt.x0p@flex--penghuang.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796106462;
	b=enFTttN2i40baHZQSrGnpFjbFRui/Ff6k4L2SdMPoVnUhTvfphy9/1YQ37CTvDulWa3/+F
	En//oKIRaCLXbuTrIhv2q5BL96t1jrzA5sRL/NOGOB6azYwdMqWnXfMdVp4v2pFLc6H8sb
	dduPObzhKth29PP6ou32RtFWVrmm1do=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796106462;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gzmCaNVoeTXCAqpVLf9rlElBs0SofwMQlQ4J4h97QME=;
	b=xDO+jU5p9OA7fpsCJafP1yuf8TRlcqKiRmSM5Y6DQNU7hxFA94khKS99y3SSmh8r8EGHXo
	rr1eZTT4lTBseqx8rUillkn/EjX+8Nhd3yrMAHUgZaGpwDgiM5T6w9NJdV3KUTHofkPOdI
	SiCyI/tCXKwAU0U3ikrCgONgWUQWHXk=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=nUcpCQ66;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf31.hostedemail.com: domain of 33GgOawkKCEcynwpq3jwppxxpun.lxvurw36-vvt4jlt.x0p@flex--penghuang.bounces.google.com designates 74.125.82.197 as permitted sender) smtp.mailfrom=33GgOawkKCEcynwpq3jwppxxpun.lxvurw36-vvt4jlt.x0p@flex--penghuang.bounces.google.com
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386a65fca25so10958478eec.0
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 22:27:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796106461; x=1796711261; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gzmCaNVoeTXCAqpVLf9rlElBs0SofwMQlQ4J4h97QME=;
        b=nUcpCQ66ZvjS6C09kW7csrQfTklZl6Y/zIM+XRf/NKz7LCdhSy+JEemP4N74lhzU0s
         t+aIFVRrEMCQvEzhPsS9SrICaMp2Kt9VcDN94DDsJ3i4ntuMR9JJFFuNVWuWn4gTwr0f
         c2DhG71u54r7mJJQfMyWMnor80Rzqg5xbKj6CLcrUfDXXI4hTuGejy2S/67l6JWarDnQ
         zSp646Ulc7wWknBpd10cOhIRQjSJRrsmyx1719XhiFDaM2VsY2xAI9+fcZs1Ay8230Ds
         0jdd2OfF2MANrf1uJau+5R/mxbCdKCWGVb4sQ+tCN+TQsR1fOC+jAXHYsR6nEZExKxFw
         SWcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796106461; x=1796711261;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gzmCaNVoeTXCAqpVLf9rlElBs0SofwMQlQ4J4h97QME=;
        b=JSbXIUH3ciqRwePoJb0bYnCo6A60EqeNI7NUa8gef5xrimnsLz2NNX6uQ/CuQLCj1e
         gVJ1bF088G639/y5SxqoFztNsDFoVrMe8BFkIWJRwMkRqRS9HDjs63zyVv1Uc5XV3Vhh
         vmOvpmFSddvhgbdUxdN+9HcZp34Fxo9lH9IKl+CHOyWQkezE8muQGQ1zYfgbyo5kAqRa
         Z/C/aiCcI81YQ2zIcWZM6JKBFEIsJC83JVfSwRWBY1srE1Fg0gtU4WFBG5Is4VFH8ViW
         wTdFy7cUOSE6BqKv02i3FQKVAw8m0bsYojZb5FOTjpZlqYRxMH2200cEn1YSQfu2SgX4
         AGrg==
X-Forwarded-Encrypted: i=1; AL+hErFC/C++xQovEjUjVSkI0cKoDoGcXcDubjzFSZy0jb5nAerIjNUSYHzzBxm55pG8ZTBrH7DZRdvpSw==@kvack.org
X-Gm-Message-State: APuU4Z/aWyKl6HGeO3z9uRUNdNZfokx57zMAXTcvbeurxZLOzo1PLKyw
	bkI6H5Vo2VDWj4nIjxMu4/gDaSN77lSv6S93/zzgFA0yN+Y7381G8dioAHaLWwtn/iXdeZq9cvK
	F6WKcU3uU3XKmEfsMig==
X-Received: from dycui22.prod.google.com ([2002:a05:693c:6016:b0:386:9ad3:91d])
 (user=penghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7301:619a:10b0:387:1743:6bb7 with SMTP id 5a478bee46e88-387174371d0mr3190152eec.41.1796106460708;
 Mon, 30 Nov 2026 22:27:40 -0800 (PST)
Date: Mon, 30 Nov 2026 22:27:28 -0800
In-Reply-To: <20261201062738.1047159-1-penghuang@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261201062738.1047159-1-penghuang@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201062738.1047159-2-penghuang@google.com>
Subject: [RFC PATCH v2 1/6] locking/rwsem: Track held rwsems per task
From: Peng Huang <penghuang@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Will Deacon <will@kernel.org>, Boqun Feng <boqun@kernel.org>, Juri Lelli <juri.lelli@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>
Cc: Waiman Long <longman@redhat.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	John Stultz <jstultz@google.com>, Suren Baghdasaryan <surenb@google.com>, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, Peng Huang <penghuang@google.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, linux-doc@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: bn3mhq3fthn7o8nndcwcqdbnqqgs96mm
X-Rspamd-Queue-Id: 43FDB20002
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796106462-199588
X-HE-Meta: U2FsdGVkX19ew0R8HpUq2dDc4AjAuep97/ntgXYHccc/GdlZ33zaziRAf9atGREBw4tyICRrhy2NfBPTWZft+aJUA3eua3s7BNes03sGCqwUp5sTNad0vKHqYfW6S2X2tVp0GRaeOasXG7K3Vw+pXasKSh7RtMJA0L6g+gm3hs8gQTQ7syVzIgoeUEorkhgLE2OndQ35EbutXovr1nX8OqDtiPLATZhLzHhAcMcy9x746jYWirN5fQZ1OHEbCg5NF4fQ6JWVUm/Pi2ciQnGu2ek3a49p2XYfpclw94KNbc0XLgoFderIOm6csKIC0V7s8nG/NGryljZE4YwwDj9NwMDwUt0JuayAKO04CL6dd+LhYlr5YM7NSJKD0lzYMsowESXqpcOUMMYb+iBg0XGpoPmmw3CJDE/FY1mFOjWlHeIsqQz2glPprhZK+lUm1c/bGUXFPrOU6rhPGMzHX2bfwH/7wpChZAeE2ttRkPwFoTCB156kr7vQOEPkdE7m81LMQ041kcBb1jNgKnWUSJ4d9wOZ8sriIx34NN7zpgvnaWcxc+V2wVsWS/bJngAMOX51H96keMHf/KWSA+T91FPkYH/iCAsvTYyHV5rxdxDEgXmS7Ep2CW2NyAt6hGnq5th5h7aMTtSwYxCS7MHO2ZqyukqjrTmtdmWgJmL3kh2YYuRJJ3Qjcq4yakFsAPXpFRVoZ7xHNhcj+YM/gy6kOrTFgqKcly1TTeAW8Cok2E6TcV3M1ZdTVHCitBDD7QyDIJIkwawg/4f45dBoMqjeg2f3E56uRvzCM77vFLC/NKJbUXElcLs5jgvtoie26Dpb/BlLQKrS2z83LaFLanzSy3rxg/7ARqa2ODKByfR/dkX20iyQL6z+ZtPbZA30ZpSAMUtZ8MpR4Xma61zqpWjh9nkU1V53460OLNrFQkzMFjO+yT/SNNZGMYwu5R9UuW2GdrWZFjRXKSVOPZbUK8oqrXM
 TiXK1gWg
 H/QIw2qGfmDQ4dYlUFXn3yV1shGe1QgJQFGme77QRxXBfI3Nvb4f3pXosEHVHAOVzwphAxBMhSFOwCVhr1ORK2hdNj6sP1krcJEgGM/daXYb4qZKlb81LDIn0jvzo8RZ3hiNLJHzOe03dQ9+8gc9vANvYk5f2EpF6eokdPP6t/cpcWVkZ5wO7leoULSV9ZxPvHEH3x9t9atjvTsYXPyrpQn8J1p0kH9ltx9l5AszpimFcYZB7ymohclLpj2S9UtB6Sk2h28L8MWdA8H4aXt5E9LkkFRlSeA3jHOAIhsjCfSQI2WbFQ5H8JdAED0zrgNZY43RCPPvbouqDjlU+x5JVebI5xVFtpd5aUTIAhzlI9YxJHS0LIsjJ9F4y251wtIgyn8Tk4K6Z03IAVSHRsGAYQqjLmCh8f+Ei5IU/hRv3KWX9W40m09sRnf3H7SH3RlD9FUEwpHj2Lj9DWE/OfaoZKsTJ+MpIsQ5tZd6B18EmhcTsZCGQaTT5q9l2N0BnLC0TrM3n9VpwZ3rTXLEFwtNmMBeXUv3dAzC+8FGX4w7ZGWCkXbaac6qZrdB/CgNJ1aan7ZhbcDX3dRcYLuur4DpBvJGxZunCePojhyJKZCkGcSwaaIhjPyXczYJ0CJBhVhDS66Fgte2hTEIV+c2kocMoFNGJqpn1Cwkg6lfkF2aCJQC5oXCRUNzouORQBob+fuT1puphi+lX9NKE+oypcqQpv01VlIyPlNb8PFwhucBMfN24LCpi2y/cdg9It9ooHM2MQ5O9G8hmvncLwP2B8ouFOVAr3QudE668tZOb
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
held rwsems per task in struct rwsem_sched_boost so later patches can
boost preempted holders.

Only current writes held[] and nr_held, adding no atomics to the
fastpath.  Trylocks skip IRQ and irqs_disabled() callers (e.g. BPF
helpers that defer unlock to irq_work).  A blocking reader takes a
slot before queueing, because rwsem_mark_wake() grants the lock before
the reader runs; an interrupted wait drops it under wait_lock.  Slots
are cleared before sem->count is released, so they never outlive their
lock.

down_read_non_owner() drops its slot immediately, and callers handing
a held rwsem to another task must call rwsem_boost_untrack() first.
A v7.4-rc5 audit found one plain rwsem released cross-task (btrfs
io_uring encoded reads, handled next); all *_non_owner() releases
already pair with untracked acquisitions.

Add CONFIG_RWSEM_SCHED_BOOST (default n) and rwsem_sched_boost=.

Signed-off-by: Peng Huang <penghuang@google.com>
---
 .../admin-guide/kernel-parameters.txt         |   5 +
 include/linux/rwsem.h                         |  14 ++
 include/linux/sched.h                         |  25 +++
 kernel/Kconfig.locks                          |  15 ++
 kernel/locking/rwsem.c                        | 179 ++++++++++++++++--
 5 files changed, 222 insertions(+), 16 deletions(-)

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
index 6a1a7bae5f81..2df33131bb5f 100644
--- a/include/linux/rwsem.h
+++ b/include/linux/rwsem.h
@@ -327,8 +327,22 @@ extern void up_read_non_owner(struct rw_semaphore *sem) __releases_shared(sem);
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
+void rwsem_boost_untrack(struct rw_semaphore *sem);
+bool rwsem_boost_set(bool enable);
+#else
+static inline void rwsem_boost_untrack(struct rw_semaphore *sem)
+{
+}
+#endif
 
 #endif /* _LINUX_RWSEM_H */
diff --git a/include/linux/sched.h b/include/linux/sched.h
index 7cd8df8f463c..a98be7c4537d 100644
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
+};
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
index 1c6423aafcd4..8e67fe0b6f8d 100644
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
+	  (no atomic operations), task_struct grows by 56 bytes and each
+	  runqueue by 16.  Boot with rwsem_sched_boost=0 to turn the
+	  tracking off.
+
+	  If unsure, say N.
diff --git a/kernel/locking/rwsem.c b/kernel/locking/rwsem.c
index b9c180ac1eee..798a8db7636c 100644
--- a/kernel/locking/rwsem.c
+++ b/kernel/locking/rwsem.c
@@ -28,8 +28,131 @@
 #include <linux/rwsem.h>
 #include <linux/atomic.h>
 #include <linux/hung_task.h>
+#include <linux/jump_label.h>
 #include <trace/events/lock.h>
 
+#ifdef CONFIG_RWSEM_SCHED_BOOST
+static DEFINE_STATIC_KEY_TRUE(rwsem_boost_key);
+
+/**
+ * rwsem_boost_set - Enable or disable rwsem holder boosting
+ * @enable: track held rwsems and publish waiter priorities if true
+ *
+ * Return: the previous state.
+ */
+bool rwsem_boost_set(bool enable)
+{
+	bool was_enabled = static_key_enabled(&rwsem_boost_key);
+
+	if (enable)
+		static_branch_enable(&rwsem_boost_key);
+	else
+		static_branch_disable(&rwsem_boost_key);
+	return was_enabled;
+}
+
+static int __init rwsem_boost_cmdline(char *str)
+{
+	bool enable;
+
+	if (kstrtobool(str, &enable) != 0)
+		return 0;
+	rwsem_boost_set(enable);
+	return 1;
+}
+__setup("rwsem_sched_boost=", rwsem_boost_cmdline);
+
+/*
+ * Record @sem in a free held[] slot so the scheduler can find the
+ * holders of a contended rwsem.  Blocking acquisitions call this
+ * directly: might_sleep() guarantees task context.
+ */
+static inline void rwsem_boost_track(struct rw_semaphore *sem)
+{
+	struct rwsem_sched_boost *b = &current->rwsem_boost;
+	int i;
+
+	if (!static_branch_likely(&rwsem_boost_key))
+		return;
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
+ * Trylocks can run in IRQ context or with IRQs disabled, e.g. BPF
+ * helpers that defer the unlock to irq_work and release the lock
+ * with up_read_non_owner().  Leave those untracked.
+ */
+static inline void rwsem_boost_track_trylock(struct rw_semaphore *sem)
+{
+	if (unlikely(!in_task()))
+		return;
+	if (unlikely(irqs_disabled()))
+		return;
+	rwsem_boost_track(sem);
+}
+
+/*
+ * Clear @sem from held[] before sem->count is released, so that once
+ * another task can acquire or free @sem, scheduler inspection no
+ * longer finds it.  Unlike tracking, ignore rwsem_boost_key and
+ * irqs_disabled() so no slot outlives its lock; an acquire that was
+ * not tracked can only end tracking early (losing boost).
+ */
+static inline void __rwsem_boost_untrack(struct rw_semaphore *sem)
+{
+	struct rwsem_sched_boost *b = &current->rwsem_boost;
+	u8 nr = b->nr_held;
+	int i;
+
+	if (nr == 0)
+		return;
+	/* IRQ/softirq unlocks pair with untracked trylocks. */
+	if (unlikely(!in_task()))
+		return;
+
+	for (i = 0; i < RWSEM_SCHED_BOOST_SLOTS; i++) {
+		if (b->held[i] == sem) {
+			WRITE_ONCE(b->held[i], NULL);
+			WRITE_ONCE(b->nr_held, nr - 1);
+			return;
+		}
+	}
+}
+
+/**
+ * rwsem_boost_untrack - Stop tracking @sem as held by current
+ * @sem: rwsem that current holds
+ *
+ * Call before another context can release @sem, e.g. an io_uring
+ * completion that runs in a different task.  Task context only.
+ */
+void rwsem_boost_untrack(struct rw_semaphore *sem)
+{
+	__rwsem_boost_untrack(sem);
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
+static inline void __rwsem_boost_untrack(struct rw_semaphore *sem)
+{
+}
+#endif
+
 #ifndef CONFIG_PREEMPT_RT
 #include "lock_events.h"
 
@@ -255,6 +378,7 @@ static inline bool rwsem_read_trylock(struct rw_semaphore *sem, long *cntp)
 
 	if (!(*cntp & RWSEM_READ_FAILED_MASK)) {
 		rwsem_set_reader_owned(sem);
+		rwsem_boost_track(sem);
 		return true;
 	}
 
@@ -1021,6 +1145,12 @@ rwsem_down_read_slowpath(struct rw_semaphore *sem, long count, unsigned int stat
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
@@ -1125,6 +1255,8 @@ rwsem_down_read_slowpath(struct rw_semaphore *sem, long count, unsigned int stat
 	return sem;
 
 out_nolock:
+	/* Under wait_lock: drop the slot before @sem may be freed. */
+	__rwsem_boost_untrack(sem);
 	rwsem_del_wake_waiter(sem, &waiter, &wake_q);
 	__set_current_state(TASK_RUNNING);
 	lockevent_inc(rwsem_rlock_fail);
@@ -1327,6 +1459,7 @@ static inline int __down_read_trylock(struct rw_semaphore *sem)
 		if (atomic_long_try_cmpxchg_acquire(&sem->count, &tmp,
 						    tmp + RWSEM_READER_BIAS)) {
 			rwsem_set_reader_owned(sem);
+			rwsem_boost_track_trylock(sem);
 			ret = 1;
 			break;
 		}
@@ -1344,9 +1477,14 @@ static __always_inline int __down_write_common(struct rw_semaphore *sem, int sta
 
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
@@ -1368,6 +1506,8 @@ static inline int __down_write_trylock(struct rw_semaphore *sem)
 	preempt_disable();
 	DEBUG_RWSEMS_WARN_ON(sem->magic != sem, sem);
 	ret = rwsem_write_trylock(sem);
+	if (ret == 1)
+		rwsem_boost_track_trylock(sem);
 	preempt_enable();
 
 	return ret;
@@ -1384,6 +1524,7 @@ static inline void __up_read(struct rw_semaphore *sem)
 	DEBUG_RWSEMS_WARN_ON(!is_rwsem_reader_owned(sem), sem);
 
 	preempt_disable();
+	__rwsem_boost_untrack(sem);
 	rwsem_clear_reader_owned(sem);
 	tmp = atomic_long_add_return_release(-RWSEM_READER_BIAS, &sem->count);
 	DEBUG_RWSEMS_WARN_ON(tmp < 0, sem);
@@ -1413,6 +1554,7 @@ static inline void __up_write(struct rw_semaphore *sem)
 			    !rwsem_test_oflags(sem, RWSEM_NONSPINNABLE), sem);
 
 	preempt_disable();
+	__rwsem_boost_untrack(sem);
 	rwsem_clear_owner(sem);
 	tmp = atomic_long_fetch_add_release(-RWSEM_WRITER_LOCKED, &sem->count);
 	if (unlikely(tmp & RWSEM_FLAG_WAITERS)) {
@@ -1735,21 +1877,6 @@ void _down_write_nest_lock(struct rw_semaphore *sem, struct lockdep_map *nest)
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
@@ -1775,6 +1902,26 @@ int __sched down_write_killable_nested(struct rw_semaphore *sem, int subclass)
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
2.56.1.839.g22a8290db9-goog


