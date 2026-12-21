Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6CF2A606A333
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 06:43:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FPmZBIrp
Received: by kanga.kvack.org (Postfix)
	id 6E0106B05C0; Mon, 21 Dec 2026 01:43:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6B7476B05C1; Mon, 21 Dec 2026 01:43:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5A6BC6B05C2; Mon, 21 Dec 2026 01:43:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 2ED946B05C0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 01:43:11 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 98405121394
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 06:43:05 +0000 (UTC)
X-FDA: 85567047930.02.A7D473B
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	by imf23.hostedemail.com (Postfix) with ESMTP id BE1FD14000E
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 06:43:03 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=FPmZBIrp;
	spf=pass (imf23.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.180 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797835383;
	b=wJK91LsgfcGojZGdnFABeeRg59H44cjrDkQkgnGVtXz4EYz0c78Fei5VsWLORwyM9iYIqB
	01UqiX9UxdUFcpp2FGM0aSbUvElb0F+b83m3nir9GkiQJHJnc2fimhCYsHt3aaA6Go6E0D
	zUnHU5q/heCEWSsfU3nn2zqhAxJ1tq8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797835383;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4OGLLSoFgOixMo/H+NbcdTqgdRH7AAGKXAYuOuAXIug=;
	b=HBM/DA+odg/0n1bcY3WigBTtj2G+4WTnwr7zj6z6Z2tEyi9jhIUANLAcX0j1893oq59Dcj
	HApr7PWXTnaSjO5Uvu8RmT7iMadiDKLH/+6o7uFlJE+PArMdGW5iNJvxiLuCpd9/Cph7J+
	29f88pDcUjwUrQlW5l/UzU+gduSQFgE=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=FPmZBIrp;
	spf=pass (imf23.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.180 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-387486ad5abso6967043eec.0
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 22:43:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797835382; x=1798440182; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4OGLLSoFgOixMo/H+NbcdTqgdRH7AAGKXAYuOuAXIug=;
        b=FPmZBIrpRKvT/FHCWpdoa7zgQidybKVZTfwiMA2ifp8KNfR3qPGq6jwZBcbx449Je9
         qoKvVc1RrYiYX0DH6NOAoYcZHpe2pEvJlI+pYqubUtQR0M3qign3JOZhSQfm9BsXhOG1
         FZBxkrksTEqgch9xK9B2bQdXMADteadhRlppT8JRy9w8K6UY21k+pIIW4XQj310n8YXg
         bqYKINU5opuj/UVRnSYtl68LSUCf6xpiWy4IVrS9F055/9Qaeco31A4dAGV2iY7vE31w
         egPXbaXblZ9SNILirKCOwthZfv3zobNBMzqQhsXYqqup8OQMNWbk0nk+BitCzj7e0dwi
         wqHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835382; x=1798440182;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4OGLLSoFgOixMo/H+NbcdTqgdRH7AAGKXAYuOuAXIug=;
        b=xOu9JBMBTSOFPgdVc51XpyZE+QQuhJJ6cecSAfBOYKQ4l3MZYMKJO9y8z/NT4piMIA
         s+oY0WekWV15cv/iX69un8r5x3k8y1mWXjEF3NK3JtIz6RnKq40vhUQZiufEOPdMsHLv
         pWdvt/0rVDIdjzW86EkBOVfJpiiQUIgVWeGjMB4EGKcT9GcxW1sTarN8Mj6+JGPrx2SF
         8UoSgFQwS1U5Xp1MTHBCocKIG2Z1b4Qf9mKcsmerptEvx0vpgnIQYP4ARGpEKpBlLc0y
         JB1reFQTFOLmAQHz912etolxzOmOmpK1616tzgszUGA34igTwY4XU/DyQELkLGkK3FYJ
         WmHA==
X-Forwarded-Encrypted: i=1; AL+hErEw2Yw0Gjluo0UZ+68eBNrRG3RC5OhLIxcpi0VpVk21zOT4yG2x3x3i8iPORC+jN/XQ+6Lw6WmG7w==@kvack.org
X-Gm-Message-State: AB4q+uEGJK1iINuUweXJ8CobxvbV7oAfstzbRIY+v+Z9ENMZYF38Cm7k
	nfucftturJiCFSzv/IG4rU5BiQRmalclQ5OmjOSNEKW+CL3SHggNt56O
X-Gm-Gg: AZFdTZfzF1c4CXoiLx9avxE4cVRQ6s29VfJNgXJ34O96dNR7KyBkcVMB9D/KNJ59J9n
	nEKBVwDvGVKnDcu452vpapwL5JintHg+HvePKcbHUOLHeVb7tGWzLEHRrtLlU3fFh4K1O6khdrm
	q4wqv4rOGT7zqkOoQ7jCGYytoqMJ06KQ5cBxZyqXwmqolaWjtZ/qBoRBxadmXtdUzczIwHaue0A
	290K/1Li2fuimz7dmSvyM0Y0z+1oSjYA9BarJ8jMnDxPuIdUOKyAoKbcquGPWDb9yw6ymNkDTS9
	RwOIcsuaidmbey2O23qYHLcyJUvcv2++Y3ZHv0udnPPWCZO1I5j95FrvhsbarxeZA70C5RFx6+D
	jB+5MQgwzNwwnCArXWa65KtsWy9OAE9bYRseWoIMWQ4w98rFv+U3jhjpZCUKNeFKUHWXuNTJ7GV
	4YFq2XdWyQtrctZ4nQKlJSxt3vDxD1M7wiJViO0Vg0V70eytkAQ9xAg9zsN5YNJs6+6KfZrCvd7
	zpHg3TKwenMkJYmcUH1t/cCd2UFozGC8CjPN/t9gRuFiNglrJxCL+8uxK61VCnJIJZYbTnDwVT1
	KYPq/hYvvCnUhGWizzjNf0JqiGWP1/YdciyEBZXmnx/65Nf9/kumvv1bTgR45GE=
X-Received: by 2002:a05:693c:41d4:10b0:38a:ac63:84a with SMTP id 5a478bee46e88-38aac630ac2mr3708567eec.30.1797835382492;
        Sun, 20 Dec 2026 22:43:02 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a300527sm23283106eec.6.2026.12.20.22.43.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:43:01 -0800 (PST)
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
Subject: [PATCH v8 05/10] mm: zswap: Batched entry initialization and xarray stores
Date: Sun, 20 Dec 2026 22:42:33 -0800
Message-Id: <20261221064238.7333-6-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com>
References: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: BE1FD14000E
X-Rspam-User:
X-Stat-Signature: kx9je7deaksu6pq6drg7bncoqyatfj1t
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797835383-482575
X-HE-Meta: U2FsdGVkX19g4fGqjjc4N651bcXqFlfTCPW1H6iZib4ZvFpWE9dIPbmu4KmB9qrT0RWDX7ou8/ss40Fk1a0TeD1FoVgWrnsPLEzmPJ7pYwNsHdNiWn7UnBmDYp1PTBt3oFKrLiRKll6vDc9S1eRkCvp6P8yA3xZZ4m0EY3Sypyp8qcguOFWURA6XbR33FvodPj+PR2TzgzMM/A3D69GE2T5xHKjDz8/621RPiqbSe3avRmIJC9e9ALGe2/v+MeB8Ch6VCSErJnUCeBZKleQqLn50foE+lwR1z8hLVzdcFMREYjl1S8Y5bOB+Uwk7uONl+fON2jBBKgcoTMKIWLOHILV2Sqqaa1JIuBJ3ZzVa7YVB/IwkYKSi1GC/ORKczesatfn02KQ2eGkd0ARdlHYJVSamWhi+kVSGIABr2eyu/R3NOHOp4brlwCaHTX1oVR+WUZlPpCUZG3mfh+aZokE+/ACfjZkVznJmoiNfJvhqikXcEOjkb4sqKXFdwlBsIdngYV07n7q3olFQ5q7pOaURi2kStagl/XMvV5IdqpQvZZSvxIsaHFcsIPn+VTFatL4Jvb3iN4rA64Va1K0js6Gc61B434JQpJn8599VA8jFEf3VCsVbE1KfB9PdU/yLDBV+x8IG91q9GBgh7UMkYnzrpf65eW8OSGqiSNtppij5K082seKtzPa5A8Xo26GQMZUVTi1NbS9QOUgK7vh+M54pm01k5oUZTkc2nwJ2hP466LIPm3RwAzkwfDKmNn27lnKRqEaaEYNkNFqFKCdd0WojT25XMIbi4lQ1mZqMxrk8tHYVONPFKuvGuc+12qDZIo+Z/t+7p+c5kERuu37+MkwdhkmRew0YiIeMzwpCMzIKuhIbQ+No4WBfwV/XBscJHFEANor6hKK7Ji8TFiOkFnGzgGYKseTzUH7cCrSC8dlBWzREv4PAZHPxcfoP+18bln93jpTcmV8qgEn2vIDQFOV
 7/0mMRDa
 NzESd6FKD+ryDmyHKHUCl92Sj7rTHnU6qsHOr1Bk1kogQPdxvLGR7Ja5u8UqAyDu6VpKrvBg5Hbsl3y++kwojSouocqwWw8T1krN7ArqTYTF72YZwB9hzBZOKMkrUYy/A1yYPN1y9hpmIuT/Rchz7LZqf75IKi7wr/nE1fctSio8V1kJI8Wl30zitQrJl4y0n+WqiU3GF8EfbxqFSsAOaQAj/86oXuSDAOh1VxhTDPZz4dV0ZPz8myP1U26OExJ3Zox0vRqL7wylkjnCkbF74/5G4aHYONJuyA478OJV43mkxqGhNZarVIbuMY7WfQf9NfDae7G43wE1vt3vxghh9GF/h9LsF6zvXSUlwgU2RPPFwWUDcugEOfmKrviaVoUk6tkBsC2qV4kbdUw05EYKaOR3VwbHOI5o8C1EUvWMyTztyzyBEFVMfsCQr0K9Zog6KlPnp8pTvssu/68/++luZCvVOiqxiNRq5JSIGy3x3iQ+V56c6MIyk/ZpzVGAaUVTYDIcm0Y2Vl09yVpWiBdWHoisstuEWzCab79QSDYr403ryYJ/6IgSsHqdNOICO0SV8o9otOW9ikCnVoCAOwKKmRQx0A9ITy0xQ31Dd5M7Fm6n44HJpyT4P4g55JC9Gw7o7JcND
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

 -------------------------------------------------
                         before          after
 -------------------------------------------------
 Workload metrics (Average across 10 iterations):

 Sys time (sec)      3,731.5372     3,710.4901
 CoV Sys time             0.63%	         0.69%
 Throughput (KB/s)       63,260	        63,705
 CoV Throughput           0.71%	         0.86%
 -------------------------------------------------

 CoV (Variance):
   Coefficient of variation (relative standard deviation) measures
   spread relative to the mean rather than statistical variance.

Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
---
 mm/zswap.c | 126 +++++++++++++++++++++++++++++++++++++----------------
 1 file changed, 88 insertions(+), 38 deletions(-)

diff --git a/mm/zswap.c b/mm/zswap.c
index e16a1dec7c1b..69faa4dfa81d 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -1561,56 +1561,60 @@ static void shrink_worker(struct work_struct *w)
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
-	VM_WARN_ON_ONCE(start >= end || (end - start) > ZSWAP_MAX_BATCH_SIZE);
-
-	zc->nr_pages = end - start;
-	zc->folio_start = start;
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
+ * zswap_tree_stores() stores the batch entries in xarray and locally aggregates
+ * statistics for the batch. Once all entries are stored successfully, it does
+ * objcg zswap charging, objcg/pool referencing and zswap atomic counter
+ * increments for the batch in one bulk operation. Finally, the batch entries
+ * are added to the zswap LRU list. If an error occurs during xa_store(),
+ * localized state unwinding is done to erase prior batch entries from the
+ * xarray. Remaining batch cleanup occurs in zswap_store_pages(), and folio
+ * cleanup in zswap_store().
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
@@ -1622,11 +1626,11 @@ static bool zswap_store_pages(struct zswap_store_context *zc,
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
@@ -1677,7 +1681,7 @@ static bool zswap_store_pages(struct zswap_store_context *zc,
 
 	return true;
 
-store_pages_failed:
+tree_store_failed:
 	/*
 	 * We only cleanup the current batch here. The cleanup of other
 	 * batches in the folio is deferred to zswap_store().
@@ -1687,6 +1691,52 @@ static bool zswap_store_pages(struct zswap_store_context *zc,
 			 swp_offset(zc->entries[i]->swpentry));
 	}
 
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
+	VM_WARN_ON_ONCE(start >= end || (end - start) > ZSWAP_MAX_BATCH_SIZE);
+
+	zc->nr_pages = end - start;
+	zc->folio_start = start;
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
+	if (unlikely(!ret))
+		goto store_pages_failed;
+
+	return true;
+
+store_pages_failed:
 	for (i = 0; i < zc->nr_pages; ++i) {
 		if (zs_handle_is_allocated(&zc->entries[i]->handle))
 			zs_free(pool->zs_pool, &zc->entries[i]->handle);
-- 
2.39.5


