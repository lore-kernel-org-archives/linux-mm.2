Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DC2AF606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 11:31:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Tl9obkX+
Received: by kanga.kvack.org (Postfix)
	id AD7226B05BB; Wed,  9 Dec 2026 06:30:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AAEE86B05BD; Wed,  9 Dec 2026 06:30:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9C4466B05BE; Wed,  9 Dec 2026 06:30:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 763186B05BB
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 06:30:57 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 85E2940383
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 11:30:52 +0000 (UTC)
X-FDA: 85524227544.16.DA8DDED
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	by imf09.hostedemail.com (Postfix) with ESMTP id 7B01A140013
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 11:30:48 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=Tl9obkX+;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf09.hostedemail.com: domain of songmuchun@bytedance.com designates 74.125.82.177 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796815850;
	b=OF5uKYKwX06O/FM2XPa666iUYtDH3dhIyrqMZfIRxd9nK34/xosaJ1dmHV3ipBSQqi4hof
	rz65rV9L6V8E5sMr9pLDhyl0X7sjL3WdI/bXSvOyhXoJThO1OrvCbJ2xZzbGOZRkfAFYBm
	lUgY8B+ia8+fUzmHwbZq9IPURVhBRkI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796815850;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=lhzy5FE7SbIymX6H0rtA7a7H77SKCllEUgt4VfB2VUI=;
	b=rDE95OexZXaimA2Wl52YFnT07zYAzluDuPrtHmWJbx24Ms6VJ+p/hS/ZFgdsbiEloF8Ivu
	gNEaluIvbgW2++U0HveBXejhgOOOK8//S4Il+IPusjB6sE53GOx4Yj7T9T2gnm0jvoViGL
	dkc2jRLXhbejZIerFpC2fs6C8DwfWls=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=Tl9obkX+;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf09.hostedemail.com: domain of songmuchun@bytedance.com designates 74.125.82.177 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-385d8a00598so1051130eec.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 03:30:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796815847; x=1797420647; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lhzy5FE7SbIymX6H0rtA7a7H77SKCllEUgt4VfB2VUI=;
        b=Tl9obkX+Gooq1Sy1Moucg1s9Cx5rETtkWwX+tr2Wx1qnBmFrUkAuj3YgiAEqfd980t
         l12BkTHf89GNBOL2rVMJ+1zY55igBXcp2E52J8A6oEC7X5H0F9rpmi8cd9vHxy6/rILR
         Zy4A43U9Yf73f/yTArBuNTRsGA++JKFjBwBMt8xIG4JLyr9tkd2Tvf3ZI3FhByFU30+c
         Vc6b9uBky+dIJmcJo2ydhc8dlBwjJtpWgl5sQaIIF/dZucCF00JSd+zh3SmjXQqzaxwo
         hriQxOVq/IQS6PzfVYpE/sNJmIae6VV9yhdLALc8vix2kPIqeNlelcUsEN5W+uT2AHp+
         qVSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815847; x=1797420647;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lhzy5FE7SbIymX6H0rtA7a7H77SKCllEUgt4VfB2VUI=;
        b=UE9wuOgIIQDxNVegougy6aQxtpQ8/ASySqLHYwUKf4fGBXUoHIrcmvKUAdJ2vnZFVt
         LKu4ioHd06cZiOawjQIgfPQIVFotmtiNy1t1c0xrSeaI32QYdr0PSB/3Z3MWlGexS/yu
         DwfksC02uG2vUwt2IJA919ur/O/kMaJUPCu0z9mJ7alun+2vtqpg5NJBRpMXNaXHacqU
         yzFDuHgobVO8grv/WyNr1K4dcExP2+DeCwfbnl2IZzXV27gkKq4dMsq6inGZgilDkZo7
         Q7Lz1MyHBJ6xtk6ScR8tUlbpa4C4hq23AwgIscMpRw2sPvImWvqis7bzpOdxgigzfaZn
         hebA==
X-Forwarded-Encrypted: i=1; AL+hErFaO1LsSWsQjRJWvukepS/6+7XSk/m9Z0Y8e3BCua4y+8J+dz7bGxU5p2NSizak6GswMDYuEBHO9w==@kvack.org
X-Gm-Message-State: AB4q+uEQeCrPg+nSY8S4+ABaRSUEVAPnkHc01eqIMkJ0LxneVPKFu9pY
	8E2VnbsXncXKCYdejrs+TWCGWs5tr76ZyD/Q9mShnWELuedVK3cIMSKjpUMwJaYteA1J00MVAF2
	j2bpg5i0=
X-Gm-Gg: AZFdTZcUgxiM9P/tlFBFajglF8d3YTypSDUUj5KYIddC90EG1TJAJ0h/X+W8yJb88/Q
	KRLoieHDBbl51+0OgC5wCHVnpH7qNPnkcrL6YF1XPdxfHO7jYjYOVjLBjRGoTzBo8/vksxWp33j
	N9l5Z4QiME8G511mpMqwwPjIkJ3xW3F4Q9UXq5TQRn0hBi71T3/Bjz5tTyeteVa5bl6T1wTROzg
	Fi3QOiatPqXJsjz8be9NlQi0npO3tcWUMHNAVAzZsfd2iTpAJqahR1DWedgsVF/E0rs4wLDsUR7
	c3Wi6k4SCch/7uUS1hpOVRbMjG+oi84HdbNQ2yI3LuMnheJZsmwwJ1QVWW20bfZKtitOtPi5x8+
	asBYuKgUjWcAUIhMci5jMj0F1sDcWwebOo7WrUPYc3KdRN9cOr0D1nVWhbK+1Un7hEfB8XbgZzs
	V5DD6nzA8CNdi40Y8g/R3QlW4ppcnlIVnP1spFO/RqLI/XDUATEbadW20o1nu4hpMXE1+I5fNpW
	6lHGxeqeC7rWKJgC9i+NBcfbN1nTh7gn2WmUiOuhuGxyMhdRXctMIA47DhfHuqv2vPcpG/MLnIk
	gqk7oHDpQwtdcbPxQ89YMdvLwaOMtbPBSPavSQlzINC+K83hBMFDWZNk+QiNx94=
X-Received: by 2002:a05:7300:d0ad:b0:383:729:cabe with SMTP id 5a478bee46e88-389bc3536cbmr1896115eec.19.1796815846926;
        Wed, 09 Dec 2026 03:30:46 -0800 (PST)
Received: from G6L4RL2QG9.bytedance.net ([61.213.176.12])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befa229dsm8545380eec.17.2026.12.09.03.30.43
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 03:30:46 -0800 (PST)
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
Subject: [PATCH 5/7] mm/vmemmap-optimization: move common helpers out of sparse-vmemmap
Date: Wed,  9 Dec 2026 19:30:07 +0800
Message-ID: <20261209113010.86993-6-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261209113010.86993-1-songmuchun@bytedance.com>
References: <20261209113010.86993-1-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: w1taeuhkijqyhnbq69fowop5f3h7ymec
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 7B01A140013
X-Rspamd-Server: rspam07
X-HE-Tag: 1796815848-45172
X-HE-Meta: U2FsdGVkX1+cEahES2h5Ycnn0VTamUs7PAqbfbR56M524U4BTv08EjlD7lvbacgrH9eurtvay3QHn4XmvGZ6o+VgQt3UWs+ZKvBacNxjDVC5v7kqc2U8DCP1BvvNbP5wd0unaJwPj2skJ+vI4J7DWO4oKtUM0G51vfdYTQFzUi7CRt/FlKF0KBhdgXMxHSB46aChCsjuhY56nlpmbJ6ybwJdvee/8db5r/PJCdNuztT3FdL+jPdEcjhZ7a0JKPS3hFIn70yT3liTce7wyalu9lYqYuWHyGqpfqXvdQFf8GPxQGVyji83lV+y8hetJrTjDwZXObwnTcSPbAQqEv0yGBwcHK7qbsW1r6ISYsTcTlZNnXtzT1OkTx3155TGPHz9kBHdLrZ3pc/DMu7m7QwHHWkfh0o4nSSPVHCIFxYh70hsC2GUot3lMsmBpE5FFCtUtWzn1Tu6mnmpgDIdYNNBXsTzg4t87y5D4adnfmx2NhCztC5me3cQlVozXGhsR7uo1KTmPfI0GDePCM7az2pYtIDebq2p806y/ieSwIrq5aHNFoY9egTzOU2PjY4Fe23PWKw37f/dYW+JBR5xGI3nRpogKIlugfqKy3cFl4Gt8rrVQbR2pgQkMj3tw9MVKDsflgOep7V2zSa5osMzgO24g+/MwqgC1v6/tPauDFZSWW9+ecoK1T3uXPYkcpBcmR1peEjfg8jteF1b56VgZBYneBv6s8LbKWoJJHZNeCoUnY5U5xsHXURrfR6Ssy1TToTj8KhhdtumVueSD++T7R6d4YM571PBxJFwEDJrFVMqZLz2pmhAQPF9IiJ1NKnvdEmgQXASCovfAckN9/ozW9loenRWg5sIV1Uj0fM5u2/BSeuvRHG8+XwwbIlz/rQ1splT/oM2QpTmiI08TH0DlUbJYH4gL9VTdTgvR8Jgv8SLfM2yDMkkvVMUpw0bbJZoERh482wBGAm3VJOyPVgvoRS
 bNtG80VK
 d3FS5A2pYZE/HA5Y2zjVnunBON2+WAwdjqFZL6m/XyHrrunArfdVflez6D/2Sh5VAlJH+uAz/Lp0QNr5ckTF6YwsriN4hE39POlz2xKKQMT5sXJ84bZHDb0Oly2VB+cLALq/KEudoYng5WZDRQkmnPDwmZ6tpgkuFp74DY28na1z47q6CTUWy7dEJC+PoQXyV3QB23odf1zKIB01IP62zdVArDUrgRLGOOPmRo/faG0T/SIDDZwBEuVj+uyWB03fZvEH+f724n16hvHF480rp8xqkWfPgAlHwL7gIEk8oNa5vTv9ODP054dBcbWqAaUQIdMyXBtjN9/Ss1j7sAgmK6U1Yy45/Ugh+XC9V0xKbPUgwK03/TngKfeB8SG2EjwKMvIjldy6atBr2Fr0TqlqYxHdXnea7J+a0/R2igzFvgc/eFksR+p+gHTxnpymHacCtou7lG7dB3HD7x0A176T0EHs/2oKsXoiaiL7mST4ZhGIp4h4fWBl+Aw374admyzMWPk2ZwJfKryyRDiXvxOr1vpj5Dg==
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
index c57115e8b5b9..f5eb0b513a90 100644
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


