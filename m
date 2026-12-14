Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D65F3606A327
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 16:43:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ceVsaZEX
Received: by kanga.kvack.org (Postfix)
	id 944BF6B05C8; Mon, 14 Dec 2026 11:42:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 91CFA6B05C9; Mon, 14 Dec 2026 11:42:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 834CA6B05CA; Mon, 14 Dec 2026 11:42:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5FECC6B05C8
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 11:42:54 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id DBE1C14044B
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:42:53 +0000 (UTC)
X-FDA: 85543157826.26.C06D591
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf20.hostedemail.com (Postfix) with ESMTP id 385481C0015
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:42:52 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=ceVsaZEX;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf20.hostedemail.com: domain of ryan.roberts@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=ryan.roberts@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797266572;
	b=K8wApPM1FIpMrvD2l68/bH7mCrW9L1G+xMaatZpSqlohpUj9Zqy0R6hmvkQmJ3k3fTg9kZ
	ZzlAgELSJL/FFZJdJpoFlmczPpZmGToqZoqciQu3kOrrg348sDlJPXtHVk7NYE1HX5Kpvp
	M+yZn2Dk7TPkk6G/+T9swEYzyPpO5jA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797266572;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oJlQRMadyPtRC8tt82YmNP45U8YAO2twrGPVexxlvbo=;
	b=hLcQWFZDUJlDfgoGXPzKw6+lxZwBIsHcUemNDIQvVGhLZZ/FjuVrZItsEkFNdW0k4VeCM3
	H9zM15F6+bRTOx8Wrt/XFVKPNAp8OuREdVxBjp0xxYbu6oLZXD+Ydm8zhKRIlxCDdBfI3z
	3Ds0K5lvmjMfWW0iUzf+PRAXmb4Da+U=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=ceVsaZEX;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf20.hostedemail.com: domain of ryan.roberts@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=ryan.roberts@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 7F09A143D;
	Mon, 14 Dec 2026 08:42:48 -0800 (PST)
Received: from e144440.cambridge.arm.com (e144440.arm.com [10.2.199.104])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id BFF8D3F628;
	Mon, 14 Dec 2026 08:42:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797266571; bh=CH7QQV+4oEjtP6x4GcgEJ5Mp+vfI4AojVNNNuTzd94M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=ceVsaZEX4Pq2WvfpbAdpDbDBMZm7wXIygShL8dE/GEyTEgQxotqkxDWeHIM0On+Ul
	 1+ddnCgfnH17mhjYa0I8oyz4xJWUiMLnttgOQc8rAFbnNtfmbQXPuZeIy0op/E3D0v
	 JyTrIiE0qGXYiYoAogc9iX9NMJfhevENn7CyL3BI=
From: Ryan Roberts <ryan.roberts@arm.com>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Nick Piggin <npiggin@gmail.com>,
	Peter Zijlstra <peterz@infradead.org>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Dev Jain <dev.jain@arm.com>,
	Linu Cherian <linu.cherian@arm.com>
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mm@kvack.org
Subject: [PATCH v1 14/14] arm64: Skip redundant BBM flushes for full-range protection commits
Date: Mon, 14 Dec 2026 16:41:54 +0000
Message-ID: <20261214164156.176202-15-ryan.roberts@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214164156.176202-1-ryan.roberts@arm.com>
References: <20261214164156.176202-1-ryan.roberts@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: r5xuc7jaekcbu31b3q3itwhi654uo8u7
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 385481C0015
X-Rspamd-Server: rspam07
X-HE-Tag: 1797266572-642474
X-HE-Meta: U2FsdGVkX1/K90sHKj+PQKaYOErhYeNQxP16FNin+CytCqhjaBr42I9NDwHUl/gEHXryVV3ogLEHclq0wbZU//VcVEamqTl4quwepmv7QcE8bDTWftwJ5F4kxNWiyZ/xJ+ocM33E4OzyUBGaGbFfJtprnXawJFOq1xMGAzUL1wxT972ptorubjJq0pTOi/O2YpoI1Vd8Q58jSm3Lq2hBL8sXxS1gnwYa0X6k7l4uHxewCbt8o90HmRZwLKSVU02b7stVAKXoQxKWBHRWnSjXoe291iNhoDchY0j5/xYyW2nba1/PMvvLYx9Qty1wJos0WKKizizh1H3Y+jjsYMnpRgLfca1Uzv48oj1QibMbnjhVtsp17GUTt3RGZMOGSBWTQjKkj2piEgfRUi51r3h4EM4nNl5+96/R8je/WVWYiJIevMvtSKPQy+uewQX7l4K2ilk6TIVejXuLH52qKNmaFjL+C4Kl1vTdMrHwPrxMcfy/55bb236K8GL9uHNIJ69dk4YDtbZOuSfk0UV/5BWiT6PifXy/+J5b2py9WBsmHU7rsAZ6ZCXdevD0zaTg3/Rv54Y9mo7GbBOn6/bouZ0E10KWLID15fUdshwegMWxjJATixTt9F5Re0l7s+evbi3ayUR4uXTmWsdlBPCwV904fPTxoikLGrOupmvTH6vicm+CPmYLxNzfw9AHcLsvKebtTJ+RdD0zQQ/UjAtHpm/oTkTnfjPLa5ov/NYmYhgKu7fHiz0Lq2WuaSi8X0MaD2z9JUZDdLvzXaAHF2XS/QMvkXsZewJQuv2QfwggZ2K9+H1crIuoJpAJVeF6q3TNzTRI2gSs9Rmic/cHWdf7XfAS/kbIb2yGct1CCl03X4LTbyLUQeBCTxyvXeN/49WiGYR1vOr25BYvLevmIqoKVfkTTVA5MQATro7gR2DpKe2XCoVo15zG3uEvpUjtbaRdj4Fipg3j61b59/yFeH/b6aG
 YIdVoFbM
 Wz/UPNLSkhbXWXyQ+8I9WRZ8Xs2Lx2r0yd7jamUwGC48BoAwjJxAKPp61AcceZ3+uGKzE/7QgduYHLKGre54WXooW1iujeQddIfeOToyEwuZKuESuDVigsGQ3qkZY3zgbMAkekqBnVjw9itdXPJ4HMFsXG4X64JDiv9t/7ztwpEFHHaxDRdhL0/bFCyk1vyxdPmPtNoL+CqtEkhtn5om8/FKd1SyAJdMwbRmr46qqu81+xfYeLSFs/z8bxtlb/ndX55qjjjhD/4ET71sP8sKoI5X/yBkQ2n72E8PMFdF7No8U2D+C5G1GNprlQZbbLIJ1m5PggV77yv2fHlfNC7BU8q0RbNdt/a/xFwe98k3WM69fUZ6Kr3gnAxJ361G4bf1qWey83bKXgf56Adm4G4rXKsI3Rir3llvZMcuCBm5menY4EsaOdgtRgzxU4jeZ4Yn+6fPKbdHmtb1X+zsbCP6sbKJuJLMLyB45Yd2N
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The protection start path already unfolds partial contiguous blocks and
invalidates their translations where BBM requires it. A commit covering
the same range preserves the resulting layout, so flushing its edges
again is redundant.

Pass a full_range flag to modify_prot_commit_ptes() and skip the extra
flush when it is set. Keep the edge flush for subrange commits, which
can split a contiguous block that the start path cleared in full.

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
---
 arch/arm64/include/asm/pgtable.h |  2 +-
 arch/arm64/mm/mmu.c              |  6 +++---
 include/linux/pgtable.h          |  3 ++-
 mm/mprotect.c                    | 18 +++++++++++-------
 4 files changed, 17 insertions(+), 12 deletions(-)

diff --git a/arch/arm64/include/asm/pgtable.h b/arch/arm64/include/asm/pgtable.h
index c3f4cf827295..6b98df76e699 100644
--- a/arch/arm64/include/asm/pgtable.h
+++ b/arch/arm64/include/asm/pgtable.h
@@ -1572,7 +1572,7 @@ extern pte_t modify_prot_start_ptes(struct vm_area_struct *vma,
 #define modify_prot_commit_ptes modify_prot_commit_ptes
 extern void modify_prot_commit_ptes(struct vm_area_struct *vma, unsigned long addr,
 				    pte_t *ptep, pte_t old_pte, pte_t pte,
-				    unsigned int nr);
+				    unsigned int nr, bool full_range);
 
 #ifdef CONFIG_ARM64_CONTPTE
 
diff --git a/arch/arm64/mm/mmu.c b/arch/arm64/mm/mmu.c
index e30c01edfc7f..e1a66cd7f124 100644
--- a/arch/arm64/mm/mmu.c
+++ b/arch/arm64/mm/mmu.c
@@ -2334,7 +2334,7 @@ pte_t ptep_modify_prot_start(struct vm_area_struct *vma, unsigned long addr, pte
 
 void modify_prot_commit_ptes(struct vm_area_struct *vma, unsigned long addr,
 			     pte_t *ptep, pte_t old_pte, pte_t pte,
-			     unsigned int nr)
+			     unsigned int nr, bool full_range)
 {
 #ifdef CONFIG_ARM64_CONTPTE
 	VM_WARN_ON(pte_cont(old_pte) != pte_cont(pte));
@@ -2348,7 +2348,7 @@ void modify_prot_commit_ptes(struct vm_area_struct *vma, unsigned long addr,
 		 * addresses which may be transitioning contpte -> !contpte
 		 * before installing their PTEs.
 		 */
-		if (!IS_ALIGNED(addr | end, CONT_PTE_SIZE) &&
+		if (!full_range && !IS_ALIGNED(addr | end, CONT_PTE_SIZE) &&
 		    !system_supports_bbml3()) {
 			unsigned long head_end = ALIGN(addr, CONT_PTE_SIZE);
 			unsigned long tail_start = ALIGN_DOWN(end, CONT_PTE_SIZE);
@@ -2376,7 +2376,7 @@ void modify_prot_commit_ptes(struct vm_area_struct *vma, unsigned long addr,
 void ptep_modify_prot_commit(struct vm_area_struct *vma, unsigned long addr, pte_t *ptep,
 			     pte_t old_pte, pte_t pte)
 {
-	modify_prot_commit_ptes(vma, addr, ptep, old_pte, pte, 1);
+	modify_prot_commit_ptes(vma, addr, ptep, old_pte, pte, 1, true);
 }
 
 /*
diff --git a/include/linux/pgtable.h b/include/linux/pgtable.h
index 7193790f4362..23af89310498 100644
--- a/include/linux/pgtable.h
+++ b/include/linux/pgtable.h
@@ -1764,6 +1764,7 @@ static inline pte_t modify_prot_start_ptes(struct vm_area_struct *vma,
  * @old_pte: Old page table entry (for the first entry) which is now cleared.
  * @pte: New page table entry to be set.
  * @nr: Number of entries.
+ * @full_range: True if same range covered by matching modify_prot_start_ptes().
  *
  * May be overridden by the architecture; otherwise, implemented as a simple
  * loop over ptep_modify_prot_commit().
@@ -1776,7 +1777,7 @@ static inline pte_t modify_prot_start_ptes(struct vm_area_struct *vma,
  */
 #ifndef modify_prot_commit_ptes
 static inline void modify_prot_commit_ptes(struct vm_area_struct *vma, unsigned long addr,
-		pte_t *ptep, pte_t old_pte, pte_t pte, unsigned int nr)
+		pte_t *ptep, pte_t old_pte, pte_t pte, unsigned int nr, bool full_range)
 {
 	int i;
 
diff --git a/mm/mprotect.c b/mm/mprotect.c
index 0c25c15aabb3..aa3724f6cfc8 100644
--- a/mm/mprotect.c
+++ b/mm/mprotect.c
@@ -119,7 +119,8 @@ static int mprotect_folio_pte_batch(struct folio *folio, pte_t *ptep,
 /* Set nr_ptes number of ptes, starting from idx */
 static __always_inline void prot_commit_flush_ptes(struct vm_area_struct *vma,
 		unsigned long addr, pte_t *ptep, pte_t oldpte, pte_t ptent,
-		int nr_ptes, int idx, bool set_write, struct mmu_gather *tlb)
+		int nr_ptes, int idx, bool set_write, bool full_range,
+		struct mmu_gather *tlb)
 {
 	/*
 	 * Advance the position in the batch by idx; note that if idx > 0,
@@ -133,7 +134,7 @@ static __always_inline void prot_commit_flush_ptes(struct vm_area_struct *vma,
 	if (set_write)
 		ptent = pte_mkwrite(ptent, vma);
 
-	modify_prot_commit_ptes(vma, addr, ptep, oldpte, ptent, nr_ptes);
+	modify_prot_commit_ptes(vma, addr, ptep, oldpte, ptent, nr_ptes, full_range);
 	if (pte_needs_flush(oldpte, ptent))
 		tlb_flush_pte_range(tlb, addr, nr_ptes * PAGE_SIZE);
 }
@@ -173,7 +174,7 @@ static __always_inline void commit_anon_folio_batch(struct vm_area_struct *vma,
 		struct folio *folio, struct page *first_page, unsigned long addr, pte_t *ptep,
 		pte_t oldpte, pte_t ptent, int nr_ptes, struct mmu_gather *tlb)
 {
-	bool expected_anon_exclusive;
+	bool expected_anon_exclusive, full_range;
 	int batch_idx = 0;
 	int len;
 
@@ -181,8 +182,10 @@ static __always_inline void commit_anon_folio_batch(struct vm_area_struct *vma,
 		expected_anon_exclusive = PageAnonExclusive(first_page + batch_idx);
 		len = page_anon_exclusive_batch(batch_idx, nr_ptes,
 					first_page, expected_anon_exclusive);
+		full_range = !batch_idx && len == nr_ptes;
 		prot_commit_flush_ptes(vma, addr, ptep, oldpte, ptent, len,
-				       batch_idx, expected_anon_exclusive, tlb);
+				       batch_idx, expected_anon_exclusive,
+				       full_range, tlb);
 		batch_idx += len;
 		nr_ptes -= len;
 	}
@@ -197,7 +200,7 @@ static __always_inline void set_write_prot_commit_flush_ptes(struct vm_area_stru
 	if (vma_test(vma, VMA_SHARED_BIT)) {
 		set_write = can_change_shared_pte_writable(vma, ptent);
 		prot_commit_flush_ptes(vma, addr, ptep, oldpte, ptent, nr_ptes,
-				       /* idx = */ 0, set_write, tlb);
+				       /* idx = */ 0, set_write, true, tlb);
 		return;
 	}
 
@@ -205,7 +208,7 @@ static __always_inline void set_write_prot_commit_flush_ptes(struct vm_area_stru
 		    (folio && folio_test_anon(folio));
 	if (!set_write) {
 		prot_commit_flush_ptes(vma, addr, ptep, oldpte, ptent, nr_ptes,
-				       /* idx = */ 0, set_write, tlb);
+				       /* idx = */ 0, set_write, true, tlb);
 		return;
 	}
 	commit_anon_folio_batch(vma, folio, page, addr, ptep, oldpte, ptent, nr_ptes, tlb);
@@ -320,7 +323,8 @@ static __always_inline void change_present_ptes(struct mmu_gather *tlb,
 			addr, ptep, oldpte, ptent, nr_ptes, tlb);
 	else
 		prot_commit_flush_ptes(vma, addr, ptep, oldpte, ptent,
-			nr_ptes, /* idx = */ 0, /* set_write = */ false, tlb);
+				nr_ptes, /* idx = */ 0, /* set_write = */ false,
+				/* full_range = */ true, tlb);
 }
 
 static long change_pte_range(struct mmu_gather *tlb,
-- 
2.43.0


