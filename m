Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5FDF8606A323
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 09:59:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YZBGKMun
Received: by kanga.kvack.org (Postfix)
	id 81B3E6B05DE; Wed,  2 Dec 2026 04:58:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7F28E6B0682; Wed,  2 Dec 2026 04:58:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6E14B6B0683; Wed,  2 Dec 2026 04:58:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 4F5CD6B05DE
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:58:59 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id E11201C2496
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:58:58 +0000 (UTC)
X-FDA: 85498594356.14.785C72F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf04.hostedemail.com (Postfix) with ESMTP id 4C59A40004
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:58:57 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YZBGKMun;
	spf=pass (imf04.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796205537;
	b=EKeBLaujq1v4Ze6U9ygavUYrLH5QXuQsaiPZwP2MmjJ1n/2MPxX4qiN5L9RKKHHiYQ9357
	rrZwjX8qhQ78yVmVNMYy3+ukNK6DOWUJ/3uAoiMfsPAq4xkKpPyLT5uN5I1EajT4kVI3Gq
	JBc7WEuUS20GCmDBDekwatIW7XzgjGk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796205537;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DVvKnACCPIbXoftzLqwTdEpAa0pbz37DTaaBpcYI1JY=;
	b=mXeG325nGEo/3nqRvN6V9rM3IopZSN1dtDmVdWt/kCCJrW0uQ0Vu77pO0bl5L2exEXL3kG
	/o7OwMqr0RzFdDif/PyWkf7cYEGyhL4PRDv/0Wd8IfR+GdFw69ddRuJ3WQkMrTenw0zlbt
	DCB5dR4/X2UOe93OL4wvg4Th8dWkd+Q=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YZBGKMun;
	spf=pass (imf04.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CF64D621C8;
	Wed,  2 Dec 2026 09:58:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 480321F00896;
	Wed,  2 Dec 2026 09:58:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796205536;
	bh=DVvKnACCPIbXoftzLqwTdEpAa0pbz37DTaaBpcYI1JY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YZBGKMunYVR0xwWf8bFeMGg6BZlEIgymTuS8RbpYO8064fe0FQUv3iKR54mGkAMjk
	 7r7koCj1klfSjk7EVI6Z19aQ6fw/Y7xJjiX9eiqcq+nc9CvRIiOyzPsTDK/AZJdbqT
	 IGjEDb1LTR+R9l0c8/rfmBreMd6yYlFqb+Z9p6Hu1dmUchMpoTFlUzK1P5C/yXVAz7
	 LfgWOx1quj2+u0VvQ4gaq9/n/WOAupb20kuoX+7u1MfTyNx1jIjRsVxKvj1B+h3dr5
	 t6MfjwgaI60kwbxZTJxFTOkDdJ+MWETgu/MZUWwJ2/W4E1yA9bfUp0qg53DqD78+m+
	 P9aZBc15yoFsA==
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
Subject: [PATCH v11 17/23] dma-direct: Align CoCo shared DMA allocations to the shared granule size
Date: Wed,  2 Dec 2026 15:24:40 +0530
Message-ID: <20261202095446.2029567-18-aneesh.kumar@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 4C59A40004
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: qr31cfbaz33e86j8wrqb8nfwuwwsgqs7
X-HE-Tag: 1796205537-889089
X-HE-Meta: U2FsdGVkX18inIGWaWAfwHlSs/Kv8MP0THeS0ego0ZMxH9CBiIv6FacLOOTDYIP2H4HG+FNhtsQHn171lPmUpnWzI7+7+8yrujHPvlZ5qeS1XhdieYnbVsYxz/N3K3tOkm83bjylc8/h6JNKDpOtf/b/PRM+e8DcBwKO3UWmXU4EI4XgWnFfMr5iaoLBF0WR9ShvdNvXTXB99V6+RmKj00AtlePMmJFfpshMmBUDZFQU+sKEf5cxEazxGyiPGGlmlikrv0yvCpuD4Y7TUD7lKeYZa7HAmXt65f/POJ046VcBQ07iifjwmZxOpuL5i5rg2Xtvo9Nq5/3wcNsKGVqZk+mof30Hbd03EAM9WEheUzgq33hMvSG3m6nIX6jaI1ITgIqAO3i6m6Z0BW4fvaANt0PtEdq8I/xJCaIHOgfDAOLHLqmkRsYrGnTOuYTo8w6rsQ0NoOgBdrHUwC8ibxbEaXT5CBBFUwHW6wg7UWcGhWdAMDU9N9Gw/223rjsQFNnHEGBBKtCrzSuEowT7vdWxesyUOZ4WbTHUz6bzj+BNS+FHj8OnMcGoX0FwRUYIkTIwzaeMt4x2T7A3d97Xk7ntuLgQmZeL7lFx+oqYwuDyX9K8aXc04zG/NR73MK4spL5XaYDQLHzdih+GnxbxTW9QCU0pTUCPdzw2yDzMxqcM1o5zn0iNjStHeOYuhI9P2vhAg5yomBxEEzIxMT9zQgRH+UHuSXtvEyibKmhD4VG1345jdnjMNNP8lSWeq0P16IzZPLDHQ+Yrawb9QoS9Pcp5iUADXKcXFAg/S3XCLNmr2wApLzGR9/9mLLMbHr2jph6K2zC2scPBhvDwQ2kcMmwAjYd1+pWV0WVmhQ7zB2lERYcE3LsgvRe5X8nkW4m3gqJAScaGBguTlzC2gpuACs3kDeSLCFCgzxEcY/m6sWkfq9dWjb885jNQONhYrtLtJvUKfXsrqiAV9o4Z0e05rql
 9ej99XQg
 BCULficZ0lkcSFvPZCVlAB2acNHBO85ELOZQOaa/52JSkkTNgdXidf5IdWG7GkHRkLR/WQICe//1YeCwaUlHGF588IPfaHm7inWSWqUlM4d2U0kplfiWWBT5+UMk3BDhVR0ANv+8EAbJoloNNjCRm7y+Y5VS3rVxiZD+StG2Kb766bS75WX+hpfD2qEWcgPNSfLFCepMPT2p/Z3763sG5S9HcahXBxbp0ew6ouCuvC+9qv1G7d/Elr1tQGSsAsXzrCFNTd6XkCp2lKtN4pU/i0jmaycxw+qsWJG70qYJvW1h5qdcREpBBA5lrhOhuTbSaXV/GlhPeZeBDMMj4buUlv/bjb7RV22BQDD+myGGnc9KfEpuuop+ek+28SjS6FiMNJ1xu311aYqdCUgMDBJsdGX+65ypBkRJI3+sHvXOxCcbweUrT6noMkApWCF8AA44/digd641/wdqBCRnKy7GheGN1Pnt7PLgAuWVhAAm5ST6Jgp6/PmgUUHTKlId5jkvwx+Xj3Mse0o7pa8cGL4aVCN+lvGPW4nYQde0M
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use the common CoCo shared-memory helpers for allocations backed
directly by CMA or the page allocator. Round the backing allocation to a
whole shared granule and pass the resolved shared-allocation attribute
through the DMA contiguous allocator so it can enforce the mandatory
alignment.

Repeat granule rounding before freeing direct allocations so the
transition back to private memory and dma_free_contiguous() cover
exactly the range acquired by the allocation path.

Cc: Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Robin Murphy <robin.murphy@arm.com>
Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 kernel/dma/direct.c | 55 +++++++++++++++++++++++++++++++++++----------
 1 file changed, 43 insertions(+), 12 deletions(-)

diff --git a/kernel/dma/direct.c b/kernel/dma/direct.c
index 77ada1f92ca6..c877df9873f2 100644
--- a/kernel/dma/direct.c
+++ b/kernel/dma/direct.c
@@ -11,10 +11,10 @@
 #include <linux/scatterlist.h>
 #include <linux/pfn.h>
 #include <linux/vmalloc.h>
-#include <linux/set_memory.h>
 #include <linux/slab.h>
 #include <linux/pci-p2pdma.h>
 #include <linux/cc_platform.h>
+#include <linux/cc_shared.h>
 
 #include "direct.h"
 
@@ -85,7 +85,7 @@ static int dma_set_decrypted(struct device *dev, void *vaddr, size_t size)
 {
 	int ret;
 
-	ret = set_memory_decrypted((unsigned long)vaddr, PFN_UP(size));
+	ret = cc_make_shared(vaddr, size);
 	if (ret)
 		pr_warn_ratelimited("leaking DMA memory that can't be decrypted\n");
 	return ret;
@@ -95,7 +95,7 @@ static int dma_set_encrypted(struct device *dev, void *vaddr, size_t size)
 {
 	int ret;
 
-	ret = set_memory_encrypted((unsigned long)vaddr, PFN_UP(size));
+	ret = cc_make_private(vaddr, size);
 	if (ret)
 		pr_warn_ratelimited("leaking DMA memory that can't be re-encrypted\n");
 	return ret;
@@ -115,7 +115,7 @@ static struct page *dma_direct_alloc_swiotlb(struct device *dev, size_t size,
 }
 
 static struct page *__dma_direct_alloc_pages(struct device *dev, size_t size,
-		gfp_t gfp, bool allow_highmem)
+		gfp_t gfp, bool allow_highmem, unsigned long attrs)
 {
 	int node = dev_to_node(dev);
 	struct page *page;
@@ -125,7 +125,7 @@ static struct page *__dma_direct_alloc_pages(struct device *dev, size_t size,
 	WARN_ON_ONCE(!PAGE_ALIGNED(size));
 
 	gfp |= dma_direct_optimal_gfp_mask(dev, &phys_limit);
-	page = dma_alloc_contiguous(dev, size, gfp, 0);
+	page = dma_alloc_contiguous(dev, size, gfp, attrs);
 	if (page) {
 		if (dma_coherent_ok(dev, page_to_phys(page), size) &&
 		    (allow_highmem || !PageHighMem(page)))
@@ -202,7 +202,7 @@ static void *dma_direct_alloc_no_mapping(struct device *dev, size_t size,
 {
 	struct page *page;
 
-	page = __dma_direct_alloc_pages(dev, size, gfp & ~__GFP_ZERO, true);
+	page = __dma_direct_alloc_pages(dev, size, gfp & ~__GFP_ZERO, true, 0);
 	if (!page)
 		return NULL;
 
@@ -223,6 +223,7 @@ void *dma_direct_alloc(struct device *dev, size_t size,
 	bool remap = false, set_uncached = false;
 	bool mark_mem_decrypt = false;
 	bool allow_highmem = true;
+	size_t shared_size;
 	struct page *page;
 	void *cpu_addr;
 
@@ -302,8 +303,16 @@ void *dma_direct_alloc(struct device *dev, size_t size,
 		return NULL;
 	}
 
+	if (mark_mem_decrypt) {
+		if (cc_shared_round_size(size, &shared_size))
+			return NULL;
+
+		size = shared_size;
+	}
+
 	/* we always manually zero the memory once we are done */
-	page = __dma_direct_alloc_pages(dev, size, gfp & ~__GFP_ZERO, allow_highmem);
+	page = __dma_direct_alloc_pages(dev, size, gfp & ~__GFP_ZERO,
+					allow_highmem, attrs);
 	if (!page)
 		return NULL;
 
@@ -322,7 +331,7 @@ void *dma_direct_alloc(struct device *dev, size_t size,
 		void *lm_addr;
 
 		lm_addr = page_address(page);
-		if (set_memory_decrypted((unsigned long)lm_addr, PFN_UP(size)))
+		if (dma_set_decrypted(dev, lm_addr, size))
 			goto out_leak_pages;
 	}
 
@@ -381,6 +390,7 @@ void dma_direct_free(struct device *dev, size_t size,
 	phys_addr_t phys;
 	bool mark_mem_encrypted = false;
 	struct io_tlb_pool *swiotlb_pool;
+	size_t shared_size;
 	unsigned int page_order = get_order(size);
 
 	/*
@@ -424,6 +434,13 @@ void dma_direct_free(struct device *dev, size_t size,
 		/* Swiotlb doesn't need a page attribute update on free */
 		mark_mem_encrypted = false;
 
+	if (mark_mem_encrypted) {
+		if (WARN_ON_ONCE(cc_shared_round_size(size, &shared_size)))
+			return;
+
+		size = shared_size;
+	}
+
 	if (is_vmalloc_addr(cpu_addr)) {
 		vunmap(cpu_addr);
 	} else {
@@ -435,10 +452,8 @@ void dma_direct_free(struct device *dev, size_t size,
 		void *lm_addr;
 
 		lm_addr = phys_to_virt(phys);
-		if (set_memory_encrypted((unsigned long)lm_addr, PFN_UP(size))) {
-			pr_warn_ratelimited("leaking DMA memory that can't be re-encrypted\n");
+		if (dma_set_encrypted(dev, lm_addr, size))
 			return;
-		}
 	}
 
 	if (swiotlb_pool)
@@ -451,6 +466,7 @@ struct page *dma_direct_alloc_pages(struct device *dev, size_t size,
 		dma_addr_t *dma_handle, enum dma_data_direction dir, gfp_t gfp)
 {
 	unsigned long attrs = 0;
+	size_t shared_size;
 	struct page *page;
 	void *cpu_addr;
 	bool mark_mem_decrypt;
@@ -474,7 +490,14 @@ struct page *dma_direct_alloc_pages(struct device *dev, size_t size,
 		goto setup_page;
 	}
 
-	page = __dma_direct_alloc_pages(dev, size, gfp, false);
+	if (mark_mem_decrypt) {
+		if (cc_shared_round_size(size, &shared_size))
+			return NULL;
+
+		size = shared_size;
+	}
+
+	page = __dma_direct_alloc_pages(dev, size, gfp, false, attrs);
 	if (!page)
 		return NULL;
 
@@ -501,6 +524,7 @@ void dma_direct_free_pages(struct device *dev, size_t size,
 	phys_addr_t phys;
 	void *vaddr = page_address(page);
 	struct io_tlb_pool *swiotlb_pool;
+	size_t shared_size;
 	/*
 	 * if the device had requested for an unencrypted buffer,
 	 * convert it to encrypted on free
@@ -517,6 +541,13 @@ void dma_direct_free_pages(struct device *dev, size_t size,
 	if (swiotlb_pool)
 		mark_mem_encrypted = false;
 
+	if (mark_mem_encrypted) {
+		if (WARN_ON_ONCE(cc_shared_round_size(size, &shared_size)))
+			return;
+
+		size = shared_size;
+	}
+
 	if (mark_mem_encrypted && dma_set_encrypted(dev, vaddr, size))
 		return;
 
-- 
2.43.0


