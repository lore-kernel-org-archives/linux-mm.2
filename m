Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D9C31606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 07:18:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WSnGGYPo
Received: by kanga.kvack.org (Postfix)
	id B76956B00EF; Wed, 16 Dec 2026 02:18:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B20366B05B1; Wed, 16 Dec 2026 02:18:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9E7EF6B05B2; Wed, 16 Dec 2026 02:18:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 25F7D6B00EF
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 02:18:04 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id B0952160EEF
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 07:18:03 +0000 (UTC)
X-FDA: 85548992046.05.406B182
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id 0CD4CA000B
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 07:18:01 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WSnGGYPo;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797405482;
	b=sO6TVKMiMorR3fUeT6Y+Ks4oDp3tPyW3gEExFOKtdXTKz0MT437K1yM8IDJDOH7avKYXyP
	kgoixvrPtJWOchqqKNjSwaD2pZIyKf2iZilTOFL2IFT0Jc+d6u9SOMxiTaVQWo7pYrM400
	HBp2lHP+0csLI/76Dbco6LxgRMfauU4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797405482;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=O7R1pxXoZKmIJaI6oaodEal1gMhMFWgYirwwH0Z5kFA=;
	b=hRLBP3LjcKDjNNqtGVKSpz4yQqHv9A9kSj2HB0eyKdpw0yjS5qr9uhTJoGoNFV4v75eIw/
	MWtWnS6udJNhsR43Fk8IeOJjagSC7PhslQecr17I1nAE4vEC1leOD++AOl9/eEtPNkfmAb
	P7FKKNHzBqVHp1hcEXPNm27S9bB8gj8=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WSnGGYPo;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7584442392;
	Wed, 16 Dec 2026 07:18:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C1531F00936;
	Wed, 16 Dec 2026 07:17:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797405480;
	bh=O7R1pxXoZKmIJaI6oaodEal1gMhMFWgYirwwH0Z5kFA=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=WSnGGYPoZDEUSW2jQ9T+oOw1PWjKopQbUejqFegMHdRNsNooAiHa73HG2y7eJR9Zz
	 SKn/rEc2jTauOsLQYQPp6r0dtAJHwg3DF37TLwh4NgURBfVVOqX1KUzkVT/D+FKrVQ
	 CbRjN+fnMsWKiGc/bVl/EOFnzij7zWVe6Wne87nHJgZZIfjXZ+wP+0sxE9eFnIyPqa
	 cwI3N0H96J/0Kvx5B3ph1rjbx5OiFJOnVSieT/UMtCEuxzpOELfbhKXYlOyf0ULZDD
	 tp1zmPq0Ek2jCA8bIwu5QoQem5Xf7BdrHZPZ4xkkM2+V5TmQ3hZFdZF6TG11qaHebj
	 V8Rubp6MdBAng==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: Alexey Kardashevskiy <aik@amd.com>, linux-coco@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Christian =?utf-8?Q?K=C3=B6nig?= <christian.koenig@amd.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Joerg Roedel <joro@8bytes.org>,
	Marc Zyngier <maz@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Will Deacon <will@kernel.org>,
	"T.J. Mercier" <tjmercier@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>, x86@kernel.org,
	dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
	linaro-mm-sig@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org,
	linux-media@vger.kernel.org, linux-mm@kvack.org,
	kvmarm@lists.linux.dev, patches@lists.linux.dev
Subject: Re: [PATCH v11 16/23] dma-pool: Align shared atomic pools to the
 CoCo sharing granule
In-Reply-To: <yq5ao6alkazv.fsf@kernel.org>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <20261202095446.2029567-17-aneesh.kumar@kernel.org>
 <244c7754-f82a-4e9e-97b2-b00bfac28afe@amd.com>
 <yq5ao6alkazv.fsf@kernel.org>
Date: Wed, 16 Dec 2026 12:47:42 +0530
Message-ID: <yq5ald5pk82x.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Stat-Signature: ixy7415qz6b67mgh51k7e4c1qjhoed36
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 0CD4CA000B
X-Rspamd-Server: rspam07
X-HE-Tag: 1797405481-163872
X-HE-Meta: U2FsdGVkX19q5vhvK7N/We6A7ulRJUkKzOgAor+Mv017WlEML7tw0mStQc4seydvWnXcjTuHH4Onm/MZH8jtNEDUGGSpIWdUOt+ANx6R9yf/OOGeBlTHLYipTJ1x/tH8lzZldNPptAYVSg22gCGVHmAw/g+qvsB20uLjiTiyBTgvNbDblmClS2B0y5Oh/EGEbKwER78jQYO0cLVO+ix2GouFQm5OPRYZsI/kvqobiwTuyP3aZK7HLxVubd/04pe+SBTpt9DmQIY512DmlMZ2tYpyzDpvDavzL+3OE2ack99XwHzCwN48SzMP+DfkbrbI0cem/kj3wvz9u139J14KpdjTfNPP2hEGlajKLiUP5cQ+cFf105parPTWsD67AxmlVqvwc6jfYEtNCskiODog8kRH3x0V0X8aYPYEyikhPfH174IbySaiVRV0NFP3T0Quxd6Z44LDByByFyf5kqsidPXucWN+VupQ8npZqwmElT0psMPXXPNRUEgM06CUQSKFX46e60mAMgKXw/s43S9GMgoRyfsHJbu+SlCz+E3shdBUG82apYu8R5F774Hs+GnINH46t4x9vNKEgGrvCIvf9fEs1JGtOq464NwtMZv9hfIngs95saH0QIslV3p5kg1exPPpjRae/Hf+oqp3WNkC2tIV1kyhHs5kYaoP6wKYmQmtpSto+FKGMJATNaSBM3kfqBxDwACYS3/EqRhJN1FXH66yUEzcrzbbJhMHPupt0tx3G3KrTxk0xzEW4Hh3YPHl4H2V6LVBAayqlFhN54qf/Zz8Zj/o6fNqNSKHbTWod5yeaYC7IPEt3tg8maLz0PzAX3gEXiy4kQHNhy2sSSegckwBNH9m0AG5GwczPwjcl5m7iUxNeUK7rO4JOZzpQDl5kqVcMsCW6pLH1N8oPij1Kl0hN10I+iJnBo04TartZcSrttWD4iJ8lX5wyYYwOiMwBzHWAl2IEJzlleUNyas
 VMhBgjmN
 9fxqCdKWAsryoJcWxuoX/t9X76XdvOuf473xpVYaBUkSKz64acK9jmeGw2gWPsJGDkGpr1OwIo+oKw+gQp+6IP3UbkR/LG8KJrW/G1W3tBiFd6huHBJkhoikdjDQTHVQZv9XfF0qp5DZJ02wh3QzN10hGXfv3iSzJ4AKGjdkqkquRylrsVzXgBOmEYB9egaWaVncM2gNIelu08VNl5emL2AiRLC2d+vN1qq7TC4M8BhMfxAChq0lEc3e9kzImmPId/Ha/yDIMk2QxloSIl6EpWaorxnlnGVfD+jxFSOpL7GeVSnD/DcYKFz5axx8yLXQnPQl+H7sXClARg3GiWH2/zkxFT10zLRZT4pvMAC5lpAomungo7u2fp/aLPdR9zHI6vyVI8GkmPwSTqAtAFbAXOPseyMIaLnNZOr5NpoMLwcsVwM2eQ52ZkgGe3BftD5z3kdHilc9zS5Yl17HcHi94gZsqptIWWDCF/JFP90sNee8C0t4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Aneesh Kumar K.V <aneesh.kumar@kernel.org> writes:

> Alexey Kardashevskiy <aik@amd.com> writes:
>
>> On 2/12/26 20:54, Aneesh Kumar K.V (Arm) wrote:
>
>  [ ... 59 lines skipped ... ] 
>
>>> @@ -92,6 +95,21 @@ static int atomic_pool_expand(struct dma_gen_pool *dma_pool, size_t pool_size,
>>>   	int ret = -ENOMEM;
>>>   	pgprot_t prot __maybe_unused;
>>>   
>>> +	if (dma_pool->cc_shared) {
>>> +		int err;
>>> +
>>> +		err = cc_shared_round_size(pool_size, &shared_size);
>>> +		if (err)
>>> +			return err;
>>> +
>>> +		pool_size = shared_size;
>>> +		min_order = get_order(cc_shared_granule_size());
>>> +		if (min_order > MAX_PAGE_ORDER)
>>> +			return -E2BIG;
>>> +
>>> +		attrs = __DMA_ATTR_ALLOC_CC_SHARED;
>>
>>
>> am I correct to assume I can ditch https://lore.kernel.org/r/20260916115159.1938195-10-aik@amd.com now?
>>
>
>
> It is not clear to me why that change was needed before. We should
> already be marking things correctly. This patch passes attrs to
> dma_alloc_from_contiguous().
>


I think I now understand why this is needed. We should do something
similar to swiotlb_map() here. How about the following?

commit 2b5bfcdcc874f0e14669b7aa09f7f4cf521ebe6b
Author: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
Date:   Wed Dec 16 12:14:15 2026 +0530

    dma-direct: Derive SWIOTLB allocation attributes from the pool
    
    A restricted SWIOTLB pool can contain shared memory even when
    force_dma_unencrypted() is false for the device. For example, an SME
    host may attach a shared pool to a device that supports encrypted DMA.
    
    Return the pool's sharing state through swiotlb_alloc() and use it when
    checking the DMA mask and constructing the DMA address. This allows the
    allocation to succeed with addressing that matches its backing memory.
    
    Also use the pool's sharing state when mapping the buffer into
    userspace. The allocation attributes are local to the allocator and are
    not passed back by a later dma_mmap_attrs() call. Add
    is_swiotlb_shared() so this check works for any SWIOTLB pool, with a
    stub when SWIOTLB is disabled.
    
    Fixes: d5fd03cdd6c0 ("dma: swiotlb: track pool encryption state and honor DMA_ATTR_CC_SHARED")
    Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>

diff --git a/include/linux/swiotlb.h b/include/linux/swiotlb.h
index 5f24edf47b68..f0e22644ba85 100644
--- a/include/linux/swiotlb.h
+++ b/include/linux/swiotlb.h
@@ -176,6 +176,12 @@ static inline struct io_tlb_pool *swiotlb_find_pool(struct device *dev,
 	return NULL;
 }
 
+/* Report the backing memory state for an address in a SWIOTLB pool. */
+static inline bool is_swiotlb_shared(struct device *dev, phys_addr_t paddr)
+{
+	return swiotlb_find_pool(dev, paddr) && dev->dma_io_tlb_mem->cc_shared;
+}
+
 static inline bool is_swiotlb_force_bounce(struct device *dev)
 {
 	struct io_tlb_mem *mem = dev->dma_io_tlb_mem;
@@ -206,6 +212,12 @@ static inline struct io_tlb_pool *swiotlb_find_pool(struct device *dev,
 {
 	return NULL;
 }
+
+static inline bool is_swiotlb_shared(struct device *dev, phys_addr_t paddr)
+{
+	return false;
+}
+
 static inline bool is_swiotlb_force_bounce(struct device *dev)
 {
 	return false;
@@ -290,7 +302,7 @@ extern void swiotlb_print_info(void);
 
 #ifdef CONFIG_DMA_RESTRICTED_POOL
 struct page *swiotlb_alloc(struct device *dev, size_t size,
-		unsigned long attrs);
+		unsigned long *attrs);
 bool swiotlb_free(struct device *dev, struct page *page, size_t size);
 void swiotlb_free_from_pool(struct device *dev,
 		phys_addr_t tlb_addr, struct io_tlb_pool *pool);
@@ -301,7 +313,7 @@ static inline bool is_swiotlb_for_alloc(struct device *dev)
 }
 #else
 static inline struct page *swiotlb_alloc(struct device *dev, size_t size,
-		unsigned long attrs)
+		unsigned long *attrs)
 {
 	return NULL;
 }
diff --git a/kernel/dma/direct.c b/kernel/dma/direct.c
index eb8612fa5b1c..5dc54ba84101 100644
--- a/kernel/dma/direct.c
+++ b/kernel/dma/direct.c
@@ -70,10 +70,10 @@ static gfp_t dma_direct_optimal_gfp_mask(struct device *dev, u64 *phys_limit)
 	return 0;
 }
 
-bool dma_coherent_ok(struct device *dev, phys_addr_t phys, size_t size)
+static bool __dma_coherent_ok(struct device *dev, phys_addr_t phys, size_t size,
+		bool unencrypted)
 {
-	bool require_decrypted = force_dma_unencrypted(dev);
-	dma_addr_t dma_addr = phys_to_dma_direct(dev, phys, require_decrypted);
+	dma_addr_t dma_addr = phys_to_dma_direct(dev, phys, unencrypted);
 
 	if (dma_addr == DMA_MAPPING_ERROR)
 		return false;
@@ -81,12 +81,18 @@ bool dma_coherent_ok(struct device *dev, phys_addr_t phys, size_t size)
 		min_not_zero(dev->coherent_dma_mask, dev->bus_dma_limit);
 }
 
+bool dma_coherent_ok(struct device *dev, phys_addr_t phys, size_t size)
+{
+	return __dma_coherent_ok(dev, phys, size, force_dma_unencrypted(dev));
+}
+
 static struct page *dma_direct_alloc_swiotlb(struct device *dev, size_t size,
-		unsigned long attrs)
+		unsigned long *attrs)
 {
 	struct page *page = swiotlb_alloc(dev, size, attrs);
 
-	if (page && !dma_coherent_ok(dev, page_to_phys(page), size)) {
+	if (page && !__dma_coherent_ok(dev, page_to_phys(page), size,
+				       *attrs & __DMA_ATTR_ALLOC_CC_SHARED)) {
 		swiotlb_free(dev, page, size);
 		return NULL;
 	}
@@ -292,7 +298,7 @@ void *dma_direct_alloc(struct device *dev, size_t size,
 	}
 
 	if (is_swiotlb_for_alloc(dev)) {
-		page = dma_direct_alloc_swiotlb(dev, size, attrs);
+		page = dma_direct_alloc_swiotlb(dev, size, &attrs);
 		if (page) {
 			/*
 			 * swiotlb allocations comes from pool already marked
@@ -441,7 +447,7 @@ struct page *dma_direct_alloc_pages(struct device *dev, size_t size,
 						  &cpu_addr, gfp, attrs);
 
 	if (is_swiotlb_for_alloc(dev)) {
-		page = dma_direct_alloc_swiotlb(dev, size, attrs);
+		page = dma_direct_alloc_swiotlb(dev, size, &attrs);
 		if (!page)
 			return NULL;
 
@@ -640,7 +646,8 @@ int dma_direct_mmap(struct device *dev, struct vm_area_struct *vma,
 	const pgoff_t pgoff_end = vma_end_pgoff(vma);
 	int ret = -ENXIO;
 
-	if (force_dma_unencrypted(dev))
+	if (force_dma_unencrypted(dev) ||
+	    is_swiotlb_shared(dev, PFN_PHYS(pfn)))
 		attrs |= DMA_ATTR_CC_SHARED;
 
 	vma->vm_page_prot = dma_pgprot(dev, vma->vm_page_prot, attrs);
diff --git a/kernel/dma/swiotlb.c b/kernel/dma/swiotlb.c
index 32908a559bcf..bcd6782f450b 100644
--- a/kernel/dma/swiotlb.c
+++ b/kernel/dma/swiotlb.c
@@ -2000,7 +2000,8 @@ static inline void swiotlb_create_debugfs_files(struct io_tlb_mem *mem,
 
 #ifdef CONFIG_DMA_RESTRICTED_POOL
 
-struct page *swiotlb_alloc(struct device *dev, size_t size, unsigned long attrs)
+struct page *swiotlb_alloc(struct device *dev, size_t size,
+		unsigned long *attrs)
 {
 	struct io_tlb_mem *mem = dev->dma_io_tlb_mem;
 	struct io_tlb_pool *pool;
@@ -2011,9 +2012,6 @@ struct page *swiotlb_alloc(struct device *dev, size_t size, unsigned long attrs)
 	if (!mem)
 		return NULL;
 
-	if (mem->cc_shared != !!(attrs & __DMA_ATTR_ALLOC_CC_SHARED))
-		return NULL;
-
 	align = (1 << (get_order(size) + PAGE_SHIFT)) - 1;
 	index = swiotlb_find_slots(dev, 0, size, align, &pool);
 	if (index == -1)
@@ -2027,6 +2025,12 @@ struct page *swiotlb_alloc(struct device *dev, size_t size, unsigned long attrs)
 		return NULL;
 	}
 
+	/* Derive DMA addressing and CPU mappings from the pool's memory. */
+	if (mem->cc_shared)
+		*attrs |= __DMA_ATTR_ALLOC_CC_SHARED;
+	else
+		*attrs &= ~__DMA_ATTR_ALLOC_CC_SHARED;
+
 	return pfn_to_page(PFN_DOWN(tlb_addr));
 }
 


