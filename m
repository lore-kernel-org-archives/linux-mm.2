Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9EFE5606A687
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 06:46:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=lLMoWEjh
Received: by kanga.kvack.org (Postfix)
	id 98A086B05B2; Wed,  9 Dec 2026 01:46:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9616C6B05BE; Wed,  9 Dec 2026 01:46:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8296D6B05BF; Wed,  9 Dec 2026 01:46:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5ED886B05B2
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:46:18 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id DFFB114030D
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 06:46:17 +0000 (UTC)
X-FDA: 85523510394.12.BAA39D9
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	by imf03.hostedemail.com (Postfix) with ESMTP id 0922520003
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 06:46:15 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=lLMoWEjh;
	spf=pass (imf03.hostedemail.com: domain of senozhatsky@chromium.org designates 209.85.214.177 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796798776;
	b=6aMuT3CIfYHmd0dbsFWK1//qqZS47Wyum0c7lyng5SJiwIvKrnYHyGU7oMeT4lLw+WeP7I
	gXcBcpHo4Rp8y8bLER9KKFOWTvqBZKAlyxaqS1UXByMapFTggrqDbCG0eO7DelIKQFK7P5
	rMddHRKmBd+i9OSRl9jyYvVv8lqAVDk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796798776;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WX7EUaw8lQdy/4hN5wxcy+nl0qYdMvOzWcogvmpUpNM=;
	b=8S//a0A81VbZDKqZbt298T5rjEKtNmtTiuAgXkDqwchs8PBbWJip7vIrlyUFrBB0Oc1blC
	RB9u2w4U7lnxJbl2O8XcRjYCJgjBMlOURXrMDe1Zfm6dC7buWUppOb3sAcxTQp6vYFR7QE
	jxjJrImaLUHnY5ABT7TteS9b1s1bjDo=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=lLMoWEjh;
	spf=pass (imf03.hostedemail.com: domain of senozhatsky@chromium.org designates 209.85.214.177 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f04fab527eso5911025ad.0
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 22:46:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796798775; x=1797403575; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WX7EUaw8lQdy/4hN5wxcy+nl0qYdMvOzWcogvmpUpNM=;
        b=lLMoWEjhc5MZCv5o/h/kbvCYldAg+j/dnMvcYW0Ek7ndj5hJx2q8yWVEFrlN3inT0y
         oXy7FRlEKD5bjVyiD0LWbTmbp0UT6IeXxMgHwpLb+OysJEY3S63EKXOYTmYrk3UH3ZLK
         /qPTlsoeziPo60BK6nhV2nNpY0zWHMSbJwSC4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796798775; x=1797403575;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WX7EUaw8lQdy/4hN5wxcy+nl0qYdMvOzWcogvmpUpNM=;
        b=X8vr9/OHbvtvs7VmeYQaDSotyRj0m69Fr3m3U+E1PZTtq+R0TQCBIZNGZXdwsCLN9s
         2GqAzsPp1gNy9CmZx0rkmklRRredHZeMfbNXq3GAZv9I0ptJ3ZvwAboCL8yMlMqAUk6w
         p5HfQwWXNBunAJdIy2Jow//sjZAB1AAse7FQP1G32SRUYGmnPJUvcnlCLsO2DOmSV5ze
         Mx2D7IMPRi7nLgErfsBKYUZR8e2KbvAqoZdTPB8rARuMymZjfNAkGXIqqbPOYC/jmFQT
         noFS0At80e6Xh9BBT+g7P5rIhzDjhPc7l/C1CqI2nPzqtourJ6ZhP/PhRPOSnBlzLqm4
         LPNw==
X-Forwarded-Encrypted: i=1; AL+hErHdwB+JH8DApiNAjwwWZ9awzvGEO05bYvM/ye0hLEm+ielJhG8gdnQboFlEOp9mwRxaHgy/yeE3Rg==@kvack.org
X-Gm-Message-State: APuU4Z9epAb9pkNM8IVIx1UEGrC7V2mZprxSaOStfcATAp4NYQJWTY3r
	igjJHMhcgEbMS+SQrlRhk+mRuD4kZV7Pc9HYQErqREDavCgS16ai1Xz4+7lOqCpvOA==
X-Gm-Gg: AZFdTZfdKxX7wZI2gSwkXJj730l2qR5w+cx8FxkPKseJMxpWlx9G2bVw1VTSFNvvvwG
	UdNVSQO70PAuHyjGv+KbvjKnUnqU1RAc83WJ8jok9W1XgSzeqMaZEHUpF4QQCSeOl/h2Pya+rba
	vYVr/HBHVEWaTQ82sWd5pOg91Dg4p8JLTXKFsTh0apqOUwPcvKyAjOZ99DCKJkYYe8VMfumbmua
	a0DHbbixR7oYOAZwsXadfZD0WkmJqYgfiD9l2bP8PJgClVheki0LUqNkDIUp4QtWhqFKW8TBAGy
	4FJHHhV927SxX7gkjTqLwzax4DOHRjGmCTDB68J7jra3A5ljq7lvXYkBTYr4IEXQJHLU7BfmxC9
	8Zqq3w+CS5ANJdEneFjnZJupuBbZMEQHcBNvFN/q3p8FpyFVHjbmMsq7tQuP1Uf1wopcNJ3Gv1n
	mt8TfnBZmEFD1MvTQX+NG472O5iMo1dirDszwioQlYfJEcjN71epjIRU5lNPTkqwtFSBPATQ1sd
	vR+lBr2/hxWl1xkp4WFVL/uWPnlM/owSF+jFzYLmcCRhmlUNFzZOqXfmGcH95e8u4m2SbVv8ycM
	Od8q0TRBeVQrL5hGuiIY80dOJMupiNVM64M0mETavfNZeW/DKpLsY1B4TqaIQU/700XJHGJUCO+
	a320f4NGZdlB6slHy
X-Received: by 2002:a17:903:4690:b0:2f0:3123:8995 with SMTP id d9443c01a7336-2f42c418ae3mr19466825ad.22.1796798774840;
        Tue, 08 Dec 2026 22:46:14 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:12cc:5172:e86:7603])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c5cc0sm9035575ad.38.2026.12.08.22.46.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 22:46:14 -0800 (PST)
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
	Chris Wiseman <chriswiseman@google.com>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: [RFC PATCH v4 1/5] mm/zsmalloc: remove shrinker
Date: Wed,  9 Dec 2026 15:45:38 +0900
Message-ID: <20261209064551.1637354-2-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261209064551.1637354-1-senozhatsky@chromium.org>
References: <20261209064551.1637354-1-senozhatsky@chromium.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 0922520003
X-Stat-Signature: r4cnnqapjdu4b67imng7ptcc1xqcjrjr
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796798775-496010
X-HE-Meta: U2FsdGVkX18MLs47gqxQCyGtwJMM/itVtDe88yHMiS4nwIWXUzfM2KwiBEU/sh4qzE6l7H7paShYLjWj8Zswy7YGdlUcKmEjmyrhKmlK2+7ajXqKk2ZCdSEsmv/Zc6uE75v8W6J1oMHZo1s6TQQpTOn5TiTEMGQk5zz/0j3xPGb6PX1QZYogSWmXc9eCmiuskLXNJwk2xBYh+IwmEiriDcoACuOXMOJgmLfZEBIH1Pp7GyQuGkWHeUmn0LNaAhZNp6tiBq6wRvc/iOhFiQAq8ZnkS2++Qpm/iOvT5ldRkgpNpF/oBB+GXSiH9a6oxlFwl1JiDVtF959o07Uj1TB/khSlooZI6Y4MTnbpGxJHSpxb70QnSG4KS7+Bm7ye7SBKPPMhBUXPR8TsUOROxubuC3y0LpSZGAYtp44/FtTeYTFaBUa/r/eN2tllcLBVUm9Xgu6cY84WWTgGSPVDP48uZAGlekDgxRY/9sWC3mYs0MOGB9QvWV5doBPQPJzuq1Wl9Id0nnGhmug/gjwUxYqTNE7mOER0sL1OAJ1mDPdPAWM3HYZmdanlj5MICTPoZs9pXT6w2RW7uf9Uq2Hcnh3b5/y6aovyp4RW3fRFqNOYrb/cBZ4J11M4CORi6ZHYOiN35uG+4oAiWYdXwCUWloXoxsINR1UeclBSvkx+kN4X+WLqgpGRMickpmC/ehc7NZYqOZCs+oQEC5TQKl4CyJnsNPlzOwWjaVEmoQqDzsRvIVij1o/2FigazMFnUqzyaK2yCSvZIDMn4hr3YDZQFlhCWUtQOTknyzM4PxYXhhEWSSZe3ojgjKHz3sIOoK9R14FeF9JDVo9Lxt01QgUcUOTgw5NIRh7JRQ322/pne9N/k1moMqUj/SXHXv24VZPHDWSj+Kan6uzKNFbeL4+F/z6X3ZfFV0scpUK2O39CYXF95TQLYsDRK8GLkBScwxQgstRcmjncZUWThidVQuTh1yw
 1SR6GgFB
 j/NGnaqLiboJ6gvHm9EDTHjAcSmarcqkKWX7NeEmNVa9qooT9x2h0GOznPs323pyaxPMeTT9xBla0vw3FTaGuidEb9a5Ds7QFh4CPXOPL0xIR19GWQQ65gelIqxBGos2pnis18qkw4XrMpry7kIr/fHGupRz/DmUdOFtRdhkxG2r0p6m9zCziyMbnhTUprEE1ReVQayXqPqpp+g6YcZ1XEqTx0FKmn25wMB2AqijsrnI4NtUSnJ1fUxBYP2cCG/k4lnE2+jlz6/arZixY5LUnMkxXU5hm3A9Ln7CwA7S89vgyjIoSqbmfUL7KMVu9auplE8VVU1V79gngiU4571PdetmPHwks30plj2KkBlGA4qNEr6x7MYJMPJb5gzykBy3brdI/4gW95samRMFoff+ZXO74N7TpFuGDwqa3C8OOX1a3sH+hUIjon/M92XKzbJYsAIm3/rxkFPqS5WTqj6aqdB8jF21t+uqqcgHv4uWJ02akCzd08oa9P8jAeJY1xalBXnytXIN+EVEOLdeVH7D8yOnmemZUdv8uoxjv4BZnIZmYLkjn8r6vULvmkOB9UCIuQIVaKD8mfneQq+DA08EXK9JN773kREtrWSUHgRTiVnaZrJQ5b+Lv/Yb9aJoDUhj3D5jj7umufd56p7W3XUEUUm0bPIVIedlHvGj8Li/6Fs0xPVs2EKU9uLV9mfNBYe5im5rc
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


