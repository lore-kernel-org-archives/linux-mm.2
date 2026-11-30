Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8686F606A320
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 13:27:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YkH7jD/O
Received: by kanga.kvack.org (Postfix)
	id A1CA36B05B0; Mon, 30 Nov 2026 08:27:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9CDED6B05B3; Mon, 30 Nov 2026 08:27:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8E92D6B05B4; Mon, 30 Nov 2026 08:27:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 6F6E06B05B0
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 08:27:09 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 8AA411C40C6
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 13:27:08 +0000 (UTC)
X-FDA: 85491861336.01.A26BE59
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf16.hostedemail.com (Postfix) with ESMTP id E8D3E18000A
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 13:27:06 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="YkH7jD/O";
	spf=pass (imf16.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796045227;
	b=6+7eTRYUELmntfjfP3OyXVLs1R3HNfOkwTTycCxQ7D8ywGAi1akYJwDwEPm0uEn1x4op4S
	/ne38c9sL7Bw0gIo2ir2YzCohfAevArFUhgKR4blvZXUBl70I1Um4DHGWzHlV2GjDxfswr
	8PpcsD4THkDrGBKXTrZtGUb/ggiz158=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796045227;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cTHV2saN7uLld3h1c7S5YfHR901rXFMIgH7LHKkHmcM=;
	b=l2jZk9NlbCVeKKBd0C5HdFoZPPT8H7h570KTxdwwH7DIagcRxcxb6MKKGF6L+us6o6JHLw
	j53iYUlDE+JyoBDafnigAyN8akJGuLihfsr4WrixPffJnvJ39U/iFs86jJAandpVbHWXng
	/DEMR+Wkbx3yodGGY44GP04/PQzHYWg=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="YkH7jD/O";
	spf=pass (imf16.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5805560E60;
	Mon, 30 Nov 2026 13:27:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41E1E1F000C1;
	Mon, 30 Nov 2026 13:27:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796045224;
	bh=cTHV2saN7uLld3h1c7S5YfHR901rXFMIgH7LHKkHmcM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YkH7jD/O33RA6Xj6fF8uHseiX44nvR76XcqoZ99L2zwRcc2RB3gwnpsQesm8TofbJ
	 ZNcCKfwVYKrs0c9NK59bRRIzFymk1OdOUfEu7cMMoIlZmH4f6XDVAr2OoZWAqqIcJN
	 kqwQQB2PCpuJTngYiKvyS0lluL/7rbLoGj99qBPjxIqXAMScv5rxdHopSGV5jUyUvg
	 XNF/6KJJGTo2kK+1wFTuQF48fpzZ7xbfbXXQUQc4lXw7OcNWs8QHmfYdj6lAr1f3q8
	 TIwjGkGQYXajpzF44lTDGKWSbKxx1TpdU0eaFTRi0ju2N0EhZeZkpjZrUS81UMN2+B
	 QOx8QIGEDDpCw==
Date: Mon, 30 Nov 2026 13:27:02 +0000
From: Harry Yoo <harry@kernel.org>
To: Salvatore Dipietro <dipiets@amazon.it>
Cc: linux-kernel@vger.kernel.org, hch@infradead.org, abuehaze@amazon.com, 
	akpm@linux-foundation.org, alisaidi@amazon.com, blakgeof@amazon.com, brauner@kernel.org, 
	dgc@kernel.org, dipietro.salvatore@gmail.com, djwong@kernel.org, 
	hannes@cmpxchg.org, jackmanb@google.com, linux-fsdevel@vger.kernel.org, 
	linux-mm@kvack.org, linux-xfs@vger.kernel.org, mhocko@suse.com, 
	ritesh.list@gmail.com, rvvandan@amazon.com, stable@vger.kernel.org, surenb@google.com, 
	vbabka@kernel.org, willy@infradead.org, ziy@nvidia.com, 
	David Hildenbrand <david@redhat.com>, Christoph Hellwig <hch@lst.de>, Dmitry Ilvokhin <d@ilvokhin.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, usama.arif@linux.dev, kas@kernel.org
Subject: Re: [PATCH v6] mm/page_alloc: avoid direct reclaim and compaction
 for costly __GFP_NORETRY allocations
Message-ID: <aw12ZA6QugnWNSnX@thinkstation>
References: <20261001082152.2879289-1-dipiets@amazon.it>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261001082152.2879289-1-dipiets@amazon.it>
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: E8D3E18000A
X-Stat-Signature: t7pzdzsc6s9manpzus9rjjtxttbpb5jc
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796045226-341689
X-HE-Meta: U2FsdGVkX1/RwywS5bYkpLpQXw1gZd8qXOTtduo9vDFZHCPO594LNvwzDVhtUf24RRFsdTAz717jMTI9byaxzTf84aSVP9Y2dLXJnoEPpReSAralnMqTe3RgoswTuHI9DAVlX10FcOjm0R3OO0LVPa41O4OUw/Xx4buA2yHWAqyOeJWK659yYMRPADQ3qqTVO8kU+8CC3Ym8roAAZrKIpvRJmjkKHohDuZop2Txiqb3dRTgHGk5GF31qNGkI9RpdiroXZAp9An5oOpIntuJIw+mQQCGvfohqA7J4eTQp0FH4bobMCdRu/BjKKygn14no81fhQvenbIho1ast/dAg/ZVPfieXn9C671EfDvqkRCMCJGNxouhuRsyBRdGLkPvGrVqUB1aV0ylTKPJ0hPQaiRMhwdkW6W97OGa+LDHzKqXs5OlmIxXT/emfSBIRrf4M8zzCiakTqrICIIXVpkoV3megskgC/lAOMa7WbaZMi+VqPbnmd2KzLTcg1iGTbFluLFXU4S9cJSpS3VVtM4D2pPqgsOxK6asDv2D5BBnGtYUem3gscfe7q/lxu7WXNnPW4y5fvIemwJlEtS7VpUkIBFrU2/anaIAFkPnhiM4iSHMg1nzZgGzp/QuE5xhgVClE7gFoF/K52SJdTKgNOwDJmpyZqgPEw9YmFKggMfQY+XqJ8h2FY1mBKjIfMxl/XUwqwLtdvgKYMRgfhNIrgsvRaHH87ssGJAa48DV5zLiwojoT0iWs9j1BJS52FKdU1FILXfD7olt3Ppr3wUueixU5Iq46hmS6DZP9IwtNfEk94VjJ1LXC+K8O4+Vtm8MBPCI5FWoBayhu4fSu0ok2G3/5KiRu8u6tehyAve23TlmxfpTFecMQHnFy+V+w99a5rTNzZ7Cpw7Tlqz43OiB26tJuaEoUzVLVhS4ZdV0/r4NTBNNOZUIZ03L9AUVMBpyK3Sd+d3N/OsOPvQg7J4lNHT3
 DHILJTun
 +kq9BzVmd6d+/r3dEuwIFG5crajAOFMcNGWx90r08Eo0TbMYy+wTyWyb6LgCLUs4QiKcAD34AlVJYJ9Eg8uwozqOOMwVJ4OEb2xST0R/l4yBaLttBja7zUS+g5AWtl1MPUBXZ2KraC/HYtZhhJaEHzoGOjg+792oF4OlrQa90jRciksBrHYKpnHhNotaYsA63kSPZBLAKGhuUL/nQNIR3nkAcW8tVJy9De5GbEmKoES3rDg4xt4usxTlxbpmmH42/TC++7y+93GNkFE8cvEc2lckEtmgLQ2Na8jIqwGLHrudFXEABGYBL47oDGSAD9cn1E4TgeXKiq9wVEBROMrAgsep46RoMTa2MGHvF7YK8cLTljroEGsD3/oycJpX0hhHsMHvmCez1BcvxJy0A+BUDNUBSZaQPns0MjaS7JwbYmKtlZ0efRgmEIXvBdYiYOMul92sOBkpqypzt9N4kJ8K6EnHZBZyQD/QFpnznvzD8jVHp4LuwBj1nkFZrw9l88sUJCuhX4hsJp7c4MafiXGpBvPcCaVpzwO36PW8ut1vxHdejyErmHsSQKtudCdBgCOWaQCpKUdEsNVQP2Szb+eDj2/JsYeradefzfkWMUCbZgyfWAY+Nl2zgQtV3phFRnVOlOtfYS7ASyNxkiyq8z4xmLMlhNWrOur0oNYH3V8Ou7DGTBtGzL9UUwUk0sbw+IZFrSGF+fOV58u/+bLxXx2WQL9rqZ/igdDPMBYiDx/HxXUHtHGAKhDw+d+V9d768jDHOwkd1clFuwusXL3VDZ9FvwIq9Ft8hj9vlNwZWokBrjpbI9IfQMoSPiVQkGoy3Y/yosCVopAmWYGIQLymGf8KAnQnsIv2ODukYNDwEvldrLyK9PSiVHSRmwivJ6lcPAEQH2vcMG6e6V3Rtn5jzfJlvnatmVksYq6OJ+SoSmOEeCrue/RkdMu9A/yp2/NYEaxirGjOHDDTrhmWTNxP1ok0l1cmQFXnl
 qyqQfgoO
 K5bIsiDWUmO1K00xQae5qH0b7G382o307nYcH/9Pe/q6TPazAQspXpQ1dq3Zq5VX
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Oct 01, 2026 at 08:21:51AM +0000, Salvatore Dipietro wrote:
> Commit 5d8edfb900d5 ("iomap: Copy larger chunks from userspace")
> introduced high-order folio allocations in the iomap buffered write
> path.  When memory is fragmented, each failed costly-order allocation
> enters __alloc_pages_slowpath() which runs direct reclaim, direct
> compaction and drain_all_pages(), causing a 0.38x throughput drop on
> PostgreSQL pgbench (simple-update) with 1024 clients on a 96-vCPU arm64
> system.
> 
> The root issue is that direct reclaim and direct compaction are too
> expensive for hot allocation paths that have fallbacks to smaller
> allocations.  __filemap_get_folio_mpol() already marks higher-order
> allocations with __GFP_NORETRY | __GFP_NOWARN, signalling that the
> caller can handle failure.  However, the page allocator still enters the
> full blocking slowpath for costly orders with __GFP_NORETRY, which is
> unnecessarily aggressive when the caller will simply retry at a lower
> order.
> 
> For costly-order allocations with __GFP_NORETRY, clear
> __GFP_DIRECT_RECLAIM at the very start of the slowpath, before
> can_direct_reclaim, can_compact and the nofail checks are evaluated.
> This makes the entire slowpath treat the request as non-blocking: no
> direct reclaim, no direct compaction and no drain_all_pages() IPI
> across every CPU.  Reclaim and compaction move to the background
> instead: kswapd is still woken for reclaim, and it wakes kcompactd for
> defragmentation.  The system keeps its long-term health while the
> latency-critical direct allocation path no longer stalls.
> 
> Allocations that also request __GFP_THISNODE are exempted.  That flag
> pairing identifies the local-node-first THP attempt issued by
> alloc_pages_mpol() (mempolicy.c), which relies on direct compaction to
> form transparent huge pages.
> 
> Clearing __GFP_DIRECT_RECLAIM makes these allocations reach the
> !can_direct_reclaim bailout, which since commit 4c0ed883e051
> ("mm/page_alloc: fix defrag_mode for non-reclaimable allocations") drops
> ALLOC_NOFRAGMENT and retries instead of failing when defrag_mode is on.
> With vm.defrag_mode=1 a __GFP_NORETRY allocation could therefore succeed
> by fragmenting another migratetype's pageblock.  That is the wrong trade
> for a caller that has already communicated it can handle failure and has
> a cheap lower-order fallback, so exclude __GFP_NORETRY from the
> relaxation.  The exclusion is not restricted to costly orders: any
> __GFP_NORETRY caller has said it can cope with failure, so failing is
> preferable to fragmenting for all of them.
> 
> Test environment:
>   Hardware:  AWS EC2 m8g.24xlarge (96 vCPU, arm64)
>              12x 1TB IO2 32000 IOPS RAID0 XFS
>   OS:        AL2023
>   Kernel:    v7.3-rc1
>   Database:  PostgreSQL 18.4
>   Workload:  pgbench simple-update, 1024 clients, 96 threads, 1200s
> 
> Results (average of 3 runs, TPS):
> 
>   Config                                       Avg TPS   % vs baseline
>   v7.3-rc1 baseline (vm.defrag_mode=0)          58,602               -
>   v7.3-rc1 + this patch (vm.defrag_mode=0)     157,246         +168.3%
>   v7.3-rc1 baseline (vm.defrag_mode=1)         109,012               -
>   v7.3-rc1 + this patch (vm.defrag_mode=1)     157,778          +44.7%
> 
> Link: https://lore.kernel.org/all/20260403193535.9970-1-dipiets@amazon.it/T/#t [v1]
> Link: https://lore.kernel.org/linux-mm/20260420161404.642-1-dipiets@amazon.it/T/#u [v2]
> Link: https://lore.kernel.org/all/20260710143437.12379-1-dipiets@amazon.it/T/#u [v3]
> Link: https://lore.kernel.org/all/20260904115629.3993331-1-dipiets@amazon.it/T/#u [v4]
> Link: https://lore.kernel.org/all/20260911142102.2294202-1-dipiets@amazon.it/T/#u [v5]
> Fixes: 5d8edfb900d5 ("iomap: Copy larger chunks from userspace")
> Cc: stable@vger.kernel.org
> Cc: Andrew Morton <akpm@linux-foundation.org>
> Cc: Vlastimil Babka <vbabka@kernel.org>
> Cc: David Hildenbrand <david@redhat.com>
> Cc: Michal Hocko <mhocko@suse.com>
> Cc: Johannes Weiner <hannes@cmpxchg.org>
> Cc: Matthew Wilcox <willy@infradead.org>
> Cc: Christoph Hellwig <hch@lst.de>
> Cc: Dave Chinner <dgc@kernel.org>
> Cc: Ritesh Harjani <ritesh.list@gmail.com>
> Cc: Zi Yan <ziy@nvidia.com>
> Cc: Dmitry Ilvokhin <d@ilvokhin.com>
> Cc: linux-mm@kvack.org
> Cc: linux-fsdevel@vger.kernel.org
> Cc: linux-xfs@vger.kernel.org
> Cc: linux-kernel@vger.kernel.org
> Acked-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
> Acked-by: Zi Yan <ziy@nvidia.com>
> Reviewed-by: Johannes Weiner <hannes@cmpxchg.org>
> Reviewed-by: Christoph Hellwig <hch@lst.de>
> Signed-off-by: Salvatore Dipietro <dipiets@amazon.it>
> ---

Hi, just wondering...

>  mm/page_alloc.c | 21 ++++++++++++++++++---
>  1 file changed, 18 insertions(+), 3 deletions(-)
> 
> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index 12fac9084c48..64d09964ca77 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c
> @@ -4784,10 +4784,10 @@ static inline struct page *
>  __alloc_pages_slowpath(gfp_t gfp_mask, unsigned int order,
>  						struct alloc_context *ac)
>  {
> -	bool can_direct_reclaim = gfp_mask & __GFP_DIRECT_RECLAIM;
> -	bool can_compact = can_direct_reclaim && gfp_compaction_allowed(gfp_mask);
> -	bool nofail = gfp_mask & __GFP_NOFAIL;
>  	const bool costly_order = order > PAGE_ALLOC_COSTLY_ORDER;
> +	bool can_direct_reclaim;
> +	bool can_compact;
> +	bool nofail;
>  	struct page *page = NULL;
>  	unsigned int alloc_flags;
>  	unsigned long did_some_progress;
> @@ -4802,6 +4802,18 @@ __alloc_pages_slowpath(gfp_t gfp_mask, unsigned int order,
>  	bool can_retry_reserves = true;
>  	unsigned long alloc_start_time = jiffies;
>  
> +	/*
> +	 * Costly __GFP_NORETRY callers have a cheap fallback, so don't stall
> +	 * them in reclaim or compaction. __GFP_THISNODE callers are exempt.
> +	 */
> +	if (costly_order && (gfp_mask & __GFP_NORETRY) &&
> +	    !(gfp_mask & __GFP_THISNODE))
> +		gfp_mask &= ~__GFP_DIRECT_RECLAIM;

Does this apply when the order is not costly but reclaim_compact_order
is promoted to a costly order by defrag_mode?

> +	can_direct_reclaim = gfp_mask & __GFP_DIRECT_RECLAIM;
> +	can_compact = can_direct_reclaim && gfp_compaction_allowed(gfp_mask);
> +	nofail = gfp_mask & __GFP_NOFAIL;
> +
>  	if (unlikely(nofail)) {
>  		/*
>  		 * Also we don't support __GFP_NOFAIL without __GFP_DIRECT_RECLAIM,
> @@ -4918,8 +4930,11 @@ __alloc_pages_slowpath(gfp_t gfp_mask, unsigned int order,
>  		 * Reclaim/compaction cannot run, so defrag_mode's strategy
>  		 * of enforcing ALLOC_NOFRAGMENT cannot be fulfilled. Allow
>  		 * fallbacks rather than failing the allocation outright.
> +		 * Not for __GFP_NORETRY: those have a cheap lower order
> +		 * fallback, so failing beats fragmenting.
>  		 */
>  		if (defrag_mode && (alloc_flags & ALLOC_NOFRAGMENT) &&
> +		    !(gfp_mask & __GFP_NORETRY) &&
>  		    (gfp_mask & __GFP_KSWAPD_RECLAIM)) {
>  			alloc_flags &= ~ALLOC_NOFRAGMENT;
>  			goto retry;
> 
> base-commit: cee9395acd8043be0644b25c34bfa86623f2b935
> -- 

-- 
Cheers,
Harry / Hyeonggon

