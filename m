Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2D67A606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 09:59:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GQySQofe
Received: by kanga.kvack.org (Postfix)
	id 0A1D76B0684; Wed,  2 Dec 2026 04:59:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0790C6B0685; Wed,  2 Dec 2026 04:59:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EF9186B0686; Wed,  2 Dec 2026 04:59:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id D32BC6B0684
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:59:13 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 7E0FC12024A
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:59:13 +0000 (UTC)
X-FDA: 85498594986.29.199F066
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf05.hostedemail.com (Postfix) with ESMTP id E841510000B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:59:11 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GQySQofe;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796205552;
	b=xNiKX/lIm4UD+GLCcqcNwEhhls67XjCKU9WugbZVC1Hw+lhj/z1rIdZPJBj3vQFMrA1QAt
	da/bAdHXP3TK8Y2hA7+6zWlfqGfyTH5w6n48dRnEXo6iHO8dCSjfoC90zKQr4C6j7wmnmT
	VX97clya7Z7cXrFXdnn+8BwEkzgwRBo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796205552;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dnpQ8zSMU3H0VfVYgfPb6tYONdYU3BxYdzvURjuOHG4=;
	b=ertPkqCS0oWVdJH/LQ+ovoLLBTZKyjZpQNaLsad6iONql+NbxnX9vaavMOLUvjpa78ZtVk
	4d8MnivGwCOgtIUX6JgZLJleU/T9B3wWkrE/DL0ksvH+O0LpLymg14GBxp1iHGpBKjkWlh
	eJzNDf2iK3OhhQKKIA7j8NVB2ts8sMA=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GQySQofe;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6C37D60230;
	Wed,  2 Dec 2026 09:59:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5E791F00932;
	Wed,  2 Dec 2026 09:58:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796205551;
	bh=dnpQ8zSMU3H0VfVYgfPb6tYONdYU3BxYdzvURjuOHG4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GQySQofeb3L+K/KFU9i3cQDwVm3RQS5/xnoQaVsn3rTh085MlBZGokUxBs9nIqDtK
	 Q/LxVtIJ92dkevXxu7szqIosDvx1IR53BodL/hhEDr5oj7ujhiotB6O+4KFhCBKAV5
	 9H5IG25VwoZN/T8SBE0EHY3ZykkHp5zLvHSR0bpzpdaGfDd191o61iLkQOieonYgs5
	 5aFq9AW6b2przJ2jvJA/BOHWXDawoqNyFM5iBWjIkcaZ0/pJjbGJL/yknHKWTcODHx
	 V+JymO/Z/Ztl84ruQAxV5RUIPJZzM2IxTv9PwqWB21KVhAgbYqtO1IgepudgBag+oE
	 fn2A1wEoT2EgQ==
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
Subject: [PATCH v11 18/23] swiotlb: Align shared IO TLB pools to the shared granule size
Date: Wed,  2 Dec 2026 15:24:41 +0530
Message-ID: <20261202095446.2029567-19-aneesh.kumar@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: xb3j91owhjpyi7nzh1du77f84z8onudb
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: E841510000B
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796205551-871156
X-HE-Meta: U2FsdGVkX1934gdRjqYtOD/Q/40N/PKVo+u0UTrYAkdXH4hgIRAh3h/LoAAyagCmhv9yqrkn5liWlapJttx3RqAiZoB1P+ablWDwnZX9nNu11NYiudacbS56sp6JKk6rQNOlIVVhrGUb3s8oc11u6cUFSJvgrcnPw7kuIGmxWuf9SgLEsh0h7uportN+kayrI7TvI19jyzzn7otxm30vnkjxVmrJn4MVoLf5UA2kpb2zJonkXdPDa5lEEnfyfMWhPOFaCA45m6Zrp9aey4k/0E3UD5caH4XIQ5k25sFF2fYzfJWznIrWnSeyfqPDaIKZkJP2e/wyH7miCOhleXhbb0JgY5/knTXz+PUEGd1Yysjug/r/fjyIWyBBxA72LhHLENGx4P53ZJq0ik9oxUelKzC3uVmNQ90VREwhRny+2t3cGmWwGxt2fvO36tlcQm1Kgq5667donh16RnhiB7NNp1cUxOjg54/iRRFIpMJEf8fIXjj+sSDT/1SKHFO7SiNKQL6zuP9BH4P+BJ3yCLTAeyPpWQausOca0FlK8uepRyEfWkbNoQ7wD4HV324gZ1iggoPOYCYZUP/yKWQYRcmaOTJ56axSxfrc7ANHsIo3KyYaKvMiD+Lr/LTrbFnPJfvqxGNeB6roxWX6xe+DOs66yMC5KepKCafloVTBGGdiezbl66yRG7BjqIRJAQztxiGgGUWu5aZCWIcPmKuqdJ+ratEhinTAgbD6yDXp43MVkJAGmRaKfiKLbIDLhTt3S51pxkM3MDcnMr465X6Wc4pg0ifTRQP50rdOIJGyn2LqA4HR63PpGr6rzwEVpMP661EETMCKiX/+3af32qFiZWbnzvcWXld35gdeReNumVCXBiiG6sjsTKQAgCWsIbtiT77UXuDfnPVcQa3AG+4YQqrHKWECidSyVWUPX1pnaoE27tvmRuXOBsq5GZTni0FAuIdJ2bFqeEDD8pSKUGjTRoi
 Id4c+THC
 sFRS5hotxyy3qeijVu/U9mZujFWsYeZF7jKOS06VCmtg5S8x4+2oyNEtmUltXm9H6TMX2wo0mV1Lu41H7oB0ZQQXo51iKCmSSCb3/8jZJGs6ZMhtnP9gaaLzMv0Q8jmHWRblfQjEznaKiuKhNh5iAHvs7yDsH3s5WFCPcKFjwXH07aq3nFC+w4SK63LcaID1su2OfmBYVdLKEz+VscY7W+00jvkF83WVCkemMt5nRbksfkodw1/eWnpn+VMiOB6Q6N75O6dJdNm8wN8hyf0DVnFecCMmT0EQZ7H1T8hCZYuvPBYDka+X98Pm6pm2tLKTfCQm9zAOqlKFTmTy1ja6ooAp6nik4jKSy+Z1IqW4PaKICIPEZITqhYGciWqsblaNAXhgyxNytBImNZSDxsaJpAnqzR05fi5VlgwO5OUpWT1nQtPi06a8Z+cIiKYCcw7ig+gvIdbAXSdiQxgb3rexyFe/DtaCC+2BkKK2ECTufHbV3EWLLZQTf+Cz/zTcyoimbbAV3vOluU97S2LC/QmL0mHo3xFBWVoTaQ+DS
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Align and size the early memblock pool to the common CoCo shared
granule. Use the same rounded extent when the pool is transitioned and
when it is released. Leave the slot count unchanged: any rounded tail
belongs to the pool allocation but is not advertised as allocatable
SWIOTLB space.

Round late and dynamic shared pool allocations to the sharing granule
and prevent allocation retries from reducing them below that granule.
Apply the same rounding when releasing their backing pages.

Cc: Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Robin Murphy <robin.murphy@arm.com>
Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 kernel/dma/swiotlb.c | 35 ++++++++++++++++++++++++++---------
 1 file changed, 26 insertions(+), 9 deletions(-)

diff --git a/kernel/dma/swiotlb.c b/kernel/dma/swiotlb.c
index 786954bc5e6a..2421efb4436a 100644
--- a/kernel/dma/swiotlb.c
+++ b/kernel/dma/swiotlb.c
@@ -22,6 +22,7 @@
 
 #include <linux/cache.h>
 #include <linux/cc_platform.h>
+#include <linux/cc_shared.h>
 #include <linux/ctype.h>
 #include <linux/debugfs.h>
 #include <linux/dma-direct.h>
@@ -368,7 +369,8 @@ void __init swiotlb_update_mem_attributes(void)
 
 	if (!mem->nslabs || mem->late_alloc)
 		return;
-	bytes = PAGE_ALIGN(mem->nslabs << IO_TLB_SHIFT);
+
+	bytes = ALIGN(mem->nslabs << IO_TLB_SHIFT, cc_shared_granule_size());
 
 	if (io_tlb_default_mem.cc_shared) {
 		int ret;
@@ -435,8 +437,8 @@ static void __init *swiotlb_memblock_alloc(unsigned long nslabs,
 		unsigned int flags,
 		int (*remap)(void *tlb, unsigned long nslabs))
 {
-	size_t bytes = PAGE_ALIGN(nslabs << IO_TLB_SHIFT);
 	void *tlb;
+	size_t bytes = ALIGN(nslabs << IO_TLB_SHIFT, cc_shared_granule_size());
 
 	/*
 	 * By default allocate the bounce buffer memory from low memory, but
@@ -444,9 +446,9 @@ static void __init *swiotlb_memblock_alloc(unsigned long nslabs,
 	 * memory encryption.
 	 */
 	if (flags & SWIOTLB_ANY)
-		tlb = memblock_alloc(bytes, PAGE_SIZE);
+		tlb = memblock_alloc(bytes, cc_shared_granule_size());
 	else
-		tlb = memblock_alloc_low(bytes, PAGE_SIZE);
+		tlb = memblock_alloc_low(bytes, cc_shared_granule_size());
 
 	if (!tlb) {
 		pr_warn("%s: Failed to allocate %zu bytes tlb structure\n",
@@ -455,7 +457,7 @@ static void __init *swiotlb_memblock_alloc(unsigned long nslabs,
 	}
 
 	if (remap && remap(tlb, nslabs) < 0) {
-		memblock_free(tlb, PAGE_ALIGN(bytes));
+		memblock_free(tlb, bytes);
 		pr_warn("%s: Failed to remap %zu bytes\n", __func__, bytes);
 		return NULL;
 	}
@@ -577,7 +579,7 @@ int swiotlb_init_late(size_t size, gfp_t gfp_mask,
 		swiotlb_adjust_nareas(num_possible_cpus());
 
 retry:
-	order = get_order(nslabs << IO_TLB_SHIFT);
+	order = get_order(ALIGN(nslabs << IO_TLB_SHIFT, cc_shared_granule_size()));
 	nslabs = SLABS_PER_PAGE << order;
 
 	while ((SLABS_PER_PAGE << order) > IO_TLB_MIN_SLABS) {
@@ -586,6 +588,9 @@ int swiotlb_init_late(size_t size, gfp_t gfp_mask,
 		if (vstart)
 			break;
 		order--;
+		if (order < get_order(cc_shared_granule_size()))
+			break;
+
 		nslabs = SLABS_PER_PAGE << order;
 		retried = true;
 	}
@@ -599,8 +604,13 @@ int swiotlb_init_late(size_t size, gfp_t gfp_mask,
 		free_pages((unsigned long)vstart, order);
 
 		nslabs = ALIGN(nslabs >> 1, IO_TLB_SEGSIZE);
-		if (nslabs < IO_TLB_MIN_SLABS)
+		if (nslabs <= IO_TLB_MIN_SLABS)
 			return rc;
+
+		/* Avoid infinite loop */
+		if (WARN_ON(nslabs < (cc_shared_granule_size() >> IO_TLB_SHIFT)))
+			return rc;
+
 		retried = true;
 		goto retry;
 	}
@@ -677,7 +687,7 @@ void __init swiotlb_exit(void)
 	io_tlb_default_mem.nslabs = 0;
 #endif
 	tbl_vaddr = (unsigned long)phys_to_virt(mem->start);
-	tbl_size = PAGE_ALIGN(mem->end - mem->start);
+	tbl_size = ALIGN(mem->end - mem->start, cc_shared_granule_size());
 	slots_size = PAGE_ALIGN(array_size(sizeof(*mem->slots), mem->nslabs));
 
 	if (io_tlb_default_mem.cc_shared) {
@@ -721,12 +731,16 @@ void __init swiotlb_exit(void)
 static struct page *alloc_dma_pages(gfp_t gfp, size_t bytes,
 		u64 phys_limit, unsigned long attrs)
 {
-	unsigned int order = get_order(bytes);
 	bool cc_shared = attrs & __DMA_ATTR_ALLOC_CC_SHARED;
+	unsigned int order;
 	struct page *page;
 	phys_addr_t paddr;
 	void *vaddr;
 
+	if (cc_shared)
+		bytes = ALIGN(bytes, cc_shared_granule_size());
+
+	order = get_order(bytes);
 	page = alloc_pages(gfp, order);
 	if (!page)
 		return NULL;
@@ -817,6 +831,9 @@ static void swiotlb_free_tlb(void *vaddr, size_t bytes, bool cc_shared)
 	    dma_free_from_pool(NULL, vaddr, bytes))
 		return;
 
+	if (cc_shared)
+		bytes = ALIGN(bytes, cc_shared_granule_size());
+
 	/* Intentional leak if pages cannot be encrypted again. */
 	if (!cc_shared ||
 	    !set_memory_encrypted((unsigned long)vaddr, PFN_UP(bytes)))
-- 
2.43.0


