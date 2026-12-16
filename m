Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A1C04606A321
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 05:44:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cKwCpVI2
Received: by kanga.kvack.org (Postfix)
	id BD7D36B05DD; Wed, 16 Dec 2026 00:44:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BAF8D6B05DE; Wed, 16 Dec 2026 00:44:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AC6086B05DF; Wed, 16 Dec 2026 00:44:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 828586B05DD
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 00:44:36 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id D6A6FA8457
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:44:35 +0000 (UTC)
X-FDA: 85548756510.30.FE382D0
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf18.hostedemail.com (Postfix) with ESMTP id 4E7F01C0011
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:44:34 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cKwCpVI2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797399874;
	b=SRmC1n/pWESmHfDm03JIq1cuCWglrc7rzokcr448cBtt8TOHpDBFuUDzxDCAjb5A7VXxNx
	eVIEDaXRPFPwnDuhMAnRKlHWO6eCA/xK34SQwRMt56ByXsdP0obh9vyGaG+uQMvbosubY/
	a4NlfZX8m2B8NHlN58GHQ70Rt0uD/HU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797399874;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gxCb4GkWxFrq2SeJQ6bNMz+frEogMEP7eW9VtPbnMlY=;
	b=lQasHhRqZy3MZinGzS45aRr7m3O+INaynZ+omc1VXYKlBI1GAh2yN9wHlUScIujjopxVax
	q49YWzvgTDPFx2J9KbDjfYinb0HAFjjGf2VFcmi35Z+8JY57aJh0LoRjOUr7U0bVDhQZKp
	VmfJ+yrfktOtwMigaXjzzMoJc41zRgo=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cKwCpVI2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CB3A4620AE;
	Wed, 16 Dec 2026 05:44:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1D701F00936;
	Wed, 16 Dec 2026 05:44:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399873;
	bh=gxCb4GkWxFrq2SeJQ6bNMz+frEogMEP7eW9VtPbnMlY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cKwCpVI2DY8FZro/4Eb1cng/YDYnPqzPkB9Xb91AIS0lcnp5NVY+HxafY2jR5AiE7
	 WqUHQlVngaOjyxSlMmDlMA11fai77fkNrh5atwO1FxslFQ28ISn8vVKWBHOERcwQfi
	 Pf6lKa52nIo1FEWAT2rLL2VLvZYaHhSUJxKVmpD+FsA6hHfpi3+Na4rY/UK/H51geS
	 2//2dVzha+EuhS0AE1IWmPV004OoP1fEu0+KYO7XzNC/T+3cqojvxPjM8pF2hZFViq
	 9NhO0a78lJblqzBQei8uFrGUcH6zJNrM2AV0s6UNTKANybXsO22JlKRHdR6uPzHbE6
	 5ZZOJmMHEJDVw==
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
Subject: [PATCH v12 25/37] dma-pool: Use CoCo shared allocation helpers for atomic pools
Date: Wed, 16 Dec 2026 11:07:55 +0530
Message-ID: <20261216053807.127524-26-aneesh.kumar@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216053807.127524-1-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: wmu1cjnk6517yif69ua81z8b7fatpq6c
X-Rspamd-Queue-Id: 4E7F01C0011
X-HE-Tag: 1797399874-867842
X-HE-Meta: U2FsdGVkX18JacmhWAmxQX2OLq0itHi0uaNk3WhrsJlxDSdZXuzKf0KSL55V4iBReCSQf8h4XfgeKALYAJBCHGw6UxNd4ex7nHHLKMbIyHPgs2gYwpU7bAEK51xScbFSq5RLYtqdxfBSkN3eum7ztBY3V1is1FW+UoPYc5FPRYZu8txkc6v0S76pVWNlOsev3/jLUXzW8fWjxZy9RgkzXQ1yae9VONpEL3IdIBxzeNRSVA/aHfOJAHgi04Bzy3rq+65loQk30dxaz7dJNa0NerjOTHYnqO9JAEdX1QsAShk4e5Dxo6D+Hdef1PPWYwSyXA1n2N8dDjtp4wK05BSntflDu5ae80qmNviIJjteK9iu21WNLZu8g16YIlgi9eRRhzzpCKVF5qZzBVHWBSWQdt2YDfI9mjQwuCWbKQLMIvbaD3Phx/xyu9yN/kGQ5daAoChYm9G+qf1r/JFomdab2+z/d2WloN5PEivh/yq64y9+l7cc4Arj9oQVrk2NrgVSSX7ec84bNyAqHV9n0UjeZkRmg4XaI+tdzOnuFVbN8JbXAZSSOZDxpIKBrOpLeD1tuX+q/juzWFs+K5CJYJaKlfhnyjzfjAISmTE7Z7EY6+tpWemNyFxvgFgITpOqk/3ABTebXq5ns6qV/AtBFcOT8jzslEdUs2fwl3wYSxC51ozhZjHfCwFbhmfBQOmQwNtFWzjYTX8IDTvcJP0NTZNz17JOP/iZ1FddgpbHjCT7wKD2DZi0VPJdX8MtIO6KqPVdwKK1KW0jLEPClPkgxDxMyUd2Pxrz+zjAedxyBYiwuNEfOvxOGW15061iahj4UlAkW2dLPCAxBPEYOTIldTAcTM5b9l62xmYGfFYy2IzaYW9H4kMsfAJjJFjmA8rvxoxUF6kuvLrJuNyRPviHgO0RHxk8Nj0DrMgP1unsztpmE7dnxNgzr84qkAg3XO86lWfYLFy5xzWFi3qAa4NL0LV
 p8T42arD
 I8I7Zx25bougV7T+mTI8LrVnI/D2f38t7zpnBqnCGVyCZldSOaCNTw6bUfOsTzkpBZxRrti1bNYsRGhmocWHTShzGaZoFXubN3kjbP8xtbkkWWYfh5/qAftV4wZTHxCgKHvro3cz8DjJCXI2nqMt4UW9zBFIU4W5OUXSlU9DQYfK9ECLiUCOjhuX9ZvYHiqZMHLezEr5/y5OEGi+sy8XIrtvaNADUbQywX8HsLSo2JaEudx4NhjothCDRjY94/5R7cttdxTF0UKkCPyqECKa8VpYY5obNwhD8hDf3jN/earfd7ck84y3Oy2BdZWsvGhVRcuOs0ThDd1eLJwPZAWEnYhDDj/G164zToQNfS5gi0oCE4+67poRTKMOh4+Xza64N4bRFP+KJmxUw7KbQp0xHbwX7UjRxaPgr3NfjiiEpYcap9Dk6dr3woaNPJoOpc/AJ2H9F7F/a0hN9TiXDHP/6EF7JA8dsvJly1sT4mQ9wUv0yoYvJlvetGV5m5ZzrVZnjAfYAAubI0dvCySCcdcBsSu+L/oxWB9LeILUC
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use dma_alloc_contiguous() with __DMA_ATTR_ALLOC_CC_SHARED for shared
CMA allocations and alloc_cc_shared() for buddy fallback. Obtain the
actual CMA allocation size from dma_alloc_contiguous() and the shared
buddy allocation size through cc_shared_alloc_size(). Use that size for
mapping, pool registration and accounting.

Atomic DMA pools never free their backing memory, so there is no need to
track whether an allocation came from CMA.

Cc: Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Robin Murphy <robin.murphy@arm.com>
Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 kernel/dma/pool.c | 85 +++++++++++++++++++++++++++++------------------
 1 file changed, 53 insertions(+), 32 deletions(-)

diff --git a/kernel/dma/pool.c b/kernel/dma/pool.c
index 088149b99103..372183bde445 100644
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
@@ -82,46 +82,68 @@ static bool cma_in_zone(gfp_t gfp)
 	return true;
 }
 
+static struct page *atomic_pool_alloc_single(struct dma_gen_pool *dma_pool,
+		unsigned int order, gfp_t gfp, bool *from_cma, size_t *alloc_size)
+{
+	size_t size = PAGE_SIZE << order;
+	unsigned long attrs = 0;
+	struct page *page;
+	void *addr;
+
+	*from_cma = false;
+
+	if (dma_pool->cc_shared)
+		attrs = __DMA_ATTR_ALLOC_CC_SHARED;
+
+	if (cma_in_zone(gfp)) {
+		page = dma_alloc_contiguous(NULL, size, gfp, attrs, &size);
+		if (page) {
+			*from_cma = true;
+			*alloc_size = size;
+			return page;
+		}
+	}
+
+	if (dma_pool->cc_shared) {
+		addr = alloc_cc_shared(gfp | __GFP_NOWARN, size);
+		if (!addr)
+			return NULL;
+
+		*alloc_size = cc_shared_alloc_size(addr);
+		return virt_to_page(addr);
+	}
+
+	page = alloc_pages(gfp | __GFP_NOWARN, order);
+	if (page)
+		*alloc_size = size;
+
+	return page;
+}
+
 static int atomic_pool_expand(struct dma_gen_pool *dma_pool, size_t pool_size,
 			      gfp_t gfp)
 {
+	unsigned long attrs = 0;
 	unsigned int order;
 	struct page *page = NULL;
-	bool leak_pages = false;
+	bool from_cma;
 	void *addr;
 	int ret = -ENOMEM;
 	pgprot_t prot __maybe_unused;
 
+	if (dma_pool->cc_shared)
+		attrs = __DMA_ATTR_ALLOC_CC_SHARED;
+
 	/* Cannot allocate larger than MAX_PAGE_ORDER */
 	order = min(get_order(pool_size), MAX_PAGE_ORDER);
 
 	do {
-		pool_size = 1 << (PAGE_SHIFT + order);
-		if (cma_in_zone(gfp))
-			page = dma_alloc_from_contiguous(NULL, 1 << order,
-							 order, 0, false);
-		if (!page)
-			page = alloc_pages(gfp | __GFP_NOWARN, order);
+		page = atomic_pool_alloc_single(dma_pool, order, gfp, &from_cma,
+						&pool_size);
 	} while (!page && order-- > 0);
 	if (!page)
 		goto out;
 
-	/*
-	 * Memory in the atomic DMA pools must be unencrypted, the pools do not
-	 * shrink so no re-encryption occurs in dma_direct_free().
-	 */
-	if (dma_pool->cc_shared) {
-		ret = set_memory_decrypted((unsigned long)page_to_virt(page),
-					   1 << order);
-		/*
-		 * On failure the encryption state of the pages is unknown,
-		 * so they must not be returned to the page allocator or CMA.
-		 * Leak them intentionally.
-		 */
-		if (ret)
-			goto out;
-	}
-
 	arch_dma_prep_coherent(page, pool_size);
 
 #ifdef CONFIG_DMA_DIRECT_REMAP
@@ -134,7 +156,7 @@ static int atomic_pool_expand(struct dma_gen_pool *dma_pool, size_t pool_size,
 			__builtin_return_address(0));
 	if (!addr) {
 		ret = -ENOMEM;
-		goto encrypt_pages;
+		goto free_pages;
 	}
 #else
 	addr = page_to_virt(page);
@@ -150,14 +172,13 @@ static int atomic_pool_expand(struct dma_gen_pool *dma_pool, size_t pool_size,
 remove_mapping:
 #ifdef CONFIG_DMA_DIRECT_REMAP
 	dma_common_free_remap(addr, pool_size);
-encrypt_pages:
+free_pages:
 #endif
-	if (dma_pool->cc_shared &&
-	    set_memory_encrypted((unsigned long)page_to_virt(page), 1 << order))
-		leak_pages = true;
-
-	if (!leak_pages &&
-	    !dma_release_from_contiguous(NULL, page, 1 << order))
+	if (from_cma)
+		dma_free_contiguous(NULL, page, pool_size, attrs);
+	else if (dma_pool->cc_shared)
+		free_cc_shared(page_to_virt(page));
+	else
 		__free_pages(page, order);
 out:
 	return ret;
-- 
2.43.0


