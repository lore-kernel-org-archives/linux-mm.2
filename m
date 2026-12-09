Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 64DD7606A685
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 04:25:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Fm378XrI
Received: by kanga.kvack.org (Postfix)
	id 69DF86B05B1; Tue,  8 Dec 2026 23:25:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 675BA6B05B5; Tue,  8 Dec 2026 23:25:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 58C386B05B7; Tue,  8 Dec 2026 23:25:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 23D306B05B1
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 23:25:27 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 942A5A7B1E
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:25:26 +0000 (UTC)
X-FDA: 85523155452.07.32F8AC4
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf10.hostedemail.com (Postfix) with ESMTP id 8FCB0C000C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:25:24 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=Fm378XrI;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf10.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796790325;
	b=grOoh10g6opz6ikuqj76kteBKrJR/YDWnLTHM/i51jPUewxB6LeYI2C7tM4H5h5LfBNz9z
	1VG6kvg2x5KE6+FQpWRCd+BAqT11fa9y90Ej//0mdsmMfZQzxScABowkoRKreLMNyDF34B
	naZyS1Ov8/Hnw6g0QZZoQ2DqKddoTmA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796790325;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WaJ21rpgl40yO5c3YTAf4j+Xc7CH4Y637NvbNMDMl0g=;
	b=RfhnlOqy+TxS2jTb2zi3em0Uzx/6eznZzrW6TIGF0k6q2DYBa4YCJmGbUBOTBaVxd1KIqk
	5TimhXw4zoi9FDkRfCtddWnxIkmA93Ar+7l9oQl2T8FPUgNobRHwF8tkuoncQlHMH87AVQ
	vl6UJXjAwQ5NDmKYtJtLoB3jRH6aGxk=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=Fm378XrI;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf10.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id AF4AF1476;
	Tue,  8 Dec 2026 20:25:20 -0800 (PST)
Received: from [10.164.148.68] (MacBook-Pro-3.blr.arm.com [10.164.148.68])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 37F363F7B4;
	Tue,  8 Dec 2026 20:25:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796790323; bh=iiDEYAI3RHtmrDvWbQbnWK8l8DLjs519n2auGEMtIIU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Fm378XrI6o8H50TAwSPI1a+7tZ4plvPnsfh4Li6Z8okAronwibCu/JXiArm3CS61d
	 DKZ8PgtLA9iLHQiQGtJOhMuiKuiLkjYI7uwk2Ee6IrgT6e+Os7WzQESJX6ar1rvhgH
	 XVm8MQvjchugBsx+ACE/aPugCV2l/84ihjoc7EBQ=
Message-ID: <d03c2f8f-a74e-4cec-843d-83b83725d6c2@arm.com>
Date: Wed, 9 Dec 2026 09:55:11 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm: page_alloc: add no_partial_pageblock_steal()
To: "Kiryl Shutsemau (Meta)" <kas@kernel.org>,
 Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 Zi Yan <ziy@nvidia.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, kernel-team@meta.com
References: <20261208222127.3297234-1-kas@kernel.org>
Content-Language: en-US
From: Dev Jain <dev.jain@arm.com>
In-Reply-To: <20261208222127.3297234-1-kas@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 8FCB0C000C
X-Stat-Signature: de976e7rqdthkhw3wq14m9w4c1aizgba
X-Rspam-User:
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796790324-999804
X-HE-Meta: U2FsdGVkX1/F9Idccq5ZWimxHPaOr7g2A/28FBfkqoj+HZQzncykEQ0nnog8rFZpluZ/KJPvin8x+P7Hi/LxBlRfF+FfYGaROUViXmNcQPIC9k64pJYGZCXKqbabF7ms7YyxHYiXpM652CrSiPgyjE63RZ253zKn27EPbFZOqDp8yTVIq7qLsW49zYkPPHMoIyQhMbKGfG15mfp0NIT+8D0YA73Nu7N2TkDoaCwWhtX7es8PNB2dI/qEwwHIUP7TvU0VcjQnQxKaiv7c+s8DdYBjps79iX+R+x4O3udqEczBJdwxf6K0+JUGEOCbu6bcp9/06zNkeSfsp6qRjUx6Im2r7QbZXVh7Hogk4t8KN5nFHm2RRfeSXiJfho/ppxxnxTVQD3tNlILAiipxISDSHTS5QOboUO9Jdt+/urDoUDL6UdOKl+9gQahOgXV/9r0JbFjgmJsH7GHIqf19PJyaxvsgZIbRmGPL5JStSojpPexFBesDoXV3Y7yhStqV2aGCr6Hlm+Wf0C7qgqlQhaxvnjtGuBFnlQqxWddPuXrKnke7PG6e6wLU2BkPsvljf8z5JNGUZoPrq+82kPto8XODk0gKEA/FjaTRb5EzTCCzWQQFHUcixxbMdG/KhaoYL7P+QbzAQxAUUEFU37+Py2o/PfEyG/1tsxZ1IsGfaiJZUJUgbJ1u2s6QIUDQYt+pBGj7kVjSmkXp63br7Vo2lVSyAnO6rUnLpev2WFILFEDuv9klJiejjFVzO8ajdgW9UetoqgobzKDoStORCkj+KuL6R21m1cFeVjT9E78fCJtoaCfm+vT3xr4aS9xAfbBIsBE77dFbG+epVdcRV15r/2MrJJj/ogf6FgVTN+iIhg7EGYm4Tp+ioKeo5TMxVMZb8AZYqvCzrLTx3qnJ9zNiOV2361WG+fFWAuUT1qBTY8E1/UsJFET1ITNiIW1g3u0PHS+L2i5rFsmyZg+308ND4mQ
 Fhtfl9Wz
 QjOOFWE8mTXVxfoPObojPrcQ0nMeEJ3CGEcvSqCeZ/p+uoNIzPo0yOxaLDkaVvDMeNkXZaOTlnsiXZMykyFoYqhXEiGgIoH93Br05ag3HITkbXc+OFwP9UVq/9rhgahVynyPhNpWVioIMpBV3QrBWnQ9kYB4dRKiPHDo84NBeP9f597hiNoK12ED5MHocfDYyPNv7VA/TV+N5a1A+YPJdhKFxMFeQkRWaHEqZU72XXl7pYsv6nTRKKoid9tefI8E9N1mQoSKeOPs4KvSlRlSjLvg9zznNIXX4IuelJ9PG7beiLFGNICpGQYplqfi76E0tYTvFlJX/zoRHv0Vhcp8j6soyqEKgmaNhPY1NuQXMzHCcZV1hTHcWV070NrCoTjcmCiUTIMQAfCI6t6QBi8WGEOMHv8tMt2NMzbm4fMbDQ7foWklVDZCfUkompVCtNMrUWthaD9x5DAPfzpjSZRaKRJKEenH1r1M8DMsUTe3383gC+STWI2r0VyhreKQkledRWRRYmUj6k9PRaXBPggecPhHlp7u8q+xfK7GBO9QdgQa7hVYtB0634hoUjTIuKIt6cotWnxgRQdKmO1gt95Nb12eU2k/KqPjx0oBPWQh3ywUbBBs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 09/12/26 3:51 am, Kiryl Shutsemau (Meta) wrote:
> __rmqueue_claim(), compaction_capture(), __compact_finished() and the
> two watermark checks all open-code the same test:
> 
>     (alloc_flags & ALLOC_NOFRAGMENT) && order < pageblock_order
> 
> It is one rule: under ALLOC_NOFRAGMENT, a request may not take part of
> another migratetype's pageblock.  Give it a name and document it in one
> place.
> 
> No functional change.
> 
> Suggested-by: Zi Yan <ziy@nvidia.com>
> Reviewed-by: Zi Yan <ziy@nvidia.com>
> Signed-off-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
> ---

Reviewed-by: Dev Jain <dev.jain@arm.com>


> Zi suggested the helper and its name in the review of [1]; Vlastimil
> asked for it as a separate patch.
> 
> [1] https://lore.kernel.org/all/20261207182441.2810512-3-kas@kernel.org/
> 
>  mm/compaction.c |  3 +--
>  mm/page_alloc.c | 14 +++++++-------
>  mm/page_alloc.h | 12 ++++++++++++
>  3 files changed, 20 insertions(+), 9 deletions(-)
> 
> diff --git a/mm/compaction.c b/mm/compaction.c
> index 7312f7515c53..aba9f274d847 100644
> --- a/mm/compaction.c
> +++ b/mm/compaction.c
> @@ -2366,8 +2366,7 @@ static enum compact_result __compact_finished(struct compact_control *cc)
>  			return COMPACT_SUCCESS;
>  #endif
>  		/* An ALLOC_NOFRAGMENT request may only claim a whole block */
> -		if ((cc->alloc_flags & ALLOC_NOFRAGMENT) &&
> -		    order < pageblock_order)
> +		if (no_partial_pageblock_steal(cc->alloc_flags, order))
>  			continue;
>  
>  		/*
> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index cd2c80343778..0598f66cfc22 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c
> @@ -755,8 +755,8 @@ compaction_capture(struct capture_control *capc, struct page *page,
>  	 * pageblock_order only its own migratetype, or a whole block to
>  	 * claim. Do not hand out what they would refuse.
>  	 */
> -	if ((capc->alloc_flags & ALLOC_NOFRAGMENT) &&
> -	    order < pageblock_order && migratetype != capc->migratetype)
> +	if (migratetype != capc->migratetype &&
> +	    no_partial_pageblock_steal(capc->alloc_flags, order))
>  		return false;
>  
>  	/*
> @@ -2415,7 +2415,7 @@ __rmqueue_claim(struct zone *zone, int order, int start_migratetype,
>  	 * i.e. orders < pageblock_order. If there are no local zones free,
>  	 * the zonelists will be reiterated without ALLOC_NOFRAGMENT.
>  	 */
> -	if (order < pageblock_order && alloc_flags & ALLOC_NOFRAGMENT)
> +	if (no_partial_pageblock_steal(alloc_flags, order))
>  		min_order = pageblock_order;
>  
>  	/*
> @@ -3694,8 +3694,8 @@ bool __zone_watermark_ok_mt(struct zone *z, unsigned int order,
>  			continue;
>  
>  		for (mt = 0; mt < MIGRATE_PCPTYPES; mt++) {
> -			if ((alloc_flags & ALLOC_NOFRAGMENT) &&
> -			    mt != migratetype && o < pageblock_order)
> +			if (mt != migratetype &&
> +			    no_partial_pageblock_steal(alloc_flags, o))
>  				continue;
>  			if (!free_area_empty(area, mt))
>  				return true;
> @@ -3726,8 +3726,8 @@ bool __zone_watermark_ok(struct zone *z, unsigned int order, unsigned long mark,
>  			 long free_pages)
>  {
>  	/* Serving an ALLOC_NOFRAGMENT request needs __zone_watermark_ok_mt() */
> -	VM_WARN_ON_ONCE(order && order < pageblock_order &&
> -			(alloc_flags & ALLOC_NOFRAGMENT));
> +	VM_WARN_ON_ONCE(order &&
> +			no_partial_pageblock_steal(alloc_flags, order));
>  	return __zone_watermark_ok_mt(z, order, mark, highest_zoneidx,
>  				      alloc_flags & ~ALLOC_NOFRAGMENT,
>  				      free_pages, MIGRATE_MOVABLE);
> diff --git a/mm/page_alloc.h b/mm/page_alloc.h
> index 58386512ea03..3ea75a1225c6 100644
> --- a/mm/page_alloc.h
> +++ b/mm/page_alloc.h
> @@ -63,6 +63,18 @@
>  /* Flags that mean GFP_ATOMIC */
>  #define ALLOC_MASK_ATOMIC (ALLOC_NON_BLOCK|ALLOC_MIN_RESERVE)
>  
> +/*
> + * Under ALLOC_NOFRAGMENT, a request may not take part of another
> + * migratetype's pageblock: that would mix types in the block.  It may
> + * take another migratetype's free page only by claiming a whole free
> + * block, i.e. at pageblock_order or above.
> + */
> +static inline bool no_partial_pageblock_steal(unsigned int alloc_flags,
> +					      unsigned int order)
> +{
> +	return (alloc_flags & ALLOC_NOFRAGMENT) && order < pageblock_order;
> +}
> +
>  /*
>   * Structure for holding the mostly immutable allocation parameters passed
>   * between functions involved in allocations, including the alloc_pages*
> 
> base-commit: ec6c8a0ab68ef39ba62c8965c25571f34380797a


