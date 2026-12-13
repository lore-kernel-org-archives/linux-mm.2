Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CC955606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 20:09:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=cuMVU2Vz
Received: by kanga.kvack.org (Postfix)
	id EA18B6B05B5; Sun, 13 Dec 2026 15:09:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DDD396B05B6; Sun, 13 Dec 2026 15:09:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CF3206B05B7; Sun, 13 Dec 2026 15:09:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 931976B05B4
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 15:09:49 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 06F4C1C24CE
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 20:09:44 +0000 (UTC)
X-FDA: 85540050288.02.0500809
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id 7693580002
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 20:09:42 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=cuMVU2Vz;
	dmarc=none;
	spf=pass (imf30.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797192582;
	b=PBex+9uQgT1lhBLYUfTQtUMvP0kjc9YqAundcyAEyxL1DUmTYKSI8hSSLK5mJjId+vwINU
	4Y8dj2XcxqBTZhwn1oJ1hS00sqx9yZpiFBJLZq7QCfolQeyNneq07wZYNxF9ZIMvyXLjJM
	aclURTKFNUcvvKsZxu3DKPmjWEq/ncA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797192582;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:in-reply-to:
	 references:references:dkim-signature;
	bh=qQuHA9DDcmrGmCBg/up83LhPovTw7cgH8dqhXc4sr2U=;
	b=luqvXc6PhPHEqqgngKagujGnWWs92kAZWCGnYkfL905ciEMhmO2vuspIKzKihIVkCv5BHZ
	cgH+w92UT9OZq5gPlKEf5yo2JxL3MRPSwXbOwx9fh6m6XBq1kI8lEOyVEAw7lV9g7n2inA
	N/umNUHVzGm9xJnKPXEbhwVyPGAc4MY=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=cuMVU2Vz;
	dmarc=none;
	spf=pass (imf30.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B890643CE6;
	Sun, 13 Dec 2026 20:09:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 879341F01563;
	Sun, 13 Dec 2026 20:09:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797192581;
	bh=qQuHA9DDcmrGmCBg/up83LhPovTw7cgH8dqhXc4sr2U=;
	h=Date:To:Cc:From:In-Reply-To:References:Subject;
	b=cuMVU2VzYe/D+ps8MubgimGWSgZkcHsbOsep21qA0w0feMmm+kKrAlmrhz+gFXIdb
	 beKiF+LKSii4SOo7sd85SAipOjtqjMTVh10PrfRVuMDbHdlVt5mwezyz5tUhz9rXgT
	 Q0dPkUsH9e+kwBcynUr5QJmdwX/w73FMDJ+b57hw=
Date: Sun, 13 Dec 2026 12:09:41 -0800
To: Mike Rapoport <rppt@kernel.org>
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>,
 Peter Xu <peterx@redhat.com>, David Hildenbrand <david@kernel.org>,
 Kiryl Shutsemau <kas@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 "Pavel V. Panteleev" <panteleev_p@mcst.ru>, Shuah Khan <shuah@kernel.org>,
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
From: Andrew Morton <akpm@linux-foundation.org>
Message-Id: <0fc41fa96449475ba93e5606298fa1a9.2@linux-foundation.org>
In-Reply-To: <0fc41fa96449475ba93e5606298fa1a9.0@linux-foundation.org>
References: <0fc41fa96449475ba93e5606298fa1a9.0@linux-foundation.org>
Subject: [PATCH 2/5] userfaultfd: don't wait on a missing entry for a write-protect fault
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: jxgas7c76imzdfpwgqi3oqbr9qjh9635
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 7693580002
X-HE-Tag: 1797192582-521815
X-HE-Meta: U2FsdGVkX19rH05mMn6EaBi7dZynkuSImn2U42gDZBlx6NT4vtnT669cIG9s0zNsYBt0WFTlccZAbRu87H7WLTjOD4IH1fhXfyqSYBeqTZUPT/fkRUY2C8iyJlETgfmwIeSbvhtOhG/IdHsWFnluW5YjhmoTcljOOUY+bnhvFrQJJlZsaDYoPiNtFuFKg4MG7UwxZFcbTK1QL0vNksPZ/PhtbMrAKHEq/NQOFLxFqV9CmVEtMTU65gr1jMiWcWSfIvwRiQYTUKpb9oBXgyaalQojOEGs2xSCIaxeX/kdXhm2LZZEul0oS226GBffzAoN9nCriDU0YjBzdMCE9Es35dbS0Pby1fYUtePKNZMzJHoBTrYIHZ6m9Q+tKiN11uR5R5eEwFRkEusM7Wwi0TaevTIvoeMQjpOEMdGzO2nHfdWOvWTmp3fPHWJPCbSsJyr0TFfG6hqJx8+l53rCZBiJac61kaJWfZeIc7FaAQn4TKid4VDNoePC59aJnXSYoDuRPc3KVgHHlQb/deOEPc1kt+4gFK5WJ5S2KpCrQIGu1iW5v4Uv9Idtx6thdJozjz0NLEb5i8R4FTk42+HkL7jZlrvUTVAhvSilr9adiCv1G53M5gX/aogq5XqqH7tT3nfG9zUHoUqVMS8wwbwLifUgafpz0W2gIsH2fduunmnyE0k/wkLPz6MR/uYRq2KxNYhWlbgOUezFGM0GKZsAQ82CIdctVO3ojziJYGPgetFfyhaqxW1v6ybJyadcyKgKlAnLTmWZVM6p2uUa4RxYlHpnnxRPXQ3G6k/mLMxoTZ2I5pcQ0n7CAK44FCrUCHVDwIzKG0rC3iuBL6O+M7X/NZNajPzIIYAX9X0t5TfnAxvpz3khuB2teLPTLwnmnQs7siYXiai0A/i5WyLjWzhl+bHnJruoeBsg4T47vhLHxx+gnckWF6U263xsL3/TmPG0eSq2F9tDkygvmMq5e5uOIwZ
 HEmCvw+M
 GdQRmVagBkB5I4zaBVVpb7e/VRD0QYlI9ziwAeTH5fVTuFmiECw6ADsQ2DC8lpA39/XeQhSgJ31A5Xb5qRlMKT8cAl48Lyu1K3vI9NTmGwCQfuMGZfRCasHE21a0CiQyGA25KdWn+7YTd8IR8LITyZqB/3HqG9+OrgQZMBgep+qRcxzEj3rssFC0+bb+3AII/4lnJOnoE4vuoeOqlUuWrlhRccEifeeu9k3b8lPEeTbbaKM9s9FYQCIy9XQ592wbTXTGouKmxf2ddKq7Jp4Gm2K1x8cWUgFgDlLINp50qLz275DdxzteLAZ93w2Mg/UgFChm7NtIPMANYpPufn4EiY6/ICdd2pM2f8ZcCQlZ60DmsZYPOQqfxOX+cvCbiEj+VeHj10KYAPqz/zges0KhHRDffyf9Is7hv8TN7cBQjowwYdzeW42YKUif5QMtjoQKcqGnwtFLsfyP+JAjwyS6S3O1X+Rqhyzm22RytSVHlyOA6DU2B5+P88jWUxTQ+5uYVw4pEKlGK/84/gVVBNGCP+kXKZ4QOKKexofOk58Js5JrNi+4Rt2JtbT6GNSqlK2wlL9bdSx0dICzzgg8q33R+UAA5m2zyccfIBlPYBWasb3iyRSCn3e7jDbyLd0B9Ha7L3umuUIkbokhsQEfeSPgFUvX7gA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

A thread which takes a userfaultfd write-protect fault can be left asleep
if the page is unmapped and then unprotected before the thread has put
itself on the wait queue:

  CPU0 (write fault)                   CPU1 (monitor)

  do_wp_page()
    userfaultfd_pte_wp() is true
    pte_unmap_unlock()
                                       madvise(MADV_DONTNEED)
                                         zap_pte_range()
                                           the PTE is now none
                                       userfaultfd_writeprotect()
                                         mwriteprotect_range()
                                           nothing to unprotect
                                         wake_userfault()
                                           CPU0 is not queued yet
    handle_userfault(vmf, VM_UFFD_WP)
      __add_wait_queue()
      userfaultfd_must_wait()
        pte_none(ptent): return true
      schedule()

userfaultfd_must_wait() is there to catch a wakeup which came before
__add_wait_queue(), but for pte_none() it returns true whatever the fault
was.  That is right for VM_UFFD_MISSING and VM_UFFD_MINOR faults, which
wait for userspace to fill in the PTE.  It is wrong for VM_UFFD_WP: a none
PTE is not write-protected and the wakeup has been and gone.  CPU0 sleeps
until it gets a signal or the monitor wakes that address again, which a
monitor that never reads fault messages won't do.

Return false there for VM_UFFD_WP, so that the fault is retried on the
missing entry.  Do the same for pmd_none() and for huge_pte_none() in
userfaultfd_huge_must_wait(), which wp_huge_pmd() and hugetlb_fault()
reach the same way.  A write-protected unpopulated PTE holds a marker,
and pte_is_uffd_marker() still waits for that.

A none PTE can also be seen briefly while change_protection() updates it.
The fault is then retried and sees the updated PTE.

CPU1 has to do all this between CPU0's pte_unmap_unlock() and
userfaultfd_must_wait(), so it is rare.  It was found by reading the
code and has only been reproduced with a delay added there.

Fixes: 63b2d4174c4a ("userfaultfd: wp: add the writeprotect API to userfaultfd ioctl")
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
Testing:

To hit the window reliably, a test-only 2 second delay was added
between dropping the fault locks and calling handle_userfault() in
do_wp_page(), wp_huge_pmd() and hugetlb_fault().  One thread writes a
populated, write-protected page.  During the delay another thread does
MADV_DONTNEED on it and then unprotects it with UFFDIO_WRITEPROTECT.
Nothing reads fault messages.

                              without patch   with patch
  anon pte, do_wp_page        3/3 hung        3/3 completed
  THP pmd, wp_huge_pmd        3/3 hung        3/3 completed
  hugetlb                     3/3 hung        3/3 completed
  shmem pte, do_wp_page       3/3 hung        3/3 completed
  THP split in the window     3/3 hung        3/3 completed

With the patch the write completes right after the delay and the
written value is seen.  UFFDIO_WRITEPROTECT_MODE_DONTWAKE, or migrating
the page with move_pages() first, changes nothing.  Without the delay
no hang was seen in 4.6 million writes, with or without the patch.

Faults which should still wait do so with the patch, and their messages
are delivered:

- region also registered MISSING or MINOR: the retried fault blocks as
  a missing or minor fault (pte, pmd, shmem, hugetlb)
- MADV_DONTNEED with no unprotect on shmem and hugetlb, where the
  re-check finds a write-protect marker
- UFFDIO_REGISTER_MODE_RWP read and write faults, with MADV_DONTNEED
  before the access or while blocked: same with and without the patch

A monitor which does read messages no longer gets a write-protect
message for the missing entry.

A write-protect fault loop which takes the re-check on every fault showed
no performance difference (medians of six 20 second runs: 84895 faults/sec
without the patch, 83629 with it).

 mm/userfaultfd.c |   13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

--- a/mm/userfaultfd.c~userfaultfd-dont-wait-on-a-missing-entry-for-a-write-protect-fault
+++ a/mm/userfaultfd.c
@@ -2639,7 +2639,7 @@ static inline bool userfaultfd_huge_must
 
 	/* Entry is still missing, wait for userspace to resolve the fault. */
 	if (huge_pte_none(pte))
-		return true;
+		return !(reason & VM_UFFD_WP);
 	/* UFFD PTE markers require userspace to resolve the fault. */
 	if (pte_is_uffd_marker(pte))
 		return true;
@@ -2684,6 +2684,11 @@ static inline bool userfaultfd_huge_must
  * userfault that has already been resolved, if userfaultfd_read_iter and
  * UFFDIO_COPY|ZEROPAGE are being run simultaneously on two different
  * threads.
+ *
+ * A pte_none() entry means wait, except for a write-protect fault: a pte_none()
+ * entry is not write-protected, so there is nothing for userspace to resolve,
+ * and the UFFDIO_WRITEPROTECT unprotect which cleared it may already have
+ * been and gone without waking us.  Return false and the fault is retried.
  */
 static inline bool userfaultfd_must_wait(struct userfaultfd_ctx *ctx,
 					 struct vm_fault *vmf,
@@ -2714,7 +2719,7 @@ static inline bool userfaultfd_must_wait
 again:
 	_pmd = pmdp_get_lockless(pmd);
 	if (pmd_none(_pmd))
-		return true;
+		return !(reason & VM_UFFD_WP);
 
 	/*
 	 * A race could arise which would result in a softleaf entry such as
@@ -2745,8 +2750,10 @@ again:
 
 	ret = true;
 	/* Entry is still missing, wait for userspace to resolve the fault. */
-	if (pte_none(ptent))
+	if (pte_none(ptent)) {
+		ret = !(reason & VM_UFFD_WP);
 		goto out;
+	}
 	/* UFFD PTE markers require userspace to resolve the fault. */
 	if (pte_is_uffd_marker(ptent))
 		goto out;
_

