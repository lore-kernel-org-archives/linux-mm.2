Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7218F606A329
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 19:00:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bfXjSxLV
Received: by kanga.kvack.org (Postfix)
	id BAD1C6B05B5; Sat, 28 Nov 2026 14:00:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B845E6B05B2; Sat, 28 Nov 2026 14:00:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A9A116B05B8; Sat, 28 Nov 2026 14:00:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 781696B05B2
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 14:00:44 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id D991C120307
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 19:00:43 +0000 (UTC)
X-FDA: 85485444366.23.510283B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id 0A73C140002
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 19:00:41 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bfXjSxLV;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795892442;
	b=19qGk0Q9SFN8+P15SqdXYL3NjgjSJf1Wj5ygbu/NYbapbos2tAOE/4a7eF9sKpErRRNeGh
	klP+Ud3zjS6IGeP13JQAbuVcD3ahB0C9q8LrmJ4hswjE9bnqm/VoKKWj2LdmOpaRiLFrJf
	4tPZ00bCE0v1bbirzZhZBedZMf6gChA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795892442;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bdRKRFKagh7ahfwk2gV4n/6foyOOG7uiXbJX19kNPyY=;
	b=o+m8iAc/9W4wILCIlr4jOdQ8RsIFHA2GgaR6E6FvdzoEzYrpMvkEqh+rcc3Rc3Wfn7OwOw
	2KVojRuejD9gg5WHisCzW8J9aSRaopyup3blO5GUgeeqfLAncDZeJrw2a+R6MOcnxqvaqs
	JNaf9VY1r/yHSjC/bqIvDld3so9amJ8=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bfXjSxLV;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3F5714493C;
	Sat, 28 Nov 2026 19:00:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 042A01F00893;
	Sat, 28 Nov 2026 19:00:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795892441;
	bh=bdRKRFKagh7ahfwk2gV4n/6foyOOG7uiXbJX19kNPyY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bfXjSxLVgZwSG7GBBXT+G2Of6CbqX5JPHuhKrMRd0/GXQBvS+I/cpwj2sX+cfKRNA
	 yOOn76JqF2ZnZueEUOY17gaAqOkzNm3zKWe8IIXT1TelhNRRx0dXEuF6O7gYv3BA7r
	 +auRvsVbe1lOZqQE2DsuWixD+jwiNqHIitSdsX7TNRa81RMgoq8VPz8ijvn1kCs4F6
	 BItFLaLgW8OKyv8mVIV05FBhYbJqaIa11/8i03zs6t5mLWfi9G1UBXJ2jEZaihwGps
	 gQgqViYGKEki7c++EPcy9P+FNDdC5QnU32MBagYSY/m1RzcfOhFfLIsAXbm4D1F1We
	 AxHn5zHO2pWTQ==
From: SJ Park <sj@kernel.org>
To: 
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [RFC PATCH v4 1/7] mm/damon/vaddr: advance migration attempt in folio level for filter out
Date: Sat, 28 Nov 2026 11:00:26 -0800
Message-ID: <20261128190033.164440-2-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261128190033.164440-1-sj@kernel.org>
References: <20261128190033.164440-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: om73dxfqrw61n9k3nxnbta77y3jui89j
X-Rspamd-Queue-Id: 0A73C140002
X-Rspam-User:
X-Rspamd-Server: rspam03
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795892441-190214
X-HE-Meta: U2FsdGVkX198hlUWRwkARCD8dCT6bJOTPrtTryUiA3uzjhIeu5gKlEzqEHE7Qo6URulySEvcVWdRs5l26gWC+eH27Lvlgt9T0xzRXW9jK4CUmDAZv43v9IHAKyauVjP9H5Q+nTNgGFaLNlDJxKttVi1vWu0fbBZwa/+XA+YXNhIhp/Hd1tb8aTTRvBht6efhWh3TYM3k5n/ThXTsXr7mO+B3gd7ABKLjf3GfdUcWvnQ9YtfgDbImM7dML8viouOUAXbSISFuI6F5rHlyfd/fA7CLzANddAwO2ppzNDLVwbvj0LRSvY6sKVmdL5I6An4YOWhw+DfXxjLKuqTwQvTEXonO7ceQEPTGo4RghZm1V/qm8UE++XMj9jCOSVLFeUIdCvLBbAKnbP14sxsop9TXrvlDm+EcLKphkDbqIR29ClY11v2a1/fQdgDgEo+LSTYEo18+Gmosw7EPd5A943150lKllbh7wE7uiP07C3D1wuPyi59GTmHWYmesFzirYUIo2/uw/bMmM+JLLHgKI5KOjLY7Ho2qBNeGvzP9IpSMmapqGocTr+FsuUCN3zwQ152H0lSABiwPXd9Q24+5aAdQEtl2Qx0wGgpfAYz/4OJ6/g/GMdMVd6vFzhbRe7mK8QBdtQIfBdfQH7Dsl/Bb8PuU6K+gx2wM6b6wv2W2eN2N91h4CuGcBhsaKSdmw8Fdw/XDzWOFRxr10OGFLywZ04Jk0SaBnpxYpHDrO+fWofYAe9UlOe3nKrgwdc6JpPdtaAP2lNOjf9PnNWJ7RzyLEmse9SZZ71N/R2u1Z/93In0llQeNV03zh7qYTzN+jog853JIfSGJP8XasMP4LsnZ33bIfJk0BYWckE7uNv5IejngeII8ioOUqDe7Vz4XA15D+obwrzc8U8OFedG2a4wFq7SCXGyNzk4JZwbkck2fTxOU6DByL4KOuvlA0cIJJmJ5oJqkiY/MpfyYs4EFKyqgPZJ
 eiSB9QcP
 HrQFDApCPz/3KjrOlK7ivgi/G9nmOjP93ca6fGl7rZFmA2qt/YAvWestEP3L5BekCxiSIhQ5k/CFDVuZ+cqEwHMYtsBC42WnKFGaMEfc/u2uGo3G1U4CKueEq+Dww/UNWcyEJH56MtrBTeYCbyclKJXXWccX6oLMefT6tD0lIBXwoVX3ZhegLfudm0JfEw2Fu7EGi71H4JanQHY0ChZOu0lEIsPToWjnJmex8DPtcIh8U+clrYcZuUT0ovms20B9sEpt0Ts74dFFFwn5jJ2NAJG81x8bYn6sO1WrCpS/l6zXfjrBKitFDeD1+ymOvw1oABLroGKHlUkPvaduFE5i4jFarziI9Xr8G+JmyoC8FJvEa31uFMl3LG3quKGPjPCCVMzBXwh+OAR7WzfJq/M44yT/b7zEbjoCt2jn6E2G3osj9X49eEbiB0+cEGGbNRulVlSRpnWr2vvSPV6QlEV9ElWigfivewQPdeYvclHDFnZUl3TfGKP2V1scrCg5w8uAQC+8tGSEvrOUVmow=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

damos_va_migrate_pmd_entry() finds folios to migrate under the given
pmd, using a loop for the pmd address range.  The loop advances in page
size if a given folio is excluded by DAMOS ops filters.  DAMOS ops
filters work in folio granularity.  Hence it is more efficient and makes
sense to advance in the folio size.

Advance the loop in folio size for the ops filter out decision.  For
that, do the folio size based loop advancement offset update before
applying DAMOS ops filters.

Closes: https://sashiko.dev/#/bug/linux-67c34df7-6dfb-4e18-9ce0-0d26915e5785
Signed-off-by: SJ Park <sj@kernel.org>
---
 mm/damon/vaddr.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/mm/damon/vaddr.c b/mm/damon/vaddr.c
index 750e643e020f..ca7ce9bd96e7 100644
--- a/mm/damon/vaddr.c
+++ b/mm/damon/vaddr.c
@@ -883,12 +883,12 @@ static int damos_va_migrate_pmd_entry(pmd_t *pmd, unsigned long addr,
 		folio = vm_normal_folio(walk->vma, addr, ptent);
 		if (!folio)
 			continue;
+		page_idx = folio_page_idx(folio, pte_page(ptent));
+		nr = folio_nr_pages(folio) - page_idx;
 		if (damos_va_filter_out(s, folio, walk->vma, addr, pte, NULL))
 			continue;
 		damos_va_migrate_dests_add(folio, walk->vma, addr, s,
 				migration_lists);
-		page_idx = folio_page_idx(folio, pte_page(ptent));
-		nr = folio_nr_pages(folio) - page_idx;
 	}
 	pte_unmap_unlock(start_pte, ptl);
 	return 0;
-- 
2.47.3

