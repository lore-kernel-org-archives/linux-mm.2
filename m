Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 347D7606A326
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 05:45:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=inUYGuPR
Received: by kanga.kvack.org (Postfix)
	id C504C6B05B1; Wed, 16 Dec 2026 00:45:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C27B36B05E5; Wed, 16 Dec 2026 00:45:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B3D7A6B05E6; Wed, 16 Dec 2026 00:45:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7B9BF6B05B1
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 00:45:49 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id E4015140109
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:45:48 +0000 (UTC)
X-FDA: 85548759576.04.BE663FC
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf06.hostedemail.com (Postfix) with ESMTP id 4A90918000E
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:45:47 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=inUYGuPR;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797399947;
	b=qSXdxX1PpsD7QXpr/mCHGa73hHWBeTMyKqY4/sc5fAvXo7feb0WnxgO5D/tbUpBf72DAqz
	NArdAbdqFNDAViJpo/+YJLrxKqS5dTzwkDN7HrHNn+YwxR/EFROmaMrPMbqagg3Lfz75NN
	pvubMGIZn0oRpOdOfK4Ljz6sfcV/WLY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797399947;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eC6r5I6mGly4ECZgJg5FzulKHM72U84BIOdb7bAjXUQ=;
	b=U7WVkqJhCoiyd2jol4yJCDgWln0YpkedYIX7gqFFszExAXv3TTgx9ItvN2wch1ETK4HEyr
	nJESI+fMBbaW142Nx/Es1p7pZ/0vfpn41RPN5m4OV4bFJlTrCc5nA8/o7wAxr978+qzYWo
	zjHmLJLICraIr3h6AuokDmaRfNMTDqo=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=inUYGuPR;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CE06C6244F;
	Wed, 16 Dec 2026 05:45:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCF491F0156A;
	Wed, 16 Dec 2026 05:45:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399946;
	bh=eC6r5I6mGly4ECZgJg5FzulKHM72U84BIOdb7bAjXUQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=inUYGuPRtmXKCAHnVUmvrHS1G2FclK7HytmPHUXJim+HUrgF5DRfy0srIz6ldrtrk
	 SH6GrdUGc/06X3S0VINJfwwTZhc9TmqBQcIGKtS6hnajY5BuFWCqJUCGGw17TTK3ak
	 I1nRsvUh2AAp+5zEzLzWcFNdAGxQm35ZNuGzooXoduq0V5dK0OkYKGcDP4G0cVTkGO
	 wfCNa+2lYCumkB51UxnVWrMVaT8nJ7BDUVZwCq8rZs8VPN6+VeGMFmwDNNZ8I1NRAa
	 3DmitWr+VykeaFKxoPR2r5GAxVwJr/MTfIRBzKa42vFdwx1QcIdJvTDsGaADhXARgi
	 ttpMB736PXWbg==
From: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>
To: linux-coco@lists.linux.dev
Cc: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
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
	Vasily Gorbik <gor@linux.ibm.com>,
	x86@kernel.org,
	dri-devel@lists.freedesktop.org,
	iommu@lists.linux.dev,
	linaro-mm-sig@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org,
	linux-media@vger.kernel.org,
	linux-mm@kvack.org,
	kvmarm@lists.linux.dev,
	patches@lists.linux.dev
Subject: [PATCH v12 30/37] swiotlb: Use the shared allocator for the late default pool
Date: Wed, 16 Dec 2026 11:08:00 +0530
Message-ID: <20261216053807.127524-31-aneesh.kumar@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216053807.127524-1-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 34qfkfx9kp814ff1mg3z93xw9doxkkao
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 4A90918000E
X-HE-Tag: 1797399947-933905
X-HE-Meta: U2FsdGVkX19Od4etQNUvZvFH5Z3tQm9B0IwpI4q2uLZWyMOXKONUItkMSi7f08m1Yaisf740jek/ywX5gJx+JdgTWJI+S4CnOQ3Nh1qQnhyrTQtZte5mOv4UDL0P2C09lDN9O2mbwdLOTiZlD+TMXhwv5yO3OcE8FGUE2vQ8J2UaNXwkAEZo/YfbQE/dMmSUEa80NeGIAE9Xr/2FI2zNHgn7BDrq6LMxi1Y0rDcbv3n6wR2XFMF/BApYdsgtGKoHD80gfkG+Z/7tsuUTCayVYDAxxi5vPrP+bfvcVDJhj+0eRkY43z28MdSY16OqQoCbODqtGPIUQTKUN51BtQ61v50j6tHlgapU+mZ4ol08/i/nLlQBulfGWHsWQlpgiDTfmIegrlxsmYEe+Vpz61NedctjgiFgqFB05R48p3E6YjKyOLX3JU0GNCOQkUIDOP6Fr5IaTQ6jYnTwVJ4Bc0N3ZiNV3qVjKmmCp85LwcO1sPC8hlYE/zWVGBw+6fzdIBhsMI0bHJvvyyTCJ18+EHCPbEwvViNwz8u0Lzwnw8jma8xTvHLp3weG2p/WwgLsdBSfh4Ghk5RwZrAhsgUczgEwo9mRCS5oxi1f/oCUVgBB5+IwSYeQmkkLyNX0nyPLWjWKQd0hIexZPavIkWEtgX3uP1jbtAZuKIU83AdfyEJ+6bPJ8Utu7KVBO1pjsAV/KNlki0Xt8fIDtJnWSv94119eBKKwvFzQtBXIIoiA1+WbdqgLMPjpi3LeYo2rSi0dBwPg5s/2s9Rs4h2tokhVmLl89gUt7TjyEFsv8nvpa2Uq4Do+EkjL1Rf9cruJFwHdeuS6iKMElXQ1/hxfnSVlVmLxC7a9PotPLgK252oYnQ+1W84oXyspRDLyp/jeVqvRuuO8GUtWI2Y/n2ScXMxV9RnLJt5SPaMCgpNBJDBSPxB610N9zdxwPwShsbtH2roT4QjkHjzBeXcry875BYxwECE
 uZb4qami
 BZNI3GD3Hp0WfEJsQ9zHznz/62qiVjXFy4t9bbPqWGsp5D4PkwVniY2t+CKfkqxGGkrTrISE37ELmfNVBbTXTAMVwzp69zEcRDUjv93wt9RqclY0yEA5LOVl4ArdjSz0C/BNQXVqvIvYyzdbkF1SMI8A0/iQcYqtbS/l6qx54Kegn58T80s9pI/g5/9ZeiK8XeRstJpE/PVXRO7iLGiex5tK2nl0Lb+y8wJOx7+NWNHHrbwrFN3YD692BkGGkECAUh0kY/hRF6luvZJd3pSJ5PVI3fdhdcVtEZOB8NPA1//1UJMrSrfRZklX3cg3RpGV8nJUJ+FO701wvjfcomg1HX8/PFIQ7AfXRrW80CJmmcEJS9j8b6ZNypCHu46rssELB2zzmDKo/Hs5KOWSL55E4aJYPr4VcfwNKWrwGpD+kXb6Z3pRKoT9ajVh6Zy5EQueassGSiEcYBZq5Qm0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Allocate shared late default-pool memory with alloc_cc_shared() and use
cc_shared_alloc_size() to derive its usable slab count. Leave granule
rounding and memory transitions to the common allocator.

Use the requested order rather than the actual allocation size for
allocation and remap retries, so each retry makes progress even when the
sharing granule is larger than the request.

Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 kernel/dma/swiotlb.c | 79 ++++++++++++++++++++++++++------------------
 1 file changed, 47 insertions(+), 32 deletions(-)

diff --git a/kernel/dma/swiotlb.c b/kernel/dma/swiotlb.c
index 14c5ecfad1dc..c9468bbcb40b 100644
--- a/kernel/dma/swiotlb.c
+++ b/kernel/dma/swiotlb.c
@@ -549,8 +549,8 @@ int swiotlb_init_late(size_t size, gfp_t gfp_mask,
 	struct io_tlb_pool *mem = &io_tlb_default_mem.defpool;
 	unsigned long nslabs = ALIGN(size >> IO_TLB_SHIFT, IO_TLB_SEGSIZE);
 	unsigned int order, area_order, slot_order;
-	bool leak_pages = false;
 	unsigned int nareas;
+	size_t alloc_size;
 	unsigned char *vstart = NULL;
 	bool retried = false;
 	int rc = 0;
@@ -582,10 +582,16 @@ int swiotlb_init_late(size_t size, gfp_t gfp_mask,
 	nslabs = SLABS_PER_PAGE << order;
 
 	while ((SLABS_PER_PAGE << order) > IO_TLB_MIN_SLABS) {
-		vstart = (void *)__get_free_pages(gfp_mask | __GFP_NOWARN,
-						  order);
+		alloc_size = PAGE_SIZE << order;
+		if (io_tlb_default_mem.cc_shared)
+			vstart = alloc_cc_shared(gfp_mask | __GFP_NOWARN,
+						 alloc_size);
+		else
+			vstart = (void *)__get_free_pages(gfp_mask | __GFP_NOWARN,
+							  order);
 		if (vstart)
 			break;
+
 		order--;
 		nslabs = SLABS_PER_PAGE << order;
 		retried = true;
@@ -594,21 +600,37 @@ int swiotlb_init_late(size_t size, gfp_t gfp_mask,
 	if (!vstart)
 		return -ENOMEM;
 
-	if (remap)
-		rc = remap(vstart, nslabs);
-	if (rc) {
-		free_pages((unsigned long)vstart, order);
+	if (io_tlb_default_mem.cc_shared)
+		alloc_size = cc_shared_alloc_size(vstart);
 
-		nslabs = ALIGN(nslabs >> 1, IO_TLB_SEGSIZE);
-		if (nslabs < IO_TLB_MIN_SLABS)
-			return rc;
-		retried = true;
-		goto retry;
+	nslabs = alloc_size >> IO_TLB_SHIFT;
+
+	if (remap) {
+		rc = remap(vstart, nslabs);
+		if (rc) {
+			if (io_tlb_default_mem.cc_shared)
+				free_cc_shared(vstart);
+			else
+				free_pages((unsigned long)vstart, order);
+			/*
+			 * order records the requested size; nslabs
+			 * includes allocation rounding. Halve the request
+			 * so retries reach IO_TLB_MIN_SLABS. Halving
+			 * nslabs could repeat the same request
+			 * indefinitely.
+			 */
+			nslabs = ALIGN((SLABS_PER_PAGE << order) >> 1, IO_TLB_SEGSIZE);
+			if (nslabs <= IO_TLB_MIN_SLABS)
+				return rc;
+
+			retried = true;
+			goto retry;
+		}
 	}
 
 	if (retried) {
 		pr_warn("only able to allocate %ld MB\n",
-			(PAGE_SIZE << order) >> 20);
+			(nslabs << IO_TLB_SHIFT) >> 20);
 	}
 
 	rc = -ENOMEM;
@@ -625,15 +647,6 @@ int swiotlb_init_late(size_t size, gfp_t gfp_mask,
 	if (!mem->slots)
 		goto error_slots;
 
-	if (io_tlb_default_mem.cc_shared) {
-		rc = set_memory_decrypted((unsigned long)vstart,
-					  (nslabs << IO_TLB_SHIFT) >> PAGE_SHIFT);
-		if (rc) {
-			leak_pages = true;
-			goto error_decrypt;
-		}
-	}
-
 	swiotlb_init_io_tlb_pool(mem, virt_to_phys(vstart), vstart, nslabs, true,
 				 nareas);
 	add_mem_pool(&io_tlb_default_mem, mem);
@@ -641,12 +654,12 @@ int swiotlb_init_late(size_t size, gfp_t gfp_mask,
 	swiotlb_print_info();
 	return 0;
 
-error_decrypt:
-	free_pages((unsigned long)mem->slots, slot_order);
 error_slots:
 	free_pages((unsigned long)mem->areas, area_order);
 error_area:
-	if (!leak_pages)
+	if (io_tlb_default_mem.cc_shared)
+		free_cc_shared(vstart);
+	else
 		free_pages((unsigned long)vstart, order);
 	return rc;
 }
@@ -654,7 +667,6 @@ int swiotlb_init_late(size_t size, gfp_t gfp_mask,
 void __init swiotlb_exit(void)
 {
 	struct io_tlb_pool *mem = &io_tlb_default_mem.defpool;
-	bool leak_pages = false;
 	unsigned long tbl_vaddr;
 	size_t tbl_size, slots_size;
 	unsigned int area_order;
@@ -681,19 +693,22 @@ void __init swiotlb_exit(void)
 	tbl_size = PAGE_ALIGN(mem->end - mem->start);
 	slots_size = PAGE_ALIGN(array_size(sizeof(*mem->slots), mem->nslabs));
 
-	if (io_tlb_default_mem.cc_shared) {
-		if (set_memory_encrypted(tbl_vaddr, tbl_size >> PAGE_SHIFT))
-			leak_pages = true;
-	}
-
 	if (mem->late_alloc) {
 		area_order = get_order(array_size(sizeof(*mem->areas),
 			mem->nareas));
 		free_pages((unsigned long)mem->areas, area_order);
-		if (!leak_pages)
+		if (io_tlb_default_mem.cc_shared)
+			free_cc_shared((void *)tbl_vaddr);
+		else
 			free_pages(tbl_vaddr, get_order(tbl_size));
 		free_pages((unsigned long)mem->slots, get_order(slots_size));
 	} else {
+		bool leak_pages = false;
+
+		if (io_tlb_default_mem.cc_shared &&
+		    set_memory_encrypted(tbl_vaddr, tbl_size >> PAGE_SHIFT))
+			leak_pages = true;
+
 		memblock_free(mem->areas,
 			array_size(sizeof(*mem->areas), mem->nareas));
 		if (!leak_pages)
-- 
2.43.0


