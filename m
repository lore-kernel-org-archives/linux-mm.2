Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C379F606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 07:47:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XGaZ1oAX
Received: by kanga.kvack.org (Postfix)
	id DB1696B05B2; Tue,  1 Dec 2026 02:47:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D5F426B05B3; Tue,  1 Dec 2026 02:47:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C9E7C6B05B4; Tue,  1 Dec 2026 02:47:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6A1906B05B2
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 02:47:09 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 0200D140D61
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 07:47:08 +0000 (UTC)
X-FDA: 85494633378.06.E1D4B23
Received: from mta0.migadu.com (out-94.mta0.migadu.com [91.218.175.94])
	by imf24.hostedemail.com (Postfix) with ESMTP id 08AB6180007
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 07:47:06 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=XGaZ1oAX;
	spf=pass (imf24.hostedemail.com: domain of xu.xin@linux.dev designates 91.218.175.94 as permitted sender) smtp.mailfrom=xu.xin@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796111227;
	b=aj496lB9SMkqz5Mz1CYB76n7zwQNw8rsWgs0UrF/dCqpF+ZuddMlxgnbp1+Lq9rtEFJl68
	OTVaST3F9n0t5+MCA84646MYSUA3IWkPvWSyx2G7rqinnQHBXI02FJ293N41g40zQkI2SP
	973mk1/b4uC4ytpF4fRWeL6gstaK0Ro=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796111227;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DTVaXjhs5gdAsXVZFv9GAIPmU8OePOkJQhNa92fm3bQ=;
	b=G/wSAFQnVqDxKuZzpBH23zWiFGI1ZG3QDWrR2G1FaK5UAMPhgZBTXher269kyAkk2Sfd73
	USQpCA1FFvH0vZU7qC4xZVlD8ZylZTj5RfqVauecycgvfN/Z77igsExbH4fsgdrLJQzfoM
	QOngkEdHOeskl8AfpAyM55FKjhlEzf4=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=XGaZ1oAX;
	spf=pass (imf24.hostedemail.com: domain of xu.xin@linux.dev designates 91.218.175.94 as permitted sender) smtp.mailfrom=xu.xin@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=U38oYndYil2ULITTdIg/oomXGjuTbOBTinLWcIevMGM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796111225; v=1; x=1796716025;
 b=XGaZ1oAXiK+Ypmg8I2y+RSZw1vEeGsyyMBRlu+4EwBlkYS4W/1NNVfBzCgVeFRZTtR/fl77f
 B0gukdXxF15C9WBFOvpZ7/VB4M1l5vHVQUWstgIjiqNrWAFQqXYtpreCZu2ncWN1OLucFcjIq9+
 sjDvv8XbNEngmDSbMmrBgoS0=
X-Envelope-To: linux-mm@kvack.org
Received: by mta10.migadu.com with ESMTPS id 4db61732b2d6be8e;
	Tue, 01 Dec 2026 07:47:05 +0000
X-Mizu-Trace-ID: 4db61732b2d6be8e
X-Migadu-Flow: FLOW_OUT
From: xu.xin@linux.dev
To: xu.xin@linux.dev
Cc: akpm@linux-foundation.org,
	chengming.zhou@linux.dev,
	david@kernel.org,
	kmehltretter@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	stable@vger.kernel.org
Subject: [PATCH v5 1/3] mm/ksm: do not inherit ksm_zero_pages counter or PTE markers on fork
Date: Tue,  1 Dec 2026 15:46:53 +0800
Message-Id: <20261201074653.540214-1-xu.xin@linux.dev>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201074524.539495-1-xu.xin@linux.dev>
References: <20261201074524.539495-1-xu.xin@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: 08AB6180007
X-Rspam-User:
X-Stat-Signature: j9nb7ng4rx4o4agm8r59nnbbbfxt6sj6
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796111226-795306
X-HE-Meta: U2FsdGVkX19xT7TZUy96hR6inP9cPKlMT699gUbo8XAobNQ018mun9DqWauPIm1Vkm2iM5FBLjoOD/wZ/AShNzlzInz1CvUw1ybAfEjZEfbq+/Lkm7D1Af0MiX3LE/egVPhc/DFaIPr2DesMKMh9w3iEHDnkxf8ngySdppsP8QxkKUvLlfnRvHMxffkqV8Qrm6VTlpHehepY8w/eN5jMQIhELds9SwPFwYYlcFoDjB5DF3BdCj7UaebUgCKmmoJbP+0lUvhDemZ7dkv3zMd1NoiO4A69d4SnNfHPS485LNvanQlGCz6nsyxl9cIIqwbDPAuO1s8Taes70R3odL4lgWzJaIC1LLAsZjrMghu7dDv1V22NaEI7tmijmm9RwBiYJEdFzNUJonvrAkmpDs3WvqskwDkmmCxrAgyWKi1NY7LMG71jdA8nep7/OMOK95BJ9xvAZKqRJpxW4WWAFi17WuR2G+5G6cpvMq9XQAJFFyBc2CYipXkV2I3XqpskPnVQYF7FpA6VqoOgCoZntJPBSYbUyWG/s+xEjrvsDqk78fjRsyuQe9Xe54ZJJOVkY0hcCce8BOK66gYJIHQItSE5l3o6RbPJlu7YziOCqwhPy39T+boU0UBOcTDal/xc5bJCoqf08bhnB7ltblDCGZv/yrG+WkWWnofx7ZzJG+sZJuTp+AXa9rFhs8EuGwipTxgvvps69wP/rNeY7NBIxjoqo6vp+lR6S5PQxcFHumK4GlWHVbCMgbGCB+jvwCnoipIV4Ph7v5VKM8PLxVa3mHNQK+IgJjWb781CXebBIbfYSxQI2ZavroXGNjjCVv8Wa/Mit/YTgi9hlW1y4ojU3VypE6JzOyPBLRynqhS39Z2wZgLsg0nBU69u6psA/jjArJkE2Fvi1t4WHAJ1sH8PTWD9EMLY0TWZsbw0BaURPvkq9oNG2LkKYPAXZ1qtvnaJDds3vPxvdjtdzG8dADunxcw
 QY+pSaaE
 Whk0W8pKtt4NpKtem8OigzMPynziFAwS87HhspendQnFBDm03B9dFFM6lqRqglYaKXhKJ59gHRWejdK0X4xrZEzrzdhfmMrOr6yXKBOekZMYoTSlvg900JPJfnN+mUwD9Tjfa7xi1T8XKjYivSdwPb7KQp4n0lTg4fsKNonwnqi6/hyhJyNDP6H28T6l16c3zJoAm0Rdeb+WyCyUMge67pRMfA617xuE7lebBfAm6V4MTXQti7+PcqaDJNbgO4Hm+wuU1uyMZD0x768JMfQFNDF0hrtg6ilb/kmyDmmgNbBnQjGiEa0z0H4lrUnCWc5AlUTg4+wFOrSMHzcTbRkCyfeVfi7f9Ag10pzvV0r5fPNZbq0427FtwpaGbnRoTgw1zJ0+85+S5svHbM99KCuyjTpFk9TEKvAGetFI4kXzYrSg9onkHuHJBcdumBIc0TXR51mX7JgjoDy++R+qIVPWcSVy1v6PlNGZ415kJo4BTo8iyLWPOlT+L5BnFZcjUpB9nPDjVIS6ARJ6T8ciU57KhoD7mFWxoujiW+Ktir3joWoNOU+Y=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Xu Xin (vivo)" <xu.xin@linux.dev>

As documented in Documentation/admin-guide/mm/ksm.rst, ksm_zero_pages
accounts only for zero pages actually placed by KSM.  However, the
current implementation wrongly accounts for forked zero-page PTEs as
KSM's contribution, inflating both the child's per-mm counter and the
global ksm_zero_pages counter.

Originally, commit e2942062e01d ("ksm: count all zero pages placed by
KSM") marked KSM-placed zero-page PTEs with the dirty bit for unmap
accounting, but forgot to clear this marker during fork().  Later, to
prevent ksm_might_unmap_zero_page() from underflowing the counters on
child exit[1], commit 4d6fc29f3634 ("mm/ksm: fix incorrect KSM counter
handling in mm_struct during fork") kept the child's inherited per-mm
counter and added it to the global counter.

Instead of inflating the counters, fix the root cause by resetting the
child's mm->ksm_zero_pages to 0 in ksm_fork() and clearing the KSM
zero-page marker via ksm_fork_pte() when copying present PTEs in
copy_present_ptes().  With the marker cleared,
ksm_might_unmap_zero_page() will not decrement the counters on child
exit, MADV_UNMERGEABLE in the child will not unnecessarily unshare
inherited zero pages, and the global counter remains untouched.

[1] https://lore.kernel.org/all/53a7bf3d-843d-4e19-b0a3-cc6852fe72c1@redhat.com/

Fixes: 4d6fc29f3634 ("mm/ksm: fix incorrect KSM counter handling in mm_struct during fork")
Cc: stable@vger.kernel.org
Tested-by: Karl Mehltretter <kmehltretter@gmail.com>
Signed-off-by: Xu Xin (vivo) <xu.xin@linux.dev>
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
---
Changes in v5:
- Rename ksm_fork_pte() to ksm_fork_zero_pte() (David)

 Documentation/admin-guide/mm/ksm.rst |  7 ++++++-
 include/linux/ksm.h                  | 24 +++++++++++++++++++++---
 mm/memory.c                          |  5 ++++-
 3 files changed, 31 insertions(+), 5 deletions(-)

diff --git a/Documentation/admin-guide/mm/ksm.rst b/Documentation/admin-guide/mm/ksm.rst
index c329ca747b8c..8968ae3f55c0 100644
--- a/Documentation/admin-guide/mm/ksm.rst
+++ b/Documentation/admin-guide/mm/ksm.rst
@@ -214,7 +214,12 @@ stable_node_dups
         number of duplicated KSM pages
 ksm_zero_pages
         how many zero pages that are still mapped into processes were mapped by
-        KSM when deduplicating.
+        KSM when deduplicating. Note: on fork(), the child process does not
+        inherit the ``ksm_zero_pages`` counter, and any inherited KSM-placed
+        zero-page mappings are converted into ordinary shared zero-page
+        mappings. Consequently, these mappings are neither accounted for in
+        the child's counter nor unshared when ``MADV_UNMERGEABLE`` is called
+        in the child.
 
 When ``use_zero_pages`` is/was enabled, the sum of ``pages_sharing`` +
 ``ksm_zero_pages`` represents the actual number of pages saved by KSM.
diff --git a/include/linux/ksm.h b/include/linux/ksm.h
index 96a4f8e31d13..171e7bda1146 100644
--- a/include/linux/ksm.h
+++ b/include/linux/ksm.h
@@ -31,6 +31,16 @@ void __ksm_exit(struct mm_struct *mm);
  */
 #define is_ksm_zero_pte(pte)	(is_zero_pfn(pte_pfn(pte)) && pte_dirty(pte))
 
+/*
+ * Strip KSM information from the PTE for the child to simplify
+ * ksm_zero_pages accounting, and to indicate each deduplicated zeropage
+ * only once towards the user.
+ */
+static inline pte_t ksm_fork_zero_pte(pte_t pte)
+{
+	return pte_mkclean(pte);
+}
+
 extern atomic_long_t ksm_zero_pages;
 
 static inline void ksm_map_zero_page(struct mm_struct *mm)
@@ -56,11 +66,9 @@ static inline void ksm_fork(struct mm_struct *mm, struct mm_struct *oldmm)
 {
 	/* Adding mm to ksm is best effort on fork. */
 	if (mm_flags_test(MMF_VM_MERGEABLE, oldmm)) {
-		long nr_ksm_zero_pages = atomic_long_read(&mm->ksm_zero_pages);
-
 		mm->ksm_merging_pages = 0;
 		mm->ksm_rmap_items = 0;
-		atomic_long_add(nr_ksm_zero_pages, &ksm_zero_pages);
+		atomic_long_set(&mm->ksm_zero_pages, 0);
 		__ksm_enter(mm);
 	}
 }
@@ -94,6 +102,11 @@ bool ksm_process_mergeable(struct mm_struct *mm);
 
 #else  /* !CONFIG_KSM */
 
+static inline bool is_ksm_zero_pte(pte_t pte)
+{
+	return false;
+}
+
 static inline vma_flags_t ksm_vma_flags(struct mm_struct *mm,
 		const struct file *file, vma_flags_t vma_flags)
 {
@@ -113,6 +126,11 @@ static inline void ksm_exit(struct mm_struct *mm)
 {
 }
 
+static inline pte_t ksm_fork_zero_pte(pte_t pte)
+{
+	return pte;
+}
+
 static inline void ksm_might_unmap_zero_page(struct mm_struct *mm, pte_t pte)
 {
 }
diff --git a/mm/memory.c b/mm/memory.c
index 3cc4f463615e..d82a21cf06e1 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -1184,8 +1184,11 @@ copy_present_ptes(struct vm_area_struct *dst_vma, struct vm_area_struct *src_vma
 	int err, nr;
 
 	page = vm_normal_page(src_vma, addr, pte);
-	if (unlikely(!page))
+	if (unlikely(!page)) {
+		if (unlikely(is_ksm_zero_pte(pte)))
+			pte = ksm_fork_zero_pte(pte);
 		goto copy_pte;
+	}
 
 	folio = page_folio(page);
 
-- 
2.34.1


