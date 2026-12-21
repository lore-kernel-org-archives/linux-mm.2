Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EA2BF606A686
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 06:43:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nXjgJ4CH
Received: by kanga.kvack.org (Postfix)
	id D95D66B05BA; Mon, 21 Dec 2026 01:42:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D6DC16B05BB; Mon, 21 Dec 2026 01:42:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C5C9D6B05BC; Mon, 21 Dec 2026 01:42:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 9825B6B05BA
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 01:42:56 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 87D981A03F0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 06:42:52 +0000 (UTC)
X-FDA: 85567047384.10.4DF0104
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	by imf12.hostedemail.com (Postfix) with ESMTP id B8F1E40009
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 06:42:50 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=nXjgJ4CH;
	spf=pass (imf12.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.178 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797835370;
	b=1LmpeqASfi5KJuGyLUcyqYWMb3Iv3A/E7RNny1tnTaIn6mClHt9I7lA1tuxZlGWOA3fIqf
	3PMx92QI6ZHX1x+7WPwtRcyTjmMA1MUmsy88fp8lc9ECM6EuDvh+arIPrnltPff+Gl5N2t
	Mm6T8sUcfFTksJ37csjQHiWbfg6By3g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797835370;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=35w2Ig6+XjeJdIYdoagrM/3Famiod0pzyZ0TiiU83jM=;
	b=nGYK9NHqVF0iitFlJszGp9IS/Li6WTIZuqsLUJnYcACqn4ruYZMIa7+2mqTZWzaN0Ij77j
	ER+6EAuvC+iu+fkCu8sHwz67zltSJXMV/we9yoCNXPPv5OwIZjHNU7HmVhrpsCr+5fpY9U
	3xU5AChdv4g2bjLSp3io+BJotQk96yE=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=nXjgJ4CH;
	spf=pass (imf12.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.178 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38ab8092b33so1227608eec.1
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 22:42:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797835369; x=1798440169; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=35w2Ig6+XjeJdIYdoagrM/3Famiod0pzyZ0TiiU83jM=;
        b=nXjgJ4CHo/4HhiusJD9gApU2plnLHDlGSoE+CgRpzcUx64zgjRlYuU+ricBMh1p4CL
         aAvq8KLTdGyfkRjYnK9ewUd1/ZoNHzYpcFISSbDK0pHeHufzJXST7aQoj19mWRYd5vwB
         3SIyWSfbFHMeiZkSvILjxVAZ7kX3mEkqS9XZQZs5ZIMIkIMx6NCOKLHqhfjIRtZL1lju
         7NtHyqYuNvPxxnaNtAFqkUAaJxp+7RefN+PtvQ20eyqbNWIJFS1SU6oP4slXFz4OSslT
         k2QJa/1K54FeI6YQp7o3eX2eUnZv9/Fyiw+1WZz0R8wdu7AazCysH8FYb9nq08CqXIls
         1rsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835369; x=1798440169;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=35w2Ig6+XjeJdIYdoagrM/3Famiod0pzyZ0TiiU83jM=;
        b=Hew8lbKAj8A3fveEklkGkofFT+u/QsxDqEFHUn1PJ6MXttR5+cUc5NkVHQz3D8saqm
         IckYmkNprNukuvUI4tOVE532raqZZB8ltMouKJdStebcA4jwFfp6LW8k6Pu9TMGVdbhY
         EqFEdDB1+VCi1x/okj1jgPI4saoTZJi1BCGDigIjwSVFCAM/i7H5KdzqGR8VClexLucO
         uu9HwT6A+I2vd6Dzcnd5OxQjrfERMscA5JB405iDzTdvIobTUEaOLVAAoBf7omV8Kiem
         gn5WL8bsiAI+lAfHQH7oYjOgV6frS2aroeDoI3n6M2U7H+fum9LJgPXl1o9q7xLbA68L
         qHTg==
X-Forwarded-Encrypted: i=1; AL+hErEovqtS3wO+qjt/e32f5dTd7U1sSKYseEbV/7mtLpeJTMdrpbGsMO4f/p3P7CHJ+G+e6GGdguyg3A==@kvack.org
X-Gm-Message-State: AB4q+uGb/RMWpaGBv3weH3ZH1sA2SFXdXeJiFKqprMtctN4ui6Nz6uZ9
	kyIz1GoydMvbJidjQz1MD13X9DnvgFZkOPvmjmUWuxpp2IG2REip/B+a
X-Gm-Gg: AZFdTZdzkEIYcvb2RJO9OT7/56r22pmL9a5VDXqX/c7pphevu06kiuCCp1W9ZB55gwl
	ZxlTAikxUeSAc3LuoK0meK72f0HiwcRbbCXG0zQFLc19RtBqb2SCC+IFJ4sWEMCASYgVdFq1ihf
	s6Huv5V6oJark0Di0yP8F0JgnMrq6pKtER61xfEh9Q1GjaLz/cPrs1k/mNo+mH4s8dY+Uw1+eMl
	XbTmxC93vxmCu4N0QZQzB7QCWo4XPJlIefE+g/Kg8biOsFgkonZ50Cr/JSIVR1z5tm6bXUHOxe2
	EJW74HXWkXCBUOO2SfqVE7LioflviDljJP2sAqH207/xi4zmo9ArDSz8SSxTBk+EzTp3eLSU1ys
	xr/p2GyZklS3SisSFBVaDSac+g+E7YYC/ggoqEmG+aBV89csB4LmN7qUjeyDuPIK+D1GWLxf+Rf
	w/7vLktajyE22t/FuNYpSgm5CMFoTQCKQ2W3fFK7vSX+grSpXCWOBiT6Jdc3FnjhGnAPfjDHY3S
	O+UH8B6jQGAnSk+vB5q0w7QN0IJEPZ7Rj3cApcJD91fMkOl37Vyne65cc19RxCCIxYvQBAYdXB8
	tzD64/dqk+0RyRSewzmhQDrCssNJ90k6VkiQJHiKWspr/d7idZoOke6kiS70+nA=
X-Received: by 2002:a05:7300:3b05:b0:38a:c3f9:59ee with SMTP id 5a478bee46e88-38ac3f960b3mr2197176eec.23.1797835369363;
        Sun, 20 Dec 2026 22:42:49 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a300527sm23283106eec.6.2026.12.20.22.42.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:42:48 -0800 (PST)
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
Subject: [PATCH v8 03/10] mm: zswap: Store large folios in batches
Date: Sun, 20 Dec 2026 22:42:31 -0800
Message-Id: <20261221064238.7333-4-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com>
References: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: tuh9spnaqwwqk47ibethsbr6yo3huoix
X-Rspam-User:
X-Rspamd-Queue-Id: B8F1E40009
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797835370-502420
X-HE-Meta: U2FsdGVkX19vgqBHNh5JVm6oN5ugNaFPgc46QEGXpMloN8HVbUp+qBi8O8dbWsB+IoHUumFtMNSm0KfxllmzM6/We2fj+kPxkgE+otVItpm+bEWQeCkx3KfTcqnHPX0/vwMS2J9qMn1H4tmVh2zaBSfWcau0jaC7gD1mzX2YNbTSWCqN3p62OKzdyKgDff9fF461DO6EjvSpn6mh0kt3fNL/PimlOPS9vxG/IqyPNEnSUa7o/OEn6b5aCTF04DvLiggdFAvnFfikC0zeEvr1gih/dWMxA7svyqoBs9p+0WEHD7aeem8KfjpPU9+YPi/i6JZ9jQYjrvgURr1fEjOwK4+8u2IsblH1/hPbq+PsIrEinPswj7mdB3oO+DgDtmX7D6VcGVNnT/ugCF/hv8MRPgjk2/3afvUh0TQmxaDnOIbKd6VQervx2Eqw2Cj8wrSWL5dlYjmjV1I2DDU14BL4U5a7Ke0+YRLsl4FS1DK1T/I5yvcXYzPeUKokE47Vm0fTm/ixejZzgTn/YHyapwm9f7TPDyqPkghcbhyiTNRMTwEgSUa7NPZop4ktg5PDcZFIxF5cFIrA8pSZz/H/g1yqYxIEmN+3RqxfUeeFEAL7bR9McccVjF/QEUyQwz6J7HikbAxQeW/Oa3OAFnPxYasunFEkoKEBn79M19NogH/VcMRNPabp6imraW7t8JXnvytAyCAutJM/hdL4Dy3g6IAFAVDJrbXQPvL93iX+mTpj5rwZOfPIPjyYP23cCQLWcXvVWDNOmNFjGnAeUC0/kdgBf1kpxgncTO6NSIcHPrMm6pphZks3CqxuhzRQ8BF1XVlBGytQ9GoIBBNVDmIs4kP8xqHI3zh2sY0VzAhWqJso1WLuUFfz6bE7dxH0wSGLMqp34QZZBc+jPKy9FJSQypUKu1z/Zt5nCwWpKaQn57uv5GrQk52C3PcoUsDPMIZD1gmR9oDSdVrR3DfQgGnAzty
 L3abxGdK
 +9zvV9H1YdYOH+rBB/7Q4rvClTBMitShl/z3YN+WQhh1ir9SqntmbHQRlPllrKjHPz0o37pxfKbZBo8iurmGuurMruw4G+VXTJDlu9HGIFMTH1Dg2cup3BcuXU+t0BB+hBVNRbYUcHRynB+/J/101wD61AYSEh0+9TuD9knYzD2C9kSY+Uf7OooAAkswOse6oCor/vhmCmmsexN2HgCiYgVzuTx1k9ETr1F8R/3HcvZSwancJO0CKiViGB1/+bCCmFwn414kfX7Z9/OiyfMVcdA/ta4kh1ntaXgT16f4mWDn7sT7MOKOMSReQq2/FnRtvKTVauguXmDNDeRYqQ0J+DIVlmhFJqLzCWo71mmC0mOzqMJUmKWn6avvRJBpjHwVWRtie0w4d46s1obY6QZMprbnCUMsS7XNK9TMJgVTXkdPVE5aA0huWIgpCvhOzAGuCzBv5ITM96ZhsIQansQLyhOrfdFbnqKDxh6LKW9EFoux9rxm1bHKZtHYfM89cOc92WzVTDaieppCuBcP1+yk4uhcN6RFKZossWkHOr9n510yGLUoJz5mcTDWy50IVs1q5/nXNs0TLM0YprBIpK5Si5lBGH6hPo2lJoxwvpc8tqOsLywFpEHkOfj3W+NqKewGgjdQdcM0crxRjH1X27s+2NmJy9w==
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

 -------------------------------------------------
                    mm-unstable      This patch
 -------------------------------------------------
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
 -------------------------------------------------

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
 mm/zswap.c | 246 +++++++++++++++++++++++++++++++++++------------------
 1 file changed, 163 insertions(+), 83 deletions(-)

diff --git a/mm/zswap.c b/mm/zswap.c
index b3d83b932caa..87613267985b 100644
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
@@ -225,9 +230,17 @@ struct zswap_entry {
 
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
- * its pool via percpu_ref (taken in zswap_store_page()), so the id cannot be
+ * its pool via percpu_ref (taken in zswap_store_pages()), so the id cannot be
  * reused under us.  Callers WARN and handle a NULL from a corrupt pool_idx.
  */
 static struct zswap_pool *zswap_entry_pool(struct zswap_entry *entry)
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
@@ -1531,100 +1561,141 @@ static void shrink_worker(struct work_struct *w)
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
+	VM_WARN_ON_ONCE(start >= end || (end - start) > ZSWAP_MAX_BATCH_SIZE);
 
-	if (!zswap_compress(folio, index, entry, pool))
-		goto compress_failed;
+	zc->nr_pages = end - start;
+	zc->folio_start = start;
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
@@ -1658,8 +1729,17 @@ bool zswap_store(struct folio *folio)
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


