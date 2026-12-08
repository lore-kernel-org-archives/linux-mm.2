Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3330A606A33E
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 03:48:32 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 1E0486B05C0; Mon,  7 Dec 2026 22:48:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 18A856B05C1; Mon,  7 Dec 2026 22:48:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0A3A46B05C2; Mon,  7 Dec 2026 22:48:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id BBA4E6B05C0
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 22:48:30 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 2B5121C4682
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 03:48:30 +0000 (UTC)
X-FDA: 85519433580.02.E025799
Received: from spam01.hygon.cn (unknown [101.204.27.37])
	by imf28.hostedemail.com (Postfix) with ESMTP id CF847C000B
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 03:48:26 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=none;
	spf=pass (imf28.hostedemail.com: domain of qiuzhiteng@hygon.cn designates 101.204.27.37 as permitted sender) smtp.mailfrom=qiuzhiteng@hygon.cn;
	dmarc=pass (policy=none) header.from=hygon.cn
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796701708;
	b=4HGg7uGWstEydaz1jFJV7f36dg8wxOaJYbaSMR4pBcT9YjediJI2LrbaQpXFmCj21F1a+U
	uvCvyHECqGvO1i4M1r8Cprqdh4YovZCJaKw3/X3mkipNzqhtNJBtIzUlUMBPqsQcs8MDIi
	EMO7OHQIoZKmv66p7NyX73dUYmfI1rE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796701708;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references; bh=zPtZ0IkCsGAfqEoU5f7iWsHiENtFZUlSTppz5r8pfgk=;
	b=2D+ETrqzli3A0YKoOXH0sfO/kovCRBYA627sbkgTWXCXBQzWBaKHVS4qA1SszJhOTswOO/
	GSFgd/C0vUF+l227qPKcKy7kBOQrFJU1BIViIeGxv2nd6NyEKD0qRcjkby7jo2GK2zhUW5
	6T/NGNGRp6UP9rNs+tLogXGBjO7FYhA=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=none;
	spf=pass (imf28.hostedemail.com: domain of qiuzhiteng@hygon.cn designates 101.204.27.37 as permitted sender) smtp.mailfrom=qiuzhiteng@hygon.cn;
	dmarc=pass (policy=none) header.from=hygon.cn
Received: from maildlp1.hygon.cn (unknown [127.0.0.1])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jk4gl0PVJz3tLX;
	Tue,  8 Dec 2026 11:48:19 +0800 (CST)
Received: from maildlp1.hygon.cn (unknown [172.23.18.60])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jk4gh6fLzz3tLX;
	Tue,  8 Dec 2026 11:48:16 +0800 (CST)
Received: from cncheex04.Hygon.cn (unknown [172.23.18.114])
	by maildlp1.hygon.cn (Postfix) with ESMTPS id F0CED10724;
	Tue,  8 Dec 2026 11:48:11 +0800 (CST)
Received: from qiuzhiteng-2U-Workstation.hygon.cn (172.25.64.90) by
 cncheex04.Hygon.cn (172.23.18.114) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.1544.36; Tue, 8 Dec 2026 11:48:16 +0800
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
Subject: [PATCH v8] mm/migrate: don't batch the TLB flush when there is nothing to batch
Date: Tue, 8 Dec 2026 11:48:10 +0800
Message-ID: <20261208034810.2845727-1-qiuzhiteng@hygon.cn>
X-Mailer: git-send-email 2.51.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: cncheex05.Hygon.cn (172.23.18.115) To cncheex04.Hygon.cn
 (172.23.18.114)
X-Rspamd-Queue-Id: CF847C000B
X-Stat-Signature: ajae89yz6rmq7nx758efmgowr7688q59
X-Rspam-User:
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796701706-653156
X-HE-Meta: U2FsdGVkX19kozvMGvroUYk6/XpW4gl2g/eSURYhGlXRgVJMfkAC5hNEYf0zaPxyeRfIKbQuq/MK2YAKuyBdDhxHrXwW/TLoU4/VdYjUzhtdNWKhTDUGuvSINTHRN8NWOvKcvOw7G3NAbZVR2+jcPOqmKJxbKTq1UHiqeqdz+VU8e5RK5O+1G2/G00uFVyoZjqnuWRdxPoG1p7l0NjPe0w7JmpHHc9gqqvehZXG/wNVHpzoGhNXydp6gSNk9VddGbgIKrrOTvVHmpCdpN4pAQ69m5g2PumfU2Xb7VUZCPk7PiWVdgASeYwrS7fwqf52C8YhnLVTfvxykkRBBdiaISaeG1SqAhqpTP8XFIOjjfyMSSbaEljZxyzTKtjFGeWdQFggrPIfJ/8jghzXLm5fbGV3r1JWkiTsUE2/DkVU0HgR3aWpXIptExHba599Ht0t9TuJnn6r88uXSpCO7EBArX3T6291lzg+VhH9oL+Ix5Eul9PcHXzuT00k8iwAwGpEVirzVbRGoG4/dv1LH1u1MOwgQgjMZl7PYO5bddBdhB3+6NhdxL09WmhcluiOUb+PvjWZhvO61YWhvAgnrQjOjjCVbdSXZfVf3LwNi8IcDlF7k2+D0FGn4LpnhAiTnEKTsKfjOOhb9yjN46H/H3iJpcN12DFu2AD9eFlOnyALiUSGqWr1S1fOSqFFrUX9XnnIsUP0H0rSfiWimW5YDgZTaAyWVzWOk/hdYDEH6rLeqeOnvBVoyPuvlWe4F/FDXGZ6rFKB5iXrWOsuEg1XPbQYqs1mbsUA5uD3qZQQia7EDlkl138R6vBsTPeZ1ZudNnKNBJIfUxM8W9emGJLIa1Dkl3Vy4FqP5tY/C2/JQB56Kb5iiy4bkpBIZZPYudI1YXjHqN2mV0kP87r3x28W/t+MRHZP2VQGu8fEzsHnQYVnxuXcGdBFoMR8XGwVDg5T5fqRqDfUpQfx6oNr6XJbhwEY
 IwNQUEzl
 ubDmv87bqpD1ateQPBmhhThYGjCdAFoWPAf2763ybDOWVkFhTyKHsvkKNGKWPqn3tz90VuSmdeQpR/XQY7jvj+eB/ufuO5/V1fDOlqz7i0P4Npu6O9jqVwA/kqAktiVEuIIuiOGNvL0eZmPEeSj15faU0/HvZF8t5HOYFLxBj4E9maJKfjugI2SyEBCa1OiL30gxU6rfD4GuRlufnyBLbBi/N8NfMWTcUGArOxfXD5433MB4SVtTv/djz34EpyWhOBNauQrxIgdOKP4gFeeR0NLS75+IoXaoHRpctrzX+xCUhZ3ZLTWPfRgQTh+yr5IByHQ3P/fwqOEstmI8Udhy1mOkFuOIORkl7IVDF
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

NUMA balancing migrates one folio at a time. Since commit 7e12beb8ca2a
("migrate_pages: batch flushing TLB"), asynchronous migration has used
TTU_BATCH_FLUSH even for these single-folio migrations. Deferring the
flush can leave the mm with a pending batched unmap. The next
change_pte_range() call in the NUMA scanner can then flush the whole mm
through flush_tlb_batched_pending(). Concurrent migrations can set the
pending state again as the scanner walks the page tables.

Repeated full-mm flushes can prolong the scan, leaving
mm->tlb_flush_pending raised for longer. On x86, pte_accessible() then
treats PROT_NONE PTEs as accessible, so migration must flush those PTEs
too. On the test system, which lacks INVLPGB, arch_tlbbatch_flush() does
a full TLB flush.

Choose the unmap flags in migrate_pages_batch(). For asynchronous
migration, retain TTU_BATCH_FLUSH if the current task already has a
batch to flush, even if it covers another mm. Query that state with
try_to_unmap_flush_pending(). If no flush is pending and only one small
folio remains, omit TTU_BATCH_FLUSH when folio_maybe_mapped_shared()
is false. This lets try_to_migrate_one() flush a present PTE directly.
Keep batching when more than one folio remains or the folio is large
or possibly shared.

The bare-metal results below compare the baseline with v5 on a two-socket
Hygon 7447V (384 logical CPUs, 12 NUMA nodes).  Both kernels used the
same v7.4-rc4-based mm-unstable tree and the same two Hygon die and LLC
topology fixes.  The benchmark combined pointer chasing and allocations
across 384 threads on a 120 GiB anonymous working set backed by 4 KiB
pages.  For each seed, both kernels ran for 180 seconds with NUMA
balancing on and 180 seconds with it off.

             Throughput (million operations/s)       TLB IRQs/migrated page
             balancing on       balancing off           balancing on
  seed       base        v5      base        v5          base        v5
  1013      17.41     27.88     26.85     26.98         207.5      29.8
  1019      18.46     29.12     26.60     27.08         199.7      26.1
  1021      25.57     28.33     27.08     26.85         181.0      29.1

With balancing on, throughput increased by 60.1%, 57.7% and 10.8%
across the three seeds.  With balancing off, the changes were +0.5%,
+1.8% and -0.8%.  The last two columns divide the system-wide increase
in TLB interrupts (summed over CPUs in /proc/interrupts) by the increase
in numa_pages_migrated in /proc/vmstat over the same run.

Link: https://lore.kernel.org/r/20261122171706.9376E1F000C4@smtp.kernel.org
Signed-off-by: Zhiteng Qiu <qiuzhiteng@hygon.cn>
---
Changes in v8:
- Rebase onto mm/core for-next-fixes at 23762a6174f7. As David
  suggested, use try_to_unmap_flush_pending() in place of reading
  current->tlb_ubc.flush_required directly. The helper provides the
  disabled-config stub, so drop the local #ifdef.

Built the x86-64 kernel and modules with batched unmap flushing enabled,
and eight UML objects, including mm/migrate.o and mm/rmap.o, with it
disabled. In a two-node KVM guest, the uninstrumented kernel migrated
a single page to node 1 with its contents intact. Traces from the same
guest configuration showed:

- Writeback: in the initial async batch, the first folio returned -EBUSY
  without queuing a flush. The second page's PTE was flushed directly.
  The page reached node 1 intact and no flush was pending at batch end.
  The verdict uses the initial batch because move_pages() can retry
  the first folio synchronously.
- Eight-page batch: an earlier folio queued a flush. The eighth page's
  PTE flush was deferred, and the pending state cleared at batch end.
  All eight pages reached node 1 with their contents intact.

In a separate 192-vCPU KVM benchmark with a 60 GiB working set, v5
throughput with NUMA balancing enabled changed by -6.6%, -0.1% and
+5.5% across the same three seeds.

David's review: https://lore.kernel.org/r/67d6514f-13c0-4dab-82b2-58fb2c04d71e@kernel.org
v7: https://lore.kernel.org/r/20261205103115.2552729-1-qiuzhiteng@hygon.cn
v2-v6 changelog: https://lore.kernel.org/r/20261205062847.2517357-1-qiuzhiteng@hygon.cn

 mm/migrate.c |   40 +++++++++++++++++++++++++++++++++++++---
 1 file changed, 37 insertions(+), 3 deletions(-)

diff --git a/mm/migrate.c b/mm/migrate.c
index 7841968dd1f528e519d6eeeb4cc45229b06f2777..3f10c2fe8353b5db4d7c4f480f41ef4e7c1e484e 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -1229,9 +1229,39 @@ static void migrate_folio_done(struct folio *src,
 		folio_put(src);
 }
 
+static enum ttu_flags folio_migrate_ttu_flags(struct folio *folio,
+		enum migrate_mode mode,
+		struct list_head *new_folios)
+{
+	if (mode != MIGRATE_ASYNC)
+		return 0;
+
+	/*
+	 * Keep batching the tail if the current task already has a batched
+	 * unmap flush to complete, possibly for another mm.
+	 */
+	if (try_to_unmap_flush_pending())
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
@@ -1345,7 +1375,7 @@ static int migrate_folio_unmap(struct folio *src, struct folio *dst,
 		/* Establish migration ptes */
 		VM_BUG_ON_FOLIO(folio_test_anon(src) &&
 			       !folio_test_ksm(src) && !anon_vma, src);
-		try_to_migrate(src, mode == MIGRATE_ASYNC ? TTU_BATCH_FLUSH : 0);
+		try_to_migrate(src, ttu);
 		old_folio_state |= FOLIO_WAS_MAPPED;
 	}
 
@@ -1858,6 +1888,7 @@ static int migrate_pages_batch(struct list_head *from,
 	LIST_HEAD(unmap_folios);
 	LIST_HEAD(dst_folios);
 	bool nosplit = (reason == MR_NUMA_MISPLACED);
+	enum ttu_flags ttu;
 
 	VM_WARN_ON_ONCE(mode != MIGRATE_ASYNC &&
 			!list_empty(from) && !list_is_singular(from));
@@ -2020,7 +2051,10 @@ static int migrate_pages_batch(struct list_head *from,
 
 			cond_resched_tasks_rcu_qs();
 
-			rc = migrate_folio_unmap(folio, dst, mode, ret_folios);
+			ttu = folio_migrate_ttu_flags(folio, mode,
+						      &new_folios);
+			rc = migrate_folio_unmap(folio, dst, mode, ttu,
+						 ret_folios);
 			/*
 			 * The rules are:
 			 *	0: folio will be put on unmap_folios list,

base-commit: 23762a6174f7c187362a51e959693a73970c43b3


