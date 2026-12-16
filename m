Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9136A606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 05:47:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JO/Kx1yy
Received: by kanga.kvack.org (Postfix)
	id 7E6836B05F0; Wed, 16 Dec 2026 00:47:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7BE316B05F1; Wed, 16 Dec 2026 00:47:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6D4726B05F2; Wed, 16 Dec 2026 00:47:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 3D0466B05F0
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 00:47:31 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 9C61AC02D6
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:47:30 +0000 (UTC)
X-FDA: 85548763860.25.B828CEE
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf05.hostedemail.com (Postfix) with ESMTP id 0AF77100004
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:47:28 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="JO/Kx1yy";
	spf=pass (imf05.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797400049;
	b=RbxKetpehWIxnVhtt0Sc8mDQSbmkTbp1zeyLPBZFhPlTzMqLp9LkPlyVXQ/WCIDDxQQGGD
	kVeKuNemnSjdVJPbfQJou7t9P6/iWn+6AG5HnDN3GN3VOhSighlayiXiQ4p3GEUI6qgz4l
	ZRA6LZhDDcG7DR5naWJx+mVm15SMkDI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797400049;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=r6lNQJN0mB/0Og2hUX8O5k5csPVHMcLnGngh9eY3IfY=;
	b=Ww1DOhqTizmtaCEGEg9YCTabWNAZeNAL7+c9QlMM6J/aVKHQAlH6mvm+5xE5qyLPlWYxJb
	BSyE7PN3Ujm2oDttjR8ENlrpjv7Y7HuwWEqelQvAc7Bkr0UTdx2SvHMtGOocPOP6577vHM
	1lPR69ACfmnp6SZcggbpiCDFIpheiuk=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="JO/Kx1yy";
	spf=pass (imf05.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 99B6560215;
	Wed, 16 Dec 2026 05:47:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87D441F00936;
	Wed, 16 Dec 2026 05:47:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797400048;
	bh=r6lNQJN0mB/0Og2hUX8O5k5csPVHMcLnGngh9eY3IfY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JO/Kx1yyFT8PtG41zh0WerJ5Fyq1e32447k9a9USO66YzxpvX6hdyUQR0ycAz3fBS
	 Ik3IUoL2Vl6zJs0ddErObNHbOYRhnM5E+R9x5Y7BGpWvPoL1xsmAlxhxlXJQSzeIiV
	 CjnZlhOgJvQTbDKrqhG/+RGZEoP9EoR15MXZGaTpwa08YbUiud8xB4OWcK1YhOEaMn
	 iyffVfjQc2Dy2m7fsbe1YHr2Qt9nlhImwGdKOgFADk605ggXFbXLTwbFcezkUL0WBD
	 2n3MSArIrHK+wujh5ZXc+b3UjNWPGXwM5abXPxrng3tS4aY8um45fjHf/xxSn5xqtA
	 BCwCTtufJMcYw==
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
Subject: [PATCH v12 37/37] swiotlb: Make rounded early pool capacity allocatable
Date: Wed, 16 Dec 2026 11:08:07 +0530
Message-ID: <20261216053807.127524-38-aneesh.kumar@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216053807.127524-1-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 0AF77100004
X-Rspam-User:
X-Stat-Signature: iz9gqi8o1e73jrdkqmbwp7aerxej5k8z
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797400048-798810
X-HE-Meta: U2FsdGVkX1+cRIVosdivBRCL0VHWOmHvpG/7vaO3rG5MOFg7FcN2Atawz/3Ye+qwQwBlIWdkkVmwF/O9HiC67V57QyEj1QWpLryQfU9wddkb3Jk4TNVeGJrC5ZUA6GkFUPW5V2PNeOnSOpavZqwGnygaSApRvWwir2pqix4wv5dFAL+9R74xwXu4PyPyiuIjvdtz5VVbqYFSIdn2pNb+70q+W8R7yRO5WAYtJM5hx3+Ct4oZMp8PDd1pKtLUOxVpZojlxQZW6ahmISC+xwaNV+lX+epDUeciBOzxnnJC3N0myVV3DWal9uaN6JexSLS39uYVJwmC87zioJdqYcHRXwmv5e16HAO1JBw5IBVNrwCjx4QcU804Sh6bUaq+5Z3064o2A5frZBRSKbN0n8Frpor+Xgpl2rnYVJl+Hgw4ZwDcGOqRCo4ea7sx0xBokmLnWWjwnyIU8n/eljSsUTaMmQeIVDUv61RrdwqLZFevrF0HyVkjr9Il7C0uy78I+6WzFlG8mGVkU2ZGuOXlLLNDlW5kC+mPvvPYFc69vwdj1wuxWZ20WrfLICQRQSTxQLjHSbVsgJrylkRcVIHXJ26564RHiXeyYYU2v859mO+12pPiU1hjjS/nsPH6QKp1ZC/d+zdDy0sUpf1aK4TnOAY4EhYVvR6EhTZxafWU/HGseMYcimF2T+ozF+weSs449ZJJW9cEe4DFcnGvdYXdq0rWMOpBOvFHH0xaNywy7O8mARjDncMPhHp4Naft5A1zBCE55bVsyMEstH7o83tZP57N87WfIa3h3gPR+P74UuwcCMIaeWD0yuws6AZT7NWfV71IdI3ehVWrmmnkGRQAWnWJTy8iSn8y3K4x33JJJz1NJcBJ3mkxqAener/DGFgi0GcJid34mI2q1pGWyKE0Bx4WFD1sQceG/WmbjIwAhowOesZqadg0pLre2uppBTqxUqPii2kuqndzYM8dXTAU299
 6hshljRM
 bTmp7FoO2O4YAajs6KOzjfnW27VWqjycZjdiixLqnfIPzo7x9rtFuJ53MCJ2mgLkip6WOB5mdOhD2Fdx63VfURTRWO/3IM/k+7d3FOXtmOFD5brZS+lHDxuFJD0PHUzmxyjiCCkjnVX9vfX811UBD0n207iykSn+GycPuP8TnoA4qFoQ8/X/oCzn7gdDT56+yO0m5K85Iz1MK/2hGyHuGI398nCzEtdLfXbWYo0YuKqjCHODTr9z0dBaeTHvwjBmIh0QgqNazU3TORXjqk9TIVLTUZrUyZqiN0ez/MBi6ghJxud3sKC+CxrCcawV8cr2ta9uJPbAmZ9vacRQ8GtNUpocnaU+mTYE0Bu6ugKmhLuVNGuMVsuSPCd7Rdovd1r5ABy5PyjT089zilcenOn0tsgTR6Lx8bQA0aonZ23c1+iV3TfY6Y/w13oB0JGgv//FihVgtqiEbg6TzKj+7ABvLNrUZtUqeOfkdIdz3MmlcvoWpo8W5+jbRnjEOP7wNnQi83Mh9Sqn/BUZW+1cK8tuql4UJ6SX3jo12u3Y8
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Early SWIOTLB memory is allocated in whole sharing granules, but its
slot count still describes the original request. Return the allocated
slab count from swiotlb_memblock_alloc() and use it to size slot
metadata, select the area count and initialize the pool. Pass the
rounded slab count to the remap callback as well.

The recorded pool extent now describes the full allocation. Use it
directly for transitions and release without repeating granule rounding.
Late and dynamic pools already obtain their actual allocation size from
the allocation helpers.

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
 kernel/dma/swiotlb.c | 30 ++++++++++++++++++++++--------
 1 file changed, 22 insertions(+), 8 deletions(-)

diff --git a/kernel/dma/swiotlb.c b/kernel/dma/swiotlb.c
index 9df16ac47c44..32908a559bcf 100644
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
@@ -435,11 +444,12 @@ static void add_mem_pool(struct io_tlb_mem *mem, struct io_tlb_pool *pool)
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
@@ -457,12 +467,13 @@ static void __init *swiotlb_memblock_alloc(unsigned long nslabs,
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
 
@@ -475,6 +486,7 @@ void __init swiotlb_init_remap(bool addressing_limit, unsigned int flags,
 {
 	struct io_tlb_pool *mem = &io_tlb_default_mem.defpool;
 	unsigned long nslabs;
+	unsigned long alloc_nslabs;
 	unsigned int nareas;
 	size_t alloc_size;
 	void *tlb;
@@ -499,14 +511,16 @@ void __init swiotlb_init_remap(bool addressing_limit, unsigned int flags,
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
@@ -693,7 +707,7 @@ void __init swiotlb_exit(void)
 	io_tlb_default_mem.nslabs = 0;
 #endif
 	tbl_vaddr = (unsigned long)phys_to_virt(mem->start);
-	tbl_size = ALIGN(mem->end - mem->start, cc_shared_granule_size());
+	tbl_size = mem->end - mem->start;
 	slots_size = PAGE_ALIGN(array_size(sizeof(*mem->slots), mem->nslabs));
 
 	if (mem->late_alloc) {
-- 
2.43.0


