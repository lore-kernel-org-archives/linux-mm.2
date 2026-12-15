Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5EF96606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 14:24:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YODeVGk0
Received: by kanga.kvack.org (Postfix)
	id 89EDB6B05C1; Tue, 15 Dec 2026 09:24:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 877586B05C4; Tue, 15 Dec 2026 09:24:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 78E5D6B05C5; Tue, 15 Dec 2026 09:24:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 5393B6B05C1
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 09:24:14 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id EBDD51C4027
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 14:24:13 +0000 (UTC)
X-FDA: 85546437186.15.C02385D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id 21326A0012
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 14:24:12 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YODeVGk0;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797344652;
	b=49C3oPkTuVHuawzVkVbltFCQzIaOZeFGI0gdF82EN8ReRrP0IrznTQYrvUGUagjA5hpwEC
	+hREXaadAzJ8gN5ggZ+zxuFBbD+uJBWGixu70D4jTr9O8ymNxb31NYF9thGILbycY+YD4k
	EoSE5vN89J7vY8M/2AiII1UiQy4CIRM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797344652;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GhBLdxr57mVTIICaZbI29XCejiC1KJ33LyXDQy4Jqlk=;
	b=Ytz1KuttHtqZsAU1hEK0LIJl6vLN4uqoo4l9WiIfX8BTFxw4aeRFn1nCgPDcptP+6dZwNf
	Mj9lc3/q/HBVLo4sBMu2oKkCxuJzFFbLHjD7RayJhmbc5+jPEZk4OPdfhghVFTqYz3hJp/
	/wvrNKbPfXQCbnrFsMcg0Ar0qqT+6gY=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YODeVGk0;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7086242B7C;
	Tue, 15 Dec 2026 14:24:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97A8E1F01566;
	Tue, 15 Dec 2026 14:24:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797344651;
	bh=GhBLdxr57mVTIICaZbI29XCejiC1KJ33LyXDQy4Jqlk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=YODeVGk0QqK5fBFk1E3uNeNUqBwToily7N+KtB1DCDKS1/XgWyjgjUuSdfl3z++/p
	 Y2DGwVTupiq92b+AHLPgMUuWARwo0HTBOTvouWq/zmopWtPIKnDSldutP4iu3T5OZu
	 KpDg2RZvrpFw15Yw74o1CjcBn+T0Cao1Kj1yF9Lhe3qA0jbrQNrXuwJRtAIpUX9fCn
	 8uxnAbHCpvZmcH6w/lmudq3ZPpdw9Xi6Ood5k1VFS+q1g3GAhO3uIRsSLMk0WfRCPb
	 pQs4OK6vhyvbwxnuqp6K37omYemcPczteV1tL3wxXquDWwjOWfJwiMKLvoikZR+VLD
	 LFIeEZO8FjVIA==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Tue, 15 Dec 2026 14:22:48 +0000
Subject: [PATCH 2/4] mm/mprotect: do not add error to page count on page
 table alloc failure
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-sashiko-bug-fixups-v1-2-8973fe8293d6@kernel.org>
References: <20261215-sashiko-bug-fixups-v1-0-8973fe8293d6@kernel.org>
In-Reply-To: <20261215-sashiko-bug-fixups-v1-0-8973fe8293d6@kernel.org>
To: David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, James Houghton <jthoughton@google.com>, 
 Peter Xu <peterx@redhat.com>, 
 =?utf-8?q?Micha=C5=82_Miros=C5=82aw?= <mirq-linux@rere.qmqm.pl>, 
 Muhammad Usama Anjum <usama.anjum@arm.com>, Arnd Bergmann <arnd@arndb.de>, 
 Andrei Vagin <avagin@gmail.com>, Stephen Rothwell <sfr@canb.auug.org.au>, 
 Kiryl Shutsemau <kas@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Ying Huang <huang.ying.caritas@gmail.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2363; i=ljs@kernel.org;
 h=from:subject:message-id; bh=Mw/xKepR85WRy1jh81mOyeQfSKf4kJRprk3wb1CK874=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLIVfUtXVkfderbc03Rn8JlpisFbrT482aR1ve+PxT7bq
 e8lin6t7ChlYRDjYpAVU2R5/kV8f5BI2LzOC/5uMHNYmUCGMHBxCsBEuI8z/FNqqo0+saue8+TJ
 mMM6G7uilpdmOv84nzC5YcPrjV77SzQZGfaHW2l4MDZtlFr1f+vqyt83DW1FI4S81/74cHIWg7z
 kY14A
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: rautt4hg7cgwdzedpac4cxqdh9chakgg
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 21326A0012
X-HE-Tag: 1797344652-679625
X-HE-Meta: U2FsdGVkX1+jChlgrSMmICDNTMcbLFUoghCP7OQ8hZqSH1KNEXPxb3H/geLg2tElq58gb9yVKtsSgYaZ9yyTT7AROXhw7e9RLpkFPJFcHZu6HmZTNGV/3f+tPPdY/DVgtW97OjzLKKiOfWkSoKecOuYEbFW1DQPBHGbvVibxh/ZjwsbaPbj4UruNm1uOodKPqaRRyxS08SvFUfPgNAqmz49LA1p6W3/efMfC5Ixibh5ksioPpJ9Wk7+lssUmhte53/pGMHegXPncKd152LVJvNdJ9TmN9CQ65irsPydvYyX4Ewo0HLENAxsxRta+PaeFtSYkJ/kZL3O/0YdArCLyxhrsRxzZAOcU8QXjFl43clqblJJtdO24LscwyKZcHypTMh5eR1bp6k1QYPOkxL5hxO29AV0CjLtRENDKTR+E36GVSA1hPwktqjBBf67Obb5HYzRBqNXiOAVez0rys6S+S0StEKVJsQkIrzYuVTymF6fm/DWkGZp/HzZAB+pPNCb9iIoWk6wEFuYzDn4oltHAQoqcrfKN8fC0iA3/BiQ3R2MRbdEUwDcrFqVerMRGJbR0034NGzo29jPuLyMDkChLccOSnpvVNuSJEWdrH5T+XeFOiGnaNhLHzU6r1heI7Ub87XT5nYEDsTdmVrKyR6egZ1/+5QiHCpP0GzfqYZsOmgx2Adm4J+PjyZKovHodIK2D/g3bueZtFbMrV1zE0wsuPnUwShOhW8NNEd9vKjwbhqMKip2qPSqMqNiGmLsxfW22oQNUzo+RU5q82kN7BMew1EZ4L3/k1sXNYSkKgIdAI9BixOBbNdhsL/2r3hWVnNOC2HqNcDZvRbkreaokv4eJzn5rfjF/EKAC3JlIzIfT90d+BohB+GJ8T6uAMDcYwPuwTTy3OGs2iCAQqIqkKuzH6HuaR7sAE00QH0HjRdQbfwys6DAR+KVCiPcfyLCBO7I7byqvs0kTjFrwJj6ZkeA
 X03GENg9
 58RIRZFjxvG1IXoqJsGmVGnvwgjLl6SGyNvgBfdbbJZrQVrd87Fv7QfXyGG/nsnWrREQE2zDuk2l2iJRkWmNkM5sJbp3UTnBwnC3oJhElCvIsjH15b9zWZuLrt88HdIYChSnQwH7NA0HEnL6nspQlG/EiIXMDt5T4PPMckyQr0+pMcySRioTkP3IeN8ZZiZaPQQN5pxtLSxY1RF2I5RpWrkLgX0NeYkYKV0yv5saBVDFP6XUyGB/3kpfa+2Wt7SxPxgCEehpIeKNq1A8lZ29bpTBN/AogKrwG669E+DbA7jUWOqVC5DGyCCA9ISMyZamjH1WAK53zTgJeTf4x53ZKo4BG0uj0A3RDcQ+PpdpY98ZdC7xb0vpC8DQaSYAJyt6aIFQa46yZFwK0c+bQ4XGwqAz0u/MvDWYvdMNiBN/DUkY7n4UKcCpYW055MCGghH3kXQxogXGUbEb0CyZU0gMMPeIw6g0A9owx19UchECsVXRiZvrGMWUcgSPQYp91yEYKcFjXbKFaRgTMO5eF5WbKwqwq9TPSsDRVsG0fCQwctD/rXBE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since commit d1751118c886 ("mm/uffd: detect pgtable allocation failures"),
change_pmd_range(), change_pud_range() and change_p4d_range() can return
-ENOMEM if a page table allocation fails when populating uffd-wp markers.

However their callers add the returned value to the running page count and
continue the walk.

This means that the error is either reported to userspace as a bogus error
code or, if enough pages were otherwise updated for the sum to be
non-negative, not reported at all, leaving part of the range without
uffd-wp markers on apparent success.

Fix this by checking for an error at each level and propagating it.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Fixes: d1751118c886 ("mm/uffd: detect pgtable allocation failures")
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 mm/mprotect.c | 25 +++++++++++++++++++------
 1 file changed, 19 insertions(+), 6 deletions(-)

diff --git a/mm/mprotect.c b/mm/mprotect.c
index e18d4e12fc34..f14edae98602 100644
--- a/mm/mprotect.c
+++ b/mm/mprotect.c
@@ -620,8 +620,13 @@ static inline long change_pud_range(struct mmu_gather *tlb,
 			}
 		}
 
-		pages += change_pmd_range(tlb, vma, pudp, addr, next, newprot,
-					  cp_flags);
+		ret = change_pmd_range(tlb, vma, pudp, addr, next, newprot,
+				cp_flags);
+		if (ret < 0) {
+			pages = ret;
+			break;
+		}
+		pages += ret;
 	} while (pudp++, addr = next, addr != end);
 
 	if (range.start)
@@ -646,8 +651,11 @@ static inline long change_p4d_range(struct mmu_gather *tlb,
 			return ret;
 		if (p4d_none_or_clear_bad(p4d))
 			continue;
-		pages += change_pud_range(tlb, vma, p4d, addr, next, newprot,
-					  cp_flags);
+		ret = change_pud_range(tlb, vma, p4d, addr, next, newprot,
+				cp_flags);
+		if (ret < 0)
+			return ret;
+		pages += ret;
 	} while (p4d++, addr = next, addr != end);
 
 	return pages;
@@ -674,8 +682,13 @@ static long change_protection_range(struct mmu_gather *tlb,
 		}
 		if (pgd_none_or_clear_bad(pgd))
 			continue;
-		pages += change_p4d_range(tlb, vma, pgd, addr, next, newprot,
-					  cp_flags);
+		ret = change_p4d_range(tlb, vma, pgd, addr, next, newprot,
+				cp_flags);
+		if (ret < 0) {
+			pages = ret;
+			break;
+		}
+		pages += ret;
 	} while (pgd++, addr = next, addr != end);
 
 	tlb_end_vma(tlb, vma);

-- 
2.56.1


