Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C8901606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 11:58:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=gVXDMnnS
Received: by kanga.kvack.org (Postfix)
	id 423766B05BD; Tue,  1 Dec 2026 06:58:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3D38F6B05BE; Tue,  1 Dec 2026 06:58:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 29B5F6B05BF; Tue,  1 Dec 2026 06:58:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 03B2A6B05BD
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 06:58:00 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 9B60540E4F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:58:00 +0000 (UTC)
X-FDA: 85495265520.02.319140D
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	by imf13.hostedemail.com (Postfix) with ESMTP id BEEC420007
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:57:58 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=gVXDMnnS;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf13.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.214.178 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796126278;
	b=1aaxwrImSyGcWLHpNegnRffT5UgluQy6+aiZ00LC0EpNn7QtDLX4L8TJu3MLJ6JT6huXGt
	L4X00x3a5hcM5VWDTUHXmMKv3jfpr/v7wYzuvtmjoBJWDzhuleD0N0ro4nW6dPVLzK2rj7
	5My3JC+a6StuWAFvE1BWRwi7EXjbvfs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796126278;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mjwA5oPGcASt5Z07nxOBWQUtB+T3AD9hc3horpgGfeY=;
	b=6THlavfITJ+3s2ALTxSUnFyEVOa70lYk6xgco6KFzDvUgaxdp/KDCXj7/QWPcdAZHVsiDk
	pAHu4C69SOlSYgaAfdLhCBkin5grrZ1JTpZJK6SwkzpiueyY9PupCUBx12BssuCR+M/vgc
	2BZH81dvDxRkPnZJr8+EO7Xcv0veZdg=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=gVXDMnnS;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf13.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.214.178 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f0426a65e0so65902445ad.3
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 03:57:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796126277; x=1796731077; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mjwA5oPGcASt5Z07nxOBWQUtB+T3AD9hc3horpgGfeY=;
        b=gVXDMnnSsOWl6r7uhpQswbGFJAnza2og4Q0pGYxGqYp83JRluzajLS2OR29+XlC85H
         CUUK5sbDzxYLvfm+fvRJGnhNkR0hY0rnXzSsGB1Y5nK1+DlkuETJfpOWLAEGXaF4rz4H
         zcfhgw1Lg78G6yzIlWhx1M/Vwt1B6fVVTsqKJnM5q2imRgCbWtdJ+IAyNo+E5MEmtxrh
         E8vkVaqMMVpgYTE+PMBUEruRZ1n5UVBvTLduyW6gnlD808YvVy6j25l4DB6pJu44z6Vq
         w6UZnsAxF9M665136xd3KKeJxATG5L1yDi8osYakjgbX3T6tjKT6K8lNaYTvKLR7haoA
         FxDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796126277; x=1796731077;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mjwA5oPGcASt5Z07nxOBWQUtB+T3AD9hc3horpgGfeY=;
        b=oet8wdm17aKE2WwGU/V9m1Oz+3whh1EGF8tTwgvNYOhc04ecHzxX4txOm/PsoQd9sB
         4gxLqeHoQDWi5F2ZdwIPRwFxopQ/mihx0ygDShwVInw7XStMkdfGHoN8CoX/C1GZzd5I
         0wjHZHl3FgZpSvH+J+IlMRjid3GQKMka1hexSGoUqoVLvHD3HwrMqU/YijBfwZUE7sEi
         qk+Cybw5pn7IGqb33S8j9D18gMcbmdfxfxucK4XzvUX4BOaE9YwqLWTW7UOSIvOkB85e
         LmDiyNgXpUQ+qrDYlnIIp5lASpJHbdgREQTRydO5A3ayTbipSfHqWQCxVzv5ibFdrOV1
         ggHw==
X-Forwarded-Encrypted: i=1; AL+hErF9r+SacszLlx1D/5cWVDTIfKaiUNYsd0pnAwVAEMfQd0fRyBr3j+f0MDtuyieiT2uIAEenWdcbCQ==@kvack.org
X-Gm-Message-State: APuU4Z/OWz4gp6hPL9Mb/VoccvB+uNQG8ZHuEVEQQxesUcBkiC16X1PH
	B3RpvU9bjqXh3V/1edyMwZYpqcjaxwKJlR/1E2lQ8Y4YZVsqtya6avBUDrltqsaKx1E=
X-Gm-Gg: AZFdTZf4HElFfsi4nxOfNyQqfISf17D+/L/6bEiICci7L9mzXaWNZdjWnUnsxPBqhwJ
	3obsZHsHKCnq1KEQdc0zD0TnQkIB/np9FLIi/zw+SlISWxi6Doo6FKqLz8rKpTesAVNFxcv0ePn
	tZcNkrjJLGAG9YjJN01RJXV7UTQBpgFwBTbQuWbkL35YvO6eNGT0geRRpDUjCPPjx3iifr9bHvN
	FtiioHBS6ldyxQr1E4v+OfjoD8wuJWJ/GzjJY/SXm6UQVGB5Kq1Qqr21sLrnDIsUrXLe40I12E2
	M2LVliYbjfWzu9okInwP3ia8o4XXYFEcjT5xdhE7k2TVvYzQx/x4TFmpRZJbiyE1hfYNn8k4AVb
	qC7TQ0BwOHvrvLsD1ojcEGEXMQXG4rpbcSCzSjhmn3O2ZWgiMKYqFMwvsInrPsAU1n+Z6Pd65sL
	FNEQpBpoOQHX0xffvDTHu+9M4bQSFtcGesNqsXzhVpG/4pFo0YMGP1GTI3aySyHixbMIrHev8+k
	3jU8qcNqLk5RD/XJYJjivkc9D8Y70dzrA5VfodJrwvmvL92PcK3zo6iO4Q5PcvCexqpLyd9wqCx
	Uo0TA2zHTEoKRg6j8r3ZRhjQktJajlC8soiQnkCAO5aHbvWbOXE=
X-Received: by 2002:a17:902:e542:b0:2ed:12af:13ab with SMTP id d9443c01a7336-2f03f2570admr334896595ad.60.1796126277241;
        Tue, 01 Dec 2026 03:57:57 -0800 (PST)
Received: from n232-176-004.byted.org ([36.110.163.103])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f08d73dfe0sm145746915ad.69.2026.12.01.03.57.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:57:56 -0800 (PST)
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
Subject: [PATCH 2/7] mm/sparse-vmemmap: align page-table helpers with core MM
Date: Tue,  1 Dec 2026 19:56:46 +0800
Message-ID: <20261201115651.3400202-3-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261201115651.3400202-1-songmuchun@bytedance.com>
References: <20261201115651.3400202-1-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: ut76zqbgt1u3skemhggh186kgk1ou8m6
X-Rspamd-Queue-Id: BEEC420007
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796126278-204804
X-HE-Meta: U2FsdGVkX19xscdvh5eryeU57vgsp0BxOJUL+sca0a0+LN6tJU/gmOWCbH+qIwWQfbMpsn96dmBi7ZsU7EYkozaQuJ2DLQgObg4eGmbFBkARZjKZjaapw0hi8PNdZugtN/nxLQAo9SMgdQzvmo0vF1lHa7Na9cOlkO2FP3ENmjlgIsBwXmZknfzSX4B9QyyzTuK/W7VZ8c9tWgMEh/bgEK8xmVdZRsq8HzT5efhks7PYBJ0AyogE2OhiAok5VYssg7iXD2Ttz2/ftWJfAiwztIFu1Liqhgje4DTS+9yxfdIkuZq5QQtAE9Ss++h3Ze4wkFZtd1dtioGD4Kg8zbK6ChlgPlMBd0bT59NjSuNPufj8YPWEkKp9B9caQME5+GUhH99fM7FbUJ6CEi7kqXbdcM28c1x20RMbkVR6c/ZOf1aCyzK69KJVYdwnkaH/7tQII6o+6zyIiSFylgacdJ2XVQGEDb6p7G0prLYEuGOYmCViLRc5lk3jAP/bY46W9HGhodRB0HuCPkCaDhpyOGfwAkggFb4ETz23g2Jt8YwugDfYdWDd0wEh9QADzeJPCitgbm/Zw0iL8Y2qf5+1gKahFZjd623eOMdsZ4xVroAB9xAP2SeceJ5dpvGmBGdo2zHjxCd0kWDwXyPhLC4Eud3Vm0vS0lO1P221IzZP1aAkH9xFusNAoQp3FWYcFrqecLYPn3yZ1jC0F5SudvSatN5rUsW4xwDLmD9UQeT5xfX1JywQbot0VDxfX4fN7XHyDdQ2vday6yZjD4nq1qTwmw13wuR5OtKtt4jFAyPzgH3Kfft6ChWk+DHoZKH4V4YxiAIFfbIbvBV0psa8iqCCMm+45+6ytQA1GXXqfdW5jsINODLJzLHo/tFYufk8OXhxyiQNIpi7cNBqpugLA+4AyWIlHnw+lXMrJa4T+X3VJlg7zuw7+JMNCFiCR65dSkuiCdlxW+Y+GBe5k6I0cJl05x9
 cVcgwgQK
 KxBJLYOieCQoFZjb9r4z7T95tgOnuRRdJ0Ph+Vg+nSZJh/3nRu21dwsjz6C2c8mCT8xAfQ6J4tTWr52goAqzTcwX4hAhWc7eyDCQ/s+0nFNFhihSTVZ8lCONdhVJKla1DQnvLYZqfaJHbv/Zv6hMLXE50IXl1BxjrwVjfQclKXvTUdi+vjrdg/BrEdVCjarzXco6uJo5ai38aQX4X4X3XGZZHlASgxAuoRoJ7GCk8p/LWJ04Eaf69b5VLq4gYjtrWZIr4cv8YI+grFSrhYWx7upexStetY1svEk2rCgqwZp+usxCngEOZ3BJ/cBfMfZq3Y6Xby85FTr8/DkQPQPL4/vOMX+uqhCsvCMzYOByl9IgWVBhXTTcNM6j3uAkwEKRbcc9dKu6irK25CFtoZ4kbrVXamEsrogeVxTVcJKHJBl0rCxoln2Kk1InqzCwz+Zk/WTA+Ejpa9DhhD4sMgSs1A44a4wLGwYYGl5d+PyWdatKqo3bj1HjlwpP+D1W2wVD6aG5KY4CatrHuI4wBVAbLvU8v/DLYzwxaqC342UxEwFOPA9Garsznc4q7t8Q0PlYsjxMeDa2OVSwrVj9s3cCQSVTByOdrBlFMxaGhwfS+TR6W5So=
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
---
 mm/sparse-vmemmap.c | 80 +++++++++++++++++++++------------------------
 1 file changed, 37 insertions(+), 43 deletions(-)

diff --git a/mm/sparse-vmemmap.c b/mm/sparse-vmemmap.c
index 5224eb4d8cf0..4ac4c09b1bf8 100644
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
@@ -319,26 +318,23 @@ static __ref void *vmemmap_pgtable_alloc(int node)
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
 
@@ -354,12 +350,12 @@ static pud_t * __meminit vmemmap_pud_populate(p4d_t *p4d, unsigned long addr, in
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
 
@@ -375,12 +371,12 @@ static p4d_t * __meminit vmemmap_p4d_populate(pgd_t *pgd, unsigned long addr, in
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
 
@@ -395,7 +391,8 @@ static pgd_t * __meminit vmemmap_pgd_populate(unsigned long addr, int node)
 		smp_wmb(); /* See comment in pmd_install(). */
 		pgd_populate_kernel(addr, pgd, p4d);
 	}
-	return pgd;
+
+	return p4d_offset(pgd, addr);
 }
 
 int __meminit vmemmap_populate_basepages(unsigned long start, unsigned long end,
@@ -408,21 +405,21 @@ int __meminit vmemmap_populate_basepages(unsigned long start, unsigned long end,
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
 
@@ -459,21 +456,18 @@ int __meminit vmemmap_populate_hugepages(unsigned long start, unsigned long end,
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


