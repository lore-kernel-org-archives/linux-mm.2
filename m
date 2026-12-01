Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DE6EC606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 11:53:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W05EugEb
Received: by kanga.kvack.org (Postfix)
	id D1A6B6B05B2; Tue,  1 Dec 2026 06:53:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CF1436B05B3; Tue,  1 Dec 2026 06:53:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BBA3B6B05B4; Tue,  1 Dec 2026 06:53:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 954056B05B2
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 06:53:43 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 212EC160E3A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:53:43 +0000 (UTC)
X-FDA: 85495254726.18.F5A2F75
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	by imf13.hostedemail.com (Postfix) with ESMTP id 4C5B020004
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:53:41 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=W05EugEb;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf13.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.46 as permitted sender) smtp.mailfrom=azpijr@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796126021;
	b=gTVJX+X/S1d9giTUhWYlJkhYLsRjVDCS6DM1+3++IVH7vFMK19cSHlje97k+9KHZ86JUih
	ybCBGVjl0lN5VeAuFYm2IPT89IIcPOQhbx8YHeA5iIxa90COVWW9g2nWhs0BOD5Y6RVjXD
	HD0Pu4Cfzw8PsUHBhAOiuwl5FmkyhdI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796126021;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=V+nR2Sy9PlyLD1fA+ctxIPFhszTfDGIJOOh3SCCLzmo=;
	b=hwPOFAd5bE4zAHPjxwN7kDA32HEhn2TZyI3uchgTGqZ1cuMTTd6d9t7ljaYac7tpaf0Li0
	dA2kg6qSoeQGbyojsyn5qHHELBj+Cu22bdt4FbGp2g6tCtg+QZnVpAVZnX6Ls6eAl4XE7l
	fb2RHKv9DlKpbwCvV5DILAX/1mYnAmU=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=W05EugEb;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf13.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.46 as permitted sender) smtp.mailfrom=azpijr@gmail.com
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso1637460f8f.0
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 03:53:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796126020; x=1796730820; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V+nR2Sy9PlyLD1fA+ctxIPFhszTfDGIJOOh3SCCLzmo=;
        b=W05EugEb6sql5xiGGxJrQ2k0IAJ2XK8cpc/NG4i3gzs79dXXUDR20s1WgTsO1UYaC4
         A08WnwINgqCZNqR3WduAvCmdN3dXS7cH1/WjWnY5YJyUtbe34siFcAKS045eIrff+5fv
         5XXngNEjlrpRY7zxfezpcRNF3/qHUllg0UTtiwU1Og7kNSZVe26xSDliAhwPnIpERlby
         I80CHEA3CkYk/71DkuZ+esAaYSuViJQzSio8IwcMuTdl4Uo9xPggV8Q3nAQMvq1CoMH9
         LjsnZWpC+Hou+yMxYB0ldQC8j0PMJSrwxLkUeebvB63gOa+JqxdgWf2A+/TKSKyPmhsh
         Pe8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796126020; x=1796730820;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V+nR2Sy9PlyLD1fA+ctxIPFhszTfDGIJOOh3SCCLzmo=;
        b=E/LuosdfBFEJD8CaANUdREJKItI+JBoDjsVn72Z9X9j+EGOLsp5269oGAK75fk5idz
         kFpEQvvuPl9sM9DcRz1fX1rRcKg6FdpcGg8qAM/WLB7QA0b2MHRfNrqEhmEyYdupRS+V
         ePacsBs4whPIINfF9R8lmcOoCYZY+Kg8zNti9n8T+fv/KHDPJ2oeiNie/86RMKFikMUR
         OazyH8RiDihQvPSnBQz1CrN8Q6rwJzJgEkn62ha68ETDluxu2F1Q9IwHLQfumkhB1Tl/
         fYljvgd2TouE4s0/EDXEjRJksiQ/R0L9zQE5RDnOo/laTUljSpp2HOxosRu4gRchMG5g
         mOng==
X-Forwarded-Encrypted: i=1; AL+hErFM1aXpjttqxkod2PZz+wEgQQA+Qq3j42dqEq+bH8WC+scnH2VGzGFXbSWls/DMiQV2+RkGW73adA==@kvack.org
X-Gm-Message-State: APuU4Z9LMp7pg3mcGlaMdToKgiXtbAyUdFDtFU2jIAUaFl5/HhpGE6k0
	o8tRv3mW9DYjNC0C++nmDnj1cxAouQ2O0JJuY7Nc4cXvdsl62Gq5UujI
X-Gm-Gg: AZFdTZf+pBqXLDCCyCfFb4vcfkESNTCqowJ7F5h53UM675Qq2S01FIOOT6Xxwx9Hu+z
	IDCvA5CUUVqKjz/AHJKFFHTfcBNm6iThEZAeSp+Vn27KE8oYOHJZvFh8pi0Nl0wyMNTisrlagJl
	2tsqL8cSbzaJqm7M+a5OFgLw5zlJlLvhFCI4Pa7vSktpikSZy1jjcedaEVnh4HAzulYH43OYY7r
	FdHN+w5sfEQkqw800/XFFdk7X+sLKWjyBisMSQog5a6WzBEGNMYtu56P9sERCAh09HEVM2ayK1M
	kYAkdFnsJt65A3+GvMbBkdOX0m0WuyntqrwEnxLgBOKh3mnOIgh34TGNH5tYpWXbxouw+SjChve
	fpypMFnHvo6vH8qNIe5vBfZw+569RrElgZz1xm9Bttakp+nWc0LcvWTK8GT6qmjeGpsoxfK+Alg
	5Z5AG2OTx2ZhNASnxMfmwcapI2pjmsvZkS+ty1OY447ymQe8eZVDcoxYe4GrFq/uxb2V+F71CA0
	rs84BOSCKTjhnXr3j8OSldvAMMLap76yhIbFG7sVC5TQZtuSXBJVxM4Qg8ytk+XtEi0PRHUAr0k
	EWybJNa1uvBOiR54VPpgUL7iDAMlGpU/jPgCiTmAIOgBVus=
X-Received: by 2002:a05:6000:310b:b0:4b7:6dcb:e92f with SMTP id ffacd0b85a97d-4b76dcbea9emr50731543f8f.21.1796126019813;
        Tue, 01 Dec 2026 03:53:39 -0800 (PST)
Received: from nobara ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb41f4sm68042085f8f.7.2026.12.01.03.53.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:53:39 -0800 (PST)
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
To: David Hildenbrand <david@kernel.org>,
	Zi Yan <ziy@nvidia.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Zach O'Keefe" <zokeefe@google.com>,
	Hugh Dickins <hughd@google.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: "Liam R. Howlett" <liam@infradead.org>,
	Nico Pache <nico.pache@linux.dev>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Dev Jain <dev.jain@arm.com>,
	Barry Song <baohua@kernel.org>,
	Lance Yang <lance.yang@linux.dev>,
	Usama Arif <usama.arif@linux.dev>,
	Kiryl Shutsemau <kas@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org,
	Matthew Wilcox <willy@infradead.org>,
	Jan Kara <jack@suse.cz>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Rik van Riel <riel@surriel.com>,
	Song Liu <songliubraving@fb.com>,
	linux-fsdevel@vger.kernel.org,
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 1/3] mm/memory: allocate the deposit page table with NOFS in do_set_pmd()
Date: Tue,  1 Dec 2026 12:53:19 +0100
Message-ID: <20261201115332.88194-2-azpijr@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201115332.88194-1-azpijr@gmail.com>
References: <20261201115332.88194-1-azpijr@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: ur77hmfx7mmgpch6r3sqw6p17i9pygme
X-Rspamd-Queue-Id: 4C5B020004
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796126021-102324
X-HE-Meta: U2FsdGVkX1/aNIH15UNc9xClftGJtp6gQw6Ij8sqGoEUlNjXxs22/zLgDYkAeDuwrkvwyMneJgqCY0M7mf8JxYTH6YtTJMOBjD2sINsvvaAvTx8mEQwLBkWG4Bu493YR0hSvduFBmuLT+YHMLBV94W8JDgzjZUHqFKseiBZ1TTYzwmRpdADaON41YmkfWws6Es977Vc0K8JGIe88f4yXYGrzSXtFVVyqJ+O6MdM/TO223tO7xTwSOIfSOE+nM3TY2d1Zv1fA3axjjOlM20Z164UfKxYJOQPXa3vyGG0CJZRF8402IcgvjRqkkr43gU49osaZn7aCta4IEN3FHCIwEiwPlGo2kcIJF4DOIH9nHiISkykXiCs9pMFhqcHhQH+UQOyGv1chj9KH+/9wBDPuu2HAKsAWPppiXU/0fe+rvH47jDvzlcYnQxAtZrew9G+Pkh++y64i6+ooNDFPGjj9gGq09pbRN5+KqFtmS5kPjuA2iQMjycvTZyfs/Bgiuq8Jisv4o9az5up6vcPcHDMFoMQ3afzPT/ie02ssQ4a+9+6jo7EwsvTrrVfBcTLyEff3cEKQVgV4/5V2FehmHJCKsZULn008DoOdTH2IQ+osvH9YgpaymdsL1n7fxnGbmUVitchir444jQWf7M0gWSmrcWZt2EyeTd1KzL7jtkJ8VlkNPzejfuQegSfMy9bDEVzV/xxpfJ5fXpoOiHwujJZoa8ve0HWlL3QIkD4+ADrNxnQQSluUgL/XmET3InBvOyHqtJRsGBFYueDPa8VPtgMxys06PfGyEiYjUOYYeCtzBwm4VarXMbA7tinK23fFUKFFlI91+Pb0wO/0rWhao5FJ1+T1grGROy1xcIZoqtmdFeeeZi7RJGDytlMP47CatgWkHEU4CvD4sGheRtkQlnApB5ie4BGYGngPVlp1oEAUa1ho1YgMKb9UpN8caqZ62eD+xiLO3H7eEkdao2KZxdA
 Y73A1L7s
 O0Gklr9BwUXgBUrlNi37hMtcUUIn8PgQ90pllaOp4ZVkUK6/X05K63QoiL1mOgVXcD6PJ9Vy/HAJvsUwPWQjIy55wCmDxBvaaD7zyri+58GyhlA2I19ia2oy6eLPd/D5CjHMwz6X8InDdJWHnydTm2ih2B5+26+Jdsk2qh3xGdx4pHO16kQTQRZrmLO0/tl4PtqxqAdEgUfS22IdLjKXngFpf2tB/+sCgYlSFUiprRwWYOyNsXIsXc+uzmBSzTZg2tzY5n7yzDdTEfGjyBoIqbOyEteHrtM5UlP66OzcZavVP3GxAGGKNivU1wyVqZAQWvDsfRFYh5XN3AVvrYx9NRdnxhqeiQtBkO1pHaIQpAtVUFAdDuCsPLgZ/+hdeptowMiSofyIxMSVw0PIvdgwu0Tr3976wYg5vBcpb3uS1WnrbusKKc7uD5b+WdCVuAo4cPDUXDYE5RygCvdI1Iq4XK/DMn6JuuXwlJcycd5CumIcNdM184ogKWtkm3NBtBQu3xLqeBFFBOtjbVJ6IoUfQlW19t1xSNuuwQZixa4ikQZxJZekuHSh41taB3LeeFN/PjkcVekLcn0YxO16hYRCOW4zAJ4qLVFlQ1Y+cndQGuR6agG+Uik4/aPNTjVzNrVGNRZ+WJOV/FDONNumGAOSwFE9wNROABOpS60sMUwz0s6SOR69+wekgbDrILHgdJolDyWhmBWE/FOV0B9Qn5hEI1cmPAbapYvWP0YO9fEVMW/ENW5UOSWZW0mkxSg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ppc64 allocates a page table in do_set_pmd() when it's not preallocated
while callers of it hold the folio lock, e.g. set_huge_pmd() and
finish_fault() (under certain circumstances).

Allocating with __GFP_FS while holding a folio lock can deadlock in
reclaim, for example the memcg reclaim deadlock on cgroup v1 described
in commit 63f3655f9501 ("mm, memcg: fix reclaim deadlock with
writeback").

pte_alloc_one() takes no gfp flags, so allocate the table in a NOFS
scope.

Fixes: 34488399fa08 ("mm/madvise: add file and shmem support to MADV_COLLAPSE")
Fixes: 1d65b771bc08 ("mm/khugepaged: retract_page_tables() without mmap or vma lock")
Cc: stable@vger.kernel.org
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Reviewed-by: Zi Yan <ziy@nvidia.com>
Signed-off-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
---
Changes in v3:
- rename nofs_flags to flags, one-line comment (Lorenzo)
- shorter changelog opener (Lorenzo)

Changes in v2:
- new, replaces v1 3/4 "mm/memory: never allocate a page table in
  do_set_pmd()" (David)

v2: https://lore.kernel.org/20261127091344.113688-2-azpijr@gmail.com
v1: https://lore.kernel.org/20261125100058.15200-4-azpijr@gmail.com

 mm/memory.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/mm/memory.c b/mm/memory.c
index dfa307a9228c..aab038740a8c 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -5806,9 +5806,14 @@ vm_fault_t do_set_pmd(struct vm_fault *vmf, struct folio *folio, struct page *pa
 	 * related to pte entry. Use the preallocated table for that.
 	 */
 	if (arch_needs_pgtable_deposit() && !vmf->prealloc_pte) {
+		unsigned int flags;
+
 		if (!may_alloc)
 			return VM_FAULT_FALLBACK;
+		/* Folio is locked, so avoid deadlock against concurrent reclaim */
+		flags = memalloc_nofs_save();
 		vmf->prealloc_pte = pte_alloc_one(vma->vm_mm);
+		memalloc_nofs_restore(flags);
 		if (!vmf->prealloc_pte)
 			return VM_FAULT_OOM;
 		pgtable_allocated = true;
-- 
2.56.1


