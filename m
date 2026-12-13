Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C9ABC606A329
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 20:09:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=JbD6eSIL
Received: by kanga.kvack.org (Postfix)
	id 5EE8F6B05B2; Sun, 13 Dec 2026 15:09:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5C6F86B05B3; Sun, 13 Dec 2026 15:09:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4DD9A6B05B4; Sun, 13 Dec 2026 15:09:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 210136B05B2
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 15:09:47 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id A1AB7C010D
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 20:09:46 +0000 (UTC)
X-FDA: 85540050372.06.5B59492
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf20.hostedemail.com (Postfix) with ESMTP id 1741F1C0004
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 20:09:44 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=JbD6eSIL;
	spf=pass (imf20.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797192585;
	b=ekJeYDiX12SU8t2Je5zCotdeKBrmid26LyPA7sBcXFsOCT0Lv5u5kcxabNi8e/mKYDFuMK
	stDuFvDxHHdaRwIuiNBOK+G+TysrXajNtMbdgb1h00TX6QcHm9+3ys4C79u6rtBeUhZlmN
	8fYnk6Yfwh5S6LSEpsRpyvxSpBfJOnc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797192585;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:in-reply-to:
	 references:references:dkim-signature;
	bh=6GoGRHEqlZwWFcI3tQ2A3yIa8pWimHshpw/q26DsJTI=;
	b=sLXJ1hDE5LUYsOQFugCuSzlyEL3vfFIupcpW2+gxNXKfUtGVJZx++hV3J5gacj6eypPGLg
	3AmscGCUBbllroj3rOJNwR3NnjO4BTThLatjKYAYrI5RaXC/MV0c0QLaN2XpnP3EBXeuqs
	qVkmk9PjaU3M5bPJlbrnM99c7LrXd9s=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=JbD6eSIL;
	spf=pass (imf20.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 695C4405C9;
	Sun, 13 Dec 2026 20:09:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 35E901F01562;
	Sun, 13 Dec 2026 20:09:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797192584;
	bh=6GoGRHEqlZwWFcI3tQ2A3yIa8pWimHshpw/q26DsJTI=;
	h=Date:To:Cc:From:In-Reply-To:References:Subject;
	b=JbD6eSILYONN3NSEToKVpexgR4TqwYYo9HFAdda6JbOgM1ZC3lIkV34v++1bHQ81i
	 HVNqwfdUyam6uGVOPQT3l4wpA9Ft7s2A6PdOhzXtiL6qjo2PQsk6cVsnJ5p3z8a7AM
	 hfbI9ktSeNGN3irNa7pbOGA7xXXiYVPRAyI4BAY4=
Date: Sun, 13 Dec 2026 12:09:43 -0800
To: Mike Rapoport <rppt@kernel.org>
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>,
 Peter Xu <peterx@redhat.com>, David Hildenbrand <david@kernel.org>,
 Kiryl Shutsemau <kas@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 "Pavel V. Panteleev" <panteleev_p@mcst.ru>, Shuah Khan <shuah@kernel.org>,
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
From: Andrew Morton <akpm@linux-foundation.org>
Message-Id: <0fc41fa96449475ba93e5606298fa1a9.3@linux-foundation.org>
In-Reply-To: <0fc41fa96449475ba93e5606298fa1a9.0@linux-foundation.org>
References: <0fc41fa96449475ba93e5606298fa1a9.0@linux-foundation.org>
Subject: [PATCH 3/5] userfaultfd: don't wait on a missing entry for an RWP fault
X-Rspam-User:
X-Rspamd-Queue-Id: 1741F1C0004
X-Rspamd-Server: rspam03
X-Stat-Signature: m1ycayfaajaa1iwnt3n196dcu8tft3a5
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797192584-80954
X-HE-Meta: U2FsdGVkX18bxCSRH14kn0qykj1Gmg9QWY3yRqVx3VEcslB/tSQYXIVDufU9XV0gwRgxf1RxnHG59yQ45fCzQmOChk3zhm8l2I7ArHApl5Oh5PbwazGHbyJ2auTtP7UcYJcgDoiBIJmy8j+2GVFERuRgfRo7fTb1df7+vY74vRaNqBw2iHaLwVDSCgGDJCzsxj48ityvRZjK0oWRyMZW2N9q/lKU4wqgp8LMhLfVkC6tPcbp4v9UH1PQmRuu1Ar7jf7Y5LjO4kO5j1bjCDRR9ooFoj7irJb/M0UwYPo+QjXHsmt8pNI1JWWGTbBfRbCyuz91yIYtQoYn1t6mZJg1jChhssJRxHQ2prkG6QqtW0SqA9TA+eyhHAV0urr+4E4CEwui2aWARE8dcaFMV+HrAJ0YNH5+ZFZ5J/W2glL3apS+wOhyoym96K67j2GkVzZj/IliU/CgrfLysGJ2vOCu6XY8aOwgbN1hO8Ia9KH/0UuavXQAt5ot2Qdsl0C4TqSK9Vj+ld8ZFI+d6sDUh9W3R7ejtQhk/JVip8wI38/Ie/R6g5OHLJHLQHytW0F86tSqGEl3GCdxKl28tJOszlWw09G0dnGw5l7HYiWpxgWxPCqRMEQAB/PAF7d9SK8UblmGNNB8mJ7sdOIJsU3qhzSB6819LwP/eKv3rHUD2G489SPiArggvsGGf7BIN9tYz8QGSYKjTJagLxYG5pT+1FV5S5WFGVQWJ2JPIHuNL/4P0G6JHNcMKgjEqZoKRQCt79AqNGRYbMxV4xvzOXMpvo7qM+nVamDQXNVVgqoduJIkZ3ckcNMTlOLXmSWjzu3ulKzjr7Gzqnh6s5Ljq6AQ1pXpue1APzwAQKWPDNlNjF3Za/sy43Xiel8/aSrtSPedXRAuyeAoFG+UMbyR8y0cHdyzFlfBAT4Ge1XExRxMLu059ztkfADmMbPIwgWkFEbbuaZ1K+Sci3/lUu4sUBI36sm
 NPgKPZLR
 mYpTo921MQerr96nZPp0hf9uUaeBHzi+NzZtMwkbPOMyVHgMWIIqbKaYlnncxO3D9DuxnpdlN+1603RTTq9VlqNz/yTsxBHP4LTKhJ6flNUaxuOpY2JdgVa6AluU1LBbuAtJ/QChC0wbUmmmzKFM1xs9mO0Dov7AV/bOwPmHMnhJwZXS3cSLV0Z1wg3vs+/iEOowPNweaCcSlDnFogAnNueZCVIDdNUrPn1bHBDxdzOg+5PyTpvwBV2gCz/ja5JHeTblIAvafMcv70QJbS971/UQqDdsCGJdN4bValDViu0IadulV9ghs0LBqHWqmhDb/8/QXsB5roWf7tt0j+yo5ZGz8H6XrEew3SOEzame6mC8WZ7axG02lnLtEHNDkEVeSlryOWStW9HGsEPVAm2gXOhjFifWFmzYTq67B+1KAB3V7rVfIXZrsbVXg2XHWfJdzbuTGMlwYmVctGgtmdnhQSz/tm9lgVp0Ah1WohGR4IA4avN4dBbBN/wyk9mKU7arbHVJkBi+aEvCMCrWI0EevXlliMM6qAxWirjBHBgE/+iDeaYqTxEw/smXt+BBCQootx0MAtsQWD7/pqgQUuEcm1zDkPW5t24ITo0KF0i3p/S0kXCHYc69c8ChkH3nuLllKurqHlsVs2Nm3CqCr1bGLicKVWQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

"userfaultfd: don't wait on a missing entry for a write-protect fault"
fixed a hang for VM_UFFD_WP.  VM_UFFD_RWP faults have the same hang:

  CPU0 (read fault)                    CPU1 (monitor)

  handle_pte_fault()
    userfaultfd_pte_rwp() is true
    do_uffd_rwp()
      pte_unmap()
                                       madvise(MADV_DONTNEED)
                                         zap_pte_range()
                                           the PTE is now none
                                       userfaultfd_rwprotect()
                                         mrwprotect_range()
                                           nothing to unprotect
                                         wake_userfault()
                                           CPU0 is not queued yet
      handle_userfault(vmf, VM_UFFD_RWP)
        __add_wait_queue()
        userfaultfd_must_wait()
          pte_none(ptent): return true
        schedule()

RWP never leaves a marker in a none entry, so a none entry is not
RWP-protected and there is nothing to wait for.  Treat VM_UFFD_RWP like
VM_UFFD_WP in the pte_none(), pmd_none() and huge_pte_none() tests.
do_huge_pmd_uffd_rwp() and hugetlb_fault() reach them the same way.

Fixes: 2d427bb01639 ("mm/userfaultfd: add RWP fault delivery and expose UFFDIO_REGISTER_MODE_RWP")
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Peter Xu <peterx@redhat.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: Kiryl Shutsemau <kas@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Pavel V. Panteleev <panteleev_p@mcst.ru>
Cc: Shuah Khan <shuah@kernel.org>
Cc: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
---
Testing (x86_64 KVM guest, with and without this patch):

To hit the window reliably, a test-only 2 second delay was added between
pte_unmap() and handle_userfault() in do_uffd_rwp(),
do_huge_pmd_uffd_rwp() and hugetlb_fault().  One thread reads an
RWP-protected page.  During the delay another thread does MADV_DONTNEED
on it and then unprotects it with UFFDIO_RWPROTECT.  Nothing reads fault
messages.

                              without patch   with patch
  anon pte                    3/3 hung        3/3 completed
  THP pmd                     3/3 hung        3/3 completed
  hugetlb                     3/3 hung        3/3 completed
  shmem pte                   2/2 hung        2/2 completed
  page table freed, pmd_none  2/2 hung        2/2 completed

Unlike the write-protect case, this one also hits without the delay.
Eight reader/unprotect pairs on a 64 CPU guest, 20 seconds per run,
counting readers left asleep:

                              without patch   with patch
  anon pte                    2 in 2.57M      0 in 2.59M
  anon pte, reader preempted  352 in 725k     0 in 1.26M
  THP pmd                     0 in 505k       0 in 488k
  THP pmd, reader preempted   110 in 343k     0 in 375k
  hugetlb                     547 in 125k     0 in 148k
  hugetlb, reader preempted   556 in 107k     0 in 99k

("reader preempted": a SCHED_FIFO thread preempts the reader in the
window.)

Faults which should still wait do so with the patch: a region also
registered MISSING or MINOR (the retried fault blocks as a missing or
minor fault and its message is delivered), and a page which was
migrated, paged out or had its THP split but was not unprotected.  A
thread whose page is dropped and never unprotected now completes
instead of waiting, and no RWP message is sent for it.

uffd-unit-tests (122/122), uffd-stress and uffd-wp-mremap pass with and
without the patch, with KASAN and lockdep enabled and no reports.

The patch changes only a constant mask on the slow path, so no
performance test was run.

 mm/userfaultfd.c |   15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

--- a/mm/userfaultfd.c~userfaultfd-dont-wait-on-a-missing-entry-for-an-rwp-fault
+++ a/mm/userfaultfd.c
@@ -2639,7 +2639,7 @@ static inline bool userfaultfd_huge_must
 
 	/* Entry is still missing, wait for userspace to resolve the fault. */
 	if (huge_pte_none(pte))
-		return !(reason & VM_UFFD_WP);
+		return !(reason & (VM_UFFD_WP | VM_UFFD_RWP));
 	/* UFFD PTE markers require userspace to resolve the fault. */
 	if (pte_is_uffd_marker(pte))
 		return true;
@@ -2685,10 +2685,11 @@ static inline bool userfaultfd_huge_must
  * UFFDIO_COPY|ZEROPAGE are being run simultaneously on two different
  * threads.
  *
- * A pte_none() entry means wait, except for a write-protect fault: a pte_none()
- * entry is not write-protected, so there is nothing for userspace to resolve,
- * and the UFFDIO_WRITEPROTECT unprotect which cleared it may already have
- * been and gone without waking us.  Return false and the fault is retried.
+ * A pte_none() entry means wait, except for a WP or RWP fault: a pte_none()
+ * entry is not protected, so there is nothing for userspace to resolve, and
+ * the UFFDIO_WRITEPROTECT or UFFDIO_RWPROTECT unprotect which cleared it may
+ * already have been and gone without waking us.  Return false and the fault
+ * is retried.
  */
 static inline bool userfaultfd_must_wait(struct userfaultfd_ctx *ctx,
 					 struct vm_fault *vmf,
@@ -2719,7 +2720,7 @@ static inline bool userfaultfd_must_wait
 again:
 	_pmd = pmdp_get_lockless(pmd);
 	if (pmd_none(_pmd))
-		return !(reason & VM_UFFD_WP);
+		return !(reason & (VM_UFFD_WP | VM_UFFD_RWP));
 
 	/*
 	 * A race could arise which would result in a softleaf entry such as
@@ -2751,7 +2752,7 @@ again:
 	ret = true;
 	/* Entry is still missing, wait for userspace to resolve the fault. */
 	if (pte_none(ptent)) {
-		ret = !(reason & VM_UFFD_WP);
+		ret = !(reason & (VM_UFFD_WP | VM_UFFD_RWP));
 		goto out;
 	}
 	/* UFFD PTE markers require userspace to resolve the fault. */
_

