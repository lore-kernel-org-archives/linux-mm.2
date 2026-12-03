Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AFF36606A32C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 18:18:16 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 922E86B05B4; Thu,  3 Dec 2026 13:18:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8D5E56B05B5; Thu,  3 Dec 2026 13:18:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7EB9B6B05F0; Thu,  3 Dec 2026 13:18:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 56CEC6B05B4
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:18:15 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id AAE23C0844
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 18:18:14 +0000 (UTC)
X-FDA: 85503481308.23.3A6F07B
Received: from spam01.hygon.cn (unknown [101.204.27.37])
	by imf27.hostedemail.com (Postfix) with ESMTP id A3D094000F
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 18:18:10 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=none;
	dmarc=pass (policy=none) header.from=hygon.cn;
	spf=pass (imf27.hostedemail.com: domain of qiuzhiteng@hygon.cn designates 101.204.27.37 as permitted sender) smtp.mailfrom=qiuzhiteng@hygon.cn
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796321893;
	b=WZuzjdWGGx6igAIyqPI8pf0rH6U68Tc4vU5uOFM7ShFaXly9sXhL7zieifUym3BqLwyUKI
	FWZiOBYTsuR+A+PvDCsQm06edSmmbcEg1zOYGkHR+N8T/GI6fZuiNZIxpQ1J2EUVn6blwY
	OGvAxtmN+opO9+/qrmvMWiLYuQy4vLU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796321893;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references; bh=9uudObivaJFy7NgQpU+RGG6TpUWfuykVMlBF02uULkY=;
	b=YT29pXVz8nH3gNNh5ucIYOqoEfmd1WLGHweUF3aQOnfDU3hd3gMgartLr7js6Na3WYMhPa
	TCPaVLYDldNb+4zIgDgE2MtvkT3EbdQKjtk0BfC9k1CROFFHi5hnNO4nDrRGYkDjRQ09/6
	24+RqHlE4pot3xLaICpliiuxdzboGX8=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=none;
	dmarc=pass (policy=none) header.from=hygon.cn;
	spf=pass (imf27.hostedemail.com: domain of qiuzhiteng@hygon.cn designates 101.204.27.37 as permitted sender) smtp.mailfrom=qiuzhiteng@hygon.cn
Received: from maildlp2.hygon.cn (unknown [127.0.0.1])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jgNCb4Q5Pzg1cV;
	Fri,  4 Dec 2026 02:18:03 +0800 (CST)
Received: from maildlp2.hygon.cn (unknown [172.23.18.61])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jgNCY07YbzVcB5;
	Fri,  4 Dec 2026 02:18:01 +0800 (CST)
Received: from cncheex04.Hygon.cn (unknown [172.23.18.114])
	by maildlp2.hygon.cn (Postfix) with ESMTPS id 6B0DE3453CEB;
	Fri,  4 Dec 2026 02:16:33 +0800 (CST)
Received: from qiuzhiteng-2U-Workstation.hygon.cn (172.25.64.90) by
 cncheex04.Hygon.cn (172.23.18.114) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.1544.36; Fri, 4 Dec 2026 02:18:00 +0800
From: Zhiteng Qiu <qiuzhiteng@hygon.cn>
To: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand
	<david@kernel.org>
CC: Ying Huang <ying.huang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>,
	Matthew Brost <matthew.brost@intel.com>, Joshua Hahn
	<joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, Gregory Price
	<gourry@gourry.net>, Alistair Popple <apopple@nvidia.com>, Xin Hao
	<xhao@linux.alibaba.com>, Dave Hansen <dave.hansen@linux.intel.com>, Yuan
 Zhong <zhongyuan@hygon.cn>, Shifei Ge <geshifei@hygon.cn>, Jianyong Wu
	<wujianyong@hygon.cn>, Shijie Huang <huangsj@hygon.cn>, Yibin Liu
	<liuyibin@hygon.cn>, Fengyu Wang <wangfengyu@hygon.cn>, <linux-mm@kvack.org>,
	<linux-kernel@vger.kernel.org>, Zhiteng Qiu <qiuzhiteng@hygon.cn>
Subject: [PATCH v5] mm/migrate: don't batch the TLB flush when there is nothing to batch
Date: Fri, 4 Dec 2026 02:17:41 +0800
Message-ID: <20261203181741.2318590-1-qiuzhiteng@hygon.cn>
X-Mailer: git-send-email 2.51.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: cncheex05.Hygon.cn (172.23.18.115) To cncheex04.Hygon.cn
 (172.23.18.114)
X-Rspamd-Server: rspam05
X-Rspam-User:
X-Rspamd-Queue-Id: A3D094000F
X-Stat-Signature: 9ynxoptnpudqb66ea55hjnqpcmsxycp7
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796321890-796132
X-HE-Meta: U2FsdGVkX182kK3JOL4OoEDU6GUh2EnnnmdJSQOB+4MEkvtauOJ0klu7CT9J7a/2jXcasyacO0tSryX0pdncoV1zYYP9vPmsW0V3CootApOAqcWJQ+vUMSwk/++Jyv3rdKJXOACC4QB2WMa17iTuEdKj+1dLwlqgzHyB6IXBnU/tHfNxjvL1UjD4wljPp4MRNF2uSmu9r8whokGMMLUaTAbTAJGS9kmyJPe3EyMgDf5E9A6frmtinIvHIM6u3dm042811AMPLqS/o/y9Ae4BVPljGGD5n2zAM5oSvE2/POjAJJ2g0ETV+9yCCXzGzwLq92Aho47yZ42Zr7Y/z3rsrzWH9BneACowqdZVVokL/nrHVIMDC1yGUpaFnZ31Cifk+acsowvRcNJ9qV2X7KAGDL/r6LeRGVPTlFHkVnPhwSPqTIFdfVllhPVcVws3cbdSTq2Kqir6/5zx/qO4EinFek6GM9KwnD4iMWaFhDltY6qM4Qe3sKvxPHHEX2XiiN4DzOaBentb0VcDAQ86784v+l/1sHjdrFtkEgbcFkLD4FjW6Yx38Gh4KGCH/jHlVMidv7YxKO4qqDIX13fz2YT0XAV5WX5UzntgGuQmu7xQTZ/4ccEnR4enihmVzQqAbJzFsBWiXtHhfhRm/uzOZaJnPt6oYY2wKbEsTjPEDDSwjv9DgjH9uU4d09VcTHmgpPqvFAMV+SNAbhQ4jVb7h9P3V9G5TsyBtIA0tS5J5IZ5El4a8NQZax01HP/D/04t3PH8jkLMLN2VmIHKKLzx+cZrMLoAF38VPj56T2LvsL7V1/LZlCBa0VVO7axW3EIF+QTLBE8jCCPnqzilwggg6xVWjrkjAPKobl5fwF2kzDPwvyPVhMaE0AAlw42l0A87M6vzZx8lQLjA21WZrT3lQUBR17kP7K0s6cJb9H/uJabNdM4s0xUV/cpyvkZGle9NwAnPKaIOh0PwONqywM9h9SR
 Nky9OlHN
 wcu3mDncgahIWUsyYl9THFPw4CLGP+YN0nyPKPOtWR9qGycH6aBdxxLfb07advy0hoBGTrA/oMJ/oyO8QgVLq/Hil6LY4CUL0Nk6Sl4K6IMT/4e+H2/AS51YwsGV9Zeg7cxfvMmLV/4XY/YnIsbdTi9tisTcyMoc9LkVnVBMcI/KiAnNFwBMd3vrX9TFxYh9tnqyoqUJkUTMKYVTD+Gjj+cTJmJMkNVHtkY0jda7K/VzLCsW4nNKe3kCcnpwrYxvM9WiCGJ4FjdtMxcRl++9VcvbveganpG1xfbPkpYkuM5Xo2egXEh8l8Xvu+GNFWTMIaCHohH9wtIVOe6xkWMvrka3w/w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

NUMA balancing migrates one folio at a time, but since commit
7e12beb8ca2a ("migrate_pages: batch flushing TLB") it still unmaps with
TTU_BATCH_FLUSH like any other MIGRATE_ASYNC migration.  When the batch
holds one small folio mapped only once, there is nothing to batch, and
the batched unmap can leave mm->tlb_flush_batched pending, so the NUMA
scanner's next change_pte_range() can call flush_tlb_mm() before
changing the PTE table.  With migrations running concurrently, that
state keeps being refilled, and on this workload the scanner often
flushes the whole mm as it walks the PTE tables.

This slows scanning and keeps mm->tlb_flush_pending raised longer.  On
x86, a migration that unmaps a PROT_NONE PTE while mm->tlb_flush_pending
is set gets true from pte_accessible() and needs a flush too.  Without
INVLPGB, the resulting arch_tlbbatch_flush() is a full flush.  The two
feed each other.  In one run, 33% of the migrations overlapped a scan
pass, although passes covered only 9% of the time.

On a two-socket Hygon 7447V (384 logical CPUs, 12 NUMA nodes), both
kernels used the same v7.4-rc4-based mm-unstable tree and the same two
Hygon die and LLC topology fixes.  The benchmark combined pointer
chasing and allocations across 384 threads on a 120 GiB anonymous
working set backed by 4 KiB pages.  For each seed, both kernels ran
for 180 seconds with NUMA balancing on and 180 seconds with it off.

             Throughput (million operations/s)       TLB IRQs/migrated page
             balancing on       balancing off           balancing on
  seed       base   patched      base   patched          base   patched
  1013      17.41     27.88     26.85     26.98         207.5      29.8
  1019      18.46     29.12     26.60     27.08         199.7      26.1
  1021      25.57     28.33     27.08     26.85         181.0      29.1

With balancing on, throughput increased by 60.1%, 57.7% and 10.8%
across the three seeds.  With balancing off, the changes were +0.5%,
+1.8% and -0.8%.  The last two columns divide the system-wide increase
in TLB interrupts (summed over CPUs in /proc/interrupts) by the increase
in numa_pages_migrated in /proc/vmstat over the same run.

Let migrate_pages_batch() choose the unmap flags for asynchronous
migration.  If a mapped folio is selected for a batched flush, set
flush_deferred and keep it set across retry passes.  This lets the tail
share any flush already queued.  Otherwise, when only one small folio
remains and folio_maybe_mapped_shared() is false, omit TTU_BATCH_FLUSH
so try_to_migrate_one() uses ptep_clear_flush().  Large folios keep
their existing behavior.  For PMD-mapped THPs, set_pmd_migration_entry()
flushes regardless of TTU_BATCH_FLUSH.

Link: https://lore.kernel.org/r/20261122171706.9376E1F000C4@smtp.kernel.org
Signed-off-by: Zhiteng Qiu <qiuzhiteng@hygon.cn>
---
Changes in v5:
 - Incorporated Andrew Morton's fix to v4, following David
   Hildenbrand's review. Pass the current list to folio_migrate_ttu_flags()
   and explain each batching condition next to its check.
 - Rebased on mm-unstable e685fdf67323. migrate_pages_batch() now moves
   source folios from the input list to pending_folios as it allocates
   destinations. The unmap loop walks new_folios, so check that list
   when deciding whether the current folio is the last one.
 - Track flush_deferred throughout the batch, including retry passes.
   A singular new_folios list says nothing about earlier folios. If a
   mapped folio was selected for a batched flush, keep batching the
   tail so it can share any flush the earlier unmap queued. Unmapped
   folios do not set the flag, so the sole mapped tail of a split THP
   can still take the direct path.
 - The batching decision changed since v4, so please review it afresh.

Changes in v4:
 - Compute the try_to_migrate() flags in migrate_pages_batch() with a
   helper and pass them to migrate_folio_unmap() instead of a bool, as
   suggested by David.
 - Go back to v2's check, limited to small folios, using
   folio_maybe_mapped_shared() as Zi suggested.  folio_mapcount() would
   stop being a good hint for large folios once try_to_unmap() batches
   them better (David).
 - Shorter comment (Zi).

Changes in v3:
 - Use folio_mapcount() for the check, as Ying suggested.
 - Cut the changelog down.

Changes in v2:
 - Pass the try_to_migrate() flags directly and use single_folio in
   the VM_WARN_ON_ONCE(), as suggested by Ying.
 - Rewrote the changelog after looking into why b99a342d4f11 does not
   avoid the flush here.

v4: https://lore.kernel.org/r/20261112010357.2739389-1-qiuzhiteng@hygon.cn
v3: https://lore.kernel.org/r/20261109122915.2150586-1-qiuzhiteng@hygon.cn
v2: https://lore.kernel.org/r/20261107143456.1590658-1-qiuzhiteng@hygon.cn
v1: https://lore.kernel.org/r/20261106041628.1177963-1-qiuzhiteng@hygon.cn

Earlier measurements on v7.3, on x86 without INVLPGB, used the v4 check:

                                     v7.3          patched
  throughput loss from balancing     13.0-16.5%    0.5-6.3%
  TLB interrupts per migrated page   202-210       12.7-13.6
  average scanner mmu_gather time    ~90 ms        ~6.7 ms

The mmu_gather times were measured in separate instrumented runs.

On mm-new with v4, three balancing on/off pairs gave a 1.9-2.9%
loss and 13.2-14.6 TLB interrupts per migrated page.

In a KVM guest with 192 vCPUs and a 60 GiB working set, throughput
with balancing on changed by -6.6%, -0.1% and +5.5% for the same
three seeds.  The median change was -0.1%.  In the baseline pilot,
the two runs with balancing on differed by 4.5% of their mean.

Both kernels were also tested with identical instrumentation in an
8-vCPU, 8 GiB KVM guest with two NUMA nodes.

 - When move_pages() migrated one private 4 KiB page, the baseline
   deferred the PTE flush.  Later, flush_tlb_batched_pending() flushed
   the whole mm.  The trace identified the mm but did not record the
   caller.  The patched kernel used ptep_clear_flush() on that PTE.
 - After a forced 2 MiB THP split, only the last of 512 sub-folios was
   still mapped.  The baseline deferred its PTE flush, while the
   patched kernel flushed it directly.
 - Both kernels selected TTU_BATCH_FLUSH for all eight privately
   mapped folios in one batch, including the last folio.
 - Both kernels selected TTU_BATCH_FLUSH for an intact 2 MiB THP.
   The PTE-level probe did not fire in this test.

A 60-second CONFIG_DEBUG_VM stress test raced NUMA balancing with
fork(), MADV_DONTNEED and move_pages().  Its data checks passed on
both kernels.

In separate two-node guest tests, all six mm migration selftests
passed on both kernels. All 14 available LTP move_pages and
migrate_pages test programs also passed on both kernels.

No Fixes: tag, as this is a performance trade-off that has been there
since v6.3 and nobody has reported it as a regression.  Happy to add
one if you think it should have one.

 mm/migrate.c | 46 +++++++++++++++++++++++++++++++++++++++++++---
 1 file changed, 43 insertions(+), 3 deletions(-)

diff --git a/mm/migrate.c b/mm/migrate.c
index 96b66a272..731d66110 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -1229,9 +1229,37 @@ static void migrate_folio_done(struct folio *src,
 		folio_put(src);
 }
 
+static enum ttu_flags folio_migrate_ttu_flags(struct folio *folio,
+					      enum migrate_mode mode,
+					      struct list_head *new_folios,
+					      bool flush_deferred)
+{
+	if (mode != MIGRATE_ASYNC)
+		return 0;
+
+	/* Merge with the flush an earlier folio of this batch queued. */
+	if (flush_deferred)
+		return TTU_BATCH_FLUSH;
+
+	/* A batch with multiple folios can benefit from a batched flush. */
+	if (!list_is_singular(new_folios))
+		return TTU_BATCH_FLUSH;
+
+	/* Keep the existing flush behavior for large folios. */
+	if (folio_test_large(folio))
+		return TTU_BATCH_FLUSH;
+
+	/* A shared mapping can have more than one PTE to flush. */
+	if (folio_maybe_mapped_shared(folio))
+		return TTU_BATCH_FLUSH;
+
+	return 0;
+}
+
 /* Obtain the lock on page, remove all ptes. */
 static int migrate_folio_unmap(struct folio *src, struct folio *dst,
-		enum migrate_mode mode, struct list_head *ret)
+		enum migrate_mode mode, enum ttu_flags ttu,
+		struct list_head *ret)
 {
 	int rc = -EAGAIN;
 	int old_folio_state = 0;
@@ -1345,7 +1373,7 @@ static int migrate_folio_unmap(struct folio *src, struct folio *dst,
 		/* Establish migration ptes */
 		VM_BUG_ON_FOLIO(folio_test_anon(src) &&
 			       !folio_test_ksm(src) && !anon_vma, src);
-		try_to_migrate(src, mode == MIGRATE_ASYNC ? TTU_BATCH_FLUSH : 0);
+		try_to_migrate(src, ttu);
 		old_folio_state |= FOLIO_WAS_MAPPED;
 	}
 
@@ -1858,6 +1886,8 @@ static int migrate_pages_batch(struct list_head *from,
 	LIST_HEAD(unmap_folios);
 	LIST_HEAD(dst_folios);
 	bool nosplit = (reason == MR_NUMA_MISPLACED);
+	bool flush_deferred = false;
+	enum ttu_flags ttu;
 
 	VM_WARN_ON_ONCE(mode != MIGRATE_ASYNC &&
 			!list_empty(from) && !list_is_singular(from));
@@ -2020,7 +2050,17 @@ static int migrate_pages_batch(struct list_head *from,
 
 			cond_resched_tasks_rcu_qs();
 
-			rc = migrate_folio_unmap(folio, dst, mode, ret_folios);
+			ttu = folio_migrate_ttu_flags(folio, mode,
+						      &new_folios, flush_deferred);
+			/*
+			 * A folio that looks mapped here may leave a flush
+			 * queued, which the rest of the batch can merge with.
+			 */
+			if (ttu == TTU_BATCH_FLUSH && folio_mapped(folio))
+				flush_deferred = true;
+
+			rc = migrate_folio_unmap(folio, dst, mode, ttu,
+						 ret_folios);
 			/*
 			 * The rules are:
 			 *	0: folio will be put on unmap_folios list,

base-commit: e685fdf67323bade713c5f81015eda5094b3261b
-- 
2.51.0



