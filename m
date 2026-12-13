Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3A5E6606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 20:10:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=PrEr78C2
Received: by kanga.kvack.org (Postfix)
	id A0DC76B05B6; Sun, 13 Dec 2026 15:09:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9E5BE6B05B7; Sun, 13 Dec 2026 15:09:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8FC526B05B8; Sun, 13 Dec 2026 15:09:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 5F73B6B05B6
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 15:09:52 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id CD274A0171
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 20:09:51 +0000 (UTC)
X-FDA: 85540050582.04.E5F0C03
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id 53E3220005
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 20:09:50 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=PrEr78C2;
	dmarc=none;
	spf=pass (imf03.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797192590;
	b=EG+OJhngHpQeQVbzf4x9UxiLNPbEqELfmQslM6X+fUCz1HL/iVZHvixPoakv3JbsAQRSFb
	65OX+HnwjF6DfgVo8Egs+AC5pVRUeOu/PAC6H6A8JY2pN/RjwiglzK3ZZFw4o56D43p6Ku
	YqLM2czITNyZEtV+CWSpqMV8bvar9LI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797192590;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:in-reply-to:
	 references:references:dkim-signature;
	bh=bM1Kh4DXw4/1lhN/8JbqvhdROhZJHp9CortTrn/I4Tg=;
	b=rLPqY7BuBqALJz1vmU2Kf4a/xh+FSdL5CtnNC3W1jwZY3rko0wSMUXEtslPzjUS+x+xAZQ
	6ZxYC74lJ5S0PP1TXwVxw2NkRDQC3NWZnOFySwkcZmq0XkfamqFd22j2XjDeiIRP5tqZd6
	tKfE3aKoF43SkvpU8ZV8W7AzrZmXycI=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=PrEr78C2;
	dmarc=none;
	spf=pass (imf03.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A654541142;
	Sun, 13 Dec 2026 20:09:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 732D81F01568;
	Sun, 13 Dec 2026 20:09:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797192589;
	bh=bM1Kh4DXw4/1lhN/8JbqvhdROhZJHp9CortTrn/I4Tg=;
	h=Date:To:Cc:From:In-Reply-To:References:Subject;
	b=PrEr78C22XBtkhsFqC6RWHY6lO8nvxZWfVP/D36ePp+gmVO+hQw0IqLyUbsCuvqHe
	 wBT+/UDfoP2Hz5zto+M1IAMoSlojs4OAfWlXYH4jGyy9mZkABBty11xXF5dtUnuFpz
	 eIJmoTDLMmmUmH63PMTjFH0M8C3hFN0tyVNB+wa8=
Date: Sun, 13 Dec 2026 12:09:49 -0800
To: Mike Rapoport <rppt@kernel.org>
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>,
 Peter Xu <peterx@redhat.com>, David Hildenbrand <david@kernel.org>,
 Kiryl Shutsemau <kas@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 "Pavel V. Panteleev" <panteleev_p@mcst.ru>, Shuah Khan <shuah@kernel.org>,
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
From: Andrew Morton <akpm@linux-foundation.org>
Message-Id: <0fc41fa96449475ba93e5606298fa1a9.5@linux-foundation.org>
In-Reply-To: <0fc41fa96449475ba93e5606298fa1a9.0@linux-foundation.org>
References: <0fc41fa96449475ba93e5606298fa1a9.0@linux-foundation.org>
Subject: [PATCH 5/5] userfaultfd: let UFFDIO_ZEROPAGE fill a uffd-wp marker
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: sttayhzf9snx7inius5bcehthbbs3pho
X-Rspamd-Queue-Id: 53E3220005
X-HE-Tag: 1797192590-13572
X-HE-Meta: U2FsdGVkX1/XB26IfJJZn8+KSalbqBMy4jaOjHLmV5WHxJ7dKWVePyvt7ZLvjHHCOzF/oTRnh00CBUDh/9JGD6V3tiBw6adzuWazwJpv3mxkfedR8EvSYFTkfnwGJURkuBksTdztw8ocKxV2gAEJVdekyN3SyjchfcUS7F+LAktwD0RuPLCgBCGANy9B/wwUgGcGBe8rN6nHdY9BEcm8qTGeY82MBi57JAFVkJSWa3+d7mIo2+cxjLx3/noY2cEWiIg0R6IEoriU26x0v0xouzfqg5kwIDlHefrGvJmYmKXNYXCtMxA/hdqfVYzSP4QkyUjoSaQp2PGSb/aLnU1QFDUQwSIUONNnScCDeOp05yUjPjrE1Jb3uK6ybMgbWIIhcNIJPnTSC5c5T02drGU3tKPHszZjcGLWs47Tjqzr0yDF6TadfMAqCwMSTpj7XC+9qsCpoIeynCxmnUzcRnVFAwoPHQkVZ/mf/khuUzh8syNT4UJjwl0r+5Z1blWk93mNhBPN63jpFz1vKkGZsPjyXcwYKHTU3ecFVNpWNpr119SSBkAcgH7uN7KXOPO8/mA1ZkVW2faLenEl+vIHxI5azlxMKarptjW623zkX62VerCDZruML0vOQ2HXsu2j/car93egFccZ6UZs9qJc9TboINAvZ57VfnUpUsxb88ZaTUFPXf4hNPNhPJemfYS4L68cd36rIUPX1GqkX1OhLTlhv8TejsJeCDh2oE0HfrHTlbdynXQHRYHutFzYS/i+bbigKbWATOT9WuWD84GnwfEut4hG2zyXG0Zxqw39uhoTlHQT7132Z0EusVIJgYG8eHW/7r5QAZI332rwP1cA0X5CsgE7ENGXpbosAY+G7IBvsfVqb5SsNSIsn7B/oLWoQjEYMflFCUTtl589MbFn4IKQ8/dlDd7otpqryQ/xOFPoQ2pgSAztlklbQ1Obt/fqWecMkECt6En+Gk3GqbVirw0
 uEO4xUiT
 j8b2khaSMnDGQUzFPthNR2OIK9JpgbcZZS7E0+g6tfAcJQwoss6F5OzK+r0P79gL083uOOHiQnhGzE3/Nn0z6G8ZYn9Nm0UgcRMB/giTKmNjteVpQr9IDtxEgr6964M9qGs/9keJZgntGCP8UM92jhIMatJffN58Bu9VCRmM4S8m4I/F/s42899iHwavTLkbFF5zdhikp6x0igKn3cBRRfOxtu4gO8aF9Pa9bZeonKqYuklHqkgz9OzB3Lhu7GFzPOYJeuLLfQo3FJxZH2g/bCnQOf5qtuEtWXz1f5R/dTUpb8vFRdzSUkoIRKqnmQx0HMCgFti8MZ06J+ums70HQHo7Y7vS31JWA6jN27dU/OLZRFgt57BEXOwShqitf5fBAOA98pPX1Yv6T95tr0s0uPQuJhfgdWghkmTN0N7+J3q+9q9lghKHWiX89P0hqaAQjaFe3vogZXOpJlmV4dN9FeFcGfQjm6uPSmtWKsMfPq2opRiBANC0h2o2LQljT9983SUdLfi56/XtHZxYhAbCrpqtyZVNKoBr2N8SVKwv6KJL/RMuvM9YY3FIZ+T5gbasXfcYxsbWJTUA0D4YbN5HKCpFU8IbbSV9Pt5ISXBrlvOEvvZj98m3Mm6EhNIompBgCBxdzydhaJaUThNxxkYGmUioq8REq4t3wKhRN
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

UFFDIO_ZEROPAGE fails with -EEXIST on an address whose missing fault it is
meant to resolve, when a uffd-wp marker sits in the PTE.  The faulting
thread is not woken.  A monitor which takes -EEXIST to mean "already
filled" and does UFFDIO_WAKE sends the thread round the same fault
forever.

That happens for a range registered MISSING|WP in two cases:

- a MAP_PRIVATE shmem or file mapping: UFFDIO_WRITEPROTECT on a none
  PTE installs a marker, and UFFDIO_ZEROPAGE on a private mapping goes
  to mfill_atomic_pte_zeropage()

- an anonymous mapping with UFFD_FEATURE_WP_UNPOPULATED

A read of the marked address goes handle_pte_marker() -> do_pte_missing()
and reports a VM_UFFD_MISSING fault.  mfill_atomic_pte_zeropage() then
refuses anything but pte_none().  mfill_atomic_install_pte(), which
UFFDIO_COPY uses, already accepts a marker for this reason.

Then userfaultfd(2) manpage tells users that with
UFFDIO_REGISTER_MODE_MISSING the faulting thread stays stopped until the
fault is resolved by either UFFDIO_COPY or UFFDIO_ZEROPAGE.  The kernel
does report a missing fault on an address which holds a uffd-wp marker,
and UFFDIO_COPY resolves it, but UFFDIO_ZEROPAGE fails with -EEXIST and
leaves the thread stopped.

Accept a uffd-wp marker in mfill_atomic_pte_zeropage() too, and keep the
write protection it held on the zero page PTE, as do_anonymous_page()
does, so a later write is still reported.  Test pte_none() first, so
the common case does not pay for decoding a marker.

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

A thread reads an address holding a uffd-wp marker in a range registered
MISSING|WP.  The monitor answers each MISSING fault with UFFDIO_ZEROPAGE
and wakes the thread on -EEXIST.

                                without patch       with patch
  MAP_PRIVATE memfd             3/3 never complete  3/3 completed
  MAP_PRIVATE tmpfs file        3/3 never complete  3/3 completed
  anon, WP_UNPOPULATED          3/3 never complete  3/3 completed

Without the patch the monitor saw about 100,000 MISSING faults and
-EEXIST returns in 3 seconds.  With it the first UFFDIO_ZEROPAGE
succeeds, the read returns zero, the PTE maps the zero page with the
uffd-wp bit set, and a later write raises one write-protect fault.

Unchanged with the patch: DONTWAKE is honoured, hugetlb still gets
-EINVAL, and present, poison, guard and swap entries still get -EEXIST.
UFFDIO_ZEROPAGE holding the page table lock serializes correctly against
UFFDIO_WRITEPROTECT and a read fault on the same page.

uffd-unit-tests, uffd-stress and uffd-wp-mremap pass with and without the
patch, with KASAN and lockdep enabled and no reports.

UFFDIO_ZEROPAGE over 256MB of none PTEs, medians of ten 20 second runs:
27.30ns/page without the patch, 27.50ns/page with it (ranges 27.2-27.7
and 27.4-27.9).

 mm/userfaultfd.c |   12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

--- a/mm/userfaultfd.c~userfaultfd-let-uffdio_zeropage-fill-a-uffd-wp-marker
+++ a/mm/userfaultfd.c
@@ -618,7 +618,7 @@ static int mfill_atomic_pte_zeropage(str
 	struct vm_area_struct *dst_vma = state->vma;
 	unsigned long dst_addr = state->dst_addr;
 	pmd_t *dst_pmd = state->pmd;
-	pte_t _dst_pte, *dst_pte;
+	pte_t _dst_pte, *dst_pte, dst_ptep;
 	spinlock_t *ptl;
 	int ret;
 
@@ -637,8 +637,14 @@ static int mfill_atomic_pte_zeropage(str
 		goto out_unlock;
 	}
 	ret = -EEXIST;
-	if (!pte_none(ptep_get(dst_pte)))
-		goto out_unlock;
+	dst_ptep = ptep_get(dst_pte);
+	/* A uffd-wp marker holds no data, only the protection: keep that */
+	if (unlikely(!pte_none(dst_ptep))) {
+		if (pte_is_uffd_wp_marker(dst_ptep))
+			_dst_pte = pte_mkuffd(_dst_pte);
+		else
+			goto out_unlock;
+	}
 	set_pte_at(dst_vma->vm_mm, dst_addr, dst_pte, _dst_pte);
 	/* No need to invalidate - it was non-present before */
 	update_mmu_cache(dst_vma, dst_addr, dst_pte);
_

