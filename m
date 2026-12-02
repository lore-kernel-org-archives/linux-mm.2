Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CA4DC606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 09:12:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dvA4Eq48
Received: by kanga.kvack.org (Postfix)
	id EB6AD6B0604; Wed,  2 Dec 2026 04:12:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E8DD66B061E; Wed,  2 Dec 2026 04:12:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D7D6C6B0620; Wed,  2 Dec 2026 04:12:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6F97F6B0604
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:12:14 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 029DAA6F4D
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:12:13 +0000 (UTC)
X-FDA: 85498476588.25.F6ED0E0
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id 4F314A000B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:12:12 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dvA4Eq48;
	spf=pass (imf15.hostedemail.com: domain of vbabka@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=vbabka@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796202732;
	b=FlByAh4pomIy6xoka83Fy6G78zTKG8Eh2nz8M8OP8+rOM5YgmjgBr2GLy5GX0aeiDZ3w09
	IYeX/0KmxIpheZDnbTd8bQ7rTIHOEcgvFKYB2Es6+wQ7gVs2c5SltcTY8PmoOwFMxxgxZQ
	tWv+EkGCTeaKHq3ZFGQz5PVKcuoLaAk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796202732;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4Q7XqV/lEcioUghgV6mdxs2NJcO2FQ667lhpTSPKKNg=;
	b=ALKVhUzQFOpdl3Ra/5Mahm/z3OP7BPubbZ7qHsgQo/Znq2pJXjow0Jml7CF/9RBn9aeQy6
	O2wmx3NB8bClSQwPU9FB79w6tI7Nuwu7BmK6oHStjVWN1jwucXaO44rGxx3ST4rNAeev0A
	qRop5hC5hzEzG5t4TaDNJY5OBJfJKow=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dvA4Eq48;
	spf=pass (imf15.hostedemail.com: domain of vbabka@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=vbabka@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C466362608;
	Wed,  2 Dec 2026 09:12:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 766D91F00893;
	Wed,  2 Dec 2026 09:12:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796202731;
	bh=4Q7XqV/lEcioUghgV6mdxs2NJcO2FQ667lhpTSPKKNg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=dvA4Eq48Vad+zPoBrC2UU8r4fXid12RzwHldfTJ6C2l51lLOAURxiHv+q7ZjPG5co
	 NeLdkkhMupdenZFMD928t0OrMY6OPZLrgHpolnaYW71MDDwK2bPvUFAe+XGfLTmTNo
	 ZQI34CpRnKrc5dJaZKyxIzUjI44yvWRqAXLDNS49AO1Di9pELj1KrMiA6QZa/aO1UU
	 /iNJb2z06kwTeuASoZiLhtBz6AstT3IVicPqpH8cyKJTJXNI+FBPu4naF2NvQmm5dO
	 qktNak5fXtR8eWJUvH7/m4d/aAqtRrYiXT2XiGL6T76L4Xk/fxcsENRlUPM+/jyDCJ
	 RBlNgzsb289mQ==
Message-ID: <e668e44e-fedc-4d89-b964-f0cff4a94db1@kernel.org>
Date: Wed, 2 Dec 2026 10:12:06 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/compaction: do not skip the free scanner's periodic
 lock drop
Content-Language: en-US
To: "Kiryl Shutsemau (Meta)" <kas@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Johannes Weiner <hannes@cmpxchg.org>, David Hildenbrand <david@kernel.org>
Cc: Mel Gorman <mgorman@techsingularity.net>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>,
 Dev Jain <dev.jain@arm.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, kernel-team@meta.com,
 Harry Yoo <harry@kernel.org>
References: <20261116125746.2897395-1-kas@kernel.org>
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Autocrypt: addr=vbabka@kernel.org; keydata=
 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
In-Reply-To: <20261116125746.2897395-1-kas@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: 4F314A000B
X-Rspam-User:
X-Stat-Signature: dmfc8u4ias1wrwcu4jbtahcjto8grj6m
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796202732-38142
X-HE-Meta: U2FsdGVkX1/2U4iz8Wg2Q2PosRUJAJfoV6oUqgSju255wF9AYko/LyFv8xN+ZyXFcn+OvC0e9V3628LVB5KPNvZYZ/vkA0Na6NAChrO1LRUwW5uCrCnGJ1WZDzAQc9hMCvLVLqbORmDrLcCpNg+kaniKD8SkMNzdLWZo9XTelvqh1fO39sluPzBSky2aL+pizhq+RLoOmdbi1k4Cv1mLVm25DvSvIBKPh5xSVtGiPTmJYQHEeA7LMdEZp/rrv1bKVc94JHNWQ31dCTN+Y4HKKsU8/twUnzp9lQBW6Ub4/GJXwWwsJ+cAfT9nR7TW3wavGjNuVCKrb55O6jgg4bP6cz0hihROItqX44tYr48TNP0xmAC+amyKtHO0iLG6df0m+uK/TKe5ufceWYvdKXFBm1IsXezNvRizKJ8kUhq5LMs3PTJAh2VIa1dkev77w+L0mczojVjmoHaZFXsuuedytuVuPRcbAhvb1vwn87OajASrJsOwrmMgGcTi+cX2srJN9YWEQMOtWMpxc0/vWaYNp7HTUk6o82oWWbJJb8wEJSjDQr6hQOHK0YE6STmYZXukTrGIgkjb08RETnL7JecFoWE16zqI0Nh39IKFTcfCApVefD9/J54K1j6SISp6UDSa1vBqOhLPyq5XWlhhEXRhjnSfgrAQyZ+3e1xw0GvhQGktu5k1lAZAnegrlPJRqc9ewIXIXZCB5nQwq3FEL9jrW7HhDrzzBDtUHTU3phFJJ/KDCuoNRjqf+EiIY7hjJc9NzKDkkbEG5Bltj0Iwz3JlO/d1rX6jy+n+jS9VeC0PQQ2vwqCgfZEZJIq90jMQziIf8aDjOAoIEki8aU6gNPTYWTvxFdZ7+WIen3wd7TThoBgyZ4ENSUwskrEw41IgRgaWTMz1C/CkL8uHMyynA3aryXvoj039D7PwC6YT7Sl0ZjN6OipddmIYL9SjnSjL5d4avhrAoVS+7KBQ9F0jj8J
 P1cle3ZN
 B+C382BR5zFaixL2XGa+lbuEGUAK3JJmJBPPC0xtXgbHNBja39wOmXOKTLsERvZz9YBQfbCQ9xWCAqjFgwoMUJush6gVkoMwXlghp4GQ/gHjvkGiJWuxiWy+GTtSOPBT0U96cBfJIKofFGr74eiVe76GVLnYGYOW3MYRKQr8U80k+ZE2yQZ6gc+2DsuFzcGhsWD3X6Zz4/NTp3aTlt84YFO0y1BHWgoj688+zaQpUQbsR7onoVDbCNimezC7IgFjKHNKo2J8U7zpU7QzHNPxKP/3zJik7Q9gQUMEHBswMU7icXTb79J8lvUhQoTPaToj7yJYzw3j7r23aOr/lPh4p/BovoViG1o3Bj+AIIs5b9dhNDBjsi5/NHk1PP/5liX0KSUy0MkyKRCV/LaUbOOxWsCmqXmde/3jatyL7Ut5nsuiU58enulH+2ecwZpBuM/pQV4Q5viTQLA+1b0slX0b9MwQmq9FEWklCZgXeF2bAU0SenBYdVD8DfN3Fh4reNmObwjYz
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/16/26 13:57, Kiryl Shutsemau (Meta) wrote:
> isolate_freepages_block() drops zone->lock, checks for a fatal signal
> and calls cond_resched() at every pfn that is a multiple of
> COMPACT_CLUSTER_MAX.
> 
> With a stride above one, the scan steps over a compound page, or over a
> high-order free page it has just isolated, to a pfn that is not a
> multiple of the stride.  From there it never reaches a multiple of
> COMPACT_CLUSTER_MAX, so the rest of the pageblock is scanned without the
> check, possibly with zone->lock held and interrupts off.

I'm adding this paragraph here:

On the other hand, the lock drops can become more frequent than intended
and thus making scanning progress slower with a stride above one or in
the presence of high-order pages.

> Count probes instead, and check every COMPACT_CLUSTER_MAX of them.
> 
> Fixes: 4fca9730c51d ("mm, compaction: sample pageblocks for free pages")
> Signed-off-by: Kiryl Shutsemau (Meta) <kas@kernel.org>

Applied to page_alloc/for-7.5/misc, thanks!

> ---
>  mm/compaction.c | 12 +++++++-----
>  1 file changed, 7 insertions(+), 5 deletions(-)
> 
> diff --git a/mm/compaction.c b/mm/compaction.c
> index f1b2060eb201..4465c1551406 100644
> --- a/mm/compaction.c
> +++ b/mm/compaction.c
> @@ -579,7 +579,7 @@ static unsigned long isolate_freepages_block(struct compact_control *cc,
>  				unsigned int stride,
>  				bool strict)
>  {
> -	int nr_scanned = 0, total_isolated = 0;
> +	int nr_scanned = 0, nr_probes = 0, total_isolated = 0;
>  	struct page *page;
>  	unsigned long flags = 0;
>  	bool locked = false;
> @@ -599,13 +599,15 @@ static unsigned long isolate_freepages_block(struct compact_control *cc,
>  		/*
>  		 * Periodically drop the lock (if held) regardless of its
>  		 * contention, to give chance to IRQs. Abort if fatal signal
> -		 * pending.
> +		 * pending. Count probes rather than pfns, as the scan does not
> +		 * always land on a multiple of COMPACT_CLUSTER_MAX.
>  		 */
> -		if (!(blockpfn % COMPACT_CLUSTER_MAX)
> -		    && compact_unlock_should_abort(&cc->zone->lock, flags,
> -								&locked, cc))
> +		if (!(nr_probes % COMPACT_CLUSTER_MAX) &&
> +		    compact_unlock_should_abort(&cc->zone->lock, flags,
> +						&locked, cc))
>  			break;
>  
> +		nr_probes++;
>  		nr_scanned++;
>  
>  		/*
> 
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4


