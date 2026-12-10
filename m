Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 89B10606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 08:24:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PQLKcO8M
Received: by kanga.kvack.org (Postfix)
	id 9F7416B073C; Thu, 10 Dec 2026 03:24:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9A7E96B073D; Thu, 10 Dec 2026 03:24:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 86F9D6B073E; Thu, 10 Dec 2026 03:24:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 556216B073C
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:24:34 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id D3269C068F
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 08:24:33 +0000 (UTC)
X-FDA: 85527386826.20.C42CF98
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id 1D5FA80002
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 08:24:31 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PQLKcO8M;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of vbabka@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=vbabka@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796891072;
	b=vC8uwzOZxcWTlTqPp0QQRs5HcCpKIUf9XkpOXXXVPGv0rhvw8TtwZGVwqLddVncWfgvwBJ
	syEyqv9hwdF0i5+KufbQirWPJbdg7r4ayhV/CLiROVhJM+5VcvZMklylv6W4NI+VCS7Wdm
	dMqoSV58d8aHZud6SX7MqRf40z8Q7GM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796891072;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sC2BFCSxmfGUVSwEs+q+sVJiVr94Yg01QAkePfhP9M8=;
	b=nJoa3Zogvq46tq6oBPnkcX8j0Cw1ROSIH7hktxJAnbyQJ6raoIy1rqCdQujiQnmEqyBHKd
	JM0516/4hyJmb6b9zAqSUiIMaz39Dy/MphP3l+hKT8Zn06SKHq9Fvs81y1RgA4TEsrmFgN
	Cd4XivkPkExMkFSQTcVF3Eub4Wg5YUE=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PQLKcO8M;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of vbabka@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=vbabka@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B24B862225;
	Thu, 10 Dec 2026 08:24:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38CC01F00936;
	Thu, 10 Dec 2026 08:24:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796891070;
	bh=sC2BFCSxmfGUVSwEs+q+sVJiVr94Yg01QAkePfhP9M8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=PQLKcO8M5WIJvzZhF7TvaaW7Ig7mTJ3mdxjMRD1QqbTM8woJApsLInuM2HfUb0unZ
	 AHmkXX5SQMYw/qQhAGvSaa1CmtV5jLsQwH1ffz+shKoWznTbXCUiOe/KOEAuK/ixc6
	 gmRpenDWsOT/GYSD8WPGzLoVJl1DLP1rJQ+AP9BxtspmnjuyRQo/yWm6yrX5TKL2J7
	 jnGHtU5eYFodPbNd1yrQiQgUuA3KWH0DJzgAGUNytlaALj0ptSy0Pdba9BHAhSjLYV
	 Lq5xeSC2hrF3mxJ3vMa+NqJ6Qk9afiOb6YTh9f+q6LgH7LTtk/B/pq0m+Bc2nKI1q3
	 03pzMa2Pf01xw==
Message-ID: <89f7aebb-c017-4589-b5a0-683bb61bcf21@kernel.org>
Date: Thu, 10 Dec 2026 09:24:26 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/slab: do not check the cpuset if !allow_spin in
 get_from_any_partial()
To: "Harry Yoo (Meta)" <harry@kernel.org>, Hao Li <hao.li@linux.dev>,
 Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 Alexei Starovoitov <ast@kernel.org>
Cc: kernel-team@meta.com, linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 Sashiko <sashiko-bot@kernel.org>
References: <20261208-cpuset-nolock-fix-v1-1-673f4c4d1e2f@kernel.org>
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Content-Language: en-US
Autocrypt: addr=vbabka@kernel.org; keydata=
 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
In-Reply-To: <20261208-cpuset-nolock-fix-v1-1-673f4c4d1e2f@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 6ejkw1e87uoxcjtt9nrfd5rsn4zg17d9
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 1D5FA80002
X-Rspamd-Server: rspam07
X-HE-Tag: 1796891071-256748
X-HE-Meta: U2FsdGVkX1+IWEsKv7Aguxb1gbaQmqlZ6Inkx1Y+QcpUikk9PMHlFZSzlvzGHI79VwZ7TgN9qp57POzCxdYyWj5sRvN/TTjXjRL2FH/ATtHPg7hbV6roM+oWbkXP4NiSG5Whf2I1uDeUa860FwJTGFoEd43qRIXrIii3I9M3tjKijYJuVtzV+JVqPtKwl4RbNBS+V5c7dXynajSMl2kpSClcjiig+GNhWx7BGMjYQ/junZlrbP2t0qr1b28jdrByl2G8SH83m+YFkDxnNadCts0YrL6+cvIYr7fmQ+EsWpk+no/PfTAzjqOMDlqP21yIHlyIJ/MAkbhNkJB5l3Vqm++xwO2BZOVHfvu1mOVEpE6u/RD8lG0qBJenzAnfeaMb1tp39xwZ4LMod+INEWF9K2FvPW5b+3LWKipkaWEDISD88GtT+3XAFOoYSJJorzixhaYrmWCOZJW9jOzBcILxClmeIE0DXZENWTIIypcwqDz3+FlmWK7clSzKKXaIYWs9PHkl53+MpApvWZdCWYhyjxHTCOhIWXO4T9DdC7rFKalOy+9Rs4i+gRL7SKR6iqryK/Kah0ErgyDuywSm9NhlmKHWxsBE8TvdquwQ5ODgr/zLcYB+1KUt66SVQaDKij+dni1Uoo3G5tNjgtuVTeUyCuuB+89wvQVgat5wVYQvQwO5k7V0VvmfLYISpSRWDsDa2iPiUxHrPBtp+BFQA7TMJpniSqPuwQEBDbd/eYyVo79ER4AbGYPBGZ8S4LER8fZ0fS8oXa6K2dMP5YNtmzBnaUbA+EVPpNHet1+DaapVAHU0AlrtRYEeJ9RUKgXKA5rZiqi/dFympsyAM/razTUzXTv3hVtPG11/7+R67Ln89SgmeoClw/XQuFV1hUCzbyCwXTZhWdqaGJMa5sL0hWbNAZ6z4tHV44bIg8MQRXnP2L1imQK++NNGVltpdEogbQRui4a5WKMJIhOUFmjiG14
 qFCMG0XM
 F5+wKS+0IHzVdHE02bccEjHK+TVMk+PGhfdPkg2Ie5IKEfqcuY325bBzMRTSAOKITC7zLQzOLKkAAvwkFdvpHMqTWs9VQg4GVPu7+QPQnG93GqlhUXoB8wG17BeN5Y6kEfbPLB70JZbxnWXjqrRDxAbXespDVu+vI58RePbSVnK0x86rY4BjpGZr0qWOoSWmmzwxmhpQTVkMd+rDRQDsYqkC1bejvyP63Vcbru3iZz0dERCsk0kVYWfHAINWuxjvmrIkr5OBV85fptIXOON0YIpfK5yARHiW8PigOlnGBzBUeNmU72Rtqv1Ya0lvPgNA8Dg6FQYLCgj6OxSWSS0759mxE9ejPgHINsTPQ985E2Vhvh7xWVbz3K5LAvlVUXLvw60ehwfOaNFFSUpgFmuYrtYXR5WSlZ4rczb5W7+HRDLrjUI58UMehJ67eRFoevAl87/7amLjkoCcCqo/NkQ3q2vVwyPY08dRVC3P9R9Qoej52gnhc9Op8EEIME48v2vQk+62MJ5AlQ7MUU8VEjjNt/O0rNl85kWdak24n3FHHj1OLPdsggut9qL0ibRENYi2iOh9HYKxoM+yiwxr+Hv8oINZ6sctYCeP0Xj1TnS1p+K7wQlPeGaRgpRjdoAGsacWlredBjYSI2UNVENtgCZ4rBidxdw==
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

Acked-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>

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


