Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5E173606A685
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 01:18:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=m4nvcNp1
Received: by kanga.kvack.org (Postfix)
	id E1CCF6B05C0; Sun, 13 Dec 2026 20:18:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DCC9C6B05C1; Sun, 13 Dec 2026 20:18:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CE2646B05C2; Sun, 13 Dec 2026 20:18:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id ADBCE6B05C0
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 20:18:02 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 41942A01EE
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 01:18:02 +0000 (UTC)
X-FDA: 85540827204.07.48D9225
Received: from mta1.migadu.com (out-38.mta1.migadu.com [95.215.58.38])
	by imf15.hostedemail.com (Postfix) with ESMTP id 0092EA0012
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 01:17:59 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=m4nvcNp1;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf15.hostedemail.com: domain of baoquan.he@linux.dev designates 95.215.58.38 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797211080;
	b=8lDeavCPKV9jPuvl92HEVciosFpUpe52SKa4m3c+C1VxMQxait/Zrt9I51tQvNmh7srRum
	8adInftGdSlnhLEjP6PVDaFvSJy+uYKDWwxjI8Aerf9PN5YJFh9+IyXF04Eq1aPIJDPyVf
	EaFiKLRHBjGi10F7ixM3DYZ4mxJEaOs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797211080;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6kVxcibCh4JrrgQQK8PL2HyUtScOJQ1v8cS3Qduhit8=;
	b=A0J98d/2xl5fB1wo+E1FEvOHihriEAvYxvQPBbBPOt+Ifo4d0OdQfX2P0X7haTWl7gHxJ2
	ro0X5kuBcqevxjadSOUl/pBvBt78/OdLHbVPEuXYcXUMtTO5efR2BbhyuiMZdmYN1tKZTC
	ZelOQVCiXM5/8wgWxo/9RKiI0mTSLNA=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=m4nvcNp1;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf15.hostedemail.com: domain of baoquan.he@linux.dev designates 95.215.58.38 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=9hKx/wXjgdZZymuvlvYdxUHZdjjFEearcH+E55f8lyc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797211078; v=1; x=1797815878;
 b=m4nvcNp1qa+ODISJ17b0EmdY6Rqdj2uljBFGYycIGDFizF3hsZrVCRKAEIehet581LPmy+y5
 iMQGTQRLe9I8Av/0f6fkUeLHJnwIUoSBA/1grqzFjiu0HtPBmy4G10P+27cd1t9sFOj4wkrFtSq
 JKbkYaJbBeE9wgL08QfEniaY=
X-Envelope-To: linux-mm@kvack.org
Received: by mta10.migadu.com with ESMTPS id e8f4def157297cff;
	Mon, 14 Dec 2026 01:17:58 +0000
X-Mizu-Trace-ID: e8f4def157297cff
X-Migadu-Flow: FLOW_OUT
Date: Mon, 14 Dec 2026 09:17:46 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: "Uladzislau Rezki (Sony)" <urezki@gmail.com>
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>,
	LKML <linux-kernel@vger.kernel.org>,
	David Hildenbrand <david@kernel.org>
Subject: Re: [PATCH] mm/vmalloc: Fix __GFP_NOFAIL retry after mapping failure
Message-ID: <ax9DujFbczWnX76S@fedora>
References: <20261213181635.2596444-1-urezki@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213181635.2596444-1-urezki@gmail.com>
X-Stat-Signature: wogg3drsx8pcbcmad5q5df94kah3bxz9
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 0092EA0012
X-HE-Tag: 1797211079-712800
X-HE-Meta: U2FsdGVkX19GLk7NKuWD1vHoG3sChijXIaQ/8p7gUwHGGipzrn/mB+wNK/Wcu5+zfSh4z0XiqpOearJLPc97F7npH7G8Kc6QJ3WkWvDn2FJN2voxVid/ZApc/dGaHB/2eJPBu0JAQY686WLjIe0g2pv8Jo2iIaNxOmaeZIQin6HbDVzMueypx67jm+GM7/mSEP3ypgpR5ZoiFgjqFPQEIlXdUnaRWcPDm2Fa7GX2hHmAQbZMNl1MeZA+JcpmxAdAWFnt+tMVErP6OvhnUSea7wqkUmNcchvXiWxPH8g3ukUnp0ff2gdXiLePHGG1wAB80wvdryX49GBx3EWiGlIKi+OGsqqQYXVkUtWiBAYnLjSEaq17DRma45dQygJDbYcFoIBy166+VzuTUpTrCDacHjs7u0MdN0KA4Dkd4S3sKeGdNoEmBEt5mazoFlG8tHtwOFmdQLkN971+rekHcWP6I5FTnq5of6sloR3Zbi09fFz2iVy3edlfbQLzsbT/XTCPXzBU5nXxud6TKRleMlrwEeEl6qC31fBt7cULDH7RPsNZ/xe26BUnDmgt/8xVcYQ4/FKJmf1hd00+XYdW1uxEAJYTs7T6Fv7AQruJ8cKYZkczJSCiDBuNYVDcXwy7ZNJUx8VqhKtpStlFGaH6AontbrjoHboz/96rxmmv+y0d13SzY4w2N2Hhn/ueXfwVles6O+7E/mgsLHti5j8FvTl6/+dP59KAMXvN6OQk8ofGiUgJ3T+PWuq9rLumop+PDmvmAc3Fc+BU3PIRWwr+IaVFzMvgc+a+au6pUp7IdwTREu+FOYQM0h/NPsaaBVURQRwXU+PquAZZWrz/RAp1uTBa2ATqtgtEm1BK9Tktp0or9BJbg6V+WvOt65J6XVk+dCCo/svcbyFId/IKXyRgKvula0cep9GSBy7CYz6fhoe6mNeHS4BYvnvlKsFuauKHJzgz2gLH7AVvUhJqh5WjuDq
 pFY7AjcC
 Vz/Uk4jPCXU4oHtEM+B+4oF8Ozr1Zyoxsl+WCdf1Oh5omVvCXdCQZ2V46krVuqjCpfgPQyI/Hf2W7K3vXzYMALw2jyMtArzxrYZs7euY4mSbRNqVP6KMVUGJaqVNfIU48Z5Dj2Ie1i9Y/dTDa6PURL75Ia+b1o8XvaxTF79RV+oM7YnB4Nww7NutYxgDpGNYXfvvujBOP0zAaQNZzAn6/W7xQFDTHJCtNt3uTW51dotSEWSOS+OUOco1bJHMcKMYUofaaL4kCGW5eQtJF7FRmVdniVwK2LcdeAzvhPlSykKW8qb13YnhBVyJyaPF3xBPzIUo8ILgPOgl3uPsWtK0vvN8Q5gHhtKGBX3jnWCE9Bx1/eyZKeuFPC6Z7Oi7Riz3CJtXvjBOT/0evqHes/YzanrNVGimb4dxgf0CyewG3IaGEq2wB5kvXGJyZ6Z5vpO22MEHOn82eR9G7EJ6KY9LFrJoMhq1LInqmo8Oyb8KNSp51/WdPHXlr2Q2aBUWRXIlyW+1msIddT+cjCq55o+DjH7lO+/lI0SmmjSZn/0huGiAIuzVOWPKjk/Of+9N3R51AC05Q
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/13/26 at 07:16pm, Uladzislau Rezki (Sony) wrote:
> __vmap_pages_range() may fail during installing PTEs. When
> __GFP_NOFAIL is specified, the attempt is retried without
> clearing the PTEs left in the previous attempt.
> 
> The problem is that, next attempt will trigger a kernel splat
> if PTEs have been partially installed within the mapping range,
> the __vmap_pages_range() fails and the retry loop never makes
> progress.
> 
> This can be reproduced with a map fault injection:
> 
> <snip>
> ...
> WARNING: mm/vmalloc.c:586 at vmap_pages_range_noflush_walk
> CPU: 33 PID: 2091 Comm: vmalloc_test/36
> ...
> <snip>
> 
> Fix this by calling vunmap_range() to clear the mapping, flush
> the caches and TLB before retrying.
> 
> Cc: David Hildenbrand <david@kernel.org>
> Fixes: 9376130c390a ("mm/vmalloc: add support for __GFP_NOFAIL")
> Signed-off-by: Uladzislau Rezki (Sony) <urezki@gmail.com>
> ---
>  mm/vmalloc.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/mm/vmalloc.c b/mm/vmalloc.c
> index aeb1cd4a5385..ff04b4581dc4 100644
> --- a/mm/vmalloc.c
> +++ b/mm/vmalloc.c
> @@ -4153,8 +4153,11 @@ static void *__vmalloc_area_node(struct vm_struct *area, gfp_t gfp_mask,
>  	do {
>  		ret = __vmap_pages_range(addr, addr + size, prot, area->pages,
>  				page_shift, nested_gfp);
> -		if (nofail && (ret < 0))
> +		if (nofail && (ret < 0)) {
> +			/* Remove PTEs before next repeat. */
> +			vunmap_range(addr, addr + size);


This is rarely happen, and fixing it with simple but available code
looks good to me. We don't need to spend much effort to optimize the
code on how to rollback.

Reviewed-by: Baoquan He <baoquan.he@linux.dev>

>  			schedule_timeout_uninterruptible(1);
> +		}
>  	} while (nofail && (ret < 0));
>  	memalloc_restore_scope(flags);
>  
> -- 
> 2.47.3
> 

