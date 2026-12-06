Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A14A4606A339
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 08:49:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=CTbuXmtI
Received: by kanga.kvack.org (Postfix)
	id ADDF96B05B2; Sun,  6 Dec 2026 03:49:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A667A6B05B4; Sun,  6 Dec 2026 03:49:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 92E6A6B05B3; Sun,  6 Dec 2026 03:49:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6D49F6B05B1
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 03:49:20 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 04407140291
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 08:49:20 +0000 (UTC)
X-FDA: 85512934080.03.4772973
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	by imf09.hostedemail.com (Postfix) with ESMTP id 35C70140003
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 08:49:18 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=CTbuXmtI;
	spf=pass (imf09.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.172 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796546958;
	b=GVxYGRvCvgq8DV7TefNhSZZ3AGcj3ZGAEoJvOKuRhknizbhy9YG7LYp2sVj8x31W92HurZ
	hOPsPzGCjd/nNKXzHazXH7MAmzaeidUMB18FxYmv2lIXzAe8+pvTGRrdr7m+z6mK7jKdBm
	QxHrW7quBjP45WLqIik/HF14xQos588=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796546958;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WX7EUaw8lQdy/4hN5wxcy+nl0qYdMvOzWcogvmpUpNM=;
	b=gGqZfqo23ybUMXfacKZUVex8URFRnATGPmKCXJylvua2J5LEj7LIFpfOFL0h5IwuWFzHuc
	8l0AzVHRzLbYqVpbXMfc7NxBveq8nAdJuAxHwMwimboHl0pWa6xN2qOU2RAd8DxAF6HfcJ
	9UahUzAjuPbcknjY5U+Dy9ExJoghpCA=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=CTbuXmtI;
	spf=pass (imf09.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.172 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386c71feeeaso3017937eec.0
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 00:49:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796546957; x=1797151757; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WX7EUaw8lQdy/4hN5wxcy+nl0qYdMvOzWcogvmpUpNM=;
        b=CTbuXmtIr3epPH7RNKXotyca9BHoy+cUXT7hg84Q5a1El8/QiuE1lXIK2a+edl/EfR
         76EBXeNlGGwkGHtSui1dcawH9XdsNRHauq+hc3ZC8uMOa0IofFfStNLAIooyTuEMsmu7
         qyrNSJ7BEv6LJ7v81myRHQVHUTpsCghgJ1rAc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796546957; x=1797151757;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WX7EUaw8lQdy/4hN5wxcy+nl0qYdMvOzWcogvmpUpNM=;
        b=2cQ1u+gd5Cc5CTLPNTHnJkM2MoeXIvXam9IOUX7lnw2YznL5OtJHLi8oCamFJVfxsP
         tJoTMSI/kTNkJpDUJmNSG12UXr+J+fj0nK4YpRdCRqvF7wmZf6UjPU0sBqaQ5BoZtm+v
         GDc/7CTw/oh6lOnHtlA9rmm/EQ8B0qohRGLy9PuDqY/p/k4msMzgEUB8mIcAtAN1fLXX
         EBAyNCy4m8bSkcqxtMhp1bqiGoGf+pAa8y6D3twefq/ZG4+MW/aprGVqPxacR2UCFO8B
         iWL2UIa0CQihCEYnKMfjV3QnMoXjAIT2haMc4F0yR+/v37152c6ptaUvapgXnGuz4qeB
         h+zQ==
X-Forwarded-Encrypted: i=1; AL+hErE31pFGnCXPjwVDKZDRMmY7r99lkXfQ61HIyyN9CQsHCcxRS5P1gMFjgpPkltiw8Zm6Ta7yI0PDyg==@kvack.org
X-Gm-Message-State: AB4q+uEeL8mZmsFNbBEQWIvjaoV8kM3CoyShVzQ6knsI+sZU3bljVheB
	lIoWKfUpMW315ig6i42LU7gVntJle93AfEUrSTMsRjt99fcTsaL+DhhY6WSDq6ow0g==
X-Gm-Gg: AZFdTZdgTiGbvzAJT+UtbpPWisiu466gzA5b1QbY+Hta5awbVJWJ1MT2sPM9FGeD6sd
	MSd9vXSaUtzq/CNtixaoejx3HSM7HSfuvI1B2vpIU/rmR1SD4xqiZ7KTz5YMUEdRrC0W6lGAuVv
	88du/Ov7G2P5k1mYg+DpTbMc4lh+xsd2Jm94rEoyagvn9sZZ+KOe3xhebLeX2dtR3m1qbIv4FuG
	1RkOBVCz5woO8iNM7V/I20B2SWMCz20l1/cEGAZVvqOHk+UpFIeT7Q2BiOh0Xm4VPBT3uCbUbDR
	oFhUMgYIcF6Nv4IqgngGNzj1aav+U+9VeJzYoDv2gtZEYj9Hf4iUupOoAWrjKrxV312KUyyCj4Q
	H15bdrfWeAUkqF7OHOQ4Ke5hsovYJIQh5hitcoAJN22dSCQ7TwtwLvNXxL+x1wKMRGXsYMM3bAV
	WjeYuBuUQThfZw3gVSIW9eltoJPKel0CaAIrlZJIJNzZshEw1g1kJVxmjWrQ4ZAU0XDLufhK7ap
	m4VcKiBqUb+B3uig/SqvOdLmk0DGtSmbyc467pbrBGHn9+lcONDPWaPsemhYHKhuiyAiANSjCa+
	QkHWRubbBViwwiNHW2KWLC2kPdQZ4hqWqco8liEyvXCjJxu5wpjVzneSZGibLpuCcaU72uFdXcs
	xqcNc9ymS/PbyFnXz+CI=
X-Received: by 2002:a05:693c:8857:b0:386:aaac:7017 with SMTP id 5a478bee46e88-387521d5939mr7289780eec.26.1796546956507;
        Sun, 06 Dec 2026 00:49:16 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:b038:d139:bc86:b03e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm28289274eec.12.2026.12.06.00.49.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 00:49:16 -0800 (PST)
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
Subject: [RFC PATCH v2 1/5] mm/zsmalloc: remove shrinker
Date: Sun,  6 Dec 2026 17:48:50 +0900
Message-ID: <20261206084905.2849666-2-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261206084905.2849666-1-senozhatsky@chromium.org>
References: <20261206084905.2849666-1-senozhatsky@chromium.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 35C70140003
X-Rspam-User:
X-Stat-Signature: x78h8shp5fxp9m4yx9s7hkgzbubenjqm
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796546958-331849
X-HE-Meta: U2FsdGVkX18vfVb2Ul4I58jvym/DRypvj5XofhS/KHZf2SrxqUquQ/vz5wIQk/c3WwF97+JHH2AFrfreiwrwuLsciiflVteSeenE9d1v8t/QsAiDuqwQQFeQtjwVYqwIRRUYJTzfH5ogEL3OTAiv6XrrivImUmX6OtnKzqhXALZqeq6Ao81wovMNpcO8CtA2S0OhxeGUq7D9AKHN1B62ZgL1xwWsEC5gqTPoI133izd5Y0S6Lin2WC4+m2y7cun1rbdXjNqLX8K5CqfCZfQYF3BWDmP6QwobOtHYTV1R0lv6c2Frn23P1orp/gghQKtUCdq7Ab1TkpugfdLz6ncF/B3t/4yPe1S74nTHFdY0KoPULlGH6PIuE5SUTKm1Nw2n0VJzloQlYDJowkzN26THhealYmiqzjcHeK7VaWNjG05jX+CefgN3wBtbxHLhR0pwGBDJEe30Y22nE2I1bQq8qhPt8WozeP01V5pPJPEagsKIVbdDn+iSMITLhvEVwYVqF54O1NoG98Q0UjPL91FG9WlNsWieRGN6NO05F5IcdSCzd/v19c2ISMTKIXJkUemb3PFGG03Sz+dJEwgxHSbr5OpoHyE9PIKnYRDIxsW3zROjBpjS9QvdIR5WPiSCBCaF/VTJ0qnYd0qaO0IFAHSdWTs5F7Sm0YVrXl2ZMlCyJvjy8a7GXtSG9UXEMF/0X6bHsH9/oOo1ZLlK/KcoTMp21jW4CZnR6oE/+7UhULWuUCLTfbXM/EWj+2sOh+4gAWoeHJeucovjqXJ5VGpFw68jRstBZz5vckw3kT68mzbZaRVModCGSOcCr/p3mGzON6PDEsBmuHK/OBGu9RnQ6tDeZaIRT63+03wfTHrWtyK8x3T+qMYmkGf4R84DuYI/Gg1TNuOWeNL6pIttHmeJeObcS4XUX9xoTx0zmXfAxFM756x3X6kDxIU9TX178xyZOF7//p9QGxCX3LHOkVRQLDb
 DwwrPJIU
 1xOtc1seM4KJt86uV0MheDdxVjmho34RSfylLl7KYT9LzLXt2lRoeSYVch64iwt2yFjSND0ACtkzeYkuV9qzJw8/GrW0uBMLWnQiLPtWvGjLgk3KT4Az2yf7yFBDGf93mC29MrDAfsQ1L9XHX+78tZYwFEKFjVsWwW5a2N6LMJvJ50sdkbcj1ybNs6g0hWz/TUD3kHEy9tq0NXrh3VNV4zDMLdd2d0yJVcLADlMA4P0de/tjcuhDZiMvuNoyK6ekHs2HIo2jQEF5wu9O4HOqtyFfXbmawylzZ4N0IfAqp98KeEJENeEtj0EUoADOEdzVhQKSoRQxs526laaCw5fIYu+K6OZQGqTTZOoND1SmBDWGrOu5qOGLB3ZjsmvmHTXdWNnGfwS7QKvjllDbwi4XzVz2FrpkWZzzuYkXWDV5Wx3HvjF0lKREmolZvy5XK3SyDYWcGfDdrNMyzKhzC076O81nTSPcGq2zvDi5zC8i4wnj/vWHO0FuM76ZVs//OpA9JySty66/fpRmjkCeq3xt4x62h3MQ5Nir16sxCzEJehz2Gx71sFoo8VkyIHKLnXmtMYPCdwqu9ClB265odDF/iYIyve5oZpel53WT4BD1gvS4miuABjH/7gjvkh3usH1S+TgUJkgpgZJFYqJ2YJ6j1FBR4OhI53WIIrqS+Ur4JGm4Q/28Aoq7h4qfyHp/u1NQmQwuZ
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


