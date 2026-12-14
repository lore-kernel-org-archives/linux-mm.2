Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 50794606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 20:16:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HP/Wzwdb
Received: by kanga.kvack.org (Postfix)
	id 2C5596B05C0; Mon, 14 Dec 2026 15:16:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2967B6B05C1; Mon, 14 Dec 2026 15:16:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 15E796B05C2; Mon, 14 Dec 2026 15:16:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9DC316B05C0
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:16:51 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 2A3E7A8648
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:16:51 +0000 (UTC)
X-FDA: 85543697022.12.D83ADA0
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id 4C6F0A0011
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:16:49 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="HP/Wzwdb";
	spf=pass (imf25.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797279409;
	b=CysNzvbqa8bdCNX+RJ9obTmVUriSvce7vL+gQup9JAWIisewAzjXqhBsnsBMfEKxVLzQG5
	8Fb4nqv5Z36W8/iDuDzrZVTJ+/CFcSlhbvzjz5AtcXSfwehk9yt5WRKXkShuVCqoJfL6Xo
	hfiLb1viPJyCt0M1D7+q/WHakwS+tMg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797279409;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6PoyHRQVk6z/lxNQvSI+OSAS9RafC9i+3SCV2yww4EU=;
	b=bucyM21fzmhAiD9sv9b2EzJ/6tSSdmm1xkTHQmvdKZjeAFKjSy11nfgaonVqKJI5Hl8Rv3
	W8HIM1B4Ij60G2UEiRWWJe4F52++Xgakj8lRR++Hbco60s5fK71V7ynK7a4kwRIzi3gpPX
	1/1VZeErEOsDvPeGpq3RpqbKZYTjEog=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="HP/Wzwdb";
	spf=pass (imf25.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7F0F24073A;
	Mon, 14 Dec 2026 20:16:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0A251F00936;
	Mon, 14 Dec 2026 20:16:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797279408;
	bh=6PoyHRQVk6z/lxNQvSI+OSAS9RafC9i+3SCV2yww4EU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=HP/Wzwdbi8kDg0c4w80xmcXyXh6kNZOALYUs4dLpnpx2IMSz66SmWye1wW5OR8yaV
	 ZLGcJmZjktfS8qCEX6iPgb+NfgqGz/Q25x9cOg6Zb1Bs7jTlc6VxOHEYVBGc5JI5fg
	 LIbQNBnTMJHb7svz3Bhte/UzSucVh4zKZbE+ZxwsZcg/SpdQIG5kJ8MLlaz64Rgb9X
	 EnXBBfuvcBYxBVao7z366Ep/a+YrkaEfMgPNjTpAS9ZMa3C/z11Ft3zLtKT7IJYn5a
	 37ITFGacakMNk7He9+UpRR5tu55b2yGum37iK+6CSk9UdooWgB+ZlBqHpl44kylaZx
	 SKBFEAlsWLciQ==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Mon, 14 Dec 2026 21:16:32 +0100
Subject: [PATCH 1/3] mm/hugetlb: serialize private faults with truncation
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-hugetlb_private_truncate-v1-1-15536421e57f@kernel.org>
References: <20261214-hugetlb_private_truncate-v1-0-15536421e57f@kernel.org>
In-Reply-To: <20261214-hugetlb_private_truncate-v1-0-15536421e57f@kernel.org>
To: Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Andrew Morton <akpm@linux-foundation.org>, Lorenzo Stoakes <ljs@kernel.org>, 
 Rik van Riel <riel@surriel.com>, "Liam R. Howlett" <liam@infradead.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
 Jann Horn <jannh@google.com>, Lance Yang <lance.yang@linux.dev>
Cc: linux-mm@kvack.org, Chris Mason <mason@kernel.org>, 
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, 
 David Carlier <devnexen@gmail.com>, Jin Huang <studyjinhuang@gmail.com>, 
 Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, 
 Axel Rasmussen <axelrasmussen@google.com>, 
 "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=11082; i=david@kernel.org;
 h=from:subject:message-id; bh=mW2xkuvyqhhbabJx2/BlMleiy9TGUmKyKF3Ga3Zlsz8=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIV/JY5Gbd+sM+d35PBY8366pvHCo5UoT/OjB+nfzqyV
 3TFLKaijlIWBjEOBlkxRZag4PsGL1+uq61242OGmcPKBDKEgYtTACaiLMTwP31C5JUJB3ew29k5
 3F48K6i43FZdSHxT5Ml/khMmVpxSrGJkuF3wdJfE9uJnx5/PnC7d1XszYP59WzNRQV8xloluC9k
 O8AEA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Stat-Signature: 5cdp6c15ch35yxnihq3ama7y1wij5xz3
X-Rspam-User:
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 4C6F0A0011
X-Rspamd-Server: rspam01
X-HE-Tag: 1797279409-799634
X-HE-Meta: U2FsdGVkX18W8EYKi4zboB8QuQBUs9jJfWeAnuMxyJ4i+sUSUd4aJbQBpIWMCggd0U+ipTolw92pl1wtWSoOIU8TNjDVWRGK7wtquOC0cQ55JEOy8MxVCtPxE+y+4R66JV2WKjPdvh5vGeZ8naLiAK9dBHAzTHnF/BGwqp/+xX5Re8NouGE6bxHmNJurtTHg8QSsn7oWbQ2OikteAfnrEfhoch12ullycMsN5im+4vtHsDQ7Ui6Jbfgpt0zxtc0PkXfa0LTJ+VYZczLQRKP7T5TpUaQE0iLKE5d9IaIL/CsBajdJats0sBzsDnbflg5iRzZsstyQUzQj2fQU6tpqJby/+WQqlNKWU7s48ZZVWuZXyj2JFcIekQZGsVgivrPUd6x/UATdxtX+oa3ChsaswPmc9tecgOyZLjU+m8kf1SfOlU63uQFoBrt6DgpEIdDOkCgtQnddHpms6pxmHxe55tuRGAT0Ge5OQQG0mQzwEMLpNM6Upzi0vu/z3BdjQ8tHRNz1QG9SRSme8stZJqNGy2RZ4b6R83nLhLGHwyRz95QD/p9hyUik2VF3VzkhIlVIh+rk6XctMQTI0ABwsnuCRjl1BtNhfFeCRngC2Gwdu9tcvVSkweRSVDkEU82yrjOksPFBFSspQAC8Lflt4f4kuzDzTqXU4WtbAemx830k+TNENjqDuCzQf5dNXjqIjguPNo16gZQ/ygGBkbTccP80mHOg7KU8oao2d7EBUV/O19tVQZO8Vji0JSISV2XldAMM94aZy/QSD633F/luAtn1rcW1pBFeTMqdRKTXNo9kjfABBu1zodUidRLl/cGU+Ofkx68V/FgNxGYPEFBES16ZVd7Z9xXkQ5/62uPYIjPdEM5PVwrbS3U7Jdv/55IjoQ4OarR4bkBzxodbGM023XV+YUqswgVtKVpVneOB3DuYrhwzJoVYDQdlXZg2dH5rD0K8SqcM1DjD3SOfro+8d77
 3gbkpc/G
 hrPRYzFe2DEObMh6yQyn+VtKnOQ+XihiHaT8ypgDXgOky0ox9O7VvAjcP7llxff3rHDvY0XbTeej3jFlWoI1FpKssSLoyV9go6esqvPrgEgSQba7CuUV+1mkAcn0jGoBefui5ByFYF0ul19WEpoFYcw9CHFrQIjlyOR9ztCU1xYQ2ocuYvFx5YESqKG3C2rnQcs5Va+jz05OElIGqrKJMnHG0tkulkbK6gDcwmV5ys0EYAizjwqpPIulZ9asG0RL4imM2nT54NZpkchRrnJl02vEowg2zPt447FIZ9Cnc6d7IwyHr/haz34YI0+QCJ81/oxZtdCgbMBgpKkou7RG2xvDg9R6IdcYSvpeDtkQL217gOgU8ed01qKpVvCVugj0mFpWzQ6y+GKf9eFqAehTgJhJRq/v9/RQG6toZIL4+U9fujUO7FVS83UuQXa7Voq5NcoLQAjMZXwj5e4EsroOrrSbB1MxgijbzsOk1
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When we fault in a folio in a MAP_PRIVATE hugetlb mapping at an index
without a page cache folio, hugetlb_no_page() checks that the index is
not beyond EOF, allocates a new anonymous folio and maps it. Truncation
first updates i_size under the invalidate lock, and then unmaps the
truncated range from all VMAs.

For page cache folios, we recently started rechecking EOF under
filemap_invalidate_lock_shared() to handle exactly that.

However, nothing serializes the allocation of anonymous folios with
truncation: if truncation unmaps the range after we checked EOF, but
before we mapped the new folio, the folio stays mapped beyond EOF.

Consequently, accessing the truncated range does not raise SIGBUS, and
the process keeps the folio mapped until it unmaps it.

Reproduced by artificially delaying hugetlb_no_page() before allocating
the folio, while another thread truncates the file: the page beyond EOF
stays mapped.

Let's fix it by holding the invalidate lock in read mode during faults in
private mappings, and by holding it in write mode while truncation and hole
punching unmap the range from all VMAs.

Faults in private mappings now always take the invalidate lock in read
mode, even if the folio is already mapped, and might have to wait for a
concurrent truncation or hole punch. Which seems to be the right thing to
do: VMAs that own their reservations already take the resv_map lock in
read mode during every fault, so the additional overhead should be small.

While at it, move the i_mmap locking and the mapping_mapped() check from
the callers into hugetlb_vmdelete_list().

Note that we could now move the invalidate locking into
hugetlb_vmdelete_list() as well: truncation does not have to update
i_size and unmap in the same critical section, as faults check EOF under
the invalidate lock.

Further, we could take the invalidate lock in hugetlb_fault() for faults
in shared mappings as well, which would simplify hugetlb_no_page().
However, all faults in shared mappings would then take the invalidate
lock, even if the folio is already in the page cache, which regular
filesystems avoid for scalability reasons.

Let's leave these cleanups for later.

This has low urgency, as it requires racing a page fault in a private
mapping with truncation. No need to CC stable.

Fixes: fa27759af4a6 ("hugetlb: clean up code checking for fault/truncation races")
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 fs/hugetlbfs/inode.c | 24 +++++++++++----------
 mm/hugetlb.c         | 60 ++++++++++++++++++++++++++++++++++++++++------------
 mm/rmap.c            |  3 ++-
 3 files changed, 61 insertions(+), 26 deletions(-)

diff --git a/fs/hugetlbfs/inode.c b/fs/hugetlbfs/inode.c
index 1c61fe65e1210..53d11a3b46974 100644
--- a/fs/hugetlbfs/inode.c
+++ b/fs/hugetlbfs/inode.c
@@ -475,6 +475,12 @@ hugetlb_vmdelete_list(struct address_space *mapping, pgoff_t start,
 {
 	struct vm_area_struct *vma;
 
+	lockdep_assert_held_write(&mapping->invalidate_lock);
+
+	i_mmap_lock_write(mapping);
+	if (!mapping_mapped(mapping))
+		goto unlock;
+
 	/*
 	 * end == 0 indicates that the entire range after start should be
 	 * unmapped.  Note, end is exclusive, whereas the interval tree takes
@@ -500,6 +506,8 @@ hugetlb_vmdelete_list(struct address_space *mapping, pgoff_t start,
 		 */
 		hugetlb_vma_unlock_write(vma);
 	}
+unlock:
+	i_mmap_unlock_write(mapping);
 }
 
 /*
@@ -629,12 +637,8 @@ static void hugetlb_vmtruncate(struct inode *inode, loff_t offset)
 	 * truncated range. Existing folios and reservations are cleaned up
 	 * below.
 	 */
+	hugetlb_vmdelete_list(mapping, pgoff, 0, ZAP_FLAG_DROP_MARKER);
 	filemap_invalidate_unlock(mapping);
-
-	i_mmap_lock_write(mapping);
-	if (mapping_mapped(mapping))
-		hugetlb_vmdelete_list(mapping, pgoff, 0, ZAP_FLAG_DROP_MARKER);
-	i_mmap_unlock_write(mapping);
 	remove_inode_hugepages(inode, offset, LLONG_MAX);
 }
 
@@ -695,12 +699,10 @@ static long hugetlbfs_punch_hole(struct inode *inode, loff_t offset, loff_t len)
 
 	/* Unmap users of full pages in the hole. */
 	if (hole_end > hole_start) {
-		i_mmap_lock_write(mapping);
-		if (mapping_mapped(mapping))
-			hugetlb_vmdelete_list(mapping,
-					      hole_start >> PAGE_SHIFT,
-					      hole_end >> PAGE_SHIFT, 0);
-		i_mmap_unlock_write(mapping);
+		filemap_invalidate_lock(mapping);
+		hugetlb_vmdelete_list(mapping, hole_start >> PAGE_SHIFT,
+				      hole_end >> PAGE_SHIFT, 0);
+		filemap_invalidate_unlock(mapping);
 	}
 
 	/* If range extends beyond last full page, zero partial page. */
diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index 1247da08a90fb..6eecafe953438 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -5777,6 +5777,18 @@ static void unmap_ref_private(struct vm_area_struct *vma, struct folio *folio,
 	i_mmap_unlock_write(mapping);
 }
 
+static void hugetlb_private_invalidate_lock(struct vm_area_struct *vma)
+{
+	if (!(vma->vm_flags & VM_MAYSHARE))
+		filemap_invalidate_lock_shared(vma->vm_file->f_mapping);
+}
+
+static void hugetlb_private_invalidate_unlock(struct vm_area_struct *vma)
+{
+	if (!(vma->vm_flags & VM_MAYSHARE))
+		filemap_invalidate_unlock_shared(vma->vm_file->f_mapping);
+}
+
 /*
  * hugetlb_wp() should be called with page lock of the original hugepage held.
  * Called with hugetlb_fault_mutex_table held and pte_page locked so we
@@ -5882,16 +5894,19 @@ static vm_fault_t hugetlb_wp(struct vm_fault *vmf)
 
 			folio_put(old_folio);
 			/*
-			 * Drop hugetlb_fault_mutex and vma_lock before
-			 * unmapping.  unmapping needs to hold vma_lock
-			 * in write mode.  Dropping vma_lock in read mode
-			 * here is OK as COW mappings do not interact with
-			 * PMD sharing.
+			 * Drop hugetlb_fault_mutex, vma_lock and the
+			 * invalidate lock before unmapping.  unmapping needs
+			 * to hold vma_lock in write mode.  Dropping vma_lock
+			 * in read mode here is OK as COW mappings do not
+			 * interact with PMD sharing.
 			 *
-			 * Reacquire both after unmap operation.
+			 * Reacquire all of them after unmap operation. While
+			 * holding them, others only trylock anonymous folios,
+			 * so we can reacquire them with the folio locked.
 			 */
 			idx = vma_hugecache_offset(h, vma, vmf->address);
 			hash = hugetlb_fault_mutex_hash(mapping, idx);
+			hugetlb_private_invalidate_unlock(vma);
 			hugetlb_vma_unlock_read(vma);
 			mutex_unlock(&hugetlb_fault_mutex_table[hash]);
 
@@ -5899,6 +5914,7 @@ static vm_fault_t hugetlb_wp(struct vm_fault *vmf)
 
 			mutex_lock(&hugetlb_fault_mutex_table[hash]);
 			hugetlb_vma_lock_read(vma);
+			hugetlb_private_invalidate_lock(vma);
 			spin_lock(vmf->ptl);
 			vmf->pte = hugetlb_walk(vma, vmf->address,
 					huge_page_size(h));
@@ -6028,10 +6044,12 @@ static inline vm_fault_t hugetlb_handle_userfault(struct vm_fault *vmf,
 	u32 hash;
 
 	/*
-	 * vma_lock and hugetlb_fault_mutex must be dropped before handling
-	 * userfault. Also mmap_lock could be dropped due to handling
-	 * userfault, any vma operation should be careful from here.
+	 * vma_lock, hugetlb_fault_mutex and, in private mappings, the
+	 * invalidate lock must be dropped before handling userfault. Also
+	 * mmap_lock could be dropped due to handling userfault, any vma
+	 * operation should be careful from here.
 	 */
+	hugetlb_private_invalidate_unlock(vmf->vma);
 	hugetlb_vma_unlock_read(vmf->vma);
 	hash = hugetlb_fault_mutex_hash(mapping, vmf->pgoff);
 	mutex_unlock(&hugetlb_fault_mutex_table[hash]);
@@ -6271,6 +6289,7 @@ static vm_fault_t hugetlb_no_page(struct address_space *mapping,
 	 */
 	spin_unlock(vmf->ptl);
 out:
+	hugetlb_private_invalidate_unlock(vma);
 	hugetlb_vma_unlock_read(vma);
 
 	/*
@@ -6353,8 +6372,17 @@ vm_fault_t hugetlb_fault(struct mm_struct *mm, struct vm_area_struct *vma,
 	 * being called elsewhere and making the vmf.pte no longer valid.
 	 */
 	hugetlb_vma_lock_read(vma);
+
+	/*
+	 * In private mappings, keep truncation and hole punching out while we
+	 * check EOF and map folios, and while we modify anonymous folios and
+	 * their reservations.
+	 */
+	hugetlb_private_invalidate_lock(vma);
+
 	vmf.pte = huge_pte_alloc(mm, vma, vmf.address, huge_page_size(h));
 	if (!vmf.pte) {
+		hugetlb_private_invalidate_unlock(vma);
 		hugetlb_vma_unlock_read(vma);
 		mutex_unlock(&hugetlb_fault_mutex_table[hash]);
 		return VM_FAULT_OOM;
@@ -6363,8 +6391,9 @@ vm_fault_t hugetlb_fault(struct mm_struct *mm, struct vm_area_struct *vma,
 	vmf.orig_pte = huge_ptep_get(mm, vmf.address, vmf.pte);
 	if (huge_pte_none(vmf.orig_pte))
 		/*
-		 * hugetlb_no_page will drop vma lock and hugetlb fault
-		 * mutex internally, which make us return immediately.
+		 * hugetlb_no_page will drop the invalidate lock, vma lock and
+		 * hugetlb fault mutex internally, which make us return
+		 * immediately.
 		 */
 		return hugetlb_no_page(mapping, &vmf);
 
@@ -6393,12 +6422,13 @@ vm_fault_t hugetlb_fault(struct mm_struct *mm, struct vm_area_struct *vma,
 
 		if (softleaf_is_migration(softleaf)) {
 			/*
-			 * Release the hugetlb fault lock now, but retain
-			 * the vma lock, because it is needed to guard the
-			 * huge_pte_lockptr() later in
+			 * Release the hugetlb fault lock and the invalidate
+			 * lock now, but retain the vma lock, because it is
+			 * needed to guard the huge_pte_lockptr() later in
 			 * migration_entry_wait_huge(). The vma lock will
 			 * be released there.
 			 */
+			hugetlb_private_invalidate_unlock(vma);
 			mutex_unlock(&hugetlb_fault_mutex_table[hash]);
 			migration_entry_wait_huge(vma, vmf.address, vmf.pte);
 			return 0;
@@ -6484,6 +6514,7 @@ vm_fault_t hugetlb_fault(struct mm_struct *mm, struct vm_area_struct *vma,
 	    (flags & FAULT_FLAG_WRITE) && !huge_pte_write(vmf.orig_pte)) {
 		if (userfaultfd_wp(vma) && !userfaultfd_wp_async(vma)) {
 			spin_unlock(vmf.ptl);
+			hugetlb_private_invalidate_unlock(vma);
 			hugetlb_vma_unlock_read(vma);
 			mutex_unlock(&hugetlb_fault_mutex_table[hash]);
 			return handle_userfault(&vmf, VM_UFFD_WP);
@@ -6528,6 +6559,7 @@ vm_fault_t hugetlb_fault(struct mm_struct *mm, struct vm_area_struct *vma,
 out_ptl:
 	spin_unlock(vmf.ptl);
 out_mutex:
+	hugetlb_private_invalidate_unlock(vma);
 	hugetlb_vma_unlock_read(vma);
 
 	/*
diff --git a/mm/rmap.c b/mm/rmap.c
index fc5f86960e53b..389625111918b 100644
--- a/mm/rmap.c
+++ b/mm/rmap.c
@@ -48,7 +48,8 @@
  * hugetlbfs PageHuge() take locks in this order:
  *   hugetlb_fault_mutex (hugetlbfs specific page fault mutex)
  *     vma_lock (hugetlb specific lock for pmd_sharing)
- *       mapping->invalidate_lock (when allocating page cache folios)
+ *       mapping->invalidate_lock (when allocating page cache folios, and
+ *                                 during faults in private mappings)
  *         folio_lock
  *           mapping->i_mmap_rwsem (also used for hugetlb pmd sharing)
  */

-- 
2.56.1


