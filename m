Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C0AF8606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 05:44:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WCdm0aI4
Received: by kanga.kvack.org (Postfix)
	id D63D26B05DA; Wed, 16 Dec 2026 00:44:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D35266B05DB; Wed, 16 Dec 2026 00:44:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C4B866B05DC; Wed, 16 Dec 2026 00:44:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id A34D26B05DA
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 00:44:08 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 0C7A440341
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:44:07 +0000 (UTC)
X-FDA: 85548755334.26.A5F3CBC
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id 5835514000B
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:44:05 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WCdm0aI4;
	spf=pass (imf23.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797399845;
	b=qGDMxrNvWVvU7m2Uw6RtG+eJecRiogMesec03P7azadzS7/gWB3T4UU9zKUL2H7/7iPyhH
	IZWpTtsd6CQm6q35a32IJoHrvjvnJZsSMgPYgXUsvP+drmLXFAOo7AeARfa60G8BdXgGJZ
	uBdlrIzvFJrd65il/zKlaBDhbQtIYCM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797399845;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Vnr3qfelvEKU9o9lwjnG/SKqQ0InlboLlk1CwDyCwTA=;
	b=CG5lv/QmUcThvuYVsSqKRnFlGQ5D2ltJ69YZyDYA9V1rFFnwSOlu3rvBY2E00oaiDRYJvy
	0My76XhRmc0Hvx+b5eKOC1cRyI/A1UJW8b1Lfb8XUm2V7A43IGjD3vezj60CERKrmCh2Xt
	sIx8DIHM5KFN2jTaoPhjF9EgX4nzN/o=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WCdm0aI4;
	spf=pass (imf23.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A5315403B1;
	Wed, 16 Dec 2026 05:44:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDA1F1F01565;
	Wed, 16 Dec 2026 05:43:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399844;
	bh=Vnr3qfelvEKU9o9lwjnG/SKqQ0InlboLlk1CwDyCwTA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WCdm0aI4praw+JJYb8lSiGSDVwplkZVNmcXIzP2kOYiVc3FBtljgCdJEm1WYw+0/v
	 GUoBWekPmiu3Lu38R6RdArj5DyaTybdx62ohk51thNSdQCBOHsVm2VMaY90YH7DVzM
	 IG10gR3Nnfu8NWHO9vH1Sg6MLNh7xB6hd+HUFhH+9xsenL9QYnNha5KAFX+a4RLFy3
	 3Kk/KW91ej/JG7fOLJ61qKs9XQzlpLvYZtToeIklqFHPdf83c8o5oPQARlU+PGjlQ4
	 PRUCQugYX8sbrdPefwwnJEbZvY5IQZu0hR8p9FM1KZZObGzLKigqPkPLC7xh9G7rj+
	 wX+UyZWgj0Abw==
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
Subject: [PATCH v12 23/37] dma-contiguous: Support allocations without a device
Date: Wed, 16 Dec 2026 11:07:53 +0530
Message-ID: <20261216053807.127524-24-aneesh.kumar@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216053807.127524-1-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 5835514000B
X-Stat-Signature: cby3gmy3i1dgsg9mm51i37sdaoaiwxi8
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797399845-115099
X-HE-Meta: U2FsdGVkX19RaexKQ7owKgFFzOUNG7fbgeuXHD6xICTBWknKlwBNTECL/20OPj64KdBt7gjh3AJM/jzWhgYSlJiSEr4NoF9VTWnA8OI6lSrdECcIU8sFEgtybPSSRL/v7xOIMnah5gJTCFDFtsTOumPd+HljnVN6ivLY9G6xNBFoL3CAlqZCWqfw4OyHaOsR3PNyKI16bJS2wF0vNaWlJpVHIvqmxu3w217fn0oL/nTd2OszX6BnBZ3GuR1sQWouKRPq9LldZa6wM9tfVCqHSOtxVhC76GLieMRJdFMhevQeGG4WyZQEVJY8s3JJhucSJvtz1CJx6i/7BQFAdqHxRVhWjaJIIC/jeG1uwFcs7DbN28QUUtuyZD20w92eAck6kpe80pvKYPaCZ6vMIY55OMkUAWkZc2neZy50q9YirmTTP9MN9VeIpyF/MSShRl6XfEh5O2NGwAo8alamNSYL2+R3HteBuODC7/RkJKbhzMddg9NlPpGd/zxiF9p1ZM4Q5nCnnbbXUfgfrSODdBEg9XAErmPOXcKT+mc0VAlvWbLlN7KNF5BROWirLuAxcXM/J2nIspUu1cbiY6VW9VB9lAff7OMY/YG8RgeXsgmG5GzFa6z9eSkYA7E7NmoZoWyPilkNaSCrIU6Dry0RBo5XzyWtbPnLDBrvO9MP6TxYq76oADPm7/tJcFHuwHBNQhgRAgGve/OZM9nnMAZ51OVs6t346oykTnLv9FpbMUdh8EKl7QOM52wXEruZWpR+GoJrb7G1PF/Xi5PLI4c0ujvQVCZwnbIEm5Bt3+G9iELHXKKqD1gKILjpC2sy6qXSgqIZh450+WJQyQjQZCla5JTyUVfqQimlMPLM54Y97N7LaQJV6zQiin6JGB1B0ujoh64S1E1jkB3kMQfFaRaXpuXodITsK704c+nhUySXz+jigwIjmdRe1Q42O2fvvH3cw6RtU2OiU3aDSddIzk3xrVq
 ApXF2Jq0
 BhRvywlIR05fdal1Z8J1p0WYsiHRY8bYzyKzrWYvmFGo1ei0XMbjUR9SjXWcOjkTjwsQpzC2ekLWazZVKlCHFNiESMH7wpMdmV+6kl/W/UaZWwb1wqFoipfIdANN3DXbw8zQiOfMo6YiDQ4gAVGfXUuaZRHUHI5FUDXslnAld2ACHOS6PDBy60Ig6q+LRp6dUGejFRsHoe2bVG+eqhJdNuv+n9b3+3GJF552dhDo+AIHv1zk5f33M4Yrwpvd9jIy8mFhdgGoOiCIAWiCl2/TkBZj/w6KIU/zdD4dZdJ0pqRDbPi05O61v9YncfEf/pOxScPkJC5+AxBgMIiRR6AUoOQx17BsbiNvk/4wHs++Rl1DpEfaXbdYecZtG0mNuFyYdvM6ZU6Z1ZJnVKEGrOC/O+onRjY5+nSivga64giMWpWnOFY/Hk+/ihj/+LFDnq/bRrY9VkQ4uoqrDGh3/WYRjSRXS7eNaRUS7YOjYaeIDaxa3etzalggCN+hnHw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Allow NULL devices in dma_alloc_contiguous() and dma_free_contiguous().
Use NUMA_NO_NODE when no device is supplied and skip device-specific CMA
access. This prepares the shared CMA helpers for atomic-pool use.

Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 kernel/dma/contiguous.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/kernel/dma/contiguous.c b/kernel/dma/contiguous.c
index f879878c7a8b..1ef120027055 100644
--- a/kernel/dma/contiguous.c
+++ b/kernel/dma/contiguous.c
@@ -425,7 +425,10 @@ static struct page *__dma_alloc_contiguous(struct device *dev, size_t size,
 	unsigned int required_align = 0;
 	unsigned int align = get_order(size);
 #ifdef CONFIG_DMA_NUMA_CMA
-	int nid = dev_to_node(dev);
+	int nid = NUMA_NO_NODE;
+
+	if (dev)
+		nid = dev_to_node(dev);
 #endif
 
 	/* CMA can be used only in the context which permits sleeping */
@@ -439,7 +442,7 @@ static struct page *__dma_alloc_contiguous(struct device *dev, size_t size,
 		return NULL;
 
 	align = min(max(align, required_align), CONFIG_CMA_ALIGNMENT);
-	if (dev->cma_area)
+	if (dev && dev->cma_area)
 		return cma_alloc_aligned(dev->cma_area, size, gfp, align);
 
 	if (size <= PAGE_SIZE)
@@ -509,7 +512,7 @@ void dma_free_contiguous(struct device *dev, struct page *page, size_t size,
 	unsigned int count = PAGE_ALIGN(size) >> PAGE_SHIFT;
 
 	/* if dev has its own cma, free page from there */
-	if (dev->cma_area) {
+	if (dev && dev->cma_area) {
 		if (cma_release(dev->cma_area, page, count))
 			return;
 	} else {
-- 
2.43.0


