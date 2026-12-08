Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 29D94606A32F
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 18:12:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lnNGMBFT
Received: by kanga.kvack.org (Postfix)
	id 450996B05B3; Tue,  8 Dec 2026 13:12:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 38B5A6B05B5; Tue,  8 Dec 2026 13:12:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 204B66B05B7; Tue,  8 Dec 2026 13:12:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id A04686B05B3
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 13:12:28 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 24AA4A01BE
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 18:12:28 +0000 (UTC)
X-FDA: 85521610776.23.4751D37
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf26.hostedemail.com (Postfix) with ESMTP id 79AC6140017
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 18:12:26 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lnNGMBFT;
	spf=pass (imf26.hostedemail.com: domain of vbabka@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=vbabka@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796753546;
	b=KMhMZyzSB1rPoBRmBWOcUKQM00cZ0zfSJATPh144ncOhi9YS7VsFqFVmK1zUAoDiRzi0us
	5WOmvwXp+NLGulug42h67z9HR8qqVzkOzl7e9U/CbZnr2HdBjVk+JLJjomadY/YrX0lrts
	2O5pWegw+s7dSxFKSUbNeOH6nKay3Wg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796753546;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vIYjSQHUNRfkgPhsC4guc1HpBBRviedMEXU9VuYuftc=;
	b=0ytw7Lq/p7bgcbE/Y5FIMxVNR/7e7/lI2uZjwywimvSf8Q7ejiLyEZt00NvjHXqZQ7kXkV
	YcMJLkBr7X9HJ5Z67kknhci7xuAtJXFcyivZuqcBv8kAVNB0e4EhJS9l3JIE/Zqalo6W7D
	eqGPQTi3De21fCKW6wc33Pc/8uWbKRI=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lnNGMBFT;
	spf=pass (imf26.hostedemail.com: domain of vbabka@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=vbabka@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0258160E7C;
	Tue,  8 Dec 2026 18:12:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02B151F0092B;
	Tue,  8 Dec 2026 18:12:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796753545;
	bh=vIYjSQHUNRfkgPhsC4guc1HpBBRviedMEXU9VuYuftc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=lnNGMBFTDng2gzMO00qqAVriDiyJ0z8dFTznMUQnyU1nHrjbhZnfnxcqRSsLOLQvu
	 HYK5eOjN3ZURHavFt/FAuQY4zH2xpxrhRMe1xE1qSsraFgNHlh43ahugOGMw/+fzYt
	 UlwWfQ48ncGvEjQV4B8Fi5JZGQdft7/XN6ei2YjD0/FgVltPgiRCjVuK+RwBNb1HsA
	 yQlbipKIuaEdGi+pqAHCb7J9u4jt8EsiE5HmVwQQ+HCKSzMj/ADOVHJn4qpHsnC26u
	 p7xnR7fmpd8ZgQ19lCOkvjKEas88sjtZpknbJeXWIDJpT7R6TnnqdDrHvxTz4f/lxw
	 FY6X2VOoFg+GQ==
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Date: Tue, 08 Dec 2026 19:12:02 +0100
Subject: [PATCH 2/4] mm, page_alloc: honour defrag_mode in the bulk
 allocation
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-page_alloc-sashiko-fixes-v1-2-ee7f3bb197d4@kernel.org>
References: <20261208-page_alloc-sashiko-fixes-v1-0-ee7f3bb197d4@kernel.org>
In-Reply-To: <20261208-page_alloc-sashiko-fixes-v1-0-ee7f3bb197d4@kernel.org>
To: Alexander Lobakin <alobakin@pm.me>, 
 Mel Gorman <mgorman@techsingularity.net>, 
 "David Hildenbrand (Red Hat)" <david@kernel.org>, 
 David Rientjes <rientjes@google.com>, Gregory Price <gourry@gourry.net>, 
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Shakeel Butt <shakeel.butt@linux.dev>, 
 Kefeng Wang <wangkefeng.wang@huawei.com>, 
 Usama Arif <usamaarif642@gmail.com>
Cc: "Harry Yoo (Meta)" <harry@kernel.org>, 
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, 
 Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.0
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 79AC6140017
X-Rspam-User:
X-Stat-Signature: xersskqz6f9wig5w4hsp48gscmroxygy
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796753546-591675
X-HE-Meta: U2FsdGVkX19YWTc+i5LC6mWbXBvQPOMq8tqREpNvgSs69fYyE5HiJYY8w5Tx2Iro8d7n7QYiw3T49EYuOMRd10133z2ASpnpVNj3IxTNQIpXzd7Yf0BbLI7tqQ1p5xxeISCHkUhH+DLhxmr74mLeXvpafkH7xTgXkG/yjk7t1EYwymo/cnjOQf0UmEkIuCUiH11sD/NIeF675vh+I6QEgafxEB9mYYEGSGeyI0YUz+OnCJT6kg4z7cqWby4N3YzrVx4txoiYyyhvY9nLd1fePMZSHVRvymu/rx/zUDTvGkp/DtofUY9Keu/+QTaXGnyPyq4FirG2+a/XN0CpJ12RJ9Tbwq/4e/DO1qUUKeGPWWY4A1/yMGYrqz83W1A0EyMQ1IUFwstfMzpfB7MfrAKSIsRfugMKqmpay33wm6qE33yI+eV1MUnT8mBawqYCa/TiIUvfUODWBlsaS5loLwwtAAuVdZ2EFNYcWq6k8p80CUXCFwAfDKpqFBhAgHvUjrR78IJvnlmTYiisiQDg5Rs0xPaEfUzLPxqDK3NNlFIL/4jSGK2fpmbJYqkHQ+xG+FxRk3jXSy83lTUW13BtDh18l2yUh+ST/MVCULOsD+4LU4idhAcfnFNC5inyOdhJ21csEAJEQXfe54jchTd/j8ySFWF57gbyBc3UjxV3OetLrdfy1THANqvgVtXeT7F0vI0a5kc5gFl0ePfGlR5OMZqi7P+FJegxeGKCzWRYxPFkG1vfE/uxQ///ICWqlA39if/ofi/EMpbG8Flv0UyOtu7pAXRG6bff4dpWX8VQvPI3FvxZntsP3s9qve0yEvzb0R6omsdywIfNSQL2Lb3Sa4KXnNEWvlqmTquzQggOijMzrDAS+yZO2NdBUX9uRX0Dsi70HnhSEd1UmRjZV8bbCt++rgZOdpNYvjZERqJeasBYQWOX28Wv8MouqSLJI2kTDt7EHugcfYhgS2cAe4VtqFE
 YQq/cexa
 EEwzcCFk+o9tnir3kBxCHOIVUOnwqRf3KyB75z+XFFDWMz/faetj+DiCLqMqG7OJ8ArbP/0RwU2FLVg+I540mmHxe3idy5yPPdEWjGMMtZwbL87AjolXCuA5Np6grEnJv7M7lHT1oiJQzWFSmASTIJRGzHuJnNrBRxjjWN3pwmccEzsYRyYid6aVGh/dqawp144KjeD+/wt8rT/tcEIDtCovOTZtPgo9T1daib4mDj7la59bPcEN1nXMZDpSaJ6RWCPsQYyIFauklIOdfVsVG/m1bbO5ZsRC817RANEpRPM4/lNaE1pbt1DpDGg1uFVmsIc76ptoluELz6veYzAjn4prHrLblAx2DfDK+aB60zdJ9GPt/lPisyjbyRgo/co3tRqUMlGk9giBaYX5HbmRIFJupZn06jDDJkeUgTc7GGkQhrsntmXL4+NjNUxuHX2+FkjoObR2EO6WwUx4grugZ69Mhap3ZVa2g7L1Wz3LMLhQMSysYrL9/MCO3+m+lxk7ED/QjNYu2hb7V1uCY/8U79AFqPDbr82RpncIjQMdHP8wqoDGbJU2GK09ZUi3Ie0s9wTgzCcfrdEvOwqk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sashiko reports that alloc_pages_bulk_noprof() does not ever set
ALLOC_NOFRAGMENT despite the comment saying that it can be set.
The biggest impact of this omission is for the defrag_mode, but it can
also lead to unintended ZONE_NORMAL fragmentation where the regular
allocation would fall back to ZONE_DMA32 instead.

Thus add an alloc_flags_nofragment() call as in the non-bulk allocation.
The downside might be worse performance of bulk allocations once
pcplists are exhausted, but that's the intended tradeoff of
fragmentation protection, especially with defrag_mode.

As a side-effect, ALLOC_KSWAPD will also be added, which may result in
try_to_claim_block() setting ZONE_BOOSTED_WATERMARK. It's not wrong to
do that.

Fixes: 387ba26fb1cb ("mm/page_alloc: add a bulk page allocator")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-fefe4798-e704-4f54-a5f3-bfa0da952689
Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
---
 mm/page_alloc.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index aa905f8e4889..79c236636ca7 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -5227,12 +5227,14 @@ unsigned long alloc_pages_bulk_noprof(gfp_t gfp, int preferred_nid,
 		goto failed;
 #endif
 
-	/* May set ALLOC_NOFRAGMENT, fragmentation will return 1 page. */
 	gfp &= gfp_allowed_mask;
 	gfp = current_gfp_context(gfp);
 	if (!prepare_alloc_pages(gfp, 0, preferred_nid, nodemask, &ac, &gfp, &alloc_flags))
 		goto out;
 
+	/* May set ALLOC_NOFRAGMENT, fragmentation will return 1 page. */
+	alloc_flags |= alloc_flags_nofragment(zonelist_zone(ac.preferred_zoneref), gfp);
+
 	/* Find an allowed local zone that meets the low watermark. */
 	z = ac.preferred_zoneref;
 	for_next_zone_zonelist_nodemask(zone, z, ac.highest_zoneidx, ac.nodemask) {

-- 
2.56.1


