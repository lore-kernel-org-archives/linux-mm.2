Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C6209606A326
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 08:49:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=i0AxCxwR
Received: by kanga.kvack.org (Postfix)
	id 7D14D6B05B5; Sun,  6 Dec 2026 03:49:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 732E16B05B6; Sun,  6 Dec 2026 03:49:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5AC4E6B05B7; Sun,  6 Dec 2026 03:49:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 2AEFE6B05B5
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 03:49:26 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id B658C120207
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 08:49:25 +0000 (UTC)
X-FDA: 85512934290.06.E3672F5
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	by imf12.hostedemail.com (Postfix) with ESMTP id CEFDB40009
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 08:49:23 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=i0AxCxwR;
	spf=pass (imf12.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.176 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796546964;
	b=BRmv7rfVPNvIM4USeWAvAvkVaSiNelkoQBNeh+JzPA1jtNfo3TKuVNxM3ylCgQKMyryHAk
	C6u3xnpI8P14Wl21fGSswFHDVBA8sE3BR40isG4RgAnPPNrWUoPC1NjjKFMQcRK21qyxjc
	ySw+Y+Uf1fq2SiwLyqVg/IxEUY7u3Ok=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796546964;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WH1mc0VN3fKAdGrHXuNrgxPheo3vhNTxxZRmRaseDpI=;
	b=S1avnQ5mBYbZvutwNBNIYQnp8plg+xjjzSc88s2y59rocPXm2zMlUI6vYPXw7a+ZWL3cWC
	hmCZRBlmaQZrZqcQnGtW0/ZAY7bQhOepSvZ9O6eXuJaL8oOtG8WXJK/rcRlQ3evLPEWZVx
	jlLXLQOlJuadcpK4CneyJPpMzlDoseo=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=i0AxCxwR;
	spf=pass (imf12.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.176 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38699cf08dfso3438932eec.1
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 00:49:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796546963; x=1797151763; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WH1mc0VN3fKAdGrHXuNrgxPheo3vhNTxxZRmRaseDpI=;
        b=i0AxCxwRpy41e6uL6e2NFlj0THNJtWemA3ShO5keyDNgUSq2yZ3gRdjitbnbKnofHQ
         7d2Jw5umR+tKI1+bc8NXZ1YUSk9bjRQ6v/rA9OBzWJolFeLScrdUUvSjS2sH3A8YoPEv
         f7Ul5qBbboDmt2xdRHkEVGHPIMzwQyBk5mMBE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796546963; x=1797151763;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WH1mc0VN3fKAdGrHXuNrgxPheo3vhNTxxZRmRaseDpI=;
        b=2I4D2HYQejCVG9tmGRdr5Yd8Pjw1X456j4S6yTAiIX5iFqyE2tWmAJ3rmjZ+9moHKP
         7f3HUxCpotTbU+UWm98rO70He5K7gnGSWmnn0OqJod+wJTtUrVLQaVpotQjzaHkmBVHk
         J8qSB/AtNbgWx20ncfj5g0Uuw7EjHtm0aOAJEPrqfFcXa3BOtnkdCVTiVEY6BEO3ZACw
         SyuJjuupKIcxKzFKXPnhmgJ7qiVxZtoEzOxotPMxp1OIrf9rY735c4YLfj2bxJB4stDo
         2kfK3w90rLNjnwSr4+PA7kBVUMkiZWvOyeppomrPZ2D1v9ScD0xvsjW+/hsyR1F9o2Zr
         BEaw==
X-Forwarded-Encrypted: i=1; AL+hErFoPgLCdCxug3jSwCrIPCNYcD+IPU+RfUhjTczM6s68pDwO1Zv0PtfmIdzATA5/5pBM2QyjlD5iKg==@kvack.org
X-Gm-Message-State: AB4q+uHwuzCGeYApzCaqHL8KkgM1ssv7giPSQn64e4h9ws6Sx87RStYP
	iu8NYAcxZQxkWTjr/Q0oV3RlxRUncvNhxIUwXaCnZL5PEWdQuCx2gK7+ODEqG1CVYQ==
X-Gm-Gg: AZFdTZcvrm4bISz02MNLF7X6bMnbX2Q/9wOg73fQebf5xAxNOGFmKdZUmpCPbqpGDwh
	CpRo8rjkWbkXz50HIBs1luZsO2qeuv9tir2bIo63B6TgcXNAXSUMNKIxuHqkvcx3Up2FPtNf6ge
	hcucJr6O0OhOHN4rfSiuIUQPuiaO/WQxpv3m1rMQg5mxjkru2cbxIPgW5sQjolUxOb30I3pdzwh
	eBcQOgYF9x3VHyRx4/XljOQ8hsi239iW3Sg3LqIsSTNt0IpIj3nAl4iy2XoA/cTEAgdviKwVLme
	TYu0dm5IFBAILcUstOWlcrJN1wDQXMc03TTFJyIAAAVQkNrEComvYdzO3pwc66uC5gGxGEcTmFW
	UgeYL9sY1/Cxp45vHvfWXCsaqD5MHIx469nSemvOlf9ExXX6g6DQjsDiTIhihMt2fgi0Qr0iMEI
	zGKy2vtVnA0fzMqQmZSTU7eUkoYARL5lrCd4of1vKfEmdNawQqLeCI1T44aemP5RxfZ595GKUIC
	vDcZ1GSmPuM+ADUT8QRCVLlFfY8bRpD98atKSRyp4WCiKza/CJkzntA/xm2dPL1fd7OtoH5FPuA
	kQsRnyLcnCncw1ZZvaKFlagZk0RN1Fv5GQsYV2XQ8bZkzkqbRWAZIyxPyWsVCRZc3nBQxGHPHZ0
	RQJVRN8wlWNca8QDjzQ==
X-Received: by 2002:a05:7301:4309:b0:387:4952:474c with SMTP id 5a478bee46e88-38752142299mr7340426eec.21.1796546962589;
        Sun, 06 Dec 2026 00:49:22 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:b038:d139:bc86:b03e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm28289274eec.12.2026.12.06.00.49.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 00:49:22 -0800 (PST)
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>,
	Yosry Ahmed <yosry@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Barry Song <baohua@kernel.org>
Cc: Brian Geffon <bgeffon@google.com>,
	Minchan Kim <minchan@kernel.org>,
	Richard Chang <richardycc@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Xueyuan Chen <xueyuan.chen21@gmail.com>,
	Xueyuan Chen <xueyuan.chen@vivo.com>,
	Nanzhe Zhao <nzzhao@126.com>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: [RFC PATCH v2 3/5] zsmalloc: add deferred threshold compaction
Date: Sun,  6 Dec 2026 17:48:52 +0900
Message-ID: <20261206084905.2849666-4-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261206084905.2849666-1-senozhatsky@chromium.org>
References: <20261206084905.2849666-1-senozhatsky@chromium.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: CEFDB40009
X-Stat-Signature: 8tonh5jn4d4ocgj165ykqj777qra4ndu
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796546963-255617
X-HE-Meta: U2FsdGVkX19VnhuAyMRtMyjYE5GqyCtS5jertrRmZ32FxZUcmEYqQwlHazYCi+v4PwsvYt7AhS2uVYXxpbU1g6XRYOoyDhIua8rITwx9cJvD4FzFwyiHBAFeDdJCuYorC9Yc9nAPnRVNj+gY2czTTq+Um0j3Q8PNtipBVsQCEIdiKYWSjLqWWYbARqb/5z3A5leGGXCpHQZiZ8f9hr6+6spDy/1Bxz61ZqHDM3fNuQFUkej444Bwx2aYyKUVAIjfCNO8ldMApVHtTNJeYVz4/D3KSU5Tao70Q+GHeWG3rDCNf9KB9bQdDusb2y1rl+E6ZUIriu3xYztmRXgqIjgtXKbuVRAodce0EYEj4wiHQ2pr1Dg9drM+nGiQ84MM2BylSFGCpVG5vm2D5wDf7OBpLDznRSyriwwtt1vAUERBTlprrLfii574wKRWO61XUolDus51yMVQGAZ/D/e6qb3kXIej6AjfDiZrPdrlndATQqVP8sozhb9V+di+HUIg9aS5SONnQNXzWzNkbFD8i4rIXAW1sPgLG2jsvmLHnkaiGSBkaLnycKvs0j72+0eSS9ygftpiLOXmNiP2eyYtAMng2zk8F8bG/RzzbJjs8f5zLG/7JLVihsSuogyQmvPj6BrQ9sTCza6hDh2dZHAZtDf/+9OABIEjGNJYPSIxYwsfoZiNkRRGy59Lf6YINb1siaXF9X86QIj+tLPEnoytIlA7OhFy9WBAoWg9nISUBHCVUjBHEwyuKk9I2kh+x4lggTAkasR7JF3PK5p2XgAG3XhUudyjCr++gRLJYGRvnfdBylJ9BiK8EGCPz+txK2rsB6+yi4fZVAwUL1a74VNR+CvrwccPaeS+ZpCgYr3G4gTXCQuWsYya5cTPyyxmvmjJfx+dIG8GKWQ8hjPFrr7ya4i1rKz29E17Js+bm7xsrCgGfqNmnKbwGWHzD10V2ZxXxbx77iddqnr6tibMzdBiPHU
 hNShvfYO
 K5jnetPCIoQqV/8Z/n7y42EvXFDJtz9SOzU0qy8SH1YM0KVINotJafPhDh6NKdG8fZwSB3ATz7k9fVaSsL2wpCRsV69Z1jDKpYgLjk0UhwXjE/pLyc++2ASh0KLrwYPUyDsit0MSacIqzbOoe6n7Thm6bzvoUvffRL+DScl6go86wNGOHX3VyobetmPxR+C0qQ0ua2AXt0vlV+RnjIiVyZ9jCTq5Zb4deh5SrtVz0ySha6o6gpRk6CdqnhlRWRHpFkT4ycvoRknx7q4GLpH3/Isplr/iMTXRskmf0ylq0IrlVobRFu9E6E+aQ9m06CLYrOSdkDi52y7si0jCQFaRXi3HJvsayeIqDFXW5tD/oPks0K2zPqVi/EUOqBA6q/Y7UZycJTieUjZYXlPHHs2fgYg7GeyDvenLZ9mgseVotqT7CuWppBFIpUHfFBsFJV7Rtsbiacu1k0QpTwzd0DC5ml+bv3I2QOeL4IyOX9rAQw/X7oRyB55ADNebLUwHMkESyRC0kgTWzeLLY/EcTQAYs2t7dcRQbga6pkRi4q9t02o5a5mTZaDkeb/RuI8oviXp7uQ6OkidLwPm4X2uBPTMUc+7PDleByoC1Pu7uWZP0Ev7bYde1ACB6HzQ9ZoBZt+JUdrqOW34K5WZ7j9Y=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Removing the shrinker stops mid-swap compaction stalls, but workloads
that free objects (app exit, large swap-ins) can leave fragmented pools
behind [1] if userspace does not trigger compaction, or when swap-out is
proactive and never hits global memory pressure.

Add a per-pool delayed work queued on system_dfl_long_wq with a 5s
delay.  The idea behind a 5s timeout is to space out zs_free() bursts
(which are common) and compaction.  This, basically, replaces shrinker
compaction, that triggers only under memory pressure and potentially
overlaps compaction with heavy swap-out IO, with a proactive compaction
that keeps pool fragmentation below requested margin (even on a system
that is not under memory pressure).

Pools default to ZS_DEFAULT_COMPACT_THRESHOLD (5%); callers can adjust
or disable deferred compaction via zs_set_compact_threshold().

x86_64 QEMU/KVM (LZ4 zram):

Proactive swap (memory.reclaim, 16 x 20 MiB apps, kill half each round,
4 rounds, 12s settle):
                                    shrinker  removed  deferred (5%)
  Post-settle overhead avg (MiB)        72.2     72.2            3.0
  Post-settle overhead avg (%)        48.86%   48.86%          3.79%
  Total pages_compacted                    0        0         17,886

Without global memory pressure the shrinker never runs and 72 MiB of
holes stay allocated, while deferred compaction frees 17,886 pages once
after the delay and keeps overhead at ~3 MiB (3.8%).

Active swap churn (4 vCPUs, 512M RAM, 4 x 140 MiB, 16s, 3 runs median):
                                    shrinker  removed  deferred (5%)
  Mid-swap mem_used (MiB)              136.1    140.9          140.5
  Total pages_compacted              220,864        0              0
  Access p99 latency (us)              13.89    13.93          13.81

Under active swap churn incoming swap-outs refill holes on their own,
so deferred compaction compacts 0 pages mid-swap, whereas the shrinker
compacted ~221k pages for a ~4 MiB difference.

Parallel munmap (8 vCPUs, 8 x 64 MiB swapped out, 10 rounds):
  shrinker removed:           median 8.84 ms (mean 9.09 +/- 1.62 ms)
  deferred (threshold=0):     median 8.59 ms (mean 9.03 +/- 2.13 ms)
  deferred (threshold=5):     median 9.16 ms (mean 9.70 +/- 2.12 ms)

All three are within noise, with no measurable zs_free() regression
from fast zs_class_can_compact() check.

Link: https://lore.kernel.org/linux-kernel/CAGsJ_4yoogQHpxGigawTfMPEKL_A6OkfEfsmJHzDHLPS3FCUQg@mail.gmail.com [1]
Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
---
 include/linux/zsmalloc.h |  3 ++
 mm/zsmalloc.c            | 97 ++++++++++++++++++++++++++++++++++++++++
 2 files changed, 100 insertions(+)

diff --git a/include/linux/zsmalloc.h b/include/linux/zsmalloc.h
index 3232bc9c33b2..a90079bb00ad 100644
--- a/include/linux/zsmalloc.h
+++ b/include/linux/zsmalloc.h
@@ -12,6 +12,8 @@
 #include <linux/compiler.h>
 #include <linux/types.h>
 
+#define ZS_DEFAULT_COMPACT_THRESHOLD	5
+
 struct zs_pool_stats {
 	/* How many pages were migrated (freed) */
 	atomic_long_t pages_compacted;
@@ -54,6 +56,7 @@ size_t zs_huge_class_size(struct zs_pool *pool);
 
 unsigned long zs_get_total_pages(struct zs_pool *pool);
 unsigned long zs_compact(struct zs_pool *pool);
+int zs_set_compact_threshold(struct zs_pool *pool, unsigned int threshold);
 
 unsigned int zs_lookup_class_index(struct zs_pool *pool, unsigned int size);
 
diff --git a/mm/zsmalloc.c b/mm/zsmalloc.c
index 6e4caf264330..f5a0f9cd4393 100644
--- a/mm/zsmalloc.c
+++ b/mm/zsmalloc.c
@@ -32,6 +32,7 @@
 #include <linux/scatterlist.h>
 #include <linux/spinlock.h>
 #include <linux/sprintf.h>
+#include <linux/jiffies.h>
 #include <linux/types.h>
 #include <linux/debugfs.h>
 #include <linux/zsmalloc.h>
@@ -41,6 +42,7 @@
 #include "zpdesc.h"
 
 #define ZSPAGE_MAGIC	0x58
+#define ZS_COMPACT_DELAY	(5 * HZ)
 
 /*
  * This must be power of 2 and greater than or equal to sizeof(link_free).
@@ -273,6 +275,8 @@ struct zs_pool {
 #ifdef CONFIG_COMPACTION
 	struct work_struct free_work;
 #endif
+	unsigned int compact_threshold;
+	struct delayed_work compact_work;
 	/* protect zspage migration/compaction */
 	rwlock_t lock;
 	atomic_t compaction_in_progress;
@@ -426,6 +430,9 @@ static void init_deferred_free(struct zs_pool *pool) {}
 static void SetZsPageMovable(struct zs_pool *pool, struct zspage *zspage) {}
 #endif
 
+static void maybe_schedule_compact(struct zs_pool *pool,
+				   struct size_class *class);
+
 static struct zspage *cache_alloc_zspage(gfp_t gfp)
 {
 	gfp = gfp & ~(__GFP_HIGHMEM | __GFP_MOVABLE);
@@ -1492,6 +1499,10 @@ void zs_free(struct zs_pool *pool, struct zs_handle *handle)
 		__free_zspage_lockless(zspage_to_free);
 		atomic_long_sub(class->pages_per_zspage, &pool->pages_allocated);
 	}
+
+	/* Created a hole in a partial zspage, check if compaction is needed */
+	if (fullness != ZS_INUSE_RATIO_0)
+		maybe_schedule_compact(pool, class);
 }
 EXPORT_SYMBOL_GPL(zs_free);
 
@@ -2123,6 +2134,90 @@ void zs_pool_stats(struct zs_pool *pool, struct zs_pool_stats *stats)
 }
 EXPORT_SYMBOL_GPL(zs_pool_stats);
 
+static unsigned long zs_pool_can_compact(struct zs_pool *pool)
+{
+	int i;
+	struct size_class *class;
+	unsigned long pages_to_free = 0;
+
+	for (i = ZS_SIZE_CLASSES - 1; i >= 0; i--) {
+		class = pool->size_class[i];
+		if (class->index != i)
+			continue;
+
+		pages_to_free += zs_can_compact(class);
+	}
+
+	return pages_to_free;
+}
+
+static void async_compact_pool(struct work_struct *work)
+{
+	struct zs_pool *pool = container_of(work, struct zs_pool,
+					    compact_work.work);
+	unsigned int threshold = READ_ONCE(pool->compact_threshold);
+	unsigned long total_pages;
+	unsigned long pages_to_free;
+
+	if (!threshold || atomic_read(&pool->compaction_in_progress))
+		return;
+
+	total_pages = zs_get_total_pages(pool);
+	if (!total_pages)
+		return;
+
+	pages_to_free = zs_pool_can_compact(pool);
+	if ((u64)pages_to_free * 100 < (u64)total_pages * threshold)
+		return;
+
+	zs_compact(pool);
+}
+
+static void maybe_schedule_compact(struct zs_pool *pool,
+				   struct size_class *class)
+{
+	if (!READ_ONCE(pool->compact_threshold))
+		return;
+	if (delayed_work_pending(&pool->compact_work))
+		return;
+	if (!zs_class_can_compact(class))
+		return;
+
+	queue_delayed_work(system_dfl_long_wq, &pool->compact_work,
+			   ZS_COMPACT_DELAY);
+}
+
+static void init_deferred_compact(struct zs_pool *pool)
+{
+	INIT_DELAYED_WORK(&pool->compact_work, async_compact_pool);
+	pool->compact_threshold = ZS_DEFAULT_COMPACT_THRESHOLD;
+}
+
+/**
+ * zs_set_compact_threshold - Set deferred compaction threshold for a pool.
+ * @pool: pool to configure
+ * @threshold: fragmentation percentage (1..99), or 0 to disable
+ *
+ * Deferred compaction runs when reclaimable pages reach @threshold percent
+ * of the pool's allocated pages. Setting @threshold to 0 disables deferred
+ * compaction and cancels any pending work.
+ *
+ * Context: Process context. May sleep when @threshold is 0.
+ *
+ * Return: 0 on success, or -EINVAL if @threshold >= 100.
+ */
+int zs_set_compact_threshold(struct zs_pool *pool, unsigned int threshold)
+{
+	if (WARN_ON_ONCE(threshold >= 100))
+		return -EINVAL;
+
+	WRITE_ONCE(pool->compact_threshold, threshold);
+	if (!threshold)
+		cancel_delayed_work_sync(&pool->compact_work);
+	return 0;
+}
+EXPORT_SYMBOL_GPL(zs_set_compact_threshold);
+
 static int calculate_zspage_chain_size(int class_size)
 {
 	int i, min_waste = INT_MAX;
@@ -2165,6 +2260,7 @@ struct zs_pool *zs_create_pool(const char *name)
 		return NULL;
 
 	init_deferred_free(pool);
+	init_deferred_compact(pool);
 	rwlock_init(&pool->lock);
 	atomic_set(&pool->compaction_in_progress, 0);
 
@@ -2257,6 +2353,7 @@ void zs_destroy_pool(struct zs_pool *pool)
 {
 	int i;
 
+	cancel_delayed_work_sync(&pool->compact_work);
 	zs_flush_migration(pool);
 	zs_pool_stat_destroy(pool);
 
-- 
2.56.1.987.g2ec0ab4260-goog


