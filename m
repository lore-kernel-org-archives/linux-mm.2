Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5B71B606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 11:57:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=KmycuX0/
Received: by kanga.kvack.org (Postfix)
	id 77E096B05BA; Tue,  1 Dec 2026 06:57:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 707476B05BB; Tue,  1 Dec 2026 06:57:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5CFB46B05BC; Tue,  1 Dec 2026 06:57:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 1E6156B05BA
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 06:57:55 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 947D240E59
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:57:54 +0000 (UTC)
X-FDA: 85495265268.23.BBBD0BB
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	by imf08.hostedemail.com (Postfix) with ESMTP id 72DB5160011
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:57:52 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b="KmycuX0/";
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf08.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.215.173 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796126272;
	b=o289sLKDRtpmKs1KFIy78sdcAyPPAPtyeoVg6T15jssPYngKRsAEOve1r8I+GWI6nuDqwA
	qsD9UQPF9a22gUrfDmTsXx8vrMFabl4AZdv2OaXRru0dphZ/paO1rjgD9EFsGmvb2iNd6c
	m6fJ6B0MkAo0Ihzg2dYbd3a6FO266FE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796126272;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LvjNig2B+vCnjy3eer2Jo7NC4ikqOFlCRxR+Pi/aims=;
	b=PfrbHX/YPUf5dXFwO9it4K3Xm1tUSXbx3Sd9yxhXA6N8EBqz00H2bgCXY8IV7AT2ULA1Ym
	lnHdiXdiIrdGhfEftDFZ1Qzz4BdaNek88HqLKvkoIxSomBlZKNG9qMdHnkQNn0QIP3Aw9W
	cfhunrdtQWd+DNW2H/HNYyFLrmNHyvk=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b="KmycuX0/";
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf08.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.215.173 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cc758830601so8395286a12.2
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 03:57:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796126271; x=1796731071; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LvjNig2B+vCnjy3eer2Jo7NC4ikqOFlCRxR+Pi/aims=;
        b=KmycuX0/sKHOPu5V43Y5hC47Diqjujq4ONWgbBlSZwRNRfLp1bsj3jkxR3nbS3il/F
         IjcP8jzN25fJvoFQI6aRvvfY5bMw/IdW6GafocWVPsOfAyHGRIZlXTvmgzpIvrSjLs14
         GH6yZzIswEe26OdXAv0LOSi2LN3v2PlheoJ1UUJLyVIjyrvSYByIyCo/KN6ownMg6sAz
         uP8KWuK/ENXEcUQt2RM6B7x64QFj/vH6SHPJT7/cBI00DBeBTJHtq35cTF57uV7jGE1t
         DykEK3W0FmTlbqsThFYHipC4ljWmVpqrVCiOWo7xHtxAUFsDP3WyyOqjU0fJQj339eea
         jVRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796126271; x=1796731071;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LvjNig2B+vCnjy3eer2Jo7NC4ikqOFlCRxR+Pi/aims=;
        b=zjkIbjFSttg4pm8SuyLy5dCB6LvlHcpILRa9n1Babn5xNKk+hX8264+iB4ogE+b2rP
         /xnyUq0uUl64+i3gdeK0lWupScGAoKx0m/en3xHha5Ut6BpfmOHW/g9KcbCub6zZZ7WW
         OEjYq8BQZa/YQSKSCe1ARJssePmHg8l3IesEs8lBkFiTwN0/dJ6MU/23Wt3kSp69UjqE
         9pzm1ZRgp50+m+ueP4eV6M9xSneGzH8n4hjK8Lj5IABX+NVIrsEmmpJtSAcJ3bbCHoLu
         deg0qnVLYneEs3sj9puz69De/Nsf705fIyXLs7SRDIcBJAmLl18Y0ac3pgSqEcK3rhMp
         RvrQ==
X-Forwarded-Encrypted: i=1; AL+hErHd6DKQf/C6L60miv7OzSuo2x5pVDfn/GVKNBm/ESx2M9L582QxAX7v1N9rYSuM3fW3YLJXZyaORQ==@kvack.org
X-Gm-Message-State: APuU4Z9JV7CBeAWnaCQcEwaThmXlEP8nUxjeEumjY9FfhdRXhTLI5eHw
	9t0qWxyJPhQXHb5MBmHT/yX10HIONVADJEMrnCeRK5Qk8N1x1b7CEOk8zLP/cd48vx4=
X-Gm-Gg: AZFdTZfaA6bdkQJs80/nSo0BEkT5JNH6UQZerO3sxm27nLKTw3Wm/wdSF1RGvXY0TP7
	0GbHCrAtWrJuomFD/nEXJduipDKmx8swUHnAp7RhDlL6bQqMdQ15UpNE/I5YC5sf7my3k35cHS/
	RmCbSeq6Zeu2FKRtZR8xQOqNMrBtDCJDOLBINcY8iXz5ls4GJ/J5uRiVWcys/37icGHuDUFOi7k
	xnOLdHtzVjQ+p+p7TYzDa0buwk+BxIgxs9UeTd8mRrVAyLAdZyp8uw8tOT6C5h4iEw99q5JUjxl
	P98bNn6gA2ElfkuQ46ky7chA18PBng6DL6gPUxjLz6cG9480VAqM/yNWrjOrzPMBiyhUZWNsNLd
	Adkyr7re0uKBE5GRpc56zlbuAOX9P5/SN18ksMLCAg7oLhPtJJ6ForCqrUDsOIDbZzbfYfHx6qd
	WcgW8ltb/T1kVA4B5XQ0s/sKJO+dOQHA3oow+xJ/BNH3k17fYR2jtHjf+x9gVYzV5iEl9oyWchk
	zLuFsfzdQi4aCYjxY/8HWDcLPwHo/GiidgXe2G+H96OtANY3l2mqz4T7NF/vcCm7dMdXZjx7pdt
	XasNrli5B5S/JJXwMzUF6EsTUarGPgFuGfxlQc1Kq1A545RoWFk=
X-Received: by 2002:a17:903:3783:b0:2ed:379:1596 with SMTP id d9443c01a7336-2f03f1cf700mr428892625ad.19.1796126271030;
        Tue, 01 Dec 2026 03:57:51 -0800 (PST)
Received: from n232-176-004.byted.org ([36.110.163.103])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f08d73dfe0sm145746915ad.69.2026.12.01.03.57.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:57:50 -0800 (PST)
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
Subject: [PATCH 1/7] mm/sparse-vmemmap: use page-table constructors for runtime tables
Date: Tue,  1 Dec 2026 19:56:45 +0800
Message-ID: <20261201115651.3400202-2-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261201115651.3400202-1-songmuchun@bytedance.com>
References: <20261201115651.3400202-1-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: h918xyt9nomqy8sijd68hk9mw6g8yr6d
X-Rspamd-Queue-Id: 72DB5160011
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796126272-196110
X-HE-Meta: U2FsdGVkX1+e0J9lyN25wQF+FL1XIdqHS53bUZzoc8kWl5YLDWExEwZ6SLkrgpvyUr5f8xmMt01keafoNDdAl1iowekXVHt2fOldpnI6AMEs3YFIwWQsHdN35AcTeVj7M8C1qdpT+mdbgkjKDoMP3Gp3SBLpqKeP+8a1vB2EFH2tsLXD234KVKyBGoay58hqADVp5TufOnaRnTeuVv9USoWH2GXWXV3Qhkd60cIrPVx1NwEdWzdcj9nDQsuErdlSeBAsFk1opW7JhIoM4W2QZ7VKh5HPaEhon58ig4L1j1QedjV9Km4u8WN/crSM6bjnG5sP+bITNZQIgFXo1AQuPFC4k9qQDGYrcaeTAG3Dgx6u71P807wbV1I5ZwvsBijBrHznO3udbpo2EI8ol+xNq6pQYnwwB6pU60Eqlu8bK23cIulBPLEXOS8T0rqaDPfUE7Ky1MaEkxTWq0W3qmJqCWj7YHCydTyonczrG4HF1uLCRLEfFqOXQqGYiOyvyaTVfe0l9XLpMTOw7tW0grKU4hMG0hg3hM+/sZmoluaxh98UqzG/kxbxR6iCNzYmLeiFveYGLVArtK5EAEA40KkESehR5okd0bmQgcHpg1CLes24Tnu6I7I6qYejQF84fr7taDY7jjl7WjuUcmohzXlzG2dONQYkoLl7E1uSnItXLX2zVdyw1rDhAyICqN4Iob058j+tA8AQUvF/HHOVHNyXOvXtCOYMQI9kuTDCMdFNixXnmJrF2+7CCSmRAxd15gUMrMJVxrZrmqfuSbl+dxTpmVxNCb9bVds/3du5DBop40EkiDu7lRZHVTNFwC0FCxGi9OqcDJhTn8a+dCFBBKnUnMWlEiisGxsWdN3G9G2lyodWDndeOqjGhwATupjEs7FwaqGU5jkU45CIoRiMXvkCKJ8aUnbj5PuXrITn61bycvJfaBfdl7PfTNBu1xkMF7mqYZLZZIOD3AMzfO5nGjl
 MGtzwm7i
 bOP1djAhhlQo6So55xTK7zohhBKMu5D4jYN3mbxDLo7Q84pYdUtY4qHhdnOOfT7OaBbvx3JvSTStJ1r19/wBYIOgZZQz6COYz0udzOhpUwRyLTCVx7Za5ngkZED33TcmmaHjNTdNjxWNfRRuUt8iW0oyE2ZIEefYzBMET3y7VLvjjDxwIyXBrKoscdpSFn2mRR1WOyuqXPM8vGDg5efYCmqmBPoJOp3gjgi5aXYhBDfxeRRSj8apxbJGWnLNh81Bku+b/lzsxgZAm9abxIi1E+xoujLlHWv1pj1aCUQdfh4Gl6/5B0PLR5IyYqJk9FPn/d9GTMAmHgyd3hR5eEep8nJ++0nJjLFqXV9ky9UzC5a+VyTgjxtknvEX+j+dtkYgWJELXasJfmoGqyem/WrDZBHA+ObJFHBOiH+fSRaBTeWhw/rkerTzyCGoGRA3E+CmmxpqRbmztn/GQBX4fL8LhnfpT3f5Pn37NEhrJ2qGRAx7Hk8ggEWpZ23BF7ritHC2HOLobyjQfmiz1BVHKyJqJDsgBYWFvAjBPmNSj/0YKkE1CtYkl5lNr02tGK4K9d3cwUQ9fFwHcIGGS5WZ+/uJe6Mmv5HMPIQuqfaohR7Mq5480qNQ=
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
---
 mm/sparse-vmemmap.c | 90 ++++++++++++++++++++++++++++++---------------
 1 file changed, 60 insertions(+), 30 deletions(-)

diff --git a/mm/sparse-vmemmap.c b/mm/sparse-vmemmap.c
index 51fa77982ca5..5224eb4d8cf0 100644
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
 
@@ -317,15 +306,32 @@ static pte_t * __meminit vmemmap_pte_populate(pmd_t *pmd, unsigned long addr, in
 	return pte;
 }
 
+static __ref void *vmemmap_pgtable_alloc(int node)
+{
+	void *pgtable = memblock_alloc_try_nid_raw(PAGE_SIZE, PAGE_SIZE,
+						   __pa(MAX_DMA_ADDRESS),
+						   MEMBLOCK_ALLOC_NOLEAKTRACE,
+						   node);
+	if (!pgtable)
+		panic("Failed to allocate page table for vmemmap\n");
+	memset(pgtable, 0, PAGE_SIZE);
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
@@ -334,11 +340,19 @@ static pud_t * __meminit vmemmap_pud_populate(p4d_t *p4d, unsigned long addr, in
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
@@ -347,11 +361,19 @@ static p4d_t * __meminit vmemmap_p4d_populate(pgd_t *pgd, unsigned long addr, in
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
@@ -360,10 +382,18 @@ static pgd_t * __meminit vmemmap_pgd_populate(unsigned long addr, int node)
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


