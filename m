Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6B889606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 12:14:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JQPFF90B
Received: by kanga.kvack.org (Postfix)
	id 8A43A6B05B1; Wed,  9 Dec 2026 07:14:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 82D356B05B2; Wed,  9 Dec 2026 07:14:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6F6036B05B3; Wed,  9 Dec 2026 07:14:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 009A76B05B1
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 07:14:40 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 93C2E120384
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 12:14:40 +0000 (UTC)
X-FDA: 85524337920.04.F4C873B
Received: from mail-oi1-f173.google.com (mail-oi1-f173.google.com [209.85.167.173])
	by imf31.hostedemail.com (Postfix) with ESMTP id D291020009
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 12:14:38 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=JQPFF90B;
	spf=pass (imf31.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.167.173 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796818478;
	b=3IYH9AThMshTjcnt1hS2E2SE49ZfQnbbRpIdTfgWLOuENky2m+zlSReH+66BS5hfhsbmVK
	40IkeVwCFv17PbpcdAhkUBeYiMT8TEwmrt/NFZ4gSzruEedW4pIXYW8zS6FqffbbKU5Xu5
	y7dEi2GjI0PBJWcqvdldlcq4KHT0sKg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796818478;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=RjoPSSg6B+HV/xEwbBONw1/E0Cm3sf+Ts7IBTHQdZDU=;
	b=65388G+fRAcVmyKtf2+O36h6OyVcrxZuUa1GdU/fQo303JGjvD7M3dkhXQn6VvhPHKLHuk
	F4XGwWRYJUn64qCzq9uuBgcVdJF2cVcyRROb+QMOB93QA0mzRXKMtMAhHQWcKwIi01Ss2a
	NIY8kvp9diF2g66A9eRsld38/8JpzTk=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=JQPFF90B;
	spf=pass (imf31.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.167.173 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-oi1-f173.google.com with SMTP id 5614622812f47-57e468d51b1so291634b6e.3
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 04:14:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796818478; x=1797423278; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RjoPSSg6B+HV/xEwbBONw1/E0Cm3sf+Ts7IBTHQdZDU=;
        b=JQPFF90BdNh3uKEOgVDYP8OBHvlUgCgmtumHoLxA8jKQpCj+O2jt9XCy2MbBUr8mDm
         qWks1JAaZKzNbRUZ8uG2+GvZGMsDGgpCg/yXI+6e4nDpKrJfVmshCI0C1tPFEHUcpyu6
         zjSlZNb8xcxdke6urRrgFjUiiQs4ua24qsDzn0T9alIZnGlH9qH97pTn+HN5LX6rry1k
         Q65yHBzBofS6vhjBJgZqdrOzQeGGZ2kD8HF14rYZnJwUmEun/14qVNDCtG7MY2na+K1R
         tQTJCl8RdVddlbz9LjLwU9M/oWj4hPQqMiuUiOJGpRgRYCe06VorlZ1Rc2rmshJClkxm
         NY7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818478; x=1797423278;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RjoPSSg6B+HV/xEwbBONw1/E0Cm3sf+Ts7IBTHQdZDU=;
        b=gGcljQRt0nPOOaP0z15DTNRb7+LGTCkXeuN8PewcZQmfLDjZHdhnciaHF+aoc1flaX
         jcMmutfAtfti9sljHHKqYqmPYOv8/57bRXF63rL3fEYW08B9KMVi6Db19vZWc9fw8BEc
         MbFb9JN3YnMeWtJSAGfFzDcThRp9nqX6jqn1JqnpQ1WOncmPBbKIfV6hh28eYqNNHjZy
         sj0vdyrFbMqfTsvF0mmQ6vQPRZVpCFVum8IfHc3BiPxy/zf3rw3PiNIbFPBshH+ixg38
         Yqad5Ht+DzE4R0k2MuOuPRtRrK5X/wmd4ul3+H2xvIRRV0CktaHKAEr69DloGqXP2Otm
         9U9g==
X-Forwarded-Encrypted: i=1; AL+hErE1LuV0VTfYPIOVC7gar9D8pq8UqG8B3KTRhmQiGf3ZAGa7YmVe7aDQutDp5CSpMQE3xyUubRh3kw==@kvack.org
X-Gm-Message-State: APuU4Z9NYDCDskYYoMByr6zJMunJfsPO0vB8DyWKoenvzpJ9JeFQi/Lr
	YefnZH1m8/5Rb1kBRFSfJCEJ1JGD+8hrXGf2b1EdwZPbjCHioRly73HL
X-Gm-Gg: AZFdTZd53F8d1+FhBRhrXRN9a5RH0cvjJDJo6KTnB2maxeXdqWCa+RGTx9kGOROYw1T
	u2PtLjkesRFUGf/3Ac0dYpedH+JGrNzvXIE74QWK9NMgc5PgjESuxV1RpXhszuckcG4ToDXNLhc
	RmbxG+UlXmSQcjlZMJcMfgrLoWnCwoBMmlaG9UPHCG8FNK4Vw7aCnBIdjC03Wiupj1IVEWN2zPT
	BjMI19zD+/frc0u2eNAJp5CTEFfjM/Ej/ZSukI4cWCxHyERBNtNBhBYOucL4w9DWWo34VNWDwjD
	8XGBJTTIbTxgsAbUcM93VtOQRx141WCsHAiqRzapkNZZ0/47dSMD8iaTD8Ouk4j/wwB6MfSzR02
	JLLCEee15uYLwBGK2/+YOpXkIwcoyjuLI6ct6CaB1p2BMoTRKhHs0ce2oCjh4u8ogFYUh/RqpOo
	S+qDYOsD3riIlzbNRtQDYFdwkLYR1jSGmGMHzgQ9TFvFHZiO7Mn9eCtWpoTjJayGy+Hu67QUsD8
	f73UXhv+Tis/itsdvBWwGd8/EtxfCyAh65VbDBu/2NlPTd9hHVSqJE6sgjaIMdi6IB+vs+rD9YF
	ojU2Gog/ZmBuxfQMKLWMMSRAQ/f4ZEdPK0R1CdEpW6xKMgzAadzaGV952cSC
X-Received: by 2002:a05:6808:1819:b0:579:293a:52ac with SMTP id 5614622812f47-57f93b3f3e3mr1723971b6e.9.1796818477758;
        Wed, 09 Dec 2026 04:14:37 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:21::])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f960d1b27sm1522711b6e.16.2026.12.09.04.14.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:14:37 -0800 (PST)
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Vlastimil Babka <vbabka@kernel.org>,
	Harry Yoo <harry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	linux-mm@kvack.org,
	kernel-team@meta.com
Subject: [PATCH] mm/page_alloc: keep IRQs disabled across pcp refills and flushes
Date: Wed,  9 Dec 2026 04:14:35 -0800
Message-ID: <20261209121436.2496758-1-joshua.hahnjy@gmail.com>
X-Mailer: git-send-email 2.53.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 54awcrauk9zt66tqqdo98wow74siakjn
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: D291020009
X-Rspamd-Server: rspam01
X-HE-Tag: 1796818478-699072
X-HE-Meta: U2FsdGVkX1/X1h5E2bsxTdD0KGE6fi4vWRfMPnTguN6Df3R+P5bVQHQWHHqaBrPkvv3HOazHpY/xbkxFWYR8k0q5NhEZOrfMWo8BvnFZZzcHl6k/90LSmaGQZC07IDX6HLmP1Z/9rpqrXH9BRiYc+b62J1vSGiDOCJKYmCix5lsfL/dZGUmapfQgqj7L6yJuPELbpmR2ED9y+2Vt3dKLNbHVdvJEIi8GAv9iT1YN3fGY7lF9EMQQX+VpF+8GXiqIw73UpX6HlKw/L0XZZff0N7CdQLR3N0AH7R5Fnl1J5yuJEc7gepKDteEz/5ToWFqCz2qxnAdpg8JxkyfuUiedJjTjkU+tsweLyuLyFYY0parNW6/PuVYlpW/cEAxokYqDA+jN3agmJbLEMHo2I/9HFslgkbnuOkPR0KCluqNLpZ0GxrADL3gCHFMZhZcm+U8/YBjxQbS0Hir6HUPSFS763MqOvIpeTyiHWL9SuxuUQMuHasHaYi/J4cuZn4oyEnbjbGKNZuwA7EqLj5uhWINbl0oS5QV/dOhGC/dMKvZOQyH+NXBA/1j3Hi3rVIsm21x4gTIy5x6APuI435zioqdrS/LMiAyJuN6NeuTN1XAatP6Kn3kqNrQEx9aF9TzHkCmHIzuo/qBiXgCxdc0cMN0I/zbx0g4YFQ/TFRHFvRXwYcng21x6Oa8lIZ/HjrVoWKKclpna7pVyiw2EcPfYksNf7hitkKpmNko5qojOR+qndQIkQN1lq5N3J/5Znx/oVSULbYyP8Bweb9jbyTL2bX/PSZtR/pApsVyA72IN09VhByCr+qNZpYr7uvqeczvpXvBrbfp51y48VEhydb2JXaYenHPNS52D54HizM24VHMtwp/soD6AihYkJMup16gy0vA0humk/BdPStdYL3e8evQSvmylnaFS6jeuKBKT+t6rr36Edo4sMk50uKu6ZC8wKLJxJPJTeUYCF4YXY4SXW09
 bkE+uxwW
 1/4SYY7Wca2WGzrL6ibkp73CFwa8IY4rAiOXzW2GBZaejre/htfyoeviXNpBjdTRucIBl45CIncTbdxaKZkFSVIeDbde8Vx4LnRnm3GxeH+xZf5DWiyWlWswOqLrTfBFIW1wj9bxyuYtllGyklKtfFyfaoUrk3uvb9A04kAnkpg836KSIUO0wqDpL9H9Vnxm0BE3+yGTzpi+gLzKEqhAIS8PaalA7jHIsJ3bQfMj/uodRYPSzEd+vNpG7jIymxIxkQMpk0cjZjR21F+FWPcmXedIgMvwYnsupMVcZKGg+k4DM15mvEiLllUeM1v/CGlMDOUhYfzFyrogAB1Z24ajvJXiTxkZ8XzSCl6hD0ZsGQ7SId6ACTP5sAdselOTmhwcPnEUCXsJlgacteBrD+m4K80EoRUAcN3pa58f+LixUS5yONubfnGyUivc9gsQSdCdF++4mESw4v2DQ/T6PO5hG581DEtOGFgvnlkKWkgpbL3ekTrzDU7PYpn/hhQyN0EPfDTiPze4dr4PLpYBhgXDQT6pizFXI38z4+KKFfpOg7DyLe+i8umBhCPWW5iAR2BxSKGesdyrbsd/4cId6ZCrENvNQ15ZohJujNv2Y6ERJMPzh1LUqHiX6KWVlk0eQYKnao5UTQKqX6ZAOTziZrsdw0fjV88HL/p1bFVCf6MqL0pT3KmaLru320PLP4NoKwvuobLroyda0YGoERKzKR57HS8qARBvpIVWEKE1bkDqVNckxC/LI97KWX9e11aYOdR2aDt3BokBeC7LkQ+UGV/gKu86FQCP6as1ZOHGniOht0TAFXuo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When zone->lock is contended, rmqueue_bulk() and free_pcppages_bulk()
spin on it with IRQs disabled while holding the pcp lock. An interrupt
that arrives in the meantime is taken as soon as zone->lock is released,
with the pcp lock still held. If its softirqs then free pages,
pcp_spin_trylock() fails and every page takes zone->lock.

Keep IRQs disabled when the pcp lock is held across zone->lock. For the
fast path where zone->lock is not held, keep IRQs enabled.

For the slow paths where zone->lock is acquired (refill / flush), drop
the pcp lock and reacquire it with spin_trylock_irqsave(), and fall back
just as today if that fails.

After a flush, free_frozen_page_commit() now returns with the pcp
unlocked, so that interrupts that came in during the flush find it free.
On PREEMPT_RT, where spinlocks do not disable IRQs, the pcp lock is
not retaken.

alloc_pages_bulk() still refills with IRQs enabled, since it runs
prep_new_page() under the pcp lock, which should not happen with IRQs
disabled.

Testing on a bare metal host with 176 CPUs where every CPU faults in and
MADV_DONTNEEDs 256MB in its own memcg, I saw improvements across the
board in throughput, fallbacks, and callback duration. The "nested"
callbacks count the page table freeing RCU callbacks that hit the pcp
trylock fallback. Results are aggregated across 3 trials and the
+- is standard deviation.

+---------+---------------+-------------+-----------+-------------+
|         |    nested     |  callback   | callback  | throughput  |
|         |   callbacks   |  avg (ms)   | max (ms)  |    (GB/s)   |
+---------+---------------+-------------+-----------+-------------+
| mm-new  | 31450 +- 1109 | 19.0 +- 1.7 | 469 +- 74 | 41.5 +- 0.4 |
| patched |    54 +- 11   |  1.8 +- 0.2 | 238 +- 14 | 43.6 +- 0.5 |
+---------+---------------+-------------+-----------+-------------+

The alloc/free fast path showed no significant gains or regressions in
page allocator microbenchmarks, kernbench, or will-it-scale page_fault.

Suggested-by: Vlastimil Babka <vbabka@kernel.org>
Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>
---
v0 [1] --> 1:
============
- Instead of disabling IRQs under the held pcp lock before a refill or
  flush, drop the pcp lock and retake it with spin_trylock_irqsave()
  (Vlastimil)
- Re-ran the test on bare metal instead of VMs

[1] https://lore.kernel.org/all/20261125212730.1128631-1-joshua.hahnjy@gmail.com/

 mm/page_alloc.c | 98 +++++++++++++++++++++++++++++++++++--------------
 1 file changed, 71 insertions(+), 27 deletions(-)

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index aa1ed599c7c6b..b5a09f92be5ce 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -155,6 +155,30 @@ static DEFINE_MUTEX(pcp_batch_high_lock);
 		BUG_ON(1)
 #endif
 
+/*
+ * Retake the pcp lock with IRQs disabled before taking zone->lock, so that
+ * interrupts do not find the pcp locked and fall back to zone->lock. The pcp
+ * may change while unlocked. On failure, it is left unlocked and unpinned.
+ */
+static inline bool pcp_spin_relock_irqsave(struct per_cpu_pages *pcp,
+					   unsigned long *flags)
+{
+	*flags = 0;
+	if (IS_ENABLED(CONFIG_PREEMPT_RT))
+		return true;
+	spin_unlock(&pcp->lock);
+	if (spin_trylock_irqsave(&pcp->lock, *flags))
+		return true;
+	pcpu_task_unpin();
+	return false;
+}
+
+#define pcp_spin_unlock_irqrestore(ptr, flags)				\
+({									\
+	spin_unlock_irqrestore(&(ptr)->lock, flags);			\
+	pcpu_task_unpin();						\
+})
+
 /*
  * In some cases we do not need to pin the task to the CPU because we are
  * already given a specific cpu's pcp pointer.
@@ -164,6 +188,19 @@ static DEFINE_MUTEX(pcp_batch_high_lock);
 #define pcp_spin_unlock_nopin(ptr)			\
 		spin_unlock(&(ptr)->lock)
 
+/* Don't spin with IRQs disabled: the fast paths hold the lock with IRQs on */
+static inline void pcp_spin_lock_nopin_irqsave(struct per_cpu_pages *pcp,
+					       unsigned long *flags)
+{
+	spin_lock(&pcp->lock);
+	*flags = 0;
+	if (!IS_ENABLED(CONFIG_PREEMPT_RT))
+		local_irq_save(*flags);
+}
+
+#define pcp_spin_unlock_nopin_irqrestore(ptr, flags)	\
+		spin_unlock_irqrestore(&(ptr)->lock, flags)
+
 #ifdef CONFIG_USE_PERCPU_NUMA_NODE_ID
 DEFINE_PER_CPU(int, numa_node);
 EXPORT_PER_CPU_SYMBOL(numa_node);
@@ -2584,6 +2621,7 @@ static int rmqueue_bulk(struct zone *zone, unsigned int order,
 bool decay_pcp_high(struct zone *zone, struct per_cpu_pages *pcp)
 {
 	int high_min, to_drain, to_drain_batched, batch;
+	unsigned long flags;
 	bool todo = false;
 
 	high_min = READ_ONCE(pcp->high_min);
@@ -2603,9 +2641,9 @@ bool decay_pcp_high(struct zone *zone, struct per_cpu_pages *pcp)
 	to_drain = pcp->count - pcp->high;
 	while (to_drain > 0) {
 		to_drain_batched = min(to_drain, batch);
-		pcp_spin_lock_nopin(pcp);
+		pcp_spin_lock_nopin_irqsave(pcp, &flags);
 		free_pcppages_bulk(zone, to_drain_batched, pcp, 0);
-		pcp_spin_unlock_nopin(pcp);
+		pcp_spin_unlock_nopin_irqrestore(pcp, flags);
 		todo = true;
 
 		to_drain -= to_drain_batched;
@@ -2622,14 +2660,15 @@ bool decay_pcp_high(struct zone *zone, struct per_cpu_pages *pcp)
  */
 void drain_zone_pages(struct zone *zone, struct per_cpu_pages *pcp)
 {
+	unsigned long flags;
 	int to_drain, batch;
 
 	batch = READ_ONCE(pcp->batch);
 	to_drain = min(pcp->count, batch);
 	if (to_drain > 0) {
-		pcp_spin_lock_nopin(pcp);
+		pcp_spin_lock_nopin_irqsave(pcp, &flags);
 		free_pcppages_bulk(zone, to_drain, pcp, 0);
-		pcp_spin_unlock_nopin(pcp);
+		pcp_spin_unlock_nopin_irqrestore(pcp, flags);
 	}
 }
 #endif
@@ -2640,10 +2679,11 @@ void drain_zone_pages(struct zone *zone, struct per_cpu_pages *pcp)
 static void drain_pages_zone(unsigned int cpu, struct zone *zone)
 {
 	struct per_cpu_pages *pcp = per_cpu_ptr(zone->per_cpu_pageset, cpu);
+	unsigned long flags;
 	int count;
 
 	do {
-		pcp_spin_lock_nopin(pcp);
+		pcp_spin_lock_nopin_irqsave(pcp, &flags);
 		count = pcp->count;
 		if (count) {
 			int to_drain = min(count,
@@ -2652,7 +2692,7 @@ static void drain_pages_zone(unsigned int cpu, struct zone *zone)
 			free_pcppages_bulk(zone, to_drain, pcp, 0);
 			count -= to_drain;
 		}
-		pcp_spin_unlock_nopin(pcp);
+		pcp_spin_unlock_nopin_irqrestore(pcp, flags);
 	} while (count);
 }
 
@@ -2846,8 +2886,8 @@ static int nr_pcp_high(struct per_cpu_pages *pcp, struct zone *zone,
  * Tune pcp alloc factor and adjust count & free_count. Free pages to bring the
  * pcp's watermarks below high.
  *
- * May return a freed pcp, if during page freeing the pcp spinlock cannot be
- * reacquired. Return true if pcp is locked, false otherwise.
+ * Return false if the pcp needed flushing, which leaves it unlocked.
+ * Return true if it is still locked.
  */
 static bool free_frozen_page_commit(struct zone *zone,
 		struct per_cpu_pages *pcp, struct page *page, int migratetype,
@@ -2857,7 +2897,7 @@ static bool free_frozen_page_commit(struct zone *zone,
 	int to_free, to_free_batched;
 	int pindex;
 	int cpu = smp_processor_id();
-	int ret = true;
+	unsigned long flags;
 	bool free_high = false;
 
 	/*
@@ -2903,6 +2943,8 @@ static bool free_frozen_page_commit(struct zone *zone,
 		return true;
 
 	to_free = nr_pcp_free(pcp, batch, high, free_high);
+	if (!pcp_spin_relock_irqsave(pcp, &flags))
+		goto out;
 	while (to_free > 0 && pcp->count > 0) {
 		to_free_batched = min(to_free, batch);
 		free_pcppages_bulk(zone, to_free_batched, pcp, pindex);
@@ -2911,26 +2953,20 @@ static bool free_frozen_page_commit(struct zone *zone,
 		if (to_free == 0 || pcp->count == 0)
 			break;
 
-		pcp_spin_unlock(pcp);
-
-		pcp = pcp_spin_trylock(zone->per_cpu_pageset);
-		if (!pcp) {
-			ret = false;
-			break;
-		}
-
 		/*
-		 * Check if this thread has been migrated to a different CPU.
-		 * If that is the case, give up and indicate that the pcp is
-		 * returned in an unlocked state.
+		 * Let interrupts, other CPUs and the scheduler in between
+		 * batches. Give up if the task migrated in the meantime.
 		 */
-		if (smp_processor_id() != cpu) {
-			pcp_spin_unlock(pcp);
-			ret = false;
-			break;
+		pcp_spin_unlock_irqrestore(pcp, flags);
+		pcpu_task_pin();
+		if (smp_processor_id() != cpu ||
+		    !spin_trylock_irqsave(&pcp->lock, flags)) {
+			pcpu_task_unpin();
+			goto out;
 		}
 	}
-
+	pcp_spin_unlock_irqrestore(pcp, flags);
+out:
 	if (test_bit(ZONE_BELOW_HIGH, &zone->flags) &&
 	    zone_watermark_ok(zone, 0, high_wmark_pages(zone),
 			      ZONE_MOVABLE, 0)) {
@@ -2948,7 +2984,7 @@ static bool free_frozen_page_commit(struct zone *zone,
 		    num_node_state(N_MEMORY) > 1)
 			kswapd_clear_hopeless(pgdat, KSWAPD_CLEAR_HOPELESS_PCP);
 	}
-	return ret;
+	return false;
 }
 
 /*
@@ -3385,6 +3421,8 @@ static struct page *rmqueue_pcplist(struct zone *preferred_zone,
 	struct per_cpu_pages *pcp;
 	struct list_head *list;
 	struct page *page;
+	unsigned long flags;
+	bool refill;
 
 	/* spin_trylock may fail due to a parallel drain or IRQ reentrancy. */
 	pcp = pcp_spin_trylock(zone->per_cpu_pageset);
@@ -3398,8 +3436,14 @@ static struct page *rmqueue_pcplist(struct zone *preferred_zone,
 	 */
 	pcp->free_count >>= 1;
 	list = &pcp->lists[order_to_pindex(migratetype, order)];
+	refill = list_empty(list);
+	if (refill && !pcp_spin_relock_irqsave(pcp, &flags))
+		return NULL;
 	page = __rmqueue_pcplist(zone, order, migratetype, alloc_flags, pcp, list);
-	pcp_spin_unlock(pcp);
+	if (refill)
+		pcp_spin_unlock_irqrestore(pcp, flags);
+	else
+		pcp_spin_unlock(pcp);
 	if (page) {
 		__count_zid_vm_events(PGALLOC, page_zonenum(page), 1 << order);
 		zone_statistics(preferred_zone, zone, 1);
-- 
2.53.1-Meta


