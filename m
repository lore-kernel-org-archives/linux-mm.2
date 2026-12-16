Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7DAB4606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 05:41:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KvESj9kM
Received: by kanga.kvack.org (Postfix)
	id 4AD436B05C7; Wed, 16 Dec 2026 00:41:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 456026B05C8; Wed, 16 Dec 2026 00:41:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 31D846B05C9; Wed, 16 Dec 2026 00:41:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1555C6B05C7
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 00:41:29 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 6C2EAA81D6
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:41:27 +0000 (UTC)
X-FDA: 85548748614.30.D9F77C5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id C3C1DC000C
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:41:25 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KvESj9kM;
	spf=pass (imf10.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797399685;
	b=VpV8UwIcZH79pY0OB9e6b83cc3vhlgxWcLwwnvH22u6eGf7kv4MHyiriwQ/5dBLfSsXSTf
	+HfAfgnEVIcEWr0Mk5nma5wMDDNU+Q4als2VVAPEEmEpJFRrl/yAbFnIigePrg1TjS/UsU
	N/+no4nfPZOkeBImFaXtMlZT7yNXxm0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797399685;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SzOxUqvBuCqbOawgOTLxUwKcNS1a0+Iz3brg2nlP9h4=;
	b=acBrk2FtgrFkg78gwi8S/lAf+qWXNLAP7MomOjC90+jzeBD2GnjHfsou6mFSD2ktjFhHHo
	U1ilZNgspX/SnLdMw3s+p+e093rCdJ9uD3SKe2JWRUJ3pzPVnylojwhlfJ4E4VIRLXZKha
	f2UPay45zOfMqU7LvnS05hEDCMxeJGo=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KvESj9kM;
	spf=pass (imf10.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1872F433DD;
	Wed, 16 Dec 2026 05:41:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6C6A1F00936;
	Wed, 16 Dec 2026 05:41:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399685;
	bh=SzOxUqvBuCqbOawgOTLxUwKcNS1a0+Iz3brg2nlP9h4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KvESj9kM+xfglrupDRJ8FoU7WdTygW18pB5+tC5fIIjLyVuqB66Pf3QO6ifk415wP
	 V+qPlle6Pk70Sd6Oh/b0cPp84J0uD/zqv2bxRDmiJfOed3awSyQqL76wQeDRhGDNAA
	 SyX94g9wLXVwVbCpxdLSCQl7JE+N9PpcVW0ajSTkbe6IsHJHy9Lsp1TfdkTDWFLYK5
	 W5S5xqCZ5zxChLegbq2Y/doCGTHaPR+SOagxwIked0dXe1N1L93a+BbgAXCVDMem5x
	 zLY8ngAq4MoNp/4aYPudvHssmLIq+nKWB7nzsOcEy7DUb2QXTN3HnQtFOLWn/oEDUE
	 2fLU8Avr95X6w==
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
Subject: [PATCH v12 12/37] dma-direct: Avoid redundant clearing of shared allocations
Date: Wed, 16 Dec 2026 11:07:42 +0530
Message-ID: <20261216053807.127524-13-aneesh.kumar@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216053807.127524-1-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: C3C1DC000C
X-Rspam-User:
X-Stat-Signature: 5qyri1wydee9nzgxdxqw9d5mpijj6jez
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797399685-567956
X-HE-Meta: U2FsdGVkX1/lk0L3oVNIPmNIIqTVNf/aQHVsB3Aqz0BCo739vbM0+AdGQu0JTxbJQpR4u7QnR5rod/0HyVWrpApHYq2WuV8Y5ZuL1+cUatckJZx5vAGoa/z5Suaea695r3GlMhDtRTy9zxXNcYszyNjjgLmNYFi2D32NeXD5n5pyez7zSPoJpj8jTgonJSHn3Zl1zVcZoDPEC18DHgxvC80SURlo90dbQjZxUCUjB7vInTiCgeCfGlBsn0YW/MltAp8WHP5SpthfYkA44pn5Kdbn9u6vpIVp4llGj917SHmxIPBSZHbsjQ8rcOmOwV0ccuauhWsmvW38ZXEw9hQRfINM2e4ozfbhB+1vkxv5ksUz0NrMmKYyKg8A15sfcs7e8suvVDK3SwkffWHcbqN1HDWr8/XqGsr7Nl4eDBI4VaI2uZcHP5DZ1NbYexX6mV3XdM72+T5xsetoG2KEOcpJ9BTAyWwwL7soucaVZdWRFbhJTA2eMrP3wA/f8eyQbyf6ktZo/UOh1vlzvNnStfyeLgqgyl9AT831YRW19DcuKeEz/NmeI0trPeVonVKxpgk1tObLZ4TozddzHX6vkNq6mqjji0cOuZXpCTa43CyYwPYNdUnUkptS7qTRgu8esjLRr3oEgrf9rDPzM2sUmdrnUhNBQ1RDpho+ry9hJJR2OLazhQXwEjZUqKboyp6WJvKpzNSaTey5RsVJt668L7+PEsXh5oMFuALC7FgVSOHzZhKR24EFf7Bm3aUwXMKlnCxkl6VdcO8h4yYbwAiifaIT6V3qvBZhgmps7Gczu02/e6Lr8rr8/ybqwA0+HoarcN7A2cJEqk77e8BUW5cxJ68g7CdDNK7T82wnDDfZEuCJfZ9ycuuq+6fhxFed0J4sVNLR4JT90lNg1rNDSxK73qisjm572MFfvyxbOR1VV7G1vMmcgF0I56rMbqut16K2S81C79EucN7d1kw29TCK9IO
 Qv5HDEee
 P4h/8aToYEuBa/dLVR8vZ3VrhpCyv7hFOwACO01ofshKRMhflU1kmv/JbJaEnXPYoGm2M4B3dw4xv4wB+SlnhhP7q6JumxrTW56/ccC/cdGc3z6G2djMzMJnCVWEp5K9F+DKRpKileUCQQGBNqFOQZfNNVR764IjNqhhxclFPRwyVj1PpJB4T0cO7X2Vl17jqy0Gb2RsP87M7LJUNbmR2jHbkHFfFPwgz8kQXyCJCKc5LsxXwaFngRgT6TciJMYfqk0MAQudNQRL1s72PE+BTJcnP7KGx1l/WD6q2WmPXSrdzGLsaRg7QDBNux7rG7rLjwhne9xB5N/2BDlUEAlNNSmhUUTNszboI0a18pHQLTTAkszhXfUexWSMN36mFA3o0WcWM/dgOaIEG+qV2SXgdqmvflef1kMaVnzczVH+quQjU6WUJifXRbUNkCRtAxfNYeoWpzxNIglD54HW27iKRmge/FsaPOHtgcz5h0zV0yvjBJoZloRAaChD2KwSDJdK7BNtHd93b6pRONfCy8+OXr7EFuQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A successful decryption transition now clears the shared allocation.
Avoid a second memset() on that path, while retaining explicit zeroing
for allocations that do not undergo a transition.

Keep the explicit clear after remapping for potentially highmem buffers.

Cc: Marek Szyprowski <m.szyprowski@samsung.com>
Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 kernel/dma/direct.c | 25 +++++++++++++++++--------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/kernel/dma/direct.c b/kernel/dma/direct.c
index 25e9a86835fd..9518ca3b09fd 100644
--- a/kernel/dma/direct.c
+++ b/kernel/dma/direct.c
@@ -221,7 +221,7 @@ void *dma_direct_alloc(struct device *dev, size_t size,
 		dma_addr_t *dma_handle, gfp_t gfp, unsigned long attrs)
 {
 	bool remap = false, set_uncached = false;
-	bool mark_mem_decrypt = false;
+	bool mark_mem_decrypt;
 	bool allow_highmem = true;
 	struct page *page;
 	void *cpu_addr;
@@ -229,7 +229,8 @@ void *dma_direct_alloc(struct device *dev, size_t size,
 	if (force_dma_unencrypted(dev))
 		attrs |= __DMA_ATTR_ALLOC_CC_SHARED;
 
-	if (attrs & __DMA_ATTR_ALLOC_CC_SHARED) {
+	mark_mem_decrypt = attrs & __DMA_ATTR_ALLOC_CC_SHARED;
+	if (mark_mem_decrypt) {
 		/*
 		 * Unencrypted/shared DMA requires a linear-mapped buffer
 		 * address to look up the PFN and set architecture-required PFN
@@ -237,7 +238,6 @@ void *dma_direct_alloc(struct device *dev, size_t size,
 		 * allocation.
 		 */
 		allow_highmem = false;
-		mark_mem_decrypt = true;
 	}
 
 	size = PAGE_ALIGN(size);
@@ -341,7 +341,9 @@ void *dma_direct_alloc(struct device *dev, size_t size,
 		cpu_addr = page_address(page);
 	}
 
-	memset(cpu_addr, 0, size);
+	/* Zero after remapping because the page may be in HighMem. */
+	if (!mark_mem_decrypt)
+		memset(cpu_addr, 0, size);
 
 	if (set_uncached) {
 		void *uncached_cpu_addr;
@@ -451,10 +453,13 @@ struct page *dma_direct_alloc_pages(struct device *dev, size_t size,
 	unsigned long attrs = 0;
 	struct page *page;
 	void *cpu_addr;
+	bool mark_mem_decrypt;
 
 	if (force_dma_unencrypted(dev))
 		attrs |= __DMA_ATTR_ALLOC_CC_SHARED;
 
+	mark_mem_decrypt = attrs & __DMA_ATTR_ALLOC_CC_SHARED;
+
 	if ((attrs & __DMA_ATTR_ALLOC_CC_SHARED) && dma_direct_use_pool(dev, gfp))
 		return dma_direct_alloc_from_pool(dev, size, dma_handle,
 						  &cpu_addr, gfp, attrs);
@@ -465,6 +470,7 @@ struct page *dma_direct_alloc_pages(struct device *dev, size_t size,
 			return NULL;
 
 		cpu_addr = page_address(page);
+		mark_mem_decrypt = false;
 		goto setup_page;
 	}
 
@@ -473,11 +479,14 @@ struct page *dma_direct_alloc_pages(struct device *dev, size_t size,
 		return NULL;
 
 	cpu_addr = page_address(page);
-	if ((attrs & __DMA_ATTR_ALLOC_CC_SHARED) &&
-	    dma_set_decrypted(dev, cpu_addr, size))
-		goto out_leak_pages;
 setup_page:
-	memset(cpu_addr, 0, size);
+	if (mark_mem_decrypt) {
+		if (dma_set_decrypted(dev, cpu_addr, size))
+			goto out_leak_pages;
+	} else {
+		memset(cpu_addr, 0, size);
+	}
+
 	*dma_handle = phys_to_dma_direct(dev, page_to_phys(page),
 					 attrs & __DMA_ATTR_ALLOC_CC_SHARED);
 	return page;
-- 
2.43.0


