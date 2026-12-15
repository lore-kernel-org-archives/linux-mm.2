Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 00EDA606A321
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 13:17:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=l8pgEz66
Received: by kanga.kvack.org (Postfix)
	id 0DD986B05B1; Tue, 15 Dec 2026 08:17:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 065606B05BE; Tue, 15 Dec 2026 08:17:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E72706B05BF; Tue, 15 Dec 2026 08:17:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id BB8346B05B1
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:17:12 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 5C832A0336
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 13:17:12 +0000 (UTC)
X-FDA: 85546268304.16.5CC10E3
Received: from va-1-113.ptr.blmpb.com (va-1-113.ptr.blmpb.com [209.127.230.113])
	by imf09.hostedemail.com (Postfix) with ESMTP id 1E2C4140010
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 13:17:09 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=2212171451 header.b=l8pgEz66;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf09.hostedemail.com: domain of liuxiang.277@bytedance.com designates 209.127.230.113 as permitted sender) smtp.mailfrom=liuxiang.277@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797340630;
	b=SUYDGUZK7fyTRKVyijygiLR3pogrPHtrTA96ccq7pE3+Ke84JYTOjlF7VYA9UBPXWk2UWP
	zEUf2bg4UnZwTLzk3YjwxP8F1ZPJWV0lvu1g9Uqt30yjCr0lDCG5rzGR3LpeM4JRM1sr3/
	Ojz3PFinj2wkVWjzIdgYUumlmNzgIYs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797340630;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7uZspwX5h6TP13/v39SdM3Jpfa2uoJKQ48qBqQg+kUw=;
	b=JeBkSaItxfrNNPKuzxzlC5NPEbdvdPlVa2Kx5Z6v0HbAETDDY4FRcy0nHVUUfdoJMF5M5/
	NaZ/RF4RdsjjLEBULRhcrkAGZH74xk1DJ1dfDyrBHcq74i2EBK/lZxFPGqKH4DGf7KBDyc
	KsTC4VEMB7fRhiMqFsa3bcMuD8AWEBQ=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=2212171451 header.b=l8pgEz66;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf09.hostedemail.com: domain of liuxiang.277@bytedance.com designates 209.127.230.113 as permitted sender) smtp.mailfrom=liuxiang.277@bytedance.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797340625; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=7uZspwX5h6TP13/v39SdM3Jpfa2uoJKQ48qBqQg+kUw=;
 b=l8pgEz66AnsZrXhJsGrJeTjbMIACT4LCPbChkHjKpFguJOD8bBcp29Tf+fdvaB6Za+spzg
 /4Il5+KVRKAMS4CuuL/cS7dS4QigMKr4WK5vVyzDWwzYVq8pI2vaFo1HKF4gO8JvvFyiux
 dicWl9gxLiORjLq0h95K0rAW92w2/9Ff81V7sWZuixsYGLKB472Dy+jyvT6j1+MZcD3zNY
 h6YExR6cqJ0rcbfOBIs4Kfyze9vtDCeDpiHMOFlv4V/AD3ZRFEwNm2bJ+JcqO3OQRt360t
 yBkKy4DThjZoeFEJV/m3Qpse4n3C7TaCnfl7vVIx43mGAc7LYrjkbDvncsa7OA==
Content-Type: text/plain; charset=UTF-8
From: "Xiang Liu" <liuxiang.277@bytedance.com>
Subject: [PATCH v2 3/3] mm/mglru: cap priority in lruvec_is_reclaimable()
Message-Id: <20261215131554.799168-4-liuxiang.277@bytedance.com>
In-Reply-To: <20261215131554.799168-1-liuxiang.277@bytedance.com>
Content-Transfer-Encoding: 7bit
X-Mailer: git-send-email 2.20.1
Date: Tue, 15 Dec 2026 21:15:54 +0800
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Lms-Return-Path: <lba+26b213dcf+73829b+kvack.org+liuxiang.277@bytedance.com>
Cc: "Johannes Weiner" <hannes@cmpxchg.org>, 
	"Michal Hocko" <mhocko@kernel.org>, "Qi Zheng" <qi.zheng@linux.dev>, 
	"Shakeel Butt" <shakeel.butt@linux.dev>, 
	"Axel Rasmussen" <axelrasmussen@google.com>, 
	"Yuanchu Xie" <yuanchu@google.com>, "Wei Xu" <weixugc@google.com>, 
	"Baoquan He" <baoquan.he@linux.dev>, 
	"Baolin Wang" <baolin.wang@linux.alibaba.com>, 
	"Yu Zhao" <yuzhao@google.com>, "wang lian" <lianux.mm@gmail.com>, 
	<linux-mm@kvack.org>, <linux-kernel@vger.kernel.org>, 
	"Sashiko" <sashiko-bot@kernel.org>
X-Original-From: Xiang Liu <liuxiang.277@bytedance.com>
To: "Andrew Morton" <akpm@linux-foundation.org>, 
	"Kairui Song" <kasong@tencent.com>, "Barry Song" <baohua@kernel.org>, 
	"Bo Zhang" <zhangbo56@xiaomi.com>
References: <20261215131554.799168-1-liuxiang.277@bytedance.com>
X-Rspamd-Queue-Id: 1E2C4140010
X-Stat-Signature: 6e6xmxghar36azurqet5zo8fmfo8hrcd
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797340629-539847
X-HE-Meta: U2FsdGVkX1/n5z3MabZd1nz85Vub1oHDV1L+cBVh1PASHW7T6bFpQ3El4Nm3HQiLhbtyYkNW/iD/+JB/LLYkV/5TO7aC6BG6XRy2329SWAu9YvIVukWTrRKcZ5JZEJgzIpK7gyG+0rXs83iGFqGDwmQsF9QEvv6zpyloV6s7WH6VV1p2OrkU2puUGO+Z7joP1f88GPzjCO8ExFG0qBzLyHzla9PAgIofuevtYAqq3AQNhuPG8kvM+gWsHVACiiUkwTe+19Dp0l92WfT0qb8I2hT/AagH7y6kowqe1koS0ODgL5sL9cILwNkLpsS4GM/LmGtjFp3Mn3yJaUwm4lQ720cxPVHQuqZE9BYmR/kNmTVcPdg+OqNd7KAZo2KewJzb4Hb3NT4cPY7CnJ++ulL5YcD/e64NN2GcIIZFRPu3zrrrJkJH7q4Vvk1Tgju7/2Rh+Eamzlum0xo4HqNSyeo9rTSzHYWe/hN4n2kNF4J8HKn6wkDwYx64FqALesidRwpogaBjQOqc1wKlfCovnhhxNMYE3QJfsvLTGtQB7MJdcbHMHHR8q1pUP0TpOwDip6ssv2u0ORYYXCIHUixuZCDa8FqEDKdyLQhGo5KfLC/LQglm0FpDGjeTvopChrwVKRAaBQjJm3lFw3fYCvM3N2eUvjaabaoie/cYTxks0yyqoZ0hVOln/HKnwc0LCoNsv0R1ElOY3GUmAHnEAUTL7gso6TC76TUshzROmvmI6YM5EkHOHT9wpexwxApha13YjPpyZdV/WQYdQNOwoBvqCM2JNgLBJLuEAVyYeSna3gi/8jUjg04pr6d7iP92hHdKJpsGWAN3hLbnJlFtvd8g+FnPLncOoSMTavdQJIYTL6kgmFP/tuzbsqPzUyDPzVtL/ayoA3xRa/s6b7O3CRkgZuNhboDEgV0oKeHbwifl9nHbKTSdCWJaNsVw5C+KBDOGH8Jf2iJZDXDhMQozjxGbxui
 ePVpE3zl
 S+s79/QZbIqFBURkVZUgF5fTr368AsKuBGa7dJv/KqA0uBxp3Mimbd0PqJHH0wnDIoeCjYDoQa1jrJ3Qori3ooOiJkbg2d1CL3PlheiThxzOdbuXvyMdGOqH30K5o+oSrCaIlYQR5ESgmVznnm5QzLzLZ/yjCzePVhEl8Ri029tysIf4mDQEFZh3SdejyP9BhlBeXuQMJdJcuwy5FLo4/tzDt5nymxPpFUDZawcfTLXlvDt4fja7bR86eWSPBNEU60Dw9lBLXfqq5eFj9oOafrGP83BGRg2TP6QBRtx1vt/32BK76Gy1ZtlblgbRAHbb2hxR+Mis+B8xzjfb/Fnw1Y4hj5n4yy4eE4s7N+6KyX8xaOmJE84w+IhivF7ZiHn10VY+a3zidfJCKx+bvQfpfYwV4tZs70bu8SFnMLJd9xj9TvHc7uyqyA6sjwpN/vYAZiaCJEJhIEN/yUbwApVKO2iPKGVQGg08MIN06udKoit50RJvy6ryl4YgUiXUKbglTgzWrw7PM58pzjQUaNsn5hwRDskwM05S8vXS+o4HuyNUbizg5/h9c6LG8kww/zp2+z/61zOTeWStDvs7iPnK0PzGUN7lt+kFjWBXRk0TxTkggUZsZrjcV3SGdWHcWMOM4eFmRSeTG56m+Opq112IckmNm1anPaHDyefQ3ZO87CpbVNRg19/SF0bUtXqGKzhLL4XcI
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

lruvec_is_reclaimable() currently evaluates lruvec_is_sizable() using
total >> sc->priority.  On the first pass, sc->priority is DEF_PRIORITY
(12), which requires a single memcg to hold at least 4,096 evictable
pages (16 MiB with 4 KiB pages) to be considered sizable.

While per-memcg (total >> sc->priority) works progressively in
shrink_one() -- skipping small memcgs first and scanning them later as
balance_pgdat() lowers sc->priority -- reusing it at DEF_PRIORITY in
lru_gen_age_node() turns it into an irreversible first-pass OOM gate.
On a system with many small memcgs (for example, 100 memcgs each
holding fewer than 16 MiB of expired cold page cache), every memcg
fails lruvec_is_sizable() on the first pass and kswapd triggers a
premature OOM even though hundreds of megabytes of expired cache are
available to reclaim.

Pass an explicit priority parameter to lruvec_is_sizable(), and cap it
in lruvec_is_reclaimable() at DEF_PRIORITY / 2 (6, matching the lower
bound of set_initial_priority()).  This provides three benefits while
preserving the existing loose min_ttl semantics:

- For sc->priority in [DEF_PRIORITY / 2, DEF_PRIORITY], each memcg only
  needs at least 64 evictable pages (256 KiB) to defer OOM, avoiding
  premature OOM across many small memcgs without being affected by
  set_initial_priority().
- Empty memcgs (whose timestamps are never aged) and tiny idle system
  cgroups (< 256 KiB) still evaluate to 0 and cannot aggregate to
  suppress min_ttl OOM while shrink_one() does not enforce per-memcg
  min_ttl.
- Below DEF_PRIORITY / 2, it continues to track balance_pgdat()'s
  priority decay down to sc->priority == 1, where 1-page residual
  memcgs still evaluate to 1 >> 1 == 0 and cannot permanently suppress
  OOM.

Verified in a 512 MiB QEMU VM with MGLRU enabled:
- Many small memcgs (72 prefilled + up to 176 total memcgs, <= 4 MiB
  clean ext4 file cache each, min_ttl_ms=1000): baseline OOM-killed the
  reader at group 110 (oom_kill=1), while patched completed all 176
  groups and reclaimed 62,150 pages via kswapd (oom_kill=0).
- Protected memcg (one memcg holding 160 MiB of expired file cache below
  memory.min=220M, alongside an unprotected young pressure memcg,
  min_ttl_ms=20000): kswapd OOM-killed the unprotected memcg while
  keeping the 160 MiB protected cache completely intact.
- 70 x 1-page expired memcgs (70 expired memcgs holding 1 file page
  each -- 70 pages total >= MIN_LRU_BATCH, each below the 64-page
  per-memcg floor -- alongside a young pressure memcg allocating anon
  memory, min_ttl_ms=10000): kswapd still triggered OOM on the young
  pressure memcg, confirming 1-page and sub-256 KiB expired memcgs
  cannot aggregate to suppress min_ttl OOM.
- Empty/tiny expired memcgs (20 expired memcgs totaling 11 file pages,
  or 20 empty expired memcgs, alongside a young pressure memcg,
  min_ttl_ms=10000): kswapd triggered OOM as expected.

Fixes: 7348cc91821b ("mm: multi-gen LRU: remove aging fairness safeguard")
Reported-by: Barry Song <baohua@kernel.org>
Closes: https://patch.msgid.link/20261114200803.23129-13-baohua@kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-bb7f3c07-5870-4b5b-b75a-4316b8d441a0
Suggested-by: Barry Song <baohua@kernel.org>
Link: https://lore.kernel.org/linux-mm/20261203160122.1562883-1-liuxiang.277@bytedance.com/
Signed-off-by: Xiang Liu <liuxiang.277@bytedance.com>
---
 mm/vmscan.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 79cd1f5ab723..6bc40a3c8ce6 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -4512,7 +4512,7 @@ static void lruvec_evictable_size(struct lruvec *lruvec, struct scan_control *sc
 }
 
 static bool lruvec_is_sizable(struct lruvec *lruvec, struct scan_control *sc,
-		int max_zone)
+			      int max_zone, int priority)
 {
 	unsigned long total, sizes[ANON_AND_FILE];
 	int swappiness = get_swappiness(lruvec, sc);
@@ -4521,13 +4521,13 @@ static bool lruvec_is_sizable(struct lruvec *lruvec, struct scan_control *sc,
 	total = sizes[LRU_GEN_ANON] + sizes[LRU_GEN_FILE];
 
 	/* whether the size is big enough to be helpful */
-	return total >> sc->priority;
+	return total >> priority;
 }
 
 static bool lruvec_is_reclaimable(struct lruvec *lruvec, struct scan_control *sc,
 				  unsigned long min_ttl)
 {
-	int gen;
+	int gen, priority;
 	unsigned long birth;
 	int swappiness = get_swappiness(lruvec, sc);
 	struct mem_cgroup *memcg = lruvec_memcg(lruvec);
@@ -4536,8 +4536,12 @@ static bool lruvec_is_reclaimable(struct lruvec *lruvec, struct scan_control *sc
 	if (mem_cgroup_below_min(NULL, memcg))
 		return false;
 
-	/* counting all zones to avoid premature OOM */
-	if (!lruvec_is_sizable(lruvec, sc, MAX_NR_ZONES))
+	/*
+	 * Count all zones and cap the priority to avoid premature OOM
+	 * when small memcgs have a zero scan budget at high priorities.
+	 */
+	priority = min(sc->priority, DEF_PRIORITY / 2);
+	if (!lruvec_is_sizable(lruvec, sc, MAX_NR_ZONES, priority))
 		return false;
 
 	gen = lru_gen_from_seq(evictable_min_seq(min_seq, swappiness));
@@ -5674,7 +5678,7 @@ static int shrink_one(struct lruvec *lruvec, struct scan_control *sc)
 	if (need_rotate)
 		return MEMCG_LRU_YOUNG;
 
-	if (lruvec_is_sizable(lruvec, sc, sc->reclaim_idx + 1))
+	if (lruvec_is_sizable(lruvec, sc, sc->reclaim_idx + 1, sc->priority))
 		return 0;
 
 	/* one retry if too small */
-- 
2.20.1

