Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2F9BC606A68B
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 03:34:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KuJdPwAF
Received: by kanga.kvack.org (Postfix)
	id E14986B05B0; Sun, 29 Nov 2026 22:34:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DC6096B05B2; Sun, 29 Nov 2026 22:34:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CDB3D6B05B3; Sun, 29 Nov 2026 22:34:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 59B5C6B05B0
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 22:34:56 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id CEBBA1407BE
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 03:34:55 +0000 (UTC)
X-FDA: 85490368950.25.75C1E80
Received: from mta0.migadu.com (out-94.mta0.migadu.com [91.218.175.94])
	by imf12.hostedemail.com (Postfix) with ESMTP id 918CE40007
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 03:34:53 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=KuJdPwAF;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf12.hostedemail.com: domain of hao.li@linux.dev designates 91.218.175.94 as permitted sender) smtp.mailfrom=hao.li@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796009694;
	b=LLxCDg3/THCVC3YVlKi8rkwCjxsZcl2EyoO1wSfFS2p+DTfsAOIK7DrySLhWATGMFlNaLr
	sLXBBcztaNQcj1v/DzunMLl1nGrXfzV8tCkmiyQji336A9VDIDOZbzZ+scb025qd+fEymj
	xsDqxb4Af6cH+iXIIvA9b0hc7lAG7YI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796009694;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MpmMFHXY9Nu9c6ODgdFLMVQa+UIjvgnO+xTsdemRBJs=;
	b=gjRrzoJMeLlNzPQ+cYW/n3ivqhy5XKgcf93koedxfCH5sR1H7pv4j+Vs/ruqsKd9SQDaGn
	h7UoyFtVd1KEuWmClsiAzRHOA/O+bLDOBHckFZwExykzbYlnELqxAyJ5QHt6wSsOnreUZG
	P2q+AWa0L7L1eUuXtRPh59otjkhuFeM=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=KuJdPwAF;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf12.hostedemail.com: domain of hao.li@linux.dev designates 91.218.175.94 as permitted sender) smtp.mailfrom=hao.li@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=KUgaOMFYPeAOebFerhehh8rQbe+7jfQbJ8D/VN+hyVY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796009691; v=1; x=1796614491;
 b=KuJdPwAFb0c+UcKL+H36kJhZpfOJTL+Q5WlWnf4uCgxYLCdjN+yUXtV3sPMC92LZtAudXfqW
 oBcHjcCSMd6x3d28HkBKXgL0b69ifBTz7Ol+K+gf1ZZ3tvUDcwSEkwUeD0BmoEXbEifJe39pJiS
 IECgZ/GP7Rlh6NlQxFGJtD1g=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 392301e8cc5891e3;
	Mon, 30 Nov 2026 03:34:51 +0000
X-Mizu-Trace-ID: 392301e8cc5891e3
X-Migadu-Flow: FLOW_OUT
Date: Mon, 30 Nov 2026 03:34:42 +0000
From: Hao Li <hao.li@linux.dev>
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Cc: Harry Yoo <harry@kernel.org>, Chris Down <chris@chrisdown.name>, 
	Kees Cook <kees@kernel.org>, Christoph Lameter <cl@gentwo.org>, 
	David Rientjes <rientjes@google.com>, Roman Gushchin <roman.gushchin@linux.dev>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/3] mm/slab: add own entry points for
 kmem_buckets_alloc() family
Message-ID: <awzs9-yvJGGPHQwO@fedora>
References: <20261124-kmalloc-entry-rework-v1-0-37b1631a67b5@kernel.org>
 <20261124-kmalloc-entry-rework-v1-2-37b1631a67b5@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261124-kmalloc-entry-rework-v1-2-37b1631a67b5@kernel.org>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 918CE40007
X-Rspam-User:
X-Stat-Signature: 3zkrofuikdz658kywzup1e4wcfe6zjep
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796009693-700580
X-HE-Meta: U2FsdGVkX1+HA1ffFyy6zC37mFByXkqu529x7hx1PNv3fxfDIDo/iyT6+cbmZmvLujLZam2Q9p3R0Vv2WKmOX8p382kl+znzgm7LiscTPeNlI1KhMyraISAJn99Qg4LSKVS7J+ggGUMdO3ROYiIYgHyLCWZ1dnVuQmToVW0omaL2aQhL0nFNiyaBdOLDg080/AmSBPbctNrkiH9aOLdWrEozHuWgDiRYFxeBT7rL3gbik7rd5OZZGKziSIHBYLR47Q8nehhr5oKMRD+BW23nxeqqwWpX08LscOtg3+pFSMYGLB5iVP11lLk5vy3NW1Y9xRiU/r8K7AoKrancbeIOdr4vvB91hgdKvf9jfINFxvgDSl/deFaXL+EAVyha4SxAsqVZ3lAxngyWhlzKK8BnjaZM015oPWzZH4qDp+ggHOz4fzuUJ6FHCOztwqc8Jh28u2oUKS0kyQR/4b/7MDA8TDjpf/MGD/0/ZFbuRNTq34pAwhPv4b2yppr44ycTJ5MhOwtsRnXYdjsKJYHg76sxTzauZXtTpmN9Dbuf6MNwSbsRYJn9uNxTER3pC/Rl7OpNEJiX77hS7iB9KGN/iZntjN3wUdNN83HpAlkTzQ+6dSZ8I9ABxplUjndqT7NAyoPY/qZHga2izTcIgkOB8h893EypNhV9usbzgjaVsWunduUTC5kfQNoJwXLGYW7Z7rAMrzf5+vYCBtmks3zrkUdS7+RL0OrEXzAlsjcX+47C84y5Kr2pksZIlcasEBYmejDNohavdV9Et+mDtWnnkUAx/jfyidfv2yhU+tg6Z+Njc5GbOwNa1YdBZWhQBCjUFV6ecunQl3ee87eE2zok8LmwnYVuglcV2xco5xABHWjDo66q7gT9m1URNmTE0JUhtW3wzv+DPoKQcPby3MfnlaQlt9x2wTlUD1hS4/t31e1T3CZXhulx2RXNLPEy44Xyi8HatqWKQUqI5srrFUdGLqW
 fMBX8KXP
 8dl3LU1WgOD+lD1xL2F6kJd7sP0Uoi6ovlY7DQeopRBlhxNmMP1r+/vLu4DN+/vX/vBGjEGPsMwuIluGrCTvsEd4qFUhYeyXlSwTNpBQO4rbQtjFCBjgrxxWU8Wh04ILCA7dJtCL05gwiv22xPhKGKDWPKp6CQeJ8u1Xpzof958FN5G61IBpioi4tOHEJmyGLf8kAflh5bi7paU1XXE3Fb7Pz2bouQchfOC0qaT1uyCJuaDVUsndZG/J80rhU69uoX4CuV2+8P8zi7VZ21Uj6t4CH4RcjnXBDNmmVHZByxbej+gxlC8qz+oRReBsoL2XZW3d5yVVyi7nNJpIn3RM3LtVmtEA+OxdkFLXRiRuc038DcssuCTPQhZISbIhfY0WJgxkUr+2/TQq9YS1mFck4NKv/2vywYhF/jo6wXMWfw8TBQkVv7ovHiNU9i5nLrDLH7lRJRjbmR+QsXFkfCVEnv9of3S1qO3I02qnnbZya8OT/0UucIw1/3p03v4BxFSQLflnD+/+ceJM/AXQTlI1k91H9iGje60kRy4issCfcN/YTPQM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 24, 2026 at 05:30:03PM +0100, Vlastimil Babka (SUSE) wrote:
> The way buckets have been implemented was to extend
> __kmalloc_node_noprof() and two more functions with the kmem_buckets
> pointer parameter, which means all kmalloc_node() callers now have to
> pass NULL. To avoid this extra parameter with CONFIG_SLAB_BUCKETS=n,
> we added macros for parameter declaring and passing.
> 
> This can be avoided by creating own entry points for kmem_buckets
> allocations and not using the kmalloc ones. They all end up performing
> __do_kmalloc_node() internally.
> 
> Since it's just 3 functions with few callers, do not try to do anything
> special to eliminate code with CONFIG_SLAB_BUCKETS=n. Only make sure the
> bucket parameter is changed to NULL in that case because it would be
> ZERO_SIZE_PTR otherwise.
> 
> The removal of the now-unnecessary parameter macros is done separately
> next.
> 
> Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
> ---
>  include/linux/slab.h |  16 +++++++--
>  mm/slub.c            | 100 +++++++++++++++++++++++++++++++++++++++++----------
>  2 files changed, 94 insertions(+), 22 deletions(-)
> 
> diff --git a/include/linux/slab.h b/include/linux/slab.h
> index cda126def67a..46ecf99f044e 100644
> --- a/include/linux/slab.h
> +++ b/include/linux/slab.h
> @@ -1175,11 +1175,18 @@ void *kmalloc_nolock(size_t size, gfp_t gfp_flags, int node);
>  #define kvzalloc_flex(P, FAM, COUNT, ...) \
>  	__alloc_flex(kvzalloc, default_gfp(__VA_ARGS__), typeof(P), FAM, COUNT)
>  
> +void *__kmem_buckets_alloc_noprof(kmem_buckets *b, size_t size, gfp_t flags)
> +				__assume_kmalloc_alignment __alloc_size(2);
> +
> +void *__kmem_buckets_alloc_node_track_caller_noprof(kmem_buckets *b, size_t size,
> +		gfp_t flags, int node, unsigned long caller)
> +		__assume_kmalloc_alignment __alloc_size(2);
> +
>  #define kmem_buckets_alloc(_b, _size, _flags)	\
> -	alloc_hooks(__kmalloc_node_noprof(PASS_KMALLOC_PARAMS(_size, _b, __kmalloc_token(_size)), _flags, NUMA_NO_NODE))
> +	alloc_hooks(__kmem_buckets_alloc_noprof(_b, _size, _flags))
>  
>  #define kmem_buckets_alloc_node_track_caller(_b, _size, _flags, _node)	\
> -	alloc_hooks(__kmalloc_node_track_caller_noprof(PASS_KMALLOC_PARAMS(_size, _b, __kmalloc_token(_size)), _flags, _node, _RET_IP_))
> +	alloc_hooks(__kmem_buckets_alloc_node_track_caller_noprof(_b, _size, _flags, _node, _RET_IP_))
>  
>  #define kmem_buckets_alloc_track_caller(_b, _size, _flags) \
>  	kmem_buckets_alloc_node_track_caller(_b, _size, _flags, NUMA_NO_NODE)
> @@ -1360,8 +1367,11 @@ void *kvmalloc_node(size_t size, gfp_t flags, int node);
>  
>  #define kvzalloc_node(_size, _flags, _node)	kvmalloc_node(_size, (_flags)|__GFP_ZERO, _node)
>  
> +void *__kmem_buckets_valloc_noprof(kmem_buckets *b, size_t size,
> +		unsigned long align, gfp_t flags, int node) __alloc_size(2);
> +
>  #define kmem_buckets_valloc(_b, _size, _flags)	\
> -	alloc_hooks(__kvmalloc_node_noprof(PASS_KMALLOC_PARAMS(_size, _b, __kmalloc_token(_size)), 1, _flags, NUMA_NO_NODE))
> +	alloc_hooks(__kmem_buckets_valloc_noprof(_b, _size, 1, _flags, NUMA_NO_NODE))
>  
>  static inline __alloc_size(1, 2) void *
>  _kvmalloc_array_node_noprof(size_t n, size_t size, gfp_t flags, int node, kmalloc_token_t token)
> diff --git a/mm/slub.c b/mm/slub.c
> index 70df0a2e3876..6674caabbb6e 100644
> --- a/mm/slub.c
> +++ b/mm/slub.c
> @@ -5732,6 +5732,34 @@ void *__kmalloc_flags_noprof(DECL_TOKEN_PARAMS(size, token), gfp_t flags,
>  	}
>  }
>  
> +void *__kmem_buckets_alloc_noprof(kmem_buckets *b, size_t size, gfp_t flags)
> +{
> +	const struct slab_alloc_context ac = {
> +		.caller_addr = _RET_IP_,
> +		.orig_size = size,
> +		.alloc_flags = SLAB_ALLOC_DEFAULT,
> +	};
> +
> +	if (!IS_ENABLED(CONFIG_SLAB_BUCKETS))
> +		b = NULL;
> +
> +	return __do_kmalloc_node(b, flags, NUMA_NO_NODE, (kmalloc_token_t){}, &ac);
> +}
> +
> +void *__kmem_buckets_alloc_node_track_caller_noprof(kmem_buckets *b, size_t size,
> +		gfp_t flags, int node, unsigned long caller)
> +{
> +	const struct slab_alloc_context ac = {
> +		.caller_addr = caller,
> +		.orig_size = size,
> +		.alloc_flags = SLAB_ALLOC_DEFAULT,
> +	};
> +
> +	if (!IS_ENABLED(CONFIG_SLAB_BUCKETS))
> +		b = NULL;
> +
> +	return __do_kmalloc_node(b, flags, node, (kmalloc_token_t){}, &ac);
> +}
>  
>  static noinline void free_to_partial_list(
>  	struct kmem_cache *s, struct slab *slab,
> @@ -7106,26 +7134,10 @@ static gfp_t kmalloc_gfp_adjust(gfp_t flags, size_t size)
>  	return flags;
>  }
>  
> -void *__kvmalloc_node_noprof(DECL_KMALLOC_PARAMS(size, b, token), unsigned long align,
> -			     gfp_t flags, int node)
> +static void *__kvmalloc_fallback(size_t size, unsigned long align, gfp_t flags,
> +		int node, const void *caller)
>  {
>  	bool allow_block;
> -	void *ret;
> -	const struct slab_alloc_context ac = {
> -		.caller_addr = _RET_IP_,
> -		.orig_size = size,
> -		.alloc_flags = SLAB_ALLOC_DEFAULT,
> -	};
> -
> -	/*
> -	 * It doesn't really make sense to fallback to vmalloc for sub page
> -	 * requests
> -	 */
> -	ret = __do_kmalloc_node(PASS_BUCKET_PARAM(b),
> -				kmalloc_gfp_adjust(flags, size),
> -				node, PASS_TOKEN_PARAM(token), &ac);
> -	if (ret || size <= PAGE_SIZE)
> -		return ret;
>  
>  	/* Don't even allow crazy sizes */
>  	if (unlikely(size > INT_MAX)) {
> @@ -7151,10 +7163,60 @@ void *__kvmalloc_node_noprof(DECL_KMALLOC_PARAMS(size, b, token), unsigned long
>  	 */
>  	return __vmalloc_node_range_noprof(size, align, VMALLOC_START, VMALLOC_END,
>  			flags, PAGE_KERNEL, allow_block ? VM_ALLOW_HUGE_VMAP:0,
> -			node, __builtin_return_address(0));
> +			node, caller);
> +}
> +
> +void *__kvmalloc_node_noprof(DECL_KMALLOC_PARAMS(size, b, token), unsigned long align,
> +			     gfp_t flags, int node)
> +{
> +	void *ret;
> +	const struct slab_alloc_context ac = {
> +		.caller_addr = _RET_IP_,
> +		.orig_size = size,
> +		.alloc_flags = SLAB_ALLOC_DEFAULT,
> +	};
> +
> +	/*
> +	 * It doesn't really make sense to fallback to vmalloc for sub page
> +	 * requests
> +	 */
> +	ret = __do_kmalloc_node(PASS_BUCKET_PARAM(b),
> +				kmalloc_gfp_adjust(flags, size),
> +				node, PASS_TOKEN_PARAM(token), &ac);
> +	if (ret || size <= PAGE_SIZE)
> +		return ret;
> +
> +	return __kvmalloc_fallback(size, align, flags, node,
> +				__builtin_return_address(0));
>  }
>  EXPORT_SYMBOL(__kvmalloc_node_noprof);
>  
> +void *__kmem_buckets_valloc_noprof(kmem_buckets *b, size_t size,
> +		unsigned long align, gfp_t flags, int node)
> +{
> +	void *ret;
> +	const struct slab_alloc_context ac = {
> +		.caller_addr = _RET_IP_,
> +		.orig_size = size,
> +		.alloc_flags = SLAB_ALLOC_DEFAULT,
> +	};
> +
> +	if (!IS_ENABLED(CONFIG_SLAB_BUCKETS))
> +		b = NULL;
> +
> +	/*
> +	 * It doesn't really make sense to fallback to vmalloc for sub page
> +	 * requests
> +	 */
> +	ret = __do_kmalloc_node(b, kmalloc_gfp_adjust(flags, size),
> +				node, (kmalloc_token_t){}, &ac);
> +	if (ret || size <= PAGE_SIZE)
> +		return ret;
> +
> +	return __kvmalloc_fallback(size, align, flags, node,
> +				__builtin_return_address(0));
> +}

It looks like __kmalloc_node_noprof, __kmalloc_node_track_caller_noprof, and
__kvmalloc_node_noprof are exported without any module users.

Could we unexport them, or do we need to export their counterparts as well for
consistency?

-- 
Thanks,
Hao

