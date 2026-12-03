Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 32F61606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 13:13:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=FOPuJOA2
Received: by kanga.kvack.org (Postfix)
	id 38F7B6B05B5; Thu,  3 Dec 2026 08:13:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 340C06B05B6; Thu,  3 Dec 2026 08:13:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 230406B05B7; Thu,  3 Dec 2026 08:13:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id F35766B05B5
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 08:13:32 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 8B4F91A0638
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:13:32 +0000 (UTC)
X-FDA: 85502713464.16.DF0AD2F
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	by imf26.hostedemail.com (Postfix) with ESMTP id BE4B0140007
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:13:29 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=FOPuJOA2;
	dmarc=pass (policy=none) header.from=samsung.com;
	spf=pass (imf26.hostedemail.com: domain of m.szyprowski@samsung.com designates 210.118.77.12 as permitted sender) smtp.mailfrom=m.szyprowski@samsung.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796303610;
	b=jecK++n4j3YIF2wJZSHsprpDb2QX3ykjNTiac+YcPilGWZAJuVS1T3Q97jUdKgCzLFzRv9
	//BZzRdtV4+tGZGEwc8oPtV2OJgf6IPZWDMn7Le1E6V1OFtxbCy9bSshIkVgErDUPPiRaE
	/TY7FfkhT+dI4eFRoSXh2mFaBCiuvNE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796303610;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JaYo9ESGT9lUrYa+nuqn/scUpo1lr9JxmKtDNueSu0Q=;
	b=cedsMOxo+Cmoaj+Jwgr2KxwBqwUPAAw5HWLk5U7lioto9V1HEaqRqQVKLx4yECcsCe2rSI
	ByuKDwQnZwtUXMvAfRmAioMfvObYMNUQbDVWKyqRZ/Ij8DMPmBkSmDIjEogNAfjkZT4hZe
	E8+rYtDZLRsEKdMwArpSCgIRZQTrcQc=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=FOPuJOA2;
	dmarc=pass (policy=none) header.from=samsung.com;
	spf=pass (imf26.hostedemail.com: domain of m.szyprowski@samsung.com designates 210.118.77.12 as permitted sender) smtp.mailfrom=m.szyprowski@samsung.com
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261203131327euoutp0269651030c3c48ccf1420ffb435e2df06~twJ0isGSr1917619176euoutp02G;
	Thu,  3 Dec 2026 13:13:27 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261203131327euoutp0269651030c3c48ccf1420ffb435e2df06~twJ0isGSr1917619176euoutp02G
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796303607;
	bh=JaYo9ESGT9lUrYa+nuqn/scUpo1lr9JxmKtDNueSu0Q=;
	h=Date:Subject:To:Cc:From:In-Reply-To:References:From;
	b=FOPuJOA2ubCcICSb8mzurJdXV5UhWhtIpI/luSIA5bQ0AAY/4jPxfGa3H37FxIbRd
	 lq068i8dtS6cZmEHRfffLeiZplyONIaw8vHXEdj0lRJ+yInMKOn0Hp6fgYC6AtjAFK
	 1r6WgT4UTMzC1KjprmZ9kZmOJLyQKlcf9rSHJznc=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261203131327eucas1p1c2a7bc05113edd5464dbb44162b75322~twJ0S7rWL1909219092eucas1p1P;
	Thu,  3 Dec 2026 13:13:27 +0000 (GMT)
Received: from [106.210.134.192] (unknown [106.210.134.192]) by
	eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261203131322eusmtip289d153dc65ddb108a15136dfaa8a2cab~twJvagisF2363823638eusmtip2T;
	Thu,  3 Dec 2026 13:13:21 +0000 (GMT)
Message-ID: <c70f20e8-ae51-490f-b85a-03dc73acb930@samsung.com>
Date: Thu, 3 Dec 2026 14:13:21 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Betterbird (Windows)
Subject: Re: [PATCH v11 15/23] dma-contiguous: Derive shared alignment from
 DMA attributes
To: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
	linux-coco@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>, Catalin Marinas
	<catalin.marinas@arm.com>, =?UTF-8?Q?Christian_K=C3=B6nig?=
	<christian.koenig@amd.com>, Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel
	<joro@8bytes.org>, Marc Zyngier <maz@kernel.org>, Robin Murphy
	<robin.murphy@arm.com>, Steven Price <steven.price@arm.com>, Sumit Semwal
	<sumit.semwal@linaro.org>, Suzuki K Poulose <suzuki.poulose@arm.com>, Will
	Deacon <will@kernel.org>, "T.J. Mercier" <tjmercier@google.com>, Madhavan
	Srinivasan <maddy@linux.ibm.com>, Heiko Carstens <hca@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>, Sven Schnelle
	<svens@linux.ibm.com>, Dave Hansen <dave.hansen@linux.intel.com>, Kiryl
	Shutsemau <kas@kernel.org>, Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Paolo Bonzini <pbonzini@redhat.com>, Thomas Gleixner <tglx@kernel.org>, Ingo
	Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Haiyang Zhang
	<haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>, Dexuan Cui
	<decui@microsoft.com>, Andy Lutomirski <luto@kernel.org>, Peter Zijlstra
	<peterz@infradead.org>, Alexander Gordeev <agordeev@linux.ibm.com>, Gerald
	Schaefer <gerald.schaefer@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
	x86@kernel.org, dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
	linaro-mm-sig@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
	linux-media@vger.kernel.org, linux-mm@kvack.org, kvmarm@lists.linux.dev,
	patches@lists.linux.dev
Content-Language: en-US
From: Marek Szyprowski <m.szyprowski@samsung.com>
In-Reply-To: <20261202095446.2029567-16-aneesh.kumar@kernel.org>
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261203131327eucas1p1c2a7bc05113edd5464dbb44162b75322
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261202095833eucas1p2ce446fc9ff49bb38124133a1604e4e2d
X-EPHeader: CA
X-CMS-RootMailID: 20261202095833eucas1p2ce446fc9ff49bb38124133a1604e4e2d
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
	<CGME20261202095833eucas1p2ce446fc9ff49bb38124133a1604e4e2d@eucas1p2.samsung.com>
	<20261202095446.2029567-16-aneesh.kumar@kernel.org>
X-Stat-Signature: pmiwtsmysujypd9oypm9peyk4rdbuosa
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: BE4B0140007
X-Rspam-User:
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796303609-963092
X-HE-Meta: U2FsdGVkX1+sHENzaM/q8tEWvO/AIdZ417EkV1bylBHtCVeS2Ix5VDOEWoVoNdZD1d9rq+D25jKfpplutL3cG1v3qSirPXPLBOtIU8ec3xmLMSAjAb8LDWNawZRSRxeqrw0zxltZKcQLnFICBe68wr0Sxarrget9eQMSjPohSQZhK1K1BPLZnyA8hNlYrV1PAgqaV94Wzh6mBOjIpRXQHwqb97fH6FcNRG7N5jjwCrnkMT2/KOSXE/TjpQNYUyBv5ohF4qTt0UhobOSQRNQMSLNMyawbnB4j9v1FyGSJqPp5Os3wJU4frgM3sTLQlBIVby14iMOz50AhZbT8vjxyklLBXvjvS3fFxQX+LQc3l///lLhmZM99KX39P1FLvoYcOurazdulp29ICSqcknVHfx8hpHUrwMPKvwMcNJPAYKGScWtmnr2M77RisyY7ts0zMdABho1zlYfGx8vYKOalgt6hm/ofFbbUO01WgGoUWcVEgKhp26tA8Cb+wICoA4Th4EgIzeIpS/RoILvus3DQPQBGAo5jxGUtg4qMq3uL7sW9OLXJDpqyoyk8pu0lXscVW+J/vE2R4TwExogrG5Ka3Wdci6qeXE5S5IGwTKtRzIRUnT1qZ9eUMVOkmfEhIbj66PTC2ewoY/AbVhs++BKiyT8cnpK37JcIhitItxzDQ8Hub3Kc0hDkoE6/w7zSBsElWCnq7QVuM2v4cCiJBFKQG4KuV2qt8RFhS1rozMaSCiXCSo4Gpl3/D3Q/UB91nTYvDRSR6tZMjEksNJ82399hJnquG+wJKJpjXBBX0UV1qL9mBmeHoK9jBNV68H5anpCsNqq9N8ZpUF1Pkx91wY/8KoaL73vEmbkMXt0rPnE7D60bX9zfqM1ZEeHCVzmt2KxKQMZ1Nd1Nbre08riRUlnBueTzk8kZKz9En1WQJVWPxdUt0C/ivmWTZTeRAJ2bj9FFqFN+C6fI6mOsB5JfszA
 Fj3VG9Wy
 kS5aoaMXn/NsjJDRH+c1NEzqOly0DpUyv2d+RMLc8DVSDV2yNPuBg7RS/MgKxsFEVCKk2Jeq70hZ05G/qtKa0Cdp12860oKVLE3Vgt2xaUABj2FLZyJnmnaV7N4VbHK+/UtBiKV18jUAnIIv7CgJjG5PKuy03Op4gqFhibA0JTqMH6aDhXcFKI7JtJCtetryb/sN12mT74VhKm8HKRSX8w5RolCcVVe5Xc4c/qnTedKRKZsWRUvxxJiYyPjw52XapnNDyx8Cbpomfrd70fOOgDW009UZF8ZpIIYSW
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 02.12.2026 10:54, Aneesh Kumar K.V (Arm) wrote:
> Confidential-computing shared DMA allocations require CMA backing memory
> to be aligned to the architecture shared-memory granule. Passing explicit
> alignment orders through the DMA allocation stack exposes this derived
> constraint to callers and requires separate preferred and mandatory values.
>
> The DMA core already records whether an allocation needs shared backing in
> __DMA_ATTR_ALLOC_CC_SHARED. Pass allocation attributes to the DMA-contiguous
> entry points and derive the mandatory alignment there before calling CMA.
> Preserve the existing alignment clamping for ordinary allocations, while
> rejecting shared allocations whose granule exceeds CONFIG_CMA_ALIGNMENT so
> callers can fall back to the page allocator.

Do we really need to pass the information about required alignment to every
low-level allocator? I think that all low-level allocator obey the common rule
that the buffer is aligned to the nearest power-of-2 larger/equal to the
requested size.

IMHO it would be much easier to ensure that the caller simply aligns the
requested buffer size to the shared-memory granule size?


> Cc: Robin Murphy <robin.murphy@arm.com>
> Cc: Will Deacon <will@kernel.org>
> Cc: Marek Szyprowski <m.szyprowski@samsung.com>
> Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
> ---
>  arch/arm/mm/dma-mapping.c   |  5 ++--
>  drivers/iommu/dma-iommu.c   |  2 +-
>  include/linux/dma-map-ops.h |  9 +++----
>  kernel/dma/contiguous.c     | 47 ++++++++++++++++++++++++++++---------
>  kernel/dma/direct.c         |  2 +-
>  kernel/dma/ops_helpers.c    |  2 +-
>  kernel/dma/pool.c           |  2 +-
>  kernel/kexec_file.c         |  3 ++-
>  8 files changed, 50 insertions(+), 22 deletions(-)
>
> diff --git a/arch/arm/mm/dma-mapping.c b/arch/arm/mm/dma-mapping.c
> index fb2eb0ed7bb8..22888880b832 100644
> --- a/arch/arm/mm/dma-mapping.c
> +++ b/arch/arm/mm/dma-mapping.c
> @@ -398,7 +398,8 @@ static void *__alloc_from_contiguous(struct device *dev, size_t size,
>  	struct page *page;
>  	void *ptr = NULL;
>  
> -	page = dma_alloc_from_contiguous(dev, count, order, gfp & __GFP_NOWARN);
> +	page = dma_alloc_from_contiguous(dev, count, order, 0,
> +					 gfp & __GFP_NOWARN);
>  	if (!page)
>  		return NULL;
>  
> @@ -866,7 +867,7 @@ static struct page **__iommu_alloc_buffer(struct device *dev, size_t size,
>  		unsigned long order = get_order(size);
>  		struct page *page;
>  
> -		page = dma_alloc_from_contiguous(dev, count, order,
> +		page = dma_alloc_from_contiguous(dev, count, order, 0,
>  						 gfp & __GFP_NOWARN);
>  		if (!page)
>  			goto error;
> diff --git a/drivers/iommu/dma-iommu.c b/drivers/iommu/dma-iommu.c
> index 78742aeba932..2d2781910740 100644
> --- a/drivers/iommu/dma-iommu.c
> +++ b/drivers/iommu/dma-iommu.c
> @@ -1646,7 +1646,7 @@ static void *iommu_dma_alloc_pages(struct device *dev, size_t size,
>  	struct page *page = NULL;
>  	void *cpu_addr;
>  
> -	page = dma_alloc_contiguous(dev, alloc_size, gfp);
> +	page = dma_alloc_contiguous(dev, alloc_size, gfp, 0);
>  	if (!page) {
>  		cpu_addr = alloc_pages_exact_nid(node, alloc_size, gfp);
>  		if (!cpu_addr)
> diff --git a/include/linux/dma-map-ops.h b/include/linux/dma-map-ops.h
> index afaf2c12189b..7a83942a10f3 100644
> --- a/include/linux/dma-map-ops.h
> +++ b/include/linux/dma-map-ops.h
> @@ -99,10 +99,11 @@ int __init dma_contiguous_reserve_area(phys_addr_t size, phys_addr_t base,
>  		phys_addr_t limit, struct cma **res_cma, bool fixed);
>  
>  struct page *dma_alloc_from_contiguous(struct device *dev, size_t count,
> -				       unsigned int order, bool no_warn);
> +		unsigned int order, unsigned long attrs, bool no_warn);
>  bool dma_release_from_contiguous(struct device *dev, struct page *pages,
>  				 int count);
> -struct page *dma_alloc_contiguous(struct device *dev, size_t size, gfp_t gfp);
> +struct page *dma_alloc_contiguous(struct device *dev, size_t size,
> +				  gfp_t gfp, unsigned long attrs);
>  void dma_free_contiguous(struct device *dev, struct page *page, size_t size);
>  
>  void dma_contiguous_early_fixup(phys_addr_t base, unsigned long size);
> @@ -125,7 +126,7 @@ static inline int dma_contiguous_reserve_area(phys_addr_t size,
>  	return -ENOSYS;
>  }
>  static inline struct page *dma_alloc_from_contiguous(struct device *dev,
> -		size_t count, unsigned int order, bool no_warn)
> +		size_t count, unsigned int order, unsigned long attrs, bool no_warn)
>  {
>  	return NULL;
>  }
> @@ -136,7 +137,7 @@ static inline bool dma_release_from_contiguous(struct device *dev,
>  }
>  /* Use fallback alloc() and free() when CONFIG_DMA_CMA=n */
>  static inline struct page *dma_alloc_contiguous(struct device *dev, size_t size,
> -		gfp_t gfp)
> +		gfp_t gfp, unsigned long attrs)
>  {
>  	return NULL;
>  }
> diff --git a/kernel/dma/contiguous.c b/kernel/dma/contiguous.c
> index 90937dc7c627..cb777c71ee38 100644
> --- a/kernel/dma/contiguous.c
> +++ b/kernel/dma/contiguous.c
> @@ -39,6 +39,7 @@
>  
>  #include <asm/page.h>
>  
> +#include <linux/cc_shared.h>
>  #include <linux/memblock.h>
>  #include <linux/err.h>
>  #include <linux/sizes.h>
> @@ -357,19 +358,31 @@ int __init dma_contiguous_reserve_area(phys_addr_t size, phys_addr_t base,
>   * dma_alloc_from_contiguous() - allocate pages from contiguous area
>   * @dev:   Pointer to device for which the allocation is performed.
>   * @count: Requested number of pages.
> - * @align: Requested alignment of pages (in PAGE_SIZE order).
> + * @align: Preferred alignment of pages (in PAGE_SIZE order).
> + * @attrs: DMA allocation attributes.
>   * @no_warn: Avoid printing message about failed allocation.
>   *
>   * This function allocates memory buffer for specified device. It uses
>   * device specific contiguous memory area if available or the default
>   * global one. Requires architecture specific dev_get_cma_area() helper
>   * function.
> + *
> + * The preferred alignment is capped at CONFIG_CMA_ALIGNMENT. The internal
> + * shared-allocation attribute requires at least the architecture shared
> + * granule alignment and fails if that exceeds the CMA alignment limit.
>   */
>  struct page *dma_alloc_from_contiguous(struct device *dev, size_t count,
> -				       unsigned int align, bool no_warn)
> +		unsigned int align, unsigned long attrs, bool no_warn)
>  {
> -	if (align > CONFIG_CMA_ALIGNMENT)
> -		align = CONFIG_CMA_ALIGNMENT;
> +	unsigned int required_align = 0;
> +
> +	if (attrs & __DMA_ATTR_ALLOC_CC_SHARED)
> +		required_align = get_order(cc_shared_granule_size());
> +
> +	if (required_align > CONFIG_CMA_ALIGNMENT)
> +		return NULL;
> +
> +	align = min(max(align, required_align), CONFIG_CMA_ALIGNMENT);
>  
>  	return cma_alloc(dev_get_cma_area(dev), count, align, no_warn);
>  }
> @@ -390,10 +403,9 @@ bool dma_release_from_contiguous(struct device *dev, struct page *pages,
>  	return cma_release(dev_get_cma_area(dev), pages, count);
>  }
>  
> -static struct page *cma_alloc_aligned(struct cma *cma, size_t size, gfp_t gfp)
> +static struct page *cma_alloc_aligned(struct cma *cma, size_t size, gfp_t gfp,
> +				      unsigned int align)
>  {
> -	unsigned int align = min(get_order(size), CONFIG_CMA_ALIGNMENT);
> -
>  	return cma_alloc(cma, size >> PAGE_SHIFT, align, gfp & __GFP_NOWARN);
>  }
>  
> @@ -402,6 +414,7 @@ static struct page *cma_alloc_aligned(struct cma *cma, size_t size, gfp_t gfp)
>   * @dev:   Pointer to device for which the allocation is performed.
>   * @size:  Requested allocation size.
>   * @gfp:   Allocation flags.
> + * @attrs: DMA allocation attributes.
>   *
>   * tries to use device specific contiguous memory area if available, or it
>   * tries to use per-numa cma, if the allocation fails, it will fallback to
> @@ -412,8 +425,11 @@ static struct page *cma_alloc_aligned(struct cma *cma, size_t size, gfp_t gfp)
>   * there is no need to waste CMA pages for that kind; it also helps reduce
>   * fragmentations.
>   */
> -struct page *dma_alloc_contiguous(struct device *dev, size_t size, gfp_t gfp)
> +struct page *dma_alloc_contiguous(struct device *dev, size_t size,
> +				  gfp_t gfp, unsigned long attrs)
>  {
> +	unsigned int required_align = 0;
> +	unsigned int align = get_order(size);
>  #ifdef CONFIG_DMA_NUMA_CMA
>  	int nid = dev_to_node(dev);
>  #endif
> @@ -421,8 +437,17 @@ struct page *dma_alloc_contiguous(struct device *dev, size_t size, gfp_t gfp)
>  	/* CMA can be used only in the context which permits sleeping */
>  	if (!gfpflags_allow_blocking(gfp))
>  		return NULL;
> +
> +	if (attrs & __DMA_ATTR_ALLOC_CC_SHARED)
> +		required_align = get_order(cc_shared_granule_size());
> +
> +	if (required_align > CONFIG_CMA_ALIGNMENT)
> +		return NULL;
> +
> +	align = min(max(align, required_align), CONFIG_CMA_ALIGNMENT);
>  	if (dev->cma_area)
> -		return cma_alloc_aligned(dev->cma_area, size, gfp);
> +		return cma_alloc_aligned(dev->cma_area, size, gfp, align);
> +
>  	if (size <= PAGE_SIZE)
>  		return NULL;
>  
> @@ -431,7 +456,7 @@ struct page *dma_alloc_contiguous(struct device *dev, size_t size, gfp_t gfp)
>  		struct cma *cma = dma_contiguous_numa_area[nid];
>  		struct page *page;
>  		if (cma) {
> -			page = cma_alloc_aligned(cma, size, gfp);
> +			page = cma_alloc_aligned(cma, size, gfp, align);
>  			if (page)
>  				return page;
>  		}
> @@ -440,7 +465,7 @@ struct page *dma_alloc_contiguous(struct device *dev, size_t size, gfp_t gfp)
>  	if (!dma_contiguous_default_area)
>  		return NULL;
>  
> -	return cma_alloc_aligned(dma_contiguous_default_area, size, gfp);
> +	return cma_alloc_aligned(dma_contiguous_default_area, size, gfp, align);
>  }
>  
>  /**
> diff --git a/kernel/dma/direct.c b/kernel/dma/direct.c
> index 4d05817d6245..77ada1f92ca6 100644
> --- a/kernel/dma/direct.c
> +++ b/kernel/dma/direct.c
> @@ -125,7 +125,7 @@ static struct page *__dma_direct_alloc_pages(struct device *dev, size_t size,
>  	WARN_ON_ONCE(!PAGE_ALIGNED(size));
>  
>  	gfp |= dma_direct_optimal_gfp_mask(dev, &phys_limit);
> -	page = dma_alloc_contiguous(dev, size, gfp);
> +	page = dma_alloc_contiguous(dev, size, gfp, 0);
>  	if (page) {
>  		if (dma_coherent_ok(dev, page_to_phys(page), size) &&
>  		    (allow_highmem || !PageHighMem(page)))
> diff --git a/kernel/dma/ops_helpers.c b/kernel/dma/ops_helpers.c
> index 5cdf3f60cf47..11453e5ee0d3 100644
> --- a/kernel/dma/ops_helpers.c
> +++ b/kernel/dma/ops_helpers.c
> @@ -66,7 +66,7 @@ struct page *dma_common_alloc_pages(struct device *dev, size_t size,
>  	struct page *page;
>  	phys_addr_t phys;
>  
> -	page = dma_alloc_contiguous(dev, size, gfp);
> +	page = dma_alloc_contiguous(dev, size, gfp, 0);
>  	if (!page) {
>  		void *va = alloc_pages_exact_nid(dev_to_node(dev), size, gfp);
>  
> diff --git a/kernel/dma/pool.c b/kernel/dma/pool.c
> index 5e8cf12e8222..088149b99103 100644
> --- a/kernel/dma/pool.c
> +++ b/kernel/dma/pool.c
> @@ -99,7 +99,7 @@ static int atomic_pool_expand(struct dma_gen_pool *dma_pool, size_t pool_size,
>  		pool_size = 1 << (PAGE_SHIFT + order);
>  		if (cma_in_zone(gfp))
>  			page = dma_alloc_from_contiguous(NULL, 1 << order,
> -							 order, false);
> +							 order, 0, false);
>  		if (!page)
>  			page = alloc_pages(gfp | __GFP_NOWARN, order);
>  	} while (!page && order-- > 0);
> diff --git a/kernel/kexec_file.c b/kernel/kexec_file.c
> index b668ce8d68ee..5bcba818f046 100644
> --- a/kernel/kexec_file.c
> +++ b/kernel/kexec_file.c
> @@ -702,7 +702,8 @@ static int kexec_alloc_contig(struct kexec_buf *kbuf)
>  	if (kbuf->image->type == KEXEC_TYPE_CRASH)
>  		return -EPERM;
>  
> -	p = dma_alloc_from_contiguous(NULL, nr_pages, get_order(kbuf->buf_align), true);
> +	p = dma_alloc_from_contiguous(NULL, nr_pages,
> +				      get_order(kbuf->buf_align), 0, true);
>  	if (!p)
>  		return -ENOMEM;
>  

Best regards
-- 
Marek Szyprowski, PhD
Samsung R&D Institute Poland


