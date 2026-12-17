Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 22723606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 05:48:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JKlIJ18Y
Received: by kanga.kvack.org (Postfix)
	id 99D2D6B05C6; Thu, 17 Dec 2026 00:48:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 975086B05C8; Thu, 17 Dec 2026 00:48:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 88AAD6B05C9; Thu, 17 Dec 2026 00:48:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 59C286B05C6
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 00:48:11 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id DE955A75A1
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:48:10 +0000 (UTC)
X-FDA: 85552394340.17.4261BF4
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf16.hostedemail.com (Postfix) with ESMTP id 3F856180006
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:48:09 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JKlIJ18Y;
	spf=pass (imf16.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797486489;
	b=lMhgfUQtFbnmgRzXHc59My7IJxP7I5u+saf/ur69uC/QM4ggmavtfReNmAcpan2OOSGJxM
	zSnQxf2beEMfUQz8RLnFOaqfExxJi/sUlYW3MwnN8mXig2Y2NPg/E0TX5nJTTUWGWUSVK7
	uu+Fcn/qXaRdrIrGkxDke1O+UOJnQS8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797486489;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=y6rN/RPO+5wrye+lVpslbWz5WEiMUq2R+XHkY/a3zWI=;
	b=Qh93wc6xRf42YKwikzBKOYAnbo6v31tNlcQ2F/jyAiLUlF0+Z19CoR82Ob2Ep+CKbcf9gw
	oIsxkIOukeztITIYf30DTaXYKAIflt5sJwtjWv3QYHKMN1BW5k0jraIL90Nr+Vtbw+NlYs
	HMWE9xGqUqKfLs+tfo4E87sjMctFDS4=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JKlIJ18Y;
	spf=pass (imf16.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D0BDD61FC4;
	Thu, 17 Dec 2026 05:48:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F8071F01567;
	Thu, 17 Dec 2026 05:48:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797486488;
	bh=y6rN/RPO+5wrye+lVpslbWz5WEiMUq2R+XHkY/a3zWI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JKlIJ18YDHYoduL8+qC5171Lyr4Ev0waIMTwAfduR4bUHzX8JzKuMPDOmY1Wza9PD
	 Os5IY7RP4/P3erNhFJ2Ov3zP58OV5aRGcJtR8gZPH2Jc19PADXG74jh7egoZrY7ESZ
	 HpeL0gKJZxYSGOJoiGR9YS0yr1RIyhTKV1dL2090jIgkT1bdBmnOGcuHSRMwWRe2cW
	 PdC6nMtx0egSJPXa9XylYj+SLbVCzbYc8ok1tOXfFUOstryKsdNDvhH7DbmgKc3RFj
	 0+/s3e8xmB1H4yYyBmTUg7JjTdu4xsqvQ+asgqTMcMMCDon0WkPhQzxJcJUxlwlHTR
	 0XGgh4N5Vo22Q==
Message-ID: <sashiko-outbox-274555@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 29/37] swiotlb: Use the shared allocator for dynamic
 pools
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
In-Reply-To: <20261216053807.127524-30-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-30-aneesh.kumar@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 05:48:06 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: 3F856180006
X-Rspamd-Server: rspam03
X-Stat-Signature: d1myna1ub1bjapgpdnxura9or3prgkb4
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797486489-162925
X-HE-Meta: U2FsdGVkX198/fYn674rUvL2p+hcBdGA+5rYlm3b8CB0p06KUutO9K2n7aBSdJkoe5Y1hT/gjdMYPZrezEqoCvxJxYmA0+0Pp85hrFQy7otnlpVPt2gwQcf4hFMxKrq72xO+YrI0fXpGWxlL8Tn5Kz5nI21KeB0XhI8G42SaUeaNk+eCJBFZpT96bqWlHPC5IzNXZ//jeUcO2YkHWaB8Br3ujIfJuUock71oikYKSGkhTR7mVdU250DUPiKXYpHpCn81C3doXSU5n6daOan3Pp0OK/r7kwt25/2UK8/ZCkn/4t8uZXOGy6706ZgyUQUk/OAcihpfiilitpAtBnNfgJclShfHv2dVVhg0D23TwmHsnylUkSAl0Zt4fJZeYuMLqd9rHDWSkEOWAZ1JZfJ9ulFxoJHZ7uxS6BUUH4GMCg31mlhNjH8Hjr0dbxuV85jAiJlp3qx6tt6OREORNX9VKwMNcPf5Ngqx21FmsHq8nRQwfsPPBz01rbKG49hRvb64BCvSARFqMqPOq3uqn+dFq03+lij2rgAY+0BJAyJS3jaLF3lcZyS6XmdTPVs9NfDTCZSe7hDLQg29/WILdWeh/SZl+uFVxbsXohQdIaM/htVB6Q8aNy+ZiA8LcTs6ABLVaU5vS+35Q4fnYdZqLrH5GyITZQVV2FZbloAMcxa69womxZSGxx2stcb0hnPUp//VKEXjv7eqqf+t7PJHNKpShJ+i7xNmgeYVH5tolrr8kC74wqGLVuhv1pq2Gu/oUFhJGeuU+DA13z/BkxBJ1ZwRhRF1eUWXtxYyQg0RjNDAAjZe7jatv+w33xAP7k3PLquQg+ubycSyNoHcVS+i2/kKYMAwKXjk9wOqBvxxO5cLH8gRYlWuFbJ94KAa5pgJjR+JMwTqGRyKGGCcbcrFLI3Kbk6ll2CWh+S6/No4P7P07yRNe9MLRLjF6FS9Wh1h/SA9eEGmCHPTY4HAOZdnPQg
 GoSZncq5
 wke+rS+bDRV6lNKMWCeHo89EARRUaHB8hPlbGi5NljFDhGk9g1yqNICYOuVSh58QOSrd88jpVHjDXz0ib/p5WmydvwOZYiJHq5APam8hLDfOTmqxIhy+6vXF/ta18qDkXW7TwkMkaRUW8TvWuOqdy06lE90/dq9hwsk9/PFe2XTCP35BWr5dAQaDJd5GqMowrzUXiAK92Y71UXeVKIaXRfsbU9SXwpT3gCmWsnloPUIguIsezaBA0X7vgVNgoTOFWnyWkEU7Efh4oTHbqICoLvs+V3LzMoAREnWs91dppAhQ2SG7IewaOIdWotjPU2jnwb4z7yD0n8NnS8ZgJTSJQ3vlFMfqpYraHuzVT9/SBwUPTSSijv3Fvq5+hHdeN24LV5WI3pPYLSlKrAAUW9pbbC7IAGv1SHGvZUc1xOXx7rzxD/8Dkl00yTYuV4bvTQnJqStjJS1UkPUcQAhLv9hE18hYfDZzEvbFVMzVU+0gQ1thsg+2cJ6KZdee9Go+/4gO7aH+dkJxB4NxLhxt9Mc1A6UuDf5btFo4c4SeBgj127KCSQCilZI8Z6eAA403yECIClw39fe2I1iYFfUXI4ConVt71AO5vFa201aHFXxjACaVk/pC7OoY0DT1kTate9kNMxr4jaE+rWkjL8cj3hDNK30P/d3ZA1C8p73hbECSpOp8sHo9nzgi69JVQhEf7Awdh5mLnVoK86m+MB6w1UkFKny8OPYzmwBCSNdWadMJ0tJ5uwP+2quZNHcSqsSPzkjP5XR1JlTstIPkLANNFfJV/wUmYpUsmWflvd4Asyn/o52f9s5jO1NifB46vnw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] swiotlb: total_used underflow on transient pool unmap after
  slab rounding
- [Medium] swiotlb: CoCo shared transition and leak risk before
  phys_limit check
- [Medium] swiotlb: wasted memset and slot init on expanded transient
  pools
--

commit 243fda3a03a223a9e4f8e1a92f9d7a491d456708
Author: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>

swiotlb: Use the shared allocator for dynamic pools

This commit switches dynamic SWIOTLB pool allocations to use
alloc_cc_shared() and free_cc_shared() for shared memory, and returns the
actual allocation size from swiotlb_alloc_tlb() so swiotlb_alloc_pool() can
use the rounded-up capacity.

> diff --git a/kernel/dma/swiotlb.c b/kernel/dma/swiotlb.c
> index 786954bc5e6a6..14c5ecfad1dc2 100644
> --- a/kernel/dma/swiotlb.c
> +++ b/kernel/dma/swiotlb.c

[ ... ]

>  static struct page *alloc_dma_pages(gfp_t gfp, size_t bytes,
> -		u64 phys_limit, unsigned long attrs)
> +		u64 phys_limit, unsigned long attrs, size_t *alloc_size)
>  {
> -	unsigned int order =3D get_order(bytes);
>  	bool cc_shared =3D attrs & __DMA_ATTR_ALLOC_CC_SHARED;
> +	unsigned int order =3D get_order(bytes);
>  	struct page *page;
>  	phys_addr_t paddr;
>  	void *vaddr;
> =20
> -	page =3D alloc_pages(gfp, order);
> -	if (!page)
> -		return NULL;
> +	if (cc_shared) {
> +		vaddr =3D alloc_cc_shared(gfp, bytes);
> +		if (!vaddr)
> +			return NULL;
> +
> +		page =3D virt_to_page(vaddr);
> +		bytes =3D cc_shared_alloc_size(vaddr);
> +	} else {
> +		page =3D alloc_pages(gfp, order);
> +		if (!page)
> +			return NULL;
> +
> +		bytes =3D PAGE_SIZE << order;
> +	}
> =20
>  	paddr =3D page_to_phys(page);
> -	if (paddr + bytes - 1 > phys_limit) {
> -		__free_pages(page, order);
> +	if (paddr > phys_limit || bytes - 1 > phys_limit - paddr) {
> +		if (cc_shared)
> +			free_cc_shared(vaddr);
> +		else
> +			__free_pages(page, order);
> +
>  		return ERR_PTR(-EAGAIN);
>  	}

[Severity: Medium]
Does calling alloc_cc_shared() before checking phys_limit cause wasted
shared/private transitions and risk leaking pages on retry?

Previously, alloc_dma_pages() checked phys_limit on private pages and freed
out-of-range allocations directly with __free_pages(), only calling
set_memory_decrypted() once a valid range was obtained.

When swiotlb_alloc_tlb() retries across zones on a confidential computing
guest (for example when CONFIG_ZONE_DMA32 is disabled or phys_limit falls
between zone boundaries), alloc_cc_shared() now transitions the multi-MB
buffer to shared memory (incurring hypercalls, direct-map splits, broadcast
TLB shootdowns, and zeroing) before checking phys_limit.

If the allocation lands above phys_limit, free_cc_shared() has to convert
the pages back via cc_make_private(), and if that conversion fails,
free_cc_shared() permanently leaks the rejected buffer.

[ ... ]

> @@ -865,7 +883,7 @@ static struct io_tlb_pool *swiotlb_alloc_pool(struct =
device *dev,
> =20
>  	tlb_size =3D nslabs << IO_TLB_SHIFT;
>  	while (!(tlb =3D swiotlb_alloc_tlb(dev, mem, tlb_size,
> -					 phys_limit, gfp, &tlb_vaddr))) {
> +					 phys_limit, gfp, &tlb_vaddr, &tlb_size))) {
>  		if (nslabs <=3D minslabs)
>  			goto error_tlb;
>  		nslabs =3D ALIGN(nslabs >> 1, IO_TLB_SEGSIZE);
> @@ -873,6 +891,8 @@ static struct io_tlb_pool *swiotlb_alloc_pool(struct =
device *dev,
>  		tlb_size =3D nslabs << IO_TLB_SHIFT;
>  	}
> =20
> +	nslabs =3D tlb_size >> IO_TLB_SHIFT;

[Severity: Medium]
Can expanding nslabs to the full allocation size cause mem->total_used to
underflow when a transient pool is unmapped?

For non-cc_shared transient pools requested by swiotlb_find_slots(),
alloc_dma_pages() rounds *alloc_size up to PAGE_SIZE << order, making
pool->nslabs larger than nr_slots(alloc_size) whenever the bounce buffer is
not a power-of-two multiple of PAGE_SIZE (for example, a 2 KiB mapping on
4 KiB pages yields pool->nslabs of 2 instead of 1).

swiotlb_search_pool_area() only adds the requested nslots to
mem->total_used via inc_used_and_hiwater(), and the extra slabs in a
transient pool are never allocated.  On unmap, swiotlb_del_transient()
calls dec_used(dev->dma_io_tlb_mem, pool->nslabs), subtracting the inflated
pool->nslabs.

Once mem->total_used drops below zero, inc_used_and_hiwater_real() assigns
the negative count to unsigned long new_used, wrapping near ULONG_MAX and
permanently corrupting mem->used_hiwater and io_tlb_used in debugfs.
Keeping the requested nslabs for transient pools, or decrementing by
pool->areas[0].used in swiotlb_del_transient(), would avoid the underflow.

> +
>  	slot_order =3D get_order(array_size(sizeof(*pool->slots), nslabs));
>  	pool->slots =3D (struct io_tlb_slot *)
>  		__get_free_pages(gfp, slot_order);

[Severity: Medium]
Will expanding nslabs for single-use transient pools add unnecessary slot
initialization and memset() overhead on the GFP_NOWAIT fallback path?

When swiotlb_find_slots() falls back to a transient pool for a
non-cc_shared mapping whose size is not a power-of-two multiple of
PAGE_SIZE, swiotlb_init_io_tlb_pool() now initializes all rounded-up
pool->slots entries and synchronously zeroes the full nslabs << IO_TLB_SHIFT
buffer with memset() in GFP_NOWAIT DMA mapping context (up to 64 KiB
instead of 2 KiB on 64 KiB page kernels).

Because transient pools are attached only to dev->dma_io_tlb_pools for that
single bounce buffer and freed on unmap, none of the extra slabs can ever
be reused.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216053807.1275=
24-1-aneesh.kumar@kernel.org?part=3D29

