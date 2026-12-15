Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3B0AE606A691
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 08:42:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ksKMmXqr
Received: by kanga.kvack.org (Postfix)
	id DB6F46B05B4; Tue, 15 Dec 2026 03:42:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D8EEC6B05B5; Tue, 15 Dec 2026 03:42:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C56EB6B05B6; Tue, 15 Dec 2026 03:42:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4A6BF6B05B4
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:42:29 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 74FF6140620
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:42:28 +0000 (UTC)
X-FDA: 85545575976.30.3C9D010
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	by imf24.hostedemail.com (Postfix) with ESMTP id A28FC180011
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:42:26 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ksKMmXqr;
	spf=pass (imf24.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.49 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797324146;
	b=g8u02PIX/vfK4p4uZnsE9SPOWClRxEt9ziSu8rwLNleCVCW1vXMywelXog9xI/59c/Ostg
	3hfM/1sCS3Qaxcrq1LBIH8CaK2kUWDtsFtA12+XeiaXSMrP/oBPfRBWc70s/HxyOLbMR8E
	tdWLv0ojB1m0K/iELk52BNBN5IT0Dkk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797324146;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Oy+UFaTNr4SvoOiN7I1oqk0iTRQsgr8Z8QCqMGduR0w=;
	b=KSjJGFHrIYVTnDvChqzIVg9b5craoeDuiDy2CxC3yDrPUQMnouS4MffSxLpP4KNShREKWj
	+zof3Phydo+6HPiXngjC9qP4GULcp5HDjq+ZCDbv18CUHXH13TZ5msTyJUo0NcMojXW8AM
	BDY2lJZ8jZtX963dGTwdBo66jihvSpw=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ksKMmXqr;
	spf=pass (imf24.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.49 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5d5df1f13so426997c88.0
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 00:42:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797324145; x=1797928945; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Oy+UFaTNr4SvoOiN7I1oqk0iTRQsgr8Z8QCqMGduR0w=;
        b=ksKMmXqr9PH5rPe0v4qcA7uRIG7CoXnESRSlwEr07KkQhnDgNwL7MXw16bF9JaUV8k
         V6zcY0NMZKx0Q1POnlXLNqilhKhB2plULwWD2De9RaUzX/p2NUXBFJTJ1fbKj8PYPCrW
         RqaQYsAjX/sw9OEVP+NXyHVPfZJhRshZYSRl9MgVTJYB6BR68onFs4lrSEa9pd9MU0yU
         +B1966CoM3IQctbExwaOMkAfSPVZUcphPb0TaWBZ4CDuYBmYAnGMAgFsz1/5SiNaMMmS
         2BhhqyHe6mjWOQuYDUC+zW01yDSXErXTvdIMhsOiI4xz7kPJud/2tdk0fn0TaViFi3YH
         EzGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324145; x=1797928945;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Oy+UFaTNr4SvoOiN7I1oqk0iTRQsgr8Z8QCqMGduR0w=;
        b=uYE2BFOPBU+BecqL7Cg+aS9LZg4VktWw1LCG1QZzjOuRZyW7z1iw9+cJX7O2y9UHf6
         cj1lVS0rd4nCN3PMNd3V6df0Wl0SUH2pHcSN1Ucudart+ZyMQWoubXDYTUYFFDyfAiC0
         Ska/Fpc3+LC+q1IItWRwCLnHg3b3F7kpC6UDXEvtKzL2Y+a1KFk2zsftZIeTwR/tQax4
         mKCGKb9tWrclY3dpV1P9QBi9rt5OWARuJQ8x9UPcbBuGoZ2x8b21GGRnjn+WOUZM9CxB
         1Ra2FqIZcKWcXQfhtfoxSHp6U4ue3mhBE2TyKusqjNQp/q7b8fCzyt5soBMBzEBzdzge
         f1Yw==
X-Forwarded-Encrypted: i=1; AL+hErFRKCCN6AUB0Mf+b9//bdxyEgoXirwQC3L0sWzmbcdQ8quk65H0pBg58xpmPL7NyZLEwao16orY0A==@kvack.org
X-Gm-Message-State: APuU4Z/j8bvzSYXdP+dP3fXP7G4fXCE+vL9sgATI0WY/fHAAWnrvWx/d
	zFl456clu+fMXC61jUvYqFQzhqcK23lWxvnvRWa1zKgoHybkbPdZhsHr
X-Gm-Gg: AZFdTZdlZblsr8lNybRxH8qk6vOWkGT2w+h0fIcEUFnVgRUJImLgIqsHt/MNVTHxc5K
	gFoZQkE3MqkPnUwaFT8n8RH02Ft4126UQWs5NQ8iy275HvOzm2QtprC6qc62O63u/sbpRhnNei/
	gyD6TWoPWJK0tATb0s7xeN2hAhyv0I6pry3CgBUf7YI+gHQBvUYIxGce8hyMpNuucBZyuauxgTZ
	Dd9an9zS3HGv9Kb/E2h3d7B64vsBQlqjIiuqwZIihW5YLnC8Uyg4uNEAT25bdr81raeSHxYur8o
	iMXKaY9/AV1zXgE+m7hxZZQVBM56lC2q2lLcIveGssCXyDVnLQq9VkTtnUqeFm4u2ojL3FbtDp5
	Ge7QjYPSUrVk7d0Sghz5NqfKJip6qpGoay7POB9qkggPiiENd1xrp7/4DLD6XPVRJT8sqFTCywt
	dFrF/9iioZrOjnOaS8Aga/G8NQhP24BT52pRTIFlO6xmq34rS3Ypd6Sgq6tOjVCLfF75rdqyKZw
	/YYfO/49DA8ISSF54XKslbc6UVpIxgTt4SSlyntZDunYAfoJQWUKAUIprA9Ebw8ExA16txhOxTv
	EUvIFgsvNdEEj7AQFrs2zspn+ENEABbjsen+iiEJrA==
X-Received: by 2002:a05:701a:cc60:10b0:1ae:b906:7733 with SMTP id a92af1059eb24-1b783c03ec7mr1327764c88.23.1797324145359;
        Tue, 15 Dec 2026 00:42:25 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b93sm2702177c88.5.2026.12.15.00.42.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:42:24 -0800 (PST)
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
Subject: [PATCH v7 02/10] mm: zswap: Store the folio's node id in the zswap_entry
Date: Tue, 15 Dec 2026 00:42:08 -0800
Message-Id: <20261215084216.426-3-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
References: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: A28FC180011
X-Stat-Signature: iginucb87rxbqoeaea57c5ghog59pjus
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797324146-376933
X-HE-Meta: U2FsdGVkX18WhM2TucsqQoVftMDjnSm3bdsjAqdtinL2KFL/gbqitNqXpXnJqrmaCCzDU1sDOFVTfO/GPv61Mk5vZCjmTGbfZu4bqGwDEXz78S5k3JYBpTQhf0ToPohBJ0CyoRLygHJZ2a1yyU4ZgW7vqwV0z8+YsLnubOAF74T8NSwB3hJUbjRekN6PhAQwp8hzGZntj6BEDj7RvgCrh7zxUlWNnDMzgjpQ7aHwo1tLTqDHASAGzI8gNU/w46bOn9+OX592q/7Br5/hPneeKjbtfBqZlgY6QZ49jiyPGKbVlzvuO6lofCa0lRHqiXLXuQSFsTxph197+IRZ6ojfPOjlVp/8pWR7GjCDAubgorRZZvRBU9/nP/QesSXnXiJhQLObhWnPqp0X3QNChleXmGtdI8XTWeruZPqA4zt9FwJKR/4C9LCK4dXdTHLTEaoZjFyaEliv/Y4/3OZbrh5GlynhlmZR6X/YyIMwzgSLckQeNTU3qzBsZed6//oNUsmiXqd7ga4WSxQxTIGXee+evielpOjkIY+vp9RvBzpFSQDC/poA6HstLeLm80zd+PE+m9P7c5jDYQTyIWgWQUB+2m1ZBdA9MuSqdgy4u/DIVxWpSWNVDspl4yFsW1xEp/H+A9eVcICkIMMJ74iYkG+hqKGopg9zZbS+dMQ+dUK9JfzgEr2nLcZaZJjx/jJOXw0D2FiahZfTKWnIYgzPrll24oQgw7OskqLaB8HzybywaswPHTlYuZGnV5m39qNOvdwLzCxTBuZDmKoSDKLmPTTvfLD6AEotAiWwOq3b5S2qImCujdRoe5cei36aC2ATO1w0mgtn229gxYeJ0Hpft7Lp9pFSnIXlpHyd5MPrBYVEGGkN63kMpVPaBIP3Ds64i3aG2m0bbjsu+c5nNU5C9xfkt+Pxdo31C7TShA+gwgYsmhajQqRWbB1NV/tY03n5axpehbtVtrcV6eKR+oEJxlQ
 1kBS9U5r
 U2sjWfuSlqXEIzgH5w8Uy09fXFGXiIbJDrena/LT4nGypsXxU+OreoAHcmdaYSL1un/57KQddLnyMRywFUE2l4oEpcS07XbP2zag+rtIxuk0zmkIUVMFrP1+1nXLOLj6RDGRNEcIuiRM4gA2BlrH3DaZH+G7KINE60V8+eyW+DpqAth1O6G5iF3fY1NfMcSuRVCKQQ3iX5TdhI/jC6klrUVunKtBWSkKYl4KbfpCV1AzMYbTBIgpSniH0eh/6A+EieC4iW74Rh5iKPwVX2g7KyaBs3+WDrzwKAD3LTwPvgGFsGRbvYmLLe2kO6z2GEibkBm+DwejodQvkPRgRqUBmDG2QGK4eGSgVm+Jqt3sg8zsb4o2M6/jfxexKG57jFNeQtkW2/khZZD9JxZcZoTZLeAoaPt0SwZt41v6IqaaauSOxArJkGYYz9ChoNU5IB2jbvLK7hJFqnedzEMa1lySuUUhsP0FN98xXWsSN5RlbM4t2pDkX6zoCgPb7+gT1b84yXBwRgA9GR/c5xUyTCllhzqU9saK59aHyiyhNG7C22ACzsqvV5tmmX1kU8aKaVn4lk5iGrPFuoBTxjNM/Izcr+QL4vKD4MdfZnqZVS5sDqSN2xjwNpJB/3eOsrxyPGAlnHfCTFmGL215YAGLRgWvVxjVypZAPsrihPP+MdPZknV3X5mj6a0LTs+ynrDoBovJWyoFpXolxrsO8MJY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When storing a folio in zswap, save the folio's node id in the zswap
entry instead of relying on the zswap_entry being allocated on the same
node. Accordingly, replace the SLUB allocation in
zswap_entry_cache_alloc() to be node-agnostic.

As per Sashiko's suggestion, the nid is stored in an "s16 nid". This
works because CONFIG_NODES_SHIFT is capped at 10 (MAX_NUMNODES <= 1024)
across all Linux architectures, and s16 also accommodates NUMA_NO_NODE
(-1). This removes the need to do bitfield packing, keeps "referenced"
as a normal bool in its own byte, and packs cleanly with zero holes on
both 64-bit (48 bytes) and 32-bit (28 bytes). The size of the
zswap_entry remains unchanged. This also fixes the data race flagged by
Sashiko when using bitfields to pack the entry's "length" with 1 bit for
"referenced".

Signed-off-by: Kanchana P Sridhar <kanchana.p.sridhar@intel.com>
Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
---
 mm/zswap.c | 39 +++++++++++++++++++--------------------
 1 file changed, 19 insertions(+), 20 deletions(-)

diff --git a/mm/zswap.c b/mm/zswap.c
index 0dfaffdcf1aa..7e7dc1456337 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -202,25 +202,29 @@ static struct shrinker *zswap_shrinker;
  * swpentry - associated swap entry, the offset indexes into the xarray
  * length - the length in bytes of the compressed page data.  Needed during
  *          decompression.
+ * nid - NUMA node id of the original page of this zswap entry.
+ * pool_idx - id of the zswap_pool that the entry's data is in.
  * referenced - true if the entry recently entered the zswap pool. Unset by the
  *              writeback logic. The entry is only reclaimed by the writeback
  *              logic if referenced is unset. See comments in the shrinker
  *              section for context.
- * pool_idx - id of the zswap_pool that the entry's data is in.
  * handle - zsmalloc allocation handle that stores the compressed page data
  * objcg - the obj_cgroup that the compressed memory is charged to
  * lru - handle to the pool's lru used to evict pages.
  */
 struct zswap_entry {
-	swp_entry_t swpentry;
-	unsigned int length;
-	bool referenced;
-	u8 pool_idx;
-	struct zs_handle handle;
-	struct obj_cgroup *objcg;
-	struct list_head lru;
+	swp_entry_t swpentry;		/* 8 bytes:  0..7  */
+	unsigned int length;		/* 4 bytes:  8..11 */
+	s16 nid;			/* 2 bytes: 12..13 */
+	u8 pool_idx;			/* 1 byte:  14	   */
+	bool referenced;		/* 1 byte:  15	   */
+	struct zs_handle handle;	/* 8 bytes: 16..23 */
+	struct obj_cgroup *objcg;	/* 8 bytes: 24..31 */
+	struct list_head lru;		/* 16 bytes: 32..47 */
 };
 
+static_assert(MAX_NUMNODES <= S16_MAX);
+
 /*
  * No RCU section is needed around the returned pointer: a stored entry pins
  * its pool via percpu_ref (taken in zswap_store_page()), so the id cannot be
@@ -680,14 +684,8 @@ static int zswap_enabled_param_set(const char *val,
 * lru functions
 **********************************/
 
-static inline int entry_to_nid(struct zswap_entry *entry)
-{
-	return page_to_nid(virt_to_page(entry));
-}
-
 static void zswap_lru_add(struct zswap_entry *entry)
 {
-	int nid = entry_to_nid(entry);
 	struct mem_cgroup *memcg;
 
 	/*
@@ -704,19 +702,18 @@ static void zswap_lru_add(struct zswap_entry *entry)
 	rcu_read_lock();
 	memcg = obj_cgroup_memcg(entry->objcg);
 	/* will always succeed */
-	list_lru_add(&zswap_list_lru, &entry->lru, nid, memcg);
+	list_lru_add(&zswap_list_lru, &entry->lru, entry->nid, memcg);
 	rcu_read_unlock();
 }
 
 static void zswap_lru_del(struct zswap_entry *entry)
 {
-	int nid = entry_to_nid(entry);
 	struct mem_cgroup *memcg;
 
 	rcu_read_lock();
 	memcg = obj_cgroup_memcg(entry->objcg);
 	/* will always succeed */
-	list_lru_del(&zswap_list_lru, &entry->lru, nid, memcg);
+	list_lru_del(&zswap_list_lru, &entry->lru, entry->nid, memcg);
 	rcu_read_unlock();
 }
 
@@ -764,10 +761,11 @@ void zswap_memcg_offline_cleanup(struct mem_cgroup *memcg)
 **********************************/
 static struct kmem_cache *zswap_entry_cache;
 
-static struct zswap_entry *zswap_entry_cache_alloc(gfp_t gfp, int nid)
+static struct zswap_entry *zswap_entry_cache_alloc(gfp_t gfp)
 {
 	struct zswap_entry *entry;
-	entry = kmem_cache_alloc_node(zswap_entry_cache, gfp, nid);
+
+	entry = kmem_cache_alloc(zswap_entry_cache, gfp);
 	if (!entry)
 		return NULL;
 	zs_handle_init(&entry->handle);
@@ -1530,7 +1528,7 @@ static bool zswap_store_page(struct folio *folio, long index,
 	struct zswap_entry *entry, *old;
 
 	/* allocate entry */
-	entry = zswap_entry_cache_alloc(GFP_KERNEL, folio_nid(folio));
+	entry = zswap_entry_cache_alloc(GFP_KERNEL);
 	if (!entry) {
 		zswap_reject_kmemcache_fail++;
 		return false;
@@ -1545,6 +1543,7 @@ static bool zswap_store_page(struct folio *folio, long index,
 	 * to an unrelated live pool.
 	 */
 	entry->pool_idx = pool->idx;
+	entry->nid = folio_nid(folio);
 
 	old = xa_store(swap_zswap_tree(page_swpentry),
 		       swp_offset(page_swpentry),
-- 
2.39.5


