Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D2832606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 12:18:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qug1NZ8y
Received: by kanga.kvack.org (Postfix)
	id D82A76B05BB; Thu, 17 Dec 2026 07:18:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D5A556B05BC; Thu, 17 Dec 2026 07:18:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C6FF56B05BD; Thu, 17 Dec 2026 07:18:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 96E7A6B05BB
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:18:07 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 39E29A7249
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:18:07 +0000 (UTC)
X-FDA: 85553377014.22.E393DFD
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	by imf19.hostedemail.com (Postfix) with ESMTP id 3CF241A0014
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:18:05 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Qug1NZ8y;
	spf=pass (imf19.hostedemail.com: domain of zoucaox@gmail.com designates 209.85.215.181 as permitted sender) smtp.mailfrom=zoucaox@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797509885;
	b=LfJHW7WhVPkkNAHzDsXGSlRggJSDeJo2FF3GYGJu6V5esXITokQ7X7CTaClrmQbkYd52jr
	qFg0WlMFTtMvn+l2sZf7Vatbo+Uuq9M68TPVQ9iTFyOVrtYIaRFAvngX5rILQHg+cUbNcl
	yW74G3xjQc0KGdmEadxfxQpTWk9pSdA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797509885;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=j71YPCG0gFuk+kPurTfnUKer/f5wlo2O0KPp+xovltg=;
	b=gSzrTEw3mQYFr6t4gjKD4eToNtF8TdhnkJxFZoDltHjjti64SCoioA0w6X/qowz1ev4B5p
	roVrrCUf1U5WMIKF7J0lxP5dkjIfXX+VW6+HiaIxq/vbj+txp8HPsFXxemtdL0/IgRY7Yp
	ScqD6SngPN5e1L1Q8HmLlUsovfGTwWU=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Qug1NZ8y;
	spf=pass (imf19.hostedemail.com: domain of zoucaox@gmail.com designates 209.85.215.181 as permitted sender) smtp.mailfrom=zoucaox@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce1a838a5b6so406081a12.1
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:18:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797509884; x=1798114684; darn=kvack.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j71YPCG0gFuk+kPurTfnUKer/f5wlo2O0KPp+xovltg=;
        b=Qug1NZ8ycqsbbmOsj686/S5hUA2m8nRjrB9FnQziRUPkgE0uCEWVZzqX11ivHByFIS
         vj3U0O85GQHNAXU4G+qp7b2W49OoS0xgSGtQSTjLP4OgMrNqkSLuFyK9GBGX5Wpx9xoL
         fFOz3VUpCaDFcNQQTQhn3DRSrVaDyGIUSZMtonyw9ece17OdH47zbbj9vP7hE9k14JW8
         NkXgADKV/7oz6kYpMbeZJl+3bBu4Jd9uq3i4OkWaVMCqcZyr8JFE46aJNLg+KmJGqpap
         9ay6hPctsQzkRuOLZCqbagLgLZesOWiwIn56lAz5XWinXzpMBFOTSs6Jdu8cYzBEVE++
         I3Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797509884; x=1798114684;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j71YPCG0gFuk+kPurTfnUKer/f5wlo2O0KPp+xovltg=;
        b=mDY8w4LSJrNODQH3rPaEVF13c1doDt3OI6fy65suItVTOKeHIV7Qdi6z8/As2L9e/y
         edqMiSk/OyvvPsvBu/UMkw4B+a+C6OS4B9JwcAz10ThDC79QehYQ0qrSPxdJw+K0hxl+
         +6LVZfG0Yj033WSFc6KkRrmtDjNhNREoacYOt/8/4DPAIlj5gPvRFVZMc9+6VuL1//2a
         Z3kveKeq2Xp0gcYsVMCPj4VIAHQ8dy1EJ6DSe7Lam/WVK6mGw65sSsOh+AYCLeVK2LJz
         cZ/R/9DR2pQ8VdZl5AJaLP/eXqhf6Umr2GWE4T3M7qX7MGGDlVEXSetK4Ug+zM25U+E7
         BtCw==
X-Forwarded-Encrypted: i=1; AL+hErFUTSuh4pdenWgeQmKvVWc5H0y0+QsI5eJ5/nmM86DgVvPWz7Md12mZrL8i5bTJFhQiTTN52jAR1Q==@kvack.org
X-Gm-Message-State: AB4q+uGS46vQpsnbzr3yoaOFy7Kt3o9NOvQILY9nb1Etup147gc/DdJ9
	6Y42c8RuCR974RhDBRv6c1+MOlxErzAjg5w/onn1/QPex33VONhsl/3p
X-Gm-Gg: AZFdTZePR1gXsRW70qSK1crF2wUdGY2SDZVeWBCOo9KqhGaFCK42vUKYn7ULghSZifr
	6Tp00MNjZAY0X+PjfkjTHQRWIJT+SoF1zvcuLs5ZP6Vpf6UzDi7BzeKsueJmc8jNHnTsXlBPwAB
	t7jPFVAnMNrqrGjP+6eQS6VZdA7rKb7WKzLwto3cgj/6rWVhB5Uc7MiBc2jc1eef6OXG4ETCcVR
	puK2q5M0F6SLQCShlewG/c9rpYcpvzUiIBblbaOPyy3/55wWcDmEqtb/SJs1ktChDBRFu55lw6v
	GTtpSBCE0UlRN3qbZwDlQSG8RRnLF8L28YvBLI6OMtj1xJYbhDN/U3h9xdMMHlJXOiAEsSmQ08A
	TP0OHUnfF/5MonXfovzDi1LtISuaos7Du3Jhg7rfxmZD0RKhDBnqjkM9h7TNjYVOD3Yl3F/ggQv
	i8mtfV9AF1WzC1YYLMTPxTiqUdfq+FUSGJdoXICD1uR4s34GdCfahpbIkOUJ6QdjVUXqswPKCht
	OaZQD0VF1sNqxMsiIS1rIdxhIvqWYZOPsgWidO3/bRKbmjxIZpcLGaTIWoLMKDjnILcYxaR3Mmm
	XDPrDvap+04A89+R/oyR61Ht3wNa42JVCOaoiX1u4w==
X-Received: by 2002:a05:6a20:b798:b0:3ee:afb6:c3c2 with SMTP id adf61e73a8af0-429eac967a5mr951101637.71.1797509884030;
        Thu, 17 Dec 2026 04:18:04 -0800 (PST)
Received: from [30.26.58.38] ([119.147.10.200])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3da80d88esm6111913a12.1.2026.12.17.04.17.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:18:03 -0800 (PST)
From: Olice Zou <zoucaox@gmail.com>
X-Google-Original-From: Olice Zou <olicezou@tencent.com>
Date: Thu, 17 Dec 2026 20:17:04 +0800
Subject: [PATCH RFC 3/5] mm: thp: partial: support transfer to huge pmd
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-partial-huge-v1-3-9a3fbb223444@tencent.com>
References: <20261217-partial-huge-v1-0-9a3fbb223444@tencent.com>
In-Reply-To: <20261217-partial-huge-v1-0-9a3fbb223444@tencent.com>
To: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, 
 x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, 
 David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Michal Hocko <mhocko@suse.com>, Andrew Morton <akpm@linux-foundation.org>, 
 Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, 
 Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, 
 Baoquan He <baoquan.he@linux.dev>, Youngjun Park <youngjun.park@lge.com>, 
 Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
 Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>
Cc: linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 linux-trace-kernel@vger.kernel.org, Olice Zou <olicezou@tencent.com>
X-Mailer: b4 0.15.2
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 3CF241A0014
X-Stat-Signature: xbij6k4oue56ixfj3hzcdfed6xcaupb9
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797509885-530490
X-HE-Meta: U2FsdGVkX19O0XSDoL4ySd/2GFSeL35UclETvVB+Nz0DOI0pYmBiPwDrgGwUTVzHPA/ZxRD/JfghXt2iuoaIbrVFdLft//CpmGi/rKCw7NFNRiFGzFAKqHaU6+AvOdkBoqxTQ4Tcbsvp1EBKUucIGvSoL6+Lrwe5o8YMgZ4D1FbgkAI5BAf0f+xYHSmdt/ESXUzsF23DONa2Lv52WuI1GhdN2MPaHAEEhibzwYegadz7vZCfwMLnHLXGkPiojqv7RJDojCbrxwNo9EWo2BSiPtVtvsirrZVQEF598oKCOQHZINNDISRH93WP2vr/waGNbOZsLeowv52RHtOer71NAHDpscni4JhvQg2/Dg5FAfgVZBynhPL8y5CAK4eTXrK1LN2FDimtIjrqaWqQYtvp/ChbBjwv24WCaxWJMJjCmM1z63insg9z8iWYvkIIUJ2IJzK7PuIBTOK7pPttkoOjOliZY171FvWFO4LId9cMxgfWRUNKXH19d+Fl3IiuDKmJLNYXwbYangjBGjVdJIlNCUO/JfhuoWrHk1fWKPOwNhe9VYN4btYaAnEbrRIAWRBJqeB5cmW+1fYWIokeXiSRf/DM8X3Pf1JKkdYzzNVNAVbyXXg/ST1yflwzCP9MqwQcBzptnQgEtw5ut/EFyjkJWHn0x29pPNPYoaqSLC81dpxEc/37brnv2GlqzU62iGeLTkkC+Om7G4uSZy7i/qnpXJPMhGUYvDT7q1txbhq44gM6lQvvMr+N0bMna7aU5TDOd3Wluu1oabQUruCo6D0GBL2sTM2VOdWYJYEE/PazW4ubotipx5/e+NgoGqCbqTHhGefs9zuqzKOg2PKYrB7eHPhTMbUTQVfIAGmXz58P8D4oElsOSAZtIsDzmO4wD6H5vVf/ISo0CcqrVUo5demuYaTTF568pKO3UY0fOANShNzBjYoO4MmEAu8V3v3s0vml8sfhiZ7neR9Lk8BFsCU
 Qv8wb+po
 YBhogtfWkFkthlldQHCl/cy3Zc0AkXxrmBPaZJA+sYbkSvCKvy/MHcmK+B5SRa/MM4PTFDgGNd6SUw1+C149eApwO+QnJBZAR7h0qIJbIrVIRLHRGwSUO/oo4ikshKSrx8hQy9m1j0yjPOuCy89evo063p22RSw0tYi58Ck/j3uukqeCtHCE8fy5DLF3+WsfylgJeIjiAJ9rJucraZToizkf7aS5DVPQ4dEfIHsZ9XsWlWjC74XXZm49ObKIIOPziuBRYTwIKzQ41/FlNI6NFwzfr4mxVvVakTK8rjdJ8NiReuT48dC13h5aRNFrKgI+OZxFjrk9G5+JLXQr11RTKWSJq+RJ2xBUWiKA4pAcF/gkj+9zx1fo16oxsUEg3/lbSDIEHpwMYXEF4X9+XGovk674D1863Odnzayaf8dYiDGaAnR2z0m/iNy8B04Jr+qCR6SaQaKvog1DFzhqzBl/2m/rYxHg+DaTjDrKv0RWdFDQjsRpqZzN3er2ZtdxPG3GW+WfO9MwgeXtkPNC0py3Ozy+WxU1IEYhKmtBdL4R1eMVtQ+gHYfNS7BWQ0RD8ZBWJpxl7zw4oj5BEHJmVd6dgm/7KtgEq1FFqoMH5ljYfObJQkPbeSCnIc+7QqiLvKjz3BVDY
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the partial map and unmap refcount. When the partial mappings reach
the huge pmd condition, transfer them into a huge pmd using a lazy TLB
flush.

Signed-off-by: Olice Zou <olicezou@tencent.com>
---
 include/linux/huge_mm.h |   3 ++
 mm/huge_memory.c        | 130 +++++++++++++++++++++++++++++++++++++++++++++---
 mm/memory.c             |   8 ++-
 mm/rmap.c               |  11 +++-
 4 files changed, 144 insertions(+), 8 deletions(-)

diff --git a/include/linux/huge_mm.h b/include/linux/huge_mm.h
index eac7e1f7ee25..917d4a2279e1 100644
--- a/include/linux/huge_mm.h
+++ b/include/linux/huge_mm.h
@@ -357,6 +357,9 @@ extern void split_partial_thp_pmd(struct mm_struct *mm, struct vm_area_struct *v
 			   pmd_t *pmd, unsigned long addr);
 extern int clear_partial_huge_pmd_lock(struct mm_struct *mm, struct vm_area_struct *vma,
 		 pmd_t *pmd, unsigned long addr, bool locked);
+extern void partial_thp_dec_faulted(struct folio *folio);
+extern long partial_thp_faulted_count(struct folio *folio);
+extern void partial_thp_faulted_sub(long val, struct folio *folio);
 static inline bool thp_partial_vma_allowable(struct vm_area_struct *vma,
 				       vm_flags_t vm_flags,
 				       unsigned long tva_flags,
diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index dcc5c5df69cf..cd8faf9dd5ee 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -5431,14 +5431,17 @@ static inline long partial_thp_inc_faulted(struct folio *folio)
 	return atomic_long_inc_return(partial_thp_faulted_ptr(folio));
 }
 
-void partial_thp_dec_faulted(struct folio *folio)
+long partial_thp_faulted_count(struct folio *folio)
 {
-	atomic_long_dec(partial_thp_faulted_ptr(folio));
+	return atomic_long_read(partial_thp_faulted_ptr(folio));
 }
 
-long partial_thp_faulted_count(struct folio *folio)
+void partial_thp_dec_faulted(struct folio *folio)
 {
-	return atomic_long_read(partial_thp_faulted_ptr(folio));
+	if (partial_thp_faulted_count(folio) == 0)
+		WARN_ON_ONCE(1);
+
+	atomic_long_dec(partial_thp_faulted_ptr(folio));
 }
 
 void partial_thp_faulted_sub(long val, struct folio *folio)
@@ -5680,6 +5683,112 @@ int clear_partial_huge_pmd_lock(struct mm_struct *mm, struct vm_area_struct *vma
 	return addr;
 }
 
+vm_fault_t partial_meta_transfer_huge(struct vm_fault *vmf, struct folio *folio, pte_t *pte_base, spinlock_t *ptl)
+{
+	spinlock_t *pmd_ptl;
+	pmd_t pmd_entry;
+	pgtable_t pgtable;
+	int j;
+	int bad = 0;
+	unsigned long pmd_start = vmf->address & HPAGE_PMD_MASK;
+	int index = (vmf->address - pmd_start) >> PAGE_SHIFT;
+	pte_t *pte_check = pte_base - index; /* point to pte0 */
+	struct vm_area_struct *vma = vmf->vma;
+	struct mm_struct *mm = vma->vm_mm;
+
+	pmd_ptl = pmd_lockptr(mm, vmf->pmd);
+	if (!spin_trylock(pmd_ptl)) {
+		pte_unmap_unlock(pte_base, ptl);
+		return 0;
+	}
+
+	/* Re-verify PMD is not huge (another thread may have collapsed) */
+	if (pmd_trans_huge(*vmf->pmd)) {
+		spin_unlock(pmd_ptl);
+		pte_unmap_unlock(pte_base, ptl);
+		return 0;
+	}
+
+	/* Lock folio for rmap transition */
+	if (!folio_trylock(folio)) {
+		spin_unlock(pmd_ptl);
+		pte_unmap_unlock(pte_base, ptl);
+		return 0;
+	}
+
+	/* Verify all 512 PTEs are present and belong to the same folio */
+
+	for (j = 0; j < HPAGE_PMD_NR; j++) {
+		pte_t pteval = ptep_get(pte_check + j);
+
+		if (!pte_present(pteval) ||
+			page_folio(pfn_to_page(pte_pfn(pteval))) != folio) {
+			pr_debug("collapse_partial_thp: verify failed j=%d pte=%lx present=%d folio_match=%d faulted=%ld pmd=%lx partial=%d\n",
+				j, pte_val(pteval), pte_present(pteval),
+				pte_present(pteval) ? (page_folio(pfn_to_page(pte_pfn(pteval))) == folio) : 0,
+				partial_thp_faulted_count(folio), pmd_val(*vmf->pmd), pmd_partial_thp(*vmf->pmd) ? 1 : 0);
+			bad++;
+		}
+	}
+
+	if (bad) {
+		pr_debug("collapse_partial_thp: %d/%d bad PTEs, aborting\n",
+			bad, HPAGE_PMD_NR);
+		folio_unlock(folio);
+		spin_unlock(pmd_ptl);
+		pte_unmap_unlock(pte_base, ptl);
+		return 0;
+	}
+
+	pgtable = pmd_pgtable(*vmf->pmd);
+
+	/* Remove PTE-level rmap for all 512 pages */
+	folio_remove_rmap_ptes(folio, &folio->page, HPAGE_PMD_NR, vma);
+
+	/*
+	 * partial_meta_fault sets PageAnonExclusive on each PTE-mapped
+	 * subpage.  folio_remove_rmap_ptes() does not clear it; stale flags
+	 * on tail pages survive promote and cause do_wp_page() to REUSE
+	 * instead of COW after fork + split.
+	 */
+	for (j = 0; j < HPAGE_PMD_NR; j++)
+		ClearPageAnonExclusive(folio_page(folio, j));
+
+	folio_clear_partial_thp(folio);
+	/* Adjust refcount: 512 PTE refs → 1 PMD ref */
+	folio_ref_sub(folio, HPAGE_PMD_NR - 1);
+
+	/* Deposit pgtable and install huge PMD */
+	pgtable_trans_huge_deposit(mm, vmf->pmd, pgtable);
+	pmd_entry = folio_mk_pmd(folio, vma->vm_page_prot);
+	pmd_entry = maybe_pmd_mkwrite(pmd_mkdirty(pmd_entry), vma);
+	folio_add_anon_rmap_pmd(folio, &folio->page, vma, pmd_start,
+				RMAP_EXCLUSIVE);
+	set_pmd_at(mm, pmd_start, vmf->pmd, pmd_entry);
+	update_mmu_cache_pmd(vma, pmd_start, vmf->pmd);
+
+	/*
+	 * The deposited PTE page is not walked once the huge PMD is live.
+	 * Clear stale entries so a later split withdraw sees empty slots
+	 * (__split_huge_pmd_locked expects pte_none).
+	 */
+	for (j = 0; j < HPAGE_PMD_NR; j++)
+		pte_clear(mm, pmd_start + ((unsigned long)j << PAGE_SHIFT),
+			  pte_check + j);
+
+	/* Release: pte_lock first, then pmd_lock */
+	spin_unlock(ptl);
+	pte_unmap(pte_base);
+	spin_unlock(pmd_ptl);
+
+	folio_unlock(folio);
+
+	/* lazy flush tlb*/
+	inc_mm_tlb_gen(mm);
+
+	return 0;
+}
+
 vm_fault_t partial_meta_fault(struct vm_fault *vmf, bool is_swap)
 {
 	struct vm_area_struct *vma = vmf->vma;
@@ -5692,7 +5801,7 @@ vm_fault_t partial_meta_fault(struct vm_fault *vmf, bool is_swap)
 	pte_t pte0;
 	spinlock_t *ptl;
 	swp_entry_t swp_entry;
-	int index;
+	int index, faulted;
 
 	pmd_start = vmf->address & HPAGE_PMD_MASK;
 	index = (vmf->address - pmd_start) >> PAGE_SHIFT;
@@ -5798,8 +5907,17 @@ vm_fault_t partial_meta_fault(struct vm_fault *vmf, bool is_swap)
 					RMAP_EXCLUSIVE);
 	set_pte_at(vma->vm_mm, vmf->address, index_pte, entry);
 	add_mm_counter(mm, MM_ANONPAGES, 1);
+	faulted = partial_thp_inc_faulted(folio);
 	update_mmu_cache_range(vmf, vma, vmf->address, index_pte, 1);
 
+	/*
+	 * All 512 pages faulted in? Try to collapse to huge PMD right now
+	 * while still holding pte_lock. This avoids the race window that
+	 * exists if we release pte_lock first.
+	 */
+	if (faulted == HPAGE_PMD_NR)
+		return partial_meta_transfer_huge(vmf, folio, index_pte, ptl);
+
 	pte_unmap_unlock(pte_base, ptl);
 
 	return 0;
@@ -5913,7 +6031,7 @@ vm_fault_t create_partial_huge_pmd(struct vm_fault *vmf)
 	 * The partial flag on PMD lets do_anonymous_page's mTHP path
 	 * detect this is a partial THP and bail out (goto release).
 	 */
-	new_pte->__folio_index = (void *)folio;
+	new_pte->__folio_index = (long unsigned int)folio;
 	mm_inc_nr_ptes(mm);
 	smp_wmb(); /* make pte0 write visible before PMD */
 	pmd_populate_partialthp(mm, vmf->pmd, new_pte);
diff --git a/mm/memory.c b/mm/memory.c
index 2237462f2c9b..094dd709bc0f 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -1793,6 +1793,12 @@ static __always_inline void zap_present_folio_ptes(struct mmu_gather *tlb,
 		/* We don't need up-to-date accessed/dirty bits. */
 		clear_full_ptes(mm, addr, pte, nr, tlb->fullmm);
 		rss[MM_ANONPAGES] -= nr;
+#ifdef CONFIG_PARTIAL_THP
+		if (folio_test_partial_thp(folio)) {
+			partial_thp_faulted_sub(nr, folio);
+			WARN_ON(partial_thp_faulted_count(folio) < 0);
+		}
+#endif
 	}
 	/* Checking a single PTE in a batch is sufficient. */
 	arch_check_zapped_pte(vma, ptent);
@@ -2170,7 +2176,7 @@ static inline unsigned long zap_pmd_range(struct mmu_gather *tlb,
 #ifdef CONFIG_PARTIAL_THP
 		} else if (pmd_partial_thp(*pmd)) {
 			// clear partial thp and go to zap pte
-			zap_partial_thp_pmd(tlb->mm, vma, pmd, addr);
+			clear_partial_huge_pmd_lock(vma->vm_mm, vma, pmd, addr, true);
 #endif
 		} else if (pmd_none(*pmd)) {
 			if (details && details->single_folio)
diff --git a/mm/rmap.c b/mm/rmap.c
index 79ba99efb2c8..bd449404a56a 100644
--- a/mm/rmap.c
+++ b/mm/rmap.c
@@ -2377,6 +2377,10 @@ static bool try_to_unmap_one(struct folio *folio, struct vm_area_struct *vma,
 			}
 
 			goto finish_unmap;
+#ifdef CONFIG_PARTIAL_THP
+		} else if (folio_test_partial_thp(folio)) {
+			partial_thp_dec_faulted(folio);
+#endif
 		} else {
 			/*
 			 * This is a locked file-backed folio,
@@ -2766,8 +2770,13 @@ static bool try_to_migrate_one(struct folio *folio, struct vm_area_struct *vma,
 
 		if (unlikely(folio_test_hugetlb(folio)))
 			hugetlb_remove_rmap(folio);
-		else
+		else {
 			folio_remove_rmap_pte(folio, subpage, vma);
+#ifdef CONFIG_PARTIAL_THP
+			if (folio_test_partial_thp(folio) && pte_present(pteval))
+				partial_thp_dec_faulted(folio);
+#endif
+		}
 		if (vma_test_any_mask(vma, VMA_LOCKED_MASK))
 			mlock_drain_local();
 		folio_put(folio);

-- 
2.34.1


