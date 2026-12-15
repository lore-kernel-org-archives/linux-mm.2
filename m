Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6B139606A321
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 08:43:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=papWYq+4
Received: by kanga.kvack.org (Postfix)
	id A832A6B05BB; Tue, 15 Dec 2026 03:42:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A5AB26B05BE; Tue, 15 Dec 2026 03:42:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 977376B05BB; Tue, 15 Dec 2026 03:42:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 698FE6B05BB
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:42:37 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 4FAA440EE3
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:42:30 +0000 (UTC)
X-FDA: 85545576060.30.75DD7CF
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	by imf31.hostedemail.com (Postfix) with ESMTP id 7A80620006
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:42:28 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=papWYq+4;
	spf=pass (imf31.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.45 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797324148;
	b=rYdCelKkfL81fqPYNwQfcxUUTltwb+m8PTMGI8XDo/iy41TsE97+G2YTsjOy68EJaIw7Vh
	63ZLLmFQvgz5vtt0GlZOXsB/66c4h1BXBFU8EW0OtE0GiBn68A9N8iLJ5STnR1n3O2qyb3
	wGwUOvj+H78i5JIDv/tJgzBNSG2GM54=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797324148;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=D6DhIdsKFjpMthiomMpYQ/HmvyMJkhahHzkQokXe50Y=;
	b=zXN7d2jEHY998SqSNIEDl/4HTN/BmI6ON+q6bXJ7VdpWgPp2jN2aaDpgOsG8t6VZ/P+rq1
	RvW3bO7azopX9ErrEPMlMa5Tqal8xP9ujnCHze4CdTvxh8UC7ylRcS+bUVEGI1P245NPXA
	ZJk7de5mxEtPR+/qs+PQY6qz5b4ofbY=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=papWYq+4;
	spf=pass (imf31.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.45 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so697784c88.1
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 00:42:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797324147; x=1797928947; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D6DhIdsKFjpMthiomMpYQ/HmvyMJkhahHzkQokXe50Y=;
        b=papWYq+4ow4lk4ZBGwFv8foqcKWw6YE9d5lh/Ny+jBEySuRTKHC3DFHKk83m0w3j/c
         kNFbatEP2y+ZNv5vf0XSXJLZoNWhQKx2fprei8TEDxY2EeV5pE+hjXJ3Yr20iB97SDOW
         0g31nbN3zAZuKM0TwJekJsDN/wd3FKwTUE4kaRzMsNuP1XkDjHhAClIChbsu5j78KZ7p
         q3ud4PIsfc3vS7xhAPU3lKIK+Ls1rmXXzH+CN60blI9t5B7uitlqa0LwUlOANmVHEqkQ
         8z9YKoOH45zQ/l9LFEEy5Jhclrt0L9lqdPLBa42XidpfZcCoyMLE1ZXCKtZ2Bqu/l3/B
         1gNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324147; x=1797928947;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D6DhIdsKFjpMthiomMpYQ/HmvyMJkhahHzkQokXe50Y=;
        b=JKfkj2LdvMalhwbSpaTkRQ5dGt3zj5SfU/lyTPMl/8wZK/OsKo3OiPsy1KpYIXFGXW
         6ZCuRVEMeVCSgBTzIY+umCn6+04E3NTjiFcXFYWodAKWEI5oxpxWlqaabMGOfzpdnW3f
         tLUpfn0oNZeKa7zxx6FpyOSOXc0ShmxQV8MWnl2fLQKT59+/knPSWQRjFE9glwbyxGMi
         p3JBKnagPtxQslEgM8zxQRQC9pXlIRGchQ4JWDyEoEy/qzyEEt3mrlLqBZEH+V5gPu0t
         CGjZZJG86O7yx49lxXwfULJzOsRQr6nSdU0ROCP7iqOHy/yaRG+NRPRELrwgBu55GqEU
         ka9A==
X-Forwarded-Encrypted: i=1; AL+hErH6bH8yXE0iEb45eT0qdjWzwqqC2jP1aENnlTKYvik5neJ0AaGnWZvXlojLYIkjJWdUrQVPPEpGjw==@kvack.org
X-Gm-Message-State: APuU4Z9WSbaAtUSudjFr+Bm9vdHYEeFoj6X1ZCvgWIIptHJM3cUDZ6hX
	4fJSaWQNASOKJ/yJqadHZBgUN7VWwFcXBkN8vWPPl7Vd8HcBsmSfq4BT
X-Gm-Gg: AZFdTZeqgFgsqEHPaSLB8YQliq9eAkH0xhbpTCpYUaUcWMxJjGtiTEO0hnLCwhmymEL
	2d1PUFkH4DDDSkFPpcLOlCKt5b3TWjDTKy/5N9Rr+EJ4tsZ2Ad3+JFYCPFIyND2+YBVAwCQltPM
	Hg5Lyud/Uo72zxlG1aleOx8/cRDCTQmd0Vs4xLZ4LIh3RSlE+Wm0A1EWdHqVn39+LowVrHZ8sqo
	fZqWxvOgFW5rflcw3Iz8sbFnhhOHTwF+oJ1SRpGVzbjXQ83OF1vR1OoSqPx2ZLhc3u4on1hMk3C
	CLDxbIC5+n1H0tHWgsorKleXPcITIvkGNnVOQOj4qYb0T5/svYN5DI5AGXqQmEB61ZYt6C9Vgve
	dSrMX5gqeGlwI0dRBdUq+hRHrjUx1Ui1gZqdHOFXUoHed/C7DUszTyBuTzpSqrwQwh6FFmJoZjn
	eDr+eF3imi3LNWixpJ+Tn9Hg8j51RbvNJ49E5UurRLxo6j6qxEJtlS5UT8EwvdQf+G9WY2KCq9e
	AsryDBKj/7rq/CTRQy9VnxcRZbH+sDZaMhi+5IEU3PJotUB1vLftKFLjJSLfzqcnMjJ5/rsPMZl
	gkYA6VdJGKGzYXjJ7oREWYIT8qG2McvmAURdfAZamkm1Xf3xO2Rul/A25/xfklM=
X-Received: by 2002:a05:7022:b18f:10b0:1b7:7753:28a5 with SMTP id a92af1059eb24-1b777532949mr3756095c88.7.1797324146996;
        Tue, 15 Dec 2026 00:42:26 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b93sm2702177c88.5.2026.12.15.00.42.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:42:26 -0800 (PST)
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
To: hannes@cmpxchg.org,
	yosry@kernel.org,
	nphamcs@gmail.com,
	chengming.zhou@linux.dev,
	akpm@linux-foundation.org,
	linux-mm@kvack.org,
	herbert@gondor.apana.org.au,
	davem@davemloft.net,
	linux-crypto@vger.kernel.org,
	kanchanapsridhar2026@gmail.com,
	linux-kernel@vger.kernel.org
Cc: rientjes@google.com,
	willy@infradead.org,
	senozhatsky@chromium.org
Subject: [PATCH v7 03/10] mm: zswap: Store large folios in batches
Date: Tue, 15 Dec 2026 00:42:09 -0800
Message-Id: <20261215084216.426-4-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
References: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 7A80620006
X-Stat-Signature: jgdc8ei3pkzrodw5sh9hycyxpcpg88yx
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797324148-422469
X-HE-Meta: U2FsdGVkX19WCUjKur+Lq5zluOYE86M6IWeGe6pxfPga8L6vwdd5Qn+0pwpf2S8RHr3m9g4+Wnde2OgCPoCKXzzat2RVpL6ayOj4ARLANIxxIfPaW36n1MlJ7cH3pnOS+gRIHnE7ThQf22i58DlRjuWr1LScGOo8v6yGNgGceqHv9Evc6+4MSghsoqXTDCxBthXwBiaHFS1H43io/ZBpTjCAnpL6us6p8/6wEOCli5FsNBT7p4I064hBiwUoRETw/O1CSPLngMGcOSSgmdzB02jZTRPSl5nA5wm2DQDfPUTV7KNBOIwqs6t+y6IrQKJYyZYtL/i/RFo1JkCSI2EsEk8usqSXbXSOy4Iqd8Ru1Sajh20YcX3GlE1gRXYdymmFjIAwuiF8QgDbuJhGBHgqHjlIB05DzzBCy/jYzM1cgVJDIuW8urucbGlAXcMMwFPmZPEdtk7LG2U9B+adu2r0zp+HAHMuWJR1L/5CS1qY01H0pkEUjp+DxsTNPG/xtA44Y4EG7wy5PzjEUXVSJc9mKPJIgCliK81qaXTo3DdRvGVMRTeoguKFWO81UtM+HY3jad1TzWIzl7KMkMwfjo42n/VTC8IkQqVwQP5P6wZZow006rUHZDjZhIqL6ugxuI2+lTv8B6m6WWGTZkLTj8X+3ohrZnlYWUxgPAtVzuGedrNZe0Nz35XdqEgPIpwidh+tRetsm3C0N3PXdGM13smFTw8/ZW2nvDIae9M3kGxnL6Pp0Zm6kFniZCwSgcnqKFHzxTtOqOAFH7L3eE26ZeOk31qjITYKlKD1cWX3TG/peDRfI3TkCQD677rxt+AYr8+VsgTBKnvNRwQOAPYORgmKwwhaEwip0G11dmI9R8Yv7IeDK/i+rQqi8qMdjVZ+47nPGp1sin50S21MTtNgeLvh5jzVa0VcseX6gJWztbpG71gdJaR6ahueRZ1pj0HCtSw15BOnya5y7o7/T/vNOJ9
 HiRIicrv
 pLsnhRKmyDWECL19sRrYVEwU6hlIDNuwdKVtjGl0P04zxJ740OnaUe3R7bnRtsQi6buUduHSQkVX4CYWY/vdD08QXVuDpqHQNsN/GTaDgJvtKk5vJhy5nXHDDim+zdfOj0liqThosL1DUTNSyUPS34TgMcWnTQElku8SpLbln2aFQ+kD1pE/lHaa5a8/J632ybu+AZSthPeeKMfwgPd2ITfkgUxadkkD8daCjNtv7LDYJFVxE7uvynrUqhywIvUBKxvNWE3aboCGM733Sclewm3YMznrHvfpRKt+8DfDIeHOaGYuar1u3ejlq4dxmTPvn5oKBvmB4hY+7GYdN1BCWI0+HlxVsBx342hAPVVhQYsoEffpPMUU3tERgo3BBaIdrosN0cnHr/RM0kPEGJVipOdu0knJOI/+B3g+AJEflvghew2uxxwuUhroEJj+Ob5bxm/rwcuFMdrD7tHGS6CuSFwbmt1W441Kpi6LZtIbPKDxOnbn//BIzLir9sHwCU9tD/1uI2XXsGf8kgcjqN+U2HFFZv0SHX197TpmoWDdVl8MCencRQKuoAlu+P6K2/hgmim1pkbQ5HrrrcwXhoMY0lQxR6Pl5r9QD87LkfCuaKVqLk3CY1qJozYqauIEr6t9VKRCEb/mMkHtQETNKS9Lrq0Nplw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use batching when storing large folios in zswap. A new constant,
ZSWAP_MAX_BATCH_SIZE is defined as 4U to support processing batches of
up to 4 pages at a time while storing large folios. This commit
modifies the "store single page" approach to "store a batch of pages".

zswap_store_page() is replaced with zswap_store_pages(), which processes
a batch of pages with vectorized loops, and allows for batching
optimizations.

Obtain the nid once to use during each batch store of a large folio. To
facilitate this, a "struct zswap_store_context" is introduced to cache
information that doesn't change across batches, and to keep function
parameter lists and stack sizes concise.

Performance validation with ZSTD on Intel Sapphire Rapids:
==========================================================
usemem30 with Silesia dataset at 100% over-commit:
  usemem -w --read-silesia -O -b 5 -s 10 -n 30 6g
  Cgroup memory.high: 90G
  zswap max_pool_percent: 50%
  zswap compressor: ZSTD
  mTHP enabled: 2048kB

                    mm-unstable      This patch
 ----------------------------------------------
 Workload metrics (Average across 10 iterations):

 Sys time (sec)      3,737.9983      3,725.2198
 CoV Sys time             0.85%           0.85%
 Throughput (KB/s)       63,311          63,329
 CoV Throughput           0.99%           0.88%
 zswap_store()       2,285.2471      2,271.4653
   aggregate
   latency (sec)
 CoV zswap_store()        0.04%           0.04%
   latency

 zswap_store() latency distribution - PMD folios:
 Average (us)        16,006.664      15,925.824
 p50 (us)            16,883.760      16,801.496
 p95 (us)            20,323.428      20,269.154
 p99 (us)            20,689.746      20,591.615
 Calls                  922,601         922,600

 zswap_store() latency distribution - 4K folios:
 Average (us)            29.383          29.155
 p50 (us)                29.310          29.068
 p95 (us)                31.924          31.695
 p99 (us)                33.835          33.533
 Calls              275,147,524     275,130,861

 Note:
   zswap_store() bpftrace latency runs were done separately, so as to
   not allow bpftrace overhead to skew workload level metrics
   (Sys time/Throughput).

 CoV (Variance):
   Coefficient of variation (relative standard deviation) measures
   spread relative to the mean rather than statistical variance.

Signed-off-by: Kanchana P Sridhar <kanchana.p.sridhar@intel.com>
Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
---
 mm/zswap.c | 244 +++++++++++++++++++++++++++++++++++------------------
 1 file changed, 162 insertions(+), 82 deletions(-)

diff --git a/mm/zswap.c b/mm/zswap.c
index 7e7dc1456337..eff1b4bf1a1a 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -85,6 +85,11 @@ static bool zswap_pool_reached_full;
 
 #define ZSWAP_PARAM_UNSET ""
 
+/* Store batch size for large folios. */
+#define ZSWAP_MAX_BATCH_SIZE 4U
+
+static_assert(ZSWAP_MAX_BATCH_SIZE <= U8_MAX);
+
 static int zswap_setup(void);
 
 /* Enable/disable zswap */
@@ -225,6 +230,14 @@ struct zswap_entry {
 
 static_assert(MAX_NUMNODES <= S16_MAX);
 
+struct zswap_store_context {
+	struct folio *folio;
+	unsigned long folio_start;
+	int nid;
+	u8 nr_pages;
+	struct zswap_entry *entries[ZSWAP_MAX_BATCH_SIZE];
+};
+
 /*
  * No RCU section is needed around the returned pointer: a stored entry pins
  * its pool via percpu_ref (taken in zswap_store_page()), so the id cannot be
@@ -761,20 +774,37 @@ void zswap_memcg_offline_cleanup(struct mem_cgroup *memcg)
 **********************************/
 static struct kmem_cache *zswap_entry_cache;
 
-static struct zswap_entry *zswap_entry_cache_alloc(gfp_t gfp)
+static void zswap_entry_cache_free(struct zswap_entry *entry)
 {
-	struct zswap_entry *entry;
+	kmem_cache_free(zswap_entry_cache, entry);
+}
 
-	entry = kmem_cache_alloc(zswap_entry_cache, gfp);
-	if (!entry)
-		return NULL;
-	zs_handle_init(&entry->handle);
-	return entry;
+static inline void zswap_entries_cache_free_batch(struct zswap_entry **entries, u8 nr_entries)
+{
+	u8 i;
+
+	for (i = 0; i < nr_entries; ++i)
+		kmem_cache_free(zswap_entry_cache, entries[i]);
 }
 
-static void zswap_entry_cache_free(struct zswap_entry *entry)
+static bool zswap_entries_cache_alloc_batch(struct zswap_store_context *zc)
 {
-	kmem_cache_free(zswap_entry_cache, entry);
+	u8 i;
+
+	for (i = 0; i < zc->nr_pages; ++i) {
+		zc->entries[i] = kmem_cache_alloc(zswap_entry_cache, GFP_KERNEL);
+
+		if (unlikely(!zc->entries[i])) {
+			zswap_reject_kmemcache_fail++;
+			zswap_entries_cache_free_batch(zc->entries, i);
+			return false;
+		}
+	}
+
+	for (i = 0; i < zc->nr_pages; ++i)
+		zs_handle_init(&zc->entries[i]->handle);
+
+	return true;
 }
 
 /*
@@ -1520,100 +1550,141 @@ static void shrink_worker(struct work_struct *w)
 * main API
 **********************************/
 
-static bool zswap_store_page(struct folio *folio, long index,
-			     struct obj_cgroup *objcg,
-			     struct zswap_pool *pool)
+/*
+ * Store multiple pages in @zc->folio, starting from the page at index @start up
+ * to the page at index @end-1.
+ */
+static bool zswap_store_pages(struct zswap_store_context *zc,
+			      unsigned long start,
+			      unsigned long end,
+			      struct zswap_pool *pool,
+			      struct obj_cgroup *objcg)
 {
-	swp_entry_t page_swpentry = folio_swap_entry(folio, index);
-	struct zswap_entry *entry, *old;
+	u8 i, store_fail_idx = 0;
+	bool ret;
 
-	/* allocate entry */
-	entry = zswap_entry_cache_alloc(GFP_KERNEL);
-	if (!entry) {
-		zswap_reject_kmemcache_fail++;
-		return false;
-	}
+	zc->nr_pages = end - start;
+	zc->folio_start = start;
 
-	if (!zswap_compress(folio, index, entry, pool))
-		goto compress_failed;
+	VM_WARN_ON_ONCE(zc->nr_pages <= 0 || zc->nr_pages > ZSWAP_MAX_BATCH_SIZE);
+
+	ret = zswap_entries_cache_alloc_batch(zc);
+	if (unlikely(!ret))
+		return false;
 
 	/*
-	 * Set pool_idx before the xa_store() below publishes the entry, or a
-	 * concurrent reader could resolve a stale pool_idx left by slab reuse
-	 * to an unrelated live pool.
+	 * Co-locate entry initialization as much as possible here to
+	 * minimize potential cache misses.
 	 */
-	entry->pool_idx = pool->idx;
-	entry->nid = folio_nid(folio);
-
-	old = xa_store(swap_zswap_tree(page_swpentry),
-		       swp_offset(page_swpentry),
-		       entry, GFP_KERNEL);
-	if (xa_is_err(old)) {
-		int err = xa_err(old);
+	for (i = 0; i < zc->nr_pages; ++i) {
+		/*
+		 * Set pool_idx before the xa_store() below publishes the entry, or a
+		 * concurrent reader could resolve a stale pool_idx left by slab reuse
+		 * to an unrelated live pool.
+		 */
+		zc->entries[i]->pool_idx = pool->idx;
+		zc->entries[i]->swpentry = folio_swap_entry(zc->folio,
+							zc->folio_start + i);
+		zc->entries[i]->objcg = objcg;
+		zc->entries[i]->referenced = true;
+		zc->entries[i]->nid = zc->nid;
+		INIT_LIST_HEAD(&zc->entries[i]->lru);
+	}
 
-		WARN_ONCE(err != -ENOMEM, "unexpected xarray error: %d\n", err);
-		zswap_reject_alloc_fail++;
-		goto store_failed;
+	for (i = 0; i < zc->nr_pages; ++i) {
+		if (!zswap_compress(zc->folio, zc->folio_start + i,
+				    zc->entries[i], pool))
+			goto store_pages_failed;
 	}
 
-	/*
-	 * We may have had an existing entry that became stale when
-	 * the folio was redirtied and now the new version is being
-	 * swapped out. Get rid of the old.
-	 */
-	if (old)
-		zswap_entry_free(old);
+	for (i = 0; i < zc->nr_pages; ++i) {
+		struct zswap_entry *old, *entry = zc->entries[i];
+
+		old = xa_store(swap_zswap_tree(entry->swpentry),
+			       swp_offset(entry->swpentry),
+			       entry, GFP_KERNEL);
+		if (unlikely(xa_is_err(old))) {
+			int err = xa_err(old);
+
+			WARN_ONCE(err != -ENOMEM, "unexpected xarray error: %d\n", err);
+			zswap_reject_alloc_fail++;
+			/*
+			 * Entries up to this point have been stored in the
+			 * xarray. zswap_store() will erase them from the xarray
+			 * and call zswap_entry_free(). Local cleanup in
+			 * 'store_pages_failed' only needs to happen for
+			 * entries from [@i to @nr_pages).
+			 */
+			store_fail_idx = i;
+			goto store_pages_failed;
+		}
 
-	/*
-	 * The entry is successfully compressed and stored in the tree, there is
-	 * no further possibility of failure. Grab refs to the pool and objcg,
-	 * charge zswap memory, and increment zswap_stored_pages.
-	 * The opposite actions will be performed by zswap_entry_free()
-	 * when the entry is removed from the tree.
-	 */
-	zswap_pool_get(pool);
-	if (objcg) {
-		obj_cgroup_get(objcg);
-		obj_cgroup_charge_zswap(objcg, entry->length);
-	}
-	atomic_long_inc(&zswap_stored_pages);
-	if (entry->length == PAGE_SIZE)
-		atomic_long_inc(&zswap_stored_incompressible_pages);
+		/*
+		 * We may have had an existing entry that became stale when
+		 * the folio was redirtied and now the new version is being
+		 * swapped out. Get rid of the old.
+		 */
+		if (unlikely(old))
+			zswap_entry_free(old);
 
-	/*
-	 * We finish initializing the entry while it's already in xarray.
-	 * This is safe because:
-	 *
-	 * 1. Concurrent stores and invalidations are excluded by folio lock.
-	 *
-	 * 2. Writeback is excluded by the entry not being on the LRU yet.
-	 *    The publishing order matters to prevent writeback from seeing
-	 *    an incoherent entry.
-	 */
-	entry->swpentry = page_swpentry;
-	entry->objcg = objcg;
-	entry->referenced = true;
-	INIT_LIST_HEAD(&entry->lru);
-	zswap_lru_add(entry);
+		/*
+		 * The entry is successfully compressed and stored in the tree,
+		 * and further failures will be cleaned up in zswap_store().
+		 * Grab refs to the pool and objcg, charge zswap memory, and
+		 * increment zswap_stored_pages. The opposite actions will be
+		 * performed by zswap_entry_free() when the entry is removed
+		 * from the tree.
+		 */
+		zswap_pool_get(pool);
+		if (objcg) {
+			obj_cgroup_get(objcg);
+			obj_cgroup_charge_zswap(objcg, entry->length);
+		}
+		atomic_long_inc(&zswap_stored_pages);
+		if (unlikely(entry->length == PAGE_SIZE))
+			atomic_long_inc(&zswap_stored_incompressible_pages);
+
+		/*
+		 * We finish by adding the entry to the LRU while it's already
+		 * in xarray. This is safe because:
+		 *
+		 * 1. Concurrent stores and invalidations are excluded by folio lock.
+		 *
+		 * 2. Writeback is excluded by the entry not being on the LRU yet.
+		 *    The publishing order matters to prevent writeback from seeing
+		 *    an incoherent entry.
+		 */
+		zswap_lru_add(entry);
+	}
 
 	return true;
 
-store_failed:
-	zs_free(pool->zs_pool, &entry->handle);
-compress_failed:
-	zswap_entry_cache_free(entry);
+store_pages_failed:
+	for (i = store_fail_idx; i < zc->nr_pages; ++i) {
+		if (zs_handle_is_allocated(&zc->entries[i]->handle))
+			zs_free(pool->zs_pool, &zc->entries[i]->handle);
+	}
+
+	zswap_entries_cache_free_batch(&zc->entries[store_fail_idx],
+				       zc->nr_pages - store_fail_idx);
+
 	return false;
 }
 
 bool zswap_store(struct folio *folio)
 {
-	long nr_pages = folio_nr_pages(folio);
+	unsigned long nr_pages = folio_nr_pages(folio);
 	swp_entry_t swp = folio->swap;
 	struct obj_cgroup *objcg = NULL;
 	struct mem_cgroup *memcg = NULL;
-	struct zswap_pool *pool;
+	int nid = folio_nid(folio);
 	bool ret = false;
-	long index;
+	struct zswap_pool *pool;
+	unsigned long start, end;
+	struct zswap_store_context zc = {
+		.folio = folio,
+		.nid = nid,
+	};
 
 	VM_WARN_ON_ONCE(!folio_test_locked(folio));
 	VM_WARN_ON_ONCE(!folio_test_swapcache(folio));
@@ -1647,8 +1718,17 @@ bool zswap_store(struct folio *folio)
 		mem_cgroup_put(memcg);
 	}
 
-	for (index = 0; index < nr_pages; ++index) {
-		if (!zswap_store_page(folio, index, objcg, pool))
+	/*
+	 * Store the folio in batches of ZSWAP_MAX_BATCH_SIZE. This gives better
+	 * performance than invoking zswap_store_pages() per-page, due to cache
+	 * locality of working set structures.
+	 */
+	for (start = 0; start < nr_pages; start += ZSWAP_MAX_BATCH_SIZE) {
+		end = min(start + ZSWAP_MAX_BATCH_SIZE, nr_pages);
+
+		ret = zswap_store_pages(&zc, start, end, pool, objcg);
+
+		if (unlikely(!ret))
 			goto put_pool;
 	}
 
-- 
2.39.5


