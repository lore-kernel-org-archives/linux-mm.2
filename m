Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F1798606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 08:14:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Oqyz+M57
Received: by kanga.kvack.org (Postfix)
	id 2297C6B05B5; Sun,  6 Dec 2026 03:14:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 203196B05B6; Sun,  6 Dec 2026 03:14:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0A17C6B05B7; Sun,  6 Dec 2026 03:14:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id D96396B05B5
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 03:14:05 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 3B5EC120246
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 08:14:05 +0000 (UTC)
X-FDA: 85512845250.27.2CAACD9
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	by imf24.hostedemail.com (Postfix) with ESMTP id 50ECD180005
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 08:14:03 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=Oqyz+M57;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf24.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.214.173 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796544843;
	b=g4AxiwCr2RHKLOHuHMVkhYAkUYIftGmegzx1Eb+fcGHv76yaENQouGrWFu4rLLzL16HDjt
	3fiww4QFyT5dyHmvqXRSY/oNqoMKiUXwP/7M43JfCdn0dN9WAb54Aw8r+UWLX/uHum0dfN
	nFlz2G1/+JUrrob8EmuKCuzPYJyGGBo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796544843;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=N3ZfXorcRBDniK5cexVx3O+uFQs/thHzaWZoR/OWxwM=;
	b=R1P2RuJJFhcsM6KJaJUUsDy29Vs72PLgSitk8/9AVTVkVOtZkEUW/cbwA664bYa/yB9zI3
	im3K0M4CkXAt//XY9ZrCFpecHGm4ciPzlD7x8V46xUeH9Mspx+/AHwQRbJMcdSYSmMqPKY
	PcarZSnWCw7cBKiCKeJZ128ti7MUnkA=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=Oqyz+M57;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf24.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.214.173 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f0458cc9easo23641905ad.3
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 00:14:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796544842; x=1797149642; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N3ZfXorcRBDniK5cexVx3O+uFQs/thHzaWZoR/OWxwM=;
        b=Oqyz+M573nNVfwxFdabmMDOzLRUrstLBw78tfLBSDOoT49Bd3vJMNjknh1iuORx5nh
         JqIPbDMEML7gwEto+cF+lV70lKT33VRWXr91FRPWDsrVjS59eorjIqtV3Z7VqCchxIAz
         oqQoW4MA1p8Y+WmTVNNNOb1JESYLrSfzG8O2cKlDBLbBVWXhG10Aqn+uy6iuHZ+79UX8
         tLdbpaxFHOOM+xnWC/bHHEL5OWE9ujj8Hw/LZCsnBwvoKT9w1rPdcDmeEVGe6Fe55vQM
         bC2sbOyI2WTNG0iL+uRMDcwUDoFD0lJk3DKG+0pSceBgFys7Ot3J6ni/GMQyC3zAZthK
         w2RQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796544842; x=1797149642;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N3ZfXorcRBDniK5cexVx3O+uFQs/thHzaWZoR/OWxwM=;
        b=r4UlnfeV59bwVXHLk3zjwC2rYSTmwppNHP1GeJqqC0v8lmJ5747U9hkGWhwpj+NIxE
         1BKiooqHtCeYyVtDV5Br/H/zuOGTVxe5qAaCvQ9bgmlXwfk2+eF69cdBQpovFUToswXG
         sgBtvTt2jm0mwkh9TdPUHkxvqNULaHIZLOp4QSPIWWLaYj9xreo4YMo7KgdGtqlQyUUH
         w9Z1HyU6opbYw87UJLJuhWESDzFBv5UvNwJt1Yf1EyLf7RrcvBA9BrNlIJ52NyTmWlTc
         Per7qWXU6fqZ/xPVWxnb4V6euzqFtPt5XF7OEvReg9bZnz4H4kdCxDzAZQ47iFux2HL0
         UOxg==
X-Forwarded-Encrypted: i=1; AL+hErFtpLJOK6u/A5y2k+Qecgtt/LLNMh9j6ElUyW89NslUZB5Lt1YSn0/0FaCP08NPZgaw3bS4whd7Ow==@kvack.org
X-Gm-Message-State: AB4q+uFiejZZxh8pjUpMGjjSOzQfeTZ/OR+qqkKHvyDD6DEF7tzihS2b
	bQW0lLHo5r3Q1mJUIYf7IjkSimSYlE35aG5phQAi22UvUUmdWUeCDhfUh2qtmkQxTTI=
X-Gm-Gg: AZFdTZdtBcyQQ19SjYqhc80A98nJSG4/iJ4x51xaHCIGKSIeuCN0wq4SR+lE5/qlR1B
	2AzW1I3ag3nIBMA95XuizpiVDAIoah50T/R2GBoZ31yCryItBA7FN+AuXhDBOf12IDlr5xVJKJ8
	QbaXObmBko6IwLXPwjhYzWfJT3FhLr7+D5jhyhy7u6P/hGOqUhbvlnk4vuP93AaO4rJAfq2Ll/G
	mfKIn2/JEbN4De4D56ST/QxC/kGzNH8WmfCIaMLgtzmcFFkZLyZL+WebNbGxRjMVW5UPP/1XGVg
	+rnY6Qk2vntK5WRorcDtYxbBB+4FdImqy33Keq5up/ce8RiQrxTjca70v9WLQBNWA1sFDkdIpId
	1Q0RUC9dziYz0PWZ2Ey6i84UGoiPdgul/OZ5yvbGT29u9UviVv0Sr01gt36WXNHGiZFf/rSkvBx
	+bCI/y6+5a4k36Wc0FlXqNokIzma3bWLDr22Bc6m7XDPhdhY4oTBP5rgXBYleQyXZHSsF1AndSK
	30LdSBk3ao5xPOXPC8HZtJMQrhlia74pvkaaGAAxCzEX7kc7X9lZVx7/mCdGJ6TaZBX1WkEISAs
	nrskNfT4F4y0UR8FN0/Q7cX8pZqdIiz+g7wrX9ELEYz3991hFKSBdMg=
X-Received: by 2002:a17:902:d507:b0:2f0:7f99:e46b with SMTP id d9443c01a7336-2f1ba1f3069mr70245265ad.47.1796544841905;
        Sun, 06 Dec 2026 00:14:01 -0800 (PST)
Received: from G6L4RL2QG9 ([2409:8a00:1832:6900:b956:4650:9531:d810])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791d29dsm33968655ad.37.2026.12.06.00.13.55
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 00:14:01 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Oscar Salvador <osalvador@suse.de>,
	David Hildenbrand <david@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Muchun Song <muchun.song@linux.dev>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Miaohe Lin <linmiaohe@huawei.com>,
	Naoya Horiguchi <nao.horiguchi@gmail.com>,
	Lance Yang <lance.yang@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	linux-mm@kvack.org,
	loongarch@lists.linux.dev,
	Huacai Chen <chenhuacai@kernel.org>,
	Muchun Song <songmuchun@bytedance.com>
Subject: [PATCH v2 3/3] mm/hugetlb_vmemmap: remove HPG_vmemmap_optimized
Date: Sun,  6 Dec 2026 16:13:24 +0800
Message-ID: <20261206081324.8274-4-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261206081324.8274-1-songmuchun@bytedance.com>
References: <20261206081324.8274-1-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 50ECD180005
X-Stat-Signature: arrocd687yezhyb4w5zi3jrew3hkbrpz
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796544843-738938
X-HE-Meta: U2FsdGVkX18PK7+Qo97qUGwIk92t9CWfG+FBB8ziLmaOFjXVky/YVNVCj3mXKfRIWAMboRPU0GYQq0LxdfbUs9M6AFoR0vNNinyfs1SrC0ondp+EOEb8ZdM4OiEEnOIBMN1jpyKvZIMhSS9/G3mOtWT1OByyLmUE9ht01SGriwPJvxJzE7meuZR/0UduR19YANqU1bIBNeUadb3NNS4JuBNAVFAYFaQgjngvsqg0V+KrjvHgSHYLTFVtZR0QjT7TnZx1cKgG0DSL4jTNGzMH6wpt6Pz1Th0EOtAdk4zbqA+R9snLyZ/FIigJcVBLqmNHWSPO18rUGg4EcdaN+Po6lKUdo395wfTH8cCBhgqD9ST7SgaibPl8/gNiEVPibFMJM66QocUp0JR9Sbf+JKngZaVarxKNstTJKpMaBHEPuyYgaiqodZpbUbZ1FNrYM5YvynCihp5r0c0fnf2LfZzR+rJoz5sONtUpWY6uF/FGvujzCqscFWNUX/q5gsFabSorroqp8N9yTDJqmx8AKYUtaL96j+GgJKnGRuizKR6ki8F85HCH09O/aQ25EW+n5ssnk8VyaGWH0LFkTDUscfkgqP3aEUNrg8Rof+n7hjiUszD44BVivrvXRsmfeR6LxAS8CP+YHMy6niN66POIaHLNr21TRkM0iJ5ZjEC1ue0whRp5YVK84CVXnfn9ygXy6JsJAF8JhfBKLxnqFHB7zLVUnOygM+6r67sGTtBHKTvY7ppYHQSFOJ9QxPbI4Oc597/VZgT3rxrmFPpCQDXDHG4xgozuP+k/6NeMZCF7zUAF0GjFC3Gd/dxPI/5mqpvsTqZBdHLNvmC1VTYuQPqOOJOMbcRLAzPojN75sbS9OsYXpNBZDMsw9m7ZCWt/IbgitvvEKtnnqLjPH36z63bLePRLwNveBUopM9YBqJSyVUZEQOU0a7bPXZG7jO4ONh+zSljoqQBpRZHBS7o2smcepXH
 X5vgNSEe
 lZ+lfJ+jjtvuXfNqzOrK0Pcne/n1yRom9HIOuZfAAS0JvoR+FQi5e3EpGijuBXv0RhL/nHnUKYA5mtZB+JQUFCaeRb6tYUzk2BUvKsLI3A3e18LITV5vcW394b7XXAz5NldsNGPuJ73DcvM854FRn74/PC2P+w2PrceFt0mUapIiJftU8BkOg/7ZUaLQWolKl09ILorB3bM2QnUxiBsvyU8W9dEUp0AK0IoG13UueOf1wQHJC3HNwCkVBvxzwdpzXiXTTPAdkJs+orD2kdB9aeBpegCWR+z8PAP509Hs09LRiThlr/Y/j7hMqA1qAIX+HAsnVsEJQWP8s4t5fIYvCBK42unofLTmhQnCE3LvsHfzWco5+Lt8zPg5XqS5re9a8CYFT/ytNIJEbKzO6xok+UeXwk6YzAvw/Xy1aPpnMvaqPJGoQeWEOXFxdC9mhOx2aMyXCwWpkTijBxM/g95MFfcbNYsxm0ue1LKpBAFdS9w7W3XF2FPYTI7Px4xHDIW3YnmsSRlhh0cw+3Tl4wSehkSTGx44TuKNJiljSpOUaZZVM+z+Syx0DWPpRBMds26IdUMyb8MYHFAVvAvC5KIt1dIJX8gb869pf3sRoxR5TMQRCHwB5V60ohBGfGo5B7QrRC0F9MfegElXjCxaRwft1j0maL1WNzLRqTrnx
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

HPG_vmemmap_optimized duplicates the state recorded in the shared vmemmap
backing page and must be updated on every mapping transition.  Derive the
state with folio_vmemmap_optimized() instead and remove the flag and its
explicit updates to simplify the code.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
---
 include/linux/hugetlb.h |  3 ---
 mm/hugetlb.c            | 15 ++++++--------
 mm/hugetlb_vmemmap.c    | 43 +++++++----------------------------------
 mm/memory-failure.c     |  4 ++--
 4 files changed, 15 insertions(+), 50 deletions(-)

diff --git a/include/linux/hugetlb.h b/include/linux/hugetlb.h
index 14af4396de7e..98338392789f 100644
--- a/include/linux/hugetlb.h
+++ b/include/linux/hugetlb.h
@@ -612,7 +612,6 @@ hugetlb_get_unmapped_area(struct file *file, unsigned long addr,
  *	modifications require hugetlb_lock.
  * HPG_freed - Set when page is on the free lists.
  *	Synchronization: hugetlb_lock held for examination and modification.
- * HPG_vmemmap_optimized - Set when the vmemmap pages of the page are freed.
  * HPG_raw_hwp_unreliable - Set when the hugetlb page has a hwpoison sub-page
  *     that is not tracked by raw_hwp_page list.
  */
@@ -621,7 +620,6 @@ enum hugetlb_page_flags {
 	HPG_migratable,
 	HPG_temporary,
 	HPG_freed,
-	HPG_vmemmap_optimized,
 	HPG_raw_hwp_unreliable,
 	HPG_cma,
 	__NR_HPAGEFLAGS,
@@ -681,7 +679,6 @@ HPAGEFLAG(RestoreReserve, restore_reserve)
 HPAGEFLAG(Migratable, migratable)
 HPAGEFLAG(Temporary, temporary)
 HPAGEFLAG(Freed, freed)
-HPAGEFLAG(VmemmapOptimized, vmemmap_optimized)
 HPAGEFLAG(RawHwpUnreliable, raw_hwp_unreliable)
 HPAGEFLAG(Cma, cma)
 
diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index a0f25fbb1a74..a664bcb50005 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -1510,7 +1510,7 @@ void remove_hugetlb_folio(struct hstate *h, struct folio *folio,
 	 * pages.  Otherwise, someone (memory error handling) may try to write
 	 * to tail struct pages.
 	 */
-	if (!folio_test_hugetlb_vmemmap_optimized(folio))
+	if (!folio_vmemmap_optimized(folio))
 		__folio_clear_hugetlb(folio);
 
 	h->nr_huge_pages--;
@@ -1522,14 +1522,13 @@ void add_hugetlb_folio(struct hstate *h, struct folio *folio,
 {
 	int nid = folio_nid(folio);
 
-	VM_BUG_ON_FOLIO(!folio_test_hugetlb_vmemmap_optimized(folio), folio);
+	VM_BUG_ON_FOLIO(!folio_vmemmap_optimized(folio), folio);
 
 	lockdep_assert_held(&hugetlb_lock);
 
 	/* Callers must clear transient flags before returning to the pool. */
 	VM_WARN_ON_ONCE_FOLIO((unsigned long)folio->private &
-			      ~(BIT(HPG_vmemmap_optimized) |
-				BIT(HPG_raw_hwp_unreliable) |
+			      ~(BIT(HPG_raw_hwp_unreliable) |
 				BIT(HPG_cma)), folio);
 
 	INIT_LIST_HEAD(&folio->lru);
@@ -1550,7 +1549,7 @@ void add_hugetlb_folio(struct hstate *h, struct folio *folio,
 static void __update_and_free_hugetlb_folio(struct hstate *h,
 						struct folio *folio)
 {
-	bool clear_flag = folio_test_hugetlb_vmemmap_optimized(folio);
+	bool clear_flag = folio_vmemmap_optimized(folio);
 
 	if (hstate_is_gigantic_no_runtime(h)) {
 		/* Callers must filter gigantic_no_runtime upstream. */
@@ -1658,7 +1657,7 @@ static inline void flush_free_hpage_work(struct hstate *h)
 static void update_and_free_hugetlb_folio(struct hstate *h, struct folio *folio,
 				 bool atomic)
 {
-	if (!folio_test_hugetlb_vmemmap_optimized(folio) || !atomic) {
+	if (!folio_vmemmap_optimized(folio) || !atomic) {
 		__update_and_free_hugetlb_folio(h, folio);
 		return;
 	}
@@ -3481,8 +3480,6 @@ static void __init gather_bootmem_prealloc_node(unsigned long nid)
 		memmap_init_compound_page(page, pfn, zone, huge_page_order(h));
 		init_new_hugetlb_folio(folio);
 
-		if (vmemmap_optimizable_order(pfn_to_section_compound_order(pfn)))
-			folio_set_hugetlb_vmemmap_optimized(folio);
 		section_set_compound_order_range(pfn, nr_pages, 0);
 
 		list_add(&folio->lru, &folio_list);
@@ -4115,7 +4112,7 @@ static long demote_free_hugetlb_folios(struct hstate *src, struct hstate *dst,
 		int i;
 		bool cma;
 
-		if (folio_test_hugetlb_vmemmap_optimized(folio))
+		if (folio_vmemmap_optimized(folio))
 			continue;
 
 		cma = folio_test_hugetlb_cma(folio);
diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index 96203d3eba91..199b157b8f2b 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -393,6 +393,9 @@ static int vmemmap_restore_folio(const struct folio *folio, unsigned long flags)
 	int ret, nid = folio_nid(folio);
 	LIST_HEAD(vmemmap_pages);
 
+	if (!folio_vmemmap_optimized(folio))
+		return 0;
+
 	start += VMEMMAP_OPTIMIZATION_SIZE;
 	ret = alloc_vmemmap_page_list(&vmemmap_pages, (end - start) / PAGE_SIZE,
 				      nid, GFP_KERNEL);
@@ -412,18 +415,8 @@ early_param("hugetlb_free_vmemmap", hugetlb_vmemmap_optimize_param);
 
 static int __hugetlb_vmemmap_restore_folio(struct folio *folio, unsigned long flags)
 {
-	int ret;
-
 	VM_WARN_ON_ONCE_FOLIO(!folio_test_hugetlb(folio), folio);
-
-	if (!folio_test_hugetlb_vmemmap_optimized(folio))
-		return 0;
-
-	ret = vmemmap_restore_folio(folio, flags);
-	if (!ret)
-		folio_clear_hugetlb_vmemmap_optimized(folio);
-
-	return ret;
+	return vmemmap_restore_folio(folio, flags);
 }
 
 /**
@@ -461,7 +454,7 @@ long hugetlb_vmemmap_restore_folios(struct list_head *folio_list,
 	unsigned long flags = VMEMMAP_DEFER_TLB_FLUSH;
 
 	list_for_each_entry_safe(folio, t_folio, folio_list, lru) {
-		if (folio_test_hugetlb_vmemmap_optimized(folio)) {
+		if (folio_vmemmap_optimized(folio)) {
 			ret = __hugetlb_vmemmap_restore_folio(folio, flags);
 			if (ret)
 				break;
@@ -483,37 +476,15 @@ static int __hugetlb_vmemmap_optimize_folio(struct folio *folio,
 					    struct list_head *vmemmap_pages,
 					    unsigned long flags)
 {
-	int ret;
-
 	VM_WARN_ON_ONCE_FOLIO(!folio_test_hugetlb(folio), folio);
-
-	/*
-	 * Very Subtle
-	 * If VMEMMAP_DEFER_TLB_FLUSH is set, TLB flushing is not performed
-	 * immediately after remapping.  As a result, subsequent accesses
-	 * and modifications to struct pages associated with the hugetlb
-	 * page could be to the OLD struct pages.  Set the vmemmap optimized
-	 * flag here so that it is copied to the new head page.  This keeps
-	 * the old and new struct pages in sync.
-	 * If there is an error during optimization, we will immediately FLUSH
-	 * the TLB and clear the flag below.
-	 */
-	folio_set_hugetlb_vmemmap_optimized(folio);
-	ret = vmemmap_optimize_folio(folio, vmemmap_pages, flags);
-	if (ret)
-		folio_clear_hugetlb_vmemmap_optimized(folio);
-
-	return ret;
+	return vmemmap_optimize_folio(folio, vmemmap_pages, flags);
 }
 
 /**
  * hugetlb_vmemmap_optimize_folio - optimize @folio's vmemmap pages.
  * @folio:     the folio whose vmemmap pages will be optimized.
  *
- * This function only tries to optimize @folio's vmemmap pages and does not
- * guarantee that the optimization will succeed after it returns. The caller
- * can use folio_test_hugetlb_vmemmap_optimized(@folio) to detect if @folio's
- * vmemmap pages have been optimized.
+ * On success, folio_vmemmap_optimized(@folio) returns true.
  */
 void hugetlb_vmemmap_optimize_folio(struct folio *folio)
 {
diff --git a/mm/memory-failure.c b/mm/memory-failure.c
index a45e0cfcb9e9..2be5b4d4057a 100644
--- a/mm/memory-failure.c
+++ b/mm/memory-failure.c
@@ -2028,7 +2028,7 @@ static unsigned long folio_free_raw_hwp(struct folio *folio, bool move_flag)
 	 * hugetlb_vmemmap_optimized hugepages can't be freed because struct
 	 * pages for tail pages are required but they don't exist.
 	 */
-	if (move_flag && folio_test_hugetlb_vmemmap_optimized(folio))
+	if (move_flag && folio_vmemmap_optimized(folio))
 		return 0;
 
 	/*
@@ -2045,7 +2045,7 @@ void folio_clear_hugetlb_hwpoison(struct folio *folio)
 {
 	if (folio_test_hugetlb_raw_hwp_unreliable(folio))
 		return;
-	if (folio_test_hugetlb_vmemmap_optimized(folio))
+	if (folio_vmemmap_optimized(folio))
 		return;
 	folio_clear_hwpoison(folio);
 	folio_free_raw_hwp(folio, true);
-- 
2.54.0


