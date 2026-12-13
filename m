Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 397DC606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 14:28:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S8juADDs
Received: by kanga.kvack.org (Postfix)
	id 44D4A6B05B1; Sun, 13 Dec 2026 09:28:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 424596B05B2; Sun, 13 Dec 2026 09:28:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 33B956B05B3; Sun, 13 Dec 2026 09:28:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 0DE146B05B1
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 09:28:43 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 998AB1A05DD
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 14:28:42 +0000 (UTC)
X-FDA: 85539190884.23.6F699E3
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf22.hostedemail.com (Postfix) with ESMTP id F0EBDC000B
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 14:28:39 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=S8juADDs;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797172120;
	b=wNTIOXffpf4GG0s6z24Cz9mQxti+XIARZBwNKLNGw1S13WQ9JW9HVN/33vSd4HGFZijUD4
	SXykNzToInF1cbfg1WdKlsL+RgwDNG0o4qJf0Mqk9HY5915DTxow1RYPxlvkpHEkbCwL4P
	OdL6xva5Hutut6PTgukGF02pVYIZHT4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797172120;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=3GPq8FMV8ujGMwbLcWJN0oNjAH7VDviHg+OzMwGM588=;
	b=qvYmf3fI3ucswH0USW0Qrlh8DJtapFNN5QmAD9Sm0n6mTYn5UN71CEtz4rcrGNzUnsa5sq
	vItExa3uu18X0y1Ut/qVreWWk43zA9Oi6LFgNZlrGteb5RfsBjFJdtA1L6psQxsusjK8YR
	TF38lLwaUxKojFsZMo8nw3g/QbOd5Ms=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=S8juADDs;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 55B4860F3A;
	Sun, 13 Dec 2026 14:28:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0BD61F01562;
	Sun, 13 Dec 2026 14:28:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797172119;
	bh=3GPq8FMV8ujGMwbLcWJN0oNjAH7VDviHg+OzMwGM588=;
	h=From:Date:Subject:To:Cc;
	b=S8juADDsZVPTbi0NHV17nvxz45TppDvsD60av8zAtjqdfsFTupbzQvp6tX5qCe1Ts
	 3Dr1hvy/lVJ0RdkjAcE/2O9QMFhLgAWBYyE5CIV0gljo01dXY2BKPqMJmrwrHHk4d2
	 2lMVwl+JHsesAmK1JUhEirR7mQHhe90/d9kTywl2VTmo4DTK4WiHqC/4nnGSI8w+Ei
	 bc3uhGljzc2orw3ahHuaQn4zIgjBWaPbHB1YCLLbi/9hCkqrH/z76oZWw0scpxvoRp
	 sxcXOl/0FraKaU6rMbvAHUsTTHLCYOjOPjjB1PL1KAb5835JcJVxDf+PI0GJXmqMSW
	 R/K4QFBgBTN/w==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Sun, 13 Dec 2026 16:28:34 +0200
Subject: [PATCH RFC] userfaultfd: drop the temporary hugetlb folio from
 UFFDIO_COPY
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-uffd-hugetlb-fault-in-v1-1-11c2f8393dff@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMywrCMBBFf6XM2kGTQLBuBT/ArbhI0kkTaVLJQ
 4XSfzfV5TncexbIlDxlOHULJHr57OfYgO06ME7FkdAPjYEfuGSccazWDujqSGXSaFWdCvqIkgs
 hj5b1otfQvs9E1n9+3RtcL2e4/2Wu+kGmbMVtplUm1ElF4zYVwlzCPgSM9IZ1/QLPXUBCnQAAA
 A==
X-Change-ID: 20261212-uffd-hugetlb-fault-in-623368f1939b
To: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>, Muchun Song <muchun.song@linux.dev>, 
 Oscar Salvador <osalvador@suse.de>, Peter Xu <peterx@redhat.com>, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.1-dev
X-Stat-Signature: hrbegacjmdkkui3wbjhjto9bhrmbp4zr
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: F0EBDC000B
X-Rspamd-Server: rspam07
X-HE-Tag: 1797172119-944564
X-HE-Meta: U2FsdGVkX1/QAhOZjLYCIxf9w8IicPawmRfMW3kYep9PNqoYuDQWF7/rp6XRWFLmuIIilVApUef3/pX8F6ummIZ57n4zWsCpd8aNLSLQj4lfmxcLq2qF7R48F9YFaPsDSFktCQ3e7XkhXayLmbTO8F0Dd9CpMf4UNyWs5OH9Tzp5SSr1sAxunjGvOkhAhFOplRg2tI/sFlZX0PzC6d2nnDXQkKgbTql1mLkqYQmuZtmX7QZvLJiJH/t9abUX+3jcwfpWvoQRIrfqVO4Q9ifiB0ugZVPCCnPr5Y0PfzRL41v/uytO503AOe5IKoeHMKpYunGU+BckvkL/VIuhtwlHaIkXtaDl+afRT0UT6A1Oe2qIb30m5tNejzhNnznEdqP7aZOdtz9ln8npVxXMFEiqpbo+owlOfdVCLvyg2+oUmYYbm7PdQQiN4Bj6u1yrAqPkjZiTnbDE5nkDNU3NQJvtinp+qr8xH8m2v3ED2fl7UlpIrT+bx3WOMZuxP7O5DoqXP42WL1TRMmZH/0IX/b351cb89kUZviVXfwif1H/D4vU2zZi8x5HO2gnH6ltVx9fb/wQF84Rr7jgK0LLk1+Sb8FSIPkmucTTpszvEW4SyXdZ/3jSvmn5y3HLQIFkeFlV0GwnzbnolKEzE1W4Owl3NOv7OLdPW/aICUnf4W+KzNDwI15oCjWWNDLbZTmvJVJRgF4Xa1gX7Beq+8eU1PgXzAJDdFBU6lvBJVsqTn0u3I93of3mVbHqjgtQlvNmwm6GU9CiU2bRj8LViZAYEXUhSzHa0P0u4NJU1ZJ4SyDKzT3H2qkdqXHaORWUOxNfVUvCFcTQwA7QQWYY4UqhSE0JiXsf3NT8y1/5ldMDPNO4bu3bCeHfEMSkvDDImEj5JdncGYQnFU/V3oztFdA1E2aENSArk/nirGJRtt0+YkA/aa1Ds9N03/quuLkssg6dwpJqf8oOsZElfgX7GxzoRnVt
 Z3jQuVU1
 KomZq7dDNHBRJY2lSAynKMWAbzTDx4LSSgKHi5OFOjJZ4kiEUjccWjl5HS04V9U88vuQtPKrYgOx6rOVbdXL6b9TmjIpJ6isuQjYt9YQQVvclDKnf7ccMGAOCL/d6b4I9JXVdESVncX6aylxiBlRJrK3zn4pw62SoNQMlQt7xV8rtFVlMDz/4qU+oHYK2Cq4NJgyP5ch3qEriVnMxtc4ukCMDFe4kMnVu8rEU5LpCqTgXE1aPeZKd5HJslq12ZRoMrRRMBsD0JvQLOjtsB2n9Wv9xDCIbqugZ/zEYtHI6A3bq6aor+gUfbsdM8+y0vWPE5MSBTH4DMfJ/bka7cpb3vi/VcLWIjXc2Al+f2gicdZq7Tzk8x6PFX39DsYbTNFEewHO30twXgYuAp4D7uZKxYkEs+zHWclgQWzLsztIpElcZ7Ob3hKdThB9klI0i9eoZNNm8FQu7YAQaYy4fAgVv1RkY2tp1FC+S6jTIwQ4Qrw6PcNr3Q/6+PRpvVvJEufFg/8SHsnbjQrLHXzth7IXSGnI9XeQARDQ+ue0atauFYv2LBcBzIP02f7JjFsVGTd3q5Y2P
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When UFFDIO_COPY into hugetlb can't copy the source with page faults
disabled, hugetlb_mfill_atomic_pte() frees the destination folio and
allocates a temporary one. mfill_atomic_hugetlb() then drops the locks and
copies the source into the temporary folio with page faults enabled.

The temporary folio is not accounted anywhere. It bypasses the subpool,
hugetlb cgroup and memcg limits. When the pool has no unreserved pages, it
comes from the buddy allocator and ignores nr_overcommit_hugepages. A
thread holds it for as long as the fault on the source takes, and the
source can be a FUSE file or a range registered with another userfaultfd.

For example, with nr_hugepages=1 and no overcommit, 16 threads that copy
into the same huge page from a source with a blocked fault take 16 huge
pages on top of the pool.

Gigantic pages have the opposite problem. They can't come from the buddy
allocator, so when all free pages are reserved the temporary folio can't be
allocated and UFFDIO_COPY fails with -ENOMEM.

The temporary folio was added because a folio that holds a reservation
can't be kept while the locks are dropped.

Instead of copying into a temporary folio, fault in the source with
fault_in_readable() and retry the copy with page faults disabled.

Unlike the copy into the temporary folio, which faults in the source a page
at a time, the retry may never succeed: it needs the whole source of a huge
page to be present at once, which is not possible, for example, for a 1G
source in a memcg that can't hold all of it. Limit the number of retries
and fail with -ENOMEM when they run out, like UFFDIO_COPY did for gigantic
pages when it couldn't allocate the temporary folio.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/bug/linux-0c323c88-9e95-4ab2-a993-4753fcce30a4
Fixes: 8cc5fcbb5be8 ("mm, hugetlb: fix racy resv_huge_pages underflow on UFFDIO_COPY")
Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
This is an RFC because it changes user-visible behaviour.

Faulting in the source and retrying the copy works as long as the source
of a huge page fits in memory. When it doesn't, e.g. for a 1G page with
the source in a memcg that can't hold all of it, UFFDIO_COPY now fails
with -ENOMEM after a few retries. Before, such a copy succeeded if the
pool had a spare page to use as the temporary folio.

Pinning the source with GUP instead of faulting it in would avoid the
retries, but it needs a separate copy from the pinned pages, and a source
that doesn't fit can't be pinned either.

Pinning also limits where the source pages can reside because GUP
refuses VM_IO and VM_PFNMAP mappings.

Generally, anon and shmem can also use fault_in_readable() instead of
copying with the locks dropped. This would allow dropping
mfill_retry_state and its checks at the expense of an extra page
allocation.
---
 include/linux/hugetlb.h |  6 ++---
 mm/hugetlb.c            | 72 +++----------------------------------------------
 mm/userfaultfd.c        | 33 ++++++++++++++---------
 3 files changed, 25 insertions(+), 86 deletions(-)

diff --git a/include/linux/hugetlb.h b/include/linux/hugetlb.h
index 2d06d648b2f66..7e1f7e1afae52 100644
--- a/include/linux/hugetlb.h
+++ b/include/linux/hugetlb.h
@@ -144,8 +144,7 @@ int hugetlb_mfill_atomic_pte(pte_t *dst_pte,
 			     struct vm_area_struct *dst_vma,
 			     unsigned long dst_addr,
 			     unsigned long src_addr,
-			     uffd_flags_t flags,
-			     struct folio **foliop);
+			     uffd_flags_t flags);
 #endif /* CONFIG_USERFAULTFD */
 long hugetlb_reserve_pages(struct inode *inode, long from, long to,
 			   struct vm_area_struct *vma, vma_flags_t vma_flags);
@@ -395,8 +394,7 @@ static inline int hugetlb_mfill_atomic_pte(pte_t *dst_pte,
 					   struct vm_area_struct *dst_vma,
 					   unsigned long dst_addr,
 					   unsigned long src_addr,
-					   uffd_flags_t flags,
-					   struct folio **foliop)
+					   uffd_flags_t flags)
 {
 	BUG();
 	return 0;
diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index 1247da08a90fb..b0c81b6ba275c 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -6559,29 +6559,6 @@ vm_fault_t hugetlb_fault(struct mm_struct *mm, struct vm_area_struct *vma,
 /*
  * Can probably be eliminated, but still used by hugetlb_mfill_atomic_pte().
  */
-static struct folio *alloc_hugetlb_folio_vma(struct hstate *h,
-		struct vm_area_struct *vma, unsigned long address)
-{
-	struct mempolicy *mpol;
-	nodemask_t *nodemask;
-	struct folio *folio;
-	gfp_t gfp_mask;
-	int node;
-
-	gfp_mask = htlb_alloc_mask(h);
-	node = huge_node(vma, address, gfp_mask, &mpol, &nodemask);
-	/*
-	 * This is used to allocate a temporary hugetlb to hold the copied
-	 * content, which will then be copied again to the final hugetlb
-	 * consuming a reservation. Set the alloc_fallback to false to indicate
-	 * that breaking the per-node hugetlb pool is not allowed in this case.
-	 */
-	folio = alloc_hugetlb_folio_nodemask(h, node, nodemask, gfp_mask, false);
-	mpol_cond_put(mpol);
-
-	return folio;
-}
-
 /*
  * Used by userfaultfd UFFDIO_* ioctls. Based on userfaultfd's mfill_atomic_pte
  * with modifications for hugetlb pages.
@@ -6590,8 +6567,7 @@ int hugetlb_mfill_atomic_pte(pte_t *dst_pte,
 			     struct vm_area_struct *dst_vma,
 			     unsigned long dst_addr,
 			     unsigned long src_addr,
-			     uffd_flags_t flags,
-			     struct folio **foliop)
+			     uffd_flags_t flags)
 {
 	const int vm_shared = dst_vma->vm_flags & VM_SHARED;
 	const bool is_continue = uffd_flags_mode_is(flags, MFILL_ATOMIC_CONTINUE);
@@ -6617,10 +6593,6 @@ int hugetlb_mfill_atomic_pte(pte_t *dst_pte,
 	if (!is_continue) {
 		filemap_invalidate_lock_shared(mapping);
 		if (!hugetlb_pgoff_valid(mapping, idx, /* partial= */ false)) {
-			if (*foliop) {
-				folio_put(*foliop);
-				*foliop = NULL;
-			}
 			ret = -EFAULT;
 			goto out;
 		}
@@ -6654,7 +6626,7 @@ int hugetlb_mfill_atomic_pte(pte_t *dst_pte,
 		if (IS_ERR(folio))
 			goto out;
 		folio_in_pagecache = true;
-	} else if (!*foliop) {
+	} else {
 		/* If a folio already exists, then it's UFFDIO_COPY for
 		 * a non-missing case. Return -EEXIST.
 		 */
@@ -6670,7 +6642,7 @@ int hugetlb_mfill_atomic_pte(pte_t *dst_pte,
 			goto out;
 		}
 
-		/* fallback to copy_from_user outside mmap_lock */
+		/* Let the caller fault in the source outside mmap_lock */
 		if (unlikely(copy_folio_from_user(folio, (const void __user *)src_addr, false))) {
 			ret = -ENOENT;
 			/* Free the allocated folio which may have
@@ -6678,44 +6650,6 @@ int hugetlb_mfill_atomic_pte(pte_t *dst_pte,
 			 */
 			restore_reserve_on_error(h, dst_vma, dst_addr, folio);
 			folio_put(folio);
-
-			/* Allocate a temporary folio to hold the copied
-			 * contents.
-			 */
-			folio = alloc_hugetlb_folio_vma(h, dst_vma, dst_addr);
-			if (!folio) {
-				ret = -ENOMEM;
-				goto out;
-			}
-			*foliop = folio;
-			/* Set the outparam foliop and return to the caller to
-			 * copy the contents outside the lock. Don't free the
-			 * folio.
-			 */
-			goto out;
-		}
-	} else {
-		if (vm_shared &&
-		    hugetlbfs_pagecache_present(h, dst_vma, dst_addr)) {
-			folio_put(*foliop);
-			ret = -EEXIST;
-			*foliop = NULL;
-			goto out;
-		}
-
-		folio = alloc_hugetlb_folio(dst_vma, dst_addr, false);
-		if (IS_ERR(folio)) {
-			folio_put(*foliop);
-			ret = -ENOMEM;
-			*foliop = NULL;
-			goto out;
-		}
-		ret = copy_user_large_folio(folio, *foliop, dst_addr, dst_vma);
-		folio_put(*foliop);
-		*foliop = NULL;
-		if (ret) {
-			restore_reserve_on_error(h, dst_vma, dst_addr, folio);
-			folio_put(folio);
 			goto out;
 		}
 	}
diff --git a/mm/userfaultfd.c b/mm/userfaultfd.c
index d445749f97430..604ca09617aec 100644
--- a/mm/userfaultfd.c
+++ b/mm/userfaultfd.c
@@ -731,6 +731,12 @@ static int mfill_atomic_pte_poison(struct mfill_state *state)
 }
 
 #ifdef CONFIG_HUGETLB_PAGE
+/*
+ * A huge page is copied with page faults disabled, so its whole source must
+ * be present at once, and that may never happen.
+ */
+#define MFILL_HUGETLB_MAX_RETRIES	3
+
 /*
  * mfill_atomic processing for HUGETLB vmas.  Note that this routine is
  * called with either vma-lock or mmap_lock held, it will release the lock
@@ -745,11 +751,11 @@ static __always_inline ssize_t mfill_atomic_hugetlb(
 					      uffd_flags_t flags)
 {
 	struct mm_struct *dst_mm = dst_vma->vm_mm;
+	unsigned int retries = 0;
 	ssize_t err;
 	pte_t *dst_pte;
 	unsigned long src_addr, dst_addr;
 	long copied;
-	struct folio *folio;
 	unsigned long vma_hpagesize;
 	pgoff_t idx;
 	u32 hash;
@@ -770,7 +776,6 @@ static __always_inline ssize_t mfill_atomic_hugetlb(
 	src_addr = src_start;
 	dst_addr = dst_start;
 	copied = 0;
-	folio = NULL;
 	vma_hpagesize = vma_kernel_pagesize(dst_vma);
 
 	/*
@@ -850,7 +855,7 @@ static __always_inline ssize_t mfill_atomic_hugetlb(
 		}
 
 		err = hugetlb_mfill_atomic_pte(dst_pte, dst_vma, dst_addr,
-					       src_addr, flags, &folio);
+					       src_addr, flags);
 
 		hugetlb_vma_unlock_read(dst_vma);
 		mutex_unlock(&hugetlb_fault_mutex_table[hash]);
@@ -858,23 +863,27 @@ static __always_inline ssize_t mfill_atomic_hugetlb(
 		cond_resched();
 
 		if (unlikely(err == -ENOENT)) {
+			size_t left;
+
 			up_read(&ctx->map_changing_lock);
 			uffd_mfill_unlock(dst_vma);
-			VM_WARN_ON_ONCE(!folio);
 
-			err = copy_folio_from_user(folio,
-						   (const void __user *)src_addr, true);
-			if (unlikely(err)) {
-				err = -EFAULT;
+			err = -ENOMEM;
+			if (++retries > MFILL_HUGETLB_MAX_RETRIES)
+				goto out;
+
+			err = -EFAULT;
+			left = fault_in_readable((const char __user *)src_addr,
+						 vma_hpagesize);
+			if (left)
 				goto out;
-			}
 
 			dst_vma = NULL;
 			goto retry;
-		} else
-			VM_WARN_ON_ONCE(folio);
+		}
 
 		if (!err) {
+			retries = 0;
 			dst_addr += vma_hpagesize;
 			src_addr += vma_hpagesize;
 			copied += vma_hpagesize;
@@ -891,8 +900,6 @@ static __always_inline ssize_t mfill_atomic_hugetlb(
 out_unlock_vma:
 	uffd_mfill_unlock(dst_vma);
 out:
-	if (folio)
-		folio_put(folio);
 	VM_WARN_ON_ONCE(copied < 0);
 	VM_WARN_ON_ONCE(err > 0);
 	VM_WARN_ON_ONCE(!copied && !err);

---
base-commit: 1bfff9916632e78274678a161cd701e73af2957a
change-id: 20261212-uffd-hugetlb-fault-in-623368f1939b

--
Sincerely yours,
Mike.


