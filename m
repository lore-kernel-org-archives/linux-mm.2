Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0EFFA606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 16:43:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Sg5MLhL0
Received: by kanga.kvack.org (Postfix)
	id F119F6B05C4; Mon, 14 Dec 2026 11:42:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EE9B86B05C5; Mon, 14 Dec 2026 11:42:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E279A6B05C6; Mon, 14 Dec 2026 11:42:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BD9C56B05C4
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 11:42:45 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 3E2C0A8DC2
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:42:45 +0000 (UTC)
X-FDA: 85543157490.13.5B317CC
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf30.hostedemail.com (Postfix) with ESMTP id A095280005
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:42:43 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=Sg5MLhL0;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf30.hostedemail.com: domain of ryan.roberts@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=ryan.roberts@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797266563;
	b=nR9Uk72vJAIk0wM4LHcAixTjb7hVPquISy/dNnZKoXxzj3Hlt9obia2VKUyTsVYXOysIbv
	u7uoMn9LxTXXauU6kLVK2cSFuJlWHsvu75wWCd6kzQ6b+uKo2QzuIKhTbuFTMysnrYGCNN
	iRpQocUXzXRvTTbNFc68CQDKQqvtu7s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797266563;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZLsdT7FnRASmWRiu+PFF3kCA4LSa3A5RIoPWEqnx794=;
	b=Wv2uQ0A/xQz3Cps/hlxeEoO3m3lZ8kLdK12q4ATHOb8BWXZjXn3jIei222RmtiELTYqbo3
	N5j8FyqRLHHla3oEoFWBsN67Pke1gii4g51O0EUTvBUBbXp9buSXWPolLHunE5e0rvCVUi
	+hSl+r3TZMtOCZxOQI/ESvyDeO4krbo=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=Sg5MLhL0;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf30.hostedemail.com: domain of ryan.roberts@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=ryan.roberts@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 39B591758;
	Mon, 14 Dec 2026 08:42:40 -0800 (PST)
Received: from e144440.cambridge.arm.com (e144440.arm.com [10.2.199.104])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 5F7693F628;
	Mon, 14 Dec 2026 08:42:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797266562; bh=sim9CiESVIFodaa5VauJYk/eVngkZfnozSZF+G8NNuQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Sg5MLhL0+pud7jsEbpJS+L/dVAwZHGQca/6hhJ6OdNW8IlgQ23bL7cbrkMHkDeE9b
	 TVgVruK6a69Nk02cM9OjllVjJ5AuCgaz5HfFqqJb0DfBijU7BXyK0caZoV1q+KU8aZ
	 IeyTOE7LXVjGcSXVD/tgGjHhXMx6N7Xa4DlIlW60=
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
Subject: [PATCH v1 11/14] arm64/mm: Preserve contiguous PTE layout on reclaim rollback
Date: Mon, 14 Dec 2026 16:41:51 +0000
Message-ID: <20261214164156.176202-12-ryan.roberts@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214164156.176202-1-ryan.roberts@arm.com>
References: <20261214164156.176202-1-ryan.roberts@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: n7gwdi76w38mds7ekz9d6qwe1hr6tdd3
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: A095280005
X-HE-Tag: 1797266563-517089
X-HE-Meta: U2FsdGVkX19LnY/6aZhuVBf0G3TWSHvxGNx03DmdykOUdOgfMzvcZq9wGiGYDrfAe2EAJ6FQ9vpdSA9S7/FLe9rB8DZxW3BwheBcAjkRN1qXM1YDAlNeEHs2dK0/+XIhUVIa/eJXEDA4t3GH51F6rO5OHeSBhc8R7/DTcAJS37t2eWD9qDl5uDwCt2RSIVy2DAIyIwgms88mK2dgkDQP4ZAhuFdTgKCkHAjUuhsTUVny69ioG6rcfq++KhCN7LhiL9VlGtITQUKFbvF/jc35Vrtt7sWD5wc2hpgdXhyj9ePnRHQ04GcPSrrbCYckXSBo/kEtQ6IiDtH4G0mpHpszXLpTS/4Q4ASmg/PX4Ze7x2KTyBshgCXMIzrDtplU1Jw23+QkiPW3b89/EOOyTC5Dn9qjL+cMKem9i9EmojaSuCak/l9l0jiyg2LbPOch7KwE2QLwtrweFawXcqNgcDhhtOKwpjiEkvv34Xy3uUXjQEbxAKt3CYJOgRQD0XVsp3fnHZBK2VKcX+Gy4ZOunMwL6mj+Aj4NUP3q4eM0zKc4IEL4FhCAWAv8O7hZd1QQMp86vzHsEz9GhFvTTDC3Lf9p5w63/9kxwR5+D8EuJVoTLZ6ppEwpJZAwp/lLvl2JlZJIzo06edVKhfkg7vdsNbcOo8pwHSA6v/NjZQFI07Gz2eh5jwkLnPInO5VoHym3tNcBeNklI5/ga6KukrRC/SIYQdhDQjGl6FBB1JPN5oVIqQtrOPHKmHxn/HQfRP6gZUO7cBiA9gKuriEoBn2MA+u+Z9gyNnRJJSoatZ2wN6pZqWzznQL2MjlkcGONUYntcm+z33DppRugg7pJUl1Lx+vKBV3mWGvvi7K175TYPk7+4Qh3dGQ12PrAwDpixtROgRfzFXiBExtbOJFTQ0YWZjabtfGaNVJY5PexUgmQoG5o7TE5/qpad8nEs1AOK0QH6LleYbR4FCpZMPRzbpY8zk4
 khSFhKvi
 XEh+rrU0uhz30MDs8VMJiiQA2Jaa+ORUdbh7+0SSYpamD4HjNGsSXWN1CWMR/VRXQi0UF6/yTdqa2uHVpGhe95EKct/3cJ7+H2/33MCNbJDezz/yqE9TDmul+IAkJQEcSIxNeeyGdfzdYckJUCwuhPvsV9d8YTNv1vFu4qZ9q6SSot2+47xk3jGt60+ZgNX28tFOIxO5L93mU5l8e+J2NKKUZf2lyJvgzsTOfDf6A9Kiq49+Rg8fAv5AlhqWfTj2ssfj+ChKmCcVscgNkabczoG+7PwErwxAMaS/R9+XXTYiaL7vEg0wEneFFK9Y2Yea0hgu+mUT7dfMGp7nktsQibt/QaHcgoRhk4I3ZL+PR8MWGzAWydsTlK3vKsqAPp25l/f5Z48ON7oLhpMwKOsm4DZsSTv6qzGnNvHHDrd/f7WTwrUu3667kQ8cipsfu4Igh55igZgEcEGs/m+FAv3jUvYDOthiqaywwCH6VqbSbkIjUy9wS04PePghtGA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reclaim can reinstall an aligned batch of ordinary PTEs as contiguous
PTEs without invalidating the old translations.

For example, on a system with 4K pages and without BBML3, a task caches
a 4K translation for one page of an aligned 64K lazyfree folio mapped
with ordinary PTEs. The system enters reclaim (either via vmscan or
MADV_PAGEOUT). try_to_unmap_one() clears all 16 PTEs, then rolls back
because the folio has an extra reference. set_ptes() reinstalls the
mapping as a contiguous block while the old 4K translation is still
cached. When the task resumes, a TLB miss on another page in the block
can fill a 64K translation that overlaps the cached 4K translation.

Preserve the old layout on rollback. After unfolding any partial edge
blocks, have the clear sample PTE_CONT from the first whole block, if
one exists. Restore whole contiguous blocks and write ordinary PTEs
directly for a batch with no contiguous blocks left. The restore can
then reuse any cached translations without an extra TLB invalidation.

Fixes: 354dffd29575c ("mm: support batched unmap for lazyfree large folios during reclamation")
Cc: <stable@vger.kernel.org>
Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
---
 arch/arm64/include/asm/pgtable.h | 10 ++++++++++
 arch/arm64/mm/contpte.c          | 18 +++++++++++++++++-
 2 files changed, 27 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/include/asm/pgtable.h b/arch/arm64/include/asm/pgtable.h
index 8bd036b379f1..a7bced9b9b8f 100644
--- a/arch/arm64/include/asm/pgtable.h
+++ b/arch/arm64/include/asm/pgtable.h
@@ -1713,6 +1713,16 @@ static __always_inline void set_ptes(struct mm_struct *mm, unsigned long addr,
 	}
 }
 
+#define restore_ptes restore_ptes
+static __always_inline void restore_ptes(struct mm_struct *mm, unsigned long addr,
+				pte_t *ptep, pte_t pte, unsigned int nr)
+{
+	if (pte_valid_cont(pte))
+		contpte_set_ptes(mm, addr, ptep, pte, nr);
+	else
+		__set_ptes(mm, addr, ptep, pte, nr);
+}
+
 static inline void pte_clear(struct mm_struct *mm,
 				unsigned long addr, pte_t *ptep)
 {
diff --git a/arch/arm64/mm/contpte.c b/arch/arm64/mm/contpte.c
index be78d8602e51..a00a724c63a0 100644
--- a/arch/arm64/mm/contpte.c
+++ b/arch/arm64/mm/contpte.c
@@ -501,8 +501,24 @@ pte_t contpte_get_and_clear_full_ptes(struct mm_struct *mm,
 				unsigned long addr, pte_t *ptep,
 				unsigned int nr, int full)
 {
+	unsigned long first = ALIGN(addr, CONT_PTE_SIZE);
+	unsigned long end = addr + nr * PAGE_SIZE;
+	bool cont = false;
+	pte_t pte;
+
 	contpte_try_unfold_partial(mm, addr, ptep, nr);
-	return __get_and_clear_full_ptes(mm, addr, ptep, nr, full);
+
+	/*
+	 * Whole blocks in a restorable batch have the same PTE_CONT value.
+	 * Sample the first whole block to record the layout left by unfolding.
+	 */
+	if (first < ALIGN_DOWN(end, CONT_PTE_SIZE)) {
+		pte = __ptep_get(ptep + PFN_DOWN(first - addr));
+		cont = pte_valid_cont(pte);
+	}
+
+	pte = __get_and_clear_full_ptes(mm, addr, ptep, nr, full);
+	return cont ? pte_mkcont(pte) : pte_mknoncont(pte);
 }
 EXPORT_SYMBOL_GPL(contpte_get_and_clear_full_ptes);
 
-- 
2.43.0


