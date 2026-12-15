Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 36A86606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 11:28:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qJY8LJfA
Received: by kanga.kvack.org (Postfix)
	id 4F17C6B05B7; Tue, 15 Dec 2026 06:28:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 49A606B05BC; Tue, 15 Dec 2026 06:28:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 389CC6B05BD; Tue, 15 Dec 2026 06:28:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 106596B05B7
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 06:28:32 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 9327816069A
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:28:31 +0000 (UTC)
X-FDA: 85545994422.18.2CA241F
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	by imf20.hostedemail.com (Postfix) with ESMTP id CC2621C0016
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:28:29 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=qJY8LJfA;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf20.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.222.174 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797334109;
	b=m4gPGV4epsPrPaJ8iyf1cmjaCOgkYVDFZb2RQoiTkILPaKCcqly1vLD4zCshF/pH0A7f7Z
	deVDoGSZ9VYzoQZVPFs9GaT9G+2uF6rltOWnCBx6rC0uVU5yDl1e2nJWjk75v/yAvMqImU
	JiHdm3vneMYoXFDzrA7eGKr2pDQBKEM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797334109;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=Bs56FK1zI+yRetMekKtyB0AYzCD9BKkLjyNPnHGzIeM=;
	b=tBydCpE5Eu0KlpSlTDm3CYYP0m+6OSGTgWSwPODwQWNqp+WH3c5Z9t57Tx6B9m8UvveNbA
	yZFw3IBO+7pi6+hhEK6TdPO+Myy5afW/E6MnVs32HslW6n57W2tt0vlmUF7u3t7peiBqme
	ZbbHEMMNNHHZLza7QT7JxOQyAU6/rUw=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=qJY8LJfA;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf20.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.222.174 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-94c3441515fso69695785a.0
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:28:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797334109; x=1797938909; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Bs56FK1zI+yRetMekKtyB0AYzCD9BKkLjyNPnHGzIeM=;
        b=qJY8LJfALJjDl4OuzucVv594/0O/9XgQjd/813i5QE1vMV92Tc7OJ21Qc4AmCy4Bg8
         g1qcR5DLekEn0nEu/klCUk6LRRuWydDbzuGW+kMnl4UEwIMnmUQ9Ar+ybV47LyFSUjxS
         hoG5gMDJf1Qi17tLBX1RJIblSNdHkT9xgXicAUVTfym/zv0GNR7plYltkq20Nvd8IJ/c
         KXSonq7obNXiirdDX9RxzgmbZp+UqAyYbFgvN2PrKY8GW1QMCOTWcHawyfuQOkIeDKO0
         BXKI8ThBsofvtun91yGWaXeoBEBi9TKg0hyynvt5T2J6fmC1SUpuBPQkIrv9T9Bd9zGn
         xySA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797334109; x=1797938909;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bs56FK1zI+yRetMekKtyB0AYzCD9BKkLjyNPnHGzIeM=;
        b=sIAijp7Om5dHwsF+1H/1ikxpfKZBsvo4AdU9EB/B6cEwVdHI5QG+Z/W3Xi5Gmb6+6w
         8uQ26UtjlmoOGJiSRy9Bh2WQ7Fgp7OIua5MihvWapYFy2r+I9pVNQwwYo3+igcrCnp7o
         eI+kq7LWzBPA+iHJiyGV9FABDKudBnOwB/mgPIYC0t7eFlxUUM+X27Rm9thirR2c17JJ
         T7E0y2IxK4PEnsZgRGTHxv3KQ9T3TRqGUvEP6KEVAFHPPWJO1+ttuPpM8x3MiQ1Hlp7f
         aBJbzlqiX4bYgsCtrfjDZmChZ4EOW+9gM7YjHiGHyeZ9WNqYI169sHBK4Qv/BSPfLqyy
         2gOA==
X-Forwarded-Encrypted: i=1; AL+hErEZDHHOPDJl/qzFMxjRttB1YEGee4Jxm5mBUX2bqqWj9NJCIlKhCFXXYiEb64fW//FMbNHJPSGG/Q==@kvack.org
X-Gm-Message-State: AB4q+uF6DqfmAgRiYWqrw1Ccpo+bTL85HRgM1bWgfSwBxJCuf/IAQtMS
	4irhVUMO9bYN2rHU0AP569RfgeKGYPqD+ntuXoycZ4VvZYree7QWQWDa
X-Gm-Gg: AZFdTZf3MBq9wdbl54eY5yCpE1QiRlnXeEwa8+iVYBF0WAzVVqXSasrT+n2wXNQ9OWp
	OgUPcV+9TezgZn82jIl3H+bsiN2yfle/kgkPyq7F90K2SpkPG6uqlqNejZyRrewSL2tIyRfWvjh
	dWoq7lxQGgKLVPZZ6sWjaUarx9zhR4y9YOm/u0pKBwps42tKzBOn9GGEV9+kgnGdhp0gjuYWonA
	2YHSCYQDx5IAwYvGOGgZHGgaYPX0HbAEcOmdNrxJUbBU0FqveS6F45T66JR/7RdNrSvi6Spe9V2
	8cgrU+P1167qH2rRfLCCX+rFlM7DWeWdbD30Rtb/pK0DfZE10SHpE0H4sJ7r5Wty8orhLSXQCze
	AvGsjxR9DI3eqfJqFCK4gV+2ZtZ801wRd1mWozRAj5IpU2erMueU2/ehOTbqD5JV71tl1810lIC
	pOFut2uTltHg0kl14tXQEaJGh8LGEUFoUIlnliaEznkn2/wL7GHwNMTj8UatX1ueDvJDDrGdk6n
	PQ1erWbaqUT9FN9O1Bj97jOUAtmRHEUM4AcxmNxesrQ8d90zP7tdtB8yFJIz8SnS8ECEylwKlBL
	uCJRszbE/5uE9UrNKOjp9jKH7XeyZD/NHbVuhCnswC/vrsVkHOeqk+CenHTFEWZFMCa0Iyrg7ss
	jnYFnJA==
X-Received: by 2002:a05:620a:7015:b0:94c:9bd5:fbb6 with SMTP id af79cd13be357-94ca9326e2fmr516123385a.21.1797334108878;
        Tue, 15 Dec 2026 03:28:28 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:42::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94cb2ef9aa9sm94680985a.17.2026.12.15.03.28.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:28:28 -0800 (PST)
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Vlastimil Babka <vbabka@kernel.org>,
	Harry Yoo <harry@kernel.org>
Cc: Jakub Kicinski <kuba@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	linux-mm@kvack.org,
	kernel-team@meta.com
Subject: [PATCH v2] mm/page_alloc: keep IRQs disabled across pcp refills and flushes
Date: Tue, 15 Dec 2026 03:28:27 -0800
Message-ID: <20261215112827.1648907-1-joshua.hahnjy@gmail.com>
X-Mailer: git-send-email 2.53.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: ma95a7u4f9wy41gbak98yw5nfs66qt53
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: CC2621C0016
X-HE-Tag: 1797334109-993207
X-HE-Meta: U2FsdGVkX1/RZLYzBVdP11koEzVbTNuOjc2A3RrJ8jTd7RONHWRQ7vHtoJzjTSp/uAwAT6xaSHxetB34U/EMLVYHCY6xkxhvDhtRnyPmfNODkTVS2KTULJcxqVnBLuuEpCUx9FgtURc4oNYf2WS4+kZnHI4rTUt8AET/1/EJeNi4jjozxCO84Dtd20yS/MfiTzHpmLwJukDehsWlUY0e3yGylwXS5cqtMnfimI+isFcKKR6YN/BXAcV+VG9FexJpYfOmRVCgrqNRd3/sGVpp6MgJwld+VZbK83YhIus7vwJ20oPSsiBwtZaGsRaZaL1ipjARqxgl3EVBRzikiXoFe1HfzMKL18CQJA/8Ua/qLznAptrNSs+VqCJxKxanwfBs2mQQZWS8QZVBI3Q935KKsRiRmcYlhbIXY6xEKoqAeR1NO+CZDpERXrJdTL7Qel85IjNcHtuSPTbeQvBZOssC1xSCAmaEhuGiQlIOo8N1BziNW671fiGg1KrzzkuLtsTB00VtYkuGloZCeOaZ/JdGJD0sfJ6I9KWPWZixWgIQQxv/XYZnr6sfaBgYJGRG0rJYXFN6NpJAP4ppc+kjeHStIOInByIrB+yDreJLyK7f3wR1yo1QPRlAqOHZ+aqldbS94yAmTRvCFES6T7Tqs6bYbbSFIDct0OZMpr3wft3bGIbWWG3h0joQ2BF0opjWAbVBrfCkJLLIKt6GF7vW9mgzC9ED0GTkyyWz8kHbSzAMllTT+sYO7HzGPfu475VbEm5GFxN+y33UQJnYJCDdxpacYquofnKJ6Jib3b522s3SiTi8+lFifuesdgLjpQslC8iOskDUuX3Xw/9A1Nc7GfAdBAj/awpYvun2r7a0W09LD0+guV/33r3AcJu/wDquzMbYgzegUF9RlEbez6nJqgdNeC2uPBjAQZOq5RrFNDLY9WSNEyGVtvwIV9zdjmubbMsed3FxuJB1pXqSpg7iFAx
 7mAdaos0
 6S6YZe/RQeX2wiFOu+4g80go5xmJQsDa9TZlQFgpPayD4E0oYRxCApMRCo3yXd7mFM1w7SV0DvAdWo9KSn+56XPxOrsMUSPCEbmUC2eOI240WrO23Bp1YM68uexUXQMau1sDKfaMncvEJLUjFSWqyEMvheDQgN8NW3+AgRMv5O2DeZDptzz2K5DtJmIz1bkLxoS+fHo1j4gjH1kF2sPeJUH/9fHQM073wkASamoZVXxjTJVETgJdA+bvbYvWM2MIBlLlmUgbtqJusa4jrghUuh8RElqVIp2aP6t6sg6cAgBH3/VF2UhUClm33h6tCLoEBAVv7aCnY9aR3Pp+rN/fKzxV2YStcb66Sa4iRhmIcWSTHXvXBtyQ9kC1EknFFotedCvkAcuZjjPlbFJzIEksKhYJJGfo1QIxMmEeamPdWmE5CsG2kezXOwRI6Kjgh8gqt6FpRUQXZEKfeK4BGramOzZ8/Y40WpJ+jLdUkDuoKSGoM/oejHCd391V10nl+/9yDE5TpHCp07WP+vLhy819NBxOkAYKUXLxFFLVHBc+ejWScTxzd2+Dx6totEXWGER0fLtIoQaOB2Xrx2FnmR6ftNWAhY/z1DrxtqjyYAcDZ7hix5ZgH8IEohd3ILgbfDWsITz2RFV2jvpefcEz8GyofzzDSwsI753O5oMvhm18xocwwLk8RVpMFgDFgJeOsQpNO1lzRftBu42qnHOqGfJOH1cBdme7py33DARtNUgcM3WwY5Pjj7v2WzUF2GyL6ypvGP8+J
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

For the slow paths where zone->lock is acquired (refill / flush /
drain), take the pcp lock as today and disable IRQs after it. The fast
paths hold the pcp lock with IRQs enabled, so nothing should spin on it
with IRQs disabled.

Only softirqs need to be kept from nesting, so disabling BH would also
work. But zone->lock already disables IRQs for most of this window, so
keeping them disabled until the pcp lock is dropped adds little IRQ-off
time, and local_irq_save() also works in hardirq context and with IRQs
already disabled, where local_bh_enable() cannot be called.

After a flush, free_frozen_page_commit() now returns with the pcp
unlocked, so that interrupts that came in during the flush find it free.
On PREEMPT_RT, where spinlocks do not disable IRQs, IRQs are not
disabled.

alloc_pages_bulk() still refills with IRQs enabled, since it runs
prep_new_page() under the pcp lock, which should not happen with IRQs
disabled.

Testing on a bare metal host with 176 CPUs where every CPU faults in and
MADV_DONTNEEDs 256MB in its own memcg, I saw improvements across the
board in throughput, nested callbacks, and callback duration. The
"nested" callbacks count the page table freeing RCU callbacks that hit
the pcp trylock fallback. Results are aggregated across 3 trials and the
+- is standard deviation.

+---------+--------------+-------------+-----------+-------------+
|         |    nested    |  callback   | callback  | throughput  |
|         |  callbacks   |  avg (ms)   | max (ms)  |    (GB/s)   |
+---------+--------------+-------------+-----------+-------------+
| mm-new  | 33362 +- 129 | 19.9 +- 0.4 | 499 +- 68 | 42.1 +- 0.5 |
| patched |    24 +- 9   |  2.1 +- 0.2 | 299 +- 20 | 44.2 +- 0.4 |
+---------+--------------+-------------+-----------+-------------+

The alloc/free fast path showed no significant gains or regressions in
page allocator microbenchmarks, kernbench, or will-it-scale page_fault.

Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>
---
v1 [1] --> v2:
==============
- Dropped the relock and went back to v0's approach of disabling IRQs
  under the held pcp lock. The relock let a disabled pcp (high == 0) be
  unlocked while non-empty (Sashiko reported this [2]) and needed
  additional failure path handling / complexity.
- Re-ran the baremetal tests and updated the table

v0 [3] --> v1:
==============
- Instead of disabling IRQs under the held pcp lock before a refill or
  flush, drop the pcp lock and retake it with spin_trylock_irqsave()
  as suggested by Vlastimil Babka

[1] https://lore.kernel.org/all/20261209121436.2496758-1-joshua.hahnjy@gmail.com/
[2] https://lore.kernel.org/all/sashiko-outbox-261005@kernel.org/
[3] https://lore.kernel.org/all/20261125212730.1128631-1-joshua.hahnjy@gmail.com/

 mm/page_alloc.c | 87 ++++++++++++++++++++++++++++++++++---------------
 1 file changed, 60 insertions(+), 27 deletions(-)

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index aa1ed599c7c6b..59ed8114d10f2 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -155,6 +155,23 @@ static DEFINE_MUTEX(pcp_batch_high_lock);
 		BUG_ON(1)
 #endif
 
+/*
+ * Called with the pcp lock held before taking zone->lock, so that
+ * interrupts don't find the pcp locked and fall back to zone->lock.
+ */
+static inline void pcp_irq_save(unsigned long *flags)
+{
+	*flags = 0;
+	if (!IS_ENABLED(CONFIG_PREEMPT_RT))
+		local_irq_save(*flags);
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
@@ -164,6 +181,16 @@ static DEFINE_MUTEX(pcp_batch_high_lock);
 #define pcp_spin_unlock_nopin(ptr)			\
 		spin_unlock(&(ptr)->lock)
 
+static inline void pcp_spin_lock_nopin_irqsave(struct per_cpu_pages *pcp,
+					       unsigned long *flags)
+{
+	spin_lock(&pcp->lock);
+	pcp_irq_save(flags);
+}
+
+#define pcp_spin_unlock_nopin_irqrestore(ptr, flags)	\
+		spin_unlock_irqrestore(&(ptr)->lock, flags)
+
 #ifdef CONFIG_USE_PERCPU_NUMA_NODE_ID
 DEFINE_PER_CPU(int, numa_node);
 EXPORT_PER_CPU_SYMBOL(numa_node);
@@ -2584,6 +2611,7 @@ static int rmqueue_bulk(struct zone *zone, unsigned int order,
 bool decay_pcp_high(struct zone *zone, struct per_cpu_pages *pcp)
 {
 	int high_min, to_drain, to_drain_batched, batch;
+	unsigned long flags;
 	bool todo = false;
 
 	high_min = READ_ONCE(pcp->high_min);
@@ -2603,9 +2631,9 @@ bool decay_pcp_high(struct zone *zone, struct per_cpu_pages *pcp)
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
@@ -2622,14 +2650,15 @@ bool decay_pcp_high(struct zone *zone, struct per_cpu_pages *pcp)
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
@@ -2640,10 +2669,11 @@ void drain_zone_pages(struct zone *zone, struct per_cpu_pages *pcp)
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
@@ -2652,7 +2682,7 @@ static void drain_pages_zone(unsigned int cpu, struct zone *zone)
 			free_pcppages_bulk(zone, to_drain, pcp, 0);
 			count -= to_drain;
 		}
-		pcp_spin_unlock_nopin(pcp);
+		pcp_spin_unlock_nopin_irqrestore(pcp, flags);
 	} while (count);
 }
 
@@ -2846,8 +2876,8 @@ static int nr_pcp_high(struct per_cpu_pages *pcp, struct zone *zone,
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
@@ -2857,7 +2887,7 @@ static bool free_frozen_page_commit(struct zone *zone,
 	int to_free, to_free_batched;
 	int pindex;
 	int cpu = smp_processor_id();
-	int ret = true;
+	unsigned long flags;
 	bool free_high = false;
 
 	/*
@@ -2903,6 +2933,7 @@ static bool free_frozen_page_commit(struct zone *zone,
 		return true;
 
 	to_free = nr_pcp_free(pcp, batch, high, free_high);
+	pcp_irq_save(&flags);
 	while (to_free > 0 && pcp->count > 0) {
 		to_free_batched = min(to_free, batch);
 		free_pcppages_bulk(zone, to_free_batched, pcp, pindex);
@@ -2911,26 +2942,20 @@ static bool free_frozen_page_commit(struct zone *zone,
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
+		 * Let interrupts, other CPUs, and the scheduler in between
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
@@ -2948,7 +2973,7 @@ static bool free_frozen_page_commit(struct zone *zone,
 		    num_node_state(N_MEMORY) > 1)
 			kswapd_clear_hopeless(pgdat, KSWAPD_CLEAR_HOPELESS_PCP);
 	}
-	return ret;
+	return false;
 }
 
 /*
@@ -3385,6 +3410,8 @@ static struct page *rmqueue_pcplist(struct zone *preferred_zone,
 	struct per_cpu_pages *pcp;
 	struct list_head *list;
 	struct page *page;
+	unsigned long flags;
+	bool refill;
 
 	/* spin_trylock may fail due to a parallel drain or IRQ reentrancy. */
 	pcp = pcp_spin_trylock(zone->per_cpu_pageset);
@@ -3398,8 +3425,14 @@ static struct page *rmqueue_pcplist(struct zone *preferred_zone,
 	 */
 	pcp->free_count >>= 1;
 	list = &pcp->lists[order_to_pindex(migratetype, order)];
+	refill = list_empty(list);
+	if (refill)
+		pcp_irq_save(&flags);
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


