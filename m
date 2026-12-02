Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0C035606A330
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 14:51:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O98Xh5nG
Received: by kanga.kvack.org (Postfix)
	id A39266B05CE; Wed,  2 Dec 2026 09:51:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9C1366B0634; Wed,  2 Dec 2026 09:51:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 814086B0628; Wed,  2 Dec 2026 09:51:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 431696B05D3
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:51:50 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id CF1E4A0104
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:51:49 +0000 (UTC)
X-FDA: 85499332338.16.5EA4E18
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id 27E6740011
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:51:47 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=O98Xh5nG;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796223108;
	b=iH4tHacY96CzZhknW37mztOct2aJ9cNR4QYQ2GHWTgZ4NkgesRnhejgSRCD3Z1/K9u2MB0
	I9tT772kNfNCWOVIY5C1DDnXOAAClYkTGMYwHtPVcIrwoiKnkSDetwjIN8iMZ0g73dj/tZ
	WqmE2a2PpgB5qDduqTqkABuOJgY5DUY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796223108;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OzhtANC27M494VAWoYdXT9zdugJZdz7ez+JFE/lDpAY=;
	b=vbah+7/qENtOgFN7/yMcH2IEiKv1dJmPFcM1PDZC/jpkKIV9tqaaUjOCkxKqmJXuFO6a7Z
	t8AWCuRKJuVOLdZVYmtPUq0Z5S+DWcaXVIoHH0n9KhJBO37Uu8XtfinQo5E5wwPJHvIdxB
	f2KkvhoyX7vZifK+eIMOAQkDFDTsRk8=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=O98Xh5nG;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 87566456B6;
	Wed,  2 Dec 2026 14:51:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C58EC1F00919;
	Wed,  2 Dec 2026 14:51:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796223106;
	bh=OzhtANC27M494VAWoYdXT9zdugJZdz7ez+JFE/lDpAY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=O98Xh5nG4CPG0gLfvrg+TPPqOiX1j9WXZ5nWIBseHTaY/5k/vH+sp4mLGlzaUDqv3
	 Qh3f5Vb7iMS5wxqPwy58FPmYxofXDBlHv/8kQvH3Rg20kHCix3b4IflG6xNVXov6+A
	 3OfdHMCwJSUn3EmTc/oqlx8ZQ2B1wgtKVsuShfurY1F1/p4h4wvTXH0zgvnIfVGoQH
	 ln/pSVwVhx+RAkkYb0+VHDwOMwThrB+Sa6Rum3434e/YsWpL98qTsVcniCNCbzew3X
	 AstA5jcLdEHd0xEaHdzV1uUPTUYQxxORXHbGmyycXNIG68LZBpMlJwk7UPhv0AmFuE
	 cokEep1bmYg+g==
Date: Wed, 2 Dec 2026 14:51:44 +0000
From: Harry Yoo <harry@kernel.org>
To: Sang-Heon Jeon <ekffu200098@gmail.com>
Cc: Vlastimil Babka <vbabka@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Christoph Lameter <cl@gentwo.org>, 
	Danilo Krummrich <dakr@kernel.org>, David Rientjes <rientjes@google.com>, Hao Li <hao.li@linux.dev>, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, Michal Hocko <mhocko@suse.com>, 
	Roman Gushchin <roman.gushchin@linux.dev>
Subject: Re: [PATCH 3/3] mm/slub: copy only the requested size in kvrealloc()
Message-ID: <axAtX70XNAKQOaMK@thinkstation>
References: <20261201165256.1286791-1-ekffu200098@gmail.com>
 <20261201165256.1286791-4-ekffu200098@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201165256.1286791-4-ekffu200098@gmail.com>
X-Rspam-User:
X-Rspamd-Queue-Id: 27E6740011
X-Stat-Signature: d6xsf5dp6mdojwqkaeyyfho6tett16e1
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796223107-642336
X-HE-Meta: U2FsdGVkX1/Y6owiWOGonvDcL+KPV9Nepp/3TWbQsi21T/I50GeZt0GeWLt8E518AkffIrNHuzATFvcVEeGEFXStJl4cN5t0GcBeLXldnhkAKprnF3FZkfrXCBL3mymFVX2noDZqy9+ZZkgNvm7xH4+q92IbAZjExhSWNwzYYXxW1kcKNgwQZsvqZH+7hZ8+SLwOooHAqiTHW7tcSCZNyQl6XLIhjlaXHUIjcjUiKUezBFiFLO8VngVsJnFlaSEjh5PlU/20wjurKb2az+gn/08OceyC6uOph+DK9xVFr+V/zOR5cTkdm6EKlYxMjr8FdsDRA7Ixk1qUEHf9CAUmIIwBQruYovUmq0i/pw9lxukMjjUGggcUTJtc1IxrYDLs5R1WHhKCCViwhMdwH5Us5vvXzA0l9LWI1LxhQYGboN8agHPv/YP6IhPHQxPTBMrqu0t23STQqdCT4YBaDd0U7GvQ1ncULd2FzhE5QzxE9D3PsLZi9MFUUzQrex4MGt8tFp5c1RDAorKSPZ8lr80ty85TuIuO7jbDMnTxekAi4dlFKGw2IKmSAL5vIl/DFXdSGg2MDzDoGzbFQsxHYpy10HrOhmLRQUWObOFEtqeqZD1NGsadDwhZAgoGAocFXIGHJSlkffF38XOrUq2pQ0EM96QPpp9qjpi/fY6kgv4qbs3LxRnME6tYdUfT0xVwZMQYvNdJ0EZKnW690wi6vKtRBxf4B9Bt2PUl+0/gjZoQ/5eKJoFHtg3rNPTJwMSv7K3S29L7xc6WLZyUwb/gal/ZD4mTN4cvIrW56m6o9TmDs2qGFfM3E00+vqV+ZEwxK+TYQA13F722DFYbF3/KI92EtoXMndF/XkjSLzryEztAEs+ktI+Lf3LgIzWhHnWg66ZwcwrNJL56eyOGYF60tHx2CQiWKOhUX+C2lsZf6q1kKHg0uxXMiSYvfXRUWk+5kWCvrsx0vuAdWiYNWibvgFG
 HaAj+RLi
 2EQsMqXFl5Hw+Js1d7Ue84Xue6KnxcXOoFpGUxpyIde7OzQOI3t2fm1c5R2FmSceHxPMSw+G6zlWvvojPZvEllMHUjOtiyFkOuR7kVKz/+uKfar4dzsXGKkI7deJC/krRm7tz9UEYH2dyqHGTXcXcpGm8qZHl9vRqA4mmjF1zW885qLacCa/ro9rLU8/rrAGFZUGr7QgALfd8y5PP8mZ0NZsyHoVzRJOfbC8J50HOoAmPtOlQSbPA3PcfiksSVHvc6q6eH1Y7HkdX+smCoym8qo8uQe8JfTchU9iRxwgv2eMGRGrkVT3eYvKn4hkHwMdWQMk8O0BqsMXEeLKMbO2aWwfHFIM2rRVsI1rfVvHX/ApSqv+nJu3xbfUM+8YxNz6wHbCOQmccb5/aWgtrACIhYhagX31hgv5+/tFv5HIKUGMDc0DE/jyr8WKZ/CEOU5lcQ474L9KSyyWgCoaipOvBgYHo7/pBmvw7c+XabjgWq1YsgpET5rRWv/KVGw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 01:52:51AM +0900, Sang-Heon Jeon wrote:
> If SLAB_STORE_USER is enabled, the requested size is tracked and
> kzalloc() zeroes only the requested size.
> 
> But if kvrealloc() falls back to kvmalloc(), it copies the bytes beyond
> the requested size up to ksize(p), which might be non-zero even if
> __GFP_ZERO is set.

ksize() says "This should only be used internally to query the true size
of allocations. It is not meant to be a wqay to discover the usable size
of an allocation after the fact. Instead, use kmalloc_size_roundup().
Using memory beyond the originally requested allocation
size may trigger KASAN, UBSAN_BOUNDS, and/or FORTIFY_SOURCE"

> So copy only the requested size instead, like krealloc() already does.
> 
> Fixes: 590b9d576cae ("mm: kvmalloc: align kvrealloc() with krealloc()")
> Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>
> ---
>
>  mm/slub.c | 12 ++++++++++--
>  1 file changed, 10 insertions(+), 2 deletions(-)
> 
> diff --git a/mm/slub.c b/mm/slub.c
> index 8e6e900fc39b..9742c2825a06 100644
> --- a/mm/slub.c
> +++ b/mm/slub.c
> @@ -7272,10 +7272,18 @@ void *kvrealloc_node_align_noprof(const void *p, DECL_TOKEN_PARAMS(size, token),
>  		if (!n)
>  			return NULL;
>  
> -		if (p) {
> +		if (!ZERO_OR_NULL_PTR(p)) {
> +			struct slab *slab = virt_to_slab(p);
> +			size_t old_size;
> +
> +			if (!slab)
> +				old_size = ksize(p);
> +			else
> +				old_size = get_orig_size(slab->slab_cache, (void *)p);
> +
>  			/* We already know that `p` is not a vmalloc address. */
>  			kasan_disable_current();
> -			memcpy(n, kasan_reset_tag(p), min(size, ksize(p)));
> +			memcpy(n, kasan_reset_tag(p), min(size, old_size));

Do we really need this when kvrealloc() frees a slab object and
allocates a vmalloc object(), why?

>  			kasan_enable_current();
>  
>  			kfree(p);
> -- 
> 2.53.0
> 

-- 
Cheers,
Harry / Hyeonggon

