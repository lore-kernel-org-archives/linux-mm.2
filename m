Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A06F5606A32F
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 21:07:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=q57m0Dr5
Received: by kanga.kvack.org (Postfix)
	id 8EEAD6B05B1; Mon,  7 Dec 2026 16:07:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8C6C96B05B3; Mon,  7 Dec 2026 16:07:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7B4836B05D5; Mon,  7 Dec 2026 16:07:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 58FC36B05B1
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 16:07:34 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id E0653A0AA5
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:07:33 +0000 (UTC)
X-FDA: 85518423186.19.0FD4930
Received: from mta1.migadu.com (out-229.mta1.migadu.com [95.215.58.229])
	by imf23.hostedemail.com (Postfix) with ESMTP id B706A14000C
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:07:31 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=q57m0Dr5;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf23.hostedemail.com: domain of usama.arif@linux.dev designates 95.215.58.229 as permitted sender) smtp.mailfrom=usama.arif@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796677652;
	b=Dzp1ChZL1L23a6egmpuEyNZfRtc+4cRK4evGpfd+g9MrF0FbNkXp2fM0SV5yRdRZZT3HrS
	QnqUhecoSjQn3M4+YdNXJb5I48WcxpAwwY9BQ3ArEakC7hGsWCsAc7xRTbDaqN+gbL58j+
	PUnf03jxEbfJg4XMIRUxZowf+0p78Vs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796677652;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=aqOOGU5PLf0Zc5JnsinqCYlMUJv/dYoGaz8C5b09kds=;
	b=qxxbLNAofULGSBpSSWBMVc2iquZ34LXaOiCP75Q7dbVyOeOGYG8b/RZMjn9B31vT32hHSM
	8eJkAeq/9fInBiwV+ome8WTto3z+yntseS7gM1riB+hOJr1zyqdbf6n0spyQRY1QVYYvfa
	svgG5JTIaRvoHnS8DpwX6ssPqDD1o/g=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=q57m0Dr5;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf23.hostedemail.com: domain of usama.arif@linux.dev designates 95.215.58.229 as permitted sender) smtp.mailfrom=usama.arif@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=1hL1aKABrueHW8TDQSJ/i+1vjavt8xHKO4K3f1uV0Yk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796677649; v=1; x=1797282449;
 b=q57m0Dr5JY56o3N4UVIdxWg5engVqYr+2RYbSsofaLUiPLuY6gCyrk23D6HCZPDcTB3MBeW0
 XjL4EryCo1DMzH+hxWxae1/z9suQmMuOa+XxnShf4y29P3P4X0wYI5om3EiOOpRsFgkv9eqLSET
 t2yTOIwCZnOSCuMrWRCo4EhM=
X-Envelope-To: linux-mm@kvack.org
Received: by mta12.migadu.com with ESMTPS id f1425913bb0d5f74;
	Mon, 07 Dec 2026 21:07:27 +0000
X-Mizu-Trace-ID: f1425913bb0d5f74
X-Migadu-Flow: FLOW_OUT
From: Usama Arif <usama.arif@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>,
	chrisl@kernel.org,
	kasong@tencent.com,
	shikemeng@huaweicloud.com,
	nphamcs@gmail.com,
	baoquan.he@linux.dev,
	baohua@kernel.org,
	youngjun.park@lge.com,
	alex@ghiti.fr,
	hannes@cmpxchg.org,
	yosry@kernel.org,
	chengming.zhou@linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Cc: Usama Arif <usama.arif@linux.dev>
Subject: [PATCH] mm, swap: prefer nonfull clusters when zswap is enabled
Date: Mon,  7 Dec 2026 13:07:23 -0800
Message-ID: <20261207210723.703678-1-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: B706A14000C
X-Stat-Signature: nr45ocenf8gd697n9q154srbkr3bcxia
X-Rspam-User:
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796677651-875730
X-HE-Meta: U2FsdGVkX189OC0oYoiGoZPCbUVSOMK8K2JBBheHONAh2yNM6v7ki+nYJpNGpOhiqncHpf0zOy3xAqVOxUGUXGqMDrfPHqWl/kzxZHusWEHlcgFe863yusrFGTDNtlMAyAKx6R9aCy1MrgxLNbtvB2GWRIxZadnKUElqsjyrgvCVm7peJQ09z6ea8xr22fmKlNXKTYdU/qP1kNOphQWwloxvVmbk3pH+Vn+lAkOZoWuW4fDNLEm8CScQRnZEb5LvPuclY6WFdOQiNPtqywt0L9ckqWpmhN/qyzDXuU0yfV594+PPJSAgwixhCKDSG1Kjb/rVGYG7iNJUz3JRejeW5LxOUMKJ/eJ1gbk4b5eTwtbe1UUawqJLXr9Jx5bBNh6CG0iUJuGYmXkQHVdBSpZXz/kWMKMCF4HOftlGRAkRHQvTlhCifgfHR6AmhDOPNafCMSvsWc5X20CRwzAjITZ58syNeCamEokZOIZnUv4pq/lGFNiS9oINwLR98EA40FiINDxYInw3UuSH2nuqtknkK3kOpxjjL/ZyNIeSiw4DHPsE4rR95x+p5XUypvIedKOO7iGwxVPQ2AUP1HiSAHrQMScl6pIsBjR0pvmkYzvF4LZ83LwEjtsGpQZ9OgWrdHCnJxP26vmhUE9A2Fd0ONWtYAM6ngRK99qBDTceCi45WsUPYx/3jx9M15BBMW4MlTcn6w4G4YFfmQW6l6LlAhArgbQ0PQVxmgRR1QsHJC83IUFIhNI1NDdsle8myDcpl/cbSSWHDKPaCuU3amJSvgRavrFOz4A7COjPp0e1OOyB1FTaaMTf+viN7X4gY2B9/SroTUwN9AD9MSlntN8KWB8SsKe//guY/ep1yWmF7T8t8rvJKA544uZokj6j2JWBW6r4+aHeKqW/uUJ+0g4+P9NLbCRSVi4WfksUISk+y2OwW8pnD7EuL+Y8MRxhPvXYNnNeK8xKZOqxDo9QVy66T0F
 0wA20ZBp
 SzWSXdO/VQjtig/eOIsiRe63DGxsPyXgONjlL/wi8RadluQVbrqFldNkvzYBDhENBHLd9yTM0q2myHcyn6WGFngXLdha/M/90/XZFSr5V7nHMfIgdgenAih/XaHkWr2LA5vWPTGfgaOgCxuKDTA+SdhZpPU4ex53dcfNHwB40GTDGYbaCEr4MHxcw/DDAZJZ0gUyzKVUUilhFVoRiH4J9HN0v/836JpHdE/49OQCcKdFH52r4MK3LdFcqYJA2nb5qmnIYsMg/HBv3t4UWbGyCuSanqwmZTfZOxptfkDDpO3q2Pml/V8noeLZA1lzKyXd7pjP9yUjGfHCx+QmD7Bp96Y/Rhyzvd3RRzeL65G+bDl0XrfiRsXXf2rpdfZDDvOg55IQQFZ4wAOlmNqVNOxwpeIBJWvg75D8NPB9qOdfppWoOGS8cUQorkCsYSIS/iG4VmKpf
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 2ec6ad932675 ("mm, swap: only prefer nonfull clusters on
synchronous devices") made the allocator take free clusters before
nonfull ones on non-synchronous devices, so that the slots of a reclaim
batch are contiguous and their writes can be merged.

With zswap, swapout normally doesn't write to the device, so there is
nothing to merge. But slots still pin metadata: a cluster keeps its
swap and memcg tables until all 512 of its slots are free, and the
zswap xarray needs a node for every 64-slot range with an entry.
Preferring free clusters spreads long-lived entries across the device,
so the metadata grows with the device size rather than with the amount
of swapped memory.

On a Meta production host with a 256G swapfile behind zswap, replaying
two hours of swap slot allocations and frees with free-first populates
more than twice as many clusters as nonfull-first, ~180M of extra
metadata, and it is still taking fresh clusters at the end. Left
running, it would populate the whole swapfile, for 640M of swap tables
alone.

Let's treat zswap like a synchronous device and fill nonfull clusters
first when it is enabled. Discard devices keep spreading their writes.
The cost is that pages zswap still sends to the device, on a rejected
store or on writeback, may merge less well.

In a VM with a 768M swapfile and a mix of short- and long-lived swap
entries, free-first ends up with all 384 clusters populated; with this
patch, 129 are, against the 122 needed.

zswap_is_enabled() can change at runtime, so evaluate the policy once
per allocation attempt. Otherwise, a toggle between the two checks in
cluster_alloc_swap_entry() could skip the free list entirely.
---
 mm/swapfile.c | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index d59fa82208620a..76cae521135cee 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -1024,13 +1024,20 @@ static bool __swap_cluster_alloc_entries(struct swap_info_struct *si,
 
 /*
  * Prefer a new cluster over a nonfull one if the device needs discard, to
- * spread out the writes, or if it is not synchronous, to keep the slots
- * of a swapout batch contiguous so that its writes can be merged.
+ * spread out the writes, or if swapout writes directly to an asynchronous
+ * backing device, to keep the slots of a swapout batch contiguous so that its
+ * writes can be merged.  When zswap is enabled, swapout stores pages in memory
+ * rather than submitting contiguous device writes, so reuse nonfull clusters
+ * first to avoid fragmenting swap tables and zswap XArray nodes across the
+ * entire swapfile.
  */
 static bool swap_prefer_free_cluster(struct swap_info_struct *si)
 {
-	return (si->flags & SWP_PAGE_DISCARD) ||
-	       !(si->flags & SWP_SYNCHRONOUS_IO);
+	if (si->flags & SWP_PAGE_DISCARD)
+		return true;
+	if ((si->flags & SWP_SYNCHRONOUS_IO) || zswap_is_enabled())
+		return false;
+	return true;
 }
 
 /* Try use a new cluster for current CPU and allocate from it. */
@@ -1174,6 +1181,7 @@ static unsigned long cluster_alloc_swap_entry(struct swap_info_struct *si,
 	struct swap_cluster_info *ci;
 	unsigned int order = likely(folio) ? folio_order(folio) : 0;
 	unsigned int offset = SWAP_ENTRY_INVALID, found = SWAP_ENTRY_INVALID;
+	bool prefer_free;
 
 	/*
 	 * Swapfile is not block device so unable
@@ -1203,7 +1211,8 @@ static unsigned long cluster_alloc_swap_entry(struct swap_info_struct *si,
 	}
 
 new_cluster:
-	if (swap_prefer_free_cluster(si)) {
+	prefer_free = swap_prefer_free_cluster(si);
+	if (prefer_free) {
 		found = alloc_swap_scan_list(si, &si->free_clusters, folio, false);
 		if (found)
 			goto done;
@@ -1215,7 +1224,7 @@ static unsigned long cluster_alloc_swap_entry(struct swap_info_struct *si,
 			goto done;
 	}
 
-	if (!swap_prefer_free_cluster(si)) {
+	if (!prefer_free) {
 		found = alloc_swap_scan_list(si, &si->free_clusters, folio, false);
 		if (found)
 			goto done;
-- 
2.53.1-Meta


