Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D26A2606A684
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 08:43:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ia9eooN6
Received: by kanga.kvack.org (Postfix)
	id 05B8E6B05B0; Wed,  9 Dec 2026 03:43:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F27656B05B1; Wed,  9 Dec 2026 03:43:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DEE786B05B2; Wed,  9 Dec 2026 03:43:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id BF8296B05B0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 03:43:28 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 3A557120331
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 08:43:28 +0000 (UTC)
X-FDA: 85523805696.13.827A0F0
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf02.hostedemail.com (Postfix) with ESMTP id 85CE380011
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 08:43:26 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ia9eooN6;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of vbabka@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=vbabka@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796805806;
	b=iYRMcd4V4XRMDRGmQ1pQ+EPVI7t6PPN37rRGMWLkULHN5TaBbCNHBZtC4uowwcxqpmOeCP
	1cvOuK980uoovhPw8XPJTCbIXV3+sDG6Kg7RLjjD8cbbEupZ63pZPNPLIlpg7+/IEfu/C8
	rebEEPQQBvB6B4DPEnUXBVLm5JhXg+U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796805806;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7cMbLdW4J60mmbTPPj6eRwb3zvl2lyBq5TeTdeazM14=;
	b=JOsiKX63IMl1eAiGldxLWifGluJ3DApv9U4azToILrp+CKOfFRL1YpJiaIXMgiyRkYKIKl
	Knet5IafgX+vjFGEbHEUw410DTyZyZlugtaUeodnz4KnahprE8deT7owEArDc8/i8OH5m4
	8kfTQF3FUgpVhEpy0BjDiHkIzCMI0hA=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ia9eooN6;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of vbabka@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=vbabka@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8548F605F3;
	Wed,  9 Dec 2026 08:43:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FEF11F00A04;
	Wed,  9 Dec 2026 08:43:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796805805;
	bh=7cMbLdW4J60mmbTPPj6eRwb3zvl2lyBq5TeTdeazM14=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ia9eooN6OHf/+3gZRNC2ZagkeSeI/jwRhwOFW5AJ9KNQ7X17ee4iXJ/lP66tWTVTO
	 oWOAUWo9PVVvJN1hgzgMcxDkdhQkQk7i3FJReSzsoho1/VMrotOKhxBatxGHC5RJnn
	 q3RBImW/NtPTsry4Yi3wtCMfnVtn/IjlylDwg98hd0EvPlPMGlSC1eWYGCUe//Dswp
	 9absqk7nYBkw/8A2KJnlC4KPkNIqP0AHgJJ4GPeQtyOMO3r1VhrmNh3/OISm/wnhQl
	 1v2NvbqZSGe/baPxd7shTGrgNTLpvNx3Yh4GILozNlRihpqr5hpQgIcf0CKYIkF6ul
	 RcTTnXPuYnyCA==
Message-ID: <642d5255-78d0-48fd-9946-ab801315cccc@kernel.org>
Date: Wed, 9 Dec 2026 09:43:19 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/4] mm, page_alloc: honour defrag_mode in the bulk
 allocation
To: Alexander Lobakin <alobakin@pm.me>,
 Mel Gorman <mgorman@techsingularity.net>,
 "David Hildenbrand (Red Hat)" <david@kernel.org>,
 David Rientjes <rientjes@google.com>, Gregory Price <gourry@gourry.net>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Kefeng Wang <wangkefeng.wang@huawei.com>, Usama Arif <usamaarif642@gmail.com>
Cc: "Harry Yoo (Meta)" <harry@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 Sashiko <sashiko-bot@kernel.org>, Kiryl Shutsemau <kas@kernel.org>,
 Rik van Riel <riel@surriel.com>
References: <20261208-page_alloc-sashiko-fixes-v1-0-ee7f3bb197d4@kernel.org>
 <20261208-page_alloc-sashiko-fixes-v1-2-ee7f3bb197d4@kernel.org>
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Content-Language: en-US
In-Reply-To: <20261208-page_alloc-sashiko-fixes-v1-2-ee7f3bb197d4@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 85CE380011
X-Stat-Signature: 9o5k965g6rxkpq793jfsj78ae7wucodg
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796805806-158040
X-HE-Meta: U2FsdGVkX1/ByDIJN9cL7NL5wi3LFqCbtVN5k5fFLpLar7NoF1ReL4fdfPoPfUOcBaifCtnHZw5ozTV1QM5em4UZ2kWkNUt6AYx7P1DrUHdqqHqv2gMZD42TM52mwey/CMGe0R49RGT8jv+rLpjet5qnTdho5w2ag49Pa0h4AADz8NITCye1Sdu3FSOQTps89wv59fx9LTOuJLWxLR6MQz2rc43OpbU1KhajWm1HbHxUXJ9G8H/5eXqYMSpkNYxde5veXyjt81adtBi5aAH8prfJv7r7822bN+tmRvYqeZjW48PxFppdTMtxbG2foOd2hmh3EO91w+rNY8E5FzHCXR0DlNsewd1cXpz05IhfVrYIWiD2Rz2vbqDI/uVlwEHzlJ820fVqjBzBqBlwuk0Jq9hOFZgLWkdMTlMQgXDrp1PijEGXMegJCcjPaMc7fp7OXGn+jdLluoykd9qRreUXnInjrY+JiS5U7XV5krLxX0Lv0gf0NCEfSKH/zx4W1oswXp2h2AczaBeTkpEEpEcbAOiiCLk0TL/MKqfkeK8SyMDCWSj1Qb/4OFpQNCH0/kGEsOsaTyhQxF04pR/su3zisHSp8EUy/VBlroTtpNKYWMdQQRHx6u0B6dMJDLSpwHRpR9sfh2g79r2fqzhBcsVGJUP3n1xObCU3udMnchzEN7dy53JgM3Y0iTAsAMzZEckLhMn2rJIojxbR95636dboFs9Qqxc0Ks+Huu6smyvcFNqaxU/BZHP4d9GclYa1VLl/NxNH4B6pXe3f3h1QxqnbeoQjbgeGXdl721dTRxTgY8KSw8Ma2GV4KRRMvHpjCPJ4ZqE9pzYaN8ullkO6dScG/jD99aovtfVZslkIY/cK5JfuP+PqFqf6n4LkiL8B35LJ1vzmvU6k59g4o/QXKZ4ALkvPfZjxwhpKvly7kJy08mt1oC5wTSdT9+rXhpcC5kxlhgRZ1KZ+Z+QH1gBThSn
 YbXX/+ue
 4pNo7EOqf5rjKpFVy6edd8tsd2k59Ihok0tSJ1FA1Ew2805JqG3u3YATpFjdIg22aPDqgcTEV5lV/XvtVzuzB3afjjEx+8G4yzI+RcmR5k9bah87iDFbtCqyYCUJ1Zd+hKWDZ3vST27lAJho0KCQ97AE+cyqgIfKf7evw8hdav4IbsRH0KW/4DoKXJPDcauP302Tfoan8tPf5kItiHz38STnVpm43gIhpnWac3KDe5WWMz9WkkF8w2l0On3HWgzA7KPamnhQXy20tjO8zt5MJtNtj9UZtX8uxhNG12EpiS6QSsV5YqjVguvxiKa3KlpriHPTOd994nnwHnImJTweiOOk7BzIpv3ayUJBy6ko1XySo3k05SpYScR2/LCYHSn9x7ayWsPlWURsV2vlJSBmOcNKuhy2lwUAb6ZSiFBJWdmyUsq1oXAVnTonJpg+8PvtOmbxhKMQBGowYb8g/FGQHUGPFVRMo1qi7gAvmgR6riH+wHvCKkKBYNGiA9smm4rl+t7k5nzkyDYp3ulhOdOeDGj6pd2VDqdVnd/jZgpgG+qRs5hAGvkL7qZ7icz2K3r7s8QkzI/uly59rYHglSdn8SjPSLEw1A5ovtsbw2qCghwrcj7M=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hm I wanted to Cc the defrag_mode gang here, but forgot, so doing it now
at least.

On 12/8/26 7:12 PM, Vlastimil Babka (SUSE) wrote:
> Sashiko reports that alloc_pages_bulk_noprof() does not ever set
> ALLOC_NOFRAGMENT despite the comment saying that it can be set.
> The biggest impact of this omission is for the defrag_mode, but it can
> also lead to unintended ZONE_NORMAL fragmentation where the regular
> allocation would fall back to ZONE_DMA32 instead.
> 
> Thus add an alloc_flags_nofragment() call as in the non-bulk allocation.
> The downside might be worse performance of bulk allocations once
> pcplists are exhausted, but that's the intended tradeoff of
> fragmentation protection, especially with defrag_mode.
> 
> As a side-effect, ALLOC_KSWAPD will also be added, which may result in
> try_to_claim_block() setting ZONE_BOOSTED_WATERMARK. It's not wrong to
> do that.
> 
> Fixes: 387ba26fb1cb ("mm/page_alloc: add a bulk page allocator")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/bug/linux-fefe4798-e704-4f54-a5f3-bfa0da952689
> Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
> ---
>  mm/page_alloc.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index aa905f8e4889..79c236636ca7 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c
> @@ -5227,12 +5227,14 @@ unsigned long alloc_pages_bulk_noprof(gfp_t gfp, int preferred_nid,
>  		goto failed;
>  #endif
>  
> -	/* May set ALLOC_NOFRAGMENT, fragmentation will return 1 page. */
>  	gfp &= gfp_allowed_mask;
>  	gfp = current_gfp_context(gfp);
>  	if (!prepare_alloc_pages(gfp, 0, preferred_nid, nodemask, &ac, &gfp, &alloc_flags))
>  		goto out;
>  
> +	/* May set ALLOC_NOFRAGMENT, fragmentation will return 1 page. */
> +	alloc_flags |= alloc_flags_nofragment(zonelist_zone(ac.preferred_zoneref), gfp);
> +
>  	/* Find an allowed local zone that meets the low watermark. */
>  	z = ac.preferred_zoneref;
>  	for_next_zone_zonelist_nodemask(zone, z, ac.highest_zoneidx, ac.nodemask) {
> 


