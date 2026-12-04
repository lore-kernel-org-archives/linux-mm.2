Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C72F2606A32C
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 09:06:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SeCmY5O4
Received: by kanga.kvack.org (Postfix)
	id D48B06B05B2; Fri,  4 Dec 2026 04:06:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D20646B05B3; Fri,  4 Dec 2026 04:06:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C35A86B05B5; Fri,  4 Dec 2026 04:06:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 5D9AF6B05B2
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 04:06:41 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id CD405402F5
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:06:40 +0000 (UTC)
X-FDA: 85505720160.23.11D03FD
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id 0632F100004
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:06:38 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SeCmY5O4;
	spf=pass (imf05.hostedemail.com: domain of vbabka@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=vbabka@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796375199;
	b=0Ihhqp4CuTL9/fCye7qulXgo4jw9CtuLZ04NUESBUdodxf03p0EbM0eR03yAmKzbIWGgv5
	+Xw9VBhFfJYl/YB+LbC4T7M7Vcah3kiaxBwvb/jk7YD1kdUzI9rzAJL0MuCEZeacJwGesq
	r5yT7VXiSAnF+FoRzURUgT3K4k5WMPs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796375199;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bUJbQWXKdl4aSNIzz5ITRakjZD7EhMlXWlROSwGLO0E=;
	b=N36rc37hkurX7o1P9MPy3rZof0l6Z65R1/84XuQlmumx2fzEqA9wCqA2gGSlF2ES0JpTe+
	GNz+1+nSifQULCgD3gaxYmAjk+poHE70DdyOe6MDDhwKb2pKZ7/b8wCyL74XqXfzk3ff5/
	bnharKGW4fcUrZoRDRR6JDS6l9AbgXM=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SeCmY5O4;
	spf=pass (imf05.hostedemail.com: domain of vbabka@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=vbabka@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 48E2741AA2;
	Fri,  4 Dec 2026 09:06:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 030CC1F000C2;
	Fri,  4 Dec 2026 09:06:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796375198;
	bh=bUJbQWXKdl4aSNIzz5ITRakjZD7EhMlXWlROSwGLO0E=;
	h=Date:Subject:To:References:From:In-Reply-To;
	b=SeCmY5O4XydZLsg8klNoD8IzWCFBUHXBdkRT7W8IKIR/YiwrsyIQhc8Tz9Rx7U9Yp
	 6S1vfVrE6THpLnWYeXOzvzrGmR0F5NehnvMm7iQBf6SwQ3aHANscD7GnX1L3RbutE9
	 X+Z4z02mv2tIemrf93iZ+ejsVWDIoYEaT6MqC6rAwEnQ62i1dgHJIEtV4GXfU0QjWg
	 Drta3gNTX1kS+xUpk41pIk41z8qnIdfxpGCulzB4/krPNfBrKeVg+hNv0SdIlzAeQO
	 YdI9GF7FM9jupZFyDM+gDZEL3l4ZcoIVxWaot/upr0Gf9ngTeb8K94nBJNK1WEsMWj
	 S+mm9SVX2t46Q==
Message-ID: <b0320d46-3790-4f72-81e5-402ff3ec9d7a@kernel.org>
Date: Fri, 4 Dec 2026 10:06:32 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] mm/page_alloc: Move PF_MEMALLOC warning to nopage tag
 in the slowpath
Content-Language: en-US
To: Wang Wensheng <wsw9603@163.com>, hannes@cmpxchg.org, surenb@google.com,
 mhocko@suse.com, brendan.jackman@linux.dev, ziy@nvidia.com,
 akpm@linux-foundation.org, chrisl@kernel.org, kasong@tencent.com,
 shikemeng@huaweicloud.com, nphamcs@gmail.com, baoquan.he@linux.dev,
 baohua@kernel.org, youngjun.park@lge.com, david@kernel.org,
 linux-mm@kvack.org, Jan Kara <jack@suse.cz>
References: <20261203142306.468748-1-wsw9603@163.com>
 <20261203142306.468748-3-wsw9603@163.com>
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Autocrypt: addr=vbabka@kernel.org; keydata=
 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
In-Reply-To: <20261203142306.468748-3-wsw9603@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 0632F100004
X-Stat-Signature: in9r7nmrrauko9u9y38gaywekypw3s75
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796375198-303376
X-HE-Meta: U2FsdGVkX1854aWk/LynFj1WPq+XWqkm9fH3cuekrr9fPnOLWoYXv2WsQajv1vReK20UnwLPQamNE9qQsg2elRuIPYfBiaLTKkNlsijdCPCZTL++y8fY0VdC2Iy/DNylLiJP+kqfyUB5qiZC6ncWxMkB2z6yYWb4YZG2vj8FHxi+a++O/okuubFqvxkWrLSxGe5aozbporn41AmxU/AbM/l97RV0Qk+lVxoX4nKhQbVehOSW8sA9Ae22frss3UyLPvTyRokRiB1dGqCevuF2tWvZ9OVRY5lsVDGZe/29TrSAIR3p9eRPOQMO2fYJ7E4k+R++cxn7xIH0UkIWOCPW//XzUCfJyIUHrvPlWfDrZtboBrdpkBdkoaKaqA3Lz/7dUEAbfaiBBonl+aUhDXBxIqLcfUYYFUJVLlVTZia3eWwsZTjAKjMvJtAbTaBUJgQs3EZ2eHtWwF7b1OpotT3OQtcXIHWrV7Kz9JpcLnFltIsI+Sw09XGklh6TFHMsguvJSi0nHDcpda4M7hB8ZINOIvYgulorHA1ij4/VhDpmhdvS2oEW63c0AftJkCwZ23hPSA8RuLRgsJ1Tbf/oSWk5Y5uKi24YMaLhgjTzCKQyTLFSETtcRaPVEhMuv8uMBD+juOEVron11b2/X0tjSOYlPsPFowlaPoM1dQtu7aaaBSDcqXiQYZuafxEnQPsqtKLfV9p7VAW/wWhHxgGRaG0XtSAjp6jTqpqkpuUug6vU0Tse1VvBpgiuGjF8SoJKiWaJsQCwY06Fs1KKsTOQaSu4m21ZAHFdCWqM4ZziLsYHZ71CdQNGugG6S9gDAVvkdrJtJN1ZnL0ynI9JIPNkkeOcMxGLEfwvpQUdcgA29ZncHNbw1PBRQbF/yB+NZmlorW+d8H5fKmvRQdh9SgPvUsqyNWnMDHjqwOPThHANVGol6q3MrBmZYmPdPloha1OIMH3iaBB1IjjTfKeogXQvTPu
 k/SZWXMn
 spDhXmGro0xrL1bnU0lFJLZp86qIZa4We1GxOqtAmoYU3p73oXqqBtyyek006ge5k6soc6Pqn/+wcppi1fb6CwFvyCUYpEXUw05JFsk0E5C9TD1eFR6u0BWs5DR3b5R7eOWFfaySRUjfM0eiK7k5xyOhGkd+3afmfzjP2dVjrg31tRkpV+owdSmUOCaveAIUo2jMnaGdC93OFQCmyaydM92hKhcPQl2wdLUMbfPhPruadkaHsZGsKFj+jeTCmESJQLtfajyMAnlUxs9coszMq2/1kiTUDYz3uoHdlKKhAXb/3ss/Q7nSYCZYSASWJYXeFAyTKGVR6tjrl+QNhouLisZfWWDUUgZccBUZlcKm/r5mgoO2/Gnwk6DE0K8eqsyTZVcMEvQhsHcaVBTWQ3SNOA6MCFy/oD0euuiiBL7zMQt0iHumxW99Q6Yj9gwWfp0/HlxExOedTxX1SRGJwDaVp76M13OA6lPedZ9AtGmQs3+in1bMi2wxCzEm1RqilnGtnjgukKfCd8U64eGwW/om5ksLK7ZvwC9ShXRCQuMdUSDV3Dpo9sZ//pB2DekJj4J0JrK1lwZ3jvCDtnz0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 15:23, Wang Wensheng wrote:
> It is not uncommon to enter __alloc_pages_slowpath() with both
> PF_MEMALLOC and __GFP_NOFAIL set during memory reclaim. The original
> warning was placed where an allocation attempt had failed, intended to
> alert about a potential silent stall: with PF_MEMALLOC, direct reclaim
> cannot be performed, while __GFP_NOFAIL forces the allocation to keep
> retrying.
> 
> Commit 903edea6c53f ("mm: warn about illegal __GFP_NOFAIL usage in
> a more appropriate location and manner") moved this warning to the
> very start of __alloc_pages_slowpath(), before any allocation attempt.
> This causes frequent false positives: PF_MEMALLOC allows allocations
> to ignore watermarks, and the fastpath only checks the low watermark,
> so the first allocation attempt inside the slowpath is likely to
> succeed.
> 
> Move the warning to the nopage label to suppress these false warnings.
> The following calltrace triggers the spurious warning:
>         __alloc_pages_slowpath
>         __alloc_frozen_pages_noprof
>         __folio_alloc_noprof
>         __filemap_get_folio
>         ext4_mb_load_buddy_gfp
>         ext4_free_blocks
>         ext4_ext_remove_space
>         ext4_ext_truncate
>         ext4_truncate
>         ext4_evict_inode
>         evict
>         iput
>         dentry_unlink_inode
>         __dentry_kill
>         shrink_dentry_list
>         prune_dcache_sb
>         super_cache_scan
>         do_shrink_slab
>         shrink_slab
>         shrink_node
>         do_try_to_free_pages
>         try_to_free_pages
>         __alloc_pages_direct_reclaim
>         __alloc_pages_slowpath
>         __alloc_frozen_pages_noprof
>         __folio_alloc_noprof
>         vma_alloc_zeroed_movable_folio
> 
> Fixes: 903edea6c53f ("mm: warn about illegal __GFP_NOFAIL usage in a more appropriate location and manner")
> Signed-off-by: Wang Wensheng <wsw9603@163.com>

This is just shooting the messenger. The real fix to this issue is here:
https://lore.kernel.org/all/20261201105733.18997-1-jack@suse.cz/

> ---
>  mm/page_alloc.c | 25 ++++++++++++-------------
>  1 file changed, 12 insertions(+), 13 deletions(-)
> 
> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index 2fef4092c913..abdf4ba3f757 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c
> @@ -4823,19 +4823,11 @@ __alloc_pages_slowpath(gfp_t gfp_mask, unsigned int order,
>  	can_compact = can_direct_reclaim && gfp_compaction_allowed(gfp_mask);
>  	nofail = gfp_mask & __GFP_NOFAIL;
>  
> -	if (unlikely(nofail)) {
> -		/*
> -		 * We don't support __GFP_NOFAIL without __GFP_DIRECT_RECLAIM,
> -		 * otherwise, we may result in lockup.
> -		 */
> -		WARN_ON_ONCE(!can_direct_reclaim);
> -		/*
> -		 * PF_MEMALLOC request from this context is rather bizarre
> -		 * because we cannot reclaim anything and only can loop waiting
> -		 * for somebody to do a work for us.
> -		 */
> -		WARN_ON_ONCE(current->flags & PF_MEMALLOC);
> -	}
> +	/*
> +	 * We don't support __GFP_NOFAIL without __GFP_DIRECT_RECLAIM,
> +	 * otherwise, we may result in lockup.
> +	 */
> +	WARN_ON_ONCE(unlikely(nofail) && !can_direct_reclaim);
>  
>  restart:
>  	compaction_retries = 0;
> @@ -5124,6 +5116,13 @@ __alloc_pages_slowpath(gfp_t gfp_mask, unsigned int order,
>  		if (page)
>  			goto got_pg;
>  
> +		/*
> +		 * PF_MEMALLOC request from this context is rather bizarre
> +		 * because we cannot reclaim anything and only can loop waiting
> +		 * for somebody to do a work for us.
> +		 */
> +		WARN_ON_ONCE(current->flags & PF_MEMALLOC);
> +
>  		cond_resched();
>  		goto retry;
>  	}


