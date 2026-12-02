Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8389C606A32A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 10:00:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ih4yfaJp
Received: by kanga.kvack.org (Postfix)
	id 97CB16B0639; Wed,  2 Dec 2026 05:00:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 92E006B063E; Wed,  2 Dec 2026 05:00:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7F5D26B0641; Wed,  2 Dec 2026 05:00:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 33AAD6B0639
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 05:00:17 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id AE4CB1C29F6
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:00:11 +0000 (UTC)
X-FDA: 85498597422.21.8EAA9D8
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id E17C0A000E
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:00:09 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ih4yfaJp;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796205610;
	b=u4OUnmi3p0xMn2nDIhKlR5fJ/jsrb9/e+0pb9myd+7ZHq8l3UfVlwjrQkL1UenAONTsfiz
	IybZB3ZvgxxzlFynMmsbsn1fJNiSxncfKAquDPgl8v1fzpqepbdSNg9tHaRZlBgHEN9p8d
	tvumK3mTJ3I6Wn+Z7wUFavXENzbIZdQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796205610;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KJnprwTNgLM8frs9YbRO9rJVZNNd9J7olyHjpIm6eP4=;
	b=2HRGGBB0u1eDqBZx/XSSlcwo26bvDRNJWzxtNd24QukC9GO82CpjC+QvfmA1NTE5een0TF
	ajVOSFZZHv8wRPQgPLLRft2Kuuz8d1ydQojYvb/7rVZSHixmUjlFrp8exFjkPO6C/OcQau
	lJn70HbnBdv7zMPz3D0BxFKqpZJCro4=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ih4yfaJp;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3E8FE4193B;
	Wed,  2 Dec 2026 10:00:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A8321F00919;
	Wed,  2 Dec 2026 09:59:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796205609;
	bh=KJnprwTNgLM8frs9YbRO9rJVZNNd9J7olyHjpIm6eP4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ih4yfaJp5q8zCaUst7PU+pdh281gxolT7Q5/dHQgLWQXXIuLRGf/14roHuWtLRyzy
	 UfYfiiw33jrj/Z7X142vWsK8bCfDQModdmkEEgah+W7qabRSDllIaLsJOwOUd1LeQ4
	 TliMDWtETtT15uuccmDTLpKwWwkwHqK2ccjxrYe5/FgS5AyvdlG6fF8Zcky8zOI/hW
	 6X/01A6WOK9s0CUnmYKKtCTJgexjz8nZmLs8JvSPhvN2/gywLkuIWCeYMOu3IAWDIN
	 toYtY/ndhPCCbr2tNJlOU1Qcmdz+nuCcdyd47AD/EIXX/6eyZ+vQGVuLre2RVEHOUn
	 nyqdlqGuGpZbA==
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
Subject: [PATCH v11 22/23] dma-buf: system_heap: Allocate shared buffers using CoCo shared memory allocator
Date: Wed,  2 Dec 2026 15:24:45 +0530
Message-ID: <20261202095446.2029567-23-aneesh.kumar@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 95gpriaf5x5xntuhcfyomea39ddp8p7a
X-Rspamd-Queue-Id: E17C0A000E
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796205609-462690
X-HE-Meta: U2FsdGVkX18lln5z7h929F6qmgCb8Pp4csRWFNoTyoLNqEX/laockPCYc+/i42TIN+/i8uQSJMu5AjS5NtelC2Lbr3CVdRMiadmAFA3z79Livv6uN4ZNVejys+vsfhJGeVE+2qL1pmakXJ/igSlzb+zz5PnCy3C0JvpR+8RI/PZhfB1OlDgFYC+YU0TKDCnU9mGqiyMKS9ml6/JDEC/lIBOP64ThRN1sUrethUPT7zki4QiiDZDQZ6wYkGOXoxHeLUsLGbcTujHcC8/uQk5Y41iQiucdAictcd1lxj02JP0e7t/t0AAH2QNFereKaa7K2rv1Z3/oduQVZ+fIfZ9r03M+VUsXwgakS/cSDWeb27rwu3Rlw/UULdQyW+1I9YX0ogsSFQUsXFf4qsMldD0vgrf8QzxteLa5ZLx4fIGpeUV1Ki3YUik+wX65DByllNCXdeado0uiVM2Bh0JIinXYF1OUX1aMYSX8rgqQmnn6cpK2k8F4xjW7L9m68vSnVQyhoXOSwv4/HbwlbIsICU9dZC3VWPmWlGoagRa3ixmpWAyth8jOD65Vvu7QHHcwsxRODnrLhRxIH6fh/iTFQNnNFcjKdyNxVY1kmdbH6cgSWcIljXgW1xhwhiHLbrJbgGgUvsSmu1naOD2QlFKLlPQ3uujoEp89GYl094i41aNmT3/rXskFL4ZZLbidYNYB4TNg5R6IQJk3NxwH+9CxhfUYGsIk8oIOtglD7FKzxCN4k9bjtb9c1SstZNXnT8hH3YnsQ21aE4a1ENRORKmVhvUKm3K4k8d5aBiUH90wu79UH8lvpfgljj2TARmrzdFC/l6i3kIMCBxY3XQO/sA3XrDAHMxo43vo0jtfqHbjoiTrufcV6dDV+U7LklksxdHTDAJ3j6HpVWoEUq35bew4Ex1EAlHvHOU2vFDIltC32le6bZZVQFx/ezVXR9fY+B5t+/htjo/MwPpgtfCyLTGtRK9
 V3G/eZbl
 ValG7GNnnk7PmQmGMetlw0gR7etLRtzp4fDB0bUkSLwofP8BrbSxd/p9pl2sY08jWEyLdH1NKp6rTUEibOTYkxosjniCS9yv7zc5CrY2zAz9PjZSZtzexdb8yPNOjZForwX36IIMvrLj3GPzS6nlPXI0lf7iMWSaJuO8fD9hua0wLJVbgLaC9AwpMBR/57fk7D3wamig3zO2OQZKovDPab+6HgdXKsEtbfG3hUe4gR2zagOnI+Q0rNaVC5ObKVt2XhIcRPe2pUQ4E5/wijH6itCFkFXQ3Ef7uEu91THHOWNBGed7He8sZg4x87ApVMWZOSTnxcr4FrBI7MmneBnEKllkZ1TqDjo55zm22ClWCF5ZVRAhzNVZSXbiQ+Oi9q/nilhRNyt9DM+0201Qy4TbbFCBIn/xuxX7hKKnb+rnYg1+KZaEwKJbQQTRHuyxidAK1xbtro0pp3x4YgL2MLzoc+Uayu7eCR3efunvZWH1SBUbohH7sT+sDrHuajpK0UKo9Z3UnUFVpRaGrkH0tjnoMsmqBSIJmlk3cbpbTWl5a5Yfel1S72GgJs11VZhh8lP+tvIwB/YNd4Xkzh3pEY/mvNd3MaN7lNNxEm+ofojS7C4surY3Ed+LKh5hbMxaDCsI4jd2UQHwrp8NUKsw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The system_cc_shared heap currently allocates its backing pages using
the normal system-heap order policy and changes each resulting compound
page to shared state. This does not accommodate architectures whose
sharing granule is larger than PAGE_SIZE: smaller allocations do not
meet the size and alignment requirements for an independent transition.

Use the common CoCo shared-memory allocator for backing allocation of
the shared heap. Preserve the existing preferred-order search and its
GFP policy: each candidate order is passed to the common allocator as a
byte request, and that allocator rounds it up when the architecture
shared granule is larger.

Calculate a rounded internal backing length but retain the original
length in dma_buf::size. The preceding scatterlist-length change ensures
that the rounded tail is not included in DMA mappings or other
operations. This permits a 4 KiB request on a 64 KiB shared-granule
system without exposing the extra 60 KiB to an importer.

Cc: Sumit Semwal <sumit.semwal@linaro.org>
Cc: "T.J. Mercier" <tjmercier@google.com>
Cc: "Christian König" <christian.koenig@amd.com>
Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 drivers/dma-buf/heaps/system_heap.c | 118 ++++++++++++----------------
 1 file changed, 51 insertions(+), 67 deletions(-)

diff --git a/drivers/dma-buf/heaps/system_heap.c b/drivers/dma-buf/heaps/system_heap.c
index b5b8cdf65f23..db88b36cd1fd 100644
--- a/drivers/dma-buf/heaps/system_heap.c
+++ b/drivers/dma-buf/heaps/system_heap.c
@@ -11,14 +11,13 @@
  */
 
 #include <linux/cc_platform.h>
+#include <linux/cc_shared.h>
 #include <linux/dma-buf.h>
 #include <linux/dma-mapping.h>
 #include <linux/dma-heap.h>
 #include <linux/err.h>
 #include <linux/highmem.h>
-#include <linux/mem_encrypt.h>
 #include <linux/mm.h>
-#include <linux/set_memory.h>
 #include <linux/module.h>
 #include <linux/pgtable.h>
 #include <linux/scatterlist.h>
@@ -65,34 +64,6 @@ static gfp_t order_flags[] = {HIGH_ORDER_GFP, HIGH_ORDER_GFP, LOW_ORDER_GFP};
 static const unsigned int orders[] = {8, 4, 0};
 #define NUM_ORDERS ARRAY_SIZE(orders)
 
-static int system_heap_set_page_decrypted(struct page *page)
-{
-	unsigned long addr = (unsigned long)page_address(page);
-	unsigned int nr_pages = 1 << compound_order(page);
-	int ret;
-
-	ret = set_memory_decrypted(addr, nr_pages);
-	if (ret)
-		pr_warn_ratelimited("dma-buf system heap: failed to decrypt page at %p\n",
-				    page_address(page));
-
-	return ret;
-}
-
-static int system_heap_set_page_encrypted(struct page *page)
-{
-	unsigned long addr = (unsigned long)page_address(page);
-	unsigned int nr_pages = 1 << compound_order(page);
-	int ret;
-
-	ret = set_memory_encrypted(addr, nr_pages);
-	if (ret)
-		pr_warn_ratelimited("dma-buf system heap: failed to re-encrypt page at %p, leaking memory\n",
-				    page_address(page));
-
-	return ret;
-}
-
 static int dup_sg_table(struct sg_table *from, struct sg_table *to)
 {
 	struct scatterlist *sg, *new_sg;
@@ -337,6 +308,14 @@ static void system_heap_vunmap(struct dma_buf *dmabuf, struct iosys_map *map)
 	iosys_map_clear(map);
 }
 
+static void system_heap_free_page(struct page *page, bool cc_shared)
+{
+	if (cc_shared)
+		free_cc_shared(page_address(page));
+	else
+		__free_pages(page, compound_order(page));
+}
+
 static void system_heap_dma_buf_release(struct dma_buf *dmabuf)
 {
 	struct system_heap_buffer *buffer = dmabuf->priv;
@@ -345,19 +324,8 @@ static void system_heap_dma_buf_release(struct dma_buf *dmabuf)
 	int i;
 
 	table = &buffer->sg_table;
-	for_each_sgtable_sg(table, sg, i) {
-		struct page *page = sg_page(sg);
-
-		/*
-		 * Intentionally leak pages that cannot be re-encrypted
-		 * to prevent shared memory from being reused.
-		 */
-		if (cc_shared_buffer(buffer) &&
-		    system_heap_set_page_encrypted(page))
-			continue;
-
-		__free_pages(page, compound_order(page));
-	}
+	for_each_sgtable_sg(table, sg, i)
+		system_heap_free_page(sg_page(sg), cc_shared_buffer(buffer));
 	sg_free_table(table);
 	kfree(buffer);
 }
@@ -375,8 +343,23 @@ static const struct dma_buf_ops system_heap_buf_ops = {
 	.release = system_heap_dma_buf_release,
 };
 
+static struct page *system_heap_alloc_order(unsigned int order,
+	     gfp_t flags, bool cc_shared)
+{
+	void *addr;
+
+	if (!cc_shared)
+		return alloc_pages(flags, order);
+
+	addr = alloc_cc_shared(flags, PAGE_SIZE << order);
+	if (!addr)
+		return NULL;
+
+	return virt_to_page(addr);
+}
+
 static struct page *alloc_largest_available(unsigned long size,
-					    unsigned int max_order)
+		unsigned int max_order, bool cc_shared)
 {
 	struct page *page;
 	int i;
@@ -390,7 +373,14 @@ static struct page *alloc_largest_available(unsigned long size,
 		flags = order_flags[i];
 		if (mem_accounting)
 			flags |= __GFP_ACCOUNT;
-		page = alloc_pages(flags, orders[i]);
+
+		/*
+		 * Sharing-granule rounding in system_heap_alloc_order() may
+		 * produce the same allocation order as an earlier attempt.
+		 * Still try again: the final fallback allows reclaim and
+		 * does not set __GFP_NORETRY.
+		 */
+		page = system_heap_alloc_order(orders[i], flags, cc_shared);
 		if (!page)
 			continue;
 		return page;
@@ -405,6 +395,7 @@ static struct dma_buf *system_heap_allocate(struct dma_heap *heap,
 {
 	struct system_heap_buffer *buffer;
 	DEFINE_DMA_BUF_EXPORT_INFO(exp_info);
+	size_t shared_size;
 	unsigned long size_remaining = len;
 	unsigned long sg_remaining = len;
 	unsigned int max_order = orders[0];
@@ -417,6 +408,16 @@ static struct dma_buf *system_heap_allocate(struct dma_heap *heap,
 	struct page *page, *tmp_page;
 	int i, ret = -ENOMEM;
 
+	if (cc_shared) {
+		int err;
+
+		err = cc_shared_round_size(len, &shared_size);
+		if (err)
+			return ERR_PTR(err);
+
+		size_remaining = shared_size;
+	}
+
 	buffer = kzalloc_obj(*buffer);
 	if (!buffer)
 		return ERR_PTR(-ENOMEM);
@@ -439,7 +440,8 @@ static struct dma_buf *system_heap_allocate(struct dma_heap *heap,
 			goto free_buffer;
 		}
 
-		page = alloc_largest_available(size_remaining, max_order);
+		page = alloc_largest_available(size_remaining, max_order,
+					       cc_shared);
 		if (!page)
 			goto free_buffer;
 
@@ -464,14 +466,6 @@ static struct dma_buf *system_heap_allocate(struct dma_heap *heap,
 		list_del(&page->lru);
 	}
 
-	if (cc_shared_buffer(buffer)) {
-		for_each_sgtable_sg(table, sg, i) {
-			ret = system_heap_set_page_decrypted(sg_page(sg));
-			if (ret)
-				goto free_pages;
-		}
-	}
-
 	/* create the dmabuf */
 	exp_info.exp_name = dma_heap_get_name(heap);
 	exp_info.ops = &system_heap_buf_ops;
@@ -486,22 +480,12 @@ static struct dma_buf *system_heap_allocate(struct dma_heap *heap,
 	return dmabuf;
 
 free_pages:
-	for_each_sgtable_sg(table, sg, i) {
-		struct page *p = sg_page(sg);
-
-		/*
-		 * Intentionally leak pages that cannot be re-encrypted
-		 * to prevent shared memory from being reused.
-		 */
-		if (cc_shared_buffer(buffer) &&
-		    system_heap_set_page_encrypted(p))
-			continue;
-		__free_pages(p, compound_order(p));
-	}
+	for_each_sgtable_sg(table, sg, i)
+		system_heap_free_page(sg_page(sg), cc_shared);
 	sg_free_table(table);
 free_buffer:
 	list_for_each_entry_safe(page, tmp_page, &pages, lru)
-		__free_pages(page, compound_order(page));
+		system_heap_free_page(page, cc_shared);
 	kfree(buffer);
 
 	return ERR_PTR(ret);
-- 
2.43.0


