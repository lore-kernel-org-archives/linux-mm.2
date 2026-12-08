Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7047F606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 05:20:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=FgmWxAMs
Received: by kanga.kvack.org (Postfix)
	id 54D436B05B0; Tue,  8 Dec 2026 00:20:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4D65A6B05B1; Tue,  8 Dec 2026 00:20:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3C68D6B05B2; Tue,  8 Dec 2026 00:20:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1D9206B05B0
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 00:20:47 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id CB3B0A89E2
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 05:20:42 +0000 (UTC)
X-FDA: 85519665924.17.73C5528
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf01.hostedemail.com (Postfix) with ESMTP id EB17640007
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 05:20:40 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=FgmWxAMs;
	spf=pass (imf01.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796707241;
	b=pnIX0fu3s6a/Jar+FkbXTkQfKIIpE4ERyICyR8QNu5d5p2wz+XZX7w6JMrrJ2AWAwTTgkT
	QXtGwlP4A774lqmEB99k8NsXQy49Y1MK61N1QrFqnz7w31NXwajG6cw/yJ2gzo0lsJMnju
	3Gl0wFe8tC0CNKXmW3NYOORTX2ZpIno=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796707241;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=O9MhJqbIGAN9h3WxvCh0C5sBz7bJ49rIbtT2HajOpS4=;
	b=8Ps+B1WntOY1Y4O1JYTEux0/IatvEznRn/ucqzykEZQxK7fqtT9CxLL40HyorW6+rIYZuU
	wESZYXPw+ecAmNjKXrEOXWYzWGQwPV9FThqVLomMCkG7ufPrN+LYOdYbkJyPUV9M25l/va
	x40pT0Q/HKXwkxqOrgO7l3QXHkZD3zM=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=FgmWxAMs;
	spf=pass (imf01.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 67A821476;
	Mon,  7 Dec 2026 21:20:37 -0800 (PST)
Received: from [10.164.19.53] (unknown [10.164.19.53])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 35B6C3F7B4;
	Mon,  7 Dec 2026 21:20:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796707240; bh=TO4BFR2DKmahC1sVevKJuFkm1bUQpR/9NVL8aUbXZhA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=FgmWxAMsO6zM8fnIpvucZUbYMt95qUAvArhr79gcG/txMxYIkia6dw0Zc3zVaKVvp
	 egm4ZsX/w/rb6Y6eOE59QNLiYhgc/PG/TzvykG2AgIEYsX5IhHqmI86PmqXfJcGIot
	 Ple1ju7yEWfsLlJH/aXOJKIjKBfDhRtfCWH1/eok=
Message-ID: <87c971ea-33a8-4a36-b93a-3193866733e0@arm.com>
Date: Tue, 8 Dec 2026 10:50:32 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 4/4] mm: page_alloc: convert a whole block taken by
 compaction_capture()
To: "Kiryl Shutsemau (Meta)" <kas@kernel.org>,
 Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 Zi Yan <ziy@nvidia.com>, Rik van Riel <riel@surriel.com>,
 Qi Wu <shijing.wuqi@linux.alibaba.com>, Harry Yoo <harry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Mel Gorman <mgorman@techsingularity.net>,
 David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, kernel-team@meta.com
References: <20261207182441.2810512-1-kas@kernel.org>
 <20261207182441.2810512-5-kas@kernel.org>
Content-Language: en-US
From: Dev Jain <dev.jain@arm.com>
In-Reply-To: <20261207182441.2810512-5-kas@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: pmesfbi6cgsu5azdm7rwro6mxzz44944
X-Rspam-User:
X-Rspamd-Queue-Id: EB17640007
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796707240-18360
X-HE-Meta: U2FsdGVkX18cnrLEsx4FkIWS0ZoNvWJYkLp2QeA6xH4H5QnsU/kex3aaBQgqcOY/3M42T2IV99y2A6phL3vQc67wp1jVkqOy+Hp7DK2MFb1kVf4Up2/odJ6IOnfO2gRxZtWPDtdoSnkO1k7Mc0brl9n7Dc4R2D1XbZxL5kqDffAd7skIslalAjTYfcR9CiOND7Q7R8ezIkEs/39hx5L30NoL/bVTZKxj1Dn8+mqmCqfqMm1VIBY+T0LP8C/GAw9zVS98OZlVw0bNAKUsn0FAFkKsHWySniB482Onphj/cXD9juLzc5U2q5UHlsQYoZc5tPSIkAkntobDq1wVsYqG2Gf70Smyv69Lbc823LhLL5sao4zU9xMe+nWzOwr5wF0vZ3aN1a8f655k3GZARGWbk7br68x1ei7ME2RqrYo7qT0VsqVBTBIihp08lHmaN/cxC868XjjwAM2lx5xU/Jnd+JSN8BpBEy5UOZ7BOXu55vDltL7nf4CzuM0TFeBcPVje6pBXj8MPGeZ5Fckzp1LjzFPS1tPlQP7E4H5aWfeJwmMo4TjlMQZqT6WrKmB3cdX81TlJmB/F/Zn494D1aXnCzMYU3aWCgi+AyG87t7ofggdFLG7P7OPWtzuph/9242OU8Rq7L/JGMFEgFpuxVMNZV6tv6G5MIECb1UxSxR6ELlGLRqsb/hPGNSCscghEC1xrFsb4AnEqUxE841Y5bra2DYObOzbRH6XefULzTxpA2Mx+nW+KqYJH1XqGziAqC+MNmprl+/qsz9bj3Hl13S/URx5ORmLHSe/7P3qFFfJp/uDI11wEau3mutyr3rkhtJTwMSjAfL50WeTbanccEkyPiufDmN/YA9+wMIgl1yQC211aXFQBxvoNtr1GOYNm7tjMMakYMyDS1+dc/PEymQQv/RQtqNGSApYbaoN2trUqSpTEKKO+jzFF2l4XqeAco90EfpVe45sN++ZpOHfw3Sn
 hxNpbFgG
 avhbzwL3tlQxpwZ+cNo1TzcpB6AYiTfvubWijA7Z6UFxxTr+iA99EQDGvqLCHsVG2DmkSXfw886K8ee/HjPxMiYoEmfRpeCRBzfSkins+Jp+xwT/y2oiEM5eJ8RQii6RhwbKKPB4FYes1Q8kqGzKHIue9ODGG/3d4CXAPILKFGPKLmy3T7nnRv8igVjUZ8F9UDDdHbrCzjQke2CGWBLesXsr+Pj0vcc1qlxvsaTgEKoM8B5eIi02VGkKmeXPH0IAP4PjLaqyTedLP3TwRJwevgzr6/GdjA1xAb5OT0p1Q8Z0qxPmD0s01KH4JA2zy/8DQ9147UHZvndTkSlyTsSOWBCHydcIhBbegtyBy+14A4P/6ee+eyUtfVh+c526AeIz/BMN+uJHllwUkfKAjQyJllleyT43rnzhDU1NDIZeQ4k9q5UgZL483oGZL9W6tz1NOIMUjQuwFWiGsheWnmcpLW6ywcMkaJh7T1FSIxet+qy5TavzPUVeMBN+DgcvnZfbM0kL9aXQIxLHTYcQ64XPgc+Bhz4E+B9NJi8tP1UhWK44P1uDwj4BAP1rcQezFg7GqDlBtwQZbfRi+3jcbTgFqGOfZmA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 07/12/26 11:54 pm, Kiryl Shutsemau (Meta) wrote:
> When the freelists give a whole free block to a request of another
> migratetype, try_to_claim_block() converts the block to the request's
> type.  compaction_capture() hands out such a block without converting
> it.
> 
> That is harmless while the allocation is freed whole.  A partial free
> puts the pages on the old type's freelist.  A THP that captured a whole
> unmovable block and is then partially unmapped returns its pages to the
> unmovable freelist.  Unmovable allocations fill them next to the THP's
> remaining movable pages, and the block can no longer be compacted into a
> huge page.
> 
> On a full 16G VM with slab churn and defrag_mode, THP faults capture one
> to six whole unmovable or reclaimable blocks a minute.  They take 67 to
> 171 such blocks a minute from the freelists, which convert them.
> 
> Convert the block as the freelists do, for any pair of types.
> HIGHATOMIC, CMA and isolated blocks are never captured, so they are
> never converted.
> 
> Signed-off-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
> ---

Reviewed-by: Dev Jain <dev.jain@arm.com>


>  mm/page_alloc.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
> 
> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index bcd984d4ef70..be4f1c07b5c2 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c
> @@ -774,6 +774,14 @@ compaction_capture(struct capture_control *capc, struct page *page,
>  		trace_mm_page_alloc_extfrag(page, capc->order, order,
>  					    capc->migratetype, migratetype);
>  
> +	/*
> +	 * The freelists convert a whole block they hand to another
> +	 * migratetype, see try_to_claim_block(). Do the same, so that
> +	 * pages freed from it later go to the right freelist.
> +	 */
> +	if (order >= pageblock_order && migratetype != capc->migratetype)
> +		change_pageblock_range(page, order, capc->migratetype);
> +
>  	capc->page = page;
>  	return true;
>  }


