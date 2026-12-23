Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 973E9606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 09:03:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=KyZ54s73
Received: by kanga.kvack.org (Postfix)
	id 659666B05B4; Wed, 23 Dec 2026 04:03:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6098D6B05B6; Wed, 23 Dec 2026 04:03:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 51F0A6B05B7; Wed, 23 Dec 2026 04:03:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 2913E6B05B4
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 04:03:16 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 9105D121963
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 09:03:15 +0000 (UTC)
X-FDA: 85574658750.17.6BFB8EB
Received: from canpmsgout08.his.huawei.com (canpmsgout08.his.huawei.com [113.46.200.223])
	by imf04.hostedemail.com (Postfix) with ESMTP id 63FA840016
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 09:03:13 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=KyZ54s73;
	dmarc=pass (policy=quarantine) header.from=huawei.com;
	spf=pass (imf04.hostedemail.com: domain of ruanjinjie@huawei.com designates 113.46.200.223 as permitted sender) smtp.mailfrom=ruanjinjie@huawei.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798016593;
	b=66Lvp4WYVf8ID0G8JPQg1GAoalbOUzQcnrU7mL2pj+BomdYpBNRqtYOTZfkqpQcfS4FNz6
	XDFeF0NzwP2jGelKjxIUd9kr+Zo6XkDySBSYsiFSWaHVH1YBFV0ufYpfm+ui+annC1u5WG
	nPYlKguEYBoqQN6RpVRuSc/DKMhBvro=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798016593;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=PkPQ3s7v/iIDkkfqtkzW7CzBC3SyPpOcZFxyz6JOC6g=;
	b=wS/tLu+tnHFJRzGTPStdU8wWeuNaVnHe69DwXVTvLGOxgqOBD/8Nk7DiJxPt4P47RmXKef
	ctnwaDpeZB7nKGkLVWQLAM9ISMJUFv6LzBaiGldS64IZ9Dlx152mJAxf/FSNhMCYX4zZ4e
	vMXT8k0KBpwpp9zgAJlm/YwLktbWxRs=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=KyZ54s73;
	dmarc=pass (policy=quarantine) header.from=huawei.com;
	spf=pass (imf04.hostedemail.com: domain of ruanjinjie@huawei.com designates 113.46.200.223 as permitted sender) smtp.mailfrom=ruanjinjie@huawei.com
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=PkPQ3s7v/iIDkkfqtkzW7CzBC3SyPpOcZFxyz6JOC6g=;
	b=KyZ54s73ZyCFrYWQrOyqQpAQQ5LV+gMf+KLip3LCL81PBKxTga9GHDpeNbJIeOj6GwlhvPGFx
	EpagM6aFvB/W009pXX2ILusgdphwhObcX2TthVjR2eVm/+9fWNpuYypX/OUgAjVmT+UNmF7YkHl
	gC7Zv1Nwt4YLGO961BqyRno=
Received: from mail.maildlp.com (unknown [172.19.163.163])
	by canpmsgout08.his.huawei.com (SkyGuard) with ESMTPS id 4jvQw61qfrzmVCf;
	Wed, 23 Dec 2026 17:01:26 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id D13004057A;
	Wed, 23 Dec 2026 17:03:09 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 23 Dec
 2026 17:03:09 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <akpm@linux-foundation.org>, <kasong@tencent.com>, <baohua@kernel.org>,
	<qi.zheng@linux.dev>, <shakeel.butt@linux.dev>, <axelrasmussen@google.com>,
	<baoquan.he@linux.dev>, <baolin.wang@linux.alibaba.com>,
	<hannes@cmpxchg.org>, <mhocko@kernel.org>, <linux-mm@kvack.org>
CC: <ruanjinjie@huawei.com>
Subject: [PATCH -next] mm: name the recurring memcg reclaim decision helpers
Date: Wed, 23 Dec 2026 17:03:25 +0800
Message-ID: <20261223090325.2137720-1-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: hzapyrccpbykpp9oyaa8pm1pzgcg6s4t
X-Rspamd-Queue-Id: 63FA840016
X-HE-Tag: 1798016593-667851
X-HE-Meta: U2FsdGVkX18WRdBNQCmCBJgCz7cPE1kczM/Mr/fBYHA/zyUVQiaf2RJnMJ4WVvR4ZZKWEgXPv2rQMhZ8ne8nwm+hTcvBPdIggTY6Kpv3n6DY5c++kZiG8oVGS+UOq8TDapzNGJq2jauCdnNhsw+xJKZWek6o4HtLtVxyvl3NC/KrEQzjjS5rEWvGBtt8wh3uq3+qBu9u4el37oA9G320/K6vcCEAxQ9tLzyUiU4KH10ZKvlOkgKoK2+42LLmxiNhJMXvnfzKrPUuLGSphxEUtQZCrvSZ8B0V0OAejiZt/UVq/ZkVhfZCoFBIrjmoTiyeJ2uUGj1+wXziS8wsW8g7N5vhV1wObGSyTT414F7oXwBxuTppHd8CtuQGXdF/+vC6/Q3hot1XYvH8+MCgiWN6NH91GPf2DI6oMwMrfXvZr/AP8Ltc1ZRdB7UVYUFTvwxgR7ang64NBbQKvUZgEW1Vc8sukCRAlXBgCk++RXfC9BHAPa+9gG/O0hE7kwj2/hjBlBiVYXCLzeQRa/1hrdkTymIS+9onGfrrWHMhKhQuB2Kc6K6cTPCsR36gBLnnGW8Jdav0ELLzVyFIsKzZI0zABYvfVtQUmDkJoVU7MsaW5rxrooKTnJf4Rkv95SP+3oy9/jubgyliWd9ouJXsnV+2TEGBZzsz5On+AG99GD8Ob4olr8zs6zDaiMUER5QaiNnaT2kNNqBGYrL4ll0rMcLI6wFnRHhcAzXRMBKPoAxvBykWxZcaQ/80/LMmc9yM/X23DYDDv9ePO2O+wktes5sSC54rFi2OAL1cdT04at/jEYIn93OKVHIzdcA6rrrOJmddxGd/jfnztf7dW4gh9fZmdiMAGLzGcfZ5vmHK5kMdNot8NIy1m/12b7/8gJmdaS3yE0AtGCLfYUF3jbXXF1OVYy5p9DTpFraxT+wxizBxJGhqnlYinTmHC/5Bfskv98CFbDYU7G/9l7jRi27/OrW
 rGMY4fbI
 U5g6n5rxfrTCOdZujJxy/PQHSv3iZYngyOcxZsCXvjirEFiiTWo+JJYze0VGLbz0G4QJGfEqRqQCwnAer0XEy4GoQSEEIcJAi0sllFHH/XZDjfrdtKnooyFz3sbwSzYQhFYEgdWjyFaKPUmiXWFZEhgZ/Iw8qF9e5ayLRfj5f7e6DRldNOOrjMOZfc7VOp9vHjMiar5GMMHM8KWOJfCRfWhk7nMnvjk1fuzWbD5TFsNv2K9J0LykhCKruo+/gfhIxeCeAIKcvauVsjJfjgBFNq4oifSol5dI4GHqRqB8s257f2JAjO6H5nc5kF4ZLP8wrVFrnVeNKOKBq+HaY4X0sDcimBZG7bWXXOrWG5+59ByzSQvwIu/LCltVDzM1OrJAIzeQnElmQbxDSk7I6MAjn7UJvCClbmJJtwcpy5UYZTA8339SqKVcZcTsQRvvLP/Owaorr
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The reclaim code open-codes the same memcg vs global choices in
several places: whether to read lruvec or node statistics, whether to
use the memcg swap limit or the global swap pool, and whether to read
per-memcg zone LRU sizes or zone state.

Pull these into named helpers declared in mm/vmscan.h
(reclaim_lruvec_page_state(), reclaim_nr_swap_pages() and
lruvec_zone_lru_size()) so the callers state the policy and the
mem_cgroup_disabled()/memcg branches live in one place.

Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 mm/vmscan.c | 50 ++++++++++++++------------------------------------
 mm/vmscan.h | 29 +++++++++++++++++++++++++++++
 2 files changed, 43 insertions(+), 36 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index bd966d911f04..8b7d1ad687ae 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -272,17 +272,9 @@ static inline bool reclaimable_anon_is_low(struct mem_cgroup *memcg,
 	if (!sc || (sc->gfp_mask & __GFP_IO))
 		return false;
 
-	if (memcg) {
-		struct lruvec *lruvec = mem_cgroup_lruvec(memcg, pgdat);
-
-		anon_pages = lruvec_page_state(lruvec, NR_INACTIVE_ANON) +
-			     lruvec_page_state(lruvec, NR_ACTIVE_ANON);
-		swapcache = lruvec_page_state(lruvec, NR_SWAPCACHE);
-	} else {
-		anon_pages = node_page_state(pgdat, NR_INACTIVE_ANON) +
-			     node_page_state(pgdat, NR_ACTIVE_ANON);
-		swapcache = node_page_state(pgdat, NR_SWAPCACHE);
-	}
+	anon_pages = reclaim_lruvec_page_state(memcg, pgdat, NR_INACTIVE_ANON) +
+		     reclaim_lruvec_page_state(memcg, pgdat, NR_ACTIVE_ANON);
+	swapcache = reclaim_lruvec_page_state(memcg, pgdat, NR_SWAPCACHE);
 
 	return swapcache < (anon_pages >> 6);
 }
@@ -298,24 +290,14 @@ static inline bool can_reclaim_anon_pages(struct mem_cgroup *memcg,
 					  int nid,
 					  struct scan_control *sc)
 {
-	if (memcg == NULL) {
-		/*
-		 * For non-memcg reclaim, is there space in any swap device?
-		 * And under GFP_NOIO, is there enough swapcached anon to make
-		 * scanning anon worthwhile?
-		 */
-		if (get_nr_swap_pages() > 0 &&
-		    !reclaimable_anon_is_low(memcg, nid, sc))
-			return true;
-	} else {
-		/*
-		 * Is the memcg below its swap limit, and under GFP_NOIO does
-		 * it have enough swapcached anon to make scanning worthwhile?
-		 */
-		if (mem_cgroup_get_nr_swap_pages(memcg) > 0 &&
-		    !reclaimable_anon_is_low(memcg, nid, sc))
-			return true;
-	}
+	/*
+	 * Is there space in any swap device (or, for memcg reclaim, below the
+	 * memcg's swap limit), and under GFP_NOIO does it have enough
+	 * swapcached anon to make scanning worthwhile?
+	 */
+	if (reclaim_nr_swap_pages(memcg) > 0 &&
+	    !reclaimable_anon_is_low(memcg, nid, sc))
+		return true;
 
 	/*
 	 * The page can not be swapped.
@@ -355,12 +337,8 @@ unsigned long lruvec_lru_size(struct lruvec *lruvec, enum lru_list lru, int zone
 	int zid;
 	struct zone *zone;
 
-	for_each_managed_zone_pgdat(zone, lruvec_pgdat(lruvec), zid, zone_idx) {
-		if (!mem_cgroup_disabled())
-			size += mem_cgroup_get_zone_lru_size(lruvec, lru, zid);
-		else
-			size += zone_page_state(zone, NR_ZONE_LRU_BASE + lru);
-	}
+	for_each_managed_zone_pgdat(zone, lruvec_pgdat(lruvec), zid, zone_idx)
+		size += lruvec_zone_lru_size(lruvec, zone, lru, zid);
 	return size;
 }
 
@@ -3218,7 +3196,7 @@ static int get_swappiness(struct lruvec *lruvec, struct scan_control *sc)
 		return 0;
 
 	if (!can_demote(pgdat->node_id, sc, memcg) &&
-	    mem_cgroup_get_nr_swap_pages(memcg) < MIN_LRU_BATCH)
+	    reclaim_nr_swap_pages(memcg) < MIN_LRU_BATCH)
 		return 0;
 
 	return swappiness;
diff --git a/mm/vmscan.h b/mm/vmscan.h
index a2c7e5446f97..aa0ad2c9ebcd 100644
--- a/mm/vmscan.h
+++ b/mm/vmscan.h
@@ -3,6 +3,7 @@
 #define _MM_VMSCAN_H
 
 #include <linux/gfp_types.h>
+#include <linux/memcontrol.h>
 #include <linux/mm_inline.h>
 #include <linux/nodemask.h>
 #include <linux/swap.h>
@@ -119,6 +120,34 @@ struct scan_control {
 	struct reclaim_state reclaim_state;
 };
 
+/*
+ * Named helpers for the recurring "is this a memcg reclaim or a global one"
+ * decisions, so callers do not have to open-code the mem_cgroup_disabled()
+ * and !memcg branches.
+ */
+static inline unsigned long reclaim_lruvec_page_state(const struct mem_cgroup *memcg,
+		struct pglist_data *pgdat, enum node_stat_item item)
+{
+	if (memcg)
+		return lruvec_page_state(mem_cgroup_lruvec(memcg, pgdat), item);
+	return node_page_state(pgdat, item);
+}
+
+static inline long reclaim_nr_swap_pages(const struct mem_cgroup *memcg)
+{
+	if (memcg)
+		return mem_cgroup_get_nr_swap_pages(memcg);
+	return get_nr_swap_pages();
+}
+
+static inline unsigned long lruvec_zone_lru_size(const struct lruvec *lruvec,
+		struct zone *zone, enum lru_list lru, int zone_idx)
+{
+	if (!mem_cgroup_disabled())
+		return mem_cgroup_get_zone_lru_size(lruvec, lru, zone_idx);
+	return zone_page_state(zone, NR_ZONE_LRU_BASE + lru);
+}
+
 #ifdef CONFIG_LRU_GEN
 /* Number of pages of @type in generation @seq below @max_zone */
 static inline unsigned long lruvec_gen_size(struct lru_gen_folio *lrugen,
-- 
2.34.1


