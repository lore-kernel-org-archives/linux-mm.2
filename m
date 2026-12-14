Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 65597606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 13:16:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=WIlyaO16
Received: by kanga.kvack.org (Postfix)
	id CEB1E6B05B3; Mon, 14 Dec 2026 08:16:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C9C2F6B05B4; Mon, 14 Dec 2026 08:16:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B8A196B05B5; Mon, 14 Dec 2026 08:16:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7BF1A6B05B3
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:16:18 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 12F82A7AFB
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:16:13 +0000 (UTC)
X-FDA: 85542637026.22.EEA85C2
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	by imf08.hostedemail.com (Postfix) with ESMTP id EF48A160009
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:16:10 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=ideasonboard.com header.s=mail header.b=WIlyaO16;
	dmarc=pass (policy=none) header.from=ideasonboard.com;
	spf=pass (imf08.hostedemail.com: domain of dan.scally@ideasonboard.com designates 213.167.242.64 as permitted sender) smtp.mailfrom=dan.scally@ideasonboard.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797254171;
	b=bis50ul1n9Yikhh1k5+cC3D8g7adKt8G/klO8fPZA3S0DW0m8w9deo0hG+n6cxAkcbrF/+
	NT0XxGqNZckjLKm70A6Uj/lEP1nRSin26pOnyU+qJ2ty7u4mLaKPZ00KJY9mp+FBmFrHy6
	UjQyq+Tr+cpFdY/+7uG17AdVA+/hJpY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797254171;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nFMY870J47pKiyYTqkTaUd02EbtYW7DxN74TDqyEFpA=;
	b=TphiWFpWw/N97QqE29vO2njNV1DspITPyepZzUI4ZR3nLG/sqOP/PMH6LeGuK0uLbxueet
	DuszqLV8mv9C5jXIxaTKAEbvVru0/dNtCqclIH5K9cuOHDTzvllUdVfb++IKAYlPVnJ+w8
	49+t6UcU7vYLi9Os7HR7r71LJ9d53Ps=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=ideasonboard.com header.s=mail header.b=WIlyaO16;
	dmarc=pass (policy=none) header.from=ideasonboard.com;
	spf=pass (imf08.hostedemail.com: domain of dan.scally@ideasonboard.com designates 213.167.242.64 as permitted sender) smtp.mailfrom=dan.scally@ideasonboard.com
Received: from [127.0.1.1] (chfd-03-b2-v4wan-176392-cust229.vm15.cable.virginm.net [82.19.20.230])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 6F2A3C59;
	Mon, 14 Dec 2026 14:13:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797253999;
	bh=yOP0Vx1NeXfQ+abM2cSFgGzpP0i/MEFCQPY1W+HVxEY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=WIlyaO16Ct9l+yAb6NjSzjsfGTcyV14R16EPmTclQHt5u+2wDgfpsXJiskgZ8mE7g
	 +G+JvfFAxPVY7Z4HgqGQeD2XIFq7hHAsghS8coO3DHz9+HBV9511Ty3qYfOxcf/Mzq
	 aREodmxEcXz6lj2QfLeDqPO+AXRKgXsJbugrIaXo=
From: Daniel Scally <dan.scally@ideasonboard.com>
Date: Mon, 14 Dec 2026 13:15:52 +0000
Subject: [PATCH v2 1/2] mm: page_alloc: Add a "lazy" flag and use it to
 skip page migration
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-lazy-cma-allocation-v2-1-699b2f27708e@ideasonboard.com>
References: <20261214-lazy-cma-allocation-v2-0-699b2f27708e@ideasonboard.com>
In-Reply-To: <20261214-lazy-cma-allocation-v2-0-699b2f27708e@ideasonboard.com>
To: Vlastimil Babka <vbabka@kernel.org>, 
 Johannes Weiner <hannes@cmpxchg.org>, 
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, hughd@google.com, kieran.bingham@ideasonboard.com, 
 Daniel Scally <dan.scally@ideasonboard.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4423;
 i=dan.scally@ideasonboard.com; h=from:subject:message-id;
 bh=yOP0Vx1NeXfQ+abM2cSFgGzpP0i/MEFCQPY1W+HVxEY=;
 b=owEBbQKS/ZANAwAKAchJV3psRXUyAcsmYgBrH+wVQVgMOzh/YmKAPEtg60BXvrzXIy7IcNRC6
 y7IfU/Q4aGJAjMEAAEKAB0WIQQqyuwyDnZdb+mxmm/ISVd6bEV1MgUCax/sFQAKCRDISVd6bEV1
 MpksD/0WJ+L2kwBg0X7/1P12NJy1CSOgwmgJBSh4o04PReH400fR7hFprZcpj4jE3H6rbhPYf0F
 uiBiYjicRdn2t0yZSJ8h7fZo+Zd8WOTLNxCTZoHpHVWrfkeVdP+VkGqXjsKFWyM5h6mJulzgGGR
 go7dy3x8Qqvs7MelDovizJDjWc69RGtyePS7jUUqoD+HiJ2/peCRCMAxAU2xuKB6virprPwmIpH
 Pi1PGpPtYiMJXSJ8RrIEYs8vzFulr+OJBwN5VwCWMoU7LMUvmrpXhqJi1GAtpLZNRlk+10QTkZK
 zi1SkoSzRfYQy2x21pbbkqzDLt43fuYHz2cS8CrYyye2dMAWTvoRVWYnbEGeD3aEow0hzPAM8Vz
 EH91XVX+9hVerTGt6rYpnwpTP1t5IoSxOOv2TjvIksC6Tqi4/ODfay2yFtXGQSZ2gWKbZK+TWND
 ybH1+ZvnzhHs/FV+LWVAWDDU9QhZByzk80dAg3hP0jzgCB7HpFlb9+jo/v8aMcyrF+D3D/rLHuX
 i6ncNr2QCQFlOnZhF4+s3wCU8umoiu5zrwaDCZxdfyv9l+O92CrZtk+i37TtUDUF4Mq5jhKQ66P
 7H2SirQYh/uQgH1x+w+C9lub8xy8XGhXftva7PB0WgdeeVazK31sW+K//78q3mWPQLRMfIMsiOZ
 uTW+gBrd7dSs8xQ==
X-Developer-Key: i=dan.scally@ideasonboard.com; a=openpgp;
 fpr=EEC699ACA1B7CB5D31330C0BBD501C2A3546CCF6
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 3scuj9qmb5ajeibe76o188qw1ita7rz9
X-Rspamd-Queue-Id: EF48A160009
X-HE-Tag: 1797254170-779227
X-HE-Meta: U2FsdGVkX19NxP3juUU6dmpYmwiWr9/jIOP0bCnyUgyCc0OsaPhylkqsPPqE1epQ5VyFcCNRkoenweO7dvXfHdSS6JbzIULf4Zx1R7hQ2NYsPm1v4aJS3SM4pffcDnZou9x8DeiE0rHTxu48HV+DDwkW2cQZrkrAkq0SvY6YbzBcMB6cH/lcBPATg4KFullECrJcIKz5bfByaYJKtUbbYo+fFTJ59oBG/WA+pvjtuZaQwEhFCHfdNolgR2vffw0+l1rQyakqBqhrvT033XIiwOWNqwkpJSBvdD7D8AIr0zMn9msZIdd1V/ztvOmRoaa80BEydKjw0JQlX44ZhvN5g0b/3UjC+7pYOrLVsh6ygTMJ/NWHFWnI3WPpadkSFk3Kkka8Ou1Z9ROdiE1xiZ/pF3khQFp/LGYtpYrJ4AWl72zwHwJRY0Exo+Poo9mwSldMXTPbpVYuLDXMdpaJY+98vdDSu3fVh4RtI6Sj79qjjpTr7sn18wcs7SsKtONtco+HVGjDJr+lWCC5gla+0dji5XtauZqqbaZHkoWgV2f9jenKkqlv2Mm7xAwlJS4M+/iiYZJ4meKf9iG1+fPvYRX+s6q2L9OR8oWbOcTPcFZr4ybzo4jky5V3PNiR0yFh9WPBAUCfodmgDQjlhfZ+1v4ETKHeU9Od4iXKRzvjtEyP3tYYCZCydN0eNFQWW6IPMKxlAYEXw5hYoHo26Q94teqVG09HcUFFbrcC8jlKTTYg8J7KC94dNQrZddeHb83O6VB9/2Ms460/AL5We6quQ/9tZkdJyuqAAJEPpASiMq+Tx7MHvvLVfOY2a3DSEDU5X/o1nolHc7Iwu37O7ytViYX+tiCvgcEyLudU60Fvz4Pqw7yo8MTPzMWeXOjgqAZdKIYuXTX0N7eNlxsc344YdVfI619xuJqQzVo0gIQTO7qbM8S/GD7SmmPfgpmicm8EeqHj4GvTJfAL/lZrRqqCF3h
 zjPhRSdX
 nNwZ4+rNmGHB9ZExzPFqnc1mrCgwvqbIVQpsQriJAiSstj2TkAsRTIWuHkc0wPPXlthGUI3z1wds1jzvxVusQs0TZyeNjrEqAN/gFTLYVGoXFn1iTWYDbdxqviRDVvZv5ljJUMLD3vgJPa64P4SkZ2OeoPU4HqyX62QaWrYteUS3LqC08iQNNCotzIK89thBHlKMiu2XQ1uAN7FZnfaCycDIFHTHOA3TEqayWO0Y4lDFptINPfgsa7GThr1PzoAPHMv18mR/TgByXpJwLL9BbI33ZirzAuHPb1uGp5X/5bpousIhQl/HqHaArTV23oMaEaJtJ9MAgyh78+OJqH6ZVddQXQcF0cJ/GtXLIC1WG0M5DKhwD0tb1d4xMpzbCWj/hnDvwM48+rKY2KoNcuCQwVEqVo6mRfFFzOFL5IK28Dzo+32TDDTmwTSfsCpunfLmS/gu/T6IKSTis+Kv+YXXUcR1XSnQ4Asr4oNxclm4rh8Vub3ANQ7WuSizgrJMJW03QZ+YVxmyCbw5Bmgd26cBc/F+EHQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The lru_cache_disable() call in __alloc_contig_migrate_range() can
cause a performance hit. If we can successfully allocate without it
that would be preferable. Add a new ACR_FLAGS_LAZY to tell functions
to take a lazy path for allocation (I.E. prefer fast-failure over
slow-success), and use it to avoid the page migration step within
alloc_contig_frozen_range_noprof() entirely. This will mean that
allocation becomes much more likely to fail in a busy CMA pool
because no pages will be migrated at all, but will allow a successful
allocation of an already-empty range more quickly.

The caller of alloc_contig_frozen_range_noprof() would be expected to
re-try the allocation without ACR_FLAGS_LAZY in the event that it can
not meet with success through the lazy route.

Signed-off-by: Daniel Scally <dan.scally@ideasonboard.com>
---
Changes in v2:

	- Skipped __alloc_contig_migrate_range() entirely when the
	  ACR_FLAGS_LAZY bit is set rather than just the calls to
	  lru_cache_disable() within it.
---
 include/linux/gfp.h |  1 +
 mm/page_alloc.c     | 50 ++++++++++++++++++++++++++------------------------
 2 files changed, 27 insertions(+), 24 deletions(-)

diff --git a/include/linux/gfp.h b/include/linux/gfp.h
index 63a7654c725fcc8854159130ebc106e611c15b23..b0d53ad7885ec726857379eb8a9b999e2350bdb9 100644
--- a/include/linux/gfp.h
+++ b/include/linux/gfp.h
@@ -386,6 +386,7 @@ extern gfp_t vma_thp_gfp_mask(struct vm_area_struct *vma);
 typedef unsigned int __bitwise acr_flags_t;
 #define ACR_FLAGS_NONE ((__force acr_flags_t)0) // ordinary allocation request
 #define ACR_FLAGS_CMA ((__force acr_flags_t)BIT(0)) // allocate for CMA
+#define ACR_FLAGS_LAZY ((__force acr_flags_t)BIT(1)) // take the lazy path
 
 /* The below functions must be run on a range from a single zone. */
 int alloc_contig_frozen_range_noprof(unsigned long start, unsigned long end,
diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index aa1ed599c7c6b7ed697e9015b5e024c46b16c28c..f62480b0faaa92c99dd3c1235b1ee2f437d53175 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -7407,30 +7407,32 @@ int alloc_contig_frozen_range_noprof(unsigned long start, unsigned long end,
 
 	drain_all_pages(cc.zone);
 
-	/*
-	 * In case of -EBUSY, we'd like to know which page causes problem.
-	 * So, just fall through. test_pages_isolated() has a tracepoint
-	 * which will report the busy page.
-	 *
-	 * It is possible that busy pages could become available before
-	 * the call to test_pages_isolated, and the range will actually be
-	 * allocated.  So, if we fall through be sure to clear ret so that
-	 * -EBUSY is not accidentally used or returned to caller.
-	 */
-	ret = __alloc_contig_migrate_range(&cc, start, end);
-	if (ret && ret != -EBUSY)
-		goto done;
-
-	/*
-	 * When in-use hugetlb pages are migrated, they may simply be released
-	 * back into the free hugepage pool instead of being returned to the
-	 * buddy system.  After the migration of in-use huge pages is completed,
-	 * we will invoke replace_free_hugepage_folios() to ensure that these
-	 * hugepages are properly released to the buddy system.
-	 */
-	ret = replace_free_hugepage_folios(start, end);
-	if (ret)
-		goto done;
+	if (!(alloc_flags & ACR_FLAGS_LAZY)) {
+		/*
+		 * In case of -EBUSY, we'd like to know which page causes problem.
+		 * So, just fall through. test_pages_isolated() has a tracepoint
+		 * which will report the busy page.
+		 *
+		 * It is possible that busy pages could become available before
+		 * the call to test_pages_isolated, and the range will actually
+		 * be allocated.  So, if we fall through be sure to clear ret so
+		 * that -EBUSY is not accidentally used or returned to caller.
+		 */
+		ret = __alloc_contig_migrate_range(&cc, start, end);
+		if (ret && ret != -EBUSY)
+			goto done;
+		/*
+		 * When in-use hugetlb pages are migrated, they may simply be
+		 * released back into the free hugepage pool instead of being
+		 * returned to the buddy system.  After the migration of in-use
+		 * huge pages is completed, we will invoke
+		 * replace_free_hugepage_folios() to ensure that these hugepages
+		 * are properly released to the buddy system.
+		 */
+		ret = replace_free_hugepage_folios(start, end);
+		if (ret)
+			goto done;
+	}
 
 	/*
 	 * Pages from [start, end) are within a pageblock_nr_pages

-- 
2.43.0


