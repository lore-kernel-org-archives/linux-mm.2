Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C3504606A68D
	for <linux-mm@archiver.kernel.org>; Sun, 27 Dec 2026 11:22:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WihqLa3l
Received: by kanga.kvack.org (Postfix)
	id CC1C36B05C2; Sun, 27 Dec 2026 06:22:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C71596B05C4; Sun, 27 Dec 2026 06:22:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B12B76B05C5; Sun, 27 Dec 2026 06:22:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 8F4DA6B05C2
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 06:22:44 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 079DEA0439
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 11:22:44 +0000 (UTC)
X-FDA: 85589525448.01.0823B7A
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	by imf21.hostedemail.com (Postfix) with ESMTP id 39F7A1C0007
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 11:22:42 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=WihqLa3l;
	spf=pass (imf21.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.50 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798370562;
	b=hKn6ZmM7KJXeRNMMCQECs9ZjVdZIwoYEGPQAGRr5WMX4Q8hFhq+BRl4UjKaH3rWsWStSPU
	GxXiJ/Jkls5ZIPucM9h+Fs2bow62CrY3oMT4GquQ5Ck+Us3TuHy1s0vUuor9NvKu9GKmDN
	46SneQZO3dzQHn0eAYFelv4U9f/V2F8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798370562;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UFT3HlwJIzQcP599IEJWHJ0MmqsLoxc4vUhFOTRcgj4=;
	b=hd8gM0ppwO08BgECTjrYwaypmJ4/rNmAp2+aKy8dBcCM5IuNp72MyYeq9q5KJazh7W6SHI
	8tlfKGQh+1J/Fmlk5v4IX5s1bTZIVBtSvCKwrUkkLVuYxi+QohbI6ChY2t2PfnotvE3WB7
	tPVaMpvwttpkgLLdjoGiDrq/HWjMnd0=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=WihqLa3l;
	spf=pass (imf21.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.50 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so6395919c88.1
        for <linux-mm@kvack.org>; Sun, 27 Dec 2026 03:22:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798370561; x=1798975361; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UFT3HlwJIzQcP599IEJWHJ0MmqsLoxc4vUhFOTRcgj4=;
        b=WihqLa3lU3GmTqSOpKR0+nZOXxwFndzoG0BX0Cax8rJBKGMldfTGwjh7/aABLr9Nq3
         QK/SVWcd2UqFQmj02lkm/SgmTE5dSuoVkAhqOT/ATpia60IqA6t8fXvviBNH0/nMOOkj
         X7gl7634d4Tvc0jVz2VGoDNO5GgW97LXMR/cgPURoWAZeD3DJ62dy3nbyrOJlq0vxtbJ
         HjR7kHNqy2JpX/KEcgfCElBhQed6gQLi3ksmolAFDP/2tdsOh7BTr6OjsetUIG5a8CJd
         +Nx7H2iMPWZVxIb3x3D/rZ20bnvZ+9qMKRptt67INWvNZnhx1E+TcURV3WRTng0pYFpe
         kS6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798370561; x=1798975361;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UFT3HlwJIzQcP599IEJWHJ0MmqsLoxc4vUhFOTRcgj4=;
        b=lA6doT9AyvuNtFYLaP4f7zeAbJFSwwlcvMhk3hW1U3b3zJf8TgTHbzUlCilQjMW+th
         oOi8/XWbRqFe8IYeQ30fhudI6vSFVLKUafHyCVyo9xl7C45lVDsmYqIc0q4l3xaaGHvw
         eurnhdpVvJJlkA8+yBFplbo+sdMeAcmECBcAffBBr4up8A/NV1jYOiTGEascCFQ0TS5M
         HugEXo9k8CtJXBuar/142nAk54ke8ItlLTkihb6DIvdWH4vjoT+3SG4ETak+4ONM4IyI
         yVnWOuRyVyETUO30J6vGGEKrEi1IurTEz7qXGvZ23tP+IMLlwLdRdbwDGXOM6pgQjWzy
         HsFA==
X-Forwarded-Encrypted: i=1; AL+hErGLsLhiWpNxoCsX4xoN2ko+Y+3Ww3O5OdkrJCQdiPIZ7JhIQWvNXMKLnx3fp0ONPnSe63XQ9UsHlA==@kvack.org
X-Gm-Message-State: AB4q+uGiBiqT1mH2w9Gs9BkNKkqZOXWpCv/4MIEcHQBF9sXYjbtT/Ljt
	Wx83R2s6wcey2SxMXXHLECK28t5harc+ALr6HF6/FpZN6YNRH+nTCDJh
X-Gm-Gg: AZFdTZdbxDQvMzLdBNTD0Ha4dOdP2fDUpF7ErlnMCgmAhfl8k4Xfha6O++AeJsC661k
	pMo1zA8dZTneRI/LrhREcPjrbrGNGzwW9aL+BUBGoqA1aEX11Ri+b0q7RolUUn8dzJAqjYqs9zP
	rpmAdqRBup0mSwVi958pum3fzwvFp5xUh3+Z3WSDNtRhtN3I+sb7Cg33HaeEB0UI03vdCSc1jz7
	0AyuRvF4sqqcbfbv8hxSwizfP1Iqx/l99Eqzo6rxeEGVzM678lrE47xUMOwB1Cc4PnzzOhcwyIk
	qslWNWBO5JTGl8lxiFm3WmLkvFZChPUjpkn19aBN0Fl3hTP/2A4P/Li7PJCqcaX++I8AvjJM609
	o70GIbQJRg18SVtCfqxthcj5XrxJed+UaYAXYDGQVpPOLVhtWoFa97ZLg0ok6Jb/B4nX+vzXnDd
	KX9csS6i12cT2zIJdoe9B0yduU1YnwxEu/KE+b2aDu2tfCSGEwCVeZdDVoheVQYFESmEzfykIl+
	98lWnzbG5a84XXFQI3+QazvwQmcvI/Va0IKpjB+UTRewX6m+1nH024+YeqMhKWAY0JrplZHVahF
	3iJ4lxm/kTpoMcKWLiJh/vKMWdF3BT8LZJcskqEaLOp0SipqwYKoa+Iun7dI0K2Mgjs5cSkyjdh
	x/UfJ0DZU
X-Received: by 2002:a05:701a:cc5d:20b0:1b7:8a24:edc5 with SMTP id a92af1059eb24-1c9b7db193fmr16362870c88.23.1798370561005;
        Sun, 27 Dec 2026 03:22:41 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm74371157c88.1.2026.12.27.03.22.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 03:22:40 -0800 (PST)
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
Subject: [PATCH v9 02/10] mm: zswap: Store the folio's node id in the zswap_entry
Date: Sun, 27 Dec 2026 03:22:17 -0800
Message-Id: <20261227112225.32140-3-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261227112225.32140-1-kanchanapsridhar2026@gmail.com>
References: <20261227112225.32140-1-kanchanapsridhar2026@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 39F7A1C0007
X-Rspam-User:
X-Stat-Signature: nnnffaz3jxijrcc5cg5td3m36595ecdp
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798370562-884232
X-HE-Meta: U2FsdGVkX19aisAi/CKB8HzeFwTiqdk20S4dzWsUVzAOkaDUo+5o1v6m32jaIAn7tZw24hHjtRoypgobpb2ehkgvwO80juC8p8ICllxODxj1XWpCK907y9JB53SpALuiKGpTd0ffNCeJz3mKCXyA8KYeWMZanQJWf6Fi0HxHnDOe9+e60zh7txJyD+CCSVfdkuyJCETxVua91HeZUGqcjJnvvU/nAtSoOJen9nTAKGJrZ8E/QT17PkX8ryAGOjhR+OpGy/gg+321qQaE89BMzOeRk6d0XS2U7t6jCahjX6vGwEmTNkd/TE/e2vf1jqc0leHOixWB8rL4KBkXCEeJ3AwfD2gYvOpHvKWUgajIs7HKtx4ZwPXtY4g/c2qQnQS2mAv4bDZL4m5M69zJzzTYH0ZopNMK28HioI2PF/+4ww3wBVMW92r0UJUHuxBswWMPxJhfsBv6pYxQhyzh2FeXqtL6kGnFcBwUBdDQ5zLtL4+T9pL82+puEn/QDPdpchZLrQrvZVFK/16ksW5HHJV6wgX4axaD2V5/rKp8gKpcGzx8htv8/VKE+/QKCpbNuw0o9jWegtVKFLrelMPx139UwJMx+OennY+18qkUtJOL165UZW1omVSnV9+IkOkQIweo0jxRAsrZDciOOvzKHI79hE1CXzaFXKkO7Z4OFm9czXdSZHLa5o3l40VTcJXeWb7YurIPuYAxlfL1QCc9t/XdEjoRMzN6Fl4ROVSFKbYZjOt9tvffFI7keCRU2qy+0e8wUQmqjMcqmupz25vulbLfump4oTtji5ub8CBt4mgVcIQePDM7LEbUnvD+tenlhnjaVItdUGaeIH4G7vW4xxIZGxyBSqgCKSVRMTD/kLGwb84P2h3L+sRbPMNCoOe76Siw/H4WWveNclV/uwLd/yuIiAy/em1isDWU8wz+XUKMGiUNiyjmjHsyUREtZiY9xSr07MaaR4pR8eTj5Dl4NlS
 L2jhI4qv
 OBvfSiyifQzn68qKwmqBOUMB2e4LVvTLGvtIa3Z3LJRaAVWB1ULuIpIdrO70dV5hou8K92Rft1cb1Iy38ewHwWhOMhv6CZYgUGGEKoso48q3bIGArOlwgATyOc2JctUNnX2MAJc7Zy9orE4heIEsnrUgh7A7Nd8Uyrg7ymxz+2quzCicnZgO0YgFPNaxHsN9Stb5Hm0hCzcZTEiVJHG5u7p8PgHzBxUPH0VKnaoI6dcAnp8S3u6az75PvDQ0WhnLqZxYJeS9Buy0nBrrzE06KtBULiq5Kj8M2ZJwkBdKvd6Fbd+QfqPTux7OdIlqW6R8u+TGy7z40gpP8o1hoHde+GTThaTr+OaV0Vqt4kvIftLSSob+d/pMUHRmjvARR3BXQ7DbGbsqH8gKS79sJjf2XWaHLfegwpuEvuyoSaUMf/XgegvJee3lpaUxmv29zeWWqxhwWBPXtuWgvNwV43UMyu4/JXCQ/JlnkJWpK/aUygv+LaFJ5SMh7S/89d9rfotFaYDACEqJ8Z/IGLJA1OGbUJvpyH8GGWUvsrqN16i2+trCvmefVH6QSvZ0UCUik45O8ENN+xhOqxds6WV8GD4f9WvfE1HXryRwMRxEJyEVrpzdyBGMqZl8foKjvqn3aYwxYBULUJFw79sBYkx2bh24/G6Nlndf3dqElRWovotJofeghwXY6QqAh41v7kirhvMF9BekU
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

Performance validation with LZ4 on Intel Sapphire Rapids (96 cores):
====================================================================

 ------------------------------------------------------------------
        Kernel Build, allmodconfig, -j 94, LZ4 zswap compressor
                   mTHP enabled: 32k/64k/128k/2048k
 ------------------------------------------------------------------
                                  before           after
 ------------------------------------------------------------------
 real (s)                        1013.80         1010.40
 sys  (s)                       51722.24        51518.24
 user (s)                       35555.92        35403.20
 zswpout                       910144700       906990011
 zswpin                        577815406       576299863
 pgmajfault                    575080511       573592856
 zswpwb                                0               0
 high_events                     6277957         6238493
 mTHP_zswpout:
  32k                            1295329         1299684
  64k                            1001303         1008865
  128k                           1007093         1015152
  2048k                           438279          450040
 2048kB-swpout-fallback           138506          124260
 32k/64k/128k-swpout-fallback          0               0
 mTHP-zswpout-%                   31.09%          31.91%
 ------------------------------------------------------------------

Signed-off-by: Kanchana P Sridhar <kanchana.p.sridhar@intel.com>
Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
---
 mm/zswap.c | 41 ++++++++++++++++++++---------------------
 1 file changed, 20 insertions(+), 21 deletions(-)

diff --git a/mm/zswap.c b/mm/zswap.c
index 43146c997299..8b1ec698b894 100644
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
-struct zswap_entry {
-	swp_entry_t swpentry;
-	unsigned int length;
-	bool referenced;
-	u8 pool_idx;
-	struct zs_handle handle;
-	struct obj_cgroup *objcg;
-	struct list_head lru;
+struct zswap_entry {                    /* 64-bit layout */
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
@@ -1541,7 +1539,7 @@ static bool zswap_store_page(struct folio *folio, long index,
 	struct zswap_entry *entry, *old;
 
 	/* allocate entry */
-	entry = zswap_entry_cache_alloc(GFP_KERNEL, folio_nid(folio));
+	entry = zswap_entry_cache_alloc(GFP_KERNEL);
 	if (!entry) {
 		zswap_reject_kmemcache_fail++;
 		return false;
@@ -1556,6 +1554,7 @@ static bool zswap_store_page(struct folio *folio, long index,
 	 * to an unrelated live pool.
 	 */
 	entry->pool_idx = pool->idx;
+	entry->nid = folio_nid(folio);
 
 	old = xa_store(swap_zswap_tree(page_swpentry),
 		       swp_offset(page_swpentry),
-- 
2.39.5


