Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DB798606A31F
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 02:16:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DeWnyz2J
Received: by kanga.kvack.org (Postfix)
	id ED7796B05B0; Sun,  6 Dec 2026 21:16:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E87C66B05B1; Sun,  6 Dec 2026 21:16:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D9D996B05B2; Sun,  6 Dec 2026 21:16:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id AFC146B05B0
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 21:16:00 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id B51B91C4306
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 02:15:56 +0000 (UTC)
X-FDA: 85515571512.05.472ABE5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf11.hostedemail.com (Postfix) with ESMTP id 03AA240008
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 02:15:54 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DeWnyz2J;
	spf=pass (imf11.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796609755;
	b=h/5DHROfd3qsWHUWCkwR+PZOWTPTW2Mqx6cNEoP12BLcWaninTGKivKyhwCysogoXGleF7
	XQUjLhli1rp9cUms+9mNpkzxEBCoFYPM6krF0Y38LmPetPRohIajFQimGMWNAsCGmE5ToN
	nhbo2rOVYdFsi1G2I/CNqsGmbCI2ib8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796609755;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=F3BulHRGU9MlIxELX29pgsDh0sUt/f3fCCKrXkyfjOg=;
	b=qpcgbMJhakC52OrD86NyixBimM7bX5RjXWvPD8ROqWKCrD9S9tlG/eGU3PwlFHr95GmHVb
	B7r57YWsXQZLHZUtIZDU1GIMzBumjCUuv5vkOCEwbe43lJJhT0M7hZ1jLW3PUPcPqPeAc2
	mlrpGybmzu6pg/yl55k1EXkKuaNh/1A=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DeWnyz2J;
	spf=pass (imf11.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 779FA4036A;
	Mon,  7 Dec 2026 02:15:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6A781F00A10;
	Mon,  7 Dec 2026 02:15:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796609753;
	bh=F3BulHRGU9MlIxELX29pgsDh0sUt/f3fCCKrXkyfjOg=;
	h=From:Date:Subject:To:Cc;
	b=DeWnyz2JEuFvJyZlX3e2uCINaCxIopRxFJyKd5KcA/GRC1L9gVwTh/9x40eAUoxzw
	 mxJys3jbqY5wZgHPOOLXxfNDoy0XPuFffiWNf2cVXUNp4O6nXqtHJ1hudbK2x0Tmvb
	 9Br4tbSdPh4sLki1tVTkE5lfj3mlPql9aNHBkzOhF3qjbyxhVqtEle6ucQIG03pp80
	 1sVTVDxwa6p6wt99NXaPnXrcf04fj71jvwQZvZ95wJKj/7eCMb2KnheIDSdr0mtCsD
	 zWMWC5YstAUE4E7LzsZqDMc3HqV0Es3qkSwKVs2i4vll+HYFcOflaPh45gbW9IV6qv
	 M/p3OjUUkwTUg==
From: "Harry Yoo (Meta)" <harry@kernel.org>
Date: Mon, 07 Dec 2026 02:15:45 +0000
Subject: [PATCH mm-hotfixes] mm: memcg: move nr_pages on reparenting even
 when MGLRU is turned off
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-mglru-reparent-fix-v1-1-b089a00a960b@kernel.org>
X-B4-Tracking: v=1; b=H4sIANAWFmsC/yWMywqDMBBFf0Vm3YEYGvv4ldKFj1ud0kSZxFIQ/
 91Yl+dezlkoQgWR7sVCiq9EGUOG8lRQO9ShB0uXmayxVWnNhX3/0ZkVU60IiV/yY3c2qG5d49z
 VUBYnRZ7/0Qd5z8OYDn4eZ5ybN9q0Z2ldN2IttoKDAAAA
X-Change-ID: 20261207-mglru-reparent-fix-540e69db5580
To: Andrew Morton <akpm@linux-foundation.org>, 
 Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, 
 Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Johannes Weiner <hannes@cmpxchg.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Muchun Song <muchun.song@linux.dev>, Harry Yoo <harry@kernel.org>
Cc: kernel-team@meta.com, linux-mm@kvack.org, cgroups@vger.kernel.org, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Rspam-User:
X-Rspamd-Queue-Id: 03AA240008
X-Rspamd-Server: rspam03
X-Stat-Signature: bm1oaen1xe8ziftwdfgbfj4gtgxjbjbu
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796609754-646038
X-HE-Meta: U2FsdGVkX19bMQAjmre2mZYuc76EOUy6p7UmChEq12JxGrov2R1KojFD2IT/R3IrH2xoBAGzHRDE7x2BDisd9zXe9VUlDpx/BZJ89si0nnLR7AocHgBAPG8LEiSi9KEblgiI6j+qz8rufEib752M6AP6G0q+KQMK+BK4kM/7UoGyDDy9SfMRkr1X5VIDEtCEaYKtgda7cCddeTHHnj2FlEVK6rx255GDAMfbRsR2a8yHgIa3lCujdlgMnSknF+W8EAvML0ytDOBXX59ghLDACFDxWP6mRW3AAwqPJI0Iv66NAuCoseM0Ks0tZLwPfAR9YolvjLqJ+R36cUe4z4WDHXvO0kJLjR4NpfUeB+LK6s1mmfXJKYEuq6Tyu2mL817c3oxvY42fe9psdcO3SRZkmE/i7ZE7gHcNRHoP1fpUscZGvDJm53y0FQREYWYSVPxHYurWC938lOTEqoNXdMtIERQKSWBQ4ysdttZCZiw/AZ7Vv16p5Gzq+Y6GYZckKyX1xSzAVCMer2uN4NvChqv1ha3wfn406B46bpvuWu7Kxf33uGH4xZCxa2rSTMKUzssOSA1L76at1Oh5yxU4V+5+FpfLhDZmjNu0B0v7E6nWU7DvUpcEx/p+KKCL0SQk8/Lasx5r2CxYPlj7uvLq6jVyKy23ufdIgzn2g1H8oAOQbKaUrLV73YBRaPqpecOTym2eoar/kuTSqXqvhiAb2vf/BDplvylNn8oSpZfu6TvZeGtBmvSD1L5GB/hpJtdjvHUHX+40UI7ed45DeHpchZ3fTs5s5lePw6JXvomC0B2MBnMm+l+HMLvzEnrd+hwLQy7i1PEwsP3hvYi7p010/eu9KZ0TcPtA9YYZjQwDO43+wj/YJG3hiH+8ZwUqVJSa5dYM5WmLqULEIZoJCK7eQ6wG2eF3JMEA9gDtDKuGftB9WQWa3i6QRuQAvP0tuej6FpOgiSfS4aTs11mDpte9J6J
 qjTgOcla
 mQMPmvdNe8ILhVp+iltl9L6UMO3DBCdUm5KBlBoOq6uz5p3aEB93E4h2poWrIfzl2vDOov0OwSoRZXOvg3DHJFEfcb077TLu/A5Dkep/jJPTe39ZHW0OWNOy9Oi9LpXqh/AAggDK4vHKadjp9ZKqeKgZ+mVZWu6VW3357awkgYN8svM3EBjZPox8GZmpWy+Vz6RbDx0PMPXKdpZICfPV6fUCYTtTrI2qhujisgeIZLvaj0SXVs0BuiQ+E/ExuuQAjmrzL40gIMybVH9qBgj7Co5fXS+3FXp9FuM/fK6DhdgQ8zybVk3YQM2a1J7JbU37HdN+nIqFYWh00BsbomI/Nw9KCyesRzqjNstYBTx2KpaOA2s8JPp4kh4D4qc2Dgql8kaYylCwFlAhLkK59o/gCIU5NmyIIeoOhhlFaR1+Vtf7QTFIlPuZ3JU6fPaiqCRQ9IwcE0JJ4BKFhD80ws+AlypfuDo0lYgr4YzFXlJt5cjFLlfp/GdELEmb25yq/z6T6wU0WzWSRwZsHYoE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a memcg is dying, commit de4660898b7a ("mm: mglru: fix stale batch
updates after memcg reparenting") made the MGLRU page table walker apply
its deltas to the first non-dying memcg to make sure they are not lost
on a child memcg whose memory might have been reparented already.

This implies that the parent of a dying memcg may have inconsistent
lrugen->nr_pages[] until the child is reparented. The deltas are applied
to the parent first, and then the child's folios and nr_pages[] are
moved to the parent at memcg offlining, so the stats become consistent
again.

However, if MGLRU is turned off after the deltas are applied to the
parent and before offlining the child memcg, nr_pages[] stay
inconsistent and will never recover. This also leads to inconsistent
Active/Inactive LRU statistics.

This shows up as a warning in lru_gen_exit_memcg() when freeing the
child (it triggers even when MGLRU is off) due to a non-zero value
in lrugen->nr_pages[]:

  WARNING: mm/vmscan.c:6223 at lru_gen_exit_memcg+0x2e3/0x3c0, CPU#2: kworker/2:0/32
  Workqueue: cgroup_free css_free_rwork_fn
  RIP: 0010:lru_gen_exit_memcg+0x2e3/0x3c0
  Call Trace:
   <TASK>
   mem_cgroup_css_free+0xc0/0x190
   css_free_rwork_fn+0x121/0xfa0
   process_one_work+0x98b/0x18b0
   worker_thread+0x4e6/0xdb0
   kthread+0x314/0x3f0
   ret_from_fork+0x5dc/0x770

Split __lru_gen_reparent_memcg() into __lru_gen_reparent_folios() and
__lru_gen_reparent_size(), and add lru_gen_reparent_size() to move only
the sizes. Call it during reparenting even when MGLRU is turned off at
runtime.

Fixes: de4660898b7a ("mm: mglru: fix stale batch updates after memcg reparenting")
Cc: stable@vger.kernel.org
Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
---
This was found while testing Kairui's MGLRU-FG v8 series. The series did
not introduce the problem but patch 7 made it much easier to reproduce
the problem as it exposes a new path (folio_mark_accessed()) to the race.
---
 include/linux/mmzone.h |  6 +++++
 mm/memcontrol.c        |  1 +
 mm/vmscan.c            | 68 +++++++++++++++++++++++++++++++++++---------------
 3 files changed, 55 insertions(+), 20 deletions(-)

diff --git a/include/linux/mmzone.h b/include/linux/mmzone.h
index 72ffb2959c4f..81d751ce2466 100644
--- a/include/linux/mmzone.h
+++ b/include/linux/mmzone.h
@@ -680,6 +680,7 @@ void lru_gen_release_memcg(struct mem_cgroup *memcg);
 void max_lru_gen_memcg(struct mem_cgroup *memcg, int nid);
 bool recheck_lru_gen_max_memcg(struct mem_cgroup *memcg, int nid);
 void lru_gen_reparent_memcg(struct mem_cgroup *memcg, struct mem_cgroup *parent, int nid);
+void lru_gen_reparent_size(struct mem_cgroup *memcg, struct mem_cgroup *parent, int nid);
 
 #else /* !CONFIG_LRU_GEN */
 
@@ -731,6 +732,11 @@ void lru_gen_reparent_memcg(struct mem_cgroup *memcg, struct mem_cgroup *parent,
 {
 }
 
+static inline
+void lru_gen_reparent_size(struct mem_cgroup *memcg, struct mem_cgroup *parent, int nid)
+{
+}
+
 #endif /* CONFIG_LRU_GEN */
 
 struct lru_cost {
diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index ec5acc3f8303..37cfb0620849 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -313,6 +313,7 @@ static void memcg_reparent_objcgs(struct mem_cgroup *memcg)
 			lru_gen_reparent_memcg(memcg, parent, nid);
 		} else {
 			lru_reparent_memcg(memcg, parent, nid);
+			lru_gen_reparent_size(memcg, parent, nid);
 		}
 
 		objcg = __memcg_reparent_objcgs(memcg, parent, nid);
diff --git a/mm/vmscan.c b/mm/vmscan.c
index a44cdbb30569..63bdf6900aff 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -4725,6 +4725,32 @@ void max_lru_gen_memcg(struct mem_cgroup *memcg, int nid)
 	}
 }
 
+static void __lru_gen_reparent_size(struct lruvec *child_lruvec, struct lruvec *parent_lruvec,
+				    int zone, int type)
+{
+	struct lru_gen_folio *child_lrugen, *parent_lrugen;
+	enum lru_list lru = type * LRU_INACTIVE_FILE;
+	int gen;
+
+	child_lrugen = &child_lruvec->lrugen;
+	parent_lrugen = &parent_lruvec->lrugen;
+
+	for (gen = 0; gen < MAX_NR_GENS; gen++) {
+		long nr_pages = child_lrugen->nr_pages[gen][type][zone];
+		int child_lru_active = lru_gen_is_active(child_lruvec, gen) ? LRU_ACTIVE : 0;
+		int parent_lru_active = lru_gen_is_active(parent_lruvec, gen) ? LRU_ACTIVE : 0;
+
+		WRITE_ONCE(child_lrugen->nr_pages[gen][type][zone], 0);
+		WRITE_ONCE(parent_lrugen->nr_pages[gen][type][zone],
+			   parent_lrugen->nr_pages[gen][type][zone] + nr_pages);
+
+		if (lru_gen_is_active(child_lruvec, gen) != lru_gen_is_active(parent_lruvec, gen)) {
+			__update_lru_size(child_lruvec, lru + child_lru_active, zone, -nr_pages);
+			__update_lru_size(parent_lruvec, lru + parent_lru_active, zone, nr_pages);
+		}
+	}
+}
+
 /*
  * Compared to traditional LRU, MGLRU faces the following challenges:
  *
@@ -4760,34 +4786,33 @@ void max_lru_gen_memcg(struct mem_cgroup *memcg, int nid)
  * were skipped, the folio would stay behind on a memcg that is about to be
  * freed. The parent has MAX_NR_GENS gens here, so every index is valid in it.
  */
-static void __lru_gen_reparent_memcg(struct lruvec *child_lruvec, struct lruvec *parent_lruvec,
-				     int zone, int type)
+static void __lru_gen_reparent_folios(struct lruvec *child_lruvec, struct lruvec *parent_lruvec,
+				      int zone, int type)
 {
 	struct lru_gen_folio *child_lrugen, *parent_lrugen;
-	enum lru_list lru = type * LRU_INACTIVE_FILE;
 	int gen;
 
 	child_lrugen = &child_lruvec->lrugen;
 	parent_lrugen = &parent_lruvec->lrugen;
 
-	for (gen = 0; gen < MAX_NR_GENS; gen++) {
-		long nr_pages = child_lrugen->nr_pages[gen][type][zone];
-		int child_lru_active = lru_gen_is_active(child_lruvec, gen) ? LRU_ACTIVE : 0;
-		int parent_lru_active = lru_gen_is_active(parent_lruvec, gen) ? LRU_ACTIVE : 0;
-
-		/* Assuming that child pages are colder than parent pages */
+	/* Assuming that child pages are colder than parent pages */
+	for (gen = 0; gen < MAX_NR_GENS; gen++)
 		list_splice_tail_init(&child_lrugen->folios[gen][type][zone],
 				      &parent_lrugen->folios[gen][type][zone]);
+}
 
-		WRITE_ONCE(child_lrugen->nr_pages[gen][type][zone], 0);
-		WRITE_ONCE(parent_lrugen->nr_pages[gen][type][zone],
-			   parent_lrugen->nr_pages[gen][type][zone] + nr_pages);
+void lru_gen_reparent_size(struct mem_cgroup *memcg, struct mem_cgroup *parent, int nid)
+{
+	struct lruvec *child_lruvec, *parent_lruvec;
+	int type, zid;
+	struct zone *zone;
 
-		if (lru_gen_is_active(child_lruvec, gen) != lru_gen_is_active(parent_lruvec, gen)) {
-			__update_lru_size(child_lruvec, lru + child_lru_active, zone, -nr_pages);
-			__update_lru_size(parent_lruvec, lru + parent_lru_active, zone, nr_pages);
-		}
-	}
+	child_lruvec = mem_cgroup_lruvec(memcg, NODE_DATA(nid));
+	parent_lruvec = mem_cgroup_lruvec(parent, NODE_DATA(nid));
+
+	for_each_managed_zone_pgdat(zone, NODE_DATA(nid), zid, MAX_NR_ZONES - 1)
+		for (type = 0; type < ANON_AND_FILE; type++)
+			__lru_gen_reparent_size(child_lruvec, parent_lruvec, zid, type);
 }
 
 void lru_gen_reparent_memcg(struct mem_cgroup *memcg, struct mem_cgroup *parent, int nid)
@@ -4800,9 +4825,12 @@ void lru_gen_reparent_memcg(struct mem_cgroup *memcg, struct mem_cgroup *parent,
 	child_lruvec = get_lruvec(memcg, nid);
 	parent_lruvec = get_lruvec(parent, nid);
 
-	for_each_managed_zone_pgdat(zone, NODE_DATA(nid), zid, MAX_NR_ZONES - 1)
-		for (type = 0; type < ANON_AND_FILE; type++)
-			__lru_gen_reparent_memcg(child_lruvec, parent_lruvec, zid, type);
+	for_each_managed_zone_pgdat(zone, NODE_DATA(nid), zid, MAX_NR_ZONES - 1) {
+		for (type = 0; type < ANON_AND_FILE; type++) {
+			__lru_gen_reparent_folios(child_lruvec, parent_lruvec, zid, type);
+			__lru_gen_reparent_size(child_lruvec, parent_lruvec, zid, type);
+		}
+	}
 
 	for_each_lru(lru) {
 		for_each_managed_zone_pgdat(zone, NODE_DATA(nid), zid, MAX_NR_ZONES - 1) {

---
base-commit: 1bf8555f485409fa2e71c110155a355c07664f94
change-id: 20261207-mglru-reparent-fix-540e69db5580

Best regards,
--  
Cheers,
Harry / Hyeonggon


