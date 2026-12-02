Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A2072606A327
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 09:58:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aeMAnG9r
Received: by kanga.kvack.org (Postfix)
	id B28056B05BB; Wed,  2 Dec 2026 04:58:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AD87D6B05F2; Wed,  2 Dec 2026 04:58:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A15C26B065C; Wed,  2 Dec 2026 04:58:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 7A0C46B05BB
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:58:46 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id BB4044024A
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:58:45 +0000 (UTC)
X-FDA: 85498593810.29.BBDEE9A
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id 23D20180008
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:58:43 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aeMAnG9r;
	spf=pass (imf24.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796205524;
	b=1/z8J/HwjrkR5BpYQlQEiiHPxDJrPRsrBeuuLI8FqfFbEmu9zTrY6fEdzB0JpPDoQaAQT6
	8Udu/BRx7YTBl0o3gq+jI8gMrdNLHPWiRHGQIT30duujaLSL/5DSXxnRAlEkIQpAfXose9
	N2+mcO/dlpSqPWO4nfnOosQBJgGM8Po=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796205524;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ItaI5oSMWrYlMBGqrJVoGb1zcWr/b3v51yI+smijQGQ=;
	b=T4NOYuXLlm+UbZdvmncnXg1Izw+EZO5jcNFj8oU99DXv2UgINZGKr6UcURpJfD/7Y6NQHB
	RGiHNoCQ4m6YDPokO9jroQ4Nl11G4qSC0XbQSYaJyS4IyhNtcZGyid7YqglLWe3ndGMe4t
	1F3QmpmvKRwIKxShkJpYdd/XvwSQZrk=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aeMAnG9r;
	spf=pass (imf24.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B568C626C9;
	Wed,  2 Dec 2026 09:58:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB2241F00896;
	Wed,  2 Dec 2026 09:58:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796205522;
	bh=ItaI5oSMWrYlMBGqrJVoGb1zcWr/b3v51yI+smijQGQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aeMAnG9r6wwgisDmPqQKOLCvfkkA/8ul0WrhFXMGAcoFpt4OvqX74bhGOWvrIiUDu
	 apUovINKht3MuRgA7ftjlq2Ej1rRhv1ESzAzGvdJ+g7vwBCTjqzj4QYbqqfDHNWtJr
	 LcAcflxcLGcIID0IWCWhtcM3yrLfXAleji+DruR0kFC0hTs5nFIUc/7jURN/8iw6Pq
	 yMc+RzxZYZA5Z+8ab08jHnmN1vk6bFJemAC6MdTET8sPVe1/U5toP2+vjrAB9uQnmv
	 n0X9gRJi1OdMlhaG6vH82Ui9V2he6UNpnYGcOdBeQcaZnJwPvf1BlFWJv6SePP6Hin
	 aKZKJP7jpFelg==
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
Subject: [PATCH v11 16/23] dma-pool: Align shared atomic pools to the CoCo sharing granule
Date: Wed,  2 Dec 2026 15:24:39 +0530
Message-ID: <20261202095446.2029567-17-aneesh.kumar@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 23D20180008
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: tmpst5c9en3xshgrffc5yprbcghrhaxn
X-HE-Tag: 1796205523-892788
X-HE-Meta: U2FsdGVkX1+QrMTirjbXHDuRirHGREBZXsnXCx9vvjEVOSFTo7h8jKTxvmkeMaDHX4N7lLATKqxGbQSd5UeJwH0d5+TcOmacIkKu4rfNUX6HQ3ZEyh5Qy913OBl3snViGyKW50L3S37/SiE8LhxCEllEX1scEa7pN9zTiPt6SiYaG7NTqnF3/VVfn/UsdrZ3MUAicGWxfOXIvsNdB/rLntSt3pThOOq++QClNJWw2FMcRXQwz8tnth8AYgQeyuqyMz0c2dsmfWKgPnKhb+261h0Rkz6k8i24sx1wlsHXBWDL7Sd8L6nOve2w6CoN8H4SQ39RFAa8Z/HcoIXX9cUvIVOOYxpUf0OjTPxNl+FDu7NaezCQoFrvXMmPRSduP73gaSQHcfryAQmR2UEpkbXKvu/uKO1GwR8XiOT50oXRW9S01sFMid9MSc+ulMxDhujq6Rkvd03o8cEJE8ZRXJJh45RFT0reEjfaaliSh7pHn7HXFX3V8d8hbCU1EG8I2jOXCskaJifAUwEWmGjGadthUPEhLjPU2Hb/gV9QtE6cEATUuhaxa0vCTlmMTstMzjp7bZ+hbOVMLtFW9Px/EdCHfLHuFPaFfLQgvyv45HgdwN6dA6SDPiI4i5UABy/KvWBhi2fmororba+xEYZihA8K15bwwOB6UV/5W1C+Ph0mgJR7myvvbd0IL8wQo4LfzmgCm8JCsf/xC1iQInUnGYpHdpTa8BFjlGIFIGnA/wjhd4E06v0Q+owOLI72F3kNnoVlQUh7O68Pr8DSSDapUBdsUy8KtRNr9jZ+oiQYdGA+jMyuBCZt74ap/AvL5KEnCJrx9nWzsheotdIOtzSLFVZQTZOb96vtNPzQN/Bz+rVl5TxdQf93itdLf1oqUDzGKOiAjMaPe4xFvsV4OHfT0ypwyYnD9Kju5aHdwCh2PEPuuuuiGQkaWL5aFBPL7uzByDrvNwFpviagcQDWqVFV6zX
 PJBru6RJ
 C73naxlZgyBtIDrXCFyXnC6WlstS5uov0COGoqHIr0Y9w0a5H5KvRzrT28N5NS3i+sLIGGV7n31FVu9/J1QdSUxCupQj41i0khSDp5mpRFUuG/pBQJIuokrMXiG/i1eebfacb2ndsdZIEkKqCGZJDoeLoOj1r84ow8mfXcHWRDu1fNeB5WROQiu6SAu0bVRWBGJDlue8N2fdkotvROfLARs9gtDhzt7iLjh5NDVxZMipAXV02dlwnxdQtyPc4AITfrfLGq51u47Cuiu3Hg6nJ7IL8+yLFwDTjH7yrGGugNNelyPlXN7kfZcnVJWwXttv8jeoZ1xFsPRzYuPLlqEsnHErEU3CFhfkjSclwuSTvUn8Gr/LQ99CfQ3pjh1+ud4bbfm1vpQ16dmQNRQujtArARKd5xrDNOxUcicwZNpj8hxHbjPm9CUb3bFGvAKG+hbOMSit0uQSi5BJopbZUDsOFf10AhheK9f8hkMcUV1sT6GE+jXZdJMPCEYIs4ga5ZSCCUtnQ82AeaphnNK3GedTygIqo/rPJcDu6DIoF
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Atomic DMA allocations cannot perform a potentially sleeping
private/shared state transition at allocation time. The atomic DMA pools
avoid this by transitioning their backing allocations in a sleepable
context and suballocating memory that is already shared.

Architectures may require these transitions to use a shared granule size
larger than PAGE_SIZE. The existing fallback loop can reduce the backing
allocation below the order required by that size, producing a range that
cannot be safely transitioned.

For pools marked cc_shared, round the requested pool size up to a multiple
of the shared granule size and prevent allocation fallback below the order
required by that size. Pass __DMA_ATTR_ALLOC_CC_SHARED to
dma_alloc_from_contiguous() so it enforces the mandatory alignment. If CMA
cannot satisfy it, fall back to the buddy allocator. Non-shared pools pass
zero attributes and retain the existing CMA alignment policy.

Use the cc_make_shared() and cc_make_private() helpers to transition the
backing allocation and validate its address and size.

Individual atomic allocations may remain smaller than the shared granule
size because the backing allocation remains owned by the pool and in the
shared state.

Cc: Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Robin Murphy <robin.murphy@arm.com>
Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 kernel/dma/pool.c | 29 +++++++++++++++++++++++------
 1 file changed, 23 insertions(+), 6 deletions(-)

diff --git a/kernel/dma/pool.c b/kernel/dma/pool.c
index 088149b99103..cd467ee64823 100644
--- a/kernel/dma/pool.c
+++ b/kernel/dma/pool.c
@@ -4,12 +4,12 @@
  * Copyright (C) 2020 Google LLC
  */
 #include <linux/cma.h>
+#include <linux/cc_shared.h>
 #include <linux/debugfs.h>
 #include <linux/dma-map-ops.h>
 #include <linux/dma-direct.h>
 #include <linux/init.h>
 #include <linux/genalloc.h>
-#include <linux/set_memory.h>
 #include <linux/slab.h>
 #include <linux/workqueue.h>
 #include <linux/cc_platform.h>
@@ -85,6 +85,9 @@ static bool cma_in_zone(gfp_t gfp)
 static int atomic_pool_expand(struct dma_gen_pool *dma_pool, size_t pool_size,
 			      gfp_t gfp)
 {
+	size_t shared_size;
+	unsigned long attrs = 0;
+	unsigned int min_order = 0;
 	unsigned int order;
 	struct page *page = NULL;
 	bool leak_pages = false;
@@ -92,6 +95,21 @@ static int atomic_pool_expand(struct dma_gen_pool *dma_pool, size_t pool_size,
 	int ret = -ENOMEM;
 	pgprot_t prot __maybe_unused;
 
+	if (dma_pool->cc_shared) {
+		int err;
+
+		err = cc_shared_round_size(pool_size, &shared_size);
+		if (err)
+			return err;
+
+		pool_size = shared_size;
+		min_order = get_order(cc_shared_granule_size());
+		if (min_order > MAX_PAGE_ORDER)
+			return -E2BIG;
+
+		attrs = __DMA_ATTR_ALLOC_CC_SHARED;
+	}
+
 	/* Cannot allocate larger than MAX_PAGE_ORDER */
 	order = min(get_order(pool_size), MAX_PAGE_ORDER);
 
@@ -99,10 +117,10 @@ static int atomic_pool_expand(struct dma_gen_pool *dma_pool, size_t pool_size,
 		pool_size = 1 << (PAGE_SHIFT + order);
 		if (cma_in_zone(gfp))
 			page = dma_alloc_from_contiguous(NULL, 1 << order,
-							 order, 0, false);
+							 order, attrs, false);
 		if (!page)
 			page = alloc_pages(gfp | __GFP_NOWARN, order);
-	} while (!page && order-- > 0);
+	} while (!page && order-- > min_order);
 	if (!page)
 		goto out;
 
@@ -111,8 +129,7 @@ static int atomic_pool_expand(struct dma_gen_pool *dma_pool, size_t pool_size,
 	 * shrink so no re-encryption occurs in dma_direct_free().
 	 */
 	if (dma_pool->cc_shared) {
-		ret = set_memory_decrypted((unsigned long)page_to_virt(page),
-					   1 << order);
+		ret = cc_make_shared(page_to_virt(page), pool_size);
 		/*
 		 * On failure the encryption state of the pages is unknown,
 		 * so they must not be returned to the page allocator or CMA.
@@ -153,7 +170,7 @@ static int atomic_pool_expand(struct dma_gen_pool *dma_pool, size_t pool_size,
 encrypt_pages:
 #endif
 	if (dma_pool->cc_shared &&
-	    set_memory_encrypted((unsigned long)page_to_virt(page), 1 << order))
+	    cc_make_private(page_to_virt(page), pool_size))
 		leak_pages = true;
 
 	if (!leak_pages &&
-- 
2.43.0


