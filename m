Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1F245606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 09:08:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=HbkNNFCe
Received: by kanga.kvack.org (Postfix)
	id 180386B0755; Thu, 10 Dec 2026 04:08:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 130F16B0757; Thu, 10 Dec 2026 04:08:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 01FF36B0758; Thu, 10 Dec 2026 04:08:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B5C476B0755
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:08:50 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 2550214064E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:08:49 +0000 (UTC)
X-FDA: 85527498378.26.A0F26CD
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf02.hostedemail.com (Postfix) with ESMTP id 0AE8C80012
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:08:46 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=HbkNNFCe;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf02.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796893727;
	b=ellUqUqwrgsFT1VHvDC61FlDPOHgmAgnvF35VueBfkebsenEC1VOKQiwZn08k+H9QvY90f
	mPPNbMnPMS3G8mDzQca+BzBnwskAQSmaqi1TigGCGZ6dxSgk5uLBXVp2gtcgDOGFt7qLe+
	sr7c4a83f49YaxdgqnMVPxIzbtlstvI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796893727;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Lj8TMdZ4iRy9SFmierNKBF96i/cQMoNF80casYo1itE=;
	b=xN16OWM527asQ/EPPQ7b+MusT4c1FG+yk3dpMgnpHdY10uipyi1KX22IzaOSCvgCQ1xhOT
	rKqdd9Ori5p4rn9sjS4xEhs88RV4j+Tw8AOHSXuL8RTIfO+W3JPrIpE3NTZ2bzleRD+TbI
	d+yw4BdTfFHbcHgJuJp0yw1gyNCC9MI=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=HbkNNFCe;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf02.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 312A51476;
	Thu, 10 Dec 2026 01:08:43 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 659303F86F;
	Thu, 10 Dec 2026 01:08:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796893725; bh=LgBPyJ/nwIxrW03gdnLUkRS6YZABC1DzwevMyL3k8yg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=HbkNNFCeHleyaM6Z9xAB/Ok8Qai8jwmX9bNCWahwfNZrMgtdMHG4UW+qqWNyaeiG9
	 II57cq/95RK+MmFt7ktlqNb+oLjQ1yqc5zQcalq3Wixl09wdF8pza9WzaLyPFqfa+5
	 Vq2eegoJx6nVqJli7WQ2kX4YIjJ0vgKEf1meZNGM=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Thu, 10 Dec 2026 09:08:26 +0000
Subject: [PATCH v2 1/4] mm: gup: handle fault retries in __mm_populate()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-infinite_mm_populate-v2-1-e895230d07d5@arm.com>
References: <20261210-infinite_mm_populate-v2-0-e895230d07d5@arm.com>
In-Reply-To: <20261210-infinite_mm_populate-v2-0-e895230d07d5@arm.com>
To: Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
 Peter Xu <peterx@redhat.com>, linux-mm@kvack.org, Jan Kara <jack@suse.cz>, 
 Josef Bacik <josef@toxicpanda.com>, Johannes Weiner <hannes@cmpxchg.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
 Jann Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>
Cc: David Hildenbrand <david@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Harrison Crosse <harrison@crosse.dev>, stable@vger.kernel.org, 
 Yeoreum Yun <yeoreum.yun@arm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5138; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=LgBPyJ/nwIxrW03gdnLUkRS6YZABC1DzwevMyL3k8yg=;
 b=kA0DAAoBbdXD0VrFMTMByyZiAGsabBbInhBQ8fzkY4VcEgxSrZs2CsYkwAerLk2dW4II4aCpW
 IkBswQAAQoAHRYhBC2D4JLdBTO4WHWknW3Vw9FaxTEzBQJrGmwWAAoJEG3Vw9FaxTEzL6cL/iSP
 lKDfFWi3bJb4KTIqOeVYKdAdq1ZJqM86QJNC+agFRYa0iBKUoyOTAdUonjSe+W7Ix9M6v+EKNgr
 YyDPie993R3NWmyvMSDsyTc2bwhaoH+pXf3h9Ag743xnkPPU+VhIA6EtYW5zjHocGzMxV8LTiXA
 GSv15u4/Mn3lDhp4R8YIrjp3/A5EG8bXMEEM8cLLEY1/T5u0PC73u0jcNG/iIg+QjzvNK4W0o4f
 NskkExX62aSNdt75ejQ0MCcvbjtop6SQp7ECNpFDd6g63YcTG9vbDNb2QbSv+TPODEcNEnNRIua
 +e+FmXOSCIZsU8HJbtrGYGgZ8i5BdORgPT1xlBrhWy0GNCT7lzLqZbmtQ/388eyobKtiE4zJPSs
 7NWoFxsVgAm/PVvYLvE+1/qpJqErNzHYYlPUvmOjtoNSyyx2WMjMeIyJpq4gA+ZV5f7zyUloSgF
 z+Es/fQ9bfxAxtoJyritskyZ47gYMkEgXAT7tvG8mc3ZzyEYP6yybywZCoVw==
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133
X-Stat-Signature: 9axwchj5cpff147rqiyf5xrony4o5s93
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 0AE8C80012
X-HE-Tag: 1796893726-499163
X-HE-Meta: U2FsdGVkX1/uQzOzwZ53VIsf9ADQX5FaLUDUBLo6xYYFh/moa/mSwSPX3AYrrhP9soKHrefC7natiPGM8iVM/K+5Hg9a7Vu+T7J3PeSP98XfmTBadPgbu3qz66L+KBW6v7XYpDU32+3At3XoW+PJaLRJgctITu7LVvyu+UnltsKyqaUMSBid/7PIXx8Y7aeeqdWwJ4PHUp+QgxSNPd6UBPiRzBnotsa2Tnt+hTPR6b1kXBVaHRhQ3IfDn70ssts91aJartLk1QxP69FRoW/BzIFw6HC/+scCRyfvfy7Nv7Ofx8uBJ5ztwpez9OZfobKsexqNiKo8dde63YqNRhKRcAHRPkkqXcLHc/LsrG1lKKeDnD/FvWQd2zVFZML/dOkvPYGnXQewlKy1iVxpHzzH7xxNNtQDCsKmzPugKYRptXjAhs2yplnkCA8adtH+FYbMRGFhmMrQF4wpkYYX89KXzdnt7lPG6vDdAurBKlVGNaPKj3Ba+1oDfMgcy5Ge6iDoikK4A6lLHWTwoK7iq6XZkgprLBDf3gDGt3Owa1IvCd3anGm190IKq6pcjx0Z8GaYQtFZmb/ocVohuBFAK+95T0SfefrsuUgNld+Gk3QcV6XcOArc8YZJxP3DrHnrVtj2H/r0TVDZdlZTFQ4UgLFSMTqwjkgKkmSNYHfARZrGL3YFZ9ImyDr37VTpkqVLDwNVUI1WZ5hsTadsiHJ3okXwHrDstfQRaKyDDMwjuKSjkBHE5QMO4uxU3NOi5WV4RLgtXABJ0QZ6bYgP3YQErTSxM+/tVG3hZF19EPYf02hmGUf3He7DfwGDYxJ333Q3uCg2jpW0oMeymcu4xu9qx6TktGDsuTlRMu/7j22NJ/wxwKqu48+01Tcq/SKhymsO9afGmcHVuwKKcwvJZsLbhrCLA9KOhqUHFPVUiXP+UvNUoXUWXyH6AacHE8EYk6VGV2xnl430LMAOMj0UEctK2mA
 mp34DwFR
 8TD3jQRINyT+srvWi4jU7Rz0u/qZVs0R07YaN0RB0hlDYWpIYNninyLGYRAiX8EirzIwpdeKEj0rn5xt6WezezlBi2aPSyjTrmgQEh3fAagtXe+3gP/ind4TdPRTkldU/TkQTqL7K1IWBZxWipHbzvZ9dXonCmDdbMTjS5dqh+AvzjG0IuNnL3tf2Hzj0ubvmVNHfgX+RhKnkZuq/9LtdImzsSjBPQYI096Ph5Gy6SSc492pqgHIFdK1M5aJ0YHawCG4TJbI82IfqP/1PhcpJXlLsNZODPl2qIFKD/28fjAPTk7m0iePErY6osKGHtbv6FbUOs4kb4/nyDAo6OFNrx+e609CyPYK1Qwm2GU15fx5l/dzeEorCXcMrUruxmpQHi7dxi1Fe8hS4P3nRKrD7zYj7jkhrfSUcl1chxOYSrjjwm1lHZLHceUx36xYeWgPGSedvyNP3J3t9Iu/o+vbkrrBH40ecwY9LUvOhG9q7I4+l378hX92bQGl8UGhzneW8zLTI3AKyWYu/ZyZHyehB1+rbOooseeRw6hXnh0Lc8geWj4hDiaZ5hWUuEA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When populating a file mapping whose reads repeatedly fail,
__mm_populate() can retry the same page indefinitely.

On the first fault, filemap_fault() may drop mmap_lock before reading
the page and return VM_FAULT_RETRY without reporting the read error.
__get_user_pages() then returns the number of pages processed, which
may be zero. However, __mm_populate() retries the faulting page without
FOLL_TRIED, allowing this sequence to repeat indefinitely.

To address this, track whether __get_user_pages() dropped mmap_lock.
After reacquiring the lock and looking up the VMA again, retry a single
page with FOLL_TRIED.

Fixes: 6b4c9f446981 ("filemap: drop the mmap_sem for all blocking operations")
Cc: stable@vger.kernel.org
Signed-off-by: Harrison Crosse <harrison@crosse.dev>
Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>
---
 mm/gup.c | 42 +++++++++++++++++++++++++++++++++++-------
 1 file changed, 35 insertions(+), 7 deletions(-)

diff --git a/mm/gup.c b/mm/gup.c
index 00e61a5aebcf7..077d2b7e71fc6 100644
--- a/mm/gup.c
+++ b/mm/gup.c
@@ -1886,11 +1886,12 @@ static __always_inline long __get_user_pages_locked(struct mm_struct *mm,
 }
 
 /**
- * populate_vma_page_range() -  populate a range of pages in the vma.
+ * __populate_vma_page_range() -  populate a range of pages in the vma.
  * @vma:   target vma
  * @start: start address
  * @end:   end address
  * @locked: whether the mmap_lock is still held
+ * @retry: whether retry or not
  *
  * This takes care of mlocking the pages too if VM_LOCKED is set.
  *
@@ -1905,8 +1906,8 @@ static __always_inline long __get_user_pages_locked(struct mm_struct *mm,
  * If @locked is non-NULL, it must held for read only and may be
  * released.  If it's released, *@locked will be set to 0.
  */
-long populate_vma_page_range(struct vm_area_struct *vma,
-		unsigned long start, unsigned long end, int *locked)
+static long __populate_vma_page_range(struct vm_area_struct *vma,
+		unsigned long start, unsigned long end, int *locked, bool retry)
 {
 	struct mm_struct *mm = vma->vm_mm;
 	unsigned long nr_pages = (end - start) / PAGE_SIZE;
@@ -1916,6 +1917,7 @@ long populate_vma_page_range(struct vm_area_struct *vma,
 
 	VM_WARN_ON_ONCE(!PAGE_ALIGNED(start));
 	VM_WARN_ON_ONCE(!PAGE_ALIGNED(end));
+	VM_WARN_ON_ONCE(retry && (end - start) != PAGE_SIZE);
 	VM_WARN_ON_ONCE_VMA(start < vma->vm_start, vma);
 	VM_WARN_ON_ONCE_VMA(end   > vma->vm_end, vma);
 	mmap_assert_locked(mm);
@@ -1952,6 +1954,9 @@ long populate_vma_page_range(struct vm_area_struct *vma,
 	if (locked)
 		gup_flags |= FOLL_UNLOCKABLE;
 
+	if (locked && retry)
+		gup_flags |= FOLL_TRIED;
+
 	/*
 	 * We made sure addr is within a VMA, so the following will
 	 * not result in a stack expansion that recurses back here.
@@ -1962,6 +1967,12 @@ long populate_vma_page_range(struct vm_area_struct *vma,
 	return ret;
 }
 
+long populate_vma_page_range(struct vm_area_struct *vma,
+		unsigned long start, unsigned long end, int *locked)
+{
+	return __populate_vma_page_range(vma, start, end, locked, false);
+}
+
 /*
  * faultin_page_range() - populate (prefault) page tables inside the
  *			  given range readable/writable
@@ -2028,10 +2039,12 @@ int __mm_populate(unsigned long start, unsigned long len, int ignore_errors)
 	struct vm_area_struct *vma = NULL;
 	int locked = 0;
 	long ret = 0;
+	bool retry = false;
 
 	end = start + len;
 
 	for (nstart = start; nstart < end; nstart = nend) {
+		unsigned long populate_end;
 		/*
 		 * We want to fault in pages for [nstart; end) address range.
 		 * Find first corresponding VMA.
@@ -2050,16 +2063,31 @@ int __mm_populate(unsigned long start, unsigned long len, int ignore_errors)
 		 * range with the first VMA. Also, skip undesirable VMA types.
 		 */
 		nend = min(end, vma->vm_end);
-		if (vma_test_any(vma, VMA_IO_BIT, VMA_PFNMAP_BIT))
+		if (vma_test_any(vma, VMA_IO_BIT, VMA_PFNMAP_BIT)) {
+			retry = false;
 			continue;
-		if (nstart < vma->vm_start)
+		}
+		if (nstart < vma->vm_start) {
 			nstart = vma->vm_start;
+			retry = false;
+		}
 		/*
-		 * Now fault in a range of pages. populate_vma_page_range()
+		 * Now fault in a range of pages. __populate_vma_page_range()
 		 * double checks the vma flags, so that it won't mlock pages
 		 * if the vma was already munlocked.
+		 *
+		 * If we dropped the mmap_lock due to VM_FAULT_RETRY, retry only
+		 * the faulting page with FOLL_TRIED, so the fault handler
+		 * reports errors instead of making us retry forever.
+		 *
+		 * The VMA may have changed while mmap_lock was dropped.
+		 * This is acceptable since this function looks it up again
+		 * and populates the mappings currently covering the
+		 * requested range, rather than preserving the original VMA.
 		 */
-		ret = populate_vma_page_range(vma, nstart, nend, &locked);
+		populate_end = (retry) ? nstart + PAGE_SIZE : nend;
+		ret = __populate_vma_page_range(vma, nstart, populate_end, &locked, retry);
+		retry = !locked;
 		if (ret < 0) {
 			if (ignore_errors) {
 				ret = 0;

-- 
2.43.0


