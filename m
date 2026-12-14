Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 293CB60A2609
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 16:42:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=QZwI3a2O
Received: by kanga.kvack.org (Postfix)
	id 4146C6B05B6; Mon, 14 Dec 2026 11:42:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3ED976B05B7; Mon, 14 Dec 2026 11:42:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 303526B05BB; Mon, 14 Dec 2026 11:42:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id AE2FA6B05B6
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 11:42:25 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 46F0DA03FD
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:42:20 +0000 (UTC)
X-FDA: 85543156440.27.475869D
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf25.hostedemail.com (Postfix) with ESMTP id 641A2A0019
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:42:18 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=QZwI3a2O;
	spf=pass (imf25.hostedemail.com: domain of ryan.roberts@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=ryan.roberts@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797266538;
	b=PQFLz6Xk5P4JKPZ1ZF+msQA5sS4hTPPYB3lnzTYVPhs5GHGu6TP9qDEcFuN5bKoULPgJAW
	yQ+Jdn3wXveUuzc+lXBk9XpIyXxlxwkLeqno0kPT9Bd9Z4AFtZbuKNXveODDrJ2jb8iw4C
	3j3Q0ur1h1Aujv1JFwXf4Nn79IvG0fU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797266538;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bNwcsx9c2Nv92WhZDq2RR8lZpSxeAn5QegKi3rGWhOk=;
	b=HsaRCnPyWSH5ENXECWBCXImgLI1Mlr6vldcVhM4g3bSGzT/+jDIZJseqLlN8jdUGRCw157
	ngva5hs9RCghZILIv+06HsVi+ej1WVK4qWJl9T7kwBaYNYh8Y4ksrN8A1zXQCCKY+5cx+q
	7R/0CNFaXZiWT0on3cgGf9xAWBK750M=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=QZwI3a2O;
	spf=pass (imf25.hostedemail.com: domain of ryan.roberts@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=ryan.roberts@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C8D7B176B;
	Mon, 14 Dec 2026 08:42:14 -0800 (PST)
Received: from e144440.cambridge.arm.com (e144440.arm.com [10.2.199.104])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id EDDD23F628;
	Mon, 14 Dec 2026 08:42:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797266537; bh=VWoax2HIkCLA+mrMKea8fbTWZ7nKrVEzKD/QveOKHA4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=QZwI3a2OyPX2rH+ddJ56yrH9/v6KzLAkwVKY8odH+KBZ98zPTfpiKMEDXYNC0x4SF
	 4SIsrWPENcdJG4G+cVUgP9S0cVlzBFLuGgMg6ReBO3YltxqefR36L4KIERLCH5g710
	 +kPWfsFKn/VqMjnwWpFcqflfKFWziz/9ePKkiKW0=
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
	linux-mm@kvack.org,
	stable@vger.kernel.org
Subject: [PATCH v1 02/14] mm/userfaultfd: flush pending reclaim batch before filling private shmem PTEs
Date: Mon, 14 Dec 2026 16:41:42 +0000
Message-ID: <20261214164156.176202-3-ryan.roberts@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214164156.176202-1-ryan.roberts@arm.com>
References: <20261214164156.176202-1-ryan.roberts@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 641A2A0019
X-Rspamd-Server: rspam03
X-Stat-Signature: h7p5fqwbisoqhyxurm9uqan1yax1445w
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797266538-209643
X-HE-Meta: U2FsdGVkX1/fj24yeFgB7Yi+aJcKA3tmFCCKDMh5wOYiuTfbm4o6UVQ0m67AuddiWuzh4QV2iYUyVhyu3OFR5IjKXd7hZdW8PvuQxk8admoaVIvMqf7HkMHCFJATt5QjkFNHJ7ITl/Dlf1y7LcwcfUmLtIhfD1029nVNMwSCq5XX+PhBqYj6kB17jxgs50iYSULBQoPRfcjqNMFfIif4bgp2z0+1bddCe1FjK5w5XJYltbr8om/sQtoPf87nFZntmbziD1claxQAwOl+u5ddgDUHQj4+r7ikpZ8mbGIfyosP+IJjNygB8u0f8gJzx1ADShTXKWbaO4+RhOo7pwwx5qBXSNBY8CAEGMe9a5IRiKMUI3wchAUgXpOtugmzact0KY1HRWWU1S6WvfRvaOMO2fzWrlf64xwsUj7zhVaIuztSCuns4kgY4il5pMrga3m4ARrLTLqF7jj18+g3QPqk+xECtRlTyoEq4t17EH2o13orgaS0zDaqTLEEZbRRBOKI4bflPyJSUAyMzKoEzZFmPB06q6cVKLbp68f4vjjJLPGAlp5NaWu9Pi5l3tO6YGCMF6Sc2ZUpsr4ChzknbqishyI+8S15hTNENf4kPjpK6oDix9ci6oLJ9i7gc6geDBnp1Xo1AldDXa/MWnHmU47z/I9wBngVp3qJeKe4glFJL3A9w/nrkhnVU+Aw6uJAlO5PkX+cKFk0oiTQGiupv0sLrFyDw/QSemBPCXFfFWdTPtXvoHa1/q+l9/H7o8ppTd+9baHuQ62DW8vvrULT1EXJifEvPt8dKhHjYb47pa1eEn6eCTkadLVibSf4zHJds8ivWBoP1avo8RU/bAqXLi6s+p9WWwF2j+9Gn2MvSWFBzH9sU4cp4gwbCjPxPA+Y2n/boL9Jd/v3gIUIVWinjg4CCLtPDJRRelLAky6rBLDNIEloqxlNS0NSClqTU4XmNCBo4fmRNRtKyQkTCcjWVcQ
 x/3HbFup
 8SUL/p2KoZxUIYp+FJ/zEDGpxzy7dq8zOiB+dFdlrIMkoU5cLXEkqpYg++22EBQWRcG3E4DKcrExDLh+zssbX7FonVlK2K7MvTGSrtSCGyGJwBeB+3lDRhSlNQV+1dwP+VmSeeeOKvixFciSHztWNH5py1AKEaKvJasq2/jsUhH2FcTd3l97/ocn4YqYK2A+xdoIunEXEWzgbtc6yElQJ78nPTTidCnDhW9MMH/UMegnULbRmxE87pNGR/6yzbVlCUjbCn7kXmCeKiABpOzRdNSoAe+wEPNZ1MAIWR9stb4LQQ6HFcm6F8Ueb8bzRN63X8BStTo8RIktCWwYjhAOPvVEO+lAjbyp9FMHfpxgfdi3+eZmWcHGO43v9CbtmFpUiihRc81lBaZy4UaNDpkhT72vcxTLJqthNw79SsXWoFB5eJoA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reclaim can clear a read-only PTE mapping that maps a shmem folio and
release the PTL while the TLB flush is still pending. For a MAP_PRIVATE
mapping, UFFDIO_COPY can fill that empty PTE with an anonymous page
containing data supplied by userspace. UFFDIO_ZEROPAGE can install the
zero page. Neither operation needs the old shmem folio's lock, so either
can complete before reclaim flushes the old translation.

On x86 and arm64, a thread can therefore read the old shmem data even
after the ioctl has returned and another thread sees the new contents.
On arm64, installing the replacement PTE before the old translation has
been invalidated can also violate break-before-make requirements.

CPU 0 (reclaim)          CPU 1 (UFFD handler)     CPU 2 (reader)
=======================  =======================  ======================
                                                  Cache VA -> A (RO).
Clear the PTE for A.
Batch the TLB flush.
Drop the PTL.
                         UFFDIO_COPY takes PTL.
                         Find the PTE empty.
                         Install VA -> B.
                         Drop PTL and return.
                                                  Load VA through the
                                                  cached mapping to A.
Flush the reclaim batch.

Call flush_tlb_batched_pending() under the destination PTL before
installing the anonymous copy or the zero page in a file-backed VMA.
Taking the same PTL that reclaim released makes its pending batch
visible, so the old translation is invalidated before the replacement
PTE is published.

Fixes: 5b51072e97d5 ("userfaultfd: shmem: allocate anonymous memory for MAP_PRIVATE shmem")
Cc: <stable@vger.kernel.org>
Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
---
 mm/userfaultfd.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/mm/userfaultfd.c b/mm/userfaultfd.c
index 24002aeb19c3..cad4af2e46eb 100644
--- a/mm/userfaultfd.c
+++ b/mm/userfaultfd.c
@@ -321,6 +321,18 @@ static bool mfill_file_over_size(struct vm_area_struct *dst_vma,
 	return offset >= max_off;
 }
 
+static void mfill_sync_tlb(struct vm_area_struct *vma, bool page_in_cache)
+{
+	/*
+	 * Reclaim can unmap a shmem folio and defer its TLB flush. A private
+	 * UFFDIO_COPY or UFFDIO_ZEROPAGE bypasses that folio's lock. Flush
+	 * before mapping the anonymous copy or the zero page so CPUs cannot
+	 * still read the old folio through a cached translation.
+	 */
+	if (!page_in_cache && vma->vm_file)
+		flush_tlb_batched_pending(vma->vm_mm);
+}
+
 /*
  * Install PTEs, to map dst_addr (within dst_vma) to page.
  *
@@ -395,12 +407,12 @@ static int mfill_atomic_install_pte(pmd_t *dst_pmd,
 	 */
 	inc_mm_counter(dst_mm, mm_counter(folio));
 
+	mfill_sync_tlb(dst_vma, page_in_cache);
 	set_pte_at(dst_mm, dst_addr, dst_pte, _dst_pte);
 
 	if (page_in_cache)
 		folio_unlock(folio);
 
-	/* No need to invalidate - it was non-present before */
 	update_mmu_cache(dst_vma, dst_addr, dst_pte);
 	ret = 0;
 out_unlock:
@@ -649,8 +661,9 @@ static int mfill_atomic_pte_zeropage(struct mfill_state *state)
 		ret = -EFAULT;
 		goto out_unlock;
 	}
+
+	mfill_sync_tlb(dst_vma, false);
 	set_pte_at(dst_vma->vm_mm, dst_addr, dst_pte, _dst_pte);
-	/* No need to invalidate - it was non-present before */
 	update_mmu_cache(dst_vma, dst_addr, dst_pte);
 	ret = 0;
 out_unlock:
-- 
2.43.0


