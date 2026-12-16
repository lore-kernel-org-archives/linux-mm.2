Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 19A48606A32E
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 08:48:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=JxufkxTf
Received: by kanga.kvack.org (Postfix)
	id AB92F6B05BD; Wed, 16 Dec 2026 03:48:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A907B6B05BE; Wed, 16 Dec 2026 03:48:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9A7286B05BF; Wed, 16 Dec 2026 03:48:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id ED0596B05BD
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 03:48:09 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 32D0C120871
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 08:48:09 +0000 (UTC)
X-FDA: 85549219098.12.482E3C1
Received: from va-1-111.ptr.blmpb.com (va-1-111.ptr.blmpb.com [209.127.230.111])
	by imf25.hostedemail.com (Postfix) with ESMTP id 114EAA0011
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 08:48:06 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=2212171451 header.b=JxufkxTf;
	spf=pass (imf25.hostedemail.com: domain of liuxiang.277@bytedance.com designates 209.127.230.111 as permitted sender) smtp.mailfrom=liuxiang.277@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797410887;
	b=C5tJpQRs9hrD3FLwQb0As7+sj+JyyoD5Q+V+BGRMYOfBM9TpEi1EyIWat5I7bC/2PLBSHC
	D+/MtrBaC57hjQToL5WQhl4v5ocsmhWOow0jf9CPKCEBaLxVaZhth7fCgnTwGTZdAmhfYY
	2H5gcidxBXQUEzYQYg3EhtsX5dE9fuU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797410887;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=n+efR/sBtOXmbtS60KWgQrXdLLkZyZTxqSVk6C67MGI=;
	b=ilpbssjJQX0blQsInvXPOaYUzYUnff34DYaAYFxe6ZbXDylpi2FpAxRDXHnEqXut2T0rFW
	W5YjJDAT8B07/isilHNJzmsGq+cKLEoSlfkinNgI4QhVXorf7N1j/CVDoHZkJ7meSGsu9H
	kH0/HhC9/U1z2Y5ApRCUQwzty24ZFDQ=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=2212171451 header.b=JxufkxTf;
	spf=pass (imf25.hostedemail.com: domain of liuxiang.277@bytedance.com designates 209.127.230.111 as permitted sender) smtp.mailfrom=liuxiang.277@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797410881; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=n+efR/sBtOXmbtS60KWgQrXdLLkZyZTxqSVk6C67MGI=;
 b=JxufkxTfKk6nFJkR/y/2jlbzULrNj7z2G42sYt4ZYg6eonqPyC4LWPTq7ehZbqclOj/Nj9
 5Qc7eySe+eqSfwl3BPe+3feULMtxz1fFnMwhECusFcjaXkS6CJomjqTx0trGcZva8A+FXB
 /xV6y4hGoo+GJbHCgEH5cAxIMlkwYzUHFahNJn+XimHuXyR22UuPy+fGdL7TBRzLb9c4fp
 UQlUTkbTiLjxyLVldXOq54miGvsBHtcSHSJh4M+u9aaATZ8XkvMKSkU9TZsEp4u7Z7jYP2
 a31zMJ5xksu/juQaOUvFJCqYgM/TokTRWFxwExdn8T15wvHkt4kQz0jOV5iK/w==
Content-Type: text/plain; charset=UTF-8
From: "Xiang Liu" <liuxiang.277@bytedance.com>
Subject: [PATCH v3 2/2] mm/mglru: cap priority in lruvec_is_reclaimable()
Date: Wed, 16 Dec 2026 16:47:13 +0800
X-Original-From: Xiang Liu <liuxiang.277@bytedance.com>
Content-Transfer-Encoding: 7bit
X-Mailer: git-send-email 2.20.1
X-Lms-Return-Path: <lba+26b22503f+d416a9+kvack.org+liuxiang.277@bytedance.com>
To: "Andrew Morton" <akpm@linux-foundation.org>, 
	"Kairui Song" <kasong@tencent.com>, "Barry Song" <baohua@kernel.org>, 
	"Bo Zhang" <zhangbo56@xiaomi.com>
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
Message-Id: <20261216084713.3037720-3-liuxiang.277@bytedance.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
In-Reply-To: <20261216084713.3037720-1-liuxiang.277@bytedance.com>
References: <20261216084713.3037720-1-liuxiang.277@bytedance.com>
X-Stat-Signature: xpkqc6h5i5uf4hgricwmamt3cwagua9u
X-Rspam-User:
X-Rspamd-Queue-Id: 114EAA0011
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797410886-187257
X-HE-Meta: U2FsdGVkX18cTHT1+RKydG59t62iJYYIitcn9c8bKEnowYbnGteB/T3Y0UMiLW8r6rEn0e1Hi6pmM4h8h3RAlosw+3hb6w2ICCEzux7UdDEXIrMsp2dDofzhwMs87y0wxX1RviEAbSZv3YDHVw4aUAAxDR8l35VXulg7HTA776xs3N8mGOw55FnVTpWSHfkGR08G26Lm/nq2NYzoPv5/QDsEuCdYvvdUAM6Tqa/xVwTBbnG/u0wjfGG45ijJBLiNUssztrDfYjWm2q3GzucKPkdbh4h/7RsCRq/GQPjuALZJp+g8/ar1LFpKTBhXr6NNXgq3MWup/UM2NV/PhhaMmYt99vVeFAKRPiXXIj21GLis7h4x0CIKdQJZUIkDUes/ZFqavJKx7KQV/IG+HmWwXxeX0r+AGhHdwiAa0nt2SAUF37wVP1cLpfPRllxhka1ozK0YEutpwSu4a/ZmvSTbprQw7g+cX+SLbFULrGTXlA+JMYSYkKUEAoHwXLiZiMjod2Hg+vGeJjC2NXolGUWM1tvW8SMMCjyVKXl0LvabffChxsbMOD7PoNJU1Y2GiIoGaSJ3Gp0R+bC4fOeyJtkwPmcIv/z9kfeEqdsBmaIY4q6tgcmtrrxzANSlZ7BOyiI6o6z5TFq89RZFNO19/e1CKUmFCDnkvldTC8n2d3twg2gSjksr8zMpp4OiGXs+QPMtqeolKSRRAlbzVKHUqMEknamkjBnd/yyZfR3X6faFDOb6wzE7hupuMpXjQojocV1hfE8rtBHU8JCjyrFWnG6FRQWeAhwmADJgduWNT3u1KTk+DTDgfJ6FOGRRHid7Vs+H1PiWBxU/Nlh/3daBb5ULZNCUzDclOfCxxf4+gGhMp92lgWoiAzyddRXmc0hG9TYvoLO7iOv92SYleETyHBRMVI+PODfyYKSzSEH/AZrlumv4ARAw21nty44weT4SXuIGdPQNBT+wY6Qf6dRUrp0
 XbGHRCMX
 V3sOXLOdshubXWtqbOm9Oz+pU3+2BshrkcpR6WQfpISidYMonMoTpAWJEZGPLgBt9+Zqv4pUAV5DNvHrCNfJk05C3P9G8fJdZYTiCOju8U5b09MtwlDEuAUDCX1FrbRShXFQpTPtO3/E7jQ8Ml62y3jZnddamVzhBgBfYUEhU/wUjVUE2da4SJPyigLsB291aftB1qYH/B8nWsMi8QRg+AKkQhAxo7/Qvmg2rkBpQSOg0a1Yu6lobhnRdVjqtd9uTKYkvlecoRtCpn48JhJb/a4fNC/GaVlUydTna6kdSCAsniGPa0nNFShDr6drhJ+IeRLaj7s+VQ4bRDpx26xMqhmB5ojy2NQxxQ6cwrc37JPHA6qTtELpdne4AulY/zMOTrpyRENFfmyExSn09gWhHrMRkLmG3OXYoHss+QBip6sHqr/SLThS7tbSDlIKbawkPNiaqSXysXV48B13NdehFWd2B9yk4eeSHl7oiEBfX2EnnuDHkCqEoQi3Ak2gkZm+qZ/esWzAeSL/EE97A6lMjKEDi+qHPXecXE+j3DjC3eYi61lGJxjyN2plfUNKlp181VPKRS+LKJK8pcRclXurF1UL54hDqNzmWy9Lfzn4BRunNyOabKib3LdnzSbK07gSZTBBxn/TXAl7rXmevKQTrNddQF0LOGXYqZOZHj9ppzS20HSXWxTGjN7ESFb+y4hMQIDM2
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
pages (16 MiB with 4 KiB pages) to be considered sizable.  Although
commit 30d77b7eef01 ("mm/mglru: fix ineffective protection calculation")
added set_initial_priority(pgdat, sc) to lru_gen_age_node() to lower
sc->priority on the first pass, balance_pgdat() calls kswapd_age_node()
before kswapd_shrink_node() initializes sc->nr_to_reclaim, so
sc->nr_to_reclaim is still 0 (< MIN_LRU_BATCH) and
set_initial_priority() returns early as a no-op on pass 1.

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
bound of set_initial_priority()).  Also drop the now-redundant
set_initial_priority() call from lru_gen_age_node() -- since
set_initial_priority() clamps sc->priority to
[DEF_PRIORITY / 2, DEF_PRIORITY], capping at DEF_PRIORITY / 2 makes it
unnecessary on every pass, and lru_gen_shrink_node() still calls it
before shrinking.

This provides three benefits while preserving the existing loose
min_ttl semantics:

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
Acked-by: Barry Song <baohua@kernel.org>
Signed-off-by: Xiang Liu <liuxiang.277@bytedance.com>
---
 mm/vmscan.c | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index fc8153cadeec..9be6e506c872 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -4512,7 +4512,7 @@ static void lruvec_evictable_size(struct lruvec *lruvec, struct scan_control *sc
 }
 
 static bool lruvec_is_sizable(struct lruvec *lruvec, struct scan_control *sc,
-		int max_zone)
+		int max_zone, int priority)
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
@@ -4564,8 +4568,6 @@ static void lru_gen_age_node(struct pglist_data *pgdat, struct scan_control *sc)
 	if (!sc->may_writepage || !sc->may_unmap)
 		return;
 
-	set_initial_priority(pgdat, sc);
-
 	memcg = mem_cgroup_iter(NULL, NULL, NULL);
 	do {
 		struct lruvec *lruvec = mem_cgroup_lruvec(memcg, pgdat);
@@ -5676,7 +5678,7 @@ static int shrink_one(struct lruvec *lruvec, struct scan_control *sc)
 	if (need_rotate)
 		return MEMCG_LRU_YOUNG;
 
-	if (lruvec_is_sizable(lruvec, sc, sc->reclaim_idx + 1))
+	if (lruvec_is_sizable(lruvec, sc, sc->reclaim_idx + 1, sc->priority))
 		return 0;
 
 	/* one retry if too small */
-- 
2.20.1

