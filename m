Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4444E606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 04:52:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=dExEbjVW
Received: by kanga.kvack.org (Postfix)
	id 2DDCA6B05B4; Mon,  7 Dec 2026 23:52:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2B5076B05B7; Mon,  7 Dec 2026 23:52:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1F1A86B05B8; Mon,  7 Dec 2026 23:52:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A6B226B05B4
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 23:52:02 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 9EF811C466F
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 04:52:00 +0000 (UTC)
X-FDA: 85519593600.27.C5A0AC6
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf29.hostedemail.com (Postfix) with ESMTP id A2D1D120005
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 04:51:58 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=dExEbjVW;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf29.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796705519;
	b=jPmuDN4CVhvxDMqAniwvyRIErl0ln9rRoOQBrhnaWcoc3bsUEPBNFmUTR9haYbESChRMee
	lipmHtMI2I8S3dPY7/1bMl3tHu5XB8QfxooGMZnRfOZlzOZ3PPY16sNgL5A6eVsmnjMslG
	/s33D0XuArJ+1ZqSMVwe+uY1lO3/hA0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796705519;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HvoBIcKp0iqAbI29VwbOmKiFCFlV/p87Mrzgz+jJ4EY=;
	b=34TYb3bJ8KRbC0iESsD1qXNtEGKLej1D49rljWII+MrhF5sAMySANyz28+vII02vidp4av
	yrvRUtRYkRJWrBM1c9gxCWUU8qJvfNjb39auxPBC5dzABgUE1C6qVFSVDJ/Kv4Zid0vAuB
	ZfV0TrhYw5U+fZQr8PB50uVjZYocLoo=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=dExEbjVW;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf29.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id EFFD21476;
	Mon,  7 Dec 2026 20:51:54 -0800 (PST)
Received: from [10.164.19.53] (unknown [10.164.19.53])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id CD87C3F7B4;
	Mon,  7 Dec 2026 20:51:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796705517; bh=61A0lChBidtg+oIIlW764DV3FQ0LHZ8t1hBm7JfUatY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=dExEbjVWv3OrpcOP7hRTTLBoMKlt6A0JwAJFEzMu+cf8z0/OC5sw9i2vO4JBGIrB/
	 Q5HA7Xp1EOqureGvdosh1htmEk/mwTkLXTL5plxysSoJbm7Ihb+6w5BLuLF+kqx5Z+
	 q7yF++5BxC5K6cLpLdR8NjG2H2i9gsn9P/KUswDw=
Message-ID: <95e45817-169a-43b2-af7f-61bf29336743@arm.com>
Date: Tue, 8 Dec 2026 10:21:49 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/4] mm: page_alloc: make compaction_capture() honour
 ALLOC_NOFRAGMENT
To: Zi Yan <ziy@nvidia.com>, "Kiryl Shutsemau (Meta)" <kas@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner
 <hannes@cmpxchg.org>, Rik van Riel <riel@surriel.com>,
 Qi Wu <shijing.wuqi@linux.alibaba.com>, Harry Yoo <harry@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Mel Gorman <mgorman@techsingularity.net>,
 David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, kernel-team@meta.com
References: <20261207182441.2810512-1-kas@kernel.org>
 <20261207182441.2810512-3-kas@kernel.org>
 <561A9649-888E-4DF9-956D-817010DD0FC8@nvidia.com>
Content-Language: en-US
From: Dev Jain <dev.jain@arm.com>
In-Reply-To: <561A9649-888E-4DF9-956D-817010DD0FC8@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: ko4p4gd8zm998ibyuyreh5a76puyjjmt
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: A2D1D120005
X-Rspamd-Server: rspam07
X-HE-Tag: 1796705518-465006
X-HE-Meta: U2FsdGVkX19RuucDNn0VVeMaOneokd4K0J3KKoeV7DJvJOQBHHzceZ5xh9aDkKq0fQFy/MQTRvuJCe7j7mpNTxEGMnubknGUDnb2cTKcN+ROOtoej/lT7FllA5bmp3X5dRBjTar26Cb2mLeGhX6CQIhoM5kRFZsEqVaFR99bX+/cXx8K6GVT+m72XC41ce1A+IHo3h25hkpbvHTtjXb3g+OVa8h+0SPeAuPzDL06GO8RwsA3UqyDEwPfgpUdUmBrdIKvxep1xo2uGWI5MduE4FvUWNEWkmLrkAtOXW4kpZ0eCKuMMNKqNUsVXoKqjwu5pP8KdUd7fY9PgK14QPc56/j5znVRKUwsSMNc/aYBp7k29OY+Y+LYTbyEhIUsvNf6DIP24TP3g1qx8O/mUvjwYYUPJKN2ZinKnR9/E9lof9B7zzR0Vrh74OILl3nPN8s3TvYh/IfEZ+lWXYP0i8KYIGVx55j8u8Bq8UciRoDCJM1MwjP1cp/XG97MPxkidFiOZO6df4NeR2f8WkHdItThparrV9KmFJWOL63gX1V7kdEOjq7CdGY+lDbENGxM2To1F9mQTXo5fYpmGI8+1UYoxBj/bMjFpf0McWYuattwgzIjDQVe/6ZYMVS99+Bn1aZQMiHdaCxRLfQNanlX4tojfmsgohrW/RICPgisAT8fJ8PM6YtGHpIMOu4kCX2ohiFu2RYnfl0/A12yBOZytaheQVWinIQe+nFddGqPyWB+ELWPKzzxUQl+M2NTl8IEGlDFV0mZiBuNvOOszgBFYP8boVKGg4011crwI3sAesfZZhAK5j4fbDDK4sUtqPudPW0fe+a6CcSbnnzIKn7Ge5qdS+WPtVvhHgyeJiz7awJQVjb+eHawz4KQPY3mEPbnbr/Gs1PBV8CnqrKY0uJt5t32DGpbt5azTbIDjN29QCyjGd67j+nRIt4Kdq67TLI2LUeG5mKGVBM4Ab7Yx/nPquA
 cyv86mYr
 vgV7ljSIRr/4eadWRfaOFCKsAdpqYVg2UEdNfm9Pm5INyq3eeIHjuEHM+aJTNtItn8DFUPXq0sVS7qCUxNHCTGxPRwWMZ+bFKvW+leE6VraZdcyM3LqKo6psZYLpcykY0/BEcZOkGGwwgzZudFpXaKm/WOzjPOMl6QA01u5FVQc2luQ1EVhWZDK2rtfGPC7zJd/wO1wg/CfJXtlzTtJy3Cfmh1IudtpmPfJpMEoqwM3uDl4rpKHIswPgCJKszZobnvfuWmyKvBvbQuVKcC/yjBjB8Qek3wok/LS1uI3fMeakgA/dqazgqqF9yM2gAAEM42I7VS2UgcuYzcDQ+Jx6wU+4DNrL01wD+V9apRw41GROQ4ub3MxX46rhgb1m+Jl1O7h2P4B44Vumi+OngHA3AUhtRjJNQB7S9T/qrdT8lT6o8XtW14aIMTS6HGAm3DPRVLQFtYKGxVWmO8MfzUoE2m5aMy7oAROqnhWrWo7Q3bQk3fc1RTuvV9sKZaQN1j6caXibAujcbcykpAtU7CJ+NUZjXh7CndwaUEgIXY5K5rY02pjl0EGUyPYH7nL9jOCf+4gWrlOzsSIoyyx/pfaWjshAWAZTn5N708JPsW5UPdvvFafk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 08/12/26 3:19 am, Zi Yan wrote:
> On 7 Dec 2026, at 13:24, Kiryl Shutsemau (Meta) wrote:
> 
>> With defrag_mode, slowpath allocations carry ALLOC_NOFRAGMENT until
>> reclaim and compaction have failed.  A request below pageblock_order may
>> take a page of its own migratetype or claim a whole free block, but not
>> steal from another migratetype's block.
>>
>> compaction_capture() ignores the flag.  Below pageblock_order it refuses
>> only movable blocks to non-movable requests, so an unmovable request can
>> capture a page from a reclaimable block and the other way around.
>>
>> Under defrag_mode, order-0 unmovable and reclaimable requests compact at
>> pageblock_order but capture at order 0.  They take the first page of the
>> other type that compaction frees, mostly pages it flushes from the
>> per-cpu lists.
>>
>> This is the mixing defrag_mode is meant to prevent.  An unmovable page
>> in a reclaimable block keeps the block from ever being freed whole.
>> With slab churn on a full 16G VM, 9 to 58 pages a minute are captured
>> from a block of the other non-movable type.
>>
>> Pass alloc_flags in capture_control and apply the rule of the freelists:
>> under ALLOC_NOFRAGMENT, refuse a page below pageblock_order from a block
>> of another migratetype.  A whole block is still captured, since the
>> freelists would claim it too.
>>
>> With the check, no such page is captured in the same test.
>> compact_stall, compaction failures and throughput stay within run-to-run
>> noise.
>>
>> Fixes: e3aa7df331bc ("mm: page_alloc: defrag_mode")
>> Reported-by: Dev Jain <dev.jain@arm.com>
>> Closes: https://lore.kernel.org/all/2ec15e68-5993-4186-bf0a-198a5630cfe9@arm.com/
>> Signed-off-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
>> ---
>>  mm/internal.h   |  1 +
>>  mm/page_alloc.c | 10 ++++++++++
>>  2 files changed, 11 insertions(+)
> 
> LGTM. One nit below. Thanks.
> 
> Reviewed-by: Zi Yan <ziy@nvidia.com>
> 
>>
>> diff --git a/mm/internal.h b/mm/internal.h
>> index 887412565150..b8b16ec8fa0a 100644
>> --- a/mm/internal.h
>> +++ b/mm/internal.h
>> @@ -903,6 +903,7 @@ struct capture_control {
>>  	 * original allocation order so prep_new_page() is consistent.
>>  	 */
>>  	int order;
>> +	unsigned int alloc_flags;
>>  	struct page *page;
>>  };
>>
>> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
>> index 0d637b993df0..0bc2c81fe8f8 100644
>> --- a/mm/page_alloc.c
>> +++ b/mm/page_alloc.c
>> @@ -739,6 +739,15 @@ compaction_capture(struct capture_control *capc, struct page *page,
>>  	if (migratetype == MIGRATE_HIGHATOMIC)
>>  		return false;
>>
>> +	/*
>> +	 * Under ALLOC_NOFRAGMENT the freelists give a request below
>> +	 * pageblock_order only its own migratetype, or a whole block to
>> +	 * claim. Do not hand out what they would refuse.
>> +	 */
>> +	if ((capc->alloc_flags & ALLOC_NOFRAGMENT) &&
>> +	    order < pageblock_order && migratetype != capc->migratetype)
>> +		return false;
> 
> (alloc_flags & ALLOC_NOFRAGMENT) && order < pageblock_order is used
> in multiple places across page_alloc.c and compaction.c. Does it make
> sense to add a helper? No strong opinion about it.

Exactly what I was thinking.

Reviewed-by: Dev Jain <dev.jain@arm.com>


> 
>> +
>>  	/*
>>  	 * Do not let lower order allocations pollute a movable pageblock
>>  	 * unless compaction is also requesting movable pages.
>> @@ -4224,6 +4233,7 @@ __alloc_pages_direct_compact(gfp_t gfp_mask, unsigned int order,
>>  		.zone = NULL,
>>  		.migratetype = ac->migratetype,
>>  		.order = order,
>> +		.alloc_flags = alloc_flags,
>>  		.page = NULL,
>>  	};
>>  	int compact_order = ac->reclaim_compact_order;
>> -- 
>> 2.54.0
> 
> 
> Best Regards,
> Yan, Zi


