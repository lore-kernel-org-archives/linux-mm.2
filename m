Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1931B606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 05:46:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H/RIZvjy
Received: by kanga.kvack.org (Postfix)
	id 17D8C6B05EA; Wed, 16 Dec 2026 00:46:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 154626B05EB; Wed, 16 Dec 2026 00:46:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0425C6B05EC; Wed, 16 Dec 2026 00:46:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D4B076B05EA
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 00:46:32 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 5B306808AF
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:46:32 +0000 (UTC)
X-FDA: 85548761424.08.0F15AD6
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf16.hostedemail.com (Postfix) with ESMTP id C6841180003
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:46:30 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="H/RIZvjy";
	spf=pass (imf16.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797399990;
	b=0xIKFqG9Tl5AnOxPtKsInQByZvnYcR7GeoEJeyWm385Pld5eXAAK05OiEqnnUwXH78NicC
	kzSRIN28PX4nXZWXSpL5Vdl9wOaLiWkI4PoSJTaXjItB5myDJ3gYXYdRAquVyle8hIYzk1
	pQmQRCfU9cbiJURs+/SSH6YQ/m0fP+o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797399990;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MDXi2PFqqHA5LvwT+JWkRrmfELngks7bLJGJPOomrN4=;
	b=LiecdGbcZ+gQ+XKGTK/qymw0t+1CwEE3eYa9EUTuwS1C6MAQc85+19dJDZr0Y5Crebr2cD
	Ck9Q9kuaZ9tgT58VOqYZZro0acSoZqNB/YM8bxi3HlYeUggsdQ8/HJaQf8UqfsTQ/1slik
	l3T98KSjYgR6TF+HOdHgONAASU7wwUI=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="H/RIZvjy";
	spf=pass (imf16.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5912960D03;
	Wed, 16 Dec 2026 05:46:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46AA81F00936;
	Wed, 16 Dec 2026 05:46:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399990;
	bh=MDXi2PFqqHA5LvwT+JWkRrmfELngks7bLJGJPOomrN4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=H/RIZvjy1fxzA1m2lXdmFP/++BAADgmI8t2WLdajYoOPwac37iUuEhImvEn8BAFb4
	 nIVtX/SXc+HZD+ZgJPFuFG3gNgdUqjd2rrPfRyGj/6l40bnEVQX43UyE1KGS79QHrn
	 gevY+aB0VW/kMyg8lFfFCWa/Se49OqgbwvPU8gjvW7fNt7dVSot5AoN60Gpgc1cTPa
	 bE4dAcVeAix8C1ffn2Ep/a+ynbmm8k/PL2FqCG2VhrPS8KfuRTdBCKNclZ2Q5zDo1O
	 RMahvS9vGpxdJ0mbaWVhOgmBPPFO1fbA70pfpcvV67n4QCZJGwRBWqsu3Bpl0mpN1L
	 6XzrCPyh1W4Vw==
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
Subject: [PATCH v12 33/37] swiotlb: Avoid redundant clearing of shared pools
Date: Wed, 16 Dec 2026 11:08:03 +0530
Message-ID: <20261216053807.127524-34-aneesh.kumar@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216053807.127524-1-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: hgfzcbzo3z89skzkf4oa3c9pewq9ahec
X-Rspam-User:
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: C6841180003
X-Rspamd-Server: rspam01
X-HE-Tag: 1797399990-399844
X-HE-Meta: U2FsdGVkX18IyRROcyE9DNipEZBfKl6gDkokfOKa0O3EhzUyNPbt/sRw0FBmK1hUL8kEcal6gv2bjpv8tFVW9nyp27bKm6T2zfF+zCPUPGeM6lP27rF9EQa0zRFLgptec8riZN7Qc1alDUll3+L2mBgUa2fh6+D5G4dbMUGZXTeBzXwfCT53HsH0aUg3/KilJfoX+p0MWVyUa29/Q0Z9OVCFnAnI7ZxTXeu82qicqg8ibMEtJn+b4gAgwOprnVJ44Z4y4I2ezVUu5YzxIexAX+9JbV/cpw9a/TdkvgtCLreQV9TGljQrkN8ZNKK7r0AxRvf9nXAxVMPyNKuUuq1nlIVguSxIOAU98zN+vxRQ66SrwUsxnI6t77c9CDxbr27SMv7qqxCeEbHa37VNZkrbFt04NEJC+2j1wuLw87ijR4/QkWN17MxboRfMxZnqAD5FoLC02gwzD9GG5lUAbKhY7V7ms5/bkdrT9BvVAHpK0KGSUB1Xr7Q8EFXRCkEgpk0wpYhrJUa3ijHcTx6BIQmkiXQKiYet+RDqlv1maZK9kqtA3KZZYxyJeN1yzXDV22jcx6AOvpkWGCKZEovUEyn1pjTovFt14hu9pv/IdRYc7kNHOYqPIMiFIAri117FwakfyFaN2EwSYMy9NS4unkMnW/kJxIIlqPXNyMOytGNN+pxhAygVmky3m5aensH+jXBoSWXJqwkW2wWMw1pcAKxz2ZGOPgZBC0q5UxyU6NByhIa2bTT7HTb/N+lTVUdVg5O7JEmzwkIrRUnE6MWZMYClLuyyEjEt1+Y6hLw6Nsvjdyt35tCByFG4jcPI2lxbCOOOOfa9+VSqsfJx+AbgG282Jpm5vZZpMa1N7DqAbhob06CZcIq1ZaeD08Mp4lpNvRBSWbIWcvDIiXUbN+AfBK1p3dv1WRuz1RFXFeDq8dZkxmOCuKcBacbrd+sELJQX5u/Uj71hijfZ5kY4BP5j1lj
 Gh8NzLTQ
 o0BJ4DgJPiP5YOpCf0A1SiWY9nF21g98lEAy7ITGfG25bUADA51NrJexWc4OQAgdQgJgWoWWgKUmxUln5zuoyJFvkuwXVDopy5dU1foKPBWeFTaqfe7g2Oz2P/YPQXFCqIGoz2Qv16/R1SlYealEjm2R2vVjNU4gsRHERglHETe4LaBJbt6WDb6w3TP6gi/1BJKlZapK43QtRvoP/RyHZXV05eO2UbOeiYn/DB/4Xz84aM396VCqHhXP8CdR/FeMPMGHzbTLxVhu05Vbf28IshjN/FHFwCsPQT0sXwD7UnDKoCm6peoGWoYQtAfJBvGDVBLR3D76S/njNGUMlyWnBy/d83Kr/wH7l4LrwmotO3lmvvgg8qkCWlS/z9a/ycMvN24lfw2tWqUQGi7h+oGoWS45/bmhnPfKJjceFB/9JszKOPr7fXX2AAYLkrNxV5BPTNIWbiXXm3OLf0MgDNdshCaQO2g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The shared-memory transition helpers now return zero-filled memory. Pass
the shared state to swiotlb_init_io_tlb_pool() so shared pools do not
get cleared again. For early shared pools, defer clearing until the
private-to-shared transition, which happens before the pool is used.
Retain explicit clearing for pools that remain private.

Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 kernel/dma/swiotlb.c | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/kernel/dma/swiotlb.c b/kernel/dma/swiotlb.c
index 87902ae26a40..18ed9652aeb1 100644
--- a/kernel/dma/swiotlb.c
+++ b/kernel/dma/swiotlb.c
@@ -383,9 +383,9 @@ void __init swiotlb_update_mem_attributes(void)
 	}
 }
 
-static void swiotlb_init_io_tlb_pool(struct io_tlb_pool *mem, phys_addr_t start,
-		void *vaddr, unsigned long nslabs, bool late_alloc,
-		unsigned int nareas)
+static void swiotlb_init_io_tlb_pool(struct io_tlb_pool *mem,
+		phys_addr_t start, void *vaddr, unsigned long nslabs,
+		bool late_alloc, unsigned int nareas, bool cc_shared)
 {
 	unsigned long bytes = nslabs << IO_TLB_SHIFT, i;
 
@@ -410,7 +410,10 @@ static void swiotlb_init_io_tlb_pool(struct io_tlb_pool *mem, phys_addr_t start,
 		mem->slots[i].pad_slots = 0;
 	}
 
-	memset(vaddr, 0, bytes);
+	/* Shared pools are zeroed when transitioned to shared memory. */
+	if (!cc_shared)
+		memset(vaddr, 0, bytes);
+
 	mem->vaddr = vaddr;
 	return;
 }
@@ -526,7 +529,8 @@ void __init swiotlb_init_remap(bool addressing_limit, unsigned int flags,
 		return;
 	}
 
-	swiotlb_init_io_tlb_pool(mem, __pa(tlb), tlb, nslabs, false, nareas);
+	swiotlb_init_io_tlb_pool(mem, __pa(tlb), tlb, nslabs, false, nareas,
+				 cc_platform_has(CC_ATTR_MEM_ENCRYPT));
 	add_mem_pool(&io_tlb_default_mem, mem);
 
 	if (flags & SWIOTLB_VERBOSE)
@@ -648,7 +652,7 @@ int swiotlb_init_late(size_t size, gfp_t gfp_mask,
 		goto error_slots;
 
 	swiotlb_init_io_tlb_pool(mem, virt_to_phys(vstart), vstart, nslabs, true,
-				 nareas);
+				 nareas, io_tlb_default_mem.cc_shared);
 	add_mem_pool(&io_tlb_default_mem, mem);
 
 	swiotlb_print_info();
@@ -915,7 +919,7 @@ static struct io_tlb_pool *swiotlb_alloc_pool(struct device *dev,
 		goto error_slots;
 
 	swiotlb_init_io_tlb_pool(pool, page_to_phys(tlb), tlb_vaddr, nslabs,
-				 true, nareas);
+				 true, nareas, mem->cc_shared);
 	return pool;
 
 error_slots:
@@ -2111,7 +2115,7 @@ static int rmem_swiotlb_device_init(struct reserved_mem *rmem,
 		}
 
 		swiotlb_init_io_tlb_pool(pool, rmem->base, phys_to_virt(rmem->base),
-					 nslabs, false, nareas);
+					 nslabs, false, nareas, mem->cc_shared);
 		mem->force_bounce = true;
 		mem->for_alloc = true;
 #ifdef CONFIG_SWIOTLB_DYNAMIC
-- 
2.43.0


