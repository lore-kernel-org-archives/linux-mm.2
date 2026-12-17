Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E2B79606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 13:51:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=im48aCdj
Received: by kanga.kvack.org (Postfix)
	id B1E9A6B05BD; Thu, 17 Dec 2026 08:51:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AF6086B05BE; Thu, 17 Dec 2026 08:51:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A33DC6B05C0; Thu, 17 Dec 2026 08:51:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 796716B05BD
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:51:27 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 00CF21202CC
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:51:26 +0000 (UTC)
X-FDA: 85553612214.25.3F4D786
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf03.hostedemail.com (Postfix) with ESMTP id 1D4DA20019
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:51:24 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=im48aCdj;
	spf=pass (imf03.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797515485;
	b=n5FyW4W3GfAWzB3Gi2XspQGdWqUJeciBsoU77Oe8kdx+mWU2WQMnto9eRFyBY0EOVXXPna
	D/VP/Us+cuoEj7OyYw8Rdxcfai1u9SHr4En02sTzWFhuDZ5T13EzgXCTXenCTxywxaIEW4
	cv+/+k4OZKb1Pkukz9vvN78ltXVcm/k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797515485;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CWNmkqUuI5/FykyP3fXQrhUeuyONTbWkf+WsrZiZB1w=;
	b=Xdf8m25t1end4JYcqTkPLX4Xmm7pc8CDj9asnmJCnVNi8kPTzYqYZKfzpdOugPv1NR2aNG
	ItnVGF1by/UfvEqOWbKISQInYPz5FZACEhs4ucACGXMBQBWuGDXQkQohoh2CejixNIA5zp
	6xYRwht57PRhgd2WAXVTscNgWGwLuTY=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=im48aCdj;
	spf=pass (imf03.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 88CA761DC1;
	Thu, 17 Dec 2026 13:51:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B1121F01564;
	Thu, 17 Dec 2026 13:51:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797515484;
	bh=CWNmkqUuI5/FykyP3fXQrhUeuyONTbWkf+WsrZiZB1w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=im48aCdjA6LXlxI3XgCIJaLNgdAUYa1J9nV0yAQ/8/Xxfdcze3z78lBQPuceVzICo
	 3RSPXOuFLEq6bgtlKLUrmPP0xTurRzAzBrbnrPEmYZhqlYRz5vw7/ySsfOHmWMeIgK
	 MZG9X/xpMH1jJ71BRvPNcFH73u4umLr3flLV9jBOfk6+SDj0l3UUWEaYVb6sHdlhIw
	 WCw/MM47nzwEE+ozUZR3Um7+SjTcQXWWc7RMpf+Tmw7neCKERhrmNst7ODhb0P9Yd0
	 WL5hZeHfzzSUnJd06l9cZg12BDQM4a20IjYxG+fb8QdNBPMsZqI2GkRN2mjUvLnCbl
	 ahgABXnt5nBZA==
Date: Thu, 17 Dec 2026 15:51:16 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Jonathan Corbet <corbet@lwn.net>, Pasha Tatashin <tatashin@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Alexander Graf <graf@amazon.com>, linux-doc@vger.kernel.org,
	kexec@lists.infradead.org, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH] kho: docs: note that early allocations use memory
 without preservations
Message-ID: <ayPo1HVFBQRdjddz@kernel.org>
References: <c290893412df36aae1ce31d2abc0e9cbefaf0f1e.1796934988.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <c290893412df36aae1ce31d2abc0e9cbefaf0f1e.1796934988.git.chris@chrisdown.name>
X-Stat-Signature: nyupcsjshqzxj3iyh1uohruc1bor1js6
X-Rspam-User:
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 1D4DA20019
X-Rspamd-Server: rspam01
X-HE-Tag: 1797515484-919919
X-HE-Meta: U2FsdGVkX1/fV36YeWhAjAeLhFx9ASf9Y1pa8TYQ0nHMe/HZr7ziOROhjtvg9xI2zkNlFE/F6DJh2f+y6dTjrPp10GcvM3Xon4bqCytrX3VOG/F3wnbC/3TQG0NQf7aYDvyRqxStcNscMSaZ1GkYY/PgOKTukTr5JTMMEDBQoPrwyaRJc2tQP0C5zoNRh9wGGcw1UA2wfJy/T5/aK8Z6CUf1ouKUWgF8WwTR7vDqA7srCASM7EzLmUnNyJ4VewUFkDMP9wRDDr0kRl6b0LWbCn+dUGwEJfT2T1sya9FGL/HxHeDBOi7RhFIPCv1wr8/wVPErbJXGd9ZpnddW8BH3uAk1wsh8ihXE/Qi23yBre1xDvXNLU9DtXHhO97JVs9n4zLUVIVm6iVVFYQ+KwPCKUe+hG7iLxDCySlDfzKZ0r/1d1pdtulTClOb+CZM+ZseMcEL4ozwNCTDMy8SAUp+bwUUoYONKeoctdXGcjTmbHnNNrKm0v9DcZdqSLQKKpS8I9mAGqW+LvBGD1TVtHZ6JR+p7uhadKIk5Rr/iHjPAREtvagSQd000IVCQENtKiXIyy6mzPJb2AcUk3/wFzM1+ltQTfX/NDJ6xxw14OsBZLNkHWIyqQMWG1YO4261iK9wqPkNq9g+KCtQFnZMS0t54HC7dQ2JgFNVB6nY7OIIPKus6CmwntIluY5qjxYuvwgAlYOiGujTLQpAmr8xGolCAbyicnLBUmZpxtakoprNCGpADFoJuoie6u4gTHe6La3vJhe80hBKNe4bjhKV3MD0HpdG4qH+zPoh2cf+hvUKronmn+4/scgob6AlfcJ56QrTrr/Ze1sWk57V75+qS7swNN/GrzQe5wAo+rfydbX4ORcc/SeqEvlrCfW42v6+IIb5174QeIek+VlSSJ/BvFB7biYrMnsAJMPGb46pikPeBvh++CZKrXzmjWZkZrGqsNQhK3a7nVv/bP+w/QtqjYvU
 FSC7SOIs
 jtbL89aByBjwXEd/oEsGOPeY4I/iTizoO4dXzYIqihAfFSNopHrByIhPKHRNRab1lrfTTVBUwnBO0u2INdW8glFRWGuh0afxUhLY3FpjEQsapXzTVbtFm7WyRZI3Ios2yHdtB7NSFAnPuKfIrIv3ouQzRaG+RWl9kZUKmD0ITNCd9jU736qEmmmA3nItaQLKfjdjtbQdhUk/9dMu9+BSDfzpK9tsGVoHTnR6XF+UVMHrLy6EolZDya+vIEmgD6P1yd4tSIYGibk5NQHxsbCdGoTsihqCz5gF+5eFGdoxxs/OxTBsPpjki2Q57F2L3EVkgoqFZlTdHnWNUXnpY9fRYA0roETAd8nuex8d9Ge/HXrSuTmttZtvUp0v+XW5+Vgw1yiRD2IoNID/XoS75UOkGChQ1g1+82G/GEmOqa0mSphRnwdweX2971+jAGOX6FWP+wq+2MJVs0a2khFOETKDSp1+A9uEML2tA/OV6
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chris,

On Thu, Dec 10, 2026 at 03:37:07PM -0500, Chris Down wrote:
> The boot memory regions section says that after kexec the new kernel
> only allocates from bootmem until the page allocator is up. That stopped
> being true with commit 14773e2aa4c5 ("kho: extend scratch"). Once
> kho_discover_noprsrv() has marked each 1 GiB block with no preserved
> memory MEMBLOCK_KHO_NOPRSRV, memblock allocates from those blocks as
> well as from bootmem. HugeTLB pages that memblock allocates at boot are
> kept out of bootmem altogether, and since commit fdd843f2be1a ("kho:
> exclude hugetlb memory from scratch size calculation") they are not
> counted when sizing it.

This is too wall-of-texty :)
 
> Signed-off-by: Chris Down <chris@chrisdown.name>
> ---
> This is based on the liveupdate tree's next branch, since it needs
> 8bf088cb4aa5 ("kho: docs: update description of bootmem regions") from
> liveupdate-7.5, which mainline doesn't have yet.
> 
>  Documentation/core-api/kho/index.rst | 18 ++++++++++++++----
>  1 file changed, 14 insertions(+), 4 deletions(-)
> 
> diff --git a/Documentation/core-api/kho/index.rst b/Documentation/core-api/kho/index.rst
> index b09547e10ba2..92860ed1bdd2 100644
> --- a/Documentation/core-api/kho/index.rst
> +++ b/Documentation/core-api/kho/index.rst
> @@ -47,8 +47,8 @@ Boot Memory Regions
>  
>  To boot into kexec, we need to have a physically contiguous memory range that
>  contains no handed over memory. Kexec then places the target kernel and initrd
> -into that region. The new kernel exclusively uses this region for memory
> -allocations before during boot up to the initialization of the page allocator.
> +into that region. The new kernel uses this region for memory allocations
> +during boot up to the initialization of the page allocator.
>  
>  We guarantee that we always have such regions through the boot memory regions:
>  On first boot KHO allocates several physically contiguous memory regions. Since
> @@ -63,9 +63,19 @@ Regions that would be empty are not allocated. For example, there is no low
>  memory region when ``ARCH_LOW_ADDRESS_LIMIT`` covers all memory, and there is
>  no global region when ``CONFIG_NUMA`` is disabled.
>  
> +The boot memory regions are not the only memory that early allocations can use
> +after kexec. Right after ``setup_arch()``, the new kernel finds every 1 GiB
> +block that holds no preserved memory and marks it ``MEMBLOCK_KHO_NOPRSRV``.
> +From then on, memblock allocates from these blocks as well as from the boot
> +memory regions. HugeTLB pages that memblock allocates during boot only come from
> +these blocks and never from the boot memory regions, because they can be
> +preserved. Allocations made from ``setup_arch()``, such as the area reserved for
> +``cma=``, happen before this and can only use the boot memory regions.

I wouldn't mention setup_arch() here. Just distinguish "very early" vs "not
too early".

And HugeTLB part should be a separate paragraph IMHO.

> +
>  By default, the size of the boot memory regions is calculated based on the
> -amount of memory allocated during boot. The ``kho_bootmem`` kernel command line
> -option may be used to explicitly define the size of the boot memory regions.
> +amount of memory allocated during boot, not counting those HugeTLB pages. The

The free memory KHO finds is not necessarily for HugeTLB, it just happens
to be the largest and in some cases the only consumer.

> +``kho_bootmem`` kernel command line option may be used to explicitly define the
> +size of the boot memory regions.
>  
>  The boot memory regions are declared as CMA when the page allocator is
>  initialized so that their memory can be used during system lifetime. CMA gives
> 
> base-commit: f527cc23a314f16773b2d1f75cd57ef08d1f2f24
> -- 
> 2.56.1
> 

-- 
Sincerely yours,
Mike.

