Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CC738606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 09:01:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B+kvzNgd
Received: by kanga.kvack.org (Postfix)
	id DCC866B074C; Thu, 10 Dec 2026 04:01:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DA3A46B074D; Thu, 10 Dec 2026 04:01:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CB9126B074E; Thu, 10 Dec 2026 04:01:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9F4B66B074C
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:01:04 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id E7FE1A8246
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 08:52:08 +0000 (UTC)
X-FDA: 85527456336.05.7685751
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf29.hostedemail.com (Postfix) with ESMTP id 32E47120011
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 08:52:07 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=B+kvzNgd;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of vbabka@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=vbabka@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796892727;
	b=c8v8YQhcRnC/jQuyvgoaOYCcA1ay9niD0qf+3soUG0hJVNLS1tjtcW7LnFpm4uy5KizCoo
	DzhGXHynhC1Aa678H/jj6jN4kuz6B+w+g89/Ey985zRSZH7NT6y+9au2xZ5ZHwDAX33Ndt
	TnAYxhcepyeNENsucF0Y93tT9T40WuI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796892727;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Z83CDPPRbeEJGxo3iDmrOr1YdlQBkgPh0HyxGWJaK7M=;
	b=hB/ys6UljUbwx+0BKfzb91kkHvOvah6IZeKiDYg22HgaRWG2Kc8qBZ7kDXummdzsJX0TPB
	QaZpTHxRSprYDckIbHcQ7u94W0ZYv+H/8m3c741IVrW3rngDyXr07k/WreL41UzLiTif+K
	ZGcgJiahZNhFuRfJ938CTfHrjqzlKno=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=B+kvzNgd;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of vbabka@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=vbabka@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A755F6180A;
	Thu, 10 Dec 2026 08:52:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6927C1F00A06;
	Thu, 10 Dec 2026 08:52:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796892726;
	bh=Z83CDPPRbeEJGxo3iDmrOr1YdlQBkgPh0HyxGWJaK7M=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=B+kvzNgdE2d/FQlw1MVKfTKivE4AHLFFrMBQqB5WYrxj9ul9ocQB4hBtqaT0k4N8I
	 4kGbMwEucHXa7Cpf/MXwlVVj2dLJcq1EYVvjuxclA7LJrQL94HCWSfQsFp8nyJn6s9
	 XNmUmpikZiouKi1brC1ILESRfOORNNbFLoNRYTB8XucIG0zFkMTSxEZnfUeiJF4bSf
	 KJU7NiQp+GCy73OSkTE4aC4C4DEdiqBDLFiEMO3E+T/qzt1CsMVHZ9MFSuclq+5u/3
	 fnrIh/TInni8AsHX+AWl2E3boSJLtTnD+JN2btWgsOf7zXsJxrmLFRRnaVWrqY8Z7J
	 m7L2rep7qSXMQ==
Message-ID: <811c6d18-823f-496c-afb6-698fbf7550bd@kernel.org>
Date: Thu, 10 Dec 2026 09:52:02 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH slab/for-next] mm/slab: fix a hang in sheaf refills for
 __GFP_NOFAIL
Content-Language: en-US
To: Chris Mason <mason@kernel.org>, Harry Yoo <harry@kernel.org>
Cc: hao.li@linux.dev, cl@gentwo.org, rientjes@google.com,
 roman.gushchin@linux.dev, david@kernel.org, akpm@linux-foundation.org,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <20261209050705.18210-1-mason@kernel.org>
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Autocrypt: addr=vbabka@kernel.org; keydata=
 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
In-Reply-To: <20261209050705.18210-1-mason@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 32E47120011
X-Stat-Signature: 1g1phu4x4mwnxsyatxrrmcrb5rid5ro5
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796892727-59236
X-HE-Meta: U2FsdGVkX19FwIPH6tmeYGJg0tp2dUd35jBC8bLyD7ZsBLXTT/xyhytDh+VK75AManT95JminmRbg5P5L7MfEwxq3DlebC6h5ocPmLmHl3OWkhKKCJCCJc1SwZW6+pMdyKshLxCBsb2fN6l/frv+R2JKiVv5Eq+zcYDuQyIUsm8CmOsFhboO3/E7LYjvNmzbZ6N7QQTW7yt6rbSeLQOJAh/XCTp3ZFnFmr8Bxue658rC0OiJB5H5mIIPquots2ssmI9O9Bjb5FEcw7++YH4uLcWjVg5z+eordErbY2hLLh9pLHWsKkp0GWTn9GryebupGpxbNn0yL/S8TwPZeYmQQQFXY0omESkz72GCxbrNcXV8EJ7ojaBtTgPDYL+3EzdoAMsMIzEXNxS7+mAcsiS89deFmbUkDazRGiE8HpU67oRTZ4tXwYFI2a8TfsWVOgUNAo7covBOgzyFgxaRKzzvTrY+j9x5pej1zrJ67o2ZC9AqjZ+1rWTqOKYSqNfA9IL5/yxmNQM8ZbNK0ki2oqH+NWQc3o6Unxuv9+hPfU04cdhQVV8C6ELYtsmiixaQKhjaa3+8r7kgdJJNZ3UCsjElKVp7F7oENgAxdanErEjZHCc0VtG9sm06N2rJBRpk67niEyyLlzvtvFz1PBVrpVBynBvTp0pc+vJtHzjRIw5akoXqK4g45OwmakSQQlzepTGDHjyPvKCmLtAB6vNXqpXfXPW5ewC0Pua1nyMcJhhhtM7XFiE4/anmVQf/VxGwvGgTfNx8Fy1LWr93gsrhtHDLa8TEFZvb2loKEQ8pghRrDSuKfEyjOFXihxdNQJuUSiLl66SuqgdYH5Pc9IBC+HNg3iLsJirkdfsQ5VGtKVLV3UDs7fSXT9U68NhWIlEWmf6i4urFuoJaNP3IMK3E7ZhQuavGS8Xj3YpNn2Zr4icHC+X/ojdmiMEYeSNZAOcZJTF/wt7tWS9hteRNXtrzvR6
 UwombZoa
 K7ErTf5XeVc6VkpI44RCeoVWy0bcKEMi/tcJAjJL7clO7PYZbDJWwI6E6JP9/z7IfrMZnM8+oEH14NRs9CSIbt0EhmxSBwp6g1kJ0IYIoRhXOH7/PuGoppLyBHlUO/PHrrOdF0I5z1o9FxG82zOxDirU+rExS6dxofBHgKDsdoh72kgfU3vPglzeUbH8G5tRZCVxtqWLEZ9RvRSl9O1N19wIBcoHPq+wp/JjlUdvrJ+FI34srAuQoOgsmV72xGBzlSDTD8W6KRZTVlWF8cPhQZzfLo2cX14QwJSN4dnXt38jOFUVqrGvKAReaPRBElrZGKsK4kZ3eUBFL1sVi+lHnc+Xh18Qzx7lx0LGXN7/L1dQhYudJzoVvHAyBydSY65fzN4xWwm4/8Fk4yTjGl9foWtSwmgby1AwB/r/Rm5GKcYUJ76INsIQ86al4kFcDx0ZttP6CGmrcKN7rhUd3e8DDbQhXVu1+Pr6jNxk6fd0XVSNUdzSiK3tGDinF8JTQmbMSJyGvQcBF3GUfuH1h4QINmlSeyw5YjrdP29I5Hw2IRoBsTFE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/9/26 20:44, Chris Mason wrote:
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

Reviewed-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>

Thanks.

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
> base-commit: 57b34986b6968a1c8b76361e83f4586dbe586b18


