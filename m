Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F231F606A32F
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 14:19:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ABRYYwTj
Received: by kanga.kvack.org (Postfix)
	id CB3046B05C1; Tue,  1 Dec 2026 09:19:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C3BB76B05C4; Tue,  1 Dec 2026 09:19:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A40E36B05C2; Tue,  1 Dec 2026 09:19:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 7B6D56B05BF
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:19:29 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id CD3FEC0EF1
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:19:27 +0000 (UTC)
X-FDA: 85495621974.19.6A45B4E
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	by imf08.hostedemail.com (Postfix) with ESMTP id 6B4D0160011
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:19:25 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=ABRYYwTj;
	spf=pass (imf08.hostedemail.com: domain of daniel1.byrne@intel.com designates 198.175.65.18 as permitted sender) smtp.mailfrom=daniel1.byrne@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796134765;
	b=l1hfkKGT4JiFoT4cm3ja6FcZ882+5h2VfM/VXDbymaaRRZiePmITzj6NlIrE7AZ9Bb3qkV
	FzTxvDjIoksupJnMnsk40meEKnIo9SrHMsstGECci+mWRamzxLMfl7zTO5t6TKa+ayVwC5
	EtDs/m4SyzicJ/5tmJNYjZa0tLkzhvw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796134765;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=atk0rSAkXq6Ib/w7OGFWIxNAByL1EAHtBo2qe0CK9rM=;
	b=oySi/76E7SQFKAG9af8uwmeRCkJcYwF2/+NxNcaMFbtkgU6U+BKnD82+4aGIeSed+bqbWf
	KvUPOQSAS2akOWU72NzpXpycQqBSD8AmC1DxWGeiGe9tXJd9soGSyoK04tZFtYxrLGOk/r
	Exxy+vttvftm+N8YOyxTOdoxDNlxX+Q=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=ABRYYwTj;
	spf=pass (imf08.hostedemail.com: domain of daniel1.byrne@intel.com designates 198.175.65.18 as permitted sender) smtp.mailfrom=daniel1.byrne@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796134766; x=1827670766;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=atk0rSAkXq6Ib/w7OGFWIxNAByL1EAHtBo2qe0CK9rM=;
  b=ABRYYwTj95fw8VIxnZRq1oViy6xTrhKQYHP/rdjVx1n28/Vx6N+7ALzc
   UCY6tnJhMOe6yxkFkXqImxo65qAcF+/nZuaDUvg75YqmAHj+kFYf0cxl7
   Lkn8kJt16XJHRwK85dqQKAMxOX7CKuidBDqGtX7YzxYq1mJ4az8pPY1BD
   H/jKz6MelDArbylKfKHONU+GqiBTPrn/siPNmpAmC7cXU9YxUUdTFRoWq
   gbiMdUK2KGa5v+9SgIinEFcPx9SnE9/4s3AmXXF1NbSrqvrNs9VUiBHKW
   uIgz2SYTQ8YU2zpZYBKbGYTwZne5x+YKAanJdE1/iy+vvlGeoq95YGQiz
   w==;
X-CSE-ConnectionGUID: yFRtXVJbT42s6QQJHFcSoA==
X-CSE-MsgGUID: tpNww5qbS3+UuaihePYrJA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5019264"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="5019264"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 06:19:21 -0800
X-CSE-ConnectionGUID: ZNfJaMtZQqW0Q0LSBVV+Kw==
X-CSE-MsgGUID: quKovmQkS/CURa+/kbGFTw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13380720"
Received: from jf5300-15a101203tc.jf.intel.com (HELO meta-crater2c.jf.intel.com) ([10.54.113.49])
  by fmviesa005.fm.intel.com with ESMTP; 01 Dec 2026 06:19:19 -0800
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
Subject: [RFC PATCH 05/10] mm/migrate: give hugetlb its own bit for the content-copied marker
Date: Tue,  1 Dec 2026 06:12:54 -0800
Message-ID: <20261201141259.2124188-6-daniel1.byrne@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201141259.2124188-1-daniel1.byrne@intel.com>
References: <20261201141259.2124188-1-daniel1.byrne@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: 6B4D0160011
X-Rspam-User:
X-Stat-Signature: sjr1gh67ieykmr3f6fxeb3xjzkjag7r7
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796134765-967328
X-HE-Meta: U2FsdGVkX197MVd//fFz3/r8wfbkwSvyqgFAOngYiD+U1aDuFSKk5leKI/5ZJiZV8eCXzhNVMZ54+52hYXnzgu50HaJIPRCrGvwpqw6TmTGvDU1NWsgmcvegRdSnLeFuIycrTRjeZG38dOuv0cKmiSlJQo6/NiLkzP/s4dXTAcc9u3olnRNDRHhSoRWPZq2fYWh8UYGZVwzzD4MDoju5fp75066cARfBBzHhJ6sDNHqifqjmMD2gev8viGQVf14Jsln1riUVpLXxO/nlWvvm1hiN6MDQsSIpWX8G+vCMCopbReC4Mqd9mNDnDFNFejmOjt8Fk+FrJ+IIr/Io63Jtz9qjeLfvAmCjb3RDzEHmjIoCcEAlBIRfqvPXUP55h+AGmQIUl6ApA78/6trKAU0mkUMG7bS15xD41UC+hLYvecBLq3uexajs5oS9WVDwUY94lrmcjH0vYNTOV7LpGBQ3J6ZQ8AonxYh4KNqR94ptwSkDZgnSJ2jSODhVOHP6XaNuiIt83ag/8MS+GP/oKliFhoJ8poQSnXtLoWJYDw/DsWFHABtm2/0wFKd0B3R6U/OEfmsGrvDw1GpLzgsAY9KrtsgD8zZEcnvWhltmbGtKOEySkNFgEj/NYdbH+RbqxAWXfTpnJHIKoirbSWWQRvADaxQSHIRKIccYKmGu0+hVuoKM8Kg/YkKIF62zQwmdNZHrPQGUnX4J5AfieSPVqZLMpc0olDnxO/uwa+6Jte0JRG89Kl7RENtKH2uurLbwUEEc9e42RKq5zcbiSIaReOHhKVNtP4cixiDpJ9jPBxhqaGF3x4nENj9fLez29f5gviY/56FU2L2jljhbnsW4LGnjT5KSdEaKpXrwQftANqMg9sB/0DJpj5qCSKXlvdakLzZBhmubcUX2g07V1nzmNrauuei5keh9FITtKEb5aFO2W4GpJ5Wwwu/na2HuNi83J9+xPRB0P6Bo0Dql/6aMb6f
 AyX6gGsR
 Fzz+DIxmlvC+Voy2U0YzW++rD/ubtkdDDwFguFhs+vYewvdv/DH0nDNOkvDSxmjvvks3iPpxA9QAQLjjVSMSwurfCFnvm4eJeYBkrlLfvmFPCLGVNxVYteM0Je8Qrs4L1I89mmxzx8zAdI4dD4dXm0pr98I79mejj9ULZpIExACKqxT8MCLmsOqRKSpGUIqPEX1PYYBsAtKr1rWOwRmGzdF5aNHchidHubQZ5V5kW1MtVJxUYhirNAySgSyIv7IxO5ZAgp67Yx+pjpK6I/3nIA3EljAzN76HlsW+4eF62MYvzYi1J/bZlYEu1W6eHpYsEkdfRXLmAaDDNGkwk/d6MLNzhbj3CgJJ+XiX5E85QZifAoEqwrZaYL7fYcU6nCWbPtfKdg8BcYJ5JOXmwGwhbvsMqPrg9BoCk/xEvjaQb6srHHXWHXR3ayTa0sZXXj1gB/8mLTz8LDpr110pdJh0euDjPyWHWP1zTa+Cs
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

FOLIO_CONTENT_COPIED is BIT(2) of dst->migrate_info, which aliases
folio->private. On a hugetlb folio that word holds hugetlb's own flags,
and bit 2 is HPG_temporary. A surplus hugetlb destination has it set, so
__migrate_folio() reads the destination as already copied, skips the
copy and clears the flag. The data of the source folio is lost.

Give the marker a bit of its own on a hugetlb folio. HPG_CONTENT_COPIED
is the top bit of the flag word, which hugetlb does not use, and a
BUILD_BUG_ON keeps it above the flags hugetlb defines. It is set and
cleared with the atomic bit operations that hugetlb uses for its flags.

Set and consume the marker through folio_set_migrate_copied() and
folio_test_clear_migrate_copied(), which pick the encoding by the type
of the folio, and use them in the batch path and in dcbm.
migrate_huge_page_move_mapping() consumes the marker as well. Nothing
marks a hugetlb destination yet, so this only keeps a batched hugetlb
copy from needing another change there.

This is a fix to "mm/migrate: skip data copy for already-copied folios"
and is meant to be folded into it.

Signed-off-by: Daniel Byrne <daniel1.byrne@intel.com>
---
A fix to patch 1, with patches 2 and 4 converted to the helper. For
folding into v7. On patches 1 to 4 alone, 1 GiB of anonymous hugetlb
pages moved to surplus destinations with move_pages() comes back with
every word wrong. The cover letter has the run.

 drivers/migrate_offload/dcbm/dcbm.c |  6 ++--
 include/linux/migrate.h             | 56 +++++++++++++++++++++++++++++
 mm/migrate.c                        | 17 +++++----
 3 files changed, 67 insertions(+), 12 deletions(-)

diff --git a/drivers/migrate_offload/dcbm/dcbm.c b/drivers/migrate_offload/dcbm/dcbm.c
index bacbcc689171..3df9232586ff 100644
--- a/drivers/migrate_offload/dcbm/dcbm.c
+++ b/drivers/migrate_offload/dcbm/dcbm.c
@@ -286,11 +286,11 @@ static int folios_copy_dma(struct list_head *dst_list,
 	}
 
 	/*
-	 * All folios copied; mark each dst with FOLIO_CONTENT_COPIED so
-	 * __migrate_folio() skips the per-folio copy in the move phase.
+	 * All folios copied; mark each destination so the move phase
+	 * skips the per-folio copy.
 	 */
 	list_for_each_entry(dst, dst_list, lru)
-		dst->migrate_info |= FOLIO_CONTENT_COPIED;
+		folio_set_migrate_copied(dst);
 
 	cleanup_dma_work(works, actual_channels);
 
diff --git a/include/linux/migrate.h b/include/linux/migrate.h
index 8e762f9bc16f..935304c89c8c 100644
--- a/include/linux/migrate.h
+++ b/include/linux/migrate.h
@@ -3,6 +3,7 @@
 #define _LINUX_MIGRATE_H
 
 #include <linux/mm.h>
+#include <linux/bitops.h>
 #include <linux/mempolicy.h>
 #include <linux/migrate_mode.h>
 #include <linux/hugetlb.h>
@@ -88,6 +89,18 @@ int migrate_folios_mc_copy(struct list_head *dst_list,
  * FOLIO_CONTENT_COPIED tells __migrate_folio() that the folio contents
  * have already been copied, so the per-folio copy can be skipped. A
  * driver must set this bit on each dst folio it copied.
+ *
+ * migrate_info aliases folio->private, which hugetlb uses as its own
+ * flag word, so FOLIO_WAS_* and the anon_vma pointer may never be
+ * stored on a hugetlb folio - it is migrated one folio at a time and
+ * never reaches the batched path that records them.
+ *
+ * The content-copied marker is needed on hugetlb too, so it lives in
+ * HPG_CONTENT_COPIED for those folios: a bit of the same word that
+ * hugetlb itself does not use, set and cleared with the atomic
+ * operations hugetlb uses for its flags. Use
+ * folio_set_migrate_copied() and folio_test_clear_migrate_copied()
+ * rather than touching either encoding directly.
  */
 enum {
 	FOLIO_WAS_MAPPED	= BIT(0),
@@ -101,6 +114,49 @@ enum {
 #endif
 };
 
+/*
+ * Where the marker lives on a hugetlb folio: the top bit of the flag
+ * word, far above the flags hugetlb defines (see the BUILD_BUG_ON in
+ * folio_set_migrate_copied()).
+ */
+#define HPG_CONTENT_COPIED	(BITS_PER_LONG - 1)
+
+/**
+ * folio_set_migrate_copied - mark a destination folio as already copied.
+ * @dst: destination folio, owned by the caller and not yet visible.
+ *
+ * Providers call this for every destination whose contents they copied,
+ * so that the move phase skips the per-folio copy.
+ */
+static inline void folio_set_migrate_copied(struct folio *dst)
+{
+	BUILD_BUG_ON(__NR_HPAGEFLAGS > HPG_CONTENT_COPIED);
+
+	if (folio_test_hugetlb(dst))
+		set_bit(HPG_CONTENT_COPIED, (unsigned long *)&dst->private);
+	else
+		dst->migrate_info |= FOLIO_CONTENT_COPIED;
+}
+
+/**
+ * folio_test_clear_migrate_copied - consume the already-copied marker.
+ * @dst: destination folio being moved.
+ *
+ * Return: true when the contents were copied before the move phase, in
+ * which case the marker is cleared.
+ */
+static inline bool folio_test_clear_migrate_copied(struct folio *dst)
+{
+	if (folio_test_hugetlb(dst))
+		return test_and_clear_bit(HPG_CONTENT_COPIED,
+					  (unsigned long *)&dst->private);
+
+	if (!(dst->migrate_info & FOLIO_CONTENT_COPIED))
+		return false;
+	dst->migrate_info &= ~FOLIO_CONTENT_COPIED;
+	return true;
+}
+
 #else
 
 static inline void putback_movable_pages(struct list_head *l) {}
diff --git a/mm/migrate.c b/mm/migrate.c
index 531d54b2185e..79970170a53a 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -742,13 +742,16 @@ int migrate_huge_page_move_mapping(struct address_space *mapping,
 {
 	XA_STATE(xas, &mapping->i_pages, src->index);
 	int rc, expected_count = folio_expected_ref_count(src) + 1;
+	const bool already_copied = folio_test_clear_migrate_copied(dst);
 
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
 
 	xas_lock_irq(&xas);
 	if (!folio_ref_freeze(src, expected_count)) {
@@ -872,11 +875,7 @@ static int __migrate_folio(struct address_space *mapping, struct folio *dst,
 			   enum migrate_mode mode)
 {
 	int rc, expected_count = folio_expected_ref_count(src) + 1;
-	const bool already_copied = dst->migrate_info & FOLIO_CONTENT_COPIED;
-
-	/* Consume the content copied marker */
-	if (already_copied)
-		dst->migrate_info &= ~FOLIO_CONTENT_COPIED;
+	const bool already_copied = folio_test_clear_migrate_copied(dst);
 
 	/* Check whether src does not have extra refs before we do more work */
 	if (folio_ref_count(src) != expected_count)
@@ -1767,7 +1766,7 @@ int migrate_folios_mc_copy(struct list_head *dst_list,
 		ret = folio_mc_copy(dst, src);
 		if (ret)
 			return ret;
-		dst->migrate_info |= FOLIO_CONTENT_COPIED;
+		folio_set_migrate_copied(dst);
 		dst = list_next_entry(dst, lru);
 		cond_resched();
 	}
-- 
2.43.0


