Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A75A9606A680
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 11:45:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N/hOmESd
Received: by kanga.kvack.org (Postfix)
	id 9A9696B05E5; Thu,  3 Dec 2026 06:45:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 980CF6B05E6; Thu,  3 Dec 2026 06:45:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 896BF6B05E7; Thu,  3 Dec 2026 06:45:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 545036B05E5
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 06:45:20 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 6C1B7160641
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:45:19 +0000 (UTC)
X-FDA: 85502491158.06.7EF4B14
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf02.hostedemail.com (Postfix) with ESMTP id AE51580009
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:45:17 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="N/hOmESd";
	spf=pass (imf02.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796298317;
	b=34K0XPNqL90+/GQ7VuUOtJLV77ABEStmcdR5enYCNT4HARtyHJgsjAQ1i1nH8TZpGkxt+d
	tfo1bk7BQNn5PLzY7bcl9rv/qBdSGwANX93uFwL7VhSR79e9rlOUeEPbto/AXm4EkUIp7r
	LpA64+a4bR+FHgGcACVnqLjKWnMFx+s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796298317;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=N38+IOUtU53rSQkPL04N2mVDq+msI/K6d6oI3YijaYc=;
	b=BJ/DEVN/B7PihgXuDWVOovfpbk8xbjheMw9UbyAAeqcsssYGEDRobxBTCs5fc6PSPWbuJe
	xoIBWFzUvyuxPX7MRdYlYl+O7gqy2FKosQQ53v6DDCCSEaVC1RIn+buInqEVz5aTrwYOpm
	3o+VO2qUu+6xxrgpVDhesgMxUL+WVHM=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="N/hOmESd";
	spf=pass (imf02.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 49CD06285B;
	Thu,  3 Dec 2026 11:45:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20E211F00896;
	Thu,  3 Dec 2026 11:45:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796298317;
	bh=N38+IOUtU53rSQkPL04N2mVDq+msI/K6d6oI3YijaYc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=N/hOmESdQioDYQQD+XS9Hx+tZ88s8LTORa4lAMaYmKUBt/dAFsX1buIQoCAy1YtiG
	 YHLYjY6ESCOiGNKF0G8JY9yEjIyUc0/hhdVGA4OYpi12d3x2RZLChrvr0QOOAwwJMf
	 X9s7Wm+Cu7sYVGkcPxjNiRZhP8gpMOxU/xwZeM+VRWmVHxNZSiB7uFdrnIDoNBlBH5
	 xrF0Ue2qdEhMsJzUl4AOpx8KshNR4ejDfHVV8LsMTFAp/ZpYN9RQio7R1rwjlLFato
	 OoEfyApAvCi/xG0y1LQ5Q//auNh/FYQFK6olyyT6YD+43cRMuDTCDMeXJfX6SGHryP
	 RllSFV0Uqwt2A==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Thu, 03 Dec 2026 12:37:53 +0100
Subject: [PATCH v2 30/35] mm/hugetlb: unshare PMDs of a split VMA if
 allocating its lock fails
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-hugetlb_fixes_2-v2-30-9bbeabb555d2@kernel.org>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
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
 stable@vger.kernel.org, "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6125; i=david@kernel.org;
 h=from:subject:message-id; bh=eApEWLAZ1zdY6mEEFEZVs1AksN/fgAmg0CmZ+Z/enrc=;
 b=kA0DAAgWx+nLGEVVu3kByyZiAGsRVH2iZa1B5A1DSN2z19TWWufHK4IJlZ+BK3KAUDrpWTOUU
 Ih1BAAWCAAdFiEEUlPfMOnprn17Rg4Dx+nLGEVVu3kFAmsRVH0ACgkQx+nLGEVVu3mJEAEAu+h0
 QJ1u/eqE/KKsrbrAjd+R5yWi/2yJIa+2yCqq3UcBAIXhlSwSnzGiMCQ0292J8XEuZNkdlqPo4bj
 O4rHUUWAC
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam08
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: jqjzsooythf6o77dp4nrhs6kwcmwypiy
X-Rspamd-Queue-Id: AE51580009
X-HE-Tag: 1796298317-130473
X-HE-Meta: U2FsdGVkX195cnCS1uahIDD0n7U+ultREQEmaM/P5Q8nYrFM16Y11KOJX1kdbzxdQQi033MB5PjE69MvDZ5/crelZmUJyzpifaW82BHizCOsnfIiPNMl8oyP/a6/VAVF4Iy9cbwEY0MWmrN+iJW4hp0KddhvvGcWdOQ/R4eHySZflkLEY+Jkm4Rcc6sC6ANK6L1HiXgDcmsRmZCljn4ySLXqVmlmXNC0e/ycAVDdUC3k0hKjPctocYPVkhLPYjqX9w8SaVUn0Pol3j7VYcLRW06AYEBJ4L6yS31bMV2nnVmidts1Th45ZhrLen/qNmhLo2bAJVbVd1QY0ZU7iqO5IwwmMPt0YQzXRE33+4Rw43DQkO61cxw27HIUjd9ZbQa8HPW3qIuT2dWotPey4VstAN+wyv5DpXCWE92etmTuLNNx5/ljKgzecPuAMAt1ePO7JcaiDa1RzBDqwpW9Ein2ArGm0sLy59xe3KKy3uBcOdl4pNlwvkFpM7RU+l1ybCQwKocwPmy9yY+d81Q2JkAmv40DGwFzOw/UYRyrsvX+iXxy4gO2/FEJzYDeiicsdStgR6YXkeMPgzF/AScDLY12YW4r+JN5l/byiPblXdahbhzj2i6xDS24snHmUJakdJNt2UBk3HUppe8iLxEPXeOt1Q5Dm8w/w8SZEM1nQEOWW4QvGjMrATK6C/lyVSUSUtnUJ1i0nWlSp4kDk1tZJ/Hj0bhw3LfdJLFu82LQg92bUnk0oJE8I76C+0uB3BHE9Osv2dNXl/YB+J92ScWWlQgrkWNMvX+36ZdxnUw2jMdo6bc/yGCEZQfexyobIe463MDl5TQirfSG10lE9fQK+vldYiYeKKACAZxBBcX5uj4rMsFLEP9/WEPIhriFOeot17bjxMsfh8vR+l4mBDUdqecvUBxe3qO7wOTJv7SLfZd2KJ5ZEJMEmd/6kusM0szWFUHL704ObdndgrOxnS3aTwx
 FNW3k7CL
 gL3RCfLnqAtYPx40Tm4GHl/Tta6YQ0Kk7+oQ2EwIh/ma7qhGKj0xTkaWFBmHLsGkymBpeN/XCV6Y7ipNo4rXOoLHuX9+ECqoGSemVpqBwKS8g1lvNqtjXFLNdwqtQG4p+GacVXx/0UeKBqNsVLytgtj97LPV+uWF6OcyABLSkB2RC3TvF3w2pu57CaICZIUGSz0PVf22fUEDhbbpRupoCPu5IqZlWRuzLrCbOqGNuOi5sQAJZdg8LiUMyJyIvss8/gmRvKYqwkxuX8wTNGpOr3/qBxoMIGU+B7mZHG/Sg+S9N2GTV1m01CdF+fMwAqxZzqXEQv54Gd9stlDxdgK+s1xb0vBYZBqfG6KOFMLORBKw5GoSTLzFb2LYiod/79yZ/oI0yRgc9DVe5tVfEPfa/T3riSdy8gl58omzznQVQbIIfOpyvVC8XWyZeWm2X/wO9cTEOxxTqE0S95lVrCe7OraUJgcgi1dp096D/sZOrRBKcuJ3iTcWK752ai7nDJk9tXyhZkGerpBommOy5ZlXLvAg+el+etFNf9aeq27SiTgA4BaA=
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

Fixes: 131a79b474e9 ("hugetlb: fix vma lock handling during split vma and range unmapping")
Cc: <stable@vger.kernel.org>
Signed-off-by: Chris Mason <mason@kernel.org>
[ david: return early if the original VMA has no lock, adjust comment
  and description ]
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 include/linux/hugetlb.h           |  6 ++++--
 mm/hugetlb.c                      | 17 ++++++++++++++++-
 mm/vma.c                          |  2 +-
 tools/testing/vma/include/stubs.h |  3 ++-
 4 files changed, 23 insertions(+), 5 deletions(-)

diff --git a/include/linux/hugetlb.h b/include/linux/hugetlb.h
index 49dad5ae57512..aea18895e1459 100644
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
index e529994ee9f73..1c7259d80615e 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -4909,7 +4909,8 @@ static int hugetlb_vm_op_split(struct vm_area_struct *vma, unsigned long addr)
 	return 0;
 }
 
-void hugetlb_split(struct vm_area_struct *vma, unsigned long addr)
+void hugetlb_split(struct vm_area_struct *vma, struct vm_area_struct *new,
+		unsigned long addr)
 {
 	/*
 	 * PMD sharing is only possible for PUD_SIZE-aligned address ranges
@@ -4920,8 +4921,13 @@ void hugetlb_split(struct vm_area_struct *vma, unsigned long addr)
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
@@ -4940,6 +4946,15 @@ void hugetlb_split(struct vm_area_struct *vma, unsigned long addr)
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


