Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 910FE606A6B4
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 03:27:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Akq38wD7
Received: by kanga.kvack.org (Postfix)
	id 032126B05BB; Fri,  4 Dec 2026 22:27:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F00AC6B05BC; Fri,  4 Dec 2026 22:27:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E13C16B05BD; Fri,  4 Dec 2026 22:27:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 9421E6B05BB
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:27:09 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 061771A0559
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:27:09 +0000 (UTC)
X-FDA: 85508493378.21.CF86F36
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	by imf19.hostedemail.com (Postfix) with ESMTP id E80811A0009
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:27:06 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=Akq38wD7;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf19.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.214.175 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796441227;
	b=dJygt2Cco6vsEdYLHY5cI5fExB4qV+WiO+V/Lonnn4ulv6Z2QJPOLmE1BFNAdtEhcZnjtz
	4MBPj7OMu5+mOoHNKElwpBXN8l1DomNjhogWUwrWtTeDo/WOt4qdUoYuutzcfhbr/IFlqj
	txWNoshQs9jZ8/efZOzDD3GVDr654ug=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796441227;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sQ0ir2q9q0gE6rq7dMcOeyFsViV9DsHxUQzQXOkyLiA=;
	b=AZbwDtLmzKTh1YpGJNpisL65Aq9s/WyOML8YZ2SNRV8Ysy6vLx50I8cOhSj3zFP2bTQr/o
	vztZXsN5d1dfEWbhxxdATseH/5roZZi+Aa4aa3dn4oEqIX97Ef81+RmUTJCipRa4b80Q/A
	MyMPpAUGwGYXvQC3uh0Jg3x03sjRrFc=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=Akq38wD7;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf19.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.214.175 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f0213202fdso9876815ad.3
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 19:27:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796441226; x=1797046026; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sQ0ir2q9q0gE6rq7dMcOeyFsViV9DsHxUQzQXOkyLiA=;
        b=Akq38wD7qga5h2b0BH1y+OrGVlX48/mWViuFPn0WTVZKbKOVajt8FQ/FlakZbrbFTs
         LvX2D9vJnk5f1YAZEHo6jzu84YSA8APr1NXK5DEp8J4CoLqoS3W2tIILmDs/tqedwgRH
         UlnQQM/S77gu7A5W5stnMRE6QKLXpY1/t0z+tnM5Iz65A77almiAfbcWQX3DcOd/SetU
         3nd7A+RjOps3hjyLHfjc/ID9sD1EVAidxBDvx8c8L+aYLraC4VwWzpSeNcM2YEASFaDt
         qEsQSAfdBVVukcgLsRHerrZhVB2yR4NwyHlG2JjdfWut9ysYBzNe5MSY/xIMLqVd1i/H
         Hcuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796441226; x=1797046026;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sQ0ir2q9q0gE6rq7dMcOeyFsViV9DsHxUQzQXOkyLiA=;
        b=iGIIM8gBOikidA/Oo5Yw3H70JRZs3MYJGdZ6zQEisQdCmAKCHpt3W+vLmn0tltPjvb
         YIBADEs4BLowl7pe3aK4IE/o+xJSVTvH+fQir1LD9fhMWH0bicUXWudKuy1jOvMkJRIP
         GcBCCIzObEzTlrAbny5Fw672AdnVqL3wANEvqvyUX9bxA2q9cCZFuoVDejywornYuutd
         OPF7coXSsDqCNcLvdAiTD72xcEcrQg1hvg3ZPHS025mLyoTLCnJXcjCj/YNdo1RT5rfT
         eWTvq2LPJdc3+mFAAmQFGpW8m9HJZwkAXOcaaFGeNTrNQ4GtHhyIr18AX/6fYbUO6fF8
         Robw==
X-Forwarded-Encrypted: i=1; AL+hErHIvN4gxiV9kJyD4idk26ZxaBjlPSqZjB+RNnk77Kmm/Lh07Acev1D06LOJBcv9BRW2BsTk/lzYbQ==@kvack.org
X-Gm-Message-State: AB4q+uGqf3THGUKsX5twGnV87j+pDFBOsa6E3IL1lXdByfLs39x5eahY
	b4hMR8Orgrt05D1mO8jiUXWWEYNFU7yBOha9giK5a01bxvvLhOSgRCFYH29KbwlJA4I=
X-Gm-Gg: AZFdTZfmzsWlCbW1aq6fsvJolU61Hh3TZ9ZdRO0jh3iEryIt4u7pJ7SzERLyg37r/vP
	tHMnbe/FUJKczo1SadA9mbVCUrg+u5uSMLBt8009z7RKJdNrxsy80g8Vv/A6lHsdHSvqc0+TdRN
	1kyCubFrZVeE4bDdwGuIeeV3GLFZ01nFGNVFCsWDEvade5ttQwa6dY48V4baZjUzlONtl/7Qwln
	9NHalSjwxXCmZYZol5Iv2T8OrhQtAHt32TnfoZlt4JxPoqdhKENjJu2I5Mhd5gisE+j+avesCwM
	99wF0l1HNcHHnuAs1ibtLYLZvFOcISVNyb4K7udHPdzhUSAXKVqfkSic1bV2xyooExKGAXNT27/
	vImXl/1ySxf8XAP2dGDqHVyaSPm6EOksq2uNtSYAadNbu5X0DdnhUhh8iptJj33IYsFprLUCR3X
	ZAVAcQbSI69mGJxQfokaRRRtgDpoHKZGc4tarDRERNeqoE7DRaAYha28fH8PuQQM9Bn26mwPHuV
	XLCCqzr9R4Z0E6Tcs++6+b60SqShcAQ4aMDFdPdoUGH2RuqDSqpTwxC26q43DUapwOkhSY2XJQi
	0wvAJqyAjVyxXMZVKl4rGbhn2ztmjsdqGCGUEwULQ6TG4xhEbekAKIw=
X-Received: by 2002:a17:90b:1c12:b0:3b5:b11d:c9fe with SMTP id 98e67ed59e1d1-3b5e06f9b01mr3488261a91.65.1796441225622;
        Fri, 04 Dec 2026 19:27:05 -0800 (PST)
Received: from G6L4RL2QG9 ([2409:8a00:1832:6900:bdaf:c63b:725e:ac60])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d06sm12774893a91.3.2026.12.04.19.27.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 19:27:05 -0800 (PST)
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
Subject: [PATCH v2 3/7] mm/sparse-vmemmap: introduce vmemmap_optimizable_pte_populate
Date: Sat,  5 Dec 2026 11:26:23 +0800
Message-ID: <20261205032627.4745-4-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261205032627.4745-1-songmuchun@bytedance.com>
References: <20261205032627.4745-1-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: j1udabmm9q3zcuuj1j6hybifcsw9jkbu
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: E80811A0009
X-Rspamd-Server: rspam07
X-HE-Tag: 1796441226-158831
X-HE-Meta: U2FsdGVkX19PBo5tXSgyIrFlnGpQPD6nBraRovcyd6DQQcjd59pJUpls/NTUQyrBfKw8nxASsMQNi+ZJgFyqj+OmPHcYrWtFWA6Ze87IpZop+UwONjiv4VVpXHjmUIFvUYpViCsUFBp/LsXDvSJ+v+/jWMEL9n15nK50c2naW7oEytIXZo9I+ZM+wAKMuIN9VopPn2dm3h8/bkfn9JVt6N4DjwOKGU2zio+ZC1v616oYuIl5eZPj36vMtdz94D4gFEGj5qifvekPFydT3lXNLcTDmNw133/aRnWAXIld2S1K90YCuNh8aVyA9oluZUSDfue4B31gWZk4+xNesMxUwu0QuXLtv9OZSY/gI4DsJzjJ6qy1Hy1RRvBdXQrco+M9wg367YVBKZVwdEzG33aq8q1GFdL0inhaA5x282edpUdx/NnBSvFdCnCmki2aEtiTUSFHaa9bGvbg7woUGMNDCpXuv4buUg+5DA8/TjQcnZy1Up6HBA2AMpvl74SKcYJh1Wd5zbADTmyui6OEIYefhB0Mzu7allJ0XNps0RFFFC9YvioqsNWRM6vckVmUx9/uve/X/sTCcKPA0lDAGeEzt0OL07unUYXm8Maf/dcj4G9Y9/j837OS89U3GQDLwRilXV/23aQIMMgas8z7ha4Ro0GdJOCsSqzI93WUbexEweoiivrsLa9D+70ph9SlsaW3Mn4zCWGt2Nb8ljypT+SGjIzZOM9A2FBNSHC+RmBbL/fXwcHVhPx9SRnkZiR19WTno6ELlC6UlTp1d+H+BydVfMKCVnUnmMpwhfgxQO5QxSnLULjKZuWVPQQ3jrgbHZ2ZcX4n42MpRgXfdS4KXE6JXNpwAKIJv7//tF7YRBdbBmYE/MkSGs9rj6QRMCQnAENBz3JfOGubuq8XXqbfDRG1QI6DcHtv8AUztJSHMRpKJKgeBxBnAg/rIH3Q9xSxtLMv5TFOK0Xi7/6O9fSudUf
 x1UDpsSw
 nsIB3lZKD5Sc7JAl1TxvQSQCe6EP2wCk2EQurkwqPRAUoPvY35azeILelEFxHvMG5MN9CbQKp1ESBgz/lnByg3MDb6TfD16Tkweu2MRpCCi+UnUx4/x5Rj54GrZzCYUFYlldmiXYs7wlH4uwO+WPEQshg+I/YemsrU1/m/WYPnXNbDBrXYySgLCkHMYsEk1eWkKYNkW5SYYGpIIdhve+RlLeDalxf/27JhUUe5Y7Jnzt3xLc2udts8VjL8KkJ1/Fr4nxzvrny1jK8R3TaJg4pSDM5ulKJtFyl0mTXFR0azlu9PYaR76amjCSnAOpNBhrU45sq/ms+65grVZStFt+ayE9WwLPiD1FrMGayoAvMrOir1qAPfQL2HwF2tPnsOjUI+EuSqNFX3lGfkpH0mWMVthZvdX0gmoSo67Uc9+1LB6t4w07HH6GhuTaQ5gEqzTKycVwWMHJDEIyAkSf51NACHybrgmskOdONzLStaymfZqUPLShLdXKXasenAkEQK1O6Gqmf3KlhQ6n0HxeGXDFq/4PSBSLSpZp5IAMmBUBykxqH3H/eVFqPz06Qvwk5Ap04Z+tZqWLP6Gt2dwyiQ0jfiXMkPigTnAKVSRqd0nn0cEyoifHd4ZRNd5pAnjA5B/c7QJbfLgCpK1GLWr+fN7cCw/h7bgiNXUsfr6eM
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
Reviewed-by: Chris Down <chris@chrisdown.name>
Reviewed-by: Lance Yang <lance.yang@linux.dev>
Tested-by: Chris Down <chris@chrisdown.name>
---
v2:
- Warn once when an existing PTE maps a page other than the expected
  shared tail page (suggested by Chris Down)
- Collect Reviewed-by from Chris Down and Lance Yang
- Collect Tested-by from Chris Down
---
 mm/sparse-vmemmap.c | 48 +++++++++++++++++++++++++--------------------
 1 file changed, 27 insertions(+), 21 deletions(-)

diff --git a/mm/sparse-vmemmap.c b/mm/sparse-vmemmap.c
index a82e88a22757..9bcde4f69523 100644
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
+		return WARN_ON_ONCE(pte_page(entry) != page) ? -EOPNOTSUPP : 0;
 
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


