Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 83C11606A337
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 10:14:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=DVO9uQQc
Received: by kanga.kvack.org (Postfix)
	id A15A46B05B1; Thu,  3 Dec 2026 05:14:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9C64B6B05B4; Thu,  3 Dec 2026 05:14:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8668B6B05B5; Thu,  3 Dec 2026 05:14:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 5F08F6B05B1
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 05:14:25 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id C8494120623
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:14:24 +0000 (UTC)
X-FDA: 85502262048.09.0407B70
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	by imf04.hostedemail.com (Postfix) with ESMTP id E108740005
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:14:22 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=DVO9uQQc;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf04.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.182 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796292863;
	b=HlRfliEeE90AE53baIYIkVvSL0bRmhPKW0p2M7WJZ8Dbo8mxbKh0zsAxiMegkYq3jyIrlc
	lZbWeCymWX9lmsb6KhKVN4cJuR2mdI6EHuGU2f55fTPkQ+zjuE38Pr4jU3KeIyc3OJVXd1
	yF5MwcjrcWpdCZIAeRENb0ytW9n9whg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796292863;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WX7EUaw8lQdy/4hN5wxcy+nl0qYdMvOzWcogvmpUpNM=;
	b=kHdnxErKbUZbaueZRyp0qkQA4cd7UMGeNHOeTjhY/gGpD1Nht7k/jVPOf5giElcBW6/TGx
	I0A8H7CMFtQ0weE5K+CN26j/rItXStC6C8xBKA2w2tqlGBdtMJjpQwyy/sdCKvVZpywRM6
	SC6Lb4MudzBNwET0Z9N4hIQGQ8QT4os=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=DVO9uQQc;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf04.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.182 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38699cf08dfso19709142eec.1
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 02:14:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796292862; x=1796897662; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WX7EUaw8lQdy/4hN5wxcy+nl0qYdMvOzWcogvmpUpNM=;
        b=DVO9uQQc060F+VQ7M9qq/6zYXlSaFJHiernkwp+AG1ZPvFe6vXnm4rJjAl8+KRqpYb
         xJEgAwc7pjYu7/l1dWdkVmwUGoVksyeGDHQnYXSh9uvfKbkPXAiPvJWoeYWOhlt/eeWT
         gwE6HaM+Y+X92iZgfmUEVATyzCOPW8XAyqMI0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796292862; x=1796897662;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WX7EUaw8lQdy/4hN5wxcy+nl0qYdMvOzWcogvmpUpNM=;
        b=eZzF0RgHhehyBzQKjLljdZ4w+bmkCfr5IdBkxKtTN5RajZaGccWgcTe6CFu46E1SUD
         GPH99IRIsfin8BYkD50XyVLp/gqLGSexrjbcyIOM0ThlvXBoEyMpiEC/KbOcZnJcqhGH
         UWyiMB0aNxkvdeRouI8Bxvs+kYrm3Tb+sVfeuXeogJ/blI36Iuq1Hm+jeVYTNs+lzI7+
         xCg59g+PAN8ELTRji1GImLgmIXrIORpepmCp9SS9dA703J5yLSlBMhs8h/CPWf9/aK0n
         WO148DV/8q2o+5YV8EUGOUquAkNEQvTMLEK2Olx8YOX48arzFEeIuPjM/LUud+wHlpG3
         jmIg==
X-Forwarded-Encrypted: i=1; AL+hErEjYEKwPVk8y10WLHuQmH2CIuZqYGeIT6HL13U0SOv4s8vXs/n8y7DWwCb8O+jC8/fmBBFWyHqf+Q==@kvack.org
X-Gm-Message-State: APuU4Z8U2G5jOoEd5teb4PuhvWrVPmo47K6uZhhg3NwHC3w3BvxdH/pG
	EMtkzxC2dpdpZU0kw5/FJ5NvWe7Br9qxFTMUWqOoeeDTiMXf0lNSEu2vL9WoIHTs6Q==
X-Gm-Gg: AZFdTZfaDYT2rqsNS0yvIbK0wmK3Ap2qHCo4IS/H4O6kn17p6pPRqEYhNvXSnE8dVim
	R5KUHFmbA7Ls7wxgH1RrXkGQSGRq2ZZDb2fiSdW+NLRW0RQ/u3jtm7cy+ae2kug4V84hWxq6lSG
	AaLUMdsrJocc4MSAdO3On6QNqjpBNXYd91y7877iBkN+1uk9k/u9mbKNrQqf28+TqNEohm6KFFm
	itq1Ob2EdtLJaaabNntzblKvtrOReZqZ87XmpN62KicZHEaikJuPnDavRl+QWi+Fa0V7riC8Zbr
	HzO7eBp8VY7wid1hmcyRTXoAY8w2E6fQx3QjINiZDr9RKO/plx0mY3bdzYyNFW5mXgiqzaDjktK
	TGLeLaGYhQW0sU34ngpeFAo+Ka6PHztzbYKSrbldrTa1Qm7Z6Ypl+9qJ3/mD8GQH3NPxp+p41P/
	EdDxcaYXurR7WDjx+4Cz9G2QpRC9U9NBCEBQ8AAknwjeleK6simoD91pscdsI83nYLf4anQ1iYl
	4zYUIlhb3B5uaEP1isucxy3xWM8fLb1IVg6hA8obyj+Vk9o/3W1iHKJaZN/YcbbPHzVCxs1bl7e
	38akQGlFpvXGn/vrTjZL437ucFm3T6G5Mav5ySo4FF8PhbJnzhWGGpROsB6VKlb2zfKUxUxZ1MX
	2p0S4DBTrK4xWrGv2NQ==
X-Received: by 2002:a05:7300:d509:b0:385:ac93:91f4 with SMTP id 5a478bee46e88-385ac939fc3mr54662806eec.26.1796292861685;
        Thu, 03 Dec 2026 02:14:21 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:e18c:e957:aa04:7114])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c0c1dsm142897056eec.21.2026.12.03.02.14.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:14:21 -0800 (PST)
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
	Chris Wiseman <chriswiseman@google.com>,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: [RFC PATCH 1/4] mm/zsmalloc: remove shrinker
Date: Thu,  3 Dec 2026 19:13:34 +0900
Message-ID: <20261203101411.3609533-2-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261203101411.3609533-1-senozhatsky@chromium.org>
References: <20261203101411.3609533-1-senozhatsky@chromium.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 7f7cr78y16r6capu1hgdjw9ecfdj5eu3
X-Rspamd-Queue-Id: E108740005
X-Rspamd-Server: rspam05
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796292862-540424
X-HE-Meta: U2FsdGVkX1/hJYa3Jy+2W936OnkcvMtOM/cr9BNOaryYs5jScuzBiKxZKLvbRO2QxG8zft9LtkMlfAWipDE0b0b+z0GohnLqO4QcD9eQDL8b4zaSTyCfDpFrD9zwKRcEXonre36qGhIxoBvSfWi2qT4YNQA5XEdX9SIhugucYgb91NlbcfPIptJT1uJ6E14V0ydasX+oH94wPDO16vFxoxPPkVK7Nz7DWc510zFezVpkgMRvlhG5RVewmTeVmQvpwyZzFcTeGte69jt4DkDpspy28vk3qQz9Oh+OZJ5n0M66YFRbZjGrVeeSuJD11ivUnY0hukeozswHZUU8j9vLNG2yJwC4nupkGH3jNaGUzmHmI5UC+Sy2wMdpT7uwFE8HgRPDGydbpWWCFxET+VzFqfj4tJA9DsGEFKR4b5Ni3Wt68+0AQCPo8Yb4oYFtsHCvpsrfxTQ0wq3+1j+cC4m2eRs6PTHNHS0WZcOf56ZhwkfGSabOZXmzvnKu8NsNfnc2kYQe49T+/LOFD9Gcj9Vdnv50HmwXMEZ6qu5GQMyhpWcX3tHEccwZIvIK+5cGH2XlvVSfoNf7UA8u8LhIiYF2xj5ieuuzjrLwtYzh1Qof+PJcAbTD5RkABzQ7gLvDWnv0t7ge7G4fUsxEnrokJxY3kYlCbu/yQlE5Jyr5A+51yHgZkMqRAJLgpfuLJu6BaAtZxA1pPqzqVwNl0wFqmzwyzuL6X26XNo6GcMmNB7/0tS5PLmHbV2yFBhQ7+EdfTPANpJwVgLzqGoGhQGIPkQTPvoqJzwumJDgpWKnicgZ7K3gx+Azb/+JC5HKS/kXHXrUv6VCMd7kWzBGSxh+QMkhkbDrDLBoz8UnoHUIr9IPKiV8WUyQFtx0uYcDmyXX8eKfF+NRzZsvDipujY7GDR4S9numdMYtEYb2ibMcdl8BVpdmLY0xE7hl3+2vjHy6m0n5Y8n20b4Dy/68U8wDvOqh
 ZSkUayQ/
 5WaVfP9VJPShPg1w6/pazvUP+9QAz8kyTlbH4aA26OXuGlxVJdytZ2u0E7xmWeh5AlRyccB6vKTjwmouw5hmuq0HSP6DyhHtQEfBtTOm8d6cMKA1EpmlAA/KNCxyhR5QKjxj16/Tab7MfHxnAtU7IBk9qepe0Dvf6vglmTlRgvZpZNOjfsniN1g2LuQi8MNz9nF2szd76NvenjtZXzI4mp8ua8zgYnSWGmup+SteFJnzUMEWGetCg2eIm/MTZylkLRZycnsoEbhoO3sgEePj7JUvIpYjU6+2qmaCACohy6az2pcCurk51t6eHQSTGOeWGi7zaZFs0o3jscCIHKSu9GHzbmLtQLhrs1dgbcIJiwu+uEoXengqSmOMGqj1ZX6MQexI8mmYOQ8D6fssaTAphzlWrvpCIalWK3DImjhaL8QmZ0e369fCwogi9cho3iEgdX8tIN57e1hE9GdkBj8zFblY6dk/+H0xBGBPIa5mb7IZb8Wffl3HEcLbqpUxooaJQCqBEBZppruvlqwXXFzG47RzK/EB9cNj5Rjjltcly7oIWocpSL815D4rpNmLPITFeb5mq8l2XZRNCkDSfkS5BorftfP9gFp9dsLls3kFRDI851dh3TLy7qcY0C/JQsK+bPlaqViQnL3xq5k0gCyP1skWckdVBPQ83CLMZGdV3OdLVQd0zMW8WAR13Zw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chris Wiseman <chriswiseman@google.com>

zsmalloc registers a shrinker to run automatic pool compaction under
memory pressure.  Because zs_shrinker_scan() calls zs_compact(), it
ignores sc->nr_to_scan and compacts every size class, taking
write_lock(&pool->lock) and per-class locks (dropping them only when a
destination zspage fills or pool->lock is contended).  During active
memory pressure, swap-out allocates concurrently from the same size
classes, so physical pages freed by mid-swap compaction are immediately
reallocated.  Incoming swap-out refills free slots on its own, while
shrinker compaction contends with page faults and swap-out.

In the RFC discussion, Xueyuan Chen reported compaction stalls up to
269.68 ms (p95 38.86 ms) on a 12 GB Android device.  Testing on ARM64
QEMU shows that removing the shrinker eliminates mid-swap compaction
churn without increasing active pool memory usage for either zram or
zswap, and cuts zswap page-fault latency under active swap-out:

ARM64 QEMU (Linux 7.3.0+, zram0, 16 boots per config, ~240 MB swap-out):

                                       Before      After
  Pages compacted mid-swap              2,218          0
  zram mem_used_total (mid-swap)     121.0 MB   120.9 MB
  zram mem_used_total (post-compact) 111.2 MB   110.9 MB

ARM64 QEMU (Linux 7.3.0+, 4 vCPUs, zswap lz4):

                                       Before      After
  Active swap-out pool size           95.9 MB    95.1 MB
  Active swap-out p50 fault          3,262 us   2,414 us (-26%)
  After swap-out stops (holes held)   44.2 MB    65.1 MB (+20.9 MB)

For zram, userspace can still trigger compaction explicitly via
/sys/block/zram<id>/compact (zs_compact()), and mm_stat's
pages_compacted now reflects manual compaction only.  For zswap, the
shrinker only reduced pool size after new swap-outs stopped; as
discussed on the RFC thread, reclaim-time compaction hurts active fault
latency without reducing active pool size, and any proactive compaction
interface for zswap can be evaluated separately.

Remove the zsmalloc shrinker callbacks, registration, and header
include.  Because zs_register_shrinker() was the only remaining reader
of pool->name (zs_pool_stat_create() passes the name parameter directly
to debugfs), also remove pool->name and its kstrdup()/kfree()
allocation.

On arm64 defconfig (4K pages, Clang), this shrinks struct zs_pool from
2128 bytes (34 cachelines) to 2112 bytes (33 cachelines) via pahole and
reduces mm/zsmalloc.o object size (scripts/bloat-o-meter):

  arm64 defconfig (Clang):   30684 -> 30127 bytes (-557 bytes, -1.82%)
  x86_64 minimal (GCC):      12584 -> 12169 bytes (-415 bytes, -3.30%)

Link: https://lore.kernel.org/cover.1786003779.git.xueyuan.chen@vivo.com
Suggested-by: Sergey Senozhatsky <senozhatsky@chromium.org>
Suggested-by: Yosry Ahmed <yosry@kernel.org>
Signed-off-by: Chris Wiseman <chriswiseman@google.com>
Reviewed-by: Xueyuan Chen <xueyuan.chen21@gmail.com>
Acked-by: Yosry Ahmed <yosry@kernel.org>
Reviewed-by: Nhat Pham <nphamcs@gmail.com>
Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
---
 mm/zsmalloc.c | 76 ---------------------------------------------------
 1 file changed, 76 deletions(-)

diff --git a/mm/zsmalloc.c b/mm/zsmalloc.c
index a1b6161fd237..e4a359fcfaa8 100644
--- a/mm/zsmalloc.c
+++ b/mm/zsmalloc.c
@@ -32,7 +32,6 @@
 #include <linux/scatterlist.h>
 #include <linux/spinlock.h>
 #include <linux/sprintf.h>
-#include <linux/shrinker.h>
 #include <linux/types.h>
 #include <linux/debugfs.h>
 #include <linux/zsmalloc.h>
@@ -264,17 +263,12 @@ struct link_free {
 static struct kmem_cache *zspage_cachep;
 
 struct zs_pool {
-	const char *name;
-
 	struct size_class *size_class[ZS_SIZE_CLASSES];
 
 	atomic_long_t pages_allocated;
 
 	struct zs_pool_stats stats;
 
-	/* Compact classes */
-	struct shrinker *shrinker;
-
 	struct dentry *stat_dentry;
 #ifdef CONFIG_COMPACTION
 	struct work_struct free_work;
@@ -2109,62 +2103,6 @@ void zs_pool_stats(struct zs_pool *pool, struct zs_pool_stats *stats)
 }
 EXPORT_SYMBOL_GPL(zs_pool_stats);
 
-static unsigned long zs_shrinker_scan(struct shrinker *shrinker,
-		struct shrink_control *sc)
-{
-	unsigned long pages_freed;
-	struct zs_pool *pool = shrinker->private_data;
-
-	/*
-	 * Compact classes and calculate compaction delta.
-	 * Can run concurrently with a manually triggered
-	 * (by user) compaction.
-	 */
-	pages_freed = zs_compact(pool);
-
-	return pages_freed ? pages_freed : SHRINK_STOP;
-}
-
-static unsigned long zs_shrinker_count(struct shrinker *shrinker,
-		struct shrink_control *sc)
-{
-	int i;
-	struct size_class *class;
-	unsigned long pages_to_free = 0;
-	struct zs_pool *pool = shrinker->private_data;
-
-	for (i = ZS_SIZE_CLASSES - 1; i >= 0; i--) {
-		class = pool->size_class[i];
-		if (class->index != i)
-			continue;
-
-		pages_to_free += zs_can_compact(class);
-	}
-
-	return pages_to_free;
-}
-
-static void zs_unregister_shrinker(struct zs_pool *pool)
-{
-	shrinker_free(pool->shrinker);
-}
-
-static int zs_register_shrinker(struct zs_pool *pool)
-{
-	pool->shrinker = shrinker_alloc(0, "mm-zspool:%s", pool->name);
-	if (!pool->shrinker)
-		return -ENOMEM;
-
-	pool->shrinker->scan_objects = zs_shrinker_scan;
-	pool->shrinker->count_objects = zs_shrinker_count;
-	pool->shrinker->batch = 0;
-	pool->shrinker->private_data = pool;
-
-	shrinker_register(pool->shrinker);
-
-	return 0;
-}
-
 static int calculate_zspage_chain_size(int class_size)
 {
 	int i, min_waste = INT_MAX;
@@ -2210,10 +2148,6 @@ struct zs_pool *zs_create_pool(const char *name)
 	rwlock_init(&pool->lock);
 	atomic_set(&pool->compaction_in_progress, 0);
 
-	pool->name = kstrdup(name, GFP_KERNEL);
-	if (!pool->name)
-		goto err;
-
 	/*
 	 * Iterate reversely, because, size of size_class that we want to use
 	 * for merging should be larger or equal to current size.
@@ -2291,14 +2225,6 @@ struct zs_pool *zs_create_pool(const char *name)
 	/* debug only, don't abort if it fails */
 	zs_pool_stat_create(pool, name);
 
-	/*
-	 * Not critical since shrinker is only used to trigger internal
-	 * defragmentation of the pool which is pretty optional thing.  If
-	 * registration fails we still can use the pool normally and user can
-	 * trigger compaction manually. Thus, ignore return code.
-	 */
-	zs_register_shrinker(pool);
-
 	return pool;
 
 err:
@@ -2311,7 +2237,6 @@ void zs_destroy_pool(struct zs_pool *pool)
 {
 	int i;
 
-	zs_unregister_shrinker(pool);
 	zs_flush_migration(pool);
 	zs_pool_stat_destroy(pool);
 
@@ -2335,7 +2260,6 @@ void zs_destroy_pool(struct zs_pool *pool)
 		kfree(class);
 	}
 
-	kfree(pool->name);
 	kfree(pool);
 }
 EXPORT_SYMBOL_GPL(zs_destroy_pool);
-- 
2.56.1.987.g2ec0ab4260-goog


