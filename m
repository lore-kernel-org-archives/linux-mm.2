Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E77E8606A33C
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 14:19:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Qo8MOJps
Received: by kanga.kvack.org (Postfix)
	id 0319E6B05C2; Tue,  1 Dec 2026 09:19:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F22776B05C3; Tue,  1 Dec 2026 09:19:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E387A6B05C4; Tue,  1 Dec 2026 09:19:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id AA2B56B05C3
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:19:29 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 24B7C1A0DD6
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:19:29 +0000 (UTC)
X-FDA: 85495622058.07.C1BB96A
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	by imf05.hostedemail.com (Postfix) with ESMTP id D4DB610000A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:19:26 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=Qo8MOJps;
	spf=pass (imf05.hostedemail.com: domain of daniel1.byrne@intel.com designates 198.175.65.18 as permitted sender) smtp.mailfrom=daniel1.byrne@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796134767;
	b=KZNPtuUfwNqhkE96uAO8qGHKaH1BcECu6Y8hfaSHet2xbwJeRa/6lbXThnObxUdb9vNsBB
	59QHSQfbLPvEH3Yjn6cL2KUKaK/kcKmCGWTwoSsueejNHryShO0mABYVgmhnc1D2plQ3fg
	Aim56/g8zpOh8mwLjy5cU5XVlGhJEJQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796134767;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kn/aRWqdHkNlPlpcV0vqvmQa0PrKqDsWGvFqsZuEeP0=;
	b=3/oDRAMqethaTfJRIMpv9hDM1iWbK9op49J4vMreUUl04El0tPvuOLoq17rrtvFl4Mfr+F
	6DptrVKKZ70GFU5BNIrOmcw/oojLnxulKwc9OJo0eFC/OXRHiDESv1UX5u9KgaPxq3Q6vQ
	GMYbfbrKG7NMvCBmfE+6ETZ+Xdulh88=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=Qo8MOJps;
	spf=pass (imf05.hostedemail.com: domain of daniel1.byrne@intel.com designates 198.175.65.18 as permitted sender) smtp.mailfrom=daniel1.byrne@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796134768; x=1827670768;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=kn/aRWqdHkNlPlpcV0vqvmQa0PrKqDsWGvFqsZuEeP0=;
  b=Qo8MOJpsQ6j+zSj07BRebSvGVYEPuyTl9iHoibOHGkJw4xB86UEYFDwz
   TkZCV9Plkwyig7Vt/pYRhUTZXeGtcENajGJMqQKR1IGhvybmCQjDAejCy
   A8hOxR6xJApjwgogjNrPR7qVD03cUV4aEizpsaF7dRHXRfgzk/mE0ChZT
   Je6soWyZfqpyQIywV/iNksGiH0+lIF17UO7ItCJH7GCG5OYIWBZwqeX0k
   TbEYLY9DF5aCuQcZsV5cPnuqgtp2kNqXPsR70t9regwHUZpCt9/Dgob6Q
   2YHV9sCsCHr5hV3nF5tDt4gihltyvc+NUxWcIv9ly3+frC322vSjfAJxD
   g==;
X-CSE-ConnectionGUID: p61I12EGRWGWcsxx72eOjg==
X-CSE-MsgGUID: RcCA2LKLQia+qFzjQVfTUA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5019276"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="5019276"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 06:19:23 -0800
X-CSE-ConnectionGUID: dzh5aglzQ426abkNwJhIQA==
X-CSE-MsgGUID: sAveMOrsSXeLFbNNDrIKfQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13380733"
Received: from jf5300-15a101203tc.jf.intel.com (HELO meta-crater2c.jf.intel.com) ([10.54.113.49])
  by fmviesa005.fm.intel.com with ESMTP; 01 Dec 2026 06:19:20 -0800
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
Subject: [RFC PATCH 06/10] mm/migrate: keep folios with private data off the batch copy
Date: Tue,  1 Dec 2026 06:12:55 -0800
Message-ID: <20261201141259.2124188-7-daniel1.byrne@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201141259.2124188-1-daniel1.byrne@intel.com>
References: <20261201141259.2124188-1-daniel1.byrne@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: D4DB610000A
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 57udhywxi3zith9y5msxi3zmng1n1iqg
X-HE-Tag: 1796134766-150120
X-HE-Meta: U2FsdGVkX18w2+5OMcQSConsMM+/waOtVgzpnPcGLc3vdurfdoRbqLZOkAqNvq5kSDq1qOAF6mIs0ePTsemQEd2EJwyCSBXHHwq4qh1FngHkqXHuWjSoVL5MKmoD9JLLZOl6c5GxpUYFMgdSja4UUieyd9kHcF49c/TXNkuxl1kInbT1kvmxCvJub0JX5V+7WEN19GnwQuJewer1JY/KMFcC9p6ivW4tO8U+wLd3tS8T6PnwrT2E+6T8vaqlX3cAPuqBQ9FcoiMRattdIvKoUEPn696HEigCFEC+69ZTOibGKMZjTb2pK0+jM70taPKecR1+Yj71geTOorqv/KmRoh+1qwtm2A1CAOnWfbLTmls2GveKAeTkza2bE9xeuhDMTGIJJ82K8uvCJzcDUOBegcItR51GLmFiJWO5EdlYQt5qvZ3HE3ZeOKcfh5Wk1YWH5U6DeKHHtzrGmJNCbUUNHHgec/DWp1XySRzFnm3WbEMxTAe7yzNHVr41oN0lYm1f9rzYVWLRToETU5uuy4j/l14RRsvz9+QjMQ7CgKb6aRNMpgssNt2mO8n0OBMDw1U/CBIcHr8h1GT0i1XkA4xcr/nAxhWU/SCb6Xxj8n+we1vNJGKOqjDOegH1Q6ob2USE+qcJPNdxf6oQmEKAsstwVYnfzSckltKK+INidY9VeHlyR/4QthhxZZ+zcOoX2pGJ+qlumkE9kRRXpyE2JRzquwKVHhw76HQQJTjWOmHUoppCCRPwg1JfTPeyjqTtRxMs/sdJZm/2b9EDkqOlZliCl5Y5Axye7R7Whi5ABeFa1AyjouogHmLL7smfypD+bvfsn32PthRrCXrclZTxMXqzOBlJ6b4/917eT7RD9o9n4D83uJVCSa99lWI136epRqwy9OsJWY9EgfoPFG3Naq9R6HCi+GC9l2H73QANqDz5L/iXp/lvw8TtBdIxKmqS+Z5C9Wq+efZyI4Z3xe48DWM
 PTEU9ciw
 UdIdmoDAYZpHqT3PO+0Avf0sH2xJIbE5fI2moSWVuLFtL0AMsoWhMtxtlBrPYbs6M3mMzuJ8QsQ65EICa6pwlhFYATJpGNaPKXDmDSqnM0XuPvfgCmizBGiJDhaBvI4g3SRR9SwUfofd5ZrbtxkcYn84WETYNWkmwMxrP87UgoVG2O/EICVR3mzAEK99E2Rxpe2UvroiUkh0otwfczPfz0EiwEWGcDn+j2TyfptxHt8ul+uGplv3TTq1rlqqcHTxUZhHEIEJeKNOEONWTmS9w96FeciwtwJH+2CND4G0rw/ghBa44Z+BaVQ7v5MTKHhcRa5VnlR0yRIfJ+yO28Xlu7hoC03D0hunsVda2HaFv3LHY9sG/n//QdrhHhaClMpKbvNhlLNQYgURqrSf+xHecFtNYleAT6r6ixL30QTk4YDbOVT2gfQyc3oYxYRFmmST5oLZz4KLiQVMsB39asjzUDYMHWI48Y6PJT7jF
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The batch path copies a folio after it is unmapped and before the move
phase. Buffer heads are written through without a folio reference, and
__buffer_migrate_folio() keeps such writers out only in the move phase,
after a batched copy has already run. The destination can then miss a
write. Other users of folio->private have migrate_folio() callbacks with
checks of their own, and a copy made ahead of them bypasses those too.

Refuse the batch copy for a folio that has private data attached, and
for one whose mapping migrates through a callback other than
migrate_folio(), filemap_migrate_folio() and the two buffer head ones.
Such a folio takes the per-folio copy in the move phase, as before the
batch path.

This is a fix to "mm/migrate: add batch-copy path in
migrate_pages_batch" and is meant to be folded into it.

Signed-off-by: Daniel Byrne <daniel1.byrne@intel.com>
---
A fix to patch 2. For folding into v7.

 mm/migrate.c | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/mm/migrate.c b/mm/migrate.c
index 79970170a53a..e584c3776618 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -1722,10 +1722,34 @@ static int migrate_hugetlbs(struct list_head *from, new_folio_t get_new_folio,
 
 static bool folio_can_batch_copy(struct folio *folio)
 {
+	struct address_space *mapping;
+
 	/* movable_ops pages have a separate migration path */
 	if (unlikely(page_has_movable_ops(&folio->page)))
 		return false;
 
+	/*
+	 * Buffer heads are written through without a folio reference, and
+	 * __buffer_migrate_folio() keeps such writers out only in the move
+	 * phase, after a batched copy would already have run. Other users
+	 * of folio->private have migrate_folio() callbacks with checks of
+	 * their own that a copy made ahead of them would bypass as well.
+	 */
+	if (folio_has_attached_private(folio))
+		return false;
+
+	mapping = folio_mapping(folio);
+	if (mapping) {
+		const struct address_space_operations *a_ops = mapping->a_ops;
+
+		if (a_ops->migrate_folio &&
+		    a_ops->migrate_folio != migrate_folio &&
+		    a_ops->migrate_folio != filemap_migrate_folio &&
+		    a_ops->migrate_folio != buffer_migrate_folio &&
+		    a_ops->migrate_folio != buffer_migrate_folio_norefs)
+			return false;
+	}
+
 	/*
 	 * Only batch when refcount matches the expected refcount.
 	 * Otherwise a GUP holder could modify src between the
-- 
2.43.0


