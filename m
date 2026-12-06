Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 69171606A69D
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 11:39:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DtkBSzS6
Received: by kanga.kvack.org (Postfix)
	id 664F36B05BA; Sun,  6 Dec 2026 06:39:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5F3906B05BB; Sun,  6 Dec 2026 06:39:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 52B306B05BC; Sun,  6 Dec 2026 06:39:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 22AE46B05BA
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 06:39:32 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 596B01C4121
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 11:39:31 +0000 (UTC)
X-FDA: 85513362942.28.E16642B
Received: from mta0.migadu.com (out-214.mta0.migadu.com [91.218.175.214])
	by imf20.hostedemail.com (Postfix) with ESMTP id 31C011C0004
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 11:39:28 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=DtkBSzS6;
	spf=pass (imf20.hostedemail.com: domain of qiliang.yuan@linux.dev designates 91.218.175.214 as permitted sender) smtp.mailfrom=qiliang.yuan@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796557169;
	b=dR3hqhhna49OLRsWP5ELr7CV3jzM2qznJ5/OyrMB2k2HzO2pmW1p/wMxBJesBHBDqm1cC0
	pXZC3cpE3jwqkAr6Zl6LWEs5Mn04Q+EkDOW+n99tgCljp6ZE6BwHqrS+u8eflo7s2KBfNa
	+mEUKcjjSsyXugUrDbx/6W14jBD2wr8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796557169;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/XgrNherqBcrdmGrrzhT0qcPd9K58FB+Z6L6wSVOYrA=;
	b=PGUSVRiSJCauoun/isG32F2hIMFDzeziGp0P5VnfR6JT6LAtF/eFx28U0LLoJUsEPoy0Ab
	eX5IQ801lr8vnFwJGZGfn4fAn4PHGdaQ5C1mCY6H7dYJlLtDPn0rEARdJEbwBeW4/AwotU
	yQZkywaypcUKrOyFq9Tuf4plI2o1Ky8=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=DtkBSzS6;
	spf=pass (imf20.hostedemail.com: domain of qiliang.yuan@linux.dev designates 91.218.175.214 as permitted sender) smtp.mailfrom=qiliang.yuan@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=7EKFTD7TGP6MOhPo8XLzswKHm7hwxul7GJi593tyZz4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796557167; v=1; x=1797161967;
 b=DtkBSzS6A7l2HEzxahBqRbGXg0OQFXWzJOpISfHXledEMxZvSiKrzd3Au2ptkr3YF2UhZiaV
 yErVCQhOXgbch+ktTMNEOfuZKrsowQZ2UnuLCDvPymnu9Fdx/JbF4dKq/MyNnXkgExUF82+B+Md
 lm4tkxOCtTOAFOwPug3cMq8k=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 658ef1bb67717916;
	Sun, 06 Dec 2026 11:39:27 +0000
X-Mizu-Trace-ID: 658ef1bb67717916
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Sun, 06 Dec 2026 06:38:41 -0500
Subject: [PATCH 4/8] mm/mempolicy: consult secondary MMUs when sampling
 accessed bits
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-feat-numab-series-v1-4-2af21ad24718@linux.dev>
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
X-Stat-Signature: ooeugmu4o9nw7oie6opg8f7fic11wdpj
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 31C011C0004
X-Rspamd-Server: rspam01
X-HE-Tag: 1796557168-780689
X-HE-Meta: U2FsdGVkX18gfq6UEy2wKTJ+N+YYYCDlBHTDnZ/AirAtxQELOPyo3xQCV3bBC/5BhwrhwISo7ZnFf8Bspbl/jZ1sV1zx7u8KB91eM6o3/kpLCD14/xPEKrpMMaJhQ5A3XbOHglTSiqSaMnvPVwHQCnx5SD+0S4WOOVHKCZ5R0779Dwf1tcgEX8w6igv23hKPc/RM7cVn9FHe+1K3WZjQ4b3gHSHXNbzbpO2yImOo1eKqGiaBmZ3soxjVmzwhUEY9Ay4BfeL2t+8MC6fJ5TomW0XP3trSMl8YqqIXbqoGIrwPT+12G3jcBkTY9Bl5OIp+EXSB7u+lr7+QvgGjy21Q3m3sZKdl4cSdWZrUWskKssshC+Mqfe2iE+JMxHhprhnYTbzp6+bjeKbgdTRxNajLtIZZ4ntC98BZ6zrvCztqtilfG0vrL9Fw4/LTuvoDHXjpwb5G11xlAEapm7/goKbeUK+jgXIdK0+mebT5WoN1dQRXOEJ/iSBEUSsFQpUC682J2DI5pMwzW0xu8ONVTLQQ9BDjRs7UeIWW7tqpNKjWV7gKaQmc+0AroM4dWDZMPKXPX3vtrqR51Cd0YKqiyBj1pO4GkbjNkL+kj1Jkkqkj9QkdzGAqiNCTcMd75k7bt0Gp7n/oWjYYv8vyhnqjXsq70wz8BkxF6DF3fm+3dnwzmu4HUVDaZTU3wwQgRFM+0VKCQ5ZxCoVbbPrSq0i2k2SJca5v4bfGxc6ueDCNblubtj4AU7NaFoR7cna+HtxtfZrhrPeQXVGtDPkt9RpeHlPDxuzPtag/G99J/edpH/Igw61ZsG/ZPTf3tWNCvrku/Uk8/9SwC1QDs6hlbHRPcon84c8bJ4jkeJ0z49VZJezqGnW41idIiwpw0zF7svObr9hhISKK6tMhAZSrsakEvCmUIlzneZUCpSVFfL5GHc/pZwiLQiXoIhoLNEDKrbExwQVAafg1I/Kv9apGh4p86qU
 bnDcf3P3
 2zvF9dES4SpOEy0nGVUm4MPgWThA/1246dv2Wac9wmPGUirSL6jiKBjNjPtHWPzuo0TlZ3PI2Pb1/1zQDC3YhOAbLzUG5wlGbl7riLyT/2tBdqLMLflDui6ZEpYD7IivhnTf5AlITkaA+SyIW/KNePCZaABiYxNry6/4AcYDqDzyA5Y4G8cHI+T3XKhPhtkX/OCafb8W/fFG1TbsKqGebFKTKb+tBjmKl1ZDddBMB/NO7NT5BOEOiyFOeDaBWn1/fyoxGCcXfCbZfIGU7Mkydd5alrBA8mGByorc0Dt/KQwuz1GGiCokfqdYNZ7R6ndtFt1E+Z4dJs2DF7R8KW85OKHW035HX3lJyVaLk+v986mY3aTpReAOh9dtYmxT1O33lSxAkfqrZaVxbHWcCCn6MHZgGV6/9L0wGjj1pKpOEvycsHmYg32RnbLE5krXyGmpjM11nNCa4wG2np1o=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Accesses made through a secondary MMU do not set the accessed bit of
the primary page table. A KVM guest reading its hugetlb backed memory
sets the bit in the stage-2 or nested page table only.

Sampling the primary PTEs of the VMM therefore finds that memory idle,
apart from the bits left behind once when it was populated, and the
vCPU threads get no lasting placement signal from it.

Test the accessed bit of secondary MMUs too, with
mmu_notifier_test_young(), and count the page as accessed if either is
set. mmu_notifier_test_young() takes one address, so for a huge mapping
only its first base page is tested, and a secondary MMU that maps it
with smaller entries is undersampled. Testing is enough to tell where
the guest memory lives, and clearing the bit with
mmu_notifier_clear_young() instead is costly when the L1 memory itself
is not backed by huge pages: with such an L1, copy rounds of about 285
ms in an L2 guest with 6 GiB of hugetlb memory took 406 to 841 ms every
2.5 to 4.8 s, and none did with testing alone. With huge pages behind
the L1, both give the same placement and copy times: 133 against 134 ms
with the whole series in the test below.

An L2 guest whose 6 GiB of hugetlb memory are split between node 0 and
node 4 of the L1 VM used for the previous patches copies within 2 GiB of
the node 4 part, its vCPU started on node 0; 3 rounds of 2 runs of 60 s
alternating with the kernel without this patch, median copy time over
the second half of each run. Without the patch the accessed bits left by
populating the guest memory are found once, on both nodes alike, and the
vCPU never stays on node 4. With it the vCPU moves there after 20 to 27
s in every run and stays:

                                before          after  change
  runs ending on node 4            0/6            6/6
  copy 2 GiB (ms)        205 (203-207)  134 (132-134)    -35%

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
 mm/mempolicy.c | 42 ++++++++++++++++++++++++++++++------------
 1 file changed, 30 insertions(+), 12 deletions(-)

diff --git a/mm/mempolicy.c b/mm/mempolicy.c
index e69a4b38b136e..f4bb2a980072e 100644
--- a/mm/mempolicy.c
+++ b/mm/mempolicy.c
@@ -961,6 +961,7 @@ static int numa_sample_pmd_entry(pmd_t *pmd, unsigned long addr,
 	pte_t *start_pte, *pte, ptent;
 	struct folio *folio;
 	spinlock_t *ptl;
+	bool young;
 
 	ptl = pmd_trans_huge_lock(pmd, vma);
 	if (ptl) {
@@ -968,10 +969,13 @@ static int numa_sample_pmd_entry(pmd_t *pmd, unsigned long addr,
 
 		folio = pmd_present(pmdval) ?
 			vm_normal_folio_pmd(vma, addr, pmdval) : NULL;
-		if (numa_sample_folio(sw, folio) &&
-		    pmdp_test_and_clear_young(vma, addr, pmd)) {
-			sw->node_pages[folio_nid(folio)] += HPAGE_PMD_NR;
-			sw->nr_young += HPAGE_PMD_NR;
+		if (numa_sample_folio(sw, folio)) {
+			young = pmdp_test_and_clear_young(vma, addr, pmd);
+			young |= mmu_notifier_test_young(walk->mm, addr);
+			if (young) {
+				sw->node_pages[folio_nid(folio)] += HPAGE_PMD_NR;
+				sw->nr_young += HPAGE_PMD_NR;
+			}
 		}
 		spin_unlock(ptl);
 		return 0;
@@ -991,7 +995,9 @@ static int numa_sample_pmd_entry(pmd_t *pmd, unsigned long addr,
 		if (!numa_sample_folio(sw, folio))
 			continue;
 
-		if (ptep_test_and_clear_young(vma, addr, pte)) {
+		young = ptep_test_and_clear_young(vma, addr, pte);
+		young |= mmu_notifier_test_young(walk->mm, addr);
+		if (young) {
 			sw->node_pages[folio_nid(folio)]++;
 			sw->nr_young++;
 		}
@@ -1011,17 +1017,26 @@ static int numa_sample_hugetlb_entry(pte_t *pte, unsigned long hmask,
 	struct numa_sample_walk *sw = walk->private;
 	unsigned long psize = huge_page_size(h);
 	spinlock_t *ptl;
+	bool young;
 	pte_t entry;
 	int nid;
 
 	ptl = huge_pte_lock(h, walk->mm, pte);
 	entry = huge_ptep_get(walk->mm, addr, pte);
-	if (pte_present(entry) && pte_young(entry)) {
+	if (pte_present(entry)) {
 		nid = folio_nid(pfn_folio(pte_pfn(entry)));
-		entry = huge_ptep_get_and_clear(walk->mm, addr, pte, psize);
-		set_huge_pte_at(walk->mm, addr, pte, pte_mkold(entry), psize);
-		sw->node_pages[nid] += pages_per_huge_page(h);
-		sw->nr_young += pages_per_huge_page(h);
+		young = pte_young(entry);
+		if (young) {
+			entry = huge_ptep_get_and_clear(walk->mm, addr, pte,
+							psize);
+			set_huge_pte_at(walk->mm, addr, pte, pte_mkold(entry),
+					psize);
+		}
+		young |= mmu_notifier_test_young(walk->mm, addr);
+		if (young) {
+			sw->node_pages[nid] += pages_per_huge_page(h);
+			sw->nr_young += pages_per_huge_page(h);
+		}
 	}
 	spin_unlock(ptl);
 
@@ -1046,8 +1061,11 @@ static const struct mm_walk_ops numa_sample_ops = {
  * @node_pages: Per-node counters, indexed by node id.
  * @all: Sample every folio instead of pinned folios only.
  *
- * Test and clear the accessed bit of hugetlb pages and of pinned folios and
- * add the pages found accessed to @node_pages for the node they reside on.
+ * Test and clear the accessed bit of hugetlb pages and of pinned folios, test
+ * the accessed bit kept by secondary MMUs, and add the pages found accessed to
+ * @node_pages for the node they reside on. mmu_notifier_test_young() takes a
+ * single address, so a secondary MMU is asked about the first base page of a
+ * huge mapping only; one that maps it with smaller entries is undersampled.
  *
  * Return: The number of pages found accessed.
  */

-- 
2.43.0


