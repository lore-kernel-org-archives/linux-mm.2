Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2E907606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 11:58:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=KV6X3AHF
Received: by kanga.kvack.org (Postfix)
	id 5AA646B05C6; Tue,  1 Dec 2026 06:58:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 50CCA6B05C7; Tue,  1 Dec 2026 06:58:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3AD616B05C8; Tue,  1 Dec 2026 06:58:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 1741B6B05C6
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 06:58:24 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id A411640E4F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:58:23 +0000 (UTC)
X-FDA: 85495266486.23.8BC9A7A
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	by imf22.hostedemail.com (Postfix) with ESMTP id B3241C0003
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:58:21 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=KV6X3AHF;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf22.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.214.169 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796126301;
	b=o3g3ovCz5aVsUCKvWyxG86KF4w4kGNLCZkxeN2nNVOpSJ4xRaiF1I4m/6AE1Iphb8bPNkh
	SsFbOQJ0MYEPls/Qwv941CrfiYRopV8vWakp5IOweIC1cdgNGW/HaXl1eQUvqhXt/yS5JO
	Q3WjQbuSF8B0c1fGApefrSeV5f/8g94=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796126301;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fxIaVZL+Fqup1SdIyevr6adPgJZjhLdLD3+s+q3bqrg=;
	b=69slOq9SD4qhXCelnH1PQjNsa1H9+4NGv+h4IJEuB2fKj60TjBqwXSpr0UnEDqIvRU8snZ
	u4bYneIz1TdlOsf+vW0alvGXY7NCmUQQEobj0167RnmIWWJnStL4KR2hNkDC1F+Y+X7WGY
	52nZv79SjwAgVJ3T1QJn8cvyDXjXra8=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=KV6X3AHF;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf22.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.214.169 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f0426a65e0so65903725ad.3
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 03:58:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796126300; x=1796731100; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fxIaVZL+Fqup1SdIyevr6adPgJZjhLdLD3+s+q3bqrg=;
        b=KV6X3AHFd3dIuaPDQEBKb2gbIvH0Ejd9nSyN/hSmJWT1nOcHe9aSmKPdgDbw2+pzZj
         ZaW1i/IDoQUybupArvQKjn0ouD05lwETEtDXgDf1mSONjMWB5gQaT/L3ueCtQQBnDG0Y
         19wxAQgAKO2eLJmVlN/JCFAag+NfafwMDA5h9x0qqHeAd1oShKW80xvlEtV6AVCdvoDa
         JQA6Gf/9G/Hx1bX53wsgtjOCultJfv28Y4miCEBA4AYElY98p95MV/c0kSypE1GLmpB0
         Jp9ORUkK9MaAwffJ9I47l+A1uUTBOM9+E7VrGGFkH2fK5rMFTNLZdIGe/U58owkZQ4Y4
         Id5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796126300; x=1796731100;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fxIaVZL+Fqup1SdIyevr6adPgJZjhLdLD3+s+q3bqrg=;
        b=iQ6JiZ9II1kghKgQ4BzHPhehim5atrIc7qHgpljCjOvBPgc/cSDtFqZ0TA+aZJIu+Z
         Z2PM0eTNSTtGIDSGgm3NJDr75EbpiVsaDX0+4jA2uhPPjGxjLKga8eleovxFdyz/o3cS
         f83JF7cRy9Yt2CPNC2EFNiYcu4ieR+r9jM9f8jSpjlZ0FgP0+ameWUqWIe0W2/T7UtcN
         aJPXYCIm+CvhWKK+HxwZmfBIBheE0rsazy8YFwokeZr6CNcXWuf9pSyqx3j3NyIIOEhi
         up/lUE+VHpCiAso3UID/R0jpNj1NTGk7YYPnFHwutQlovFy+oT7aIAsmXyd73J0I2LnH
         tC8A==
X-Forwarded-Encrypted: i=1; AL+hErHVAkCIMSkbZyyhJW5CVwCU3eeMUor7MpU5HuZh05sGfm5OFup+cmx+mCWQKCrtALBiYbl/7L9/hA==@kvack.org
X-Gm-Message-State: APuU4Z8pf8ncAkJ8OG1tLrxt43GsqA0ydweXTE1Y/kL3xHjm0oMmama3
	fzNMVxE4HvijoYurhAiS806CaOnt1PqwG2dvJcJgWhKfjBUUu+7QhuJkA58pgCI+XSc=
X-Gm-Gg: AZFdTZfaF2EWuU4UIvdP6ZcaPaOpJxwA+CRgAxO8d0mopFFLwaxEIY6Xccp7CzeJTDL
	s4ocItH5bEsv7w/J0aNCMkKVJ/346RxxwQCG08ad86sNdx7zJ6jHI0h4BAw3B14x7SbLvRFT34P
	b6qVIEs8D/roKVFozfJ0CziDND2P+T+XPyXdPrhYhGEqoyNz2eVuMaQTwWy7/WhRXcK1vQoT0VF
	PePDfPf4nUGCuqlFOkGgzCiU+r/NHQnKgKW0WocciWE56KteL6fG2poytNpu7WMW2ezxeovRri6
	DIbZfiz0V/jyPLeJ0ehpPOEflYJsGkfBnxdbj5jT48wy6G3R+AHxdE1JCd8wydsDBUfCxk/S0z/
	hQJLRQnErXBBLB+zZfcv3B9veEGuCTVQoya+EVJo9CO5MZk/cSruC4qE1WWCL/wQi5iuzz44St/
	SGmTk/h/IyRIM+UvhcraPtyjhJTH8uFp4J9F7f9QKE87NBbUaNZCVrHtbF1UTZaCeLbBuk2pUhW
	mb8jBtIuAhcpV+DKFBvb7zILyVduMZHORvMRkv3Bpgz0NL1FGiAooms2bN6cpI2uy/daAmUwZfj
	Pn99n8b3lDG4zpkX2tmdnDsyjar6MfWZnQbutlcBLREJNCZ6QZo=
X-Received: by 2002:a17:902:e847:b0:2ed:294c:2b9c with SMTP id d9443c01a7336-2f03f242559mr319240475ad.51.1796126300202;
        Tue, 01 Dec 2026 03:58:20 -0800 (PST)
Received: from n232-176-004.byted.org ([36.110.163.103])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f08d73dfe0sm145746915ad.69.2026.12.01.03.58.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:58:19 -0800 (PST)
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
Subject: [PATCH 7/7] powerpc/mm: reuse generic HVO vmemmap population
Date: Tue,  1 Dec 2026 19:56:51 +0800
Message-ID: <20261201115651.3400202-8-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261201115651.3400202-1-songmuchun@bytedance.com>
References: <20261201115651.3400202-1-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: mghzrcixf9t17bjzmbp9x1kyhbu6tkwn
X-Rspam-User:
X-Rspamd-Queue-Id: B3241C0003
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796126301-367227
X-HE-Meta: U2FsdGVkX1+XEe5HXHaS9mFuuGlsIAOzRsPLfwnkwkZ87eNdIZoDZynTGwvu1y4JuLimh69K3VY2jI5a8cOS2SdIpA0hMMa5uFocZkMOFkj4XwNw7YuPomajRrrzmnxpJ4/6pFsd2DJQaRd8uXN6IDtX0ODfD4cZQ9LKrdTA2yzZKr7pCAD+Vh6kgBvi0B3swWH2A6fJ/8SRmbKqYG3VdgKySlAMc2VRfZGjrvCOONRDxLDfnIeKq5h3Lsdq/X+nMog7WdN5Gj49YViIN/j/YBoF0IdU0BWlXiOlKfx629bbrSJIaPNJ6+cvwzHwbyFa2Bwboc3jQw/jmtKvdJtCJP3Hqkrt0z2IbIU+IcZHks09b5ugMkBAjZlMZ6768Vuw4dNIS5npN2JwO6b+fPwENN4ABG7WUJh62SvqzTXKRI9Wxryw03M+pofU97L6YjdTA8H6yxoiqXQvLIgEWuCvOaewfD+Do8jH6lb5DsQCKUOridNLFjGOMASvpO/BBpFXWAruR/k8vsDGNMN/LDzY1Mad/O4xccabElJT9cRvpSy5Lk2RO6NRqgPlJKYEd/156cIeHZCOcizYLPoAYnVoMMYknks/fDyHtyXhs/7QXie1EhO5gISXqRxSSv2XE5Y80Hk4NTX9CGrrpO2RNCrrlaj8kjm5wmO470sBL7mDoXxJ6MNDNZf8lU5PxCQBj4aBWlrhnSvjL5R909tsVrUNX003TqIKfLLRIbm3ChbiJNV00T9mvDU1xHXwq9+WalXdSuf/s9aH20h4nF4eH6jTb6zDA0G1wh7qxeWtBJUMLQuMKIQ5MiOcDKC1EWiTtBa7BUk+d7KoFU/wRgdY+47v7oQxNGpOSgme3EBG/r6d1c134laSec6VeIkkOSbs+6OtrbBeJWahI7KARArp6pQzWIbrDvWRloy9GyUtBPxCeNHR6oycYjzdaNH0eDCTX25Bea+Y3Ur9DNrvsEq8H1v
 8KkBYO5d
 4StU1ljy/UI6LNqobaJoI0Rgd1I7oJVzpjk+/phdZ04Gniu0LnsM/nznaPS0IA6sduGLJnnmpAGfca0m9a69iTt154+S7sHL4lWYzYoI5oX44ZIXPiZfSlCz9vcHnh6rCCoZO0wUH2kFIicHfYiSFSBM6rXmLFsx7XqAXp4ElSq2f9bPSrdaOZXNu4WNyDkrt6cy9+GW0MkQCkxel/Se8vIzr1wwRagt06fBD43wbHrY+XzDkzCYtg0n1Yf7lwjGZ8bV+iXENM+KV5rg9f3S5uhnvRi8q4EkD6fEKCaqbpxH8Jww/6xBwKvcexpbfa3c79PcXALGSNIIh4ideEhhIu/jglYZUA1/FHXzrtqrZ6R11igWLah2ImetYe4p8kDFNhMLYLsRWLAr+ZUWLMuNlJVHNYnLTphH8rXO3Mne0iiPLlSD5Vssijod4NvVc56I2f/QeHghPWVcWGtJZVq74pSsXcSu2mq202RsnlBbW9oTgWPNadCWjtf8YivEmhwMB48yo/1LijXiBJdFUF5SeBj6B//sCfXxaj0rwgPR6V5RNdIPZdQ6Cejxl+uB56CmkjWsp30n0yOYDQ5QRzPKARBW2IWKZpIn+Ui7vgNNInF/iUfU=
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


