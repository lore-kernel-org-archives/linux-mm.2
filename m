Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 572EA606A32F
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 11:14:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PXYmnkdQ
Received: by kanga.kvack.org (Postfix)
	id 315A46B00EF; Tue,  8 Dec 2026 06:14:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2C7AC6B05B0; Tue,  8 Dec 2026 06:14:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1DD806B05B1; Tue,  8 Dec 2026 06:14:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id DF1316B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:14:40 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id E3A10160BCF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 11:14:36 +0000 (UTC)
X-FDA: 85520557752.30.9101D4C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id 1DD8240011
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 11:14:34 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PXYmnkdQ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796728475;
	b=OCsdxILu5xzqh8+Rhtqka97EUlKyvvsnbsp98rVXNsNKMivFWSWyIuRZzR1kTjLQ9Lp/52
	bdEL6gMMkTqiuz50OCnqzdB5nIOwiaak+FH3jN87c2cwdZJYcDJubyapZMteQpE6d0SSA/
	pt3dJ7Qc20ZxYSpXTayI/gGoA/Uh5tU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796728475;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=DT56cJrOgORRALAx4k+sIPSJ3qUbS/5DYyQYlMBbZRQ=;
	b=LePw0PfmUr1AgnhvlogCb9BVI+4SKJQaVjgbizNRJs0pMi9lAELUqoZtfHQs7M2mm7xOzU
	cVCIHxnfUQLtCsWsrfDL1TA2OVQBBiykff8geiSAHxuGgl3sU6pxg1vw33idGvCAaQOUaE
	Wzg4E8Ch/nsEFHQ75NBc4qLO973Gviw=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PXYmnkdQ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 11F214062F;
	Tue,  8 Dec 2026 11:14:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30F711F00A07;
	Tue,  8 Dec 2026 11:14:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796728473;
	bh=DT56cJrOgORRALAx4k+sIPSJ3qUbS/5DYyQYlMBbZRQ=;
	h=From:Date:Subject:To:Cc;
	b=PXYmnkdQ0SI7SfpVAtpZFU0RoMDB8v+s8UYrwu5pIVd85EL/vgSYQLte4/32l+K2Q
	 R1zFtx3FWTnfD3Ce9uMUHJtykkeQvhug0ifFkMe3xCtSx/JpL0R3/F6cXqpR8yZhnB
	 0UmwXeKhdH931NMvGeN7Zu24GnbKigKCiSdhcWASZknm9K5KPCGdtWNUl6bQmEySbR
	 KdPwa85c1OGHra878fmM0C8sTcZ3Z4iROdD2JlOrV/rg7tregLWI+ZsVMf35tKD3C0
	 qQ9chKC78afkQIMDhGSyRGevLqiyaOcFpCZkhPAEqOUv5qYP76yPvaAN8Z/JLhDNhc
	 ozE4ctmyoQCBA==
From: "Harry Yoo (Meta)" <harry@kernel.org>
Date: Tue, 08 Dec 2026 11:14:27 +0000
Subject: [PATCH mm-hotfixes v3] mm: memcg: always move nr_pages on
 reparenting for all zones
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-mglru-reparent-fix-v3-1-d0de7818ba38@kernel.org>
X-B4-Tracking: v=1; b=H4sIAJLmF2sC/4WOyxKCMAxFf4Xp2jqhSimu/A/HRQsBqrwmBUaH4
 d8tZeVGlyfJPTcLc0gWHbtECyOcrbN95+F0iFhe665CbgvPTICQsYCUt1VDEyccNGE38tK+eHI
 GlFlhkkQB88GB0I+D9Mbaltf9uPN9X7rJPDAfN+12Xls39vQOL8xxCP1qm2MecwMq0wA6k2CuT
 6QOm2NPVWiYxX+H8A6tTJmCLJWR4suxrusHkfSp3BgBAAA=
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
 Chris Down <chris@chrisdown.name>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Stat-Signature: 9p95jb4dhb9if5m1my5fzcy5g8rtiunw
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 1DD8240011
X-HE-Tag: 1796728474-582229
X-HE-Meta: U2FsdGVkX19TKHC+q1rowOdat6D6WSxnmmI0OyCOo/o+n4nCil24lTo6Vr0aAybqVe2RyIKEdBpa9mgaNQ32Mt127YUtAuARamtMvH5Ne8XHnDVjSU21xtODKvaJEFUhgaVXGD8szuy2ZIJB7d0ptAmfGSafpUjjPPk8P5MKQ1jXTb4fbUDYGMp0VoasG9wul4iMhSSZp4mpt192MSOnSvGilctTyIb+cekuJqrv3yC6GoWsxHF7XIV9vT5auuHghx5J3v350GiCMmF8UQ6GmpgSwcIxkvrTqmq9u7TynkAP5NK0oB6zT8e/ynKw6PBUtPsb4szbNsuQt1qvyMLB5rlI8fvFmgWzqzGKFDN+ckewaWKDwCQjIn5pC0zawAHJHpmA54no2Pp9bxtJNtE+BEqaShJiD+p7I/y51Uf3m3XXeQE4MX/vpf2A1Un2770Fq3x8xvsLu34rT5YuoUXFJ53yA6Szzsj79XnWicl0vvXGmWjOM7RV5TPGuyo3KnR8TPDQY/dvpdFkHuesmXGWqpod/oZV1dzXOpUY9Fr8fPHvx2mEjs+KRrxz60D14b0z/esJGiuNPq5v3D3xD/s8a8k8Epzh+AnE9CKT91pjcd9681gUvmjMG1d5gwMv0o6XD1CKqT9VYUsLwPO0UKfmnBbT1gNhZA7BhWgZH006NQo+8KcSWijHgRoRM0YYqxPWwA6HjwhLiwXwr5wcvak9e7A0f0Q7z/P/qjV7evy7XxZCJPt+CUa2u68AulxmXyxWN1edpGkXIN0bEyxhbH5yw2maTqBVKDwkPtiTUmVXMrLH59+dc1yE4BNFH9slHFcH+RsYEd/oQwYroeDk7sTiKzwKRpjf1aJmEX0BmMd/QJsruQ/HJZauVEfQg2xL2YCAv0MUjSfz8zQUTorEe6D4khl9Hv1uZdrwLIG0HbeD5bKyBmCc2E76VhvltwuTPg3pkcWyzeib9X+BT5XwX4B
 En3UcHiL
 UMHZ3Xj9tqW4JrAIX4aQSdWM6FOQ4NBqI8cSDMA7UBo/Y2AY1vrcr4Jpi+onv9k9yfebhsLYyATxw2UCyYVBWa+eSd+r9ewtWRtYivQfnCpn/35s5TMyIcwJFVZ7KnwVBwTRVrtPLlitpkSnbjlW9z6c3fSKjl6dPjwXa9CtsNlE21XqATnHwnEgvT+ofIGJzYrcot2HmzMH9nWYu5ZCwlglpJhCmn/F/0Br1YhpmpM24Jgy4PhZ7CFaLit7TUHphJ/9wogOCDBMO/qcteh1RqFmSfwpFjfRMPEa2TE1qYLhRzJwuxEN/8S6p3fCDsRpmgruhio9x4YfrX33CxmcDK/1hKk31aU2eBTxciHMsHAFVr/v/0eCDpSkVr5q7wLep4HPrWzDi0n1MOYlibwbZonfPSI8f9Ta62aJNMAslLpRHWM4W05/MZdM+lMVHnLD4SX8AYjJ81deQ8zNWAP5oOjKI7EjVEAo7hZOZlu/ios/pudwyWxWnofUqiiHFOCffENFKhKgdWK/kdcFJvygTB1z0MHTs7ClATBWzuHAchSLx6V3YTlxmvBB962hY8TNQjP/1K9n+6sHroioIUnA4cNC+6XFWoZwhVIfN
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

Fix this by 1) calling lru_gen_reparent_memcg() even when MGLRU is
turned off, and by 2) walking all zones as pointed out by Sashiko [1].

When MGLRU is off, its folio lists are already empty and only
nr_pages[] and the active/inactive LRU stats are affected. This adds
a slight overhead in the reparenting path when MGLRU is
disabled at runtime. But let's fix the correctness problem and avoid
optimizing it prematurely with additional complexity.

Skip gens with zero nr_pages[] but only after splicing the list, as
it may still hold folios of another generation. Document that as well
as it is not immediately obvious.

Fixes: de4660898b7a ("mm: mglru: fix stale batch updates after memcg reparenting")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/linux-mm/sashiko-outbox-253315@kernel.org [1]
Reviewed-by: Qi Zheng <qi.zheng@linux.dev>
Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
---
This was found while testing Kairui's MGLRU-FG v8 series. The series did
not introduce the problem but patch 7 made it much easier to reproduce
the problem as it exposes a new path (folio_mark_accessed()) to the race.
---
Changes in v3:
- Call lru_gen_reparent_memcg() also when MGLRU is off instead of
  adding lru_gen_reparent_size() (Baoquan He, Qi Zheng).
  - Thanks for voting for a simpler fix! I'm now happy <3
  - And apologies for causing bit of noise at -rc6.
- Explain why the !nr_pages check comes after splicing the list (Qi Zheng)
- Drop tags from Chris Down and Kairui Song as the code has changed,
  and collect tag from Qi Zheng.
- Re-tested and confirmed the two cases described in the changelog
  are resolved.
- Link to v2: https://patch.msgid.link/20261207-mglru-reparent-fix-v2-1-a8bf706f8b62@kernel.org
---
 mm/memcontrol.c |  2 ++
 mm/vmscan.c     | 13 ++++++++++---
 2 files changed, 12 insertions(+), 3 deletions(-)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index ec5acc3f8303..5f067a8e7e42 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -313,6 +313,8 @@ static void memcg_reparent_objcgs(struct mem_cgroup *memcg)
 			lru_gen_reparent_memcg(memcg, parent, nid);
 		} else {
 			lru_reparent_memcg(memcg, parent, nid);
+			/* MGLRU may have left nr_pages[] behind */
+			lru_gen_reparent_memcg(memcg, parent, nid);
 		}
 
 		objcg = __memcg_reparent_objcgs(memcg, parent, nid);
diff --git a/mm/vmscan.c b/mm/vmscan.c
index a44cdbb30569..5fa48a903eed 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -4772,13 +4772,19 @@ static void __lru_gen_reparent_memcg(struct lruvec *child_lruvec, struct lruvec
 
 	for (gen = 0; gen < MAX_NR_GENS; gen++) {
 		long nr_pages = child_lrugen->nr_pages[gen][type][zone];
-		int child_lru_active = lru_gen_is_active(child_lruvec, gen) ? LRU_ACTIVE : 0;
-		int parent_lru_active = lru_gen_is_active(parent_lruvec, gen) ? LRU_ACTIVE : 0;
+		int child_lru_active, parent_lru_active;
 
 		/* Assuming that child pages are colder than parent pages */
 		list_splice_tail_init(&child_lrugen->folios[gen][type][zone],
 				      &parent_lrugen->folios[gen][type][zone]);
 
+		/* nr_pages can be 0 while the list holds folios of another gen */
+		if (!nr_pages)
+			continue;
+
+		child_lru_active = lru_gen_is_active(child_lruvec, gen) ? LRU_ACTIVE : 0;
+		parent_lru_active = lru_gen_is_active(parent_lruvec, gen) ? LRU_ACTIVE : 0;
+
 		WRITE_ONCE(child_lrugen->nr_pages[gen][type][zone], 0);
 		WRITE_ONCE(parent_lrugen->nr_pages[gen][type][zone],
 			   parent_lrugen->nr_pages[gen][type][zone] + nr_pages);
@@ -4800,7 +4806,8 @@ void lru_gen_reparent_memcg(struct mem_cgroup *memcg, struct mem_cgroup *parent,
 	child_lruvec = get_lruvec(memcg, nid);
 	parent_lruvec = get_lruvec(parent, nid);
 
-	for_each_managed_zone_pgdat(zone, NODE_DATA(nid), zid, MAX_NR_ZONES - 1)
+	/* Walk all zones as unmanaged zones may still have nonzero nr_pages[] */
+	for (zid = 0; zid < MAX_NR_ZONES; zid++)
 		for (type = 0; type < ANON_AND_FILE; type++)
 			__lru_gen_reparent_memcg(child_lruvec, parent_lruvec, zid, type);
 

---
base-commit: 1bf8555f485409fa2e71c110155a355c07664f94
change-id: 20261207-mglru-reparent-fix-540e69db5580

Best regards,
--  
Cheers,
Harry / Hyeonggon


