Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7B8C5606A6BC
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 16:42:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=rNN209ra
Received: by kanga.kvack.org (Postfix)
	id 6D3366B05B3; Mon, 14 Dec 2026 11:42:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 684F26B05B5; Mon, 14 Dec 2026 11:42:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 599616B05B6; Mon, 14 Dec 2026 11:42:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2C6956B05B3
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 11:42:23 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id B4A0CA8C41
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:42:17 +0000 (UTC)
X-FDA: 85543156314.24.1338A30
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf05.hostedemail.com (Postfix) with ESMTP id E2389100004
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:42:15 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=rNN209ra;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf05.hostedemail.com: domain of ryan.roberts@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=ryan.roberts@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797266536;
	b=4320drxIVxEi6QbuY1OIfbbcbPBVeKmaba0ibRDX67+ksihDq+zQJUrCv6GPDmIfm2fGLO
	BAcd0KlXYMqp1uPY/+dh4A5iLpawuiQIzrFaOc+Ot7EzHBCpOSO0die6b24HwGi5Fb8QGw
	Rk75x0dz8pSpAizOfRuDGdjED7TqrLs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797266536;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ojL8LSyHYx7n2q3bS/hbZOHQU+Dnk/48be9Qesur2YA=;
	b=HoYwIVbKpdFLVTW+B9tbhAo+SokRTHw0o6QGGPWLTq1Xwt3bnq+CznQu9tbCUIeYALbpcI
	S0ff6/t8ZBLVo+wDkvHvdAMjVAen9jf+V2FFdTblQAhUozJOXL2A5ATBoIiVh4bfNN9+/U
	uFz7OKGZgYuNSRB+c/bdGfSvJXPLURA=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=rNN209ra;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf05.hostedemail.com: domain of ryan.roberts@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=ryan.roberts@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id F2D951758;
	Mon, 14 Dec 2026 08:42:11 -0800 (PST)
Received: from e144440.cambridge.arm.com (e144440.arm.com [10.2.199.104])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 20FCF3F628;
	Mon, 14 Dec 2026 08:42:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797266534; bh=dBB7XLPTeGaBAz/IN4MzX46ZwvB0IgYJZX2MyjnbgxY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=rNN209raOvBH+ZvBqPfnW+GQ86hhiiAjlGZBLFFLx38zKdRM8BG+1zpw+GKXSxJil
	 Sb3f4B8zU7RtQGwDav0+KeoFISjPIS7fMqzGHmGf0xaDjAJ4P+9IPfpqj5UJ9OsR+8
	 pGvKqG91hz9V8lc/phGdccsO+xH8zi0nFl/PzNoM=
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
Subject: [PATCH v1 01/14] mm/migrate_device: flush the TLB before dropping the PTL to split a folio
Date: Mon, 14 Dec 2026 16:41:41 +0000
Message-ID: <20261214164156.176202-2-ryan.roberts@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214164156.176202-1-ryan.roberts@arm.com>
References: <20261214164156.176202-1-ryan.roberts@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: E2389100004
X-Stat-Signature: irr16cadzhhy67fi39nm14beb7xtfkec
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797266535-450765
X-HE-Meta: U2FsdGVkX18Yi2zE44QxSxdI+z3HA1KbiqPF/xJqqhB847wBFZ7kzOjNju6MFZXAyPuJyJ1HwqXcIGJUsu2fMGJ/BHinFncgXfZI9EoycyKtC3rPUjHSRJLo/HTqnPVWnMX1loWiqSZSbKnL4xvd5SPDkgEfLxfvVE6wus4aaocuyGRaMXT6i/WdpHneYOCKORXMsfhvjmaD+t/yUHDVvFURiunFQ7lLa1qbZjjX4vlSbn2Ydb3TGWvNK+sTGMvFaPazndSTXfcq+mzuOVUgfw0uyMgJVPvRr/YPdZT/+B8H/aLwXHPIaRAgTFarupOg6dZBes/vhKiONSrRrDOMVwTE8ycAqS+NFFzueJ0adx6YeqRYjKR1a9hei/sjOjgDyGIRvzVpKve0HOq3jFUoQ4/bxuUtHgcAzc6fdMsLS7gtccpdHddKcXwvJTFfQDQ3y6FSRm3OLqeAiwT4Qr/fcKu3+UlSyKyeZ+t9pNbAAS3iDPhBI37I9fVjKz8+pA5tFW8iFBsDowa8E1JGwAgX5DcRlcUBbx+1c9dvZMfLg31hNHGldJgzJpJk+25FbYs8wi/ypgLuTBpT2K0Ks0k391pPXTtUoFa5knzWNwv2Tw21c524Ilwho8kSr6/HjqpP5FUdcqLncG7e2xLyyTp1XxQklLvptduW2SEdWftHnlUX4895W+GFigXU0lf3FAG0W3/LENpUfYzrm9w0cJc7lAnuxSp5gdgmBkR7agrDYC8vf7LKlN3hLvCoEROtptwp/2q3kHlVABjUu+JBN+DJkY23+2J0InC+uU/rid+VpL5RlMk0ToHPhYT8QfchU3jeNjJ7QdS5tPYZO5sXak9YgDoHignvKM28Xlgc6WJUFVaLzO88pcNlQBbidcH1UrUB49dT6tKGeUmKq/w6HmeTBzwSds7LcHUC0yJtXXVuqGscvV/uRK5xDI75abNGh92N1zahU7GTJTQ1GO3CPB6
 s8Pwtz/+
 W9EP003afh1A72n3RctoPArNrAAddvXgA8adq2wZtlQZUS9ndHVcZ87dkSpnQsl32a+nfxZ5+HaMPARtZzcqZHJOdgWilqouES0gUVV27w3wXpg6maNcRrzv4ESvE0fi3+AyHilDiYOOSo7EkkC3hspepJ7GvBbH3JHnf3HX885nIQ+CmkAO9HeHBOKRPAlC+L9iwwVqbY6UAeqUMlbWvtAT7OMxM9WmVEObtrNXAmR/0ofzWuQYHhZmaVkMZvmaSNZkHYtTNYhh8HG6aGVF7WVpLZAOfBmVUkumwKKp948GFb0hX+WO/X6aePYfcQP+JLhWtgBS2KTUsZMw1k+Z5vjOY8v7ZU5tW48MjiQfFIFf96nw4obNNs8BjWBHz7mV6luRJxMveLtEHW8bh0NBqeINMI/uOYfaZbeWSGWCH1Doi2fn/2AvkOTjIB1qGe63FLUfxm/6Qkxoi3PFLlzo8vZmYlQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

migrate_vma_collect_pmd() replaces present PTEs with migration entries
and batches the TLB flush across the PTEs it collects. Normally it
flushes before releasing the page-table lock. If the walk encounters a
large folio, however, it drops the lock to split that folio while a
flush for earlier PTEs can still be outstanding.

A concurrent zap can clear one of those migration entries without
waiting for the locked source folio. Since the entry is non-present,
clearing it does not itself require a TLB flush. A subsequent fault can
then map a different page at the same address while another CPU can
still read from the old page through its cached translation. This
effectively breaks coherency and applies to at least x86 and arm64,
(presumably all architectures are affected). Additionally, on arm64,
installing the new mapping can also violate the architecture's
break-before-make requirements.

Flush the collected range under the PTL before dropping it in either
split path, as the normal exit already does. This ensures that a zap
taking the same lock can remove a migration entry only after the old
translation has been invalidated. On retry, start a new batch at the
address of the folio that required splitting.

CPU 0 (device migration)   CPU 1 (same mm)          CPU 2 (same mm)
========================   ======================   ====================
                                                    VA -> A cached
migrate_vma_collect_pmd()
  Replace PTE for A with
  a migration entry.
  Drop PTL to split a
  later folio. TLB flush
  for VA still pending.
                           madvise(MADV_DONTNEED)
                             zap_nonpresent_ptes()
                             Clear migration entry.
                           Subsequent access faults:
                             do_anonymous_page()
                             Map VA -> B.
                                                    Load VA using stale
                                                    translation VA -> A.
  Flush collected range.

Fixes: 022a12deda53 ("mm/migrate_device: handle partially mapped folios during collection")
Cc: <stable@vger.kernel.org>
Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
---
 mm/migrate_device.c | 28 ++++++++++++----------------
 1 file changed, 12 insertions(+), 16 deletions(-)

diff --git a/mm/migrate_device.c b/mm/migrate_device.c
index c2c5dbe603d8..dd03f6a6f667 100644
--- a/mm/migrate_device.c
+++ b/mm/migrate_device.c
@@ -256,18 +256,16 @@ static int migrate_vma_collect_pmd(pmd_t *pmdp,
 
 		if (ret == -EAGAIN)
 			goto again;
-		if (ret == 0) {
-			if (unmapped)
-				flush_tlb_range(walk->vma, start, end);
+		if (ret == 0)
 			return 0;
-		}
 	}
 
-	ptep = pte_offset_map_lock(mm, pmdp, start, &ptl);
+	ptep = pte_offset_map_lock(mm, pmdp, addr, &ptl);
 	if (!ptep)
 		goto again;
 	lazy_mmu_mode_enable();
-	ptep += (addr - start) / PAGE_SIZE;
+	start = addr;
+	unmapped = 0;
 
 	for (; addr < end; addr += PAGE_SIZE, ptep++) {
 		struct dev_pagemap *pgmap;
@@ -312,16 +310,15 @@ static int migrate_vma_collect_pmd(pmd_t *pmdp,
 				if (folio != fault_folio)
 					folio_get(folio);
 				lazy_mmu_mode_disable();
+				/* A zap and refault can replace our entries after unlock. */
+				if (unmapped)
+					flush_tlb_range(vma, start, addr);
 				pte_unmap_unlock(ptep, ptl);
 				ret = migrate_vma_split_folio(folio,
 							  migrate->fault_page);
 
-				if (ret) {
-					if (unmapped)
-						flush_tlb_range(walk->vma, start, end);
-
+				if (ret)
 					return migrate_vma_collect_skip(addr, end, walk);
-				}
 
 				goto again;
 			}
@@ -361,16 +358,15 @@ static int migrate_vma_collect_pmd(pmd_t *pmdp,
 				if (folio != fault_folio)
 					folio_get(folio);
 				lazy_mmu_mode_disable();
+				/* A zap and refault can replace our entries after unlock. */
+				if (unmapped)
+					flush_tlb_range(vma, start, addr);
 				pte_unmap_unlock(ptep, ptl);
 				ret = migrate_vma_split_folio(folio,
 							  migrate->fault_page);
 
-				if (ret) {
-					if (unmapped)
-						flush_tlb_range(walk->vma, start, end);
-
+				if (ret)
 					return migrate_vma_collect_skip(addr, end, walk);
-				}
 
 				goto again;
 			}
-- 
2.43.0


