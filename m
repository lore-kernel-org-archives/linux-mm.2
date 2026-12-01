Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2F187606A33A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 14:19:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Eko8tp27
Received: by kanga.kvack.org (Postfix)
	id 6E6516B05BA; Tue,  1 Dec 2026 09:19:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6BD936B05BB; Tue,  1 Dec 2026 09:19:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 586286B05BD; Tue,  1 Dec 2026 09:19:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 936FE6B05BA
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:19:23 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 0D377140E51
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:19:23 +0000 (UTC)
X-FDA: 85495621806.16.0FC0D62
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	by imf03.hostedemail.com (Postfix) with ESMTP id 59F812000E
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:19:20 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=Eko8tp27;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf03.hostedemail.com: domain of daniel1.byrne@intel.com designates 198.175.65.18 as permitted sender) smtp.mailfrom=daniel1.byrne@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796134761;
	b=Lz8uB0VGAtVE4Vsty++2YE67A5bStV2XPw8REka/1b6iuqk72WMRiwbtv1yWPEZqJkAr86
	JVN7SY2+Fe9NXLeq6ZSNoqTGZOoYLOeaCGu7N9TlaSXc+lRDqn6QkJ4VyDSQZlb3xDweOo
	2BH26YXTitfvfQ9nRBJxzFxeSTKe2lY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796134761;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yI8GueJ15vv7PEtLIOWQZQpN6BWv/sVYHTG9A06DAiM=;
	b=H8gUlE159PNiIRpYxNeQ5XtmR0JpLTwYsMVivHSq816aC8N8yLj8iEQpQF1tsw7EL7HyK1
	5GnxAplzgx53LHk3AYprBIuQ2QP059aofTafS65F3D7yKf1Pr5iDCLEz2HEQcc9zns9u3t
	1lo16Mld4eWjJvILHm7TqD2B7NwoWrY=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=Eko8tp27;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf03.hostedemail.com: domain of daniel1.byrne@intel.com designates 198.175.65.18 as permitted sender) smtp.mailfrom=daniel1.byrne@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796134761; x=1827670761;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=yI8GueJ15vv7PEtLIOWQZQpN6BWv/sVYHTG9A06DAiM=;
  b=Eko8tp27lxG8nXrk3GhvCu0udzbW2XGiq0G//mkvxGF+bGlpfcR5x/vR
   woyAMUEzZ1FsixU8m1fSo1i9lzYDjNM4Z8nYZAmZk0WSLtmRGA42NPu+g
   GPoRIWwPqY4TrrXRMaOJgBT54tLkS+3ZGnRvCzk7rixDuUnkJ2mXLmCHa
   0xxQgRUlpDWvG7Pc2IvV7CVErBDxoe9PW9DK9VbAt/WlEAvl8EGxy0F57
   QuPH4u8U/LPea/NnQoWlrkzFCurgBHFOxvIAHrPVt75uJUgetCdIWXE76
   9Lpp4+eim0Jcj42XxSeLgQPt1a1G0Ej0wcnkNOW+7HC8OT/c8ou9jES38
   g==;
X-CSE-ConnectionGUID: UiFNb7ZuTl+XWutWg8y3Lw==
X-CSE-MsgGUID: flV2u+DzS3mteqJlGlKkKQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5019212"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="5019212"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 06:19:18 -0800
X-CSE-ConnectionGUID: u7hSjVMPQQGzXuPZbCzlmg==
X-CSE-MsgGUID: k7eQK+AdR1i02MbH1UeXAg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13380696"
Received: from jf5300-15a101203tc.jf.intel.com (HELO meta-crater2c.jf.intel.com) ([10.54.113.49])
  by fmviesa005.fm.intel.com with ESMTP; 01 Dec 2026 06:19:15 -0800
From: Daniel Byrne <daniel1.byrne@intel.com>
To: Shivank Garg <shivankg@amd.com>,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Zi Yan <ziy@nvidia.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Rakie Kim <rakie.kim@sk.com>,
	Byungchul Park <byungchul@sk.com>,
	Gregory Price <gourry@gourry.net>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	Alistair Popple <apopple@nvidia.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Karim Manaouil <kmanaouil.dev@gmail.com>,
	Frank van der Linden <fvdl@google.com>,
	Teja Vojjala <tejavojjala@google.com>,
	Pravin Tamkhane <pravintamkhane@google.com>,
	Kinsey Ho <kinseyho@google.com>,
	Wei Xu <weixugc@google.com>,
	Matthew Wilcox <willy@infradead.org>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Vinod Koul <vkoul@kernel.org>,
	Bharata B Rao <bharata@amd.com>,
	SeongJae Park <sj@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Xuezheng Chu <xuezhengchu@huawei.com>,
	Yiannis Nikolakopoulos <yiannis@zptcorp.com>,
	Dave Hansen <dave.hansen@intel.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	John Hubbard <jhubbard@nvidia.com>,
	Peter Xu <peterx@redhat.com>,
	Rik van Riel <riel@surriel.com>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Tejun Heo <tj@kernel.org>,
	Fan Ni <nifan.cxl@gmail.com>,
	Jonathan Cameron <jic23@kernel.org>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Nathan Lynch <nathan.lynch@amd.com>,
	Frank Li <Frank.li@nxp.com>,
	Dan Williams <djbw@kernel.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Mike Day <michael.day@amd.com>,
	dmaengine@vger.kernel.org,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Frank Li <Frank.Li@kernel.org>,
	Dave Jiang <dave.jiang@intel.com>,
	Daniel Byrne <daniel1.byrne@intel.com>
Subject: [RFC PATCH 02/10] mm/migrate: add batch-copy path in migrate_pages_batch
Date: Tue,  1 Dec 2026 06:12:51 -0800
Message-ID: <20261201141259.2124188-3-daniel1.byrne@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201141259.2124188-1-daniel1.byrne@intel.com>
References: <20261201141259.2124188-1-daniel1.byrne@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: pb8mcacwoant5orw17qrkm9gxzhoejno
X-Rspamd-Queue-Id: 59F812000E
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796134760-219127
X-HE-Meta: U2FsdGVkX18kc8Am1pfDD8hT6sycFfiOirfKIJ90BjAvfE5TPPCehuf909pGjoSoOhBQKqO6nNgL2lE0xL7in00dQdwkzo7kFjYZK0xG088denY4KyCqKXz9encJbf/bmDUptRze2CBs3zp5bmogT3avLhLe75IJrrprAmNrMpxC3uOQd63kTIkC42ZZRtEmWljerZEMmoJ1o+jBM6kCG6bgtS/6yV8qOiA+z1h3gY8FTEsuwqSzR3E8j9VWrkiosN2Stie3gikJaGo/t9Sy5VaG7+CCV8qz46Gi0Ga2ZIWGP4JKntRVinPPGHuVcKBBES/LnxeBo+GqZBiGF1IS/y6a7UtumjcE0S3LYVMOdVqrrRrhDpOqLZzrleEgwbdYbVj3tUHDcj2Hp0z8f4PpyFSM+AFzs3ZYUWubqp1nSnYUqox8CoupHVjmO/4sMJj4JsrGsp/3CfYVhb2aCcV858w5kGT2fyyPUZBPBm0bcyAHdg0X1wwxCBtlrx3I2d2ZcLnKUSC6y8TurzMY63IVN3+4bv8w8AKbqUe3ZTvOo/vVQlWBHs9tjJB7tFnWvVmdwwshvsuH7fNmnfCGpmpP3aHJ+Xmrpgzwf/cxmtTLHkjTGkY/ldVo2oySELG1ZIkc9DBDdJ1Ki4vWZqCD3na4qxd8zYqdMKIOrmSipCtbbgbFOQOzx8KAKPJyzkSYWjKWIjXhyEZOILMM1XO/9MLMeoyDi8POPAJGJtju2F40hViOQs/RVQ26aDEOAkMOd7MSC7ppZPIAGeXw/jpCASJzctmFAX7Iy412+UQsL1XwRt9I9J/1EmgD8qxZqg2yZF69vPI3Aai+sjIIOJecos3gkMFxcyRPiW+MMGdStjsD7evtxVG26dy2Hun6hbWvxTgW4Gskji33FfNrUyI9NYezNQFb5N5uJRDI8iJNhlD2Ln/KSdEW5l1PRPAYly4IGSimGISlU1e1V2m7V3Rh4ux
 PP8VpsWM
 6QPhUz4pqK3GpzohiLwkL9cW2ZVIfcfSNSWeITor1q/b4IirzLlSIAqKzVOqnDK5Pk+IgJfzpTUY3kwj0QmKxDF0ZT9KYi4hPzqh68EpjV0jF8bOiNG/p5XrvJzKnpuSe8ENCvYH1petqvxt3c1gWp/njt483FrCfBTTv0FlKRbyAb4i2rS0gM9Yrnua1hrMnl4r4yUp0d4+0zuo+gjPhBeXJuIBHuufcAt7voJ7W4hqh1vGsWcZMH6eSNJq2N4w9O8pK/Ig9F2oP7KMqQDGqMvCWVKvxsqq7MtVnZc/QaNudOsYx2xZ2fWWvY5plgpCLFMmV/GZQpzvbAtHFJj1ATGQhFfJt9SHMRObhWw6+OzngRZFgpmBOwiRYpSeNE04aucTiuX/MPV6oqZ3ESBBsRqTGyh255YZ95AxnaLSS+Q7/d306ebfymwFCJI0mPUedKD+XyqIjsy8yRdHbIK84RKP6RSciQrK0ZELBHtQdCfJnMFUWGQuQePoX9Fs/79keyenB44xyLVEB9GWFzJUMsILWZidmTHlD2g/G
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Shivank Garg <shivankg@amd.com>

Add migrate_folios_mc_copy() which walks src/dst folio lists in
lockstep, copies folio content via folio_mc_copy() and marks the dst
with FOLIO_CONTENT_COPIED so the move phase in __migrate_folio() can
skip the per-folio copy. The folios_cnt parameter is unused here,
present for the offload_copy callback signature compatibility used by
later patches in the series.

Split unmapped folios into batch-eligible (unmap_batch/dst_batch) and
standard (unmap_single/dst_single) lists. A folio is batch-eligible
when the migration reason is allowed by the driver, refcount equals
expected and it's not a movable_ops page.

After TLB flush, batch copy the eligible folios via
migrate_folios_mc_copy(), then run the move phase. The
FOLIO_CONTENT_COPIED marker is consumed on first read in the
__migrate_folio, so a -EAGAIN retry falls back to fresh per-folio copy.

Signed-off-by: Shivank Garg <shivankg@amd.com>
[daniel: rebased to v7.4-rc2]
Signed-off-by: Daniel Byrne <daniel1.byrne@intel.com>
---
Patch 2/5 of RFC v6, rebased to v7.4-rc2. No other change. It is here so
that the series applies.

 include/linux/migrate.h |   3 ++
 mm/migrate.c            | 107 +++++++++++++++++++++++++++++++++++-----
 2 files changed, 97 insertions(+), 13 deletions(-)

diff --git a/include/linux/migrate.h b/include/linux/migrate.h
index 28b471dfae23..8e762f9bc16f 100644
--- a/include/linux/migrate.h
+++ b/include/linux/migrate.h
@@ -72,6 +72,9 @@ void folio_migrate_flags(struct folio *newfolio, struct folio *folio);
 int folio_migrate_mapping(struct address_space *mapping,
 		struct folio *newfolio, struct folio *folio, int extra_count);
 int set_movable_ops(const struct movable_operations *ops, enum pagetype type);
+int migrate_folios_mc_copy(struct list_head *dst_list,
+		struct list_head *src_list,
+		unsigned int __always_unused folios_cnt);
 
 /*
  * To record some information during migration, we use the migrate_info
diff --git a/mm/migrate.c b/mm/migrate.c
index ca52cd32e25e..db87d9a09db5 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -52,6 +52,12 @@
 #include "page_alloc.h"
 #include "swap.h"
 
+/* For now, never offload. Wired up in later patch. */
+static bool migrate_should_offload(int reason)
+{
+	return false;
+}
+
 static const struct movable_operations *offline_movable_ops;
 static const struct movable_operations *zsmalloc_movable_ops;
 
@@ -1720,6 +1726,60 @@ static int migrate_hugetlbs(struct list_head *from, new_folio_t get_new_folio,
 	return nr_failed;
 }
 
+static bool folio_can_batch_copy(struct folio *folio)
+{
+	/* movable_ops pages have a separate migration path */
+	if (unlikely(page_has_movable_ops(&folio->page)))
+		return false;
+
+	/*
+	 * Only batch when refcount matches the expected refcount.
+	 * Otherwise a GUP holder could modify src between the
+	 * batch copy and the move-phase refcount check, leaving the
+	 * dst folio with a stale copy.
+	 */
+	return folio_ref_count(folio) == folio_expected_ref_count(folio) + 1;
+}
+
+/**
+ * migrate_folios_mc_copy - Copy the contents of a list of folios.
+ * @dst_list: destination folio list.
+ * @src_list: source folio list.
+ * @folios_cnt: unused here, present for callback signature compatibility.
+ *
+ * Walk src and dst folio lists in lockstep, copy each folio via
+ * folio_mc_copy(), and mark the dst with FOLIO_CONTENT_COPIED so the
+ * move phase in __migrate_folio() skips the per-folio copy. The caller
+ * must ensure both lists have the same number of entries.
+ *
+ * On error, dst folios already copied keep their FOLIO_CONTENT_COPIED
+ * marker, while the remaining folios fallback to per-folio CPU copy in
+ * the move phase.
+ *
+ * This function may sleep.
+ *
+ * Return: 0 on success, negative errno on failure.
+ */
+int migrate_folios_mc_copy(struct list_head *dst_list,
+		struct list_head *src_list,
+		unsigned int __always_unused folios_cnt)
+{
+	struct folio *src, *dst;
+	int ret;
+
+	dst = list_first_entry(dst_list, struct folio, lru);
+	list_for_each_entry(src, src_list, lru) {
+		ret = folio_mc_copy(dst, src);
+		if (ret)
+			return ret;
+		dst->migrate_info |= FOLIO_CONTENT_COPIED;
+		dst = list_next_entry(dst, lru);
+		cond_resched();
+	}
+
+	return 0;
+}
+
 static void migrate_folios_move(struct list_head *src_folios,
 		struct list_head *dst_folios,
 		free_folio_t put_new_folio, unsigned long private,
@@ -1819,9 +1879,13 @@ static int migrate_pages_batch(struct list_head *from,
 	bool is_large = false;
 	struct folio *folio, *folio2, *dst = NULL;
 	int rc, rc_saved = 0, nr_pages;
-	LIST_HEAD(unmap_folios);
-	LIST_HEAD(dst_folios);
+	unsigned int nr_batch = 0;
+	LIST_HEAD(unmap_batch);
+	LIST_HEAD(dst_batch);
+	LIST_HEAD(unmap_single);
+	LIST_HEAD(dst_single);
 	bool nosplit = (reason == MR_NUMA_MISPLACED);
+	bool offload = migrate_should_offload(reason);
 
 	VM_WARN_ON_ONCE(mode != MIGRATE_ASYNC &&
 			!list_empty(from) && !list_is_singular(from));
@@ -1915,8 +1979,8 @@ static int migrate_pages_batch(struct list_head *from,
 					private, folio, &dst, mode, ret_folios);
 			/*
 			 * The rules are:
-			 *	0: folio will be put on unmap_folios list,
-			 *	   dst folio put on dst_folios list
+			 *	0: folio put on unmap_batch or unmap_single,
+			 *	   dst folio put on dst_batch or dst_single
 			 *	-EAGAIN: stay on the from list
 			 *	-ENOMEM: stay on the from list
 			 *	Other errno: put on ret_folios list
@@ -1957,7 +2021,7 @@ static int migrate_pages_batch(struct list_head *from,
 				/* nr_failed isn't updated for not used */
 				stats->nr_thp_failed += thp_retry;
 				rc_saved = rc;
-				if (list_empty(&unmap_folios))
+				if (list_empty(&unmap_batch) && list_empty(&unmap_single))
 					goto out;
 				else
 					goto move;
@@ -1967,8 +2031,14 @@ static int migrate_pages_batch(struct list_head *from,
 				nr_retry_pages += nr_pages;
 				break;
 			case 0:
-				list_move_tail(&folio->lru, &unmap_folios);
-				list_add_tail(&dst->lru, &dst_folios);
+				if (offload && folio_can_batch_copy(folio)) {
+					list_move_tail(&folio->lru, &unmap_batch);
+					list_add_tail(&dst->lru, &dst_batch);
+					nr_batch++;
+				} else {
+					list_move_tail(&folio->lru, &unmap_single);
+					list_add_tail(&dst->lru, &dst_single);
+				}
 				break;
 			default:
 				/*
@@ -1991,17 +2061,26 @@ static int migrate_pages_batch(struct list_head *from,
 	/* Flush TLBs for all unmapped folios */
 	try_to_unmap_flush();
 
+	/* Batch-copy eligible folios before the move phase */
+	if (!list_empty(&unmap_batch))
+		migrate_folios_mc_copy(&dst_batch, &unmap_batch, nr_batch);
+
 	retry = 1;
 	for (pass = 0; pass < nr_pass && retry; pass++) {
 		retry = 0;
 		thp_retry = 0;
 		nr_retry_pages = 0;
 
-		/* Move the unmapped folios */
-		migrate_folios_move(&unmap_folios, &dst_folios,
-				put_new_folio, private, mode, reason,
-				ret_folios, stats, &retry, &thp_retry,
-				&nr_failed, &nr_retry_pages);
+		if (!list_empty(&unmap_batch))
+			migrate_folios_move(&unmap_batch, &dst_batch, put_new_folio,
+					private, mode, reason, ret_folios, stats,
+					&retry, &thp_retry, &nr_failed,
+					&nr_retry_pages);
+		if (!list_empty(&unmap_single))
+			migrate_folios_move(&unmap_single, &dst_single, put_new_folio,
+					private, mode, reason, ret_folios, stats,
+					&retry, &thp_retry, &nr_failed,
+					&nr_retry_pages);
 	}
 	nr_failed += retry;
 	stats->nr_thp_failed += thp_retry;
@@ -2010,7 +2089,9 @@ static int migrate_pages_batch(struct list_head *from,
 	rc = rc_saved ? : nr_failed;
 out:
 	/* Cleanup remaining folios */
-	migrate_folios_undo(&unmap_folios, &dst_folios,
+	migrate_folios_undo(&unmap_batch, &dst_batch,
+			put_new_folio, private, ret_folios);
+	migrate_folios_undo(&unmap_single, &dst_single,
 			put_new_folio, private, ret_folios);
 
 	return rc;
-- 
2.43.0


