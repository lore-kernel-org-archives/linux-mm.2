Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A05DF606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 11:15:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=GC1J0oim
Received: by kanga.kvack.org (Postfix)
	id AB3B16B05B2; Mon,  7 Dec 2026 06:15:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A8A516B05B3; Mon,  7 Dec 2026 06:15:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9C83D6B05B4; Mon,  7 Dec 2026 06:15:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 754A56B05B2
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 06:15:00 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 063DD1201E7
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 11:15:00 +0000 (UTC)
X-FDA: 85516929960.15.8CF8201
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	by imf15.hostedemail.com (Postfix) with ESMTP id 04199A0012
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 11:14:57 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=ideasonboard.com header.s=mail header.b=GC1J0oim;
	dmarc=pass (policy=none) header.from=ideasonboard.com;
	spf=pass (imf15.hostedemail.com: domain of dan.scally@ideasonboard.com designates 213.167.242.64 as permitted sender) smtp.mailfrom=dan.scally@ideasonboard.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796642098;
	b=BHFgQ1Wv5KrhOn5KO2F2YZR7YWgLqp6awxNf8pS3+I9cUXu97doIe3z09HGtcx+dG/duh1
	YS/GLjCUEQtuKXEqaK9gQ07Amk1dRoInw+V/ZqyNvwmkg96w6CMNCXUf5FGnaI94uYJF0T
	/KYm1FfLBBqwWpWmuX8ydNHYXh14zLg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796642098;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bMJhZO7ru4WszN060gCa+5DHAcXwwwRwhPkcGvVTgiY=;
	b=SaLHByxCD645a1BtfKgldKbph4Pb2jdGYQ9S+fpgzoUKoTg7PC7aUXDoyGA391beNIUPHh
	eIFWGngpbrHmdYSqS/VX64WiJw2C5BQDyt3SGdNag/WGUqvWhVOVVBzsO43VDi7Ra0ly6Z
	A/RcL9pNs0rWX/I1vlvYlvEYLHW07EY=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=ideasonboard.com header.s=mail header.b=GC1J0oim;
	dmarc=pass (policy=none) header.from=ideasonboard.com;
	spf=pass (imf15.hostedemail.com: domain of dan.scally@ideasonboard.com designates 213.167.242.64 as permitted sender) smtp.mailfrom=dan.scally@ideasonboard.com
Received: from [192.168.0.43] (chfd-03-b2-v4wan-176392-cust229.vm15.cable.virginm.net [82.19.20.230])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 5F61E448;
	Mon,  7 Dec 2026 12:12:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1796641932;
	bh=VK4ip+R8ltd4Yr11Gdl8AtCj4Mx18tJIJTZzGzKZysE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=GC1J0oimA4e2CAsoeMp2SBPnJx5Utez/BAvkvaAcno7nBnzoNRNMoxye83fD5zxuB
	 jFvzMVkb5Ow/uWm1n7vXZl8A+hK0nuzYNjHvENxkph35pDfIbt3sItOTLVlwnqegmh
	 CwDR+pzGXXvMHBP15DrLKlKFLm+9sgqGJ5+n2n0U=
Message-ID: <dd534620-b68f-4d7f-8af1-2d01fb92de9d@ideasonboard.com>
Date: Mon, 7 Dec 2026 11:14:51 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] mm: cma: Pass ACR_FLAGS_LAZY to
 alloc_contig_frozen_range()
To: sashiko-reviews@lists.linux.dev, Vlastimil Babka <vbabka@kernel.org>,
 Johannes Weiner <hannes@cmpxchg.org>, Suren Baghdasaryan
 <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>,
 David Hildenbrand <david@kernel.org>, "Liam R. Howlett"
 <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, hughd@google.com, kieran.bingham@ideasonboard.com
References: <20261202-lazy-cma-allocation-v1-0-af432f823fbd@ideasonboard.com>
 <20261202-lazy-cma-allocation-v1-2-af432f823fbd@ideasonboard.com>
 <sashiko-outbox-248086@kernel.org>
Content-Language: en-US
From: Dan Scally <dan.scally@ideasonboard.com>
In-Reply-To: <sashiko-outbox-248086@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 5337m151sidhduokyrqasb4nsmqe8ez9
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 04199A0012
X-Rspamd-Server: rspam07
X-HE-Tag: 1796642097-642467
X-HE-Meta: U2FsdGVkX193qEq/dU/044nNhDIrvyQDhgeUVl3kN30Bmhq6FzLE19s7m01B2uPvOODRwiQp/01P871dmlgWQnmPT0mfNy6DQRCKqYYmqR7zKbQAPmN5+9qrdgbXNyigEMzp306NstrAKZ/oRgkD3cL0a4GC5Tiy3Oq0ZniLgfWhzwplXCLhG/ABdAFsqUez3WFRee6nsc0X3QFg2O75bIdSI09U2se/Vx5HG1Al92vBTr9C19GuVA+2XGgFIUtp97ergRntl4Q7chTrky66rkKLibx7aXafR2JdWQ1WJu72JcERBabDe9Uy8utospGC/Y/TE15rcoQHFGpHsnDNvSSj7Hs8lwft3mJJFJexa+FILO4vGFNa6LI9cTkm/Bvpvsjd4jwCg3wEOufEKcOvNqbA9Toeyhpg/hvrG3W5Fhs676dpfwqdKvzitObiVlHOjKDxRPa10Y9eBGJD7tnl8tquDX48kDGNThj62kc9ERWKLRT4DQPZ27ANSu5uFkGp0R8yPpFoD9nLfFJZOkEQP2TI86E+nu2hKstbsTEEn8VQ/H0QGop2ft6Ydn0EQxgHc2iS6PpbGCod9eCfgtu6qYQt+UIdEvSUA1GVJ1oheo5gMsmE77VRSWE+TdOC1XaF4efywKO6ye4zYvnOOFgzp9YKLshuJW6vekIOsAAzPP7HAPyGWWyCkt1XeHWcZQxg9vDBN6y1z+Y0DID7tgA0DucmiDznpGNSMC7sEcahjl6CMTLv2bOf5/hhjGj1lTcFkyvzCsrTFtB5DfcPSjy/lTVJVVHO9bOBzndbAJemvEYd5EfxFMZ7ma4CvJ2jDjOPVaRgkQ7bqJZflO3Dab+ABxNu0xyjX06qxNbyZ+4WdWSB1Yfwx2QHK8JVz2TxKuGx4Ewhs+bXNVb3zQQcxWhNl4e2rS5LlLkXsjwkej2koaEm0hEaaQwZpQJd+bSyiqDSZZH8RmxZ8EQT8i57S21
 GUkCDdS0
 RYxmXiq/3Td7WYdXiXWhJkbZdAPEYAwYBmEmP+PLibm6tMBoz5iQFZ32PNvgJRYNb3BRbQg4NKFNMp3xoNQCrMvTe4TTdHcRaFr59/N+zIFxVZxf/9VtrsO3BMam3SxmJYpC1aAf53icD3fG4fOpYfS2irc++G4idtlOU42o6s716+OJ38LJrzYt3LymZsTo/vn68Tl3pnsaRviavNiPSUCXbQQslfhW1g8kJ8d4kCwVBh3u2UmKlbZTDRYwZle6XpzCSYsndApPfjDhCvrNwS1qsKJSv6mkC2j+o3Jx7AfoxYpjBdIZv0FtT1R7TFBiuKI2Z1hMIFaNXkFrnsXyeoAqc0LbZytzK2rIQlPcIl3URuauetiAdvWQNBR/LB7mSvNncY1+Wnyh2VG1u5NNiDbLxsfd6kyIvTNDSKWbTF0SjZEqCmafMKVO5FQLILR7XlalqUwaFxJHOd3YSFSWcs1DqvOXWbifskaguvaXAP7529ciQe6bLrZT+XtSZhrfJclyrRUK9+77swcaIRkwpTNpt/j+eELlc+oCy/LJ8SVvlITKtjHAeaJjJ7g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello all

On 03/12/2026 15:14, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] mm: cma: migration thrashing in cma_range_alloc() on
>    ACR_FLAGS_LAZY pass
> --
> 
> commit bff27908fdd0da13045bbc4d2d80382f106a9a63
> Author: Daniel Scally <dan.scally@ideasonboard.com>
> 
> mm: cma: Pass ACR_FLAGS_LAZY to alloc_contig_frozen_range()
> 
> This commit reworks cma_range_alloc() to attempt contiguous allocation across
> the CMA range with ACR_FLAGS_LAZY first, falling back to a second pass
> without ACR_FLAGS_LAZY if the first pass returns -EBUSY.
> 
>> diff --git a/mm/cma.c b/mm/cma.c
>> index 0c97aadcfea40..22a9c203cafb9 100644
>> --- a/mm/cma.c
>> +++ b/mm/cma.c
>> @@ -706,9 +706,10 @@ static void cma_debug_show_areas(struct cma *cma)
>>   	spin_unlock_irq(&cma->lock);
>>   }
>>   
>> -static int cma_range_alloc(struct cma *cma, struct cma_memrange *cmr,
>> -				unsigned long count, unsigned int align,
>> -				struct page **pagep, gfp_t gfp)
>> +static int __cma_range_alloc(struct cma *cma, struct cma_memrange *cmr,
>> +			     unsigned long count, unsigned int align,
>> +			     struct page **pagep, gfp_t gfp,
>> +			     acr_flags_t alloc_flags)
>>   {
>>   	unsigned long bitmap_maxno, bitmap_no, bitmap_count;
>>   	unsigned long start, pfn, mask, offset;
>> @@ -766,7 +767,7 @@ static int cma_range_alloc(struct cma *cma, struct cma_memrange *cmr,
>>   		spin_unlock_irq(&cma->lock);
>>   
>>   		mutex_lock(&cma->alloc_mutex);
>> -		ret = alloc_contig_frozen_range(pfn, pfn + count, ACR_FLAGS_CMA, gfp);
>> +		ret = alloc_contig_frozen_range(pfn, pfn + count, alloc_flags, gfp);
>>   		mutex_unlock(&cma->alloc_mutex);
>>   		if (!ret)
>>   			break;
>> @@ -786,6 +787,21 @@ static int cma_range_alloc(struct cma *cma, struct cma_memrange *cmr,
>>   	return ret;
>>   }
>>   
>> +static int cma_range_alloc(struct cma *cma, struct cma_memrange *cmr,
>> +			   unsigned long count, unsigned int align,
>> +			   struct page **pagep, gfp_t gfp)
>> +{
>> +	int ret;
>> +
>> +	ret = __cma_range_alloc(cma, cmr, count, align, pagep, gfp,
>> +				ACR_FLAGS_CMA | ACR_FLAGS_LAZY);
>> +	if (ret == -EBUSY)
>> +		ret = __cma_range_alloc(cma, cmr, count, align, pagep, gfp,
>> +					ACR_FLAGS_CMA);
>> +
>> +	return ret;
>> +}
> 
> [Severity: High]
> Can the ACR_FLAGS_LAZY pass thrash page migrations across the entire CMA
> range instead of failing fast when movable pages sit in per-CPU LRU batches?
> 
> In __alloc_contig_migrate_range(), ACR_FLAGS_LAZY only skips
> lru_cache_disable() while still running the full pageblock isolation,
> reclaim, and 5-try synchronous migrate_pages() loop on every candidate window
> in cmr->bitmap:
> 
> mm/page_alloc.c:__alloc_contig_migrate_range() {
> 	...
> 	if (!(alloc_flags & ACR_FLAGS_LAZY))
> 		lru_cache_disable();
> 
> 	while (pfn < end || !list_empty(&cc->migratepages)) {
> 	...
> }
> 
> When a window contains a folio queued in a per-CPU LRU batch,
> alloc_contig_frozen_range() still migrates all other LRU folios out of the
> window (or retries migration 5 times if the batched folio is file-backed and
> already has PG_lru set) before failing with -EBUSY. Because
> lru_cache_disabled() is false during the lazy pass, migrate_folio_move() ->
> folio_add_lru() and folio_putback_lru() also place newly migrated and
> put-back folios into cpu_fbatches.lru_add without PG_lru set. If those
> destination folios land in higher unisolated MIGRATE_CMA pageblocks, later
> windows in the same lazy scan fail test_pages_isolated() on the folios it
> just migrated, and when bitmap_count > mask + 1, advancing start by mask + 1
> repeatedly re-isolates and migrates overlapping windows across the same
> un-drained folio while holding cma->alloc_mutex.

Hmm, ok, perhaps alternatively we might use the flag to attempt an allocation via 
alloc_contig_frozen_range_noprof() that skipped __alloc_contig_migrate_range() entirely...which I 
think would mean that allocations would become much more likely to fail but could still succeed 
through the "fast path" as long as none of the pages in the given PFN range needed migrating.

That does perhaps make the change less valuable as a whole though given Hugh's series should 
supersede it...does anyone have a view on whether it's worthwhile?

Dan

> 


