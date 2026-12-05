Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 736A7606A31F
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 18:25:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=L3fzf49d
Received: by kanga.kvack.org (Postfix)
	id 9314B6B00EF; Sat,  5 Dec 2026 13:25:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 909216B05B1; Sat,  5 Dec 2026 13:25:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 845976B05B2; Sat,  5 Dec 2026 13:25:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 5BF956B00EF
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 13:25:42 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 0847F1C40C8
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 18:25:42 +0000 (UTC)
X-FDA: 85510757724.27.386EB0B
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf24.hostedemail.com (Postfix) with ESMTP id 987FF180008
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 18:25:39 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=L3fzf49d;
	spf=pass (imf24.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796495140;
	b=1VxvoxRBc39ElKXF5mKUQJDXXMYDe45jogx0Df4SWHfF3/PoiKoJjPFBIxVJo425pgJzyb
	G3jYnOqKmCo8lPNymLtkfpizasBZgdmA1c/EyEX3VWDts0H1YT+ZxkZSdsIEHa+lWhviFX
	Gu8kZ9ZBm8eu5EjQflOFj92Rdjyrwik=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796495140;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6YX3ZZgq347CDNZetICboU5jUEOpDl7vTgyuRkKyQbk=;
	b=you1eTTI9Ya3bmEUEuDsglW70zCrCt6bEZxCInQZGhJLJHsFX2R4/DgBQPKbXYD79erB9p
	Wrv6De0LAWt6ez9ldwKatEBTMKcitzARiSz3fy2M1M5v3mM7zFGl1TxrbMeluqcOkwAHCY
	COvt+LYU52/MI4bXJ5mbleC398ztxeM=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=L3fzf49d;
	spf=pass (imf24.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id B5D571477;
	Sat,  5 Dec 2026 10:25:35 -0800 (PST)
Received: from [10.163.132.82] (unknown [10.163.132.82])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id EADE93F632;
	Sat,  5 Dec 2026 10:25:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796495138; bh=6JqC0xdNzR3Bf0QszDfDcde8I+N2Xb4gXm9GvejywaQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=L3fzf49dSd0HUBaPucEFjAdHZuyTXmVVRNUBU9n3W4Y9jsKievaDpXDJ/+KFwWWV3
	 9q+8/nZq9dlf1XYshbr9aierZcp37TEbN1jNdjmsJgGBJRQ+cJrq0nmCfae7GgzDt5
	 H9aMYz/DD3DXWSpuJhb+9z0PUZ4QJbkOyVHeDXV4=
Message-ID: <88b7fe5a-a57d-4118-bced-c0978211b961@arm.com>
Date: Sat, 5 Dec 2026 23:55:31 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm: page_alloc: do not capture HIGHATOMIC pages
To: "Kiryl Shutsemau (Meta)" <kas@kernel.org>, Rik van Riel <riel@surriel.com>
Cc: Zi Yan <ziy@nvidia.com>, "Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
 Qi Wu <shijing.wuqi@linux.alibaba.com>, Johannes Weiner
 <hannes@cmpxchg.org>, Andrew Morton <akpm@linux-foundation.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Mel Gorman <mgorman@techsingularity.net>, linux-mm@kvack.org
References: <20261129142350.123923-1-shijing.wuqi@linux.alibaba.com>
 <2ec15e68-5993-4186-bf0a-198a5630cfe9@arm.com>
 <3eec3d9b-bea3-4deb-ad2d-7ece5b85cf4f@kernel.org>
 <DNB9FFSLL159.2Z1UJ6BMHJ5DB@nvidia.com> <axIeWvZRPpIrmbJY@shutemov.name>
 <f5355d9d-5d23-4b38-9380-f1a3e20496f5@arm.com>
 <axM7NP2_6idNMxQ1@shutemov.name>
Content-Language: en-US
From: Dev Jain <dev.jain@arm.com>
In-Reply-To: <axM7NP2_6idNMxQ1@shutemov.name>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 987FF180008
X-Stat-Signature: cg9w569jscygzr4iefk3naun3motyxhi
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796495139-743655
X-HE-Meta: U2FsdGVkX19xq62Mv735HCRbc3ZSmlNy315+8+2rt/yvhR+8v7BDi7Fikfvs4TM7Vk24sBvqBcRORubRXwYAwfqdYs2f/lEL6x18+/fs20b5nEyKmAE1z/W/ZHt8Mw469e/nuTzQj8x4RO3T7bOrTPIaBl44RaA11ph4+6fJLGGJ2EvCX5Pc7RYk0sk6myd0SEFFZwcdUGrj2VEdIgwsgAdnEcPd1oaf4MjloB7BrNmyiqFS4hhgzyZO3Fw/RRHvkBNTIxHCR7W6/U5z4N8AgyT9vjen7z1/2TdQds3LgXJmjpj/lAhcVJ77KIo3fJ1sh7VMZUR8nMIviBo6WpUTRtt7pVdFgmXUIEJPLIuDEmjbi89zJr3ZRweSDjNV7zJVnzS+nyVhIXhVibpVAxgSXfx3h3dsoiPdGzceRT1prcCq9ERflT61W1P3Jl+vzj3wewD8mAe8vaXtNwglJYCh+Q6R9T5QeLoHDIaxQ1ngQXWyhNKbYtx6x/yVzyWE4dgx6hxCNfznRuKKgXYoqXzNGQ5xtaH1P2ovqiPfuYC7b3ztp3lzlio6tZl3SfjuoC7AtrnebeOMvwgebxocu1/mEopAiZqAdi3AgV559gxqP7MuMZ7MHal2YVpoBdnp9rcn4tBlDxJDR0I/ukPXC9+XVCfXiCEMcjwDEY9quISNCFwn3KmSO88/pk+7/1PAgCCCdj7tnrEu912sYtboHcZhlj808Ul/vkQF3kRZsBnf87hPBtHik0ugaXb2Bnz8jLY8DcEYExvI2TTqY68KyE5f50/fVdSzhcAPS0bbbyh00rQigadW1evRtOw9GHczAXQlgHH9aRxbeqMTMl6Ty38bfHiSMncpcZUchxNVzLshkwRJl1WNKK9sXLpK8FYiI+EkECh8nrDG0ay0U5vrroeMOkJrnn6bE2LpbZ9elS2ITM1G5YLkLUUWl1yCpHoi52YV5o7HAes3yNxdlLNkEiQ
 PlV8bEfO
 SVtLvrslyEePboFW2N6yC4YchsdoCrnVC5Uk0nWon4+Hb5VK2ohXuPSjrUoZvdptIlBOZp7Bw+FAzfA6IKrWny3k8OxworzR4tkLoSG67RXP/0daY/P3wViFYt3E/MSwdi0LH/4lT3u0In5yQC6FQ+KZxCA7Wc+PlAMWG3FGb9I6rQ/1gNLeR6orNnBPe/umVFUwdmrLbajGcal1hk2lGODZLh9atREVVZw6MWgw49QnfpioghQcmfQ41NCuCHYCchRH4pA9BptidxfoX+RWa2YNgB+Sb3oxU+IuqJwKsF2fe0eMYn9rJJKZlZOWCAUgfxXPHj34uFC33IhVn1HWuqhJgLM8OxwQ7IeLDwMQPOX6j9CIZFHrVr+abiQW0FRm0vOwzodA+/VP6iFdwmfvCfZsVBEDz6OLxX3EQj0vq1W7onSZ2lGllnXKlU+TjvNgznqpwtMgzfSeZ1KrCCD5jWg9iMJGgcXYavA3G9a2qAAlHe8GP0CzlwkrGH9KSblV+ZW+aBBFy97kENscJSQ3l4oZ95l17TAP+6EBxyanKKgLsMFaGQaijmfBBJNpbO8UBFZ+eRtCqYS4ZkR3JP/0kp3qvYg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 05/12/26 4:02 am, Kiryl Shutsemau (Meta) wrote:
> On Fri, Dec 04, 2026 at 10:31:49AM +0530, Dev Jain wrote:
>> Looks good at cursory glance. You may want to audit all cases, for example,
>> perhaps we hand out a page which was not supposed to be handed out due to
>> watermark restrictions etc. Essentially, if capc->page == NULL but compaction
>> was indeed able to create the free space, we need to consider the cases where
>> get_page_from_freelist() would definitely fail to get that page due to "restrictions".
> 
> I went through get_page_from_freelist(). With Qi's patch and mine,
> capture does not hand out a page the freelists would refuse.
> 
> Watermarks seem to be fine: the captured page was just freed by
> compaction, and the page compaction consumes is the migration target,

The captured page could have been freed independently right? Some random
free could have happened, and coincidentally it is suitable for some
task running compaction.


> which __isolate_free_page() takes only above min. compaction_suitable()
> already checked the request's watermark and lowmem reserve before
> compaction started. try_to_compact_pages() applies the same cpuset check
> as the freelists.

There is a diff: while compacting we relax watermark checks; in
__isolate_free_page and __compaction_suitable we use ALLOC_CMA,
thus passing the watermark check, but we may fail the check for
the original allocation (say movable) since that would consider
CMA free pages as unusable.

But then, I am not sure whether we should handle this. Watermark
checks are cheap checks to see whether we are too low on memory
and therefore there is less chance to find something on a freelist
scan, thus avoiding taking zone_lock unnecessarily.

In this case, we literally have a suitable page by migratetype,
therefore I think there is no point in checking the watermark
and possibly reject that page. The watermark check is lockless
anyway, it is just a best guess.

> 
> The difference is the pageblock type.
> 
> When the freelists give a whole block to another migratetype,
> try_to_claim_block() converts it; capture does not. Harmless if the
> allocation is freed whole, but a partial free puts pages on the old
> type's freelist: a THP captures a whole unmovable block, a partial
> munmap() splits it, and unmovable allocations fill the freed pages next
> to the remaining movable ones.

Nice find!


> 
> Rik, your RFC [1] converts only a movable block taken by a non-movable
> request. The diff below converts in every direction. It needs Qi's
> patch, or it would convert a highatomic block.
> 
> The compaction_capture() fixes could go as one series:
> 
>   1. Qi's patch, as posted;
>   2. the ALLOC_NOFRAGMENT check from my previous mail;
>   3. move change_pageblock_range() up, no functional change;
>   4. convert a whole captured block.

LGTM.


> 
> The diff below is 3 and 4. Rik, are you OK with 4 replacing your 5/5?

I think 4 is not replacing Rik's 5/5 ? 4 is a fix, it is following
the existing policy of conversion of pageblocks. Whereas latter is
a functional change.

> 
> Vlastimil, Dev, if it looks good I can submit it. Or Qi's patch can go
> in on its own, ahead of the rest.

Will leave that to Vlastimil.


> 
> [1] https://lore.kernel.org/all/20261007021250.1665929-6-riel@surriel.com/
> 
> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c
> @@ -545,6 +545,17 @@ static void set_pageblock_migratetype(struct page *page,
>  				  PAGEBLOCK_MIGRATETYPE_MASK | PAGEBLOCK_ISO_MASK);
>  }
>  
> +static void change_pageblock_range(struct page *pageblock_page,
> +				   int start_order, int migratetype)
> +{
> +	int nr_pageblocks = 1 << (start_order - pageblock_order);
> +
> +	while (nr_pageblocks--) {
> +		set_pageblock_migratetype(pageblock_page, migratetype);
> +		pageblock_page += pageblock_nr_pages;
> +	}
> +}
> +
>  void __meminit init_pageblock_migratetype(struct page *page,
>  					  enum migratetype migratetype,
>  					  bool isolate)
> @@ -759,6 +770,14 @@ compaction_capture(struct capture_control *capc, struct page *page,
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
> @@ -906,17 +925,6 @@ buddy_merge_likely(unsigned long pfn, unsigned long buddy_pfn,
>  			NULL) != NULL;
>  }
>  
> -static void change_pageblock_range(struct page *pageblock_page,
> -				   int start_order, int migratetype)
> -{
> -	int nr_pageblocks = 1 << (start_order - pageblock_order);
> -
> -	while (nr_pageblocks--) {
> -		set_pageblock_migratetype(pageblock_page, migratetype);
> -		pageblock_page += pageblock_nr_pages;
> -	}
> -}
> -
>  /*
>   * Freeing function for a buddy system allocator.
>   *


