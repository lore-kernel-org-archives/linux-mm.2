Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8B924606A337
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 02:46:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=k01vdubp
Received: by kanga.kvack.org (Postfix)
	id B4E076B05B2; Mon, 21 Dec 2026 21:46:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B26A16B05B3; Mon, 21 Dec 2026 21:46:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A3BA26B05B4; Mon, 21 Dec 2026 21:46:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 600456B05B2
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 21:46:41 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 9B870A0158
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 02:46:40 +0000 (UTC)
X-FDA: 85570080960.13.FEE8C2C
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	by imf31.hostedemail.com (Postfix) with ESMTP id 4EC9B20006
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 02:46:38 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=k01vdubp;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf31.hostedemail.com: domain of wangyang.guo@intel.com designates 192.198.163.14 as permitted sender) smtp.mailfrom=wangyang.guo@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797907598;
	b=oFyKZssFcR/rTzKaBwAum58IL3bou4jNszwJq/ejIlRmXXpjn3L8ONiJ4WiQHa9Fiahr8z
	7Y1FtBrJaOUkw2NqtyVCVAwYKiYfOlD/366uYtOF4bVe2bzWRLMqDOz42hPhN97DiNzOCS
	XOXr+S1h7BXDK/cyLb0Rqn2Ka9V/bfg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797907598;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mJzf1k/Sfn0yswrpI5eAbt0J7KQEZsJ0ypYNrkknzMM=;
	b=qOdgDx8Phmvt+EtzNEldCDEPvnM02gGO5mFo9yzlFQ6WXSdYZqFlbXbZHlD8RLNVYrRgOO
	9RKeiye/Yi5c3sxcNvMp2mwQt79zCRlYyBuZGjmCFAPfAYcWafbjVx5ldMfl2S5VomaIYN
	B4anhD7IosNAvv3Uw/T/5Nzq2t5ZgxU=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=k01vdubp;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf31.hostedemail.com: domain of wangyang.guo@intel.com designates 192.198.163.14 as permitted sender) smtp.mailfrom=wangyang.guo@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797907599; x=1829443599;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=mJzf1k/Sfn0yswrpI5eAbt0J7KQEZsJ0ypYNrkknzMM=;
  b=k01vdubplBrMnem7O6x43SILhnwgoh6BCbv+a/8IBQ0PFP9JH4VTQqrp
   +ENuXXJwbPeZCyifaqx/ZIMTBdvsbacPAOA5azcWdrj1Sg9G75fRa+wuo
   W6DxSe/9nZ5NArqlVR5qDWrfXvsKTnRJv21TxzehaUQL+uSZQXThjdoNd
   rtDu082cnl6Ea/TX3axn7pIx8e5zeTZ2HESysnYPDnzI5tpIuGet14PAP
   c5V4wbT0dLNH4KsAR25vk8HkRArIkCHBKrjIAUWlg9j2jdUFljpC4KYyP
   LGGDSm8dmokBQ6YTb/yqLZf7UYTZV5Mqjt3yOVGBdivWagqfc6OuUckOR
   w==;
X-CSE-ConnectionGUID: hblX+k/BSzSTUcc1ZGa1fg==
X-CSE-MsgGUID: MfKjNtmkRBGlqC0K4z6uZg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6981058"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6981058"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 18:46:37 -0800
X-CSE-ConnectionGUID: vj58NrDATu6o6QTkzXVn3g==
X-CSE-MsgGUID: r6LjiGQTT9KO+ppxaQgHMQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18816337"
Received: from linux-pnp-server-11.sh.intel.com ([10.239.176.178])
  by orviesa003.jf.intel.com with ESMTP; 21 Dec 2026 18:46:33 -0800
From: Wangyang Guo <wangyang.guo@intel.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	David Hildenbrand <david@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>,
	"Liam R . Howlett" <liam@infradead.org>,
	Mike Rapoport <rppt@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Tim Chen <tim.c.chen@linux.intel.com>,
	Tianyou Li <tianyou.li@intel.com>,
	Pan Deng <pan.deng@intel.com>,
	linux-mm@kvack.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wangyang Guo <wangyang.guo@intel.com>
Subject: [PATCH 2/2] mm: move zone->contiguous out of compaction cacheline
Date: Tue, 22 Dec 2026 10:39:32 +0800
Message-ID: <20261222023932.2685672-3-wangyang.guo@intel.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261222023932.2685672-1-wangyang.guo@intel.com>
References: <20261222023932.2685672-1-wangyang.guo@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 4EC9B20006
X-Stat-Signature: 1ymqjgoxpptp37m3x8xu7xhuew4uy9sa
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797907598-111626
X-HE-Meta: U2FsdGVkX1/f3rm1NLRZYn3LLYPMJ8Xg1I8halKK1KUlUZBydmVqdCmoRpnR/96EKAWLBO7LGqV4RQk4phlVSacDeZiEi9DNWfikP7IPvjYiJO1li7XdPC6TVe22qDNRrwoNBepB2SuFea20y7LMhE1f+9acq3zSfrTGaVzqHcjsnmE2QIrKr5sB995/OPCTusiCInj/7WE3kY51lRa+hB5WBePJ+qsxpyb9xIaVkDBypdLUqahsV17Rp7P1beQHXpjTNcWVLehalb7B296nVGE+vs4dAdvVpRsMCV3aYvA4PLRjCzcr7JoFeZrWetCD9wgfbzH03RblvrjH6WsNY4ZwIFJxHxmWK3LuUjZuchjT1A4LgxhCfb+N5JP0QhdpLvD5+DWPyGbNtdfq7jc9SZxwQFihhyq1xb/ARbrmhF5fEQ6tFvWl6LeWsU5v/RcH9U5iKo+KESYh+Vx+SIWgj+gb+2DjtNrcIZ38eSFPb8r4U1RMBszgAf40JwVa8kydvwunIO45YSS1vtFApVe2qMQ9yVc59y+26mFQBnMxcqnGdSs1LMRoHHUL2Jf4x8UweO+aIrUrOBeL2A8q7sIg1goBFrBm/QowMGVjUnoYxkG+TF42NueTSBBTqD6AVAmrAAIZxgO/qCgsqPGEqlCmt8+h6EbPRLOXDhm7/xwVM+6p94vTdcmzStsb6q4nIOL0oyWOVmkraGEvahtDhD35dtI4F+WcyOWJRv09nJiS2dYpA5WD4tarI0lFj6js866EOJpHZZ+XPIFAeua8zWrTygFJChG+91dbmeeuKywpvdWhb02vlRQx45djYB645Kof0Nx05y0DGj0H/0xN/6lyjKSSMSDuCO8UIecCsw2rQDossNO/tQq0jLHTRIBShgAl0EYyTwWShxfgWVkHqS73jIpZIjdYpHy0ykLq5oDlDDxqkfkyW4e5qogfb5oQx7CsjBncmUVI05VdMFUqLFg
 2jRn6Ah2
 9I6Zl1UvF6FH44eIgc/W/FkzHlXng9mcqnbxef9QbpTKxJSgzH2sxREG5/OD8xR0rzCtrXWXPnTai5vxzPcqJmR04Vci8dXz3Q9CghXZoXDNhVIrV9PzCHXRSAOuzePjtDX8v6oAYMMn+QPfkYY4olz3DQWyXir4RHR64kJonP/rkn2Tjp7Ng0uSJt/8QJ5AliRlBqg/3gau9oMkS2waM6MNly6ZC9CKTR494rsAW1CHNfUNs/oNU/1eTKrr7RclhxrBfNoCr1lXNPEAtjauBRyti3NFrOIb3idte+jD97+YJpkh1IBKt/G8dcH/nnIxoLum9KIO8ZL9I4H/gD+1U5npmR2+bsgA4C97R7Ihly5hue+plXGyYOZy9kBqdlg3bAcJS4ImgmjMxbVLL13UzCdiFHQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

zone->contiguous is read-mostly, but it currently shares a cacheline with
frequently updated compaction fields such as compact_cached_migrate_pfn[].
During concurrent compaction, isolate_migratepages() reads zone->contiguous
on every pageblock via pageblock_pfn_to_page(), hitting false sharing.

Move contiguous after pageset_batch into a read-mostly cacheline.  This
fills an existing 4-byte hole on 64-bit, keeping sizeof(struct zone)
unchanged.  Update Documentation/mm/physical_memory.rst to match.

On the same 2-socket Intel Xeon 6767P workload (mean of 3 cold boots)
compared against the previous patch:

  fault-huge Amean:  -6.9%
  System CPU:        -7.9%
  Elapsed time:      -6.6%

In perf cycles profile, isolate_migratepages() takes 21.1% of total cycles
before this patch.  This change cuts its cycle count by 16.2%.

Signed-off-by: Wangyang Guo <wangyang.guo@intel.com>
---
 Documentation/mm/physical_memory.rst | 6 +++---
 include/linux/mmzone.h               | 4 ++--
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/Documentation/mm/physical_memory.rst b/Documentation/mm/physical_memory.rst
index 2e67e8b23a99..bf2d15fce89a 100644
--- a/Documentation/mm/physical_memory.rst
+++ b/Documentation/mm/physical_memory.rst
@@ -445,6 +445,9 @@ General
   to decide if the Per-CPU Pagesets return pages to the buddy allocator in page
   free process.
 
+``contiguous``
+  Set to true when the zone is contiguous (in other words, no hole).
+
 ``pageblock_flags``
   The pointer to the flags for the pageblocks in the zone (see
   ``include/linux/pageblock-flags.h`` for flags list). The memory is allocated
@@ -591,9 +594,6 @@ Compaction control
   Set to true when compaction migration scanner and free scanner meet, which
   means the ``PB_compact_skip`` bits should be cleared.
 
-``contiguous``
-  Set to true when the zone is contiguous (in other words, no hole).
-
 Statistics
 ~~~~~~~~~~
 
diff --git a/include/linux/mmzone.h b/include/linux/mmzone.h
index 72ffb2959c4f..93b17948dd84 100644
--- a/include/linux/mmzone.h
+++ b/include/linux/mmzone.h
@@ -987,6 +987,8 @@ struct zone {
 	int pageset_high_max;
 	int pageset_batch;
 
+	bool contiguous;
+
 #ifndef CONFIG_SPARSEMEM
 	/*
 	 * Flags for a pageblock_nr_pages block. See pageblock-flags.h.
@@ -1161,8 +1163,6 @@ struct zone {
 	bool			compact_blockskip_flush;
 #endif
 
-	bool			contiguous;
-
 	CACHELINE_PADDING(_pad3_);
 	/* Zone statistics */
 	atomic_long_t		vm_stat[NR_VM_ZONE_STAT_ITEMS];
-- 
2.52.0


