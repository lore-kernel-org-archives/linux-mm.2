Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 53F6D606A32F
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 21:07:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G4Rei0v2
Received: by kanga.kvack.org (Postfix)
	id 1EA536B05D5; Mon,  7 Dec 2026 16:07:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 19AB96B05D6; Mon,  7 Dec 2026 16:07:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 089436B05D7; Mon,  7 Dec 2026 16:07:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id D46E36B05D5
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 16:07:40 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 52D41A0A99
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:07:40 +0000 (UTC)
X-FDA: 85518423480.01.5AD6368
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf01.hostedemail.com (Postfix) with ESMTP id 8C5ED40008
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:07:38 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=G4Rei0v2;
	spf=pass (imf01.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796677658;
	b=UuWU0pZkm74tg/gSRgxxm28F8sL6yY7Vc4anCSUbZFvIvm0rhoIbXENNPjvpGXQEq1OBWb
	ndjuKi3Mc96Y3MAiGYvhtkkjoUfFcvTOn2CJZogD/EBMcVtf7GTvvjeGyWVT2qRn1vk5gA
	59ZPHd9HekEkhWz8LApKLlkBXASN5yQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796677658;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=/8PClVscEcwOGvsUCjZAxwTiWvq07uALA/YeQWfYP+o=;
	b=liAIY8O854zDtOXKj+PcT2vVy6WFNDVbUjtjRQHIaKR04tPHBPBl6O/+uCzzv/Wad989bE
	qcZAxHyvAD449/JGZVdVLg3p4TwEzl+4iatYU2rtWQr2vdwiEcfRksMinUOgSMSt4bauud
	ZkJSo9CfFbJe7LTF6QMPfafpw3N1Yi0=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=G4Rei0v2;
	spf=pass (imf01.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B253144431;
	Mon,  7 Dec 2026 21:07:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F198D1F00936;
	Mon,  7 Dec 2026 21:07:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677657;
	bh=/8PClVscEcwOGvsUCjZAxwTiWvq07uALA/YeQWfYP+o=;
	h=From:Date:Subject:To:Cc;
	b=G4Rei0v2YRQm9K3RvQLYbxScn8xNZhEcw47fMm0DBOOaXqlqoGT5UFcf7Felw3SnH
	 foEw9+co/V9sEwmCvOhY7za15kFnydSlFnGdBWzKiH2b9OhJYoEaObEQPCtflyvBxG
	 GjTvneiGfvz15tSWl/jKVF7pqtnGYJOEoS2XS11HDQX/65VUWccuU+KW1gijtmukhs
	 kbnvWmtHtD30lQMkTKTO2OmJgk659j0I9WMirw1uIV750nOi1AQeyRqSWoFgXBGlEC
	 3AkmOj/nGQblQgd6ZCkck+TKy4XgjTsG/BMgFx3dpgiTfyDw9wU+nb7LOcGVKabGEE
	 gBE4dp7wPl6BA==
From: "Harry Yoo (Meta)" <harry@kernel.org>
Date: Mon, 07 Dec 2026 21:07:25 +0000
Subject: [PATCH mm-hotfixes v2] mm: memcg: always move nr_pages on
 reparenting for all zones
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-mglru-reparent-fix-v2-1-a8bf706f8b62@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAwgF2sC/32OTQ6CMBCFr0Jmbc20EQRX3sOwaGGEKlAyLURDu
 LsF9i6/N+9nFvDEljzckgWYZuutGyKoUwJVq4eGhK0jg0KVSYVX0TcdT4Jp1ExDEE/7EekFKSt
 qk6Y5QgyOTFHeSx/Q96J14eDyOPrJvKgKW+1mb60Pjr/7C7PcQ//WZimkMJgXGlEXGZr7m3ig7
 uy4gXJd1x96XO871AAAAA==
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
 stable@vger.kernel.org, Chris Down <chris@chrisdown.name>
X-Mailer: b4 0.16.0
X-Rspam-User:
X-Rspamd-Queue-Id: 8C5ED40008
X-Rspamd-Server: rspam03
X-Stat-Signature: 8xk48bo984odcjn16szwh3fh7j3bqcm6
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796677658-288100
X-HE-Meta: U2FsdGVkX1+gp5QcUwxylRy4tK/3Zx+Z2KSoFjlkloUvcmml01dghfzBgXiq+egfUsDlO2610fk2N7KvWL47ucyXz+oGnkbTD25WHHUaXWl/9mNNr0SWFWtyVzC8xuBWLZrmOqabFeJvIO0p71DeN6x7vtZfUEyZdGC9h6Gr8F7h+7IOB+ljmOPPWTVTsB+TD+cj5qCCEVVDvWksDQW+Q6ZrbhCIpoUQe5r3MAaCqTLP60qIOUcGR3TdTBakZ81/nv53DtBWNe/eamoYjn2jLcIVFTJ0OGVxDQQe553Zf5eH8VX59500+coAcYoOpPTTxLLmU/iuXeCOn5qxHjA/eoB8yI/CyNcDrXT+kuLHDLwF6+9grXAe+LdtpFpFvaIdvj2hOkjXEbAfsNCQBgG61ofKk7KMe7eqrtF3CzP1Anw0hbIz/y74cILwJjCCKECmINz05BzL8TNlZxr5tOPsPiwE+su9f00zmOEYxm6BD1eB2vxNNmjNYEWn9Ya1HEmDInr9HXbZqoFM3+gCZlPxSIMs/Nx3xWj6SgiWrWJaX7sNmbxlgyDda3Of64ZgEG/XZ3tEoQpYI3a0KTysWXKAgyVrlY0fgUxyJhTDlJrjovM2Bqo1C3lJAbGWH0C3d1QbUSqRaEDxr+yHTt++odVdc3TX0shABAG46/Hv9p7vNX0mTQCaTNDTUPg4rG4Q4LWhrh49zcG24vhAtFGZTdLCMsjrw1ujfVZbzWTWsxYSB2Z8vS2K2Kvo0tSPSwSSUMTPmgRP63h7R2RjHSeQu2m7csN9bAr/zVh5jVne3yGBtkCWF+GGNyzOe2We1NWQ2p3+Hw0XWBhbZxPNti6Zb5UzNl/bj5sQlaeVB0mcrwTv2KWTMqAuFn08M+yjn7WacWhhh9u/w3am7Nq8pXd0dF7d0uBobR869uXDbRcO36l+UOMQnRii10JMU7jXAyel/lryB1u/nZsXG+Hcc6ifgeQ
 o2EcCTxr
 giuZF3VAX6AHSawe1mKNdYRSAgerApUy6IPM7TDC3+oba1zNrQIxtuOytEp/Plar/mLWYirv2xym5Ur6sn9ZugeruJyvh+WwxYbXj9c4LN3WQydCixEEBTFz7VkBeYMA9cQo4XcnqAN5nXXHeWKD3swFeStK92d3Aq7GehcOtonQjkWtsNyl/XenHWYwHk6sUcTw0kWAAB64t3eHmuzRF+eYEcRToMwbIuuJp+x0Q40WFy9Sa8w0OEn4LuuLgKe8IoGlQdvtyh2vmpIGP/r62rCQVz7I1MdULy/w+nC28Ba4xBpuSKLyYu+iKaG9LHli2mmQwBF9MB2uRhABSEWqT9PQmMi0PssfYCd+vr8aBTp38/Fz5NpWRZKrzlNFa4Lbftlw58fLAGWxRCkXXkBUZejtrsQ0bJXiyYXtSmhZiGqpIOWN1aOWTdidPdNbvhpEK4dLSAHDZiJiwL6gnpTzHaPhGNO+HcZ1i7ZhAPP9gJQVcYHYQcok5tuirI//3qSOz3I/W5+NgAAUIG1nylFdXbQuoGWIxG8YRrAyue248km173ssA9GjzY4rlSPT0/SKDndWsuZqzusad4Esuv2qbEhQ65F3uNOcznkz59r4COSFp082Xt9eAF2kpuJOOE3msXX7gHZzhpgUx4x5O6DW/JLsdzH1ucwfySOmpz0RmXuC3mjav2WeyBLcn0AUid4EGJqIK7iYwV1oKo942dOKQPxZBJf1BhF1t4atF1AnVziCOFFo1ditmpUCHtlCj82VrnKUPm8oPHLPu5lFdoWfWawdlTwmLZs7gMFgl2a1jS1IqJU9pr4CreGJLvFuOaJZyeByxLG4QVfu7Mwr0tnP6B5oRo/qc2rKiRmvYajgQO8us+97RIj8WWNEgMmHJvf7EqGzNc0WGtRw/nqhdYW5QxsbStSaMZso8LWDuageCVPekQYKd4EzcEisb191qHB8O9wv6FGyy9+4KK8QR2MffcNmftAxo
 7iIrxkRU
 WsOueS6HGiAzwoTGej64rN5SSdXfK735RXvFng9FTFL+UsUDwsE0lw==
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

However, if either 1) MGLRU is turned off or 2) all memory of a zone is
offlined while the child memcg waits for offlining with its deltas
already applied to the parent, nr_pages[] stay inconsistent and will
never recover. This also leads to inconsistent Active/Inactive LRU stats.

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
the sizes. Move nr_pages[] during reparenting even when MGLRU is turned
off at runtime.

As pointed out by Sashiko [1], walk all zones (not just managed ones)
during reparenting. This means __lru_gen_reparent_folios() will now go
through all zones, but the reparenting path should not be frequent
enough for that to matter in practice.

Fixes: de4660898b7a ("mm: mglru: fix stale batch updates after memcg reparenting")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/linux-mm/sashiko-outbox-253315@kernel.org [1]
Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
Acked-by: Kairui Song <kasong@tencent.com>
Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
---
This was found while testing Kairui's MGLRU-FG v8 series. The series did
not introduce the problem but patch 7 made it much easier to reproduce
the problem as it exposes a new path (folio_mark_accessed()) to the race.
---
Changes in v2:
- Skip gens with zero nr_pages in __lru_gen_reparent_size() (Qi Zheng)
- Walk all zones instead of managed ones only when moving nr_pages[] (Sashiko)
  - I was able to reproduce the issue (quite artificially by inserting
    delays) without disabling MGLRU and confirmed it's fixed by this patch.
- Collect tags (Chris Down, Kairui Song)
- Link to v1: https://patch.msgid.link/20261207-mglru-reparent-fix-v1-1-b089a00a960b@kernel.org

To: David Hildenbrand <david@kernel.org>
To: "Liam R. Howlett" <liam@infradead.org>
To: Vlastimil Babka <vbabka@kernel.org>
To: Mike Rapoport <rppt@kernel.org>
To: Michal Hocko <mhocko@suse.com>
To: Andrew Morton <akpm@linux-foundation.org>
To: Kairui Song <kasong@tencent.com>
To: Barry Song <baohua@kernel.org>
To: Qi Zheng <qi.zheng@linux.dev>
To: Shakeel Butt <shakeel.butt@linux.dev>
To: Axel Rasmussen <axelrasmussen@google.com>
To: Yuanchu Xie <yuanchu@google.com>
To: Wei Xu <weixugc@google.com>
To: Baoquan He <baoquan.he@linux.dev>
To: Baolin Wang <baolin.wang@linux.alibaba.com>
To: Johannes Weiner <hannes@cmpxchg.org>
To: Roman Gushchin <roman.gushchin@linux.dev>
To: Muchun Song <muchun.song@linux.dev>
To: Harry Yoo <harry@kernel.org>
Cc: kernel-team@meta.com
Cc: linux-mm@kvack.org
Cc: cgroups@vger.kernel.org
---
 include/linux/mmzone.h |  6 ++++
 mm/memcontrol.c        |  1 +
 mm/vmscan.c            | 74 ++++++++++++++++++++++++++++++++++++--------------
 3 files changed, 61 insertions(+), 20 deletions(-)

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
index a44cdbb30569..d7633c633578 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -4725,6 +4725,37 @@ void max_lru_gen_memcg(struct mem_cgroup *memcg, int nid)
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
+		int child_lru_active, parent_lru_active;
+
+		if (!nr_pages)
+			continue;
+
+		child_lru_active = lru_gen_is_active(child_lruvec, gen) ? LRU_ACTIVE : 0;
+		parent_lru_active = lru_gen_is_active(parent_lruvec, gen) ? LRU_ACTIVE : 0;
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
@@ -4760,34 +4791,33 @@ void max_lru_gen_memcg(struct mem_cgroup *memcg, int nid)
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
 
-		if (lru_gen_is_active(child_lruvec, gen) != lru_gen_is_active(parent_lruvec, gen)) {
-			__update_lru_size(child_lruvec, lru + child_lru_active, zone, -nr_pages);
-			__update_lru_size(parent_lruvec, lru + parent_lru_active, zone, nr_pages);
-		}
-	}
+	child_lruvec = mem_cgroup_lruvec(memcg, NODE_DATA(nid));
+	parent_lruvec = mem_cgroup_lruvec(parent, NODE_DATA(nid));
+
+	/* Walk all zones as offlined zones may still have nonzero nr_pages[] */
+	for (zid = 0; zid < MAX_NR_ZONES; zid++)
+		for (type = 0; type < ANON_AND_FILE; type++)
+			__lru_gen_reparent_size(child_lruvec, parent_lruvec, zid, type);
 }
 
 void lru_gen_reparent_memcg(struct mem_cgroup *memcg, struct mem_cgroup *parent, int nid)
@@ -4800,9 +4830,13 @@ void lru_gen_reparent_memcg(struct mem_cgroup *memcg, struct mem_cgroup *parent,
 	child_lruvec = get_lruvec(memcg, nid);
 	parent_lruvec = get_lruvec(parent, nid);
 
-	for_each_managed_zone_pgdat(zone, NODE_DATA(nid), zid, MAX_NR_ZONES - 1)
-		for (type = 0; type < ANON_AND_FILE; type++)
-			__lru_gen_reparent_memcg(child_lruvec, parent_lruvec, zid, type);
+	/* Walk all zones as offlined zones may still have nonzero nr_pages[] */
+	for (zid = 0; zid < MAX_NR_ZONES; zid++) {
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


