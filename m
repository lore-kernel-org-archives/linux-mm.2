Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 332D9606A323
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 09:57:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c0C6ePCi
Received: by kanga.kvack.org (Postfix)
	id D6FFD6B0676; Wed,  2 Dec 2026 04:57:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D465B6B0677; Wed,  2 Dec 2026 04:57:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C5CE86B0678; Wed,  2 Dec 2026 04:57:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A8FA46B0676
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:57:36 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 350F080205
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:57:36 +0000 (UTC)
X-FDA: 85498590912.20.28179CE
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf08.hostedemail.com (Postfix) with ESMTP id 8A48016000A
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:57:34 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=c0C6ePCi;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796205454;
	b=lssc5nmzBQqFykA6YcqmwqFldQJDlOLjqFXOphwdQ5vX7tBq1ui8EnwFlkQWLHIe1xXzcN
	kH1hVcXWdbtlEwl7ouaVonb1SEGQJdss7apPnMKKg0jbJ7l5khThBNkscEQKWYC238ATCE
	Co86fZyU2XeYZ+XNwvfEqYd1l/PcB6I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796205454;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6qpyhpyAkXc4t+C5mu2WbmZiL9+Ke6rEys9wm6pJcwA=;
	b=3DSSbNTVc5hXjC5MZT55rLFssm635Wf3iUAifahwWtQ39GqoUgn4bfGHGfyKv7IhxOX9XZ
	SLTgzz8J4YKNENhDeQ/A8dQaLMQui+aToIE2y9yR1MHOYeU0YrC1rpUeO8qDZNEFnRf3cT
	Y3LKaSiuVqSVzwGkMvM0E1o+c8LWO8U=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=c0C6ePCi;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D731245026;
	Wed,  2 Dec 2026 09:57:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DAE31F000C1;
	Wed,  2 Dec 2026 09:57:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796205453;
	bh=6qpyhpyAkXc4t+C5mu2WbmZiL9+Ke6rEys9wm6pJcwA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=c0C6ePCi6lyGnKYFLc66K/tHcF4ytKlAi/jdeoIumcEoKA5Q2yqdQ0Cvza/Qn9qqy
	 /xnRq4+/MNrhYZGM1uWl1xoPhrvykUhr9EsYnyp1ItYYlYL2H9ID+KZIX07X0jiZe4
	 FUL4Tmts+9iyEYVXOmhr1FO0hoVAAaSvzimblMmmrAu1gpcD8z7sjvuxyoj5oOiO80
	 HfAq8EBEUFrKrZstjSabwNDUHUv0XJwm3uSDs8dlpkDuldZW5FVKYPLf1aW4h9aYM8
	 FIgOBbZN/+MeJcVTtU1uiMoSc/yFclSl5tU01Q5j82Fr/XWPyjLQ52QOUlAdSDIBFo
	 MX1ITeJsz/3sg==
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
Subject: [PATCH v11 11/23] dma-direct: Avoid redundant clearing of shared allocations
Date: Wed,  2 Dec 2026 15:24:34 +0530
Message-ID: <20261202095446.2029567-12-aneesh.kumar@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 8A48016000A
X-Stat-Signature: 5kwhwdc3cxx596z9qzhbzxf8zd7n195g
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796205454-102002
X-HE-Meta: U2FsdGVkX19v9evNU41epnPo4+D/LvpZ7RyeNNE4w9I8yWLYgzI9bF6TUIDT6ZFarhikBVPlHC7evUgAdOAxa6fSFlBEOuB+RZ7nel2d5SdD8Bp9QAyl060lIdHTQFcSaUi2kPk15EnEOc97OvihKpoGF3f6PpuEfJNhBO7Ae5ckVPY7dgn7xB367mmSrN+nJZK/EVG4po9yhYvXeVMWIFDmJ/WNFjgXZqxC1TFFk+YFCTzOaLpZ7XmQpaHHGaIv7QyhptJuFWJpWVU+iz+ks3nTjClYCryR2FEs5n9HCoGi81ZEc37+6KZYbW6xTL+1+HG6KCPBP4rN9KhKAtC7kvhIhK6/q6hIDo7uymSxgU+Ul9cV5AFG7JKOFbeC8AxOimtQnV7/Vfs/FHsBZG06PG5m+VlprC7kZvNS23L8ujgGfZ9KvFvcmBin+p7PucFVcl8kQ3ti22NQ8obBf2MF9c2x6tLunUF9qIeEiofECXmg0ZRShlGbo1qWLHJBUpAZ9OKLLTrx4e8I1rp9MUf+Kd5wgDfEdKM1BXJH9Wgj4LnkRuQgjOwbO1+OvwQKNvMq+0DqivOp/de5WOhbCxgqxaimS3hlKP8T98+0WBi8C1k9IN+uhvEa0SAgJtKV5zj98isObc1kOKiQRb2sE0D8cK6gOoPm2MfbdLsKeeQAJpSQIk4taBlgfpi1+uDM0ss/U9aJ8zx+K371BEPEVNA2OY+Q0i/RoE/1TnsKhFnIzrSczZ0H2Yl2HTZAKH97Uy0E3+O5AGYFsKqNSQvGDpRQxOSZ1DfWhmY0nJsgLcZqJU1hQnGN4AQW4wqO8M3UWpyDFqTM42exrStgCp/wISYyLczJQ/Uo0r1wrxyGvsYFNSfPGLimeEWwCSYI6VSgNhVCp6reQhTqYF1rxxlDiF3CGDDx+HEt1rpoMgvy8Acr7HI/4REL32jBGkJrG+PL+z9emEaZWkeY3B6Jb7p9/NV
 YlIpPFdd
 zzI3sgM1oHAZE8HsREw9L8vkAjybCwc92BvmQpth+3Es8O6cM/2PWi8M1BTAcU9o+tXgN4exX8oTwm1Z7m7grX76vNTVVRhXmT2cZ7kLkL2+8ty4jrJ80YBSNVRpjIFOMRB4v0jKfSE2/nO5J8vhZ6oKK6AWu8eVsjj6mtZqDeMPAPvrDqHVhfYvBs5UeGx2HgMw2vEnFJv5m9PRXR7re13dwPeh2zU+TMsOVygKml5uP3P4JuIQzq1ARfq60Oc6fMxgeljDEeDONTALKVlQmZMo9KV2Qp4Auu0Qg6v+Svuf5GIc8SckwjJc89ihi9o4ziL18Rl5MbugzC2MkKle/63zZfXxz/oFenXzsTuqBJXTXC115N9FICXNrvk6jPzHGPLr3EgV9jtCY7wGb8vfqiXUCnL2OiuW07xn6LRWGY/7kVZseQBKKXIJW/rhX6OIbA0M90EM9y5U1VIoBs/g//UG0xUcopH8TWVy6sjCg05OBNM5tCZvh8bAzGV8Tx4A+20KUu2CDJ660wLf8NuLYCebemw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A successful decryption transition now clears the shared allocation.
Avoid a second memset() on that path, while retaining explicit zeroing
for allocations that do not undergo a transition.

Keep the explicit clear after remapping for potentially highmem buffers.

Cc: Marek Szyprowski <m.szyprowski@samsung.com>
Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 kernel/dma/direct.c | 23 ++++++++++++++++-------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/kernel/dma/direct.c b/kernel/dma/direct.c
index 25e9a86835fd..4d05817d6245 100644
--- a/kernel/dma/direct.c
+++ b/kernel/dma/direct.c
@@ -229,7 +229,8 @@ void *dma_direct_alloc(struct device *dev, size_t size,
 	if (force_dma_unencrypted(dev))
 		attrs |= __DMA_ATTR_ALLOC_CC_SHARED;
 
-	if (attrs & __DMA_ATTR_ALLOC_CC_SHARED) {
+	mark_mem_decrypt = attrs & __DMA_ATTR_ALLOC_CC_SHARED;
+	if (mark_mem_decrypt) {
 		/*
 		 * Unencrypted/shared DMA requires a linear-mapped buffer
 		 * address to look up the PFN and set architecture-required PFN
@@ -237,7 +238,6 @@ void *dma_direct_alloc(struct device *dev, size_t size,
 		 * allocation.
 		 */
 		allow_highmem = false;
-		mark_mem_decrypt = true;
 	}
 
 	size = PAGE_ALIGN(size);
@@ -341,7 +341,9 @@ void *dma_direct_alloc(struct device *dev, size_t size,
 		cpu_addr = page_address(page);
 	}
 
-	memset(cpu_addr, 0, size);
+	/* Zero after remapping because the page may be in HighMem. */
+	if (!mark_mem_decrypt)
+		memset(cpu_addr, 0, size);
 
 	if (set_uncached) {
 		void *uncached_cpu_addr;
@@ -451,10 +453,13 @@ struct page *dma_direct_alloc_pages(struct device *dev, size_t size,
 	unsigned long attrs = 0;
 	struct page *page;
 	void *cpu_addr;
+	bool mark_mem_decrypt;
 
 	if (force_dma_unencrypted(dev))
 		attrs |= __DMA_ATTR_ALLOC_CC_SHARED;
 
+	mark_mem_decrypt = attrs & __DMA_ATTR_ALLOC_CC_SHARED;
+
 	if ((attrs & __DMA_ATTR_ALLOC_CC_SHARED) && dma_direct_use_pool(dev, gfp))
 		return dma_direct_alloc_from_pool(dev, size, dma_handle,
 						  &cpu_addr, gfp, attrs);
@@ -465,6 +470,7 @@ struct page *dma_direct_alloc_pages(struct device *dev, size_t size,
 			return NULL;
 
 		cpu_addr = page_address(page);
+		mark_mem_decrypt = false;
 		goto setup_page;
 	}
 
@@ -473,11 +479,14 @@ struct page *dma_direct_alloc_pages(struct device *dev, size_t size,
 		return NULL;
 
 	cpu_addr = page_address(page);
-	if ((attrs & __DMA_ATTR_ALLOC_CC_SHARED) &&
-	    dma_set_decrypted(dev, cpu_addr, size))
-		goto out_leak_pages;
 setup_page:
-	memset(cpu_addr, 0, size);
+	if (mark_mem_decrypt) {
+		if (dma_set_decrypted(dev, cpu_addr, size))
+			goto out_leak_pages;
+	} else {
+		memset(cpu_addr, 0, size);
+	}
+
 	*dma_handle = phys_to_dma_direct(dev, page_to_phys(page),
 					 attrs & __DMA_ATTR_ALLOC_CC_SHARED);
 	return page;
-- 
2.43.0


