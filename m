Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0E5D360A2616
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 10:14:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=RYnRcACM
Received: by kanga.kvack.org (Postfix)
	id 164A36B05B6; Thu,  3 Dec 2026 05:14:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 113F66B05B7; Thu,  3 Dec 2026 05:14:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EF6C76B05B8; Thu,  3 Dec 2026 05:14:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 779AF6B05B6
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 05:14:31 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id DEEF2C0654
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:14:30 +0000 (UTC)
X-FDA: 85502262300.12.71FFF1D
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	by imf08.hostedemail.com (Postfix) with ESMTP id 1511916000E
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:14:28 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=RYnRcACM;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf08.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.179 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796292869;
	b=BPySfDEpEFPV9+96C7Uf1lZH7MdSz6DUQkN0jnG5pnAhTYjVopS7lcshGtYdpyn96OQyV8
	Yg+t7KW+OH239p9aBGg1sBhqr/5bdBo5xMsfMxeWdNqXivF5nYpEuYdtVNAVrRztQU2+0H
	II2C54u/c9lmxJks3SD2K+0araQ1RQg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796292869;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gngqIBJj8BvMSf71DDAkh0ByBrw5UFz2PN9rkYewBWE=;
	b=MmZJ63VTA2i2IFfZcOysa3HPmVHG/rfukEhvMXX/v8e0sIvuzz4PWJj6P72A6LYxt7zsZy
	pnfT04E0xD9bCuPzEAu+2DQylDXpInMr1F5kasXLtn4NJiAbncTdejYW/wI56B5Fq97Zwb
	ujx8my9/wos6E7lSviYodVzPcysBOn8=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=RYnRcACM;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf08.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.179 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38190551625so25989926eec.1
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 02:14:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796292868; x=1796897668; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gngqIBJj8BvMSf71DDAkh0ByBrw5UFz2PN9rkYewBWE=;
        b=RYnRcACMoAJRP+uwNwifrY5Qj762rDE230vDlmU6deiJ5PeB0v/uYfwryLf0QpWq3T
         BU+p7HqkcRr1qTdApUm7l391fDap1/rumUraBQDQ/QJywkR0jGAvTrs+jWlAKD6cO3O8
         rKjdIuSZ0/0HqIuoPHvVDJlRaWXbgS5y8FVMQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796292868; x=1796897668;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gngqIBJj8BvMSf71DDAkh0ByBrw5UFz2PN9rkYewBWE=;
        b=YEJP/Rd9fBky0yrPYVy5Sc6+Q8JJKc7kv4HrAv7CiCeZo6areIN2IDKvgs8jzBMHXj
         zZylWTG2HaBBhe3y0WlBckj41sClLjHVJ3nykuVH4YcDoOA9ftc3GIdML1YnB7MEQTn/
         uPgmcpqwh6i/pXaWwzKKa35af02PwwcBKQHkkFBqBlPJYyDxFH2TeQ5GLsjzCSK3zYB8
         6nnU8jzDHvEpvyj4AwOawrqLo0WWSErFZ9PKFHPe+7W2rQ8nYlVM3EN76knM9RqxfgtT
         kIIj2+8zM8Hqbsv2AciKN8wAkL54MXyjjqSBZCMwtjCyZBzHdzk+dxESyIZWWtlW1JwB
         0Rng==
X-Forwarded-Encrypted: i=1; AL+hErE3JWKG2lBlUUpSfnp6+HbjRiCdia2AGbdmmtYf5I8+ul4j4rZh0YovJ7+xZ1Hr0661dItapxsNPg==@kvack.org
X-Gm-Message-State: APuU4Z+fi8pqfA8Am6C+0NzEW7ZDiShQd0koEwKPBV0Z3SZvxbnI1qC2
	nNiWoIW6auU4RjiA9uZgzyI0LPfvv9jxFbEXNC5XaCdNmuy2A93VtNsEP3ATrzgwKg==
X-Gm-Gg: AZFdTZczDjZ6udxL1tzz4Ki9Rr4rCA2WPfiZh6xzQmG5OkowyYfcgxQLe+n9UM4OlRt
	lJqqX0P8wz+Br1GpPJ3MjM7tdr9mGxZnsYxc1fvNVtiYE7l52e/ydnNZQyFEKprkh86JeZ87ni3
	awAHFUB2Do/kVs7qNXAQgIOMOnhLvsyWGH6+AZ2ckH9478d/s7J9CtOW0wmlGDF0T3JUt0P7SnO
	bOJbsP1BDFPnBqZfpmHcL06w+0AlGJ4dHtvVTUOQPt55jU/kEGK4tj0IL1Hf9fCeIPBwp7nsJpx
	PWfWVSTItvFRo058CcyPyAdJ85yjp7pDAv+6Jqj7H2JItZVkDK8KIJVjdx+FX9Adk8hHVTO04Am
	CRUxLrVmVaKjeq5SylohRkGP9h0yA89KVXaJVVGGeR5MfhCEWNY1q3sgqz+RzDfQtgnQ5p+JA/n
	o0SKXaERO4Jizy5cBaV4s9fzT5FR6b+x8iXU2cJuYQvvMYZGwZKc6omVZvs5G4fovxqlPb9sDmb
	5z0WORRQDAUDCj2dZFBEx5M5Ens0Es3f5HeNSs++DLJtautHqXhojW/R56iQ8HDIvq1+aB8WyLD
	KfERlaREbpZczJdB4MT3ng4LviZnej6W/OQc9rSxmtnlPvNUSDiXNjC4UfkvgbLQm2wMzE6QupV
	lBKP6r+6Y+qE+tRR/wg==
X-Received: by 2002:a05:7300:d508:b0:387:3f07:4869 with SMTP id 5a478bee46e88-3873f075a3dmr3435413eec.37.1796292867818;
        Thu, 03 Dec 2026 02:14:27 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:e18c:e957:aa04:7114])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c0c1dsm142897056eec.21.2026.12.03.02.14.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:14:27 -0800 (PST)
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
Subject: [RFC PATCH 3/4] zsmalloc: add deferred threshold compaction
Date: Thu,  3 Dec 2026 19:13:36 +0900
Message-ID: <20261203101411.3609533-4-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261203101411.3609533-1-senozhatsky@chromium.org>
References: <20261203101411.3609533-1-senozhatsky@chromium.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: a9tqxt3jx48d4abk7mxpq4kpxqxhzun1
X-Rspamd-Queue-Id: 1511916000E
X-Rspamd-Server: rspam05
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796292868-141428
X-HE-Meta: U2FsdGVkX18HspH33s04qRdrDVViK4t3uvBZIVQTBZ48etwLDV2TgPACyRz6oJRncaWFc2dIzie9rlE8RQYz16L/l/QNLgwU/7sA+x5fQ9nyr5mmkEp/ET+eJgCj0B442LK+n12z1nZx5H2NWbaDCsRvEWUUGWgpV7jnd4pZ188/Oci3IYnVPnMEeCA0CeHmU9zMIqq5zZ+ZnswchE1nQb8HLUXJL46gZoph4hss8qKBlxe7gn7vg6Qb8XgQ82gb+OqHNPh3EAAV7sSUUB2RchspnmBOtGAP0WxeyT6JnvZXFk9AQUwECneTpP9gqNHV924xUtEEPZsNdttGvodXABdDCbXknr1/KQ+GKfLyCvKUEdENWKlIZiW2XbhpDMlbU94cJjfYBeIi/j0D6GF07A2N0KClqOVC6JO9/R03CzzOq45Q81PAQ7hmESR1ipfVLu+JswKt5pfpqo18nb+hDdB2X7liLiB+Ukgf+yTDQ5wHbV9Wpm2gt8DfLQ1lfoP7CBFIbdDSLPjLHv/ypO2Zbm8OJy+KxBGQIyEY62Q8vOZMtd3x+1f6XWh4GsvG9xxT9aQeMcdW8mTZ+fb+DSKJNgDHNaXURDLJTdp0ZxX7b5t6eP9k3HAgRrqG6nqX+E+TbpmO71bNEdlYjTptwdgEnnmhECeUlHcnTYUHbjDHLjJrYBsi2sI7QfpMYibNCHmg07gAw8M5kUkVCh5jUPSY/P8FEdsm/t6DPSz3pwOFqzOnkoyhEwNtxoVR938lT4V+nniU4uZpAUn2gPzRHVlC3YkxWM8SkhQeSyFS/KzmlLhM41phz1CGt4zo0MrHtxdXUw39gbhtLz/0LtirkhMXc4XC6l8XZrllrq63d/sk75LIBJNZvx38O9gHGp5tESgdoILBNAzqQE2LlgIsE/qsIHBXhirj+axuhmQpv+xQiKvr26L6E0j4e9NKFbJRFCBWFTPO0bYuWG+jYqeI9nC
 CZjrJ2V0
 foe4npgEUdAy1B5hsywmlYnJIFlWp7xmt+McYW3ftpbzFqubgYthiqHFHks8YrUrHWBzgkI4O8SMyzcNGXeWit7lhq0vrjyCjnjLc5dt8EWoXXad17T9V5iF74A0HrqwdwcOom5lJNrdAAVBYJlDSKNCwZHSUCHzCNY1cUFC9m1MRnirwseZohp6EtSGC3VAzAk3iVjEb5asCDydqAKCnfynpLT5mIj3MrdWjgCiEgT9KuQEn9yBoH0LJYwPQNF4WSmsaCOth52ol0D42Uq2IbaErV5ygb+pzTRN7DQLisEFu1qOGtqXNHBjGueTxPmiwJYQGA1CjjYvHiV2IUAfGj7nX0X9gUfTcu1mETeIl81NKVtiJevd3NGblFsL075MzPY/AOHP7h+l4QC/tIBa8W9xJrnNsO2C2VzAuX+ndYGZu5WfegtKJkp08y0g8dHEoWwhYRYmChXqMTvGTWFR3TBGMDKLU1va/w2Je4JOoqEJjeYIKsNWpUNrYNOeFL2WuX9d0GrGw55fwT32Ws3z53oKOkPQwkwh0jrY52uV39be37P1YrXPwuFLWoM+EbU37R72ZDBQUvD4oP6dGq80GUopfHu3xrQPq6vDDQQy+YI7ghsZbaUJuJysbLM3XVcZofhd5oKfbcruEQ/A=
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

Add a per-pool delayed work queued on system_dfl_long_wq with a 10s
delay.  The idea behind a 10s timeout is to space out zs_free() bursts
(which are common) and compaction.  This, basically, replaces shrinker
compaction, that triggers only under memory pressure and potentially
overlaps compaction with heavy swap-out IO, with a proactive compaction
that keeps pool fragmentation below requested margin (even on a system
that is not under memory pressure).

x86_64 QEMU/KVM (LZ4 zram):

Proactive swap (memory.reclaim, 16 x 20 MiB apps, kill half each round,
4 rounds, 12s settle):
                                    shrinker  removed  deferred (5%)
  Post-settle overhead avg (MiB)        72.2     72.2            3.0
  Post-settle overhead avg (%)        48.86%   48.86%          3.79%
  Total pages_compacted                    0        0         17,886

Without global memory pressure the shrinker never runs and 72 MiB of
holes stay allocated, while deferred compaction frees 17,886 pages once
after the 10s delay and keeps overhead at ~3 MiB (3.8%).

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
 mm/zsmalloc.c            | 84 ++++++++++++++++++++++++++++++++++++++++
 2 files changed, 87 insertions(+)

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
index 6e4caf264330..920ac07443ae 100644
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
+#define ZS_COMPACT_DELAY	(10 * HZ)
 
 /*
  * This must be power of 2 and greater than or equal to sizeof(link_free).
@@ -270,6 +272,8 @@ struct zs_pool {
 	struct zs_pool_stats stats;
 
 	struct dentry *stat_dentry;
+	unsigned int compact_threshold;
+	struct delayed_work compact_work;
 #ifdef CONFIG_COMPACTION
 	struct work_struct free_work;
 #endif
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
 
@@ -2123,6 +2134,77 @@ void zs_pool_stats(struct zs_pool *pool, struct zs_pool_stats *stats)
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
@@ -2165,6 +2247,7 @@ struct zs_pool *zs_create_pool(const char *name)
 		return NULL;
 
 	init_deferred_free(pool);
+	init_deferred_compact(pool);
 	rwlock_init(&pool->lock);
 	atomic_set(&pool->compaction_in_progress, 0);
 
@@ -2257,6 +2340,7 @@ void zs_destroy_pool(struct zs_pool *pool)
 {
 	int i;
 
+	cancel_delayed_work_sync(&pool->compact_work);
 	zs_flush_migration(pool);
 	zs_pool_stat_destroy(pool);
 
-- 
2.56.1.987.g2ec0ab4260-goog


