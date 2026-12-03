Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3103D606A338
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 16:43:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xp7HjDQ2
Received: by kanga.kvack.org (Postfix)
	id 067BF6B05B2; Thu,  3 Dec 2026 11:43:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 03F1E6B05B4; Thu,  3 Dec 2026 11:43:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EBF236B05B5; Thu,  3 Dec 2026 11:43:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BDC5D6B05B2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:43:51 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 498CD1407D7
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:43:51 +0000 (UTC)
X-FDA: 85503243462.19.D40FE61
Received: from mta1.migadu.com (out-104.mta1.migadu.com [95.215.58.104])
	by imf14.hostedemail.com (Postfix) with ESMTP id 1EF7E100011
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:43:48 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=xp7HjDQ2;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf14.hostedemail.com: domain of baoquan.he@linux.dev designates 95.215.58.104 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796316229;
	b=Zp+FmMUPj0JubYsAjJMI1DXKC3mmQI1wll8gyP6xq8Sl0/XapgDf//gHpP8MPDeggdPiS6
	ip5X0adocEN8DhutYpxvouBdtr5LqtHPPZh8A46SNBI5cuqyAVI5URfh7WH5d4W9/WdZwm
	61ylWUi/tsEqxGhj7pm5rEmJZIo3VpA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796316229;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VGAeRI/cX0JAhWeDYgQxWb+BEO0ZWe+L25ICa7eAp4Q=;
	b=tr3jLWCHTzIY6D5tXr4zDTckCClcn2hCI/UO8fbzxxd6j492vhdQnw/CV78RfuydlNL8Z8
	Gu6gbta0+vnecJPHqjZC14EATta82Jm2IkIyk0532cgfTCHEUadUpRgiSuqpxbnW6TSXxr
	mQq321UFvMPcsp5Kmmgp4pNfx6fcL4Q=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=xp7HjDQ2;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf14.hostedemail.com: domain of baoquan.he@linux.dev designates 95.215.58.104 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=BF6fUqc0+GerL4TDaRcOGLzdSGA4NufLM+8fx978c20=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796316227; v=1; x=1796921027;
 b=xp7HjDQ2siWjd8bmOKJcXhF1u2lvGc0qRajYHUcQlj28uNE2CTVBCoTZ9OfC43N7Ad57qs9D
 dkGTxicNKH9qHyinDh7b4RhiY644moyHn+I+Oi49LgnPjaEDSbGc+ysoOeFoFIc7YerWM4tPfZO
 LLJoLhJuzD9LEJMxYdxd0U9o=
X-Envelope-To: linux-mm@kvack.org
Received: by mta11.migadu.com with ESMTPS id 99e57a2b39cfc153;
	Thu, 03 Dec 2026 16:43:47 +0000
X-Mizu-Trace-ID: 99e57a2b39cfc153
X-Migadu-Flow: FLOW_OUT
From: Baoquan He <baoquan.he@linux.dev>
To: linux-mm@kvack.org
Cc: akpm@linux-foundation.org,
	david@kernel.org,
	corbet@lwn.net,
	chrisl@kernel.org,
	kasong@tencent.com,
	urezki@gmail.com,
	hannes@cmpxchg.org,
	yosry@kernel.org,
	nphamcs@gmail.com,
	baohua@kernel.org,
	youngjun.park@lge.com,
	kunwu.chan@gmail.com,
	klarasmodin@gmail.com,
	baoquan.he@linux.dev,
	Baoquan He <hebaoquan@kylinos.cn>
Subject: [PATCH v8 01/14] mm/vmalloc: support vmalloc-backed VM_SPARSE areas
Date: Fri,  4 Dec 2026 00:43:23 +0800
Message-ID: <20261203164336.864691-2-baoquan.he@linux.dev>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261203164336.864691-1-baoquan.he@linux.dev>
References: <20261203164336.864691-1-baoquan.he@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-type: text/plain
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspam-User:
X-Rspamd-Queue-Id: 1EF7E100011
X-Stat-Signature: ciewd1trrnes78wiok1w9n4r37tidxga
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796316228-477811
X-HE-Meta: U2FsdGVkX1//q9soXe3l1qU0d/fN3naTraqneInnPIPvSTL2tmiMzrbNWu0+PaOablAO+UC/8qS+EhwV3VbOsXbMzX573Z7MRHGHPDPSk5PM5wOc/rqnWCCLO9Gewo87tVEGV2Rq3JBNxWqKBGhgugAuCWbC/Y3j3Dd1x46MgtIefgzt5oBnRaJdarHnSiBZYeTb13B+dMNaHJBR6fuQwYKIWOdRV8s0b7IOzFUdaevHUyDKMiYfBV19KMrJNI/CpVVZLPba1V0pakFk9ECaHhY5NKisqiiWWuu0hveJvEqi0eW36cYuuORkN+NcnjNbbdMNE+CJurqbnAbTY8jigAyD7wpcftMr2zA6//twbgZTiY8QhiZ181THmUz6BGza9fQdLHMG0oZY3YRedP8Pv5xPgIAUZWGREFmGdVZqPcEKwk/gORIZBZ77Z9EgzdrzIAIKClmoEJXawsKO25+LKjgzDn/zi8y0wv9tqSREUr+7ZUHOhsF7dohN9jzWh3PoLmJ4xa56VKCk1+7Qt8K7Aa5OPLYhLGkEnLYSyKZJK1UHZcHwlPqJw5vZ8BU1hAy8W3t8KUr4UTaLv/sALN9ddCYesbqAMWQm/KTVOptEQRvVKaZcpB+LJFcW40L79VRCT1qrvpLcNTMYksgP8wWJgcETCPsv/HgDV2eU1KnVXVINU1LbCm7J7c+0jZ/nzKXPUm/VtvVn4/jB73e7ivxuc1ctpiq/4omU9HQB7borR8gw29To8za82ioSSQO8CKa1OzWuHXka538Kiv65zJZINqZrY/KtiDCcpiFFdaVUSUi70r3py1AZu+0hkdJDHoZoOfuGuefCBTRlzWDPkj0PzAoIsyFpDLi6NAck4IEax3hzVx7tokWEDI5844Qhzha42Yl4bHpp6HE2ZztFfkI33ELDh24SUD+JEYMtPiyaIQhSDIafAR4pMkyTTDAfHkdZ6DkGCotaivSrNH7Y2Cu
 N9DMxq08
 Yhn03VUK4UECHKZgVjbUUeO0W4csgGMKrnCMLCluoi8Y3XI4k8B14cIFOtecLDOsN8OAKzrmytqbydP/fP6HPqc2XNuJFD3U5hdYFQgoMh9K85fMTtWHY0aWpIqu6Dn4Bw1K2qg14JyuHk0r0yEjpeoim1VeykTvFSJ3UaU+gdaa8tglJDL9ZYYjwgnoH4Jfnk9/M1f8GX4YvrGHpgZ8AJrUMEXqUH+59Ij9L9kDRcs5/lEFzaqyGUFqGYcFQ/jyUG1LxmFquLHsg8IaJKX4aesxrFuZFyEFni86xRkll6sLgjrlMslQvvDXQ8upwf/8xwKoRoxoGcUxAno8WJfAJgB/ZPtpk2NqqgvhGvQUuJEV7v/xnUEwJ66qeZJUTpW9/5CDCSKJuDFXILLI70tN/MK6LaszD6TzrqPD9fY5hs7MEqxEIutxoP8y8IagO85l/pnRj20MsQaFsf0qIP7tRjQ2KTXoi2iJmqCAy/VXLNLH0QHdBgVgPT7YK3G56xuz1e4icufAlU+u3N6zt/5J3qdd7QpNXo2LV0ZEXeu8dy8A6kzdlYER5RuGDZGNhOZHk7F46v9Puv6D+wI8=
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
 mm/vmalloc.c            | 183 +++++++++++++++++++++++++++++++++++++---
 2 files changed, 172 insertions(+), 13 deletions(-)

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
index aeb1cd4a5385..dd8d0c30e22f 100644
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
@@ -4173,6 +4175,148 @@ static void *__vmalloc_area_node(struct vm_struct *area, gfp_t gfp_mask,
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
+	vn = addr_to_node(addr);
+	if (!area->pages ||
+	    cap > (area->nr_pages ? roundup_pow_of_two(area->nr_pages) : 0)) {
+		struct page **old = area->pages;
+
+		pages = kvmalloc_array(cap, sizeof(*pages), nested_gfp);
+		if (!pages)
+			return -ENOMEM;
+		if (!old) {
+			area->pages = pages;
+		} else {
+			memcpy(pages, old, area->nr_pages * sizeof(*pages));
+			spin_lock(&vn->busy.lock);
+			area->pages = pages;
+			spin_unlock(&vn->busy.lock);
+			kvfree(old);
+		}
+	}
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
@@ -4951,18 +5095,21 @@ long vread_iter(struct iov_iter *iter, const char *addr, size_t count)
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
@@ -4982,12 +5129,18 @@ long vread_iter(struct iov_iter *iter, const char *addr, size_t count)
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
@@ -5106,6 +5259,10 @@ EXPORT_SYMBOL(remap_vmalloc_range);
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


