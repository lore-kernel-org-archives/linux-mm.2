Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2F3C7606A321
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 05:43:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AIYvYRJX
Received: by kanga.kvack.org (Postfix)
	id 399B06B05D8; Wed, 16 Dec 2026 00:43:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3238E6B05D9; Wed, 16 Dec 2026 00:43:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 212476B05DA; Wed, 16 Dec 2026 00:43:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id EBE6C6B05D8
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 00:43:52 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 7F365A096C
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:43:52 +0000 (UTC)
X-FDA: 85548754704.12.A6733CF
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf24.hostedemail.com (Postfix) with ESMTP id CAF11180010
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:43:50 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AIYvYRJX;
	spf=pass (imf24.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797399831;
	b=1ecDhQD/8DUSyZCYx5nO3cZDJR6PQcHM6Qg8u22w//Goea/wXcfgbBaj6yOoat7moredNX
	c9LO2hgN4n49RmlFBFbpgAqEq0lo2jyWsBSJLoLlpufnqJ7+bvYCufnhL51uP1VjX6hDmn
	1sB03P174hPgv7isMlhvrvv8uuIbu3U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797399831;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=C8rGCQSN6K9EEphz7TqyHFMVOr/BhNfG1WxQ0u3GdJ4=;
	b=0v5N/3rwebJwgRHxKg6stXi7cONoLWnPg/7ZcOZMCcEdl6lPKTQOBcj220VXIxYwpPqJOr
	ohBzB/jWiD9+0rBgk6nIdEKbzNX/Z1rCiJkZ+MY7rgGHgi/2tw4V2T1y1KyLMbu3x/w8Ht
	1Vo/2pGFkF8gzvFhT8lg9X3sCKbdreo=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AIYvYRJX;
	spf=pass (imf24.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 26D954123A;
	Wed, 16 Dec 2026 05:43:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84CEB1F00936;
	Wed, 16 Dec 2026 05:43:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399830;
	bh=C8rGCQSN6K9EEphz7TqyHFMVOr/BhNfG1WxQ0u3GdJ4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AIYvYRJX+K8tpL+1WHr7k6+/eTOoHvNPP7iLaEREzLitTi6vjhlsrMtluJQ9mBLIa
	 1dEP+X42ckdFfwQTokcHrD4+rAEQxfqGMEnMJ7M0l8pV/vmr/6GIZuA6UY4E0PO5nm
	 Y0hYbd4FeL0tZ2iwhHQpNbv7i9dLMlcOMR5ZqUqIw0EOp1Z4QerSBnWt1Xe57hfOVl
	 VYL/Mn5VCs9s1KjHF/mayYu7haYEUVVEi/6Tp67orLePer/3u5Y13j1Lgu9LylrwXe
	 f+3rgNRO/WRKEp8mz1GdMiJ20D0uNvhUfpyF5YxJXiG9f6JS1pUPcdSXtOzH4iAvRU
	 sz3B01TwJXkcg==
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
Subject: [PATCH v12 22/37] dma-contiguous: Enforce shared-granule alignment and page counts
Date: Wed, 16 Dec 2026 11:07:52 +0530
Message-ID: <20261216053807.127524-23-aneesh.kumar@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216053807.127524-1-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: CAF11180010
X-Rspamd-Server: rspam03
X-Stat-Signature: k4nxdqobixkjkt84qu7kxz8pu4t89wec
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797399830-775582
X-HE-Meta: U2FsdGVkX19s4Sv9d9azfD1sXNjd8CSoVHR3s1uKncLF7NlKzfluBHqUVMzbugJSvBiNTJZp1HsKjD8Fb74oh33Q0/3smivWUZlmNM/UcvzBiXFCsbBpMnq3+CbJtaaxGwscaZ+Pkjw+ggdrOYNBZB/K55qwAl1gb1GRnEXMuMffaL+/SFDPA1vHwrb8BV7A3nPWGrcNR898arAfOwAwSk0E+IZewCqOcku3G5O6xMQwLfeiONmuiXYYFfAvcpWdNY1Ut4ujVu6t/Pp/FZh8NCgwngJbg0dCgSwzsOMGZiA3mucsZXazoudigaSSOhfQKzUkH6tM/vHHFhJXCunbOsd/ytHE2sGtUVSYKM15so4i6pXOlZiaDn3EnKjGYVflgikUlJ7xLcBK4gUi3x6H5EKClddNF7Kb05aY6nYQlWwLHKZdpB6diRWzQ23cekXi4dE3+2a3iXAhhT3X1s7Gdb1Uci1B5myAXHJXcv8qvX7eR4geDbYR5Yg8J99oEmR+7hqeKwasydUA+R2tTxS4elFs+65q+qQ/notDMabGd0cvYFFNpnMJiPlHTVKqAlZH6hXBMkMvUIlw9xqTFmEfx8T5rtD5GQWY+kVR0Txb24dNO0vOJw3eKeLnEzHYRLDEXzl4cR6R/6+5SEINHuI/g+eLEYLxeUpxEPjTxP2D3zWo4nzsnko44kyrvZeK77GkNuUvKtny+ljAVPEVcG8Ecb0/5W2swHJ897HrP3rxoc1CTL6q9iiJ/iFeTo9yqzAiVEiZBx1oKkQT9BEaTQDTMpatSD0UndZRDmIqR9ZBiMcsgqG7UdigN1ezt6Vmz3fs/0ihjkpG9rdJ360+oFxs5d85yX29OYPjkT8rwStH0J04OexVfSsEy8Ll6HZMw71SP9vMZ9XGFnGSxiXHF1yl9Wn3UJHu4Mt3Fwi4Jzkf4OJb2w7lbqafV3S8WjBwB3Ryb+EyY0RKtQtjsGWHl1N
 CfZmmOpw
 PcfW5SqHMhPmRrnDX4sfp9Z4DuAzcEXHTuQwQcMDD5fmLlGhJCTClkjVnCQaBIj68I92hosMkp+5z9hTED0rr9OpYeDNOhR+bTQawEk9eVTTXibtoIi3JUMekOx9rUNlgriKQYpbynrL6woLTB3/ie/Bd6V35Hq9SA4dHEFdul2biMEARIyx6yPonG7g4uxKQXWM2N2WYHbz1t2rrhyZKHk6r3IIDOHZZ8Y4HXerpkzUYZ+wVP4bP8gYLPkZgScG1/OZMGFARWWQOPr/yieZs7zNhQSy5ka3ZKoO/vTtkCgxs26KZuuUr9Bvgbj3LJ0LpQ1fCWP41/fkqZdvFCrs2JiEo2J+tJ4jTbP3W1+xO4VwZ3g/GTubyxYsGCg7iXroM19MIRU+2+ujpC2dRukdJhU8t027QAD/soI69dpFTzdX4Tkr2dsxVX2ux1FhkzxEe8lSJRFp0h8eWeiNfEacef6inMA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Require shared allocations to meet the sharing granule's minimum
alignment. Reject requests if that minimum exceeds CONFIG_CMA_ALIGNMENT.
Keep alignment clamping for ordinary allocations unchanged.

Require shared page counts to cover whole granules and use the same
count for allocation and release.

Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 kernel/dma/contiguous.c | 48 ++++++++++++++++++++++++++++++++++-------
 1 file changed, 40 insertions(+), 8 deletions(-)

diff --git a/kernel/dma/contiguous.c b/kernel/dma/contiguous.c
index 70fb55392e65..f879878c7a8b 100644
--- a/kernel/dma/contiguous.c
+++ b/kernel/dma/contiguous.c
@@ -39,6 +39,7 @@
 
 #include <asm/page.h>
 
+#include <linux/cc_shared.h>
 #include <linux/memblock.h>
 #include <linux/err.h>
 #include <linux/sizes.h>
@@ -365,12 +366,33 @@ int __init dma_contiguous_reserve_area(phys_addr_t size, phys_addr_t base,
  * device specific contiguous memory area if available or the default
  * global one. Requires architecture specific dev_get_cma_area() helper
  * function.
+ *
+ * The requested alignment is capped at CONFIG_CMA_ALIGNMENT.
+ * Shared allocations require at least the architecture shared-granule
+ * alignment. Fail the allocation if that exceeds the CMA alignment limit.
+ *
+ * With __DMA_ATTR_ALLOC_CC_SHARED, @count must also be a multiple of the
+ * sharing granule in pages. Callers must round @count before allocation
+ * and pass the same rounded count to dma_release_from_contiguous().
  */
 struct page *dma_alloc_from_contiguous(struct device *dev, size_t count,
 		unsigned int align, unsigned long attrs, bool no_warn)
 {
-	if (align > CONFIG_CMA_ALIGNMENT)
-		align = CONFIG_CMA_ALIGNMENT;
+	unsigned int required_align = 0;
+
+	if (attrs & __DMA_ATTR_ALLOC_CC_SHARED) {
+		size_t granule = cc_shared_granule_size();
+
+		if (!IS_ALIGNED(count, granule >> PAGE_SHIFT))
+			return NULL;
+
+		required_align = get_order(granule);
+	}
+
+	if (required_align > CONFIG_CMA_ALIGNMENT)
+		return NULL;
+
+	align = min(max(align, required_align), CONFIG_CMA_ALIGNMENT);
 
 	return cma_alloc(dev_get_cma_area(dev), count, align, no_warn);
 }
@@ -391,16 +413,17 @@ bool dma_release_from_contiguous(struct device *dev, struct page *pages,
 	return cma_release(dev_get_cma_area(dev), pages, count);
 }
 
-static struct page *cma_alloc_aligned(struct cma *cma, size_t size, gfp_t gfp)
+static struct page *cma_alloc_aligned(struct cma *cma, size_t size, gfp_t gfp,
+				      unsigned int align)
 {
-	unsigned int align = min(get_order(size), CONFIG_CMA_ALIGNMENT);
-
 	return cma_alloc(cma, size >> PAGE_SHIFT, align, gfp & __GFP_NOWARN);
 }
 
 static struct page *__dma_alloc_contiguous(struct device *dev, size_t size,
 		gfp_t gfp, unsigned long attrs)
 {
+	unsigned int required_align = 0;
+	unsigned int align = get_order(size);
 #ifdef CONFIG_DMA_NUMA_CMA
 	int nid = dev_to_node(dev);
 #endif
@@ -408,8 +431,17 @@ static struct page *__dma_alloc_contiguous(struct device *dev, size_t size,
 	/* CMA can be used only in the context which permits sleeping */
 	if (!gfpflags_allow_blocking(gfp))
 		return NULL;
+
+	if (attrs & __DMA_ATTR_ALLOC_CC_SHARED)
+		required_align = get_order(cc_shared_granule_size());
+
+	if (required_align > CONFIG_CMA_ALIGNMENT)
+		return NULL;
+
+	align = min(max(align, required_align), CONFIG_CMA_ALIGNMENT);
 	if (dev->cma_area)
-		return cma_alloc_aligned(dev->cma_area, size, gfp);
+		return cma_alloc_aligned(dev->cma_area, size, gfp, align);
+
 	if (size <= PAGE_SIZE)
 		return NULL;
 
@@ -418,7 +450,7 @@ static struct page *__dma_alloc_contiguous(struct device *dev, size_t size,
 		struct cma *cma = dma_contiguous_numa_area[nid];
 		struct page *page;
 		if (cma) {
-			page = cma_alloc_aligned(cma, size, gfp);
+			page = cma_alloc_aligned(cma, size, gfp, align);
 			if (page)
 				return page;
 		}
@@ -427,7 +459,7 @@ static struct page *__dma_alloc_contiguous(struct device *dev, size_t size,
 	if (!dma_contiguous_default_area)
 		return NULL;
 
-	return cma_alloc_aligned(dma_contiguous_default_area, size, gfp);
+	return cma_alloc_aligned(dma_contiguous_default_area, size, gfp, align);
 }
 
 /**
-- 
2.43.0


