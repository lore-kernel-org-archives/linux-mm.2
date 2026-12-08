Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D1CA8606A33F
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 18:12:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XUcqq+Jj
Received: by kanga.kvack.org (Postfix)
	id B06B36B05B5; Tue,  8 Dec 2026 13:12:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A908C6B05B7; Tue,  8 Dec 2026 13:12:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 95A626B05B8; Tue,  8 Dec 2026 13:12:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 217696B05B5
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 13:12:33 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id A223F40166
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 18:12:32 +0000 (UTC)
X-FDA: 85521610944.17.C6B2A34
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id E06C2100011
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 18:12:30 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XUcqq+Jj;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of vbabka@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=vbabka@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796753551;
	b=7A4hADJxOq3e+twEPsC4WreaXgbWFA6NVhLJy7b+ZRASCz/zB760FUcyqrKgm39bl9qe7K
	nMZWjylaebiKZgaeO+YOkCYJDZk8BALUaZ88M/V5lNk1p/oef8Z4DYTcq19BwoIbv0dxgd
	LK00UcBQ4jsmAd48/p6dI6qiD9ajgIs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796753551;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wNCUuPfks5CZI4t46T9jybDCzvYAQGO495LdBTrYMc8=;
	b=oQoYkZ4M1Zqkywp0VjHVNOuUcQ8xEejba/9Wwy2xFQImCr1nXFt07axxKCFEkri6/QALB8
	Zai+vVQmQfM8B+wKyAgewCU+6twvdfNnhD/aNb6ctN8QC8t3AI9u1h+w3EFkw7lIdtVlm+
	MvgryCl75JZ3YhDTglmB2y6o7FmMCXc=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XUcqq+Jj;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of vbabka@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=vbabka@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 27131447B9;
	Tue,  8 Dec 2026 18:12:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27E7B1F00A06;
	Tue,  8 Dec 2026 18:12:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796753550;
	bh=wNCUuPfks5CZI4t46T9jybDCzvYAQGO495LdBTrYMc8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=XUcqq+JjtvmPJ9WxUfzgq9SFUkFTnBS1PhjNIgqeRcD2fHzFvsNfpc/cp6YwuWNff
	 eTwbmMal/Ze2nzcZRpsnvExgsNnlugJrx22YlHadbdVwaf6nqpd5jaoW2/VbNHoPjm
	 DEvG4Ut8KU598ZUOjPCCSF2tYnyQ5IbeG2zWarUlOFBphyVvB83QolehDof/PNMpdt
	 97wkKnlL4bM6oEruJgHESdmKMlUrpB4tJZ5oDvFqzw9Oh7Qk7iC28rSNxEsmq4HwtN
	 F3XpPXZYEiaFqmRO06B1oPOCLsL4vwW9ARn2E90pavkzdxtcpLRWgOfQZ/IkPDr1Mo
	 +NV9xVXobx00w==
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Date: Tue, 08 Dec 2026 19:12:03 +0100
Subject: [PATCH 3/4] mm, page_alloc: honour PF_MEMALLOC_PIN in
 alloc_contig_frozen_pages()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-page_alloc-sashiko-fixes-v1-3-ee7f3bb197d4@kernel.org>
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
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Stat-Signature: sfcehgidc4t8e8p89a496swt9735kp3w
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: E06C2100011
X-Rspamd-Server: rspam07
X-HE-Tag: 1796753550-67714
X-HE-Meta: U2FsdGVkX189L0X6ZJ6OLIm5W6OUkVTUHEOzPFKUOwn+O2tqXyVf4ptE8SdST4SOY+wqv6QhhG4KIKfYsoI2BVOlQMirwU7vjqXO8ZI6KyVICXBfGFQTPu9RXgH+85flp7C4PtLCxOnOv+z676kVkZGQhqcW8DKclvYT0p59ocpsZakTryf5/MlqTrFcJJsQdRTIgol/wLSVEkXMczr/q3drS6mLsOaXSOk9AEDBpBFsb9Lq0Dw7CPLfo5OKbln7YVA9nvpuOdvGe5SFZewCJcpQWfLRr9fHgJt7lMz2MW/RQRHBN/733subxO0kpuYOEcSQL+TjE464NiObRS7wG1KcVidcwtEIiecNKc10rL5UpnHVUZ84p0/lXz6mMe2oWYiGpdJn8aNx2V1n2ytS+dMPlKymx20eCKMT2RltUtUVo/N5QDelWy+6CosP2721VmVa5P/cKO9JJsiQzscz/LHvCLcQJYTAwStEng2E+vYyCc8mEfZDytbtbRyi9YJFtT0uCtgzIF+U3+b2b5QzKd+itPsry0541s6KoQdRnNuX2u6brUpO9aq5v9e6G0lPjcKyTB2klyYqP1v8hmiq8ZXR9qMcTQNC9eEHlhVts/lKd35lp34KA5JtvAtpuh2zpD6kqWHHnsiJ6GKdD+Hwe5RgGNF2qwnUkJ3GQHCfgQnDk+7WnM1fGAPr+VSN7qvZZNs0QlChsmXXDyMfW1IOOaOoFihBHFRyr4zhXQfRbWh5/yA/+ozc2D30iYtQmD584U0kYZ7bfGlcGQwj58aEVc80qho7Q28hF7/Se+rHDF6pxmrRbzXSkxMN63pJqSaLK/UhOPJ8rgjvO4fsG1QGIugkImrBr668sWcUftoFNAKLvtg6PhshnJZBF3FF0YRzGeIR8yXihu5qD1DvpgjdnK6+RrcbOmC1zZEiZLylEERO9k2xUKwlsFeRk1r4L+SnqNfFxskBsyEau2d6aYN
 QMbraXEL
 TW/NnXVzpjrusA0uw+GwdqHiHPoq/auy2jY9vHcgbhCsIA+A4quRAAq1+Z0BZmMzQ95PqH0gbjIF22zzbdaZTY3jW2F1IWIPaMSGOeOM1q/7oZpSmobmeCxGEZyOo6e2mNAQLXweirOnRz28iqzFQmF/ksEGGiacTLyg4nbV7GxL8BFKtuNNsuIt6Mz2fo/jb65MSDI/QLGUuPZdqo1ZC2YYL42C4vUeHwmVc1VsRVId0f5M/3xMvUG2iYJ933Z4q8/r6qo6IhJ9PttXmBm43A9njnJz51pJdiYLkwGajCFcYg2dLVMrZbQhXjWmF+5b4ilSktBgV6MyjDzFCy4IfaWVSO/SP3f+SFjE57y4gpHXX/kaVflcmd6OoEFCoZQ1fWV5a4dRwVBiI/FTqovyPSbwihJs4ioG67mIHaYEIRu1w59AfZGdXFEvA4/oUbWM2hm+beJZIOIIyra2Imb0ZG3c4VTSqSj1M6DP/rH2urkF7nW16D613dwEZmojkDiJXKRDPzm9OmdvjeJrQxAh3mRRBnV/tPgL1D1YKRH/Tz8114328/bs+BLBDQJxm+MEapYe9UuQ7cm7Z+i0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With ZONE_MOVABLE, gigantic HugeTLB overcommit, and the
vm.movable_gigantic_pages sysctl enabled,
alloc_contig_frozen_pages_noprof() in mm/page_alloc.c ignores
PF_MEMALLOC_PIN during zone selection when faulting in a gigantic HugeTLB
mapping under FOLL_LONGTERM.

This can lead to allocation from ZONE_MOVABLE and later fail
folio_is_longterm_pinnable(). GUP would then try to migrate the folio,
but alloc_migrate_hugetlb_folio() does not support gigantic hstates, so
the pin can fail with -ENOMEM, even if contiguous pinnable memory is
available in ZONE_NORMAL.

Fix this by applying current_gfp_context() before gfp_zone().

Fixes: 9e80e66ddaf7 ("mm, hugetlb: implement movable_gigantic_pages sysctl")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-f06466c2-0ceb-47c6-8d67-87e94eb01b8b
Cc: <stable@vger.kernel.org>
Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
---
 mm/page_alloc.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 79c236636ca7..b4db0bf7792e 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -7566,11 +7566,11 @@ struct page *alloc_contig_frozen_pages_noprof(unsigned long nr_pages,
 	struct zoneref *z;
 	bool skip_hugetlb = true;
 	bool skipped_hugetlb = false;
+	enum zone_type highest_zoneidx = gfp_zone(current_gfp_context(gfp_mask));
 
 retry:
 	zonelist = node_zonelist(nid, gfp_mask);
-	for_each_zone_zonelist_nodemask(zone, z, zonelist,
-					gfp_zone(gfp_mask), nodemask) {
+	for_each_zone_zonelist_nodemask(zone, z, zonelist, highest_zoneidx, nodemask) {
 		spin_lock_irqsave(&zone->lock, flags);
 
 		pfn = ALIGN(zone->zone_start_pfn, nr_pages);

-- 
2.56.1


