Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 630CB606A688
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 03:27:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=NDCqUz6G
Received: by kanga.kvack.org (Postfix)
	id 6EB846B05B3; Fri,  4 Dec 2026 22:26:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6C3F06B05B4; Fri,  4 Dec 2026 22:26:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5D8656B05B5; Fri,  4 Dec 2026 22:26:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id CEC2D6B05B3
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:26:58 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 4D4861C3B86
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:26:58 +0000 (UTC)
X-FDA: 85508492916.19.EE26023
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	by imf14.hostedemail.com (Postfix) with ESMTP id 9F211100010
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:26:55 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=NDCqUz6G;
	spf=pass (imf14.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.214.178 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796441216;
	b=qA0oWx73Rz14cVgyTepJH2dM3yDObQTb/Gu1O59v0vl2udZV/yF23DMDBlDCosW+/Ug4PM
	avIogOrOdzkL5hXu3KH8uqtJst4iaB/j8xjc9ilrqTN6sD0AOZdOMRfoOQQv/Tb9vgxOJm
	JRXSv9fnV+Lv3ID02lZr4JBrTo4zx7Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796441216;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NeQFaCOsxsmmdFiLlF2BMPdMf5AJDOVaKWOivgkf9SI=;
	b=2amiEfowawmbBRIj1zpE2/zXBfHdK8uXmnA3wtarcfZiZaRi4d+67C5Y0ZxiYaK6ubvwBQ
	YAfaT1CnHq8oW/V7LSW4r4+E7mjj8wR6WVoyWq82TkxBK3VZOYr619hOfnLnYRzeFVFglr
	z165bsKynQgg/7MNmifezftwrdi8U0E=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=NDCqUz6G;
	spf=pass (imf14.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.214.178 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f0458cc9easo16683575ad.3
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 19:26:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796441214; x=1797046014; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NeQFaCOsxsmmdFiLlF2BMPdMf5AJDOVaKWOivgkf9SI=;
        b=NDCqUz6G03RSdGVZM+Idg+iUBPU3NQ3LHNPPjetaJReYbQmyxY9V4twIKh1SsGXHZI
         bZFwUh93+fsNR6RqXZVTtyJWPQQM+yry9FU/ypOf+QNaozxBzulPo3a+L7FIqQp7GdIJ
         0/967zrkmTvdSvCnSf54QaV9TCNpbuPVIFKD5roV98hlKGY2Z6/lc8ypXqdpdN4XtlGJ
         pkjFiPZVcLcdRx1j96kBHREmuhLZI+D+UErRCpl2AygSamdNY8k8VaMTJdegGPqZdXhM
         r6I5GUIxIImM8jgv3rd2zolvli/osxnp7RnEg9AxZjeg1yBX2BR1i90LcvRHt3JlcR0y
         HU2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796441214; x=1797046014;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NeQFaCOsxsmmdFiLlF2BMPdMf5AJDOVaKWOivgkf9SI=;
        b=eN+SBIFdGm/cHkwk6bkTx/LS7h2w133nl4BxkdjeEIXxRRKJ2R8QjJz0eAIyFH9YsS
         c8UNT8Vi+U7o+WFz6vo5KytTGZf6AdQlz7L36ayCr5c39S+vk6TV166dXJmm2LIes3QC
         9781BIpbXacFZmaZOYpg161bmqScWLLqCNwDJTdh4vizpUgreFF1RSQT8GHoZrj5pGhx
         7y971/guivsCYTDu7dl5vcXp8lRZoImc07MA3kVRXptruI1IvohJcGs6+LNhaFd0BTMK
         dy+kbA/BjkwKRs8CRfOXvun9oT86Nk2vMLJgMIZygEptNTmUrcHAfMKdPiKHYRZlBW42
         3Nxg==
X-Forwarded-Encrypted: i=1; AL+hErF6dvDfpb+24OnLfmTTG3EIxYklfn3KRZscANSA+GbwVdWPtQqerSNXFNkRTqnMZiUjihsJj8kPWQ==@kvack.org
X-Gm-Message-State: AB4q+uHbvGWCaWPMDHnOoN9H4MlxP0C1OAWmuH7dVWQBhH1ouaelcE3K
	Q8lrYQDP1VDKokb09KwIgNDQZPpIGtnkXpNY9oGNUwetHj9ZULZNInQaC4TeKkQyAis=
X-Gm-Gg: AZFdTZe7+MvjOUCLV/ZaDd316PMgLDRIEGKcmTUii2yw/rkMvtzKGwqmnNfuz0wZDqi
	KHAwMTSmXQPZUw8Oln29aHqfRyou4H64qrcj/kFQ73KZNukIYBaxYF2K85DXnhHg3/sjUbAbC8K
	rJBifNMlkOCbGT8prodZv9Y6VUzS2dvq+wAHIAw+YvwPsSBFV/+M+OfokC/2c68JFlNcQy0yEXr
	v6QZiTN4OQkcHhJkZi8ALGzEOpeFzJcS6Do+C1e6fFYZ31N/rTQPlbEuoWJ+mToCLqp7h69fSOO
	/rzeAMW4HZU+Q9c6ON8c1RApJo9cLbjhOoFZnL1hP4BATk8lC2WiDLBr2qTYe/2sUs220mGC2Dz
	+BjmAhfIFjXCeteP3YS6b21kWet86ZEodSLuw/qR1uX0wp7o825hGXysYhjZjN8LtUr/QhKgz5a
	EdC8+44Qljj4kKFu1apBzL1bcIntv664D1nfp/HkXyjPuQqfYf519BIXM+l5G8kWc4fV/hMD2DM
	6rja0ppjRQTO7q1DPMFczPPsKLga7s10Ng5KiiHtJjzj2E0MlRWue46J+ncq6KlpB5qZJaLJKeS
	6IZOD4+Hr/6upZiQOcQtvdAjY/fRCEDNwBfC87F7pLBiM78FZETETzI=
X-Received: by 2002:a17:90b:3886:b0:3b5:3606:510d with SMTP id 98e67ed59e1d1-3b5e054f181mr3493997a91.4.1796441213914;
        Fri, 04 Dec 2026 19:26:53 -0800 (PST)
Received: from G6L4RL2QG9 ([2409:8a00:1832:6900:bdaf:c63b:725e:ac60])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d06sm12774893a91.3.2026.12.04.19.26.48
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 19:26:53 -0800 (PST)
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
Subject: [PATCH v2 1/7] mm/sparse-vmemmap: use page-table constructors for runtime tables
Date: Sat,  5 Dec 2026 11:26:21 +0800
Message-ID: <20261205032627.4745-2-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261205032627.4745-1-songmuchun@bytedance.com>
References: <20261205032627.4745-1-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: nzjkuq7n5hayyzqssude9bdbhxakyy6j
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: 9F211100010
X-Rspamd-Server: rspam01
X-HE-Tag: 1796441215-597578
X-HE-Meta: U2FsdGVkX1++IovvMAPxKzbKIeSrhMTkYlLP4hValWlkL5Se0/hyuUH8PCqV35rOsLN5jBdRzYPer1UXuL75lXkXjU9lyurRH+AgT6fJqH/OgZCDK9EqU5FKVEht1m0QTOmY9hamVteCpKQE3YKBZ5SqvJzj+NPdiaO6bnG++p3PgzNegFmc6e+70p4Itv+AInzz+32aCEnRDs04v3O3bz0fHluuohXJn5SKPwaWtZmtaI9h+syfvIUI/3M5sbrjRxvXeaTdgtuH+E1pOebE21XiLu9SAabHA0VXgNk1oLhir3Mxr6ptdw5oycRY2Wnxt+qNiFIOsPZN12K/w+aQbnsPNujAOD7LwqajbZLjxYAABCSpxtqFHK9KoPpJmx8ywAnnCT60eIlgQ6TorCCo1NG9FR+0QbbBZKeD4x0omBJWwZsSIpZQ+yFygs7/o1QnlEPvznkoAGGfWiyGzLDhsOWtiQDwNIQxJzDiU+rHZWius+FDt0qg/XBxQXApB1Paapsrd2OhRIiKlQkjKhS4j09wuyKNT5Sy+EdnLlktKLz4xlngjDi9kJ/dBMIfONtup597UtkuK5mzjkBUzjyErq9HLNqtLnrV6OMXr956kesHCj9sfjHwN400vvsa27Qr+SjxWES6kDvvavspOPW6bbvd7oCUch8lCSTWu7tx70E6R2sDfWoAU3fMIMw85G61Wl4R5OO6u31w6zYvmiwkrRd67Nhm9mciyr2jW9aUPBE3cusdlAOJk2cTL9ClLnWRH6ZYMI49xW/lCw6bKgYh7IMjFuGJeGE80PQyXaGQ/jo0s+PcU2/I7N2ekjzEkAhJrknmx9wt42u+Fjv15z+TftaZvlzVjAyAMqzVxJPTJKq5TeIIsmsAPr/3iVeASUUygUhofZw6V3n7oDnlVs2srycICm17CkIDcjGqGYDnt1aplCPjU75tJoBHV9m+mnxL7gbJAChJvrKjDFNuJlT
 JT5S32LS
 3wgVz4CGX9BjOy2zvX/vd74dRsQkm7Igj4OamT6D1Sz/glj1e/uLDt7IUhK9w6T8hKOvZoPgrrWgkoupZVNG9GpQDLB5zNHTjy4A2Tr/pAyljKfmgZ+KWCM1e8ed+kwTZHNnyMBlwKxnrjiYoFXkUHeAKGQgsIWqLWxJwcjT0+On2xYh49IP6HsZ2+6qcqiB9zzZkbhDShnoo/tyJWQnoKsYoo+70kl8/AkQM8FXr5XvVXZaCZVF5fV8rSqcgLLRy/ku1DC5PF30lLo2JG13Lz44kuQP3jpIXFpTMPpIWukKHmVpct/rLdlKDHqvq6anDhGvVMUkR/vcSJrPFG9eZevBqlLFHKau0PZkMQXqI8POjs+fRF364BRItLCMLQBeHm7uT7JIy9v/BL8ciPweSOY/HHqKCZF6ZoB/r6TQtTod7KqTvhA+yf8730/s4Hg/1lpcfvLKXUtfE3HrHtEvzNwEuFmlvJMIRjJL3OQRBcHm7MoIKOOIX9tBoLeJWQ6WwWw50MTd0nNRJgdYRQkUv5f40ByrdlrupgXPyuEmgwI8iZB01kT1QNETmSVutz2mEEx/VPmNRmKBxNaNJyAioWCGhszyfN1EKyWyFTV22qq+g/vDmcBijJKhf/A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Runtime page-table pages are expected to pass through matching
constructors and destructors. The generic sparse-vmemmap path instead
allocates intermediate tables with vmemmap_alloc_block(), leaving even
runtime tables constructor-free.

This mixed lifecycle has already required NR_PAGETABLE teardown fixes on
x86-64, arm64, and RISC-V. Use the standard page-table allocators once
slab is available, while retaining memblock allocation for early tables.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Reviewed-by: Lance Yang <lance.yang@linux.dev>
Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
---
v2:
- Use memblock_alloc_try_nid() to zero the page table and drop the
  explicit memset() (suggested by Lance Yang)
- Collect Reviewed-by from Lance Yang and Chris Down
- Collect Tested-by from Chris Down
---
 mm/sparse-vmemmap.c | 89 ++++++++++++++++++++++++++++++---------------
 1 file changed, 59 insertions(+), 30 deletions(-)

diff --git a/mm/sparse-vmemmap.c b/mm/sparse-vmemmap.c
index 51fa77982ca5..0c53c5bfc8b6 100644
--- a/mm/sparse-vmemmap.c
+++ b/mm/sparse-vmemmap.c
@@ -150,17 +150,6 @@ int __meminit section_nr_vmemmap_pages(unsigned long pfn, unsigned long nr_pages
 	return 0;
 }
 
-static void * __meminit vmemmap_alloc_block_zero(unsigned long size, int node)
-{
-	void *p = vmemmap_alloc_block(size, node);
-
-	if (!p)
-		return NULL;
-	memset(p, 0, size);
-
-	return p;
-}
-
 #ifdef CONFIG_VMEMMAP_OPTIMIZATION
 #define VMEMMAP_OPTIMIZATION_NR_ORDERS	(MAX_FOLIO_ORDER - VMEMMAP_OPTIMIZATION_MIN_ORDER + 1)
 
@@ -317,15 +306,31 @@ static pte_t * __meminit vmemmap_pte_populate(pmd_t *pmd, unsigned long addr, in
 	return pte;
 }
 
+static __ref void *vmemmap_pgtable_alloc(int node)
+{
+	void *pgtable = memblock_alloc_try_nid(PAGE_SIZE, PAGE_SIZE,
+					       __pa(MAX_DMA_ADDRESS),
+					       MEMBLOCK_ALLOC_NOLEAKTRACE,
+					       node);
+	if (!pgtable)
+		panic("Failed to allocate page table for vmemmap\n");
+
+	return pgtable;
+}
+
 static pmd_t * __meminit vmemmap_pmd_populate(pud_t *pud, unsigned long addr, int node)
 {
 	pmd_t *pmd = pmd_offset(pud, addr);
 	if (pmd_none(*pmd)) {
-		void *p = vmemmap_alloc_block_zero(PAGE_SIZE, node);
-		if (!p)
-			return NULL;
-		kernel_pte_init(p);
-		pmd_populate_kernel(&init_mm, pmd, p);
+		if (slab_is_available()) {
+			if (!pte_alloc_kernel(pmd, addr))
+				return NULL;
+		} else {
+			pte_t *pte = vmemmap_pgtable_alloc(node);
+
+			kernel_pte_init(pte);
+			pmd_populate_kernel(&init_mm, pmd, pte);
+		}
 	}
 	return pmd;
 }
@@ -334,11 +339,19 @@ static pud_t * __meminit vmemmap_pud_populate(p4d_t *p4d, unsigned long addr, in
 {
 	pud_t *pud = pud_offset(p4d, addr);
 	if (pud_none(*pud)) {
-		void *p = vmemmap_alloc_block_zero(PAGE_SIZE, node);
-		if (!p)
-			return NULL;
-		pmd_init(p);
-		pud_populate(&init_mm, pud, p);
+		pmd_t *pmd;
+
+		if (slab_is_available()) {
+			pmd = pmd_alloc_one(&init_mm, addr);
+			if (!pmd)
+				return NULL;
+		} else {
+			pmd = vmemmap_pgtable_alloc(node);
+			pmd_init(pmd);
+		}
+
+		smp_wmb(); /* See comment in pmd_install(). */
+		pud_populate(&init_mm, pud, pmd);
 	}
 	return pud;
 }
@@ -347,11 +360,19 @@ static p4d_t * __meminit vmemmap_p4d_populate(pgd_t *pgd, unsigned long addr, in
 {
 	p4d_t *p4d = p4d_offset(pgd, addr);
 	if (p4d_none(*p4d)) {
-		void *p = vmemmap_alloc_block_zero(PAGE_SIZE, node);
-		if (!p)
-			return NULL;
-		pud_init(p);
-		p4d_populate_kernel(addr, p4d, p);
+		pud_t *pud;
+
+		if (slab_is_available()) {
+			pud = pud_alloc_one(&init_mm, addr);
+			if (!pud)
+				return NULL;
+		} else {
+			pud = vmemmap_pgtable_alloc(node);
+			pud_init(pud);
+		}
+
+		smp_wmb(); /* See comment in pmd_install(). */
+		p4d_populate_kernel(addr, p4d, pud);
 	}
 	return p4d;
 }
@@ -360,10 +381,18 @@ static pgd_t * __meminit vmemmap_pgd_populate(unsigned long addr, int node)
 {
 	pgd_t *pgd = pgd_offset_k(addr);
 	if (pgd_none(*pgd)) {
-		void *p = vmemmap_alloc_block_zero(PAGE_SIZE, node);
-		if (!p)
-			return NULL;
-		pgd_populate_kernel(addr, pgd, p);
+		p4d_t *p4d;
+
+		if (slab_is_available()) {
+			p4d = p4d_alloc_one(&init_mm, addr);
+			if (!p4d)
+				return NULL;
+		} else {
+			p4d = vmemmap_pgtable_alloc(node);
+		}
+
+		smp_wmb(); /* See comment in pmd_install(). */
+		pgd_populate_kernel(addr, pgd, p4d);
 	}
 	return pgd;
 }
-- 
2.54.0


