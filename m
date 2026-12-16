Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 19E4C606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 05:41:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nKO8JDLo
Received: by kanga.kvack.org (Postfix)
	id 1BFEB6B05CB; Wed, 16 Dec 2026 00:41:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 171AD6B05CC; Wed, 16 Dec 2026 00:41:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 038CA6B05CD; Wed, 16 Dec 2026 00:41:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C5D7F6B05CB
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 00:41:56 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 5E110A81E8
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:41:56 +0000 (UTC)
X-FDA: 85548749832.06.64B4B72
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf01.hostedemail.com (Postfix) with ESMTP id BA5F440009
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:41:54 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nKO8JDLo;
	spf=pass (imf01.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797399714;
	b=FPYsp0qUW0Xk4ZCkgZ8xkLyZ1QCuhyH7Y168iMCI1uqQR+L6Gbwl15wrUuWhFQSedGLmuU
	htI5YaeQk1121lzMHI6Sk/x47sbVYldIYkL4ziGIkjeSfm1PX6aP6/lhfRo4LyVhIykjeo
	rBh2JnPGh1MSLsnFrBLqMzTVmqNdMtk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797399714;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+Uo7VXX8uf+aXhZp6lDo9ukFFd0ZKh1vhY/i1Jy1umw=;
	b=cGLCgP5myrZwovvui10d60T1wiiZwUxwrQhzlZYFjsSQkCBeSY9tdsLrWUNu7zTBXhvWs5
	lYVt9gbZYle9UvF8obm6DGpabc0Km8fWQlOTiBCZvNU1CfZUhn6IT/pJbRYliK7cjDFNNm
	1lvIPS4IU5cjCT9/D1Xe7m57Sr+Pvd4=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nKO8JDLo;
	spf=pass (imf01.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 307FC60D16;
	Wed, 16 Dec 2026 05:41:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C7E51F0156B;
	Wed, 16 Dec 2026 05:41:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399713;
	bh=+Uo7VXX8uf+aXhZp6lDo9ukFFd0ZKh1vhY/i1Jy1umw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nKO8JDLovT3tQ8KuYqvks85wltpYEUmDrsF54I9QUG3bce8AfiLpqkdJy1yOnYmFv
	 uELasz6UXj/FTG3WS3b8IgH0BRWV5j5Wief/PtRsW6WjAOeQTYxiz87zhccdkNcrxJ
	 XRHUkSeJB6XpvT2HPG8kl02wZqU/9QXIoNzlt0goviegkT1ReyKDnSp5gMSShCaHgH
	 vXDYzuI+TMXZ4F0hfz90w6rulQ6q6ufFij2ZB5wZtjzvfGijP4mWG3vxG0idOTrk+j
	 qxk9Tf9pIEh5QF+DE4v0pKqha63pzM+BpPCKSmC1+umtiGbJHgNFNhYMvVQGkZkikv
	 xCfzilSaElOIQ==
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
Subject: [PATCH v12 14/37] drivers: hv: Allocate shared VMBus chunks with alloc_cc_shared_node
Date: Wed, 16 Dec 2026 11:07:44 +0530
Message-ID: <20261216053807.127524-15-aneesh.kumar@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216053807.127524-1-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: BA5F440009
X-Rspam-User:
X-Stat-Signature: jaccrwak7oodi1o7nwgqsjgdm6bxsh8d
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797399714-377643
X-HE-Meta: U2FsdGVkX1/k6Ssjl4mKIjq2ms6Q2oWe7EbtFGuk5nuDHGEUIQSUy5N51NXPv820ySsNWSnqprChyX13ZVjxwrZv0T6QAVnzvjZS1TTH+UEWkwIckJdI9Kl2uQOfenq0vTmaFXnN38QDKjnCABEz6egvu/z+fybLTnsMEtrMv+9fPP0V4ZIfDImU3kn1TWg1kEyDYZuOqt3aeG5dOLP1cB5sMfeEmSyCk2fm9dFeDWg3lQ8ADf6o+BU7t3mh4RWx1XH7oi3vZk20teXWPtYDzc5m7VvynTVgMki4FhskC84eVctg8uiOnl/gZO+8cpYb8sMnEgKb46EK51w2JSluSMt/OSEE37G4XbbGxBg5aexJkPo4D6FiL87H9DUyAzRGpfSA8Hm2WAYqmyB9qXBR5Pk98j0zLhKvqoC9qwXwILApEd0ghrcLtq2mLyHx7I+Su9Jtkq9zA7q2ki6hYptmJB1kTGaEQ62oRKLrs1xk6ab1/ephSUCKKkmYlyfORCo7ajKcDSdo8X2dZEGE0R5XAWXPRwYZ7bCkFQpcMFup3eE9G+ftvkz5P/6rXRaAafdR1sS8Ht5CJUmlZ/YRo0SFrKRwjf1L+MY5aS6OmIxIbrzsDFN+inK0/yL8G4iuuerb8q4By96qf/qPg4HeGE4IZ2u+3Gz9TZMPK0sOtqRCDpOcns1ANNifwnImDCT+FIUJxJ/6Txglc9a1ZQsh5f7PN7Zhgg01XSUCF0cIjQ/WqsLe7xj0vf/xeTdMRzc8aZ3v+FeEZ7a8J4l528f1SHyc+xwNeqLoxqqNsdABfP9cFiRrEQ2WZ4ezN8CVptzS/NEKA6KpeDd2/eZ5tcKfdD7LpiXKc66Rj8q0uYgyJuDqS1j+J7W1mSU+9tqouehMmpv32bIJql92HApMUVuYIAWbY5DS31riIq7A5f0CUWC3HyfXAFeYAgQ/3kTGmYjF1FdhCwzgovm9VbUeOsOcC0K
 DhiUui4u
 CE9uCmfgXqvtW0dX2d7LO0Uo+WZF+HThhggRpuIARFkQuzwKZy/4vTClxYrUVrskVVSHXIJdt3mucyueGubtRjlm3UkROvQvSKFkZNiDa+E6tPX4nFfJJrsXGf/r14hd9mRqullOzfHHuYyXe4gVQX3W4tz9FYDfnYfk6N8NJMhWyRFPcFReXO5ymKwvbip/Uq3MyJuPsN9bQOYTTLEjPRwlaFP99lC2AW8M+n60uQ5duwStxbrvgoZtXuSMcqrzaIcBQeDobO+Ue3CbkGZyXjsby53HDRx/dLYeim/f4uiWm/Dud68v6NmqJc4CtREt1IJlPkOC66YlBA2ZM8Jlyko9eP7zipVLV6cny4SnmOcFVrhl+S15UmytmR0dpO0BXHPpPND2HPNreT6NgqPNVmyajWza0k6qbCOxI+TnS/6av2+nMzrl7sqs5FuoaAfFz696IXq9yGspF4/AhdDfboGI7KXeOYyJtcyBMjiGW/dVGX0J1G6C8NeCw2qQhD0v2kZpp
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use alloc_cc_shared_node() for VMBus chunks that need sharing,
preserving NUMA placement and the fallback to smaller requested orders.
Release each complete allocation with free_cc_shared() after removing
the vmap. Keep vzalloc() for buffers that do not require decryption.

Map only the requested pages from each chunk. If the sharing granule
requires a larger allocation, retain the unused pages.

Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 drivers/hv/channel.c | 44 +++++++++++++-------------------------------
 1 file changed, 13 insertions(+), 31 deletions(-)

diff --git a/drivers/hv/channel.c b/drivers/hv/channel.c
index 997e78182f8d..9f93cfeb17b9 100644
--- a/drivers/hv/channel.c
+++ b/drivers/hv/channel.c
@@ -8,6 +8,7 @@
  */
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 
+#include <linux/cc_shared.h>
 #include <linux/kernel.h>
 #include <linux/sched.h>
 #include <linux/wait.h>
@@ -634,15 +635,8 @@ void vmbus_free_buffer(void *addr, struct page **chunks, u32 chunk_cnt)
 
 	vunmap(addr);
 
-	for (i = 0; i < chunk_cnt; i++) {
-		unsigned long vaddr =
-			(unsigned long)page_address(chunks[i]);
-		unsigned int order = folio_order(page_folio(chunks[i]));
-
-		if (set_memory_encrypted(vaddr, 1U << order))
-			continue;
-		__free_pages(chunks[i], order);
-	}
+	for (i = 0; i < chunk_cnt; i++)
+		free_cc_shared(page_address(chunks[i]));
 
 	kvfree(chunks);
 }
@@ -661,9 +655,9 @@ EXPORT_SYMBOL_GPL(vmbus_free_buffer);
  *
  * Buffers requiring decryption are allocated as a series of
  * physically-contiguous chunks, starting at MAX_PAGE_ORDER and falling back to
- * smaller orders on allocation failure. Each chunk is transitioned to
- * host-visible via set_memory_decrypted() on its direct-map address, then all
- * chunks are combined into a virtually-contiguous range via vmap().
+ * smaller orders on allocation failure. alloc_cc_shared_node() makes each
+ * chunk host-visible and zeroes it, then the requested pages are combined
+ * into a virtually-contiguous range via vmap().
  *
  * Return: the buffer's virtual address, or NULL on failure.
  */
@@ -681,7 +675,6 @@ void *vmbus_alloc_buffer(struct vmbus_channel *channel,
 	u32 chunk_cnt = 0;
 	void *addr;
 	u32 i;
-	int ret;
 
 	*chunks_out = NULL;
 	*chunk_cnt_out = 0;
@@ -704,6 +697,7 @@ void *vmbus_alloc_buffer(struct vmbus_channel *channel,
 
 	while (remaining) {
 		struct page *page;
+		void *chunk;
 		gfp_t gfp;
 
 		order = min(order, ilog2(remaining));
@@ -712,30 +706,20 @@ void *vmbus_alloc_buffer(struct vmbus_channel *channel,
 		 * Use __GFP_NORETRY | __GFP_NOWARN to avoid OOM-killing,
 		 * but try harder at order 0 since that is the final
 		 * fallback.
-		 * __GFP_COMP stores order information in the page folio.
 		 */
-		gfp = GFP_KERNEL | __GFP_ZERO;
+		gfp = GFP_KERNEL;
 		if (order)
-			gfp |= __GFP_COMP | __GFP_NORETRY | __GFP_NOWARN;
+			gfp |= __GFP_NORETRY | __GFP_NOWARN;
 
-		page = alloc_pages_node(cpu_to_node(channel->target_cpu),
-					gfp, order);
-		if (!page) {
+		chunk = alloc_cc_shared_node(cpu_to_node(channel->target_cpu),
+					     gfp, PAGE_SIZE << order);
+		if (!chunk) {
 			if (!order--)
 				goto err;
 			continue;
 		}
 
-		ret = set_memory_decrypted((unsigned long)page_address(page),
-					   1U << order);
-		if (ret) {
-			/*
-			 * set_memory_decrypted() failed; the page state is
-			 * unknown so it must be leaked rather than freed.
-			 */
-			goto err;
-		}
-
+		page = virt_to_page(chunk);
 		chunks[chunk_cnt++] = page;
 
 		for (i = 0; i < (1U << order); i++)
@@ -748,8 +732,6 @@ void *vmbus_alloc_buffer(struct vmbus_channel *channel,
 	if (!addr)
 		goto err;
 
-	memset(addr, 0, nr_pages << PAGE_SHIFT);
-
 	kvfree(pages);
 	*chunks_out = chunks;
 	*chunk_cnt_out = chunk_cnt;
-- 
2.43.0


