Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 85570606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 05:30:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bFNkypSD
Received: by kanga.kvack.org (Postfix)
	id 8C3596B05B2; Sat,  5 Dec 2026 00:30:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 84C316B05B3; Sat,  5 Dec 2026 00:30:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 713556B05B4; Sat,  5 Dec 2026 00:30:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 076466B05B2
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 00:30:29 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id DE2BE140289
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 05:30:26 +0000 (UTC)
X-FDA: 85508804052.06.8DB9471
Received: from mta1.migadu.com (out-62.mta1.migadu.com [95.215.58.62])
	by imf11.hostedemail.com (Postfix) with ESMTP id BE23F40002
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 05:30:24 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=bFNkypSD;
	spf=pass (imf11.hostedemail.com: domain of lance.yang@linux.dev designates 95.215.58.62 as permitted sender) smtp.mailfrom=lance.yang@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796448625;
	b=XGIa42Y8vrLsOE3ZpPxTj3AkXGgblK/oIuPCdEMD1RrMgSrcOtL1ZG2sJBvoeGv4/E+1w/
	pBrFbHDmZT6R2WywZ0vErcQR5Dd4QzCoebU+2BuY6+fHh3dRTJPK6Sq9AbX3Aq6wInxscc
	JHRXpq+v4tdPTDf7Fga64F0bdHRoy7k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796448625;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9gShBiDEfBcxaC2ekOoICZeSR0RzuXbojB8GM7OG8Nw=;
	b=ayn679zd4fIcJr4OsqT720wtA2lKEFosmcxXT084sbNQRcK9X6ZGWSPn4r8yPRAG1tPhee
	Z30WoVIGaw7M364gQdhPVnSZR7lsALAoWQXsfqSLEpAB5MLbFFfUF6tW/5K013ItHneBaS
	B4JuWjA2jy5aMXenRfAfoVqzzOVoDEQ=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=bFNkypSD;
	spf=pass (imf11.hostedemail.com: domain of lance.yang@linux.dev designates 95.215.58.62 as permitted sender) smtp.mailfrom=lance.yang@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=sOD1jKUUyhjeb18zj5EZa7e4c5OasihQja2NmezotWs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796448623; v=1; x=1797053423;
 b=bFNkypSDfdA2Qcx/KD3T5u/4mzp34tCl8Wu95acdGPDrN4fP1pNqe5f4a9Zns1iDQejECHRd
 Q0HGSWXC4qeEjIVBF4uIOCr495zy7g/EWZ358voWszg1ktw0OKESwdYVwIPs+BpwgYWAYG4h9zW
 21EXd964zUpR51h1z++y7/+A=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id e40b363205321f28;
	Sat, 05 Dec 2026 05:30:22 +0000
X-Mizu-Trace-ID: e40b363205321f28
X-Migadu-Flow: FLOW_OUT
From: Lance Yang <lance.yang@linux.dev>
To: ziy@nvidia.com
Cc: david@kernel.org,
	baolin.wang@linux.alibaba.com,
	liam@infradead.org,
	nico.pache@linux.dev,
	ryan.roberts@arm.com,
	dev.jain@arm.com,
	baohua@kernel.org,
	lance.yang@linux.dev,
	usama.arif@linux.dev,
	kas@kernel.org,
	ljs@kernel.org,
	riel@surriel.com,
	vbabka@kernel.org,
	harry@kernel.org,
	jannh@google.com,
	kylebot@openai.com,
	akpm@linux-foundation.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v2 8/9] mm/rmap: re-enable discarding lazyfree THPs at PMD level
Date: Sat,  5 Dec 2026 13:30:15 +0800
Message-ID: <20261205053015.90016-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261203-anon_vma_uaf_fix-v2-8-3d4c746e8839@nvidia.com>
References: <20261203-anon_vma_uaf_fix-v2-8-3d4c746e8839@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: BE23F40002
X-Rspamd-Server: rspam03
X-Stat-Signature: z1uyd64mp4abd5i4r4j75xm4fj33re5r
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796448624-687828
X-HE-Meta: U2FsdGVkX1/BFIIjaCWJkE0qAtHUsjBbYVW9SN3hfOx27XQAIm/iE4AhR2Dbf8ZM5lxQhKES1qixD/z/gJ7zjfWoy8aoE8TWufcmOWQegltSQT0qB1KA8DIY2eVyswU4d5pUZ5x0sJFP5ihak3pTbjgrudIXU1/fsyBPmnYdKgcOux58LjZcsZEGLNB8X2f4djuOhy7Ere7qP0gWSIdLh8ewlpC45eCsWk9YUYvlCvGDE7cV1SlYhnIlZkXguLDKLXCJRwwycI3hIz556G0lBE/cap3aTaj6wcaUgXKTTot4QbfRooJdVm+jOWoeQdeIfa+Jrvt5sFE6LlGQwtP8d50RnzigdohstcMQEL0WZ6h32ls57UQIPVMDfMCLTUwVdL4Dug2c36TSW8xNI24DAzFINAcWpFupG4VdRGmpJNbYaIOYapIWYB3Uury6rLZSSsV8EJ5IbYH7pkmpoXAoEtCUJrHf9xzdpcjXnYv4lxKCZ6jNR/VxCoZLHKsJhCQAEkE27kvbBkWJfqx/mim94DY2eR6JPwep1DEl1i3M4mGBI2UKzc1LPMgsWjYA3KtakVnFizZiD2pyZajG11+R6fjPxbYcMQPg5NFO2mEQteC1sro99zKCVrsybyOyr4GI0EntJhi+5QvGzl8UxtLIcgTbn2se/IjHKH1iNJu3JG9yM9+7SQ3TLUXzihvk1g4fMZzkEnG5oiAz4/lY+AMxKMNV2rDuCZwXC5qg69mxhFiYxUSn+D413LLOzzfBMobTJnzqzl2KwNq/B/AjARUVsS9/ZGeaQpJR7gHUpTJF4Xg0sjQSsJLfmGYFQv9hnw0Y0YgXDQKDsnRu/yFfI7L75zzIsTIIkqcM9Kk/tjwFUmKEC2QGd4zDYWHpFT0GwLtAaGbA1h+pdO5Vu96hLt/We17lPBRcveoA8chdjkhGONQdhlHJHuCNTU/n9WQ0xnK2ubx3AZYdrsRYQjPnUh6
 18thYTNR
 E7DAI4HeBB0BAqz4lxEUCiBTBsf3A1syUiK+YSplwR/VnWuc7xn9ZKAIQyp4TOQbLz67AUmjU8l8nbjFfaQ06bGy74jCvVXGmg45Q7M2kbcfkB4flrOSbEqVF1yvNYj4oy8UNFavCXdvzt9fZRulcR+J8GlZQp2e7wX4E1xrEVgH+Ew+zNrbv2Z8PaOdBVFxJ9CeXdls24f+tfxNE9QdKChkKf8m/9ht7Gy1JfG8Vn1MF8ut2jfzPAbFon7SurYHvdSVjslT/mnPhK33Kc5dKdQ3duImeAxACdr1XFAVaGJz9lDNH4TioAzVA9NPdvbP4H84oRr+RxpSxbtL1gDrnpXDTiGybPYiEiLGrufRUdWGLifGDp7ppMC1r82XvW2r7OXWY5bi4NDhlkul+vSqQudSlSbmwQVHi1pJob+2ntCos6+NSJ5lB32BBUWMoE/ewmzSp
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Thu, Dec 03, 2026 at 11:17:56PM -0500, Zi Yan wrote:
[...]
>diff --git a/mm/rmap.c b/mm/rmap.c
>index f0c17d2e04847..32acae9efc313 100644
>--- a/mm/rmap.c
>+++ b/mm/rmap.c
>@@ -2285,6 +2285,19 @@ static bool try_to_unmap_one(struct folio *folio, struct vm_area_struct *vma,
> 		}
> 
> 		if (!pvmw.pte) {
>+			if (folio_test_lazyfree(folio)) {

Good to have PMD-level lazyfree discard back :D

>+				/* Update high watermark before we lower rss */
>+				update_hiwater_rss(mm);

And, thanks (x1024) for picking up the update_hiwater_rss() bit I missed
back then :)

>+				if (unmap_huge_pmd_locked(vma, pvmw.address, pvmw.pmd, folio))
>+					goto walk_done;
>+				/*
>+				 * unmap_huge_pmd_locked has either already marked
>+				 * the folio as swap-backed or decided to retain it
>+				 * due to GUP or speculative references.
>+				 */
>+				goto walk_abort;
>+			}
>+

Assuming the flush_cache_range() piece from patch 7 is sorted out, LGTM!

Reviewed-by: Lance Yang <lance.yang@linux.dev>

