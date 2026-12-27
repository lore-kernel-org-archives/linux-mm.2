Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D07C8606A31F
	for <linux-mm@archiver.kernel.org>; Sun, 27 Dec 2026 11:23:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pOBZKCM6
Received: by kanga.kvack.org (Postfix)
	id 436186B05C8; Sun, 27 Dec 2026 06:22:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 40DF86B05CA; Sun, 27 Dec 2026 06:22:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2D54D6B05CB; Sun, 27 Dec 2026 06:22:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 0E6AA6B05C8
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 06:22:50 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 77AF8120433
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 11:22:49 +0000 (UTC)
X-FDA: 85589525658.23.516571E
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	by imf10.hostedemail.com (Postfix) with ESMTP id 8B3EDC0004
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 11:22:47 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=pOBZKCM6;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf10.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.50 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798370567;
	b=x1Yo5eNZr2ctSJYnJXV5ZDJQ1QJhvFjv//jmW2w7E+oWZLokhB40iTqmyhcMLaTy8fZWYB
	Ez8TZLkj2tWB9o/OOxwJf+Q5a5C07Pm9BOWTaG81fp8VZK+iHeCnGiJzZVUDXacP0lPFgE
	WQxo7iMEpa8aPB2dFUA4LD6uiijkHgk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798370567;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9DQnY+msdD1cXT8eiuuwL4jMxX5wznbepAPpAaGlXO0=;
	b=36qVy/sGVXysAJL91OuDVZx5WDQw7/3tczunJGgQl6FwQaiAMqwULp4vz1NuNBlCQY4cFG
	k+rNlnBFI+QKLS5JdvvfTucTunYCPRwwryMqh513W8ba+p9jYigv4RxRIKc/+QUEKbilSL
	CbWsnJ36qCWdBlEugh83Nl0+SQn3JZ8=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=pOBZKCM6;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf10.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.50 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1a3c08d6928so4746767c88.0
        for <linux-mm@kvack.org>; Sun, 27 Dec 2026 03:22:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798370566; x=1798975366; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9DQnY+msdD1cXT8eiuuwL4jMxX5wznbepAPpAaGlXO0=;
        b=pOBZKCM6CcCCdyBosr49e8e0qah7jPZW/ya3XOQfJvSc73KZIwWyTUMf+goZfDVNyd
         NdPaqdEwBaExgN4Z5jbXuapIE8y+wdmFcF7XkB37tRNTLyLZCDknDU67qLuxAfJYcTyS
         FPcnID/t2MuN5ACWu6phKM6AyMG8tAiKJPp3jcYlGOJwcI55J+KybowntMJbFoVk5Jot
         dnE24Ct7APfYz56gbiXYADbyGZLhEajaWHGf3Ofq8JDRoQoijLq6d6qVO+DgP8AzG0Q7
         OK61pTA2qsU0FeoV8QqWMBzS8Wfb/D8lZwm2dlWbP0ZWLopUEFmxn9idmgoYGyDY8UUr
         HWuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798370566; x=1798975366;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9DQnY+msdD1cXT8eiuuwL4jMxX5wznbepAPpAaGlXO0=;
        b=ONr76MDr1tdaxlgK1WIug4c/4NwHv5qB8BxaLiI0QevEZMXxW8jd0Ojc9cJhbrE/Kz
         mRR0nzgEZU17jK60M1pu6vAEdvK0J5Y9wHK606KWJNbdrMTTzKl8QqAxtc7ZbB3F1cxi
         XpOigUwFcA9ZpugWMKBpWlwc+yhCDwnPAEz2MzaQGMxO9Euu3Bp0yv0VdEQnza+VzXSQ
         qho0oeiMA8HfLGIWMIejMkbmeMpTKsekyJynw40VuiVaCSdykMztrEOI8pghSzAPHfE/
         rC3Lju3Y2tPSt6Pbu3rf5USyzKHRv9TrZX+9IeQ7q6JTg1S6FWZU62iYiTNQ7UJIYe5F
         /7zg==
X-Forwarded-Encrypted: i=1; AL+hErGtAjIv+fDri7pVNDMDPhSMdmOog29Ec/en+teG3BkQZ1/maWcry7BfHOdwuMbP2C3Dxu/smjfBgA==@kvack.org
X-Gm-Message-State: AB4q+uFMJPgG5riTjb4sOptXQlaqODm4ZHQdmqbSjJRdhimxvjxbhsZn
	cKgF+QU2uug7Uhs6TIrlkpYrQDEyBVHiIdEy7ZipGNw6DLQqKS6v2YPI
X-Gm-Gg: AZFdTZeGTJl15q2HmTG+novt5i9VMon+2k8CyMuPl6i9Xeqeu0maseScRn2wod83tfe
	gAZKlKUl7Toe6pgrpu0M5o5+Na65Pq/pf13PdMJx/HDNYQHbVzAzvKurMzHd/w3NMH2PO7Wi0uI
	yUs2cAM9KKePX8XEt8lUqrhoHnyS3uxwXP1I4o+mIJyoM1qmJ9e+sVf2p5e/zLn7jcnitlJV+9n
	X62PmFiwtcG/X/JA+ulOiZb75Ykl59f8Iwunm27xeZbr0jyofmtXwBums74mEr6RfGajC+6gpKW
	e1TiuSLb2Gv9AolcudvOPLYb0B8KJz3dESLMoZK7+kuD/MKU7uGSdDDiyVuxa286pcKZfEZIhEr
	tlKwcQqivay0j3IbMWAVjqpxPWH4vlw3oYkbdO55/+XUqhOZq3cCy4x082cHzS4rhkqcmxz6bJ9
	AXy1OIg8xpr4yZSV2b+J+ly+9RcRX94ZuzRVkjpCq9SmAMy0kCkG2a3t8zDUqEUuydIn1g4H8mx
	Dxpp/qVXHwMTu7HT0dDaC7QTki9IgWfODNKND5n7BhJeKc3UuSfxAvK/FZF0h9QowtHbBprX9xF
	Mhhe89CAbB+gOIROm3Ak20XJk9QCDYcdEeyf2LdVtJ3ThOwRD7iO+KoCmxjUHGlGHCHXkHwwMh6
	YJqQeeXo6
X-Received: by 2002:a05:7023:c9e2:20b0:1b2:46ca:242e with SMTP id a92af1059eb24-1c9b6883f1amr15689907c88.14.1798370566140;
        Sun, 27 Dec 2026 03:22:46 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm74371157c88.1.2026.12.27.03.22.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 03:22:44 -0800 (PST)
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
	senozhatsky@chromium.org,
	baohua@kernel.org
Subject: [PATCH v9 05/10] mm: zswap: Batched entry initialization and xarray stores
Date: Sun, 27 Dec 2026 03:22:20 -0800
Message-Id: <20261227112225.32140-6-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261227112225.32140-1-kanchanapsridhar2026@gmail.com>
References: <20261227112225.32140-1-kanchanapsridhar2026@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 8B3EDC0004
X-Stat-Signature: xy7ezio7h36urtt4zghh7kcndapakhna
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798370567-840315
X-HE-Meta: U2FsdGVkX1/1Hubw/viBBLA/IA6+0VQYt2Gy9jWRw0ivnB7bXpuQBuoS7uqqP+bh6Ca6kKMwi+xV4Bl35R4bAJpDL9ZZVvsfrHDXy6+98k2HQEe9QbuMikneqBAYbZN6sN/CRsSj0aFQeuSpiAPl9+hqDVM5oCbzS5nDoMR2LWNlQlRcgRbPVSrl7UNpu8oM6c8Krl85PVXJm72BWk6yy/qJbRlTBAw8lf2kNQccp1CsxFtXnyY0No9dxCeepjyCXP61jNsyNPWBSQRuKGlQiSt199e24gaqbkfquP5ACUprT724hjPY5dhtC9vLr51I24RCV/19ssv9VKKqQ22G6JGTLXqUmBWp0rWJy8Qi8O5rDqwQpC/x8RISky4LI4rbIUYavF7JADgiCw9gxevM8x85jgI2Z7LIJxnRlV7+gghun1M4RF5UbyCXUh2sTIfLsP54tfvQwPNj5Ej1HK2zqp3uMo7k8Pc1zufk4LHNrWIf9dTvIbjDYqppPHrt5JaLAGgzNdvkEIvE0GQbYJ8bmtL+WAwUEcqB7ObZ/u/k9taU9bAItDbdX22kJjpOpeWfrnx83qD1RWj78vIVqxK1GcKaxp1gY41g+yRZq7bmy+BuhRAXPSkk+7hJ8EcyZt7mDcpBzeCeVzhVbY5BLx/6czghqIrfPMh9sOJ4drQoffDvOEh+CEUPntoJGCMUyPlly7FGM73xWZdpA79Cg3JtpOeEzJJDr+byYK1a7FCRPLa+tjwkpw2bbAcmh77mQPqUFa6ZecbsG407W6JMOjsefsJHchxTXrJWI7DfPeZVnjNgsUeMxpPBGFIwHF/cHyNHj+/qiDaA6Yj3KznGcLmmOWGVqrPJQ/slw+MaJOYyxHqXMvwn8HTkbV5NqXNtrN1zc4DQPVT5OsUQfqBQr3LD0hLakf+OtNkq1GDBtx+PPzdLkDfDc+nefjLKCuXeROKqeo6Pc4RS8kNAvsbd0YP
 zsFzP/97
 bz3E7DiQcWIOzcjEtbkAcpilHiMOf4R+qRlaTdqgqzeSOvG0YqgVzLIq+qrtzORVnTz/VrReqUC8x1w6QVpaCr7Yt6BSoJ0iv70xTaSCk881Rk8axnOR4LLYUTZ1isg31R4UAteIV7zDldprcEQQfXYb4QUjTOjxJAf9OtSNUt1kWv8q7NKw7t52LUoWk7ZeYnEVCD0WrQ1AWNvvNCFypxhdgMeW800jKkfR5fxpMaMMyAcT+R17qqfin22J0vzaTCrUaUGVOloDjVOChslsv+lGwZ3Z1GAnwNg8Z8Oi3B2H7gSCw2DDsAK+sLBAYVYt92855BSEfSR1OWN14qAh8zpLvOHZ6Ps2EFT40Z9eizbYtU1c0xgMzQVXMaxCTQ7lPZgVk/cv11L3fimgfIwply76GPlis3ygpn6U07Os5rjjZbe3Z2e847JI0z7iQ1MRLPwHS/gK4rCTrdwvIOsSElfdl1jxG5OQkNbvgwBPtxaLQfBDz4IXLXllrooECDa/28GkjhMITTmx403rPX/kVBwOkaL/WCeGbfRJq6koBBSfUBdcj6sUPcm6qhmFZ9XwjMjf1FHHPufNkQ5WZaouKAVJNeUgeT5hf1Tp3UsLPuOnmcpQxjziVewPEJg==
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

The resulting code is highly simplified and maintainable, where each of
the batching sub-routines of zswap_store() can be optimized modularly.

Performance validation with LZ4 on Intel Sapphire Rapids (96 cores):
====================================================================

 ------------------------------------------------------------------
        Kernel Build, allmodconfig, -j 94, LZ4 zswap compressor
                   mTHP enabled: 32k/64k/128k/2048k
 ------------------------------------------------------------------
                                  before           after
 ------------------------------------------------------------------
 real (s)                        1007.25          989.23
 sys  (s)                       51035.26        49508.66
 user (s)                       35599.85        35467.50
 zswpout                       906676795       893035806
 zswpin                        576897700       562451978
 pgmajfault                    574281084       559643849
 zswpwb                                0               0
 high_events                     6296797         6089240
 mTHP_zswpout:
  32k                            1305489         1316773
  64k                            1012318         1016701
  128k                           1022938         1026630
  2048k                           434497          439133
 2048kB-swpout-fallback           135710          132809
 32k/64k/128k-swpout-fallback          0               0
 mTHP-zswpout-%                   31.08%          31.86%
 ------------------------------------------------------------------

Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
---
 mm/zswap.c | 128 ++++++++++++++++++++++++++++++++++++++---------------
 1 file changed, 92 insertions(+), 36 deletions(-)

diff --git a/mm/zswap.c b/mm/zswap.c
index aa4550207441..98a2a6a52d11 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -1553,52 +1553,62 @@ static void shrink_worker(struct work_struct *w)
 * main API
 **********************************/
 
+/* Functions called by zswap_store(), that operate on batches of pages. */
+
 /*
- * Store multiple pages in @folio, starting from the page at index @start up
- * to the page at index @end-1.
+ * zswap_init_entries() co-locates most of the zswap entry fields' setup under
+ * the assumption that all phases of store processing will succeed.
  */
-static bool zswap_store_pages(struct folio *folio,
-			      unsigned long start,
-			      unsigned long end,
-			      int nid,
-			      struct zswap_pool *pool,
-			      struct obj_cgroup *objcg)
+static inline void zswap_init_entries(struct folio *folio,
+				      unsigned long start,
+				      struct zswap_entry *entries[],
+				      u8 nr_pages,
+				      int nid,
+				      struct zswap_pool *pool,
+				      struct obj_cgroup *objcg)
 {
-	struct zswap_entry *entries[ZSWAP_MAX_BATCH_SIZE];
-	u8 i, nr_pages, store_fail_idx = 0, nr_incomp = 0;
-	size_t total_batch_comp_length = 0;
-	bool ret;
-
-	VM_WARN_ON_ONCE(start >= end || (end - start) > ZSWAP_MAX_BATCH_SIZE);
-
-	nr_pages = end - start;
-
-	ret = zswap_entries_cache_alloc_batch(entries, nr_pages);
-	if (unlikely(!ret))
-		return false;
+	swp_entry_t swp = folio_swap_entry(folio, start);
+	u8 i, pool_idx = pool->idx;
 
 	/*
 	 * Co-locate entry initialization as much as possible here to
 	 * minimize potential cache misses.
 	 */
 	for (i = 0; i < nr_pages; ++i) {
+		struct zswap_entry *entry = entries[i];
+
 		/*
-		 * Set pool_idx before the xa_store() below publishes the entry, or a
-		 * concurrent reader could resolve a stale pool_idx left by slab reuse
-		 * to an unrelated live pool.
+		 * Set pool_idx before the xa_store() in zswap_tree_stores()
+		 * publishes the entry, or a concurrent reader could resolve a
+		 * stale pool_idx left by slab reuse to an unrelated live pool.
 		 */
-		entries[i]->pool_idx = pool->idx;
-		entries[i]->swpentry = folio_swap_entry(folio, start + i);
-		entries[i]->objcg = objcg;
-		entries[i]->referenced = true;
-		entries[i]->nid = nid;
-		INIT_LIST_HEAD(&entries[i]->lru);
+		entry->pool_idx = pool_idx;
+		entry->swpentry = swp_entry(swp_type(swp), swp_offset(swp) + i);
+		entry->objcg = objcg;
+		entry->referenced = true;
+		entry->nid = nid;
+		INIT_LIST_HEAD(&entry->lru);
 	}
+}
 
-	for (i = 0; i < nr_pages; ++i) {
-		if (!zswap_compress(folio, start + i, entries[i], pool))
-			goto store_pages_failed;
-	}
+/*
+ * zswap_tree_stores() stores the batch entries in xarray and locally aggregates
+ * statistics for the batch. Once all entries are stored successfully, it does
+ * objcg zswap charging, objcg/pool referencing and zswap atomic counter
+ * increments for the batch in one bulk operation. Finally, the batch entries
+ * are added to the zswap LRU list. If an error occurs during xa_store(),
+ * localized state unwinding is done to erase prior batch entries from the
+ * xarray. Remaining batch cleanup occurs in zswap_store_pages(), and folio
+ * cleanup in zswap_store().
+ */
+static bool zswap_tree_stores(struct folio *folio,
+			      struct zswap_entry *entries[],
+			      u8 nr_pages,
+			      struct zswap_pool *pool,
+			      struct obj_cgroup *objcg)
+{
+	u8 i, store_fail_idx = 0, nr_incomp = 0;
+	size_t total_batch_comp_length = 0;
 
 	for (i = 0; i < nr_pages; ++i) {
 		struct zswap_entry *old, *entry = entries[i];
@@ -1613,11 +1623,11 @@ static bool zswap_store_pages(struct folio *folio,
 			zswap_reject_alloc_fail++;
 			/*
 			 * Entries up to this point have been stored in the
-			 * xarray. Local cleanup in 'store_pages_failed' needs
+			 * xarray. Local cleanup in 'tree_store_failed' needs
 			 * to unwind entries from [0 to @store_fail_idx).
 			 */
 			store_fail_idx = i;
-			goto store_pages_failed;
+			goto tree_store_failed;
 		}
 
 		/*
@@ -1668,7 +1678,7 @@ static bool zswap_store_pages(struct folio *folio,
 
 	return true;
 
-store_pages_failed:
+tree_store_failed:
 	/*
 	 * We only cleanup the current batch here. The cleanup of other
 	 * batches in the folio is deferred to zswap_store().
@@ -1678,6 +1688,52 @@ static bool zswap_store_pages(struct folio *folio,
 			 swp_offset(entries[i]->swpentry));
 	}
 
+	return false;
+}
+
+/*
+ * Store multiple pages in @folio, starting from the page at index @start up
+ * to the page at index @end-1, i.e. @nr_pages. Each phase of
+ * zswap_store_pages() does batch processing of @nr_pages in the folio.
+ * State unwinding is kept to a minimum as a result of the batch processing: a
+ * batch proceeds to the next phase of store processing only if it passes this
+ * stage. The batch cleanup is consolidated under the @store_pages_failed
+ * label. Errors in storing a batch result in folio level cleanup occurring in
+ * zswap_store().
+ */
+static bool zswap_store_pages(struct folio *folio,
+			      unsigned long start,
+			      unsigned long end,
+			      int nid,
+			      struct zswap_pool *pool,
+			      struct obj_cgroup *objcg)
+{
+	struct zswap_entry *entries[ZSWAP_MAX_BATCH_SIZE];
+	bool ret;
+	u8 i, nr_pages;
+
+	VM_WARN_ON_ONCE(start >= end || (end - start) > ZSWAP_MAX_BATCH_SIZE);
+
+	nr_pages = end - start;
+
+	ret = zswap_entries_cache_alloc_batch(entries, nr_pages);
+	if (unlikely(!ret))
+		return false;
+
+	zswap_init_entries(folio, start, entries, nr_pages, nid, pool, objcg);
+
+	for (i = 0; i < nr_pages; ++i) {
+		if (!zswap_compress(folio, start + i, entries[i], pool))
+			goto store_pages_failed;
+	}
+
+	ret = zswap_tree_stores(folio, entries, nr_pages, pool, objcg);
+	if (unlikely(!ret))
+		goto store_pages_failed;
+
+	return true;
+
+store_pages_failed:
 	for (i = 0; i < nr_pages; ++i) {
 		if (zs_handle_is_allocated(&entries[i]->handle))
 			zs_free(pool->zs_pool, &entries[i]->handle);
-- 
2.39.5


