Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2422D606A321
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 05:46:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=csl+CQLV
Received: by kanga.kvack.org (Postfix)
	id 3EDFB6B05EB; Wed, 16 Dec 2026 00:46:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3C5336B05EC; Wed, 16 Dec 2026 00:46:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2B41F6B05ED; Wed, 16 Dec 2026 00:46:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 0DBE76B05EB
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 00:46:48 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id A09181C437A
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:46:47 +0000 (UTC)
X-FDA: 85548762054.17.B6DF88C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf01.hostedemail.com (Postfix) with ESMTP id 18C1D4000A
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:46:45 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=csl+CQLV;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797400006;
	b=NxhjjxHblArKN8j80RwxY4rlxbSZWYXl3GsJj7wil789QzBMY5OKoNysnxUAOHLqIxKYw6
	HrFb0Bk3PY+EZDpQw4U+YbupqnYaA8Ag+5GZUgDzr7Gmg/U/IPeKSyUcZSoQk29Smj+4rV
	U/5eNVC066WRtXdfz8HPrUQAZk3qZ+4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797400006;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RM6MrW/m149RRvxomSEGzEvVd9g1fITFCROsu+MhTIo=;
	b=ZH848ns+oaU+pixupxPaKPnx3e+QAJB2IkDwDVBoPQQy6rNatnxDnfjmKJyig2eHyFuJPi
	JYuM0GPa1ex+HZtGXy41pL0tddGVWAEz3HoUZPC1rtZrPmDEbZ79ODb+IZ5zSV4wRsgEWk
	41RMWb+RTs2WND4kM6WcO5GAsixMD5Q=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=csl+CQLV;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C3471611E2;
	Wed, 16 Dec 2026 05:46:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9E6D1F01568;
	Wed, 16 Dec 2026 05:46:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797400004;
	bh=RM6MrW/m149RRvxomSEGzEvVd9g1fITFCROsu+MhTIo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=csl+CQLV94STP1kr4NcKWQY0XP5QgfnEOul25UJAu95S8OkVTRDqOKEYXptMJQicT
	 PY4tbwWOK/fA3Mhmj44qAh0vULM8CLPKV2ly77yM1hwSO6op9xckxZB4vHF9FfRmsN
	 OZF4LL2gj/A30eTN+rscZgBKaP5Dusu9Z4aNjCZoPvtk8NnDD5sHhXFeFRC7GpZR3S
	 /lHeMm/cuGLLgGIK/HhRysbDNWM+jzEqxFHjMaRWUFrXeCNDWogABYkZH4vRn/1NXU
	 rA6A0vNFjfpuWmHHv+gEqIu6jreVlZAoF/5Ee9jzyuoJ7UDjT5tGHEY5ioEjPAa2yI
	 0gtVMKAsTZF0w==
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
Subject: [PATCH v12 34/37] swiotlb: Reject misaligned restricted DMA pools for CoCo guests
Date: Wed, 16 Dec 2026 11:08:04 +0530
Message-ID: <20261216053807.127524-35-aneesh.kumar@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216053807.127524-1-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: p9dz8bkjdnd9uhubfwyi9gr5nwsfbuex
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 18C1D4000A
X-HE-Tag: 1797400005-889045
X-HE-Meta: U2FsdGVkX1+aIszuMg6wqzpoxB1y74GSmfXLolCGR7knA4ci6ysCaoFH1nS3fko1GEZwKIt3oxT5no39LLbTo+tgx/Dt8JixzRcWZpRMySxXFc93ug5MTEyM/VovWhGyDJTjowDzmmwxk6Txz/R6/fX/+l/hjQchTCYDPJnxY1Dm/hSdInJq2Gj0O6ZkpwGX29MwveJ1tiSvmnpX1S8+uRxdfKaC3D/o9uOcVMDsEZ0tcfjqEdsD2Uu/xMCDKQBYCjJQh4EOWMp/d7TYh+ZtKXT/BZPUXIOz1qaC0mesvn2lc7rCFHaF738+M3gah/TiJpk3f6kzRTLmLMyLFEdvu39ybDsroXKRf2CxxP+PnRmn4/UJEiuDg493HFr6cE0JYQdnEcEAfYmW7KE9CCE06l5WOWeZ4hnr38R5EFeuhiJnoSONKIgzFCv7lr0HTmRkrvvqNDZWcAVpvG3vGbzk7yiX1rUzqmB9eWII364YkT2oH2Zaf3hONf7UhTK2GP+SPURBdHJdKzHvKbZJO+qvepkqNNor5zQzVLzjBnBMdzCmMmx24Bkhe2ThzsPI1x7xFS3Pkg4foI3UWdRU0P769jrNUduHqOJmhImjM2Q6Q8xUNuMZuKPojgPrbLpcEeA6UKLMQprnusaRXFribglO8M7Km3mqXCenh0n7LtxlmzovhCOGFSM/47AsAJEJWdfGjfvQgFLcutgKtBwVGlXGIPHlsZUsFeeb9MVZTjbZmMIXF8cSL1SbjvLSPUP17hyJOjMBqHA0u5gS6LWW0Z3hSKqqsYPJy/iwAa0CPha7bkUUUzxczTq5HrKhbyw+j8BltKPkiIF9/6CnNCCj//b/D9zBbiVTQg1AMhgO82YC8GlCwhr1feT0ZGbdSUcNK7TtvgjjiPuS/0c4JlwkMoMFP0JYMRJJZ7qfBWspsNlSwPScJ1eXQUPShG+0tGHybI+/DKN8iipR4D1P6PJhNPd
 74OlMtd9
 yjKRjYX6CS28vIj25y8dU2BI5jxRmmRf9z1LrCgytSOLMhM+DaCRc8JukPhL7EuDwcZTt3xaJ57aqar9oueaRBtY5VF+qc3ISJ9wDOwqUdtgWksC71YdU1xsXYMEPh0mFeGqxh6bVSwFy7gVUPsza31WTSlexYMKk4k4+tjq5YNzDSj80bF/SfgAh9HNimETGABxzBDCtFcRLatLUwCpOLSeKE2hkVn7FZaewQDnCHYXrjSX4uFcPXYNi14/foHKc1TVSm22p/3tNtCOkihFGizr2tobVipGiFPPGSbShHNe2pX2sGpAATwvSK2U0J6rgXwDzs5YQBGiUvggGGwHlhQkag+Xr7JtmYBP5Dkln8v8A5OBb1WzpxaKbrlshCAxLzYxYjtkYfN5EyHtE5YAyYqBXluk3Bx8hd6M/t2Q0j8CRM9KoHqgRsAS1mQu8lStVWubl9Q/+2oQ2GE4UDx3dBHHL6FCVPBdm4GmUKDoC1f+81tH1tNuuCDdk9WHkCKFH01MZ955P85nr7q/+8b9CTQxyubGXbqYkcgvHYJdyQuimbXgPEnjz4L8ZTVoso78ZaUZuWK4EwT7KLQTrN6VSKIhsfklNeZe2Can6NrH5TPkQfmKF+ze5+3jf7I8PJi1i5w/v0BoMY1yV7zJ7K3SdtYY4CAb/2pnM2U7V2onLdBKyeeqBiNj2oKupS5CV74rFj1arfYYvkqX3IWs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A restricted DMA pool is a firmware-described ownership boundary. Unlike
a pool allocated by SWIOTLB itself, its base cannot be moved and its
size cannot be rounded without claiming memory outside the reserved
region.

Confidential-computing guests may require private/shared state changes
to cover units larger than PAGE_SIZE. Passing a misaligned restricted
region to set_memory_decrypted() can therefore fail.

Validate both the physical base and the complete reserved size with the
common CoCo shared-range helper before allocating SWIOTLB metadata or
performing a state transition. Perform the transition through
cc_make_shared().

Cc: Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Robin Murphy <robin.murphy@arm.com>
Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 kernel/dma/swiotlb.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/kernel/dma/swiotlb.c b/kernel/dma/swiotlb.c
index 18ed9652aeb1..9df16ac47c44 100644
--- a/kernel/dma/swiotlb.c
+++ b/kernel/dma/swiotlb.c
@@ -40,7 +40,6 @@
 #include <linux/pfn.h>
 #include <linux/rculist.h>
 #include <linux/scatterlist.h>
-#include <linux/set_memory.h>
 #include <linux/spinlock.h>
 #include <linux/string.h>
 #include <linux/swiotlb.h>
@@ -2053,6 +2052,14 @@ static int rmem_swiotlb_device_init(struct reserved_mem *rmem,
 		return -EINVAL;
 	}
 
+	if (cc_platform_has(CC_ATTR_MEM_ENCRYPT) &&
+	    !cc_shared_range_valid(rmem->base, rmem->size)) {
+		dev_err(dev,
+			"Restricted DMA pool must be aligned to %#zx bytes for memory encryption\n",
+			cc_shared_granule_size());
+		return -EINVAL;
+	}
+
 	/*
 	 * Since multiple devices can share the same pool, the private data,
 	 * io_tlb_mem struct, will be initialized by the first device attached
@@ -2101,8 +2108,8 @@ static int rmem_swiotlb_device_init(struct reserved_mem *rmem,
 			int ret;
 
 			mem->cc_shared = true;
-			ret = set_memory_decrypted((unsigned long)phys_to_virt(rmem->base),
-						   (nslabs << IO_TLB_SHIFT) >> PAGE_SHIFT);
+			ret = cc_make_shared(phys_to_virt(rmem->base),
+					     nslabs << IO_TLB_SHIFT);
 			if (ret) {
 				dev_err(dev, "Failed to decrypt restricted DMA pool\n");
 				kfree(pool->areas);
-- 
2.43.0


