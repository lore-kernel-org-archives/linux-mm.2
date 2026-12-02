Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 40D5E606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 09:59:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JDIAwJgT
Received: by kanga.kvack.org (Postfix)
	id 55DB06B068A; Wed,  2 Dec 2026 04:59:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 535D46B068B; Wed,  2 Dec 2026 04:59:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 44BA46B068C; Wed,  2 Dec 2026 04:59:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 286886B068A
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:59:57 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id B6692140247
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:59:56 +0000 (UTC)
X-FDA: 85498596792.05.BCC30D5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id 0B38318000C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:59:54 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JDIAwJgT;
	spf=pass (imf16.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796205595;
	b=rm1LGitcahIoG4N2uGn7WmjA0sjqRx4/0bUgA21zyuaYttHzqEzlAvswTDns1BGuw3/qFh
	+KdVszv1m/43DADm4iw9VYRTKliPC0SlznugXL3jRmQH4hiV5RXMtIi22+Q1Xxh67TQ3wh
	/QjXQfcI6+InQjjuN9InSuf9yNN2pHw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796205595;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=k8HH9ZNjz6kStFgt8PML2HQeRAOX/M+rRAvyrDv9+Cg=;
	b=bPlpbXToOKHy6NmBhF+fAETRI6sDRJoIqfcm3NOrzFQOfHMGjN+5hPIzkEih5lk3CUExsA
	4m+aBJ0pi+M4AeW2RdVpLuW3ta5TkOoA8X6jeJjqWIY2bpDiPB4zN7Qvp3D+I6E948jZw9
	BjZYd+j9Ux/9lk19ARkdPjkmYu8bxcU=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JDIAwJgT;
	spf=pass (imf16.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5FB0F45092;
	Wed,  2 Dec 2026 09:59:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1FA481F00926;
	Wed,  2 Dec 2026 09:59:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796205594;
	bh=k8HH9ZNjz6kStFgt8PML2HQeRAOX/M+rRAvyrDv9+Cg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JDIAwJgTlz89a/wB/Lz+qneKRvLpK5nzvqZCTyrzYBEx2KaUoHXj9ho/8r1G/gGqa
	 CCboNRN7PXXbZT21nzehmBLXdsLu34AnoEjt6edKeBdvB/SeXkdkKGikZ3SVw8Gnbm
	 kddfiCyMytBA+2tLK/i/XUujvopnqt18P+zPns4r/GGs9xk5mXJgSQXjLIDd8gZrA0
	 izV00qbtgpVUNsyyOFsyG/UXnab9fB7UZFELEUwYz0fI1yR1eQMmUBk4GLPT2VU2UU
	 nDV0zJ3OtDnYl1ZOeE3moSJj4HIhEHWn7kFd1H3DV4pZiDb4GNsuHhSIkAv7xa13qm
	 UpZDpQYUWYzrg==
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
Subject: [PATCH v11 21/23] dma-buf: system_heap: Limit scatterlist entries to the buffer size
Date: Wed,  2 Dec 2026 15:24:44 +0530
Message-ID: <20261202095446.2029567-22-aneesh.kumar@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 0B38318000C
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: oicd5gjwd4eqsq6cwac61bjdthsxbkcw
X-HE-Tag: 1796205594-554136
X-HE-Meta: U2FsdGVkX1+A5i6CwdwhrZCnddQ+7gecBba991OnshTz8uFMd0tJLv3ZarHGJlaG8IClQFswM9VJrep8uDEXMJl7u4GZy0uhAMtLO3ttlEyiT2CslH5MrQvGxElJNyEr/XbNrSsGZxC3XL8KhTcNG1KTRMiqYhE1L8+lujwV2d9XSIMHm4QVv1Dl55Yx4xFJiRPsIw08tZgtHtuD+hJ8Fgqc9QLHENIKLcfZG80pt4SIEVCCrkkAF+dWBVdr615uLx1wa+tPocz4wfWyp6prC50A0EtTaQuYE0LaNAFNyA3Gj/r66lBtSRBUoHG3Js98hEYbNQaKuLvdbczRLT7GuCH9UJnlGCV4bmWZsv+0OEhnR3I72ptufo7LcN0qDjOcjrE5woQjOXoFQuBVFniBayVh884RkTNNFUXBdLgtjnvcduc5upbKubidzrRfCPJzvySuLGqLUEATWxARPB2xKVVTbnP5Xik4mImtzvvVw0NhSiuknyKafDZjPBd2pv/7J8e4deo6I9ewqRPXlreLSBNsYlwyG1XwZPT+A2Lp5KW3c1sWO917c95/ydfddrRwJ7opFRj/d2Z8FE05/2sU5QnPMPPZwVO+8JVNB3eKzglNMr840Jg9lk7bWDNFYUaxVVT8uGDDczmGqlXjOtqFykwIz6ZzbrRnr6BYSCuHRsZtOkDzIemBJzVkCXPk4kXKplolUHT6fhq7WccWFDWGLOF89ILmvOtKpexZRyDbAaTGEGzsRAjZEENz6FOrgdnEC3VKqHM2qbXoNhBfvZkXYjN864NuGaXRgsPZ1UXQupSfDXeR9FIe1bvaoY8TGjEpNp5hWNBDxmpjw3kPg0oh1OkT5WOHxfqVJwnEdsfBZBIexFivhGuxrrFJAdGiW1BI5XgLMIsdwgGDcRA56xdeAFPFPEjyv/RTFi7GbxYpZMmwFYwLdyN1c/t8aIbyrbt0pIxLtKxj2/NPQqp6Lot
 JHfkNQae
 5XZivCwHBes6gOqXVHy0Z8XmxNIgrZ8R6zXkX0962LdOS8YkhA1PYxKUxr8FdU6FhYds5tBUBjHAlnjjvVxFNIWfAXV1BUHyyqwr4ASESMqzsP9W+Bk8NBwpUqqelY0reAVgBsWyio7nVKWi8AaIkCE+5XRryO3nFvn1m2C6ED0NPzyWgbRTeYKUiWuWI5cU78/oADdCMQjGi2Vq6EPVJcNGoGNj69fBW3hTJhVQ5ivsOFmbvix1zxdrBBk3qSfKrMDFJ5WzWPDYGuxmh44H7c0JMn1ZzGf0Pzl9HULnFauxgvAdvbvwDqGVrqKhabrPo5FhV88CwkDog09kgjeThn6Fb2I0gucu1YuddhiwLKG0Lt/1Iyd9saQV2r6tVhGLxsQbRIcz6F5PuxrM2IW3W4CbXYVhFdXX3CEV5qJSf0CzCGFtOdgOfe+AF2YZezJrLwH85a9ndYU3tFjpb6Ef1WBMlqLqpebQnaCOtBltC0kZSyewkzfvvjGesnxhLj29Y+cIJVSjNdGvb6osQQ5/2dF88QidauCpW13vxRmaZPUzFO48iKiiTNemStbOM1TulSys6d0+uLgcnOOhrqoLA8GmX30rkBYe7ohRz0G3khYuTOr4eHGB1tZUCNpj7ElR6OxrluR0c6CnW3bc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The system heap currently allocates each backing page no larger than the
remaining dma-buf length. It can therefore use the complete
compound-page size for every scatterlist entry while keeping the total
length equal to the buffer size.

Shared backing allocations may need to be rounded up to an architecture
shared granule size. A backing allocation can then be larger than the
remaining buffer length. Describing the complete allocation in the
scatterlist would incorrectly expose the rounded tail to scatterlist
consumers as part of the dma-buf.

Track the remaining buffer length while constructing the scatterlist and
limit each entry to the smaller of the compound-page size and the
remaining length. The complete backing allocation remains owned by the
heap and is still released normally.

This does not change behavior with the current allocation policy, but
prepares the heap for shared-granule-sized backing allocations.

Cc: Sumit Semwal <sumit.semwal@linaro.org>
Cc: "T.J. Mercier" <tjmercier@google.com>
Cc: "Christian König" <christian.koenig@amd.com>
Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 drivers/dma-buf/heaps/system_heap.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/dma-buf/heaps/system_heap.c b/drivers/dma-buf/heaps/system_heap.c
index c8959eadc71d..b5b8cdf65f23 100644
--- a/drivers/dma-buf/heaps/system_heap.c
+++ b/drivers/dma-buf/heaps/system_heap.c
@@ -406,6 +406,7 @@ static struct dma_buf *system_heap_allocate(struct dma_heap *heap,
 	struct system_heap_buffer *buffer;
 	DEFINE_DMA_BUF_EXPORT_INFO(exp_info);
 	unsigned long size_remaining = len;
+	unsigned long sg_remaining = len;
 	unsigned int max_order = orders[0];
 	struct system_heap_priv *priv = dma_heap_get_drvdata(heap);
 	bool cc_shared = priv->cc_shared;
@@ -454,7 +455,11 @@ static struct dma_buf *system_heap_allocate(struct dma_heap *heap,
 
 	sg = table->sgl;
 	list_for_each_entry_safe(page, tmp_page, &pages, lru) {
-		sg_set_page(sg, page, page_size(page), 0);
+		unsigned long sg_len;
+
+		sg_len = min_t(unsigned long, page_size(page), sg_remaining);
+		sg_set_page(sg, page, sg_len, 0);
+		sg_remaining -= sg_len;
 		sg = sg_next(sg);
 		list_del(&page->lru);
 	}
-- 
2.43.0


