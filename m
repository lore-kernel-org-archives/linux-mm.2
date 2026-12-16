Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 765E5606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 05:39:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OKKLMQKA
Received: by kanga.kvack.org (Postfix)
	id 7DC9A6B05B5; Wed, 16 Dec 2026 00:39:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 785556B05B6; Wed, 16 Dec 2026 00:39:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 64D5A6B05B7; Wed, 16 Dec 2026 00:39:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 381AE6B05B5
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 00:39:04 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 01ED2A858C
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:39:02 +0000 (UTC)
X-FDA: 85548742566.13.604F9E5
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf03.hostedemail.com (Postfix) with ESMTP id 5796F20011
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:39:01 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OKKLMQKA;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797399541;
	b=vjOqP7DUWZBw72ydM5CymJ77d3XD4h6fysIGJH//qRhCN17obRNt3e+luYTVTHnyIiFtMW
	kMbBtsJwjH8sl/zBhSbHjFlgIKTBSs4kUBmYEIylpoNx/Xi2M/dcTZO49mt1IlUjDZAKmE
	jhSU9KolqDDKCyK46lOt/7cN+wuwaOY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797399541;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kN22zHCHC1CuT6rfv28kQ/4PXXovUJs82kBk559P4kM=;
	b=GbfTJtLVGNh4qNwAOhGgLg+feADpItfl1Io87BPklfSni6t1eOG+SRB/rU99uIObtSR56s
	2/0mGDNn3qMKnjqxeDW29lBywaL5FP0ei/i5oKGl2xN7xbOPDxBCdJ9iIFH+oWqlqLLdg9
	8So4WoEtmM8kbSSvl0KpyOBZyJjSsjk=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OKKLMQKA;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 00C136011C;
	Wed, 16 Dec 2026 05:39:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 038F81F00936;
	Wed, 16 Dec 2026 05:38:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399539;
	bh=kN22zHCHC1CuT6rfv28kQ/4PXXovUJs82kBk559P4kM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OKKLMQKAaiI4GHdUEbybj72UZT4MKH/ZFt0h5/3EZpwEvlxUJg133stenMoEUOGES
	 IhtfivmDrVzh9VFSCP7awSwntbvPRt0GTjjmdpp976E6/ftRYG8ZQjfmvqIluDgu4/
	 CP2XKazGeAuOACG9F4Cpb7/cw8BIOJpqID+nKv8i3xDZf29ebzcqP+QEjdBlfav7TG
	 dvsImQMnKp0aVVNnOIUBLP8ShcAmMkG3h1PHXoA1Tcj+/vI8HpbB8evPjzCaww8qM7
	 aHy+5cNciJ1A9c5SjP4eit/iGBgxY1oFvD+VSR3vmDrXeLX+dvGtYYp1KXQ9er5tdn
	 EtGChg3X/0YIQ==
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
Subject: [PATCH v12 02/37] mm: Add an allocator for CoCo shared memory
Date: Wed, 16 Dec 2026 11:07:32 +0530
Message-ID: <20261216053807.127524-3-aneesh.kumar@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216053807.127524-1-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: fjhf8k6p4nod58yoz4b57br5hpgd1a8m
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 5796F20011
X-HE-Tag: 1797399541-988433
X-HE-Meta: U2FsdGVkX1/OGDIAi2hzf2G2nDPZH9iMLxT5h4nTLcX8KMPEUSfDgxmI5ci8J3UQQX3LsNjZTVK61mMab/H8fSH3Hb6QIgLWYTTfPxYDri/nHcrx7LXIlOt1Xo443KdcG5DH+OgpCADHn3My8ti/JPw00oy+nGHoKVVrDt+TSdjqapKf8kElnGDELgEhn6ibJrlgbN6WEQ+qVW7dawjfGd7k5VLea4sL+jlv9/kU5Jfz0D3NNjEqJslA7T4BDBDFB4xR3Zn38Szj3BGwGrvKaW6q1gvH+/Uo5VPDozjlZtNCZw2jsPDoC57P5wDjHQ8QW9xgXwDVS2GRyXi0/V4fK5qCjEzLlOUfxMOeFRV7A9TINJD+6AASCSxnUbrE4WqRTM9O5ZerCOTdeJWByaW1VW+NBuaFZxdWhzeDKMLSyhCnfnW8+BcBUKvMwWklw+niyU2SPFJz1NOMgyIegRfxzYOvcSMX03YU8vkgbY2+s2CCrRkwpqcSrChW7iZr/TtiRtE/YJaBmWn/7WD6bUiT3S/ZM1DJ7QfQ5zQOa1yJzglYLlDxT0p1HSPTVxCkcIroBdbKmAxvz7m/+KuG+OEL7jAHUAx/BO2pDFp5QLLSKH03n9Tp983rEeNSGrwQEK7EZJXTHHjWVq6p8KhOjUR3FzIwIk3Jq18/PVHjwW5vL8fM+rK9AM0K1+yJqtMg+Vft/lIQu7joRsF44xvlRmJQ701iVpvkFwa9GVI2yQXiJZQuaJN/Ej/C3hvUmbT/hMdkvDZezGQAy4DMJE/tohFpO8QtSCn0pWccyFAhVJWY/h46twLXwi6HQVyx2vMkzi7Xnbmi35QZO8kPDcZSpXKZJSeQvTmI3fwqfw72sIDrR/2WLKqbslwy8G+gvhhXA/MiDhn1UswuhDtK2TdFd1sZOZ7jQlTffPtYcQ3QJW4QSpY5o1amg0YKgzrDnhKBYaR63tbDXJ4oOR4AqRX+C2N
 KiQLOy5i
 EppADfC1kYkxgieQzg18NcPbJJM4Jc0GSPsMXWuyjUM3DAmV2yS7QQIfKHNzy4yK0ofr4+kiL3a5CrKJPYJzVB77i2HMjpUgTUVwemNwSNsOqCa7yMQe86lIO5WfVmVBdIMyeOmYtLKPe0aq/BajicMSJIGaR5mdMKyw2wRMAW85nbzq+VbkxX9OGr3QvocGP6ZPZX2ZH0Ilmb5SJaogk3lttm7ZMctBzk5b3kr3BiEJmGoKt0P4Wj/fH7JwGa344K8FN5G6uXUGAhze8M6aSaOqeya2MwZ4igpoe6Q9dSCLxQs+jmRaazLe8r+yPK60tWFq8+taqD6wzk9fR55N/BLE16XIvyDKnnHNqJfQQUan75NZVNoGix9EbAZX69N+XxJ5exBOUSxZggbZF9DkhIdzJ6stG7GmMt4eaV5ESCCmqUL090Bmyy5cHVs15PxvE4PKc6/QJLlcowQdbBdS/jyod6fHzvJVeI8jxBeCxUEPOwIxkvE0LoVO1lRv/UsmAQw/XOlmHP7YT+rpMgWZUUOG0d7h7OA91nHZGQAWaKn3zP4ak41Z5l6EAmMqROKIcH//oAKSke84GqT5idlU9SsukCjDQz2yXtAYS
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Confidential-computing guests may require shared memory to be aligned
and transitioned in units larger than PAGE_SIZE. Provide a common
allocator instead of requiring callers to open-code allocation and state
changes.

Add alloc_cc_shared() and alloc_cc_shared_node(), taking a byte count
and returning a linear-map address. Round internally to the sharing
granule and a power-of-two number of pages, and share the entire
allocation. Its physical base is aligned to the allocation size. Always
request compound page so cc_shared_alloc_size() and free_cc_shared() can
recover the actual size without a caller-supplied descriptor or order.

Exclude highmem and movable allocations even without memory encryption:
the returned address must be in the linear map and there is no migration
support. Preserve task NUMA policy for NUMA_NO_NODE. Defer requested
zeroing until after the transition, which may modify memory contents.
Retain allocations if sharing fails or private state cannot be restored.

Cc: Andrew Morton <akpm@linux-foundation.org>
Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 MAINTAINERS               |   2 +
 include/linux/cc_shared.h |  25 ++++
 mm/Makefile               |   1 +
 mm/cc_shared.c            | 240 ++++++++++++++++++++++++++++++++++++++
 4 files changed, 268 insertions(+)
 create mode 100644 include/linux/cc_shared.h
 create mode 100644 mm/cc_shared.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 92d1b3adfb18..a68d65b555c4 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -6762,7 +6762,9 @@ L:	linux-coco@lists.linux.dev
 L:	linux-mm@kvack.org
 S:	Maintained
 F:	include/linux/cc_platform.h
+F:	include/linux/cc_shared.h
 F:	include/linux/mem_encrypt.h
+F:	mm/cc_shared.c
 
 CONFIDENTIAL COMPUTING THREAT MODEL FOR X86 VIRTUALIZATION (SNP/TDX)
 M:	Elena Reshetova <elena.reshetova@intel.com>
diff --git a/include/linux/cc_shared.h b/include/linux/cc_shared.h
new file mode 100644
index 000000000000..23ba457b5f57
--- /dev/null
+++ b/include/linux/cc_shared.h
@@ -0,0 +1,25 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef _LINUX_CC_SHARED_H
+#define _LINUX_CC_SHARED_H
+
+#include <linux/gfp_types.h>
+#include <linux/types.h>
+
+/*
+ * Architectures may override this to return the granule used for transitions
+ * between private and shared memory. The value must be a power of two and no
+ * smaller than PAGE_SIZE.
+ */
+size_t arch_cc_shared_granule_size(void);
+
+size_t cc_shared_granule_size(void);
+int cc_shared_round_size(size_t requested, size_t *size);
+bool cc_shared_range_valid(phys_addr_t base, size_t size);
+int cc_make_shared(void *addr, size_t size);
+int cc_make_private(void *addr, size_t size);
+void *alloc_cc_shared_node(int nid, gfp_t gfp, size_t len);
+void *alloc_cc_shared(gfp_t gfp, size_t len);
+size_t cc_shared_alloc_size(void *addr);
+void free_cc_shared(void *addr);
+
+#endif /* _LINUX_CC_SHARED_H */
diff --git a/mm/Makefile b/mm/Makefile
index 2a3ec53d62ee..a712656449d1 100644
--- a/mm/Makefile
+++ b/mm/Makefile
@@ -57,6 +57,7 @@ obj-y			:= filemap.o mempool.o oom_kill.o fadvise.o \
 			   interval_tree.o list_lru.o workingset.o \
 			   debug.o gup.o mmap_lock.o vma_init.o char-mem.o \
 			   $(mmu-y)
+obj-y			+= cc_shared.o
 
 # Give 'page_alloc' its own module-parameter namespace
 page-alloc-y := page_alloc.o
diff --git a/mm/cc_shared.c b/mm/cc_shared.c
new file mode 100644
index 000000000000..e60e2269adb6
--- /dev/null
+++ b/mm/cc_shared.c
@@ -0,0 +1,240 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Copyright (C) 2026 ARM Ltd.
+ */
+#include <linux/align.h>
+#include <linux/cc_platform.h>
+#include <linux/cc_shared.h>
+#include <linux/errno.h>
+#include <linux/export.h>
+#include <linux/gfp.h>
+#include <linux/kernel.h>
+#include <linux/log2.h>
+#include <linux/mm.h>
+#include <linux/mem_encrypt.h>
+#include <linux/numa.h>
+#include <linux/overflow.h>
+#include <linux/set_memory.h>
+
+size_t __weak arch_cc_shared_granule_size(void)
+{
+	return PAGE_SIZE;
+}
+
+size_t cc_shared_granule_size(void)
+{
+	size_t granule = arch_cc_shared_granule_size();
+
+	if (WARN_ON_ONCE(granule < PAGE_SIZE || !is_power_of_2(granule)))
+		return PAGE_SIZE;
+
+	return granule;
+}
+EXPORT_SYMBOL_GPL(cc_shared_granule_size);
+
+/**
+ * cc_shared_round_size - round a byte count to the sharing granule
+ * @requested: nonzero number of bytes
+ * @size: rounded byte count, unchanged on failure
+ *
+ * Return: 0 on success, -EINVAL for a zero request, or -EOVERFLOW.
+ */
+int cc_shared_round_size(size_t requested, size_t *size)
+{
+	size_t granule, rounded;
+
+	if (!requested)
+		return -EINVAL;
+
+	granule = cc_shared_granule_size();
+	if (check_add_overflow(requested, granule - 1, &rounded))
+		return -EOVERFLOW;
+
+	*size = ALIGN_DOWN(rounded, granule);
+	return 0;
+}
+EXPORT_SYMBOL_GPL(cc_shared_round_size);
+
+bool cc_shared_range_valid(phys_addr_t base, size_t size)
+{
+	size_t granule = cc_shared_granule_size();
+
+	if (!size)
+		return false;
+
+	return IS_ALIGNED(base, granule) && IS_ALIGNED(size, granule);
+}
+EXPORT_SYMBOL_GPL(cc_shared_range_valid);
+
+static int cc_validate_transition(void *addr, size_t size)
+{
+	phys_addr_t phys;
+
+	if (!addr || !size || !PAGE_ALIGNED(addr) ||
+	    !virt_addr_valid(addr))
+		return -EINVAL;
+
+	phys = page_to_phys(virt_to_page(addr));
+	if (!cc_shared_range_valid(phys, size))
+		return -EINVAL;
+
+	return 0;
+}
+
+int cc_make_shared(void *addr, size_t size)
+{
+	int ret = cc_validate_transition(addr, size);
+
+	if (ret)
+		return ret;
+
+	return set_memory_decrypted((unsigned long)addr, size >> PAGE_SHIFT);
+}
+
+int cc_make_private(void *addr, size_t size)
+{
+	int ret = cc_validate_transition(addr, size);
+
+	if (ret)
+		return ret;
+
+	return set_memory_encrypted((unsigned long)addr, size >> PAGE_SHIFT);
+}
+
+/**
+ * alloc_cc_shared_node - allocate a whole block of shared memory
+ * @nid: NUMA node from which to allocate, or %NUMA_NO_NODE for task policy
+ * @gfp: allocation flags
+ * @len: requested number of bytes; must be nonzero
+ *
+ * Allocate a physically contiguous block of at least @len bytes.
+ * The physical base address is aligned to the full allocation size.
+ * The entire allocation is shared and zeroed.
+ *
+ * The allocation is rounded up to satisfy the platform's sharing granule,
+ * which can make small allocations inefficient. The current implementation
+ * uses compound pages for higher-order allocations to record their size.
+ *
+ * Allocations always have a linear-map address and cannot be migrated.
+ * __GFP_HIGHMEM and __GFP_MOVABLE are ignored. Callers must not split the
+ * allocation or free individual pages. Release the entire allocation with
+ * free_cc_shared().
+ *
+ * Must be called from sleepable context.
+ * Return: The allocation's linear-map address, or NULL on failure.
+ */
+void *alloc_cc_shared_node(int nid, gfp_t gfp, size_t len)
+{
+	bool encrypted = cc_platform_has(CC_ATTR_MEM_ENCRYPT);
+	struct page *page;
+	unsigned int order;
+	void *addr;
+	size_t size;
+
+	might_sleep();
+
+	if (cc_shared_round_size(len, &size))
+		return NULL;
+
+	order = get_order(size);
+	if (order > MAX_PAGE_ORDER)
+		return NULL;
+
+	/*
+	 * Returning a linear-map address requires low memory even when memory
+	 * encryption is inactive. Callers may retain virtual or physical
+	 * addresses, and this allocator provides no migration support, so the
+	 * allocation must not be marked movable in either case.
+	 */
+	gfp &= ~(__GFP_HIGHMEM | __GFP_MOVABLE);
+	gfp |= __GFP_COMP;
+	gfp &= ~__GFP_ZERO;
+
+	if (nid == NUMA_NO_NODE)
+		page = alloc_pages(gfp, order);
+	else
+		page = alloc_pages_node(nid, gfp, order);
+	if (!page)
+		return NULL;
+
+	addr = page_address(page);
+	size = PAGE_SIZE << order;
+	if (encrypted && cc_make_shared(addr, size)) {
+		/*
+		 * A failed transition may leave the range partially shared.
+		 * Making already-private pages private again is not safe on
+		 * every architecture. Retain the entire allocation rather than
+		 * return pages with uncertain state to the page allocator.
+		 */
+		pr_warn_ratelimited("leaking %zu bytes with uncertain shared state\n",
+				    size);
+		return NULL;
+	}
+
+	memset(addr, 0, size);
+	return addr;
+}
+EXPORT_SYMBOL_GPL(alloc_cc_shared_node);
+
+/**
+ * alloc_cc_shared - allocate a whole block of shared memory
+ * @gfp: allocation flags
+ * @len: requested number of bytes; must be nonzero
+ *
+ * Equivalent to alloc_cc_shared_node() with %NUMA_NO_NODE.
+ *
+ * Return: The allocation's linear-map address, or NULL on failure.
+ */
+void *alloc_cc_shared(gfp_t gfp, size_t len)
+{
+	return alloc_cc_shared_node(NUMA_NO_NODE, gfp, len);
+}
+EXPORT_SYMBOL_GPL(alloc_cc_shared);
+
+/**
+ * cc_shared_alloc_size - get the size of a shared allocation
+ * @addr: original address returned by alloc_cc_shared_node() or
+ *        alloc_cc_shared(); must be non-NULL and not yet freed
+ *
+ * Return: The full allocation size recorded in compound-page metadata,
+ * including any rounding performed by the allocator.
+ */
+size_t cc_shared_alloc_size(void *addr)
+{
+	return page_size(virt_to_page(addr));
+}
+EXPORT_SYMBOL_GPL(cc_shared_alloc_size);
+
+/**
+ * free_cc_shared - make an entire shared allocation private and free it
+ * @addr: original address returned by alloc_cc_shared_node() or
+ *        alloc_cc_shared(), or NULL
+ *
+ * Use the allocation size from compound-page metadata. Partial frees are
+ * not supported. Retain the allocation if making it private fails.
+ *
+ * Must be called from sleepable context.
+ */
+void free_cc_shared(void *addr)
+{
+	struct page *page;
+	size_t size;
+
+	might_sleep();
+
+	if (!addr)
+		return;
+
+	page = virt_to_page(addr);
+	size = cc_shared_alloc_size(addr);
+	if (cc_platform_has(CC_ATTR_MEM_ENCRYPT)) {
+		if (cc_make_private(addr, size)) {
+			pr_warn_ratelimited("leaking %zu bytes that cannot be made private\n",
+					    size);
+			return;
+		}
+	}
+
+	__free_pages(page, compound_order(page));
+}
+EXPORT_SYMBOL_GPL(free_cc_shared);
-- 
2.43.0


