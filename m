Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 96199606A338
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 10:28:55 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 01FC36B05E4; Wed,  2 Dec 2026 05:28:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F11836B05EE; Wed,  2 Dec 2026 05:28:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E00986B05EF; Wed,  2 Dec 2026 05:28:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 5B4966B05E4
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 05:28:27 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id E01881A023D
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:28:26 +0000 (UTC)
X-FDA: 85498668612.15.17D0B84
Received: from relay3-d.mail.gandi.net (relay3-d.mail.gandi.net [217.70.183.195])
	by imf31.hostedemail.com (Postfix) with ESMTP id E770F20005
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:28:24 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=none;
	spf=pass (imf31.hostedemail.com: domain of alex@ghiti.fr designates 217.70.183.195 as permitted sender) smtp.mailfrom=alex@ghiti.fr;
	dmarc=pass (policy=none) header.from=ghiti.fr
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796207305;
	b=gVOl7uoso+D0g/kM+TdtsO07YAznv2IT7KZc6EyGvYFuJb/Sr8Fu9nUL7PkjYkyedO0P8i
	GNvW35kUHDUp4Sh5bRhLXJ87UMDFN687TawVqmFupuabOYFKZtCj0bOrS00UlAeyGO+Idh
	3RMINd8NLGS69ANaoTH6D1ygxhCXx/0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796207305;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references; bh=uDao/ftnZ40b9dtPEY26mHykeUzt/7OmnJ4uZEcUGnc=;
	b=KU2J3UxtqSLQNSy52IiTNaN+LPm/ea6TLhJkHyX8pqUwzA1ofg3CJeyugCHomua5XVUYiR
	jQjJjoFcdG/em95vvOaxa1TuRDc35jRKKYF/w5IRZVYNOWax4gLMhAQoX81WMM4EZKLJSd
	tsyQjQTSd48UmeyxePH/L7t2K9TyaBw=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=none;
	spf=pass (imf31.hostedemail.com: domain of alex@ghiti.fr designates 217.70.183.195 as permitted sender) smtp.mailfrom=alex@ghiti.fr;
	dmarc=pass (policy=none) header.from=ghiti.fr
Received: by mail.gandi.net (Postfix) with ESMTPSA id 298621FD1E;
	Wed,  2 Dec 2026 10:28:20 +0000 (UTC)
From: Alexandre Ghiti <alex@ghiti.fr>
To: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Zi Yan <ziy@nvidia.com>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>,
	"Liam R. Howlett" <liam@infradead.org>,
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
	Lorenzo Stoakes <ljs@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Pedro Falcato <pfalcato@suse.de>,
	Jann Horn <jannh@google.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Alexandre Ghiti <alex@ghiti.fr>
Subject: [RFC PATCH] mm: madvise: don't split a PMD on partial THP MADV_DONTNEED
Date: Wed,  2 Dec 2026 11:28:10 +0100
Message-ID: <20261202102818.1317130-1-alex@ghiti.fr>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-GND-Sasl: alex@ghiti.fr
X-GND-Score: -100
X-GND-Cause: dmFkZTERzQcAYXXVcswDckl7xDskrk4wny+5hH9zI08Njd/607i4pFms5xoRyAvaaE/8InnvRFE4xmlsXzJU6t72oxMBSqm6uWsnd9imQbHDsFJsh25jshpSSUt0WCmpC0aDVgK6w0nEXG3wbJ8yHRqiuu7BMHOWMP5Tk6bUgB4ycJIpK9bCSFsI62zLQCusfExb2k+I4upikwMUOiLdBdCefKqqReyE/u0bXxAvg/TYNV/8Ewmb5m/WJiWABk1U7MhCbsRqF4hnZH9wRkhaPgV7bQwD/jz5Yvm0w2IGIU970hzRt/rjcRv1mqkpxx/z3BhyEUMHZ6l8xK4WxZlpaQ7aJYdoM6U+kQ+yfw7S2OwDybKd78LYvqzcH9EvZUSVqcif63HUSDtwNqZWv085GGT2nhsoKmMQ9ewAD5avJS72Qx9rozn+wxOuHQeqCJyquhN5jmyDGWDeex2NxbpaTWw1zvYCZ/cXOINwICo56JMHvdeypv85x8dLi1bwbTsOg3x2k6BxLdWSTxAjzppp2qIqUtP6xlcNkhtUhqN5710aPoKDzR1tL35XrskUU/1veWp1RpB54G6f7byuwaFKRSAdNNfo8OFAGVu1B+84MpB9P52T7IsxZ7xtf6CAshV8C2JIzCHulBg9bKhOcR252gvXbE6gI7R9tycdHlc+O2ZoqVCWPw
X-GND-State: clean
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: E770F20005
X-Stat-Signature: yw4enaf9xsjpqonf79gwiorzc48h96hk
X-Rspam-User:
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796207304-167726
X-HE-Meta: U2FsdGVkX1+wjI9gIlR/+50swMPFp+2nsrKlZOPACqMpjprDl9rYXIs53+TvZgAfFCg+SsvaQodLYtylUzfnBoYocU40NIZv0vWVBByakHCK8lCdC2cmGsBekcy2Jv5HdgNXOaS+umEFX+BbqjouhtlGeFjfHyc48B6IkJZXOxWpWNnsoChkgG31B6+yKMF5TJ6ya0HZ3C+n5ImHCZfq2szGJQ308/ZjmaPOdvZWOEka45cl/2GpYOUh+kGRC5dODCXYg//DyoeTNm5oKMBCI97hJvxN/KLXy4VeGnuc/cBWUO3M5Qp74TUQDEoj1TF2ojFBwAqh2BsTlCisqml4jS5HWHGzQerWw59LS7IlKalNMKqVk4i39zWsCUemZJrsbM6GXQVRRzmPXWpHS29ZOYj/mNRep8uwI2GhbMY1/GpbBcacIUCebGFQksUDkpQCAkseRjKYgE2uMRrEism6PISCe97O/Z+CMo2FM82vvf0tMV+JIE+X82IfeRALNRgzOAH5rAYBEKqOZo0yIPmS1he2TWgO8nn6hcOp5Ku5qUeos/krTgY2bmj7rijo1mnYMuWQTDbG9cRM2A95hs5wHLfxUyOt7By1N4UU0np+dnuaSsjN17QrMBDW9/DQVPc0ocPRb6ntpV4d9pibGHk6Exn/EB9ydTGs9erYUrBKvzEjXenq79RsB1QNdrLq5mObpjVpTCMwitDC0mqG75qmzYazpbdp7ZP32H7C0OUc19PYD0vArMgtQR+KknMmMVqUreDoylUVoPQ8xTEBpltSBMAg3uTEKgyJte8VVOt9Bk6z+G/4q7ybf4g3bSKvX0yteD0CYmxrtvvH4WxIbtockAt41NFwIr115Vv6F9Sav/EyYQa9l5XG2NHL3wa9IpYutps9+Im6FH1XhKHZFsnaQ1xbWRnrYwSlyRMpRrNVrb+9lSUPdaVVyly/2+YgOMKuUeiqlQgQnj6z4dPDJsp
 W3x3GPY4
 poXsoxy/a+Vt14MOppzThBhx/8rzbcBZz8PY3oRar/wYm0YXzIvqYasT2DVU0GXbA7I5INdDPcLGIE6zXjQFi3Vvbb2t2K2WT+K/mjQy3Q3O4L58q1+sOLH/aViRIgkeov/y2j/k+Ys5AZo9Cmz8XX3y1O7F5peZZgr7+ZmhPYbRtckgVxYvftCQoSibSFEu7tT3oBsikMKLo4/I=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

MADV_DONTNEED on a range that covers only part of a PMD-mapped THP splits
the PMD and zaps the PTEs of the range. The THP itself is not freed: it
stays allocated and charged as a whole, now partially mapped, until the
deferred split shrinker splits it under memory pressure. Until then the
process has lost the PMD mapping, and the TLB reach that comes with it, for
no memory benefit.

Besides, a THP is checked for being underused only once: it is queued on
the deferred split list when it is created, and the shrinker drops it from
the list for good once it has found it not underused. A long-lived THP
whose pages are freed later is never looked at again, so its unused memory
can't be reclaimed.

When the underused THP shrinker can reclaim the range later, zero it in
place instead: it reads as zeroes, as MADV_DONTNEED requires, and the PMD
mapping stays. The THP is queued again on the deferred split list, so the
shrinker looks at it again.

For an exclusive anonymous THP, MADV_DONTNEED on part of it thus no longer
leaves it partially mapped: the range reads as zeroes at once, and the
memory is given back when reclaim needs it, once the THP holds more than
max_ptes_none zeroed pages. Below that, the THP is not split even under
memory pressure, where the partially mapped THP used to be split: it keeps
up to max_ptes_none zeroed pages, the waste khugepaged already allows when
collapsing.

The range is zapped as before when the zeroed pages could not be freed,
e.g. with max_ptes_none at 511 (the default), or when anyone else may see
the THP, e.g. after fork or through a GUP pin.

Results on a large production workload (THP=always, max_ptes_none=0,
allocator purging with MADV_DONTNEED), same allocator configuration before
and after this patch:

  THPs and memory                       change
  ------------------------------------  ------
  THPs partially mapped                   -97%
  memory mapped by THPs (AnonHugePages)   +29%
  underused THP splits                   +145%
  PMD splits                              +10%
  workload anonymous memory              +0.2%

  Performance                           change
  ------------------------------------  ------
  p50 latency                            -1.7%
  p99 latency                            -2.3%
  throughput                      within noise
  dTLB misses per instruction            -0.4%
  IPC                                    +0.2%

Signed-off-by: Alexandre Ghiti <alex@ghiti.fr>
---
Open questions:

- MADV_DONTNEED now zeroes the range synchronously, up to a whole PMD
  minus one page (2M on x86, 512M with 64K base pages on arm64). Should
  zeroing be capped, falling back to the split above some size?

- A pin taken while the range is being zeroed goes unnoticed, as neither
  GUP-fast nor GUP takes the folio lock: a device write through it (e.g. an
  O_DIRECT read into the range from another thread) can land after
  MADV_DONTNEED returns. Only a process doing I/O into memory it is
  discarding can see it; pins that exist when the THP is checked fall back
  to the zap. Closing the window would take a PMD invalidation and a TLB
  flush per call, which this patch avoids, or GUP backing off on a folio
  being zeroed. Is the race acceptable?

- RSS (and so oom_badness()), /proc/pid/pagemap and mincore() keep showing
  the range as resident until the THP is split, where the zap made it
  disappear at once. memcg usage is unchanged: the THP stayed charged until
  its split before too.

- The cow (THP_RUN_SINGLE_PTE), khugepaged and transhuge-stress selftests
  use a partial MADV_DONTNEED to split a PMD, which MADV_DONTNEED never
  guaranteed. khugepaged sets max_ptes_none to 511 first, but cow and
  transhuge-stress keep the host's value: with a lower max_ptes_none they
  still pass, while silently testing a PMD-mapped THP. They should pin
  max_ptes_none or split the PMD explicitly (MADV_NOHUGEPAGE, mprotect() or
  debugfs).

PTE-mapped large folios (mTHP) are left for later.

 include/linux/huge_mm.h |  2 ++
 include/linux/mm.h      |  2 ++
 mm/huge_memory.c        | 69 +++++++++++++++++++++++++++++++++++++++++
 mm/internal.h           |  3 ++
 mm/madvise.c            |  2 +-
 mm/memory.c             | 14 ++++++---
 6 files changed, 87 insertions(+), 5 deletions(-)

diff --git a/include/linux/huge_mm.h b/include/linux/huge_mm.h
index 087920c38163..4ca675435856 100644
--- a/include/linux/huge_mm.h
+++ b/include/linux/huge_mm.h
@@ -28,6 +28,8 @@ bool madvise_free_huge_pmd(struct mmu_gather *tlb, struct vm_area_struct *vma,
 			   pmd_t *pmd, unsigned long addr, unsigned long next);
 bool zap_huge_pmd(struct mmu_gather *tlb, struct vm_area_struct *vma, pmd_t *pmd,
 		  unsigned long addr);
+bool zero_huge_pmd_range(struct vm_area_struct *vma, pmd_t *pmd,
+			 unsigned long addr, unsigned long end);
 int zap_huge_pud(struct mmu_gather *tlb, struct vm_area_struct *vma, pud_t *pud,
 		 unsigned long addr);
 bool move_huge_pmd(struct vm_area_struct *vma, unsigned long old_addr,
diff --git a/include/linux/mm.h b/include/linux/mm.h
index 00abd4d250a9..d28ba827f1d5 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -3413,6 +3413,8 @@ struct zap_details {
 #define  ZAP_FLAG_DROP_MARKER        ((__force zap_flags_t) BIT(0))
 /* Set in unmap_vmas() to indicate a final unmap call.  Only used by hugetlb */
 #define  ZAP_FLAG_UNMAP              ((__force zap_flags_t) BIT(1))
+/* MADV_DONTNEED: zero part of a PMD-mapped THP in place instead of splitting */
+#define  ZAP_FLAG_ZERO_PARTIAL_THP   ((__force zap_flags_t) BIT(2))
 
 #ifdef CONFIG_MMU
 extern bool can_do_mlock(void);
diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 4fc888ddfb69..121da9397194 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -2623,6 +2623,75 @@ bool zap_huge_pmd(struct mmu_gather *tlb, struct vm_area_struct *vma,
 	return true;
 }
 
+/*
+ * MADV_DONTNEED on [addr, end), part of a PMD-mapped THP: zero it in place
+ * instead of splitting the PMD, and queue the THP for the deferred split
+ * shrinker, which frees the zeroed pages once the THP is underused. Return
+ * false if the caller must split the PMD and zap the range instead.
+ */
+bool zero_huge_pmd_range(struct vm_area_struct *vma, pmd_t *pmd,
+			 unsigned long addr, unsigned long end)
+{
+	unsigned long haddr = addr & HPAGE_PMD_MASK;
+	struct folio *folio;
+	spinlock_t *ptl;
+	pmd_t orig_pmd;
+	bool ret;
+
+	/* With max_ptes_none at 511, no THP is ever underused. */
+	if (!READ_ONCE(split_underused_thp) ||
+	    khugepaged_max_ptes_none == HPAGE_PMD_NR - 1)
+		return false;
+
+	if ((vma->vm_flags & VM_MTE) || userfaultfd_armed(vma) ||
+	    mm_forbids_zeropage(vma->vm_mm))
+		return false;
+
+	ptl = pmd_trans_huge_lock(pmd, vma);
+	if (!ptl)
+		return false;
+	orig_pmd = pmdp_get(pmd);
+	if (is_huge_zero_pmd(orig_pmd)) {
+		spin_unlock(ptl);
+		return true;
+	}
+
+	folio = pmd_present(orig_pmd) ?
+		vm_normal_folio_pmd(vma, haddr, orig_pmd) : NULL;
+	if (!folio || !folio_test_anon(folio) ||
+	    !PageAnonExclusive(&folio->page) || folio_test_mlocked(folio) ||
+	    folio_contain_hwpoisoned_page(folio) ||
+	    folio_ref_count(folio) != folio_expected_ref_count(folio) ||
+	    !folio_trylock(folio)) {
+		spin_unlock(ptl);
+		return false;
+	}
+	folio_get(folio);
+	spin_unlock(ptl);
+
+	flush_cache_range(vma, addr, end);
+	clear_contig_highpages(folio_page(folio, (addr - haddr) >> PAGE_SHIFT),
+			       addr, (end - addr) >> PAGE_SHIFT);
+
+	/*
+	 * Mark the PMD dirty, and soft-dirty, as a write through it would. If
+	 * the PMD was split meanwhile, let the caller zap the range instead.
+	 */
+	ptl = pmd_lock(vma->vm_mm, pmd);
+	orig_pmd = pmdp_get(pmd);
+	ret = pmd_present(orig_pmd) && pmd_trans_huge(orig_pmd) &&
+	      pmd_folio(orig_pmd) == folio;
+	if (ret) {
+		touch_pmd(vma, haddr, pmd, true);
+		deferred_split_folio(folio, false);
+	}
+	spin_unlock(ptl);
+
+	folio_unlock(folio);
+	folio_put(folio);
+	return ret;
+}
+
 #ifndef pmd_move_must_withdraw
 static inline int pmd_move_must_withdraw(spinlock_t *new_pmd_ptl,
 					 spinlock_t *old_pmd_ptl,
diff --git a/mm/internal.h b/mm/internal.h
index 8942e57744a9..afa301cf8eaf 100644
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -281,6 +281,9 @@ static inline int mmap_file(struct file *file, struct vm_area_struct *vma)
 
 /* unmap_vmas is in mm/memory.c */
 void unmap_vmas(struct mmu_gather *tlb, struct unmap_desc *unmap);
+/* clear_contig_highpages is in mm/memory.c */
+void clear_contig_highpages(struct page *page, unsigned long addr,
+			    unsigned int nr_pages);
 
 #ifdef CONFIG_MMU
 
diff --git a/mm/madvise.c b/mm/madvise.c
index 66600e82605c..35114546008e 100644
--- a/mm/madvise.c
+++ b/mm/madvise.c
@@ -888,7 +888,7 @@ static void zap_range(struct madvise_behavior *madv_behavior,
 static long madvise_dontneed_single_vma(struct madvise_behavior *madv_behavior)
 
 {
-	zap_range(madv_behavior, 0);
+	zap_range(madv_behavior, ZAP_FLAG_ZERO_PARTIAL_THP);
 	return 0;
 }
 
diff --git a/mm/memory.c b/mm/memory.c
index 82e1ec8e44e7..36a43b7ece84 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -2112,9 +2112,15 @@ static inline unsigned long zap_pmd_range(struct mmu_gather *tlb,
 	do {
 		next = pmd_addr_end(addr, end);
 		if (pmd_is_huge(*pmd)) {
-			if (next - addr != HPAGE_PMD_SIZE)
+			if (next - addr != HPAGE_PMD_SIZE) {
+				if (details &&
+				    (details->zap_flags & ZAP_FLAG_ZERO_PARTIAL_THP) &&
+				    zero_huge_pmd_range(vma, pmd, addr, next)) {
+					addr = next;
+					continue;
+				}
 				__split_huge_pmd(vma, pmd, addr, false);
-			else if (zap_huge_pmd(tlb, vma, pmd, addr)) {
+			} else if (zap_huge_pmd(tlb, vma, pmd, addr)) {
 				addr = next;
 				continue;
 			}
@@ -7674,8 +7680,8 @@ static inline int process_huge_page(
 	return 0;
 }
 
-static void clear_contig_highpages(struct page *page, unsigned long addr,
-				   unsigned int nr_pages)
+void clear_contig_highpages(struct page *page, unsigned long addr,
+			    unsigned int nr_pages)
 {
 	unsigned int i, count;
 	/*

base-commit: 0bbbdf85abf48b019cb8dd7a6e87f0a8995fdcd2
-- 
2.53.1-Meta


