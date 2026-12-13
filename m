Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 989F3606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 22:37:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Top41Ohb
Received: by kanga.kvack.org (Postfix)
	id 875306B00EF; Sun, 13 Dec 2026 17:37:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 824D16B05B1; Sun, 13 Dec 2026 17:37:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6EE7C6B05B2; Sun, 13 Dec 2026 17:37:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 3634F6B00EF
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 17:37:17 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id E54B4401BC
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 22:37:13 +0000 (UTC)
X-FDA: 85540421946.05.4F83303
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id DABCBA0011
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 22:37:11 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Top41Ohb;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797201432;
	b=rWSMFoCD9I3MQ3c0WLeOR7laeIYkLZuW/AYAno5Z0ilfoRAYDaFptcx/JOUvLcNp2sN173
	ofjYfRHIlvjq3Ygkc65PgX5ouZdRHFHMrU+6KDGrF21ohU7CZ2CoW7ziAOBNztnlcODVr/
	iW6vI+2a15DQUuq7dDLMP+OshF8ciBM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797201432;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=CEPTRj2NLZuIcrEJ3kk10YEUXEDuUpLSMTgFSBXaVsw=;
	b=tKgNtEMebEcdApIoEuATMFTvEK+gwmE4hwiPDf6Q9t7S1MBgQuEbHsBLdHdBiNtkHDc3O0
	rLKHNyJ/Ntm9fJ4RyCDAu3hKP8WD2lgWV7yzieduwM0X0GDvYsq9XiQtrQ/DsaSBWtoZe3
	EjqVmRY7F1X6hCyoMJQ3Wx+07TiJGkU=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Top41Ohb;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 09C2E4059A;
	Sun, 13 Dec 2026 22:37:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD7851F0156B;
	Sun, 13 Dec 2026 22:37:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797201430;
	bh=CEPTRj2NLZuIcrEJ3kk10YEUXEDuUpLSMTgFSBXaVsw=;
	h=From:To:Cc:Subject:Date;
	b=Top41OhbYi+7Apj4+7CU3a7UN7CrFapaWX/mFbrU5/7IJd/gtDSAux+NZxzn6D928
	 bAtlFLZwwe9mmvLrTFuZUuMDzkRLcjYrjfEd7RHVtDdmOXEh+LlbgoyfZ3SMhVcFx3
	 96eaJNLpK0V6YZAsJeSJrjjUHKJWh7gsIa5ScvMi07Ns8umMkVdQ6hTPdJXRcUBn4B
	 cO6psQDv0FXdTG8XF3sfMtFN0nXiNr1+L8MjexhW9QzYbU8ZtAFMVB7GwIHGzgKdaN
	 gN8UkcFo/lNYoKnzVdrwtFgIiIfmu9T2HS0FWvVdGPNAapDv++RuAqosM5sY6OeFfL
	 UVpe3FkO5kpig==
From: "Barry Song (Xiaomi)" <baohua@kernel.org>
To: akpm@linux-foundation.org,
	david@kernel.org,
	kasong@tencent.com
Cc: axelrasmussen@google.com,
	baohua@kernel.org,
	baolin.wang@linux.alibaba.com,
	baoquan.he@linux.dev,
	hannes@cmpxchg.org,
	harry@kernel.org,
	liam@infradead.org,
	linux-mm@kvack.org,
	mason@kernel.org,
	mhocko@suse.com,
	mkoutny@suse.com,
	muchun.song@linux.dev,
	qi.zheng@linux.dev,
	roman.gushchin@linux.dev,
	rppt@kernel.org,
	shakeel.butt@linux.dev,
	tj@kernel.org,
	vbabka@kernel.org,
	weixugc@google.com,
	yuanchu@google.com,
	ridong.chen@linux.dev,
	kunwu.chan@gmail.com
Subject: [PATCH v2] mm/mglru: reparent without aging the parent memcg
Date: Mon, 14 Dec 2026 06:36:58 +0800
Message-Id: <20261213223658.36553-1-baohua@kernel.org>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: mhe76ozwqx5mdqmdk491p69psyugcij1
X-Spam-Status: No, score=-24.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: DABCBA0011
X-HE-Tag: 1797201431-957905
X-HE-Meta: U2FsdGVkX1/r+CdgkoPM8qDpU67oZgS4gyfyDAdlIpqT/n+wKU/1gAtaoB/Hwatvll8bC7VpMadyoAeYAg1EJ5ptqc2fpGjSfzwyg/Y/RtuKDLhbYLw/S0R6DS39qiL2G/wGD5cnErR2lil1F7G93PJ1Te7oih2gSunnJEQGhJLcjcZMhoOOd60gnSQZDrojZ7d5QvHJ59CFaUQBUnBbyhbQtyFCh/LkntHymUyRGJ76dukTKfOLJbxR7lawQZ55GYDwaGcQpuTKJFSVDWQf4u1PYLV6OTcppQc50lRyIb/g3lyVoSlrR4exXSK4f6xBfWjCxMuAW7dqnGnD0qZMmtKo2gHWUUoKzik7lJGBSpJcH8lcPRm+wgMbo8CGu74SL5oO0OprWHJDVDwOerFvgR5TsiXF/5eBg4akqZUHNFA9yqydZz/K2dJ6Vx0vHCioxvXrogC2//rZKzlz9wc08FaKo5X3n+l315hitCwSOWiZsk9v3nTXkKDPqPIKOjTn2V8DVhg9Y9CYSt1WsM3ciPnEu5MRf2ngCE6d4UtcyhC9oN3ow84pLTz4InoCSWM/ZrRYxYKJpPW2rAp7BX2QptV1jYRUg+YF+0+75U+g+fBo6TQGgdpA9bAjZvLvmzbDYl0oBcI39fJ8wL/qtHpbQlsHoEfmMkaCHgF/j6Cmy7r1bqBloumIL1uelkBl0mqkL+GMaj/8t4zUCHaSO/tQ5QPrKUhRe9epHblh7SDXz5OimwZPCOtGuxBgGDKv4D5CTQaIa0KCfNIGAAJ1T5mH3mesAESHE6Vs30YACB8ILtfpW7baCb/sqMxlMiCXZAsHHvajwmcHxWOGHOPEHrAPAXpmPX7ThTX8xYuU5NfJBpYoXvmN9efcpaVmEPUZhYfZwig4+B57dBWLMDz1DixAahGBSML+pRDSIaEHgD0BZ65wMSpyVX0GXVHurU54hY+WjawMgfpPqGikWDAiSh/
 0ESJuhbU
 d7rVMCzV7Gx8UdGpxwCy5oL6xLRztiK11Hp2FYV96Sp8Wb+nVV5Wef6jpOqu/7d/75wz+EcBIMEwRtrSoxch0EdkFknARf8cKInNDLEOe1kMSn4/PB4h4ndNboGrv4NlWlvgAyy+0bQK4tP8OwqleWtsNarl/xQVyLBoosPe2C8PW9kbPz5NxhsZNK9klV5Nmvt8uNOdzsVEvC5AQlHso4tLc4aQU0BU4hRpvnOyirHSn+wHa7Ye5GB2GSlK82ruPfOEzeLU8YrLg8Y58NSJBLta4SW1eXOJ7FLGvRIoElM5MmwLguPcycaXBA56w/Pm6FBMRTmpkSycY+cUplsymlJ8EzcH27t2mwMDpDAKIuIV+UInXVA23148ZpQCk1YE0eGU3Yjo8JYN6lDW5Rne3Xftqki66N4R9JcknbztxxEPeR5dQ+3D28ZwTsCey6QK9oQk72tWQcCLJvltiu/G/OhzeuhFS2OMNKH6uA57UxmsEJj3gF7OL/nOe444+4ygkI/ej5wLLEI/uAw7E6Eq2r4jDXFJ9NtQrSNZ+eCyDYuMd8XPg0wk9B0XKlrbfOibl95ZrrRlD3/zwQCH4e7iikPMkJQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chris Mason <mason@kernel.org>

With MGLRU, steady reclaim from a parent memcg can livelock the
offlining of a child and stall other cgroup operations behind
cgroup_mutex.

Reparenting splices each list of the child onto the same gen of the
parent, so the parent needs MAX_NR_GENS generations.
memcg_reparent_objcgs() runs under cgroup_mutex, ages the parent before
it takes the lru_locks, and starts over if the parent has fewer
generations once they are held. Nothing bounds that, and the aging
itself lets evict_folios() drop empty old generations again:

    memcg_reparent_objcgs()             evict_folios()
    =======================             ==============
    retry:
    max_lru_gen_memcg(parent)
      nr_gens == MAX_NR_GENS
                                        lruvec_lock_irq(parent)
                                        try_to_inc_min_seq()
                                          nr_gens < MAX_NR_GENS
                                        lruvec_unlock_irq(parent)
    reparent_locks()
    recheck_lru_gen_max_memcg(parent)
      fails
    reparent_unlocks()
    goto retry

With commit 9436a736a148 ("mm: mglru: splice all generations when
reparenting a memcg"), all generations are spliced regardless of
min_seq and max_seq. In addition, lruvec_evictable_size() now accounts
for all generations [1].

There is therefore no need to force the parent to have MAX_NR_GENS
generations before reparenting.

Although some reparented folios may initially reside outside the
parent's [min_seq, max_seq] range, they are still accounted for as
evictable pages and will become eligible for reclaim as subsequent
aging advances max_seq.

Remove the forced aging and the associated retry loop. lru_gen_seq_show()
may occasionally fail to reflect folios outside [min_seq, max_seq],
but this is a pre-existing issue with reparenting. There is no need
for debugfs to always reflect the instantaneous state of the LRU
generations, as aging is inherently dynamic.

Adjust lru_gen_imbalanced() to also account for folios reparented
into generations beyond max_seq. This allows aging to correct the
hotness of reparented folios when necessary and avoids potentially
undercounting folios in the parent memcg after reparenting.

With the help of ChatGPT, Barry developed a stress test [2] that
creates a three-level memcg hierarchy (a -> b -> c). Each memcg
is populated with both anonymous and file-backed folios and is
subject to a memory limit.

~/reparent # ./reparent 10000
MGLRU memcg reparent stress test
Root: /sys/fs/cgroup/mglru-reparent-76
Loops: 10000
Anon per worker: 8 MB
File per worker: 8 MB
Memory limit per memcg: 10 MB

Iteration 1:
  a: current=10004 KB, swap=23744 KB, anon=832 KB, file=8208 KB
  b: current=9640 KB, swap=15620 KB, anon=764 KB, file=8196 KB
  c: current=9084 KB, swap=7700 KB, anon=492 KB, file=8192 KB
  Reparenting c -> b ...
  Reparenting b -> a ...
  c -> b: 13.608 ms, b -> a: 4.758 ms, a -> root: 4.564 ms
  pgscan_anon:  7059
  pgscan_file:  8431
  pgsteal_anon: 6052
  pgsteal_file: 4475
  Max latency: 13.608 / 4.758 / 4.564 ms
...

The test repeatedly exercises multi-level memcg reparenting under
concurrent reclaim. No issues have been observed after running
many iterations.

[1] https://lore.kernel.org/linux-mm/20261129143759.96221-2-baohua@kernel.org/
[2] https://github.com/21cnbao/mglru_testcases/blob/main/reparent.c

Fixes: f1cf8d2f36dc ("mm: memcontrol: eliminate the problem of dying memory cgroup for LRU folios")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Co-developed-by: Barry Song (Xiaomi) <baohua@kernel.org>
Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
---
v1 -> v2:
- Adjust lru_gen_imbalanced() to facilitate aging after reparenting
- Drop an outdated comment as pointed out by Sashiko
v1 link:
https://lore.kernel.org/all/20261213002133.71858-1-baohua@kernel.org/ 

The patch was originally proposed by Chris and passed on to Kairui
and Barry by David. Barry then reworked the patch based on recent
MGLRU changes in mm-new:
- Drop the requirement for the parent to have MAX_NR_GENS generations
  instead of moving min_seq backwards as in Chris's original patch.
- Update the commit message accordingly.
- Develop a stress test with the help of ChatGPT to exercise
  repeated multi-level memcg reparenting under concurrent reclaim.
  The test creates a three-level memcg hierarchy (a -> b -> c),
  with both anonymous and file-backed folios in each memcg and
  memory limits imposed at all three levels.

 include/linux/mmzone.h | 11 -----
 mm/memcontrol.c        |  9 -----
 mm/vmscan.c            | 91 +++++++-----------------------------------
 3 files changed, 14 insertions(+), 97 deletions(-)

diff --git a/include/linux/mmzone.h b/include/linux/mmzone.h
index 3ce98bb398da..e78a95096e1d 100644
--- a/include/linux/mmzone.h
+++ b/include/linux/mmzone.h
@@ -733,8 +733,6 @@ void lru_gen_init_memcg(struct mem_cgroup *memcg);
 void lru_gen_exit_memcg(struct mem_cgroup *memcg);
 void lru_gen_online_memcg(struct mem_cgroup *memcg);
 void lru_gen_release_memcg(struct mem_cgroup *memcg);
-void max_lru_gen_memcg(struct mem_cgroup *memcg, int nid);
-bool recheck_lru_gen_max_memcg(struct mem_cgroup *memcg, int nid);
 void lru_gen_reparent_memcg(struct mem_cgroup *memcg, struct mem_cgroup *parent, int nid);
 
 #else /* !CONFIG_LRU_GEN */
@@ -769,15 +767,6 @@ static inline void lru_gen_release_memcg(struct mem_cgroup *memcg)
 {
 }
 
-static inline void max_lru_gen_memcg(struct mem_cgroup *memcg, int nid)
-{
-}
-
-static inline bool recheck_lru_gen_max_memcg(struct mem_cgroup *memcg, int nid)
-{
-	return true;
-}
-
 static inline
 void lru_gen_reparent_memcg(struct mem_cgroup *memcg, struct mem_cgroup *parent, int nid)
 {
diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 3db9a0084198..1b740f7c7b89 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -297,18 +297,9 @@ static void memcg_reparent_objcgs(struct mem_cgroup *memcg)
 	int nid;
 
 	for_each_node(nid) {
-retry:
-		if (lru_gen_enabled())
-			max_lru_gen_memcg(parent, nid);
-
 		reparent_locks(memcg, parent, nid);
 
 		if (lru_gen_enabled()) {
-			if (!recheck_lru_gen_max_memcg(parent, nid)) {
-				reparent_unlocks(memcg, parent, nid);
-				cond_resched();
-				goto retry;
-			}
 			lru_gen_reparent_memcg(memcg, parent, nid);
 		} else {
 			lru_reparent_memcg(memcg, parent, nid);
diff --git a/mm/vmscan.c b/mm/vmscan.c
index 73ec56bdc4eb..78495ace6d74 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -4862,68 +4862,6 @@ void lru_gen_release_memcg(struct mem_cgroup *memcg)
 	}
 }
 
-bool recheck_lru_gen_max_memcg(struct mem_cgroup *memcg, int nid)
-{
-	struct lruvec *lruvec = mem_cgroup_lruvec(memcg, NODE_DATA(nid));
-	int type;
-
-	for (type = 0; type < ANON_AND_FILE; type++) {
-		if (get_nr_gens(lruvec, type) != MAX_NR_GENS)
-			return false;
-	}
-
-	return true;
-}
-
-static void try_to_inc_max_seq_nowalk(struct mem_cgroup *memcg,
-				      struct lruvec *lruvec)
-{
-	struct lru_gen_mm_list *mm_list = get_mm_list(memcg);
-	struct lru_gen_mm_state *mm_state = get_mm_state(lruvec);
-	int swappiness = mem_cgroup_swappiness(memcg);
-	DEFINE_MAX_SEQ(lruvec);
-	bool success = false;
-
-	/*
-	 * We are not iterating the mm_list here, updating mm_state->seq is just
-	 * to make mm walkers work properly.
-	 */
-	if (mm_state) {
-		spin_lock(&mm_list->lock);
-		VM_WARN_ON_ONCE(mm_state->seq + 1 < max_seq);
-		if (max_seq > mm_state->seq) {
-			mm_state->head = NULL;
-			mm_state->tail = NULL;
-			WRITE_ONCE(mm_state->seq, mm_state->seq + 1);
-			success = true;
-		}
-		spin_unlock(&mm_list->lock);
-	} else {
-		success = true;
-	}
-
-	if (success)
-		inc_max_seq(lruvec, max_seq, swappiness);
-}
-
-/*
- * We need to ensure that the folios of child memcg can be reparented to the
- * same gen of the parent memcg, so the gens of the parent memcg needed be
- * incremented to the MAX_NR_GENS before reparenting.
- */
-void max_lru_gen_memcg(struct mem_cgroup *memcg, int nid)
-{
-	struct lruvec *lruvec = mem_cgroup_lruvec(memcg, NODE_DATA(nid));
-	int type;
-
-	for (type = 0; type < ANON_AND_FILE; type++) {
-		while (get_nr_gens(lruvec, type) < MAX_NR_GENS) {
-			try_to_inc_max_seq_nowalk(memcg, lruvec);
-			cond_resched();
-		}
-	}
-}
-
 /*
  * Compared to traditional LRU, MGLRU faces the following challenges:
  *
@@ -4949,15 +4887,9 @@ void max_lru_gen_memcg(struct mem_cgroup *memcg, int nid)
  * during reparenting.
  *
  * The same generation has different meanings in the parent and child memcg,
- * so this compromise method will cause the LRU inversion problem. But as the
- * system runs, this problem will be fixed automatically.
- *
- * Move all MAX_NR_GENS lists, not only the gens from min_seq to max_seq.
- * An earlier reparenting can leave a folio whose gen is older than the list
- * it is on. Once min_seq passes that gen, sort_folio() puts the folio on the
- * list for max_seq + 1, where it stays until the next aging. If that list
- * were skipped, the folio would stay behind on a memcg that is about to be
- * freed. The parent has MAX_NR_GENS gens here, so every index is valid in it.
+ * so this compromise method will cause the LRU inversion problem. Subsequent
+ * aging and reclaim will gradually correct this. For the same reason, move
+ * all MAX_NR_GENS lists regardless of the [min_seq, max_seq] range.
  */
 static void __lru_gen_reparent_memcg(struct lruvec *child_lruvec, struct lruvec *parent_lruvec,
 				     int zone, int type)
@@ -5454,13 +5386,18 @@ static bool lru_gen_imbalanced(struct lruvec *lruvec, struct scan_control *sc,
 		swappiness = MAX_SWAPPINESS + 1;
 
 	for_each_evictable_type(type, swappiness) {
-		unsigned long seq;
+		unsigned long seq = min_seq[type], end = seq + MAX_NR_GENS;
+
+		/* Reparenting may leave folios in generations beyond max_seq */
+		for (; seq < end; seq++) {
+			long size = lruvec_gen_size(lrugen, type, seq,
+					sc->reclaim_idx + 1);
 
-		youngest += lruvec_gen_size(lrugen, type, max_seq,
-					    sc->reclaim_idx + 1);
-		for (seq = min_seq[type]; seq < max_seq; seq++)
-			old += lruvec_gen_size(lrugen, type, seq,
-					       sc->reclaim_idx + 1);
+			if (seq < max_seq)
+				old += size;
+			else
+				youngest += size;
+		}
 	}
 
 	/* the vast majority of pages sit in the youngest gen */
-- 
2.39.3 (Apple Git-146)


