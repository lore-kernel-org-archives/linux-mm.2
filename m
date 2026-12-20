Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D276F606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 06:03:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jd02nOzF
Received: by kanga.kvack.org (Postfix)
	id 51EF36B05B6; Sun, 20 Dec 2026 01:03:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4F5DB6B05B7; Sun, 20 Dec 2026 01:03:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3BD9B6B05B8; Sun, 20 Dec 2026 01:03:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 0EF9C6B05B6
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 01:03:16 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 2E23040FFB
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 06:03:15 +0000 (UTC)
X-FDA: 85563318750.11.7F3A6F0
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id 84C7340009
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 06:03:13 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Jd02nOzF;
	spf=pass (imf12.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797746593;
	b=0q0ce09kWEuX4BqWi73L9a+624PjT7iUJZqjSC5jiCGsxzbWbDl0HRAIsJ9PePXFfWDuSH
	JImCne1kUs0+9ELvIFRjhnIYYIga6WGewy3hc/iHRMg1ZODS0UnYtA5n0YyphDUIphWa+g
	tj5nbZzFRJkXaVmlYvOVN4ht/omSCNQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797746593;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eZH0gA2bvzyUu0YQjw4rLG+2jN/r3Tw6OiK6PJy87vM=;
	b=Ez9MOMo77GhGIPpYuer47vEyr+7ZnPjYgf7TOcdwnmn5DPMZz7h0WnPvooBSbVqPqd0g14
	p17XJKxSrFoXO0OxGCpTvUSf+ddPSJGKVKrHpqTUxDDqUgtJ1g21KIKA6gYgofUSnjN72v
	qs/6udO/Nqv8jLFrvO14m+6nSaOR57E=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Jd02nOzF;
	spf=pass (imf12.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CF1344088E;
	Sun, 20 Dec 2026 06:03:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50A841F000D9;
	Sun, 20 Dec 2026 06:03:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797746592;
	bh=eZH0gA2bvzyUu0YQjw4rLG+2jN/r3Tw6OiK6PJy87vM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Jd02nOzFtwV5eqZg4mBsMkaHSj22Obw+llyhF5ToEK16NxEwInPTuuoDRDOg1H85I
	 OqSXFF2sWf54a/Lq4wpSzJCCrzKdgB9/DDrPDj3kakOGW9wErap5bwzBIjF1xfzE0G
	 Zoa1vhDhwiB5C0HzJwlXfn/rpkx1Y9Kd1bKwGmbUmZJGmF9K3d3bT5uqP9gcm0Qh4/
	 aIEjIq+dF2wE12ZjIknIZD/wXzj3RFKdBFkLtmJDYxNhVIOq3En6CtnIi6ay/tRyii
	 6JP+cvZNR3X6UXSccrWi6jdTQD5iA+ycIMMHH5IVa+0wN7O5KyU2gvrbVx/v079Gpw
	 fI9XCwBYiFqyQ==
From: "Barry Song (Xiaomi)" <baohua@kernel.org>
To: akpm@linux-foundation.org,
	linux-mm@kvack.org
Cc: kasong@tencent.com,
	hannes@cmpxchg.org,
	qi.zheng@linux.dev,
	shakeel.butt@linux.dev,
	axelrasmussen@google.com,
	baoquan.he@linux.dev,
	baolin.wang@linux.alibaba.com,
	mhocko@kernel.org,
	wangzicheng@honor.com,
	ridong.chen@linux.dev,
	hanchuanhua802@gmail.com,
	"Barry Song (Xiaomi)" <baohua@kernel.org>
Subject: [RFC PATCH 6/6] mm/mglru: track folio accesses across memcg boundaries
Date: Sun, 20 Dec 2026 14:02:45 +0800
Message-Id: <20261220060245.11903-7-baohua@kernel.org>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261220060245.11903-1-baohua@kernel.org>
References: <20261220060245.11903-1-baohua@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 84C7340009
X-Rspam-User:
X-Stat-Signature: yor69nxq1kgixctg5kx3wt6i1used4xb
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797746593-278174
X-HE-Meta: U2FsdGVkX1/G2FC3eg+/qirvs9enbmxoYNvibMmoqFzMO9AO4knNqC88tPap/mYPVAgi6bFFLtW1GbGGgrT+NFjyM7yoYsm7dBWY/kNeKCCdjpdL5QQ6EvE7qYm0c+44vI1bP2ossuWX9YmhABizP0M4y2zvzoBYTaHebqMW08+fustPjkaJ9yggWwFT85pLlB4UPuvqU6SKCCvq9FQPll+sijd0y/E0tiF3ZxovJAdc73Cl5K4ZsIE7qFpU0sNy70182yYs4Y89HS13tM8zjJ3Ue6Qt1mwtp5axF5TEp1Ca2RmtZrtxJz6yc2U2GN/tnkxD0qX506RlOl1e93VAeHHdB1hH9BoEXroS/wDAIxNXUCiTaazPRBOZ8KQEYCPHV4/lSsKGj0pd9nDoYG/9OGB+Q+hrJ075eLEPwOdHpLzNX39lRVJYcFEeASAcViIERghfdR6LycH25+EMdEaTVU1GtfZe4ScRvsOGbwyQuRQoIx0adW93p1vehBjwOvmmmQbto0xOwk0/X5tUSdl7d+EwCVGM3PaBc70gIpMJvZ8+nr3AzfDc2tmQIGd1z9cLvy3LpnySOLbWcf6G5n4UcBZ+pAwSQHCYTL5fdoU/FWX8HVUlxfhx3W/5BtSSgXZzGEsR7Di26MldQUkriLn1Mioxqd/JASfCg8mL9US1s4NanXv22Bxy27svAlROjkm1LO3EWPebOaMys3gSItIhqnsqKUodnau682IKd7HLOnZ6liIm/kDk3KvsckyhcrPUy1VJuzCg9X+QaRfllWU592y4xVTPBhXry8VUsOJWrdIMdGvPYbu+93Nra+nUry17B3fIBUlUdtQUymMeCgDrwalQ/b7Ny4dF4oDzB+lzvHwLUvDoj9+uVXvoSKGi4z41i4y9lRgNB8Zn9PgKdKpXTbJ88meyzXFQuR8a3OFHX6lieRVdaSRIkQJXXEE+LLcXLl9BJmx7xYvGbK3LZPr
 eGqzZFhV
 yTwNSuu8LQHdXXY7cLt6+8vW/eWqKozM6y1M7ygsC5kIl01EsccLKVTDUuHG/1kU7AQSyGACYny3N30w8M9Y8Jvt7L44RMJrQZ/uqQDOJl7+ZENFU5stPpdhQjAUadxvIKPEQiBj2yVHtPRlqwbam4YzYRejt0HOrupSz5X5wyUXsxpjfJm4nVTPnD/xskMdtRS6URiGPkTZnCJr4Fg2K9nx1dxDpZ+b+YPR72oL7cG1FHsXiPyNPG9fOvACI3E53Tq/b+GB06PJolgD+WVeUQDa7ssyynJ123PEyyc1sRriSMmPsBfon3SwB/KrUijo3iRMkWEAJoe3nhe6ZcTU9txDJBjLAr9dJpwTtdARF5TgpsDeEvG5KE5QW5AANDVQ1C7UcEGtcu9auXOzGmvdnG6mtxctVnx11JdWFFBqAY0EM+98KqM3gqVoDiSxxBT3fMG69++yi5hBleSGzdU1GYcLWEA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Shared libraries are commonly mapped by hundreds of processes
belonging to different memcgs, especially on Android. A single
file-backed folio can therefore have hundreds or even thousands
of mappings, while being charged to only one memcg.

Currently, MGLRU skips such folios when walking page tables of
other memcgs, missing opportunities to discover their accesses
through efficient page table scanning. When these folios later
become eviction candidates in their owning memcg, MGLRU may have
to resort to expensive rmap walks to discover their accesses.
The cost can be substantial for heavily mapped folios.

With the frequency-guided promotion infrastructure, access
tracking no longer needs to be restricted to the memcg being
scanned, as long as updates to cross-memcg folios are not batched
into the current walk's lruvec.

Allow get_pfn_folio() to return cross-memcg folios and pass NULL
as the walk argument to walk_update_folio() for these folios.
This falls back to folio_inc_lru_refs(), which handles promotion
and accounting against the folio's own lruvec.

This allows MGLRU to better exploit the efficiency and spatial
locality of page table walks across memcg boundaries, potentially
avoiding expensive rmap walks for widely shared folios.

Retain batched updates for same-memcg folios.

Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
---
 mm/vmscan.c | 23 ++++++++++++++---------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 9c422f7594de..300d822c407f 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -3792,7 +3792,7 @@ static unsigned long get_pmd_pfn(pmd_t pmd, struct vm_area_struct *vma, unsigned
 }
 
 static struct folio *get_pfn_folio(unsigned long pfn, struct mem_cgroup *memcg,
-				   struct pglist_data *pgdat)
+		struct pglist_data *pgdat, bool *cross_memcg)
 {
 	struct folio *folio = pfn_folio(pfn);
 
@@ -3802,8 +3802,7 @@ static struct folio *get_pfn_folio(unsigned long pfn, struct mem_cgroup *memcg,
 	if (folio_nid(folio) != pgdat->node_id)
 		return NULL;
 
-	if (folio_memcg(folio) != memcg)
-		folio = NULL;
+	*cross_memcg = folio_memcg(folio) != memcg;
 
 	return folio;
 }
@@ -3872,6 +3871,7 @@ static bool walk_pte_range(pmd_t *pmd, unsigned long start, unsigned long end,
 	lazy_mmu_mode_enable();
 restart:
 	for (i = pte_index(start), addr = start; addr != end; i += nr, addr += nr * PAGE_SIZE) {
+		bool cross_memcg;
 		unsigned long pfn;
 		struct folio *folio;
 		pte_t *cur_pte = pte + i;
@@ -3885,7 +3885,7 @@ static bool walk_pte_range(pmd_t *pmd, unsigned long start, unsigned long end,
 		if (pfn == -1)
 			continue;
 
-		folio = get_pfn_folio(pfn, memcg, pgdat);
+		folio = get_pfn_folio(pfn, memcg, pgdat, &cross_memcg);
 		if (!folio)
 			continue;
 
@@ -3901,7 +3901,8 @@ static bool walk_pte_range(pmd_t *pmd, unsigned long start, unsigned long end,
 		if (!test_and_clear_young_ptes_notify(args->vma, addr, cur_pte, nr))
 			continue;
 
-		walk_update_folio(walk, args->vma, walk->lruvec, folio, pte_dirty(ptent));
+		walk_update_folio(cross_memcg ? NULL : walk, args->vma, walk->lruvec,
+				  folio, pte_dirty(ptent));
 
 		young += nr;
 		walk->mm_stats[MM_LEAF_YOUNG] += nr;
@@ -3951,6 +3952,7 @@ static void walk_pmd_range_locked(pud_t *pud, unsigned long addr, struct vm_area
 	lazy_mmu_mode_enable();
 
 	do {
+		bool cross_memcg;
 		unsigned long pfn;
 		struct folio *folio;
 
@@ -3971,14 +3973,15 @@ static void walk_pmd_range_locked(pud_t *pud, unsigned long addr, struct vm_area
 		if (pfn == -1)
 			goto next;
 
-		folio = get_pfn_folio(pfn, memcg, pgdat);
+		folio = get_pfn_folio(pfn, memcg, pgdat, &cross_memcg);
 		if (!folio)
 			goto next;
 
 		if (!pmdp_test_and_clear_young_notify(vma, addr, pmd + i))
 			goto next;
 
-		walk_update_folio(walk, vma, walk->lruvec, folio, pmd_dirty(pmd[i]));
+		walk_update_folio(cross_memcg ? NULL : walk, vma, walk->lruvec,
+				  folio, pmd_dirty(pmd[i]));
 
 		walk->mm_stats[MM_LEAF_YOUNG]++;
 next:
@@ -4623,6 +4626,7 @@ bool lru_gen_look_around(struct page_vma_mapped_walk *pvmw, unsigned int nr)
 
 	for (i = 0, addr = start; addr != end;
 	     i += nr, pte += nr, addr += nr * PAGE_SIZE) {
+		bool cross_memcg;
 		unsigned long pfn;
 		pte_t ptent = ptep_get(pte);
 
@@ -4631,7 +4635,7 @@ bool lru_gen_look_around(struct page_vma_mapped_walk *pvmw, unsigned int nr)
 		if (pfn == -1)
 			continue;
 
-		folio = get_pfn_folio(pfn, memcg, pgdat);
+		folio = get_pfn_folio(pfn, memcg, pgdat, &cross_memcg);
 		if (!folio)
 			continue;
 
@@ -4645,7 +4649,8 @@ bool lru_gen_look_around(struct page_vma_mapped_walk *pvmw, unsigned int nr)
 		if (!test_and_clear_young_ptes_notify(vma, addr, pte, nr))
 			continue;
 
-		walk_update_folio(walk, vma, lruvec, folio, pte_dirty(ptent));
+		walk_update_folio(cross_memcg ? NULL : walk, vma, lruvec,
+				  folio, pte_dirty(ptent));
 
 		young += nr;
 	}
-- 
2.39.3 (Apple Git-146)


