Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9BCF3606BB59
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 11:59:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=J1EHkNtZ
Received: by kanga.kvack.org (Postfix)
	id AA26F6B05B1; Mon,  7 Dec 2026 06:59:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A53636B05B2; Mon,  7 Dec 2026 06:59:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 87E996B05B3; Mon,  7 Dec 2026 06:59:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 4508E6B05B1
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 06:59:11 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 6AA3B160963
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 11:59:10 +0000 (UTC)
X-FDA: 85517041260.08.B23578A
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	by imf31.hostedemail.com (Postfix) with ESMTP id 89B5120007
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 11:59:08 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=J1EHkNtZ;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf31.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.172 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796644748;
	b=clq4GvZv9WJBc8bSzEHrAnyuPN8ZHrPJCJedjJmrsr8g51qHAiEoKxVa0BHWHN5wVLYBTi
	vaoecp2CnTei+/fFwHq/a8lPLjhcp92DjwUMcunMFFUqmJn9a59oNeSfL78UtqRKzsxhBI
	MiYcqS3SPIVbFBz5N0s0GokTpk2a4v4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796644748;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WX7EUaw8lQdy/4hN5wxcy+nl0qYdMvOzWcogvmpUpNM=;
	b=4E2+qGapBa2PSdIAAy32KixpS33KHQimZ0XDrIrBrG/GS0/CuiMu0lPq6TtXLaYrhBSzAG
	hoks298yc02BJTvsqSZsN+6o9VR0wGJ8xYGV7NNdtK1H5ipX5/Wc2UdGVBbK2BLnMOE8Tc
	CH9kqJ8ZJpSoxEYvtBdB8ZK3i1XyHQk=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=J1EHkNtZ;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf31.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.172 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3869f03af6aso3962851eec.1
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 03:59:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796644747; x=1797249547; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WX7EUaw8lQdy/4hN5wxcy+nl0qYdMvOzWcogvmpUpNM=;
        b=J1EHkNtZhJYOuaRsKXmfqCTN8vaeNTPpSKEDLelzXislaO7wlERXD7bK0uNjvaEbNr
         IBxpTbFzhBtXY7h61thKA5osEp4nP8f49Qsx6TsvZV8xZejO/IMaFwDHgkQff4rAVxqO
         ZhOF8WddvvUQSaU8vC2j/k5sJ4wQ/cJ9SXNaw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644747; x=1797249547;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WX7EUaw8lQdy/4hN5wxcy+nl0qYdMvOzWcogvmpUpNM=;
        b=VvCS1tNCFntkvqcXVFBccVAe7kTfwFjlpPuMcp7SR4UCOkuzYinlFrgRYAwEBW09++
         KYJYyUflLEQi0nWaKE/aujewyyJVWxFMBTn/6UhZUiWoCaf/kOGVOlpy1jJeJmvfb2cU
         hc9vqTQdm7BL79EmaxiDmzz+7RgIzcjWZkmxcPZG5/UiLQrXNggMGFG7LR+tXPEzyA1F
         2wqPBr4D6ezMS7SFktSt+OPFE8Hzf6NQld7PH71ieEH+nSIoO9I2wRgkmdRKcD7C5h8H
         ARH0juZilpHWo2Ohh/p1Uuc7a7EoGdAYGwqGqVZ1ChZdI+uGwktodKDFVcqwws7/Y7ni
         rSKg==
X-Forwarded-Encrypted: i=1; AL+hErHDAAfaFFSlN/13JAsWRCNOuNEX9RSWDgLrLHAf11HDljvi3pR71PJAzsrXyk8xFun04866xoDprQ==@kvack.org
X-Gm-Message-State: AB4q+uEhTkj3W1ZqUAcBoJBeOqnDsOctQVBtZTzjKtu8KIgDJcwiPutU
	GLpz0L+18aYZfsP3V0EcdFPYojK8Kp7qaVDPzY4H2BD7QAF0VvmHJW2Vi6yGD0YtXw==
X-Gm-Gg: AZFdTZeZIsqVUhdkYuJD+smepHp2JZRhx6crAgME3fm143R3NYfwnI2dawrxEx4Hqi8
	orUqcK9z+Ni5ruEbr6/jeTFvhg+MRnVqTATGmc2NNTfOAoac0rLPPbA3uSOUAKhB0A/E0kNvlQx
	QsTYIRCd9grhwRJvfF0VNkwuKvvhawnTVMcNXJ7KcTjF1APKgkVIfmsOZBmjVCn/Bp6WBVRVHq5
	9UsQBBVYV4nfHmvBks8+uSAtXzKHNVVuOFDe8z8P0b2rL6DP+U26o4TwE+1cpYSQXQJi8ZyrLnC
	uOB/8J/ekJmhv3clufO80OtkU0x93tZtnC+S9g85eIFaYvPAiMtZ74t2PtcsKhneZTeWun7xm5y
	TziJ5rTljOggrHnLoqteHd0iBAFVgp78pO9VAzE8j+QBC0KZVjTzDUiUtZh4CBmD7s450T5ynAz
	3pkvDRBHYW3PpkroTwCoplIg1TocSDyiT5u9F1Va+09tJKr9MElOjllFF1SzD0LMFa4zyO1//a5
	NvbYH2WDAY++M0i+aLaV4M1R5hoNAqrUz25h9L1fotXpip08yG9usBz6Trqp70knaIvqCRru5Th
	3PzmkrSynE43dkwjIJI+7Km/byum3KXLibYL3PELXK+ljVqVcNZZEl1vazbiYj2a3FWH7rNLrv1
	NW5ul9LjFKAWbGNr0Ng==
X-Received: by 2002:a05:693c:63c4:b0:36d:be15:2dd6 with SMTP id 5a478bee46e88-38752142073mr10088421eec.11.1796644747173;
        Mon, 07 Dec 2026 03:59:07 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:c478:7b0d:d73b:e808])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207a50fsm42648223eec.1.2026.12.07.03.59.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:59:06 -0800 (PST)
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
Subject: [RFC PATCH v3 1/5] mm/zsmalloc: remove shrinker
Date: Mon,  7 Dec 2026 20:58:38 +0900
Message-ID: <20261207115852.49249-2-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261207115852.49249-1-senozhatsky@chromium.org>
References: <20261207115852.49249-1-senozhatsky@chromium.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: nkxduaxprqrg7wciwud634jmcqb8hy8u
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 89B5120007
X-HE-Tag: 1796644748-587611
X-HE-Meta: U2FsdGVkX1/LIRLnwOLlniDOLY0MxxDSwe9eA1XrKn/3lM0KQmmY02fgXzoFPD3wadmz7/uc1mnQ0eNQL6by/TSECXawKE0fTfmjG7/APbXpAZ4MF3MMERK16db8jcdR+4FQ+5vEojzdqZHgRAD+yHkco8Y7R/QpSAAM1rIS63VCNzPTzgT6MVH3XW0D4OajjABMu042KtAm+Wc9QwkiEwTcQjHwJ2hFSeFKhl1zlHN43erK6P1POrjTRwj7bBqd2HsQZADO0FIdkbFrCgSjXhwotFabkyaOfyNAuY79teQmNd5Ilv51pi0nR97LJrNmO2yDUOCjRNbnHbJA56vj3AyjsmOdhxBJzzPhA2dLx8jwhUl4W9WN/u4g+49oFqntMRK0lcfOng0OEnxVXv0MeqdZvoG+9f6NbpdifWfiUFsaxNRaavlnBQ7ePAMOEsIX3U5OK4ij/kVucUPBGtNR27pv/xxGhYEjkt7pT1sBhQdzk2GK9Y/m3H1Bw0IAHdjaxVgeqvejyn7iWemR0B/TFhX/vtKkW76Ga2KrnL6OFC7RzkrGtxytrorBji1kHafkBePioVIpaWpcjm0RK1gRg5jXRP58h0IZ3pwKohssx7ZFsO01GUic9RiRJeFqeaMFy6z7KGM4710/o0WY7Jf4ijQX74sOCNXn9D+N4eh3naL8ZJJt/pT6NRrzaRuA3hJ7tPg8UH1F1WISmQHb4pDKqM+foif/Z6oOEedx3+tJO5JTfxjc+d7sGBnmHwCfO3bTeb5UMiTRQXkdI2RxXGvSu2svVK72zFJqnpTlZ3GLq2UVodpOzjMS36fRWxwC4btpAIel5X9W5yrRXzB78P6wd2ww8g6+k/vV4pb4znNc2V3N5R9w4NBPmXgKQPMXgfp52+IYHQ6Hr9hwlthOhOcwh5lmbWtVnm3REXlA/cD4s2/mXXebDvcQLIW+TigC97kbTIMC1ub1NgWmNH2QGfR
 S4h9J831
 qyk3XaMWbQoHMlcliEBgPCVM1hHvjlk/3D/+C+sIC6xSWlbAMr0whPi7LTPTNDOL51EGiMQV+JpeAkDxXHDlAvshU22QIBfRFtisM4RpaZlCcBPG+RL3HjG1LV81SCe/krrLJ8zt7DooQ0Giwn7BsMUgi0TNPeIfOKok9h8yC8QO8km/jiQTYTsMyiXbbcUYJ1jLqi5KcDSt0WxD/z1P2Hqhhn7ICFlXmrax2UST2tZ/XY9/aom3ndR86dtnSJSbYaqYrKAHFevbg8wDpB99SHCroly7H+uNM+f6KVvOGz1LE7BnCPjcBwuVXq5dNoqFaNLjxCsaITZym9XyolEXLlRhH+ZsbuKXhbuj52NKeOlm6yi5DMXx2g3U6zLXHn663SMu/bYeALEti8q2FKqZvF5Prpz4hKrIzuFIQMjm/+OwoB/zU7ij78CQXUAxWluhcHu3DpiVqp2LIQlTiDrBnLOetJJWwBohyM7zhvBG59atplAkMm2LQ45fRuTEnaaXSKdd+1RJPgwC//I6L/kTRuulDDqASYqoG1ipiB7H3LxhZoHLjcr0xQrbvp2MwlGCCj4dOZVhHbWS0hLxgr32DIhWeK4QQRLWjMKVBeQtmGfucFO/SimZi4axu63mwZtwSG2Lq7TlQgedxaV2e3ZQVRbyHm1GMlLbv0qGLJphb54j7QXnY0mo44uM+nslZT2WzAKBQ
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


