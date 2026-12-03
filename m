Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 759F8606A32D
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 18:14:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mePcaPse
Received: by kanga.kvack.org (Postfix)
	id 941736B05C3; Thu,  3 Dec 2026 13:14:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8CA5D6B05C4; Thu,  3 Dec 2026 13:14:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7B97F6B05C5; Thu,  3 Dec 2026 13:14:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 53D076B05C3
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:14:20 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id CE933120768
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 18:14:19 +0000 (UTC)
X-FDA: 85503471438.20.5339B2A
Received: from mta0.migadu.com (out-17.mta0.migadu.com [91.218.175.17])
	by imf13.hostedemail.com (Postfix) with ESMTP id C1D542000A
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 18:14:17 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=mePcaPse;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf13.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.17 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796321658;
	b=sg5i9ULY7w1UzovKECbbyvNWT5onNoNymjuVEiabVkgnhnAE0yy5StgVgpAZNhWTPxkwFi
	o6dyPNedFr0j6T+m5KG4wbY2aD0vIpBXTypeA5QzlxvZihO+e5u8yfJM8dWn+XDq54ynny
	LLZJCildd+wMAC8YBUlqPuZQ1Le8rys=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796321658;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=u8uxuAmEUQjrCcAUMYE2Eqf48Ma/WetFCydZJ2Dxav0=;
	b=G5W2314GGHT3UXthqffQoGLtYCM1VsKM+Dx9WmqCUs3vBUJX7JHwSBXDK42BaQH07ilIa/
	UU7iY8yYEXHEnneLpgc5H3/mebBPUrAW0NdWD1ziNUuzTgBFC16K8FPPLDylsUEankruq/
	3kXKIDFNYqrmJ8UFiMh0V1gSy/43TQQ=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=mePcaPse;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf13.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.17 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=s+nPo2OdNIbiTNvP51k0ovavARtAj3XswhW1wkUjvX0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796321656; v=1; x=1796926456;
 b=mePcaPseSAW5L2st6jYu7Gw0mKgWhky9Wz+LfXB10j6oXIb2Y2iclASvs3V2XjUOt3+dYKqc
 6pFkGc13LoO57uMDRAx/SybBUDqdagJtKjl7MWIohw4tTx//eL/PIs6/Tn6+GrWAlga0ZHqpysN
 SGgbVXZfne9bpxMFfAEZJBC0=
X-Envelope-To: linux-mm@kvack.org
Received: by mta11.migadu.com with ESMTPS id f09309763f2e8cdc;
	Thu, 03 Dec 2026 18:14:16 +0000
X-Mizu-Trace-ID: f09309763f2e8cdc
X-Migadu-Flow: FLOW_OUT
From: Baoquan He <baoquan.he@linux.dev>
To: linux-mm@kvack.org
Cc: akpm@linux-foundation.org,
	david@kernel.org,
	chrisl@kernel.org,
	kasong@tencent.com,
	hannes@cmpxchg.org,
	corbet@lwn.net,
	yosry@kernel.org,
	nphamcs@gmail.com,
	muchun.song@linux.dev,
	baohua@kernel.org,
	youngjun.park@lge.com,
	hughd@google.com,
	baolin.wang@linux.alibaba.com,
	baoquan.he@linux.dev,
	Baoquan He <hebaoquan@kylinos.cn>
Subject: [PATCH v2 08/32] mm, swap: reclaim physical slots backing cache-only xswap entries
Date: Fri,  4 Dec 2026 02:12:55 +0800
Message-ID: <20261203181319.901844-9-baoquan.he@linux.dev>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261203181319.901844-1-baoquan.he@linux.dev>
References: <20261203181319.901844-1-baoquan.he@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-type: text/plain
Content-Transfer-Encoding: 8bit
X-Stat-Signature: fmeua13fny3ipgphzi457jr4mennw3ws
X-Rspamd-Queue-Id: C1D542000A
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796321657-261488
X-HE-Meta: U2FsdGVkX18esXKIhkZtcacTmBkgxdi4kOvnUsF//tBFTU1UPRSrurlWo7ODEQpcC6g/3V7iAMAXSVvsxQmauGDJbWXM3Fw/kndBB49DnRQk1hIeTLNXg5lpJZhGpXBz7f3Pi80edFuAy8tdvr1gi82/3qzG8+5IsSxMwSANBgPAWNiG6Msw7DWthQIxXIq/3zwUfmoyxzLNtWIsZgCi0DpLbpuwtAgOZqy4N9kievG337bFQRvX50FfRrxB4fGODs69GW6IoWlbuYJ3vti4DvApSQYb8ATdpDLyZpsL8rmaVC2XHsB9kzxVhpRiJC5YFLu+tHxRN5s5GcREvQ/gBUzcgD4RO0iBa6xd58ByrquvEcJuaP7bkGPZwWFnZ1KLuOFr6E05OVqEHatAyMPYtyaNK6wQbc+pLT0NsB6S+mdu4xF7AIoWyHlrROBLWASpq+8PQeRVrlJQ1mA+0PgVMWHcSi/iAhfeyVsaWacXSqEMt6EqrBXNmawnAL5zeflaLQXnXIEIafZD6/FgwCbewQXv9Cob+YGGcyui3QJwrMQWte6nTWg2eWJXT8BfwZCJBolKk+a9tSHQKZ5LzNzGQxNos3pQy9Dzn6Ebhys0QW6uhGH6jVw4ZkPfRpfTPG9NajAaEFEf+v2KYt3vDmDyEqL71oV4SBX7tmKVrKvyDzDuVhLsZLj8Qahd7b6bjZfonNsRKdXy2V9vPGdp3gbhPlsTCA4WR9HF6JuC73uf/Aeoj7uUv2rzSdOJVqJvvk3+N6Ay0kIbhECptkGOx2nHr9WZRBUG/qyn8pXeyjkvR0vm+Enq4QtdIq+dQnSvzsTsjExeWxJsQQxYAPaoTz3yOdlofqY6rNwt3MAGZmXZO91NviAipOW1UeFMU/w8x9OU0yEEg0Ph/WTov7CWaiSEuz4DKHVsGQW6C0qJPq/XlZNE1rFj7HKzlxYM3Tx4v7XH7gfIiMUvI6xr8mKNmdB
 QN9vQ5cT
 m2m17EG/xYgp8IM35vm9IFLJcpeqP5AnTYnACVaGBaVsPJN3s6ZjJVhDohHii5nHgQWGGd836jbVRe2prhWzv0NIDJf9mxnR3Cq+nkItceF7ZjOOQ/yWUN/lW4iI5d9pyp0RVrKX9LPvVqYs/ciEjYRJDn7IkYqLQ0/8IToXAWN6T+8ObKYtKy0KNV45iTIQx35u6rYk/dSVkUumkZh2XcBX8rALLOsgvQx5ASY2FQFYbgjVTkbyeZnc0wsMHSbVyZOmKavAIrwuIkxbIEH93cGbFE8mM5j5HIkNCb6WO8L8ks4IyCMcdmHDhmJjRMNcF34FDmk6AMWHOpfjYfRxY1JsalPP3AGDeoL0nL2t0Tl6fHVleoYtZJbJSEmrgCYK//ifqwJ3ijrnT77I456xAxHT2LwqjYkna076UAcZtTTZb0c8eUrRsBLTKPUjvFoL30BRgZCm5oht1CCX4bq073kPMoQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Baoquan He <hebaoquan@kylinos.cn>

The swap count of an xswap entry can drop to 0 while its folio is still
in the swap cache, which leaves the physical slot redundant but occupied
until the folio leaves the cache. This happens when the page is faulted
back in during its write to the backend: do_swap_page() does not wait for
writeback, folio_free_swap() refuses a folio under writeback, and a
real-device write does not drop the cache when it completes.

Mark the slot with a cache-only bit in the swap table entry that points
back to the owner, set when the count drops to 0 and cleared when the
slot is reused. Check that the physical slot still points back to the
entry before touching the bit. The physical reclaim scanner already walks
full clusters; make it free the slots with the bit set. It reads the bit
directly, without the xswap cluster lock, which would invert the lock
order. A cache-only slot in a non-full cluster waits until the cluster
fills.

Co-developed-by: Nhat Pham <nphamcs@gmail.com>
Signed-off-by: Nhat Pham <nphamcs@gmail.com>
Signed-off-by: Baoquan He <hebaoquan@kylinos.cn>
---
 mm/swap_table.h |  37 ++++++++++-
 mm/swapfile.c   | 168 +++++++++++++++++++++++++++++++++++++++++++++++-
 2 files changed, 201 insertions(+), 4 deletions(-)

diff --git a/mm/swap_table.h b/mm/swap_table.h
index eadd0547d2ad..f27cb1ba385e 100644
--- a/mm/swap_table.h
+++ b/mm/swap_table.h
@@ -95,21 +95,52 @@ struct swap_memcg_table {
  * Pointer-tagged swap table entry: the reverse map from a physical slot to
  * the xswap entry it backs. Layout:
  *
- *   Pointer:  | xswap_type(8) | xswap_offset(53) |100|
+ *   Pointer:  |C| xswap_type(7) | xswap_offset(53) |100|
  *
  * The low three bits identify the entry: 0b000 is a free, bad or hibernation
  * slot, a shadow entry ends in 0b01 and a cached folio in 0b10, which leaves
- * 0b100 as the only marker still free.
+ * 0b100 as the only marker still free. C is SWP_RMAP_CACHE_ONLY, the one
+ * bit left at the top.
  */
 #define SWP_TB_PTR_MARK			0b100UL
 #define SWP_TB_PTR_OFF_BITS		53
-#define SWP_TB_PTR_TYPE_BITS		8
+#define SWP_TB_PTR_TYPE_BITS		7
 #define SWP_TB_PTR_OFF_SHIFT		3
 #define SWP_TB_PTR_TYPE_SHIFT		(SWP_TB_PTR_OFF_SHIFT + \
 					 SWP_TB_PTR_OFF_BITS)
 #define SWP_TB_PTR_OFF_MASK		((1UL << SWP_TB_PTR_OFF_BITS) - 1)
 #define SWP_TB_PTR_TYPE_MASK		((1UL << SWP_TB_PTR_TYPE_BITS) - 1)
 
+/*
+ * Set when the xswap entry owning a physical slot has swap count 0 but its
+ * folio is still in the swap cache. The slot is redundant then, and the
+ * physical reclaim scanner may free it. The bit sits on the physical slot
+ * so that scanner can read it without the xswap cluster lock.
+ */
+#define SWP_RMAP_CACHE_ONLY		(1UL << (BITS_PER_LONG - 1))
+
+/* swp_type() must fit, and SWP_RMAP_CACHE_ONLY must own the top bit. */
+static_assert(BITS_PER_LONG - SWP_TYPE_SHIFT <= SWP_TB_PTR_TYPE_BITS,
+	      "xswap rmap type field is too narrow");
+static_assert(SWP_TB_PTR_TYPE_SHIFT + SWP_TB_PTR_TYPE_BITS == BITS_PER_LONG - 1,
+	      "xswap rmap fields do not pack");
+
+static inline void swap_rmap_mark_cache_only(struct swap_cluster_info *ci,
+					     unsigned int off)
+{
+	atomic_long_t *table = rcu_dereference_check(ci->table, true);
+
+	atomic_long_or(SWP_RMAP_CACHE_ONLY, &table[off]);
+}
+
+static inline void swap_rmap_clear_cache_only(struct swap_cluster_info *ci,
+					      unsigned int off)
+{
+	atomic_long_t *table = rcu_dereference_check(ci->table, true);
+
+	atomic_long_and(~SWP_RMAP_CACHE_ONLY, &table[off]);
+}
+
 static inline bool swp_tb_is_pointer(unsigned long swp_tb)
 {
 	return (swp_tb & (BIT(3) - 1)) == SWP_TB_PTR_MARK;
diff --git a/mm/swapfile.c b/mm/swapfile.c
index a9d7ba3d2692..aeaf36776ef7 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -95,6 +95,14 @@ static void xswap_release_slot_backend(struct swap_info_struct *si,
 				       unsigned int slot);
 static void xswap_free_xs_table(struct swap_info_struct *si,
 				struct swap_cluster_info *ci);
+static void xswap_mark_cache_only(struct swap_info_struct *si,
+				  struct swap_cluster_info *ci,
+				  unsigned int slot);
+static void xswap_clear_cache_only(struct swap_info_struct *si,
+				   struct swap_cluster_info *ci,
+				   unsigned int start, unsigned int nr);
+static int xswap_reclaim_backing(struct swap_info_struct *si,
+				 unsigned long offset, swp_entry_t xentry);
 
 static int xswap_create(int prio);
 static int xswap_create_by_name(const char *name, int swap_flags);
@@ -1324,6 +1332,10 @@ static void swap_reclaim_full_clusters(struct swap_info_struct *si, bool force)
 	if (force)
 		to_scan = swap_usage_in_pages(si) / SWAPFILE_CLUSTER;
 
+	/*
+	 * Only full clusters are scanned.  A cache-only slot in a non-full
+	 * cluster stays until the cluster fills or the device goes away.
+	 */
 	while ((ci = isolate_lock_cluster(si, &si->full_clusters))) {
 		offset = cluster_offset(si, ci);
 		end = min(si->max, offset + SWAPFILE_CLUSTER);
@@ -1340,6 +1352,18 @@ static void swap_reclaim_full_clusters(struct swap_info_struct *si, bool force)
 					offset += abs(nr_reclaim);
 					continue;
 				}
+#ifdef CONFIG_XSWAP
+			} else if (swp_tb_is_pointer(swp_tb) &&
+				   (swp_tb & SWP_RMAP_CACHE_ONLY)) {
+				spin_unlock(&ci->lock);
+				nr_reclaim = xswap_reclaim_backing(si, offset,
+						xswap_rmap_to_entry(swp_tb));
+				spin_lock(&ci->lock);
+				if (nr_reclaim) {
+					offset += abs(nr_reclaim);
+					continue;
+				}
+#endif
 			}
 			offset++;
 		}
@@ -1953,6 +1977,10 @@ static void swap_put_entries_cluster(struct swap_info_struct *si,
 			}
 			/* count will be 0 after put, slot can be reclaimed */
 			need_reclaim = true;
+#ifdef CONFIG_XSWAP
+			if (ci->xs_table)
+				xswap_mark_cache_only(si, ci, ci_off);
+#endif
 		}
 		/*
 		 * A count != 1 or cached slot can't be freed. Put its swap
@@ -2059,6 +2087,10 @@ static int swap_dup_entries_cluster(struct swap_info_struct *si,
 			goto failed;
 		}
 	} while (++ci_off < ci_end);
+#ifdef CONFIG_XSWAP
+	if (ci->xs_table)
+		xswap_clear_cache_only(si, ci, ci_start, nr);
+#endif
 	swap_cluster_unlock(ci);
 	return 0;
 failed:
@@ -3362,6 +3394,129 @@ static void xswap_release_slot_backend(struct swap_info_struct *si,
 		xswap_free_phys_slot(psi, entry, phys);
 }
 
+/*
+ * Mark the physical slot backing xswap slot @slot as cache-only. Its folio
+ * is in the swap cache, so the physical copy is redundant. The physical
+ * cluster lock is needed: xswap_free_phys_slot() clears the rmap under it.
+ *
+ * The caller holds the xci lock, so the backend record cannot be cleared.
+ * A live record keeps the physical slot counted, and physical teardown
+ * cannot free cluster_info while the slot is counted.
+ */
+static void xswap_mark_cache_only(struct swap_info_struct *si,
+				  struct swap_cluster_info *ci,
+				  unsigned int slot)
+{
+	struct swap_cluster_info *pci;
+	swp_entry_t xentry = swp_entry(si->type, cluster_offset(si, ci) + slot);
+	swp_entry_t phys = { .val = READ_ONCE(ci->xs_table[slot]) };
+	unsigned long swp_tb;
+
+	if (!phys.val)
+		return;			/* still in zswap, no backend */
+	pci = __swap_entry_to_cluster(phys);
+	spin_lock(&pci->lock);
+	swp_tb = __swap_table_get(pci, swp_cluster_offset(phys));
+	if (swp_tb_is_pointer(swp_tb) &&
+	    xswap_rmap_to_entry(swp_tb).val == xentry.val)
+		swap_rmap_mark_cache_only(pci, swp_cluster_offset(phys));
+	spin_unlock(&pci->lock);
+}
+
+/*
+ * Clear the cache-only mark of slots that were re-referenced. A slot that
+ * was cache-only had count 0, so count 1 is exactly the one to clear.
+ */
+static void xswap_clear_cache_only(struct swap_info_struct *si,
+				   struct swap_cluster_info *ci,
+				   unsigned int start, unsigned int nr)
+{
+	unsigned int slot;
+
+	for (slot = start; slot < start + nr; slot++) {
+		struct swap_cluster_info *pci;
+		swp_entry_t xentry = swp_entry(si->type,
+					       cluster_offset(si, ci) + slot);
+		unsigned long xswp_tb, pswp_tb;
+		swp_entry_t phys;
+
+		xswp_tb = __swap_table_get(ci, slot);
+		if (!swp_tb_is_folio(xswp_tb) || swp_tb_get_count(xswp_tb) != 1)
+			continue;
+		phys.val = READ_ONCE(ci->xs_table[slot]);
+		if (!phys.val)
+			continue;
+		pci = __swap_entry_to_cluster(phys);
+		spin_lock(&pci->lock);
+		pswp_tb = __swap_table_get(pci, swp_cluster_offset(phys));
+		if (swp_tb_is_pointer(pswp_tb) &&
+		    xswap_rmap_to_entry(pswp_tb).val == xentry.val)
+			swap_rmap_clear_cache_only(pci, swp_cluster_offset(phys));
+		spin_unlock(&pci->lock);
+	}
+}
+
+/*
+ * Try to reclaim the physical slot backing cache-only @xentry. The physical
+ * cluster lock must not be held. Returns the slots from @offset to the end
+ * of the slot range, negated if the free failed, or 0 if @offset
+ * turned out not to be the folio's slot.
+ */
+static int xswap_reclaim_backing(struct swap_info_struct *si,
+				 unsigned long offset, swp_entry_t xentry)
+{
+	struct swap_info_struct *xsi;
+	struct swap_cluster_info *xci;
+	swp_entry_t first;
+	struct folio *folio;
+	unsigned long xoff, i;
+	int ret = 0;
+
+	/* @xentry can name a device that is going away right now. */
+	xsi = get_swap_device(xentry);
+	if (IS_ERR_OR_NULL(xsi))
+		return 0;
+
+	folio = swap_cache_get_folio(xentry);
+	if (!folio)
+		goto out_put;
+	if (!folio_trylock(folio)) {
+		folio_put(folio);
+		goto out_put;
+	}
+
+	/*
+	 * The folio must own @xentry, and @offset must be the slot this device
+	 * holds for that page of the folio. Otherwise the rmap went stale.
+	 */
+	if (!folio_matches_swap_entry(folio, xentry))
+		goto out;
+	i = xentry.val - folio->swap.val;
+	xoff = swp_offset(folio->swap);
+	xci = swap_cluster_lock(xsi, xoff);
+	if (!xci)
+		goto out;
+	first = xswap_slot_backend(xci, xoff % SWAPFILE_CLUSTER);
+	swap_cluster_unlock(xci);
+	if (!first.val || swp_type(first) != si->type ||
+	    swp_offset(first) + i != offset)
+		goto out;
+
+	/*
+	 * The rest of the slot range is ours: skip it, whether or not the
+	 * free succeeds.
+	 */
+	ret = folio_nr_pages(folio) - i;
+	if (!folio_free_swap(folio))
+		ret = -ret;
+out:
+	folio_unlock(folio);
+	folio_put(folio);
+out_put:
+	put_swap_device(xsi);
+	return ret;
+}
+
 /*
  * A written-back slot has no folio of its own here, so the unuse loop would
  * skip it. Resolve it through the reverse mapping and free both sides.
@@ -4635,7 +4790,18 @@ swp_entry_t xswap_backend_alloc(swp_entry_t entry)
 
 	ci = swap_cluster_lock(si, off);
 	if (ci) {
-		recorded = xswap_slot_set_backend(ci, off % SWAPFILE_CLUSTER, phys);
+		unsigned int slot = off % SWAPFILE_CLUSTER;
+		unsigned long swp_tb;
+
+		recorded = xswap_slot_set_backend(ci, slot, phys);
+		/*
+		 * The folio can lose its last reference while the owner is
+		 * not recorded yet; that path cannot mark the slot for us.
+		 */
+		swp_tb = __swap_table_get(ci, slot);
+		if (recorded && swp_tb_is_folio(swp_tb) &&
+		    !swp_tb_get_count(swp_tb))
+			xswap_mark_cache_only(si, ci, slot);
 		swap_cluster_unlock(ci);
 	}
 
-- 
2.54.0


