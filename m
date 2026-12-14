Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2F476606A32D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 11:53:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j1aKYmOq
Received: by kanga.kvack.org (Postfix)
	id 52BAC6B00EF; Mon, 14 Dec 2026 06:53:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4DBED6B05B1; Mon, 14 Dec 2026 06:53:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3F17C6B05B2; Mon, 14 Dec 2026 06:53:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 1E5AE6B00EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 06:53:25 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id A41EA120335
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 11:53:24 +0000 (UTC)
X-FDA: 85542428328.01.F76E0CE
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf25.hostedemail.com (Postfix) with ESMTP id 06E86A000E
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 11:53:22 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=j1aKYmOq;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797249203;
	b=ng83ZYyLoFtnk4H4Wj5d/hvTGDAZAAfKv1je40kTBhYUt3gUi45TkyiShco8AcXE8LNYSy
	p86avQxqFTpRopB9P3CFvMCuNxF/8VI5f7uTnA+Ln4Vo0wulQv3rw+2cPMpUdcrdhEbUKK
	Opn3a8YUJlP7xtj/LWhtzG/Z2eVqTOs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797249203;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=TGdMS925WYW6zb5I0bxhbdiO+0eSVCcW+3N2nrclhTY=;
	b=TQZIu9/IhlIj4nS08pnMJ1G/V4+/CZYSmYtdPEyrjzDqs38WqzT9R+DqI17ajoCmuFosHZ
	ej/70P1HSmC/4sPcckLOhGzg94lsIv3VfI93Jzzz6E0KFSMTRsvZh60fdNcAfdYbKTS68Z
	guh09/oofOy45/AFR8SsWGti/6cmsPs=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=j1aKYmOq;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 719D560ABF;
	Mon, 14 Dec 2026 11:53:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 433F41F01563;
	Mon, 14 Dec 2026 11:53:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797249202;
	bh=TGdMS925WYW6zb5I0bxhbdiO+0eSVCcW+3N2nrclhTY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=j1aKYmOqI9VfwCuI+ZVgG/UdKXEvvfuuXJAYmTkYLUjLMAzqjeaPQgp6WHhafvJ9a
	 xEH5O2mm/THT8YB3oksCi00brzzJN/7XbCb29XF9zqUdsG9NwFWP4HzwpMUh3A/j4C
	 rKMs3+ZXBGAGCENV1FvnI+flTJq9/UoB9EHjAM+xekK6ScsI/dcYx2OSa7zF+Ip/Xv
	 tPlcL2cpq9O0pDobeTJD7ZaNckDHd2h0Wggfz3LDCCQ5dIii9D/MXdGn0J1Gk9s6ZD
	 Z277CclC41imlGxyOjOTWRZR3k3/YkzlBzH1PUxPdtZuoS1gCKOizazTKqX//KG0rO
	 sBBXegctXebzg==
Date: Mon, 14 Dec 2026 11:53:17 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Heiko Carstens <hca@linux.ibm.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Uladzislau Rezki <urezki@gmail.com>, 
	Mike Rapoport <rppt@kernel.org>, Alexander Gordeev <agordeev@linux.ibm.com>, 
	Vasily Gorbik <gor@linux.ibm.com>, Gerald Schaefer <gerald.schaefer@linux.ibm.com>, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: Re: [PATCH] mm/vmalloc: Acquire init_mm write lock in vread_iter()
Message-ID: <ax_YMWOA9qWFuaB2@gremlin>
References: <20261207103311.3071224-1-hca@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207103311.3071224-1-hca@linux.ibm.com>
X-Rspamd-Queue-Id: 06E86A000E
X-Stat-Signature: 4h4my7rxkraahqxjdsbwhde977pnqxoy
X-Rspam-User:
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797249202-219697
X-HE-Meta: U2FsdGVkX18n6KBZKdbp5exvTk2EcKLGxUAH66UC0pb8yHeip/uVGg6LhuC0I4ERTDd0tZ4zf4Q1nT9cxxy+eEBn0+7q/RRzotLt12s1ZVbdS+c3ykPc4KhOmU1shlm+YGd/Frc8E9jFie8xlJt5/M7kT62z2t5sx2pJqLFMxWqCYYtlwM6U78Cnsj5XaaMrA8Sf2woGnN2n96AfRFk0ynxTL8COh0v3DwchByHUmf/QJz2k4yKFR0eKByw6KI6TOWqfrhqxtZWTt+i6xJLkMVjucCP3y3xe3DvKAPWCjsOjHPX8VzdtHqN+0RkQMRG+Y1OxK/8qareF0ZP6hvvLyMgpjPEjXQreh43DUUWEAuxNzSiW2jCFsokJwhOwv8slMTJ6U9GNrIC8oByapw18YtOYN/RivBuOQ+RhDnfJS7URMnhtseurhpMfLjWCDMEUP0ORoqs68XWXfsxedf6TYJZO8Havn/ZtK3OSLiZ89X0WxW67FDovasE4XmLn2LcTj9xtWQOjkBeWT5zrIobLOO+T8j+CSqv6JqFjsQwmuFlK4SDKwMYTlTF5L1Ev5JCNlRky4RnStb1ysZf/CBVQ4F4etqZ070EVvsM1laBAETpfs/B4J4gTTzcO+h9qv609XfD/2K4lxFqRgBHFRwfI1uzIwC9wLuO9P2aVnRZKSgEDkx7gFJfeI+4L5Nphuw+rpU4zXY0+nNi6CwipEZRVf3g/YfTUKnoPaHtPh5F4NgJJ5RIAuRvW/cnDUTq8Dc6ggNNup5LyCfEFgMTJLDukR76LzmTVWWre92gILm4XWVBCHj0Q4WXc5t+e47IyVCJqY1FcBTBPUkUmjWSruYCF7p+6d3M9OYnfbksicSPquxLgfxHUtPlXax2RIDt10rc3F1yjuEiMTKWkNe5ub8UY2B7GLkxKNlNBcXZ8FbruabjksRHLf/HnocweYTIx7erWqeUgiDz+i8+591RpzVh
 RXbX4Ckh
 0tZNn2SEOI7et8zlMgPZN9icVzp/tNFQKLQyuGldm8YNSNbhSKth3CAczFqNUlG4Gco5R5kyPnJf8yFbJzcF/fkchMzAlEaUGXUD5vXrydoLh2q/N8PqxSfALmgsCa48G4Ys9ytaVjwYJiVcbuxsAn7GyMyLZP2EOS21IWM3oajLa3GL5+JBsIbMySOgMlPoTVZ7FgWjomsP2H8c4tNP4q2kTS7DYtPuUZuN7H5mrsSrr9MfHnYnIhXx0HpjjBV+S/t2nLN9UBaYk6YLGvrLcI4IOjUvo5bqw5+FOAPVIo/SaYqDNa6Fsd3lZlUGOSV7vret86RsNlxpbra1zxHUg9EBT3sNkl7biNWsBYGSpxCOg56MKwNsbWQD9VU2r+VVk8/KOloxDDoaNwiiFA+lo8U/EKlRlJS1CH6t0DJSQqBAqNc7v4PKZ6solzs6tFFxKZTWRrUggR7kV4D41AnU2TyZ8OzwEEFqgeFX42+RJaM4YoLP3A8U1vo5oFENM9NZHqeDcUUK3d+lj6Q1+zA1hiZLmxRMark9U9EaNlzzk3AcOOQVSXxDIBpijhjSO7Dy2RtlP
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 11:33:11AM +0100, Heiko Carstens wrote:
> Reading /proc/kcore calls vread_iter(), which walks kernel page tables
> via vmalloc_to_page() -> __vmalloc_to_page() without holding any lock.
>
> Concurrent page table modifications, e.g. via set_memory(), can lead to
> use-after-free races when page tables are collapsed / freed.
>
> This was reported by Sashiko [1] on a patch series which enables large
> vmalloc mappings for s390:
>
> "
> __set_memory() holds only init_mm.mmap_lock, while /proc/kcore reads
> live vmalloc and module areas through read_kcore_iter() -> vread_iter()
> -> aligned_vread_iter() -> vmalloc_to_page() without taking
> init_mm.mmap_lock.  Live initialized areas such as BPF program packs
> (alloc_new_pack()) call set_memory_rox() while visible to vread_iter().
>
> CPU0 (set_memory_rox)              CPU1 (/proc/kcore)
> __set_memory()                     read_kcore_iter() -> vread_iter()
>   mmap_write_lock(&init_mm)          aligned_vread_iter()
>   ...                                  __vmalloc_to_page()
>   collapse_pmd_page()                    pmd = pmd_offset(pud, addr)
>                                          ptep = pte_offset_kernel(pmd, addr)
>     pmdp_replace_kernel(pmdp, ...)
>     vmem_pte_free(pmd_deref(old))
>                                          pte = ptep_get(ptep)
>                                            <-- use-after-free
> "
>
> Address this by acquiring a write mm_lock of init_mm in vread_iter().
> This is similar to a recent fix in mm/ptdump [2].
>
> The "Fixes" commit introduced acquiring init_mm lock on huge vmap.
> Therefore select that commit to make it more complete.
>
> [1] https://lore.kernel.org/all/sashiko-outbox-252751@kernel.org/
> [2] commit 27c32e553834 ("mm/ptdump: always stabilise against page table freeing using init_mm")
>
> Fixes: 26444eb71465 ("mm/vmalloc: acquire init_mm lock on huge vmap to avoid ptdump UAF")

What Mike said :) 41d88484c71c please.

> Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
> ---
>
> Based on linux-next 20261204.
> base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
>
>  mm/vmalloc.c | 5 +++++
>  1 file changed, 5 insertions(+)
>
> diff --git a/mm/vmalloc.c b/mm/vmalloc.c
> index aeb1cd4a5385..873ca016bd79 100644
> --- a/mm/vmalloc.c
> +++ b/mm/vmalloc.c
> @@ -4917,7 +4917,12 @@ long vread_iter(struct iov_iter *iter, const char *addr, size_t count)
>  	if ((unsigned long) addr + count < count)
>  		count = -(unsigned long) addr;
>
> +	/*
> +	 * Avoid use-after-free by concurrent kernel page table
> +	 * modifications, e.g. page table collapsing.
> +	 */
> +	guard(mmap_write_lock)(&init_mm);

You don't need a write lock here, a read lock suffices.

>  	remains = count;
>
>  	vn = find_vmap_area_exceed_addr_lock((unsigned long) addr, &va);
>
> --
> 2.53.0
>

--
Cheers, Lorenzo

