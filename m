Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 90B17606A6A9
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 14:19:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XpGv/C08
Received: by kanga.kvack.org (Postfix)
	id 845F96B05B9; Tue,  1 Dec 2026 09:19:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7F68A6B05BA; Tue,  1 Dec 2026 09:19:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6E5066B05BB; Tue,  1 Dec 2026 09:19:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 3B1E26B05B9
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:19:23 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id C8AA01C494C
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:19:22 +0000 (UTC)
X-FDA: 85495621764.08.95AEEE4
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	by imf29.hostedemail.com (Postfix) with ESMTP id 3925C120005
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:19:18 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b="XpGv/C08";
	spf=pass (imf29.hostedemail.com: domain of daniel1.byrne@intel.com designates 198.175.65.18 as permitted sender) smtp.mailfrom=daniel1.byrne@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796134760;
	b=QKyU+223uDS4lX6lUElPmLvu2zpijgpq5rIQe8xZoatFuWsmaCf8CZpoev+c+FzCmmwyda
	YcoSAUZRPI4w5iZ0jXkK4OhrXCZw+990cmwNYcc5/D9pUoJd/xFKlgr16el/5dzZOo/p0w
	71QThYpUAvGCzYWB9s2j+AexDiF/UEw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796134760;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=udnZ+2SNbs0p0/j/8fuFlp03iX69v9FKQZkqYQ9vrqw=;
	b=Qia24ulf7BJjYLIW1sBN8ngYteGZ5BMUoYgzaBg//WMb+ywmX7q+O88SE7L7rkX41KUc47
	hxkkd3fcMyPdTmUjz5+tpOuiPjkP2aju7P3xKS+vaf5ciwe3yioFVmC8xGFW17Mcra459F
	Ca6Y6tR0wRAFYbsYbodQ+t0qas6HjZ8=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b="XpGv/C08";
	spf=pass (imf29.hostedemail.com: domain of daniel1.byrne@intel.com designates 198.175.65.18 as permitted sender) smtp.mailfrom=daniel1.byrne@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796134760; x=1827670760;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=udnZ+2SNbs0p0/j/8fuFlp03iX69v9FKQZkqYQ9vrqw=;
  b=XpGv/C08ql4jC3oOE+h3FhLstXPg1nM9dKES4AVbrbZ2XHhoG6j9EnTy
   b3fb/sBYJG+YF13Uu+K0W2oAwXqtgldRomVDfqGsmU7BJ7fYjWStm5Zln
   q0KTN9Y6a+3gY0icyOVCv9fT4WEp5O6wgBpK55IGzyu1qjXXVQmQV7FKM
   MFhkc5VqZkinwNWK+DG1OzS7COfjgjGaPhBmDBcjKxkNQQf6MSPRX6Vd5
   Z6B8dl4BzC+811FGmC+/FyFfrcMWAUIp2nh7Mk5vbO4ZeXB9CmvKimLPZ
   xzzMmBBlb03WaKjL8JF+PSzsQkCitriwvq0x8Uuvz02Qds1d/OYoayCfD
   Q==;
X-CSE-ConnectionGUID: 4+voiP/4Qv+DjLMwjjFWkw==
X-CSE-MsgGUID: YcT1CUbwTGWMRKJ+IeiFzw==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5019195"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="5019195"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 06:19:16 -0800
X-CSE-ConnectionGUID: VJbEb4bvRbqiqufBiVb3zw==
X-CSE-MsgGUID: Cqf6Gxu0Q/uGRaipGPFyRw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13380685"
Received: from jf5300-15a101203tc.jf.intel.com (HELO meta-crater2c.jf.intel.com) ([10.54.113.49])
  by fmviesa005.fm.intel.com with ESMTP; 01 Dec 2026 06:19:14 -0800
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
Subject: [RFC PATCH 01/10] mm/migrate: skip data copy for already-copied folios
Date: Tue,  1 Dec 2026 06:12:50 -0800
Message-ID: <20261201141259.2124188-2-daniel1.byrne@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201141259.2124188-1-daniel1.byrne@intel.com>
References: <20261201141259.2124188-1-daniel1.byrne@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 3925C120005
X-Stat-Signature: 1yap1pyp9h7udsfpb1n39hsbnaa3qwkb
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796134758-30671
X-HE-Meta: U2FsdGVkX18/+ChFwKjly2z3cjiIidZ+g4TbNwYW0mnWrNklMWXfzBCrasWo+WGXbv83ogcon/AuyKMWUrXXraIv5fd6liviTpr6pGLMpsxyNLG03p6CUCQdZYJhAuDoFlb3ADpXbkUpjSkSROgqs23MsAFPIRs+NUZkrqFqCpil/tkf9YdqOB3ZSzHJqmU4LN3yDNbob/FuREpqYI2j6leIOvWxNy5OEpe5StXc3eHrnu3NlOrtF0OVmzcP3xTCM1LTCd/P1tlllXtmGaBsANXDq412aZihd7QdKVsXr7JN6qXmxooimckpXQStzgBKt4LODkKcaGYFRN2Dpsp6mKtT6B7hif0GsH2OLPZ77p7MwqE//OjayuftEHtozTZyw67488E9kGrDYmJIfWHqTZaWFrxB4Voh1NDDlF7uvF/iOBBSpRt0nZnQ2rFQlodcv68/xtdAnq+kT+EIFdxjSmwJXKyJitWAmBjZ6nBx11jYBJljqshUSfUkcCyfYkUKEi+SWmrZXklWH6kOwt0fmGj03pps8BNTaGzG1J2BC1GBhrOIQPF3/QK768ib5xdNoxPabC0jziBTv+BwUvhMzUcY9t3Ak5msNyyY2iagnljv1cdKiZ5HyCJdffRm2OZ5sI/UOiu6d+ieLUuGwe1XTbMHtA6NQTaJDPNx+w+px2T0XDKyGxb97Q+pMrr9oufN5NyPTIjsySSQo9F9vMmcoEor2CCeR7nHXZnBYrMTqg9de93jlWpyoOFRc7vj5fgvjuLsLwdmzhjFeYX8dA1Pe/U+xkN9raq4uU2mFf59xze7lEcP+6F1TIeN/j7xRsZ08Tm2kqvH3ez/PaCVkizamSVrkIn/m65jPB0Fta/12xybQVRo0mFs+V/YMzKaqZRmCOlezIJffzw5/UnNxLqX02u0AinI25+cL3LhfgNSxlnuX34WIhrbFxpglZD1MwDbE776UAlmoDW4zfrdILT
 mDjX86jm
 mhR2RwGIXM1395ClbVM4KHnqh4YE7ZQ9cmhE7ApeGwYAtzZizxU70pQsFNL4lMGDJkSLL/lBLvHBJmP2d4Bjyne1rshsmKDHnJhWCjNhaGSAs7cKFo+rVIB6NH3cMngKfg9UH8VD/q1T/gJg27nmXYm0MV33zELJUxOxUUg73xc4NvlnXMPrhbP8s5FY+rsd5Y2VlMRz6qog/x8yTfd/uMR9OLoFV0LF8TvT1+S52mu1lsxVC8wx6F/kFwDx5+Y0jMBrV1wyJA2Ni7O+5YcJjOqvsmjiTDcIz1Ai7Yn8oH4ow2e8YljZ71D0tvJzVdNqOJkvFsYuSyjKLcQ9Zc668oddDmED9xq/gtvkGK0N3DEfRzlFwW8zeWXqWcFsoE/MhCKuEWA0DyXgTPc12Ai0Ji7YbOen+HnOc7CTrPeUu3DbHR3o5F8JkHQlk7OE22MEQkzxWc+N56TfUd8EXKgcsLDLZcv37OF7GMbO8MB1jE/0cwYvoQj0xvVZiSw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Shivank Garg <shivankg@amd.com>

Add FOLIO_CONTENT_COPIED marker to the dst->migrate_info migration
state. When set, it tells __migrate_folio() to skip folio_mc_copy()
and perform metadata-only migration. This bit is not set yet, the
batch-copy path enables it later in a subsequent patch.

Update __migrate_folio_extract() to preserve FOLIO_CONTENT_COPIED
while it consumes old states of src folio.

Move the dst->migrate_info state enum to migrate.h header file so
offload drivers can see FOLIO_CONTENT_COPIED.

On 32Bit, we do not have spare bit to store FOLIO_CONTENT_COPIED
info, migration copy offload is disabled for them.

Signed-off-by: Shivank Garg <shivankg@amd.com>
[daniel: rebased to v7.4-rc2]
Signed-off-by: Daniel Byrne <daniel1.byrne@intel.com>
---
Patch 1/5 of RFC v6, rebased to v7.4-rc2. No other change. It is here so
that the series applies.

 include/linux/migrate.h | 25 +++++++++++++++++++++++++
 mm/migrate.c            | 29 +++++++++++++----------------
 2 files changed, 38 insertions(+), 16 deletions(-)

diff --git a/include/linux/migrate.h b/include/linux/migrate.h
index 78424b3824c2..28b471dfae23 100644
--- a/include/linux/migrate.h
+++ b/include/linux/migrate.h
@@ -73,6 +73,31 @@ int folio_migrate_mapping(struct address_space *mapping,
 		struct folio *newfolio, struct folio *folio, int extra_count);
 int set_movable_ops(const struct movable_operations *ops, enum pagetype type);
 
+/*
+ * To record some information during migration, we use the migrate_info
+ * field of struct folio of the newly allocated destination folio,
+ * together with the anon_vma pointer. The state is encoded in the
+ * unused low bits of the pointer.
+ * This is safe because nobody is using it except us.
+ *
+ * FOLIO_WAS_MAPPED and FOLIO_WAS_MLOCKED record the src folios's state
+ * at unmap time and are consumed during the move/undo phase.
+ * FOLIO_CONTENT_COPIED tells __migrate_folio() that the folio contents
+ * have already been copied, so the per-folio copy can be skipped. A
+ * driver must set this bit on each dst folio it copied.
+ */
+enum {
+	FOLIO_WAS_MAPPED	= BIT(0),
+	FOLIO_WAS_MLOCKED	= BIT(1),
+	FOLIO_OLD_STATES	= FOLIO_WAS_MAPPED | FOLIO_WAS_MLOCKED,
+#ifdef CONFIG_64BIT
+	FOLIO_CONTENT_COPIED	= BIT(2),
+#else
+	/* On 32bit we do not have a spare bit, migration-copy offload is disabled. */
+	FOLIO_CONTENT_COPIED	= 0,
+#endif
+};
+
 #else
 
 static inline void putback_movable_pages(struct list_head *l) {}
diff --git a/mm/migrate.c b/mm/migrate.c
index 875079464930..ca52cd32e25e 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -871,14 +871,21 @@ static int __migrate_folio(struct address_space *mapping, struct folio *dst,
 			   enum migrate_mode mode)
 {
 	int rc, expected_count = folio_expected_ref_count(src) + 1;
+	const bool already_copied = dst->migrate_info & FOLIO_CONTENT_COPIED;
+
+	/* Consume the content copied marker */
+	if (already_copied)
+		dst->migrate_info &= ~FOLIO_CONTENT_COPIED;
 
 	/* Check whether src does not have extra refs before we do more work */
 	if (folio_ref_count(src) != expected_count)
 		return -EAGAIN;
 
-	rc = folio_mc_copy(dst, src);
-	if (unlikely(rc))
-		return rc;
+	if (!already_copied) {
+		rc = folio_mc_copy(dst, src);
+		if (unlikely(rc))
+			return rc;
+	}
 
 	rc = __folio_migrate_mapping(mapping, dst, src, expected_count);
 	if (rc)
@@ -1141,17 +1148,6 @@ static int move_to_new_folio(struct folio *dst, struct folio *src,
 	return rc;
 }
 
-/*
- * To record some information during migration, we use the migrate_info
- * field of struct folio of the newly allocated destination folio.
- * This is safe because nobody is using it except us.
- */
-enum {
-	FOLIO_WAS_MAPPED = BIT(0),
-	FOLIO_WAS_MLOCKED = BIT(1),
-	FOLIO_OLD_STATES = FOLIO_WAS_MAPPED | FOLIO_WAS_MLOCKED,
-};
-
 static void __migrate_folio_record(struct folio *dst,
 		int old_folio_state, struct anon_vma *anon_vma)
 {
@@ -1163,9 +1159,10 @@ static void __migrate_folio_extract(struct folio *dst,
 {
 	unsigned long info = dst->migrate_info;
 
-	*anon_vmap = (struct anon_vma *)(info & ~FOLIO_OLD_STATES);
+	*anon_vmap = (struct anon_vma *)(info & ~(FOLIO_OLD_STATES |
+						  FOLIO_CONTENT_COPIED));
 	*old_folio_state = info & FOLIO_OLD_STATES;
-	dst->migrate_info = 0;
+	dst->migrate_info &= FOLIO_CONTENT_COPIED;
 }
 
 /* Restore the source folio to the original state upon failure */
-- 
2.43.0


