Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 137FE606A324
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 22:15:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mQ4eVuzf
Received: by kanga.kvack.org (Postfix)
	id 15F066B05B2; Sat, 28 Nov 2026 17:15:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 10EA56B05B3; Sat, 28 Nov 2026 17:15:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F18A36B05B4; Sat, 28 Nov 2026 17:15:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 77E166B05B2
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 17:15:46 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id D63C91C33A9
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 22:15:45 +0000 (UTC)
X-FDA: 85485935850.05.E0C685E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf02.hostedemail.com (Postfix) with ESMTP id E8F408000B
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 22:15:43 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mQ4eVuzf;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795904144;
	b=zRh13AJWauuy+qlwLEbzllYCsH/7IEzimHaE7BiyPdPWNT+bjNSel/9UwBqT5kPSd1JQuu
	5r+hV10MdqqRhUGN6ull/kFniZhGlA9/Vl5KPjzCVbghQkNCNJTCt1UAGyRmwELD/Y1azz
	bzKJvK4udR2Mq342daSXH52jaz8AuRs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795904144;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OhojTgTCTyjmd8fsJT4JrKqQHgeKJBmBgJLwnOJwpnI=;
	b=tNr4WO3N+x7h9hHztfzn20Ln1GAiF36UsB3RaVfuo9MRBMXhpC3h9oxy7+iL84PeCe4ypy
	LFXjtw9FYgeCylPzF8kw6w+YOqCZ2ldJGB4XzV5Hrq2uKC2eAdthCmP7XjTopREzdhMw4P
	lhfkci2RJPg/dzKHbKoNMGrwD3ZUrUo=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mQ4eVuzf;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 40C11403ED;
	Sat, 28 Nov 2026 22:15:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA26A1F00897;
	Sat, 28 Nov 2026 22:15:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795904143;
	bh=OhojTgTCTyjmd8fsJT4JrKqQHgeKJBmBgJLwnOJwpnI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=mQ4eVuzf+LoUCgZFjnYAiexv6bg6/N4R4W3vfiARUdweJvh5jrWOl+AkvEve0EeEC
	 kcDIfvQM0YQGv/cpmQa/cDzPpXD16+FzVEbGIE/ixZ31tiw0d2L0DVGDfB86kdiLfq
	 sZQC0N8ccuV2a3Bomre7W4clFY9HAqBOdvgbNprSO55eIBBsFC9SKKxpDGTyIYXTKv
	 2fFM+zFMvpXbh5vVqhKhGS1BA5NJ7hh2wsLUpKbtX1RRGRnH5LrZ254/LFQBnmSLsB
	 mseSfVra+zvnVGmadckfyZs4sSmdd+tEyiLuUhdJMaInmXCr7T1p8wSfgupOutu8qB
	 DcZL6eQJ2s4dA==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Sat, 28 Nov 2026 23:15:11 +0100
Subject: [PATCH 2/2] mm/memory: store the PFN of CoW PFNMAP mappings in the
 anon page offset
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261128-cow_pfnmap_pgoff-v1-2-ad3733299f24@kernel.org>
References: <20261128-cow_pfnmap_pgoff-v1-0-ad3733299f24@kernel.org>
In-Reply-To: <20261128-cow_pfnmap_pgoff-v1-0-ad3733299f24@kernel.org>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Adrian Hunter <adrian.hunter@intel.com>, 
 James Clark <james.clark@linaro.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, Oleg Nesterov <oleg@redhat.com>, 
 Andrii Nakryiko <andrii@kernel.org>, Nicolas Pitre <nico@fluxnic.net>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Lorenzo Stoakes <ljs@kernel.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, Jan Kara <jack@suse.cz>, 
 Stephen Smalley <stephen.smalley.work@gmail.com>, 
 Paul Moore <paul@paul-moore.com>
Cc: Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, 
 linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
 linux-mm@kvack.org, selinux@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=9913; i=david@kernel.org;
 h=from:subject:message-id; bh=fh5HJ+Ixpv7Ql4RSg7GhwqiWEDLV1bTSZPCtUxBZWGY=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLK5gypOzmGM2bpq+6POk6vUjB1Pff/I7mOl88W6JOiLB
 Nf0V+udOkpZGMQ4GGTFFFmCgu8bvHy5rrbajY8ZZg4rE8gQBi5OAZjIpzMM//2KNytXVRxX/tPx
 b310mEbvZnmTGyf2VkrvyN2oy9ctdZvhD0filN5lspe21N/+/jZacs6i75cYjnIKyf66feSxzRf
 feAYA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: E8F408000B
X-Stat-Signature: nt6mnrnyiratp7pasry3wn9zjsd15jd3
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795904143-41501
X-HE-Meta: U2FsdGVkX19wnKKgUmhXT75B12B5APzYn20+zT4+ghLCfRNVgnTPdTgglzAT6Nq8S9V5gE74oh0MsS82quAkRQHF6Ild9MKOMXTl6b3S8ZHc6xOCQsPkmureIRah7Adm5+ZSY67syHXmFukmzMNpRRDqlBJ7Wg1ctaj4IxpYASv3lq3MDkpoqj9t23a7/FMdnw39TKIYcsAeq2QlLU+LHtNfKMPs9TTe0ZsjuE0aqWvshQYxmDiaWfapA6TMqKDRL1U80ujQmezQCALOi44sw8GOgozA9XqTN3Fho/aQmScfqsAGIXpEcK8VXucXtXsvm7zMdyAIzkig++vs62BNFcb9A7Z2wBeaDxR40hgu+/ggjU8gWRDWDGcUj3IMuDwYQ1arO1Bl6UtkgFflPgWJavKYTAeGcRqWo+4DrMOKvJo6oOCyJ2sqmzMTnBbBhS4YHMxT1zV1r6h6dT+INND1wGNAh+P6R2gouWUKSWwZPBDb/b7gFc9uqD09J+05Z32C5tvwR3/r3dD/U3Funoh1LfAKJCKnTrpUuuQOOWsP8BMC/Dvj55J+bS5tcK0vOb45/nU2fC6x+wb6lpwp1GWbZAcEzOGWySoUop6komIfS9o3zgWq+3bxlNb+24N7JNB7UtYHrCL3XvBYDg76KIkC9akCsyDpnVd3++0fWikXvkviyVb8ZLUaUPNW0n83YOiQNsz5WiZBaR3xSojD5dn0o1XECROQ6gMaldglYcpmB5D6EQUC3qJSJGEYqToBHtbZiDDmPmNuBp3AHPX1VlF1ecczwpziO5KJgX9e03agRogIUG+IKi1F7HYzfcrzCuVcCJGR82hf3ceM+7BRSgJMngCbTG0voci1LnoHrdd/zIxD4Oue95VXeJ/yGGa830lP1555YnWnQx9ssLs7YrC2KTgfp64oYjxayLUjLkZMtJT5N9PxHYjded2x7DigA5zu+Bm07vrrYiXYXk9N/GW
 xvYjoIVY
 3Jw6CTPWxXg/bsmfqW7wsZ3ewSJjsLvNrwZhMLNWSP+w4MdNSmnVPLaXXW67kw+ypzGI1WJpi1CnWF8JsyOEQWy5jR5TY/ZngbxaGz8XxRbhgwKPTLOEX7yThUvqW04W1cwvC/X+PGUxu11g1HXyeuwQhmmG1CxKSI/hSMaJZX36OJKW7zvLDjejjdibOlklmF2x9W6AELMWlokLImKwbGCW9oRqk9Du0lLbv+P3ayOxvJQgsOiLqCKwIoGta5zWovYqAhQSskmMHzxFW5zb2MfQu7Lq4drcv2dWDRp93enSgaiB+c9/t6d3Zg7H2I+G0dxO6tzkX59Mcfo0+ItxT+Bi/gKMoJrwTeuDMuKgIcKQe8NcjClTML/TIeMIIABAM6AgpPYUf97MW6hRFA4qcVzyQ1evBS3xaG9vudv5rSZrWZGjj4WiuFt3UwIb1jvjgXshFOW8N3xTam6LF+Wdo19wquuFv9/LJTgXqJJXRMvVdRCwS3zjE9tKGTUmpx0NrIXFD4OJW66eITyv6gzi3UIRoxYMzQ+jlS7FpVnkNoLeFZL8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

remap_pfn_range() and its mmap_prepare variant overwrite vm_pgoff with the
first PFN of the range in CoW mappings, such that __vm_normal_page() can
reliably identify CoW'ed anon folios without arch support for pte_special.

However, vm_pgoff is also exposed to user space as the file offset,
through /proc/pid/maps, /proc/pid/smaps, PROCMAP_QUERY, PERF_RECORD_MMAP
and the NT_FILE note of core dumps, whereas /proc/pid/pagemap only
reports PFNs to CAP_SYS_ADMIN.

Consequently, such mappings can leak physical addresses to user space. In
particular, since commit 8be71e1ba093 ("selinux: mark status and policy
inodes as immutable, drop status mmap write checks"), a MAP_PRIVATE
mapping of /sys/fs/selinux/status can leak PFNs that way.

We don't want to expose the PFNs of mapped pages to user space.

Now that we have the anon page offset per VMA, let's fix it by storing
the PFN in there instead. That value is never exported to user space.

We already handle the anon page offset properly during VMA splits etc.
Only copy_vma() must be taught to not reset it for unmergeable VMAs,
which includes any PFNMAP mappings.

This has medium urgency. Do not CC stable, as backports would be tricky
either way and not worth it.

Fixes: 8be71e1ba093 ("selinux: mark status and policy inodes as immutable, drop status mmap write checks")
Reported-by: Chris Mason <mason@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 fs/cramfs/inode.c               |  7 +-----
 include/linux/mm.h              | 10 +++++---
 mm/memory.c                     | 55 ++++++++++++++++++++---------------------
 mm/vma.c                        |  6 ++---
 mm/vma.h                        |  3 +--
 tools/testing/vma/include/dup.h |  3 ++-
 6 files changed, 41 insertions(+), 43 deletions(-)

diff --git a/fs/cramfs/inode.c b/fs/cramfs/inode.c
index d4cd03f4f60d5..9b05250b2198c 100644
--- a/fs/cramfs/inode.c
+++ b/fs/cramfs/inode.c
@@ -402,12 +402,7 @@ static int cramfs_physmem_mmap(struct file *file, struct vm_area_struct *vma)
 	}
 
 	if (pages == vma_pages(vma)) {
-		/*
-		 * The entire vma is mappable. remap_pfn_range() will
-		 * make it distinguishable from a non-direct mapping
-		 * in /proc/<pid>/maps by substituting the file offset
-		 * with the actual physical address.
-		 */
+		/* The entire vma is mappable. */
 		ret = remap_pfn_range(vma, vma->vm_start, address >> PAGE_SHIFT,
 				      pages * PAGE_SIZE, vma->vm_page_prot);
 	} else {
diff --git a/include/linux/mm.h b/include/linux/mm.h
index abd427c136409..00abd4d250a99 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -1766,7 +1766,8 @@ static inline bool vma_flags_can_merge(const vma_flags_t *flags)
 	 * mapping not embodied in any attribute of the VMA.
 	 *
 	 * Additionally, private (CoW) PFN maps encode the source PFN of the
-	 * range in vma->vm_pgoff, which may otherwise cause spurious merges.
+	 * range in the anonymous page offset, which may otherwise cause
+	 * spurious merges.
 	 */
 	if (!vma_flags_is_mm_backed(flags))
 		return false;
@@ -4625,8 +4626,7 @@ static inline unsigned long vma_pages(const struct vm_area_struct *vma)
  * If @vma is a MAP_PRIVATE file-backed mapping, then this returns the
  * page offset within the file.
  *
- * Edge cases: nommu does not abide by these and CoW MAP_PRIVATE-pfnmap regions
- * have their page offset set to the first PFN in the range.
+ * Edge cases: nommu does not abide by these.
  *
  * Returns: The page offset of the start of @vma.
  */
@@ -4680,6 +4680,10 @@ static inline pgoff_t vma_last_pgoff(const struct vm_area_struct *vma)
  * This value is used for tracking MAP_PRIVATE file-backed mappings by their
  * anonymous page offset.
  *
+ * Edge cases: unmergeable VMAs keep their anonymous page offset when moved
+ * while unfaulted, and CoW MAP_PRIVATE-pfnmap regions have it set to the
+ * first PFN in the range.
+ *
  * Returns: The anonymous page offset of the start of @vma.
  */
 static inline pgoff_t vma_start_anon_pgoff(const struct vm_area_struct *vma)
diff --git a/mm/memory.c b/mm/memory.c
index 90fc7c3951247..82e1ec8e44e74 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -687,10 +687,11 @@ static void print_bad_pte(struct vm_area_struct *vma, unsigned long addr,
  *
  * The way we recognize COWed pages within VM_PFNMAP mappings is through the
  * rules set up by "remap_pfn_range()": the vma will have the VM_PFNMAP bit
- * set, and the vm_pgoff will point to the first PFN mapped: thus every special
- * mapping will always honor the rule
+ * set, and the anonymous page offset will point to the first PFN mapped: thus
+ * every special mapping will always honor the rule
  *
- *	pfn_of_page == vma->vm_pgoff + ((addr - vma->vm_start) >> PAGE_SHIFT)
+ *	pfn_of_page == vma_start_anon_pgoff(vma) +
+ *		       ((addr - vma->vm_start) >> PAGE_SHIFT)
  *
  * And for normal mappings this is false.
  *
@@ -745,13 +746,11 @@ static inline struct page *__vm_normal_page(struct vm_area_struct *vma,
 				if (!pfn_valid(pfn))
 					return NULL;
 			} else {
-				const pgoff_t index = linear_page_index(vma, addr);
-
 				/* Only CoW'ed anon folios are "normal". */
-				if (pfn == index)
-					return NULL;
 				if (!vma_is_cow_mapping(vma))
 					return NULL;
+				if (pfn == linear_anon_page_index(vma, addr))
+					return NULL;
 			}
 		}
 
@@ -3217,22 +3216,17 @@ static inline int remap_p4d_range(struct mm_struct *mm, pgd_t *pgd,
 	return 0;
 }
 
-static int get_remap_pgoff(bool is_cow, unsigned long addr,
-		unsigned long end, unsigned long vm_start, unsigned long vm_end,
-		unsigned long pfn, pgoff_t *vm_pgoff_p)
+static int check_cow_pfnmap_range(unsigned long addr, unsigned long end,
+		unsigned long vm_start, unsigned long vm_end)
 {
 	/*
 	 * There's a horrible special case to handle copy-on-write
 	 * behaviour that some programs depend on. We mark the "original"
-	 * un-COW'ed pages by matching them up with "vma->vm_pgoff".
-	 * See vm_normal_page() for details.
+	 * un-COW'ed pages by matching them up with the anonymous page
+	 * offset. See vm_normal_page() for details.
 	 */
-	if (is_cow) {
-		if (addr != vm_start || end != vm_end)
-			return -EINVAL;
-		*vm_pgoff_p = pfn;
-	}
-
+	if (addr != vm_start || end != vm_end)
+		return -EINVAL;
 	return 0;
 }
 
@@ -3370,17 +3364,18 @@ int remap_pfn_range_prepare(struct vm_area_desc *desc)
 	const struct mmap_action *action = &desc->action;
 	const unsigned long start = action->remap.start;
 	const unsigned long end = start + action->remap.size;
-	const unsigned long pfn = action->remap.start_pfn;
 	const bool is_cow = vma_desc_is_cow_mapping(desc);
 	int err;
 
 	if (!range_in_vma_desc(desc, start, end))
 		return -EFAULT;
 
-	err = get_remap_pgoff(is_cow, start, end, desc->start, desc->end, pfn,
-			      &desc->pgoff);
-	if (err)
-		return err;
+	if (is_cow) {
+		err = check_cow_pfnmap_range(start, end, desc->start,
+					     desc->end);
+		if (err)
+			return err;
+	}
 
 	vma_desc_set_flags_mask(desc, VMA_REMAP_FLAGS);
 	return 0;
@@ -3394,11 +3389,13 @@ static int remap_pfn_range_prepare_vma(struct vm_area_struct *vma,
 	const bool is_cow = vma_is_cow_mapping(vma);
 	int err;
 
-	err = get_remap_pgoff(is_cow, addr, end, vma->vm_start, vma->vm_end,
-			      pfn, &vma->vm_pgoff);
-	if (err)
-		return err;
-
+	if (is_cow) {
+		err = check_cow_pfnmap_range(addr, end, vma->vm_start,
+					     vma->vm_end);
+		if (err)
+			return err;
+		vma_set_anon_pgoff(vma, pfn);
+	}
 	vma_set_flags_mask(vma, VMA_REMAP_FLAGS);
 	return 0;
 }
@@ -3436,6 +3433,8 @@ int remap_pfn_range_complete(struct vm_area_struct *vma,
 	const unsigned long size = action->remap.size;
 	const pgprot_t prot = action->remap.pgprot;
 
+	if (vma_is_cow_mapping(vma))
+		vma_set_anon_pgoff(vma, pfn);
 	return do_remap_pfn_range(vma, start, pfn, size, prot);
 }
 
diff --git a/mm/vma.c b/mm/vma.c
index c82e9306b11ac..2536862ff093a 100644
--- a/mm/vma.c
+++ b/mm/vma.c
@@ -2006,10 +2006,10 @@ struct vm_area_struct *copy_vma(struct vm_area_struct **vmap,
 	VMG_VMA_STATE(vmg, &vmi, NULL, vma, addr, addr + len);
 
 	/*
-	 * If a vma has not yet been faulted, update its anonymous pgoff to
-	 * match the new location to increase its chance of merging.
+	 * If a vma has not yet been faulted and can merge, update its anonymous
+	 * pgoff to match the new location to increase its chance of merging.
 	 */
-	if (!vma_has_anon_rmap(vma)) {
+	if (!vma_has_anon_rmap(vma) && vma_can_merge(vma)) {
 		anon_pgoff = addr >> PAGE_SHIFT;
 
 		if (vma_is_anonymous(vma)) {
diff --git a/mm/vma.h b/mm/vma.h
index a74143bd22746..8e506f5d15a79 100644
--- a/mm/vma.h
+++ b/mm/vma.h
@@ -290,8 +290,7 @@ static inline void assert_sane_pgoff(struct vm_area_struct *vma, pgoff_t pgoff)
 		return;
 	/*
 	 * File-backed VMAs have arbitrary page offset (either page offset into
-	 * file or for pfnmap the PFN of the start of the range or drivers may
-	 * set arbitrary page offset).
+	 * file or drivers may set arbitrary page offset).
 	 */
 	if (!vma_is_anonymous(vma))
 		return;
diff --git a/tools/testing/vma/include/dup.h b/tools/testing/vma/include/dup.h
index f9bafe4e20158..9e72d5f06e10e 100644
--- a/tools/testing/vma/include/dup.h
+++ b/tools/testing/vma/include/dup.h
@@ -1741,7 +1741,8 @@ static inline bool vma_flags_can_merge(const vma_flags_t *flags)
 	 * mapping not embodied in any attribute of the VMA.
 	 *
 	 * Additionally, private (CoW) PFN maps encode the source PFN of the
-	 * range in vma->vm_pgoff, which may otherwise cause spurious merges.
+	 * range in the anonymous page offset, which may otherwise cause
+	 * spurious merges.
 	 */
 	if (!vma_flags_is_mm_backed(flags))
 		return false;

-- 
2.56.1


