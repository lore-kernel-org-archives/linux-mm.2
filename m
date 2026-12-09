Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BD788606A330
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 14:32:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=NAL7zB2E
Received: by kanga.kvack.org (Postfix)
	id 988156B05B4; Wed,  9 Dec 2026 09:32:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 95FA86B05B5; Wed,  9 Dec 2026 09:32:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 89D026B05B8; Wed,  9 Dec 2026 09:32:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 501AB6B05B4
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:32:31 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id B4A48803F3
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:32:30 +0000 (UTC)
X-FDA: 85524685260.10.D1B6B1F
Received: from va-1-115.ptr.blmpb.com (va-1-115.ptr.blmpb.com [209.127.230.115])
	by imf03.hostedemail.com (Postfix) with ESMTP id E23792001A
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:32:26 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=2212171451 header.b=NAL7zB2E;
	spf=pass (imf03.hostedemail.com: domain of liuxiang.277@bytedance.com designates 209.127.230.115 as permitted sender) smtp.mailfrom=liuxiang.277@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796826749;
	b=AiC0n6Q1ZXI3c/VIHLrC967BpE3tJtoqfe1bIpee/Alw5+JMeGyuBzS0/w2ye0iBsJ3oBB
	zww2CKwtdqA4FiJlfUJfs1Y/V9uKkLiHxlsbh+vfkhJ3xQcMTvrEVWJ7SOcIzZRSDNQ0oI
	tHUrh0+DGF0LKtfHYGy5xaxLpxjP01k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796826749;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BlqMpiptDd8sUdkaLl0Wy9z64yKZ5aoHQP8ilHAApvg=;
	b=iB53hGszTSkfWNrsK8Sf6OvMxWzUTaIvcDJ31Qi7sbALTZO2b9AI/5uVVaukhOCeFyH+xV
	yhHuRAPhMLV8jkd/CGcHK6cdFctTGAOS/DzdsqVJ3/1+qwikERkpPs9L+E951RzBVwtdpK
	qUgeOESIfmyZvbWDVGw3LvcseEOMcPY=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=2212171451 header.b=NAL7zB2E;
	spf=pass (imf03.hostedemail.com: domain of liuxiang.277@bytedance.com designates 209.127.230.115 as permitted sender) smtp.mailfrom=liuxiang.277@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796826742; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=BlqMpiptDd8sUdkaLl0Wy9z64yKZ5aoHQP8ilHAApvg=;
 b=NAL7zB2EfsP12OcLo4Bv7J20caLyoTnmt6v/Tj1ReO/a+RpzhkOfFDN7ol77nQ+IvEqBsF
 AXN5adnw8YR1V8KopUKvSsuetnxWFyZDld9JaazZxXZ2uYtqnhl1H3n33Jumt/D9ymccS7
 OgKk1M0vANl/BZGroerxs8kbp0qjOU1naTKcdVbz5U2WL8uzAl7dpMeQD7uIZS3+F+RjTr
 +iR09T5h3ZaNmSOst07kNw+dMYICq5wMFzQVSWXv2zkaPa6Z/jK3ubkiY+iwYjcx1YR0/j
 ndmRY7syQClGtHR+go20dhVu1uOGPvjt+WgqqhzQmVbb2Ab8Hjiazreyc2/mqA==
Date: Wed,  9 Dec 2026 22:31:32 +0800
X-Mailer: git-send-email 2.20.1
Cc: "Johannes Weiner" <hannes@cmpxchg.org>, 
	"Michal Hocko" <mhocko@kernel.org>, "Qi Zheng" <qi.zheng@linux.dev>, 
	"Shakeel Butt" <shakeel.butt@linux.dev>, 
	"Axel Rasmussen" <axelrasmussen@google.com>, 
	"Yuanchu Xie" <yuanchu@google.com>, "Wei Xu" <weixugc@google.com>, 
	"Baoquan He" <baoquan.he@linux.dev>, 
	"Baolin Wang" <baolin.wang@linux.alibaba.com>, 
	"Yu Zhao" <yuzhao@google.com>, <linux-mm@kvack.org>, 
	<linux-kernel@vger.kernel.org>
From: "Xiang Liu" <liuxiang.277@bytedance.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset=UTF-8
Message-Id: <20261209143133.4163015-3-liuxiang.277@bytedance.com>
X-Lms-Return-Path: <lba+26b196674+6d42da+kvack.org+liuxiang.277@bytedance.com>
In-Reply-To: <20261209143133.4163015-1-liuxiang.277@bytedance.com>
References: <20261209143133.4163015-1-liuxiang.277@bytedance.com>
X-Original-From: Xiang Liu <liuxiang.277@bytedance.com>
To: "Andrew Morton" <akpm@linux-foundation.org>, 
	"Kairui Song" <kasong@tencent.com>, "Barry Song" <baohua@kernel.org>, 
	"Bo Zhang" <zhangbo56@xiaomi.com>
Subject: [PATCH 2/3] mm/mglru: decouple min_ttl OOM check from per-memcg size threshold
X-Stat-Signature: ec1f6jzho9fnuijsmoanpfsu3azaah76
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: E23792001A
X-Rspamd-Server: rspam01
X-HE-Tag: 1796826746-762201
X-HE-Meta: U2FsdGVkX19iGSIuHT5x4FK+Ynk20CbpJmeIwhuMjUGW3IjJBjALgmWpk+D/m4d8ovFPfTTKYIBitc9C/BuhIRlR6hgGWiQs9fRJD3iqfPNGIEwzCO5fijVRXJAFdF8oeJuknalDYX/0f8EAjBv/ujH6G50x3QCHgYnPcFXe3UlmQxiNcUt3xATQrRuH9TJ1RvB32//pxiCnQc4XSELGMU5A2bPEHqDSvhK3RFeF3ZnVVJAp6NY+26zHPPYFj+OeZdR6bGjsuFKcWQh7yD9LTFtCyOjCooEuFMXygPvjs3JgNqLSHvzwEZVSkotD7Upp8iY/0P2ecjYk63BjLFc5faCdwVafW0KEiS4ahtj7KMrc8p6l/gqSbENuYZfYH4R2kcCezirDS61yJUNGqsO4ewQa24x0IAKcMLEodBdIRN2PKPpUXXQfczvLyEk2j0lDxMi+a80sbHWPWTAZwW3WKqR39i7bIA+t0cmEASYnb5IQkyiAl5luBb7uQNuOuXzZNoOwIK9yY8PXT1ofN076m3/fPey5YprM7250whjt767xrzussFuHjAAqngLfKXOkTzUjyDf7xWjwKR/dVLEcZESFg79VikscwsJmH9MhaFZmtCupjKFyNW630muhhlYPAIxYohX7SppH3uisQBY2yYFnFNhlBiD69LEqfRD91nkKJYi+AOay+xV9cUfGvBUkQGN4k+DFxu+BngD/60ws1fRj2v61heatFyiWnDIlPL7i9iX2oaSJC2DYhpExfSPR71r49bdVGox+/twst0A+qTMZ4aO87m7KWL08Lq+8pVWXE5kQTxN1byqgSDUxcRLQUjFQP2JfVWmw02Stc3rTP8a9Mk5MNS+yF/TbhBZrQ3E8t+fJOA2ihMaASUKMrhm7RlQeWl+Lq0gF5q5MfOiLricEx6biD/mmab6N1UQ1OdUvzDuoH/VQATvah1e5sc4RWoQmNlQwUGE2Sczh+TU
 2pjqZrN1
 6uHjgsxzX8lw3cEA0+pbcX4AWLfO7I1UXMbHZsJniH9fsbq6+fhO9fJYuOqOV9/0lHcQK0kVx9s6wyolkhctbEImJAFKKXg4oLNgbn66lCNfbbFL6TmbojmT2+aRcpCONCKgBE2zAWiXxa0f0cPAu7WVAGa/4+0JZ2WCIrMCGS2hF1gE7qRJRBWjyGbvTMPL9TGLtB64KiHKCrPUO1bygGiiGQKQ3pnlbNrS0HesXS20cG9eRz4OvOLgsatlLi09pA6F2r9B0f3M4eNwXGGYEWSj70XjP14fA5vO12/gJszKio65FwATUMop7Uo+f02x9dkjC/O2rypkQbJX7Q3S9uOkMBA4Jp2FO7AvMgeti6mQaxeXt1eIqD5r6wjQamRSa1r7ng1Bixve7yk2q9P4ItzjV6USU9DXmOeaBCL+CK4gT7OotR2fQUW69MgrtJoRRrXYZB/KsdIUPON7IDSM1UnG8xByOSsYAikXvxyC2kHLAj1RhY1HSKuetHQA51gH6Uanuynn/SwtuuFKyRLshkMNXguap15/8heQgpCzr+AdePR8R5yPp/SoMKaOl2p23GnDgUHq7dqHe7a/AnKxHEor/bA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

lruvec_is_reclaimable() currently checks per-memcg lruvec_is_sizable()
(total >> sc->priority) when evaluating min_ttl_ms.  At DEF_PRIORITY
(12), a single memcg must hold at least 4,096 evictable pages (16 MiB
with 4 KiB pages) to be considered sizable.

While per-memcg (total >> sc->priority) works progressively in
shrink_one() -- skipping small memcgs first and scanning them later as
balance_pgdat() lowers sc->priority -- reusing it in lru_gen_age_node()
turns it into an irreversible first-pass OOM gate.  On a system with
many small memcgs (for example, 100 memcgs each holding fewer than
16 MiB of expired cold page cache), every memcg fails
lruvec_is_sizable() on the first pass and kswapd triggers a premature
OOM even though hundreds of megabytes of expired cache are available to
reclaim.

Dropping the size check altogether is not safe either, because empty
memcgs are never aged and can retain arbitrarily old generation
timestamps.  Instead, replace lruvec_is_reclaimable() with
lruvec_reclaimable_size(), which returns 0 for memcgs that are below
memory.min or whose oldest evictable generation is still within min_ttl,
and otherwise returns the lruvec's evictable size across MAX_NR_ZONES.
In lru_gen_age_node(), accumulate this size across memcgs and only
trigger OOM when min_ttl is enabled and the node-wide expired total is
below the priority-independent MIN_LRU_BATCH threshold.  The loop
continues calling mem_cgroup_calculate_protection() for all memcgs even
after reclaimable reaches MIN_LRU_BATCH.

Verified in a 512 MiB QEMU VM with MGLRU enabled:
- Many small memcgs (72 prefilled + up to 176 total memcgs, <= 4 MiB
  clean ext4 file cache each, min_ttl_ms=1000): baseline OOM-killed the
  reader at group 110 (oom_kill=1), while patched completed all 176
  groups and reclaimed 63,671 pages via kswapd (oom_kill=0).
- Protected memcg (one memcg holding 160 MiB of expired file cache below
  memory.min=220M, alongside an unprotected young pressure memcg,
  min_ttl_ms=20000): both baseline and patched triggered kswapd OOM on
  the unprotected memcg while keeping the 160 MiB protected cache
  completely intact.
- Empty/tiny expired memcgs (20 expired memcgs totaling 11 file pages,
  alongside a young pressure memcg allocating anon memory,
  min_ttl_ms=10000): kswapd still triggered OOM on the young pressure
  memcg, confirming empty and sub-MIN_LRU_BATCH memcgs do not suppress
  min_ttl protection.

Fixes: 7348cc91821b ("mm: multi-gen LRU: remove aging fairness safeguard")
Reported-by: Barry Song <baohua@kernel.org>
Closes: https://patch.msgid.link/20261114200803.23129-13-baohua@kernel.org
Suggested-by: Barry Song <baohua@kernel.org>
Suggested-by: Bo Zhang <zhangbo56@xiaomi.com>
Link: https://lore.kernel.org/linux-mm/20261203160122.1562883-1-liuxiang.277@bytedance.com/
Signed-off-by: Xiang Liu <liuxiang.277@bytedance.com>
---
Note: the now-redundant set_initial_priority() call in lru_gen_age_node()
and the max_zone parameter of lruvec_is_sizable() are cleaned up in
patch 3/3.

 mm/vmscan.c | 28 +++++++++++++++-------------
 1 file changed, 15 insertions(+), 13 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index fc8153cadeec..35fc2d5e0593 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -4524,26 +4524,28 @@ static bool lruvec_is_sizable(struct lruvec *lruvec, struct scan_control *sc,
 	return total >> sc->priority;
 }
 
-static bool lruvec_is_reclaimable(struct lruvec *lruvec, struct scan_control *sc,
-				  unsigned long min_ttl)
+static unsigned long lruvec_reclaimable_size(struct lruvec *lruvec,
+					     struct scan_control *sc,
+					     unsigned long min_ttl)
 {
 	int gen;
 	unsigned long birth;
+	unsigned long sizes[ANON_AND_FILE];
 	int swappiness = get_swappiness(lruvec, sc);
 	struct mem_cgroup *memcg = lruvec_memcg(lruvec);
 	DEFINE_MIN_SEQ(lruvec);
 
 	if (mem_cgroup_below_min(NULL, memcg))
-		return false;
-
-	/* counting all zones to avoid premature OOM */
-	if (!lruvec_is_sizable(lruvec, sc, MAX_NR_ZONES))
-		return false;
+		return 0;
 
 	gen = lru_gen_from_seq(evictable_min_seq(min_seq, swappiness));
 	birth = READ_ONCE(lruvec->lrugen.timestamps[gen]);
+	if (!time_is_before_jiffies(birth + min_ttl))
+		return 0;
 
-	return time_is_before_jiffies(birth + min_ttl);
+	/* counting all zones to avoid premature OOM */
+	lruvec_evictable_size(lruvec, sc, swappiness, sizes, MAX_NR_ZONES);
+	return sizes[LRU_GEN_ANON] + sizes[LRU_GEN_FILE];
 }
 
 /* to protect the working set of the last N jiffies */
@@ -4553,7 +4555,7 @@ static void lru_gen_age_node(struct pglist_data *pgdat, struct scan_control *sc)
 {
 	struct mem_cgroup *memcg;
 	unsigned long min_ttl = READ_ONCE(lru_gen_min_ttl);
-	bool reclaimable = !min_ttl;
+	unsigned long reclaimable = 0;
 
 	VM_WARN_ON_ONCE(!current_is_kswapd());
 
@@ -4572,16 +4574,16 @@ static void lru_gen_age_node(struct pglist_data *pgdat, struct scan_control *sc)
 
 		mem_cgroup_calculate_protection(NULL, memcg);
 
-		if (!reclaimable)
-			reclaimable = lruvec_is_reclaimable(lruvec, sc, min_ttl);
+		if (min_ttl && reclaimable < MIN_LRU_BATCH)
+			reclaimable += lruvec_reclaimable_size(lruvec, sc, min_ttl);
 	} while ((memcg = mem_cgroup_iter(NULL, memcg, NULL)));
 
 	/*
 	 * The main goal is to OOM kill if every generation from all memcgs is
 	 * younger than min_ttl. However, another possibility is all memcgs are
-	 * either too small or below min.
+	 * either below min or too small in total.
 	 */
-	if (!reclaimable && mutex_trylock(&oom_lock)) {
+	if (min_ttl && reclaimable < MIN_LRU_BATCH && mutex_trylock(&oom_lock)) {
 		struct oom_control oc = {
 			.gfp_mask = sc->gfp_mask,
 		};
-- 
2.20.1

