Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E821B606A32D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 08:30:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KO6/DXQl
Received: by kanga.kvack.org (Postfix)
	id 08E236B05D7; Thu, 10 Dec 2026 03:30:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 018276B073B; Thu, 10 Dec 2026 03:30:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E48F06B073D; Thu, 10 Dec 2026 03:30:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 781326B073B
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:30:25 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 13F2DA05BF
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 08:30:25 +0000 (UTC)
X-FDA: 85527401610.11.5BDD7DB
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id 222D84000F
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 08:30:23 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="KO6/DXQl";
	spf=pass (imf12.hostedemail.com: domain of vbabka@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=vbabka@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796891423;
	b=fXRi456DNzrr3XqkwiO6QY9LOcF2XBnGpoYz1+mr4/SBLC9ZqubcUPn52oK7unj5Ihp7oq
	WBnVkk4ZJ9OWpHTpgviW/7qw1csyo479BFrIxGQKsCTAbiRJNghysX5ZzGI/wNUIaxaZ0t
	uNgwjYzmIZy54Th4I0tIry1WtO/MxEc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796891423;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xlZ2k40wKOvHFh7HzyhunMALPe3kg5n6F4qscu6kTV4=;
	b=lJG+WvaAdqeXxiaVwJsiPRvA9pH0eOxxDUSt3OhXyOLTJHjydkWLUBZRr229OjOgYlBeHD
	qrNcr0AS28dChEbD+W/cMSJb/9jqC737OQxrDXh9IwXfFzSwqv+RbBhodpT2PFRdJ/nior
	nma5aj0Wv6VrOhdH+SbLFTT7Jx2HGc8=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="KO6/DXQl";
	spf=pass (imf12.hostedemail.com: domain of vbabka@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=vbabka@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7261C41FBF;
	Thu, 10 Dec 2026 08:30:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31D301F00936;
	Thu, 10 Dec 2026 08:30:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796891421;
	bh=xlZ2k40wKOvHFh7HzyhunMALPe3kg5n6F4qscu6kTV4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=KO6/DXQlYv381foiNNf7IRJ7pSpog/KdX2CXG9cLYMHULByO1HFoJeH0wxS66N7Ik
	 LOwboJnwHL3MdrZhWWxk7Hfeg5ayYuWoR1pOaiLuStWiki+4OWUFB7Y/V2lUy3xnRx
	 DuCGi4A/6kC7cAgMsAgbwXXB90QQd4mnbm36gycgKjNFq0F++vhzJdYvaAKRxh+J+h
	 e7cNZ6z/ZreuqdR/hQ4kabXbrETgAacBmXCvQYsDgZJkrajZqzUr6oy1Wy2jLbBYm5
	 JX4GcNNFmtu73bZ0gVBDr1QGrZ/Sq/mWy3200r8pffEpARRKWLR3HkYobUZDclk99U
	 vRdk9kIaInlag==
Message-ID: <d93d3bd5-187b-4872-be5c-8f36e2254ec4@kernel.org>
Date: Thu, 10 Dec 2026 09:30:17 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/slab: do not check the cpuset if !allow_spin in
 get_from_any_partial()
Content-Language: en-US
To: "Harry Yoo (Meta)" <harry@kernel.org>, Hao Li <hao.li@linux.dev>,
 Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 Alexei Starovoitov <ast@kernel.org>
Cc: kernel-team@meta.com, linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 Sashiko <sashiko-bot@kernel.org>
References: <20261208-cpuset-nolock-fix-v1-1-673f4c4d1e2f@kernel.org>
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Autocrypt: addr=vbabka@kernel.org; keydata=
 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
In-Reply-To: <20261208-cpuset-nolock-fix-v1-1-673f4c4d1e2f@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 222D84000F
X-Rspam-User:
X-Stat-Signature: 1dh6sftgh3rwa8jjmnurjwh46y5gjy4m
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796891423-602996
X-HE-Meta: U2FsdGVkX1+rv5PEt0S86CSj3U9BMishj3dQLpkajAk7psYo/UTtmtSLyzaYLCssD2A7gEnz4o9/osISMo9/GwrzqHvZLT2y9OeWi5pro+1ElmXHbnC3caOKkGCND+V3UagMD60YWTWMU8oA/MEjNdkPc3UG8LiFVJrw87O7CAZB8XlTjHqbZo603MOVmkPGdnw52A82BGBubo7/byV8X7oH9mqxzbJFXwK/MG/O2cCqcXdQZxFFWTnmTf0NK2n+WM5uwnjc9uewl+/MiZRMAdjUBAuffRemAu86IczuLb+s3IKd9tpx1dn4SkkvegMWtXbeaul2cNA45VjgEMxdqBCSKalHmlNHRKpphz9nFe7jwnwWpXSfshVLBNAiBZGAkhvHnkaBnkNFwsAOWe0dp9euyRjSMadgCyyxomH1Hcr10e3tF+uWzrPlwi7LK7edjaEne80mFnjB+5NXgJymPmsMbvp4fGPO0clVeTNEuMn6FpfFsNR7K2s9VW0epnfGixpZA+slinDYaupB+3+1Az6bOFZ9czBOHz+xnSF78wbumajAfJX7ALm/VolOUFYCO5X7Yb9hWnnesoDesJFcBUQPQfwH/6aktBY3+nUG1B3XpRs67zTY1OxQdisDxiAoDwzxn9jqnDP4yDD3I3TBO/WfxA5jiBoHYOIk7uF+fXgQpId4PvGQ2RrSyAahRfJeL6qI0xvh1QkxUjM2dEeC2K3Pow/FwZ8cP/PzoSz+mlTxtYwmfNOhCb8WRRbRUQuvq2J7EWY32xwrYgrtCZ4SaRE5S9yiSWIN8YOlbZgXliaLn3RFkwqoTuuNOcXbW9vBtrk4MOqzQnzGJcdCZ7vmT+HyE8T5hK+DWynC/sWAz1lVD+coutA0xbYm/iZINtonnb7lU83jGeIP4nU1m7nx63ejT6d1+473AI61afdgGRMqXRKHay0W2sS9OIt0sFn7k/GEex7yZiFyV0tVj+B
 NsutF7Vd
 05mOFlW4FdFm2CLnfztcAabdfF92UMOWX+yk7woZKOpVHWg5DsN7o+ngfHDILhlVkyq1sGB9fVKw8cj5BgLlpQw3RleFg8XNjpOttnsW1cVIFhNAD5CLMa96lz4Oyb0WjBd1xfdYsCwTnnkhWN66WjKw8ieKRToJePI/hfO6F2rOwXqcz7xaCnt6kXprAAqavC6vVEMBpWyHy3WQF/GlJNdKeNQOKmnrn8pChKYIW9H1GvbjbslWMOmNS3jC7EMy8XbWx6WYAQ3w3saD+CN/OjGBeDiyRq1npzVPNVx+YMuAo1XUdZ8E09FG2nltYAhMd6HI0IfJAalYYP0TMtHvRHWjD/NgOcT5YX2dqwCbfXtU5PeMnIO59qFT92EeIh71I6/vMqwqgh6CK1ntCcTJFtnq79IrjRxxV8E6TnWXYnSigzo+NC2reLn2V4lxO+yzkieWcSWEo/skb8wdqrvdzpdci7It5uCg8l8dKhrYZr+0THU1T0e+df8SSjaa9IlGlQc+yHS/Q5TG7dvkKDMct8rvKA0s9LTxOjxu8aDzBIgNejitjnmEdZAgtyDgNTPFKuEtBPHiNY3sk+pFhnxyS2SdPLdq3ARXKfW6iwhgKQGgV8CdyC/zcfQCm668KsihKy+m1rwk8RvMHprOh0eLxq4fUCw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 23:36, Harry Yoo (Meta) wrote:
> kmalloc_nolock() allocations may acquire a spinlock (callback_lock)
> when checking whether a NUMA node is allowed in the cpuset:
> 
>   kmalloc_nolock()
>   -> ___slab_alloc()
>   -> get_from_any_partial()
>   -> cpuset_zone_allowed()
>   -> cpuset_current_node_allowed()
>   -> spin_lock_irqsave(&callback_lock, flags)
> 
> Calling kmalloc_nolock() in the critical section protected by
> callback_lock produces a lockdep warning:
> 
>   WARNING: possible recursive locking detected
>   bash/125 is trying to acquire lock:
>   (callback_lock){....}-{3:3}, at: cpuset_current_node_allowed+0x8b/0x1c0
> 
>   but task is already holding lock:
>   (callback_lock){....}-{3:3}, at: arch_rethook_trampoline+0x0/0x60
>   [...]
>   Call Trace:
>    _raw_spin_lock_irqsave+0x3f/0x70
>    cpuset_current_node_allowed+0x8b/0x1c0
>    ___slab_alloc+0x334/0x750
> 
> Fix this by not calling cpuset_zone_allowed() in get_from_any_partial()
> when spinning is not allowed. kmalloc_nolock() is mostly called by BPF
> and it does not have much to do with the task like interrupt handlers.
> 
> While at it, restructure the loop to avoid complicating the if
> condition further.
> 
> kmalloc_nolock() can now take partial slabs from nodes outside the
> cpuset of the current task.
> 
> Link: https://lore.kernel.org/linux-mm/aw7BfOwVJ0ghUIHT@minisforum
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Link: https://sashiko.dev/#/bug/linux-8c5a158f-912b-470d-aec0-8abe8a5d329d
> Fixes: af92793e52c3 ("slab: Introduce kmalloc_nolock() and kfree_nolock().")
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>

Applied to slab/for-7.5/kmalloc-nolock

> ---
>  mm/slub.c | 37 ++++++++++++++++++++-----------------
>  1 file changed, 20 insertions(+), 17 deletions(-)
> 
> diff --git a/mm/slub.c b/mm/slub.c
> index c0068a7e4739..300c5053241a 100644
> --- a/mm/slub.c
> +++ b/mm/slub.c
> @@ -4075,26 +4075,29 @@ static void *get_from_any_partial(struct kmem_cache *s, gfp_t gfp_flags,
>  		zonelist = node_zonelist(mempolicy_slab_node(), gfp_flags);
>  		for_each_zone_zonelist(zone, z, zonelist, highest_zoneidx) {
>  			struct kmem_cache_node *n;
> +			void *object;
>  
>  			n = get_node(s, zone_to_nid(zone));
> +			if (!n)
> +				continue;
>  
> -			if (n && cpuset_zone_allowed(zone, gfp_flags) &&
> -					n->nr_partial > s->min_partial) {
> -
> -				void *object = get_from_partial_node(s, n,
> -								gfp_flags, ac);
> -
> -				if (object) {
> -					/*
> -					 * Don't check read_mems_allowed_retry()
> -					 * here - if mems_allowed was updated in
> -					 * parallel, that was a harmless race
> -					 * between allocation and the cpuset
> -					 * update
> -					 */
> -					return object;
> -				}
> -			}
> +			/* Avoid acquiring callback_lock in kmalloc_nolock() */
> +			if (allow_spin && !cpuset_zone_allowed(zone, gfp_flags))
> +				continue;
> +
> +			if (n->nr_partial <= s->min_partial)
> +				continue;
> +
> +			object = get_from_partial_node(s, n, gfp_flags, ac);
> +			if (object)
> +				/*
> +				 * Don't check read_mems_allowed_retry()
> +				 * here - if mems_allowed was updated in
> +				 * parallel, that was a harmless race
> +				 * between allocation and the cpuset
> +				 * update.
> +				 */
> +				return object;
>  		}
>  	} while (allow_spin && read_mems_allowed_retry(cpuset_mems_cookie));
>  #endif	/* CONFIG_NUMA */
> 
> ---
> base-commit: 57b34986b6968a1c8b76361e83f4586dbe586b18
> change-id: 20261208-cpuset-nolock-fix-0e8795cccaaf
> 
> Best regards,
> --  
> Cheers,
> Harry / Hyeonggon
> 


