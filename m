Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C66A3606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 11:58:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=guakmNkZ
Received: by kanga.kvack.org (Postfix)
	id C129A6B05C0; Tue,  1 Dec 2026 06:58:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B4DD16B05C1; Tue,  1 Dec 2026 06:58:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9EEEC6B05C2; Tue,  1 Dec 2026 06:58:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 26DE26B05C0
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 06:58:11 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id A610E160E3C
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:58:05 +0000 (UTC)
X-FDA: 85495265730.16.36856EF
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	by imf15.hostedemail.com (Postfix) with ESMTP id 09DB0A0011
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:58:02 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=guakmNkZ;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf15.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.214.179 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796126283;
	b=dq90U8zwgNlL4X65i502b+yaMIOBIbgXcFAKCFTJgnj+zz4nDcba4Qlk45qIcT13psvJPf
	hXHfK7e2v4DHlyfIco7z3Xw5xYJarS+J36kgKfSqeuAzPcbVlbbVd5CtnNvI9adrigZBNc
	MLqLi6bfVkVriCFE/4K8AGMLSGAfGwc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796126283;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DJ1dVGAQU4uBRla9cOTXWCKGURUGc6yjdCv7Z+hKr1Q=;
	b=QHkNVpnrvO/DkbcIEz/pgKt4qFiWZ4naRlXkGeRhWmBm7DsGA6pxz2O1PX/av4PO90UipS
	SifkQVkOVTIETWXbcj0dtnF/6lRS7pMjIoH46tMQbIVnFfMQKkckrDvaxtGWosJsQtvDa4
	G9A5JDAmpwtzmxfre6IZzfyKsXkQAhw=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=guakmNkZ;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf15.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.214.179 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f0464dd6b6so70976335ad.1
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 03:58:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796126282; x=1796731082; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DJ1dVGAQU4uBRla9cOTXWCKGURUGc6yjdCv7Z+hKr1Q=;
        b=guakmNkZvMzZexiQBTeBkD9j81xoJkBcdT8EFe7qSzOIE/d/WhBzbtr1JsUvgwWU99
         KjHbzbvVnfki8r73FB4aEMwBnRisZvItgHCSYv21hwcS2RaRLGXCJgs+EtXc+r2kkil7
         4YNUlcRRX8g+arG5UKY9grC5gnaq9hUMlRbvCvNk3A/fJKyfqyJQm5yN9ox7TDZy7/FU
         cDUEGkiDObPE3kTU+XYfRiFcSlnzA+fUw3g19HYldl7CRiNxqJuYmwCS2/zUPpW5I7wd
         1RLBrKszwnDc45m7RrVEVpRxce1YeBG5HjiU23VD6VzSsz0zp9nBfalFfClfjOzLxv8E
         DXIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796126282; x=1796731082;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DJ1dVGAQU4uBRla9cOTXWCKGURUGc6yjdCv7Z+hKr1Q=;
        b=nm/MPCxPSZcU/QU2tbBW9YLC15ucWulOildnmYSD8maQz9p/mVx5dg6quWnLc8ziLa
         e0YcQY+RqD/u0PCSQLzazPdusuO8Y5lyRlnxczhcfDRvXFn1rSlMGfVmqlwNIC+1FOyV
         LUfW+z5dQQKKZw9q1Ldp5pezFudwm/QDQDsxDIT3XVhmKCZauUCrB4SppVIeWjP4ZlI2
         TYKCMFNE5/AjC7/Ay+/pz379SeWq+G8oJ/vhjxfyjQiI+ULnNs8p/uPEdEjCQ2u3rA9P
         It0KHCs5bNhgq1tyuM2cTyMzDaGbJ3na90Dy6a6FOBkGGh62Z3Oi4ONVcbTzMtDmXo8y
         rRnQ==
X-Forwarded-Encrypted: i=1; AL+hErE0OpI0+46abCDHUA+42YVM0mx3OmxOxRkO5BvGAc2MLwKUYr8U2Cy2OWfDtiqBi5xSDGvS5hQKlQ==@kvack.org
X-Gm-Message-State: APuU4Z/GWh1J1C1et0HwZQS5u6kzfuvp7IHejgreJO/VXEqrr6SMMZJ6
	4vEd9vUKBgS0iwd7dMAamj4zUSXtGRUnrgtyOq/qr8xgkSpfuhuSzQgLlgCfzS7Gofg=
X-Gm-Gg: AZFdTZchIAk2mh3M/ZyaS1JTz+QW+tdKYidjlpOsN7ZSrMLbMceY3r/C38UAQdI1ipG
	1x6ujPNm+UaZw9tNYCMXHKcX6yG+AaQcpn9+IC36kYds6YPCyzIT1X4aFq7Gbqv84DQrES3vTwS
	+Gkzq2LMJYlFAk/p/GN4p/smJRRDY6N2c8CIVCOsh3FsLbuT0YcEQiamHWS1aT0g3kQVG0L51C/
	9aOjF+1mzqti96ori5EAEqtlv6KOW8zvctbgDaYgjPGaISrhAFFTKybDUDurfo4FLhnhIgj8X85
	s7DX7bC+7Br4wF0F/FOx+5YiPLiN5paxFTsFHwlQ5Xbe1ddoGqSwWSyYioDATGV88zn5K3G4q2B
	MjItuCU4hwLKFc3vef2C2uY7FitFuMcPH0Nxb/fQerf2nnTqNYfrJCsCeX9NXYe1QT9iHwtHZdr
	8M6C4sXgpW/l/Kq3mkjNGVLg2BP6o/G+fX/qmqSQ9P0f5YeOaKxmBRfXOFXh0XXfMqFoUb5w56D
	KGqk61qNi/s9geizprJ4LoBQFzr553YqfFVi4EDHzL79lLr5sRM93PysgYaM3F8BEk6BevjZSmH
	fhDWk+Bo2IlDmkuWyWdDrbrv6OTN1lJb/GJ0y8mWOizxvnEKfcs=
X-Received: by 2002:a17:902:e80b:b0:2eb:1dd7:3aa4 with SMTP id d9443c01a7336-2f03f181759mr404851605ad.34.1796126281658;
        Tue, 01 Dec 2026 03:58:01 -0800 (PST)
Received: from n232-176-004.byted.org ([36.110.163.103])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f08d73dfe0sm145746915ad.69.2026.12.01.03.57.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:58:01 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Mike Rapoport <rppt@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Muchun Song <muchun.song@linux.dev>,
	David Hildenbrand <david@kernel.org>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	"Aneesh Kumar K . V" <aneesh.kumar@linux.ibm.com>,
	Pavithra Prakash <pavrampu@linux.ibm.com>,
	Lance Yang <lance.yang@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	linux-mm@kvack.org,
	linuxppc-dev@lists.ozlabs.org,
	Muchun Song <songmuchun@bytedance.com>
Subject: [PATCH 3/7] mm/sparse-vmemmap: introduce vmemmap_optimizable_pte_populate
Date: Tue,  1 Dec 2026 19:56:47 +0800
Message-ID: <20261201115651.3400202-4-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261201115651.3400202-1-songmuchun@bytedance.com>
References: <20261201115651.3400202-1-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 09DB0A0011
X-Stat-Signature: uugsrosheigfzxaum779zme41hgnfnbc
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796126282-328218
X-HE-Meta: U2FsdGVkX1+RB5GrBmUvM8RCUEuGy96nFjYN7BgL7QQc3ONwYysjDfqjZlvK2MmoALjmdvVVu8vVaO0DUd0+mqzPHdfSOw4EWEwohHVazlwIFgGauM1B9VJGd7dNdTPjg4XjHLTxLe5V6Up2vuEjJ2DYAAmR52J3TcFFQJE+Dl6uXIFMNJtiLTgT+x/jUPrgGm0vHTfBy5Lf5xkXmDmVcuNzCE3Q3UP11+n5LLVNoTbhdd1S+OapOuB3CGBnEoGp+dzbLyWrql/sLCsLEpWWq+hO0JBgjps7Dal2WgLh03sROHEp7ElytVo/Vvoj0l1g3V5TdLD7lO265IowS4NUMHCIRPVR9RA3S27iyIkqGgXCB588NAtSmyNQ2bK6w+PpYRPM77DZ6SHmaavlzQ2w9YCNPzR5NWm/RyqzvRW1eLJG6d+1wx9dRT8BpTn0fkQVCZNWHm5d6L3gDlP6JAGsPfEOCQrDs/Um+KAndLtKQOoBRmLIdVirZIWWcbofQwq57NPzJkqrFOVvNJJqKv2goqcFH9bv0lwGzs5eWCB97+x445pVJpLfinkdjoAJxWuGhpnKTkj6xPeiOJeEQhCLqsd8uoqeK4M/cUF5fdyUKn5YYe+wJPoUpXGKsm/SGZ++SUFKWCCrtQuOhoFbfVsbS2sHiVcZRxmFwCSUMqGi6543C1TpGZlYFi4cLkvs2nMn1XXaAX9C9VHgDXnvgyb3zi/VeQDVxD8xCM5rGtxhJT/6WczNUQPgTOE9lj3bx4GSn9ctf3GBXiTSMQNaBwQAm/N0EIOmUGDoCSiiGHpXrkOAO3ZS+5kSgGtFSDi3WdrGs13uTy1x2LEUujjt/pONLV9pWhp0H0JIVx5LoPEiqHZ6eUt0dQzlbSeKmy6HHk3/S4gQY+o7t8elnL+5noxqS0uAPxBNQExa9xPm4whmQ0YnrAYNmd8LTPOD9DKgup85NJA30kP1tPD/gI3Jf5u
 U+7AL/GL
 mHBVEm7uvyg2EUn+EhoEXWWXwMrl+QelDl8EgSzaJiaqP/KghEQ/eJaObmUNdFTdFESxXSwgmVgDt9DxEYoV0rpmIcrR510pkLvzVZiKUKLrT9eW7ggCYRoCOLKyjibUdI4eKIeiOwqZG7X5Mq53EJIzNYUtKyvkLyE5V/JLXXeFReQ+aqZ6ryIlwVC1Ho+/eebvg+SHmxIw3aOx1rJEMhO9deDsrImoGfN99yn4MXm6cP5QsMPPFxb04dxOGFK83ZH5e3VlLrYzxF5bxI8WCTzZfpDifKEmhSz+jThCrHDW3ZyQZ1le03Swzm2ytYfRPtepRxgyYvZzM2v8kax96WT69AOccaipNppLtUbgeebQuRNvL04vJoww4lOCtkDp6vOdv7GjzjBcVuoKYgi7+P8UACI2KDOt6R6f+lQMquwBB4xuzoBJg4Mt8xX9cQpPVgdLYyTek6UI/2hWHLJIZR/YdvLNm5hP4MCl7cYRCA3bVI5dE1iY0lipf7+mlWP7eBOEN6RHjnK2sBwCksj33p/NJxfKY0Q9Q6ENcbdyesZkysK9YKDSWAnsst50lMuQfTM3l9cp4xohuPlZhjgRCdRLAhrYhjM75h0lk23eBGCt28Qx+85prX6m1fBE8JbCSvm7x5qK0hBekL6ZHn3FdZ8p4mCQk+E2uwe8D
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Generic vmemmap population rejects existing PTEs in optimized tail
ranges, even when they already map the expected shared tail page.
On PowerPC with 64 KiB pages, multiple sparsemem sections can share
one vmemmap PTE, so successive section population may encounter an
existing shared tail mapping.

Allow an existing optimized PTE to be reused only when it maps the
expected shared tail page, without acquiring another reference.
This is needed before PowerPC radix can switch to the generic HVO
vmemmap population path.

Factor this handling into a separate helper to ease a later move of
the generic vmemmap optimization code into a dedicated source file.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
---
 mm/sparse-vmemmap.c | 48 +++++++++++++++++++++++++--------------------
 1 file changed, 27 insertions(+), 21 deletions(-)

diff --git a/mm/sparse-vmemmap.c b/mm/sparse-vmemmap.c
index 4ac4c09b1bf8..6ec0cac8eab6 100644
--- a/mm/sparse-vmemmap.c
+++ b/mm/sparse-vmemmap.c
@@ -235,15 +235,14 @@ void __meminit section_vmemmap_optimization_disable(unsigned long start,
 }
 #endif
 
-static __meminit void *vmemmap_alloc_pte(unsigned long pfn, int node,
-		struct vmem_altmap *altmap)
+static int __meminit vmemmap_optimizable_pte_populate(pte_t *pte,
+		unsigned long addr, int node)
 {
+	const unsigned long pfn = page_to_pfn((struct page *)addr);
+	const unsigned int order = pfn_to_section_compound_order(pfn);
+	pte_t entry = ptep_get(pte);
 	struct zone *zone;
 	struct page *page;
-	const unsigned int order = pfn_to_section_compound_order(pfn);
-
-	if (!vmemmap_optimizable_pfn(pfn, order))
-		return vmemmap_alloc_block_buf(PAGE_SIZE, node, altmap);
 
 	/*
 	 * Before slab is available, vmemmap optimization is used for early
@@ -257,7 +256,10 @@ static __meminit void *vmemmap_alloc_pte(unsigned long pfn, int node,
 	zone = slab_is_available() ? device_zone(node) : pfn_to_zone(pfn, node);
 	page = vmemmap_shared_tail_page(order, zone);
 	if (!page)
-		return NULL;
+		return -ENOMEM;
+
+	if (!pte_none(entry))
+		return pte_page(entry) == page ? 0 : -EOPNOTSUPP;
 
 	/*
 	 * During early vmemmap population, the shared tail vmemmap backing
@@ -277,31 +279,35 @@ static __meminit void *vmemmap_alloc_pte(unsigned long pfn, int node,
 	 * vmemmap if another reference cannot be acquired.
 	 */
 	if (slab_is_available() && !try_get_page(page))
-		return NULL;
+		return -EOVERFLOW;
+
+	/* Map the shared tail page as read-only to catch illegal writes. */
+	entry = pfn_pte(page_to_pfn(page), PAGE_KERNEL_RO);
+	set_pte_at(&init_mm, addr, pte, entry);
 
-	return page_address(page);
+	return 0;
 }
 
 static __meminit int vmemmap_pte_populate(pte_t *pte, unsigned long addr,
 		int node, struct vmem_altmap *altmap)
 {
-	unsigned long pfn = page_to_pfn((struct page *)addr);
+	const unsigned long pfn = page_to_pfn((struct page *)addr);
 	const unsigned int order = pfn_to_section_compound_order(pfn);
+	pte_t entry;
+	void *vaddr;
 
-	if (pte_none(ptep_get(pte))) {
-		pte_t entry;
-		void *p = vmemmap_alloc_pte(pfn, node, altmap);
+	if (vmemmap_optimizable_pfn(pfn, order))
+		return vmemmap_optimizable_pte_populate(pte, addr, node);
 
-		if (!p)
-			return -ENOMEM;
+	if (!pte_none(ptep_get(pte)))
+		return 0;
 
-		entry = pfn_pte(PHYS_PFN(__pa(p)), PAGE_KERNEL);
-		/* Map the shared tail page as read-only to catch illegal writes. */
-		if (vmemmap_optimizable_pfn(pfn, order))
-			entry = pte_wrprotect(entry);
-		set_pte_at(&init_mm, addr, pte, entry);
-	} else if (WARN_ON_ONCE(vmemmap_optimizable_pfn(pfn, order)))
+	vaddr = vmemmap_alloc_block_buf(PAGE_SIZE, node, altmap);
+	if (!vaddr)
 		return -ENOMEM;
+	entry = pfn_pte(PHYS_PFN(__pa(vaddr)), PAGE_KERNEL);
+	set_pte_at(&init_mm, addr, pte, entry);
+
 	return 0;
 }
 
-- 
2.54.0


