Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6BC46606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:57:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EDHZM8tJ
Received: by kanga.kvack.org (Postfix)
	id 8625E6B0625; Tue,  8 Dec 2026 09:57:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8398E6B0626; Tue,  8 Dec 2026 09:57:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 750776B0627; Tue,  8 Dec 2026 09:57:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 15B7A6B0625
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:57:21 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 9E5D280C7C
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:57:20 +0000 (UTC)
X-FDA: 85521119040.05.A5E9A95
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf02.hostedemail.com (Postfix) with ESMTP id 97B8980012
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:57:18 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EDHZM8tJ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796741838;
	b=Rp3fEnqtXkeVdf9+jpkZQOLkF1JOBn7013ih5SBrIIZgMx3Djw8owiH0mk7YQHI4AzxHZw
	XrCA5QsEJ/y+pkyJQEHeU69YuVRmvmIGZmWDzN6DzP8eH9dYztpSBgnm1+vSu9h96vWwe/
	Cj0JUwj/Jpxpz0WRB3pBLy2ffeO1eNw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796741838;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9clWKdX7nYCcabxQj7b9dVdd2ExYyKZZN0vK6XTg56E=;
	b=qsKfWrN6h0kRjeC+9wDngw+lGmSAoKAg89aUfSYbpJXSfPuvyFr3Ti8K1TPngpYwQvKRQf
	5hXHaJfZFKcmUvQFEhtTsYAw1Zyx8fNT1Gop43yntx7V+QjWbTa1L1DHKeVnD3p0PHTNXM
	pLr/qqWPegZd9SOgQTvf2hcDIyKPN8A=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EDHZM8tJ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E834F40827;
	Tue,  8 Dec 2026 14:57:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45FDA1F0092B;
	Tue,  8 Dec 2026 14:57:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741837;
	bh=9clWKdX7nYCcabxQj7b9dVdd2ExYyKZZN0vK6XTg56E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=EDHZM8tJdmQyHOnHFzwZ0L54EV5fsQ8sRA+MJVgrEZeLKJX0aT9r8xMt2846ymEXn
	 BRS5I+TWd8tpiK7X8Gd06BsMATfYQTDbq+Bra+M1dfvIMVsc3yHL4ojjgrvc9JLZiP
	 jUGaGEDnTF/oOqrpB47qf+QexFPakAe4zNng+swEMFxQRrmhCRLQjRlChMwRHuqYIq
	 VJtRvO5uHIo9q7oPF2I1zYlSfu0G6LJXP94tiGayLgmPEZl/p3oygTBo/xhDfrVXcb
	 OX/CEuozxkppPW+guzUTfdvN+q07+NpHu5a+21TmQsQmXkM2W6nnU+Qrlnc5JapdpJ
	 gXMzvIg+gumVw==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Tue, 08 Dec 2026 15:50:20 +0100
Subject: [PATCH v3 28/33] mm/hugetlb: unshare PMDs of a split VMA if
 allocating its lock fails
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-hugetlb_fixes_2-v3-28-c58829b0625c@kernel.org>
References: <20261208-hugetlb_fixes_2-v3-0-c58829b0625c@kernel.org>
In-Reply-To: <20261208-hugetlb_fixes_2-v3-0-c58829b0625c@kernel.org>
To: Muchun Song <muchun.song@linux.dev>, 
 Oscar Salvador <osalvador@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, Hongfu Li <lihongfu@kylinos.cn>, 
 Jinmeng Zhou <jinmengzhou22@gmail.com>, 
 Mina Almasry <almasrymina@google.com>, Davidlohr Bueso <dave@stgolabs.net>, 
 Naoya Horiguchi <nao.horiguchi@gmail.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Mel Gorman <mgorman@suse.de>, 
 Hugh Dickins <hughd@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Dave Airlie <airlied@redhat.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Andy Whitcroft <apw@canonical.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>, Barry Song <baohua@kernel.org>, 
 Andrea Arcangeli <aarcange@redhat.com>, Lorenzo Stoakes <ljs@kernel.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, Guillaume Morin <guillaume@morinfr.org>, 
 Yang Shi <shy828301@gmail.com>, James Houghton <jthoughton@google.com>, 
 Rik van Riel <riel@surriel.com>, Harry Yoo <harry@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, 
 Axel Rasmussen <axelrasmussen@google.com>, Peter Xu <peterx@redhat.com>, 
 Sasha Levin <sashal@kernel.org>, Kiryl Shutsemau <kas@kernel.org>, 
 Christian Brauner <brauner@kernel.org>, 
 "Steven Rostedt (Google)" <rostedt@goodmis.org>, 
 Hongbo Li <lihongbo22@huawei.com>, Gregory Price <gourry@gourry.net>, 
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>, 
 Alistair Popple <apopple@nvidia.com>, Andi Kleen <ak@linux.intel.com>, 
 David Rientjes <rientjes@google.com>, Joern Engel <joern@lazybastard.org>, 
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org, 
 Gerd Hoffmann <kraxel@redhat.com>, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, Johannes Weiner <hannes@cmpxchg.org>, 
 Chris Mason <mason@kernel.org>, Jiaqi Yan <jiaqiyan@google.com>, 
 stable@vger.kernel.org, "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, 
 "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6185; i=david@kernel.org;
 h=from:subject:message-id; bh=gbjrBzl2iJe38vFNYu0c1pw8zs2+iUaTujSGeHEWURc=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIlJKW2r1zxWOsWZ1H8Pxf7ljk+7tt7A/w5Gyf/yH/0P
 NRT4MiujlIWBjEOBlkxRZag4PsGL1+uq61242OGmcPKBDKEgYtTACay6Rsjw9YK/xPHhAoXuAr/
 zLmzc86EqBtlIVPXNM6L/tjwpywksYrhn7lNt8jJDVoVigodC/kZbbQOFq1W/m4dsbK2bLMi89o
 VfAA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: k4psjmju6m1n11oqwi4eszyfpba99mhs
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 97B8980012
X-HE-Tag: 1796741838-914572
X-HE-Meta: U2FsdGVkX1+5W3on5i459WQ9my1UtWmk14Yq7zHfDmRehWMZQLrV7TqF4XlfxXmzWEpmPej0U6lJjWKHMV34x6G+iEH/BFMdTVr39V4ZjURRlEew1U26+GimOuV9HyQ4DxuC+rW8w+F0JfeklhYptsaDJaxNmQ3PWqZeVKDLWhQeQ0n3r9ksEyqD4puT9EQnSsZ4Ycnzr8awIZIPxVTWP4QBRVdw35rAIjeN03MbSCovCbNrCjlYJ5vThQQtzEqpyEiuU1PlEGxa3rLTkJO8EedXkPsU2ERFXk3H7GunXfAbQR4MlANxuQccX3XRipCGDyNduwz8GmjUfooczHvucaqIiI1eoI9CH3AgdUqsUMS3/cMg19+2RBIOfOau0G3SwIcdU4SxG0n5R5LqceRAh2fV89GN3gPeKojJwiAB23mViuqqbgD+JmLRPru+dk5RsgR46/7LgBAltlfWPIK1OjXt7/SiScRLphVnKsZDG0zDljjcGxg1f+fWW7skdUJDFtGvc1MMqam9EthLKbn9cdOosTfbz8rfedOcyXWUtSm0hdk56N5JPTNTr4QHi1VzzPbyfzKR3kchO7ZVc5R0n8BDcbiFus9/d37R9vXxSEKRRklBaPH0V9Z83ZbYRbE3/VcDEB1VQmpLUk6PskJ3e1aj3jKCQeuWGjg4uywQtFd4Nww32u0bQh1foTzx1FjoUdkxe9KBGlRb03z+wGti1m5jtgKBygF0qMz3rnJegiY6+DWXKIyMjUcXZiV5X+U8aDOyp3wgFX/yj4D9CF6OjN18r4iHObYQfklfj03ukI/r0Cet21xZFhOdH8oR1olOmlLy0MvDAY5rtrqaypAvFX5mn1wA9dh/YzNm+jKiVYnoU5hssUCtv1/Fp+WP1C3aIOzzdWaChptbv3GKPMDQvP5nZH3VPthCjgQUH6gz2TTN69hK5BFh4gotxK0C0lmHvwlB22NUWnhrt7L7oDk
 10QSPfJH
 eK2AmloHAxw8mvrtvSHBiYy0H9h8RFWWM99Hf3gdrA8bNUS84zVnM270mWgyGCcmDAyEo6g8aF29CrD8gBXF0PSpo97/mS9vt7P5tgOen9U5sq2UwjVlxPKsg908K1HfEhuDVJQc5roUT04Pcxnjg4Vk+tN7aF1x0ut3fn0T6gvPlc9h6fTHvTdLiWo2SXIFIDudHzEIP6YHWHTjHWqqckOKsMJRoKTYqjqdhmXskLxD3IZOg+T+0r7zsPrP6AuBn/nNQMvbHIHLJySBXkoGgC0XQfKBUakWUPw9+IB2iCfJ93FmEPWGXbbpWVHkHPXFDTfrEVf+BxTkfokK1dDKPkngmmVGd7NhZFyb+bN8g1zrhOw9YKgNKzqO8dBQ7qzSGQm5hPC+L0aiHPPTtfIDPPXosczjOq7iGp5rbLwbqKJXMoh5EZRfMmT/Cxu8/gltL906PfIrgwDkUyjU48YWo73DQnTSLr4FsJQXlGHL5ytLkXnzExHDCHeAWgmh68wxr6kSsTsyuvdLWdPnLi6R/VZ/Jp9LQqrz8Ca5XfE0CWOe3HdiwhrfyUaw3bsjm3Xt31u4C
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chris Mason <mason@kernel.org>

If we split a VMA that has shared PMD page tables mapped, and allocating
the hugetlb VMA lock for the new VMA fails, a fault in the new VMA can
race with a hole punch and access page tables that were already freed.

__split_vma() calls hugetlb_vm_op_open() for the new VMA, which
allocates its hugetlb VMA lock in hugetlb_vma_lock_alloc(). If that
allocation fails, the new VMA is left without a lock.

A VMA that has shared PMD page tables needs the hugetlb VMA lock, since
the lock synchronizes huge_pmd_unshare() with concurrent page table
walks, including faults.

want_pmd_share() and page_table_shareable() prevent new sharing without
the lock, but a split leaves previously shared page tables in place for
the new VMA, and hugetlb_vm_op_open() can't currently return an error if
the allocation fails.

This can, for example, happen for an OOM victim. Then, nothing prevents
a hole punch from unsharing the page table of the new VMA while a fault
in the new VMA is still using it, and the last other sharer from freeing
it:

    fault in the new VMA             hole punch, then munmap()
    ====================             =========================
    hugetlb_vma_lock_read()
      no lock, does nothing
    huge_pte_alloc()
      pointer into shared table
    folio_zero_user()
                                     hugetlb_vma_trylock_write()
                                       no lock, returns 1
                                     huge_pmd_unshare(new VMA)
                                       pud_clear()
                                     last sharer frees the table
    huge_pte_lock()
    set_huge_pte_at()

Let's fix it by unsharing the PMD page tables of a new VMA that has no
lock. Also, exit hugetlb_split() early if the original VMA has no lock,
as it cannot have shared PMD page tables then.

This has low urgency, as it requires allocating the hugetlb VMA lock to
fail during a split, which is practically only possible for OOM victims,
and a race with a hole punch.

[ david: return early if the original VMA has no lock, adjust comment
  and description ]

Fixes: 131a79b474e9 ("hugetlb: fix vma lock handling during split vma and range unmapping")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 include/linux/hugetlb.h           |  6 ++++--
 mm/hugetlb.c                      | 17 ++++++++++++++++-
 mm/vma.c                          |  2 +-
 tools/testing/vma/include/stubs.h |  3 ++-
 4 files changed, 23 insertions(+), 5 deletions(-)

diff --git a/include/linux/hugetlb.h b/include/linux/hugetlb.h
index e3c1926577c0b..5ba8fba0d9386 100644
--- a/include/linux/hugetlb.h
+++ b/include/linux/hugetlb.h
@@ -274,7 +274,8 @@ long hugetlb_change_protection(struct vm_area_struct *vma,
 		unsigned long cp_flags);
 void hugetlb_unshare_all_pmds(struct vm_area_struct *vma);
 void fixup_hugetlb_reservations(struct vm_area_struct *vma);
-void hugetlb_split(struct vm_area_struct *vma, unsigned long addr);
+void hugetlb_split(struct vm_area_struct *vma, struct vm_area_struct *new,
+		unsigned long addr);
 
 unsigned int arch_hugetlb_cma_order(void);
 
@@ -457,7 +458,8 @@ static inline void fixup_hugetlb_reservations(struct vm_area_struct *vma)
 {
 }
 
-static inline void hugetlb_split(struct vm_area_struct *vma, unsigned long addr) {}
+static inline void hugetlb_split(struct vm_area_struct *vma,
+		struct vm_area_struct *new, unsigned long addr) {}
 
 #endif /* !CONFIG_HUGETLB_PAGE */
 
diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index 71916cb21a75f..db46cf7225a2e 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -4911,7 +4911,8 @@ static int hugetlb_vm_op_split(struct vm_area_struct *vma, unsigned long addr)
 	return 0;
 }
 
-void hugetlb_split(struct vm_area_struct *vma, unsigned long addr)
+void hugetlb_split(struct vm_area_struct *vma, struct vm_area_struct *new,
+		unsigned long addr)
 {
 	/*
 	 * PMD sharing is only possible for PUD_SIZE-aligned address ranges
@@ -4922,8 +4923,13 @@ void hugetlb_split(struct vm_area_struct *vma, unsigned long addr)
 	 * walks (except hardware and gup_fast()).
 	 */
 	vma_assert_write_locked(vma);
+	vma_assert_write_locked(new);
 	i_mmap_assert_write_locked(vma->vm_file->f_mapping);
 
+	/* Shared PMDs require a hugetlb VMA lock. */
+	if (!__vma_shareable_lock(vma))
+		return;
+
 	if (addr & ~PUD_MASK) {
 		unsigned long floor = addr & PUD_MASK;
 		unsigned long ceil = floor + PUD_SIZE;
@@ -4942,6 +4948,15 @@ void hugetlb_split(struct vm_area_struct *vma, unsigned long addr)
 			hugetlb_unshare_pmds(vma, floor, ceil, /* take_locks = */ false);
 		}
 	}
+
+	/*
+	 * If we failed to allocate the hugetlb VMA lock, unshare everything
+	 * that the new VMA covers.
+	 */
+	if (!__vma_shareable_lock(new))
+		hugetlb_unshare_pmds(new, ALIGN(new->vm_start, PUD_SIZE),
+				     ALIGN_DOWN(new->vm_end, PUD_SIZE),
+				     /* take_locks = */ false);
 }
 
 static unsigned long hugetlb_vm_op_pagesize(struct vm_area_struct *vma)
diff --git a/mm/vma.c b/mm/vma.c
index c82e9306b11ac..183bfb8ba4703 100644
--- a/mm/vma.c
+++ b/mm/vma.c
@@ -590,7 +590,7 @@ __split_vma(struct vma_iterator *vmi, struct vm_area_struct *vma,
 	 */
 	vma_adjust_trans_huge(vma, vma->vm_start, addr, NULL);
 	if (vma_is_hugetlb(vma))
-		hugetlb_split(vma, addr);
+		hugetlb_split(vma, new, addr);
 
 	if (new_below) {
 		vma->vm_start = addr;
diff --git a/tools/testing/vma/include/stubs.h b/tools/testing/vma/include/stubs.h
index 9f5b8e996abf6..6ddecf587d9be 100644
--- a/tools/testing/vma/include/stubs.h
+++ b/tools/testing/vma/include/stubs.h
@@ -466,7 +466,8 @@ static inline void vma_adjust_trans_huge(struct vm_area_struct *vma,
 {
 }
 
-static inline void hugetlb_split(struct vm_area_struct *, unsigned long) {}
+static inline void hugetlb_split(struct vm_area_struct *,
+		struct vm_area_struct *, unsigned long) {}
 
 static inline bool vma_supports_mlock(const struct vm_area_struct *vma)
 {

-- 
2.56.1


