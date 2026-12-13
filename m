Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 44800606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 20:09:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=n25wp74Y
Received: by kanga.kvack.org (Postfix)
	id 63D2A6B05B1; Sun, 13 Dec 2026 15:09:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6154C6B05B2; Sun, 13 Dec 2026 15:09:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 504AB6B05B3; Sun, 13 Dec 2026 15:09:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 26D156B05B1
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 15:09:42 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 972224014A
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 20:09:41 +0000 (UTC)
X-FDA: 85540050162.04.4026638
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id 029C880005
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 20:09:39 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=n25wp74Y;
	spf=pass (imf30.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797192580;
	b=mZD/Ex/VNcQzCSQ6ri6Nyg2QuEgCghHkRE3RlaiNO3O7Q8yMfF4gvp/GUzf20880sciY+4
	PsE+bBwnJrkIYzQ9McjskSKuehY/7vGYrAsFVnp5x7qjlnGV3MCuqkNY/nAVYR4NteSzH6
	7NwknosKz7A7GCBGzyiLWY12XrweRU4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797192580;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:in-reply-to:
	 references:references:dkim-signature;
	bh=8D7q8cNj6s636pupuQIQhW43jLzOzyeONGtg+Z+n9J0=;
	b=lv66e/rmitO8AgBGDDpDTATHcsiXqC+0HLZQQrmiNXtDlgPeC3IROaJGXaPO9UMCWMYvc6
	kIxL02nFwrgUBfF2q76/0CMOeZswDX+PstcCKSADEKqolW8Cq6x3QqkGbo/KbtliWwnyAB
	Q2PTBa6QEGs757GvYgu0xmF4mp1JIwo=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=n25wp74Y;
	spf=pass (imf30.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 188CF41162;
	Sun, 13 Dec 2026 20:09:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC97E1F00936;
	Sun, 13 Dec 2026 20:09:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797192579;
	bh=8D7q8cNj6s636pupuQIQhW43jLzOzyeONGtg+Z+n9J0=;
	h=Date:To:Cc:From:In-Reply-To:References:Subject;
	b=n25wp74Ypnn9fNBkvDurBkw9z8s3ICdvpSZyUNlgp2LQ4AX58n4zvIpeHw2qVgdaQ
	 /10vdCLhEnjQRYlM5CVz82oE0zEorsTf/T0szeSz3rgVoYXs6Mljy7vmqqXU/INiRt
	 /Pl0aUP9azJVdV3bE1DRanp/2pDs/1Ta8q26E+xY=
Date: Sun, 13 Dec 2026 12:09:38 -0800
To: Mike Rapoport <rppt@kernel.org>
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>,
 "Pavel V. Panteleev" <panteleev_p@mcst.ru>, Peter Xu <peterx@redhat.com>,
 David Hildenbrand <david@kernel.org>, Kiryl Shutsemau <kas@kernel.org>,
 Lorenzo Stoakes <ljs@kernel.org>, Shuah Khan <shuah@kernel.org>,
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
From: Andrew Morton <akpm@linux-foundation.org>
Message-Id: <0fc41fa96449475ba93e5606298fa1a9.1@linux-foundation.org>
In-Reply-To: <0fc41fa96449475ba93e5606298fa1a9.0@linux-foundation.org>
References: <0fc41fa96449475ba93e5606298fa1a9.0@linux-foundation.org>
Subject: [PATCH 1/5] userfaultfd: fix lost wakeup after UFFDIO_WRITEPROTECT unprotect
X-Stat-Signature: afbop7gfnangmrsj6433fr9pdy84374f
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 029C880005
X-Rspamd-Server: rspam01
X-HE-Tag: 1797192579-811093
X-HE-Meta: U2FsdGVkX1/ggiMwlzAWLD9i1uBnasM5+RiCYjZX8Go/54GiZzS3Ke2rSjHFqjh/mpZF3aKNQKZB2TLe4cbN+SNQmmYsMkdM+51DwykQPeFByBC5UeJ+txDDKmWZL8r3hQIVlYec5YeSQJLHiVTXXzVi1L/1+mEYK6VJoXy/KYQDAEWTKTzegFeOa50jAiRAiinYmV18NnQIfgBZnZjbisfem1WlTyZxqI6P1Zwn8b1j6LpyRiJGfPo0QkyTAedjLorVvKETU+Us/Mok09BlHPXrPO+1oF2S95keIw24S1oW2ufXlc38vI+8hXqsiZ6ApvNJJiB07h4G4JIzOkrlKrnBm5qfYHu/DZC5M9TY9YiV9W6sAZLRXfhg7UDkgQjCvdJyR0i/uWv0VhKx6dI6eal6yBBFhghbfhYBAQ1uygiD9sKONDAfeAyPXXQlbL54/uk9cnW4GiiGAbTkt4L7cc9T34XRrutvzOEH389/72JXQc+MNwV4usaeHKLr8xw0t8bbKw6jvr2fOSFf/7vYVA+iQKCp6JlTYe/5g/06Bl78Fkmdwo2/1dB0HIGDdY7G0o9eMKsinRgdLeun9fBjwzaiygZNNIPjY3W9Ln2q70z4K2OHlmzDwbARKMhyecq0CaUsWj0ztUQ7Un4k6rjRRLz1aWLQwoYEpg9+g3Z2cpiSTG+wjEGafZXS6X60LEgZvwOp0rGzzP6lElW6bM/zH6IZMkPGo+ZE2B/wSprLOezESo+zFe/HRUNG5P7wURAnn21Vgp4ifjS/y9GgRQkUyYsh2qAtIb7E5fPf4LfA+4QKkcw3JKnkZL1vRs+5TCK0GFu4o725DxU+mLtM6sbZxlrqTmLKjoq8vOCFRHkFJRgVx9um6TS3N0e5ITni7sHGlRsRohwWRk5wIbOVXV14qM/kOw7WdLiggWGdraBa6NsLAPXTmW4vh/BRee32QtI1Cyno/InWVXadr0iEwFR
 1y5TjGR0
 Ji3LxEoErJfjdZawoW3o8H8Lmwsv2Skl3Q8MIR5Y+IiwHAqbXSqhMCF8w3wpUc9d4daKNMnD5V2g8OWSt7mkFgqapCEK+viGhKC4ebFhe2uFXv8UWK6NZEmuGwRuDMEoGmGXFycHE+DvDHdpz6NAIgKlYovJBV123lTTsEk7yGuBqIhz92VyayJmsupp8g5UIww56jixSmWHtzh3406MdMCfLo41/pil7aVTQ8B3ZC04g51szihC8No8w2+OWh6uJhi1P67eGoqSMvHs81pNIySD5qY5ZRk8hM4NdATGdH06qtSTAvd2Oju+1TlAJ3CcUhBURTTWMf1cSRpa1aC6NMjNzfIS+imPg9bLs0znxyNxjAQKYP6bjT7dOnyn+Pz+/8X5QkMtqoBPQ9iDue0JZSmz4l6wci9LA/05OXf1tNFtAGgCAIbCVuf3QOz2dbww64Z+rOD6GF7vKaL+0v1kSQBj5KMh/4+PmScLsL5RnVPHLyvDMto9A/p3MQmk1ao1EosM8zqL2ZWODgCfsIIOZon6Ea3N3ZAD1HNLG4IQIz8cH/QljYgUXUKE8Tx9Oygc5CfdzE+m9SoUjaz/iWvwH6xtS/SNc+IvXu5PvyxnyxQyc/PRbR7zux9/i6nvXbkHWjlVH9uzxWw9tGO9yF6AYeF+UHm0K0b+AgeJm
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

A thread which takes a userfaultfd write-protect fault can be left asleep
after UFFDIO_WRITEPROTECT has unprotected the page.  It sleeps until a
signal arrives or that address is unprotected or UFFDIO_WAKEd again.  A
monitor which only protects and unprotects, and never reads fault
messages, never wakes it.

	fault				UFFDIO_WRITEPROTECT, unprotect
	do_wp_page()
	  sees the uffd bit
	  drops the page table lock
					change_protection()
					  clears the uffd bit
					  leaves the write bit clear
					wake_userfault()
					  nobody is queued
	handle_userfault()
	  queues on fault_pending_wqh
	  userfaultfd_must_wait()
	    !pte_write(), so wait

Unprotect leaves the write bit clear when a write must still fault: a
page which has to be copied, a clean PTE in a shared mapping, and any
hugetlb page.  Before v6.3 unprotect never set the write bit in a private
mapping, so there every anonymous page is affected.

userfaultfd_must_wait() and userfaultfd_huge_must_wait() re-check the
page table after queueing, but they test the write bit.  Test the uffd
bit instead, as do_wp_page(), wp_huge_pmd() and hugetlb_fault() do before
calling handle_userfault().

Fixes: 63b2d4174c4a ("userfaultfd: wp: add the writeprotect API to userfaultfd ioctl")
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Pavel V. Panteleev <panteleev_p@mcst.ru>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Peter Xu <peterx@redhat.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: Kiryl Shutsemau <kas@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Shuah Khan <shuah@kernel.org>
Cc: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
---
Testing (x86_64 KVM guest, 7.4-rc6 based mm tree, with and without
this patch):

To hit the window reliably, a test-only 2 second delay was added between
dropping the fault locks and calling handle_userfault() in do_wp_page(),
wp_huge_pmd() and hugetlb_fault().  The test registers a region with
UFFDIO_REGISTER_MODE_WP, write-protects it and forks so the page is shared
copy-on-write.  One thread writes the page.  Another thread unprotects it
800ms later with UFFDIO_WRITEPROTECT (wake enabled) and never reads fault
messages.

                        without patch   with patch
  anon pte, do_wp_page  3/3 hung        3/3 completed
  THP pmd, wp_huge_pmd  3/3 hung        3/3 completed
  hugetlb               3/3 hung        3/3 completed

With the patch the write completes right after the delay and the written
value is seen.  The THP stayed a single huge pmd on every run.

Without the delay, 48 threads racing copy-on-write writes against
unprotect on an otherwise idle 64 CPU guest lost the wakeup 57 times in
2.29 million writes without the patch (about 1 in 40,000), and never in
2.68 million writes with it.

uffd-unit-tests (122/122) and uffd-stress on anon, shmem and hugetlb
pass with and without the patch, with KASAN and lockdep enabled and no
reports.

A write-protect fault loop which takes the re-check on every fault
showed no performance difference: medians of five 20 second runs were
83480 faults/sec without the patch and 83476 with it.

 mm/userfaultfd.c |   10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

--- a/mm/userfaultfd.c~userfaultfd-fix-lost-wakeup-after-uffdio_writeprotect-unprotect
+++ a/mm/userfaultfd.c
@@ -2646,7 +2646,7 @@ static inline bool userfaultfd_huge_must
 	/*
 	 * Concurrent migration may have replaced the present PTE with a
 	 * non-marker swap entry between fault delivery and this lockless
-	 * re-check. huge_pte_write() on a swap entry decodes random offset
+	 * re-check. huge_pte_uffd() on a swap entry decodes random offset
 	 * bits, so gate it on pte_present(). The migration completion path
 	 * will re-deliver the fault if it still needs userspace.
 	 */
@@ -2656,7 +2656,7 @@ static inline bool userfaultfd_huge_must
 	 * If VMA has UFFD WP faults enabled and WP fault, wait for userspace to
 	 * resolve the fault.
 	 */
-	if (!huge_pte_write(pte) && (reason & VM_UFFD_WP))
+	if (huge_pte_uffd(pte) && (reason & VM_UFFD_WP))
 		return true;
 	/*
 	 * PTE is still RW-protected (protnone with uffd bit), wait for
@@ -2725,7 +2725,7 @@ again:
 		return false;
 
 	if (pmd_trans_huge(_pmd)) {
-		if (!pmd_write(_pmd) && (reason & VM_UFFD_WP))
+		if (pmd_uffd(_pmd) && (reason & VM_UFFD_WP))
 			return true;
 		if (pmd_protnone(_pmd) && pmd_uffd(_pmd) &&
 		    (reason & VM_UFFD_RWP))
@@ -2753,7 +2753,7 @@ again:
 	/*
 	 * Concurrent swap-out / migration may have replaced the present PTE
 	 * with a non-marker swap entry between fault delivery and this
-	 * lockless re-check. pte_write() on a swap entry decodes random
+	 * lockless re-check. pte_uffd() on a swap entry decodes random
 	 * offset bits, so gate it on pte_present(). The page-in path will
 	 * re-deliver the fault if it still needs userspace.
 	 */
@@ -2765,7 +2765,7 @@ again:
 	 * If VMA has UFFD WP faults enabled and WP fault, wait for userspace to
 	 * resolve the fault.
 	 */
-	if (!pte_write(ptent) && (reason & VM_UFFD_WP))
+	if (pte_uffd(ptent) && (reason & VM_UFFD_WP))
 		goto out;
 	/*
 	 * PTE is still RW-protected (protnone with uffd bit), wait for
_

