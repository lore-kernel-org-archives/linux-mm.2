Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B99A9606A327
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 10:00:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lfvoCO5F
Received: by kanga.kvack.org (Postfix)
	id 6E5C66B066D; Wed,  2 Dec 2026 05:00:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 695E76B066E; Wed,  2 Dec 2026 05:00:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 536B26B066F; Wed,  2 Dec 2026 05:00:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id DE7E56B066D
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 05:00:25 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 73B561A0242
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:00:25 +0000 (UTC)
X-FDA: 85498598010.23.5EC9C1C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id A643D2000F
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:00:23 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lfvoCO5F;
	spf=pass (imf31.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796205623;
	b=gb/iULw7PPj8/2H+MmZTbqo4GnIJQ/6hIO8e6+Ft9+lFGsmxIk6lRwJ0wW1D/9bdEEQrFU
	2y26I2EMsTCXkNAxwGPzZme+g5RrJ08vFeBPzuRAi9D+7gNvZa8mNvzPa7GPIJwhqEs/tS
	0zlMBZ9pEz2MphWoL8daZXmQQIqbdS0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796205623;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xO/mPMmKondO7aGSg6/2Lwkwym4bwHABYUqhvlFKOlk=;
	b=JAHpEArIh3XWhMlFYFrMSWwR4QWimheWsy1q0ZLKz9L6Wn8q+P0YMweaeKp9ntINpup8YX
	sbx5da1b/t4w2wWAjhP2Qk8NBwI6h4eQK2FJi+PWO6It5J4PqSCBCPg55IzELs+FrfdRcr
	9tc5WBfhaFTCSQJNZoOD3fto6Jp02HU=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lfvoCO5F;
	spf=pass (imf31.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E1DC7456F8;
	Wed,  2 Dec 2026 10:00:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1ABEC1F00A16;
	Wed,  2 Dec 2026 10:00:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796205622;
	bh=xO/mPMmKondO7aGSg6/2Lwkwym4bwHABYUqhvlFKOlk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lfvoCO5FneJcbA8ppr2bzaqQx3dzqbd2Jbh1JYj/GuYHfGNNHh6HNd1vh11afXtO5
	 eVSZRvC8Lef+Tlec3ARLth2tZRNcp2JJb5ty+b7RTVgHOKtJjrINtFjs/WVtXfMd29
	 UrayS2qkwj/7rOizoSPv9aBVfNsH2I1M7uPQa/KlcATXwgkQ6bm1TnnEX46bsqhEoI
	 XOjhN+o8UNR/rYhvhtnQlNSU5D6vEMfNjNgJXwdzek4DIh3j2zSpmpoaBHTR2Xyg5X
	 p6hAVswcn4eL6cod8Jvp7A491IfZDSlVHV0f82tqVpJzKJziH41R3A5MV/bNF87TKs
	 hDEcJfoAmPJgA==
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
Subject: [PATCH v11 23/23] swiotlb: Make rounded shared pool capacity allocatable
Date: Wed,  2 Dec 2026 15:24:46 +0530
Message-ID: <20261202095446.2029567-24-aneesh.kumar@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: A643D2000F
X-Rspam-User:
X-Stat-Signature: 9pdhoaw4p8khtz8rr5ciyqmdzpfbfop9
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796205623-639886
X-HE-Meta: U2FsdGVkX1/NzBTqpRdsiy3ueV9ObHTwBadeY6aanq7QXZ7a4KxLuJQWb3mVd/GVc6Y0GEGkTPQRQEo6uwCdvs/q5HjFftchGyO91qretbSz2xHrljmHffmyfq532ScAtxMhVU1aY0sHszf3LiAD1PR/TV4IdQUojTPjrUoCtJkpt3OFGj5Vuyi8jex7eptBQ5Na6Mlac1uUUeZjNs7TbyZJ94l5HbhUIqT4HCcXpAv2QQ4ZO80IkmI0uBIHLMK5J86j7GZwrqleI54jBFtWVRZ+WXhxcQ6UKIFCYrJ5/D9kPmCA+vXPRoOHvYS90SvUl2SvzypeZz71JxyFobAxJk5DPNkTTnWqimmqIH3aeSnBBvKNqjtULK1mnpYuHGKQB2y6T8mT01f7lvpwJ1dPxRK3fb1KKkCFTI26bGSS154MaQ69qEQVrsLcL348s7tXJPy/ZF1KLTHFdw2pbIPtoKYC1GnHSlzIn0V3fZLbPtoVY1sKxpy6c5emBbQJf364wyupx1eVIZ+AbqtZIiGXTO5dDyn4HIG4k6ng3LkIY49V6dcsXprqdiosM1oKxLrCUwlhqGdCX9cqzxLpuauyIgPYeXbvPCJhdud98L0I/giImV4b/Ziqdy9GL6PZ+Op5lUdPD9O1jR+j9IPhJKQ+PBrmkmuiKSK+a8E2fRYPjvjUfhriaLYMznzh5dsDswM8Tz85QuFHkvHYc3JxEaQcVWgBvtIsr4pKrFhRBqHz2fslkRLmPdq6I99a5INAJnkG4DYtDv/EyBuhuEwpl2FvtMw/MSkxnbs8TpBhMmCxW+d2HeJMvUHQyx5LMKqAebhDYLDdyy767JYnxnBDnLPG0/1/zUA7gYq9McgOUtqnbEJR5BrGZb9km6ua2dPhYLq7pDLy0Q53UcbdFlnvaXThNbM/vFodLi8L6vpRgLqzyEEOxY0CqDrxeHwlzKHyt81y/uVU2g9sscYQcCF/A71
 61lpTXt5
 V310O74e00vggxyXQTEgG8in9HZpd4vMHZQvqlOeTJ1AQtKjySF8OAnNB0U7FM9qFiZkQZZOAG+jjb1TjUSVaK00rvY2uTGGpNpL8sNbTB0f2dnievmxVpPinctWXJ54Bx3i+0YS5Arax11hgObPauZMnnbcVRYzm1p/Jy0imfmarx/6TSKs4ZfgkOdXSoAPzFvGtBwyx6dqYLyG9QpWOHmfHHndMWgVECTs2gcq/HM1dUeZ/3yS0mECq1AvtufTVI2UZAhgbpH1fCANsQjrA7Kp0Fa/Lg9kSFVaJiNcboQqvGCg9Wq7TR+Wjv5Z/zUluIIA7H+ps8F/oFmLXLqPj9/Pm2vO8fGVqvvZndqwacHGvC3MFxbjgr7nQjV2Y2vTktLBqzQ1VqQpml9OlTzIRUvJPuGZsxss7a4GdAX/4tVML6z7XJJoRpCNNJZSn1FESfb2zaTQEHuUoBXjPvT1NCPnYgw6IqvmqKDbzA4ol6Ik/Bc32lF4bOk/tvi3swb7t5CPVAfK0L7T2ZPA5cobY+AYvcNlnAnk9UgID
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CoCo shared memory may need to be allocated and transitioned in units larger
than the requested object. Before this change, users handled the resulting
capacity as follows:

  User                         Rounded capacity reused
  dma-buf system heap          no
  DMA-direct                   no
  regular GIC tables           no
  small GIC ITTs               yes, through a gen_pool
  early SWIOTLB pool           no
  late SWIOTLB pool            yes
  persistent dynamic SWIOTLB   no
  transient dynamic SWIOTLB    no, one mapping only
  atomic DMA pools             yes, through a gen_pool
  restricted SWIOTLB pool      no additional padding

Improve the early and persistent dynamic SWIOTLB pools. They already own
and transition backing rounded to the shared granule size, and SWIOTLB
is itself a suballocator. Advertise the rounded extent as slots, size
the slot metadata to match. This makes the extra capacity available
without reserving more backing memory.

Record the rounded capacity for buddy-backed shared transient pools too.
Keep the original suballocation size for non-blocking shared transient
pools, which allocate from the atomic DMA pools.

With pool start and end recording the rounded backing extent, use the
recorded size for memory transitions and freeing without aligning it
again. Keep the atomic-pool return first in swiotlb_free_tlb(), so those
suballocations are returned using their original size.

Do not attempt the same optimization for dma-buf, DMA-direct or regular
GIC objects. Those allocations have independent caller-visible sizes and
lifetimes. Reusing their padding requires a shared-granule suballocator
with reference counting, per-object mappings and accounting.

Note:
For the current 64 KiB CCA shared granule size, SWIOTLB pool sizes are
already multiples of the 256 KiB IO_TLB segment size. Consequently, the
rounding does not change any runtime values on current CCA systems. It
instead makes the code express the intended invariant that pool metadata
describes the complete shared-granule-aligned backing allocation.

Cc: Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Robin Murphy <robin.murphy@arm.com>
Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 kernel/dma/swiotlb.c | 40 +++++++++++++++++++++++++++++-----------
 1 file changed, 29 insertions(+), 11 deletions(-)

diff --git a/kernel/dma/swiotlb.c b/kernel/dma/swiotlb.c
index dbeb600cbf24..2ef9cdda4d7b 100644
--- a/kernel/dma/swiotlb.c
+++ b/kernel/dma/swiotlb.c
@@ -329,6 +329,15 @@ static inline unsigned long nr_slots(u64 val)
 	return DIV_ROUND_UP(val, IO_TLB_SIZE);
 }
 
+static unsigned long swiotlb_align_nslabs(unsigned long nslabs)
+{
+	unsigned long bytes = nslabs << IO_TLB_SHIFT;
+
+	bytes = ALIGN(bytes, cc_shared_granule_size());
+
+	return bytes >> IO_TLB_SHIFT;
+}
+
 static void swiotlb_mark_pool_used(struct io_tlb_pool *pool)
 {
 	unsigned long i;
@@ -369,7 +378,7 @@ void __init swiotlb_update_mem_attributes(void)
 	if (!mem->nslabs || mem->late_alloc)
 		return;
 
-	bytes = ALIGN(mem->nslabs << IO_TLB_SHIFT, cc_shared_granule_size());
+	bytes = mem->nslabs << IO_TLB_SHIFT;
 
 	if (io_tlb_default_mem.cc_shared) {
 		int ret;
@@ -432,11 +441,12 @@ static void add_mem_pool(struct io_tlb_mem *mem, struct io_tlb_pool *pool)
 }
 
 static void __init *swiotlb_memblock_alloc(unsigned long nslabs,
-		unsigned int flags,
+		unsigned long *alloc_nslabs, unsigned int flags,
 		int (*remap)(void *tlb, unsigned long nslabs))
 {
+	unsigned long aligned_nslabs = swiotlb_align_nslabs(nslabs);
+	size_t bytes = aligned_nslabs << IO_TLB_SHIFT;
 	void *tlb;
-	size_t bytes = ALIGN(nslabs << IO_TLB_SHIFT, cc_shared_granule_size());
 
 	/*
 	 * By default allocate the bounce buffer memory from low memory, but
@@ -454,12 +464,13 @@ static void __init *swiotlb_memblock_alloc(unsigned long nslabs,
 		return NULL;
 	}
 
-	if (remap && remap(tlb, nslabs) < 0) {
+	if (remap && remap(tlb, aligned_nslabs) < 0) {
 		memblock_free(tlb, bytes);
 		pr_warn("%s: Failed to remap %zu bytes\n", __func__, bytes);
 		return NULL;
 	}
 
+	*alloc_nslabs = aligned_nslabs;
 	return tlb;
 }
 
@@ -472,6 +483,7 @@ void __init swiotlb_init_remap(bool addressing_limit, unsigned int flags,
 {
 	struct io_tlb_pool *mem = &io_tlb_default_mem.defpool;
 	unsigned long nslabs;
+	unsigned long alloc_nslabs;
 	unsigned int nareas;
 	size_t alloc_size;
 	void *tlb;
@@ -496,14 +508,16 @@ void __init swiotlb_init_remap(bool addressing_limit, unsigned int flags,
 		swiotlb_adjust_nareas(num_possible_cpus());
 
 	nslabs = default_nslabs;
-	nareas = limit_nareas(default_nareas, nslabs);
-	while ((tlb = swiotlb_memblock_alloc(nslabs, flags, remap)) == NULL) {
+	while ((tlb = swiotlb_memblock_alloc(nslabs, &alloc_nslabs, flags,
+					     remap)) == NULL) {
 		if (nslabs <= IO_TLB_MIN_SLABS)
 			return;
 		nslabs = ALIGN(nslabs >> 1, IO_TLB_SEGSIZE);
-		nareas = limit_nareas(nareas, nslabs);
 	}
 
+	nslabs = alloc_nslabs;
+	nareas = limit_nareas(default_nareas, nslabs);
+
 	if (default_nslabs != nslabs) {
 		pr_info("SWIOTLB bounce buffer size adjusted %lu -> %lu slabs",
 			default_nslabs, nslabs);
@@ -684,7 +698,7 @@ void __init swiotlb_exit(void)
 	io_tlb_default_mem.nslabs = 0;
 #endif
 	tbl_vaddr = (unsigned long)phys_to_virt(mem->start);
-	tbl_size = ALIGN(mem->end - mem->start, cc_shared_granule_size());
+	tbl_size = mem->end - mem->start;
 	slots_size = PAGE_ALIGN(array_size(sizeof(*mem->slots), mem->nslabs));
 
 	if (io_tlb_default_mem.cc_shared) {
@@ -824,9 +838,6 @@ static void swiotlb_free_tlb(void *vaddr, size_t bytes, bool cc_shared)
 	    dma_free_from_pool(NULL, vaddr, bytes))
 		return;
 
-	if (cc_shared)
-		bytes = ALIGN(bytes, cc_shared_granule_size());
-
 	/* Intentional leak if pages cannot be encrypted again. */
 	if (!cc_shared ||
 	    !cc_make_private(vaddr, bytes))
@@ -883,6 +894,13 @@ static struct io_tlb_pool *swiotlb_alloc_pool(struct device *dev,
 		tlb_size = nslabs << IO_TLB_SHIFT;
 	}
 
+	/* Account for granule rounding in buddy-backed shared allocations. */
+	if (mem->cc_shared &&
+	    (!dev || gfpflags_allow_blocking(gfp))) {
+		nslabs = swiotlb_align_nslabs(nslabs);
+		tlb_size = nslabs << IO_TLB_SHIFT;
+	}
+
 	slot_order = get_order(array_size(sizeof(*pool->slots), nslabs));
 	pool->slots = (struct io_tlb_slot *)
 		__get_free_pages(gfp, slot_order);
-- 
2.43.0


