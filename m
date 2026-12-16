Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9171F606A324
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 21:13:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=UbLCJctC
Received: by kanga.kvack.org (Postfix)
	id AE3356B05B5; Wed, 16 Dec 2026 16:13:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ABB976B05B6; Wed, 16 Dec 2026 16:13:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9D1A86B05B7; Wed, 16 Dec 2026 16:13:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6B8B56B05B5
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:13:40 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 66C9D140972
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 21:13:38 +0000 (UTC)
X-FDA: 85551097716.29.DF14B16
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	by imf17.hostedemail.com (Postfix) with ESMTP id 85E6F40013
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 21:13:36 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=igalia.com header.s=20170329 header.b=UbLCJctC;
	dmarc=pass (policy=none) header.from=igalia.com;
	spf=pass (imf17.hostedemail.com: domain of cascardo@igalia.com designates 213.97.179.56 as permitted sender) smtp.mailfrom=cascardo@igalia.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797455617;
	b=DjKh47HxVbcbgQqsR/2vod1AvWDK2tI7BJFlRsfNRExAjbbUua1nsMstLg/XaG7v3wUROU
	qrorekDmu5CMg8VnzbcgLySTtLx6hYI8zWbI6AkSHCnwBkh+PDmHVwGKYO+ERgJBk/ta5b
	BQ0skYRbmDWvbQd+WEuFRUo7KHAGt1Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797455617;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7dXueeds0U4sy5ulhi5PZsotHBGQR0bu6GcuFv1MPlA=;
	b=V0P1XADqAX9zJGmtSYNIi4IwV3YLswurY0h7Qlpxad1ffToLh9+AUp/rXhkSt8DAY1jFax
	upKlc/wsb5PluH+9Ph3uaew7IbMWh4ur/j9YgA2+15YtdA+S5Ju7Ncje1QwSFOAynjN1nn
	q6ey+LLknf6nLRYHstk5qosNjsMf5OQ=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=igalia.com header.s=20170329 header.b=UbLCJctC;
	dmarc=pass (policy=none) header.from=igalia.com;
	spf=pass (imf17.hostedemail.com: domain of cascardo@igalia.com designates 213.97.179.56 as permitted sender) smtp.mailfrom=cascardo@igalia.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Type:MIME-Version:Message-ID:Subject:Cc:To:From:Date:
	From:Reply-To; bh=7dXueeds0U4sy5ulhi5PZsotHBGQR0bu6GcuFv1MPlA=; t=1797455616;
	x=2112815616; b=UbLCJctCQ9nHZUezZdFOvkxBgd3w/bygiiEKX09HO7zTEHRO4bPHJrFYl99m2
	IFyIH0vLPHJAgWfV3LD05e8ELWGgRgrsY2dOtc0ZILOPmE5Vva5+O3MJv8Z+Zsex9U66UAKJiYoeh
	Xey/9Y8GF+MWi3Bp9mmGguAYu8k4z0sh4P/nLByim9De+9qUYfCv1NOw0OwA22Xm8CWCt6JYBic7n
	lgFdlpJkax5bVzwpna14UE2afEd1pjga8gJljxccWMnG54i7Giqv5zStE0mi/hpYjfWdWjjukYVv+
	oDe3LBaJ5yLsOFhVAmayGh0eCVOM3Dc7DI8OKWlsE5DETJaX/w==;
Received: from 179-125-72-1-dinamico.pombonet.net.br ([179.125.72.1] helo=quatroqueijos.cascardo.eti.br)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <cascardo@igalia.com>)
	id 1xdwJY-000000071Kb-0fhW;
	Wed, 16 Dec 2026 22:13:32 +0100
Date: Wed, 16 Dec 2026 18:13:22 -0300
From: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
To: kasong@tencent.com
Cc: linux-mm@kvack.org, David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Matthew Wilcox <willy@infradead.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Zi Yan <ziy@nvidia.com>, Nico Pache <nico.pache@linux.dev>,
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
	Lance Yang <lance.yang@linux.dev>,
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH RFC 7/8] mm/huge_memory: walk the after-split anon folios
 in reverse order
Message-ID: <ayL-8uYp7GEgUpL_@quatroqueijos.cascardo.eti.br>
References: <20261114-swap-thp-split-v1-0-dfa8d4fa448d@tencent.com>
 <20261114-swap-thp-split-v1-7-dfa8d4fa448d@tencent.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261114-swap-thp-split-v1-7-dfa8d4fa448d@tencent.com>
X-Stat-Signature: 3abyygwz69pc3ucrt3uyibag6soznpha
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 85E6F40013
X-HE-Tag: 1797455616-253949
X-HE-Meta: U2FsdGVkX1++wOMGO7Q8JDIKPaBiBqeCUWxz7b57KDzv4KxjtkbLP0gcOE4kGQaYWkxbWPBnvqroCPZmS4Vh3asUs00Tjo3Md0c7xlTjoKLiHXnOL5dH5ipn2xqeD19YT/7A73tWD44mz7gYtXWCWkmk7M8BLhFAUNMH3YypGGQRJd+UCwrFjI4yKFXLWor/yrdGobGmCOh+l0fa++cdsqP98l3HEcKmOzJbu3SG5qQc/r0nu56ZvYOnLR072Zrj2AwYtvi+o4yNxiFgugWZUg8DMvF6vcmFYljTiae5q9HGD8Hp+sE+aZkhwSW8Db5N6tcDbp65UrMAWpUPhDpHX9Z9ksWE0a6Ftkw1KIrinl88cz7cqFIAz+9hHX9nyLEi1RPmRThUUc2sLAjMNzCLdPArcPyWcw9NpvXA7i24zj18x8XZGertGnzYu4wOkYeYHMG3Q36+CLRtX2gvGdJUOczvus68Pl+ltjYsFdTEHTMkYRw00dBOJ4OnMT2/5z444JqPrEg+RgGsv1xONJSK246FKBrmuvfzDGUX3NRLsLpSTz1khZMsRJIdQgkP29qOnrSx0ZSZ6sycHCCRFglIhnKj5YwChEXEzoIe/R9CWxsEp/wfFX2IfwFWvRcqnegkoyfZXRX11qzjy9aULq9bYejGPst6R+LFct4zwAnPSh7Xw6Cn/rC49v8k2uPBZb4J1rQyIQliyq8HaZzO7cNaotiqIdYkCm7yNzxvV3vmRgC7v9VAiKBQmD4U+VM1pCWQMbUI5ea1TRnRG8rGLOTS1EGVJhappT5RHyAE1Zq9SeVQ2YqScZhyswOpDSJ7voKuK/o8EXgnVM1/1HeIKkb1wnlld7ZEYH7q8QbLw96YcKMynVFPJnFEK/4aYvt+1YZMO65hEhXvuQD/OVVkDFKfPcdIoE1zUh6R2630JdfPW5EL7o/eMqWqwnaCG7owYkcILyz83fUinsq1O0HtOJg
 xPJ24cxS
 EkvRiaVhgJFORoCiTgaqOuDtvvJRwQOwYS36RBnYMe1flUbxu4aSsN5c/WW2/uvol9PBlFcEcCodWSWoephd21LwnU7EyJdGuonxips4IZuXGHYROIuo/HJjyd33BGDtdGpDdjt9gcFt4b7+vPTGww8o08dhsXwL4upmoH6/QkHRTuAEyCnCOAkmUEjZAluEIwFwSk3lyMbmcgMxFi2OgPGNQ+UbhTcBYyT0tWzB+0LbZkLg2e7+wIcJGi3QefIiAT/j4iFuFixJB1XHE0Ergpz0t6WUyJwkfqd+goS9hS+htWDQCKTE++7FDceC1d4upjDzYaWaM2TokAsR0JH9cedts46u9DGQ5L27DBu3QyaTzt7s0h3P+Hs41/lzrtMk+DQnTvnSXLNvDuVHOhQwCcc9BqGxOSGrYecwk25jboVFir6MLdgRbvEB9nBp4ahG5zHm6C915ofjoHKZqnBZsQ6tVvBxlJPIit2aNlTIN/3m7jvdaz47SOt78AD74gJdNNkZQz7g5tbA0pE4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Nov 14, 2026 at 05:26:23AM +0800, Kairui Song via B4 Relay wrote:
> From: Kairui Song <kasong@tencent.com>
> 
> Just like the file folio, walk the after-split range with folio_prev()
> so the pieces are queued in ascending reclaim order where the forward
> walk left them descending, and the cached "next" goes away. All of its
> users either expects an ascending or do not care.
> 
> Signed-off-by: Kairui Song <kasong@tencent.com>

As I was working on reproducers for [1], I noticed split folios being
swapped out-of-order.

            swap-43      [000] .....    18.058584: mm_vmscan_write_folio: page=(ptrval) pfn=0x3000 flags=RECLAIM_WB_ANON|RECLAIM_WB_ASYNC
            swap-43      [000] .....    18.058587: mm_vmscan_write_folio: page=(ptrval) pfn=0x31ff flags=RECLAIM_WB_ANON|RECLAIM_WB_ASYNC
            swap-43      [000] .....    18.058589: mm_vmscan_write_folio: page=(ptrval) pfn=0x31fe flags=RECLAIM_WB_ANON|RECLAIM_WB_ASYNC
            swap-43      [000] .....    18.058591: mm_vmscan_write_folio: page=(ptrval) pfn=0x31fd flags=RECLAIM_WB_ANON|RECLAIM_WB_ASYNC
            [...]
            swap-43      [000] .....    18.059590: mm_vmscan_write_folio: page=(ptrval) pfn=0x3003 flags=RECLAIM_WB_ANON|RECLAIM_WB_ASYNC
            swap-43      [000] .....    18.059592: mm_vmscan_write_folio: page=(ptrval) pfn=0x3002 flags=RECLAIM_WB_ANON|RECLAIM_WB_ASYNC
            swap-43      [000] .....    18.059593: mm_vmscan_write_folio: page=(ptrval) pfn=0x3001 flags=RECLAIM_WB_ANON|RECLAIM_WB_ASYNC

I was working on a fix for that, and was pointed out at this work. So I tested
patches 1 and 7 (this one), and got a similar result as the fix I was working on:

            swap-42      [000] .....    15.066417: mm_vmscan_write_folio: page=(ptrval) pfn=0x3000 flags=RECLAIM_WB_ANON|RECLAIM_WB_ASYNC
            swap-42      [000] .....    15.066420: mm_vmscan_write_folio: page=(ptrval) pfn=0x3001 flags=RECLAIM_WB_ANON|RECLAIM_WB_ASYNC
            swap-42      [000] .....    15.066421: mm_vmscan_write_folio: page=(ptrval) pfn=0x3002 flags=RECLAIM_WB_ANON|RECLAIM_WB_ASYNC
            swap-42      [000] .....    15.066423: mm_vmscan_write_folio: page=(ptrval) pfn=0x3003 flags=RECLAIM_WB_ANON|RECLAIM_WB_ASYNC
            [...]
            swap-42      [000] .....    15.067372: mm_vmscan_write_folio: page=(ptrval) pfn=0x31fd flags=RECLAIM_WB_ANON|RECLAIM_WB_ASYNC                                                                                       swap-42      [000] .....    15.067374: mm_vmscan_write_folio: page=(ptrval) pfn=0x31fe flags=RECLAIM_WB_ANON|RECLAIM_WB_ASYNC
            swap-42      [000] .....    15.067375: mm_vmscan_write_folio: page=(ptrval) pfn=0x31ff flags=RECLAIM_WB_ANON|RECLAIM_WB_ASYNC

With that, you can add:

Tested-by: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>

Feel free to use these results in the commit message, if you find them
appropriate.

By the way, this happens on 32-bit x86 as that has no THP_SWAP support, but
I suspect it would happen whenever swap is fragmented enough to not be able
to allocate room for the full large folio.

Regards.
Cascardo.

[1] https://lore.kernel.org/linux-mm/20261209-mthp_orders_below_swapfile_cluster-v1-0-09af9127b2fd@igalia.com/

> ---
>  mm/huge_memory.c | 18 +++++++++---------
>  1 file changed, 9 insertions(+), 9 deletions(-)
> 
> diff --git a/mm/huge_memory.c b/mm/huge_memory.c
> index e16b93318613..2ff201a5e5f3 100644
> --- a/mm/huge_memory.c
> +++ b/mm/huge_memory.c
> @@ -4076,7 +4076,7 @@ static int __folio_freeze_split_anon(struct folio *folio,
>  	struct folio *end_folio = folio_next(folio);
>  	struct swap_cluster_info *ci = NULL;
>  	const int old_order = folio_order(folio);
> -	struct folio *new_folio, *next;
> +	struct folio *new_folio;
>  	struct anon_vma *anon_vma = NULL;
>  	enum ttu_flags ttu_flags = 0;
>  	struct lruvec *lruvec;
> @@ -4137,15 +4137,15 @@ static int __folio_freeze_split_anon(struct folio *folio,
>  	ret = __split_frozen_folio(folio, new_order, split_at, NULL, split_type);
>  
>  	/*
> -	 * Unfreeze the after-split folios and put them back to the right
> -	 * place. Keep the head @folio frozen until the end: sub entries
> -	 * in swap cache must be updated first, so a concurrent
> -	 * swap_cache_get_folio() cannot return the head folio for a sub
> -	 * entry (folio_try_get() will fail on the head @folio until unfreeze).
> +	 * Unfreeze the after-split folios and put them back, keeping @folio
> +	 * frozen until every sub entry in the swap cache is repointed, so
> +	 * that a racing swap_cache_get_folio() cannot folio_try_get() the
> +	 * head.  Backward is also the reclaim order: the pieces queue just
> +	 * before @folio on the LRU, or at the tail of @list, both drained
> +	 * from the tail.
>  	 */
> -	for (new_folio = folio_next(folio); new_folio != end_folio;
> -	     new_folio = next) {
> -		next = folio_next(new_folio);
> +	for (new_folio = folio_prev(end_folio); new_folio != folio;
> +	     new_folio = folio_prev(new_folio)) {
>  		zone_device_private_split_cb(folio, new_folio);
>  		folio_ref_unfreeze(new_folio,
>  				   folio_swapcache_ref_count(new_folio) + 1);
> 
> -- 
> 2.56.1
> 
> 
> 

