Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 35125606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 03:26:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iksxlwOi
Received: by kanga.kvack.org (Postfix)
	id 946606B05B8; Thu, 10 Dec 2026 22:26:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8F6D16B05B9; Thu, 10 Dec 2026 22:26:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7BE7B6B05BA; Thu, 10 Dec 2026 22:26:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E90326B05B8
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 22:26:30 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 3C8231408E2
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:26:30 +0000 (UTC)
X-FDA: 85530264540.05.A9E028E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf06.hostedemail.com (Postfix) with ESMTP id 90EBD18000F
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:26:28 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iksxlwOi;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796959588;
	b=S/pVRJUdjpl9aCl9ocV8W1yqT98CjJg/cIGKvcw7CHesjrK/nl+X64D12900vkgvwfdE3m
	fgAdGNJ/4AQ0+ekvUuB0xwTlifRqPrlxlHajfRW+RnjHi186Y9E/ndKQkmnqdzYpgUOlZl
	ylSD3tR3rVTekVPjZqT7dIcGhTWKmFs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796959588;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LH9yA0BcP3UHlXB+udKE5eKv1KsahyA2pwTsjNQvXAA=;
	b=ylXcsQiU4WqDJ1/ntGg70wAA+rYRvPTZ+mASqy+0tqn+ROvGTweeb5oOK3zeV++5sa4GMU
	hbaRrNsgnQEPI+7AwrZW0m6lGW+DBs7U4DUSrhBseW8mX5s4hzJmMIfFL6j27YNegmFW0J
	6lE8huqmUtp3mFXj1Ag9cYFDiCf2fm8=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iksxlwOi;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2D01360D64;
	Fri, 11 Dec 2026 03:26:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FD681F00A04;
	Fri, 11 Dec 2026 03:26:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796959587;
	bh=LH9yA0BcP3UHlXB+udKE5eKv1KsahyA2pwTsjNQvXAA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iksxlwOiWegWPBySfO6SW+NwZHzpyRQ01/qkZ1lo9xYVye0+dhTSdVoP+ELprcDia
	 ou0Lbrppi5W3f10ojeOl1a5GPjZv8jUF5FSE4HEqXUgDgs2oHv9FGjlK6rHD2+DswN
	 2dTWjSl38Snki1g2R0cqOTSwdnxqmJoibKjn8zK5T2yyJBQjxyrSTAyxuG+svfMYgc
	 OFwNYRXFc8MbJbl3y6A/qEk68+MxwpdLMKYL7OmdL9zaH84o2Gc95YHPKep869Jo8t
	 Max3fRbYssbUGd1XJBOcKbrGJwjbkAdAzharxW1lEFlzKU+6h/Vi2v/wGbQ84vEHZm
	 rXUq6g6+d/xPQ==
Message-ID: <sashiko-outbox-262494@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 10/18] arm64/mm: Align vmemmap to maximal folio size
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Houghton" <jthoughton@google.com>, "Will Deacon" <will@kernel.org>, "Catalin
 Marinas" <catalin.marinas@arm.com>, "Muchun Song" <muchun.song@linux.dev>, "Oscar
 Salvador" <osalvador@suse.de>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "Kefeng Wang" <wangkefeng.wang@huawei.com>, "Nikos Nikoleris" <nikos.nikoleris@arm.com>, "Linu
 Cherian" <linu.cherian@arm.com>, "Mark Rutland" <mark.rutland@arm.com>, "David
 Hildenbrand" <david@kernel.org>, "Ryan Roberts" <ryan.roberts@arm.com>, "Nanyong
 Sun" <sunnanyong@huawei.com>, "Yu Zhao" <yuzhao@google.com>, "Frank van der
 Linden" <fvdl@google.com>, "David Rientjes" <rientjes@google.com>, linux-mm@kvack.org
In-Reply-To: <20261210032427.1373164-11-jthoughton@google.com>
References: <20261210032427.1373164-1-jthoughton@google.com>
 <20261210032427.1373164-11-jthoughton@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 03:26:26 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 90EBD18000F
X-Stat-Signature: emy8y5jwrrujwkfh3sudo5h7grgzdh8x
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796959588-909624
X-HE-Meta: U2FsdGVkX1/A+elwniJqfBWpscHGiRCLrRsKnk2oOfutU2f6XAafNz+rAVBMUGlbAdukcrzw3Y/sgOGS1Ur5bL5yg47vi+B3keR6684PIr5R6EToIM4UV8yNoq7S8ZCJx87sIJXI337Mk+zuy1ItrQCFJEttUTMQTFApQmHbOxEf+Dd/rSet2uDaLkuO/6rlYrFQ9SM0i0CrryXZKWfH42NhbyCnsKG7N1jJD5Pa5ppNGooe86VqaNYuV5zLDYHkpYLz1GqrPfAvtK4IyyQN07Ms/HGk951Ufy5z2eO8QSK2Xlx09tuxNGyVNm+lcjqH0EVPIaPrgp4qu1qBPVPTF1hr2VkKEj0MXwOWc5udjdKmV65qdYs0emyrDZrFnl91ghZVCW2mC+lnZkc32qbiGLsAkG6IbtBcl1m6PeEbHPv2FMShOc1ydhkffwcstpgz+yiTz3gBOmgYfvLQazIxBQcNPfIf7lNJ4HXfOMQyfaEtPhibYgHcJBRHVZAMWn6tRkzbD+fVf0m6VKyktlxY39rUVF95fShPtnT2NG2AsfFvUQk1Q1OLsVNGWjL04BaAcNSCm1EEzNgjDs36SQIoqzZ9UvnvAi+H+CJf6qb88EiWRz+V8QZ1A1xF7gwZfoC3/we9KCLC74lRZc0kWiZofAMIEJdvirckBYH3yvSaQjV3unO43SAbEb2KBsN9mqyO5vy8AKnXoGWfPX3jcoJQgfoSLgAVN5GmpRkpzVhDaljgQ+Vxqq87E2YeA+Vf4PavwglZ4rmNCY6s3gokz4snLWxa13PdM8rPV/Ap57DxuQtjS1i4Z2pBVx931gN6RhRZdZpU+wCrP0z8zw0lgaRxGOT+t1t49AROcTIZ2KiU8V6QpoWnf+fac3DZxYxUBbQ46dzwLDMT06ied6DOY1pbh25YCerwZ1NubnyFmYPw3IHDWx6U3fP7+dmSyfiU12ZUUNMw0NW/DVi357YsdwR
 OICJt70q
 klGa3WGKEn3ux59yrTKhaTo9OhBSr/RpU/LX2YwwVcRylfxcwh2SVQ6lbqGIwOT2Z120R/OnL2Zjp8AOxiq/gcW4id55VLKkTi/97Yth2JMFIFORd2UTqRVb37TNci7wUT2SLQDPLsAEzUWlOk+nJkFC107J4sWNMFQl4UH9nS+4M3bU1Y0Vh6BhnxZ75O0r3AlVPaTb0nGU51wfF54CqQCgVGzOPfbCPvk89VN3aBZZw+CbJkCuUP50tMjZJHGhY1mtlV2iXZrIV65ECgCQwkcxM00aj6RquNEtnA0BDHhk5QBqm8uA2CBKBCTefTKOz/K6xpfSnL04wuosTJGiFqVZgcy3vRehnpNszQ9qzdkyuUYSuHGUhhCGAlp67if3T3l6R7ubgXyPMcvA6RKIFK3xgbpIMucnnYan/k0Sw8/hMbEkHGOHe+E6C+OEnZnM2JOoIalsA/9tJy3+bkuFGgcOgZyEket5sidMpAsiYpaZY8516b38XqYiWKYTUbbrWKxjWX32wSHMRdFlH3vapnVw4XmWcXAGlK7LpGE7gOuHzkjAhphxV7gwUk1lzhWWUy5E1qgRv3DwiKTNykzmEZ6KuCjcb8LXaX4SJeh95XKpPina5LUB8KJDMzaMWZ/oZrEQxPjVfYSzHmLVu2Ta8Eo8MOPJgs+rOJoqcg+fVirX3BvyhZJRPta0Z3Q5S7KyFFt0/nfyqN1RqgVe2QOfKfL6KMLnkRi33IFVZB8ukXeovmQ2zAOd6s9FX7vSh/s/R4jnPsME9F/B+/v4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] arm64/mm: 16 GiB ARM64_MEMSTART_ALIGN breaks
  efi_get_max_initrd_addr()
- [Medium] arm64/mm: 16 GiB ARM64_MEMSTART_ALIGN shrinks 39-bit VA
  linear mapping
--

commit 216477921175c683a55cab9ee8674c91af91db8e
Author: James Houghton <jthoughton@google.com>

arm64/mm: Align vmemmap to maximal folio size

This commit raises ARM64_MEMSTART_ALIGN to cover MAX_FOLIO_VMEMMAP_ALIGN so
that struct page addresses for large folios are naturally aligned when
CONFIG_VMEMMAP_OPTIMIZATION is enabled, and adds a build-time alignment che=
ck
on VMEMMAP_START.

> diff --git a/arch/arm64/mm/init.c b/arch/arm64/mm/init.c
> index 4e7682dfe366c..c3e937b842aab 100644
> --- a/arch/arm64/mm/init.c
> +++ b/arch/arm64/mm/init.c

[ ... ]

> @@ -92,11 +93,22 @@ phys_addr_t __ro_after_init arm64_dma_phys_limit;
>   * in the virtual address space.
>   */
>  #if ARM64_MEMSTART_SHIFT < SECTION_SIZE_BITS
> -#define ARM64_MEMSTART_ALIGN	(1UL << SECTION_SIZE_BITS)
> +#define ARM64_MEMSTART_BASE_ALIGN	(1UL << SECTION_SIZE_BITS)
>  #else
> -#define ARM64_MEMSTART_ALIGN	(1UL << ARM64_MEMSTART_SHIFT)
> +#define ARM64_MEMSTART_BASE_ALIGN	(1UL << ARM64_MEMSTART_SHIFT)
>  #endif
> =20
> +/*
> + * With CONFIG_VMEMMAP_OPTIMIZATION, compound_head() masks the address o=
f a
> + * tail page to find its head, so the head struct page of every folio mu=
st be
> + * naturally aligned to the folio's vmemmap size. The vmemmap is offset =
by
> + * memstart_addr, so memstart_addr must be aligned to the largest folio =
size.
> + */
> +#define ARM64_VMEMMAP_OPT_ALIGN						\
> +	PFN_PHYS(MAX_FOLIO_VMEMMAP_ALIGN / sizeof(struct page))
> +#define ARM64_MEMSTART_ALIGN						\
> +	max_t(phys_addr_t, ARM64_MEMSTART_BASE_ALIGN, ARM64_VMEMMAP_OPT_ALIGN)

[Severity: High]
Does raising ARM64_MEMSTART_ALIGN to 16 GiB break EFI initrd placement in
efi_get_max_initrd_addr()?

When CONFIG_VMEMMAP_OPTIMIZATION and CONFIG_HUGETLB_PAGE are enabled,
MAX_FOLIO_ORDER is 16 GiB on 64-bit kernels, so ARM64_MEMSTART_ALIGN
becomes 16 GiB across all page sizes.  However, efi_get_max_initrd_addr()
still assumes 1 GiB alignment:

arch/arm64/include/asm/efi.h:efi_get_max_initrd_addr() {
	return (image_addr & ~(SZ_1G - 1UL)) + (1UL << (VA_BITS_MIN - 1));
}

On a 39-bit VA system with DRAM at [2 GiB, 258 GiB), memstart_addr rounds
down to 0, so the 256 GiB linear map ends at 256 GiB.  efi_stub_common() ->
efi_load_initrd() allocates top-down from efi_get_max_initrd_addr()
(258 GiB), placing the initrd past the end of the linear mapping.

Depending on the bounds check in arm64_memblock_init(), the out-of-range
initrd is either mapped past PAGE_END or dropped with phys_initrd_size =3D =
0,
failing boot.  load_other_segments() in arch/arm64/kernel/machine_kexec_fil=
e.c
also hardcodes the 1 GiB alignment assumption.

[Severity: Medium]
Can 16 GiB alignment on memstart_addr unnecessarily shrink the linear
mapping on ARM64_VA_BITS_39 kernels?

4K and 16K kernels support at most 1 GiB hugetlb folios, already covered by
ARM64_MEMSTART_BASE_ALIGN.  Because MAX_FOLIO_ORDER is fixed at 16 GiB on
64-bit and vmemmap is tied to memstart_addr, ARM64_VA_BITS_39 kernels lose
up to 15 GiB of their linear region even with hugetlb_free_vmemmap=3Doff.

When DRAM starts at a non-16-GiB-aligned base and approaches
linear_region_size, arm64_memblock_init() clips up to 15 GiB of usable DRAM
via memblock_remove() (or low ZONE_DMA32 memory in the round_up() fallback).

Decoupling the vmemmap offset from memstart_addr, or limiting
MAX_FOLIO_ORDER to the actual max hugetlb size for 4K and 16K pages, would
avoid this regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210032427.1373=
164-1-jthoughton@google.com?part=3D10

