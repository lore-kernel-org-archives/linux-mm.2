Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D7BE9606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 05:02:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=r8VC3clF
Received: by kanga.kvack.org (Postfix)
	id E2EA96B05B1; Fri,  4 Dec 2026 00:02:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E06BE6B05B5; Fri,  4 Dec 2026 00:02:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D44296B05B7; Fri,  4 Dec 2026 00:02:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 00A646B05B1
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 00:02:10 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 339D11C2FFC
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 05:02:05 +0000 (UTC)
X-FDA: 85505103810.23.AEDBDF5
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf11.hostedemail.com (Postfix) with ESMTP id E30F040007
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 05:02:02 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=r8VC3clF;
	spf=pass (imf11.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796360523;
	b=7GrSU6D7SdcRQV0Nfs8K7Tiki19BK289B9tDFtUmYLxXmZkamGtKksItdQsgaRSI5Pumk3
	9lQiGJLPunewM4uDeAeKYGIJiDSgHCHNg8xyWTYKdBFaaFWslZ+3H1BkrqQHWTAVKlV48v
	4uqdvNPbH1ymLMGoQwApNKVCg2Yalkk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796360523;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bWnCDb50YAnCgDb9fJwh2/BAoDmVpYmzcvSXftEpJ4s=;
	b=lm4sIfPYYJUbEajwaxrhRhrBsop6gVOm8nYprQFA7R1uAu9D1WSsl0G6ZYOVgJ7TP2Z7oj
	muBPhCx7e+EwA0HWub+F8pqbBWhfv6u9NrvXrRlurNdLwf9PhWXbxjjkq75LsJ5kHPll6U
	YIvbsRh5n/zvFFDtEOXdw38oDkR2lEs=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=r8VC3clF;
	spf=pass (imf11.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 037191477;
	Thu,  3 Dec 2026 21:01:59 -0800 (PST)
Received: from [10.164.148.69] (MacBook-Pro-3.blr.arm.com [10.164.148.69])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id B5E0C3F7D8;
	Thu,  3 Dec 2026 21:01:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796360521; bh=MOLU6RFs7+/4Rm6k4aDB2cn5EiO7jrJH8LcKoK4jSIA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=r8VC3clFCoFz3954TKt9XbXnxL4UbntaG3Bb6ZcPpk7Q0SB+sF4aQSwF0kiIgx2NO
	 htlX+eh7Ek548G8+PSzH5+nOfBgjG2gcEYY65AR6Dmy9rGcR6H6Qtu/HKLV+qqyIQq
	 +xxdHvpFKMe9jh+ZuzVR9Zj0VTrIcCmZ8RnZ9Gsg=
Message-ID: <f5355d9d-5d23-4b38-9380-f1a3e20496f5@arm.com>
Date: Fri, 4 Dec 2026 10:31:49 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm: page_alloc: do not capture HIGHATOMIC pages
To: "Kiryl Shutsemau (Meta)" <kas@kernel.org>, Zi Yan <ziy@nvidia.com>
Cc: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
 Qi Wu <shijing.wuqi@linux.alibaba.com>, Johannes Weiner
 <hannes@cmpxchg.org>, Andrew Morton <akpm@linux-foundation.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Mel Gorman <mgorman@techsingularity.net>, linux-mm@kvack.org
References: <20261129142350.123923-1-shijing.wuqi@linux.alibaba.com>
 <2ec15e68-5993-4186-bf0a-198a5630cfe9@arm.com>
 <3eec3d9b-bea3-4deb-ad2d-7ece5b85cf4f@kernel.org>
 <DNB9FFSLL159.2Z1UJ6BMHJ5DB@nvidia.com> <axIeWvZRPpIrmbJY@shutemov.name>
Content-Language: en-US
From: Dev Jain <dev.jain@arm.com>
In-Reply-To: <axIeWvZRPpIrmbJY@shutemov.name>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: E30F040007
X-Stat-Signature: t1987b9m41n91xid6zhd3puhpekjsukt
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796360522-936725
X-HE-Meta: U2FsdGVkX1+hVG1oP6vYsC6UUHUKS6aELgAThQ4OliDYcV83nf12KiRSf4x/s5BZsQOo4g7k96uYFH38c3uBdhZWtP1yC9IqeLKWbJth+W1qx6cuvru3ji3yqU7MXRgLrx/yZHPlNq3miqSLBHlG9a9symXoeK+0BGnXqGGIFjzZQWrmuy7/huNc0uzuI6m/uR1DeB/2GSBcpdFbW3wWWC/QiCFI0B8jYFIoadSs9c492y17rOXSlXcveHgbHAXJSP3kLwUWdBEM14oxoTKRzMN/TAn6cTgmgu+PYUVkdHOJj7t3VmTzvlLLsyi5LyleOiHq0N9aKi8Uvy3FJ0W8iTtHn38Y+ZEYEXMj1HoE4rx39tUlMi4jzMKHppA6ot9Hxu/go2TrHN3cWGNWw46bUUB/5oXeuW1VSz5xTLfHinI8fbaoSpDjDKhdpwYB2Dch9KqZa5LhPvyXjRlpOID1BhigLAaCbk37/eXAcdWUWHuANqRXzhXC6pUdzNSmj6i4YXc5Tb2Nb7d62g3A9QWAj4K9Gb1XDzvM/Q2UGY2ywMEJkVpBIvsKt0o9HzXlXnrAS8DwqFEx1a1cdEkJDE1MAOzjWsglt9rRHEHdoXBQ0osU0CajlDZ1QytYpWBD/uNY02YPQ/oWMMmqB8krV/rMSj99N5tBR5Gh6UXIGSdrDAA6BAPFNdKsDrLO9mNosIfl0eq1VqkFE+hC2xoLLV8g5w7EnCw9yQVceKChvwErbml1l54311+znDDs8N84r1D6HSIiXem6mSDyQ3JD99Xpw+nhBLlt4InAp/tnG4TcYrB7v3aqHmMiMG+E5wkVSfFV1ol3//jtyQLX/7mNk7mP2P8JmrOa4bD7dcUjHqKHtD8VAv9eS6adVRZztceXgdUWcfIV1/yUNStuGqI07RdsaWSmhXQGHm3nI5h96AYqNhGTmoVMrgtmYFC+160LsoE4sIuCxgFc0U3dfVteNcx
 4EzsaN9S
 Nb1o5aPdz9yx6SxOGVAZycvSXYO20XBL2hWIMe0KiqyJYc7EU36cp+GpxJk7FyYi2Vs73N3kuLMRk35W+H06EJIncF9IHJukNPiYk61k0fcDWoyqEYvJmA3zzOiqPig1ftQpxP4L8s9Ml+/8Ls0p8yktJSqSdjD7xS4SW7lBIQ1F9T3tMJqJCz9yCl0lWW6c3s8yqXHhc9mJ4hzoesH4FTerghDkajfrp+HCT23POcZ/U0NTcWm2G59KEzup1NKKnAVTeRe/9a4GC3F7Q3uKxOuptgBTVZb302Ps09v+qEx2OOzjowjCEBIcnV44xKoElzylwqZ3lyoyytG/umXOhCvfWTNrJ0drajIjdFcWSwpieUd+LqkQigYRKS643diQ1VI630ysQ4eFfLaummiZ0UDD3tJP9fC1hZpawGgBKL9sjklLABOjjnBS1anO1pSWuYb8pmRyAnzJFpBuJq1TeOwf4uG00MMD7zwUh4FuuNApEYq0+sF2rZAgLQ12GjYTm9zHY/mvYBoJuTsKrBFtQB7EPW7ymGKhCz/cLAGNJJB7QP1O8/XEj1rvl/IkHUVuNNuDwHft8heg0PhI/xxxp5uAA+3Q2TUDrndCWdoDJal868wI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 04/12/26 7:30 am, Kiryl Shutsemau (Meta) wrote:
> On Thu, Dec 03, 2026 at 12:05:53PM -0500, Zi Yan wrote:
>> On Thu Dec 3, 2026 at 6:03 AM EST, Vlastimil Babka (SUSE) wrote:
>>> On 12/3/26 09:34, Dev Jain wrote:
>>>>
>>>>
>>>> On 29/11/26 7:53 pm, Qi Wu wrote:
>>>>> compaction_capture() filters CMA and isolated pages but not
>>>>> MIGRATE_HIGHATOMIC. A captured page bypasses the buddy freelists, so it
>>>>> escapes the ALLOC_HIGHATOMIC check in rmqueue_buddy() and the
>>>>> nr_free_highatomic watermark accounting: a plain blocking allocation
>>>>> can consume a page reserved for atomic allocations. HIGHATOMIC pages
>>>>> reach the hook through PCP drains, which re-read the pageblock type
>>>>> before calling __free_one_page().
>>>>>
>>>>> The gap has existed since capture was introduced; commit 7e8756d7ad22
>>>>> ("mm: page_alloc: fix non-movable reclaim storm in defrag_mode")
>>>>> widened it by sending non-movable order-0 allocations through direct
>>>>> compaction when defrag_mode is enabled.
>>>>>
>>>>> Refuse HIGHATOMIC pages like CMA. The page then enters the freelists
>>>>> and the allocation falls back to get_page_from_freelist(), where the
>>>>> reserve checks apply.
>>>>>
>>>>> Found and drafted with AI assistance (Qoder); build-tested only.
>>>>>
>>>>> Fixes: 5e1f0f098b46 ("mm, compaction: capture a page under direct compaction")
>>>>> Cc: stable@vger.kernel.org
>>>>> Signed-off-by: Qi Wu <shijing.wuqi@linux.alibaba.com>
>>>>> ---
>>>>
>>>> I think the main bug is about policy: IIUC a non-highatomic request currently
>>>> is able to take a highatomic page only via the PCP. Once we are in the
>>>> zone a highatomic page can be taken only by highatomic request.
>>>>
>>>> So with that in mind I think this patch is correct for its scope:
>>>>
>>>> Reviewed-by: Dev Jain <dev.jain@arm.com>
>>>>
>>>> But the bigger question is, compaction_capture() captures a page for an allocation,
>>>> with no context as to who will consume that page. So for example with an
>>>> ALLOC_NOFRAGMENT request, we could mix allocations in pageblocks.
>>>>
>>>> So perhaps there should be a check after looking up capc->page, whether
>>>> this is suitable for our allocation.
>>
>> If the page is not suitable,  capc->page is freed? Or we hold the page
>> until a suitable allocation comes up.
>>
>> Probably we should put more info in capture_control, so
>> compaction_capture() can make right decisions.
> 
> Right. With defrag_mode, unmovable and reclaimable requests capture each
> other's pages, which the freelists would not give them under
> ALLOC_NOFRAGMENT. Plain slab churn is enough to hit it.

"Plain slab churn is enough to hit it" hmm because freeing of pages is
very frequent, there is a high chance that someone will satisfy the
conditions of compaction_capture(), makes sense.


> 
> The obvious fix is to pass alloc_flags in capture_control and reject such
> pages in compaction_capture(). A rejected page just goes to the freelist.
> 
> See the patch below.
> 
> If it looks good, I can submit a proper patch.
> 
> diff --git a/mm/internal.h b/mm/internal.h
> --- a/mm/internal.h
> +++ b/mm/internal.h
> @@ -903,6 +903,7 @@ struct capture_control {
>  	 * original allocation order so prep_new_page() is consistent.
>  	 */
>  	int order;
> +	unsigned int alloc_flags;
>  	struct page *page;
>  };
> 
> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c
> @@ -735,6 +735,15 @@ compaction_capture(struct capture_control *capc, struct page *page,
>  	    is_migrate_isolate(migratetype))
>  		return false;
> 
> +	/*
> +	 * Under ALLOC_NOFRAGMENT the freelists give a request below
> +	 * pageblock_order only its own migratetype, or a whole block to
> +	 * claim. Do not hand out what they would refuse.
> +	 */
> +	if ((capc->alloc_flags & ALLOC_NOFRAGMENT) &&
> +	    order < pageblock_order && migratetype != capc->migratetype)
> +		return false;
> +
>  	/*
>  	 * Do not let lower order allocations pollute a movable pageblock
>  	 * unless compaction is also requesting movable pages.
> @@ -4203,6 +4212,7 @@ __alloc_pages_direct_compact(gfp_t gfp_mask, unsigned int order,
>  		.zone = NULL,
>  		.migratetype = ac->migratetype,
>  		.order = order,
> +		.alloc_flags = alloc_flags,
>  		.page = NULL,
>  	};
>  	int compact_order = ac->reclaim_compact_order;
> 

Looks good at cursory glance. You may want to audit all cases, for example,
perhaps we hand out a page which was not supposed to be handed out due to
watermark restrictions etc. Essentially, if capc->page == NULL but compaction
was indeed able to create the free space, we need to consider the cases where
get_page_from_freelist() would definitely fail to get that page due to "restrictions".



