Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 03B86606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 20:17:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n24Nojhx
Received: by kanga.kvack.org (Postfix)
	id 113336B05C5; Mon, 14 Dec 2026 15:17:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0C25C6B05C6; Mon, 14 Dec 2026 15:17:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EF3AB6B05C7; Mon, 14 Dec 2026 15:17:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C54716B05C5
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:17:01 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 4E10840521
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:17:01 +0000 (UTC)
X-FDA: 85543697442.13.C939BF5
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf23.hostedemail.com (Postfix) with ESMTP id 724B514000B
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:16:59 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=n24Nojhx;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797279419;
	b=Pc1SPo4Z6msidPuZWg1jo0fu3xcJk0gtiLVAq/z1efYrn52ltQSBRue5x/KFhA3OrKo/GZ
	v1s4iGAmz8zq2DbtntPJNYGX88pZJ9iyiRtJIrg0l+GcPM3hbvY/y9c6Hk4mjb586CONQ0
	QqsdemQjeJJb/akJl89QdmkTLCC5iYc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797279419;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NQRj4SXV+WCVB3dwUb25Do5w54WPiQywz5OiCzVDuX8=;
	b=SO+muTWOScQdFGD+0VSa0oAncxp8SePN7HpP8SogT4aKXlEg50gcPhhifjNCVw6958bVut
	M71GmnfcxKLuKmIRwjXtOAuE6BNih4k0KnETNPmvZwTEDvprksOmxLxfM0+Jj6kQJpms8O
	oSO5yYsaArMkYOdVRb8DKy5kXJF9d+o=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=n24Nojhx;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 07F6960F0A;
	Mon, 14 Dec 2026 20:16:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 247081F00936;
	Mon, 14 Dec 2026 20:16:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797279418;
	bh=NQRj4SXV+WCVB3dwUb25Do5w54WPiQywz5OiCzVDuX8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=n24Nojhx7rTZWelHiPylfrLy0zvSJtdTswh7X10PQJsxBLFeYOot7xwTqAd2naXEh
	 I5OGgKVJiYyENDTabMv7zXgxKvwQC0vn6TK9jw0N9o3QQu7PudyjMbmHKA5c41/jhc
	 gMjCyA+DsvxdJwF7yxSiujB8cTaUswOIsnSJ5FlQj2MxDbaXkFgOLTBFeayMDtmTsH
	 XuVi54jokjtKlWSuIkp7sWdYuty1/CG4lVW70O6AJw0aRmDRiV/lXVN3USSfAe5FDz
	 El9IOcetZorf4f8pUK53LdgstSeJJrepz7sWpFz3fbKtJBCZgNv5nrEL2gDUPgcv6K
	 hm7bjGPp0FuCA==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Mon, 14 Dec 2026 21:16:34 +0100
Subject: [PATCH 3/3] mm/hugetlb: don't map page cache folios beyond EOF
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-hugetlb_private_truncate-v1-3-15536421e57f@kernel.org>
References: <20261214-hugetlb_private_truncate-v1-0-15536421e57f@kernel.org>
In-Reply-To: <20261214-hugetlb_private_truncate-v1-0-15536421e57f@kernel.org>
To: Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Andrew Morton <akpm@linux-foundation.org>, Lorenzo Stoakes <ljs@kernel.org>, 
 Rik van Riel <riel@surriel.com>, "Liam R. Howlett" <liam@infradead.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
 Jann Horn <jannh@google.com>, Lance Yang <lance.yang@linux.dev>
Cc: linux-mm@kvack.org, Chris Mason <mason@kernel.org>, 
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, 
 David Carlier <devnexen@gmail.com>, Jin Huang <studyjinhuang@gmail.com>, 
 Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, 
 Axel Rasmussen <axelrasmussen@google.com>, 
 "David Hildenbrand (Arm)" <david@kernel.org>, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5075; i=david@kernel.org;
 h=from:subject:message-id; bh=hT3IBOmXpdXH/2fiEsoOvvxxxv6/zewVZf8+/IxlqQI=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIV/JYt/7m+437J0i3qD6s08vt39rGoHjGv7+Uzb2b1z
 L3/3L68o5SFQYyDQVZMkSUo+L7By5fraqvd+Jhh5rAygQxh4OIUgIm8vMLIsIfH9MbfYA/NP7N9
 BC2PTEkIs3D55Rfw1JGR+Vn02qmrbzD8j4vnYfsurPhkTgAHX0HbD/Pz8o0//W9PDmb1NRFd+GA
 DNwA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Stat-Signature: 85iooa4fzqnp4qai8hoetz94p9479mbn
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 724B514000B
X-HE-Tag: 1797279419-947272
X-HE-Meta: U2FsdGVkX19BVRFrP6y3TegXq0c4p7DrvBjKPFZVVTnuMXFNPZF5ATzpjQsS8A+wZCj59xjuKbPVPv+W+9GK8XMDJMCMQvyGwc62GqlhyaY03b5AuGNxXfh18kS1XmFrGyoKeXDknco5ip0HVND2hG8J22WeYuUgSQvZSjjxhRoHkg72S9pDIMiNoKFjr7qz+XSwiRedZ2Bi4NtJL/mQOI1PL99PRnq62374Ddm0mvDGn9SGKM6GlG3xQvgP1GtrIMEasAF5gvK89Mpo6T9IWTsdJkcinfTPkCAay0WObYa4wlQ3uqsyHVB1aRblpBiP+58orCrWWiuAeL9n0H6WCH+S5RxG6Pgm+bmTUBxVqxPM9+5SY/SqUSOT4QmVEiHWBCl2Yd40Y44+nYErEhpOOhkNEkLIrKxhEOJjP845U54yrHuBFa4P3X4SaXN/9paLNSSF6FaVRKz43xWWt7zEKhrQTwNE+f9AGPx64izg6XLxRAC9Bzc2scLOdO0EdVly4MIvhrM3ClSN246LAg+qCkNeVKD5nkmxTTHD6eFOolmem+UWjhHYTixG6UbCqMOQY6XRogGvON3keq2y9hQaNryEqy0a7q2P2lmwR3OyAba/6WwrFYNVAywpUJ08FECkQKqvCuxWd7yLIuIjfq4o0bE8dSv4/2Ky9qd8CJXmytYvAnubNkL4sBMn2sAE1Px5OCbzGyktmOLzIut9idTBDj80l+ZrcMCQUvsuFts9W/GcNIOumSTzcDWndvY3G4k0SbwmJ5CzfVonUWt737cf2fxniLNmIe1fduIWJ4UmtNxTefarBmd2IKjMfMocS21MznOCqZqLVPobxvgwPQPs+Aa31i/h8aokYmRxmt6AEt4YgYF3JXqfugEyR8ntAxem6tJrONscy+ZMcs2zkFWXB32gBibwZNVNMFKptKI31IKpXVGrJ3dAq8YdOA3zDJaXeyQe2gOEw294QEwsEAp
 NVyJbC3b
 YRhfp0xToyoxB78Xek2CLkEKo28bLYM+CTInH6Jz25v0PyKVVLiPpY02ixmUrdJ5UeMTjy6aZg1DaN4fRVxaF1Zm1NJbTKrX5fkONTK9JqKFAQh6piOePGe0pco5lGA2vro6tWzO2iOu5krujEmFjqdDPcc/sJdERjXzu7lVHFo38H0enkKiaDORyRnMqzaQGf8z6cvG4Ewqku+sYY/CpCNL7saHPqvNMCkCGihxX1Pz+//uzKpNGsdRhSlbw6uA7sdRlfvEdtlvw69BZC6KWV4iM/Zk6WqlKqOFvaOTHJXl7oRRJYij1c2BFydxX4o+uz9xpGdwuJGSnr7xq4vWm9ljZyjoIwwHve/iCDxSJ+cg9/U8MU4OvfwSJY+Megz/HzJ9O6Lpx6a8Kt7SX1NY0m5o9ICQUVL5yqx7nz5Fcjiw/ehhlJEllDyaNvpG0/mANl5tnSpNk0m06IKpwrgpbW1O7SYrSFD9jKtgc6WSATN5Ik8SD21/Ftvsu3scQqdj8cxduYdM1DZa4FUGX6WPEc4Fd2A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a fault in a hugetlb mapping finds a folio in the page cache,
hugetlb_no_page() and UFFDIO_CONTINUE map it without checking EOF.

However, there can be page cache folios beyond EOF:

(1) fallocate() can leave folios beyond EOF: with FALLOC_FL_KEEP_SIZE,
    or when allocating a folio fails before it updated i_size. Accessing
    such a folio succeeds instead of raising SIGBUS.

(2) Truncation updates i_size and unmaps the range before it removes the
    page cache folios. If a fault or UFFDIO_CONTINUE in a private mapping
    maps such a folio in between, and a write fault CoWs it, the
    anonymous copy stays mapped beyond EOF after ftruncate() returned.

Before commit fa27759af4a6 ("hugetlb: clean up code checking for
fault/truncation races"), hugetlb_no_page() and hugetlb_mcopy_atomic_pte()
rechecked EOF for these folios.

Let's fix it by checking EOF after finding a page cache folio, like
ordinary filesystems do in filemap_fault() and mfill_atomic_install_pte().
Like them, we still allow mapping folios that contain EOF.

For UFFDIO_CONTINUE, also hold the invalidate lock in read mode, like we
already do for UFFDIO_COPY and UFFDIO_POISON, and like faults in private
mappings do. That way, nothing can map a page cache folio in a private
mapping after truncation updated i_size and unmapped the range. Update
the lock order documentation in mm/rmap.c accordingly.

This has low urgency, as it requires folios beyond EOF or racing with
truncation. No need to CC stable.

Fixes: fa27759af4a6 ("hugetlb: clean up code checking for fault/truncation races")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-389d5e1c-e977-41c0-81d7-9e67d87447ed
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/hugetlb.c | 34 +++++++++++++++++++++-------------
 mm/rmap.c    |  6 ++++--
 2 files changed, 25 insertions(+), 15 deletions(-)

diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index 6eecafe953438..8f8397bde078b 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -6197,6 +6197,10 @@ static vm_fault_t hugetlb_no_page(struct address_space *mapping,
 			folio_lock(folio);
 		}
 	} else {
+		/* fallocate() and truncation can leave folios beyond EOF. */
+		if (!hugetlb_pgoff_valid(mapping, vmf->pgoff, /* partial= */ true))
+			goto backout_unlocked;
+
 		/*
 		 * If memory error occurs between mmap() and fault, some process
 		 * don't have hwpoisoned swap entry for errored virtual address.
@@ -6642,20 +6646,19 @@ int hugetlb_mfill_atomic_pte(pte_t *dst_pte,
 	pte_t dst_ptep;
 
 	/*
-	 * Check EOF and keep truncation out until we mapped the new folio or
+	 * Check EOF and keep truncation out until we mapped the folio or
 	 * installed the poison marker: truncation unmaps or removes it
-	 * afterwards.
+	 * afterwards. UFFDIO_CONTINUE checks EOF after looking up the folio.
 	 */
-	if (!is_continue) {
-		filemap_invalidate_lock_shared(mapping);
-		if (!hugetlb_pgoff_valid(mapping, idx, /* partial= */ false)) {
-			if (*foliop) {
-				folio_put(*foliop);
-				*foliop = NULL;
-			}
-			ret = -EFAULT;
-			goto out;
+	filemap_invalidate_lock_shared(mapping);
+	if (!is_continue &&
+	    !hugetlb_pgoff_valid(mapping, idx, /* partial= */ false)) {
+		if (*foliop) {
+			folio_put(*foliop);
+			*foliop = NULL;
 		}
+		ret = -EFAULT;
+		goto out;
 	}
 
 	if (uffd_flags_mode_is(flags, MFILL_ATOMIC_POISON)) {
@@ -6685,6 +6688,12 @@ int hugetlb_mfill_atomic_pte(pte_t *dst_pte,
 		folio = filemap_lock_hugetlb_folio(h, mapping, idx);
 		if (IS_ERR(folio))
 			goto out;
+		/* fallocate() and truncation can leave folios beyond EOF. */
+		if (!hugetlb_pgoff_valid(mapping, idx, /* partial= */ true)) {
+			folio_unlock(folio);
+			folio_put(folio);
+			goto out;
+		}
 		folio_in_pagecache = true;
 	} else if (!*foliop) {
 		/* If a folio already exists, then it's UFFDIO_COPY for
@@ -6841,8 +6850,7 @@ int hugetlb_mfill_atomic_pte(pte_t *dst_pte,
 	spin_unlock(ptl);
 	ret = 0;
 out:
-	if (!is_continue)
-		filemap_invalidate_unlock_shared(mapping);
+	filemap_invalidate_unlock_shared(mapping);
 	return ret;
 out_release_unlock:
 	spin_unlock(ptl);
diff --git a/mm/rmap.c b/mm/rmap.c
index 389625111918b..559d12c77d3f2 100644
--- a/mm/rmap.c
+++ b/mm/rmap.c
@@ -48,8 +48,10 @@
  * hugetlbfs PageHuge() take locks in this order:
  *   hugetlb_fault_mutex (hugetlbfs specific page fault mutex)
  *     vma_lock (hugetlb specific lock for pmd_sharing)
- *       mapping->invalidate_lock (when allocating page cache folios, and
- *                                 during faults in private mappings)
+ *       mapping->invalidate_lock (when allocating page cache folios,
+ *                                 during faults in private mappings, and
+ *                                 during UFFDIO_COPY, UFFDIO_POISON and
+ *                                 UFFDIO_CONTINUE)
  *         folio_lock
  *           mapping->i_mmap_rwsem (also used for hugetlb pmd sharing)
  */

-- 
2.56.1


