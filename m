Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 46EE3606A683
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 08:54:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=UK93n21B
Received: by kanga.kvack.org (Postfix)
	id 310A96B00EF; Wed, 23 Dec 2026 03:54:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2C1706B05B0; Wed, 23 Dec 2026 03:54:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1B1916B05B2; Wed, 23 Dec 2026 03:54:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9CDDD6B00EF
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 03:54:34 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id B31F8141940
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 08:54:33 +0000 (UTC)
X-FDA: 85574636826.26.C29178D
Received: from canpmsgout12.his.huawei.com (canpmsgout12.his.huawei.com [113.46.200.227])
	by imf05.hostedemail.com (Postfix) with ESMTP id 2D011100010
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 08:54:30 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=UK93n21B;
	spf=pass (imf05.hostedemail.com: domain of ruanjinjie@huawei.com designates 113.46.200.227 as permitted sender) smtp.mailfrom=ruanjinjie@huawei.com;
	dmarc=pass (policy=quarantine) header.from=huawei.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798016072;
	b=Ahn466oMT5sJ8MnHcIf8NDUeUs6oh440aSBQ7RTJxpNESYbC+KuytcbIEWtfed8fLKgZLx
	LA7s4fLFVqgqzs02ZX5avH8lkhdrwb4CvT+pVdFvWz3D+Ibf62a7Hc8TUUyf/Li93jPZHq
	u7xZZ4eRMJT1g/kLO8V2W7od5JkeNOU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798016072;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Nvlwc9/dKTztCXMKvQep9aiEXygAO2MzmbMY3fpTyhg=;
	b=iHQdNYTuMsvrIAG0A8Yvt9WxN5aKeo+VEqlfRKLDmeGY4cLAgbzqgDv83zM3CPAlV/A54V
	Zr9ncF/vwrivGsuL3g+d20xtYwRpyfXRmLdEwqpMvtH33b5l+F2LmVblifKXfg4x4aAbR6
	qfQ5LrdM3AFEqc6FieVepEtWLi4xZhU=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=UK93n21B;
	spf=pass (imf05.hostedemail.com: domain of ruanjinjie@huawei.com designates 113.46.200.227 as permitted sender) smtp.mailfrom=ruanjinjie@huawei.com;
	dmarc=pass (policy=quarantine) header.from=huawei.com
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=Nvlwc9/dKTztCXMKvQep9aiEXygAO2MzmbMY3fpTyhg=;
	b=UK93n21BeLKQzdGXHcL4C21KGH/TPJvE7pmDzRIcwGH/XXHVPgYM1yJbvEJ22macwAc8eiNct
	zWG3h6/inuYGy+suJM5le7BhAWsJLQCh1mpqLyGWOMvCVdmD+Jtimv42WQM3RtcmsdiTiBKn01J
	zJjZIL8dhlZ7kEKQzEJRiY4=
Received: from mail.maildlp.com (unknown [172.19.163.163])
	by canpmsgout12.his.huawei.com (SkyGuard) with ESMTPS id 4jvQk94BLNznTVM;
	Wed, 23 Dec 2026 16:52:49 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 4ACDD4057A;
	Wed, 23 Dec 2026 16:54:25 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 23 Dec
 2026 16:54:24 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <akpm@linux-foundation.org>, <hannes@cmpxchg.org>, <mhocko@kernel.org>,
	<qi.zheng@linux.dev>, <shakeel.butt@linux.dev>, <kasong@tencent.com>,
	<baohua@kernel.org>, <axelrasmussen@google.com>, <baoquan.he@linux.dev>,
	<baolin.wang@linux.alibaba.com>, <linux-kernel@vger.kernel.org>,
	<linux-mm@kvack.org>
CC: <ruanjinjie@huawei.com>
Subject: [PATCH -next 1/2] mm: expose vmscan reclaim helpers for multi-gen LRU
Date: Wed, 23 Dec 2026 16:54:41 +0800
Message-ID: <20261223085442.2106710-2-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223085442.2106710-1-ruanjinjie@huawei.com>
References: <20261223085442.2106710-1-ruanjinjie@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 2D011100010
X-Stat-Signature: otxmcssnk5od6ngpz3x9cdo4hx16b8jt
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798016070-319114
X-HE-Meta: U2FsdGVkX1/efgMgLhhXWRyDJ1FafnY3pJPaAwoxHltrQc71AGumLQvFt8ekBjNYI4cF4KMHBuDnKnlGKKDebR9i5LS2aWW6K8Fxz03TgAH8GkGdQrcG2EwjX2j4m40iT1uLKKb8/Zeij38dgS2HIePVIGKNBwSuR3sbFsBw5+V0fP1zsNjkROovMWJXrSmbwTC8wmUaVQYLSRRF97lZj1Brw9EnHwWOJAODHaPmuBdmsDH0lB3+s7/T9zvVGohChSuEAJnUkihSvzy8MTi8vVowjR76gKBHY7qrKuRp8R/7tRd6roasv/NkkQ0rTP2G3FayIMPBM/52wP19aBYpotsxFMP4inIa1HF2VXNSZtqRLVQGJjSdL/6/mQ7c7+4StaTvxCfViH6jMG3T7NWFoIH5TfjnmZQpZiRPUsOGqfAw6c02x+BIn4LH/U2w4vThz3Mw4CsMB5h5wWGz7zYcNH6fER+muzEwvrnd3RJ+AOFiRyMMiLGOFVYCU19HpIOlZCPsue30uZLyyxBYqlsZXBU0F3X0uXdmfoJgftNKIrEPeQNKGZGKfBaB7FRLmhWmp0TTUsPGsbujDVffNVQ20x0UGzQCgUml+KgjGzQqInFkU++pf9eeNR6o1xLHUf+VIg1raQk6GOyS3hXeHNCEvmEDfyv3Px+XST2LYhmM75LqitWUSGjZ+85UdREQY1SjShzrX6co3dBTJyDfdj1w6uZ6uUcoBHTyLyOcpsnjlqmi103NOmzzxZrKhqcPFhxghXU8SYOY21/gF4IWUsOBZHoQgqjRnmwnGuSpEiM0sEpSF3PYNzqAydgupBm4DVg2SdNYPDlc/VEbmxF4ws+Ut9p/qbV+/q3uHhFOObobnH6nUAiDEVJmnrVDQJ8B1HrhOjzqxEMtZ30Grry4x8xDseG+3TMgS96RbNEUDiSucWBw81MLFdTrf+cLJJ0Q5As6Z0CHPe0nK2HA5ctGKg+
 Vv+gykVi
 +W05vUmEEdjlFAtMCE1s/OlJty1cpX1JvtjqtGlqUyD7uji0EeXJ64CORx4G64Hv5oCcntkdDwwrmgjJ7pgNA766wh4iFFcg541BClosz8hucmcTBdsyv4BFIJlYTljD0LZUYRwarrvkiSanrQMMsSagEN2g+A4qaG6tLB98rrMffnjDkxFiot7cmYPtpMIEn6Q1wBNiMRnk/2ducB/kvJutH3kjG250dRbVvDdjPjKzSLAafR2+QCN+plzo0QQYRsH2RhogoJt3b47fOeSy7qIxoyjYMJvs88KTPAxfIkcMlM2DCk65sqnBSWn5tQXCnyMRvh7VK7NbwU0zVkJHsnKJzMKTu1OFNNuIhIQeH7jOzDsGlDtqpojC2ioWDP2QZfDeb6wVSwls4yNpspD8Mi5hl3pBtA7PlxcciVbRLYBbvYJgNzjwwnWv4ksbQ/gtv/CCp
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


