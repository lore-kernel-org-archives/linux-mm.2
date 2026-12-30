Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 819BC606A684
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 09:23:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=t6/KQquJ
Received: by kanga.kvack.org (Postfix)
	id 966916B05BA; Wed, 30 Dec 2026 04:23:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 93E326B05BB; Wed, 30 Dec 2026 04:23:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 87AFF6B05BC; Wed, 30 Dec 2026 04:23:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6523E6B05BA
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 04:23:20 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id D499680B2E
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 09:23:19 +0000 (UTC)
X-FDA: 85600110918.05.3DE272F
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf20.hostedemail.com (Postfix) with ESMTP id A1BFB1C0004
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 09:23:17 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b="t6/KQquJ";
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf20.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798622598;
	b=WqXEtZTqk2s5NLqb4YupsAaeR+HDgT8OB1HbOEGeX1IDLSznx/ljRlmJAtnwnivhbNws7n
	HKkkhDWMW9wKwWszdTfam7hu7Ecrz0opT9qqtRbPvU9Bsk23VQoAoIzpkamchJz/oPUF6u
	HOvqmz348LmWij8mM1a7yobaZN6AMWw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798622598;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LTPlEN16b2dJbqpp9w/JJUeR5X3uWYVON0cBxpKcA3A=;
	b=4Abh6jjohkuDRlD0leJYdHvKzeqRSxJwWF5s4YWbnPPQxFu8vFshzUJdOt7f7EOXVlmX0Q
	+/YgzCyyNnYU9yktA9vdyI/TgQqX38bhsjLlLped9E9O2yM9njhEPUzWsOM4mzC/ufAXaB
	Ib/Wb/6tH+g/vOHBuaa70F08fI5utqQ=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b="t6/KQquJ";
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf20.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 1B44E143D;
	Wed, 30 Dec 2026 01:23:14 -0800 (PST)
Received: from [10.164.19.63] (unknown [10.164.19.63])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 1A6C53F673;
	Wed, 30 Dec 2026 01:23:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798622596; bh=BE+rFXY7g8iGsGiNsOnBrG8KbKqG7BzoWOen8Zmoo3w=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=t6/KQquJQApdGDUR2+2MfEOI3Kkrk8mHHzOZqXiBEncprF3ul4a/uYvn/Br1bEVOq
	 63Na3++hzp8Nztlibl4PP3jdpFniLxD0gs/XrhpzWUhTHSWgrDJa3JUN810nzy0eEP
	 MI+9mSC09mgS8CT/gZV+QLYq+M2jcfV1clfPR0Ng=
Message-ID: <28e97554-e0d3-4603-be79-9dffbddf1426@arm.com>
Date: Wed, 30 Dec 2026 14:53:10 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/2] mm/page_alloc: do not accept memory proactively
 before watermarks are set
To: Pankaj Gupta <pankaj.gupta@amd.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>
Cc: Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>,
 Kiryl Shutsemau <kas@kernel.org>, Tom Lendacky <thomas.lendacky@amd.com>,
 Farrah Chen <farrah.chen@intel.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, pankaj.gupta.linux@gmail.com
References: <20261211131648.280549-1-pankaj.gupta@amd.com>
 <20261211131648.280549-3-pankaj.gupta@amd.com>
Content-Language: en-US
From: Dev Jain <dev.jain@arm.com>
In-Reply-To: <20261211131648.280549-3-pankaj.gupta@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Stat-Signature: m3b4jt7d363dstws8we5noqipb41dtkn
X-Rspamd-Queue-Id: A1BFB1C0004
X-HE-Tag: 1798622597-162249
X-HE-Meta: U2FsdGVkX19pH+M55nPd18F47DXTkmsPcYWD5a/9g6E/Dkh+e2alVl9Vlf4a2XNLFffB7olByw6hwJ9lDzaBwDKgtbLt8EfPTeuCpIUivqjI6TdDG8MPEsmStL61jR/RdiPz49fSYB8BWwIQXCLe6j3/XxQxK5My1T0xaQH7El7bkPreSIvVISxrz7ohoHT13X2C8F2+IUc5Dz6KVmUwSOLabNCoaa/G61cbpYCRjm9fvoYPcbS64nyPGjVsmAbSjslknaBTdiL7hUV29CC7fNV/nve/1ObbdsD8ikR003dyuYX+kIp3elj7E12yMH5wCJmko7sepwD+0cbL6GQmIhF5ErcHQlUgw5/STxEdCWx9a9h/L+FnBzTGgLvuVNTLm3sjYBHsArAXMIq1EwjN9VMFYJ15zkXch2zAb3jsd+CaaZNgFugIkxyDUgtqJPL7JHj+xybjVAnNlb6I/wSy5mtkLFJ6ue3aWbxqKAn0NewDY+3Ie/5Rm7R62cwIohhdqOK7DX+t2xLXka5ER/CPorz3mjOYUHur/yTzytNf0/dCJUklpSghZz3nkPujgQPqAddXTgui1lIvhW01eShGvVzNqTAIqFSl/25INe+TQdAeZzOBiMivxdLK33V0mM1drssn0SLPels7lvYNdienoTiYp6UopKBtjfvfAMuva6kL5+1OBUwr5nRMLfAlbmrivmaKIrtxh4l9zILPwrss19PIV8AAbyEsJTvG6Lk9T/919QapPvtvKL/oA/S7tI1NQ4N6JeDiDVEVOZp+fx9edQG1E4Mh2GMUM63FwN2BzV2tmGcLnwFKNUTcywngvAxThifv0hOrUOF5w/2IUdKMjS9SnexaZ9jY6AIYuvTvagPFBu0zrgHrr8IHGJ0/HaOn2OVm1EUGRYstCudjbgcYJWDXIQYP8IX277fT+xlQKu14UfpOEFCyMKQAMfZP2xh9i/3SeyjFmH2aIC1upUo
 k/UXskKn
 kPejjTEW2MpobOm+HogxEzZiEiWavWrXNoZRTE7G1TWMVyGMkx5Jk5MQwVRkIc+PZSZNUWe8uTQo0GvBxbH3bN99CpwixQikQtzAu77ktuwT3rcB87InX5lIVJVIEbajIvpdaEyxKLYSKqQDeHldOrQUULmsC4tlRdM6pO6r3vJluCzvFKcptS1bi1qjnGootRY2w3ZBHc+5I1Y8hkERMnQQsUCzRWtQgNTFQ0DHQs4uk5+ehpMMGJpBix5VCso55UfDTM2BY9EfjyOcWzj3IUvP8wyENzuG/VEcTgTDVmjRHKeehSvrF10MP3xcpCCPYQpEkk9VkIY3rTuPuqJN8YUizxZz2FvdPGMEXtya88WhXrnpXQOzMj/NXxzwj6NtF+JmGM+KQktwA7FIccLcObWJ9pivJlbqD6Ew0EUn6M11UftcLYsQFXetCMCrml4E/1biIviWq1YywXbUkGNrDas9yT5DnpwH0aK3yxFBt/pDIufDObWycBB8coP9XxmFa1ClscfbzM/Jzm54Hi0Q5s5OCtg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/12/26 6:46 pm, Pankaj Gupta wrote:
> Zone watermarks are set in init_per_zone_wmark_min(), a postcore
> initcall. Until then accept_memory_to_wmark() accepts one
> MAX_PAGE_ORDER page (4 MiB) on every call, and it is called before
> every page allocation. So early page allocations accept memory that is
> not needed, which defeats lazy acceptance.
> 
> Make accept_memory_to_wmark() do nothing while the watermarks are 0.
> Add accept_memory_for_alloc(), which accepts one MAX_PAGE_ORDER page in
> that case, and call it only where an allocation cannot be satisfied.
> 
> alloc_pages_bulk() no longer accepts memory and retries after a failed
> watermark check while the watermarks are 0. Accepting memory does not
> change NR_FREE_PAGES, so the retry could not succeed.
> 
> Memory accepted before the watermarks are set, SEV-SNP guest with
> 19 GiB of memory, before and after this change:
> 
>                                       4 possible CPUs    255 possible CPUs
>                                       before   after     before    after
>   CONFIG_DEFERRED_STRUCT_PAGE_INIT=n  3.0 GiB  20 MiB    13.6 GiB  48 MiB
>   CONFIG_DEFERRED_STRUCT_PAGE_INIT=y  1.0 GiB  16 MiB    2.3 GiB   44 MiB
> 
> Fixes: 800f1059c99e ("mm/page_alloc: fix memory accept before watermarks gets initialized")
> Signed-off-by: Pankaj Gupta <pankaj.gupta@amd.com>
> ---
>  mm/page_alloc.c | 48 ++++++++++++++++++++++++++++++++++++++++--------
>  1 file changed, 40 insertions(+), 8 deletions(-)
> 
> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index adba323ba894..524c5c27bc22 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c
> @@ -301,6 +301,8 @@ static unsigned long alloc_stall_warn_jiffies = INITIAL_JIFFIES;
>  static bool page_contains_unaccepted(struct page *page, unsigned int order);
>  static bool accept_memory_to_wmark(struct zone *zone, unsigned int order,
>  				   int alloc_flags);
> +static bool accept_memory_for_alloc(struct zone *zone, unsigned int order,
> +				    int alloc_flags);
>  static bool __free_unaccepted(struct page *page);
>  
>  int page_group_by_mobility_disabled __read_mostly;
> @@ -3927,7 +3929,7 @@ check_alloc_wmark:
>  		if (!zone_watermark_fast(zone, order, mark,
>  				       ac->highest_zoneidx, alloc_flags,
>  				       gfp_mask)) {
> -			if (accept_memory_to_wmark(zone, order, alloc_flags))
> +			if (accept_memory_for_alloc(zone, order, alloc_flags))
>  				goto try_this_zone;
>  
>  			/*
> @@ -3964,7 +3966,7 @@ try_this_zone:
>  
>  			return page;
>  		} else {
> -			if (accept_memory_to_wmark(zone, order, alloc_flags))
> +			if (accept_memory_for_alloc(zone, order, alloc_flags))
>  				goto try_this_zone;
>  
>  			/* Try again if zone has deferred pages */
> @@ -5316,6 +5318,7 @@ retry_this_zone:
>  	if (unlikely(check_retry_zonelist(zonelist_iter_cookie)))
>  		goto failed;
>  
> +retry_pcp:
>  	/* spin_trylock may fail due to a parallel drain or IRQ reentrancy. */
>  	pcp = pcp_spin_trylock(zone->per_cpu_pageset);
>  	if (!pcp)
> @@ -5337,6 +5340,12 @@ retry_this_zone:
>  			/* Try and allocate at least one page */
>  			if (!nr_account) {
>  				pcp_spin_unlock(pcp);
> +				/*
> +				 * Unaccepted memory counts as free in the
> +				 * watermark check, but cannot be allocated.
> +				 */
> +				if (accept_memory_for_alloc(zone, 0, alloc_flags))
> +					goto retry_pcp;

Do we really need this? In case of !nr_account, we call the single
page zone allocator, and that accepts memory for us.


>  				goto failed;
>  			}
>  			break;
> @@ -8052,13 +8061,8 @@ static bool accept_memory_to_wmark(struct zone *zone, unsigned int order,
>  
>  	wmark = promo_wmark_pages(zone);
>  
> -	/*
> -	 * Watermarks have not been initialized yet.
> -	 *
> -	 * Accepting one MAX_PAGE_ORDER page to ensure progress.
> -	 */
>  	if (!wmark)
> -		return try_to_accept_memory_one(zone);
> +		return false;
>  
>  	/* How much to accept to get to promo watermark? */
>  	to_accept = wmark -
> @@ -8076,6 +8080,28 @@ static bool accept_memory_to_wmark(struct zone *zone, unsigned int order,
>  	return ret;
>  }
>  
> +/*
> + * Accept memory after the watermark check or the allocation itself has failed
> + * for @zone.
> + *
> + * Returns true if memory was accepted and the allocation should be retried.
> + */
> +static bool accept_memory_for_alloc(struct zone *zone, unsigned int order,
> +				    int alloc_flags)
> +{
> +	if (list_empty(&zone->unaccepted_pages))
> +		return false;
> +
> +	/* Bailout, since try_to_accept_memory_one() needs to take a lock */
> +	if (alloc_flags & ALLOC_NOLOCK)
> +		return false;
> +
> +	if (!promo_wmark_pages(zone))
> +		return try_to_accept_memory_one(zone);
> +
> +	return accept_memory_to_wmark(zone, order, alloc_flags);
> +}
> +
>  static bool __free_unaccepted(struct page *page)
>  {
>  	struct zone *zone = page_zone(page);
> @@ -8107,6 +8133,12 @@ static bool accept_memory_to_wmark(struct zone *zone, unsigned int order,
>  	return false;
>  }
>  
> +static bool accept_memory_for_alloc(struct zone *zone, unsigned int order,
> +				    int alloc_flags)
> +{
> +	return false;
> +}
> +
>  static bool __free_unaccepted(struct page *page)
>  {
>  	BUILD_BUG();


