Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3287E606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 05:46:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=chpV/iON
Received: by kanga.kvack.org (Postfix)
	id 350906B05E5; Wed, 16 Dec 2026 00:46:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3276E6B05E6; Wed, 16 Dec 2026 00:46:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 23D416B05E7; Wed, 16 Dec 2026 00:46:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id F3A016B05E5
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 00:46:03 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 8E6EAA858C
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:46:03 +0000 (UTC)
X-FDA: 85548760206.27.A6AE7B6
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf01.hostedemail.com (Postfix) with ESMTP id E10064000B
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:46:01 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="chpV/iON";
	spf=pass (imf01.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797399962;
	b=bAlpZWmvFJvAVg9E6j+3G2HVfo7amPjwzVn+HwW9H7XbuB4/V+3FS3ZJW/GBdaN/mmOkkM
	zulHojc8wRlFD7MW8usbIAG/kK19Q1TdlxE9RlwplPOqND6zSfoM6uLuPPy5BTchujilG0
	YRMgoHznWdV/qLIcs7SU/tAH4jAxLmE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797399962;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/RyvfbqzHta/sNP40F5MYOrpDpLkjO0CoJbx0yClfC8=;
	b=c+86JLvtVjaZvTDeTn0QGDZwdJ3JD0p65ljDGeZZJQjEqcy+FKO1TWep5M0CoHZhPeekKa
	S3ua2+0gYHIHBMebUMOb0HWkRoh0LChIBYo8bFAFpyQbsQx2U6snCWyru3GPCD/1CPAa4O
	M4zvUMbsNgNXI1fvJwAPD6C1xCSr2yw=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="chpV/iON";
	spf=pass (imf01.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3319141986;
	Wed, 16 Dec 2026 05:46:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BC691F01567;
	Wed, 16 Dec 2026 05:45:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399961;
	bh=/RyvfbqzHta/sNP40F5MYOrpDpLkjO0CoJbx0yClfC8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=chpV/iONP5gIyO3GsUQXFlndic5WBSW9M0P32JBBF+T/XFb7N0NiU1akZVwiA7v1I
	 YLt3+XwsftjaidQTR1v3yqJ+wvIGQbJw3x0loAo6V1QSU7agaD3wDeZrtXR8uqSxhX
	 oGxGNuxSEw9FHO3M+ujaDHOhxeackSDQJmUCLpV8CSqlIza0uwo1BipvNQr/9mvXuP
	 Kre/Ooe+n6YV1730z9LTpFpeoCpv0oHHj61NbebpHC0Vfs+3ZwoySm5xhXv/UYSou4
	 /LuKXi8Q1xGx0qO5dEUpyI2KX5rmX5y9ARoQXFrN6B4RnL05bHBoOre5XEXsKVi0hx
	 k5t6d6eXH3R3Q==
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
Subject: [PATCH v12 31/37] swiotlb: Align early pools to the CoCo sharing granule
Date: Wed, 16 Dec 2026 11:08:01 +0530
Message-ID: <20261216053807.127524-32-aneesh.kumar@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216053807.127524-1-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: jgggrtis6685wrhpwyofssbwqmhnjmsz
X-Rspam-User:
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: E10064000B
X-Rspamd-Server: rspam01
X-HE-Tag: 1797399961-830273
X-HE-Meta: U2FsdGVkX19LCjo9kGXQyLHWOvFqmbrdiKjjzQzxT04ugfww4Fpy2ho4wY0MyWazY2IhTJK4aesi9H7CtAqru6kSajuV660AusVjHdudok0WzA3fUvHLGb5f+lDd3VcJ+6X9tWeDuZhSNj/j5ZZKfeCyd3fmsifrgjOanvYk9wcY7DyM2HYDEi9t2LgyDACu71QHNKznx28SH254OB7y2+AN7tCKFyR4RdHg+RtNJqeJg1Dkbhm4AS4c3u+IFFSjdl16ZbCQ0UEdOGoy4JDXFf8mZwbgMqTI1B/t7Zrzt7AaVKcMIIaHOThPTywX6WItoXxMR8nK3pfjgeT5wVau2NjlNycJJVXv/XI8dvCHPW7aE6NpqUtutl2eBMQOzncd5IGzF8s9iMWKXI1IB+TWVOVCzJNQSypbf4fPi+YpkO3ErRU2UT0YOXP8VkxPq9JKbwOxT3cryFBqqZXrLloUZKmeJ6yY2T3MYmr/TKQtx6ZsnFbEj+CT3soxs3jQLxUTb8yGVXDSzG5hSIxnPQaRsR//pX7TQ8iXsk3ht0Ie7RWWgB8xYkp57KkcpvaZTvC/fcb5Pk1MI9DKhwlF7MVaV5wp3rD3zCgYq74wbaTExBOEFmMjlNUVn0RPDF6i4Y9j2Fk/p+BWf+COBWkP1DSw9rD63WaaIhkpNVcHWFjR5BuiNj3etfwQ5WRpuG/ize4+Ax1RL6h9WpeWzQ4NvDamSuhXsMLAJUIhuqOf3AultG2hT0KL+JuzWfiuUCzaDCvCsnEGUSeTgWvY5cwjJCGVqd/IpmlKgbulSM7fj/rZhyCZZ/Ylb1cdtV5jdRleTuyGYYHzhfQEUCRMiL1ypJllA+7PhZ6u8ZCGVu4UEcVkC5Ny4cBFcvqqZXjdeIPouhqrPe5tfhP++1m69p5TMsd+L367Ff/q6n9kYAdsnC+U+k//3ZON0IB58h82VJtJHFYtQaKoXdu4VOxBbhQkklG
 IuZvcrn9
 h6X7g3eENZgvto0tNXV2L8QjpvTIzy0ACskHspXYHtfT6UxTsobadQz57Fgtqv/i+b3OhAtK2AEDsP0dKI8A13vMaiEPvWCDd6Se6VFS++mZVWOWxav9JE4F2uJckHHDoXmLlZcBH9Hgdv5J7yoQyqRajtCajb70Sk2jX+lIzVNTya2HfRDVSV+W10eEa0CZ5NxWaG2fQfaamXgqGWs24QqZTL1si5MiDALxRiHD6wDj8Drs3cCbELiz4/J7Ze9elHVkGHyo/J4t+ZlCPKsUAct7MaoOps2emmkfenjbwDKEMk+WGr2yml6yh+GzbT+IKyr9lfrhtdz8n2X3RTLHnju9JtfmVXIkKeWCSAaNpeOQFDfQGqD4cebvQbGRpsLvlmLDorxtZVrUVnhAo+JAgCoHacN/H7sAkppIL0ZYApJIGnXLvKR4ZYvwWmePdOwomVjgcM3MPln8cgsJ6L0p+Hn6oHb9QZSCowjxeaSgICDn3Ce409ju9zciETf1mIhXwluCE4xwJ46iW316TSmyGrzpfZdYmMcIwr0gR
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Align and size the early memblock pool to the CoCo sharing granule size.
Use the same rounded size when the pool is transitioned and released.
Leave the slot count unchanged here. The following patch makes the
allocation padding available to the SWIOTLB suballocator.

Cc: Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Robin Murphy <robin.murphy@arm.com>
Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 kernel/dma/swiotlb.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/kernel/dma/swiotlb.c b/kernel/dma/swiotlb.c
index c9468bbcb40b..6aac6947890d 100644
--- a/kernel/dma/swiotlb.c
+++ b/kernel/dma/swiotlb.c
@@ -369,7 +369,8 @@ void __init swiotlb_update_mem_attributes(void)
 
 	if (!mem->nslabs || mem->late_alloc)
 		return;
-	bytes = PAGE_ALIGN(mem->nslabs << IO_TLB_SHIFT);
+
+	bytes = ALIGN(mem->nslabs << IO_TLB_SHIFT, cc_shared_granule_size());
 
 	if (io_tlb_default_mem.cc_shared) {
 		int ret;
@@ -436,8 +437,8 @@ static void __init *swiotlb_memblock_alloc(unsigned long nslabs,
 		unsigned int flags,
 		int (*remap)(void *tlb, unsigned long nslabs))
 {
-	size_t bytes = PAGE_ALIGN(nslabs << IO_TLB_SHIFT);
 	void *tlb;
+	size_t bytes = ALIGN(nslabs << IO_TLB_SHIFT, cc_shared_granule_size());
 
 	/*
 	 * By default allocate the bounce buffer memory from low memory, but
@@ -445,9 +446,9 @@ static void __init *swiotlb_memblock_alloc(unsigned long nslabs,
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
@@ -456,7 +457,7 @@ static void __init *swiotlb_memblock_alloc(unsigned long nslabs,
 	}
 
 	if (remap && remap(tlb, nslabs) < 0) {
-		memblock_free(tlb, PAGE_ALIGN(bytes));
+		memblock_free(tlb, bytes);
 		pr_warn("%s: Failed to remap %zu bytes\n", __func__, bytes);
 		return NULL;
 	}
@@ -690,7 +691,7 @@ void __init swiotlb_exit(void)
 	io_tlb_default_mem.nslabs = 0;
 #endif
 	tbl_vaddr = (unsigned long)phys_to_virt(mem->start);
-	tbl_size = PAGE_ALIGN(mem->end - mem->start);
+	tbl_size = ALIGN(mem->end - mem->start, cc_shared_granule_size());
 	slots_size = PAGE_ALIGN(array_size(sizeof(*mem->slots), mem->nslabs));
 
 	if (mem->late_alloc) {
-- 
2.43.0


