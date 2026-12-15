Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 50EA3606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 08:42:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I7MguNWa
Received: by kanga.kvack.org (Postfix)
	id 755796B05B7; Tue, 15 Dec 2026 03:42:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6FF116B05B8; Tue, 15 Dec 2026 03:42:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 614576B05B9; Tue, 15 Dec 2026 03:42:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 34E2F6B05B7
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:42:33 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id BA88F160663
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:42:32 +0000 (UTC)
X-FDA: 85545576144.25.1D1EC11
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	by imf25.hostedemail.com (Postfix) with ESMTP id DDB51A000F
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:42:30 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=I7MguNWa;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf25.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.51 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797324151;
	b=J5Mzw8DWVNR4FJyMZpGExNv6CItY5gcbda7wVwUnFIhZcLrwOhzYuHPELlHtu8k8/lQTas
	lv6ltKzKUwGoHENC+LSswZmk6F7w1hC+tGUGzr6rLnsp+51q5bOELCPLjYOjwpoTq/gFnP
	19TcTd+dz9lbJed+2mQworTSxzNErq8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797324151;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nlj9stSRPCtskpo2jD1h2d+UebNbMoCRuWKZeK406Go=;
	b=E3sdnDl+kgkZ45opsGvDaUi7+CRhxWVYrXZwi9R2MUoWGhvcVg7iqIN1Y7biokZtwAIs+3
	t9gPQubOnGmrRNPiLTPNn2oDEq2fjc/x7o0c2tn77z60/9ve85LndAd9vshzT+pWajiCCJ
	zGdTM3ceRE/dq4LoBEwP+OOWE3BI68Y=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=I7MguNWa;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf25.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.51 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1a2761c69fbso998061c88.0
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 00:42:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797324150; x=1797928950; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nlj9stSRPCtskpo2jD1h2d+UebNbMoCRuWKZeK406Go=;
        b=I7MguNWaiIyEw3drQvqQi70X1bE8iKY1fU1Z1TullIw66/MGB8YhMzsaVYDlnQPnxn
         YXUt7bTvNAQDcQna4zX9DrcpXNzZyvEA31JOTDBE9/QHvK94v2UIU8VtzD241r19SCKR
         zbl51ZR9GEf481WOoCrVotu7Ds6BTQEfdvyA44fKpHiy0fBMu+BgbQIzOgKDHFSoD+Bo
         HLk8kVl3XjpDRkrEQUZ3j3TLjhrEzvhbJufiB5XZ/oaET42SZ+bTJ8WRxTwvJtWM1t4K
         g8rM8098rrsTE6fWIatuv7NQl4RpDDeK++O2APEsPJGYlIe59iqvTYmVbrdRgxXmGAdi
         UsCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324150; x=1797928950;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nlj9stSRPCtskpo2jD1h2d+UebNbMoCRuWKZeK406Go=;
        b=YdP6US9928RVrz7I/f7m6P0fLoF7BIs/k/vsgXAmJCNyh4c5V/Im+LTwzaG53lYYzV
         qW4lZcPb3noGXXQbqYtF3H1tn6vVGjaUuvGsjKXfbR8q9WGN2q0Azt/dm6J+umYfulSj
         xN29jjBwdql1UFBv3ChRjO1RJZW+TasUK1d93abZek9IzXyBIS2GFoAkVi5wlhon34u/
         +FSe9ZCutViG67g+O5elQbtCOZ7SgHOYQD4pRE8Cq8vHpTSC9iyxrUHrzSYl3rWqY3EA
         HliSfNcvMf+Hh+vUMgG8dP7W/oI7hB6Psi7KgTLyAtv8oNCIrrwdtE0j6/kCynMU6xl4
         QlQA==
X-Forwarded-Encrypted: i=1; AL+hErHCSC2TR2ZSrWGXDDTSfvARXv/3A/fjIvCHfGbWW1Nhqplq7KbOuZb5ksM5swnjkcYlcO0k1e7BHA==@kvack.org
X-Gm-Message-State: APuU4Z/czt0//ZBsdogLJEvCtDP12mNXSusXjw7oMBRjBcw67QYO7ji3
	RZ53mCY1vbigtFJadneSLM4k2ukWchAlHdgDgBQjKz/XZOZjkkdKr3L3
X-Gm-Gg: AZFdTZfxRh1MRh+FOyrU5OJqxiWMaHWr1VoAqNEn269axqhs0rttjpq+Xyp/ixiLkYm
	kugYIuAzCODTo9oONPPEfWiOMHnV0lwObh7b8ndBklIXaurvP2GIuOt2i+0WshNkmNUxE1YTF1t
	bL+XFwmnHsSx2kw0zoxLKTUomVASrjUcfKvgz33d6KbXU8LN+gfwSnClpWpiYTCZZ1hbjpuW9oz
	v80yurQvPPYnJ0xittFmK6V95BOr/SDtY6LR4mn3IHBFoct24N/w3C8j+7P6JqOmazOlfSbHZtS
	1+Wx4etl9qfHlSTaaCs48cG01n0sURtnLfkfV2Dakbcec+y49vBax+Rq82y8Jvh/L8SMZM2bhNW
	nL4Flujpn0H+i9DOUdaVeYaBregCAMl5lIcDnJIhBp8dhDwB33rjihcJa1KqQb335xYfPluTRra
	ndU38ymxT/DqE6aq04qGZM97dMAvR0f4W06DSYNvwKEePUNXRym7kXrVBgsas/iUlNKPLzqD81K
	jRQW3uv1u8Gqc+n+jSjIchUEDorXNb4hQ0yvpJmKGIIlEiAb4+Ig/LJPEo/49NsbN5cpPgxXbzY
	rlGE5OL48aunWXxcFb3tfslx8b1/hfKKkUH26QUqcHTqr8OC2gg6km2daLUlQmM=
X-Received: by 2002:a05:701b:4651:10b0:1b6:2f33:5380 with SMTP id a92af1059eb24-1b783bef22cmr1268842c88.11.1797324149556;
        Tue, 15 Dec 2026 00:42:29 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b93sm2702177c88.5.2026.12.15.00.42.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:42:29 -0800 (PST)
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
Subject: [PATCH v7 05/10] mm: zswap: Batched entry initialization and xarray stores
Date: Tue, 15 Dec 2026 00:42:11 -0800
Message-Id: <20261215084216.426-6-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
References: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 3ayfsup1ugky8ohws9hynbhfdfswd7o6
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: DDB51A000F
X-Rspamd-Server: rspam07
X-HE-Tag: 1797324150-156408
X-HE-Meta: U2FsdGVkX1+IV2wgF3DjH2axwFnVawRS6+7AH59/s+NuUHvoqmm3ZdHvnFIMUM+RKxOEIbhNqnsussOH6Q/ASRsP0adg3UdrW/IavuUnsc4h3aRcrQxBzMOwiQU+jtUQX1pp7IjiOC14Xx6cFOPkQLZWzezPpfXNM9IbzoIpqBsWaMwASQqeR3lkrqR8lIK+NHCX6NPl0Z+t4qxlRbu4etuBozTpFPloWytDEEPDJIvsFn0sPUgKdapJesXQ4WIqCvzZkkxvfTSWLtyBbPkq0q17JcMrjyUMChweIGsZ1vWb7PA/Z0bo31xJ8x0eFT1a32iw6DpZ+y3FXYSmJ2YHooVImBhhWa0QhBjrkU5cKxngk/HSN2wjf/xxSQO+hqPud6vaOIri/C3XmttTTJ0DyWYzKl8tdoAXDQMCsK9gyfAIpuHh/mGTKhvk28SMriRQ9bPPT9HZW7wRK/iH3HOLrkDGFkjAFgLgD+/EyrLsQUsHCPskImUki0I5yupkQfEDWpo3rX8xHzIesNh+pJ2QIiF5hvoTWMiLH35k9pF4DDt3/nMZBWGl1ZngkG/fqB7lfG7P7XXZf7dbWD1WXg4OY9nP634V0+ZaYb39HKT5V2tyDR0o3mwyUxKpYDXrUn34Z8DX8AFBtuXTqD/DnPwZpZZ+uypc5G6XLj1fUwqgcywLxyUgFCTyNmOanYcM9sgdU9C8RLd+ppjfqnhzEpl+cUy8ESV1d0duFI3+MKMhDL9KkiXGnWiMT2/Y/4AkXXr6T1x/ahd0Oy8CcAQ3Gfp4jeCxKhLSCpydiS7C1xg+6KiXRpgd6YNP2pkd56iFsJktImwNMRJnZaSboW9QFV0+rWmLUkcxIbWmdw71sa8UtuV0Js7O7rywa2WQGZXR58HYMR8FDqwVpjHpODGfFBcIEbp1LjYLy9l1Cyr6GQD+udrk26/K9K8/jPhp2p7PCvT32WsHuhSALh3uml0CW0M
 O8ZWv2mF
 Ri894HT/ZMVIhVY8jmrRbMDpfjIteiwCOlqtrhBkol5XyARU71bTU6mUeRi999dtmSBqPWHMlHqFe0HL/RUX0FXo6LbFZUOyMvqJiivsuc33AfYjQuDKKikbg0tODgvZXVufvU8MRL/ZLe+omHKDI8JagQ/c1GniL2ei1VWIctuU4HgzTAVKWfp9WkvvIjFew9S8rVHAZo9IkkyBWyyORoHPqmCUypE2buC4QQkMu88y4sIPnb9CXtnRr0zLIbBSOsdcIeiOG9D1K/938whqZa/DCDtPh13ENJbjN8bxtmJgkSZMvU8WcBj5tlWLmsglXtqZu7XAyExqZhmNCDTbroiuSF8r62Q1gT3QvAbTT2LXZ4ClNKrCREwtZCyvoW7h9glv8tB88AG1pUI6713qXgDogNj5qKWQDKU6gHEq0kPiY0Dc8oI8Uy9Uh7afhM5a/QWZPuqs1KWPMdh0HFmOP7CMJe0wc8QynoDucz2uTcPrIEMku0w73hXQpwP0SytmLQDOr8oaiddajeYtgUKmu1d45R/3YVsjgS/Enuc36SznedtBW0i+FT4tAStgBHAyncfTBUPUuBeubMufQ6TDR5z7NE2nWIu2NAZ+IVyRIcy8EBgb+xb1bDahqYV7FzlI9K3RAAdZIi+fBxDYIBf/awnkyxE8g3AljjXGC
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Two other phases of zswap_store_pages() are broken down into
routines that work on a batch of data when a large folio is being
processed:

 zswap_init_entries()
 zswap_tree_stores()

We thereby keep the working set for each of the core store
functionalities (alloc/initialize zswap entries, pool/objcg reference
increments, objcg charging) to be focused on a batch, thereby minimizing
cache evictions and benefiting from cache locality.

The struct zswap_store_context is used to pass constraints and data
among these batching components. The resulting code is highly simplified
and maintainable, where each of the batching sub-routines of
zswap_store() can be optimized modularly.

Performance validation with ZSTD on Intel Sapphire Rapids:
==========================================================
usemem30 with Silesia dataset at 100% over-commit:
  usemem -w --read-silesia -O -b 5 -s 10 -n 30 6g
  Cgroup memory.high: 90G
  zswap max_pool_percent: 50%
  zswap compressor: ZSTD
  mTHP enabled: 2048kB

                         before          after
 ------------------------------------------------
 Workload metrics (Average across 10 iterations):

 Sys time (sec)      3,731.5372     3,710.4901
 CoV Sys time             0.63%	         0.69%
 Throughput (KB/s)       63,260	        63,705
 CoV Throughput           0.71%	         0.86%
 ------------------------------------------------

 CoV (Variance):
   Coefficient of variation (relative standard deviation) measures
   spread relative to the mean rather than statistical variance.

Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
---
 mm/zswap.c | 143 ++++++++++++++++++++++++++++++++++++-----------------
 1 file changed, 99 insertions(+), 44 deletions(-)

diff --git a/mm/zswap.c b/mm/zswap.c
index 434bf0a63448..e74e7d72c8b6 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -1550,56 +1550,58 @@ static void shrink_worker(struct work_struct *w)
 * main API
 **********************************/
 
+/* Functions called by zswap_store(), that operate on batches of pages. */
+
 /*
- * Store multiple pages in @zc->folio, starting from the page at index @start up
- * to the page at index @end-1.
+ * zswap_init_entries() co-locates most of the zswap entry fields' setup under
+ * the assumption that all phases of store processing will succeed.
  */
-static bool zswap_store_pages(struct zswap_store_context *zc,
-			      unsigned long start,
-			      unsigned long end,
-			      struct zswap_pool *pool,
-			      struct obj_cgroup *objcg)
+static inline void zswap_init_entries(struct zswap_store_context *zc,
+				      struct zswap_pool *pool,
+				      struct obj_cgroup *objcg)
 {
-	u8 i, store_fail_idx = 0, nr_incomp = 0;
-	size_t total_batch_comp_length = 0;
-	bool ret;
-
-	zc->nr_pages = end - start;
-	zc->folio_start = start;
-
-	VM_WARN_ON_ONCE(zc->nr_pages <= 0 || zc->nr_pages > ZSWAP_MAX_BATCH_SIZE);
-
-	ret = zswap_entries_cache_alloc_batch(zc);
-	if (unlikely(!ret))
-		return false;
+	struct zswap_entry *entry;
+	u8 i;
 
 	/*
 	 * Co-locate entry initialization as much as possible here to
 	 * minimize potential cache misses.
 	 */
 	for (i = 0; i < zc->nr_pages; ++i) {
+		entry = zc->entries[i];
 		/*
-		 * Set pool_idx before the xa_store() below publishes the entry, or a
-		 * concurrent reader could resolve a stale pool_idx left by slab reuse
-		 * to an unrelated live pool.
+		 * Set pool_idx before the xa_store() in zswap_tree_stores()
+		 * publishes the entry, or a concurrent reader could resolve a
+		 * stale pool_idx left by slab reuse to an unrelated live pool.
 		 */
-		zc->entries[i]->pool_idx = pool->idx;
-		zc->entries[i]->swpentry = folio_swap_entry(zc->folio,
-							zc->folio_start + i);
-		zc->entries[i]->objcg = objcg;
-		zc->entries[i]->referenced = true;
-		zc->entries[i]->nid = zc->nid;
-		INIT_LIST_HEAD(&zc->entries[i]->lru);
+		entry->pool_idx = pool->idx;
+		entry->swpentry = folio_swap_entry(zc->folio,
+						   zc->folio_start + i);
+		entry->objcg = objcg;
+		entry->referenced = true;
+		entry->nid = zc->nid;
+		INIT_LIST_HEAD(&entry->lru);
 	}
+}
 
-	for (i = 0; i < zc->nr_pages; ++i) {
-		if (!zswap_compress(zc->folio, zc->folio_start + i,
-				    zc->entries[i], pool))
-			goto store_pages_failed;
-	}
+/*
+ * zswap_tree_stores() stores the batch entries in xarray and adds them to the
+ * zswap LRU list. If an error occurs during xa_store(), localized state
+ * unwinding is done to erase prior batch entries from the xarray and delete
+ * them from the zswap LRU list. Remaining batch cleanup occurs in
+ * zswap_store_pages(). As batch entries are processed, we maintain aggregate
+ * statistics to do the accounting in one bulk operation.
+ */
+static bool zswap_tree_stores(struct zswap_store_context *zc,
+			      struct zswap_pool *pool,
+			      struct obj_cgroup *objcg)
+{
+	u8 i, store_fail_idx = 0, nr_incomp = 0;
+	size_t total_batch_comp_length = 0;
+	struct zswap_entry *old, *entry;
 
 	for (i = 0; i < zc->nr_pages; ++i) {
-		struct zswap_entry *old, *entry = zc->entries[i];
+		entry = zc->entries[i];
 
 		old = xa_store(swap_zswap_tree(entry->swpentry),
 			       swp_offset(entry->swpentry),
@@ -1611,13 +1613,11 @@ static bool zswap_store_pages(struct zswap_store_context *zc,
 			zswap_reject_alloc_fail++;
 			/*
 			 * Entries up to this point have been stored in the
-			 * xarray. zswap_store() will erase them from the xarray
-			 * and call zswap_entry_free(). Local cleanup in
-			 * 'store_pages_failed' only needs to happen for
-			 * entries from [@i to @nr_pages).
+			 * xarray. Local cleanup in 'tree_store_failed' needs to
+			 * erase entries up until now.
 			 */
 			store_fail_idx = i;
-			goto store_pages_failed;
+			goto tree_store_failed;
 		}
 
 		/*
@@ -1667,15 +1667,70 @@ static bool zswap_store_pages(struct zswap_store_context *zc,
 
 	return true;
 
+tree_store_failed:
+	/*
+	 * We only cleanup the current batch here. The cleanup of other
+	 * batches in the folio is deferred to zswap_store().
+	 */
+	for (i = 0; i < store_fail_idx; ++i) {
+		xa_erase(swap_zswap_tree(zc->entries[i]->swpentry),
+			 swp_offset(zc->entries[i]->swpentry));
+		zswap_lru_del(zc->entries[i]);
+	}
+
+	return false;
+}
+
+/*
+ * Store multiple pages in @zc->folio, starting from the page at index @start up
+ * to the page at index @end-1, i.e. @zc->nr_pages. Each phase of
+ * zswap_store_pages() does batch processing of @zc->nr_pages in the folio.
+ * State unwinding is kept to a minimum as a result of the batch processing: a
+ * batch proceeds to the next phase of store processing only if it passes this
+ * stage. The batch cleanup is consolidated under the @store_pages_failed
+ * label. Errors in storing a batch result in folio level cleanup occurring in
+ * zswap_store().
+ */
+static bool zswap_store_pages(struct zswap_store_context *zc,
+			      unsigned long start,
+			      unsigned long end,
+			      struct zswap_pool *pool,
+			      struct obj_cgroup *objcg)
+{
+	bool ret;
+	u8 i;
+
+	zc->nr_pages = end - start;
+	zc->folio_start = start;
+
+	VM_WARN_ON_ONCE(zc->nr_pages <= 0 || zc->nr_pages > ZSWAP_MAX_BATCH_SIZE);
+
+	ret = zswap_entries_cache_alloc_batch(zc);
+	if (unlikely(!ret))
+		return false;
+
+	zswap_init_entries(zc, pool, objcg);
+
+	for (i = 0; i < zc->nr_pages; ++i) {
+		if (!zswap_compress(zc->folio, zc->folio_start + i,
+				    zc->entries[i], pool))
+			goto store_pages_failed;
+	}
+
+	ret = zswap_tree_stores(zc, pool, objcg);
+
+	if (unlikely(!ret))
+		goto store_pages_failed;
+
+	return true;
+
 store_pages_failed:
-	for (i = store_fail_idx; i < zc->nr_pages; ++i) {
+	for (i = 0; i < zc->nr_pages; ++i) {
 		if (zs_handle_is_allocated(&zc->entries[i]->handle))
 			zs_free(pool->zs_pool, &zc->entries[i]->handle);
 	}
 
-	zswap_entries_cache_free_batch(&zc->entries[store_fail_idx],
-				       zc->nr_pages - store_fail_idx);
-
+	zswap_entries_cache_free_batch(zc->entries, zc->nr_pages);
 	return false;
 }
 
-- 
2.39.5


