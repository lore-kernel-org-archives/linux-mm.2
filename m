Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3A212606A331
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 16:49:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hzRRWFi+
Received: by kanga.kvack.org (Postfix)
	id 194926B08C9; Thu, 10 Dec 2026 11:49:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 145446B08CB; Thu, 10 Dec 2026 11:49:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 05AB16B08CC; Thu, 10 Dec 2026 11:49:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D5D956B08C9
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:49:13 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 51110807CD
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 16:49:13 +0000 (UTC)
X-FDA: 85528658586.17.5A5F0E6
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id 82410180014
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 16:49:11 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hzRRWFi+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796921351;
	b=LhhD6dejDgN1cuRb2CtuZTR4/4Mz7yH7FvUkzODMWYvT8duI9jeyPiRqw6vMqZDXSC/viv
	GnLnTvN5IRWm+0tvOY4suyF2KdzLuZi3GYNdPZtHPxSbpIXq+utQXyFAZOUi72vyIP19oN
	qqdCFRzpEC4WqjFPqpIXNwCk9i4ZlIE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796921351;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LS7FYOQrB8cw6LnvLPdsBShNDd2NPCPfk0bMWZWq28w=;
	b=sM73kQB0rsKw+ZLUJprU+K/nL6dW/PIA6aXGbzWgVnmuJkGM3Dx1qC5NDu/W5LA9gnKXlP
	jkuPCQ6my0Tt3i9QxIIewgAHB/CjTHC4sfEE91LAujjB99HPRjMhmsmdeae3u+OM1kymgH
	tcluil2IxwiPO7RaymumDnqx0sefXkI=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hzRRWFi+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B46FD45AE7;
	Thu, 10 Dec 2026 16:49:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 313121F0092B;
	Thu, 10 Dec 2026 16:49:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796921350;
	bh=LS7FYOQrB8cw6LnvLPdsBShNDd2NPCPfk0bMWZWq28w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hzRRWFi+do/oZOXFH9BrqWKZFNxbwt/sg1NS0HQPW6RONAIYdgcGIWP1hgiZV9xJn
	 mfagSEO+sAxI2P05c7DNlrH6eMCm/6U+mY7A12ug6XdsJb4OlGYwxVhfZ+0gRVBlA1
	 1iZWFo0/U/yRls2Qg4Yr42m/jcjGVMFDsjG5eABf0VDDPvqyczlaNHyj/nr8HrDB5x
	 8JoSIioctMRutm1NhCIhIILKtXHSvaJXyum9oDRfUKqHEjMGx4bDMKBLTWKIB5iTuQ
	 4A0RYo+rj5v92D9m8+Cwm9DGw+bMoo3K03Wm4k3cDioy1TFT6QgNmoXMyn9cogMWIF
	 WWzp30D7uKySg==
Date: Thu, 10 Dec 2026 16:49:08 +0000
From: Harry Yoo <harry@kernel.org>
To: Chris Mason <mason@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>, hao.li@linux.dev, cl@gentwo.org, 
	rientjes@google.com, roman.gushchin@linux.dev, david@kernel.org, 
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH slab/for-next] mm/slab: fix a hang in sheaf refills for
 __GFP_NOFAIL
Message-ID: <axrS0AMVFvnqse3B@minisforum>
References: <20261209050705.18210-1-mason@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209050705.18210-1-mason@kernel.org>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 1escqdm8o9fgqb8zk4jbdaf3mwypkfhw
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 82410180014
X-HE-Tag: 1796921351-520018
X-HE-Meta: U2FsdGVkX1+Gvptus8QH+n6MJvHNL3Tg18OKAVry3cNrSqFgsNUGSb9M82rI3hoFybOEaV/xDFG1SUekqjl2Cj7NqCtfKTq2Mvw8TgtnVuVbeRD+oA19vKvM+uMfpIMvnSyPrGSoh8K0enbG0Q2aGJkALqFM17ztb0SrdO+JDmDJrkx179PVUgMp3miQSwwO3TJ/CQ/8xcypMrEZ4nRB3OQ/BUE5PxOyawxOVG/7tMtKbQtTxUJ3QhHSwBarDFjEhby+crdRkI77rCLZd5P5mvEiP2vQ9P7kycAHxj9zCGCEM96/tl8EpWkT0jPtxZJyV+88G4DTTYmDCIu2xfEl22NvXsRO3wdYuTNAkYWfDenJvdqUyInwlBu5XYIYQXH8Of3zIXFIF0D3882OUSg8R2ryjngycSm9ldip37AJvnpDeyxMGu+aMXbdLJ8/Mmi3DnMlimeZQm/kLR/KfBZezj6w8wQuTOCY5g0qjtc4KXNPw7TtSnztfz6nJR5FjYSTzzkweSFA9RZ2duDefkzcXyZl/o9nQ+IMM1XBv6q3TsooB+Hlv0BodqxD6N5BiX+gW0BmUiyXfTJGyAKJUzj2RSkt+IUWZqkCv6thYYUJO6QLUfSjxSJMlxnHS+FRfH/TblLKjOxihpLY6zz80F5z+bhw0iyHu5RNyxHsNJ+n1TQmwNMzW2paTzlXWXol0nRtgGyNF6rsWiHffbUC3DUtqKo95ghg9PGrzm/rxNCieqRISAxEVwV3CiU7ZvuLF8CHsitkP0MhRYIl7e4mH9HZtDnWrzKDod8kRHL7rWF481pO7dEU0nnoBWZUwPOgLnk/wJo9vTlznZiqPlvzFGZ1MLKuOqielWMsdWjfx/N4u4EI7zLuMFY4wSgu8ldToyE9iCxnBLBYVkywiV/8xRRVbE+eD6qwgqyJ0B/tq4JL2spqQBqkpsMBxprYU6MCd9zAB8SjHKhStbeb/V0+H0H
 OYl+l0Zm
 x9ANfjkUyTvjRNZg8Gb0V2iYpaPig3LYpzHSTVG3cP86KB6/1FSrLoZucK6R2he9IRlCwhprFpS5UYvprDYRKcytTSBQY5n1BhT5AUCxD5tNglK8dqzIiW2tzte1J/BwQBFU8QzTLpY3wuXB8fQEOmwgHfS2DSXNQAI4VrHIWDSOId0Nee9HkFQn/K1Qlq4FlZcM7EiVZow1uag9OuP5sWckWdNY+H4ciwmGDPIeWSbjzX+a8c29PpdVyHWKPx6FXlYltKyyKjutczMr6YEUK9OKvdTQ2tOxl+f5novZ1gvKR2tOYR+nkDDlVzkF8clu6P4MJ63hRX3gt2XcRupwpoRZcu6BWI/aQVZVOwPcCQq28tYjfYCWZvoACFxVii0dcv/nq3bt1vwQcWhCBTbTFdtHOLdSBbd2HKqrhvwbBECmc2AuN6+IVU/2Xb9IyU0Cr4W9dYeM+h0Pse5MT2Bt3eu0vUXt1ZZZivWgiPg1WnPD39tshQ0AvUy5kFfeZZJe3NjvxQ6bvKu8md93CdYOMPrRP1j9yPsvACH2cO/SIFnSroO/1m9kMmAs0Z+w7cJEzFff9v96tq0SVle2Qxp906uQQ4ka9aRytIbsE8qjuH4BAncQvyqNGp6ho75C4EJ9ueclhOKsyGXbpuXAlNG04u6/byYL4W+2QGIWeUKeDO5JNC50u8THLB+ybVitMpCp3BRT7
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 02:44:52PM -0500, Chris Mason wrote:
> If memory runs out, a slab allocation with __GFP_NOFAIL hangs until
> another task frees memory, instead of using the reserves.
> 
> A sheaf refill drops __GFP_NOFAIL, so that it can fail if memory is
> short. Then the fallback can use the reserves. But the page allocator
> keeps retrying small allocations even without __GFP_NOFAIL. So the
> refill doesn't fail, and the fallback isn't reached.
> 
> alloc_empty_sheaf() also drops __GFP_NOFAIL, so it can hang as well.
> For an OOM victim, it can even fail, because the page allocator stops
> retrying. But kmem_cache_prefill_sheaf() has no fallback, and returns
> NULL despite __GFP_NOFAIL. The error path of mmap() doesn't expect
> that, and frees VMAs that are still in the maple tree.
> 
> The fix used here is to let the refill fail early with __GFP_NORETRY,
> and to keep __GFP_NOFAIL where there is no fallback.
> 
> Fixes: 7226265425e7 ("mm/slab: drop __GFP_NOFAIL when refilling sheaves")
> Fixes: 73eccf8075ca ("mm/slab: handle __GFP_NOFAIL better with prefilled sheaves")
> Fixes: 4c0a17e28340 ("slab: prevent recursive kmalloc() in alloc_empty_sheaf()")
> Signed-off-by: Chris Mason <mason@kernel.org>
> ---
> This is an AI generated fix, on top of slab/for-next.
> 
>  mm/slub.c | 10 ++++++++--
>  1 file changed, 8 insertions(+), 2 deletions(-)
> 
> diff --git a/mm/slub.c b/mm/slub.c
> index c0068a7e47398..e68057b6a9d8a 100644
> --- a/mm/slub.c
> +++ b/mm/slub.c
> @@ -2911,7 +2911,8 @@ static inline struct slab_sheaf *alloc_empty_sheaf(struct kmem_cache *s,
>  	if (alloc_flags & SLAB_ALLOC_NO_RECURSE)
>  		return NULL;
>  
> -	gfp &= ~OBJCGS_CLEAR_MASK;
> +	/* Keep __GFP_NOFAIL: kmem_cache_prefill_sheaf() has no fallback */
> +	gfp &= ~OBJCGS_CLEAR_MASK | __GFP_NOFAIL;
>  
>  	return __alloc_empty_sheaf(s, gfp, alloc_flags, s->sheaf_capacity);
>  }

I split this part into a standalone patch as it fixes a bug in 6.19.
I'll queue it to slab/for-7.5/misc and include it in the pull request
for the next merge window.

From ae19ad3000dc93d588d71641a600b89805e62f0a Mon Sep 17 00:00:00 2001
From: Chris Mason <mason@kernel.org>
Date: Wed, 9 Dec 2026 14:44:52 -0500
Subject: [PATCH] mm/slab: keep __GFP_NOFAIL in alloc_empty_sheaf()

Since commit 4c0a17e28340 ("slab: prevent recursive kmalloc() in
alloc_empty_sheaf()"), alloc_empty_sheaf() drops __GFP_NOFAIL along with
the other OBJCGS_CLEAR_MASK flags.

For an OOM victim, the page allocator stops retrying, so the sheaf
allocation can fail. But kmem_cache_prefill_sheaf() has no fallback, and
returns NULL despite __GFP_NOFAIL. The error path of mmap() doesn't
expect that, and frees VMAs that are still in the maple tree.

Keep __GFP_NOFAIL in alloc_empty_sheaf(). The other callers either pass
a gfp without __GFP_NOFAIL or drop it before calling it.

Fixes: 4c0a17e28340 ("slab: prevent recursive kmalloc() in alloc_empty_sheaf()")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
Link: https://patch.msgid.link/20261209050705.18210-1-mason@kernel.org
[harry: split out of the original patch]
Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
---
 mm/slub.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/slub.c b/mm/slub.c
index 52b24a15f051..d4a5985e8356 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -2883,7 +2883,8 @@ static inline struct slab_sheaf *alloc_empty_sheaf(struct kmem_cache *s,
 	if (alloc_flags & SLAB_ALLOC_NO_RECURSE)
 		return NULL;
 
-	gfp &= ~OBJCGS_CLEAR_MASK;
+	/* Keep __GFP_NOFAIL: kmem_cache_prefill_sheaf() has no fallback */
+	gfp &= ~OBJCGS_CLEAR_MASK | __GFP_NOFAIL;
 
 	return __alloc_empty_sheaf(s, gfp, alloc_flags, s->sheaf_capacity);
 }
-- 
2.54.0

> @@ -4849,7 +4850,12 @@ __pcs_replace_empty_main(struct kmem_cache *s, struct slub_percpu_sheaves *pcs,
>  	/*
>  	 * We don't want refills to rely on __GFP_NOFAIL or memalloc reserves to
>  	 * succeed, nor to warn on failure. Leave that to the fallback.
> +	 *
> +	 * Dropping __GFP_NOFAIL isn't enough to get there: without
> +	 * __GFP_NORETRY, the page allocator keeps retrying small allocations.
>  	 */
> +	if (gfp & __GFP_NOFAIL)
> +		gfp |= __GFP_NORETRY;
>  	gfp &= ~__GFP_NOFAIL;
>  	gfp |= __GFP_NOMEMALLOC | __GFP_NOWARN;
>  
> @@ -5247,7 +5253,7 @@ static int __prefill_sheaf_pfmemalloc(struct kmem_cache *s,
>  	if (gfp_pfmemalloc_allowed(gfp) || gfp & __GFP_NOFAIL) {
>  		memalloc_allowed = true;
>  		gfp_nomemalloc &= ~__GFP_NOFAIL;
> -		gfp_nomemalloc |= __GFP_NOWARN;
> +		gfp_nomemalloc |= __GFP_NORETRY | __GFP_NOWARN;
>  	}
>  
>  	ret = refill_sheaf(s, sheaf, gfp_nomemalloc);
> 

These two hunks are fixes for patches that did not land mainline,
so I squashed them (with my suggestion adjusted). 

1:  7226265425e7 ! 1:  a117967f17f0 mm/slab: drop __GFP_NOFAIL when refilling sheaves
    @@ Commit message
         Improve or prevent all of the above by dropping __GFP_NOFAIL for the
         sheaf refill. Also perform all adjustments before potentially calling
         alloc_empty_sheaf(). While that one already clears __GFP_NOFAIL, it
    -    should also get the __GFP_NOMEMALLOC | __GFP_NOWARN flags, since a
    -    fallback exists.
    +    should also get the __GFP_NOMEMALLOC | __GFP_NOWARN | __GFP_NORETRY
    +    flags, since a fallback exists.
     
         One consequence is that the WARN_ON_ONCE(nofail && PF_MEMALLOC) in the
         page allocator will now only be reachable from the fallback and thus in
    @@ Commit message
         Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>
         Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
         Link: https://patch.msgid.link/20261201-slab-ai-fixes-v2-1-7419dfbd3bac@kernel.org
    +    [ harry: set __GFP_NORETRY as well, squashing Chris's follow-up fix ]
         Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
     
      ## mm/slub.c ##
    @@ mm/slub.c: __pcs_replace_empty_main(struct kmem_cache *s, struct slub_percpu_she
     +	/*
     +	 * We don't want refills to rely on __GFP_NOFAIL or memalloc reserves to
     +	 * succeed, nor to warn on failure. Leave that to the fallback.
    ++	 *
    ++	 * Dropping __GFP_NOFAIL isn't enough to get there: without
    ++	 * __GFP_NORETRY, the page allocator keeps retrying small allocations.
     +	 */
     +	gfp &= ~__GFP_NOFAIL;
    -+	gfp |= __GFP_NOMEMALLOC | __GFP_NOWARN;
    ++	gfp |= __GFP_NOMEMALLOC | __GFP_NOWARN | __GFP_NORETRY;
     +
      	if (!empty) {
      		empty = alloc_empty_sheaf(s, gfp, alloc_flags);
2:  73eccf8075ca ! 2:  b738e1b022e1 mm/slab: handle __GFP_NOFAIL better with prefilled sheaves
    @@ Commit message
     
         Additionally, remove the __GFP_NOFAIL from the initial nomemalloc
         attempt so it really cannot end up with a pfmemalloc slab, as intended.
    +    Also set __GFP_NORETRY to prevent the page allocator from repeatedly
    +    retrying small allocations.
     
         For consistency, also adjust kmem_cache_return_sheaf() in case somebody
         would hypothetically call it with __GFP_NOFAIL. Just drop it
    @@ Commit message
         Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
         Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>
         Link: https://patch.msgid.link/20261201-slab-ai-fixes-v2-2-7419dfbd3bac@kernel.org
    +    [ harry: set __GFP_NORETRY in __prefill_sheaf_pfmemalloc(), squashing
    +      Chris's follow-up fix ]
         Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
     
      ## mm/slub.c ##
    @@ mm/slub.c: static int __prefill_sheaf_pfmemalloc(struct kmem_cache *s,
      
      	gfp_nomemalloc = gfp | __GFP_NOMEMALLOC;
     -	if (gfp_pfmemalloc_allowed(gfp))
    +-		gfp_nomemalloc |= __GFP_NOWARN;
     +	if (gfp_pfmemalloc_allowed(gfp) || gfp & __GFP_NOFAIL) {
     +		memalloc_allowed = true;
     +		gfp_nomemalloc &= ~__GFP_NOFAIL;
    - 		gfp_nomemalloc |= __GFP_NOWARN;
    ++		gfp_nomemalloc |= __GFP_NORETRY | __GFP_NOWARN;
     +	}
      
      	ret = refill_sheaf(s, sheaf, gfp_nomemalloc);

-- 
Cheers,
Harry / Hyeonggon

