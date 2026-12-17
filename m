Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E39B7606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 05:48:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M8iR1TVp
Received: by kanga.kvack.org (Postfix)
	id EF3FB6B05C8; Thu, 17 Dec 2026 00:48:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E7CE36B05CA; Thu, 17 Dec 2026 00:48:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DB9F56B05CB; Thu, 17 Dec 2026 00:48:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A70476B05C8
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 00:48:13 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 31DAE140203
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:48:13 +0000 (UTC)
X-FDA: 85552394466.22.A59D23D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf11.hostedemail.com (Postfix) with ESMTP id 896D84000A
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:48:11 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=M8iR1TVp;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797486491;
	b=mdy+VGW9Yc6R5x09eHPvfMArgK853FOs3wDWMcHLLivsQb6u+shXa7k6w7kM7YU/vXo1zI
	ECqL5oLNd8eWfoRI9mNFnpFRHN38Ns30O7K7lYlgF6SAU3Ll8ZUEN4mKOYyDtMq1KEJX/F
	TKJ1k4Cred2NYV0c18LkYGAs7zIgPag=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797486491;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JKPvnRUQzBNaEcwxYgm8eYDR83qMMhi68bTIrVh6mLk=;
	b=v2ymAsVJ/4CUkPQMfsa099aKKlhnaI3paSLH9c7nlEzSqDlQpJg7R3Jc02uD6mp5qS/heO
	sz9qlS57kPnBuBIt5Bj5KOhjzrykXvU3z2lMHI4WUcaRha8hqYw/eIRDpemHiimpIl4/2s
	bfVRjvJn+KXvRVrE0SgkyAjGaWmf5oU=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=M8iR1TVp;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 23E8161FA6;
	Thu, 17 Dec 2026 05:48:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 265E91F01565;
	Thu, 17 Dec 2026 05:48:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797486490;
	bh=JKPvnRUQzBNaEcwxYgm8eYDR83qMMhi68bTIrVh6mLk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=M8iR1TVp5Xyv4h8tjjDg76pWv+syeNg+2rOD2f6qmG8cj/FyOVOEPfyyc5vXoZ0Ht
	 LTwEtQ0j7qv3ozpCnbfbnZ1rHquPZWNc0EJa1fxXkxLRPcK8h8hWmnJVeO8R5JZldy
	 kGHRnxIm8d3G1ZwwhA3ahmlmFaDGdJsP249S3NkzQSAtXfj1p47DyIHfro39TfLPDt
	 QCREG0lWe/u6Xc3BAaRu5vbDHs+QZiQk3kKmsr5UJJOfWcLcZQc6cieIffccZ/7Dfj
	 9ZOXie5oGuMRPLStScBPVaWdJpx9ofgk6iWVSOobHjHcJ+bsMWRLgZvvhMJ/mV9Fao
	 yKueDc3iJYMyg==
Message-ID: <sashiko-outbox-274556@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 30/37] swiotlb: Use the shared allocator for the
 late default pool
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5lZXNoIEt1bWFyIEsuViAoQXJtKQ==?= <aneesh.kumar@kernel.org>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Catalin Marinas" <catalin.marinas@arm.com>,
 =?utf-8?b?Q2hyaXN0aWFuIEvDtm5pZw==?= <christian.koenig@amd.com>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "Joerg Roedel" <joro@8bytes.org>, "Marc Zyngier" <maz@kernel.org>, "Marek
 Szyprowski" <m.szyprowski@samsung.com>, "Robin Murphy" <robin.murphy@arm.com>, "Steven
 Price" <steven.price@arm.com>, "Sumit Semwal" <sumit.semwal@linaro.org>, "Suzuki
 K Poulose" <suzuki.poulose@arm.com>, "Will Deacon" <will@kernel.org>, "T.J.
 Mercier" <tjmercier@google.com>, "Madhavan Srinivasan" <maddy@linux.ibm.com>, "Heiko
 Carstens" <hca@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>, "Sven
 Schnelle" <svens@linux.ibm.com>, "Dave Hansen" <dave.hansen@linux.intel.com>, "Kiryl
 Shutsemau" <kas@kernel.org>, "Rick Edgecombe" <rick.p.edgecombe@intel.com>, "Paolo
 Bonzini" <pbonzini@redhat.com>, "Thomas Gleixner" <tglx@kernel.org>, "Ingo
 Molnar" <mingo@redhat.com>, "Borislav Petkov" <bp@alien8.de>, "Haiyang
 Zhang" <haiyangz@microsoft.com>, "Wei Liu" <wei.liu@kernel.org>, "Dexuan
 Cui" <decui@microsoft.com>, "Andy Lutomirski" <luto@kernel.org>, "Peter
 Zijlstra" <peterz@infradead.org>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Gerald
 Schaefer" <gerald.schaefer@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, x86@kernel.org, dri-devel@lists.freedesktop.org, linux-mm@kvack.org, kvmarm@lists.linux.dev, "Oliver
 Upton" <oupton@kernel.org>, media-ci@linuxtv.org
In-Reply-To: <20261216053807.127524-31-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-31-aneesh.kumar@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 05:48:08 +0000
X-Stat-Signature: cfq7ssswdymreeqtrgedahakaphy4yjs
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 896D84000A
X-Rspamd-Server: rspam07
X-HE-Tag: 1797486491-291953
X-HE-Meta: U2FsdGVkX1+ix3x85aX/fQIC4Vk1NYvXJoapajv7A8J+S1Fxng7bdh3Kk1BPp14XQb6FG6tWi2VVCjlDGMb9xKtxmemF0yFI/F1bV8z4TWRhvIGgic1paIpbMo6HMsQrPC1NmP0XM9C9H9h382zfPcfte5xrYGWY0eM16uC56MjUtrN9no06NUqhGMTNidtO3HdTQiFxdoLjtplTIk2yVY/9cOhI8IREiNz54EzQoocO4b9BhIZEoPAXQmBGg4u4k4kfYNzf74Ot/mI9428hihj4z1LjuDiJ6RrqzBPs66lo/Nm4PNrBTNPLxSUGWvY44Ff2UXmJab8KrrOTGafgDEbQLSNfCR4CEaSI1uUhxdjL3jPwOtePyNYuy7rfHzdcR4VHDbkZbyQJLTTvEcnRPEGy4ZrxFh8IUVbdIWJVdZJIRJIRhOJQOeIis7qV71N33+a8kSm+AUJU2Uvr+zHT+VcC2p7gXmqINg6fTJGuCXM4IkNYrM6vgJU3fKQsff2c5JDoVzch4WE1n21zdKMsQa9gQJIHyxfCTa0CEYCsX7vrRo+oBxTssQuKohBTwb1Q7g6a0so3AK0m4sGbDSzqLU8+fFQrO3Jj6Rx9Yu9UaVWczDPzxm7/QCcv+uyYJnCuCcEKmjAqlr+tnUOXRqBUobIL/VJJa5lqUUGx16YyEGwpD8HPvrtv1MWZn4ltbZXfON40TCJjGOcwxdgqigpG8QuyjZSCNvvKfowMmbbJDcw8/hVvqqdHeWFtbGWYWG3hLmLwha2aW7W2ao55dV/HSJCm/9EsU4qbxZYFxBg9/d66DjqoISzXlnHjKZKkWefqWPh+MmNdim5TFG7GaIjaTd4876ZZfuvBM6GvHupVn2dksWnxUJW9xGrYbHWdLmNx14rDRLXugP013tT6TOCytm767z5aKm3xcdFvveJBMuWkrsNC5hj9eEg1+3jSHTyI/dMLUXBLhQ3DmChjBoa
 4JM6cAdp
 G9L8+zuLyj1RSG9TZlrglawwT7jjtD1ViKr4mE+MH++YqZY70Y/SRU0kA+2PZ024Oo7WxL10dxYbQfxPf8l2FEJuEYHlHFFnXPNPWIQmrhyAInNpoQrY2tUhQAlj7qo3inThjqkTFcnVaU7184Pmnj49xY20hy21XRFWy/nkLHhXB4S4zF/2iP4E399CuX4s347b/fdEh5vxzhXuid3ietICz+4b98CzLoDlUJZ2KAszaGvBBAFG4cg5qSMcgW6dVJkrrj4EkPlDhNGgjZejeF0lKtA3+ndm2Jl8+C0mj1mYMotjNWClOU2fS3uG/dOobryp+hnZMzewP2C1TVeglOhJHAhi7L6kahrX7R2mN4YMTrlMrzsXPxOvvTDVkyL1+SyzxDREi1pomips+28oLSB1yxw1AiOGySi50pIHlzXN3+X5UW0RRmcmP6VhhihT4r1oAnBpkibbqZWG2T06DV7mZbjsq15C/242pPxotXznNVnK43o/eq5JAnxpY87h3Sq+oBHO/ZC5/IKUgIyMp7KxCzQlJP7To+n1KjAHQKkDqrxD4viQf1joMzhrgG73Z69LtaoALI9y8RUV0Xn2LuR1p50Js+GmMiDM4OoKUKMDEcVH1/0GV6YIshQBsN3lVBl3R4LhG641zokgynPoGEvG+y4FlYncM+G7TYCJHRA42i5XJtsgZgIQMYkuFEpR1zHWB3AT5PImmaYEXf/EW2wZTXh30HVFW4mEpnmDOZHCtcocCbF8azgb0DTcWi8bTP0I3HmSMwN194h8wGUt4guBw7gk0me3VutQ2WsD9RuMjZpUOnz54SPBxww==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] swiotlb: retry loop in swiotlb_init_late() leaks blocks on
  share failure
--

commit 0a82150e60518d7c866e9dd8f839ff32f8bbb44e
Author: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>

swiotlb: Use the shared allocator for the late default pool

This commit switches late default SWIOTLB pool allocation and teardown
for shared pools to alloc_cc_shared() and free_cc_shared(), and bases
retry halving on the requested order rather than the rounded slab count.

> diff --git a/kernel/dma/swiotlb.c b/kernel/dma/swiotlb.c
> index 14c5ecfad1dc2..c9468bbcb40be 100644
> --- a/kernel/dma/swiotlb.c
> +++ b/kernel/dma/swiotlb.c

[ ... ]

> @@ -582,10 +582,16 @@ int swiotlb_init_late(size_t size, gfp_t gfp_mask,
>  	nslabs =3D SLABS_PER_PAGE << order;
> =20
>  	while ((SLABS_PER_PAGE << order) > IO_TLB_MIN_SLABS) {
> -		vstart =3D (void *)__get_free_pages(gfp_mask | __GFP_NOWARN,
> -						  order);
> +		alloc_size =3D PAGE_SIZE << order;
> +		if (io_tlb_default_mem.cc_shared)
> +			vstart =3D alloc_cc_shared(gfp_mask | __GFP_NOWARN,
> +						 alloc_size);
> +		else
> +			vstart =3D (void *)__get_free_pages(gfp_mask | __GFP_NOWARN,
> +							  order);
>  		if (vstart)
>  			break;
> +
>  		order--;
>  		nslabs =3D SLABS_PER_PAGE << order;
>  		retried =3D true;
> @@ -594,21 +600,37 @@ int swiotlb_init_late(size_t size, gfp_t gfp_mask,
>  	if (!vstart)
>  		return -ENOMEM;
> =20
> -	if (remap)
> -		rc =3D remap(vstart, nslabs);
> -	if (rc) {
> -		free_pages((unsigned long)vstart, order);
> +	if (io_tlb_default_mem.cc_shared)
> +		alloc_size =3D cc_shared_alloc_size(vstart);
> =20
> -		nslabs =3D ALIGN(nslabs >> 1, IO_TLB_SEGSIZE);
> -		if (nslabs < IO_TLB_MIN_SLABS)
> -			return rc;
> -		retried =3D true;
> -		goto retry;
> +	nslabs =3D alloc_size >> IO_TLB_SHIFT;
> +
> +	if (remap) {
> +		rc =3D remap(vstart, nslabs);
> +		if (rc) {
> +			if (io_tlb_default_mem.cc_shared)
> +				free_cc_shared(vstart);
> +			else
> +				free_pages((unsigned long)vstart, order);
> +			/*
> +			 * order records the requested size; nslabs
> +			 * includes allocation rounding. Halve the request
> +			 * so retries reach IO_TLB_MIN_SLABS. Halving
> +			 * nslabs could repeat the same request
> +			 * indefinitely.
> +			 */
> +			nslabs =3D ALIGN((SLABS_PER_PAGE << order) >> 1, IO_TLB_SEGSIZE);
> +			if (nslabs <=3D IO_TLB_MIN_SLABS)
> +				return rc;
> +
> +			retried =3D true;
> +			goto retry;
> +		}
>  	}

[Severity: Medium]
Can this retry loop leak multiple blocks of physical memory when
cc_make_shared() fails?

alloc_cc_shared_node() returns NULL both on page allocation failure and
when cc_make_shared() fails after permanently leaking the block.  Because
swiotlb_init_late() cannot distinguish the two, a persistent transition
failure (for example via xen_mm_init()) leaks a block on every iteration.

Previously set_memory_decrypted() ran once outside the loop, leaking at
most one allocation and returning its error code rather than -ENOMEM.

Also, when cc_shared_granule_size() exceeds alloc_size, neither retry
loop stops at the sharing granule.  cc_shared_round_size() then rounds
each smaller request back up, repeating identical granule-sized
allocations and transitions down to IO_TLB_MIN_SLABS.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216053807.1275=
24-1-aneesh.kumar@kernel.org?part=3D30

