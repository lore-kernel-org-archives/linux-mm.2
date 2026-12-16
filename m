Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7F39B606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 05:46:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BT49k2gX
Received: by kanga.kvack.org (Postfix)
	id 6ABC56B05E8; Wed, 16 Dec 2026 00:46:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 684436B05E9; Wed, 16 Dec 2026 00:46:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 552186B05EA; Wed, 16 Dec 2026 00:46:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2A9DC6B05E8
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 00:46:19 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id C40761408B2
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:46:17 +0000 (UTC)
X-FDA: 85548760794.02.B2F5C31
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf18.hostedemail.com (Postfix) with ESMTP id 35CFF1C000F
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:46:16 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BT49k2gX;
	spf=pass (imf18.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797399976;
	b=4r/zd6azlEfl8lEuk49QWBVkgd3KucxEU5Or1WKjLCCwPzevMrXJzQowiV/34IFfjsfxIw
	SKxuahy4lWnMJYHxrb0ebogCIYz2nv1oRqTH5yZAbbOoA+ErDxOGXKvryqe8wbKBYKFnMV
	ZN2Av0FbDKMPi5vj4a+usnWF5daw65Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797399976;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1oQLBCZDR7gbBlrBhpa7eYVMozrpKqWzCLt0BOK5kes=;
	b=ekc8bXJIbj+vwub76oMMHGorTSg/XtZo+d1BzkNGYa7S+PpqTeFRRkKeum70khwzKBICO0
	po6IXPpxiPYH7JrOYZKRkrArZ0rfo7CPmkF0F/cOb/zQWuChZJ45zJgLastZ8eAhAnoWHi
	ZtwZrK23z+RXeMFuPE2dPJqetzqk78g=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BT49k2gX;
	spf=pass (imf18.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C914A624F5;
	Wed, 16 Dec 2026 05:46:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDD251F00936;
	Wed, 16 Dec 2026 05:46:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399975;
	bh=1oQLBCZDR7gbBlrBhpa7eYVMozrpKqWzCLt0BOK5kes=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BT49k2gXKBIx3n4tjzhUjH6TNC/8FHlvHqZ+ikEAWE+hgehxduyyWB8NKYrvogZqC
	 Du9L3bRXZApiNkhMU+BzUSg6Y7lv+UAFg37LZZLlPvPfWxeNKHlht2dk4AgFIEmUxu
	 nWLB8qNPIqaIqu4N7vGsnhksxtAVkiBsB0XcXO2Keeuzm1A38Add01XYlpW6sUcxx+
	 wTEL5dWQffUbFjAa9IB6w1zknmtrbHyu6qe1IK0E3UxOmFCyiW0uKV1L27BzLtWQya
	 ZjLysNH/aE4sayaagSuI2NPyxOAp7C6fd2OadMcxsqHfhyPgrYSUb9IpbxVYoekmm/
	 8mggIJ6jbEBiQ==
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
Subject: [PATCH v12 32/37] swiotlb: Use CoCo transition helpers for early pools
Date: Wed, 16 Dec 2026 11:08:02 +0530
Message-ID: <20261216053807.127524-33-aneesh.kumar@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216053807.127524-1-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 35CFF1C000F
X-Rspamd-Server: rspam03
X-Stat-Signature: fg19twargbrgaeyjt66d1z7wrquanigm
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797399976-604668
X-HE-Meta: U2FsdGVkX18nK6F4v1Zrew4yaSwcgcOehsdwVZh0FOBxk43eW0ACsNo5XXk3Yr2ELIGGRhQKWqCuHBTk8q+f/ISLXHgyq7a2qC9B02ZMe38IX01hybXkBg6CNwOHHs13d8VWkPAVj9Do/ggfcZhBBn+TPmxws341suMohj3vU/kNZoFIcpLL8IFxQETi1DPx1v4malAVtGU+1+nXIu63uARMXJQZGgfnndPDTXexP32hDjSzDJ08KawQULCwdo7r5Usya66UsWZq4/DV7WzJ4m05bTGEUz1iPqf8PmrmsNcT6Lv7NTH9/S4USOftH5Fb28+FYBTcKsXKOyB809YbjpkEfxH+UmGKFbPXXelPDKRZuEnyEHIH+EcxkuRSrQIYGXuh9E4JYI0wZNUCyGiCLcPeMHyM/ph6r4UbmvjmIPNELa2qQIF0mGLzaaHaKCyjvujVHwEpI2+h3IA3iTKf1RcishY43c+OB8Jp+iyPr4kEXVNRlcbCClytJeY5ZFKMp+n2OBOtOnXU6hL35Jq3h8wtpbrwkhN4jS2HeoKTNwI0T91ZH75S0cHB2f9cke4Cvo5PSN+R2uWDvGGYTWIoIuIHh/ef6ZM0l03S9M/zWs+QH4CY2obmmGEoHeWCPC5crgU3jOxyeJZBT8i0L4xQ3t2MLtNKdJ+UQEySQi+FDyVeOdCYGNEexvuAvOf96soatn3RPks1sopJmUAWk5G6/lq15Od7cDYUAUAgyvzBm29CSBf4f1LC4KJ70qRs/dXRTuvEIT1vIeATDQ8WNA4yxnp1eqoOHVoBGKUeRNKI5apKNSHIoYxAMamqPV4foCEdfJ9PXEDthZcyEeoHAqoPPOTN5puoNqbzB57uapta1V8EVsKk9gqlYc223EacBQsM0STOf9eIp5W5vPXnsMgsv/rD5FPW9cCyzQVzioCKA2oC9L3Y92hWsJPIzJ/nTBTzI/6PrqohMHmpZvbbxWw
 PfqrfoS0
 TUNTuAIXLNJfmdZJ+td1RgA9DImwEfOsZvmcuhJ05632/dB9BvvPLy45hk6gGOHMP0ZbUk6xLI4IOykcO5/mS8E1p1R2aVovbeYR/ZWI9HciFvXYX6hqM2Qxp+Ny+zTSqMLZezQrzxMslSwPDLs7zEsE2dn2NaTjzdTgpD8Xqj/sCsQWRfSFBcSBHQSWmEJDKdSgwZfSwlFpt1GxxyUeyNYoogCiqrhMbCqI2ZkvJ63SCtfQJLkPolKKeijoXgfLaVhdCXW4uu23SyvCRETVdZ6WJuvplT34D7XM+WXHG8fxO2oq/Hh4LF6RiOWlvqMzFu5b2CNgsXmbXBLOzFwJMycpwPIvsazmaPuAmyDDjF5/Ji8FUk1D6abdL2EUVXTBXyGJ4Xnqb91b4oAXWlcCDKNZcw/MwqolDAhzrPtjLhUfGkDomud2DvO9G9CJAkLFPgIM3lFrHlRwHawaocaw9nVwvz15m6kQ/Y4s8FETh5gPzHfzbMFtsnUMB3utX9Sa9oSmHg81jAfUW2uOs1rbVIVzJDw2/e/JqKKVJ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use cc_make_shared() and cc_make_private() for early default-pool
transitions. These helpers validate alignment and size.

Cc: Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Robin Murphy <robin.murphy@arm.com>
Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 kernel/dma/swiotlb.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/kernel/dma/swiotlb.c b/kernel/dma/swiotlb.c
index 6aac6947890d..87902ae26a40 100644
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
@@ -707,7 +706,7 @@ void __init swiotlb_exit(void)
 		bool leak_pages = false;
 
 		if (io_tlb_default_mem.cc_shared &&
-		    set_memory_encrypted(tbl_vaddr, tbl_size >> PAGE_SHIFT))
+		    cc_make_private((void *)tbl_vaddr, tbl_size))
 			leak_pages = true;
 
 		memblock_free(mem->areas,
-- 
2.43.0


