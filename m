Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 217D5606A688
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 18:24:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j5IFTDCH
Received: by kanga.kvack.org (Postfix)
	id 2BF246B05B7; Mon,  7 Dec 2026 13:24:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 296C66B05B8; Mon,  7 Dec 2026 13:24:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1AD8A6B05B9; Mon,  7 Dec 2026 13:24:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id DD2486B05B7
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:24:56 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 787EC140996
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 18:24:56 +0000 (UTC)
X-FDA: 85518013392.06.4948268
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf10.hostedemail.com (Postfix) with ESMTP id 77413C000C
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 18:24:54 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=j5IFTDCH;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of kas@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=kas@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796667894;
	b=LUWb7D9SGoPrWdCXdfF+rhbyVysboJLw7hGWFUGPfK8R5SeLFReed/7TCEJ6PuIWHKqYjX
	oBQKwM53JR6TbCM4UCStbHa27mBZDpGm1486ERSqgQwKSqzYNbaNiszRq4TCm5TevrAfkN
	ZCDJBUp96DnOIcI3Rm/PK69ohKy4jMc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796667894;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kYXt5ael6U1Vse9Uvdts8Ij+RhE/xzqUvlhTtpM/7j0=;
	b=OcJfOXuOpUZMQVJmdI4+oUR2QBOrPn/v5yr/WckRBYOVrh/b3WnuUKL2Lov4mlYCE+o5ty
	33f5UO7ajVYKGKnD1/JgSvSJfJFKizzM98hxWO9nTdtsc/csBpK7bIKWLP0dO+NbdQRGS0
	ygxo75IsSZ/BWO8HMen8e94Fn7Klt/s=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=j5IFTDCH;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of kas@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=kas@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0979361758;
	Mon,  7 Dec 2026 18:24:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6267B1F00A04;
	Mon,  7 Dec 2026 18:24:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796667893;
	bh=kYXt5ael6U1Vse9Uvdts8Ij+RhE/xzqUvlhTtpM/7j0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=j5IFTDCHcVz+TnMUwALlU9Zl9z+AWRoVZYiL335Su+zn9O0G/bWblyrRZirM3GQKA
	 TFtPjA15wCveJ3esFaNqD4HdIsrCJuXTjAlJJxQEgwQbw2Bbf26mT7+3RCrhHNTusD
	 SzUp6apnIPiMbZLRZWJ1XL5leRn3VsOGKhUd+NLIGZJNvuohDF0482CBQeznlnCZK6
	 KaDfCQzbSdos4YEUmFnEmgvpqGo+FPJzUfkQBAOeq2r/BP3vqzhTiEHvq21VxoX8em
	 sqaUBr1nxRI8B2vFAJku0D7JaKnIUCqBx0tkFqCgysLzz7CwYN54bCeii5F3YZS6ys
	 SIFsZ3aNsaQOA==
Received: from phl-compute-11.internal (phl-compute-11.internal [10.202.2.51])
	by mailfauth.ams.internal (Postfix) with ESMTP id 28D9C1980050;
	Mon,  7 Dec 2026 13:24:49 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-11.internal (MEProxy); Mon, 07 Dec 2026 13:24:50 -0500
X-ME-Sender: <xms:8PkWa8whcrFiW805tps_4eGjaZi2ImpQz7KASouTGa8yqJh8L-N-4Q>
    <xme:8PkWa3VCYegPP7lvJCgZzYQCaBQ5quJpworlx6POpXSsU2pGIr9_920IiON0X8arX
    d_x8Ipx9vEVRwZH-mg9ZFwKZv6_9xl4tH8f3MUxiCnUqNx35oi3Fw>
X-ME-Received: <xmr:8PkWa2CLxBYsaNrXhESU5iJrWgH1BXuiomkc0OLG4JtPGHynrejw2jyVago>
X-ME-Proxy-Cause: dmFkZTGHLteeIfMdQaOEoRs1djUYLTc5Wiw4rifZlpmbfK9/fzuD57n9HaglYHqkxM/c8v
    BE97eU7pXO6hUs04m1ho2X2OcpxfsR6T3ntnscoe2V3JOCp/7g5NPQXGUXO65QOb6sp6An
    4gPY+kqiuFZpy1VHPL6/gITGTAXYf8x0xe/kHxFCfKU2JR9DsUFpErQEMa70078WUEJq0e
    85Ng++L103Dhxy15Ps89B3GewD0iYLxP7qljZnekSsfxY9vW9YfIYSFonxc4CWf3P5lXBW
    zKypAcSpcE4ddrQCX/prMZ01C5i0ung7dXIN09Bkd6iAcvMQaEI8bn7Np90LeSWCufEQkJ
    WcVBwPL7ghHdzth/02R70GcP9Z0gIAIbBR7DyOcFP8IFG/XGLlAbV9HWDRd8cUNHxfk29o
    R6hGky+CesqIuAsMmFULLjQBlCyDir/ZXe1xzwpmPr8MsIo4Fhs98PxbwI1wtTUcyDyy0m
    VeLcr/XHuA6M9gErJ0n8mdF9XQ3SsYPsoe66b4S7tLntYDm4AGejURhk93mbVZOLReNf1L
    HyjByXW8zj7n7bUEKmx/AKM4q2DdGIRP7CkDMDgPSyLn89zfFuoaM/M3/jlL2atlMIzDAP
    RxE0N6q7663Vdhld+8/GAA5DUsqYr8yIHwT7S/nRi05fL0qquEjOf4PP6wiA
X-ME-Proxy: <xmx:8PkWaw5Mds3ztNRDTCo07PrPVbPoID98vflhHYOp7SHgSBEb5i7T8A>
    <xmx:8PkWa6sDVYMP2rUAOa4B2o20AqvNuapTnkvuSQjpJbCY-Q858eB-vg>
    <xmx:8PkWawzj85Xl3yWt28n-e7XsnwuB4Ogsbgmzsw5ptp6AL8QYAnK2CQ>
    <xmx:8PkWa6Z4E0mVEfYsYpGZOylOT8Pi9A9vY-quaTChv0JLPDqUtTqssg>
    <xmx:8PkWa34qc3MdmVsSWVrAFGHVLRVJ7UgwkmhlzmtSMeNAIvuuiCYGBSfR>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 13:24:47 -0500 (EST)
From: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
To: Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Zi Yan <ziy@nvidia.com>,
	Dev Jain <dev.jain@arm.com>,
	Rik van Riel <riel@surriel.com>,
	Qi Wu <shijing.wuqi@linux.alibaba.com>,
	Harry Yoo <harry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Mel Gorman <mgorman@techsingularity.net>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Mike Rapoport <rppt@kernel.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kernel-team@meta.com,
	stable@vger.kernel.org,
	"Kiryl Shutsemau (Meta)" <kas@kernel.org>
Subject: [PATCH 1/4] mm: page_alloc: do not capture HIGHATOMIC pages
Date: Mon,  7 Dec 2026 10:24:36 -0800
Message-ID: <20261207182441.2810512-2-kas@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261207182441.2810512-1-kas@kernel.org>
References: <20261207182441.2810512-1-kas@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: ck5c9mgzz8ihnwch8fpdngq1w1m5zeoi
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 77413C000C
X-HE-Tag: 1796667894-262064
X-HE-Meta: U2FsdGVkX18eIQyHWX0t+zBnY/FenLl2t2B+LEe/SETt8sda9QnepD/XyCdiUfXXFErBVkZqcKAP97szR1VXMalIfnPcZDRQ00rmC1gE6xfAxc2kK4Gpo3T7Mlnk8eNY+UMvacXKDlz6TjpJoSG1kSLKet7tWPQ97tY5hje8RNytvD69uLZlJg97X58MPa3RcmqBdgQ/xP7POn0WzypQxJXXigJ7M6CVEtLMiyufhnFoh5l0anGLDo+K+oeqVcz/R2KT2d+Yi4HHKDND2HAoyR7TyraldOs35K1PXlJvBV4h9osKpbYEiwXhoq/kTIFLkfseYL03hLZQTGGcj7/APlDcq6y9rnlJyI7YuKsN/yeLJhIMwr2Cr7gjpBt1YuKCpNYh+65kIemDxBrh2VGxkwJ1mYV8kIyN6R6wIIeGso5pMSp52yNOV+uSUZGaMPDzIHV2Ne9OER3L/7eM8TZosB/THhHoGlgddJDkwmCjLZDEaheeb7iItVAMGAYEZmcKQ0aLCQrgiW0OeXm2av4Gr8gF4sETpQcmMPCn41vZOt7UYvcwQ3R5fNIWunLDuBpnIt1HiG93TQ/yqIzCdG5fLrH2ABz9Z3l5VN+CyeystaOu+NCKLUBymXijlCNPiWGKpchnCrpchcUtviP033umzssrLZkZBiysE2MkGsw9kv+0SA6ll/otnS+2lsDiWI41jKaM2idvnzf8F15dsHttuLPscbTOjW2geadQiJ2ZO7pZhhAsXRgNwAMQUNFtfhHGwZQ5nrfAr37IKHD6FuDVpi8nAPq644QwvzzcW1r7I5YW8YqjDK3MsMXsOot52nFRbZClomu36wUo13P5wInZdBAsnyKsFKqYAUFqJW3yVuNk+7296IiFwtMwPe1sYBSxzk2fEC6fHfPzbQpnJiG0Wpav5mijbMVGl6p1/CXVFT5NtzpFXxpaXtc5zmJFD69S19ZE2X8iFq4Dfb8PCLZ
 X2/8zRuE
 wxgNts2o49IBBjsX4v9sPe/VjOMmoYUrxfODkCPWBm4/NDuQLuYL9wL70H71QliADWbDQqJT/OOm1KYvy1N2aLYzOa1Z0LyD7Thtw7+A4TBf7Dk0JO+bIef1BP8SBaO5nheOEN3hkd4W04SRWHzPFPPdzTv5rpE2f2PArKGIx17TKVkTXnPxJ+aHej5BiPvy3ON9V6FMWfhGS3sGgdvEllX91SPEgerUJUn0WUP9+LahRO5a+NQGyBA4I25CwKwS44MxXdYriZnOBczt4FLxYAIAFt5lik9pfZpJmjh1lbb/wqfaPulDTvN9hlwr6IuawvwYtI/XeKrerac2UoL7C7NZm0YdOj1p3lcvkbH5qORcy7wQF03kn1CtG9OVeVGqBfx+nb1vY5TqEYjKLVvXbnb+eR+214TcU9xw8Bh5KktTVUFQuDCuNumtfYS6VXCVE9giqTWt4FfZTY5Xt/RrrPDc/68AU44Jb9CqK7ExRKmMDy9hcM5ap9XnoJBGIuQl2CPx1o6xirN3FY1tKNCyYOtwSH/6qe6p3Plluym+l6SaixOoNjUh4GrMdj1qpuZ8WBf/rWnfIM4gfFswkexLitHNE9KpBrnRKTetLa4YZZJCz1VI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Qi Wu <shijing.wuqi@linux.alibaba.com>

compaction_capture() filters CMA and isolated pages but not
MIGRATE_HIGHATOMIC. A captured page bypasses the buddy freelists, so it
escapes the ALLOC_HIGHATOMIC check in rmqueue_buddy() and the
nr_free_highatomic watermark accounting: a plain blocking allocation
can consume a page reserved for atomic allocations. HIGHATOMIC pages
reach the hook through PCP drains, which re-read the pageblock type
before calling __free_one_page().

The gap has existed since capture was introduced; commit 7e8756d7ad22
("mm: page_alloc: fix non-movable reclaim storm in defrag_mode")
widened it by sending non-movable order-0 allocations through direct
compaction when defrag_mode is enabled.

Refuse HIGHATOMIC pages like CMA. The page then enters the freelists
and the allocation falls back to get_page_from_freelist(), where the
reserve checks apply.

Found and drafted with AI assistance (Qoder). Reproduced on 7.3.7 with
defrag_mode: order-0 GFP_KERNEL allocations in direct compaction captured
18 HIGHATOMIC pages, freed from a hardirq timer, in 300 seconds. None are
captured with HIGHATOMIC refused.

Fixes: 5e1f0f098b46 ("mm, compaction: capture a page under direct compaction")
Cc: stable@vger.kernel.org
Reviewed-by: Dev Jain <dev.jain@arm.com>
Signed-off-by: Qi Wu <shijing.wuqi@linux.alibaba.com>
[kas: replace "build-tested only" with Qi's reproduction]
Signed-off-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
---
 mm/page_alloc.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 02ea9361dd6d..0d637b993df0 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -735,6 +735,10 @@ compaction_capture(struct capture_control *capc, struct page *page,
 	    is_migrate_isolate(migratetype))
 		return false;
 
+	/* HIGHATOMIC pages are reserved for atomic allocations. */
+	if (migratetype == MIGRATE_HIGHATOMIC)
+		return false;
+
 	/*
 	 * Do not let lower order allocations pollute a movable pageblock
 	 * unless compaction is also requesting movable pages.
-- 
2.54.0


