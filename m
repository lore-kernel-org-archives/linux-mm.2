Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5CF7E606A320
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 17:58:44 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 7C4CE6B05FA; Tue,  1 Dec 2026 12:58:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 79D106B063D; Tue,  1 Dec 2026 12:58:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6B2466B063E; Tue,  1 Dec 2026 12:58:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3F93B6B05FA
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:58:43 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id D52DCA8FAB
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:58:42 +0000 (UTC)
X-FDA: 85496174484.25.B3ED264
Received: from relay8-d.mail.gandi.net (relay8-d.mail.gandi.net [217.70.183.201])
	by imf11.hostedemail.com (Postfix) with ESMTP id D2FCD4000B
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:58:40 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=none;
	spf=pass (imf11.hostedemail.com: domain of alex@ghiti.fr designates 217.70.183.201 as permitted sender) smtp.mailfrom=alex@ghiti.fr;
	dmarc=pass (policy=none) header.from=ghiti.fr
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796147921;
	b=a672b5k3GKkYwAHj+qhCUotC0x0Oer7GGSCw+m+cr2sOypRTCeMvy/EcSr1/dALifrVQuk
	dIaivbz9HMRl61UZ61SkjkMk7UsHPnnBuD6z6uQX1ELIjn3/9MCtHqDIxBZVGYxulgYjz5
	4q4zczXCUWGnyv7djY6OExk2l3vjkdk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796147921;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=7WeRzRRYFDs2v24vGeHig5rsdDlcyf10Co3VwvnFaKg=;
	b=BmGytPCzAJWAgiktko831A4IP2L3BZBgWElPyzNtO1SLH6q5IG2dAH2efkysWCbDV25k2B
	dzeD/s99GeqVLuEyoWfuxx3BfhDFeDhLRNM5oSzbcaG8bXW429/epxsYKhyUMynxlQ+UM+
	8Ca1mcdJQEMWBTE+KEFV+dybzqd4g3M=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=none;
	spf=pass (imf11.hostedemail.com: domain of alex@ghiti.fr designates 217.70.183.201 as permitted sender) smtp.mailfrom=alex@ghiti.fr;
	dmarc=pass (policy=none) header.from=ghiti.fr
Received: by mail.gandi.net (Postfix) with ESMTPSA id 8167B3ECF2;
	Tue,  1 Dec 2026 17:58:36 +0000 (UTC)
From: Alexandre Ghiti <alex@ghiti.fr>
To: Johannes Weiner <hannes@cmpxchg.org>,
	Yosry Ahmed <yosry@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Hugh Dickins <hughd@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Joonsoo Kim <iamjoonsoo.kim@lge.com>
Cc: linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Alexandre Ghiti <alex@ghiti.fr>
Subject: [PATCH v5 1/3] mm: swap: refault on swap-in, not in the swap cache allocator
Date: Tue,  1 Dec 2026 18:57:21 +0100
Message-ID: <20261201175729.790028-2-alex@ghiti.fr>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201175729.790028-1-alex@ghiti.fr>
References: <20261201175729.790028-1-alex@ghiti.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-GND-Sasl: alex@ghiti.fr
X-GND-Score: -100
X-GND-Cause: dmFkZTFq0QCTm0XbCP7Wm0RhE0WG5lRQl+XR2Yvs0G4m7bz7RXufRfpx5pNvculpEWfNi+mo/mZP3I+e096lH2hoHFugjGL7H1zK4cXDct6+r1cf4uMIdSXy57elL+T5XVLvdmyARGKaUjW3KY3XApfbNUgR3M4hZXSLxXWYC8iRMqX4/vlBbqART8pj0Cm5ymJ8ta0lsmObr5gWc800j9MNYMwNWxs8UFrGiQ9UzP6H/UoUC69lWM0rCJvo75OB7sWaVfnkDzmskWTPhxAMzZGNq6nyfaavfC487OR1pRF0XH0+/2CVqIyjeOzYxIA+S/5I59gL35/TSB15ZlNDfYomkaZoh4RFTqLmQTWRIPJeu+QNjIdlbywIxg/4TUlgazeBQOEWnuZkwE57wNcHODPjE0nwDdmT8v58iAs5Gv8NEJgDphm5qIfobYTijKIuuacDG3ujvKWPJAza8cSVi6RDkicRJqD5bqBCBIWP3KBXPesDNuom1cjG8InHdKJVhOn6Xi60+LPuHsq2+8smyO7Z7ZLe1U/MtpChQfGh9efUomgbqzBeOTCW3G67bqROkCifyDtFFaz33yKV/+VH0DXD3o45T9HA7OoPo6p1r6Ln/RLFbVqU1MMaxmGrc2zG0daNZWD4dSIuyHxoO/a/hbOT1BaBtJ1TmcpeFuJbPD0hXk2ikQ
X-GND-State: clean
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: D2FCD4000B
X-Rspam-User:
X-Stat-Signature: 6zswy7xcscb7u36gznsswroak5ctj8fe
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796147920-375220
X-HE-Meta: U2FsdGVkX1/IQgU08B/XuzT7Z2fvGvRbUWteWqRVRb4j7xOV+ZBpulBqUFl2cY8OwRkEDdo7U/L6cDAAjdPeT+t0wBeJJwXRFxvC5YyPY+7+moDxvfG1k9Sy6hXXwJa18QiSM8ND7eGrgfr2Q/vibcOM59YzkXv7pkk7UK+0Ij0ijp4ucaO3xo+Fx/c898W1XYUJwID4V9TYdg5Zo087fNk3tlTIFcy3opqF3amhOehNsdquw7991p9c9gW/LjhiimS033HQMvwc8Fy+ISSZplc2NBYi0/IJobdg8stiolKgA45ZSFg8R8bkefUMn4xH/VGolmlFsh3LNcUxZSscPsSd+0EssFFcr4abWpMXPX77s6z7UrN48Upy45sDJKsK0JYpt4jkdcONeSEKsW0IKA25XLkzcxuQ+kgaaDrReuOa8Mr+c1emhaFJesSORf39vwVna0iQ2jT/3zBOWYl5EI9V8XdL29+siukJITpx8/NvzukOISsSr1J3Rj17m1bUEJsTsW6/Y/4ktY0Z6+p7oXdzUug/8ohOCQQnd/mQo6uaZvJnxCwW8eR6lhD04k0zvzy1IPxZo4ch4IeOH6qswoXuKnl+VZZB1MQOdMb8HBfC/tXelSgWTbpJjndlkI1YHdaLKjWe+MAQ4OGUoPIzIaMCZDiwAtrSFsoU71E+FeP5w2bJ7FSWT97lSu/9/P7f/YpLo+/HKgcLC7AIhxA0f5Pxnk1qtPuHo2gUZbUwcF+9p+lMvScj/bX1wKwdovJUVyLQldsNu2C2zH46WIZMOZEXXlrfzVHb4bp9NDFZ50IM9pU+KUixOeRSMZH4EeSLobDALicnR7DEWJryhnY27f/aR4i7+RPgnrjkqbM2rzyc2iaXDCMpXf8A882UavsJM60XmOOkxncu05KqAYQiRL4Bv8JDPmTVtL4DCaXu8H16Z1eQ21IYnDGhfE/ucQJansAf/u7NqohcRf1iuWw
 pHf6GPPY
 ZwR48lO5gfTML1x2RusosDTZ4CxxANwNTp5aNG4xpcQmML0otkdonXtp96TMahmHw12eqx20XrmGpq/lP0EmwFk9pzrcyKL98iv2UhilmK8ZzzZtbwSIEKfRbXnvOriR7M9jP4y08i21+DssHoCk+LX0NpK+bXRVCiSvP3t0gCpbey7+1YLRcvw7VJw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The swap cache allocator evaluates the refault of every folio it
allocates. zswap writeback also allocates through it: the shrinker puts
a buffer folio in the swap cache to write the compressed data out, and
that allocation is then counted as an anon refault (and, if the eviction
looks recent, as an activation) even though nothing faulted the page
back in. On a workload that writes back continuously this inflates
workingset_refault_anon and workingset_activate_anon substantially.

Move the refault evaluation out of the allocator and into the two
swap-in callers. zswap writeback keeps allocating the buffer, but no
longer reports a refault for it.

The callers cannot read the shadow themselves before allocating: the
allocation can sleep, so another swap-in may install a folio, have it
reclaimed and leave a newer shadow behind, and this caller would then
win the insertion but refault against the stale snapshot. Hand the
shadow back from __swap_cache_alloc_folio() instead, which already
captures it under ci->lock in __swap_cache_add_check(), at the point the
insertion that displaces it succeeds.

The refault is evaluated before folio_add_lru(), as it was before this
patch, so workingset_refault() still sets PG_workingset/PG_active while
the folio is off the LRU: folio_add_lru() consumes both when it picks
the LRU list, and under MGLRU when it picks the generation.

Fixes: aae466b0052e ("mm/swap: implement workingset detection for anonymous LRU")
Co-developed-by: Nhat Pham <nphamcs@gmail.com>
Signed-off-by: Nhat Pham <nphamcs@gmail.com>
Signed-off-by: Alexandre Ghiti <alex@ghiti.fr>
---
 mm/swap.h       |  3 ++-
 mm/swap_state.c | 28 +++++++++++++++++++++-------
 mm/zswap.c      |  2 +-
 3 files changed, 24 insertions(+), 9 deletions(-)

diff --git a/mm/swap.h b/mm/swap.h
index d488a69c2809..375a1d46323a 100644
--- a/mm/swap.h
+++ b/mm/swap.h
@@ -315,7 +315,8 @@ void *swap_cache_get_shadow(swp_entry_t entry);
 void swap_cache_del_folio(struct folio *folio);
 struct folio *__swap_cache_alloc_folio(swp_entry_t target_entry, gfp_t gfp_mask,
 				       unsigned long orders, struct vm_fault *vmf,
-				       struct mempolicy *mpol, pgoff_t ilx);
+				       struct mempolicy *mpol, pgoff_t ilx,
+				       void **shadowp);
 /* Below helpers require the caller to lock and pass in the swap cluster. */
 void __swap_cache_add_folio(struct swap_cluster_info *ci,
 			    struct folio *folio, swp_entry_t entry);
diff --git a/mm/swap_state.c b/mm/swap_state.c
index da65d75ceead..32d24df42700 100644
--- a/mm/swap_state.c
+++ b/mm/swap_state.c
@@ -432,7 +432,8 @@ void __swap_cache_replace_folio(struct swap_cluster_info *ci,
 static struct folio *__swap_cache_alloc(struct swap_cluster_info *ci,
 					swp_entry_t targ_entry, gfp_t gfp,
 					unsigned int order, struct vm_fault *vmf,
-					struct mempolicy *mpol, pgoff_t ilx)
+					struct mempolicy *mpol, pgoff_t ilx,
+					void **shadowp)
 {
 	int err;
 	swp_entry_t entry;
@@ -506,12 +507,13 @@ static struct folio *__swap_cache_alloc(struct swap_cluster_info *ci,
 
 	/* memsw uncharges swap when folio is added to swap cache */
 	memcg1_swapin(folio);
-	if (shadow)
-		workingset_refault(folio, shadow);
 
 	node_stat_mod_folio(folio, NR_FILE_PAGES, nr_pages);
 	lruvec_stat_mod_folio(folio, NR_SWAPCACHE, nr_pages);
 
+	if (shadowp)
+		*shadowp = shadow;
+
 	return folio;
 }
 
@@ -523,6 +525,7 @@ static struct folio *__swap_cache_alloc(struct swap_cluster_info *ci,
  * @vmf: fault information
  * @mpol: NUMA memory allocation policy to be applied
  * @ilx: NUMA interleave index, for use only when MPOL_INTERLEAVE
+ * @shadowp: Returns the shadow the allocation displaced, NULL to ignore
  *
  * Allocate a folio in the swap cache for one swap slot, typically before
  * doing IO (e.g. swap in or zswap writeback). The swap slot indicated by
@@ -538,7 +541,8 @@ static struct folio *__swap_cache_alloc(struct swap_cluster_info *ci,
  */
 struct folio *__swap_cache_alloc_folio(swp_entry_t targ_entry, gfp_t gfp,
 				       unsigned long orders, struct vm_fault *vmf,
-				       struct mempolicy *mpol, pgoff_t ilx)
+				       struct mempolicy *mpol, pgoff_t ilx,
+				       void **shadowp)
 {
 	int order, err;
 	struct folio *ret;
@@ -553,7 +557,7 @@ struct folio *__swap_cache_alloc_folio(swp_entry_t targ_entry, gfp_t gfp,
 
 	do {
 		ret = __swap_cache_alloc(ci, targ_entry, gfp, order,
-					 vmf, mpol, ilx);
+					 vmf, mpol, ilx, shadowp);
 		if (!IS_ERR(ret))
 			break;
 		err = PTR_ERR(ret);
@@ -711,17 +715,22 @@ static struct folio *swap_cache_read_folio(struct swap_io_ctx *ctx,
 		pgoff_t ilx, bool readahead)
 {
 	struct folio *folio;
+	void *shadow = NULL;
 
 	do {
 		folio = swap_cache_get_folio(entry);
 		if (folio)
 			return folio;
-		folio = __swap_cache_alloc_folio(entry, gfp, BIT(0), NULL, mpol, ilx);
+		folio = __swap_cache_alloc_folio(entry, gfp, BIT(0), NULL, mpol,
+						 ilx, &shadow);
 	} while (PTR_ERR(folio) == -EEXIST);
 
 	if (IS_ERR_OR_NULL(folio))
 		return NULL;
 
+	if (shadow)
+		workingset_refault(folio, shadow);
+
 	folio_add_lru(folio);
 	swap_read_folio(ctx, folio);
 	if (readahead) {
@@ -753,17 +762,22 @@ struct folio *swapin_sync(swp_entry_t entry, gfp_t gfp, unsigned long orders,
 {
 	struct swap_io_ctx ctx = {};
 	struct folio *folio;
+	void *shadow = NULL;
 
 	do {
 		folio = swap_cache_get_folio(entry);
 		if (folio)
 			return folio;
-		folio = __swap_cache_alloc_folio(entry, gfp, orders, vmf, mpol, ilx);
+		folio = __swap_cache_alloc_folio(entry, gfp, orders, vmf, mpol,
+						 ilx, &shadow);
 	} while (PTR_ERR(folio) == -EEXIST);
 
 	if (IS_ERR(folio))
 		return folio;
 
+	if (shadow)
+		workingset_refault(folio, shadow);
+
 	folio_add_lru(folio);
 	swap_read_folio(&ctx, folio);
 	swap_read_submit(&ctx);
diff --git a/mm/zswap.c b/mm/zswap.c
index a2e0314db1cf..4f0a0afe534d 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -1095,7 +1095,7 @@ static int zswap_writeback_entry(struct swap_io_ctx *ctx,
 
 	mpol = get_task_policy(current);
 	folio = __swap_cache_alloc_folio(swpentry, GFP_KERNEL, BIT(0), NULL, mpol,
-					 NO_INTERLEAVE_INDEX);
+					 NO_INTERLEAVE_INDEX, NULL);
 	put_swap_device(si);
 
 	/*
-- 
2.53.1-Meta


