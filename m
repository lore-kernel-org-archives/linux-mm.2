Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AE442606A32D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 08:16:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ustc.edu header.i=@ustc.edu header.a=rsa-sha256 header.s=default header.b=Fa5YgCPg
Received: by kanga.kvack.org (Postfix)
	id CA0816B05B3; Wed,  9 Dec 2026 03:16:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C2A436B05B6; Wed,  9 Dec 2026 03:16:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AF27A6B05B7; Wed,  9 Dec 2026 03:16:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 459686B05B3
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 03:16:18 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id CAF8D8032C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 08:16:17 +0000 (UTC)
X-FDA: 85523737194.30.8EAEDEF
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	by imf13.hostedemail.com (Postfix) with ESMTP id 179C520007
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 08:16:13 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=ustc.edu header.s=default header.b=Fa5YgCPg;
	dmarc=pass (policy=none) header.from=ustc.edu;
	spf=pass (imf13.hostedemail.com: domain of luochunsheng@ustc.edu designates 45.254.49.198 as permitted sender) smtp.mailfrom=luochunsheng@ustc.edu
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796804176;
	b=iPagMNTgcTFNrxfpd6goWT6JY55rGq5t7eskCU/gdo+MgpOHmgHj/sP4tR8pstlH4c7D7i
	euobrSNAYcaHitWfyONP8/J34lT9NeJ7s/rxOhQwQbCuhkH5b+XOJ+xqaijsP41MqYxlNx
	Q7Ybmb9w8uobt7pZn89SO86gyzg1pGc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796804176;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=ClhDGViSv/adUSJa52YCtQwLLUOYBzIKgxW3E8P3ynA=;
	b=cmOytgh9XDIqR0p/UG8Lm54EGY2rAV3OHBX/xugjihpYHiWmjH+3zB3Q4BpbM1ceHZ4c1j
	WDZBVDENqlW8HM5HvJr9vjP4sHkWyxpo6D0vSNAZJEtAeEPNtev7iacxLgc7r0TmuHckJ0
	afpkwZDADUHNwKjw8nraF/A4fckKHoQ=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=ustc.edu header.s=default header.b=Fa5YgCPg;
	dmarc=pass (policy=none) header.from=ustc.edu;
	spf=pass (imf13.hostedemail.com: domain of luochunsheng@ustc.edu designates 45.254.49.198 as permitted sender) smtp.mailfrom=luochunsheng@ustc.edu
Received: from localhost (unknown [101.226.143.244])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7047ebf9c;
	Wed, 9 Dec 2026 16:16:03 +0800 (GMT+08:00)
From: Chunsheng Luo <luochunsheng@ustc.edu>
To: Hugh Dickins <hughd@google.com>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Chunsheng Luo <luffyluo@tencent.com>
Subject: [PATCH] shmem: avoid materializing holes in private shmem mappings
Date: Wed,  9 Dec 2026 16:15:55 +0800
Message-ID: <20261209081555.763924-1-luochunsheng@ustc.edu>
X-Mailer: git-send-email 2.43.7
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa259dfb8c503a2kunm76e7aa1337cdd
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaHhkfVkNMHkpJGkpPSRhCH1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVSUlNVUpPSFVJT09ZV1kWGg8SFR0UWUFZT0tIVUpLSU
	9PT0hVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=Fa5YgCPgkLrXPSeSnbaxcetJ0Gft59+fGm0+X9NzeWaL9FeU/MM28fi+BqlFwKKsEFioxKxuM4OqOU01J3IxZfbZQrDbQfiZuglbizBwu3VuGvSzYFsFFxVU//GYZ1Z/N9wYqrevHm8WVhaBP3CbUa1igDG2wsERWxm/rj4iR8Y=; c=relaxed/relaxed; s=default; d=ustc.edu; v=1;
	bh=ClhDGViSv/adUSJa52YCtQwLLUOYBzIKgxW3E8P3ynA=;
	h=date:mime-version:subject:message-id:from;
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: yzc1ezhabt9kqwfcaq11uorqfrj7szat
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 179C520007
X-HE-Tag: 1796804173-649828
X-HE-Meta: U2FsdGVkX18DNhv51kck3oCYxT47AZrI0Cfc4a4+Dyn9yhk/0f8xQXj2yF92r1m5SD5ci/30M0T78vzSniXcBDw06dveY8jSOzxftpaiEzC3ELuE0Dinn3d6knse/Lo1BB+jP5nxVnMOx7bcPEYFh7ZxpC0J+BXei0pVxfmgWS6GxPXB38CYX3XHefIO4rnxpV3PEGnHvrN4CdEW1NpjIrgqWY745kQQPolfqzL9MxpiqYtqpYvF69SMcMiBwwUdASnVUjGk1zSUFtPBRezz3Ezz7cQNoINdTyXwXuTTTBmV/5T4y+g0gG/GCCy2vICH+trWWXThiPv5P0WBXvGs9CK5aEefhh5z4eP/fpE1jLZY5BQMxsUpDhx8yASrDWXU35CBvZZ62VhT2Ohf9nDb4lFOyd5OifltVFj2dvc5A34sPOk8maBMxvgI3t90jK7wkpsaGayMd79slLDtvvo1dnpHmpfHHKgMM6B5KLf9WQCLInGk5hK0jkwLUte9oEzBHFOkl3mnFNFvT3f9U0hSRd+Roijy39+LXplYUBw+WtD/GzEzEET5pIvwjfZhjh+Ie6t0sd+qLLFv3LIxAwBR0wyNwMVVNMYITFM52+UVeKMB5bvyTohUCbVSwfeufSI/yA35XzLnegdP6hiuEVyPOQEp9fuS+EspHaSiNnHsU+FSELH91qfHfWsw376U5I91h2u5rKweqo0xV+71hjKK2RfSfddA1gsZFfyc9fDYpT4Nk5YPpei/5ohynSN7H8ibyYSISEgTsybgkQD2J2Z0vebcySedNAM9BdCmFeMgZpivTUOv2PUy8K3EwcMN7At7CHCJddD4vgdqRaJIdAnmNhrs6gp6947ics/9hpx0PVum1sFb+jmN5WWet+a/w+DXp5deJGIMyDvu5ZMlgJOS+3xBINtxu+qIlU7POXUy3WE9XF3vMD0zZub2a9bMJ7/fcN4RwyKskB2p8pA+jR0
 ibhdppXT
 tdYp+J3iamKuaRGsYctoHXKwc1ojVkuWgiz8pdkjW64024Ad6w781Pl4PQNrFgCu/k4lolOqMdAiFRPI4yNrpdkS8FSaeP2H89GJ4sR3G7xcvVOuxKk8k5bXtH4MqdOjbZWsBLsxeVwHq4bQLTTJjSSA1UYDjQSQA/sdXyOKGa806IGJrEA/YDmRrUiAp4trRbpR8odhf7eQ6oGhQWphhAxYS0FMB/eDd4wH6V3+QBSJq7p4xJ1esFWbfpsMA35YBw7bHHTvhOawTlN7jfDe0k3Wzjn5nNQDOOeu/DdSVTzVkAuNmp1P6aYSfBxj2BVpRBoQm9SwiHa7Y3WHvPTWhNgOPRhJQcYmrk7L1L5UxAeqanx6aHFrPgALGLCgkuLyYvCjYFINskpb4FVgztzi1NLUEfc7b44FQT2PTjHgnEKBd/UJPw61CNnQWAg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chunsheng Luo <luffyluo@tencent.com>

A hole in a private mapping of a tmpfs file is logically all-zeroes. The
fault path nevertheless allocated a page-cache folio to back it, which
accounted i_blocks and, on a write fault, was then COW'd into a private
anonymous page - charging memory twice for zero data.

This matters for sandbox workloads that keep a sparse VM memory template
in tmpfs and restore many sandboxes from it with mmap(MAP_PRIVATE): as the
guest reads and writes its memory, the template's holes are replaced by
real page-cache folios even though the mapping is private, so the template
stops being sparse and tmpfs memory usage keeps growing.

Handle the hole directly in shmem_fault():

 - read fault: map the shared zero page read-only, mirroring the
   zero-page path in do_anonymous_page();

 - write fault: zero-fill the already preallocated COW page and finish
   the fault with VM_FAULT_DONE_COW.

Shared mappings and non-hole pages keep using the existing
shmem_get_folio_gfp() path. The hole handling is skipped when
mm_forbids_zeropage() is set, the mapping's pgoff is out of the file's
i_size, or a swap entry is present.

Signed-off-by: Chunsheng Luo <luffyluo@tencent.com>
---
 mm/shmem.c | 98 +++++++++++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 97 insertions(+), 1 deletion(-)

diff --git a/mm/shmem.c b/mm/shmem.c
index 3129210eab96..dddf55665b14 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -2715,9 +2715,63 @@ static vm_fault_t shmem_falloc_wait(struct vm_fault *vmf, struct inode *inode)
 	return ret;
 }
 
+/*
+ * Map the shared zero page read-only for a private read fault on a hole.
+ * This mirrors the zero-page path in do_anonymous_page(): a hole in a
+ * private mapping is logically all-zeroes and must not be materialized
+ * into the page cache.
+ */
+static vm_fault_t shmem_fault_zeropage(struct vm_fault *vmf)
+{
+	struct vm_area_struct *vma = vmf->vma;
+	struct mm_struct *mm = vma->vm_mm;
+	unsigned long addr = vmf->address;
+	pte_t entry;
+	vm_fault_t ret = 0;
+
+	if (pte_alloc(mm, vmf->pmd))
+		return VM_FAULT_OOM;
+
+	entry = pte_mkspecial(pfn_pte(my_zero_pfn(addr), vma->vm_page_prot));
+
+	vmf->pte = pte_offset_map_lock(mm, vmf->pmd, addr, &vmf->ptl);
+	if (!vmf->pte)
+		return VM_FAULT_NOPAGE;
+
+	if ((vmf->flags & FAULT_FLAG_ORIG_PTE_VALID) ?
+	    !pte_same(ptep_get(vmf->pte), vmf->orig_pte) :
+	    !pte_none(ptep_get(vmf->pte))) {
+		update_mmu_tlb(vma, addr, vmf->pte);
+		goto unlock;
+	}
+
+	if (unlikely(test_bit(MMF_UNSTABLE, &mm->flags)))
+		ret = VM_FAULT_SIGBUS;
+	if (ret)
+		goto unlock;
+
+	if (userfaultfd_missing(vma)) {
+		pte_unmap_unlock(vmf->pte, vmf->ptl);
+		return handle_userfault(vmf, VM_UFFD_MISSING);
+	}
+
+	if (userfaultfd_wp(vma) &&
+	    (vmf->flags & FAULT_FLAG_ORIG_PTE_VALID) &&
+	    pte_marker_uffd_wp(vmf->orig_pte))
+		entry = pte_mkuffd_wp(entry);
+
+	set_ptes(mm, addr, vmf->pte, entry, 1);
+	update_mmu_cache_range(vmf, vma, addr, vmf->pte, 1);
+	ret = VM_FAULT_NOPAGE;
+unlock:
+	pte_unmap_unlock(vmf->pte, vmf->ptl);
+	return ret;
+}
+
 static vm_fault_t shmem_fault(struct vm_fault *vmf)
 {
-	struct inode *inode = file_inode(vmf->vma->vm_file);
+	struct vm_area_struct *vma = vmf->vma;
+	struct inode *inode = file_inode(vma->vm_file);
 	gfp_t gfp = mapping_gfp_mask(inode->i_mapping);
 	struct folio *folio = NULL;
 	vm_fault_t ret = 0;
@@ -2734,6 +2788,48 @@ static vm_fault_t shmem_fault(struct vm_fault *vmf)
 	}
 
 	WARN_ON_ONCE(vmf->page != NULL);
+
+	/*
+	 * A hole in a private mapping is logically all-zeroes. Avoid
+	 * materializing it into the page cache (which would account i_blocks
+	 * and, on a write fault, still COW into a private anonymous page,
+	 * costing double memory): map the shared zero page for reads, and
+	 * zero-fill the COW page for writes.
+	 */
+	if (!(vma->vm_flags & VM_SHARED) &&
+	    vmf->pgoff <= (MAX_LFS_FILESIZE >> PAGE_SHIFT) &&
+	    ((loff_t)vmf->pgoff << PAGE_SHIFT) < i_size_read(inode)) {
+		folio = filemap_get_entry(inode->i_mapping, vmf->pgoff);
+		if (!folio) {
+			if (unlikely(userfaultfd_missing(vma)))
+				return handle_userfault(vmf, VM_UFFD_MISSING);
+
+			if (vmf->flags & FAULT_FLAG_WRITE) {
+				/* Private write: zero-fill the COW page. */
+				if (WARN_ON_ONCE(!vmf->cow_page))
+					return VM_FAULT_SIGBUS;
+				clear_user_highpage(vmf->cow_page,
+						   vmf->address);
+				__folio_mark_uptodate(
+					page_folio(vmf->cow_page));
+				ret = finish_fault(vmf);
+				if (!ret)
+					return VM_FAULT_DONE_COW;
+				/*
+				 * do_cow_fault() only releases vmf->cow_page
+				 * if @ret carries VM_FAULT_ERROR.
+				 */
+				return ret;
+			}
+
+			/* Private read: map the shared zero page. */
+			if (!mm_forbids_zeropage(vma->vm_mm))
+				return shmem_fault_zeropage(vmf);
+		} else if (!xa_is_value(folio)) {
+			folio_put(folio);
+		}
+	}
+
 	err = shmem_get_folio_gfp(inode, vmf->pgoff, 0, &folio, SGP_CACHE,
 				  gfp, vmf, &ret);
 	if (err)
-- 
2.43.7


