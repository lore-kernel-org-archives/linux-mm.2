Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8ADF7606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 08:34:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=mHTNcmZ3
Received: by kanga.kvack.org (Postfix)
	id 961256B05B7; Thu,  3 Dec 2026 03:34:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 911B36B05B8; Thu,  3 Dec 2026 03:34:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 84D846B05B9; Thu,  3 Dec 2026 03:34:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 622736B05B7
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 03:34:32 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 7E0771A0588
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 08:34:31 +0000 (UTC)
X-FDA: 85502010342.04.05BE2C4
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf27.hostedemail.com (Postfix) with ESMTP id 3155040004
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 08:34:29 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=mHTNcmZ3;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf27.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796286869;
	b=Qok5Qh6wKR8bB4rseHsdivPeZOajkzXjWA3FtznCht/j20UXb5PIVdetTwaHW9eGthftPq
	OH/N3ZPzr8Psu+bc2yg+jJzIURgZZybowTsYvAPen2dbznjZdIsLCiNbXUqu5VMBQ9TZ7g
	nDkge7SQ1nLyK1BVDplWlKHEH9sCDgI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796286869;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CCdiKvMM8My5rgAQXcskQwlIxIReDQtFdpHRZUB3i1o=;
	b=Qp19Y2Gb9rO0v7Us2Njmhbnss6dTXP7/m7fuOSYjieH77H4Hmc3QVQv7/XagkRzhyn7z7V
	VDeS+mqEJ60OH4DjaSIV3EM0jFBVVqVqZdeSYS1agNp7ayB1BRpOKPA+ns2pE0iKOd4nXB
	0UbRoSqG8SrC0RysUeLoTfMEgPc5UZM=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=mHTNcmZ3;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf27.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id BD4B714BF;
	Thu,  3 Dec 2026 00:34:24 -0800 (PST)
Received: from [10.164.19.62] (unknown [10.164.19.62])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id CDDD53F86F;
	Thu,  3 Dec 2026 00:34:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796286867; bh=ZEVLFIOsLDxHNZv5w+0/c/YdXEnwwBJhWED8Fm75QeM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=mHTNcmZ3smVnXaPGmyEJEfCXRVWHhWEbyvoDuDUaEZEA+fDuEgYKaI5moQdX4XTJw
	 rbeJ5BcNs5QFgDNuVtuTIGZVnN+53uffW6yhboxq/lmC6ncm9Q4imsOOAwcI9Rc1oL
	 acMMSeA/Wf0X+TzQ8BYyicKekuQr3gm75MSkxIbs=
Message-ID: <2ec15e68-5993-4186-bf0a-198a5630cfe9@arm.com>
Date: Thu, 3 Dec 2026 14:04:22 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm: page_alloc: do not capture HIGHATOMIC pages
To: Qi Wu <shijing.wuqi@linux.alibaba.com>,
 Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>,
 Mel Gorman <mgorman@techsingularity.net>, linux-mm@kvack.org
References: <20261129142350.123923-1-shijing.wuqi@linux.alibaba.com>
Content-Language: en-US
From: Dev Jain <dev.jain@arm.com>
In-Reply-To: <20261129142350.123923-1-shijing.wuqi@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: u9hnicw5fegeougxdms9dqc4i478tp4j
X-Rspamd-Queue-Id: 3155040004
X-Rspamd-Server: rspam05
X-Rspam-User:
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796286869-862612
X-HE-Meta: U2FsdGVkX18ULKKZ6pBzdjavM0a1ghCU20DkL+A4iLVrKEOPR6X4P40of93keIk32Layuo8hqFZ8vr5IXrN+iWzl1YUGnnQIjvaAMgLZsMhoflqTR/3pBBSrvdaheTxxC8xveDOKArBeBPCm5+AubAj3QtayOYLagrHa27exKixCZB8hqw0E0blOBUrZ09+XARBxiBZPli01A5+UN2KAxzu1210fk2UydxDvjcxhx8I0UCQ6UX4MoxKxi5riV7E3jm4uxU1gpaEZG7EfPsd4KI+qp3A5+qOuy9tklIsposMHwfJq79Ke1eYWz+4L5W/9CT2UwYVI1GDg9wns8TSLifFFdvrgEHyKy0hzmC6T21ri9npBqJD5XOa3ry4h9Zm+KyfWurZ7C8SuNy04mDoIq91q/otm7MPo0dWsmzzP2y6hdxeZKydqSm8dLehPTlpx8PRoQVqNIkajUxWkJlCd/VmVOx2uMLmSHtkVk49SUZOIxzh1qnbjVVRWXlX4R7+Jt/YMW+CZzDwoij0Zatu4qzBCijQmYr6auOtNe8Zd8wn0uDiyE11lNaF/EDXhN/lhNL1QrSyjbEmg/wxtNxxqNMcw0ElAZMuve6oW6NLGNMtO5T9XmQFZZhZXxTSU/bbIETaE5Vq3wvQTFLfVE4zLt/UP4iSOCW1Tv+WQoUjbf7P39HX4tFn/FCySgzuKgn1REgvXDwjgyoR1IBOIIlAsWq+tEA8jDCd69if8e59RUKXOUYuw3wdccMxa50YueTkjIM1WIR6P9O3EKE/DSK7XSyLXV172+BV51Mmi9qP0fvYr8CWnEtFrAXe8TKj+y5mDHIpiaCzD6p0UuwM2Db4SUi9rIgHCpiKC+IwicC0oFdXIdRSji3lvbvNDa8e1CEf6VKQywvgJzNgLIDEbiyKt9RnaLMZj+uaYUhdDAe4bIdNSnSnbc+xtn3UoQU0MwSUoQp5Lc5G6Wh6/ddb5gxh
 1ntwY+Tf
 M5RLJRHiy2LtslQmXOhkDOGPWE+8/GEZneaf04suYxJ0lB9z/y5Tdj+NPXzq2C+J2E/ntUreaK1XUS+VPzrWCHPSbbsg6QXPD8s+mXQLOXeCkiz4M8f+j0N9IqCnqP3fJkv75olRnl6tT/Io/I29q2XG14Xe4nIO03uw/8+USHfVITtr/aJpZPmxdSjyUW7KsEM1k+MyEOXN16i6EBkhGMFaNg4pOWNuvZFb4sytSGyKF0onLWScfyK/eqZjBxbABVZwRfRCqfweWwNsCBOJsJRFiYUhmRv3YTKmolfKrS9e9eufMBiEeDNs54QSP3rDkpsaj9ohlEHm1e/Eme1jUT4dYR8bPHClRYcQIYy+3j0UGcSXlJVGeZeB8cdauMoBaztGSF4jxTYFzgeppCUcgU2z3WFiJYmfO5G/Hvya4JXGUSoOu5SfEfXzZ8h70/gbfMt2cEfPH2HZD783lsj4DOHX9HaxDY2UCJ8lZ9uTWF7dHNiGE4J6sNC3dmTpGXtT1TejS2Q8hO6axgwofU3uW+2XcT7sH0cKq+6Dm84rVwuTp51KJOUkuA7R6lArhOZ48I2YeVCz+5pPbJ3njlznjOxakyIJRuL/ssohwbco7K7cTNZg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 29/11/26 7:53 pm, Qi Wu wrote:
> compaction_capture() filters CMA and isolated pages but not
> MIGRATE_HIGHATOMIC. A captured page bypasses the buddy freelists, so it
> escapes the ALLOC_HIGHATOMIC check in rmqueue_buddy() and the
> nr_free_highatomic watermark accounting: a plain blocking allocation
> can consume a page reserved for atomic allocations. HIGHATOMIC pages
> reach the hook through PCP drains, which re-read the pageblock type
> before calling __free_one_page().
> 
> The gap has existed since capture was introduced; commit 7e8756d7ad22
> ("mm: page_alloc: fix non-movable reclaim storm in defrag_mode")
> widened it by sending non-movable order-0 allocations through direct
> compaction when defrag_mode is enabled.
> 
> Refuse HIGHATOMIC pages like CMA. The page then enters the freelists
> and the allocation falls back to get_page_from_freelist(), where the
> reserve checks apply.
> 
> Found and drafted with AI assistance (Qoder); build-tested only.
> 
> Fixes: 5e1f0f098b46 ("mm, compaction: capture a page under direct compaction")
> Cc: stable@vger.kernel.org
> Signed-off-by: Qi Wu <shijing.wuqi@linux.alibaba.com>
> ---

I think the main bug is about policy: IIUC a non-highatomic request currently
is able to take a highatomic page only via the PCP. Once we are in the
zone a highatomic page can be taken only by highatomic request.

So with that in mind I think this patch is correct for its scope:

Reviewed-by: Dev Jain <dev.jain@arm.com>

But the bigger question is, compaction_capture() captures a page for an allocation,
with no context as to who will consume that page. So for example with an
ALLOC_NOFRAGMENT request, we could mix allocations in pageblocks.

So perhaps there should be a check after looking up capc->page, whether
this is suitable for our allocation.


>  mm/page_alloc.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index 2fef4092c913..4443d715df2d 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c
> @@ -735,6 +735,10 @@ compaction_capture(struct capture_control *capc, struct page *page,
>  	    is_migrate_isolate(migratetype))
>  		return false;
>  
> +	/* HIGHATOMIC pages are reserved for atomic allocations. */
> +	if (migratetype == MIGRATE_HIGHATOMIC)
> +		return false;
> +
>  	/*
>  	 * Do not let lower order allocations pollute a movable pageblock
>  	 * unless compaction is also requesting movable pages.
> 
> base-commit: 4f069ab1ec243e6b60dc438772905855c60774e8
> 
> Notes (not part of the commit log):
> - Checked against akpm mm-unstable (890dc639d8a3): compaction_capture()
>   is identical there. The in-flight freetype_t rework and the
>   "claim blocks captured for non-movable use" RFC touch this function
>   but are not queued yet, so this applies cleanly to both trees.
> - The hit rate of this path can be observed with the
>   mm_page_alloc_extfrag tracepoint (fallbackmt=HIGHATOMIC).


