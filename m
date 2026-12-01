Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C32E9606A685
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 15:02:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mBzXqy1F
Received: by kanga.kvack.org (Postfix)
	id E9A496B05E2; Tue,  1 Dec 2026 10:02:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E72066B05E3; Tue,  1 Dec 2026 10:02:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D60BE6B05E4; Tue,  1 Dec 2026 10:02:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B17A36B05E2
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 10:02:37 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 4FBD080EF1
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:02:37 +0000 (UTC)
X-FDA: 85495730754.09.4387F58
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by imf13.hostedemail.com (Postfix) with ESMTP id 068BC20031
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:02:34 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=mBzXqy1F;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf13.hostedemail.com: domain of 3iOEOawwKCOUJOYPZdPZLTHUNVVNSL.JVTSPUbe-TTRcHJR.VYN@flex--chriswiseman.bounces.google.com designates 74.125.82.198 as permitted sender) smtp.mailfrom=3iOEOawwKCOUJOYPZdPZLTHUNVVNSL.JVTSPUbe-TTRcHJR.VYN@flex--chriswiseman.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796137355;
	b=FSuDHmysO+qcbetrmzX8l7KsFkfQUZFDtMTERV5h1JhH/uy9WxetFXdUN7+UQsiSBJDjWS
	fyHFOr3zPEuS5zafLl3lD41Nfek9kMgt0ZLR4LnO7eZAH79gd+iiq2UK9IZvzSX2htxSac
	gGp4RQ9iA7ITdi7vlpBdf4S/EmOqBDs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796137355;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=hbRi/I6n16WNg7Ofl0HG3J8ApkO3HohdWH0LxJmMknM=;
	b=B5K2SiYoylsLTl+OD61MFD4FU5fcEW4qQTH7eSIxUsH/DAmGOzz2D0eyr/jHOkNm6dP8+h
	WlCfmoQk9VuTDq8KGxUUixMhbWO7nYTEvwWwOVf7MwUG2BTkKy2lvgS1CUVgK38cMcNexk
	MRdnNEIGcUjtWyLzzrhzuIGkqzCaa5A=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=mBzXqy1F;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf13.hostedemail.com: domain of 3iOEOawwKCOUJOYPZdPZLTHUNVVNSL.JVTSPUbe-TTRcHJR.VYN@flex--chriswiseman.bounces.google.com designates 74.125.82.198 as permitted sender) smtp.mailfrom=3iOEOawwKCOUJOYPZdPZLTHUNVVNSL.JVTSPUbe-TTRcHJR.VYN@flex--chriswiseman.bounces.google.com
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3869865a304so13633653eec.0
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 07:02:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796137354; x=1796742154; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:date:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hbRi/I6n16WNg7Ofl0HG3J8ApkO3HohdWH0LxJmMknM=;
        b=mBzXqy1F3vlYPQ9pVTzDOr4y1TZFpwMnyAyGQPb85huaa7th1j6Jmbs24196b/5zqO
         fZdu9e0KNi+5em7SR7cnfYnDKIN+ns02vzd8SqjjX7RxcM5K9Tc7bi/qI2kXsLdysRHc
         b8FDuNkgjSM1vJJjiuyALo7SimH8FnHFMuDYREOUUWFrEL15LJWPU6wpMp3ToKRBIQYZ
         y1FST9EAvmtAaL85zX+QEK81pAh+oSnjrK5JfJyFX8zQYKFhDYz6V/Qri3Vc3LgLjZ6U
         lht0ZM880cSi46ZSJyu9jIcH3lyYSF9AT6bY4KZYm0yMQqx4U3WIyCS37nvJcZM7TOhr
         iAmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796137354; x=1796742154;
        h=content-type:cc:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hbRi/I6n16WNg7Ofl0HG3J8ApkO3HohdWH0LxJmMknM=;
        b=p1urmoHfHeeAgvjkqIEmuL8sPbnlSF6S68tffmdjNHgZVE7z8YLwNUSbjlGWKte/aQ
         hYeVoJb1u5VoIXjLVi3cxN0lMX9gDZEUxb++kKaGupQ2Pj80ekx4gxmbfOJeRr6czGoW
         j2vPFIsJkEwu464tFAHc4e3dTqvJsCnDVPlbKM/2vxYfT3Q0XhbGdZVSYtb+WRgoZzMb
         HkZMezeroCbe+uT/xAptmG6vevmXSB0MBI3VJuz58v5R35l58TX+NsVBttQVcz7e++/0
         KKnv+nTyZDhxo7df/3WcbxwxPp6Ai0TOFuJyc2KOhc1DjhxRvIoQJXpGOfwbBvktZ0TJ
         WtKw==
X-Forwarded-Encrypted: i=1; AL+hErFqKPchmY9kOhm63zNt4JnvVzv5PQ1cSEf+1cS1YuvfvG/Ex87kCGVPwAFUFUVqaUjGrDqUvvb1LA==@kvack.org
X-Gm-Message-State: APuU4Z8D5HeuQU1tlCXVODLEvcw13jLX5vUA7S0DtDSKVKRvOiN8Dpfv
	Hfe0mPjcSkYk+hTA/I55ywjxZa5Ue+cZxidoTHoMz0ngL0oO5YfOuMwmqpuybiyvs6fgwIuISDj
	IFtc0NCQwX75tA6X5LgnIoSUp/uJVng==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Received: from dyb11.prod.google.com ([2002:a05:693c:630b:b0:384:5243:f41d])
 (user=chriswiseman job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:339a:b0:36a:18e2:64c with SMTP id 5a478bee46e88-3856fd5bf6bmr36694409eec.11.1796137352958;
 Tue, 01 Dec 2026 07:02:32 -0800 (PST)
Date: Tue, 01 Dec 2026 15:02:30 +0000
Message-ID: <18ed2967f99a2eff.3137322e32332e3235332e313736.2c2157.0000sendgmr@google.com>
Subject: [PATCH] mm/zsmalloc: remove shrinker
From: Chris Wiseman <chriswiseman@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, Minchan Kim <minchan@kernel.org>, 
	Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Yosry Ahmed <yosry@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Xueyuan Chen <xueyuan.chen21@gmail.com>, 
	Xueyuan Chen <xueyuan.chen@vivo.com>, Barry Song <baohua@kernel.org>, 
	Brian Geffon <bgeffon@google.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	Chris Wiseman <chriswiseman@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: kyrnk6eos56xawtohnjcqbtpfyp5sdxc
X-Rspamd-Queue-Id: 068BC20031
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-23.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796137354-588860
X-HE-Meta: U2FsdGVkX1+0G7g2EnRMQs+Wec87C68XD3JVwWGzWRCNJIn1Rwy25gIOOWg4H5K3OZdZL0ORj9omm6huNuYnkbKlTjPz4dz9EycoLnbjUCoAR/NIlJMZWKAXr/OdNZFcNi4OyLDOsmofckv3Pu5UOGfjFilbF35ZaNvG76PW4AHSbeizXRxwzkza4pvA16wvky3rz7H428/rbvB8SKMQ386cskWJwP20Pl9w82LPtVQErIhlkqg/l73rn7wOwjUOmRE2Zu+44mj+7gz6P/nlBX9asv03vnFONP8c75qhPO2EfefSIu8HT1F7+B+Vn/Lfb8l3J22qxhGv3QRWL1dySujVOdcXa9kYPdZgLKs4lCmfnUplvp9ZuRCUa+JdUYUdEQ/Z8krE4GjJiB1agqBDoxtihDL2Fksz7BzsJTYRR2NJhRM/LhY2FdDUaNgoI1ykjl3E2sbEEkvrYdCsWwUAf/WgSQDiymLH6fLzya7i6Jvi87aXYyJ9CmAY+GkdnOXf8WAw+X7U3iXuALLciNSgijF8JbypU8j0HPAVVumijiBMYlABYbw/QRZefSvnigEme5I8i/D+ocNOeyZv+ZNn40SkKVwgFjGwNiw716oDrsC5ldYFk1Nav+J5Qqhi3CYdwS14joQrKzQkRACUlEKqTpCVfcqBdNaQcaWV7vgwmxTukYqzxyJz4GUNV79H0v/2qbM/9sJeTNo94tKsMxOwljMyePowOAFWBrxRi4apCGV2xTH8QeeC+txZomUql9v3yXAHN1OR+nZ7adJmubhU72WRtaNxum7+R4GX3yitvZIPYE016htVX+w2Jsf/jmEtK4+SJWHYSJlS75vBfTKaG7Fgf/lp+ejA4sEqj5XPLsRrW4Zu3DBqxqb7OC49fcui22AUU+Xsulj19e8p2YerfOEalRC8TgtMGya1zcbkgyYo+RDj8gvAL8SNzAX68RozMm88TG6Ftb/ICccyTqj
 1XWxMyaY
 Gr0MniMyAyvPG4VPcjC+10fX+P7g23CS0d4I7T+jeHEFL/LlocQDfLyDebPNlpzxCWjC6s80UL0EvGgkvjYKRLMrGBTLgWFvgBmwnnA6qKeFgC5S3v3dlh0ZvQn7+rQfuGbjBLWDlgNGHcyDPOgNOM46NF43Tm+oo4cJTXWarEdkg+gFBSGHVhyLGogUC2LnAV1qiMo3JBeoWgOfHZuCtA8LFgz9uvXiVHAfcT4/xK3XPldh0MXo8Qa0OZqwt1zcctPG0JGqwoPR+p6FOMtDwxhUx8ZiqirUIZBfGsuvGYxP40d/TX9+K+JfRJK+5WhuBPAhqv6JW6SGHGc4EiKavWQsxi20vz812u1+X4MaEYBfVBMgFgUZ/g3n98oKm84Fk2q9zmfw0ZlZ/ReZUSY/+dDG2parC7k5CblRHKvpvjW/ffTDjL2d+2qwNqer2tyGEDrG2EelqjrMCrwuQwU9NZdZxe7LVxljR0aCB3pUWdpF44nvxWGzsc6LRKXYRVslK9CKK9cow0k1aFljUpdxNo9i8ZHr4vZfhBaHaaLuqbM5YoQRSL8ZFbSDkxUbnr5nkIHo9kX5/7yFVdEWMRvifvNloBZuUVKf/4xfvpdOd5SKzwi0SZcLZNcLQ6BbCFL0EmvQvM021PPKbia/Dk+7ncXIauPg/YSndoUk3rU6BqBdZlYmISCuNfI+YQ29adpoq2Fo80GBRStInLJszs+YDuXyzrFawZY8Ku+Vqh7pcCbROgHuWhUeN52HBHCY52qjxEtvBsQBawhp9tNkwXRS1L8ekIR+VvFn6aDjEce39iqJevVEk1Mj+N4Oc+rlJOQYHBip33fjMpScRWXXjzHkG7cURt+wJjQmn0/kdfDCPemXGhQtao//lIMsljAic/dOvW/LZ7D6vjCNE8CtKEryW+RJJ6V0ADTBXpl0NaiMHY375r74QGJaKf8PDP0KMeDdywzjAEKwQXhXSujb7q8KXny5h1w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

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
---
 mm/zsmalloc.c | 76 ---------------------------------------------------
 1 file changed, 76 deletions(-)

diff --git a/mm/zsmalloc.c b/mm/zsmalloc.c
index f263bd2b8d46..17ef924f748b 100644
--- a/mm/zsmalloc.c
+++ b/mm/zsmalloc.c
@@ -38,7 +38,6 @@
 #include <linux/scatterlist.h>
 #include <linux/spinlock.h>
 #include <linux/sprintf.h>
-#include <linux/shrinker.h>
 #include <linux/types.h>
 #include <linux/debugfs.h>
 #include <linux/zsmalloc.h>
@@ -270,17 +269,12 @@ struct link_free {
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
@@ -2115,62 +2109,6 @@ void zs_pool_stats(struct zs_pool *pool, struct zs_pool_stats *stats)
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
@@ -2216,10 +2154,6 @@ struct zs_pool *zs_create_pool(const char *name)
 	rwlock_init(&pool->lock);
 	atomic_set(&pool->compaction_in_progress, 0);
 
-	pool->name = kstrdup(name, GFP_KERNEL);
-	if (!pool->name)
-		goto err;
-
 	/*
 	 * Iterate reversely, because, size of size_class that we want to use
 	 * for merging should be larger or equal to current size.
@@ -2297,14 +2231,6 @@ struct zs_pool *zs_create_pool(const char *name)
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
@@ -2317,7 +2243,6 @@ void zs_destroy_pool(struct zs_pool *pool)
 {
 	int i;
 
-	zs_unregister_shrinker(pool);
 	zs_flush_migration(pool);
 	zs_pool_stat_destroy(pool);
 
@@ -2341,7 +2266,6 @@ void zs_destroy_pool(struct zs_pool *pool)
 		kfree(class);
 	}
 
-	kfree(pool->name);
 	kfree(pool);
 }
 EXPORT_SYMBOL_GPL(zs_destroy_pool);

base-commit: d2e5fd43304200927d92c50ffa8bbe8420753f88
-- 
2.47.0


