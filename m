Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0077D606A683
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 01:32:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NXwYORqX
Received: by kanga.kvack.org (Postfix)
	id 3E8556B05C8; Mon, 28 Dec 2026 20:31:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 38C096B05C9; Mon, 28 Dec 2026 20:31:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 27E8E6B05CA; Mon, 28 Dec 2026 20:31:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id AC3806B05C8
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 20:31:23 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 20EE5A0758
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 01:31:23 +0000 (UTC)
X-FDA: 85595292846.08.13BC7E0
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id 7924C140010
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 01:31:21 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NXwYORqX;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798507881;
	b=bcjO/YIAvdaY9Iiy2cf0NP+hyQ/oEEiuZ58GqIKGre6yXrmacfKvOOssZgT+zoNP1U92tA
	4qNRfXrqUbKlcB7o2zVCKn1FWm62HFooPmS8ahwZeqbzY3xanYzjBww7c83Enhhw//dCBp
	yiDsRyyoK+ESu8kT2KKur48pmASiUhY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798507881;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=i8+HpCMNe9m77INLjFljP96Jq8hMjonWu43CQeJZQVQ=;
	b=0I55Q6EAk8e4YYwtU4OOTIxi6oucIfx83ah8AdKkC/nyoTo/GnxaDUBrTYdUN/YGY/d3e8
	rocsC6g/Q7zQ+qvz3Azz6sq2s8TvkqGA27dOecso8JHpWIZXfax98MKgeTDiKl+xzVW3UX
	K4GZYLsE+O9w5P1WwIOL1lqv5zTOSU0=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NXwYORqX;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CE70240536;
	Tue, 29 Dec 2026 01:31:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC9FD1F008B0;
	Tue, 29 Dec 2026 01:31:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798507880;
	bh=i8+HpCMNe9m77INLjFljP96Jq8hMjonWu43CQeJZQVQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NXwYORqXDnvHcyJadSU1IX7uIUMgOdjF8LTazUaMwC8k0lpeB9au9bEIhck7usGDv
	 E1CeWUw0es3vzdo5gS1ojShH3Zn6fDBvOItLbqJOxloTjwrt4a4o2NO1HqJr+5My1T
	 Aico9xfJTrFHuO35tLFDQYg1M6xEEPGPyVxraPPYrAsK2mUf25yJ5rmhlstSH+agk5
	 RHN6GemTb5Ky27ovxvWURBeY3PG6cDWB3aOGNIa7/Pu414xbqrJxa9+aKEkjqS3gr6
	 QBfRaKSpmuF9FTj2lnH+lhl6ntVU/R3jMl715iPeofL9SNK2jP86dyouc+cXbj8hXq
	 cYS2rfEegB5hA==
From: Pasha Tatashin <tatashin@kernel.org>
To: akpm@linux-foundation.org,
	artem.bityutskiy@linux.intel.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	david@kernel.org,
	dmatlack@google.com,
	graf@amazon.com,
	juri.lelli@redhat.com,
	kexec@lists.infradead.org,
	liveupdate@lists.linux.dev,
	luto@kernel.org,
	mingo@redhat.com,
	pbonzini@redhat.com,
	peterz@infradead.org,
	pratyush@kernel.org,
	rafael@kernel.org,
	seanjc@google.com,
	ssengar@linux.microsoft.com,
	tglx@kernel.org,
	tim.c.chen@linux.intel.com,
	tony.luck@intel.com,
	vincent.guittot@linaro.org,
	vinicius.gomes@intel.com,
	x86@kernel.org
Cc: bsegall@google.com,
	dietmar.eggemann@arm.com,
	eddie.dong@intel.com,
	hpa@zytor.com,
	kprateek.nayak@amd.com,
	kvm@vger.kernel.org,
	lenb@kernel.org,
	liam@infradead.org,
	linux-acpi@vger.kernel.org,
	linux-edac@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-pm@vger.kernel.org,
	mgorman@suse.de,
	mhocko@suse.com,
	mtosatti@redhat.com,
	riel@surriel.com,
	rostedt@goodmis.org,
	rppt@kernel.org,
	sheng@linux.intel.com,
	vbabka@kernel.org,
	vschneid@redhat.com
Subject: [PATCH v3 17/19] sched/deadline: Avoid O(N^2) dl_server bandwidth walks during root_domain rebuilds
Date: Mon, 28 Dec 2026 20:30:17 -0500
Message-ID: <20261229013019.4014719-18-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261229013019.4014719-1-tatashin@kernel.org>
References: <20261229013019.4014719-1-tatashin@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 7924C140010
X-Stat-Signature: iuec8cqnaf3wba3wwizxxix5ostynhds
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1798507881-656657
X-HE-Meta: U2FsdGVkX19ooC0ek3B/dOJbS5K6y2w+WP5pk1zY2zUDVkkOD6Vfk7GcuzTEcAC9pUpDaqcbHD5qRu6rqpLuRJSTud0W/UQNvREZOcT0A5gwps1lJj4UceorfXDRCfJfKLWUlw3io8dmipsPV5gn3koHYwA5QTUGxftX4VS7MhXmeDUYrZt4XpRJvfrDD5a6+T2pGvUztL07rq7o677suFE/47B2X92qQyTTcZ9Zh6CVDXHpzf+w05JA97xhnusXYKQNZKgEGDHNNIaTKtRCXT45bE11mmqpYt2RwvtwAUmTpgTBsrJDYbaczcdD6NC2z5+2HHVBVTIapMF9MD1lzCegm10nFH8YmSoN+xTepI1XBHZYJsnosKXuZu/8ufpHEn1vMQbYKXsv90DXlgTsxr22UUxNUkeCuuFGijFoqbt4ENFkIfoas8ayfaXfC31N5HeyFUpXDDKSU3+uQvnS/FziO9n9JWva/boXskKP7N1AYaODOsJRldSL8vlBHulimsig3NrBVCw4dZaxR/x7GhL6fdMOZLOQnOG165RYnQ4eKiGFwdwexxuixZcDx7KYx0d43YvGSLfSYc5g0M1RTfdZbXORmiCwWQYL3T4a/VLG6q74KJCSIDILG9FlabkmnamA77RJa9RqkIc8c7crGNMAhOZJSYyjErqnC/Y8db2cPNFZqBNxASeNRF/87DUSwaa7mIBDOaKCzhIumX5sNt6TiBnrOTON/Z32Ap9bxs4mAzrA5f3siJVJEhGgbHZiPNa6A8MjeLJPUfHSBdYv8Oz9U86e18H/7t+lh/6WYVyrhphXtJPX252kEmFHL7E7oDWQM6oVhsO0m4W28PjQUH0QT6Z6xMXPGoJgR7TrS4WcaoGA1UeGn9xNi0UUObIa0Sd+1dM4Iwmw5qHS9WScqLesSKf+7mHcH8ODTMFqT/Vnc+p3JT9gxmcL/oR8Zpkx0Z7HmRWzsJfsHUpjt25
 BsYAYW3z
 dK2QiAKXP4l7SCBAfesIhD2uDkMrahVaHmdaLBX66orrewitVkY+6XjVOV0PH9wPVNdjLRXHkZaXjMT6tgbB2+59rAPsw1JXkccHzDfeBfYNe2Mo85UU+qJ/oaG2AL/+jfjgypBN+5/ZqfcHdLOZuAGJaca6H1mqa+fFUz+E0XI8aj8zBGfkybbb9tUZoNEidgQHL9zuFj3gy3QjY9br5tiUcC5MeDHtHtjVPoX7k3Lz9Hb7CLAS9LhODJh4oETLKAOw11Sjoy3T3U7HT8V1xS9sIdlMA2EmXtvfRp5MFtcXUShR+iQs6yHfV7iiFckOEpoCu9Y/L9F5zdn2qTutGAfOdtn9ACoLCAIFuyk5yDBRrU7jLWXi6hKbdD91/jemBNkTqLn2QSxFC4rDsAvo9/w1jWFgIBYY/hku/y8TA2qTRs8nSouNorwIGEuC2ftqrPgt9Gg48hMkX39vwWqku9nLi8rsche23F6ZC3v/Ocw71JGETZ8YD4LcV1T66kPeLxKIdwq7cueFj9PSd9o7KuBHb1MmJ9pD/aEZ/
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Every CPU runqueue carries a default deadline server (fair_server, and
optionally ext_server). Whenever a root domain is rebuilt on CPU hotplug
or cpuset changes, bandwidth accounting currently walks all active CPUs
in three separate O(N^2) passes (O(N^3) across sequential hotplug): once
while detaching CPUs onto the default root domain, once while attaching
them to the new root domain (recomputing extra bandwidth on each partial
span only to discard it milliseconds later), and once in
dl_clear_root_domain() while resetting and re-adding each CPU's server
bandwidth with interrupts disabled.

We still need the root domain's total bandwidth updated while each
runqueue is online so concurrent debugfs or sched_ext bandwidth updates
do not underflow or spuriously return -EBUSY. With CONFIG_CPUSETS
enabled, accumulate only total bandwidth in O(1) when attaching a CPU
and defer updating per-CPU extra bandwidth to the single rebuild pass at
the end (leaving !CONFIG_CPUSETS unchanged). Replace the nested loop in
dl_clear_root_domain() with one pass to sum total bandwidth and a second
to update extra bandwidth, and make the helper static.

2-socket, 480-CPU Intel Xeon 6985P-C (N=479, mean of 10 runs):
  Offline:   4.90 s ->  3.71 s (-24.3%)
  Online:    3.83 s ->  2.31 s (-39.8%)
  Total:     8.73 s ->  6.02 s (-31.1%)
  dl_clear_root_domain() (cpu479, via dl_clear_root_domain_cpu() after):
    4,866.8 us -> 68.7 us (-98.6%) off / 4,915.6 us -> 69.8 us (-98.6%) on
  dl_rebuild_rd_accounting() (cpu479 offline / online):
    4,922.2 us -> 77.9 us (-98.4%) / 5,161.3 us -> 79.9 us (-98.5%)

2-socket, 512-CPU AMD EPYC 9B45 (N=511, mean of 10 runs):
  Offline:   3.50 s ->  2.99 s (-14.6%)
  Online:    2.12 s ->  1.61 s (-23.8%)
  Total:     5.62 s ->  4.60 s (-18.1%)
  dl_clear_root_domain() (cpu511, via dl_clear_root_domain_cpu() after):
    1,755.4 us -> 13.0 us (-99.3%) off / 1,772.8 us -> 20.4 us (-98.8%) on
  dl_rebuild_rd_accounting() (cpu511 offline / online):
    1,753.4 us -> 14.5 us (-99.2%) / 1,773.3 us -> 22.0 us (-98.8%)

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
Tested-by: Saurabh Sengar <ssengar@linux.microsoft.com> # boot
---
 include/linux/sched/deadline.h |  1 -
 kernel/sched/deadline.c        | 66 +++++++++++++++++++++++-----------
 2 files changed, 45 insertions(+), 22 deletions(-)

diff --git a/include/linux/sched/deadline.h b/include/linux/sched/deadline.h
index 273538200a44..6f03357f05c7 100644
--- a/include/linux/sched/deadline.h
+++ b/include/linux/sched/deadline.h
@@ -31,7 +31,6 @@ static inline bool dl_time_before(u64 a, u64 b)
 
 struct root_domain;
 extern void dl_add_task_root_domain(struct task_struct *p);
-extern void dl_clear_root_domain(struct root_domain *rd);
 extern void dl_clear_root_domain_cpu(int cpu);
 /*
  * Return whether moving DL task @p to @new_mask requires moving DL
diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 33fea0ce25dc..ebf403c663e9 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -2026,9 +2026,20 @@ void __dl_server_attach_root(struct sched_dl_entity *dl_se, struct rq *rq)
 	if (!dl_se->dl_bw_attached)
 		return;
 
-	dl_b = dl_bw_of(cpu_of(rq));
+	dl_b = dl_bw_of(cpu);
 	guard(raw_spinlock)(&dl_b->lock);
 
+	if (IS_ENABLED(CONFIG_CPUSETS)) {
+		/*
+		 * Keep total_bw populated while rq->online is set so concurrent
+		 * dl_server updates (debugfs, sched_ext) cannot observe zero
+		 * bandwidth before dl_rebuild_rd_accounting() updates extra_bw.
+		 */
+		if (cpu_active(cpu))
+			dl_b->total_bw += new_bw;
+		return;
+	}
+
 	if (!dl_bw_cpus(cpu))
 		return;
 
@@ -2094,8 +2105,9 @@ static int __dl_server_attach_bw_locked(struct sched_dl_entity *dl_se,
 	 * Always update @rq->dl.this_bw, but only update @dl_b->total_bw
 	 * (and run the overflow check it gates) while this CPU is active.
 	 *
-	 * This mirrors dl_server_add_bw() during root-domain rebuilds, which
-	 * only publishes bandwidth from active CPUs into @dl_b.
+	 * This mirrors dl_clear_root_domain() / dl_server_sum_bw() during
+	 * root-domain rebuilds, which only publishes bandwidth from active
+	 * CPUs into @dl_b.
 	 */
 	if (cpu_active(cpu_of(rq))) {
 		cap = dl_bw_capacity(cpu_of(rq));
@@ -2134,7 +2146,8 @@ static void __dl_server_detach_bw_locked(struct sched_dl_entity *dl_se,
 
 	/*
 	 * Update @dl_b only while this CPU is active, matching
-	 * dl_server_add_bw() during root-domain rebuilds.
+	 * dl_clear_root_domain() / dl_server_sum_bw() during root-domain
+	 * rebuilds.
 	 *
 	 * If this CPU is inactive, its bandwidth is not currently accounted in
 	 * @dl_b->total_bw: either attach skipped adding it, or a rebuild
@@ -3591,18 +3604,22 @@ void dl_add_task_root_domain(struct task_struct *p)
 	raw_spin_unlock_irqrestore(&p->pi_lock, rf.flags);
 }
 
-static void dl_server_add_bw(struct root_domain *rd, int cpu)
+static void dl_server_sum_bw(int cpu, int cpus, u64 *total_bw, s64 *extra_bw)
 {
 	struct sched_dl_entity *dl_se;
 
 	dl_se = &cpu_rq(cpu)->fair_server;
-	if (dl_server(dl_se) && dl_se->dl_bw_attached && cpu_active(cpu))
-		__dl_add(&rd->dl_bw, dl_se->dl_bw, dl_bw_cpus(cpu));
+	if (dl_server(dl_se) && dl_se->dl_bw_attached) {
+		*total_bw += dl_se->dl_bw;
+		*extra_bw -= (s32)dl_se->dl_bw / cpus;
+	}
 
 #ifdef CONFIG_SCHED_CLASS_EXT
 	dl_se = &cpu_rq(cpu)->ext_server;
-	if (dl_server(dl_se) && dl_se->dl_bw_attached && cpu_active(cpu))
-		__dl_add(&rd->dl_bw, dl_se->dl_bw, dl_bw_cpus(cpu));
+	if (dl_server(dl_se) && dl_se->dl_bw_attached) {
+		*total_bw += dl_se->dl_bw;
+		*extra_bw -= (s32)dl_se->dl_bw / cpus;
+	}
 #endif
 }
 
@@ -3623,26 +3640,33 @@ static u64 dl_server_read_bw(int cpu)
 	return dl_bw;
 }
 
-void dl_clear_root_domain(struct root_domain *rd)
+static void dl_clear_root_domain(struct root_domain *rd)
 {
-	int i;
+	u64 total_bw = 0;
+	s64 extra_bw = 0;
+	int i, cpus;
 
 	guard(raw_spinlock_irqsave)(&rd->dl_bw.lock);
 
-	/*
-	 * Reset total_bw to zero and extra_bw to max_bw so that next
-	 * loop will add dl-servers contributions back properly,
-	 */
-	rd->dl_bw.total_bw = 0;
-	for_each_cpu(i, rd->span)
-		cpu_rq(i)->dl.extra_bw = cpu_rq(i)->dl.max_bw;
-
 	/*
 	 * dl_servers are not tasks. Since dl_add_task_root_domain ignores
 	 * them, we need to account for them here explicitly.
 	 */
-	for_each_cpu(i, rd->span)
-		dl_server_add_bw(rd, i);
+	cpus = cpumask_weight_and(rd->span, cpu_active_mask);
+	if (cpus) {
+		for_each_cpu_and(i, rd->span, cpu_active_mask)
+			dl_server_sum_bw(i, cpus, &total_bw, &extra_bw);
+	}
+
+	rd->dl_bw.total_bw = total_bw;
+	for_each_cpu(i, rd->span) {
+		struct rq *rq = cpu_rq(i);
+		u64 bw = rq->dl.max_bw;
+
+		if (cpu_active(i))
+			bw += extra_bw;
+		WRITE_ONCE(rq->dl.extra_bw, bw);
+	}
 }
 
 void dl_clear_root_domain_cpu(int cpu)
-- 
2.98.0.rc2.307.g244b56dba8-goog


