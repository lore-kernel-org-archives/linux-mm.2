Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EC69E606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 20:16:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j6Mv0+fc
Received: by kanga.kvack.org (Postfix)
	id AFC916B05C3; Mon, 14 Dec 2026 15:16:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AD55C6B05C4; Mon, 14 Dec 2026 15:16:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9E9E36B05C5; Mon, 14 Dec 2026 15:16:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 5C9066B05C3
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:16:57 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 32809C0DFA
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:16:56 +0000 (UTC)
X-FDA: 85543697232.09.EE4A8C7
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id 5EE13140011
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:16:54 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=j6Mv0+fc;
	spf=pass (imf26.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797279414;
	b=q3iw2yHd6IfEo19FZFGnlHjtrS+1zuYMNasbcNrn3y7HhaAK7x/wJNn3EzbFRlpZdg8W1C
	xREVV3ejI3R7QXZP0I2aQ7P9txIXZWP8HHdc3zmDR7fDYWqBF5WTHVLlJV9/gQosEbz3fw
	fLWK1d+Z+c9ZmsDCu5I49WYGV7nlr24=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797279414;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zefTSnwKTFXPM/sCGZu6i9fNsdmMMJ8MOO6WaEq4ys0=;
	b=s2nVLGQ2oTmONzJ9zxnQDJ6x1MLGh+D3j9o4JYSA+pK7oc1mNNR1ENjHcywR9RKQy+hLLu
	IxW0AXolPcVDO0Ktdg8M99+OevpErf+qfTKO7+39h08on/dJ6lnB7jarx6UAn5MiaJOIIL
	LRpGbwCznL+KWAWx/1IucP/SZCPMWAc=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=j6Mv0+fc;
	spf=pass (imf26.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B133143310;
	Mon, 14 Dec 2026 20:16:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7F471F00936;
	Mon, 14 Dec 2026 20:16:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797279413;
	bh=zefTSnwKTFXPM/sCGZu6i9fNsdmMMJ8MOO6WaEq4ys0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=j6Mv0+fc14KHL2DYoRLYx0XcgGZqUyRZRi+1mBVrrVjiAM8zZEGRcd/4/+7Pwtb4t
	 V/YH2yOyLEb0uZpwXludd368rPswQXvlpT0WA8Ww749HaxvGtuz0wsoOpTmKYGKndY
	 beT2hni3d7AnF5PClv5LUXqKnqVVJ16hwWIS7UsbsyaHaLgMVDt5cuma/x6fGcOJ9D
	 21M7xUIgN5jf91JoH1RRUx7rU5wM3ytUDKLAXT/Xu+MPz5ceNYXUD/N75P4BR6aY5L
	 djpYCQI2yUOBZQ3b+7XLU+Ws+er9XqKbbyVT5bvK3Gyp3J0R5n0MOrz3Eefrx8lFoE
	 JW5GgrC87TEJw==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Mon, 14 Dec 2026 21:16:33 +0100
Subject: [PATCH 2/3] hugetlbfs: don't skip private VMAs when unmapping on
 truncation
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-hugetlb_private_truncate-v1-2-15536421e57f@kernel.org>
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
 "David Hildenbrand (Arm)" <david@kernel.org>, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3073; i=david@kernel.org;
 h=from:subject:message-id; bh=UY8F1YIPsL8z7JaZBVPFuR1L+wqEobCopPhGFUf6ryo=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIV/JbZG+hv6pvGodpx/fisvb/vyh+Qm/67YFHR45ceO
 2oe7t7zu6OUhUGMg0FWTJElKPi+wcuX62qr3fiYYeawMoEMYeDiFICJmL9nZJi6W7Rv+aVEDZ4p
 8ROSBF8d8Oi58dy26rPFy1PmQqnRfe8Y/kp8Vb4dbuCx2PPvyerPQjJnFyr6LBD5yffu6DW/m5U
 9ZtwA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Stat-Signature: waef15uxpstabqyzojtih7ka4gn4yr9y
X-Rspam-User:
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 5EE13140011
X-Rspamd-Server: rspam01
X-HE-Tag: 1797279414-485920
X-HE-Meta: U2FsdGVkX1+QGliAr6PqBDx/8bTX92hwnGBrSiw+kPJEVISX9qVDUUUDZfOBeVLHYiBxT1rsdbPoJb9yqqnMU46Tj90kqFnrLcbgR0ocOSOJpRRTEYVS9FmsnkEyzqUwh8l9TTgHQKiRH1ehqYMGZx3wrv2jCvMfSuPdKzLmdOt4PvTttlzmnIA43QaZAI1gB9R1jaVTuE4L71Bm1h2AkwIre1is3MYySQGMY27VVHuf6TZvA+VLOVJhDzGtHWpgcitzMBs9DkyCWYQBvsi6xUcZTyzL0NvT8xxh+Mfybkijxnm3aGUzITCiqPhGeuwbZ5KlRzP9icxbelOXwsV31QG307lM30d60KP2RGFEry3Z5Fe9KkOmDsCol9MLB22x6hYduYxXXb9OJVFPeABGOT69JzEkuryZGxcReopah4tCaFTLqUHOKA4ENToGzU0zTI+grKa0uk5kmOSKBOitaLL7fopu40x708SvTHIqiZno3g/Qu6mu6XSAlJ9W46Y6Nn0gMnF2aqFvWLBGcoduaNTNBDNiVRbTTKjh1nJsCU1rvNqI+zGX0akt6zG59l1afOAn9Z9secp5MHHRH5ZnBcwpZi8jkVIT5g7eTOfVCakGee/QwHNghnmj6urrCsol8uKzLP2cyZ+R1lhSNUMfdgLQK5nx3CTk6IVP1X7nHJ3Ugifngq32635VIGa7r7hvvPUk8mHiPXFkmXeS0AL1aWI2amG88DRVvu/JKZdEghi8LEfrbyNYLSz4IKkcJo12PZPu6iACSdO3AHTL+xIdZ1tnJ41gjv1Tvvuuyh2spWj5S1wP3MNciEeXwaoxUsnrCSJHEb9S/6FfvsOgrIH9BeckjXpheiM19DKMfqb+HOebtO5sqD9K7NuT/NVIHeI6vbW2Ygs1JopcPbhSCpEdrkJeS8QlEK/RgMXGdiXigcZqSuFnU2H3elFRNqtGeGNODpGdN5REVDWOySVuyhN
 QoH9EulI
 1VHPxVQOlZRsUPez2ej0GzcZ948SEZRL2trMnqfbgWPX633AUKVpW8tCH3M8OUMeh+VvMClosCuWac4i2YiSrQ9PT6Ahb6le3erpMZERBbWLcXHW/1cUaI6CTalSxD8KP5tLnouXyeS+hEUmIMakr1vGNvj1Lg1corL3JoVJfP+gW6/JHoEvNDJsk8fVrg9u5x/LSAwENZo36in1eQBu36g65T2mSDMawnanJh0XiQMP9klHpRJ9qq5wwUtESK5v1Z4q2AszEcWljacgxzlxT4k4+GiFf9nhHZM1DWW//ydYsEWerJttiN/2VbIkJHfjReaZZYud8K9AwiFrlL/6hjykOVJt5mvarusKlmrObvnqRmwUXCcv0d2ZnyMByVhA4QlrUbwKVKlNcgT2vnyaVXH/nTCzUwcMZkqv4gu01vjSewTNCqn71zg3cZdDTYGomO+uKl1cty+6lfa8XzxvUaC/7N5sdOxgSj680
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When truncating a file or punching a hole, hugetlb_vmdelete_list() unmaps
the range from all VMAs that map the file. It skips VMAs whose VMA lock it
cannot trylock, which is fine for shared VMAs: remove_inode_hugepages()
unmaps their page cache folios later.

However, private VMAs that own their reservations have a VMA lock as
well, so, for example, a concurrent page fault or MADV_DONTNEED in such a
VMA makes us skip that VMA, and nobody unmaps its anonymous folios or, on
truncation, its uffd-wp markers later.

Consequently, they stay mapped beyond EOF after a truncation. After
punching a hole, they stay mapped inside the hole, unlike in the VMAs we
did not skip.

We only need the VMA lock here for PMD table sharing, which synchronizes
on the shareable lock. We already hold the i_mmap lock in write mode, and
the invalidate lock in write mode keeps out faults in private mappings,
which could otherwise race with us unmapping anonymous folios and restoring
their reservations.

Let's fix it like commit da48afefa78d ("hugetlbfs: fix unmapping folios
from private VMAs") did for hugetlb_unmap_file_folio(): only take the VMA
lock for VMAs with a shareable lock, and always unmap other VMAs only
under i_mmap lock.

This has low urgency, as it requires racing with e.g., a page
fault in the private VMA. No need to CC stable, as it depends on the
previous patch.

Fixes: bf4916922c60 ("hugetlbfs: extend hugetlb_vma_lock to private VMAs")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 fs/hugetlbfs/inode.c | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/fs/hugetlbfs/inode.c b/fs/hugetlbfs/inode.c
index 53d11a3b46974..b21180d9cd30d 100644
--- a/fs/hugetlbfs/inode.c
+++ b/fs/hugetlbfs/inode.c
@@ -488,10 +488,17 @@ hugetlb_vmdelete_list(struct address_space *mapping, pgoff_t start,
 	 */
 	mapping_rmap_tree_foreach(vma, mapping, start,
 				  end ? end - 1 : ULONG_MAX) {
+		const bool need_vma_lock = __vma_shareable_lock(vma);
 		unsigned long v_start;
 		unsigned long v_end;
 
-		if (!hugetlb_vma_trylock_write(vma))
+		/*
+		 * We only need additional VMA locking here for PMD table
+		 * sharing, which synchronizes on the shareable lock. Other VMAs
+		 * never share PMD tables, so we can unmap them without it: the
+		 * invalidate lock keeps out faults in private mappings.
+		 */
+		if (need_vma_lock && !hugetlb_vma_trylock_write(vma))
 			continue;
 
 		v_start = vma_offset_start(vma, start);
@@ -499,12 +506,8 @@ hugetlb_vmdelete_list(struct address_space *mapping, pgoff_t start,
 
 		unmap_hugepage_range(vma, v_start, v_end, NULL, zap_flags);
 
-		/*
-		 * Note that vma lock only exists for shared/non-private
-		 * vmas.  Therefore, lock is not held when calling
-		 * unmap_hugepage_range for private vmas.
-		 */
-		hugetlb_vma_unlock_write(vma);
+		if (need_vma_lock)
+			hugetlb_vma_unlock_write(vma);
 	}
 unlock:
 	i_mmap_unlock_write(mapping);

-- 
2.56.1


