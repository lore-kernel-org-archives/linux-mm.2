Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2BD08606A680
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 11:39:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=s+tLHDpk
Received: by kanga.kvack.org (Postfix)
	id 0E64A6B05B6; Sun,  6 Dec 2026 06:39:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0BDD16B05B7; Sun,  6 Dec 2026 06:39:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F3C596B05B8; Sun,  6 Dec 2026 06:39:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id CBE876B05B6
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 06:39:15 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 6BAFD14056F
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 11:39:15 +0000 (UTC)
X-FDA: 85513362270.04.1DA9A54
Received: from mta1.migadu.com (out-97.mta1.migadu.com [95.215.58.97])
	by imf09.hostedemail.com (Postfix) with ESMTP id E033A140002
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 11:39:12 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=s+tLHDpk;
	spf=pass (imf09.hostedemail.com: domain of qiliang.yuan@linux.dev designates 95.215.58.97 as permitted sender) smtp.mailfrom=qiliang.yuan@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796557153;
	b=XbXrCx1EckiLT+YWS3aNN521DuK01wD9R8hg5HBQWbxyF2qkIIszjvOfT+RmYIp9dNqMFp
	Tvovgmb+4xRLfGI/xzvGT5YGkZGNrFUeeARdjmG4jh8/C3QDwk7v39DTZfCSdhBTVcJlwE
	ocHwqeOGGZozyzAqktHUHs0YH9WBds0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796557153;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kUgmMz96VsXVNt+5+J1GD/gDMCoW9hj/n7I714eG0cU=;
	b=h7GJrFru9ITuQQ2ErNmhzUSFh64G92wXZexHexjw0rqnMYxXkks+rJ/Zze9418OgWglqhS
	2AJdv9nnArxiA5vAct+hMKdtIlIPADu16qNvxoHRxTfz5LZ9SYLJxJYNX8yq+2SEvyaS1g
	ZceMQJCt3qBz7kzw9+2z0uYKz3/h1Vg=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=s+tLHDpk;
	spf=pass (imf09.hostedemail.com: domain of qiliang.yuan@linux.dev designates 95.215.58.97 as permitted sender) smtp.mailfrom=qiliang.yuan@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=kEMYR9dmHrwUlDiOoWFmk9+PIsFFbGqICszv//ArM1g=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796557146; v=1; x=1797161946;
 b=s+tLHDpk+nR+UxtpuMdBhIM7nUmk4z9wjjAn/F+oKlg+UEFtJggz0HT8smY2DnU4D4NEpErg
 2KgNv922dksos4dRyuhLATG7mFfOdFEDxq9W5YyHxrQ/DRlleiOuIhcS/k3rogW6edgJZPMIqEs
 iq5DxZezvNPR0e0MjhQSpiL8=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 930f9f0d9be15e11;
	Sun, 06 Dec 2026 11:39:06 +0000
X-Mizu-Trace-ID: 930f9f0d9be15e11
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Sun, 06 Dec 2026 06:38:39 -0500
Subject: [PATCH 2/8] sched/numa: Cover hugetlb mappings with accessed-bit
 sampling
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-feat-numab-series-v1-2-2af21ad24718@linux.dev>
References: <20261206-feat-numab-series-v1-0-2af21ad24718@linux.dev>
In-Reply-To: <20261206-feat-numab-series-v1-0-2af21ad24718@linux.dev>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, Mel Gorman <mgorman@suse.de>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, 
 David Hildenbrand <david@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>
Cc: Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Valentin Schneider <vschneid@redhat.com>, Zi Yan <ziy@nvidia.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Kefeng Wang <wangkefeng.wang@huawei.com>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, Qiliang Yuan <qiliang.yuan@linux.dev>
X-Mailer: b4 0.13.0
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: E033A140002
X-Rspam-User:
X-Stat-Signature: 1o14du5ytcmgjtpbf9hajjp4s458fcg7
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796557152-66918
X-HE-Meta: U2FsdGVkX1/PPRhz5bUfIBgzSPyjJXzURTnOVWZjARMVU7+gTiMM2wx8Q326H+lb3a0fBJhrBahI8/m/SOCj5+0B7W5qfVoCZBKG0i5lV1Q4Ed22UJ5eMeBHRboFqHkSHNgJ4bcDAfMzU2XOT1ZA7W7TnEiO/FJM7QBVF+M3wrOIItQSAbULg9aI1BdfTpmeukAXl28sGCmpXWN3Sp46/shPrMp5+waKyPPJNkJjoCxR9MZlL/DoUaCw0bsCUZ6w8JZjr6wRqIkEj/CNRXQblbR9Ek4lXnCUJoPcKM5KAnlXjiT/xgICimBVHlnYQVdpDJn8+7Ysv9RNy3nLLhdD/Lvb92bKZ2sy9gzGl848bx+Ey/0K4VnSejahIbRclleVyW8aRa5A+nGuqTIMlB0ILHw6jXo1MaZw1nB6cLUMZLM+/6F17yO7D1wzgwzhdfRUAbnoSu64UzU95uUyhx2MaGhr2bY5fJP6AZAuIwaOmTnnLr9Bbem9/MaTORIiWFsBcgEMNPad9hlumjoyb6qWqYmFj+zs+vsvebKCs2sMjBdwGIRfdgcJu0UMLOunA/WA8PGnhVAfkWevbJZ3YiFg7Mvciu3BYAu66Zm2D74mhzhro50Gas8TKwUsy0yGYg2mVIQY2MagTkOvmtcmIoYVk7t/KDn2MdttAPG0FhsGu6l5rlhaHhGM2mx4UjkiD3UvgrUMMKHFGWYyFmJozXu7uwz+p64kaYWqCkwhm8Qdww7E0ksIHST6KH0YAAyAvrB4kIWxkwBt2VNBszZvxzRihM80CDHvfqLfJlOj4utEhRyFX5ymh1/Ml/9CcBZhitoSDTYlpdxdeeACM9Ud4nT/MNcE+IMNsW+/zKqJtlzgDdINcBhktDhHBsNz6qQ/YK2aEYoiOkP0NnKJjjtWz9s+rxqKS1Q+ZGuAczFANduual/W9NlocUKfA7Mp7JztE/YOc9tUCFlKtH1eq/a65jT
 0ss5AxAv
 GFIesjx8m4O3Wwlf7mTp28HGBfC7N7xDzJnt4TF0kCz8y3cvGvWj69TwWDu00/MmoIG89zHKi0lfDp9pqeQJtzZ2nrWn3S7IdjTy1eAUCP2AShC01DrkCQYJVrujcsqWWgW/HC/TO6Q/vRw4O5vj/vcrxroNvoVnAgB2LuQpQvKnvgMldHrsbzOEM04Zm2v187vyAV2XZJjdCi1fKQRP4mvEvXekYPe6xtCB+tcRorbDHGSAK5DM3LJuzizIphym4SwvaI6wb/pp1WrZ+hUWhmqtzYdbYkZcxhhKWh6mVAuNRW7RjtzuLNf5nPDp7EqYS0PtPHztOYN+IQu+HHm3PIQAUrKifUPctidcXc+OlI1R4pl716jIYj5ilLOmjFZNeJk0299w9suf1giaUBuYQmguWd9ZCuFXmQXxCkm+CP3g5Xi5uNVuAvpNZBd9+TGlUdnkH
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

task_numa_work() skips hugetlb VMAs entirely: hugetlb pages are not
migrated by NUMA balancing, so there is no point in making them fault.
Guest memory of virtual machines is commonly backed by hugetlb pages.

As with pinned memory, skipping them leaves the scheduler blind to where
that memory lives. A vCPU or any other task working on hugetlb memory
gets no preferred node from it and can stay on the far side of the
machine indefinitely.

Sample hugetlb VMAs instead: test and clear the accessed bit of each
present huge page in the scanned range and account the accessed pages as
faults on their node, without changing the protection. Such sample-only
ranges are charged to the virtual scan budget only, like ranges where no
PTE was updated, so they do not slow down the scanning of migratable
memory.

A task copying within 4 GiB of 2 MiB hugetlb pages on node 0 of an
8-node VM (2 packages of 4 nodes, 8 vCPUs and 4 LLCs per node, SLIT
10/15/25/27, guest memory on host huge pages), started on node 1, 4 or
5, 3 runs of 40 s per start node, alternating with the kernel without
this patch; time of the last copy. A copy takes 244 to 248 ms anywhere
in the package of the memory and 394 to 520 ms on the other one. With
the patch every run settled on node 0, within 3.4 to 5.6 s:

                                 before          after  change
  runs settled on node 0             0/9            9/9
  runs ending off package            5/9            0/9
  slowest run (ms)                   520            248    -52%
  median run (ms)          394 (245-520)  246 (244-248)    -38%

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
 kernel/sched/fair.c | 20 +++++++++++++-------
 mm/mempolicy.c      | 34 ++++++++++++++++++++++++++++++++--
 2 files changed, 45 insertions(+), 9 deletions(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 14a4a15ac2747..eaf8b77ecb6ac 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -4292,6 +4292,7 @@ static void task_numa_work(struct callback_head *work)
 	bool vma_pids_forced = false;
 	unsigned long *node_pages = NULL;
 	unsigned long nr_sampled;
+	bool sample_only;
 	int nid;
 
 	WARN_ON_ONCE(p != container_of(work, struct task_struct, numa_work));
@@ -4350,9 +4351,8 @@ static void task_numa_work(struct callback_head *work)
 	if (!pages)
 		return;
 
-	if (mm_flags_test(MMF_HAS_PINNED, mm))
-		node_pages = kcalloc(nr_node_ids, sizeof(*node_pages),
-				     GFP_KERNEL | __GFP_NOWARN);
+	node_pages = kcalloc(nr_node_ids, sizeof(*node_pages),
+			     GFP_KERNEL | __GFP_NOWARN);
 
 	if (!mmap_read_trylock(mm)) {
 		kfree(node_pages);
@@ -4378,8 +4378,11 @@ static void task_numa_work(struct callback_head *work)
 	}
 
 	for (; vma; vma = vma_next(&vmi)) {
-		if (!vma_migratable(vma) || !vma_policy_mof(vma) ||
-			vma_is_hugetlb(vma) || !vma_is_mm_managed(vma)) {
+		/* Hugetlb pages are not migrated but their accesses are sampled. */
+		sample_only = node_pages && vma_is_hugetlb(vma);
+		if (!sample_only &&
+		    (!vma_migratable(vma) || !vma_policy_mof(vma) ||
+		     vma_is_hugetlb(vma) || !vma_is_mm_managed(vma))) {
 			trace_sched_skip_vma_numa(mm, vma, NUMAB_SKIP_UNSUITABLE);
 			continue;
 		}
@@ -4475,9 +4478,12 @@ static void task_numa_work(struct callback_head *work)
 			start = max(start, vma->vm_start);
 			end = ALIGN(start + (pages << PAGE_SHIFT), HPAGE_SIZE);
 			end = min(end, vma->vm_end);
-			nr_pte_updates = change_prot_numa(vma, start, end);
+			nr_pte_updates = 0;
 			nr_sampled = 0;
-			if (node_pages)
+			if (!sample_only)
+				nr_pte_updates = change_prot_numa(vma, start, end);
+			if (sample_only || (node_pages &&
+					    mm_flags_test(MMF_HAS_PINNED, mm)))
 				nr_sampled = numa_sample_range(vma, start, end,
 							       node_pages);
 			if (nr_sampled)
diff --git a/mm/mempolicy.c b/mm/mempolicy.c
index d11c38828ee87..fcdcf69f8e6c7 100644
--- a/mm/mempolicy.c
+++ b/mm/mempolicy.c
@@ -996,9 +996,39 @@ static int numa_sample_pmd_entry(pmd_t *pmd, unsigned long addr,
 	return 0;
 }
 
+#ifdef CONFIG_HUGETLB_PAGE
+static int numa_sample_hugetlb_entry(pte_t *pte, unsigned long hmask,
+				     unsigned long addr, unsigned long end,
+				     struct mm_walk *walk)
+{
+	struct hstate *h = hstate_vma(walk->vma);
+	struct numa_sample_walk *sw = walk->private;
+	unsigned long psize = huge_page_size(h);
+	spinlock_t *ptl;
+	pte_t entry;
+	int nid;
+
+	ptl = huge_pte_lock(h, walk->mm, pte);
+	entry = huge_ptep_get(walk->mm, addr, pte);
+	if (pte_present(entry) && pte_young(entry)) {
+		nid = folio_nid(pfn_folio(pte_pfn(entry)));
+		entry = huge_ptep_get_and_clear(walk->mm, addr, pte, psize);
+		set_huge_pte_at(walk->mm, addr, pte, pte_mkold(entry), psize);
+		sw->node_pages[nid] += pages_per_huge_page(h);
+		sw->nr_young += pages_per_huge_page(h);
+	}
+	spin_unlock(ptl);
+
+	return 0;
+}
+#else
+#define numa_sample_hugetlb_entry	NULL
+#endif
+
 static const struct mm_walk_ops numa_sample_ops = {
 	.pud_entry	= numa_sample_pud_entry,
 	.pmd_entry	= numa_sample_pmd_entry,
+	.hugetlb_entry	= numa_sample_hugetlb_entry,
 	.walk_lock	= PGWALK_RDLOCK,
 };
 
@@ -1009,8 +1039,8 @@ static const struct mm_walk_ops numa_sample_ops = {
  * @end: End of the range.
  * @node_pages: Per-node counters, indexed by node id.
  *
- * Test and clear the accessed bit of pinned folios and add the pages found
- * accessed to @node_pages for the node they reside on.
+ * Test and clear the accessed bit of hugetlb pages and of pinned folios and
+ * add the pages found accessed to @node_pages for the node they reside on.
  *
  * Return: The number of pages found accessed.
  */

-- 
2.43.0


