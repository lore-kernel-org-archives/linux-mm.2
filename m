Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 42332606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 14:20:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YwmOPny3
Received: by kanga.kvack.org (Postfix)
	id 8947F6B05C3; Tue,  1 Dec 2026 09:19:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 86BC66B05C4; Tue,  1 Dec 2026 09:19:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 781396B05C5; Tue,  1 Dec 2026 09:19:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 4D67A6B05C3
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:19:30 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id C8F511A0DBA
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:19:29 +0000 (UTC)
X-FDA: 85495622058.15.EA4AE7D
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	by imf17.hostedemail.com (Postfix) with ESMTP id 79B1C40019
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:19:27 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=YwmOPny3;
	spf=pass (imf17.hostedemail.com: domain of daniel1.byrne@intel.com designates 198.175.65.18 as permitted sender) smtp.mailfrom=daniel1.byrne@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796134768;
	b=24wom6hYEs/I/2y5bCQ5Y7e8o/HgHJ3Rvj2Q06HUEyQrR02yct576f6RSlMrGV2Lf72zIP
	0b9F0ookOVrkVuMedYUS+UF+lb0DX1aSaQMhUf4fqIhbpj73tHDH3tVXE5qs5uMYUlNZEB
	cK58XI7Aw0qz0zIiU8NRijNnLTLrL+Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796134768;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7TmTME/Yr6PtnNMnt+fWKtYWn7jGGBzuPU8w0bG9wBI=;
	b=z0kdXr6XcxdvdiECB0VwvAFE/inAcUEiEag4xc2NGZRNSH5+u4xdatC2yEDk8Mq/4JWjYS
	YV2W/tNQAs70k5SrNNJfU+hggxaokJktnShpY3Pi1AQ9MUlWLqkALVeVUb+Pg9dR6ae2SB
	zDJh1M0OWmparuPH5xPhaG/oXQMVe08=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=YwmOPny3;
	spf=pass (imf17.hostedemail.com: domain of daniel1.byrne@intel.com designates 198.175.65.18 as permitted sender) smtp.mailfrom=daniel1.byrne@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796134768; x=1827670768;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=7TmTME/Yr6PtnNMnt+fWKtYWn7jGGBzuPU8w0bG9wBI=;
  b=YwmOPny3MlC7nuMhehevx8BfaPzjcHv9lwYMIyek8gdCqRUIM1vHtTnx
   ajX7v4FUScmmDiSpLvtpAJwMJfUHYk0YqBuDSwQovIQnKJ59XJnLa0vFR
   9LoILdReyhyyhVVD3XV50xWGCRjymes1WKJgRdXwVZCNzVUfJVlPFRKw5
   UcQ01bSvfvGI9r1YJjJkzJxK5+cgYXJ7rp8G5InIM9QSWYkZNPXEZHw9X
   VBMQ5mY8HffbM5QkVGkCggfV/kCbGUZotWM2AsF+qs8pD9LGJoCAI5Y2P
   c9TvqXlOQxMzElaAM0kVd53qHTxkSh8mqzccQwoAe6yxMjEYxVW1IJE9l
   A==;
X-CSE-ConnectionGUID: 3JZWbzXlRMCiY4wjkyFC1g==
X-CSE-MsgGUID: +EihzTkRQpqKrY5Hd5Mgsw==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5019301"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="5019301"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 06:19:24 -0800
X-CSE-ConnectionGUID: 1Kw56iNqS3y2xML7A1ABDw==
X-CSE-MsgGUID: A3vempVWSHugL60R+idvMA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13380745"
Received: from jf5300-15a101203tc.jf.intel.com (HELO meta-crater2c.jf.intel.com) ([10.54.113.49])
  by fmviesa005.fm.intel.com with ESMTP; 01 Dec 2026 06:19:22 -0800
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
Subject: [RFC PATCH 07/10] mm/migrate: no filesystem reclaim under the batch's folio locks
Date: Tue,  1 Dec 2026 06:12:56 -0800
Message-ID: <20261201141259.2124188-8-daniel1.byrne@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201141259.2124188-1-daniel1.byrne@intel.com>
References: <20261201141259.2124188-1-daniel1.byrne@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 79B1C40019
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: ronfnzfeu13di7yeuqz3im7zsq6bwzna
X-HE-Tag: 1796134767-477188
X-HE-Meta: U2FsdGVkX19kLemjHNZFAHR/l8FAxWZf/BWK4XcufS6uOCwhVcCiP/p6GQ8VsNNqTBpbDFUh5EeoLrKsTJV9y5xRQxOhl8GMpA8gZ/wl8iPcjd2W6is/UDL80nMeYs+24iBERKtDe8WBl4CJlCY16BMaqaUtP97CCSd/UEwoMOe+cYiERUSYfnitgX8A8xh5A9b4E71QrTI7Xy3qn/Yvsq7DLobl7l3GtYDJgRc/jvL8EklHRSYkpKZ28wgT3/toaNkGXLQuBdAMel70fAMx184ny/DLLwWOZvp/2NBWMbCCuyde1LQvv6fuH5pVsaFPFr4GWzs2kV1sMPQXA+5KMoL2hjX+UXltG5O2dMJq8GpubNJNPZDMLjeNhHYHg0Bquk51++P3WB/uR9d1cCnAxV43UkylQ98OUKkzzGWzqOkrZyAMCs+iatoUinw1NT9uXnFwYrKXHckiNELddIMo+BNddE81Zrz2T0qSICw+Ytzyy5m3lOsMkoMWnXRiL77p+JHtqiZETgQ3z8OytM6Xqqp2IQ5ozygvyqSzp1sUZKsNw2IYHx5upK1XZrY/Xg1jXQInzRsbSmRjqAyCjvc0+m5z+6klfRGEwqh+GT/wgr/UU12meQDqIjPhtBMNL113k9Elcrmr5uY3sgkNvyDDh2QnQpJ6DIfqsFD1CotlV7kCDwyPHHAvLnZVrlHQ33e2H7ZcTgg2oxeuDGM1YkfaxF+NKgFqcJJUjyEsm4tigaMOXYhmk43en+zrWuyPWkrXEK5QJmt9TVOCQMe1VxtphL6yTY5lOcfiyEKWemq4GEwR9sfbwpZpVbV7bizxxMr5JdLkY/HfyVxqaXavowA/OXqeDLaBSNSJJGmNpHxkaw735TyBqiksMFU23ha0QBf+XRUQeyt3OREiDg7NhQtkPLyeAtK9Avhb7KBMsQW3P/LYmFO3eUUdQ3NdTWH5m26CgU64GA9+IFYaINLFFn4
 LIRF5xeb
 VXxGFoO50Kp9MkCQ4TfnFFOJKbRqwHG4e/Cag6hkuX0hRzTf9ahyYqGpvF27ptvv0OgFXJtX3ix6w3uupJadec/2PrZj+IZpX5LCloXHNdftjtoxd3E4ovNqIlinRCcSLu8cxm96exhwswIQhluDX59tlmO7+LVwmfasdka2zMMnVF2psrYgEQAPg3DE0Ln2uOXw+Oy0bZEH6FKANIizUXedMVVxbap19OwG6HWZwC+7E18fQKvTIby2Zn7DenNVg07aYabELJ0+cTq5VLpUWmq7RvpA9w26+VKL+rj8BM6j8cxhaI+EMqGvfNftSzAXtU/BI8znFVQ5cP+0ATUzsrBw1Kkf05xdAbAs3sXUQwGTzjMCkuDPyyk9R3jFTvVXT2MgRzVgdS0LIa4hZ94Bn9JpY6SXIdyJGKyKRNNgJW4RysqLtNQ5kjoqoSuzR4cLjFrElAKa5EqRyal1HNcsyy13o+Mfx3yBRLUYIo35UzSTwDrEEfHyzEU9cvOoOrZRV0uVe
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

migrate_offload_batch_copy() calls the provider with the folios of the
batch locked. A provider may allocate there. An allocation that enters
filesystem reclaim can prune an inode whose truncate then waits for one
of those folios, and the migration waits for the allocation.

Call the provider in a memalloc_nofs_save() scope.

This is a fix to "mm/migrate: add copy offload registration
infrastructure" and is meant to be folded into it.

Signed-off-by: Daniel Byrne <daniel1.byrne@intel.com>
---
A fix to patch 3. For folding into v7.

 mm/migrate_copy_offload.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/mm/migrate_copy_offload.c b/mm/migrate_copy_offload.c
index 335db8e80556..3d0784a8f047 100644
--- a/mm/migrate_copy_offload.c
+++ b/mm/migrate_copy_offload.c
@@ -6,6 +6,7 @@
 #include <linux/migrate_copy_offload.h>
 #include <linux/mm.h>
 #include <linux/module.h>
+#include <linux/sched/mm.h>
 #include <linux/slab.h>
 #include <linux/srcu.h>
 #include <linux/static_call.h>
@@ -121,11 +122,19 @@ EXPORT_SYMBOL_GPL(migrate_offload_reason_mask_format);
 int migrate_offload_batch_copy(struct list_head *dst_batch,
 		struct list_head *src_batch, unsigned int nr_batch)
 {
+	unsigned int nofs;
 	int idx, rc;
 
+	/*
+	 * The batch's folios are locked. An allocation of the provider's
+	 * that reclaims could prune an inode whose truncate then waits for
+	 * one of them: no filesystem reclaim from here.
+	 */
+	nofs = memalloc_nofs_save();
 	idx = srcu_read_lock(&migrate_offload_srcu);
 	rc = static_call(migrate_offload_batch_copy_fn)(dst_batch, src_batch, nr_batch);
 	srcu_read_unlock(&migrate_offload_srcu, idx);
+	memalloc_nofs_restore(nofs);
 	return rc;
 }
 
-- 
2.43.0


