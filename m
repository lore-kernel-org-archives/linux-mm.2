Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 72B1D606D035
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 03:28:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=dE8NKd6F
Received: by kanga.kvack.org (Postfix)
	id B80D46B05C8; Fri,  4 Dec 2026 22:27:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B30956B05C9; Fri,  4 Dec 2026 22:27:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A465F6B05CA; Fri,  4 Dec 2026 22:27:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 631B96B05C8
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:27:32 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id A8A1680589
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:27:31 +0000 (UTC)
X-FDA: 85508494302.05.8D4FA75
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	by imf02.hostedemail.com (Postfix) with ESMTP id CDD1E8000F
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:27:29 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=dE8NKd6F;
	spf=pass (imf02.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.215.178 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796441249;
	b=aqkoOPQsOipL/VEP8py44ZhErXlxJTk3LePxgeu7CUPa5HcEVWXp2FlPccSa+Pfvjm/8ya
	rnVN0jGtNoFK2zguyo4DV7K1E8i2HBKSo6NfUcEgWppvUeeXnpDfESXDeYndn68medkVMV
	SIU4QrGGWgeAFJDX0Qg86zy4o51wwaw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796441249;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+E2DxdVIQeN8DgKWszkq0vzkMLyMEV/Qln2moLPgZA8=;
	b=Fs9cv9U3adVWyV4sm2k5Sim0uUq7HVGUV4DFWL9DLwASTEwPJackOFUuKnpq9L2I5oQivm
	08XfSvgi6xWc+TVDWNM0lQoerqFy8V7QRHW9PWH7A3pw5984yta0ZJD2Q7f8Y3kqmGPAjr
	97Odavfnlb/3lxJ8EBXWSs/ltOPfGqA=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=dE8NKd6F;
	spf=pass (imf02.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.215.178 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ccca948203aso985414a12.3
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 19:27:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796441249; x=1797046049; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+E2DxdVIQeN8DgKWszkq0vzkMLyMEV/Qln2moLPgZA8=;
        b=dE8NKd6F4d5MxwHdiM+FCD6iQwJGz7eP/ryI79jlLTtwrjytOq5AYc10+0Sowcawxr
         MQmVcxj1KY3v4AGTYkn5e12vViS6FwyhFCbltP1TKd/vmfpKPpbvnsHxLFrUMNKFdEWy
         xcP4xF1HmhryyAPtVbXd1rw6olPwKehQV0rOuuy8C0pFWn8NeeLWeQaBdfgcbHDrr9/f
         fgaE26FQbx2qnAhiXvK12GdiC919gUE0srpKR1b9Os1JrgddZY7CRK/0SOXuIL6BR3QR
         2oFpzWvdNC5I2EydnjmDuMaRUUcNV+RjJUGchdJBUHDmv/ZO5UnqUrJJXR59ep/VnFUC
         GBCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796441249; x=1797046049;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+E2DxdVIQeN8DgKWszkq0vzkMLyMEV/Qln2moLPgZA8=;
        b=G8LhB90TAaIVbDgBDhQ3Qio/NGRpM1mcQsRd7EJn1KAZ7mdDJBokFhK1dVO0KNFbHi
         zlWVfVvs6AdIOPq6AhfbWyCNUb85/j9u9/COFvHNv3dN7xtsNdL+FkbNR/u4kezIf0y7
         BMznb9EpOVQHrfTet+P7dohTnTApz12f05kmpPg2c0BmzI8BfhuBXUqulakGSk8O1+MH
         R7DKdAlPlOUh2vtKtVdfEADgRAun02zLvx19Op9rOp9Lw+vZFquUKRJVbi5aDt2fUu48
         G9U7CoQMx8zmPTgMcXLp6wSDxJjiKi4LHAuuqYEcV1URVGrC77nFtemCLNfy2L3Fn/xG
         WThQ==
X-Forwarded-Encrypted: i=1; AL+hErE6hzRmFD88UXVSnMIin/gjG+vtRu0xeBZ8sL5AOP0ZvR7g62Aoe2f/PTsc9bjN/FijpLyClfieyg==@kvack.org
X-Gm-Message-State: AB4q+uF6J0S/o2FkQLfcN1vteSu5e8BLPw4k0w0WSHoEhTFZaO91av3k
	96OZgbA3ZZUfLvLsJO7V7mQwbetkd/O7d8APosXGyodeTlhPWVlK4Fr0RKyt42DM8rc=
X-Gm-Gg: AZFdTZcgOa5bLoVI9gPdM15nmBnpRzm2ONAlH4fYv1DGQPkr7kxtdPFmT9/licH3KrF
	qK11OG4fZ+H0+hOTS7QJJ6hAHgBNiWBnOqSOcQvMH/WgKU+MBLqrtL9z/JcBg85VhygiFTwOPOt
	1BucPO0oSyPgdw0qmnIfWlDpB4eLh/f2ulcFnzzX8r4Vl2HVzXcoVH+Mg34FsDc+BIW7y3/EjqL
	Umlr2v5BKjhq0ghya4Vim2M4twQAZn0kIVefvJR8zw1l9E47gZmGbukjt5Xx6kq9MfcK46ignT6
	mndZD8qiyQMf7ih0gWgyZNq5wPZ/T3F841Z06tOvrVjfVGo8eDzrVxtRaXU0Kx3cTMjQKtf9MbB
	WgWxA6SGBDhZd7vQIR9Ubs9b5Yn94d0n+/K1XW1uy/dBLEPBKf29xt5b5VkCZpbX91GAYQ2qLpx
	uFnsLnYLiBxO1iSdnocobIC7lC/Zx4Jbsd0TNwUItI/8RzzN2hT1jsPogtNONh/5CVH5BemscFl
	Y4GGq+ySvx0spaKc1b8MrsIyM8xdVcSTOb7yIgsbGj0Ddh7uH4AJd7XVi28fieGvzfbtstFD3Wy
	LyDVemx6RqnFFor9D3Pso6E11iL9brACS00E61c9RWHonEbSFBA5MW0=
X-Received: by 2002:a17:90b:3811:b0:3b4:ab19:ae09 with SMTP id 98e67ed59e1d1-3b5e069986cmr2944659a91.52.1796441248598;
        Fri, 04 Dec 2026 19:27:28 -0800 (PST)
Received: from G6L4RL2QG9 ([2409:8a00:1832:6900:bdaf:c63b:725e:ac60])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d06sm12774893a91.3.2026.12.04.19.27.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 19:27:28 -0800 (PST)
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
Subject: [PATCH v2 7/7] powerpc/mm: reuse generic HVO vmemmap population
Date: Sat,  5 Dec 2026 11:26:27 +0800
Message-ID: <20261205032627.4745-8-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261205032627.4745-1-songmuchun@bytedance.com>
References: <20261205032627.4745-1-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 9ikhr71j1x4s4uqpn157354bh5kh9wpq
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: CDD1E8000F
X-Rspamd-Server: rspam01
X-HE-Tag: 1796441249-317854
X-HE-Meta: U2FsdGVkX18rG899EBnVsXvzGYNJLnetBAPEWwuDZ8vJ6qTW11uUQB9f+G3ObpcJP1kJQYeEN2NagbTkkTE0wz/zPAx1kGLo+tvyf3u1wiEGCq+UCCFhM7Qew40ShqbSPPfC3JRTGoUdTkx0+CJmPaCIakt6FrEwuIrjw+17YsDbug2eGGanVw6F6R+rB1MSLODFi0bSf1nmsFFSDBQOGmoQz/J3rQU5tZhENB2rOqjWbhu9sp6CyEfNhPie6h1M2Ffpjqomp1+jr7wM4OWPk/7KzBBgFWlt6lcf1Ksa/Hh+KZSR7npzEBJ3C6NQQV4Mai0RV8ZRQBg4g3ZlgGmu4CEkZxA+AQbAtx7VpSk5BJfbdcEyVtJKKjXSDnrRpQ28SzHd4yRj58bzvlA6m40bpTPIxcIXBwHj0JNNSeimT7wo1M392WrLCTq3GMl5XPCCrJCp0pF9LlOjWX9ECQrRdX7WBsdwwtFjESFxJHulNuiNkVx9diczj2jt1zT6p8rVAPcYjA5e1yP0mPfyEqSGukHDihiZc6+yirp6/d+//M5jDhtdmuQc297Sr9cSjwNpnHMbg08odL5XBv0xgmzx1Iwdoq/agLGSicih2iJLqOvNKFOsDwh0Z89J0YMDZXwEdqcTBlPqUT+3rdgjZjab1XygtutMSYHHAga8Nm2+T2FgHHwKL0byySH9pTjKqlpTWvrULHVPbhtNARQ0IasAZyTWSMKqOfS4wMgWTa2qiZUMWwSmzScAMg7bC9WTsa8P3ajwzDe9J9wIDw4Kh80Ji1mXufZa76kQXo7m2HYN89wbsheT5Ylu9/g0a3VBWLlLnAk1Yei1k5nxyYhyfWuUz3+kwZNF+rOmA8zJHek6mav6oNiWM6IECMN7YytWhnnbsQ15y4gS8OHO4+iSInjGQP4rgZ4xoHxxr1wNumFcVPgik80zFlOvrNDmTN8bqAXcbOo1UjD3ms3PMvFmDXR
 ra82+0RJ
 j86pw/X+0XsqUnNmwRaSEzLKSGQz6KEd13hROomnAinJHvi2PucG+J7dGzev6t+G+2GTfG/klpZCDL+mflvuk8iWLdtVUcLzdBo5b9QVg9DgP0TKDLeH9caw4IQinf3wVuS8xAwS8OXfqbXM7eLZUsJYdTfkCRVrJ0dsBnxP4S35FIRfi3dqSpggb6zTZvvEUu8ljZ8mkx0iqRehyL0hOEbIv1flg3gCtktYPplw7gCMkO5jlYJuwz7vvIjtJEiz3G4OpjKL6yvOQmuXxotYC3j+brzQZB4xBEOYq+6dctB2cIOml3NzXa3tAd/o3RSgAzRo2appWqoz0j1OnnJfjJ2LIklVj43sUnrTEiY6KCazHIGOenFYaXMJ5GHMD5xaROfeNpposmMjROK65rxd/EOzHVS+/JJP6csbTb4XqRJhvw3UvMYYh5Drik09l835bkejV4one9UXBMUGCvi64EdeXyg0AlNXNEdduCt6xAXy2UELu9kCP+b+MGywZXnzH0WJ+6rhcQ4DHK5g2obPbyKe+RByMrWpKxazwSds6vS22VWS0QqmMdAiUXath/RhTAJIRYm1EEzDRQ4sECv10lgLbcLNyagmeC8ZGO3xsvpuaK5U47vrzhJ16+g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PowerPC radix has a PMD-sized vmemmap mapping that can cover more than
one sparsemem section, so its HVO populate path handled preexisting
ordinary PMD mappings while populating an HVO-capable range.

Now that the generic sparse-vmemmap helper supports that case, switch the
PowerPC HVO path to vmemmap_populate_hugepages() and remove the duplicate
local page-table walk.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Reviewed-by: Chris Down <chris@chrisdown.name>
---
v2:
- Collect Reviewed-by from Chris Down
---
 arch/powerpc/mm/book3s64/radix_pgtable.c | 150 +++--------------------
 1 file changed, 16 insertions(+), 134 deletions(-)

diff --git a/arch/powerpc/mm/book3s64/radix_pgtable.c b/arch/powerpc/mm/book3s64/radix_pgtable.c
index 6558fc74483f..4dc1e0940e7b 100644
--- a/arch/powerpc/mm/book3s64/radix_pgtable.c
+++ b/arch/powerpc/mm/book3s64/radix_pgtable.c
@@ -980,8 +980,7 @@ int __meminit radix__vmemmap_create_mapping(unsigned long start,
 
 static pte_t * __meminit radix__vmemmap_pte_populate(pmd_t *pmdp, unsigned long addr,
 						     int node,
-						     struct vmem_altmap *altmap,
-						     struct page *reuse)
+						     struct vmem_altmap *altmap)
 {
 	pte_t *pte = pte_offset_kernel(pmdp, addr);
 
@@ -989,44 +988,22 @@ static pte_t * __meminit radix__vmemmap_pte_populate(pmd_t *pmdp, unsigned long
 		pte_t entry;
 		void *p;
 
-		if (!reuse) {
-			/*
-			 * make sure we don't create altmap mappings
-			 * covering things outside the device.
-			 */
-			if (altmap && altmap_cross_boundary(altmap, addr, PAGE_SIZE))
-				altmap = NULL;
-
-			p = vmemmap_alloc_block_buf(PAGE_SIZE, node, altmap);
-			if (!p && altmap)
-				p = vmemmap_alloc_block_buf(PAGE_SIZE, node, NULL);
-			if (!p)
-				return NULL;
-			pr_debug("PAGE_SIZE vmemmap mapping\n");
-		} else {
-			/*
-			 * When a PTE/PMD entry is freed from the init_mm
-			 * there's a free_pages() call to this page allocated
-			 * above. Thus this try_get_page() is paired with the
-			 * put_page_testzero() on the freeing path.
-			 * This can only called by certain ZONE_DEVICE path,
-			 * and through vmemmap_populate_compound_pages() when
-			 * slab is available.
-			 *
-			 * Use try_get_page() to prevent the shared page refcount
-			 * from overflowing.
-			 */
-			if (!try_get_page(reuse))
-				return NULL;
-			p = page_to_virt(reuse);
-			pr_debug("Tail page reuse vmemmap mapping\n");
-		}
+		/*
+		 * make sure we don't create altmap mappings
+		 * covering things outside the device.
+		 */
+		if (altmap && altmap_cross_boundary(altmap, addr, PAGE_SIZE))
+			altmap = NULL;
+
+		p = vmemmap_alloc_block_buf(PAGE_SIZE, node, altmap);
+		if (!p && altmap)
+			p = vmemmap_alloc_block_buf(PAGE_SIZE, node, NULL);
+		if (!p)
+			return NULL;
+		pr_debug("PAGE_SIZE vmemmap mapping\n");
 
 		VM_BUG_ON(!PAGE_ALIGNED(addr));
 		entry = pfn_pte(__pa(p) >> PAGE_SHIFT, PAGE_KERNEL);
-		/* Map the shared tail page as read-only to catch illegal writes. */
-		if (reuse)
-			entry = pte_wrprotect(entry);
 		set_pte_at(&init_mm, addr, pte, entry);
 	}
 	return pte;
@@ -1081,10 +1058,6 @@ static inline pte_t *vmemmap_pte_alloc(pmd_t *pmdp, int node,
 	return pte_offset_kernel(pmdp, address);
 }
 
-static int __meminit vmemmap_populate_compound_pages(unsigned long start_pfn,
-						     unsigned long start,
-						     unsigned long end, int node);
-
 int __meminit radix__vmemmap_populate(unsigned long start, unsigned long end, int node,
 				      struct vmem_altmap *altmap)
 {
@@ -1098,7 +1071,7 @@ int __meminit radix__vmemmap_populate(unsigned long start, unsigned long end, in
 	unsigned long pfn = page_to_pfn((struct page *)start);
 
 	if (vmemmap_optimizable_order(pfn_to_section_compound_order(pfn)))
-		return vmemmap_populate_compound_pages(pfn, start, end, node);
+		return vmemmap_populate_hugepages(start, end, node, NULL);
 	/*
 	 * If altmap is present, Make sure we align the start vmemmap addr
 	 * to PAGE_SIZE so that we calculate the correct start_pfn in
@@ -1184,7 +1157,7 @@ int __meminit radix__vmemmap_populate(unsigned long start, unsigned long end, in
 		if (!pte)
 			return -ENOMEM;
 
-		pte = radix__vmemmap_pte_populate(pmd, addr, node, altmap, NULL);
+		pte = radix__vmemmap_pte_populate(pmd, addr, node, altmap);
 		if (!pte)
 			return -ENOMEM;
 
@@ -1194,97 +1167,6 @@ int __meminit radix__vmemmap_populate(unsigned long start, unsigned long end, in
 	return 0;
 }
 
-static int __meminit vmemmap_populate_compound_pages(unsigned long start_pfn,
-						     unsigned long start,
-						     unsigned long end, int node)
-{
-	/*
-	 * we want to map things as base page size mapping so that
-	 * we can save space in vmemmap. We could have huge mapping
-	 * covering out both edges.
-	 */
-	unsigned long addr;
-	unsigned long next;
-	pgd_t *pgd;
-	p4d_t *p4d;
-	pud_t *pud;
-	pmd_t *pmd;
-	pte_t *pte;
-	struct page *tail_page;
-	unsigned int order = pfn_to_section_compound_order(start_pfn);
-
-	tail_page = vmemmap_shared_tail_page(order, device_zone(node));
-	if (!tail_page)
-		return -ENOMEM;
-
-	for (addr = start; addr < end; addr = next) {
-
-		pgd = pgd_offset_k(addr);
-		p4d = p4d_offset(pgd, addr);
-		pud = vmemmap_pud_alloc(p4d, node, addr);
-		if (!pud)
-			return -ENOMEM;
-		pmd = vmemmap_pmd_alloc(pud, node, addr);
-		if (!pmd)
-			return -ENOMEM;
-
-		if (pmd_leaf(READ_ONCE(*pmd))) {
-			unsigned long addr_pfn = page_to_pfn((struct page *)addr);
-			struct mem_section *ms = __pfn_to_section(addr_pfn);
-
-			/*
-			 * Existing PMD mappings can cover the edges of a valid
-			 * HVO populate range. They are ordinary vmemmap mappings,
-			 * so the current section must not be treated as HVO-backed
-			 * when its struct pages are initialized later.
-			 */
-			section_set_compound_order(ms, 0);
-			next = pmd_addr_end(addr, end);
-			continue;
-		}
-		pte = vmemmap_pte_alloc(pmd, node, addr);
-		if (!pte)
-			return -ENOMEM;
-		if (!pte_none(*pte)) {
-			/*
-			 * This could be because we already have a compound
-			 * page whose retained vmemmap page was mapped and
-			 * this request fall in those pages.
-			 */
-			next = addr + PAGE_SIZE;
-			continue;
-		} else {
-			unsigned long nr_pages = 1UL << order;
-			unsigned long addr_pfn = page_to_pfn((struct page *)addr);
-			unsigned long pfn_offset = addr_pfn - ALIGN_DOWN(addr_pfn, nr_pages);
-
-			/*
-			 * if the address is aligned to huge page size it is the
-			 * head mapping.
-			 */
-			if (pfn_offset == 0) {
-				/* Populate the head page vmemmap page */
-				pte = radix__vmemmap_pte_populate(pmd, addr, node, NULL, NULL);
-				if (!pte)
-					return -ENOMEM;
-				vmemmap_verify(pte, node, addr, addr + PAGE_SIZE);
-
-				next = addr + PAGE_SIZE;
-				continue;
-			}
-
-			pte = radix__vmemmap_pte_populate(pmd, addr, node, NULL, tail_page);
-			if (!pte)
-				return -ENOMEM;
-			vmemmap_verify(pte, node, addr, addr + PAGE_SIZE);
-
-			next = addr + PAGE_SIZE;
-			continue;
-		}
-	}
-	return 0;
-}
-
 
 #ifdef CONFIG_MEMORY_HOTPLUG
 void __meminit radix__vmemmap_remove_mapping(unsigned long start, unsigned long page_size)
-- 
2.54.0


