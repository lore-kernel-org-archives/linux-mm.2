Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1DD41606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 10:50:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=iTMf0R2i
Received: by kanga.kvack.org (Postfix)
	id A06776B05BE; Thu, 17 Dec 2026 05:49:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9D5ED6B05BF; Thu, 17 Dec 2026 05:49:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 84F676B05C0; Thu, 17 Dec 2026 05:49:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5A1796B05BE
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:49:48 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id DA3368028C
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:49:47 +0000 (UTC)
X-FDA: 85553154414.24.7F9E2E4
Received: from mailout3.samsung.com (mailout3.samsung.com [203.254.224.33])
	by imf29.hostedemail.com (Postfix) with ESMTP id 5E490120006
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:49:45 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=iTMf0R2i;
	spf=pass (imf29.hostedemail.com: domain of arun.george@samsung.com designates 203.254.224.33 as permitted sender) smtp.mailfrom=arun.george@samsung.com;
	dmarc=pass (policy=none) header.from=samsung.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797504585;
	b=mwFcm9b+p0pa5qpPWiajUTZ3GKUuC4v3KaUtyqZRCWZDCc7rnI1UgzROvntEeqOw5ZGhQ1
	TeEZcSkkWgfWtxD0T7BA7xUwLWKUlJytd6VcTjnjjAW0Z91GkOFYGS6GQMtZ3oX0d0TZOP
	Rbgn3Eeo8Gn3nRzQNAUfwlxws3/hlbM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797504585;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=f2dzRn+B0xPIM3iaxroLUEZT4pb666DT4zmkVyZyIis=;
	b=6urF9YjEgw4udilwcDj7Bu4PjEs3MgMlP2A4hrKUUpM2xg/Zy7kaONriJzRmPI0Uo/HXNm
	6lIjmi2xntBqwAu03NJpet44qRUF46I8GRsIyjaSQxmh6u6a3+43hDTHRWYmAHJHU1SVd0
	RczKD/bRr9uf3wk3+MqBL+4UK2Vdkvc=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=iTMf0R2i;
	spf=pass (imf29.hostedemail.com: domain of arun.george@samsung.com designates 203.254.224.33 as permitted sender) smtp.mailfrom=arun.george@samsung.com;
	dmarc=pass (policy=none) header.from=samsung.com
Received: from epcas5p2.samsung.com (unknown [182.195.41.40])
	by mailout3.samsung.com (KnoxPortal) with ESMTP id 20261217104942epoutp03f4a88a3532caa554392795beefc7b4f8~yBOT7js9m0531605316epoutp03G
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:49:42 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout3.samsung.com 20261217104942epoutp03f4a88a3532caa554392795beefc7b4f8~yBOT7js9m0531605316epoutp03G
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797504582;
	bh=f2dzRn+B0xPIM3iaxroLUEZT4pb666DT4zmkVyZyIis=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=iTMf0R2iC5XTCZb0ZTbah/52/EObn4VGyFC/4qSAFScSIlkkNsAZtNMrU9FlQQfeP
	 RBwFY4Mu983lD74bdRFipKQZwHJzwjAbhPJQpVh8Bs0PI4F13+kfKMSp3dHsTRz7xl
	 X+oyGZtqK0hA/Ylr9x81508sA3YxW3YJIAm8LCno=
Received: from epsnrtp03.localdomain (unknown [182.195.42.155]) by
	epcas5p3.samsung.com (KnoxPortal) with ESMTPS id
	20261217104942epcas5p33316b75094bc07599549b8db19eb8005~yBOTYuMTC1204812048epcas5p3C;
	Thu, 17 Dec 2026 10:49:42 +0000 (GMT)
Received: from epcas5p2.samsung.com (unknown [182.195.38.87]) by
	epsnrtp03.localdomain (Postfix) with ESMTP id 4jqnbn1ldmz3hhT3; Thu, 17 Dec
	2026 10:49:41 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p1.samsung.com (KnoxPortal) with ESMTPA id
	20261217100705epcas5p140501981260d8c89c6fce9f17dfc7ed8~yApGnfGJD1947219472epcas5p1V;
	Thu, 17 Dec 2026 10:07:05 +0000 (GMT)
Received: from arun-B560M-DS3H-V2.samsungds.net (unknown [107.99.41.170]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261217100704epsmtip1bac985dee119b0ae121a03b2657c2c29~yApFBeNhC2997529975epsmtip1X;
	Thu, 17 Dec 2026 10:07:04 +0000 (GMT)
From: Arun George <arun.george@samsung.com>
To: linux-cxl@vger.kernel.org, linux-mm@kvack.org, gourry@gourry.net,
	jic23@kernel.org, dave@stgolabs.net, david@kernel.org, ljs@kernel.org
Cc: arungeorge05@gmail.com, vickey.nitt@gmail.com, gost.dev@samsung.com,
	Arun George <arun.george@samsung.com>, Vikash Kumar <vikash.k5@samsung.com>
Subject: [RFC PATCH 10/14] mm: write-fence anon demotion onto private nodes
Date: Thu, 17 Dec 2026 23:23:49 +0530
Message-Id: <20261217175353.3734845-11-arun.george@samsung.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261217175353.3734845-1-arun.george@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261217100705epcas5p140501981260d8c89c6fce9f17dfc7ed8
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
cpgsPolicy: CPGSC10-542,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261217100705epcas5p140501981260d8c89c6fce9f17dfc7ed8
References: <20261217175353.3734845-1-arun.george@samsung.com>
	<CGME20261217100705epcas5p140501981260d8c89c6fce9f17dfc7ed8@epcas5p1.samsung.com>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 5E490120006
X-Stat-Signature: fqxek95hdum41op1dr3xrtpdizcc8w4k
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,
	DATE_IN_FUTURE_06_12,DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,
	DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797504585-146329
X-HE-Meta: U2FsdGVkX1+mafm6wSj7T+aCou7FXcal3A/3/aQzcf9exin1Egiid6gqQaH3N1ob6rkWmB9biMWwME+XKXIK5P5pzet5LXXuQhXSaRYoFye+S0FvXUAm3qgUBH9YQIWsWcnzmXRubJT3vw6lZvvPjMOdawbOjA4vgPdB9sUzmW/YLEifGE8A8LA10SWrfBrq27j3U/fwSF6fKX6OuXd1z6sE7WRkszchY18hXUWGz0d1q5mKlETQyZDySeluZbEXc5sBMHBbbJLarVmp9x+ewnwMLVeKNC2+vqp7ZqMjol9MCW7UgiM+L7YyUWipN9QjE96KwQeT67u9sZj/c3b9f6aQiHRULkip4o+dnj5iXJVaAerrZMMJffSW6jAXGaqNEYpmfqx9ki6w90/F/wqc538sHtl7laF8O7Xx5I0WbkhFKaIKqI7FBMTmS+jAQfpHvVvWuduu+SJL1+E9xg/CcOvHOf4rtlfbi3u16owm5xvVVnixNoro4+zwLhFMTNx5JgQaME2YEGBTJynFDrLNrThYMIbeZMt9WZLwXFihggFY+eVMcF/9QxhdLuCOpO5ziExMLMqHjxyrE4LZ3BzSJCKq61O39Aike47LSRaNGMX7KekC5ABMyuv1k5AbIqZZkoyQ7yYNP+3mgaj8GHkxH3a+MJZ3Gf7QehI0yx0TGl1DL/zfycoIRbdmq9/WqEWpw4l9KofJUjQgWxF8pXsAyOD60Rc2eXYDfJeGxQ8gnq3EdYHa7CS5RofZOulQd0B5s9fPY8RtgFa1uLjhdl2UoweY/MQZQM47jtS6K41Ct5DDHW4/1NzURZ7V4/E4hBTzJz9inS8X5hlYdccB80h6fy6z4uBwTDZKNP89pku7quFZjzRHQd9TBei2uBBviXrw8zQZpNgKKVLAyq30mtiZp1Hu7f0yWjhKPGfieJmkUzMKOosIObMKbmF9n1vLVziD/eAWFnWUD0LYT9i0NFi
 WKwqZnJE
 H+IbMxrOVG7rlTU0ORKDyDJXFTDChuWnrMoBkJK21ERvtyM5ZRxfHc//LH6+J9dcdxwjXNAaHri+K26F30CsRrtuCwxURzmuZqlovkTOELSdOPzNmJubcR0lq78wPT9Ke3epFlKS1kOIWUc+BQtou3rVhrHf5S2JbIoKj5zIkzLsUZgfYcOVozBrKjDIRatY9n80VQKyOnEvJABnKTlli7DA88gNW5Pse8TaSp6PBEO1SmtBO+oZ7rZdwv33yQtW29FKkrykaEwJenjMw3Vo1wTAGf6StkAlWUz08rFbeAremvMBwsLx6xKxfG3wtgk7GT4j8oIisrsjWmLp0Ozhp88qG0EEEMYGBzfzHIHEQdsYVhBvMiCbgu1sPUTDDRtbX0n6Du07gmGXGdRM1ozsDIqkkZ+r2xVF197430u2uJmePhzs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add NODE_PRIVATE_POLICY_WRITE_FENCE for read-only private nodes.  Fenced
nodes accept anonymous base pages only; migration maps them read-only and
a later write COW-promotes them off-node.

Refuse file, shmem, hugetlb, and large folios at migration commit.  CRAM
sets the fence for WRITE_CONTROLLED regions.

Signed-off-by: Vikash Kumar <vikash.k5@samsung.com>
Signed-off-by: Arun George <arun.george@samsung.com>
---
 drivers/cxl/cram/node.c      |  6 ++++
 include/linux/node_private.h | 24 +++++++++++++
 mm/internal.h                | 65 ++++++++++++++++++++++++++++++++++++
 mm/memory.c                  | 23 +++++++++++--
 mm/migrate.c                 | 17 +++++++---
 mm/mprotect.c                | 14 ++++++--
 6 files changed, 140 insertions(+), 9 deletions(-)

diff --git a/drivers/cxl/cram/node.c b/drivers/cxl/cram/node.c
index e1bcbd01b430..1a6dfbb2d787 100644
--- a/drivers/cxl/cram/node.c
+++ b/drivers/cxl/cram/node.c
@@ -588,6 +588,12 @@ int cxl_cram_node_register(struct cxl_cram_ctx *ctx,
 	 */
 	ctx->np.owner = ctx;
 	ctx->np.caps = CRAM_NP_CAPS;
+	/*
+	 * WRITE_CONTROLLED pages are written once by migration and then
+	 * mapped read-only; a user write COW-promotes off-node.
+	 */
+	if (provision == CRAM_PROV_WRITE_CONTROLLED)
+		ctx->np.caps |= NODE_PRIVATE_POLICY_WRITE_FENCE;
 	ctx->np.allow_placement = cram_np_allow_placement;
 	ctx->np.placement_done = cram_np_placement_done;
 	ctx->np.wralloc_reserve = cram_np_wralloc_reserve;
diff --git a/include/linux/node_private.h b/include/linux/node_private.h
index 30a0ebe03ee4..260558ec487e 100644
--- a/include/linux/node_private.h
+++ b/include/linux/node_private.h
@@ -21,6 +21,10 @@ struct pglist_data;
 #define NODE_PRIVATE_CAP_NUMA_BALANCING	(1UL << 4)	/* allow NUMA balancing */
 #define NODE_PRIVATE_CAP_LTPIN		(1UL << 5)	/* allow GUP pins */
 
+/* POLICY bits share caps; CAPs grow from the low end, POLICYs from here. */
+/* anon base pages map read-only; a write must COW-promote off-node */
+#define NODE_PRIVATE_POLICY_WRITE_FENCE	(1UL << (BITS_PER_LONG - 1))
+
 /**
  * struct node_private - Per-node container for N_MEMORY_PRIVATE nodes
  *
@@ -301,6 +305,21 @@ static inline bool node_allows_ltpin(int nid)
 	return ret;
 }
 
+/* Must a write to an anon base page COW-promote? */
+static inline bool node_write_fenced(int nid)
+{
+	struct node_private *np;
+	bool ret;
+
+	if (!node_state(nid, N_MEMORY_PRIVATE))
+		return false;
+	rcu_read_lock();
+	np = rcu_dereference(NODE_DATA(nid)->node_private);
+	ret = np && (np->caps & NODE_PRIVATE_POLICY_WRITE_FENCE);
+	rcu_read_unlock();
+	return ret;
+}
+
 #else /* !CONFIG_NUMA */
 
 static inline bool folio_is_private_node(struct folio *folio)
@@ -368,6 +387,11 @@ static inline bool node_allows_ltpin(int nid)
 	return true;
 }
 
+static inline bool node_write_fenced(int nid)
+{
+	return false;
+}
+
 #endif /* CONFIG_NUMA */
 
 #if defined(CONFIG_NUMA) && defined(CONFIG_MEMORY_HOTPLUG)
diff --git a/mm/internal.h b/mm/internal.h
index 9dbc5752cd3f..da099d763928 100644
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -188,6 +188,71 @@ static inline bool folio_longterm_pin_forbidden(struct folio *folio)
 	return !node_allows_ltpin(folio_nid(folio));
 }
 
+/*
+ * Write-fault helpers for anon base pages on a POLICY_WRITE_FENCE node.
+ * Such pages map read-only and a write must COW-promote them off-node.
+ */
+
+/**
+ * folio_must_cow() - must a write to this anon folio COW instead of reuse?
+ * @folio: the anon folio a write faults on
+ *
+ * Covers KSM pages and folios on a write-fenced node.  KSM-specific sites
+ * such as rmap, swapin and migration still need their own folio_test_ksm().
+ */
+static inline bool folio_must_cow(struct folio *folio)
+{
+	return folio_test_ksm(folio) || node_write_fenced(folio_nid(folio));
+}
+
+/*
+ * Resolve rmap flags for a folio re-installed after migration.  A
+ * write-fenced folio stays non-exclusive, so it maps read-only and a
+ * later write COW-promotes it off-node.
+ */
+static inline rmap_t migration_remap_rmap_flags(struct folio *folio,
+						bool was_read)
+{
+	if (folio_test_anon(folio) && !was_read &&
+	    !node_write_fenced(folio_nid(folio)))
+		return RMAP_EXCLUSIVE;
+	return RMAP_NONE;
+}
+
+static inline bool migration_remap_writable(struct folio *folio, bool was_write,
+					    rmap_t rmap_flags)
+{
+	if (!was_write)
+		return false;
+	/*
+	 * Anon writability requires exclusive ownership.  A fenced folio
+	 * stays non-exclusive, so it re-installs read-only.
+	 */
+	return !folio_test_anon(folio) || (rmap_flags & RMAP_EXCLUSIVE);
+}
+
+/**
+ * node_placement_check() - may @folio be migrated onto node @nid?
+ * @nid: the node the folio would be placed on
+ * @folio: the folio being migrated
+ *
+ * Checked at the migration commit point, while the source folio is locked.
+ */
+static inline bool node_placement_check(int nid, struct folio *folio)
+{
+	/*
+	 * A write-fenced node accepts anon base pages only.  File and
+	 * shmem folios have shared write paths, hugetlb has its own fault
+	 * path, and large anon folios would need PMD-level fence machinery.
+	 */
+	if (node_write_fenced(nid))
+		return folio_test_anon(folio) && !folio_test_hugetlb(folio) &&
+		       !folio_test_large(folio);
+
+	/* add a block per placement-relevant POLICY */
+	return true;
+}
+
 /*
  * Maintains state across a page table move. The operation assumes both source
  * and destination VMAs already exist and are specified by the user.
diff --git a/mm/memory.c b/mm/memory.c
index d5e87624f692..8835ec608d11 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -4366,6 +4366,15 @@ static vm_fault_t do_wp_page(struct vm_fault *vmf)
 	if (vmf->page)
 		folio = page_folio(vmf->page);
 
+	/*
+	 * A fenced anon page must never be exclusive here: the reuse gate
+	 * would map it writable in place.  folio_test_anon() is required
+	 * because PageAnonExclusive() VM_BUG_ONs on a file folio.
+	 */
+	VM_WARN_ON_FOLIO(folio && folio_test_anon(folio) &&
+			 node_write_fenced(folio_nid(folio)) &&
+			 PageAnonExclusive(vmf->page), folio);
+
 	/*
 	 * Shared mapping: we are guaranteed to have VM_WRITE and
 	 * FAULT_FLAG_WRITE set at this point.
@@ -4390,9 +4399,9 @@ static vm_fault_t do_wp_page(struct vm_fault *vmf)
 	 * is impossible. We might miss VM_WRITE for FOLL_FORCE handling.
 	 *
 	 * If we encounter a page that is marked exclusive, we must reuse
-	 * the page without further checks.
+	 * the page without further checks, unless it must COW on write.
 	 */
-	if (folio && folio_test_anon(folio) &&
+	if (folio && folio_test_anon(folio) && !folio_must_cow(folio) &&
 	    (PageAnonExclusive(vmf->page) || wp_can_reuse_anon_folio(folio, vma))) {
 		if (!PageAnonExclusive(vmf->page))
 			SetPageAnonExclusive(vmf->page);
@@ -5646,6 +5655,7 @@ void set_pte_range(struct vm_fault *vmf, struct folio *folio,
 	struct vm_area_struct *vma = vmf->vma;
 	bool write = vmf->flags & FAULT_FLAG_WRITE;
 	bool prefault = !in_range(vmf->address, addr, nr * PAGE_SIZE);
+	bool wrfence = node_write_fenced(folio_nid(folio));
 	pte_t entry;
 
 	flush_icache_pages(vma, page, nr);
@@ -5656,10 +5666,17 @@ void set_pte_range(struct vm_fault *vmf, struct folio *folio,
 	else
 		entry = pte_sw_mkyoung(entry);
 
-	if (write)
+	if (write && !wrfence)
 		entry = maybe_mkwrite(pte_mkdirty(entry), vma);
 	else if (pte_write(entry) && folio_test_dirty(folio))
 		entry = pte_mkdirty(entry);
+
+	/*
+	 * Fenced base page: map it read-only so a write faults and
+	 * promotes it off-node, even if vm_page_prot carries write.
+	 */
+	if (unlikely(wrfence))
+		entry = pte_wrprotect(entry);
 	if (unlikely(vmf_orig_pte_uffd_wp(vmf)))
 		entry = pte_mkuffd(entry);
 	/* copy-on-write page */
diff --git a/mm/migrate.c b/mm/migrate.c
index b548d79352a3..65e1de48c1fd 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -398,7 +398,12 @@ static bool remove_migration_pte(struct folio *folio,
 		else
 			pte = pte_clear_soft_dirty(pte);
 
-		if (softleaf_is_migration_write(entry))
+		rmap_flags = migration_remap_rmap_flags(folio,
+							softleaf_is_migration_read(entry));
+
+		if (migration_remap_writable(folio,
+					     softleaf_is_migration_write(entry),
+					     rmap_flags))
 			pte = pte_mkwrite(pte, vma);
 		else if (pte_swp_uffd(old_pte))
 			pte = pte_mkuffd(pte);
@@ -407,9 +412,6 @@ static bool remove_migration_pte(struct folio *folio,
 		if (pte_swp_uffd(old_pte) && userfaultfd_rwp(vma))
 			pte = pte_modify(pte, PAGE_NONE);
 
-		if (folio_test_anon(folio) && !softleaf_is_migration_read(entry))
-			rmap_flags |= RMAP_EXCLUSIVE;
-
 		if (unlikely(is_device_private_page(new))) {
 			if (pte_write(pte))
 				entry = make_writable_device_private_entry(
@@ -590,6 +592,13 @@ static int __folio_migrate_mapping(struct address_space *mapping,
 	int dirty;
 	long nr = folio_nr_pages(folio);
 
+	/*
+	 * Refuse a destination whose policy rejects the folio.  The source
+	 * folio is locked and about to be frozen, so the test is stable.
+	 */
+	if (!node_placement_check(folio_nid(newfolio), folio))
+		return -EBUSY;
+
 	if (!mapping) {
 		/* Take off deferred split queue while frozen and memcg set */
 		if (folio_test_large(folio) &&
diff --git a/mm/mprotect.c b/mm/mprotect.c
index 2888ee638d87..2485581dda11 100644
--- a/mm/mprotect.c
+++ b/mm/mprotect.c
@@ -71,9 +71,12 @@ static bool can_change_private_pte_writable(struct vm_area_struct *vma,
 	 * exclusive anonymous pages, because we know that our
 	 * write-fault handler similarly would map them writable without
 	 * any additional checks while holding the PT lock.
+	 *
+	 * A fenced page stays read-only; guard it explicitly.
 	 */
 	page = vm_normal_page(vma, addr, pte);
-	return page && PageAnon(page) && PageAnonExclusive(page);
+	return page && PageAnon(page) && PageAnonExclusive(page) &&
+	       !node_write_fenced(page_to_nid(page));
 }
 
 static bool can_change_shared_pte_writable(struct vm_area_struct *vma,
@@ -202,7 +205,7 @@ static __always_inline void set_write_prot_commit_flush_ptes(struct vm_area_stru
 	}
 
 	set_write = maybe_change_pte_writable(vma, ptent) &&
-		    (folio && folio_test_anon(folio));
+		    (folio && folio_test_anon(folio) && !folio_must_cow(folio));
 	if (!set_write) {
 		prot_commit_flush_ptes(vma, addr, ptep, oldpte, ptent, nr_ptes,
 				       /* idx = */ 0, set_write, tlb);
@@ -306,6 +309,13 @@ static __always_inline void change_present_ptes(struct mmu_gather *tlb,
 	if (userfaultfd_rwp(vma) && pte_uffd(ptent))
 		ptent = pte_modify(ptent, PAGE_NONE);
 
+	/*
+	 * pte_modify() can carry write here without consulting the gates
+	 * above.  Keep a fenced page read-only, as set_pte_range() does.
+	 */
+	if (folio && node_write_fenced(folio_nid(folio)))
+		ptent = pte_wrprotect(ptent);
+
 	/*
 	 * In some writable, shared mappings, we might want
 	 * to catch actual write access -- see

