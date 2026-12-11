Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D3131606A32E
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 14:19:28 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 0181D6B05B8; Fri, 11 Dec 2026 09:19:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F31886B05B9; Fri, 11 Dec 2026 09:19:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E47B76B05BA; Fri, 11 Dec 2026 09:19:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 7CF046B05B8
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:19:22 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 1249FC0A44
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:19:22 +0000 (UTC)
X-FDA: 85531909764.14.79A55E5
Received: from relay8-d.mail.gandi.net (relay8-d.mail.gandi.net [217.70.183.201])
	by imf08.hostedemail.com (Postfix) with ESMTP id 1F34F160006
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:19:19 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=none;
	dmarc=pass (policy=none) header.from=ghiti.fr;
	spf=pass (imf08.hostedemail.com: domain of alex@ghiti.fr designates 217.70.183.201 as permitted sender) smtp.mailfrom=alex@ghiti.fr
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796998760;
	b=ySe/RS6l0SFLSpFM6L46oifHr8/616dbL2DFoM6r9YdK5WHa7rgcWgOZRLVBKslVQvFUy+
	hjQmgxQFuRRhXgBub/urGcJxBTbOlqUdMW7dXTzDxz+d1b9AZwR0OsI5DLJvAm+S1Gr/91
	5O1fZ24KIR8bas5CG3Ut85pJjMDMmXM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796998760;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=irDVWmeaj6FV9xHh5hkHadPDDqlBV0+bQplTsPkTbms=;
	b=WsVdz3cm+5Q6TMiNTvW/7UocgMYxE3/i/TPHisbwWa48GVcciqMxaQRRO9q/C5rCLgz4w7
	0FbirVfxgGBdtrCptdNGkEg/GRpZfDQF5EAnhS7paEjysleC7k4Zs0AdCXJtUx+ewgJ5j7
	m5bSPq5MS3izHwbboKxFAuW29u+QkMk=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=none;
	dmarc=pass (policy=none) header.from=ghiti.fr;
	spf=pass (imf08.hostedemail.com: domain of alex@ghiti.fr designates 217.70.183.201 as permitted sender) smtp.mailfrom=alex@ghiti.fr
Received: by mail.gandi.net (Postfix) with ESMTPSA id B94743ECF4;
	Fri, 11 Dec 2026 14:19:10 +0000 (UTC)
From: Alexandre Ghiti <alex@ghiti.fr>
To: Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Yosry Ahmed <yosry@kernel.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Usama Arif <usama.arif@linux.dev>,
	Kunwu Chan <kunwu.chan@gmail.com>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Hugh Dickins <hughd@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Joonsoo Kim <iamjoonsoo.kim@lge.com>
Cc: Kairui Song <ryncsn@gmail.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Alexandre Ghiti <alex@ghiti.fr>
Subject: [RFC PATCH 3/3] mm: swap: preserve the shadow displaced by zswap writeback
Date: Fri, 11 Dec 2026 15:15:48 +0100
Message-ID: <20261211141555.1093608-4-alex@ghiti.fr>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211141555.1093608-1-alex@ghiti.fr>
References: <20261211141555.1093608-1-alex@ghiti.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-GND-Sasl: alex@ghiti.fr
X-GND-Score: -100
X-GND-Cause: dmFkZTGuAau1pzDza6tvDGAEs1BweTkyoXemeWyZD4kCaWydsEKvO3ey4CCgSyiEuEhUytC5NsiUZR7nXelCeBjiWA5Nak4AdjidAMzivYuo/h3bMl4i4bpzsvWHAQZJUiQdcHZqHizA/wEHxc3pjHKM3FbBaA2+L/B6pi9xEiFI3lFc8i/zJj3IjOA6XHo42ZiSxTTbiKl3QwvqiclgWwRcmQs9FqBhm3aEQpgvhvgEkzDw8rcs1rOHqIQFUsBUOr+lax3BOTPlfNsLGZQAUX1R2pOhF3QxiOYjB7XRlraWxnPU0iWwjB42rNM1aU3uZEY31LPqz7S6TWw51jbVIct6/vehENBA8vAyMQum3u4b8lyb/IkAFuI8liWh26llwZWgk348VTECu3n0rppyQyUoVvvp9JbAh6XPgBXDi/GLKiF3RxN82by8hxEB/M7BEndwZodMkTqXnp0yzmd134pG+3zlhfkltAU6Q/vPNHzeBIHv0O2OPNbvMpPv6Acj9iCyjrBDfotfvall7kPcW7xbzKeXhmUAEuLjbwTbNREbgDsa519sOuspM8JVTJmO6fvtHipY3mASBn3snkouKM3z6zhaQr4bwwk8pVSoNX0uqQPMFfKWnssaGuEHuLeXS4J9cOwIftsCReeU7+2oaGGvi7pRSVmO+R7cEsmnopw47+dEFQ
X-GND-State: clean
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: cjmg4r1e3t53inda6a6mcby53cff5wye
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 1F34F160006
X-HE-Tag: 1796998759-676790
X-HE-Meta: U2FsdGVkX1/GE+LFge9wPjIBS3ohF46NaEOciwHz3BVxf3zJgqfSSX8wElNaex9IB+H16p9yc+vcp5IFLEsCbXP8kBxXyZgT+dqEQ9Az56GUcCYYqQZ2yonVff8wCQYt2G0O4yYcEYsTvnPHzylbj5UqpP9IUZGPD3iWNiVBJBt7b0eaiSuxvSLfmuLRcgms1Qyvbm3imG9tOH8TgzZme2AAVIGizW9w33c5UprCqNmF6Xfn55+VzeXEiPyA9Vt2QfC2V2xyvqQXJJAqJmUOlrVnv7c8SngXnJwY7zY13khXP8i0pDqEctLlS7ldhweHzTM5y5MuStbQDpJZH7WaABFnd9uDDw3aqVxnJtogsFm3aKzi2zr4WeG36m5fj8wlQ5tF/MQznOsaPDNwPvCr3im4l6ZZgs5wYSTPyczED0rroXaQUMvNOoIZBQWhVFImtsPDh0qjwVBWKYlLbAxSxkwY5bNZb1SJERbBbB7zgJ5XGyQtw9c3KnQYX/OH2xPAdu4/SUyy4sfsYNswr375kDDNchS0OQcB3LjEfJh6lkP0sJ18QzlMkVXfqOHQdtCiqziXzJhEFGoTgwqAWm99psMBrvO/fH/u/XvueVIqNIirh/BLNTOJFVO7mcAmyV6/D6TBsgNY/VkqrJ90B//IWQQ3/LHkjTPWmBptrJ2Mf/jaCb3Y++7sKYC7nUhNL9OdmN64R0RQD0KSAOcG8qD2pO6i3nZqAmUx3FOF6jy0w/O86RcxMz4r/B+rrcZ876PpA3+bcdI3Ti6sBpMi9Btfreoc9Re+qDBXjSqr7Y3VnD17TcT+Sqd9b+32ueHlOiZWTr8TYGtae9Rvlilo1BgWUwkLDvccLheTs1PianlmxEEcfGcXNabcaU5UjlvWR2BoB7AObvtVeE5OEEHQvBbOUk2K2gSet/DhQNe51+fzeoUq1u5CWUjo0YKS4C1LwCP2w+Md+PqfXPamqGW+Rvl
 Gw6CeKpe
 y94VreIUm3SA0QzJvzt7f+oGY3fkhixjdCRF69QKxiZ8tLl71rev3IrF3ldj4t05XN+gatNHhsERTiKrvpA4kvpnAdj4ctcI9lHwUeVOFCHhn8D+J/qlSURecobfKtdX4Dq/9lpL+RDa885X5MmqkXJ28qeZXBlPlebfEZe9bpkmJ3HDOO1lq6UWJkbT90ifpV7GDPUG2+rnvACFQrooCxtHOBIBunKf+z+gwsgAg3T66LSoC6BsF3Y3bO7Q21dQ9KAEN
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A zswap writeback buffer displaces the swap slot's workingset shadow, and
a new shadow is minted when the buffer is freed, at writeback completion,
or by reclaim if the completion could not free it. The slot then looks
recently evicted while it holds cold data, which is why it was written
back.

Keep the displaced shadow in the buffer's folio->index field, which
nothing uses while the folio sits in the swap cache unmapped: it has no
->mapping, and its swap entry lives in ->swap. When the folio leaves the
swap cache, give that shadow back to the slot instead of minting a new
one.

But folio->index of an unmapped swap cache folio is not always free: a
folio shmem swapped out keeps its file offset there. So use a tag on
bit 63 of folio->index, which a shmem file offset cannot reach on
64-bit. To make room for the tag without reserving a bit of the shadow,
i.e. without requiring that its bit 63 is never set, store the shadow
shifted right by one: as an xarray value, its bit 0 is always set, so
dropping it loses nothing.

On 32-bit, a file offset can use every bit of folio->index, so the
shadow is not kept there. UFFDIO_MOVE can still discard the kept shadow,
and shmem zone replacement still does not transfer the refault state.

Fixes: aae466b0052e ("mm/swap: implement workingset detection for anonymous LRU")
Suggested-by: Kairui Song <ryncsn@gmail.com>
Signed-off-by: Alexandre Ghiti <alex@ghiti.fr>
---
 mm/memory.c     |  2 ++
 mm/shmem.c      |  2 ++
 mm/swap.h       | 28 ++++++++++++++++++
 mm/swap_state.c | 76 ++++++++++++++++++++++++++++++++++++++++++++++---
 mm/swapfile.c   |  2 ++
 mm/vmscan.c     |  3 +-
 6 files changed, 108 insertions(+), 5 deletions(-)

diff --git a/mm/memory.c b/mm/memory.c
index 94b0b1921f54..a449856cf31e 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -5154,6 +5154,8 @@ vm_fault_t do_swap_page(struct vm_fault *vmf)
 		goto out_page;
 	}
 
+	swap_cache_folio_swapin(folio);
+
 	/*
 	 * KSM sometimes has to copy on read faults, for example, if
 	 * folio->index of non-ksm folios would be nonlinear inside the
diff --git a/mm/shmem.c b/mm/shmem.c
index 2875c90db9aa..1ff345212698 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -2656,6 +2656,8 @@ static int shmem_swapin_folio(struct inode *inode, pgoff_t index,
 	 */
 	arch_swap_restore(folio_swap(swap, folio), folio);
 
+	swap_cache_folio_swapin(folio);
+
 	if (shmem_should_replace_folio(folio, gfp)) {
 		error = shmem_replace_folio(&folio, gfp, info, index, vma);
 		if (error)
diff --git a/mm/swap.h b/mm/swap.h
index 778c0b2c10bf..5f85e44ccffc 100644
--- a/mm/swap.h
+++ b/mm/swap.h
@@ -319,6 +319,7 @@ struct folio *__swap_cache_alloc_folio(swp_entry_t target_entry, gfp_t gfp_mask,
 struct folio *__swap_cache_alloc_folio_norefault(swp_entry_t entry, gfp_t gfp,
 						 struct mempolicy *mpol,
 						 pgoff_t ilx);
+void swap_cache_folio_swapin(struct folio *folio);
 /* Below helpers require the caller to lock and pass in the swap cluster. */
 void __swap_cache_add_folio(struct swap_cluster_info *ci,
 			    struct folio *folio, swp_entry_t entry);
@@ -358,6 +359,24 @@ static inline bool swap_entry_synchronous(struct swap_info_struct *si,
 	       zswap_is_present(entry, 1);
 }
 
+/*
+ * Tags the shadow kept in folio->index by a swap cache folio not allocated by
+ * a swap-in, such as the zswap writeback buffer.
+ */
+#define SWAP_SHADOW_TAG	BIT(BITS_PER_LONG - 1)
+
+/* Only if a shmem file offset left in folio->index cannot reach the tag. */
+static inline bool swap_cache_keeps_shadow(void)
+{
+	return (MAX_LFS_FILESIZE >> PAGE_SHIFT) < SWAP_SHADOW_TAG;
+}
+
+static inline bool swap_cache_folio_has_shadow(const struct folio *folio)
+{
+	return swap_cache_keeps_shadow() && folio_test_swapcache(folio) &&
+	       !folio->mapping && (folio->index & SWAP_SHADOW_TAG);
+}
+
 #else /* CONFIG_SWAP */
 
 static inline struct swap_cluster_info *swap_cluster_get_and_lock(
@@ -480,6 +499,15 @@ static inline void swap_cache_del_folio(struct folio *folio)
 {
 }
 
+static inline bool swap_cache_folio_has_shadow(const struct folio *folio)
+{
+	return false;
+}
+
+static inline void swap_cache_folio_swapin(struct folio *folio)
+{
+}
+
 static inline void __swap_cache_del_folio(struct swap_cluster_info *ci,
 		struct folio *folio, swp_entry_t entry, void *shadow,
 		bool swapout)
diff --git a/mm/swap_state.c b/mm/swap_state.c
index 5ccd93946132..a95f6c61ff7a 100644
--- a/mm/swap_state.c
+++ b/mm/swap_state.c
@@ -269,6 +269,15 @@ void __swap_cache_add_folio(struct swap_cluster_info *ci,
 	lruvec_stat_mod_folio(folio, NR_SWAPCACHE, nr_pages);
 }
 
+static void *swap_cache_folio_take_shadow(struct folio *folio)
+{
+	unsigned long val = folio->index & ~SWAP_SHADOW_TAG;
+
+	folio->index = 0;
+
+	return (void *)((val << 1) | 1);
+}
+
 static void __swap_cache_do_del_folio(struct swap_cluster_info *ci,
 				      struct folio *folio,
 				      swp_entry_t entry, void *shadow)
@@ -284,6 +293,10 @@ static void __swap_cache_do_del_folio(struct swap_cluster_info *ci,
 	VM_WARN_ON_ONCE_FOLIO(!folio_test_swapcache(folio), folio);
 	VM_WARN_ON_ONCE_FOLIO(folio_test_writeback(folio), folio);
 
+	/* A writeback folio gives the slot back the shadow it displaced. */
+	if (swap_cache_folio_has_shadow(folio))
+		shadow = swap_cache_folio_take_shadow(folio);
+
 	si = __swap_entry_to_info(entry);
 	ci_start = swp_cluster_offset(entry);
 	ci_end = ci_start + nr_pages;
@@ -469,6 +482,9 @@ static struct folio *__swap_cache_alloc(struct swap_cluster_info *ci,
 	if (unlikely(!folio))
 		return ERR_PTR(-ENOMEM);
 
+	/* See swap_cache_folio_has_shadow(): the allocator leaves it as is. */
+	folio->index = 0;
+
 	/* Double check the range is still not in conflict */
 	spin_lock(&ci->lock);
 	err = __swap_cache_add_check(ci, targ_entry, nr_pages, &shadow, &memcg_id);
@@ -581,7 +597,9 @@ struct folio *__swap_cache_alloc_folio(swp_entry_t targ_entry, gfp_t gfp,
  *
  * Like __swap_cache_alloc_folio() for an order-0 folio, but for a folio that
  * is not a swap-in, such as the buffer zswap writeback writes the slot's data
- * out from: its refault is not evaluated.
+ * out from: its refault is not evaluated, and the folio keeps the shadow it
+ * displaced in folio->index, which goes back to the slot when the folio leaves
+ * the swap cache, or to the refault of a swap-in that finds it.
  *
  * Context: Caller must protect the swap device with reference count or locks.
  * Return: Returns the folio if allocation succeeded and folio is in the swap
@@ -591,8 +609,15 @@ struct folio *__swap_cache_alloc_folio_norefault(swp_entry_t entry, gfp_t gfp,
 						 struct mempolicy *mpol,
 						 pgoff_t ilx)
 {
-	return __swap_cache_alloc(__swap_entry_to_cluster(entry), entry, gfp, 0,
-				  NULL, mpol, ilx, NULL);
+	struct folio *folio;
+	void *shadow;
+
+	folio = __swap_cache_alloc(__swap_entry_to_cluster(entry), entry, gfp, 0,
+				   NULL, mpol, ilx, &shadow);
+	if (!IS_ERR(folio))
+		folio->index = SWAP_SHADOW_TAG | ((unsigned long)shadow >> 1);
+
+	return folio;
 }
 
 /**
@@ -608,6 +633,10 @@ void swap_writeback_dropbehind_folio(struct folio *folio)
 
 	folio_lock(folio);
 
+	/* A swapin took the folio over and added it to the LRU itself. */
+	if (!folio_test_dropbehind(folio))
+		goto out;
+
 	/* The folio was allocated off the LRU and nothing re-adds it here. */
 	VM_WARN_ON_ONCE_FOLIO(folio_test_lru(folio), folio);
 
@@ -629,14 +658,53 @@ void swap_writeback_dropbehind_folio(struct folio *folio)
 		/* Raced: the folio is now owned by the swapin; put it back. */
 		folio_clear_dropbehind(folio);
 		folio_add_lru(folio);
+		/*
+		 * A swap-in waiting on the folio lock can only isolate the
+		 * folio, to evaluate its refault, once it is out of this
+		 * CPU's LRU batch.
+		 */
+		if (swap_cache_folio_has_shadow(folio))
+			lru_add_drain();
 	}
 
 	mem_cgroup_put(memcg);
-
+out:
 	folio_unlock(folio);
 	folio_put(folio);
 }
 
+/**
+ * swap_cache_folio_swapin - handle a swap cache folio found by a swap-in
+ * @folio: the swap cache folio the swap-in found
+ *
+ * A folio that was not allocated by a swap-in, such as the one zswap
+ * writeback writes a slot out from, can keep the shadow it displaced from the
+ * slot in folio->index, see swap_cache_folio_has_shadow(). A swap-in that finds
+ * such a folio takes the shadow and evaluates the refault from it, as it would
+ * have for a folio it allocated. A folio still kept off the LRU as dropbehind
+ * is then added to the LRU, after the refault is evaluated, as any swap-in
+ * does. The refault of a folio already on the LRU goes through
+ * workingset_refault_lru_managed() instead.
+ *
+ * Context: @folio must be locked.
+ */
+void swap_cache_folio_swapin(struct folio *folio)
+{
+	void *shadow = NULL;
+
+	if (swap_cache_folio_has_shadow(folio))
+		shadow = swap_cache_folio_take_shadow(folio);
+
+	if (folio_test_dropbehind(folio)) {
+		folio_clear_dropbehind(folio);
+		if (shadow)
+			workingset_refault(folio, shadow);
+		folio_add_lru(folio);
+	} else if (shadow) {
+		workingset_refault_lru_managed(folio, shadow);
+	}
+}
+
 /*
  * If we are the only user, then try to free up the swap cache.
  *
diff --git a/mm/swapfile.c b/mm/swapfile.c
index d59fa8220862..b778b375d955 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -2574,6 +2574,8 @@ static int unuse_pte(struct vm_area_struct *vma, pmd_t *pmd,
 		return 0;
 	}
 
+	swap_cache_folio_swapin(folio);
+
 	swapcache = folio;
 	folio = ksm_might_need_to_copy(folio,
 				       folio_file_page(folio, swp_offset(entry)), vma, addr);
diff --git a/mm/vmscan.c b/mm/vmscan.c
index 3db55735b862..2ded41f9c92f 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -692,7 +692,8 @@ static int __remove_mapping(struct address_space *mapping, struct folio *folio,
 	if (folio_test_swapcache(folio)) {
 		swp_entry_t swap = folio->swap;
 
-		if (reclaimed && !mapping_exiting(mapping))
+		if (reclaimed && !mapping_exiting(mapping) &&
+		    !swap_cache_folio_has_shadow(folio))
 			shadow = workingset_eviction(folio, target_memcg);
 		__swap_cache_del_folio(ci, folio, swap, shadow, true);
 		swap_cluster_unlock_irq(ci);
-- 
2.53.1-Meta


