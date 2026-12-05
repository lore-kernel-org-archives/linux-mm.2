Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2C3BF606A6BD
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 03:27:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=PLJJIko2
Received: by kanga.kvack.org (Postfix)
	id 034B86B05B7; Fri,  4 Dec 2026 22:27:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 00BC26B05B8; Fri,  4 Dec 2026 22:27:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DEFC56B05B9; Fri,  4 Dec 2026 22:27:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 140F76B05B7
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:27:04 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 71450A0282
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:27:03 +0000 (UTC)
X-FDA: 85508493126.02.88EB748
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	by imf23.hostedemail.com (Postfix) with ESMTP id 2456814000B
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:27:01 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=PLJJIko2;
	spf=pass (imf23.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.215.181 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796441221;
	b=1kRRK+SSrrvNOauDfSinblRZ5q08wYj7TGV6Dk4YBC069mvygxyA82V6Ya85x7Pw1JFsvl
	HmglEd516Xa+MkAZJRBqfuJPPWbXYaqWA6GgjWjdKEy4Azd0Dbodk9Sqa1ajByKm4QgZWB
	zM3N0D7mXYJ5A5wFvFNpGZQn8pv3s7g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796441221;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CTUpAEYU6YKPDmc1ZrYfNRbcnrDx0x5YQ9V8qeMs5jQ=;
	b=ds8Cv3xuM5eWSFncxDE4KEguEHJjSvMXhSqv2GmIg3vPAGaCWAbfdMWXe6OQR2KTMWgXm/
	ffM2q7CfidI26S6tFkxdqHvNltsu9vNS0Mh3iBLgbKUph0bsLw0sWr+IMONiILF6DSgs2S
	O2cTQbU/uZDdZKiawpwu18cNsEpAge4=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=PLJJIko2;
	spf=pass (imf23.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.215.181 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cded3aee68bso897011a12.0
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 19:27:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796441220; x=1797046020; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CTUpAEYU6YKPDmc1ZrYfNRbcnrDx0x5YQ9V8qeMs5jQ=;
        b=PLJJIko2323gDnU0aT0VjiBzozJHFBEY1KqZ3q+DB8NQaM3K/CcTgpMXQ0xe5SBVcs
         xAG3/7eZ+k5Q5fgdEFkNyRdAKW0gOlKs3518aXl6T2GEY1KZAcALYvEKRXUlfWy/+XOe
         +1bziOOW5KE5iaEd+lnSerFxuXosyd3i0LhUOHEmXNW9GIrRnSvH0eGhDbSHT3721kjf
         51ZqtmKXlxm0/3zpQmdQrtPvZ3a/Dm3Wof/rApn9soVZnZGYXN+ESLM5g7ypUXJa6/EA
         R3HRuHNXZQsfAOdDQ2ZoIHq0R+ZaR3T7ixavCL5JU11isbnf9aq2DpR1n9/fZ4mxQsSq
         QW+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796441220; x=1797046020;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CTUpAEYU6YKPDmc1ZrYfNRbcnrDx0x5YQ9V8qeMs5jQ=;
        b=jaR8MdxSPZ+2Vs26zrwOmzNaAir1Ght1nA/oJ9YhsBa90P46orRLpmPxHhOfj3Cu7L
         URHg6phbv5l5FP+NjGZgOyKGaQZbIORH3FsMImrPGmozxWtSTkBdarAq/XuGhDlfLJVc
         WsvPUVpj7+Tl4DPPY+GWHSVMMr9OmGZ7GF/KFyRYD6//LaepKirqxJh6nEj51+RAWXMR
         rdNeHDoJbZo4ltwNbT7c6gZ9rWt6o5O4ai3zEuFi1nbq/GBtxaQByD0ExQR1S7zLVC2x
         dhpVK2zuITUz3+VQ5JY3fuugH+WLSt/19Gk5DTTlasgzrNqa8Xn26vw5NjY5I26jMc97
         U7GQ==
X-Forwarded-Encrypted: i=1; AL+hErFLUiUsQRSJzNgGkYCIEDnXWXM/lvlDY3ZxO8R4EGDWlJAlXY9hd+Y4liQo8Q6eVFlznU0J2ZjNCw==@kvack.org
X-Gm-Message-State: AB4q+uHWUgzZ1dldlxrL6P8UK4zmGTDHGjWj+RIYlhpVouytGRS5DAEl
	i6LdDZenTl1AEkt0Qhc8ukaYOdHb0bL1LUv6D5i4RgNP9c6Z+bEz3h46YCDWmPYvV5E=
X-Gm-Gg: AZFdTZfmvLaJSQhBtqbRvNq/W+c+722vqTqcF/lQXK0Zdt0jBFlLdNa/Yg0cPFf6Y+r
	T4e/yIyLRHfrAppGSvjCCLK/j7qJszMsrlJB59Fm9Kjfptc6WwgQcP6FpqPmHsEZaJ2WLv+jN/Y
	mxDQ/zRDo9vOsq1UjOk38w8XydYRhAnlExmJsYVtSkEkZGZoGNB9FHfe3fFGjk1JzrTieoJ0Ts/
	0RWLemok3nIvqJTwkQ8csrJ5ILEbbRkckIPt9Ovy+NqFj6OjNgUjJv5x/GJo9KEc7/UfnxrUgw9
	0JHZwSrkLEzi6JJL5/kn3gdEiG4v7JQlEdLa6vE/20aRgyDIIZCgz+zEAkiwAdYjOeGcvbS4yuv
	uW+ZBeGlhg8AlUSJAMumqppAqNtxB0+Jud4I3NoUBBdGDrAYuV8PSiGlzSvGTzrBuFTncB3N/N+
	JXovlwuGhgswejtLSurhH8bkZd/OlUXA8kNNTr81IhrtVtuvWHoc2/opgyEVk//diXn0Jkk3dm8
	abrz8G3wLysAvlequK9J6zrJ1TskBin16ZOOyHSB3VP2Kym1HVIseA50Rs8MvQkQH93wg96FXpT
	wfFQorO7ZzdcTkeSwigMQ4JPCvskMzm7z5S2WiGmXAlXwzOTFBwZkRE=
X-Received: by 2002:a17:90b:4c02:b0:3b5:32db:130 with SMTP id 98e67ed59e1d1-3b5e0619bd3mr2203088a91.13.1796441219795;
        Fri, 04 Dec 2026 19:26:59 -0800 (PST)
Received: from G6L4RL2QG9 ([2409:8a00:1832:6900:bdaf:c63b:725e:ac60])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d06sm12774893a91.3.2026.12.04.19.26.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 19:26:59 -0800 (PST)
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
	Muchun Song <songmuchun@bytedance.com>,
	Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 2/7] mm/sparse-vmemmap: align page-table helpers with core MM
Date: Sat,  5 Dec 2026 11:26:22 +0800
Message-ID: <20261205032627.4745-3-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261205032627.4745-1-songmuchun@bytedance.com>
References: <20261205032627.4745-1-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: h6yk6ghnez4oip7z18oeeap8yewhg557
X-Rspam-User:
X-Rspamd-Queue-Id: 2456814000B
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796441221-277290
X-HE-Meta: U2FsdGVkX18gAYr04dAB41kFmwKuHnxSh7Jlc0ODvp5Lvq39esAcj4gChKpdTunHGPHB2J8He+Uo7Cx+j6GVEoGw46B0J4dKqgP+jWxAlHzBtBXYSdGV1qCzVtANQcygPKc9b8FuiW3lZMIErT7yhbxDWkm4li1zWQ8AioMmFzbnOPbWo/jOdNowvrw60gk3+1/7Lh5wPLHC/XbkXJJ398gpvZpax+hSDYTi2XxKOis0Kw1MLk/IJt7fKKGwJcLAg96iv/D1/ZL5beucT5qADyYPBgjspCK6EeXVCoG03/P6wXoOn6TMNhUJ3jYcfs5/tsaeJLF4MUpa83obH0BZNIwrV9p8GkCbvdILt0Sp25Ad9huetas/wIkwJbAikQtjaGNdYNWM438WL3jFN6PcOdgLna1NR5MlZwUi0PthYP11iisFNSUNm2frhB5roFTp9LS1LZvPrS5diGCMKrOrOm3JeXGqPVXON8wXWFtTDQO0p/M9GjeRw2J+irYNZumTChBZxvcMY4UH663DdI32GWcZTx9KHB1s5d4xH/jOV8Jdh8Z7wEMlLuYMzlbdYjJ9xQ6fB1qj6H6Lf++FdbFncpDXmXdvGhp7upAs03fOLxVDm1bQG58kp3kAWov0OurT7Aupi+Q7iKHExuWqRmKOLs4HcNAPoHchEPDLSseChdQWOlXlOZ3vin1scEOtjd2+5U6FhBauGRqBsSZXRiMzR+fTyO8Qg/C6YyWjRysoNfvJabFbYSnt+07rr3BHFqqcoCJHZOguPqQ0ywMzRG7m1AImX+vtA1bDIS+lYMTaqYyE8kAS89NCw9rubu+GB3cTJtpsEmWq1RhJ21c/O0ajCq9ENw9ZXCsepQlt57zlQYocd9ORrZQG4itX1WTCknkMe3JN7TGCIr4cYNslzxxtkrZmOWOBAWgjkM8LZdnXRuC1qS+sfjsKxxCFQbxuABtxjTBcziEkY1XUpUkiFwd
 tMKd1viB
 d24Qju1TF8G7nuHabDK05vTmUK/s7t7ignMIoK37fnnIa20jpz7ksMEo4GfYBLAYl5Y1DKsLkr4GDsXFbQ26tvejGx7lJ59oZrEEw63HEZ5FCwnlf4Pr1yYsbZ9VpBuzRiAr+e5PXcwjIZgNPKTirLbnOcp6YOjfOFaEWri6fBmVQa0N1g2+Vf4x1J/5zEGmUf3Ab/Q6Av2iPcrSHFw4v2AHN0bC/FcaAx87HmKG2gOsKRyQBgCVRGn5nzoZ//gEYNxmBaCU8fQKP6BebcEuZK5gh77C5t+aevcsgIlVE9SDjlF+3U52FFVyQkFaWOLfkyg4RON0r8nybbGU4xoAWu/IoFlQCG77cRsHvM1tgomrVQtgH/9Y7amK8nU6kgWf0lTZD/B3PKT236euhX15dMBmDVwmCNeDuD9OHLLe2fHY7hHt/6r0DpdhTj10OCV7/ZzUlj9lp+DaAwMYMaclf6zSe/YsPEQgxYTms7bRjsCe+DFT6sfScWSg7r8PAZC4lBtWuLx/G6itCqpCV1qWr6wFalqsJXd2rxZNDcAhU0MrjyZjVpyLyn++xmphkWwJ1dKEXCCXb0xZQicIdZ4c/l/D1lSPD7uYDSLo1NdNU91yAbE2IKOqkV3zrug==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Core MM page-table allocators take a parent entry and address and return
the next-level entry. The sparse-vmemmap helpers instead return the entry
they just populated, leaving the following helper to derive the next
level.

Make each intermediate helper take the entry it populates and return the
next-level entry, matching the core MM convention. No functional change
is intended.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Reviewed-by: Lance Yang <lance.yang@linux.dev>
Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
---
v2:
- Collect Reviewed-by from Lance Yang and Chris Down
- Collect Tested-by from Chris Down
---
 mm/sparse-vmemmap.c | 80 +++++++++++++++++++++------------------------
 1 file changed, 37 insertions(+), 43 deletions(-)

diff --git a/mm/sparse-vmemmap.c b/mm/sparse-vmemmap.c
index 0c53c5bfc8b6..a82e88a22757 100644
--- a/mm/sparse-vmemmap.c
+++ b/mm/sparse-vmemmap.c
@@ -282,10 +282,9 @@ static __meminit void *vmemmap_alloc_pte(unsigned long pfn, int node,
 	return page_address(page);
 }
 
-static pte_t * __meminit vmemmap_pte_populate(pmd_t *pmd, unsigned long addr, int node,
-		struct vmem_altmap *altmap)
+static __meminit int vmemmap_pte_populate(pte_t *pte, unsigned long addr,
+		int node, struct vmem_altmap *altmap)
 {
-	pte_t *pte = pte_offset_kernel(pmd, addr);
 	unsigned long pfn = page_to_pfn((struct page *)addr);
 	const unsigned int order = pfn_to_section_compound_order(pfn);
 
@@ -294,7 +293,7 @@ static pte_t * __meminit vmemmap_pte_populate(pmd_t *pmd, unsigned long addr, in
 		void *p = vmemmap_alloc_pte(pfn, node, altmap);
 
 		if (!p)
-			return NULL;
+			return -ENOMEM;
 
 		entry = pfn_pte(PHYS_PFN(__pa(p)), PAGE_KERNEL);
 		/* Map the shared tail page as read-only to catch illegal writes. */
@@ -302,8 +301,8 @@ static pte_t * __meminit vmemmap_pte_populate(pmd_t *pmd, unsigned long addr, in
 			entry = pte_wrprotect(entry);
 		set_pte_at(&init_mm, addr, pte, entry);
 	} else if (WARN_ON_ONCE(vmemmap_optimizable_pfn(pfn, order)))
-		return NULL;
-	return pte;
+		return -ENOMEM;
+	return 0;
 }
 
 static __ref void *vmemmap_pgtable_alloc(int node)
@@ -318,26 +317,23 @@ static __ref void *vmemmap_pgtable_alloc(int node)
 	return pgtable;
 }
 
-static pmd_t * __meminit vmemmap_pmd_populate(pud_t *pud, unsigned long addr, int node)
+static __meminit pte_t *vmemmap_pmd_populate(pmd_t *pmd, unsigned long addr, int node)
 {
-	pmd_t *pmd = pmd_offset(pud, addr);
+	if (slab_is_available())
+		return pte_alloc_kernel(pmd, addr);
+
 	if (pmd_none(*pmd)) {
-		if (slab_is_available()) {
-			if (!pte_alloc_kernel(pmd, addr))
-				return NULL;
-		} else {
-			pte_t *pte = vmemmap_pgtable_alloc(node);
+		pte_t *pte = vmemmap_pgtable_alloc(node);
 
-			kernel_pte_init(pte);
-			pmd_populate_kernel(&init_mm, pmd, pte);
-		}
+		kernel_pte_init(pte);
+		pmd_populate_kernel(&init_mm, pmd, pte);
 	}
-	return pmd;
+
+	return pte_offset_kernel(pmd, addr);
 }
 
-static pud_t * __meminit vmemmap_pud_populate(p4d_t *p4d, unsigned long addr, int node)
+static __meminit pmd_t *vmemmap_pud_populate(pud_t *pud, unsigned long addr, int node)
 {
-	pud_t *pud = pud_offset(p4d, addr);
 	if (pud_none(*pud)) {
 		pmd_t *pmd;
 
@@ -353,12 +349,12 @@ static pud_t * __meminit vmemmap_pud_populate(p4d_t *p4d, unsigned long addr, in
 		smp_wmb(); /* See comment in pmd_install(). */
 		pud_populate(&init_mm, pud, pmd);
 	}
-	return pud;
+
+	return pmd_offset(pud, addr);
 }
 
-static p4d_t * __meminit vmemmap_p4d_populate(pgd_t *pgd, unsigned long addr, int node)
+static __meminit pud_t *vmemmap_p4d_populate(p4d_t *p4d, unsigned long addr, int node)
 {
-	p4d_t *p4d = p4d_offset(pgd, addr);
 	if (p4d_none(*p4d)) {
 		pud_t *pud;
 
@@ -374,12 +370,12 @@ static p4d_t * __meminit vmemmap_p4d_populate(pgd_t *pgd, unsigned long addr, in
 		smp_wmb(); /* See comment in pmd_install(). */
 		p4d_populate_kernel(addr, p4d, pud);
 	}
-	return p4d;
+
+	return pud_offset(p4d, addr);
 }
 
-static pgd_t * __meminit vmemmap_pgd_populate(unsigned long addr, int node)
+static __meminit p4d_t *vmemmap_pgd_populate(pgd_t *pgd, unsigned long addr, int node)
 {
-	pgd_t *pgd = pgd_offset_k(addr);
 	if (pgd_none(*pgd)) {
 		p4d_t *p4d;
 
@@ -394,7 +390,8 @@ static pgd_t * __meminit vmemmap_pgd_populate(unsigned long addr, int node)
 		smp_wmb(); /* See comment in pmd_install(). */
 		pgd_populate_kernel(addr, pgd, p4d);
 	}
-	return pgd;
+
+	return p4d_offset(pgd, addr);
 }
 
 int __meminit vmemmap_populate_basepages(unsigned long start, unsigned long end,
@@ -407,21 +404,21 @@ int __meminit vmemmap_populate_basepages(unsigned long start, unsigned long end,
 	pte_t *pte;
 
 	for (unsigned long addr = start; addr < end; addr += PAGE_SIZE) {
-		pgd = vmemmap_pgd_populate(addr, node);
-		if (!pgd)
-			return -ENOMEM;
-		p4d = vmemmap_p4d_populate(pgd, addr, node);
+		pgd = pgd_offset_k(addr);
+		p4d = vmemmap_pgd_populate(pgd, addr, node);
 		if (!p4d)
 			return -ENOMEM;
-		pud = vmemmap_pud_populate(p4d, addr, node);
+		pud = vmemmap_p4d_populate(p4d, addr, node);
 		if (!pud)
 			return -ENOMEM;
-		pmd = vmemmap_pmd_populate(pud, addr, node);
+		pmd = vmemmap_pud_populate(pud, addr, node);
 		if (!pmd)
 			return -ENOMEM;
-		pte = vmemmap_pte_populate(pmd, addr, node, altmap);
+		pte = vmemmap_pmd_populate(pmd, addr, node);
 		if (!pte)
 			return -ENOMEM;
+		if (vmemmap_pte_populate(pte, addr, node, altmap))
+			return -ENOMEM;
 		vmemmap_verify(pte, node, addr, addr + PAGE_SIZE);
 	}
 
@@ -458,21 +455,18 @@ int __meminit vmemmap_populate_hugepages(unsigned long start, unsigned long end,
 		unsigned long pfn = page_to_pfn((struct page *)addr);
 		const struct mem_section *ms = __pfn_to_section(pfn);
 
-		next = pmd_addr_end(addr, end);
-
-		pgd = vmemmap_pgd_populate(addr, node);
-		if (!pgd)
-			return -ENOMEM;
-
-		p4d = vmemmap_p4d_populate(pgd, addr, node);
+		pgd = pgd_offset_k(addr);
+		p4d = vmemmap_pgd_populate(pgd, addr, node);
 		if (!p4d)
 			return -ENOMEM;
-
-		pud = vmemmap_pud_populate(p4d, addr, node);
+		pud = vmemmap_p4d_populate(p4d, addr, node);
 		if (!pud)
 			return -ENOMEM;
+		pmd = vmemmap_pud_populate(pud, addr, node);
+		if (!pmd)
+			return -ENOMEM;
 
-		pmd = pmd_offset(pud, addr);
+		next = pmd_addr_end(addr, end);
 		if (pmd_none(pmdp_get(pmd)) && !section_vmemmap_optimizable(ms)) {
 			void *p;
 
-- 
2.54.0


