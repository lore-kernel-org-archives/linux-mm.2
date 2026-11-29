Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6D5E7606A327
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 15:08:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MJbJNMqj
Received: by kanga.kvack.org (Postfix)
	id 49C5C6B05B1; Sun, 29 Nov 2026 10:08:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 474716B05B2; Sun, 29 Nov 2026 10:08:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 389106B05B3; Sun, 29 Nov 2026 10:08:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 11CB76B05B1
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:08:20 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 98391120862
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 15:08:19 +0000 (UTC)
X-FDA: 85488487518.06.CE312FD
Received: from mta0.migadu.com (out-102.mta0.migadu.com [91.218.175.102])
	by imf23.hostedemail.com (Postfix) with ESMTP id 539DD14000E
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 15:08:17 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=MJbJNMqj;
	spf=pass (imf23.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.102 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795964897;
	b=OHAYa+S47mNceRKFNhOMhga5/J8n7enOwOinlbH4+SyJLpMi05MbHQWyF4JqNsg/kAdi8z
	VzAAnrUS7pkw6QOmvvyRgFVXgFtp5hgGR65NWWWHrl9T8SnqaKY5X5jVKCGGL+k7Zmz7O9
	AVD+kogt85XH7sZuYRvLBAd/Kv0N3hE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795964897;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oO8GyVWnE+sJEahumJhqELL6+AosPmQQmDKOzcRHSEY=;
	b=CL7l56nlt/Zk8xy4eJ3A8v5B6FSU1PWfbeVjzcFSxtvmLAursMMiWMT/lfTRyD2XEgdnmc
	eE/h5UNLICew7h5Le1bOgpVUKaztnUYnUFDc5yT2fpPQAj1yl6zbSVLrZdarS0JyKvcHLd
	iWzQaKf/ht+l87E4JR0XOzgOO3I+7AU=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=MJbJNMqj;
	spf=pass (imf23.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.102 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=YYAuoL2UOIJjfKL3gdCieVrGMJpIO2LkhI0BAY691jg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795964889; v=1; x=1796569689;
 b=MJbJNMqjP2MjTgRAhjdSvlxpaaFIx1TdlfQw7bW1Gy4hSQ+ppm85WJeAImPAyPUiyHcRQKX7
 Q7omWIRSeD3kZoAWaByoQdYFT1K6BNWuTFUTCrzLbuSnE0NuNOMRN+oPVuBd7dvivxCnKnako79
 NoPaG7BjyCbwAb4MqZrAt/5k=
X-Envelope-To: linux-mm@kvack.org
Received: by mta10.migadu.com with ESMTPS id 25020c9981a3a7d6;
	Sun, 29 Nov 2026 15:08:09 +0000
X-Mizu-Trace-ID: 25020c9981a3a7d6
X-Migadu-Flow: FLOW_OUT
From: Baoquan He <baoquan.he@linux.dev>
To: linux-mm@kvack.org
Cc: akpm@linux-foundation.org,
	david@kernel.org,
	chrisl@kernel.org,
	kasong@tencent.com,
	urezki@gmail.com,
	hannes@cmpxchg.org,
	corbet@lwn.net,
	nphamcs@gmail.com,
	baohua@kernel.org,
	youngjun.park@lge.com,
	shikemeng@huaweicloud.com,
	yosry@kernel.org,
	chengming.zhou@linux.dev,
	kunwu.chan@gmail.com,
	klarasmodin@gmail.com,
	linux-kernel@vger.kernel.org,
	baoquan.he@linux.dev,
	Baoquan He <hebaoquan@kylinos.cn>
Subject: [PATCH v7 01/14] mm/vmalloc: support vmalloc-backed VM_SPARSE areas
Date: Sun, 29 Nov 2026 23:07:42 +0800
Message-ID: <20261129150755.191662-2-baoquan.he@linux.dev>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261129150755.191662-1-baoquan.he@linux.dev>
References: <20261129150755.191662-1-baoquan.he@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-type: text/plain
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 539DD14000E
X-Stat-Signature: pt6xnxtzibgx9hstaka7ehiwtujyj4rg
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795964897-976141
X-HE-Meta: U2FsdGVkX18HMJ234LQRa9pJcqDZdHNjdUOSaLppSiyf9eoi0X79wPyaxrz7+n+x74Mf4kyExx6YeVv79mKl8xPUmH71Kc11xsrPqorVEINBaXdCVgXTYBW4GNBVtfpv+oQlJWIEjz+pKVEeijC+TLnj+1n7DZUmrGAMK/viPIYPszkhv7uZ5pyn85HR4ssOQRB3iWFhVgq3S3TuVV9E5AkU5VTGe/iHKHkj4cOSTdg/+7bN+1eNmrHAT0c0X8CSq1upnu5i4ASyOSn8Kq5yVpNW1an4nC8e/2TnLjk9B2imU4oBviyxVgN1gFeUZ5I+OlSbNUUeU4KePSQ3t39r/B7BVHan6YVu33ZNmjsSbL1PVtwK6R8DRMXZL1Mb+5R/y+RbL9/egViptbpenjHB1s+6Ft6L3GfRM8iJVrFqNgfX7WS6xmGPwDitKV1IB1cun2ogUhyEaOEnzhysjJmtwW5yPDYMPWVqOUKCblawPxK04EQO2+WM2U1WAWDBZVYkC+Q7MaXrbhimr+i6vchE2726Xl0bE4aYliIgGyP1n/CNzTMxKraJU/x5CKtsrIfHEIPjdABo7UJRH8c8D/Lso3E/3eYFhN4227S4S7PPTNov2WfGxNsFH360Kj3ncSyWISTFFtW5LgkPpzg/CbJLjetRHfBPLEmINmJE8NWHZUpgz+itHVATy00tZgP1VwVtQgbFm29nFfqh/Gp1Y5MkgmfpXL999Nf3kiUvRZZnXYbcbgY1Kzygd6hPxfB2TqFstq1njvR9b5r04hDFwRRAs6oSoKWOntsrTZd86UBhzMSKfqq7Xqv7UyED9s0yECPsRedU5zUyg0ihE89sMfyZoK8e2IfDmQidb9XfdqOJJ931JtQxAmuAsuwRYmxigfP/7xbYq4KGaQ4UCGy7zSDMSBxH7wliyvBdDnIDtz7B/78m1htWZ4mF50JKExGIGEtRQJCbKo4q7bHUxCGZQye
 PcbFsEEw
 Yj1N66K7lxYGST1rWyXLRvT3KJIyzrelpjMR251tC66sA5aN8lVFU7JPpTLkB9Yr82+9uvBFbraNnuazR2TfbvozGpd5asCaGu8/Rpjy0RfgVAoMc5nowEH5Joi3wTKbYc8deJQQkAxG1JAPK7hf9y5iWVdm95U2wQC0j5Yf3Dzto09vndSl0tdMUXQJYDsOKrUJPO1LyiJ7k41r6q86tTQ5EKFXKO1x6gFaPzlmjOoImnxwC6gqfOeuVbHo8WLrk10oNmGTUbYtpoCYfzTavs5sx6lMPQMSGxYCLrPIGgD2FuikJIPES8yhANZVUlXN8euY24i5psL2i0XAZ8ND7IPA1B1uA50fEYmMXEPg85PnOgeAOg4hHK2tddOH7PfXOwiZbBj3mtuLn2Ihkj8WDyW8dCNsW8Fx2STDjr48RtNPojYV8+cFZXzNB/nIkTwxiYszuZlmT3R05oZ23IccfFr0jNfK2FsxV/7pgwyW9XmSesA4yCvmWcA1X8XmEUlgqRPwBds6Mzrd1sPKOv6g1rvqazOM6E/f55nty2DyrDTrU9/iozihzgCDxFZOxmp8E2/vBG8Xq1nofpLs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Baoquan He <hebaoquan@kylinos.cn>

VM_SPARSE areas are created with get_vm_area() and filled in by the
caller via vm_area_map_pages(), so the caller need to allocate the pages,
keep the struct page array and free everything by itself.

Add vm_area_grow_pages() and vm_area_shrink_pages() for VM_SPARSE |
VM_ALLOC areas. Pages come from the page allocator and are tracked in
area->pages, so the area is released with a single vfree(). The backed
pages always start at the beginning of the area: growing maps
[nr_pages, end) and shrinking unmaps and frees [end, nr_pages). Callers
serialize the two helpers.

nr_pages keeps its existing meaning of "number of backed pages", as
with vrealloc() and vread_iter(), and is updated under the vmap node's
busy.lock so /proc/vmallocinfo never sees a page that is already gone.
Only areas populated through vm_area_map_pages() stay a memory hole.
vm_area_map_pages() now rejects VM_ALLOC areas, because vfree() owns
their pages, to avoid double frees; free_vm_area() warns for the same
combination but not for plain VM_ALLOC areas.

Suggested-by: Chris Li <chrisl@kernel.org>
Signed-off-by: Baoquan He <hebaoquan@kylinos.cn>
---
 include/linux/vmalloc.h |   2 +
 mm/vmalloc.c            | 171 +++++++++++++++++++++++++++++++++++++---
 2 files changed, 160 insertions(+), 13 deletions(-)

diff --git a/include/linux/vmalloc.h b/include/linux/vmalloc.h
index 034a693777ca..9f40edcddfa8 100644
--- a/include/linux/vmalloc.h
+++ b/include/linux/vmalloc.h
@@ -296,6 +296,8 @@ int vm_area_map_pages(struct vm_struct *area, unsigned long start,
 		      unsigned long end, struct page **pages);
 void vm_area_unmap_pages(struct vm_struct *area, unsigned long start,
 			 unsigned long end);
+int vm_area_grow_pages(struct vm_struct *area, unsigned long end, gfp_t gfp);
+void vm_area_shrink_pages(struct vm_struct *area, unsigned long end);
 void vunmap_range(unsigned long addr, unsigned long end);
 
 static inline void set_vm_flush_reset_perms(void *addr)
diff --git a/mm/vmalloc.c b/mm/vmalloc.c
index ee722162da7c..4a8c35b958bb 100644
--- a/mm/vmalloc.c
+++ b/mm/vmalloc.c
@@ -788,6 +788,8 @@ static int check_sparse_vm_area(struct vm_struct *area, unsigned long start,
 		return -EINVAL;
 	if (WARN_ON_ONCE(!(area->flags & VM_SPARSE)))
 		return -EINVAL;
+	if (WARN_ON_ONCE(area->flags & VM_ALLOC))
+		return -EINVAL;
 	if ((end - start) >> PAGE_SHIFT > totalram_pages())
 		return -E2BIG;
 	if (start < (unsigned long)area->addr ||
@@ -4174,6 +4176,136 @@ static void *__vmalloc_area_node(struct vm_struct *area, gfp_t gfp_mask,
 	return NULL;
 }
 
+/**
+ * vm_area_grow_pages - back more of a sparse area with pages
+ * @area: area created with %VM_SPARSE | %VM_ALLOC
+ * @end: end of the range to back, %PAGE_SIZE aligned
+ * @gfp: gfp flags for the page allocation
+ *
+ * Allocate and map pages for [@area->nr_pages << PAGE_SHIFT, @end). The
+ * pages are zeroed when %__GFP_ZERO is set. Pages are always backed from
+ * the start of the area, so a grow only extends that range. An @end that
+ * is already backed is a no-op. On failure nothing is mapped and
+ * @area->nr_pages is unchanged.
+ *
+ * The area must be released with vfree(@area->addr). Callers must
+ * serialize calls to this function.
+ *
+ * Return: 0 on success, -errno on failure.
+ */
+int vm_area_grow_pages(struct vm_struct *area, unsigned long end, gfp_t gfp)
+{
+	unsigned long start = (unsigned long)area->nr_pages << PAGE_SHIFT;
+	unsigned long addr = (unsigned long)area->addr;
+	unsigned long nr_pages, nr_allocated, nr_end, cap;
+	gfp_t nested_gfp = (gfp & GFP_RECLAIM_MASK) | __GFP_ZERO;
+	struct vmap_node *vn;
+	struct page **pages;
+	unsigned int flags;
+	int ret;
+
+	might_sleep();
+
+	if (WARN_ON_ONCE(!(area->flags & VM_ALLOC) ||
+			 !(area->flags & VM_SPARSE)))
+		return -EINVAL;
+	if (WARN_ON_ONCE(!IS_ALIGNED(end, PAGE_SIZE)))
+		return -EINVAL;
+	if (WARN_ON_ONCE(end > get_vm_area_size(area)))
+		return -EINVAL;
+	if (end <= start)
+		return 0;
+	if ((end - start) >> PAGE_SHIFT > totalram_pages())
+		return -E2BIG;
+
+	nr_end = end >> PAGE_SHIFT;
+	cap = roundup_pow_of_two(nr_end);
+	pages = kvrealloc(area->pages, cap * sizeof(*area->pages),
+			  nested_gfp);
+	if (!pages)
+		return -ENOMEM;
+	area->pages = pages;
+
+	if (!(gfp & (GFP_DMA | GFP_DMA32)))
+		gfp |= __GFP_HIGHMEM;
+
+	nr_pages = (end - start) >> PAGE_SHIFT;
+	nr_allocated = vm_area_alloc_pages(vmalloc_gfp_adjust(gfp, 0),
+					   NUMA_NO_NODE, 0, nr_pages,
+					   area->pages + (start >> PAGE_SHIFT));
+	if (nr_allocated != nr_pages) {
+		vm_area_free_pages(area, start >> PAGE_SHIFT,
+				   (start >> PAGE_SHIFT) + nr_allocated);
+		return -ENOMEM;
+	}
+
+	flags = memalloc_apply_gfp_scope(gfp);
+	ret = __vmap_pages_range(addr + start, addr + end, PAGE_KERNEL,
+				 area->pages + (start >> PAGE_SHIFT),
+				 PAGE_SHIFT, nested_gfp);
+	memalloc_restore_scope(flags);
+	if (ret)
+		goto free_pages;
+
+	kasan_unpoison_vmalloc((void *)(addr + start), end - start,
+			       KASAN_VMALLOC_PROT_NORMAL |
+			       KASAN_VMALLOC_KEEP_TAG);
+
+	/*
+	 * Publish under busy.lock, like clear_vm_uninitialized_flag():
+	 * show_busy_info() reads nr_pages and pages[] under that lock.
+	 */
+	vn = addr_to_node(addr);
+	spin_lock(&vn->busy.lock);
+	WRITE_ONCE(area->nr_pages, end >> PAGE_SHIFT);
+	spin_unlock(&vn->busy.lock);
+	return 0;
+
+free_pages:
+	vunmap_range(addr + start, addr + end);
+	vm_area_free_pages(area, start >> PAGE_SHIFT, end >> PAGE_SHIFT);
+	return -ENOMEM;
+}
+
+/**
+ * vm_area_shrink_pages - release the pages backing the end of a sparse area
+ * @area: area created with %VM_SPARSE | %VM_ALLOC
+ * @end: new end of the backed range, %PAGE_SIZE aligned
+ *
+ * Unmap and free pages for [@end, @area->nr_pages << PAGE_SHIFT).  The
+ * released range can be backed again with vm_area_grow_pages().  Callers
+ * must serialize calls to this function.
+ */
+void vm_area_shrink_pages(struct vm_struct *area, unsigned long end)
+{
+	unsigned long start = (unsigned long)area->nr_pages << PAGE_SHIFT;
+	unsigned long addr = (unsigned long)area->addr;
+	struct vmap_node *vn;
+
+	might_sleep();
+
+	if (WARN_ON_ONCE(!(area->flags & VM_ALLOC) ||
+			 !(area->flags & VM_SPARSE)))
+		return;
+	if (WARN_ON_ONCE(!IS_ALIGNED(end, PAGE_SIZE)))
+		return;
+	if (end >= start)
+		return;
+
+	/*
+	 * Lower nr_pages under busy.lock before the pages go away: readers
+	 * walk pages[] up to nr_pages under that lock.
+	 */
+	vn = addr_to_node(addr);
+	spin_lock(&vn->busy.lock);
+	WRITE_ONCE(area->nr_pages, end >> PAGE_SHIFT);
+	spin_unlock(&vn->busy.lock);
+
+	kasan_poison_vmalloc((void *)(addr + end), start - end);
+	vunmap_range(addr + end, addr + start);
+	vm_area_free_pages(area, end >> PAGE_SHIFT, start >> PAGE_SHIFT);
+}
+
 /*
  * See __vmalloc_node_range() for a clear list of supported vmalloc flags.
  * This gfp lists all flags currently passed through vmalloc. Currently,
@@ -4952,18 +5084,21 @@ long vread_iter(struct iov_iter *iter, const char *addr, size_t count)
 		smp_rmb();
 
 		vaddr = (char *) va->va_start;
-		if (vm)
+		if (vm) {
 			/*
-			 * For VM_ALLOC areas, use nr_pages rather than
-			 * get_vm_area_size() because vrealloc() may shrink
-			 * the mapping without updating area->size. Other
-			 * mapping types (vmap, ioremap) don't set nr_pages.
+			 * Use nr_pages for VM_ALLOC areas: vrealloc() may
+			 * shrink them without updating area->size, and a
+			 * VM_SPARSE area is backed lazily, so its zero
+			 * prefix means nothing is mapped.
 			 */
-			size = (vm->flags & VM_ALLOC && vm->nr_pages) ?
-				       (vm->nr_pages << PAGE_SHIFT) :
-				       get_vm_area_size(vm);
-		else
+			if ((vm->flags & VM_ALLOC) &&
+			    (vm->nr_pages || (vm->flags & VM_SPARSE)))
+				size = vm->nr_pages << PAGE_SHIFT;
+			else
+				size = get_vm_area_size(vm);
+		} else {
 			size = va_size(va);
+		}
 
 		if (addr >= vaddr + size)
 			goto next_va;
@@ -4983,12 +5118,18 @@ long vread_iter(struct iov_iter *iter, const char *addr, size_t count)
 		if (n > remains)
 			n = remains;
 
-		if (flags & VMAP_RAM)
+		if (flags & VMAP_RAM) {
 			copied = vmap_ram_vread_iter(iter, addr, n, flags);
-		else if (!(vm && (vm->flags & (VM_IOREMAP | VM_SPARSE))))
-			copied = aligned_vread_iter(iter, addr, n);
-		else /* IOREMAP | SPARSE area is treated as memory hole */
+		} else if (vm && (vm->flags & VM_IOREMAP)) {
+			/* Not backed by struct pages. */
+			copied = zero_iter(iter, n);
+		} else if (vm && (vm->flags & VM_SPARSE) &&
+			   !(vm->flags & VM_ALLOC)) {
+			/* Populated by the caller; treat as a memory hole. */
 			copied = zero_iter(iter, n);
+		} else {
+			copied = aligned_vread_iter(iter, addr, n);
+		}
 
 		addr += copied;
 		remains -= copied;
@@ -5107,6 +5248,10 @@ EXPORT_SYMBOL(remap_vmalloc_range);
 void free_vm_area(struct vm_struct *area)
 {
 	struct vm_struct *ret;
+
+	/* VM_SPARSE | VM_ALLOC areas own their pages and need vfree(). */
+	WARN_ON_ONCE((area->flags & (VM_ALLOC | VM_SPARSE)) ==
+		     (VM_ALLOC | VM_SPARSE));
 	ret = remove_vm_area(area->addr);
 	BUG_ON(ret != area);
 	kfree(area);
-- 
2.54.0


