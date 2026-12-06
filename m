Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ABB3D606A683
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 11:39:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tmIBFjDk
Received: by kanga.kvack.org (Postfix)
	id 6D9666B05B8; Sun,  6 Dec 2026 06:39:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6B0E46B05B9; Sun,  6 Dec 2026 06:39:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5EDE96B05BA; Sun,  6 Dec 2026 06:39:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 349306B05B8
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 06:39:23 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id A3C12407CA
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 11:39:22 +0000 (UTC)
X-FDA: 85513362564.22.31159B2
Received: from mta0.migadu.com (out-207.mta0.migadu.com [91.218.175.207])
	by imf25.hostedemail.com (Postfix) with ESMTP id 9682FA000E
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 11:39:20 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=tmIBFjDk;
	spf=pass (imf25.hostedemail.com: domain of qiliang.yuan@linux.dev designates 91.218.175.207 as permitted sender) smtp.mailfrom=qiliang.yuan@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796557160;
	b=woxWgFnDCt29s+3IrguNXma8hqnTDQY7sQGmjUQrGf/VSLd3sidoEdrUPfK8n9eEZthqx3
	D4Zj6cETtm5b6US3eYSMuNlWjql007Tw0S6C5ZQA2WVV7EPGtv/QdYq0XgappXT/4WWar1
	hdsDV4XAVAN0duCm7fH1UX5zIYyCAjo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796557160;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wg5+CT2o4OPwLq1vmxFdgNYedGSBYO5keqjG87PqPUg=;
	b=An4H+QZ1zVAShrymxCgcdpPuLoHQUa3+4OxUOXk1hf6wWd5ZbgpkCxl78Bar6Ata+3Qykr
	o9nBHNvT7Dps4uneGQUcVfTYu5Ey1WAE9OcXDODLMz0SSn3u9EHQ7hvFWgzzQ5FuRVJjDd
	Vim7Q0KU4wSbVS9dhtaec5ZgSsu7ecE=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=tmIBFjDk;
	spf=pass (imf25.hostedemail.com: domain of qiliang.yuan@linux.dev designates 91.218.175.207 as permitted sender) smtp.mailfrom=qiliang.yuan@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=LwA0ZkLvwytrNYSoUF6/CVY2KXw/EaRoYT0JsoniCXc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796557158; v=1; x=1797161958;
 b=tmIBFjDkswHcUmHEuGynvzvvaUcA1xMLUTgrClRdgSJzyWVtT8CacI/1nXQ4J4nW62TWhcHx
 J5ovWT8B9l6A4jeZkmjgq7UCb76R5k+AhplwqDIOgfOd1hqc2iM/YiW9HbiBGbRV4m4xhM+bz1B
 BPr0SPMJPamnqKuiIupM9JlE=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id cc9e04e99b7c4b69;
	Sun, 06 Dec 2026 11:39:18 +0000
X-Mizu-Trace-ID: cc9e04e99b7c4b69
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Sun, 06 Dec 2026 06:38:40 -0500
Subject: [PATCH 3/8] sched/numa: Extend accessed-bit sampling to DAX
 mappings
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-feat-numab-series-v1-3-2af21ad24718@linux.dev>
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
X-Rspamd-Queue-Id: 9682FA000E
X-Rspam-User:
X-Stat-Signature: huuwotoofymqb9y4bx7oaiihsue7w3c7
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796557160-58966
X-HE-Meta: U2FsdGVkX1+3vVBaDOtUOY/qIgFw9Q733axKdtKuLQJQBOrDT7nU3ovoBoVKfuxJ9758GeLmSnaZWPvRs3Ry3YvyKTBbWUGRZDfF0ML2Um8vm0ZXNNlReDoRQKexLlXpwqiPw0GaCTnoWix5jROwApPOvBD7/YM/eizVr1W05BAAkdAblkAM7n0rNTnr2VZyarptg0Wl7wyK2ceSXNUFmPe3U7xhrITT/vmIsdCbpSN5lJhPToxmDFZH1q2H2C3wYQ2c/Lm/ZTYC1IAt/4rdw0hcb/4MiFHrwaTlsCCHfbYOEjwC1N69XpTyMC8BhQe0d70QSX/6MULPy6XwO5Fbcc+9bOYD7hgsMo+YRsCnIFCBlxR9W0K1KWcAwlqknvX0/nmjo56VEWBOfQrJz8hzJTyhRoz/8Q3R0CMRJbqz5SRHnbcCy9SGK3DlGqUCmq6J7ONSytQiANFxQ9ra2djzh/cDB3meNGPSg2lWPfDjNf3budKQttcbyDA3Q5qMXPZ6lWo8Ip+gVHEBcxzwgnXZFqOeZNPBI4CgTH88PoKsPzRRNsbEpHCQzVAuEpmbhiYm6B3yrMCwlUxBLIdEBCNegZokvG8i9l9CM4xDzKcpP5aww147NUrRm8bdWfwNGN7zv4sMRU6MKjUREX7oQqY71MNrMuVpIOZ0flCZMkpf22jmIJrx/9LY05TH9wcPvGSOpBaNrYT++bo1OCXjpBob9CoyASFO02PGnYhzKXHzLiInHgbd53yjB7ZoT0hE6EkSiS+zMiPmj3zUhZ83DEr7CF7/wEMWm8TZpC0QwJNtKfbw4Ag7gVfe7HnNWQpe3E8UamVH6PNxbj4z1qlVLrUNcfpPxVhHwTydHGU5Fz8Kk+0md6WyOpyrEuebtar5EYZfD+DKY8EoT5+WOV9VbW1jt4k0VWTlmLNH3MdH/b3geiwId5vQ/G5VaF8Z1jEsJHgcpR9ylQhm8cLi4z5tbDz
 /wmbfehy
 Ni7DV6Tb3lqr+SvzmxpPkNhNpTKsHBScEL06d8v1JM6SaLJplfrUQGMO+QmQ4pafvF4v9iP8HegrF33T0oq88heaUN19rCcA/Lyom7Q5TzlcETXxXfnMDpIvkPTikqoRHoiiuL39HQ6/5rUqTpKHux94r6uwyRs60Vi+L6C56CyCVGJAUmu2b8einB1Y2xJzcU025I1mDoHDjvvT0A3vq7wZXtN2BJlyOOQXucRFsrHuKQbHgKU9/62OFnw43nUO1mFy4hKRRF0QHFNK9XEmgECESbKlFJ401m2cLB2RUeurBXJ0IkmcYfJoNcPynnoGtfJKkrVtuWnZMygWKvJAQCPqgVm40UFD2r178sf1o3Zwyl9C5Ms4X3wpH4PZIQnAtS9vZMLchvutM8RGQlaw3tIvrRF0j+N9Wm/6SbiTMACbvW7HnoEbxwuDVqTu9fnxe/kPMZxReXh/gXfc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DAX mappings point straight at persistent memory or other device memory.
Their pages are not on the LRU and are never migrated, and
vma_migratable() makes task_numa_work() skip such VMAs.

Where that memory sits still matters to the task using it. A task
working on a DAX file whose device is attached to one node gets no
placement signal from it and may run on the other package for good.

Treat DAX VMAs like hugetlb ones: sample every folio in the range rather
than only pinned ones, and account the pages found accessed as faults on
the node of the device memory, without changing the protection.

A task copying within a 3 GiB file on ext4 mounted with dax=always on
emulated pmem (memmap=4G!8G) of node 0 in an 8-node VM (2 packages of 4
nodes, 8 vCPUs and 4 LLCs per node, SLIT 10/15/25/27, guest memory on
host huge pages), started on node 4, 3 rounds of 2 runs of 40 s
alternating with the kernel without this patch; time of the last copy.
With the patch every run settled on node 0, within 1.4 to 1.8 s:

                                 before          after  change
  runs settled on node 0             0/6            6/6
  runs ending off package            6/6            0/6
  slowest run (ms)                   362            189    -48%
  median run (ms)          298 (292-362)  186 (183-189)    -38%

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
 include/linux/mm.h  |  3 ++-
 kernel/sched/fair.c | 11 ++++++++---
 mm/mempolicy.c      | 16 ++++++++++++----
 3 files changed, 22 insertions(+), 8 deletions(-)

diff --git a/include/linux/mm.h b/include/linux/mm.h
index d887d74d54975..df33d4519fae0 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -5030,7 +5030,8 @@ void vma_set_file(struct vm_area_struct *vma, struct file *file);
 unsigned long change_prot_numa(struct vm_area_struct *vma,
 			unsigned long start, unsigned long end);
 unsigned long numa_sample_range(struct vm_area_struct *vma, unsigned long start,
-				unsigned long end, unsigned long *node_pages);
+				unsigned long end, unsigned long *node_pages,
+				bool all);
 #endif
 
 struct vm_area_struct *find_extend_vma_locked(struct mm_struct *,
diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index eaf8b77ecb6ac..520728ada00fb 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -4378,8 +4378,12 @@ static void task_numa_work(struct callback_head *work)
 	}
 
 	for (; vma; vma = vma_next(&vmi)) {
-		/* Hugetlb pages are not migrated but their accesses are sampled. */
-		sample_only = node_pages && vma_is_hugetlb(vma);
+		/*
+		 * Hugetlb and DAX pages are not migrated but their accesses are
+		 * sampled.
+		 */
+		sample_only = node_pages &&
+			      (vma_is_hugetlb(vma) || vma_is_dax(vma));
 		if (!sample_only &&
 		    (!vma_migratable(vma) || !vma_policy_mof(vma) ||
 		     vma_is_hugetlb(vma) || !vma_is_mm_managed(vma))) {
@@ -4485,7 +4489,8 @@ static void task_numa_work(struct callback_head *work)
 			if (sample_only || (node_pages &&
 					    mm_flags_test(MMF_HAS_PINNED, mm)))
 				nr_sampled = numa_sample_range(vma, start, end,
-							       node_pages);
+							       node_pages,
+							       sample_only);
 			if (nr_sampled)
 				vma_set_access_pid_bit(vma);
 
diff --git a/mm/mempolicy.c b/mm/mempolicy.c
index fcdcf69f8e6c7..e69a4b38b136e 100644
--- a/mm/mempolicy.c
+++ b/mm/mempolicy.c
@@ -935,8 +935,14 @@ unsigned long change_prot_numa(struct vm_area_struct *vma,
 struct numa_sample_walk {
 	unsigned long *node_pages;
 	unsigned long nr_young;
+	bool all;
 };
 
+static bool numa_sample_folio(struct numa_sample_walk *sw, struct folio *folio)
+{
+	return folio && (sw->all || folio_maybe_dma_pinned(folio));
+}
+
 static int numa_sample_pud_entry(pud_t *pud, unsigned long addr,
 				 unsigned long next, struct mm_walk *walk)
 {
@@ -962,7 +968,7 @@ static int numa_sample_pmd_entry(pmd_t *pmd, unsigned long addr,
 
 		folio = pmd_present(pmdval) ?
 			vm_normal_folio_pmd(vma, addr, pmdval) : NULL;
-		if (folio && folio_maybe_dma_pinned(folio) &&
+		if (numa_sample_folio(sw, folio) &&
 		    pmdp_test_and_clear_young(vma, addr, pmd)) {
 			sw->node_pages[folio_nid(folio)] += HPAGE_PMD_NR;
 			sw->nr_young += HPAGE_PMD_NR;
@@ -982,7 +988,7 @@ static int numa_sample_pmd_entry(pmd_t *pmd, unsigned long addr,
 			continue;
 
 		folio = vm_normal_folio(vma, addr, ptent);
-		if (!folio || !folio_maybe_dma_pinned(folio))
+		if (!numa_sample_folio(sw, folio))
 			continue;
 
 		if (ptep_test_and_clear_young(vma, addr, pte)) {
@@ -1038,6 +1044,7 @@ static const struct mm_walk_ops numa_sample_ops = {
  * @start: Start of the range.
  * @end: End of the range.
  * @node_pages: Per-node counters, indexed by node id.
+ * @all: Sample every folio instead of pinned folios only.
  *
  * Test and clear the accessed bit of hugetlb pages and of pinned folios and
  * add the pages found accessed to @node_pages for the node they reside on.
@@ -1045,9 +1052,10 @@ static const struct mm_walk_ops numa_sample_ops = {
  * Return: The number of pages found accessed.
  */
 unsigned long numa_sample_range(struct vm_area_struct *vma, unsigned long start,
-				unsigned long end, unsigned long *node_pages)
+				unsigned long end, unsigned long *node_pages,
+				bool all)
 {
-	struct numa_sample_walk sw = { .node_pages = node_pages };
+	struct numa_sample_walk sw = { .node_pages = node_pages, .all = all };
 
 	/*
 	 * Like the MGLRU page table walk, clear the accessed bits without flushing

-- 
2.43.0


