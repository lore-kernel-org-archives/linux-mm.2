Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CF38C606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 08:03:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=UK93n21B
Received: by kanga.kvack.org (Postfix)
	id CDAC06B05B0; Thu, 24 Dec 2026 03:03:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C64236B05B3; Thu, 24 Dec 2026 03:03:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B52D66B05B4; Thu, 24 Dec 2026 03:03:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 66F746B05B0
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 03:03:02 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 4A3E1160AD2
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 08:03:00 +0000 (UTC)
X-FDA: 85578135720.23.5CD1D67
Received: from canpmsgout10.his.huawei.com (canpmsgout10.his.huawei.com [113.46.200.225])
	by imf24.hostedemail.com (Postfix) with ESMTP id EB8E7180017
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 08:02:56 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=UK93n21B;
	dmarc=pass (policy=quarantine) header.from=huawei.com;
	spf=pass (imf24.hostedemail.com: domain of ruanjinjie@huawei.com designates 113.46.200.225 as permitted sender) smtp.mailfrom=ruanjinjie@huawei.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798099378;
	b=ZW8MLCd8d6H59Wh9lEi17cnGimJHD7qeFHFd67G39L+ZRtcotNju5RKMpiAMcze/uP4zrc
	glMdvE9xr2duCE2s9fNRR3JfIqaFDc3wq+Kvky9NlbffaIsMX4JlOKES8mFeA4u7ucyx3J
	8uV72bEzpWsT3w/4xjUoxmEQVuX1NwU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798099378;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Nvlwc9/dKTztCXMKvQep9aiEXygAO2MzmbMY3fpTyhg=;
	b=gzwzHtF2xwyu9e8NpSN4v1JM8cfLc1gxe980D9KLJoNe/TEYmQ2VNqKvsi0p0CFc0JE0UD
	tcxed83i0WhuF3q5hUT6CFdS2iOyiboLYC8+74tP0EjrA1/EYq07dI3rLddc0Q2DY0yZkC
	jGLHzyXX5Vcae/eWpMrBiVK/Iw3MOWg=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=UK93n21B;
	dmarc=pass (policy=quarantine) header.from=huawei.com;
	spf=pass (imf24.hostedemail.com: domain of ruanjinjie@huawei.com designates 113.46.200.225 as permitted sender) smtp.mailfrom=ruanjinjie@huawei.com
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=Nvlwc9/dKTztCXMKvQep9aiEXygAO2MzmbMY3fpTyhg=;
	b=UK93n21BeLKQzdGXHcL4C21KGH/TPJvE7pmDzRIcwGH/XXHVPgYM1yJbvEJ22macwAc8eiNct
	zWG3h6/inuYGy+suJM5le7BhAWsJLQCh1mpqLyGWOMvCVdmD+Jtimv42WQM3RtcmsdiTiBKn01J
	zJjZIL8dhlZ7kEKQzEJRiY4=
Received: from mail.maildlp.com (unknown [172.19.163.127])
	by canpmsgout10.his.huawei.com (SkyGuard) with ESMTPS id 4jw1XB06Q1z1K97w;
	Thu, 24 Dec 2026 16:01:14 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 3EE3340561;
	Thu, 24 Dec 2026 16:02:51 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 24 Dec
 2026 16:02:50 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <akpm@linux-foundation.org>, <kasong@tencent.com>, <baohua@kernel.org>,
	<qi.zheng@linux.dev>, <shakeel.butt@linux.dev>, <axelrasmussen@google.com>,
	<baoquan.he@linux.dev>, <baolin.wang@linux.alibaba.com>,
	<hannes@cmpxchg.org>, <mhocko@kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-mm@kvack.org>
CC: <ruanjinjie@huawei.com>
Subject: [PATCH -next v2 1/3] mm: expose vmscan reclaim helpers for multi-gen LRU
Date: Thu, 24 Dec 2026 16:03:06 +0800
Message-ID: <20261224080308.2694585-2-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261224080308.2694585-1-ruanjinjie@huawei.com>
References: <20261224080308.2694585-1-ruanjinjie@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-Stat-Signature: wbnw6o9ygch5fzxq5chrxs66xcgy3pme
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: EB8E7180017
X-HE-Tag: 1798099376-834523
X-HE-Meta: U2FsdGVkX183ofN87WhtGTrkFYsCsN163AkPotRi6u0hsKUPe2Avs54ReITZNXqCPPzVjpuk2ogj6+z4sSpsN1gxZiT6O8H4xO4TwMHLnJ3nPUr8esfLi3bTEVP1xqXOJ84pibtFK/Ga5y6xKUAMR68iNHQ2XbCz3jcWO/6dGyshFJOhgf7hovcoOQ7pcFYKMe5+dbbHFjv0WdUYnm48dme7mnInnvFhoM7UuAWlqI97aTF8z3njI3+O1IcdXQrTaHnTqE7+JisD+VlltkxukOJ/bAkrYy1GqC7lPdC+/ReQoIBZQoXfW9GFz5UDl07hylY11rQBbfGJbC2UKIVnhKQfzf7LJL/Plx9htvXO1gg8VTu/vwpATY9Iu7B3VLjGkuFHp5KaGAMSUxnuwwgUf9ZGhswJVR6VsfH+oNsLGw/NTSDHhCy+JOW1YpcfmDpBCREIt26fDzmfizWUSAbn8iaU/QteB5Fy+rqCVApcj2nk7sTn2jHGaFH/XIkCPCu5n0UEunJ+955zI7XxsLP+DEi+TiNxD5pXosFr0unbwlOBRDFW93CNNuBQyurIBfZDXVxj4yn1MfdPm9+S1xXiK+9nUa4L7NV9JG3ZpMPf+h5Tg8IOe7MItqRVpq+kJt9jqKEjXVqUhckjl74GPWhfSuDoXSERbCQGI1QoR5WTVpUZCjnS/np3xAcOnwg07yWsGy7EfcmH+n1P+Pky4OQB9lN9qssVxG/FNIM1v+ftfZ6+0dQYOp7KdexO4YyGpE6bdeobxLBSLL7r/pZvSUD2htTF+BBu8+slmA1w6JD8AZJA63dBeDrhtmEX0/TtLN52t53cuKN9ddL93YoRyWnvvE7UfqF9NAGxMcnUNOBcGw8c+Gb7tXmlJbGypf5Ga2svbyVAoZOnOa0tUAPHZQ+Z7yNCU72jQgdfQnnkEvA5uInLoimftFqkmKcXTz+tdserxYhqcRl1/qzOuYHaLvl
 1H7MI9BZ
 Q3SNMnXrFYYD9IprFW2CzBCnFE86pCWH+hm+oOx1J8F20uNq+46nu4rua2B/u5mmNmuG1zyXtbv69SONv9VasHiwokxuvKWGJES/f16G0z+rcigyWDPFKmJNcC+x33Xk7URusFz6dH1PGNEoQ8eAtTpJDQOvIXAFrATB4UehjjlKsW+n29inn+OnrLxlgSXRRnQnzAcE0NqKMw5kKZSAcJRFGmqQLWPWwa1LukZIcKwGax9rXSAMzLlhJzi5tca4GzSbVIhf4Q3mqLMkbg/JNsWtnBH5PV6149dv4nj3HazsGqZ3H/TpyrmL9z+IXNkNGVIKVmO0EaI0AyViwsUSotPzBIMnyb2uGRT0iZ4QvZKyIOzaGlPUzlyihyJ9enDSRAseYeWyOcGNzaPdyacrU9EXvLn6TNCVzE58QjhXxzkJSlppyEtYNL+qkno5VNA9aKIPu
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In preparation for moving the multi-gen LRU (MGLRU) implementation out
of mm/vmscan.c into its own translation unit, expose the reclaim
helpers that both implementations need.

mm/vmscan.h already holds struct scan_control; extend it with the
declarations of the helpers called across the boundary and drop the
static keyword from their definitions in mm/vmscan.c, including
folio_inc_lru_refs_isolated(). Move the is_exec_file_folio() and
prefetchw_{prev,next}_lru_folio() inline helpers to the header so both
files share them.

No functional change; the multi-gen LRU code still lives in vmscan.c.

Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 mm/vmscan.c | 113 ++++++++++++----------------------------------------
 mm/vmscan.h | 100 ++++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 126 insertions(+), 87 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index bd966d911f04..7b61e06d96b0 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -70,50 +70,17 @@
 #include "memory-failure.h"
 #include "page_alloc.h"
 #include "swap.h"
+#include "vmscan.h"
 
 #define CREATE_TRACE_POINTS
 #include "trace_vmscan.h"
 
-#ifdef ARCH_HAS_PREFETCHW
-static inline void prefetchw_prev_lru_folio(struct folio *folio,
-		struct list_head *base)
-{
-	if (folio->lru.prev != base) {
-		struct folio *prev;
-
-		prev = lru_to_folio(&folio->lru);
-		prefetchw(&prev->flags);
-	}
-}
-
-static inline void prefetchw_next_lru_folio(struct folio *folio,
-		struct list_head *base)
-{
-	if (folio->lru.next != base) {
-		struct folio *next;
-
-		next = list_entry(folio->lru.next, struct folio, lru);
-		prefetchw(&next->flags);
-	}
-}
-#else
-static inline void prefetchw_prev_lru_folio(struct folio *folio,
-		struct list_head *base)
-{
-}
-
-static inline void prefetchw_next_lru_folio(struct folio *folio,
-		struct list_head *base)
-{
-}
-#endif
-
 /*
  * From 0 .. MAX_SWAPPINESS.  Higher means more swappy.
  */
 int vm_swappiness = 60;
 
-static int sc_swappiness(struct scan_control *sc, struct mem_cgroup *memcg)
+int sc_swappiness(struct scan_control *sc, struct mem_cgroup *memcg)
 {
 	if (sc->proactive && sc->proactive_swappiness)
 		return *sc->proactive_swappiness;
@@ -132,7 +99,7 @@ static bool cgroup_reclaim(struct scan_control *sc)
  * Returns true for reclaim on the root cgroup. This is true for direct
  * allocator reclaim and reclaim through cgroup interfaces on the root cgroup.
  */
-static bool root_reclaim(struct scan_control *sc)
+bool root_reclaim(struct scan_control *sc)
 {
 	return !sc->target_mem_cgroup || mem_cgroup_is_root(sc->target_mem_cgroup);
 }
@@ -166,7 +133,7 @@ static bool cgroup_reclaim(struct scan_control *sc)
 	return false;
 }
 
-static bool root_reclaim(struct scan_control *sc)
+bool root_reclaim(struct scan_control *sc)
 {
 	return true;
 }
@@ -177,14 +144,8 @@ static bool writeback_throttling_sane(struct scan_control *sc)
 }
 #endif
 
-static inline bool is_exec_file_folio(const struct folio *folio,
-		const vma_flags_t *vma_flags)
-{
-	return vma_flags_test(vma_flags, VMA_EXEC_BIT) && folio_is_file_lru(folio);
-}
-
-static void set_task_reclaim_state(struct task_struct *task,
-				   struct reclaim_state *rs)
+void set_task_reclaim_state(struct task_struct *task,
+			    struct reclaim_state *rs)
 {
 	/* Check for an overwrite */
 	WARN_ON_ONCE(rs && task->reclaim_state);
@@ -199,7 +160,7 @@ static void set_task_reclaim_state(struct task_struct *task,
  * flush_reclaim_state(): add pages reclaimed outside of LRU-based reclaim to
  * scan_control->nr_reclaimed.
  */
-static void flush_reclaim_state(struct scan_control *sc)
+void flush_reclaim_state(struct scan_control *sc)
 {
 	/*
 	 * Currently, reclaim_state->reclaimed includes three types of pages
@@ -235,8 +196,8 @@ static void flush_reclaim_state(struct scan_control *sc)
 	}
 }
 
-static bool can_demote(int nid, struct scan_control *sc,
-		       struct mem_cgroup *memcg)
+bool can_demote(int nid, struct scan_control *sc,
+		struct mem_cgroup *memcg)
 {
 	struct pglist_data *pgdat = NODE_DATA(nid);
 	nodemask_t allowed_mask;
@@ -294,9 +255,8 @@ static inline bool reclaimable_anon_is_low(struct mem_cgroup *memcg,
 }
 #endif /* CONFIG_SWAP */
 
-static inline bool can_reclaim_anon_pages(struct mem_cgroup *memcg,
-					  int nid,
-					  struct scan_control *sc)
+bool can_reclaim_anon_pages(struct mem_cgroup *memcg, int nid,
+			     struct scan_control *sc)
 {
 	if (memcg == NULL) {
 		/*
@@ -402,7 +362,7 @@ void drop_slab(void)
 			     PGSCAN_##type - PGSCAN_KSWAPD);		\
 	} while (0)
 
-static int reclaimer_offset(struct scan_control *sc)
+int reclaimer_offset(struct scan_control *sc)
 {
 	CHECK_RECLAIMER_OFFSET(DIRECT);
 	CHECK_RECLAIMER_OFFSET(KHUGEPAGED);
@@ -1092,7 +1052,7 @@ static int folio_inc_lru_refs_walk(struct folio *folio, struct lruvec *lruvec,
  * Return: true if the caller should activate the folio, false to put it
  * back in an older gen and wait for a second chance.
  */
-static bool folio_inc_lru_refs_isolated(struct folio *folio, const vma_flags_t *vma_flags)
+bool folio_inc_lru_refs_isolated(struct folio *folio, const vma_flags_t *vma_flags)
 {
 	unsigned long new_flags, old_flags = READ_ONCE(*folio_flags(folio, 0));
 	unsigned int refs;
@@ -1105,11 +1065,6 @@ static bool folio_inc_lru_refs_isolated(struct folio *folio, const vma_flags_t *
 	/* Promote second page table access or executable */
 	return lru_refs_is_workingset(refs) || is_exec_file_folio(folio, vma_flags);
 }
-#else
-static bool folio_inc_lru_refs_isolated(struct folio *folio, const vma_flags_t *vma_flags)
-{
-	return false;
-}
 #endif /* CONFIG_LRU_GEN */
 
 static enum folio_references folio_check_references(struct folio *folio,
@@ -1451,7 +1406,7 @@ static void memcg_wait_writeback(struct folio *folio)
 /*
  * shrink_folio_list() returns the number of reclaimed pages
  */
-static unsigned int shrink_folio_list(struct list_head *folio_list,
+unsigned int shrink_folio_list(struct list_head *folio_list,
 		struct pglist_data *pgdat, struct scan_control *sc,
 		struct reclaim_stat *stat, bool ignore_references,
 		struct mem_cgroup *memcg)
@@ -2323,8 +2278,8 @@ static bool too_many_isolated(struct pglist_data *pgdat, int file,
  *
  * Note: The caller must not hold any lruvec lock.
  */
-static unsigned int move_folios_to_lru(struct list_head *list, unsigned long seq,
-		bool do_rotate)
+unsigned int move_folios_to_lru(struct list_head *list, unsigned long seq,
+				bool do_rotate)
 {
 	int nr_pages, nr_moved = 0;
 	struct lruvec *lruvec = NULL;
@@ -2413,10 +2368,10 @@ static int current_may_throttle(void)
 	return !(current->flags & PF_LOCAL_THROTTLE);
 }
 
-static void handle_reclaim_writeback(unsigned long nr_taken,
-				     struct pglist_data *pgdat,
-				     struct scan_control *sc,
-				     struct reclaim_stat *stat)
+void handle_reclaim_writeback(unsigned long nr_taken,
+			      struct pglist_data *pgdat,
+			      struct scan_control *sc,
+			      struct reclaim_stat *stat)
 {
 	/*
 	 * If dirty folios are scanned that are not queued for IO, it
@@ -2953,8 +2908,9 @@ static inline void calculate_pressure_balance(struct scan_control *sc,
 	*denominator = ap + fp;
 }
 
-static unsigned long apply_proportional_protection(struct mem_cgroup *memcg,
-		struct scan_control *sc, unsigned long scan)
+unsigned long apply_proportional_protection(struct mem_cgroup *memcg,
+					     struct scan_control *sc,
+					     unsigned long scan)
 {
 	unsigned long min, low, usage;
 
@@ -4700,7 +4656,7 @@ static bool lruvec_is_reclaimable(struct lruvec *lruvec, struct scan_control *sc
 /* to protect the working set of the last N jiffies */
 static unsigned long lru_gen_min_ttl __read_mostly;
 
-static void lru_gen_age_node(struct pglist_data *pgdat, struct scan_control *sc)
+void lru_gen_age_node(struct pglist_data *pgdat, struct scan_control *sc)
 {
 	struct mem_cgroup *memcg;
 	unsigned long min_ttl = READ_ONCE(lru_gen_min_ttl);
@@ -5849,7 +5805,7 @@ static void shrink_many(struct pglist_data *pgdat, struct scan_control *sc)
 		goto restart;
 }
 
-static void lru_gen_shrink_lruvec(struct lruvec *lruvec, struct scan_control *sc)
+void lru_gen_shrink_lruvec(struct lruvec *lruvec, struct scan_control *sc)
 {
 	struct blk_plug plug;
 
@@ -5870,7 +5826,7 @@ static void lru_gen_shrink_lruvec(struct lruvec *lruvec, struct scan_control *sc
 	blk_finish_plug(&plug);
 }
 
-static void lru_gen_shrink_node(struct pglist_data *pgdat, struct scan_control *sc)
+void lru_gen_shrink_node(struct pglist_data *pgdat, struct scan_control *sc)
 {
 	struct blk_plug plug;
 	unsigned long scanned = sc->nr_scanned;
@@ -6618,23 +6574,6 @@ static int __init init_lru_gen(void)
 };
 late_initcall(init_lru_gen);
 
-#else /* !CONFIG_LRU_GEN */
-
-static void lru_gen_age_node(struct pglist_data *pgdat, struct scan_control *sc)
-{
-	BUILD_BUG();
-}
-
-static void lru_gen_shrink_lruvec(struct lruvec *lruvec, struct scan_control *sc)
-{
-	BUILD_BUG();
-}
-
-static void lru_gen_shrink_node(struct pglist_data *pgdat, struct scan_control *sc)
-{
-	BUILD_BUG();
-}
-
 #endif /* CONFIG_LRU_GEN */
 
 static void shrink_lruvec(struct lruvec *lruvec, struct scan_control *sc)
diff --git a/mm/vmscan.h b/mm/vmscan.h
index a2c7e5446f97..b64b3f93e1aa 100644
--- a/mm/vmscan.h
+++ b/mm/vmscan.h
@@ -1,12 +1,20 @@
 /* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * Shared declarations between the core vmscan machinery in mm/vmscan.c and
+ * the multi-gen LRU implementation in mm/lru_gen.c.
+ */
 #ifndef _MM_VMSCAN_H
 #define _MM_VMSCAN_H
 
 #include <linux/gfp_types.h>
 #include <linux/mm_inline.h>
+#include <linux/mm_types.h>
+#include <linux/mmzone.h>
 #include <linux/nodemask.h>
+#include <linux/prefetch.h>
 #include <linux/swap.h>
 #include <linux/types.h>
+#include <linux/vmstat.h>
 
 struct scan_control {
 	/* How many pages shrink_list() should reclaim */
@@ -119,6 +127,71 @@ struct scan_control {
 	struct reclaim_state reclaim_state;
 };
 
+int sc_swappiness(struct scan_control *sc, struct mem_cgroup *memcg);
+bool root_reclaim(struct scan_control *sc);
+void set_task_reclaim_state(struct task_struct *task,
+			    struct reclaim_state *rs);
+void flush_reclaim_state(struct scan_control *sc);
+bool can_demote(int nid, struct scan_control *sc, struct mem_cgroup *memcg);
+bool can_reclaim_anon_pages(struct mem_cgroup *memcg, int nid,
+			    struct scan_control *sc);
+int reclaimer_offset(struct scan_control *sc);
+unsigned long apply_proportional_protection(struct mem_cgroup *memcg,
+					    struct scan_control *sc,
+					    unsigned long scan);
+unsigned int shrink_folio_list(struct list_head *folio_list,
+				struct pglist_data *pgdat,
+				struct scan_control *sc,
+				struct reclaim_stat *stat,
+				bool ignore_references,
+				struct mem_cgroup *memcg);
+unsigned int move_folios_to_lru(struct list_head *list, unsigned long seq,
+				bool do_rotate);
+void handle_reclaim_writeback(unsigned long nr_taken,
+			      struct pglist_data *pgdat,
+			      struct scan_control *sc,
+			      struct reclaim_stat *stat);
+
+static inline bool is_exec_file_folio(const struct folio *folio,
+		const vma_flags_t *vma_flags)
+{
+	return vma_flags_test(vma_flags, VMA_EXEC_BIT) && folio_is_file_lru(folio);
+}
+
+#ifdef ARCH_HAS_PREFETCHW
+static inline void prefetchw_prev_lru_folio(struct folio *folio,
+		struct list_head *base)
+{
+	if (folio->lru.prev != base) {
+		struct folio *prev;
+
+		prev = lru_to_folio(&folio->lru);
+		prefetchw(&prev->flags);
+	}
+}
+
+static inline void prefetchw_next_lru_folio(struct folio *folio,
+		struct list_head *base)
+{
+	if (folio->lru.next != base) {
+		struct folio *next;
+
+		next = list_entry(folio->lru.next, struct folio, lru);
+		prefetchw(&next->flags);
+	}
+}
+#else
+static inline void prefetchw_prev_lru_folio(struct folio *folio,
+		struct list_head *base)
+{
+}
+
+static inline void prefetchw_next_lru_folio(struct folio *folio,
+		struct list_head *base)
+{
+}
+#endif
+
 #ifdef CONFIG_LRU_GEN
 /* Number of pages of @type in generation @seq below @max_zone */
 static inline unsigned long lruvec_gen_size(struct lru_gen_folio *lrugen,
@@ -133,6 +206,33 @@ static inline unsigned long lruvec_gen_size(struct lru_gen_folio *lrugen,
 
 	return size;
 }
+
+void lru_gen_age_node(struct pglist_data *pgdat, struct scan_control *sc);
+void lru_gen_shrink_lruvec(struct lruvec *lruvec, struct scan_control *sc);
+void lru_gen_shrink_node(struct pglist_data *pgdat, struct scan_control *sc);
+bool folio_inc_lru_refs_isolated(struct folio *folio,
+				 const vma_flags_t *vma_flags);
+#else
+static inline void lru_gen_age_node(struct pglist_data *pgdat, struct scan_control *sc)
+{
+	BUILD_BUG();
+}
+
+static inline void lru_gen_shrink_lruvec(struct lruvec *lruvec, struct scan_control *sc)
+{
+	BUILD_BUG();
+}
+
+static inline void lru_gen_shrink_node(struct pglist_data *pgdat, struct scan_control *sc)
+{
+	BUILD_BUG();
+}
+
+static inline bool folio_inc_lru_refs_isolated(struct folio *folio,
+					       const vma_flags_t *vma_flags)
+{
+	return false;
+}
 #endif /* CONFIG_LRU_GEN */
 
 #endif /* _MM_VMSCAN_H */
-- 
2.34.1


