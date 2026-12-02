Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BB4C2606A323
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 09:59:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yse2661w
Received: by kanga.kvack.org (Postfix)
	id CAFCC6B05F8; Wed,  2 Dec 2026 04:59:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C60D66B05FC; Wed,  2 Dec 2026 04:59:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B9E186B0600; Wed,  2 Dec 2026 04:59:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 85FC46B05F8
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:59:28 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 118EB120245
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:59:28 +0000 (UTC)
X-FDA: 85498595616.26.010BB3E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf18.hostedemail.com (Postfix) with ESMTP id 727EA1C0011
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:59:26 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Yse2661w;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796205566;
	b=RNtflIdv2CDGMx6wqSzPhBGfzw0Rl+anot2bzcAlboKPRkC3KNGBQVtquWnkXzRJwgXwGu
	+oiO7pHdCsZMJDMVKUr2MNz9wPTCgRScOs2iTARQ3XDHVAQ9TVAuWXId9IK/P5BDDX6xl1
	NJXs5MCHorG3DIsIWsIAMDtVtSzb+M8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796205566;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SRLZP9qRKy0jpobpcWC4qFjGnaLcw2r8Je7k09m73XM=;
	b=393omaZgN0dHd5myl7EQuP0BHTdSrcqy9adaa6NkYoGH7AiARGGUze3Y4c9fbhgKbRllgG
	h18gaiRW0qrFracZ+mPGdE6uth5u/LcpVpcGO0sSEZr8JeZZUrTmnaSRC5vCAeEcZEMios
	cQqBU4CEVNQnqgVSl5FVUAvJBfVHD/A=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Yse2661w;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 12CEF6152E;
	Wed,  2 Dec 2026 09:59:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5666D1F00936;
	Wed,  2 Dec 2026 09:59:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796205565;
	bh=SRLZP9qRKy0jpobpcWC4qFjGnaLcw2r8Je7k09m73XM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Yse2661wvbWz9RqJeJxG6tA+y9dg69kZRq7HXrViE3aIA7XrbTDXj2xUXR1j7XfQV
	 3y8sD+GHW/qRFW3HD5eiOP4IsN73qwZtg0ZDiuN9Tyz+eW7Ob0ICKHUH/Avrk7/dTg
	 QHXhmbea0YvqLzP01sHbx9vwFudyrJn3WulhRQ2//ctwe/ZlCD+Qo9JJXIW6ybPzKC
	 nSraDT05ag8zyTlWRE6yEpjqxq6f9Wuy5Go2IHyEiskUbT8MfGcmPke4wCWOotCisi
	 MuJ5wQJMy53EBQcTOPx7aSV1Q2cbOuG60W+JuiEbj3XPv/0V+4XptZbCqhFvuPLvpc
	 7Cq9q4tCaCKcQ==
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
Subject: [PATCH v11 19/23] swiotlb: Use the common CoCo memory transition helpers
Date: Wed,  2 Dec 2026 15:24:42 +0530
Message-ID: <20261202095446.2029567-20-aneesh.kumar@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: spq168hwzum1ic6b48f9x89gs9x7uteo
X-Rspamd-Queue-Id: 727EA1C0011
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796205566-662514
X-HE-Meta: U2FsdGVkX199zOvHrN35liqoBu74A22BuxRTonQSxiJonZ1lqCbdOTkjb/lZb3o67s+wLGIHNxUiAbhreTJzZJ0nn+57maxff6cxIRkJAzjXZwHK12a3ft9rsE3v0G7uMTmv1dbzEnIGfzmrciakBZw2u948qQBZJZimqOwdmh0qNHZF+ZjQzbIRSrSPxL+Yxnuu4KD6DzqJFx5TUUbyF3XganJ5hJs0VvUqak7W86vO40wLYBzVr7hap/Q4y5tauHM9Z4ZWYD66jq2F464i3kKa/Nxzwy3EkpAu0lV5C6K87vX7jkMW863UipIRjMpUh9YBavG1gSXcgQOYMRGSGsklsz38gU5XErpeW6FF5ilRh3ZEXfBgD8D+UvncvVql/UoYoW7H7ZUM0fcCdz425Jovqu7kUoc+F6HQLeJTIL+oTGdU+3ub8wbBP121ALUfqyPTZ9s/O6+is5CFJXiG7XqpwMjbt+zqzu8eKTKnz7Zjjcoqxope35r0TfVs+Oe3gzG66zN3a+uIOWgiSlSbY0eitHEkl/sg1KEeFFbMJB4lqi35Wsnlic6uBTCUJ1gHejs4RkbO0dnY3Ka6g26MuF28rPbiuQdKamCRZetYhvi54h1f433DNUDLRPkzMl7M3f8gIishPsTkr6nj70fpkMW5S86AMt/0sohtEsPqSX7vSqppo6sHlqb5jbaCcz+xe5O3Ax3IXlLSBFKk4nopszQsNBbtZCZ4scJzKpH33GAyQFf5AjGnGqqxrbPVHleWuEVQLvhgFGieUSmpC2r4df4PzLRZu9+0tEgQRQPboIk67aDXBoxvueNBaeGxS/5q77UuTVokPCvEW3WFdI5kgdzrUAlkKZv+1GnqIAXkqvh0EVoelO/z3R+RGRDU4MKT6Px1+VAxqF84mwnPMGMKi27EK66QQ6pznR9O2ThO54U1quwkxKmRoDz7DuL127A02tsoIUEUDyU1yME+itc
 bMwgGVDi
 GMwzKbRuARkeZVc1qJ0WtrIwi0r6UITFsVuh1rZwCT+QE2O0hzj6RKqXvdGM0NF0LO3vpUOSXl5lnUUTXr28xi0I44aW5Puni6MxDQiqDUVmuNL9+iD5E3edhqhAlXan39VTy+i+XD4Yj6xEwqP3AQiVlMYr6AstUW8N+EVfEzdraJqLw3EQIt/hxPB40vMUnzmxinzNYTvhY5FKuwZy1j9rC3dsCTNjRBVq8LhBLTNtFZxMnvMmxd182LLxQZhDljyKeGWcpVIAM6UKPVcfzr6O8quOmLcxG3T+JeosxMZr1ZWH+ReM4HssYmmvkj1VParIbWjYUgoidGQz5chuK6bEUHd81CmYUSdv2zH1DGpZgsbToIXHUEHsj1XhwYo3PYAgCHD4/FdxTgUWAHiBpiXOGhB4xZdsoZWfi2BngRYAxKBPjS2Zs7JQEr2sQ7+ftY4UqSw//tqHdkBfOV6z1eu2H0v5AQ/DmqoROl+FBANCf/gQany5n3ROqd2EJJO1KdsS6JXXvNo4hLfDk9vG8bHwh1EIWigqL9D2a
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace set_memory_decrypted() and set_memory_encrypted() calls for the
default and dynamic pools with cc_make_shared() and cc_make_private().
The common helpers validate the alignment and size of each transition.

If sharing a dynamic pool fails, retain the backing pages without
attempting to make them private again. A failed transition can leave a
partially shared range, and making already-private pages private again
is not safe on every architecture.

Cc: Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Robin Murphy <robin.murphy@arm.com>
Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 kernel/dma/swiotlb.c | 22 ++++++++--------------
 1 file changed, 8 insertions(+), 14 deletions(-)

diff --git a/kernel/dma/swiotlb.c b/kernel/dma/swiotlb.c
index 2421efb4436a..83bd825a9a67 100644
--- a/kernel/dma/swiotlb.c
+++ b/kernel/dma/swiotlb.c
@@ -375,8 +375,7 @@ void __init swiotlb_update_mem_attributes(void)
 	if (io_tlb_default_mem.cc_shared) {
 		int ret;
 
-		ret = set_memory_decrypted((unsigned long)mem->vaddr,
-					   bytes >> PAGE_SHIFT);
+		ret = cc_make_shared(mem->vaddr, bytes);
 		if (ret) {
 			pr_warn("Failed to decrypt default memory pool, disabling it\n");
 			swiotlb_mark_pool_used(mem);
@@ -635,8 +634,7 @@ int swiotlb_init_late(size_t size, gfp_t gfp_mask,
 		goto error_slots;
 
 	if (io_tlb_default_mem.cc_shared) {
-		rc = set_memory_decrypted((unsigned long)vstart,
-					  (nslabs << IO_TLB_SHIFT) >> PAGE_SHIFT);
+		rc = cc_make_shared(vstart, nslabs << IO_TLB_SHIFT);
 		if (rc) {
 			leak_pages = true;
 			goto error_decrypt;
@@ -691,7 +689,7 @@ void __init swiotlb_exit(void)
 	slots_size = PAGE_ALIGN(array_size(sizeof(*mem->slots), mem->nslabs));
 
 	if (io_tlb_default_mem.cc_shared) {
-		if (set_memory_encrypted(tbl_vaddr, tbl_size >> PAGE_SHIFT))
+		if (cc_make_private((void *)tbl_vaddr, tbl_size))
 			leak_pages = true;
 	}
 
@@ -752,15 +750,11 @@ static struct page *alloc_dma_pages(gfp_t gfp, size_t bytes,
 	}
 
 	vaddr = phys_to_virt(paddr);
-	if (cc_shared && set_memory_decrypted((unsigned long)vaddr, PFN_UP(bytes)))
-		goto error;
-	return page;
+	if (cc_shared && cc_make_shared(vaddr, bytes))
+		/* leak pages on error */
+		return NULL;
 
-error:
-	/* Intentional leak if pages cannot be encrypted again. */
-	if (cc_shared && !set_memory_encrypted((unsigned long)vaddr, PFN_UP(bytes)))
-		__free_pages(page, order);
-	return NULL;
+	return page;
 }
 
 /**
@@ -836,7 +830,7 @@ static void swiotlb_free_tlb(void *vaddr, size_t bytes, bool cc_shared)
 
 	/* Intentional leak if pages cannot be encrypted again. */
 	if (!cc_shared ||
-	    !set_memory_encrypted((unsigned long)vaddr, PFN_UP(bytes)))
+	    !cc_make_private(vaddr, bytes))
 		__free_pages(virt_to_page(vaddr), get_order(bytes));
 }
 
-- 
2.43.0


