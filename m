Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AED27606A6B8
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 09:44:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=XHQzdKvi
Received: by kanga.kvack.org (Postfix)
	id 4689D6B06AD; Fri, 11 Dec 2026 04:43:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4403E6B06AF; Fri, 11 Dec 2026 04:43:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 355E76B06B0; Fri, 11 Dec 2026 04:43:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id F38706B06AD
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 04:43:51 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 5F153809B8
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:43:51 +0000 (UTC)
X-FDA: 85531215462.29.126558A
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	by imf24.hostedemail.com (Postfix) with ESMTP id 6598018000D
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:43:49 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=XHQzdKvi;
	spf=pass (imf24.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.215.178 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796982229;
	b=XlGXVRgJt3Un3Luyn9TCiBzGVro171C1PAk+2TBcl0S5Ot3p5iPwDKcJBjg4B0uO2oWhg1
	h7T34t/ETR7hQ84H2C0/Fhc+fpFD5FRlzd3ENo/5KPRrHR2++XswLex0jSp9PLy+waQlbw
	GuIEi77OXIIOSxT95wyVve7+ijd7sD4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796982229;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=TaF9/ucIecuJ1sz9humdPuowG62rex29UxTtNJRlrwE=;
	b=bW9nwAvCHL9P+mY8Qt53GlSzlCL+ATan4WeQSJBTUwR1ouVSS9IbJHNa3drHLAF5ceQ+UA
	xQw1W7P283oxcVw4b5o3wTgkQacUig8rNhOqlzJFIsf8sKAlr3lfgmyYcNVqICpLC25/rc
	2dKzR0apKGaR9NO3b1oBxi3jpcNCExw=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=XHQzdKvi;
	spf=pass (imf24.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.215.178 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce15b24ec2fso373145a12.3
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 01:43:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796982228; x=1797587028; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TaF9/ucIecuJ1sz9humdPuowG62rex29UxTtNJRlrwE=;
        b=XHQzdKvibLw/4p1RUicBgIJ+K+4kEVsBsdDHaTV0LU4jl57KAz0Jc7C31S4wIq7wZj
         aLRVnZ9aqwz83+W4AeGMsQpt8OpHPDS9UHX/lFnOx8clWwANaZf3qe0MhFlkjkS2H5y4
         zk8re03xJmkWEXRTlpiDtTQNk2SGEspEi6KEF3R08m/9VMjqMtDx6tHAjsEN6oN9n9X+
         RR68sTbkynNM29mLIBXI6S0OgGGk6llrwEfSazS+p4u1Q8lLo8/OfiW1lkY8KaDzWCOC
         FGSNUOIva4QWjF1qldMQnRzH4oeCCsdCXu1HMy/HAYhDd38d/6Cut/aayTaV3J3qAJ4D
         +nkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796982228; x=1797587028;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TaF9/ucIecuJ1sz9humdPuowG62rex29UxTtNJRlrwE=;
        b=dAHP9tOkFJ9i0N/nhLHAzD36Qgspdq+GoysuY4nPiJIHGQYVEsh2ZZ9Xci/VVBToU9
         GgxIGwFPAHLkUd676qnf4Hduzip625R5e3cWDh8+vNm2sggRezppMbQcKCAz6R4N9hDT
         ylTrAH3zMAuEMbw3kUC6MWjD7uVkUffi1cgOmvl6MMxU6GVI/CqjOA/bcTo7QMEnH7IJ
         KhQk6a5qsCxQsbZB6xxRHs4HL+Qbs93WQhfWYnJ4op0PLf5hLnu2epOaUwedZbx5eTws
         HWXov4/GpcRjz11ZrOfQSgpGf4CNw7SPIW3Ol2twOQyok4nNoC2Gn6qS/XFVfSy39W/s
         71Hw==
X-Forwarded-Encrypted: i=1; AL+hErGdFnDTuRHPSqxJuHTm9iRUGD12Acn3U3YAv/HgTJNUKgfsUvgwV0dzMD4RsutO0lOsz3rVQmmO9A==@kvack.org
X-Gm-Message-State: AB4q+uG3dwSSFCct1o5TP74p0aMFA1DVXIs5tKsQcoSCHYedpABm60qF
	tj8HJt27wijdfui/jkndxHRRUspxBqJHdFG1w8sd0EjqpQpfMJC4HYYjSTt8UrnjREw=
X-Gm-Gg: AZFdTZehc7W6KKB50RvFOx9X1eBCz4cpxuudBjDJBla10egGALmUYirDFdZweTPsexO
	kZ9I/UgtnWTH6dzIkcBqi2R9N1w/XK1uv+d/plxADbfzKRVyYMs3RmsQdZrk1sxZPmuJXbBXmmc
	NtEJ9riA2fNnWS4FnhfsXemyit/RuQoDRcfKy26p+gPa5YCcwExKn7Jqmh3J9o1G54rWxAGy12P
	TiHyLcZkQjXhhjwTNpcJD/KFLiiRaGQ4NlOOcD2oev3sioPNfo7hzG4BpB03TTbKTjU2j3LdTI6
	me9uuOl7Bdd1+xEVaXwizNK0wG/IHQ0IfWRMWry6hDVkfYreo9ibCq1+AGMm7Hqy6uHxtdnPNPg
	equwAbMEMzTmokgYzVIS4x4+24UW5iy91Ql8zoRRZWG9pxUpZLsYXQmpUNACbUgujXSzbuKI9Y/
	jxZxEgF1eyqxaki5CqvX2eugVV3xKhqwf5e3+ePeFD72TYMM53lql91LQyzakog2WIQ/mmmb00n
	RukvK/F6TH6mlALVKHXetpyoHeA2dYsEJm9WUgi1IfjYcf/KfuSvbE4/p/aV5TYt7CNFTsw6o9D
	73mukvmRRY7OjhbPCwP6Ki313AlsnxX1efLMXdBIkljRew60FA==
X-Received: by 2002:a17:90b:3909:b0:3a8:a1f6:3b32 with SMTP id 98e67ed59e1d1-3b8ba875246mr1726491a91.38.1796982228133;
        Fri, 11 Dec 2026 01:43:48 -0800 (PST)
Received: from n232-176-004.byted.org ([36.110.163.99])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8cba1f340sm1335869a91.2.2026.12.11.01.43.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:43:47 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Mike Rapoport <rppt@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Oscar Salvador <osalvador@suse.de>
Cc: Muchun Song <muchun.song@linux.dev>,
	Lance Yang <lance.yang@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	linux-mm@kvack.org,
	Muchun Song <songmuchun@bytedance.com>
Subject: [PATCH v2 5/7] mm/vmemmap-optimization: move common helpers out of sparse-vmemmap
Date: Fri, 11 Dec 2026 17:43:18 +0800
Message-ID: <20261211094320.1731184-6-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261211094320.1731184-1-songmuchun@bytedance.com>
References: <20261211094320.1731184-1-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 6598018000D
X-Rspam-User:
X-Stat-Signature: gxomqg53cjrn91w98r9y3wcwiqupugwo
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796982229-219505
X-HE-Meta: U2FsdGVkX1+Msg6RNz0XSswYN4Vh4zNvk5fqzwj0D4AqqFQg6FIEcggm908Q4eBvQa1Mua6DtpsO+MAmoPsW1WQZOu5uE8C9FB0b1bmiEv8ZqnN34XLlmpSwUP6CaUsFwL6H0lvACbTZ+BYYRVl2dphK525Lu3+xbQs9pIMiBtMpPABm/OFGtujv2Go7nXOtyGDNH7swu9q2GpSyd0DOB5Zkmd1vFO90XcxjkJj4AaB/oe//U/xFpjAQ4Ode/GXbb0S4HjQiVNyx2pnIfg8tyddGJAUdIMsakGIhduqCU/kP3eIYfpyBpv4h9V8OPVo8kTDaI+MSfRU9mcqbt4OI1qgz+m7YXMu/7PfHLgq/jwW7Nfau5VGJqUbqPkztez4O2SPK0oOje71c7gpkPV+jCKzxJ7486qc4hbNH3Zh+Sxg4HLr/fihFGvKLjcRO4A6h4yahy0dxHNencwNP+Ir3kuCrsbiQSBEtstUoELmUYoUYX+Buoms3/Vs8FDoP7J1JSlZybMOybTEoSgiy6fGDPQSyTwDl/LnfEV3yY+I6DcpXMy8DdO8cI+zKbRc0F2sfFuvspXdBPiZ7wcrPXi2lcv3endGtqQ8JBjbuhPy2K/ED/WVrQ832C9x3lcDGQ+ME6WBtrZ8WqfGPflfBFHPX1ypL2j9VlOGRXAoujARuMXTlxV4qaDp/deGaWQ0sW6e2nDQeaxxz/gYQlFs+gDf45txPR0w4VzSQ2kY7ITpDn98KyjInpX9Ixx/T/h6u81ebJt+eaqNpRqWZMcE1X1wNele2znyYNepR7Tu9Bc27rh66X0erjTphR/pLFYssnptJG5/eyieWtR9H4ulQ23vwd0bGnPOddmsctdhwX8BgsCi8sjYNAb4Sp5meyNnJPisdgPz+/pbvbbdu892erlstajOOGyKJ7Q+3ojE+UusfPf6kJmMWmE770aZi7PeaxOjEolKk/sJXT/vjYjRLNo8
 /AW3uY4W
 ZloAb3XLaWEcWhi2gs9OqoUT3YB1kXPZAm9wgVG6ZmoYIhRU5M9TKoz6UKs1Ndam/qsR9jr7iGsi1sIkGgM2ybxQlyTdf5lJ0IrOSs5J8xxFqxb6uJ3MzEowD60NidhRQSMhGboh0TRzqKlDB2XNYLkG9LIcYskuz2fdW0f3qdb+U0sfeUehrziUYPvq6RA9gqjvxsnAUd0DCT+ZHyGkG3Im1ddmodXDGxgN6L1bzxh1mbyKt3FcGpiHFbkqGo1FGIhShnbxvZLmReFMjGrxR4JBK5CQuiNtGvQ7/zq2Wp02ET/c80or8mysvCEOeKKU22NF/8+tYE2JzGpFdyTcInvsAqg5+c26Am02m44T1pSJp0DvaZwDRqkHmNuV3v0HDHYeuSAwLE1ycXrvjErFZVHIyJnOSuSlBwnXfEk3d1jwovJRT0099ciXF/M8G2vp2iga2ZkQzyR+H9f9J0MD/zOz13z/q0uL0PdMcNrily6E7fO+5o5VTDcNzt+y/5f+EpvFF/EXgcj/QdXQRpXH6dPl1WHYthRaHJoEQ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The shared tail page allocation, optimized PTE population and section
state helpers are common vmemmap optimization mechanics rather than
sparse vmemmap page-table construction.

Move them to vmemmap-optimization.c so the common implementation has a
single home and sparse-vmemmap.c keeps only the integration points.

No functional change intended.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Reviewed-by: Qi Zheng <qi.zheng@linux.dev>
---
v2:
- Collect Reviewed-by from Qi Zheng
---
 include/linux/vmemmap-optimization.h |   7 ++
 mm/sparse-vmemmap.c                  | 144 --------------------------
 mm/vmemmap-optimization.c            | 149 +++++++++++++++++++++++++++
 3 files changed, 156 insertions(+), 144 deletions(-)

diff --git a/include/linux/vmemmap-optimization.h b/include/linux/vmemmap-optimization.h
index 32ae8f637211..08575fa40cf8 100644
--- a/include/linux/vmemmap-optimization.h
+++ b/include/linux/vmemmap-optimization.h
@@ -84,6 +84,7 @@ int vmemmap_optimize_folio(const struct folio *folio,
 int vmemmap_restore_folio(const struct folio *folio, unsigned long flags);
 void vmemmap_free_page_list(struct list_head *list);
 struct page *vmemmap_shared_tail_page(unsigned int order, struct zone *zone);
+int vmemmap_optimizable_pte_populate(pte_t *pte, unsigned long addr, int node);
 void section_vmemmap_optimization_disable(unsigned long start, unsigned long end);
 #else
 static inline unsigned int section_compound_order(const struct mem_section *section)
@@ -106,6 +107,12 @@ static inline void section_vmemmap_optimization_disable(unsigned long start,
 {
 }
 
+static inline int vmemmap_optimizable_pte_populate(pte_t *pte, unsigned long addr,
+		int node)
+{
+	return -EOPNOTSUPP;
+}
+
 static inline unsigned int pfn_to_section_compound_order(unsigned long pfn)
 {
 	return 0;
diff --git a/mm/sparse-vmemmap.c b/mm/sparse-vmemmap.c
index 7c41b751cc03..47cb895723a0 100644
--- a/mm/sparse-vmemmap.c
+++ b/mm/sparse-vmemmap.c
@@ -150,150 +150,6 @@ int __meminit section_nr_vmemmap_pages(unsigned long pfn, unsigned long nr_pages
 	return 0;
 }
 
-#ifdef CONFIG_VMEMMAP_OPTIMIZATION
-#define VMEMMAP_OPTIMIZATION_NR_ORDERS	(MAX_FOLIO_ORDER - VMEMMAP_OPTIMIZATION_MIN_ORDER + 1)
-
-static __ref struct page **vmemmap_tails(struct zone *zone)
-{
-	const size_t size = array_size(VMEMMAP_OPTIMIZATION_NR_ORDERS,
-				       sizeof(*zone->vmemmap_tails));
-	struct page **pages = READ_ONCE(zone->vmemmap_tails);
-
-	if (pages)
-		return pages;
-
-	pages = slab_is_available() ? kzalloc_objs(*pages, VMEMMAP_OPTIMIZATION_NR_ORDERS) :
-		memblock_alloc(size, __alignof__(*pages));
-	if (!pages)
-		return NULL;
-
-	if (cmpxchg(&zone->vmemmap_tails, NULL, pages) != NULL) {
-		if (slab_is_available())
-			kfree(pages);
-		else
-			memblock_free(pages, size);
-		pages = READ_ONCE(zone->vmemmap_tails);
-	}
-
-	return pages;
-}
-
-static inline void SetPageVmemmapOptimized(struct page *page)
-{
-	set_bit(PG_vmemmap_optimized, &page->flags.f);
-}
-
-struct page __ref *vmemmap_shared_tail_page(unsigned int order, struct zone *zone)
-{
-	const unsigned int idx = order - VMEMMAP_OPTIMIZATION_MIN_ORDER;
-	struct page *page, **pages;
-	void *addr;
-
-	if (WARN_ON_ONCE(idx >= VMEMMAP_OPTIMIZATION_NR_ORDERS))
-		return NULL;
-
-	pages = vmemmap_tails(zone);
-	if (!pages)
-		return NULL;
-
-	page = READ_ONCE(pages[idx]);
-	if (page)
-		return page;
-
-	addr = vmemmap_alloc_block(PAGE_SIZE, zone_to_nid(zone));
-	if (!addr)
-		return NULL;
-
-	for (int i = 0; i < PAGE_SIZE / sizeof(struct page); i++) {
-		page = (struct page *)addr + i;
-		memmap_init_page(page, zone_idx(zone), zone_to_nid(zone));
-		prep_compound_tail(page, NULL, order);
-	}
-	SetPageVmemmapOptimized((struct page *)addr);
-
-	page = virt_to_page(addr);
-	if (cmpxchg(&pages[idx], NULL, page) != NULL) {
-		if (slab_is_available())
-			__free_page(page);
-		else
-			memblock_free(addr, PAGE_SIZE);
-		page = READ_ONCE(pages[idx]);
-	}
-
-	return page;
-}
-
-void __meminit section_vmemmap_optimization_disable(unsigned long start,
-		unsigned long end)
-{
-	unsigned long pfn = page_to_pfn((struct page *)start);
-	unsigned long nr_pages = (end - start) / sizeof(struct page);
-	struct mem_section *section = __pfn_to_section(pfn);
-
-	if (nr_pages < PAGES_PER_SECTION) {
-		VM_WARN_ON_ONCE(section_vmemmap_optimizable(section));
-		return;
-	}
-
-	VM_WARN_ON_ONCE(!IS_ALIGNED(pfn, PAGES_PER_SECTION));
-	VM_WARN_ON_ONCE(nr_pages != PAGES_PER_SECTION);
-	section_set_compound_order(section, 0);
-}
-#endif
-
-static int __meminit vmemmap_optimizable_pte_populate(pte_t *pte,
-		unsigned long addr, int node)
-{
-	const unsigned long pfn = page_to_pfn((struct page *)addr);
-	const unsigned int order = pfn_to_section_compound_order(pfn);
-	pte_t entry = ptep_get(pte);
-	struct zone *zone;
-	struct page *page;
-
-	/*
-	 * Before slab is available, vmemmap optimization is used for early
-	 * system RAM, whose zone can be determined from the PFN.
-	 *
-	 * Once slab is available, only ZONE_DEVICE memory reaches this
-	 * optimized population path. Its zone span has not been initialized
-	 * while its vmemmap is being populated, so pfn_to_zone() cannot be
-	 * used. Obtain ZONE_DEVICE directly from the node instead.
-	 */
-	zone = slab_is_available() ? device_zone(node) : pfn_to_zone(pfn, node);
-	page = vmemmap_shared_tail_page(order, zone);
-	if (!page)
-		return -ENOMEM;
-
-	if (!pte_none(entry))
-		return WARN_ON_ONCE(pte_page(entry) != page) ? -EOPNOTSUPP : 0;
-
-	/*
-	 * During early vmemmap population, the shared tail vmemmap backing
-	 * page is allocated from memblock before its struct page can safely
-	 * participate in page refcounting. Therefore, no reference can be
-	 * held for each shared PTE mapping, and the mappings must be unshared
-	 * before the vmemmap is depopulated.
-	 *
-	 * Once slab is available, the shared backing page is allocated from
-	 * the buddy allocator and can be refcounted. Hold one reference for
-	 * each shared PTE mapping. The architecture vmemmap teardown drops
-	 * the reference through __free_pages() when removing the mapping,
-	 * preventing the backing page from being freed while it is shared.
-	 *
-	 * The backing page may be shared by enough PTE mappings to exhaust
-	 * the positive range of its reference count. Stop populating the
-	 * vmemmap if another reference cannot be acquired.
-	 */
-	if (slab_is_available() && !try_get_page(page))
-		return -EOVERFLOW;
-
-	/* Map the shared tail page as read-only to catch illegal writes. */
-	entry = pfn_pte(page_to_pfn(page), PAGE_KERNEL_RO);
-	set_pte_at(&init_mm, addr, pte, entry);
-
-	return 0;
-}
-
 static __meminit int vmemmap_pte_populate(pte_t *pte, unsigned long addr,
 		int node, struct vmem_altmap *altmap)
 {
diff --git a/mm/vmemmap-optimization.c b/mm/vmemmap-optimization.c
index e893995e3628..6bcc9bfe803f 100644
--- a/mm/vmemmap-optimization.c
+++ b/mm/vmemmap-optimization.c
@@ -6,15 +6,22 @@
  *
  * See Documentation/mm/vmemmap_dedup.rst
  */
+#include <linux/memblock.h>
 #include <linux/mmdebug.h>
+#include <linux/mmzone.h>
 #include <linux/pagewalk.h>
 #include <linux/pgalloc.h>
 #include <linux/rwsem.h>
+#include <linux/slab.h>
 #include <linux/vmemmap-optimization.h>
 #include <linux/vmstat.h>
 
 #include <asm/tlbflush.h>
 
+#include "internal.h"
+#include "mm_init.h"
+#include "sparse.h"
+
 /**
  * struct vmemmap_remap_walk - walk vmemmap page table
  *
@@ -33,8 +40,150 @@ struct vmemmap_remap_walk {
 	unsigned long		flags;
 };
 
+#define VMEMMAP_OPTIMIZATION_NR_ORDERS	(MAX_FOLIO_ORDER - VMEMMAP_OPTIMIZATION_MIN_ORDER + 1)
+
 DECLARE_RWSEM(vmemmap_remap_rwsem);
 
+static __ref struct page **vmemmap_tails(struct zone *zone)
+{
+	const size_t size = array_size(VMEMMAP_OPTIMIZATION_NR_ORDERS,
+				       sizeof(*zone->vmemmap_tails));
+	struct page **pages = READ_ONCE(zone->vmemmap_tails);
+
+	if (pages)
+		return pages;
+
+	pages = slab_is_available() ? kzalloc_objs(*pages, VMEMMAP_OPTIMIZATION_NR_ORDERS) :
+		memblock_alloc(size, __alignof__(*pages));
+	if (!pages)
+		return NULL;
+
+	if (cmpxchg(&zone->vmemmap_tails, NULL, pages) != NULL) {
+		if (slab_is_available())
+			kfree(pages);
+		else
+			memblock_free(pages, size);
+		pages = READ_ONCE(zone->vmemmap_tails);
+	}
+
+	return pages;
+}
+
+static inline void SetPageVmemmapOptimized(struct page *page)
+{
+	set_bit(PG_vmemmap_optimized, &page->flags.f);
+}
+
+struct page __ref *vmemmap_shared_tail_page(unsigned int order, struct zone *zone)
+{
+	const unsigned int idx = order - VMEMMAP_OPTIMIZATION_MIN_ORDER;
+	struct page *page, **pages;
+	void *addr;
+
+	if (WARN_ON_ONCE(idx >= VMEMMAP_OPTIMIZATION_NR_ORDERS))
+		return NULL;
+
+	pages = vmemmap_tails(zone);
+	if (!pages)
+		return NULL;
+
+	page = READ_ONCE(pages[idx]);
+	if (page)
+		return page;
+
+	addr = vmemmap_alloc_block(PAGE_SIZE, zone_to_nid(zone));
+	if (!addr)
+		return NULL;
+
+	for (int i = 0; i < PAGE_SIZE / sizeof(struct page); i++) {
+		page = (struct page *)addr + i;
+		memmap_init_page(page, zone_idx(zone), zone_to_nid(zone));
+		prep_compound_tail(page, NULL, order);
+	}
+	SetPageVmemmapOptimized((struct page *)addr);
+
+	page = virt_to_page(addr);
+	if (cmpxchg(&pages[idx], NULL, page) != NULL) {
+		if (slab_is_available())
+			__free_page(page);
+		else
+			memblock_free(addr, PAGE_SIZE);
+		page = READ_ONCE(pages[idx]);
+	}
+
+	return page;
+}
+
+void __meminit section_vmemmap_optimization_disable(unsigned long start,
+		unsigned long end)
+{
+	unsigned long pfn = page_to_pfn((struct page *)start);
+	unsigned long nr_pages = (end - start) / sizeof(struct page);
+	struct mem_section *section = __pfn_to_section(pfn);
+
+	if (nr_pages < PAGES_PER_SECTION) {
+		VM_WARN_ON_ONCE(section_vmemmap_optimizable(section));
+		return;
+	}
+
+	VM_WARN_ON_ONCE(!IS_ALIGNED(pfn, PAGES_PER_SECTION));
+	VM_WARN_ON_ONCE(nr_pages != PAGES_PER_SECTION);
+	section_set_compound_order(section, 0);
+}
+
+int __meminit vmemmap_optimizable_pte_populate(pte_t *pte, unsigned long addr,
+		int node)
+{
+	const unsigned long pfn = page_to_pfn((struct page *)addr);
+	const unsigned int order = pfn_to_section_compound_order(pfn);
+	pte_t entry = ptep_get(pte);
+	struct zone *zone;
+	struct page *page;
+
+	/*
+	 * Before slab is available, vmemmap optimization is used for early
+	 * system RAM, whose zone can be determined from the PFN.
+	 *
+	 * Once slab is available, only ZONE_DEVICE memory reaches this
+	 * optimized population path. Its zone span has not been initialized
+	 * while its vmemmap is being populated, so pfn_to_zone() cannot be
+	 * used. Obtain ZONE_DEVICE directly from the node instead.
+	 */
+	zone = slab_is_available() ? device_zone(node) : pfn_to_zone(pfn, node);
+	page = vmemmap_shared_tail_page(order, zone);
+	if (!page)
+		return -ENOMEM;
+
+	if (!pte_none(entry))
+		return WARN_ON_ONCE(pte_page(entry) != page) ? -EOPNOTSUPP : 0;
+
+	/*
+	 * During early vmemmap population, the shared tail vmemmap backing
+	 * page is allocated from memblock before its struct page can safely
+	 * participate in page refcounting. Therefore, no reference can be
+	 * held for each shared PTE mapping, and the mappings must be unshared
+	 * before the vmemmap is depopulated.
+	 *
+	 * Once slab is available, the shared backing page is allocated from
+	 * the buddy allocator and can be refcounted. Hold one reference for
+	 * each shared PTE mapping. The architecture vmemmap teardown drops
+	 * the reference through __free_pages() when removing the mapping,
+	 * preventing the backing page from being freed while it is shared.
+	 *
+	 * The backing page may be shared by enough PTE mappings to exhaust
+	 * the positive range of its reference count. Stop populating the
+	 * vmemmap if another reference cannot be acquired.
+	 */
+	if (slab_is_available() && !try_get_page(page))
+		return -EOVERFLOW;
+
+	/* Map the shared tail page as read-only to catch illegal writes. */
+	entry = pfn_pte(page_to_pfn(page), PAGE_KERNEL_RO);
+	set_pte_at(&init_mm, addr, pte, entry);
+
+	return 0;
+}
+
 static int vmemmap_split_pmd(pmd_t *pmd, struct page *head, unsigned long start,
 			     struct vmemmap_remap_walk *walk)
 {
-- 
2.54.0


