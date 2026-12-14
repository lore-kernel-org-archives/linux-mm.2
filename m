Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6205D606A32D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 03:00:14 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 9134B6B05DA; Sun, 13 Dec 2026 22:00:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8C34C6B05DC; Sun, 13 Dec 2026 22:00:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 800426B05DD; Sun, 13 Dec 2026 22:00:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4B6706B05DA
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 22:00:09 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id CAD2E80243
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:00:08 +0000 (UTC)
X-FDA: 85541084496.16.DD1E317
Received: from lgeamrelo03.lge.com (lgeamrelo03.lge.com [156.147.51.102])
	by imf16.hostedemail.com (Postfix) with ESMTP id 003E6180006
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:00:05 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=none;
	spf=pass (imf16.hostedemail.com: domain of youngjun.park@lge.com designates 156.147.51.102 as permitted sender) smtp.mailfrom=youngjun.park@lge.com;
	dmarc=pass (policy=none) header.from=lge.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797217207;
	b=W/z5ZxXLffH/frP6Ky8vzbS4RAA9y17d1S4uYMLOEbG0FvInW3tsPEEa14QaE/42Kc8wqP
	X3b3bukm/1UIq+D+xnTwtdSZFITBPiJ8ttkvjTjBu8NfSOr4hUjaGMFcQUVBlVzHQf9Vqx
	pZ4q+vpQaL8snyG7RZxbl51TbA1adTs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797217207;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=hHa5UxWDbKnLwhakNkukfG/LyZOthioc8QuJXyNRt/w=;
	b=6xGZFODvY5CLFyL2r5Hw67Tfm4BOSPRTcnnIvZX0Z2nwa3tmiAIWTTRt7XKQU5ffoO22wQ
	7sxTUTt5bdNUGa08iVYIG+lnoF9xyqZ6SVurt+8R3CrWGQiMiU4weKG8X2S4YqsFwJSwvy
	1hViXWigr5b8jccKwg/Lev6qXkUBcDQ=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=none;
	spf=pass (imf16.hostedemail.com: domain of youngjun.park@lge.com designates 156.147.51.102 as permitted sender) smtp.mailfrom=youngjun.park@lge.com;
	dmarc=pass (policy=none) header.from=lge.com
Received: from unknown (HELO yjaykim-PowerEdge-T330.lge.net) (10.177.112.156)
	by 156.147.51.102 with ESMTP; 14 Dec 2026 12:00:02 +0900
X-Original-SENDERIP: 10.177.112.156
X-Original-MAILFROM: youngjun.park@lge.com
From: Youngjun Park <youngjun.park@lge.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org
Cc: Youngjun Park <youngjun.park@lge.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Yosry Ahmed <yosry.ahmed@linux.dev>,
	Lian Wang <lianux.mm@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v13 1/2] mm: swap: skip swap devices above the memcg max swap priority
Date: Mon, 14 Dec 2026 11:59:55 +0900
Message-Id: <20261214025956.3098618-2-youngjun.park@lge.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214025956.3098618-1-youngjun.park@lge.com>
References: <20261214025956.3098618-1-youngjun.park@lge.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 003E6180006
X-Stat-Signature: mqsu34thngq775ax1gn8ay6u7sntxfxu
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797217205-239445
X-HE-Meta: U2FsdGVkX1/MjGk4B6RFWViYvhOvYvwGBKB4ftt0RjdlAVs1Cpgl9C8RNoJ08wSdeGB9KKQZA3UkTzhuDYNHkIru0iDMrTFuZKBlxVNt1NSUMx4y0spVK3rB+Q62zXX/VeHPj8HdtTLm/MkRUD7j46xhnMd9xOTp//sIKNGRBO1zgkus4ffoHR48JJoky/Nsfi2hDMXpY+muZi03uG6vpXLvFavNxdptAO7mrw1Uv0HkEFwU3qzahrmVcFACv7xefK7Bhls9xhT52G7oSTgJSRNmyQtBPrqsIncPaIZ2pdtFAPjw9gdbQoLYkiKZSPyYs3ngb7F2POSA1+4Gdt7S+bam7pFJn/kvQD24TY+FMG6vsklsYd9wCatsvbq9nvB/ZNWcSW0p8bkR9jTNJMcUmAaPACHwGe5oZ/hY9fQqH9Ue9eOx4LdJuqNP6MazMFrbxg2JHOlCDJq0EhZ6ddmGj6NIqtM+4CxSiRIrchRPqxFY9Fo9rajd+QdYd1hOdCFXP5bcU/eaSF0r6U+wayqESsheLimOf++iiuPXThx2xBYx9NJT/SmsagX4XZ/Cc4PTu+iS9jrYZbEJQmMjnGYhtXZrm/0fr10s68KcSDriCfrxUu63QfJHqlFePVvoHmXaPWvD2s36eQJ/8Sg7BfsJJfhMU7ZCqF1zP9BdZAoStHJpnLGAJD3ffnN+Tk1etUz8FaPGc724FQVkeOdxgYQdlaKMnW2IoAFSaw2GFHEj4nJt2OyblaGWoH3vLiVadwNgGAtRa1/bLtvThSXwY+4k4roeogqWo21K7ho8Or7BibCYS4RCnsXiXN5e6/aZn4WGWt5fzuqY8Yjr1WoMRJWY3+0d3vJlKeoOrhoew7UxCj1hIk4r52vAq5NG+GYqrAmi2ML4nUbQwEfPcPU3mu7tmdP9CGW+X9PO4uFjemb9UhuscZPOidj5+gepP4BWixNYDHylj7JH02iFG8i8I4K
 DUVdc4/D
 r+ivcfxGjYEiBbSWPbWT2QaPLOCfvrq+CWDZPM2r9AlmGpds1ODDxBAqQWPcLpZS2KRxBYg7NVR0nBjpU67d57gDAyEcV3HBrcvZKOxyU/rH7wPAMy4riI/ywjsqcRo545ccyztwdM6TQ6gHgh3THOs8gZ5EnH7t7gDnOnIgpF0RfPnepFDCtinKt24y4UBegDBMSEtIMAFKS9ePxD4KubZ7k51bnLr/mcKOLFeQMwgkGUZ5o4Iknw7nq30PWkrGqHVLYEmb1LUctWs7P5r/nofQlKkOXdaesKnwDV6YbwAf9CqipKYap1kfiY9aJ9YUDJchqCpz7/PiUpQA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

To allow per-cgroup swap device selection, make the allocation paths
skip swap devices above a per-memcg maximum priority. The per-CPU cached
cluster is shared by all memcgs, so the fast path uses it only if its
device is within the limit.

If no device within the limit has space, a large folio fails with
-ENOMEM instead of -E2BIG, as splitting it would not help.

No limit can be set yet, so there is no functional change. The next
patch adds the interface to set it.

Signed-off-by: Youngjun Park <youngjun.park@lge.com>
---
 mm/swapfile.c | 48 ++++++++++++++++++++++++++++++++++++++++--------
 1 file changed, 40 insertions(+), 8 deletions(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index bad1e45878cc..2f5674324b68 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -1427,11 +1427,19 @@ static bool get_swap_device_info(struct swap_info_struct *si)
 	return true;
 }
 
+/* SWAP_PRIO_MAX, the highest swap priority, means no limit. */
+#define SWAP_PRIO_MAX	SHRT_MAX
+
+static inline short folio_max_swap_prio(struct folio *folio)
+{
+	return SWAP_PRIO_MAX;
+}
+
 /*
  * Fast path try to get swap entries with specified order from current
  * CPU's swap entry pool (a cluster).
  */
-static bool swap_alloc_fast(struct folio *folio)
+static bool swap_alloc_fast(struct folio *folio, short max_prio)
 {
 	unsigned int order = folio_order(folio);
 	struct swap_cluster_info *ci;
@@ -1441,10 +1449,11 @@ static bool swap_alloc_fast(struct folio *folio)
 	/*
 	 * Once allocated, swap_info_struct will never be completely freed,
 	 * so checking it's liveness by get_swap_device_info is enough.
+	 * The cluster is shared by all memcgs, so check the limit as well.
 	 */
 	si = this_cpu_read(percpu_swap_cluster.si[order]);
 	offset = this_cpu_read(percpu_swap_cluster.offset[order]);
-	if (!si || !offset || !get_swap_device_info(si))
+	if (!si || !offset || si->prio > max_prio || !get_swap_device_info(si))
 		return false;
 
 	ci = swap_cluster_lock(si, offset);
@@ -1461,13 +1470,15 @@ static bool swap_alloc_fast(struct folio *folio)
 }
 
 /* Rotate the device and switch to a new cluster */
-static void swap_alloc_slow(struct folio *folio)
+static void swap_alloc_slow(struct folio *folio, short max_prio)
 {
 	struct swap_info_struct *si, *next;
 
 	spin_lock(&swap_avail_lock);
 start_over:
 	plist_for_each_entry_safe(si, next, &swap_avail_head, avail_list) {
+		if (si->prio > max_prio)
+			continue;
 		/* Rotate the device and switch to a new cluster */
 		plist_requeue(&si->avail_list, &swap_avail_head);
 		spin_unlock(&swap_avail_lock);
@@ -1497,11 +1508,28 @@ static void swap_alloc_slow(struct folio *folio)
 	spin_unlock(&swap_avail_lock);
 }
 
+static bool swap_avail_within(short max_prio)
+{
+	struct swap_info_struct *si;
+	bool ret = false;
+
+	spin_lock(&swap_avail_lock);
+	if (!plist_head_empty(&swap_avail_head)) {
+		/* The last device has the lowest priority */
+		si = plist_last_entry(&swap_avail_head, struct swap_info_struct,
+				      avail_list);
+		ret = si->prio <= max_prio;
+	}
+	spin_unlock(&swap_avail_lock);
+
+	return ret;
+}
+
 /*
  * Discard pending clusters in a synchronized way when under high pressure.
  * Return: true if any cluster is discarded.
  */
-static bool swap_sync_discard(void)
+static bool swap_sync_discard(short max_prio)
 {
 	bool ret = false;
 	struct swap_info_struct *si, *next;
@@ -1509,7 +1537,7 @@ static bool swap_sync_discard(void)
 	spin_lock(&swap_lock);
 start_over:
 	plist_for_each_entry_safe(si, next, &swap_active_head, list) {
-		if (!(si->flags & SWP_PAGE_DISCARD))
+		if (!(si->flags & SWP_PAGE_DISCARD) || si->prio > max_prio)
 			continue;
 		spin_unlock(&swap_lock);
 		if (get_swap_device_info(si)) {
@@ -1807,6 +1835,7 @@ int folio_alloc_swap(struct folio *folio)
 {
 	unsigned int order = folio_order(folio);
 	unsigned int size = 1 << order;
+	short max_prio = folio_max_swap_prio(folio);
 
 	VM_BUG_ON_FOLIO(!folio_test_locked(folio), folio);
 	VM_BUG_ON_FOLIO(!folio_test_uptodate(folio), folio);
@@ -1831,12 +1860,12 @@ int folio_alloc_swap(struct folio *folio)
 
 again:
 	local_lock(&percpu_swap_cluster.lock);
-	if (!swap_alloc_fast(folio))
-		swap_alloc_slow(folio);
+	if (!swap_alloc_fast(folio, max_prio))
+		swap_alloc_slow(folio, max_prio);
 	local_unlock(&percpu_swap_cluster.lock);
 
 	if (!order && unlikely(!folio_test_swapcache(folio))) {
-		if (swap_sync_discard())
+		if (swap_sync_discard(max_prio))
 			goto again;
 	}
 
@@ -1856,6 +1885,9 @@ int folio_alloc_swap(struct folio *folio)
 		return -ENOSPC;
 	if (mem_cgroup_get_folio_swap_margin(folio) <= 0)
 		return -ENOMEM;
+	/* Splitting does not help if no device within the limit has space */
+	if (order && max_prio != SWAP_PRIO_MAX && !swap_avail_within(max_prio))
+		return -ENOMEM;
 
 	return order ? -E2BIG : -ENOMEM;
 }
-- 
2.48.1


