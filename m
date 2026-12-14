Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C95EA606A327
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 10:42:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Yb9+F3/N
Received: by kanga.kvack.org (Postfix)
	id 6AF696B05BB; Mon, 14 Dec 2026 05:42:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 687B26B05BC; Mon, 14 Dec 2026 05:42:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5C5816B05BD; Mon, 14 Dec 2026 05:42:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 351426B05BB
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 05:42:35 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 8216E1202EB
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:42:34 +0000 (UTC)
X-FDA: 85542249828.18.7D81A44
Received: from mta1.migadu.com (out-205.mta1.migadu.com [95.215.58.205])
	by imf15.hostedemail.com (Postfix) with ESMTP id 6FA65A000B
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:42:32 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="Yb9+F3/N";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf15.hostedemail.com: domain of xu.xin@linux.dev designates 95.215.58.205 as permitted sender) smtp.mailfrom=xu.xin@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797244952;
	b=cvXuiT7++DcCSojxLsrf+xun6xx+lH+wtiyMJC1PMIjdnQT6EbPRAgULc83J4DRI3wfyN1
	AGfkKL6dTpekVnQLpnEQa9o8GZki2wVI4gsfbN2ErOaAwm5KLUkSyp3WMP0qU4rv79NcIG
	HxjyzqTzQuoIVvyzSyh/LYzpnHLnVYw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797244952;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wqtDytkmrhWX83FtUeOzr/h6PTCK9Er++gcCzfRH6RY=;
	b=cZ9yXD7xxkjqFCqPIcr0JfPIu0osQs89TdubpXK8TYC+engmE6cdyHbjZGV+UbCebasrmK
	PQQc8yttc+jrAWSsog3Mg/ozr2FnIxzguG8BrWW1S3kJANlynU6WJf/qggSWkb/JfMrj+V
	N0DLcoXvnImJW/IUaWKBjaJOnAtLA8E=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="Yb9+F3/N";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf15.hostedemail.com: domain of xu.xin@linux.dev designates 95.215.58.205 as permitted sender) smtp.mailfrom=xu.xin@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=t5K6DdlJMPVxwqu+fHG1ucFDEqlhiQkNhBNytGDcUMc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797244951; v=1; x=1797849751;
 b=Yb9+F3/NtQjP9FsifAgKW6F8nHaHeOMYDSaGzFu2XLgoPqaYTj62/QCZ6RgFRjkB0PAE5++0
 z71qTI0G8PrZN2C82HIfdx1ITxpLFb+9fPQxLrP/G1Q3XqrzYsDyl4ilC1YDFfJ8o/pVjvpPVcs
 2LzJTxLwCTq294pnZ/r901eA=
X-Envelope-To: linux-mm@kvack.org
Received: by mta11.migadu.com with ESMTPS id 006b31ffcb68ed01;
	Mon, 14 Dec 2026 10:42:30 +0000
X-Mizu-Trace-ID: 006b31ffcb68ed01
X-Migadu-Flow: FLOW_OUT
From: xu.xin@linux.dev
To: xu.xin@linux.dev
Cc: chengming.zhou@linux.dev,
	david@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	Jinjiang Tu <tujinjiang@huawei.com>
Subject: [PATCH v3 4/6] ksm: add only_merge_zero_pages to merge only empty anonymous pages
Date: Mon, 14 Dec 2026 18:42:19 +0800
Message-Id: <20261214104219.403744-1-xu.xin@linux.dev>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214103817.402352-1-xu.xin@linux.dev>
References: <20261214103817.402352-1-xu.xin@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 7jwyt9oucq5mcm5r1q595br8bptmdggj
X-Rspamd-Queue-Id: 6FA65A000B
X-HE-Tag: 1797244952-790588
X-HE-Meta: U2FsdGVkX1/una+lva+k8/hu9Q4oT4j9ssLRO9UW/G17tYjYbyMITtbTButCgnLuh518hFxFsgeAWglF3IGwyBPAgxGco9qFhUX5gx4tixeu4cxlv+xJcgBYeSJLIZXkB7WXO+SbIQ4fTobjcbHjFa/ooPsND2Sf3xXk+fWqW3asulZIR7b+hC6Fbirr+PZGddhzLPHzNqvb13bXMIU19Qkb/K0Mpz7Rl24//c5j5knQMM0JL9Jc0UlnqnFvDtKuaLXaefNYUfRx0ygRs21/GBBDsy8QlB47LsHikMu6mf3m3ambC8kedUxsqk7dS64vx/a7KEMoa6mMWSQ0O3wVpO3ZpojvNJIa+rs//lKg0G9MX2NPM4a0+903TmA9OCOD1vewGhEB4CNzWEwlck7X54y01mlx5JJ0rfIrD2aMI/CPRg+H29Z8p98amq+TWeW2BbD3mb8w0AdWY+8wX7VLPWIEChOR0LxmEqLiwOIgQF8jVc2PR+GJBl/y/7Gmhg/C62rHnG0g+yQCdcX1LB35iZqomXF1kyRKukeMTHnOmSyTHf8y7oH5t5kZ/OuPpUwFBr2KoognbgvnlP/kSHoF62BF0UTKk505wnb/4xkg3Wi6KMecJSU/uMgMvgxR0evvJW+UZVTYOQ0yc9CCN7HSS+qa8LKAT7GJ2eBco36JJNDvTA4z1Ex3oOETT0gziXNw4LVJmt7q5xRZfffb0jznTKgtHXjOH7qOvJtsEn9Q045iSYfrh8B7paDISm7HZUVi4ED0KZOa8Fq9S9RXiyqxkhbT0S5oNKH7RepZPCA02/9pm3drQEu6Svwhg8DUoKP+oCF3hFQ7L2kPVfhJd0XO3zRLiYkbfvgSVwcpnBDXCZP89DSEOz5XkIdfTLdk1YIK4+lLySPl14IdlmcSonqAaFIqprKaauzYQeHSU8lRdLP+PJCUcKDbDDjgK0tJ1wNRkiZJGn5WFVxnn05M91A
 a2L1M/3d
 +8VlLIk3uxxzfj+xVB5EHhdLxkPsHtNRVZxofpqWNpPdxuKs6tFzn5q6kwdQ4lWByV9PBKveKtkfY4fQTxCAhdsMj7nHpFQK7j1jqzCyiWKUufBcJuNelln6Xw2WZIOMQD6EWqfGby4cSH5IhTHpDC3Dh/kbeczU1rgPSoKBMuxcrxkpviUikPR2SeCLnNpr0iFL8brEpVzwJRmar6fi8faI9cyIpimy6alrqP8N4TOBGZFeH1F4+n//84UbgQrh7UK+dJSER5evcbnPHXpGKrie5GX97+WJqIOUNuywqk0LEO6lSTWy08iJpVdmgnRMOYfykGU8wAhG3mL6fHwrIW+Os68FNlCfzTkilDgwLz1r59a/vPbDQRwW0uzU3tHipmYLKB7VlVjGDNiTXe4bw4NUNZyaa/pM9/1Il6i2+KIXUPcFri4Hs8T9GU3ygrJdvJxvuK6/23LZjKGHVGDiA/WgherJ363MXEc4cg8pWCEAWdej3DlWRVJp7N4PmdmsasKR+
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Xu Xin (vivo)" <xu.xin@linux.dev>

Add a new sysfs attribute, /sys/kernel/mm/ksm/only_merge_zero_pages,
which, when enabled, makes ksmd merge only empty (zeroed) anonymous
pages with the kernel zero page and skip the stable and unstable trees
entirely for pages that carry data.

The attribute requires use_zero_pages to be 1, and the two are kept
consistent by symmetric constraints: it cannot be enabled while
use_zero_pages is 0 (-EINVAL), and use_zero_pages cannot be turned off
while it is active (-EBUSY). Both store handlers take ksm_thread_mutex
around their check-and-set so that a concurrent write to the two
attributes cannot leave use_zero_pages=0 and only_merge_zero_pages=1,
a state in which ksmd would scan and checksum pages but never merge
any. The new attribute can be changed at any time, but the new mode
only takes effect at the start of the next scan cycle: the scan
cycle in progress continues merging under the previous mode.

This is aimed at memory-constrained systems such as Android and
embedded devices, where zero-filled anonymous pages are the largest
source of duplicate anonymous memory. Merging them with the kernel
zero page frees a significant amount of physical memory, and skipping
the tree operations for data-bearing pages reduces both the CPU time
and the rhashtable memory footprint of ksmd. It also shrinks the KSM
side-channel attack surface, since only zero pages are ever merged.

Signed-off-by: Xu Xin (vivo) <xu.xin@linux.dev>
Co-developed-by: Jinjiang Tu <tujinjiang@huawei.com>
Signed-off-by: Jinjiang Tu <tujinjiang@huawei.com>
---
 Documentation/admin-guide/mm/ksm.rst |  33 ++++-
 mm/ksm.c                             | 185 ++++++++++++++++++++++++++-
 2 files changed, 212 insertions(+), 6 deletions(-)

diff --git a/Documentation/admin-guide/mm/ksm.rst b/Documentation/admin-guide/mm/ksm.rst
index 079db28bfc5b..80d058034897 100644
--- a/Documentation/admin-guide/mm/ksm.rst
+++ b/Documentation/admin-guide/mm/ksm.rst
@@ -131,10 +131,41 @@ use_zero_pages
         KSM for some workloads, for example if the checksums of pages
         candidate for merging match the checksum of an empty
         page. This setting can be changed at any time, it is only
-        effective for pages merged after the change.
+        effective for pages merged after the change. Turning this off
+        while ``only_merge_zero_pages`` is enabled fails with EBUSY;
+        clear ``only_merge_zero_pages`` first.
 
         Default: 0 (normal KSM behaviour as in earlier releases)
 
+only_merge_zero_pages
+        specifies whether ksmd should only merge empty (zeroed)
+        anonymous pages, with the kernel zero page, and skip the stable
+        and unstable trees entirely for pages that carry data. This
+        requires ``use_zero_pages`` to be 1; it cannot be enabled while
+        ``use_zero_pages`` is 0, and ``use_zero_pages`` cannot be turned
+        off while it is enabled (the write fails with EBUSY).
+
+        This is useful on memory-constrained systems (e.g. Android and
+        embedded devices) where the main source of duplicate anonymous
+        memory is zero-filled pages produced by userspace allocators
+        (for example the zeroing of freshly allocated Java objects and
+        buffers in the ART heap, ``calloc``/``memset`` in native code,
+        and pre-allocated media buffers). Merging only those pages
+        avoids the per-page cost of searching and inserting into the
+        stable and unstable trees for data-bearing pages, which reduces
+        the CPU and memory overhead of ksmd. It also shrinks the KSM
+        side-channel attack surface, since only zero pages are ever
+        merged and the sharing state of data-bearing pages is no longer
+        observable through KSM.
+
+        This setting can be changed at any time, though it only takes
+        effect at the start of the next full scan cycle. Pages scanned
+        during the remainder of the current cycle will continue to be
+        processed under the previous mode (so non-zero pages may still
+        be merged until the next cycle begins).
+
+        Default: 0 (normal KSM behaviour)
+
 max_page_sharing
         Maximum sharing allowed for each KSM page. This enforces a
         deduplication limit to avoid high latency for virtual memory
diff --git a/mm/ksm.c b/mm/ksm.c
index bf8ef2df1d04..db05db980314 100644
--- a/mm/ksm.c
+++ b/mm/ksm.c
@@ -297,6 +297,13 @@ static unsigned int zero_checksum __read_mostly;
 /* Whether to merge empty (zeroed) pages with actual zero pages */
 static bool ksm_use_zero_pages __read_mostly;
 
+/*
+ * When set, ksmd only merges empty (zeroed) anonymous pages with the kernel
+ * zero page and skips the stable/unstable tree entirely for pages that carry
+ * data. This requires ksm_use_zero_pages to be enabled.
+ */
+static bool ksm_only_merge_zero_pages __read_mostly;
+
 /* Skip pages that couldn't be de-duplicated previously */
 /* Default to true at least temporarily, for testing */
 static bool ksm_smart_scan = true;
@@ -1657,6 +1664,23 @@ static int try_to_merge_with_zero_page(struct ksm_rmap_item *rmap_item,
 	return err;
 }
 
+static void direct_merge_with_zero_page(struct mm_struct *mm,
+					 unsigned long addr,
+					 struct page *page)
+{
+	struct vm_area_struct *vma;
+
+	mmap_read_lock(mm);
+	vma = find_mergeable_vma(mm, addr);
+	if (vma) {
+		int err = try_to_merge_one_page(vma, addr, page,
+					    ZERO_PAGE(addr));
+		trace_ksm_merge_one_page(page_to_pfn(ZERO_PAGE(addr)),
+					 NULL, mm, err);
+	}
+	mmap_read_unlock(mm);
+}
+
 /*
  * try_to_merge_with_ksm_page - like try_to_merge_two_pages,
  * but no new kernel page is allocated: kpage must already be a ksm page.
@@ -2941,6 +2965,98 @@ static struct ksm_rmap_item *scan_get_next_rmap_item(struct page **page)
 	return NULL;
 }
 
+static struct page *scan_get_next_page(struct mm_struct **mm,
+				       unsigned long *addr)
+{
+	struct ksm_mm_slot *mm_slot;
+	struct mm_slot *slot;
+	struct vm_area_struct *vma;
+	struct vma_iterator vmi;
+
+	if (list_empty(&ksm_mm_head.slot.mm_node))
+		return NULL;
+
+	mm_slot = ksm_scan.mm_slot;
+	if (scan_should_start_new_cycle()) {
+		advisor_start_scan();
+		trace_ksm_start_scan(ksm_scan.seqnr, ksm_rmap_items);
+
+		/*
+		 * A number of pages can hang around indefinitely in per-cpu
+		 * LRU cache, raised page count preventing write_protect_page
+		 * from merging them: drain them here as
+		 * scan_get_next_rmap_item() does.
+		 */
+		lru_add_drain_all();
+
+		mm_slot = scan_get_first_mm();
+		if (!mm_slot)
+			return NULL;
+next_mm:
+		ksm_scan.address = 0;
+	}
+
+	slot = &mm_slot->slot;
+	*mm = slot->mm;
+	vma_iter_init(&vmi, *mm, ksm_scan.address);
+
+	mmap_read_lock(*mm);
+	if (ksm_test_exit(*mm))
+		goto no_vmas;
+
+	for_each_vma(vmi, vma) {
+		if (!vma_test(vma, VMA_MERGEABLE_BIT))
+			continue;
+		if (ksm_scan.address < vma->vm_start)
+			ksm_scan.address = vma->vm_start;
+		if (!vma_has_anon_rmap(vma))
+			ksm_scan.address = vma->vm_end;
+
+		while (ksm_scan.address < vma->vm_end) {
+			struct page *tmp_page;
+			struct folio *folio;
+
+			if (ksm_test_exit(*mm))
+				goto no_vmas;
+
+			tmp_page = ksm_scan_vma_next_page(vma, ksm_scan.address,
+							  &ksm_scan.address,
+							  &folio);
+			if (tmp_page) {
+				flush_anon_page(vma, tmp_page, ksm_scan.address);
+				flush_dcache_page(tmp_page);
+
+				*addr = ksm_scan.address;
+				ksm_scan.address += PAGE_SIZE;
+				mmap_read_unlock(*mm);
+				return tmp_page;
+			}
+			ksm_scan.address += PAGE_SIZE;
+			cond_resched();
+		}
+	}
+
+	if (ksm_test_exit(*mm)) {
+no_vmas:
+		ksm_scan.address = 0;
+	}
+
+	ksm_scan_to_next_mm_slot(mm_slot, *mm, ksm_scan.address == 0);
+
+	/* Repeat until we've completed scanning the whole list */
+	mm_slot = ksm_scan.mm_slot;
+	if (!scan_should_start_new_cycle())
+		goto next_mm;
+
+	advisor_stop_scan();
+
+	trace_ksm_stop_scan(ksm_scan.seqnr, ksm_rmap_items);
+	ksm_scan.seqnr++;
+	return NULL;
+}
+
+static bool ksm_scan_zero_mode;
+
 /**
  * ksm_do_scan  - the ksm scanner main worker function.
  * @scan_npages:  number of pages we want to scan before we return.
@@ -2948,15 +3064,32 @@ static struct ksm_rmap_item *scan_get_next_rmap_item(struct page **page)
 static void ksm_do_scan(unsigned int scan_npages)
 {
 	struct ksm_rmap_item *rmap_item;
+	struct mm_struct *mm;
+	unsigned long addr;
 	struct page *page;
 
 	while (scan_npages-- && likely(!freezing(current))) {
 		cond_resched();
-		rmap_item = scan_get_next_rmap_item(&page);
-		if (!rmap_item)
-			return;
-		cmp_and_merge_page(page, rmap_item);
-		put_page(page);
+
+		/* It's safe to switch scanning-mode only at the start of cycle */
+		if (scan_should_start_new_cycle())
+			ksm_scan_zero_mode = ksm_only_merge_zero_pages;
+
+		if (ksm_scan_zero_mode) {
+			page = scan_get_next_page(&mm, &addr);
+			if (!page)
+				return;
+			if (pages_identical(page, ZERO_PAGE(addr)))
+				direct_merge_with_zero_page(mm, addr, page);
+			put_page(page);
+		} else {
+			rmap_item = scan_get_next_rmap_item(&page);
+			if (!rmap_item)
+				return;
+			cmp_and_merge_page(page, rmap_item);
+			put_page(page);
+		}
+
 		ksm_pages_scanned++;
 	}
 }
@@ -3837,12 +3970,53 @@ static ssize_t use_zero_pages_store(struct kobject *kobj,
 	if (err)
 		return -EINVAL;
 
+	mutex_lock(&ksm_thread_mutex);
+	if (!value && ksm_only_merge_zero_pages) {
+		mutex_unlock(&ksm_thread_mutex);
+		return -EBUSY;
+	}
 	ksm_use_zero_pages = value;
+	mutex_unlock(&ksm_thread_mutex);
 
 	return count;
 }
 KSM_ATTR(use_zero_pages);
 
+static ssize_t only_merge_zero_pages_show(struct kobject *kobj,
+					  struct kobj_attribute *attr, char *buf)
+{
+	return sysfs_emit(buf, "%u\n", ksm_only_merge_zero_pages);
+}
+static ssize_t only_merge_zero_pages_store(struct kobject *kobj,
+					   struct kobj_attribute *attr,
+					   const char *buf, size_t count)
+{
+	int err;
+	bool value;
+
+	err = kstrtobool(buf, &value);
+	if (err)
+		return -EINVAL;
+
+	/*
+	 * Take ksm_thread_mutex so that this check-and-set is serialized
+	 * against use_zero_pages_store(), which reads ksm_only_merge_zero_pages
+	 * under the same lock.
+	 */
+	mutex_lock(&ksm_thread_mutex);
+	if (value && !ksm_use_zero_pages) {
+		mutex_unlock(&ksm_thread_mutex);
+		pr_warn_once("ksm: only_merge_zero_pages can only be enabled "
+			     "when use_zero_pages is 1\n");
+		return -EINVAL;
+	}
+	ksm_only_merge_zero_pages = value;
+	mutex_unlock(&ksm_thread_mutex);
+
+	return count;
+}
+KSM_ATTR(only_merge_zero_pages);
+
 static ssize_t max_page_sharing_show(struct kobject *kobj,
 				     struct kobj_attribute *attr, char *buf)
 {
@@ -4168,6 +4342,7 @@ static struct attribute *ksm_attrs[] = {
 	&stable_node_dups_attr.attr,
 	&stable_node_chains_prune_millisecs_attr.attr,
 	&use_zero_pages_attr.attr,
+	&only_merge_zero_pages_attr.attr,
 	&general_profit_attr.attr,
 	&smart_scan_attr.attr,
 	&advisor_mode_attr.attr,
-- 
2.34.1


