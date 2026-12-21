Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7836D606A33D
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 06:43:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iBaSShD6
Received: by kanga.kvack.org (Postfix)
	id 1FCBA6B05B9; Mon, 21 Dec 2026 01:42:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1AE536B05BA; Mon, 21 Dec 2026 01:42:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0C3246B05BB; Mon, 21 Dec 2026 01:42:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D7AFF6B05B9
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 01:42:52 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id E0D981612FF
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 06:42:50 +0000 (UTC)
X-FDA: 85567047300.17.F011CC1
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	by imf30.hostedemail.com (Postfix) with ESMTP id 18BB780003
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 06:42:48 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=iBaSShD6;
	spf=pass (imf30.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.173 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797835369;
	b=Ev5NwqJxWedASwbnmgQqrmpxnOd2vN5xoP+SVGbojgVBi2cvsHwTSZTfUI8gT9CS32Zvv5
	sVfTuRQ8vBGR1Wk/etP4FlJCAeM7pKmjp1HcGeVUrzN+HhYo3xCoVWyk4N8u6/CSz1uJ/9
	KgHP0c8Jibui6pa75gFBCVDytvj9Zdo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797835369;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MptsbFif4hfcOcSmlsX9YgCSNkVQEoJcPyvegxA/UZ4=;
	b=BbapLb4L92zp0ylHmCxCnE2lKgiA61SEF+YGdWzouS7fktvU2T6qeHzFx3n8mRd5GTUvy+
	hVoxDNYzh4kRo3mSlR6aCf14HzCHNI4ycMOVLZprkrVnvd/8T0SsPQgyC42Lxvf59pbRmM
	giBuXI6zqekHa63DfisbJqpctZZu5SE=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=iBaSShD6;
	spf=pass (imf30.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.173 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso9633954eec.0
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 22:42:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797835368; x=1798440168; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MptsbFif4hfcOcSmlsX9YgCSNkVQEoJcPyvegxA/UZ4=;
        b=iBaSShD69WHpOxXqXDY7FTz2AXuv6HzXtEDZjRr1QABt4RkDV8Pth51A+FjL6xkZKU
         MPsU1BW+lsMhErSGzld+O+QY7A8mNe+rcxl+18M/xnNuWhMH4W01Xw52q7MhMUSdwxzL
         KBn3YWM+BO24Bk9yyYCQJSxu22nF+4Lfmn8SJTD3i2YbGqs3yRb9d8WJZQdHbW43IfVj
         OW4wTjHDEsKISmRhxMxp6WgdNCDrLY42VGoW6vDUFV6jZJVdrevSIRQ68Q2lWoxhjC4w
         B2YQrGjNiTBRIucD7QyZN7Er/ETHCNcIkjrhatKaBfBhHhGh0jVjCoDbra2V4e0DJ506
         P0kA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835368; x=1798440168;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MptsbFif4hfcOcSmlsX9YgCSNkVQEoJcPyvegxA/UZ4=;
        b=lTcK+Wkk5Dw6EpD0oEAUUj7EheinZEMTfP3irBadhGpxsatYno2qQDgxWVEFCSDP46
         RjM85pYfZMpWIA7AYiavgTpX3i0C8rEerSmIExWnD3SF90PsQZ2uyaJDwHIzpC/jy2nY
         I4F5HARx0RlYHK5bt7Us/F2JsqHzZZwPfe4g4S37reOEOaby7EgkUmHv1op45wRtwEYc
         HEEE83YJGECRarFtmSHTHzPVhm32TGuVpbz4M5kbTOr10ctCHKcVy7AdZE0/cmu7W2g1
         yrHl1o5b8vTrdle+0kErNSLFVm/KOS04PVX+fCFS+OYg7zU20t7OipuO+A3ttX1L/9MN
         3CyA==
X-Forwarded-Encrypted: i=1; AL+hErECJrHer6clgaD8WKD/fPCA3NRkcPGhzUZej5VubACFekU7vBHKMKxvX/raoHhye68kT10qSi97HQ==@kvack.org
X-Gm-Message-State: AB4q+uF5z9Mew8CNYhjeqPf81b5OZH6OHM25lDJSA2ejN1lS7NGx8uoJ
	V9XGhTLEcmUAExTAEdcZBb2ThOOaQT5lNcpfROtQ/pl9wCN0JOXKFNJ0
X-Gm-Gg: AZFdTZeJcEpaR042S8MRBWdsX3IO9Kc8OZLdKOuXgjvnQaK4uzi8wbUaRjL7ya3/+R5
	EPHoA0l6PjlhzzBnCOUV5jvnzbrWoidCtSJ6ai1fW/INA1tEi4yDWPFdEiNqKJrb4ByB7mgafsC
	I3Hsr81+hU5f7aixx/YyYIloap+fB6bcEcbmuNE9E0vVPruP1WTo5SUH+LIYZ5TDHqbZLdrXBrZ
	Pi0FtV0Hway2SHgf3ZtmgW77m76nIVBtxTE937gxNHOrWoYEV+AQCPhQOC+896ldjug6/GUz7ci
	9t7TtViSjE9wBfxAZpJ8od/cSCBydA1abWDSUaAka3tkAk4TIJWBRePwWogzNrseTslPjD3oFX1
	DCCr7/u0P5sUTA0sx08Ly58aMSn7k+awEB220LuTPaQ7a4C992oIE2gTisSurUEQPHube0+3TX5
	KVYHJ9k7tbm0BQxdNYVDYpFpJQ0icBFj23S6ly0NZVz68GHATrgtP0sXQvO3CZnfJ4QxEYcIlyB
	D6gAG9I0lzRHmpQacjAev4/n0ENiFLuYiaURK6q+wBMcGomzoIcHg4bm3vHu5cSylaYKjTey2LZ
	8mAIhsq3p9qtT+Fqz0DZrP+3cT3hMorjULlvEXJHunjiTrRXsN9oUNBCc+zBsLjA44mIYYCcnQo
	jhOVjJj+2
X-Received: by 2002:a05:693c:2341:20b0:38a:9f3c:3daf with SMTP id 5a478bee46e88-38a9f3c510emr5450902eec.16.1797835367887;
        Sun, 20 Dec 2026 22:42:47 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a300527sm23283106eec.6.2026.12.20.22.42.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:42:47 -0800 (PST)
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
Subject: [PATCH v8 02/10] mm: zswap: Store the folio's node id in the zswap_entry
Date: Sun, 20 Dec 2026 22:42:30 -0800
Message-Id: <20261221064238.7333-3-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com>
References: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 18BB780003
X-Rspamd-Server: rspam03
X-Stat-Signature: o9p1zdhxi8wepzgf8h9rs7wqqn7waa94
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797835368-761597
X-HE-Meta: U2FsdGVkX1/+q5qIiPqTET/zwT9UIiVzoYEdQkYIjmZBR3m/n5J0VHHIITzUQU0R3OrA2slWPaDZsE+ox59mWZqYZG/rxXcoTouNuSjulkSVv9/P2sUZHYrrDTG8tq9Lj4ZA2Chv2VkPy0Dn19Lp3kDZSqdISEeN5v3H5l7Y4b//6Y/3n96Kh/50tNXBfEJiimhqGYsiiZIwXZ59bkutiekKAbe7uHoBsc4l9fw1LsK6tWex/QHZIi6wyTFzRnqZBtAHk82ZjRPGH86sDZ22H3OymJSBYiKvwGtZIqWmDfglITbdKIvfFljNb1HOA3eLRbnQYhjVhfHAjXAoQclc5nW4BkLsR+zK2W2ujEOMtRjnOMGLjABzWYCCmrfrh8Szskwrk+zydgF+RAGjvlIjZAhSUM9FE4jX5RvTKiV/d5uJ5VVzd/iPG8aZd084Ve3C6tXKlKeviLAL2RTTuLbfFh4U5rQAekKXJvDgSJvphGtLa7weO2SsO2SaqfvO08wF5oTdynJejx8gJ2c8i7P/xU95lMKHVvjsTHxW83TJXT9BHLgyx4Gn5EW/wEepkznAZGbClhplxoSuR4ffPVhImMPGh9qhBnipbx2J/0LnBz66okiF5lF9E3i5X27RveyeVZLN+EzqBQUrIAXanyntsCjr3KYrk651odqri/65g7VeVw/m12lY7fmtleUVRAP3aeVzECC85kF2pQ42SgLfbOUuxj/k9UhoZRR2Alt0Pn/zFd6dbUvvUnCe/IhZ3rBZklsXVUnZjwF+KGfwq+zI4BTvdxwsgVs/ePNvYHTJkB8JJHmqzUFx9mAWb7ih8BhbDtsvFWXi5oxsUGZBoymdw+5SroDTTrfUXBJsjDRANoR9B1pEnVrdkXOyHXu9TJPZfG359/vB2wtMz/DehgU8TE/1BeamFq3uBsesZjf66JbigH1b+OGdXepnDHPQPCIEJsRf8Spu6JbcmA+ih1p
 hIxibp8Y
 FebdhurB2xJTAZac9dUzXeEBdtJueizfo43Ihkgnr0loR3T7oQrNKKAtXBQRArETS13Hs1unwyx8cx7RYgE7O793g+jYSbpGehxZlGo3zSIQ80D4NbINTt7bVcR5HJ6gPiCKZqGTzMlJcPZjyy4D3WlZVCTJ7ko/Cf/Gl1ZXeaQ1wlht93jJ2VsZKw54pzj91Vk08KUIOrmUxsuSivRcxDZ5PiZtoS9C3UesTbzLsD6w2uX53pkhrBulaLBFDV+x3wIVW6Q6Wv1pttkXrb/BT4WAWS1Dl3G6xIQag0wR1CjStcRq5o/1cmNIrExeTN2+8drglMVjss28+0f8QimbafJD5n2Zg8gnSgN4FrjoPv/vKwi/7I51x6HQkrCu11G0OVaF1Fx7Mm8tH+S16sMJr5y1cpf3jBrlXCCOsTYrKyn8ImS69fRH1Yq5Yce/TdL3khanEgitEkEMf/oyAxHQtG7sU2Jpi+ow7/z5+SvqKCOOd0f8kjZs6bPjWi6hfu80L+p4VZw4DHO8xM8Jdm1iuVwk5OiBAiqCwR32bFavWnJyQYjGwHPyOdOa/5WCeg702cn255woHLem98tTJxNV1YXnbRUe8FCOKCW7XwxwbMuRVmIQ7baOrKTp5XUXMXf7TBcHc+Fd952t34oixZ0jH04EQtlyeyir/PSrCqG7Y34watTAdpH/r4Jx+pFPuyvH3mfrCzUNb48kasKM=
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
index 43146c997299..b3d83b932caa 100644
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


