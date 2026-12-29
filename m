Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2F260606A684
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 12:49:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mk59Aq6K
Received: by kanga.kvack.org (Postfix)
	id E1F946B05B0; Tue, 29 Dec 2026 07:49:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DA9966B05B2; Tue, 29 Dec 2026 07:49:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C71C36B05B3; Tue, 29 Dec 2026 07:49:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 4BD356B05B0
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 07:49:44 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id BA4BAA02F9
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 12:49:43 +0000 (UTC)
X-FDA: 85597002246.06.F0CE6AC
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf13.hostedemail.com (Postfix) with ESMTP id 214AC20003
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 12:49:41 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Mk59Aq6K;
	spf=pass (imf13.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798548582;
	b=Yeod4GbMIcyNQmP4JtbF7EmAKt7BePXGvyfQJ8bccs4lZKZnXApXjk30fEXiaAuTIvEB/z
	Uz/6JS3wSJLSv8kYBKyIxN1NUO14DZlDK68rYYfDOySnixZGTOxJapPAUw2/swEmZjy+Cb
	+APArNvzir1RqbZCrqA6qIaoZm5MKfI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798548582;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DnWKOrrL7N2oL0B5JqLy0LfN+RnjsCAiMxOWmL+WG/g=;
	b=lX+JVNvWqbshY7+q+3M3Oem/qc2eWW+BtgtXX/2PuK7p7mLlHO5MlzLIMrKBx+O7aLz2jN
	Z/PyBy6aUhPj8Kiq72oPnhwCC2d06oUFHuhsquBsHMvwANJsWULgGfzlFixRFEsUY9gqdc
	FicUEEMzyHBokep9W9RXYtKHXs7bn3c=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Mk59Aq6K;
	spf=pass (imf13.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F33D06154D;
	Tue, 29 Dec 2026 12:49:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B4B51F000D9;
	Tue, 29 Dec 2026 12:49:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798548580;
	bh=DnWKOrrL7N2oL0B5JqLy0LfN+RnjsCAiMxOWmL+WG/g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Mk59Aq6Kt56ql/GiJVwpShIwyjL2LazC6a1mgj50TWqQ+D75gkirPd5eFVH0VqqNn
	 Ixtvbfd++MocMGMWPyK+Xbm4urOBEQzg7FuQBa8mpUrgnSmDa4l43Y26DM6PIekyHC
	 egKxuveVUWH/hpfk9UfplFpRa4a9Bf53e7V7h06yRk80+xzxKT7rTtKJdWH1UB/VQy
	 1mTknFQY6lEGVJxMk056gFaRn6DVqlf7Zg71s+qJLYFpf9ImueqQtKIPAePHwqBo+0
	 0rqZuZwNegQPUWsJygOY5JB3B0TTHAcwe3/cQOFauX1CqyqNavuzCG4UTMbEdUmPIB
	 mfKPHDc1b2eTQ==
Date: Tue, 29 Dec 2026 12:49:38 +0000
From: Harry Yoo <harry@kernel.org>
To: Xionggui Chen <evers_chen@163.com>
Cc: Vlastimil Babka <vbabka@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	David Rientjes <rientjes@google.com>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Suren Baghdasaryan <surenb@google.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	Xionggui Chen <chenxionggui@lanxincomputing.com>
Subject: Re: [PATCH] mm/slub: Clear stale sheaf pointers to avoid kmemleak
 false negatives
Message-ID: <azOp_tY0WrvMs6sy@kernel.org>
References: <20261224082007.8829-1-evers_chen@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261224082007.8829-1-evers_chen@163.com>
X-Stat-Signature: yywg7u8kgq9fodecjpryz1txrakc4i9h
X-Rspam-User:
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 214AC20003
X-Rspamd-Server: rspam01
X-HE-Tag: 1798548581-83646
X-HE-Meta: U2FsdGVkX1/jzCo9OZUxoG2dWj2R/kMOVtlChwfLqRkfEno6VnVaH90w6SRt900+9BfEwMqZdro/QkgnoBqxo82AiUEBw+kDEFe30TGjF3mypL5G8s3mtm1Lnw2eWcAHXfdQors3IjfdDeKwgOwhwV4xXWZB9VSeMinHzjjlVBAygHuTYnabx30Mq24ciCvAAQNLwaG810/WSCBF7wdC3jPsnyapYgT2e9DCjlL2xrm9VCRR7f1W3Ggyd/pJ8xbfjuqRXcIczfaesRsh0VR09qm7kXRH7mv8RTJAcE3SOVup0ylR1N499/e8gBkHOda55dBMskn1DoO0e4mQgyKUHM9Vaninc0KCPFYoJwduzEwfW5VicmlSiILCCTK57/Py6WBjc4gwo0alVc/fFyx2JWzZG8khEM5V2H3R0a890DaWmRBWgTYq5P944Ud68z7Sp2UeTrB8VbaXGiJGcIuE4f3nYTUYStsANGiG+m2l7bOg1hD1gLN+FoIE2tUOxNlaJwooSzDC0pOVnGvPG1izuhTSTrOecP+lfAzgLAw7/LHcA9XYUgZ0zQBAt2m4PbTDpn/DZeuWHSmrxs1f3ErcCfBnmR7QID/9/va8EeSVeyAR7hVktEFBZEu731ssFNOeYiSl0XuUmf/MQJzX4t8ze7uY1cI55hzttwppp3y+WxHQftZ7SPkv0iQkdlwoYf7zQ09mZVpduol7Qd++DMWe2X9dQYUSpGlbiXcRBgv0ZdSL/uLESX9AifIuPEsaoFpqZBZGKHIKysvEUPoHiLsIE5EgaAdutXglluft1dMT2Qhi1BbFW9CRg0N4OaXIpHGJP5eWRux4LGg+6+OTzUvjgflwLo63kZEp2khf4WG93RdR6VxFmdOsd2h+FIkG/J6PPWnr7p5tMnzwJ+i95q6Rb8SnEETTEbeWqbDYNbWsbrnIYQ9+OBxAB0u+B37rAvtzeOK7fuYnmOc2IfJmaYK
 VR98obgv
 1GzS8u1Y0ZbbroZD7zJsyquZSk6LcXaxLfykl4oZXHiO+g402Aj/MmVIh4WwxWkIcznWCAf6gLODRJhAm9QF7l4OfZPFP0R4pdEUBf23852fTvZtmRV9Df23oVFoWO/1MgYOOKTnbof2WLYxuIycs2zLusVqZU3vv4FJ1AiwQAF1JFw75CNQ4ZkOdog/J83d+Giiy9mYxvAUfqsyHtba/SPoFrkHkXKsBTZGBoSKInV3RDhCbeZUfgDnRVKLIeMz4+K82K1FHw2GpJfAgJ/ktAcAWlV9C1vM2sJa9auqExuZsVuYBfd0JseYHDwoDslBgXj+ZQMvNsUaJHyhJQqwW+n7guMbkLG1lTnQ6uYlg2eOJowLXabdtDPIB4MdYYSjGgsNhh8HK0XwnW4ePzSqGdFtieu967FutRuRhSh4R57/VRQWmYW4EkDV+JvXmw+dYoxVWT2ZX0qn9kA1eCWEWgv2i7iK7iLFGUrg9bv3reQ7I/UjPOl5q0dU6+VkeS4VuYdGt+2/yrdLh6gIVvVdJkZLRLYgBESBmx5IB
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 24, 2026 at 04:20:07PM +0000, Xionggui Chen wrote:
> From: Xionggui Chen <chenxionggui@lanxincomputing.com>
> 
> SLUB sheaves store cached object pointers in an array allocated
> according to the sheaf capacity. When objects are removed from a
> sheaf, its size is reduced without clearing the unused entries.
> 
> Kmemleak scans the allocated memory rather than the logical size
> of the sheaf. Stale pointers in unused entries can therefore
> keep otherwise unreachable objects marked as reachable, causing
> false negatives.

True, but the number of false negatives is bounded by the number of
sheaves and the sheaf capacity.

Memory leaks will be reported once the slot is overwrriten or once
it cummulates over time.

> Clear unused entries when objects are allocated, flushed or
> transferred between sheaves. Also clear stale entries left by
> RCU sheaf preparation and failed bulk allocations.
> 
> Use kmemleak_erase() for individual pointers and condition bulk
> clearing on CONFIG_DEBUG_KMEMLEAK so that kernels built without
> kmemleak support incur no additional pointer clearing overhead.

Given this observation is purely from code inspection and we do not
have any real world data that shows this greatly reduces coverage of
kmemleak in the real world...

It is not worth the complexity.

> On a 32-CPU RISC-V system running Linux 7.4-rc1 with sheaves
> enabled and SLUB sanity checks disabled, all 50 SLAB objects
> from the kmemleak test module were reported after module unload.
> The 42 objects retained by the module were not reported before
> unload and were all reported after their references were removed.
> 
> Fixes: 2d517aa09bbc ("slab: add opt-in caching layer of percpu sheaves")
> Signed-off-by: Xionggui Chen <chenxionggui@lanxincomputing.com>
> ---
>
>  mm/slub.c | 25 +++++++++++++++++++++++--
>  1 file changed, 23 insertions(+), 2 deletions(-)
> 
> diff --git a/mm/slub.c b/mm/slub.c
> index 45e077c7526c..89bbda1126d6 100644
> --- a/mm/slub.c
> +++ b/mm/slub.c
> @@ -2962,6 +2962,9 @@ static unsigned int __sheaf_flush_main_batch(struct kmem_cache *s)
>  
>  	sheaf->size -= batch;
>  	memcpy(objects, sheaf->objects + sheaf->size, batch * sizeof(void *));
> +	if (IS_ENABLED(CONFIG_DEBUG_KMEMLEAK))
> +		memset(sheaf->objects + sheaf->size, 0,
> +		       batch * sizeof(void *));
>  
>  	remaining = sheaf->size;
>  
> @@ -3021,6 +3024,9 @@ static void sheaf_flush_unused(struct kmem_cache *s, struct slab_sheaf *sheaf)
>  
>  	__kmem_cache_free_bulk(s, sheaf->size, &sheaf->objects[0]);
>  
> +	if (IS_ENABLED(CONFIG_DEBUG_KMEMLEAK))
> +		memset(sheaf->objects, 0, sheaf->size * sizeof(void *));
> +
>  	sheaf->size = 0;
>  }
>  
> @@ -3040,6 +3046,7 @@ static bool __rcu_free_sheaf_prepare(struct kmem_cache *s,
>  
>  		if (unlikely(!slab_free_hook(s, p[i], init, true))) {
>  			p[i] = p[--sheaf->size];
> +			kmemleak_erase(&p[sheaf->size]);
>  			continue;
>  		}
>  
> @@ -4905,6 +4912,7 @@ void *alloc_from_pcs(struct kmem_cache *s, gfp_t gfp, unsigned int alloc_flags,
>  	}
>  
>  	pcs->main->size--;
> +	kmemleak_erase(&pcs->main->objects[pcs->main->size]);
>  
>  	local_unlock(&s->cpu_sheaves->lock);
>  
> @@ -4976,6 +4984,9 @@ unsigned int alloc_from_pcs_bulk(struct kmem_cache *s, size_t size, void **p)
>  
>  	main->size -= batch;
>  	memcpy(p, main->objects + main->size, batch * sizeof(void *));
> +	if (IS_ENABLED(CONFIG_DEBUG_KMEMLEAK))
> +		memset(main->objects + main->size, 0,
> +		       batch * sizeof(void *));
>  
>  	local_unlock(&s->cpu_sheaves->lock);
>  
> @@ -5158,6 +5169,9 @@ static bool refill_sheaf_from_barn(struct kmem_cache *s,
>  		memcpy(&sheaf->objects[sheaf->size], &src->objects[src->size],
>  		       to_move * sizeof(void *));
>  		sheaf->size += to_move;
> +		if (IS_ENABLED(CONFIG_DEBUG_KMEMLEAK))
> +			memset(&src->objects[src->size], 0,
> +			       to_move * sizeof(void *));
>  
>  		if (src->size) {
>  			barn->sheaf_partial = src;
> @@ -5382,8 +5396,13 @@ int kmem_cache_refill_sheaf(struct kmem_cache *s, gfp_t gfp,
>  			return __prefill_sheaf_pfmemalloc(s, sheaf, gfp);
>  
>  		if (!__kmem_cache_alloc_bulk(s, gfp, sheaf->capacity - sheaf->size,
> -					     &sheaf->objects[sheaf->size]))
> +					     &sheaf->objects[sheaf->size])) {
> +			if (IS_ENABLED(CONFIG_DEBUG_KMEMLEAK))
> +				memset(&sheaf->objects[sheaf->size], 0,
> +				       (sheaf->capacity - sheaf->size) *
> +				       sizeof(void *));
>  			return -ENOMEM;
> +		}
>  		sheaf->size = sheaf->capacity;
>  
>  		return 0;
> @@ -5430,8 +5449,10 @@ kmem_cache_alloc_from_sheaf_noprof(struct kmem_cache *s, gfp_t gfp,
>  
>  	ret = kfence_alloc(s, s->object_size, gfp);
>  
> -	if (likely(!ret))
> +	if (likely(!ret)) {
>  		ret = sheaf->objects[--sheaf->size];
> +		kmemleak_erase(&sheaf->objects[sheaf->size]);
> +	}
>  
>  	/* add __GFP_NOFAIL to force successful memcg charging */
>  	slab_post_alloc_hook(s, gfp | __GFP_NOFAIL, 1, &ret, &ac);
> -- 
> 2.53.0
> 

-- 
Cheers,
Harry / Hyeonggon

