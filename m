Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C42CA606A680
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 06:46:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=c912XsvM
Received: by kanga.kvack.org (Postfix)
	id 5E14F6B05C0; Wed,  9 Dec 2026 01:46:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 542DD6B05C1; Wed,  9 Dec 2026 01:46:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 432276B05C2; Wed,  9 Dec 2026 01:46:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 1C4D86B05C0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:46:25 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 8E282C02D7
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 06:46:24 +0000 (UTC)
X-FDA: 85523510688.08.5072711
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	by imf30.hostedemail.com (Postfix) with ESMTP id AEC8780007
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 06:46:22 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=c912XsvM;
	spf=pass (imf30.hostedemail.com: domain of senozhatsky@chromium.org designates 209.85.214.178 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796798782;
	b=QlpJ9Z38M54xVs9RIkNjXHW1zUNaJW6muORG5SrnAjQLukhSy8AZfzqiYIUK7YhjDXGge3
	8s4D0VaKiPbUVveLndV0iE1HB16E9vAeYo+x+u31JLJFLKvqHh7HQvNqQYBPdWxXtvz5tG
	KtiSrVs5/kfI6IG2MOrwsieZAvbcfy4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796798782;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tXO3Qj5K+cdIKdqmqHEag8kTujLVP1faYkLeB24L6sM=;
	b=omn4fN/ZvS7REtINFvBrGGU0Ka5eul1QxPEGDvMj160Sd/fQ8IQQX6nT4zdrA/4H9TZrd9
	wKKvfSHqdX34NSJfvSywUHflUGo8SKkp+1ftVOwpKz7UIvgKkfBcN0z9lLrSKRvEDnlUkL
	6Aush1+nlTMDMXA+Nob/qJltvkrttTQ=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=c912XsvM;
	spf=pass (imf30.hostedemail.com: domain of senozhatsky@chromium.org designates 209.85.214.178 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f02f04a426so5876905ad.1
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 22:46:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796798781; x=1797403581; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tXO3Qj5K+cdIKdqmqHEag8kTujLVP1faYkLeB24L6sM=;
        b=c912XsvMfyJSZUlrJby3mfR3/GtMzey11coue+cU4J6QKD40QkhnAZjY9nV9hw868f
         8o+J+Kvpgx7PYdm6KuVh5vUG/0hiGDnGxoLeFMv9NNVOECbbNHxhQ1mZTpSfMp/O0ojn
         iWIG5/ICR3TngFbOE9F+CfkWp78Ujy6H1xuKE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796798781; x=1797403581;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tXO3Qj5K+cdIKdqmqHEag8kTujLVP1faYkLeB24L6sM=;
        b=vyQRCmPc9yz2djPB8yYsiVhn78fXxfEujxtyEf5ZiiNQFjnKH7UTbUhBzyKSgkf2Qn
         i5YcVmzVB6gBw5wZTLOaVqIGk5yemfyzYO/I4B78T6C+yvSgu4WpjPPul6lK3tiG7gHU
         NE50oE5WHT8+WwqQ7VODehtZMY9YEGg7gCYUXGkEOoa8917qfo9VhWRNaeIKKu+61cg0
         YbjH2RstPY40iXdu29SAxznht9lvpLzF3tvpp3NmR51VYXmT5vHioQ5eneROHBN7CK4q
         Elof34Vt7TlzjALU+hVaIRQhs8tpULC0Tj/F1FGDMSwhy/AqhpQKCRVUDZ/FcFGLK+uS
         vbfw==
X-Forwarded-Encrypted: i=1; AL+hErHPfE/XlBCnoCDJoZfJohAxIfmVig0eSZk6gAyRnVoOXZm71uct/c79Aa7ZrO/J459uP10UrkTIgg==@kvack.org
X-Gm-Message-State: APuU4Z/KH1rFbUXK8NjtUroDCMm90VcsxJl8mpalf/HO/xZnjSw4G8s4
	bgQvfAML22Poi2ZzS8KwKTMggShsB+I3yjwIrwutsjvV/cPjg/FSlm780L6hiXZtXA==
X-Gm-Gg: AZFdTZfW56dYCMKd81F90YD26rWuUZy1m2/7uktdW9Z92kQx2Tjtkw4a193MepqSnUk
	Efd84ukz5UT4l9//CYrarQOjxwgW8XPrOaRACVmDQnugiKHuWRAuRMFv1GKF7sbVxEhTEM/0wyQ
	HxdxSh9Zx6K+XUsy+QrybF19mYrqCiEmo+H4rtUPLc9lh2JffL806uGIOg857kYk8EIkX8RIYwz
	H6raV9J+GLDCn1RNs7nzto7mdT6koMknJQRUrbYC3zopRtEYAHa5DgEvq1xnvyO6lmHGMKAzbUd
	yv15zyytZZofvH1El3f9r51qOtbmXVsAZ0OWuZwoU4YYQ2HFGJCgfnUOEkJBVpn9x/K1CzykxQa
	JkqZ1JhRrGEfDH2WsQmEstkgUDpVIWLh/BbKgFlwCvq8pv+UnxbJy1tVzc51PcxANsv7Au2ajXD
	rw5wfJ549Euvrfxw37w8U3b7z6hSo+4/0DtChHKsKlCJhjqAOLoNhyuFwbN3ih/gF09ddrlevie
	MaSPrcIoQlKIzqJ4FlD4VoFi8p7BZDaE1aphLCMeT7HTuOaZ25entFsq/AhEqO5E0/I70bAnBQz
	JxNCOK1v/8FjsR7LAO9hkTTx/+5wot4pMuDC7LmWUTiJCGn83633QCOCoL4yQ0JtfaUo58e3ucX
	nfhlUinIeJRP/Uqey
X-Received: by 2002:a17:902:ce10:b0:2f0:41c7:9a3c with SMTP id d9443c01a7336-2f42c34a734mr20410975ad.8.1796798781562;
        Tue, 08 Dec 2026 22:46:21 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:12cc:5172:e86:7603])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c5cc0sm9035575ad.38.2026.12.08.22.46.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 22:46:21 -0800 (PST)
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
Subject: [RFC PATCH v4 3/5] zsmalloc: add deferred threshold compaction
Date: Wed,  9 Dec 2026 15:45:40 +0900
Message-ID: <20261209064551.1637354-4-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261209064551.1637354-1-senozhatsky@chromium.org>
References: <20261209064551.1637354-1-senozhatsky@chromium.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 8y9rchwbopc4ufowy8nqykftxguzitxh
X-Rspam-User:
X-Rspamd-Queue-Id: AEC8780007
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796798782-332009
X-HE-Meta: U2FsdGVkX1+X6BZw49/IMB+tHqqj/W5L9ww/wDhWdbVYJXK145BPGmTehYMsKCZOL6GTlXL58o7q6Q1HFHmMPQ1vvma8V1PSDi0PJTpgcAqoG21t+j0mgDYN3VmdaGL6au6hAkW2ewayzTAj7a4danGzmy9p7zsHlzDZL1rB0MJ5BECUb7UwFLy2KrAyCOGaLRXZr3EGOq+BLEMpWPq2aJKkf4KTCZQUYdYS4TOukA6XkrKrNKKZeBnG/XhcKBCaBil4dq+jpIeYIxF9LJZYQVBaEN76NErJJEvm/wcAPdKXGn2JsFqQ/PQl/K8uZQllVfLL3Yd8RmqktToWBjZnhCDWC92M7IQ90IEQtduHhAcIgIqX9kSj6qNGwT0Pn5vh7FYDRSL/Iu3MtpZgayN88dhmaWm2QdgwqLVlk4Oogt5XR3QL+VF5bCooANvX3S6A8ZC3mwLLB7uiSFyIKzbvqglqgyFKgz5dy0WOEtJdCpXGVqMDHqtMAUGEcAlNFrGF0mqVkJH4JSRk7rJ6P7aJS2H2XWGmfqIYiTaAS1ZmBwB3DONbOqW5e9jmkaXqVjIrKwCq/1T/V7VwXuXfP/fkFtGXpWe0WE6P2vvYpf0wq/DWhKUnW3c7tRpdmt5jokuHNoTPs1BlB68BET6h5PcRWDNuxlTD/YW+CtBp8zsStGAVuIwOsDgoSOuIN1q2KpdW/WR1FrN4ylBDC8ldtiT14/NX5qDvgOiLLpU9VUaOlELnv40IAyteR7oXuMVNU8hnxf2lR3uzMudD16wiAg9lSggUxxoN28EZeNQrBEBrwt72WOgDPTh4OpiDUtt3mh+UXOorZm7td2bbkjIyATsBLTAAUsBLJEwFUnOCbCybZd4qAR9ralnhZ7qC8asKub1zbFRk1zz0rQmP2rMjQkUVVv1RgzPqnNY3lKcu9cDxkvX8SVQ6cb+mZ86Cj+yA2QEAkxMvAw1SLztEiizwONa
 nh3u4w2n
 yFAIjDo8Jl5TkNEi0fBAj+1WX1Y3ej3GrRi/eCa0VPk9B+jeN4IPthxQNlTWG8cgZcQGqazubeO+z2dZMZ3x/Y7Amw7bzqv47ZRu292MziSXYWh9gUzN5i82iOGlbOkA5mdE+35OYZGxiu9f8v260k/02kDxdVRrUW+gPO1iZH4hYCZtjzR8X5LIXMoKx/OlJ4O1vfvUQctsVWDhJR6A4DL49Pr9CJS7+vArccJwXl7nTNS3r6p7fbFsNlfR190NX8UKYQ8um8cGeh/mvZQnjvtcgd3DEiDN9MppPF0COxIGEYDBLXGtgbZ3JpDbKH3LBBCjRd1HUttLDnQa27J+G3nUDAO64NnUd+6lJWoFSUoXsRpv9vw3qTwShLr99moBsCYfkesBt3Vizy4BqkFaF0Dr+M9fGux3syuFGyNrEZgyYcMyQFU8z7/HSuqvoUV3vGSDGoUDMYZmmTemTKBt5X0p+OBwrmoihHRvzXhrxoCBERRyFOAF7bAJFaLP1efKYbA79j7M8SURTcrHS2bhJAD8zPm4Va8WnNgZfXgq5+1+6+UwflFS73Uzbus9VpTt0LxQcgDEgfW11LgIG+v3dWxWDSwI4Ra2Va2idyTgqMS8aOiuDX5vC20qtr9L3VN7oF2GFAsoBSdKPFFed2tWOwLtGEQ==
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
 mm/zsmalloc.c            | 93 ++++++++++++++++++++++++++++++++++++++++
 2 files changed, 96 insertions(+)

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
index 6e4caf264330..e9ab8438835f 100644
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
 
@@ -2123,6 +2134,86 @@ void zs_pool_stats(struct zs_pool *pool, struct zs_pool_stats *stats)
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
@@ -2165,6 +2256,7 @@ struct zs_pool *zs_create_pool(const char *name)
 		return NULL;
 
 	init_deferred_free(pool);
+	init_deferred_compact(pool);
 	rwlock_init(&pool->lock);
 	atomic_set(&pool->compaction_in_progress, 0);
 
@@ -2257,6 +2349,7 @@ void zs_destroy_pool(struct zs_pool *pool)
 {
 	int i;
 
+	cancel_delayed_work_sync(&pool->compact_work);
 	zs_flush_migration(pool);
 	zs_pool_stat_destroy(pool);
 
-- 
2.56.1.987.g2ec0ab4260-goog


