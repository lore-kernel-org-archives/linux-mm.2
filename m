Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D31A0606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 11:33:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RqHopw+E
Received: by kanga.kvack.org (Postfix)
	id 46F616B0793; Thu, 10 Dec 2026 06:33:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3D15B6B0795; Thu, 10 Dec 2026 06:33:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2E7DD6B0796; Thu, 10 Dec 2026 06:33:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0A95D6B0793
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 06:33:40 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 67F29A7FC7
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:33:39 +0000 (UTC)
X-FDA: 85527863358.15.74FCC46
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf29.hostedemail.com (Postfix) with ESMTP id 7475C120013
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:33:37 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RqHopw+E;
	spf=pass (imf29.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796902417;
	b=3zPzO0wT2uTDEcSJTPKz64Q6M0Ev6YpoUt+9yYm4wtKoF5+8OGxLQQWSRyERIfvHjug7Y1
	J4fZbuXX+OS/pwYsm/iuFh4LYzzEdIm9W/d0OWsK+f3T+Zv2HxaM8GIxf+bdrVzELb8t9q
	rcoPZXAtEWeZzg8jlzJlVEOt20lldOs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796902417;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5WRATbDP/eVdnN7sQFWc3qzst8qoxY3zJ7dZn4MkJVg=;
	b=XOyKHLRBRNLXPM28rwtgiqWdIQCvWKvNWhTltOYKmMJhJxQzsexTV17EcCM1PNzTpOgOCZ
	MqS0vJyrzGxbqBg7z4B8vaLGGmk8/0H6V3O/m90nx/eT/YPYXqypXTvIxlL5g3h92taPvB
	eN0j6zS236xjhvUaWjAASrvCvdw7h4g=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RqHopw+E;
	spf=pass (imf29.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9D1E743E40;
	Thu, 10 Dec 2026 11:33:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44EBF1F0092B;
	Thu, 10 Dec 2026 11:33:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796902416;
	bh=5WRATbDP/eVdnN7sQFWc3qzst8qoxY3zJ7dZn4MkJVg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=RqHopw+EvjHnO1wZ/nRt3KLXX/dcLpflId3xEpFpVsR6G4Lkr4V25KFuqgBKGUrbG
	 xXy/SCoQdTPpwlkyegjd692mF+r88xKe6sjxDA3MVfKJGWFd+DBgEYORc779SYAsMo
	 KGds8WFbV9dBo8HUWH0XbTlJ71q6CHXO61xwDAzbchC7ztjQi0XtRqqlCO7Dut/NKi
	 iaYejGu3k0c0soyc6wZ5WRPorjXogVW4L33SwRM0jW2m519nhxMfTvPk3HifKqDGZf
	 m9y355JuxG+ZBcwPGgBwxd/zoCMta7vSu4nWb+WINGPxq6ESLE8VqOane6Wa/OcW68
	 fdxR5WAn4SGaQ==
Message-ID: <13507f59-5ae7-4ea8-9fa8-c3bf3be0db73@kernel.org>
Date: Thu, 10 Dec 2026 12:33:28 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/2] mm/page_alloc: add release_cma_pageblocks()
To: Avi Kivity <avi@lists.scylladb.com>, linux-mm@kvack.org,
 kexec@lists.infradead.org, Alexander Graf <graf@amazon.com>,
 Pratyush Yadav <pratyush@kernel.org>,
 Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Pasha Tatashin <tatashin@kernel.org>
Cc: Oscar Salvador <osalvador@suse.de>, linux-cxl@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
 Avi Kivity <avi@scylladb.com>
References: <20261210-kho-runtime-disable-v3-0-8ea70b1b94a6@scylladb.com>
 <20261210-kho-runtime-disable-v3-1-8ea70b1b94a6@scylladb.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261210-kho-runtime-disable-v3-1-8ea70b1b94a6@scylladb.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: 7475C120013
X-Rspamd-Server: rspam03
X-Stat-Signature: fie8dok9gj55dy56u1rsk8g131itxrkb
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796902417-842104
X-HE-Meta: U2FsdGVkX1+Yxkb/zPSB70FqcUBBCrrmM3LF6E0USRE8AelNe55IWuz/vT3rESfaLEpy5cTEqrN2r+JGcNx0MdA3lmmJMM6feq4dxkrqrz+SvpU+5w1rSz9JdY4XZm5pfjlLI2c9TklxpI3ieiOBUCV0H26rdqE8AF2lvEPFG1N80ye1cuCtPAotL5C/rvqQqqjoZoLAp6YR3ekup8AOU8n2IHSbXHWARBp2/SKGmZO+wb6MQUxHZjVIpJezMKudn09cjHamdO8oriU/qGInKPwPAnZP1iIQHlkc8AVQBGF5w1erLj/vy9Th/kWwDvQpNo1ehuTe02OmR7xy0zI8Fq2n98Y458NadHtB4O1c0vhiK/HYq+IZVTd7iSlA78mmqx5viApGiFBm5JKqpLR7UaQuoXUq0rjZdVhVuDIRWKaRyWkH1CTItjxu4lPAYmlQzbg5GyLdnIg3bLr1oWMptVBi1E1dKnFE7hoAxKVPFXuNH1NGbwK4fbnH+j4ZFeaXHXT+GGZ51Z3kbRmnmo7C6fN4k0Vvn3oct4i1rVbrJgzZtxy4tmnQiM+hghUYrLUe1/No9XfJYma0QhD0QKu/eIPgvT2DtXCit9DGYQG9hussYHLviijJo8TWCNDipUqCWYVLGgfvN8p+S8lN5lgFtHBz0+FUEPSYj3KkB/nI1QECxVkZ2WTNqmaIY2l68XMPA4k5YJe9oOty5mH9Cj8vLWAP1W6y7rsBLV6fknEXCcb6fyHnG1FBWiucWgTQMMr9ymFPUosdSpXFa9VRoZJ3D9mu3Zo4vIMbSlYMwRd9zTQY2ipO2I4guHn8VMQgRNGcXZKHqDW71cAUOnIYL0oRFmN2HZXGCy5sQ10F+p8WhxXDqLKTR2llNsAVeeueBpENYtUHKz9qMUev4Zvm7lK5PcBuoDNvPWF1DtfgmtOR219y1jLb7tDxpMPRtRIsINTRT4tLGxlj7Y3X5xcW5Yk
 9NjUPVWn
 a/Rf3qGnGqWKgl7RFMfHYhSfikN2Z4hsyuwlWGgXdhPSuUyWwRsGaPLAvLlkqKB83i087TgxU7zTy59T/Nyfj2LXiUq3989rPSgzPegudlTa+qXg9Cbb5vuzlofJceiU5sgeXpklrE5ROxvAjZaFHKUkGClwXROnXFrIKNn6HHO7CVmHDbZaRiczPRLwMYE1zGCwWFhdco+pk7P+Ui29SYkjf7CxGhw391nD3UcprawiaX3C+e2nVrP3iBI/9f5hbopYYJVrdEAcYFGM0wbQXePhvduhon2pNDObYgSUVnL10DAWGf/tsS7rhPpyd9tMA61UHp73bH8iDoFgfqpTdmDfgSltP8+eCT49qxZBL82UGgS8Jlr593tZSnIsuVSU3YMAMG08s6HDfpcGc2pajEEf/kluPRy4UObYZcB7ZtCDsIyzBanVu22+q4wzibYX3PO+FP1CYxyEcmValcmvAYOLHVcs+doJGdaGeWugAKSaGvPStB/jOtdODJk304H3pZdaogQnL0O1/FV14NfMvbdcEVpA60+c2gqGC+I9YBCRo81bDa6mZSAy8n2F18uqXWmXLYzNEt0KcKdjwvWULyKWfAg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 11:33, Avi Kivity wrote:
> From: Avi Kivity <avi@scylladb.com>
> 
> Pageblocks handed to the page allocator with init_cma_reserved_pageblock()
> stay MIGRATE_CMA forever. KHO uses this for its bootmem areas, so that they
> only ever hold movable allocations, but it has no way to give that memory
> back for general use when kexec handover is not needed.
> 
> Add release_cma_pageblocks() to convert a MAX_ORDER_NR_PAGES aligned range
> of MIGRATE_CMA pageblocks back to MIGRATE_MOVABLE. Free pages are moved to
> the movable free lists and zone->cma_pages is adjusted; allocated pages
> stay in place and are freed as movable later.
> 
> Since free buddies can span several pageblocks, all pageblocks of a
> MAX_PAGE_ORDER chunk that belong to a zone are converted under a single
> hold of its zone->lock; buddies never straddle zones, so the lock is
> switched when the zone changes. Isolated pageblocks only get their
> migratetype updated: their free pages sit on the isolate free list and are
> moved to the new migratetype on unisolation. Offline pageblocks and
> pageblocks that straddle a zone boundary are skipped, and memory hotplug
> is held off while converting.
> 
> zone->cma_pages could only change during boot so far. Update it with
> WRITE_ONCE() and have auto_movable_stats_account_zone() read it once.
> 
> The range must not belong to a CMA area managed by mm/cma.c. The number
> of pages converted is returned, so that the caller can adjust
> totalcma_pages, which it accounted the range in.
> 
> Signed-off-by: Avi Kivity <avi@scylladb.com>
> ---
>  mm/memory_hotplug.c |  9 ++++--
>  mm/mm_init.h        |  2 ++
>  mm/page_alloc.c     | 92 +++++++++++++++++++++++++++++++++++++++++++++++++++++
>  3 files changed, 100 insertions(+), 3 deletions(-)
> 
> diff --git a/mm/memory_hotplug.c b/mm/memory_hotplug.c
> index b9f02bc6ed0d2..83266da20bd77 100644
> --- a/mm/memory_hotplug.c
> +++ b/mm/memory_hotplug.c
> @@ -788,14 +788,17 @@ static void auto_movable_stats_account_zone(struct auto_movable_stats *stats,
>  	} else {
>  		stats->kernel_early_pages += zone->present_early_pages;
>  #ifdef CONFIG_CMA
>  		/*
>  		 * CMA pages (never on hotplugged memory) behave like
> -		 * ZONE_MOVABLE.
> +		 * ZONE_MOVABLE. They can be released concurrently by
> +		 * release_cma_pageblocks(), so read them only once.
>  		 */
> -		stats->movable_pages += zone->cma_pages;
> -		stats->kernel_early_pages -= zone->cma_pages;
> +		unsigned long cma_pages = READ_ONCE(zone->cma_pages);
> +
> +		stats->movable_pages += cma_pages;
> +		stats->kernel_early_pages -= cma_pages;
>  #endif /* CONFIG_CMA */
>  	}
>  }
>  struct auto_movable_group_stats {
>  	unsigned long movable_pages;
> diff --git a/mm/mm_init.h b/mm/mm_init.h
> index 0034e37dbabd6..0be00150d261b 100644
> --- a/mm/mm_init.h
> +++ b/mm/mm_init.h
> @@ -40,10 +40,12 @@ struct zone *pfn_to_zone(unsigned long pfn, int nid);
>  void init_cma_reserved_pageblock(struct page *page);
>  #endif
>  
>  #ifdef CONFIG_CMA
>  void init_cma_pageblock(struct page *page);
> +unsigned long release_cma_pageblocks(unsigned long start_pfn,
> +				     unsigned long end_pfn);
>  #else
>  static inline void init_cma_pageblock(struct page *page)
>  {
>  }
>  #endif
> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index 2fef4092c913c..c6a500a2dc198 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c
> @@ -2050,10 +2050,102 @@ static int move_freepages_block(struct zone *zone, struct page *page,
>  
>  	return res;
>  
>  }
>  
> +#ifdef CONFIG_CMA
> +/**
> + * release_cma_pageblocks - convert MIGRATE_CMA pageblocks to MIGRATE_MOVABLE
> + * @start_pfn: first pfn of the range, aligned to MAX_ORDER_NR_PAGES
> + * @end_pfn: end of the range (exclusive), aligned to MAX_ORDER_NR_PAGES
> + *
> + * Hand pageblocks set up with init_cma_reserved_pageblock() back to the
> + * page allocator for general use. Free pages are moved to the movable free
> + * lists; allocated pages stay where they are and will be freed as movable.
> + * Pageblocks that are not MIGRATE_CMA, not online, or that straddle a zone
> + * boundary are skipped.
> + *
> + * The range must not belong to a CMA area managed by mm/cma.c. Adjusting
> + * totalcma_pages is left to the caller.
> + *
> + * Return: the number of pages whose pageblocks were converted.
> + */
> +unsigned long release_cma_pageblocks(unsigned long start_pfn,
> +				     unsigned long end_pfn)
> +{
> +	unsigned long chunk, pfn, flags, released = 0;
> +	struct zone *zone = NULL;
> +	int new_mt;
> +
> +	if (WARN_ON_ONCE(!IS_ALIGNED(start_pfn | end_pfn, MAX_ORDER_NR_PAGES)))
> +		return 0;
> +
> +	get_online_mems();
> +	/* Read under mem_hotplug_lock, which build_all_zonelists() runs under. */
> +	new_mt = page_group_by_mobility_disabled ? MIGRATE_UNMOVABLE :
> +						   MIGRATE_MOVABLE;
> +	/*
> +	 * Free buddies can span several pageblocks up to MAX_PAGE_ORDER, so
> +	 * convert all pageblocks of a MAX_PAGE_ORDER chunk that belong to a
> +	 * zone under a single hold of its zone->lock, to never expose a buddy
> +	 * that straddles pageblocks of different migratetypes. Buddies never
> +	 * straddle zones, so the lock can be switched when the zone changes.
> +	 */
> +	for (chunk = start_pfn; chunk < end_pfn; chunk += MAX_ORDER_NR_PAGES) {
> +		for (pfn = chunk; pfn < chunk + MAX_ORDER_NR_PAGES;
> +		     pfn += pageblock_nr_pages) {
> +			struct page *page = pfn_to_online_page(pfn);
> +
> +			if (!page)
> +				continue;
> +
> +			if (page_zone(page) != zone) {
> +				if (zone)
> +					spin_unlock_irqrestore(&zone->lock, flags);
> +				zone = page_zone(page);
> +				spin_lock_irqsave(&zone->lock, flags);
> +			}
> +
> +			if (__get_pfnblock_flags_mask(page, pfn,
> +					PAGEBLOCK_MIGRATETYPE_MASK) != MIGRATE_CMA)
> +				continue;
> +			/*
> +			 * Only zone->lock of the pageblock's first page is held;
> +			 * leave a pageblock that straddles into another zone as
> +			 * it is, like move_freepages_block() would.
> +			 */
> +			if (!zone_spans_pfn(zone, pageblock_end_pfn(pfn) - 1))
> +				continue;
> +
> +			if (get_pageblock_isolate(page)) {
> +				/*
> +				 * Free pages sit on the isolate free list and
> +				 * will be moved to the pageblock's (new)
> +				 * migratetype on unisolation.
> +				 */
> +				__set_pfnblock_flags_mask(page, pfn, new_mt,
> +						PAGEBLOCK_MIGRATETYPE_MASK);
> +			} else if (WARN_ON_ONCE(move_freepages_block(zone, page,
> +						MIGRATE_CMA, new_mt) < 0)) {
> +				continue;
> +			}
> +			WRITE_ONCE(zone->cma_pages,
> +				   zone->cma_pages - pageblock_nr_pages);
> +			released += pageblock_nr_pages;
> +		}
> +		if (zone) {
> +			spin_unlock_irqrestore(&zone->lock, flags);
> +			zone = NULL;
> +		}
> +		cond_resched();
> +	}
> +	put_online_mems();
> +
> +	return released;
> +}
> +#endif /* CONFIG_CMA */

I'm sorry, but I will push back against any kho things that affect core-mm in
ugly ways.

This is one of them.

-- 
Cheers,

David

