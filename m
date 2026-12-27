Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 476CE606A320
	for <linux-mm@archiver.kernel.org>; Sun, 27 Dec 2026 11:22:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dc+a4x2R
Received: by kanga.kvack.org (Postfix)
	id 7DF196B05C4; Sun, 27 Dec 2026 06:22:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7B7156B05C6; Sun, 27 Dec 2026 06:22:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6CC5D6B05C7; Sun, 27 Dec 2026 06:22:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 480626B05C4
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 06:22:46 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id B55FC140381
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 11:22:45 +0000 (UTC)
X-FDA: 85589525490.28.8471E14
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	by imf26.hostedemail.com (Postfix) with ESMTP id E92C0140013
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 11:22:43 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=dc+a4x2R;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf26.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.44 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798370564;
	b=D9lkGI/wHV5oz94EKzblsy38qZODKQYnTNvrcpfQjkZV8A9DUNZMvYCw1mkJTPzDu+9g4d
	qnMEOUGpnEp9fiwgUaVqPKqYItPNaQnYcy/iJgggUwDH95O6lwYNrb1EJYdfLfkL/ASG0R
	slW1xWqBN8ZTPfPKLdegrNmzbSWyJTc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798370564;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cT3YqimmrJPPyY5DV5FrSLRih4Tvn8zszBTca1pcStU=;
	b=MtIFaElFz57KMPlYCHVCzBVsiS4yft1slhbHxHAcuqJLUY95GKK1sA27MOlOjRS2SLa5PE
	W4yzRSMs7NU/unm+wVzElGo8jVXRnUsPDJtL9EEzmEZavzl7cUPXX8iJDI/D23wEJy7dnE
	d+OG+OtGn0imz+PBz3ExABQ78EFs/do=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=dc+a4x2R;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf26.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.44 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1a2761c69fbso8948301c88.0
        for <linux-mm@kvack.org>; Sun, 27 Dec 2026 03:22:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798370563; x=1798975363; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cT3YqimmrJPPyY5DV5FrSLRih4Tvn8zszBTca1pcStU=;
        b=dc+a4x2RRklWuBPKhQ2c6YTug4a+cwAiFRQjbZWKJBEpYWWQuZb2EpI2czk6THDGWS
         EMPKnJYqiVENYybZvdMGPLnEMpC4mIRrwZAO4CHQe8KpSMOUHiQ+5LOATCEkgEyNiEL5
         TsEi4P7JlFQJCHrv7QDsHxcZGuah1151F3WD1hjJJyRd3HHTxoKpD8tEH74HrX1MhPdj
         dBN3d8XkiZ/i59vxq3TTJmIWycG9Xgv9U9Wo9q/fbdWhWeoxqDI5POx7W84vQMBvZgpj
         S2v4sD2z0R3BjeqGJqua9DeyMj+1tXS9cTG5wGxlZ0YsbeVNkFvZtYkPAbMSdyffkhtE
         OJxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798370563; x=1798975363;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cT3YqimmrJPPyY5DV5FrSLRih4Tvn8zszBTca1pcStU=;
        b=feGiTyb1H2iFpA7A6PI0kD5Xr7xcMcHozlODaLLohIJ4aXkz5SN2SSoFFY/EscgiLn
         swNnxWcmEv/3gZEiEYQFUzDIELjTCvnGpny01sxRtr7Y/fHvF3phmGAnqkFizcqI/e8h
         S9xD1CfgSK6m3tLq7PBza30EB9fQJJ4q4Pl6cY5nUU0j6gz2PdsW305g6YWKFjTyz7XS
         4SJIyztcEgNfcdYwVe3dl6N/P2xIgG0zBpE8VyfhZdDYwloQXjPIb9qmgF5Xs2afd+07
         ZXVYN1P38/ykG7cen33RsXdli+HkQzTgPqsQOjHp8U++Ahe9LdjODU5wHGBxxMjgfR8X
         pRUg==
X-Forwarded-Encrypted: i=1; AL+hErGjIAkPwqNzs5RIO5VOQxmvYaNziTWixPC55fQVvM+wWDSB94yalg0xEVdLUNzgRV0icT7M9S3S7Q==@kvack.org
X-Gm-Message-State: AB4q+uHMRsZ4g3mSSw3SyE8PqYQ08zTWto71Ti7/kz439oVWXWscte6f
	uGvXL+VF0+teVLsCNMmHKqyPwvYrNQ1xbJXDNwovt177h6YN7ahce90L
X-Gm-Gg: AZFdTZfkLLV9nx0RqcumB+AMmDOSpr0zbi8Au0eTCfS2e/Y2ePJwyrEG58l9V5rq82s
	T3MDAgu+M9ZwUaptJWcwsPnfGGlF9puAK6s7w14VU4PlwboefgV4WdKjfGrA49LLOh6/wsRCaT2
	DIi0iow36gOjL1QMCWVfcgHWWi7lQ0CpGSGbSKhNbxWmmZZMV7lXv/cfJBYTNlmN8tmaqy7B/fU
	csZ28YnRLfzh+ibWhH7elvQdtE2gW7cJnYaVZ/kx1XkZ058yuK7jIoi9YHcKEnVDAPtx5aZV5tE
	e6Zm8GiO8qJSTq6NSGHBLigZx/EdjsOxb3Mxp2U0IQbJyxodTHSamJBp6h2nxlvBtJll2NuUjSB
	EmusqWUPVoVSQxCL1TJ0PoBg8MbO0i1eMUhQXJmaRvY0fhQVzhSf8bAs7eQuc+P61GZF6a9qJA/
	auZC+G29TVgpFzopEN0ICCQj5TPDRra8XrgOQ8zXxtAaFrSbY1qLBFAiRqbIln2TCYrwryJwxzv
	YvnAeZaQqV0qGz5rc54w9MU5vayyjSU6qjL/RwLj1akA5fxj6FmcB9dsgB+bceQ4mXHRPLJzRTI
	HJ/aDqs0INHKLImkEdr3l6VrKYIQmAAzw7JCOWxPDGE9MoUww5VIDT5yWOsV0sQ=
X-Received: by 2002:a05:701a:6952:20b0:196:e2d0:129 with SMTP id a92af1059eb24-1c9b28bb8c2mr15636648c88.2.1798370562567;
        Sun, 27 Dec 2026 03:22:42 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm74371157c88.1.2026.12.27.03.22.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 03:22:41 -0800 (PST)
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
Subject: [PATCH v9 03/10] mm: zswap: Store large folios in batches
Date: Sun, 27 Dec 2026 03:22:18 -0800
Message-Id: <20261227112225.32140-4-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261227112225.32140-1-kanchanapsridhar2026@gmail.com>
References: <20261227112225.32140-1-kanchanapsridhar2026@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 618wssrp751k61uqcn6qjeg49fzgysms
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: E92C0140013
X-Rspamd-Server: rspam07
X-HE-Tag: 1798370563-100132
X-HE-Meta: U2FsdGVkX1+gUFkyxGZQs//Z2YNN8SywOw0Qs/RtIgP6ECGLpiLpMMKosFG9AIc/UgJRbEsdWcrPIVhhfZLdkRVlFl9h60DlM5AU/eN68v8eQuas3AXW5W0yUdJuZAIaB1x12lQi7AXXnYwBf7NIshiI0dhhH8HpbNiPJgiWBj1/5noklOVJWvz5XouieyoTr4NyfBmEkxN/byNwBN6ocdp4OmfCV4F0yJKYdy6PxwFTv9CFS4coLOr4Psn/wVuCR8tjukiNWvsarF4n/weECIgpKgInRpTZK6WBJR14cId4z4WXJltP/Dprap4/UEnNw4VVNRwBt/xVcq0lqLfOjepQp2842faBNNi2im3qv1lYO8dBsRjfKr7xZjABxMbK357bEb7dXnRePCMJjXSpY1CaKzpDyybT7pCv5/hDBdB0OShXsHgB8vM0Lxjm6c9JzbShtsrpJkc28q0xuDEdhLLfEbTPWnXbQ31wmx54OEuT7IMUGeeFWQCHkCJjK6ia/sthanURzHzq0Jog5hGKAVYyWSxp7jT9tM9F7KDEIgKED38g4l1uS3HVzTttTqcAGY0Dw0+0/tYXHQqVdQd4TAft2FXRnYeMiJp2FZMsdPogrXb4wnF4J7BbCWLCOS6pLQyY5T/d8O7Vq4/9D0cAhtmGlacPRJ1Y3bmT9vf6ATppVLyx3r7CX46POXbe19lBotOH3MpcPxmuuZDzamaG3G8YToaw/j83Nxa1hCuZiBxH9TpT4ru9N2MAkavFSFFNwyVcHWbIsr1Z7RsOXpfx4SJUSeG1OzsSPtcwmOEo0+sxI8rjG1LDMkILULr6A9rGwFcyq0SZTuSG38CCM3H0UXY58hLG9i6IUva/N10E5a+VfkZEs0zs/dmFZpiFMiDaeo0/GHD0pE1xP6Z2EBCksGom5vj+Waeh6dm9By5+2h+kKhs0gGLK9SBMQ0sjsekBhfGafXWzClwCa+OClaA
 UHyH77IQ
 t59SODxHIYbD6hSsYKR1ukh6puH0naV5fFqxO7s3mOkAheia8WCNdQ2Kwqxz51mZZ6BRewr2xDGykznH8t1Bp0i/o7AbUhNBTHTmQ91OuDKo5k9VQV8lWnduRRsIJ4WwpORlQCve1PNdupjhjfD1CZReIoDVXkyI+xnE8ufDJAJFE7rB105Q7EQ5qShBRdC9O1qWtnKe+1oL9CsOh5T29doqoPX5ebH5mVvbOReE6oTKCdcud+tqhgyJ2Gn9C7KVT45n51UNxVFDHN82LL1hvuwGFuW7Ch2UvXI4V9kSQoC9Phwp/fdOo6zxNUyU89TYZ7gaCtd0HZfBXZrFCuNliB17EbHVGTyA6GPzuMK8wFrh/HjXCA+7cTCUL4dwc0LUCKlA7ajknKVGjDjOa7kxXexOgTrJoW/Eg0hu7goZu8xhU3VTes2j5jIE7jJnLA7KYKcUbT92X8KY80bttyRMOGhAftaeucS645GPMeAkc+47cbrbumQUpNDmpeKqlUNoFlO5BVlLndZWzw3OPr6CmIGmNbi+7zuuXlD7LARL50E5yzZ3H2FYhqFtty9w5fqaVntPszQut3PdKLyk5OVnvGAI1SEsyWFwBGWgnpeaPVCki8BH3ysF3cL2yEzHen0oAXn9DvRI2KWKwdr3gn4dPKX2wzg==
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

Obtain the nid once to use during each batch store of a large folio.

Performance validation with LZ4 on Intel Sapphire Rapids (96 cores):
====================================================================

 ------------------------------------------------------------------
        Kernel Build, allmodconfig, -j 94, LZ4 zswap compressor
                   mTHP enabled: 32k/64k/128k/2048k
 ------------------------------------------------------------------
                                  before           after
 ------------------------------------------------------------------
 real (s)                        1010.40         1035.82
 sys  (s)                       51518.24        53686.77
 user (s)                       35403.20        35630.33
 zswpout                       906990011       925089094
 zswpin                        576299863       594526209
 pgmajfault                    573592856       591823594
 zswpwb                                0               0
 high_events                     6238493         6464675
 mTHP_zswpout:
  32k                            1299684         1302661
  64k                            1008865         1009753
  128k                           1015152         1019156
  2048k                           450040          440404
 2048kB-swpout-fallback           124260          134138
 32k/64k/128k-swpout-fallback          0               0
 mTHP-zswpout-%                   31.91%          30.77%
 ------------------------------------------------------------------

Signed-off-by: Kanchana P Sridhar <kanchana.p.sridhar@intel.com>
Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
---
 mm/zswap.c | 231 ++++++++++++++++++++++++++++++++++-------------------
 1 file changed, 149 insertions(+), 82 deletions(-)

diff --git a/mm/zswap.c b/mm/zswap.c
index 8b1ec698b894..bea3775e2489 100644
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
@@ -227,7 +232,7 @@ static_assert(MAX_NUMNODES <= S16_MAX);
 
 /*
  * No RCU section is needed around the returned pointer: a stored entry pins
- * its pool via percpu_ref (taken in zswap_store_page()), so the id cannot be
+ * its pool via percpu_ref (taken in zswap_store_pages()), so the id cannot be
  * reused under us.  Callers WARN and handle a NULL from a corrupt pool_idx.
  */
 static struct zswap_pool *zswap_entry_pool(struct zswap_entry *entry)
@@ -761,20 +766,37 @@ void zswap_memcg_offline_cleanup(struct mem_cgroup *memcg)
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
+static bool zswap_entries_cache_alloc_batch(struct zswap_entry *entries[], u8 nr_pages)
 {
-	kmem_cache_free(zswap_entry_cache, entry);
+	u8 i;
+
+	for (i = 0; i < nr_pages; ++i) {
+		entries[i] = kmem_cache_alloc(zswap_entry_cache, GFP_KERNEL);
+
+		if (unlikely(!entries[i])) {
+			zswap_reject_kmemcache_fail++;
+			zswap_entries_cache_free_batch(entries, i);
+			return false;
+		}
+	}
+
+	for (i = 0; i < nr_pages; ++i)
+		zs_handle_init(&entries[i]->handle);
+
+	return true;
 }
 
 /*
@@ -1531,100 +1553,136 @@ static void shrink_worker(struct work_struct *w)
 * main API
 **********************************/
 
-static bool zswap_store_page(struct folio *folio, long index,
-			     struct obj_cgroup *objcg,
-			     struct zswap_pool *pool)
+/*
+ * Store multiple pages in @folio, starting from the page at index @start up
+ * to the page at index @end-1.
+ */
+static bool zswap_store_pages(struct folio *folio,
+			      unsigned long start,
+			      unsigned long end,
+			      int nid,
+			      struct zswap_pool *pool,
+			      struct obj_cgroup *objcg)
 {
-	swp_entry_t page_swpentry = folio_swap_entry(folio, index);
-	struct zswap_entry *entry, *old;
+	struct zswap_entry *entries[ZSWAP_MAX_BATCH_SIZE];
+	u8 i, nr_pages, store_fail_idx = 0;
+	bool ret;
 
-	/* allocate entry */
-	entry = zswap_entry_cache_alloc(GFP_KERNEL);
-	if (!entry) {
-		zswap_reject_kmemcache_fail++;
-		return false;
-	}
+	VM_WARN_ON_ONCE(start >= end || (end - start) > ZSWAP_MAX_BATCH_SIZE);
 
-	if (!zswap_compress(folio, index, entry, pool))
-		goto compress_failed;
+	nr_pages = end - start;
+
+	ret = zswap_entries_cache_alloc_batch(entries, nr_pages);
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
+	for (i = 0; i < nr_pages; ++i) {
+		/*
+		 * Set pool_idx before the xa_store() below publishes the entry, or a
+		 * concurrent reader could resolve a stale pool_idx left by slab reuse
+		 * to an unrelated live pool.
+		 */
+		entries[i]->pool_idx = pool->idx;
+		entries[i]->swpentry = folio_swap_entry(folio, start + i);
+		entries[i]->objcg = objcg;
+		entries[i]->referenced = true;
+		entries[i]->nid = nid;
+		INIT_LIST_HEAD(&entries[i]->lru);
+	}
 
-		WARN_ONCE(err != -ENOMEM, "unexpected xarray error: %d\n", err);
-		zswap_reject_alloc_fail++;
-		goto store_failed;
+	for (i = 0; i < nr_pages; ++i) {
+		if (!zswap_compress(folio, start + i, entries[i], pool))
+			goto store_pages_failed;
 	}
 
-	/*
-	 * We may have had an existing entry that became stale when
-	 * the folio was redirtied and now the new version is being
-	 * swapped out. Get rid of the old.
-	 */
-	if (old)
-		zswap_entry_free(old);
+	for (i = 0; i < nr_pages; ++i) {
+		struct zswap_entry *old, *entry = entries[i];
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
+		if (entry->length == PAGE_SIZE)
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
+	for (i = store_fail_idx; i < nr_pages; ++i) {
+		if (zs_handle_is_allocated(&entries[i]->handle))
+			zs_free(pool->zs_pool, &entries[i]->handle);
+	}
+
+	zswap_entries_cache_free_batch(&entries[store_fail_idx],
+				       nr_pages - store_fail_idx);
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
+	int nid = folio_nid(folio);
+	unsigned long start, end;
 	struct zswap_pool *pool;
 	bool ret = false;
-	long index;
 
 	VM_WARN_ON_ONCE(!folio_test_locked(folio));
 	VM_WARN_ON_ONCE(!folio_test_swapcache(folio));
@@ -1658,8 +1716,17 @@ bool zswap_store(struct folio *folio)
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
+		ret = zswap_store_pages(folio, start, end, nid, pool, objcg);
+
+		if (unlikely(!ret))
 			goto put_pool;
 	}
 
-- 
2.39.5


