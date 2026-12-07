Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D43E8606BB43
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 11:59:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=iWH9dD+D
Received: by kanga.kvack.org (Postfix)
	id 217B66B05B3; Mon,  7 Dec 2026 06:59:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1C8976B05B4; Mon,  7 Dec 2026 06:59:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0B7486B05B5; Mon,  7 Dec 2026 06:59:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D63B96B05B3
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 06:59:16 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 6DCA81A0859
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 11:59:16 +0000 (UTC)
X-FDA: 85517041512.18.0B59004
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	by imf13.hostedemail.com (Postfix) with ESMTP id 991EB20009
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 11:59:14 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=iWH9dD+D;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf13.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.172 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796644754;
	b=YGnLI4HcU+K6Kp9gSkJ23q6sCVnncfSpDE1rFuH0MoqSr+G5PZxyVrsNL7GZrUuzKt+Lxi
	FlrcDOEvXhx82+2/01Yl6BElF0mCmEkYC8kZ8yafSrs5qhAq0d+Zxu6KOhv9nKke6nIDlF
	yikzPp8LsmaK/G5f92gh0G2dsXAs+Fw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796644754;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bTF/usXZOVSoIwHSjbN1hZhxtL+GzgdZHpuVPpTZ5QQ=;
	b=5Acnk7PFa4Vf15KuSdGffb80G2yJZIZnIE0LTSlmw1bDVyZn24klDP+/3TuMcHG5zU5saQ
	WzKSGbrG4OfHwe/wZVbhWbwz9hSQadpPyv4JL8HIt4Sx5MRsjYDXfUPDsdUVcy25qpCVge
	Km4De3BUcAMN4BR68Cwsd5Gu676T4/I=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=iWH9dD+D;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf13.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.172 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386ab9ab619so5197545eec.1
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 03:59:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796644753; x=1797249553; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bTF/usXZOVSoIwHSjbN1hZhxtL+GzgdZHpuVPpTZ5QQ=;
        b=iWH9dD+DxBGF+YSov+0X3jWfTU9RLQsTwmZhelFZ9TwadexnDKPFjGg8qRKsLgm+mH
         hUeJL+DYl6C/dMuEl47fkTlAwmqCASKNNfVjV1o6Cvtj6tKW6kJhSo1UhGD5eXNqZTqX
         iXG9AUyDV0s3t0aw8s/6aZKUOzx2mz9dlbM/o=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644753; x=1797249553;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bTF/usXZOVSoIwHSjbN1hZhxtL+GzgdZHpuVPpTZ5QQ=;
        b=NW/0OJLAe2q0MFDDW9jt/KwfEHnoj/Mb2pdI0z1trtre9d9yJWaCa8P263nPFgVfgB
         AUAZRfgMM8Fzld2+1m505hU37mPQnZ6nUniHa3titvkI0K1WGTLMqPkSGGdaA6hNFN9i
         m023tY+ohkQeR1FihsVVK5ePzN2yFNW0gR0JOyexj7yYG6952O8UrKDLRLVSbwwNIrwM
         QizUE5WjI+X4ojhO0GRY7JWeD7hGx2HPGP/tHP6GDDP7bgxPvwISfr8Poj8uJh5E0Z3U
         PJ4om9uy15QjQ8wS+d9LRc3a6/fcTRsQyBR+CQCOzWDH+y5fhUfs2t+lldeuGzvNMIE5
         gfvQ==
X-Forwarded-Encrypted: i=1; AL+hErFP57ZIW3/CL5TN9OBPWMpcmwD89L4Bbd23iDD1ZoDoWG8QqDn+A7plQwiAf/9qHaWlgLq9h+idgA==@kvack.org
X-Gm-Message-State: AB4q+uEj3myS3M26a266KXIT3Gb/VSUKJTJtSwenoeHwmBLHzfUjJcVj
	EMlIcCJRYJbu75eTHhTJOAjLVr3SvQC5Fcona8BXB3Oc1NwtgqZcKVyfc1J9ha3VpQ==
X-Gm-Gg: AZFdTZc+J4Rp1rIKEqKApqsPScT+Hc7PBIsaQW2GgwEXQgR74jaJ0dPRDPT/qqBTBO0
	Mj4DrrnnhiqeBKsu76mekMLIQWHFAsRg7qOJxdGSI+/hmiYFZv8QdG9n5ZjO9xPqVfYElIXfjJo
	WsqocovJodI5WKnNkkgdRYYst90JKug8JWjA+L9CGu10X0h8Yt9S+lndHiilkCd34WdRiWzzAmt
	4uo2FKBE3nFNPYCF6COeVFG5CSRMPvG5NBqSc5KHJR200lczL3W+2EWp+y8oArUKWRlgBi7sT6T
	sVDT10PLZkepP0mWEHeXd34NPybes2WErtfbln7lw82PL5BEGKe8WBhSIIcj/IhPb5Ans9frrth
	jr+dpKgls3OmgrOSq4TAOJ2gHEbYSb1ApOeuP6WaiF3lGx8LuYyaZhnnreTxu+vEe+g7U2oFx36
	KWrbcDjTYaJixx7kWfslkk+LdbaJT5+5XUKuxWTHw+KenYUC7wGztZEigT69upU5kDWEd2LJJjL
	zNbJQFhl+jif8b4t3lLU8F1EJTMwrjIrazeLlVtceCTwYCRdwy9SUyhFHX2GMXKMF5n3nOMDl7D
	v4EmF5rMwKLfkgO0GzoQm0o7CHf7jlYXpB0Bq9SyoQxtQ5+xAup1pNkQuNXEDTqySyUfuJGu0rI
	ooSUKbEuFyeX/y/LvMA==
X-Received: by 2002:a05:7300:df04:b0:386:b070:6f1c with SMTP id 5a478bee46e88-387521080eemr15605782eec.21.1796644753372;
        Mon, 07 Dec 2026 03:59:13 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:c478:7b0d:d73b:e808])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207a50fsm42648223eec.1.2026.12.07.03.59.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:59:12 -0800 (PST)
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
Subject: [RFC PATCH v3 3/5] zsmalloc: add deferred threshold compaction
Date: Mon,  7 Dec 2026 20:58:40 +0900
Message-ID: <20261207115852.49249-4-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261207115852.49249-1-senozhatsky@chromium.org>
References: <20261207115852.49249-1-senozhatsky@chromium.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 991EB20009
X-Stat-Signature: sb4yce7734quf5fdrka1bjdjkbx3oua5
X-Rspam-User:
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796644754-622478
X-HE-Meta: U2FsdGVkX19q+0D08B4hpMAjWwK1C/iwxDOcunVN21OdB/E92EY68WAbVEHRN20QcUy9lFIKQaTzVZAKie+nvMQQ8V7i4No0rsAA7u5E8+ZknM63P+kGAK4KdSEODDEKVratvj/ufdSX9uh6cBwRNXf3G3G6yc12NZCKHPQA78RFV28J5wCjvSG0dqrRYHxBdesvohbhsWHknf6TzKonFHXF5Zl2ZMpcKYFORD7VtkBFq21Y21QxOKbv8Qo/uaAwl9j/asWhwiOFGQ+SNn8029xO9/+VzavcY9IvpJX5Jx405XyZXCrcdZ873WjuUpvPQwu1DC8h1ayYzHC+n0uF3PaJpmU8lX5zQ5KjfZvV/Odl+WsASmJEjYt3uRa+I2E9A5CTyVIwyDxAoI3rkEb8cBR4iBAJ2Jx8IbYxVdUB7xExob3O2rNHc+krKH3ZALfGnhCxKS060zs2xvPDXLa31yzxZbqNGGi3QPQZq6Sx4oWH8QpNIxluBzrTGGRb7LlkPdX+NfKePgqzh8USyPbNGUzsCRlk8RHD2o8PEW4j8ZIwlx3sUrlLG6Q4N4Z/TQ88HHjHuqskUJJevkVhgsXwlWPN8Idgiw3g7kH1C4+8o30pDqKsrOJgMC5UL9kPpqMSRp3xISCK2shcHqKMGMVX6BWwNwDjDwnD2DJG+teMCKQQsjbLXcGOYg56C4+U1WS2bAyx8CJ1ceOzuuJxeWLz4sPfkNWwl7AhT78vkVNht6EwAsI8uQUaKZeiHGEn3BGvhwOwcxq/G/ULxsz9agfrE1w9yepW5t3IQZjKN1qSuDC2xyeevUKdKn/brUVoGD3sgVoX+tRCtgnd5FmFyu4EAlGK0mHG5P2B7JgZThbPF5aS5Ky33h66jMwmpvD6uSzfZxPrIZMXFJHXtRoRuo+S45M/lDTjlQ6lZewrszOy4kkqI0PIj4I8NHsvkFDz9AwFY31p/nac0d/4RVOKGy2
 YicoIWpt
 L5IkkfQtcoPD7QJnTKPSKsUw4m3sQ5Q22dgiLc8EK7a1U3CqHFkSRZDLlN6GIp+cTyQnNr5cY8ww8JtCk2YsXlm1zlyJNCzbS6of6S4KDJIz4jXpCUAP/TK1NcR1CLAm3osaa72wJZIk365njB+NoTId4cfjxCbPIA92/o47QVY6wftOnj3Zytcp+BEhFe90lqd+5yWpBv1gy2kd96IH1Oasxi0f9w+bk7kk3D7mwA91VoJ7RLf4Xr1K2reHeJOvEAxfGKGKdKsFoCq9qy4JtR8DbSGS3WmRXOW0VtC5rInkt4JB9kHar4FEdYUAynGMIEMVHCdtM+9z3y6XGe7nBflSwaOBZIWAYbNlVoB4TIF+w1QPBU1ITmUfoTnY1mTnAPnDKJbiRmcCBEQcqBl+5hHLDT7h5FTFpS1v2WzM2Q41HUr+7WSg2i5r0ruvN2w5W447gk3wHU+Fzy3U1MorywLo3b7uuw8zKhl+n1W0n3liJ8JvT/rCgwmHCwxO5FfaPRhnU2u2f/It3YwB0EKWGXOGATb2TtN7o0m3sDsxnDxu1IGQMZU2qav9JBJJ7lizWvRYqlW92IieBNKLk9WcGz8w7EzlYkpInfk+hmHcRlp+t97MFGs6reFJImhzKAHTOg2j8nPG1qyqMWvQ=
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
delay.  The 5s delay, counted from the first zs_free() that leaves a
compactable hole, lets short zs_free() bursts (which are common) finish
before compaction starts.  This replaces shrinker compaction, that
triggers only under memory pressure and potentially overlaps compaction
with heavy swap-out IO, with a proactive compaction that keeps pool
fragmentation below requested margin (even on a system that is not under
memory pressure).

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
 mm/zsmalloc.c            | 95 ++++++++++++++++++++++++++++++++++++++++
 2 files changed, 98 insertions(+)

diff --git a/include/linux/zsmalloc.h b/include/linux/zsmalloc.h
index 3232bc9c33b2..7c689135cdc5 100644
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
+void zs_set_compact_threshold(struct zs_pool *pool, unsigned int threshold);
 
 unsigned int zs_lookup_class_index(struct zs_pool *pool, unsigned int size);
 
diff --git a/mm/zsmalloc.c b/mm/zsmalloc.c
index 6e4caf264330..39ba2d1f051a 100644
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
 
@@ -2123,6 +2134,88 @@ void zs_pool_stats(struct zs_pool *pool, struct zs_pool_stats *stats)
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
+	if (!threshold)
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
+	/* Drop any timer armed by concurrent zs_free() while compacting */
+	cancel_delayed_work(&pool->compact_work);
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
+ * compaction. Any pending compaction work is cancelled.
+ *
+ * Context: Process context. May sleep.
+ */
+void zs_set_compact_threshold(struct zs_pool *pool, unsigned int threshold)
+{
+	if (WARN_ON_ONCE(threshold >= 100))
+		return;
+
+	WRITE_ONCE(pool->compact_threshold, threshold);
+	cancel_delayed_work_sync(&pool->compact_work);
+}
+EXPORT_SYMBOL_GPL(zs_set_compact_threshold);
+
 static int calculate_zspage_chain_size(int class_size)
 {
 	int i, min_waste = INT_MAX;
@@ -2165,6 +2258,7 @@ struct zs_pool *zs_create_pool(const char *name)
 		return NULL;
 
 	init_deferred_free(pool);
+	init_deferred_compact(pool);
 	rwlock_init(&pool->lock);
 	atomic_set(&pool->compaction_in_progress, 0);
 
@@ -2257,6 +2351,7 @@ void zs_destroy_pool(struct zs_pool *pool)
 {
 	int i;
 
+	cancel_delayed_work_sync(&pool->compact_work);
 	zs_flush_migration(pool);
 	zs_pool_stat_destroy(pool);
 
-- 
2.56.1.987.g2ec0ab4260-goog


