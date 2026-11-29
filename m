Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 84538606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 15:09:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=cn0ZSq8k
Received: by kanga.kvack.org (Postfix)
	id B7BD86B05C4; Sun, 29 Nov 2026 10:09:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AB6D76B05C5; Sun, 29 Nov 2026 10:09:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 957D46B05C6; Sun, 29 Nov 2026 10:09:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 2C0DF6B05C4
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:09:27 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 869BB406C7
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 15:09:26 +0000 (UTC)
X-FDA: 85488490332.28.68672BA
Received: from mta1.migadu.com (out-135.mta1.migadu.com [95.215.58.135])
	by imf29.hostedemail.com (Postfix) with ESMTP id 7D5EE120009
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 15:09:24 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=cn0ZSq8k;
	spf=pass (imf29.hostedemail.com: domain of baoquan.he@linux.dev designates 95.215.58.135 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795964964;
	b=Eez4PIJBw4+c+j0nbwpJhrH9KiXREuQ6H65UKmT7nCv6Ows9I477P/yKqWGmrNjj5TWYrp
	L2p3f5Bgl6ODVR8ZEFdm5BzBuX3aT373wKq9jjFTzAa8qvjCdhoBbmq3bR52D5UZExjs44
	Td3plJ+BwTmAKbLV3HCcr9op56RBG14=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795964964;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=35GC0YsfDFasyyYlVepzmz1yvZqjnN4NuJbuuT4+fD8=;
	b=2TA2BxND3K0piJfeQ0zJPIzHzY4kZ0w3f5UziR19sQIt3AjiQcPLN85fQ+iYoselbp3DT/
	6lp9BlDTX+IuoV7gxgd1hU7OtvqplRHLVjgW5I4FX6agtubYk3sVQmtU4oD1wN9c/GRW0R
	w5/FJ6ws9BL3hWJ6XLTcrWq9zxynwdw=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=cn0ZSq8k;
	spf=pass (imf29.hostedemail.com: domain of baoquan.he@linux.dev designates 95.215.58.135 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=9cQsMHmyWE/nvynW3zC5tR4AIm01a1WjEuIMfBBJGDI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795964963; v=1; x=1796569763;
 b=cn0ZSq8kOeyVTaUGV/bkc+CwBvuaFXAhP1Rwe8X6yY6MHiT/VE//YihK9FSkNzMlPKv5zHOq
 3ObRHvTzhEkSSVH0ffuhs6oiJdB7HPQxPvxe+SOo/KYQ7hBzm2pdyrdoUi2bX9Gpi23Xt2AwDYG
 5b1btJkNhbBeomLhINxmUCHs=
X-Envelope-To: linux-mm@kvack.org
Received: by mta12.migadu.com with ESMTPS id 52a4d604bfe54a11;
	Sun, 29 Nov 2026 15:09:23 +0000
X-Mizu-Trace-ID: 52a4d604bfe54a11
X-Migadu-Flow: FLOW_OUT
From: Baoquan He <baoquan.he@linux.dev>
To: linux-mm@kvack.org
Cc: akpm@linux-foundation.org,
	david@kernel.org,
	chrisl@kernel.org,
	kasong@tencent.com,
	urezki@gmail.com,
	hannes@cmpxchg.org,
	corbet@lwn.net,
	nphamcs@gmail.com,
	baohua@kernel.org,
	youngjun.park@lge.com,
	shikemeng@huaweicloud.com,
	yosry@kernel.org,
	chengming.zhou@linux.dev,
	kunwu.chan@gmail.com,
	klarasmodin@gmail.com,
	linux-kernel@vger.kernel.org,
	baoquan.he@linux.dev,
	Baoquan He <hebaoquan@kylinos.cn>
Subject: [PATCH v7 13/14] mm, swap: do not give an xswap slot to a cgroup that cannot zswap
Date: Sun, 29 Nov 2026 23:07:54 +0800
Message-ID: <20261129150755.191662-14-baoquan.he@linux.dev>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261129150755.191662-1-baoquan.he@linux.dev>
References: <20261129150755.191662-1-baoquan.he@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-type: text/plain
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 7D5EE120009
X-Stat-Signature: w3xbmzy1r93gynkk8dhpjk13p9x3uait
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795964964-407574
X-HE-Meta: U2FsdGVkX19U/Y/QpdxnzQ3Ep4GATzxsnzoB4LvVMvBn3ukKs/0IlKJSX9P2OLUJGBei/WSv7+h2O6749KRQpqPAzbm7tN7ozT16TTbrEcHS+7zM4wxJGVF7FHssYYZin4jcsbxsbqL04D6IHnbe4Bvjop9nzm6f7FqGWN9z4JtEeDid6+Lj4L0pFsvZW74pw9BPuv2CfyVID1OAIAfjKE/AgS4QGJqX1O1ObL5zjaE8Phl0E3/UqEq8wzspCrJG+eRaLIU2BFQFyXMEwFCH/WUFIuBNK1mSOXKzCFczhRmJ/3vCCCmQuDQHQgC07UYOdGK4710jiWgTtUhlr5VHWvep6dcbNKp9AtG0FqEDxk3oy1Y46A+E8hwmWAB/CymkerDtemYTIAUsZ2jaByGe67cBu01NVedXVxf8kCankn4UcpportoKUZWmaYjAciy0XBzjCaIuf7P2VDfBZql98GaJxuHanDHFf1fqsqW45ZSDlcxZ4xrJFMA3FJJ1Gwqw/l7ss/zgQ/8R/+seAqCc9HW+E+9Z5f2iGE4Jt2y0bWgD6coep4YyguhRBBTjJb4kvtIkGihOTSASEEZUd7d2fmt/nRSazafGZ+GofTbBb3q4D2nbIBsmN2JoTZ9LlDVLFw4Giv0c8DQ3uACPnhqFts8YqUr20zIUgju4fOYcKr16BsIDONLDOnQeIDnNPA6R2ZhNQveUQAxbnGSQFfpm85dM6DK7SfQ103UCoLuMT5piH+1fA+e3uN4n661U9FnrxEcsCLd9vgCFdTKxpWJNZt8YYAnP4lBP4jOIxV8fE8Lrx2z1ZCe8AtkAqyR0PQ2Thg41FZK4GRuMWrDbeM52ydzVQzvy0cre8O3GL1jFNaLhZgTXQmF17fbuUVHYaOlue3eOWys+BhhkGkv+4H6ik6bBXv9EU43f3mnhf8gtWwpFBCuDhmka91LpVCk8A0VBysbqgRCqwKCZkjmAl7P
 9mMShdp7
 M/8mNb99NYkeZUlysJpRW77ZrgA3c62zHWBiilcKM4oHK8v0c+8wCtxXIbqhVsssgIDT2rqAd/i9inzFYJaL9FpKssQKr1Yz15dGhZwwtp4IW2jVhyKz9wyibTsr4vvkKHSMZhvkr9/WhkR6JBgUylhRPWA/YDaDzKWDHS6t62vKNmFTx/PHzmIp6bLz5FU+2Wnf5Dfk3OUu/ywucR5KIYF3U8v8ynoWVSSqaPOM3/grljzmSRRsjbYKdIfbC23enr0T8B7ys9wZ8bIAH2Y7tF2KcNU1tmIP/6aVQHYDBMlKr5CcnjULatJyyEo0Bm4dldWeoOeNNotitJyYXYWZWBUlZNfjyyzXKjNdUsKd+NNL9FdA1x0uuvNjc5u8nl6V7Nr/O93o//0K/RwXd5qvWSZb+2c1CeBGHIoGlIM4CconqAxEmwUagbHgu4tETeG9ndUrkXKC9XaFUhzTD9Im1fuflKFXA1ppw4n3O5entdYnkD5TE2nw+Co0YD9hMTbrQoN/wqWS0mcOCNls=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Baoquan He <hebaoquan@kylinos.cn>

At this point, an xswap slot holds only a zswap-backed page. It has no
storage of its own. If the folio's cgroup cannot take another zswap
page, giving it an xswap slot is wasted: zswap refuses the page and the
slot cannot hold it.

Skip xswap devices when the cgroup cannot zswap, and try a physical swap
device instead.

The check is obj_cgroup_may_zswap(): zswap_store() uses the same check
but first tries to shrink the memcg, while the allocation-time check does
not, so it is stricter.

Signed-off-by: Baoquan He <hebaoquan@kylinos.cn>
---
 mm/swapfile.c | 119 ++++++++++++++++++++++++++++++++++++++++----------
 1 file changed, 97 insertions(+), 22 deletions(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index 8b2082bdac08..3a84dbd7a54c 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -226,6 +226,8 @@ static DEFINE_SPINLOCK(swap_lock);
 static unsigned int nr_swapfiles;
 atomic_long_t nr_swap_pages;
 atomic_t nr_real_swapfiles;
+/* Active xswap devices, as in nr_real_swapfiles. */
+static atomic_t nr_xswap_files;
 /*
  * Some modules use swappable objects and may try to swap them out under
  * memory pressure (via the shrinker). Before doing so, they may wish to
@@ -1197,7 +1199,7 @@ static bool swap_prefer_free_cluster(struct swap_info_struct *si)
 static unsigned long alloc_swap_scan_cluster(struct swap_info_struct *si,
 					     struct swap_cluster_info *ci,
 					     struct folio *folio,
-					     unsigned long offset)
+					     unsigned long offset, bool no_cache)
 {
 	unsigned long next = SWAP_ENTRY_INVALID, found = SWAP_ENTRY_INVALID;
 	unsigned long start = ALIGN_DOWN(offset, SWAPFILE_CLUSTER);
@@ -1238,6 +1240,9 @@ static unsigned long alloc_swap_scan_cluster(struct swap_info_struct *si,
 	relocate_cluster(si, ci);
 	swap_cluster_unlock(ci);
 	if (si->flags & SWP_SOLIDSTATE) {
+		if (no_cache &&
+		    this_cpu_read(percpu_swap_cluster.si[order]) != si)
+			return found;
 		this_cpu_write(percpu_swap_cluster.offset[order], next);
 		this_cpu_write(percpu_swap_cluster.si[order], si);
 	} else {
@@ -1249,7 +1254,7 @@ static unsigned long alloc_swap_scan_cluster(struct swap_info_struct *si,
 static unsigned long alloc_swap_scan_list(struct swap_info_struct *si,
 					  struct list_head *list,
 					  struct folio *folio,
-					  bool scan_all)
+					  bool scan_all, bool no_cache)
 {
 	unsigned long found = SWAP_ENTRY_INVALID;
 
@@ -1260,7 +1265,8 @@ static unsigned long alloc_swap_scan_list(struct swap_info_struct *si,
 		if (!ci)
 			break;
 		offset = cluster_offset(si, ci);
-		found = alloc_swap_scan_cluster(si, ci, folio, offset);
+		found = alloc_swap_scan_cluster(si, ci, folio, offset,
+						no_cache);
 		if (found)
 			break;
 	} while (scan_all);
@@ -1330,7 +1336,8 @@ static void swap_reclaim_work(struct work_struct *work)
  * cluster for current CPU too.
  */
 static unsigned long cluster_alloc_swap_entry(struct swap_info_struct *si,
-					      struct folio *folio)
+					      struct folio *folio,
+					      bool no_cache)
 {
 	struct swap_cluster_info *ci;
 	unsigned int order = likely(folio) ? folio_order(folio) : 0;
@@ -1362,7 +1369,8 @@ static unsigned long cluster_alloc_swap_entry(struct swap_info_struct *si,
 		if (cluster_is_usable(ci, order)) {
 			if (cluster_is_empty(ci))
 				offset = cluster_offset(si, ci);
-			found = alloc_swap_scan_cluster(si, ci, folio, offset);
+			found = alloc_swap_scan_cluster(si, ci, folio, offset,
+							no_cache);
 		} else {
 			swap_cluster_unlock(ci);
 		}
@@ -1372,19 +1380,20 @@ static unsigned long cluster_alloc_swap_entry(struct swap_info_struct *si,
 
 new_cluster:
 	if (swap_prefer_free_cluster(si)) {
-		found = alloc_swap_scan_list(si, &si->free_clusters, folio, false);
+		found = alloc_swap_scan_list(si, &si->free_clusters, folio, false, no_cache);
 		if (found)
 			goto done;
 	}
 
 	if (order < PMD_ORDER) {
-		found = alloc_swap_scan_list(si, &si->nonfull_clusters[order], folio, true);
+		found = alloc_swap_scan_list(si, &si->nonfull_clusters[order],
+					     folio, true, no_cache);
 		if (found)
 			goto done;
 	}
 
 	if (!swap_prefer_free_cluster(si)) {
-		found = alloc_swap_scan_list(si, &si->free_clusters, folio, false);
+		found = alloc_swap_scan_list(si, &si->free_clusters, folio, false, no_cache);
 		if (found)
 			goto done;
 	}
@@ -1400,7 +1409,7 @@ static unsigned long cluster_alloc_swap_entry(struct swap_info_struct *si,
 		 * failure is not critical. Scanning one cluster still
 		 * keeps the list rotated and reclaimed (for clean swap cache).
 		 */
-		found = alloc_swap_scan_list(si, &si->frag_clusters[order], folio, false);
+		found = alloc_swap_scan_list(si, &si->frag_clusters[order], folio, false, no_cache);
 		if (found)
 			goto done;
 	}
@@ -1414,11 +1423,11 @@ static unsigned long cluster_alloc_swap_entry(struct swap_info_struct *si,
 		 * Clusters here have at least one usable slots and can't fail order 0
 		 * allocation, but reclaim may drop si->lock and race with another user.
 		 */
-		found = alloc_swap_scan_list(si, &si->frag_clusters[o], folio, true);
+		found = alloc_swap_scan_list(si, &si->frag_clusters[o], folio, true, no_cache);
 		if (found)
 			goto done;
 
-		found = alloc_swap_scan_list(si, &si->nonfull_clusters[o], folio, true);
+		found = alloc_swap_scan_list(si, &si->nonfull_clusters[o], folio, true, no_cache);
 		if (found)
 			goto done;
 	}
@@ -1433,7 +1442,7 @@ static unsigned long cluster_alloc_swap_entry(struct swap_info_struct *si,
 		    READ_ONCE(si->nr_clusters_max))
 			xswap_grow(si, true);
 		found = alloc_swap_scan_list(si, &si->free_clusters,
-					     folio, false);
+					     folio, false, no_cache);
 	}
 #endif
 done:
@@ -1460,7 +1469,9 @@ static void del_from_avail_list(struct swap_info_struct *si, bool swapoff)
 		lockdep_assert_held(&si->lock);
 		si->flags &= ~SWP_WRITEOK;
 		/* Count active devices, not merely those on the avail list. */
-		if (!(si->flags & SWP_XSWAP))
+		if (si->flags & SWP_XSWAP)
+			atomic_sub(1, &nr_xswap_files);
+		else
 			atomic_sub(1, &nr_real_swapfiles);
 		atomic_long_or(SWAP_USAGE_OFFLIST_BIT, &si->inuse_pages);
 	} else {
@@ -1496,7 +1507,9 @@ static void add_to_avail_list(struct swap_info_struct *si, bool swapon)
 		lockdep_assert_held(&si->lock);
 		si->flags |= SWP_WRITEOK;
 		/* A full device is still active and skips the add below. */
-		if (!(si->flags & SWP_XSWAP))
+		if (si->flags & SWP_XSWAP)
+			atomic_add(1, &nr_xswap_files);
+		else
 			atomic_add(1, &nr_real_swapfiles);
 	} else {
 		if (!(READ_ONCE(si->flags) & SWP_WRITEOK))
@@ -1620,7 +1633,7 @@ static bool get_swap_device_info(struct swap_info_struct *si)
  * Fast path try to get swap entries with specified order from current
  * CPU's swap entry pool (a cluster).
  */
-static bool swap_alloc_fast(struct folio *folio)
+static bool swap_alloc_fast(struct folio *folio, bool may_zswap)
 {
 	unsigned int order = folio_order(folio);
 	struct swap_cluster_info *ci;
@@ -1636,11 +1649,16 @@ static bool swap_alloc_fast(struct folio *folio)
 	if (!si || !offset || !get_swap_device_info(si))
 		return false;
 
+	if (!may_zswap && (si->flags & SWP_XSWAP)) {
+		put_swap_device(si);
+		return false;
+	}
+
 	ci = swap_cluster_lock(si, offset);
 	if (cluster_is_usable(ci, order)) {
 		if (cluster_is_empty(ci))
 			offset = cluster_offset(si, ci);
-		alloc_swap_scan_cluster(si, ci, folio, offset);
+		alloc_swap_scan_cluster(si, ci, folio, offset, false);
 	} else {
 		swap_cluster_unlock(ci);
 	}
@@ -1650,18 +1668,24 @@ static bool swap_alloc_fast(struct folio *folio)
 }
 
 /* Rotate the device and switch to a new cluster */
-static void swap_alloc_slow(struct folio *folio)
+static void swap_alloc_slow(struct folio *folio, bool may_zswap)
 {
 	struct swap_info_struct *si, *next;
 
 	spin_lock(&swap_avail_lock);
 start_over:
 	plist_for_each_entry_safe(si, next, &swap_avail_head, avail_list) {
+		/*
+		 * Do not rotate a skipped device: the walk follows the
+		 * rotation and would spin forever.
+		 */
+		if (!may_zswap && (si->flags & SWP_XSWAP))
+			continue;
 		/* Rotate the device and switch to a new cluster */
 		plist_requeue(&si->avail_list, &swap_avail_head);
 		spin_unlock(&swap_avail_lock);
 		if (get_swap_device_info(si)) {
-			cluster_alloc_swap_entry(si, folio);
+			cluster_alloc_swap_entry(si, folio, !may_zswap);
 			put_swap_device(si);
 			if (folio_test_swapcache(folio))
 				return;
@@ -1979,6 +2003,17 @@ static int swap_dup_entries_cluster(struct swap_info_struct *si,
 	return err;
 }
 
+/* Can the folio's cgroup take another zswap page? */
+static bool folio_may_zswap(struct folio *folio)
+{
+	struct obj_cgroup *objcg = get_obj_cgroup_from_folio(folio);
+	bool may_zswap = !objcg || obj_cgroup_may_zswap(objcg);
+
+	if (objcg)
+		obj_cgroup_put(objcg);
+	return may_zswap;
+}
+
 /**
  * folio_alloc_swap - allocate swap space for a folio
  * @folio: folio we want to move to swap
@@ -1995,10 +2030,21 @@ int folio_alloc_swap(struct folio *folio)
 {
 	unsigned int order = folio_order(folio);
 	unsigned int size = 1 << order;
+	bool may_zswap = true;
+	bool zswap_checked = false;
 
 	VM_BUG_ON_FOLIO(!folio_test_locked(folio), folio);
 	VM_BUG_ON_FOLIO(!folio_test_uptodate(folio), folio);
 
+	/*
+	 * A folio zswap will not take must not get an xswap slot; without
+	 * a device to route away from, skip the lookup.
+	 */
+	if (atomic_read(&nr_xswap_files)) {
+		may_zswap = folio_may_zswap(folio);
+		zswap_checked = true;
+	}
+
 	if (order) {
 		/*
 		 * Reject large allocation when THP_SWAP is disabled. Check below
@@ -2017,10 +2063,17 @@ int folio_alloc_swap(struct folio *folio)
 		}
 	}
 
+	/*
+	 * Only xswap devices exist and this folio cannot use them; there is
+	 * no slot to find.
+	 */
+	if (!may_zswap && !atomic_read(&nr_real_swapfiles))
+		goto failed;
+
 again:
 	local_lock(&percpu_swap_cluster.lock);
-	if (!swap_alloc_fast(folio))
-		swap_alloc_slow(folio);
+	if (!swap_alloc_fast(folio, may_zswap))
+		swap_alloc_slow(folio, may_zswap);
 	local_unlock(&percpu_swap_cluster.lock);
 
 	if (!order && unlikely(!folio_test_swapcache(folio))) {
@@ -2028,6 +2081,20 @@ int folio_alloc_swap(struct folio *folio)
 			goto again;
 	}
 
+	/*
+	 * The gate was skipped when there was no device; one may have
+	 * appeared since, so ask the slot itself.
+	 */
+	if (unlikely(!zswap_checked && folio_test_swapcache(folio) &&
+		     (__swap_entry_to_info(folio->swap)->flags & SWP_XSWAP))) {
+		zswap_checked = true;
+		may_zswap = folio_may_zswap(folio);
+		if (!may_zswap) {
+			swap_cache_del_folio(folio);
+			goto again;
+		}
+	}
+
 	/* Need to call this even if allocation failed, for MEMCG_SWAP_FAIL. */
 	if (unlikely(mem_cgroup_try_charge_swap(folio))) {
 		swap_cache_del_folio(folio);
@@ -2045,6 +2112,13 @@ int folio_alloc_swap(struct folio *folio)
 	if (mem_cgroup_get_folio_swap_margin(folio) <= 0)
 		return -ENOMEM;
 
+	/*
+	 * Only xswap devices exist and the folio cannot use them; splitting
+	 * cannot help.
+	 */
+	if (!may_zswap && !atomic_read(&nr_real_swapfiles))
+		return -ENOMEM;
+
 	return order ? -E2BIG : -ENOMEM;
 }
 
@@ -2459,12 +2533,13 @@ swp_entry_t swap_alloc_hibernation_slot(int type)
 	if (pcp_si == si && pcp_offset) {
 		ci = swap_cluster_lock(si, pcp_offset);
 		if (cluster_is_usable(ci, 0))
-			offset = alloc_swap_scan_cluster(si, ci, NULL, pcp_offset);
+			offset = alloc_swap_scan_cluster(si, ci, NULL, pcp_offset,
+							 false);
 		else
 			swap_cluster_unlock(ci);
 	}
 	if (!offset)
-		offset = cluster_alloc_swap_entry(si, NULL);
+		offset = cluster_alloc_swap_entry(si, NULL, false);
 	local_unlock(&percpu_swap_cluster.lock);
 	if (offset)
 		entry = swp_entry(si->type, offset);
-- 
2.54.0


