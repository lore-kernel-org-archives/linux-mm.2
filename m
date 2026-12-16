Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7CCB6606A321
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 05:44:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZFDwS0A8
Received: by kanga.kvack.org (Postfix)
	id 8AA156B05DB; Wed, 16 Dec 2026 00:44:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 854A36B05DC; Wed, 16 Dec 2026 00:44:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 743586B05DD; Wed, 16 Dec 2026 00:44:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 514D96B05DB
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 00:44:22 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 5237E1A0E6E
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:44:21 +0000 (UTC)
X-FDA: 85548755922.05.C50EFEC
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id B75DFA000C
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:44:19 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZFDwS0A8;
	spf=pass (imf15.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797399859;
	b=p05KN2aXQ1pkgnvW3ZvNVzfuVJTay1+t87KwdRQlLOfYeb8t8s6+wGC9GoFDz2xAoBJqd4
	q7s7hEXOQtRP8+Cxo7adsI2OQ0VjLWN5fFbNwrvWIhNsuY/tFybsTHo9nkdoLJ9OMFlbp1
	J9EuHfgYXdmIWi9J06VlZmrnrvPI/Xs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797399859;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qI3+krtCpybv20cHWAd3nqyqm0lcljTcmFpecZKR8MI=;
	b=dN4BYGlWpYKxjZd2dV3rBoDux1T06y3barOvNsgT1/IZlFI2fx7edPYZpsHigcI3ImKCf8
	5Pa2N5XRXTrPxzejvO1wegg9FsnVvKD7+l/3m/Qf7PWFZRkdQlgdkXItNF5a6Nsj66OdRb
	qaE519edQXKH6r3nD03r9VAdybn69V8=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZFDwS0A8;
	spf=pass (imf15.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5FE5060F67;
	Wed, 16 Dec 2026 05:44:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D9B21F01568;
	Wed, 16 Dec 2026 05:44:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399859;
	bh=qI3+krtCpybv20cHWAd3nqyqm0lcljTcmFpecZKR8MI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZFDwS0A8ECBiG0UwrEGwdTa6FYQqmfJpVEGg302co3d6r75bhXcVQv5EpsXouX88n
	 fnV1GLCl4UNOydB6KJCcAipgd52ecDgMacrHk3ae4dU8PZ9bqgRG4GeHBUkW1ucW8i
	 SLiMxmIpp4mgkiSU9dvp/BZvSFSNwlFwgX47YdeX+WEAcA7bUYOEcxG+AdDSAsCDCd
	 C1Uf7kL8kkTGojxPD/UgZlrL+cz0Z8MTF89V+n2U/1o0sEOS7t5xhbHrxV+TMKWxAX
	 ZU7V68GBB0Vs66M6quMcSJtxwYNNhUjDuweWIiiUKWwMRnpoecVESWUHQzrmTOp8zZ
	 8fYBknLAq+G6w==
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
Subject: [PATCH v12 24/37] dma-contiguous: Allocate shared CMA memory based on DMA attributes
Date: Wed, 16 Dec 2026 11:07:54 +0530
Message-ID: <20261216053807.127524-25-aneesh.kumar@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216053807.127524-1-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: eukumgnbiwe7wja7x3jt8ktghe1w95yb
X-Rspam-User:
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: B75DFA000C
X-Rspamd-Server: rspam01
X-HE-Tag: 1797399859-373975
X-HE-Meta: U2FsdGVkX18udI/4/w3n4C7MJjKwk63n9CgXWI0Tl07hpAVPkxmZ/4oI8DkUcuNJ3edfFuj3mT60ahaF6tIKoH0q+qiDLD2m5D5oUPA6BYJTZX++hcMYq3t0h+84BqOXPl4O/rRRrA0seFjjLHQ1YssVw2/NIliq1QVN4PDvNA21gVD/OJXKOcEDk4coNkjSWRtTvvQtGfCgKxAQIIK4DywQLyaotALYP3v4yZAeGG2cV7qdLT7Zov5i670WaAiW5q9rcOjQkPTRVUb2t+4bCdfF3URe2GRLA1audgF5nC22crAqFNSs7PnkjLh0McPKSIrGEKrj2lpXcpu0LNYrnN6CsdL1zCLV/4q5p3JfK0z3NCEasPUg9yQnsoi1n5QLHUPKA4CSYcQ4DhyMlTkk0ayodAjugFV0i0VbPAT0c5FTZwlAgXDesRvNADjjzGzQQDosi3mEJwIoRn5ntlziq9BqsZyiKEZOpn8T/Wkj6FDKuEplvCZgpVOzTw8q7jRVrEhEyymYAPvOI6JIwitw2aZsf774+p3KmDsuz5DQYZ+AdMlXkehCCbygNhdj0OgUKBiVi14/TZkNUP7z9yrYNaRtcAFx9laaNR9jzYXieK22OnYeH6Cia1Sb+/ZDEvLD4vOFfuP4aMRKT78ptLSzgJh5oqxXX6eOKIrmW2x9x3dP85W/yMa4gmNy0xQNncqRQAT5KR6xRGU3zrYyA6n/rMBf9jWFkahmeL6al6RWAVsmb3XukZ+JkBwL+yl2dzOwtgyYjMp1/u+s0EBeUBUh0zaA/pFvz7FmjFoMJVi6kkrFuPoA1E3FY8QNCu2HU3lKrVGpmLNAKdyyly3NbDT2WgGH76zUx+KQgKieu6A6OIXQwzyjOupio84+4vZMYrAY873ssZxR5ju/sW8g5qJNk1LCMWwMR89RGRp0WcjwQTN/3IkWesJpuCexrd+oEveuxvgecVGAbec+j3eHYUJ
 2Uqrvv+E
 +T8Wg8QILhhLOSiRBt6zSV2dP2KKi/PokILJ1iSDuHu3Kz0+1QyYrzo1ikJQCI5UhER/DzvTDF63nvMedWZxQ7J66LOBULXQ93QZ4RbebtV5Y9kHCZOjpf8V+EuIwpn+9RXfXbzaxIx16WzrYUpMR5L0JP0Epy8LvrdE2tm6GJ2DDxfHriXcx/8k90as9GukGcT3924wSXWK2O8V/sh7vAcdHh+85AM+IXIDJVK/0MmXjMZMsmPZySRl615tnUp7J/b64l/QPKL9SaVFg/JSs0x1M3uYiVi1dW0SfPDL7ahfmDE4BBnyOv8DFm0o7lLxz4cYVe5bTfJFbNQ3a98vt/10tS2lfpEMw1KF04eM5E1I+S+iv0wEVjT5GLUPM7kOWTRfdKs37nR+AZ+Bh3W504da+JBBAalMxH6LWHXgMmWOsLuu9B3C5wUbGuqBCt64McU7jW6gmdP5IKFcTisvMykMyKQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Select shared CMA allocations in dma_alloc_contiguous() and
dma_free_contiguous() with __DMA_ATTR_ALLOC_CC_SHARED.

Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 kernel/dma/contiguous.c | 135 +++++++++++++++++++++++++++++++++-------
 1 file changed, 111 insertions(+), 24 deletions(-)

diff --git a/kernel/dma/contiguous.c b/kernel/dma/contiguous.c
index 1ef120027055..4cb3c3cde1a8 100644
--- a/kernel/dma/contiguous.c
+++ b/kernel/dma/contiguous.c
@@ -465,6 +465,101 @@ static struct page *__dma_alloc_contiguous(struct device *dev, size_t size,
 	return cma_alloc_aligned(dma_contiguous_default_area, size, gfp, align);
 }
 
+static void __dma_free_contiguous(struct device *dev, struct page *page,
+		size_t size)
+{
+	unsigned int count = PAGE_ALIGN(size) >> PAGE_SHIFT;
+
+	/* if dev has its own cma, free page from there */
+	if (dev && dev->cma_area) {
+		if (cma_release(dev->cma_area, page, count))
+			return;
+	} else {
+		/*
+		 * otherwise, page is from either per-numa cma or default cma
+		 */
+#ifdef CONFIG_DMA_NUMA_CMA
+		if (cma_release(dma_contiguous_numa_area[page_to_nid(page)],
+					page, count))
+			return;
+#endif
+		if (cma_release(dma_contiguous_default_area, page, count))
+			return;
+	}
+
+	/* not in any cma, free from buddy */
+	free_pages_exact(page_address(page), size);
+}
+
+/**
+ * __dma_alloc_shared_contiguous() - allocate zeroed shared CMA memory
+ * @dev: Device to allocate for, or NULL for the default/NUMA CMA areas.
+ * @size: Requested allocation size in bytes.
+ * @gfp: Allocation flags.
+ * @alloc_size: Optional output for the actual allocation size, set only on success.
+ *
+ * Return linear-mapped shared memory, or NULL on failure. Release through
+ * dma_free_contiguous() with __DMA_ATTR_ALLOC_CC_SHARED.
+ */
+static struct page *__dma_alloc_shared_contiguous(struct device *dev,
+		size_t size, gfp_t gfp, size_t *alloc_size)
+{
+	unsigned long attrs = __DMA_ATTR_ALLOC_CC_SHARED;
+	struct page *page;
+	void *addr;
+
+	if (cc_shared_round_size(size, &size))
+		return NULL;
+
+	page = __dma_alloc_contiguous(dev, size, gfp, attrs);
+	if (!page)
+		return page;
+
+	/*
+	 * Shared allocations require a linear-map address, but CMA can return
+	 * highmem pages
+	 */
+	if (PageHighMem(page)) {
+		__dma_free_contiguous(dev, page, size);
+		return NULL;
+	}
+
+	addr = page_address(page);
+	if (cc_make_shared(addr, size)) {
+		/* Conversion failure may leave partially shared pages. */
+		pr_warn_ratelimited("leaking shared DMA CMA allocation\n");
+		return NULL;
+	}
+
+	if (alloc_size)
+		*alloc_size = size;
+
+	return page;
+}
+
+/**
+ * __dma_free_shared_contiguous() - restore and release shared CMA memory
+ * @dev: Device used for allocation, or NULL.
+ * @page: First page returned by __dma_alloc_shared_contiguous().
+ * @size: Requested allocation size in bytes.
+ *
+ * Retain the allocation if restoring private state fails.
+ */
+static void __dma_free_shared_contiguous(struct device *dev, struct page *page,
+		size_t size)
+{
+	might_sleep();
+	if (WARN_ON_ONCE(cc_shared_round_size(size, &size)))
+		return;
+
+	if (cc_make_private(page_address(page), size)) {
+		pr_warn_ratelimited("leaking shared DMA CMA allocation\n");
+		return;
+	}
+
+	__dma_free_contiguous(dev, page, size);
+}
+
 /**
  * dma_alloc_contiguous() - allocate contiguous pages
  * @dev:   Pointer to device for which the allocation is performed.
@@ -481,12 +576,19 @@ static struct page *__dma_alloc_contiguous(struct device *dev, size_t size,
  * global area as the addresses within one page are always contiguous, so
  * there is no need to waste CMA pages for that kind; it also helps reduce
  * fragmentations.
+ *
+ * With __DMA_ATTR_ALLOC_CC_SHARED, round the size to the sharing granule and
+ * return zeroed, linear-mapped shared CMA memory. Release it with
+ * dma_free_contiguous() using the same attributes and requested size.
  */
 struct page *dma_alloc_contiguous(struct device *dev, size_t size,
 		gfp_t gfp, unsigned long attrs, size_t *alloc_size)
 {
 	struct page *page;
 
+	if (attrs & __DMA_ATTR_ALLOC_CC_SHARED)
+		return __dma_alloc_shared_contiguous(dev, size, gfp, alloc_size);
+
 	page = __dma_alloc_contiguous(dev, size, gfp, attrs);
 	if (page && alloc_size)
 		*alloc_size = size;
@@ -501,35 +603,20 @@ struct page *dma_alloc_contiguous(struct device *dev, size_t size,
  * @size:  Size of allocated pages.
  * @attrs: DMA allocation attributes used for allocation.
  *
- * This function releases memory allocated by dma_alloc_contiguous(). As the
- * cma_release returns false when provided pages do not belong to contiguous
- * area and true otherwise, this function then does a fallback
- * free_pages_exact() upon a false-return.
+ * Release CMA allocations to their CMA area and other pages to the buddy
+ * allocator.
+ *
+ * With __DMA_ATTR_ALLOC_CC_SHARED, @page must come from a matching shared
+ * allocation. Round @size to the sharing granule and make the memory
+ * private before releasing it to CMA. Retain it if the transition fails.
  */
 void dma_free_contiguous(struct device *dev, struct page *page, size_t size,
 		unsigned long attrs)
 {
-	unsigned int count = PAGE_ALIGN(size) >> PAGE_SHIFT;
-
-	/* if dev has its own cma, free page from there */
-	if (dev && dev->cma_area) {
-		if (cma_release(dev->cma_area, page, count))
-			return;
-	} else {
-		/*
-		 * otherwise, page is from either per-numa cma or default cma
-		 */
-#ifdef CONFIG_DMA_NUMA_CMA
-		if (cma_release(dma_contiguous_numa_area[page_to_nid(page)],
-					page, count))
-			return;
-#endif
-		if (cma_release(dma_contiguous_default_area, page, count))
-			return;
-	}
+	if (attrs & __DMA_ATTR_ALLOC_CC_SHARED)
+		return __dma_free_shared_contiguous(dev, page, size);
 
-	/* not in any cma, free from buddy */
-	free_pages_exact(page_address(page), size);
+	__dma_free_contiguous(dev, page, size);
 }
 
 /*
-- 
2.43.0


