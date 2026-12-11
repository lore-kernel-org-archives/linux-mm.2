Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 24E18606A688
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 14:56:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b=GBQa4nYU
Received: by kanga.kvack.org (Postfix)
	id 3EF936B05B6; Fri, 11 Dec 2026 09:55:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3518F6B05B7; Fri, 11 Dec 2026 09:55:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1A3F46B05B8; Fri, 11 Dec 2026 09:55:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D16826B05B6
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:55:58 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 617B51A0A13
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:55:58 +0000 (UTC)
X-FDA: 85532001996.07.AE817DB
Received: from relay.virtuozzo.com (relay.virtuozzo.com [130.117.225.111])
	by imf21.hostedemail.com (Postfix) with ESMTP id 6F8851C0004
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:55:56 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=virtuozzo.com header.s=relay header.b=GBQa4nYU;
	dmarc=pass (policy=quarantine) header.from=virtuozzo.com;
	spf=pass (imf21.hostedemail.com: domain of khorenko@virtuozzo.com designates 130.117.225.111 as permitted sender) smtp.mailfrom=khorenko@virtuozzo.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797000956;
	b=WwREIf/rjhKsR1pCcDMu5syC9ImB5vctU0BAMCW8ifDcy6fcdvqCxFAAFOLYqpqOSmK+yE
	C7cfhEFsL3oX1B5QMDcUsM2BeQwb0EdLQkd9xC88J2+8XbMi8LDExwSTKwFjvplcwxFxZa
	MXt880qhuSwTx7unrlRZlISVrVV4gKE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797000956;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DR3Vpg9YiLhhNJSezkKSnYy4gscVG7YX6CCpu9w2VgU=;
	b=M7sEE9stZkP7625VbKel9H3I4+YoTIcO1x013wGYvIQreJUr4kVfHcaG6VicDSLmZg91QW
	Hy+w+DCBEb7yxQLQesZUEzlzWVEId6eGNAOatyWey/mV3WYail/8iofidOIZ10cjM1E95K
	fxKgwwJQjEhHV96Jf31ty17y/n6BvDU=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=virtuozzo.com header.s=relay header.b=GBQa4nYU;
	dmarc=pass (policy=quarantine) header.from=virtuozzo.com;
	spf=pass (imf21.hostedemail.com: domain of khorenko@virtuozzo.com designates 130.117.225.111 as permitted sender) smtp.mailfrom=khorenko@virtuozzo.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=virtuozzo.com; s=relay; h=Message-Id:Content-Type:MIME-Version:Subject:Date
	:From; bh=DR3Vpg9YiLhhNJSezkKSnYy4gscVG7YX6CCpu9w2VgU=; b=GBQa4nYUc6+Kfjwjldq
	4S5H2asmZPXt2VbOvjAeQoinX2ZFbjZL3G/yOfX6ph9TGewSqg76N4bFV7DqG1rw/CBLem8l0P4dI
	BjGJ7Hbt86gNDa7vyVFhTNXmIp7yWM69gbVPVH9xjZJQT18/ijrzXJ4QOCrYe4yeU9EcK9vBNwGTg
	8d5M4ot6KflnjUZEt0mVb+taBwmQF6sdhdAqnBUrEzhcCw9EBEsl/Lj1KyuD6k1gMLHjo/ujmqfGN
	q8F03lBjwmEmYtx2SmPJaIZzaXXulg6oTDVz98ulcAxlS0u8t/2PTx4bfGw1/69M40tYmSBlGR6Ed
	YqMha0BimrVKoow==;
Received: from ch-demo-asa.virtuozzo.com ([130.117.225.8] helo=f0.sw.ru)
	by relay.virtuozzo.com with esmtp (Exim 4.96)
	(envelope-from <khorenko@virtuozzo.com>)
	id 1xc21Y-00Guy7-2g;
	Fri, 11 Dec 2026 15:55:36 +0100
From: Konstantin Khorenko <khorenko@virtuozzo.com>
Date: Fri, 11 Dec 2026 15:55:35 +0100
Subject: [PATCH v3 1/4] mm/shrinker: keep the per-memcg shrinker units in
 an xarray
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-b4-prep-vstor-144717-per-memcg-shrinker-units-on-demand-xarray-v3-1-3681ba9901b2@virtuozzo.com>
References: <20261211-b4-prep-vstor-144717-per-memcg-shrinker-units-on-demand-xarray-v3-0-3681ba9901b2@virtuozzo.com>
In-Reply-To: <20261211-b4-prep-vstor-144717-per-memcg-shrinker-units-on-demand-xarray-v3-0-3681ba9901b2@virtuozzo.com>
To: Andrew Morton <akpm@linux-foundation.org>, 
 Dave Chinner <david@fromorbit.com>, Qi Zheng <qi.zheng@linux.dev>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Muchun Song <muchun.song@linux.dev>, Johannes Weiner <hannes@cmpxchg.org>, 
 Michal Hocko <mhocko@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>, 
 Harry Yoo <harry@kernel.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 cgroups@vger.kernel.org, Konstantin Khorenko <khorenko@virtuozzo.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=16889;
 i=khorenko@virtuozzo.com; h=from:subject:message-id;
 bh=7hJy8DnISR7U/yOwVP09xdVM6nimde+DEg0ocGKz48w=;
 b=owEBbQKS/ZANAwAKAVGWCkf5YVwqAcsmYgBrHA7q1Uo+0KRsDWKyrrLvKHmUL8dEuxuWHoKL7
 GpCadenneuJAjMEAAEKAB0WIQRWD23IPcXT0GO9CCxRlgpH+WFcKgUCaxwO6gAKCRBRlgpH+WFc
 KnwuD/4mqxG/VLOpRa7rpvsEuhc/i9/HmbpM+3fhWsIAyENWgTOtI5R3YyjK3VNvfuDjtn8Ka4i
 K5k9C4vjVTFJZQwjFRD9vb40xgGvYW3OL/eu7ORDRU7AJqJRdM201/MNpQwpKeNh58DFYMNVnQN
 nagrU2AKYRYqdW88nAZytZduIz6duV5a63eVH1+5pOfOg8xks3ua9bnKTJpz4ILTfw0mU4zOfel
 /6stJEPWVafK9Q5ym8LUnpsKZZLECKgHfISc1Nt376Ysed5LP6kOonQ89pHRGnChGy8dqxLYiyO
 fl6MBrK+TZJcnX4LsIjnH3H59NUjrg/JMv3mqrrEiGbqmVKD1hR+fmdhS6nd0+ZcJlgj63WeMrU
 TyfXBfLwbuwojbSeG6mgQ63ruPnIDFLkpJGGUTRafG09mz6SFZ5Sa33T3oP/bAHLkbKL4WEKQmG
 +IdBfc96GYe/b9+1Qovi3GTSQ8xZYjFG+gES7HV0ZMvUwHtm90wupBM9XT+vDwsTRFGgqv9woF7
 zB1oqwC+ogUZmc8BZxBaGgzC9NPSnT6q7WDmg4Zg3Ebu/G4LviAfGIFW8c5Tc8ptbVShO+XVmVo
 tOyrWUSJxca6FmUBtp2SXO9e3L1DjTLuyJNexxyzt59aD7TnZ8ZQ7rN3B84Y9oyavhEG3Ltqonq
 nRPY1bOYPrRHqzQ==
X-Developer-Key: i=khorenko@virtuozzo.com; a=openpgp;
 fpr=560F6DC83DC5D3D063BD082C51960A47F9615C2A
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: bpaxpa69yjizkdh83whm46kmb5n97zyw
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 6F8851C0004
X-HE-Tag: 1797000956-569948
X-HE-Meta: U2FsdGVkX19qdnpsrSUsKQKBPTONmAhiSPymKlntG/OUC4MnWrycnhU/XVOPHi7LwMDvsHP5G35QnhdYv344WkX35VjynW8kCeMEPtE95RWu0c/7vJA5lTXkcRUd0xuA6AJS43of0ZQc3WSHVZbKIWXhz5HxEctzLLwMgmP28I/USY6iojorSMQAyLDVVYRGiSz+AZtbQQ1tqoaowRpwkeNdbiQ7nCLT8/+LmmeZVMHK/VcvhUQsKoHOeOKF6H0L0AHYN/mrEF7VI3raVi6IRlzYIf8fdkCWT8HJ4/grHjqZfIPRFyJFWPnt4fpikdLGVX/tobKKB1yxcj/aA0/MVTJGTniIZQoKO9dTRmY6JWoAhI8h+M4N5nziEFVorMcBjELXSubDVlFzpR/2UGfrEJcHH6vpDzjubvw/RC1Q/kfey9oYf9gWl4m47AzYRPDYcMPwFXPSLjMOSrRF+FGfuCo2zhgskMOH5xGQYw/DjSTrPNP3oWPXNPUPpVSvQw7L8GCwjD3GnNjCUE3DvOe5ps0XTdaMGozg78xxtK3XdgItHiA98V9qG7p+bs3LYCunhHVySq67BYZLq7nuNYgxKZN7sFSpRyU8RAJvgJlkiK68UWXsuP8DlmLsOmMrFeo30HrcPyHuKa0Ng0b8RpyBQAPrsn3WqT1qIAj3vejfvtYDk98UB23P60vNlJqXsYcXDSkYXXPvJAcGDxcG9GH3cfkN9ybtVpcaRC470rlKbKNYLpk252dm3DOa8gavOjrCkpWehsTEyizSQCwb1kQVXtDvgegABt0rAm6rKoz6mkUqnyNQ0na5eGtExhzxFhAeQbtxusioEJ7mAlPkuM3EJzwyNCAARB8PJDtjP1yl3JS1UclM/tnrPBCqVdEgnQ8hqIgoX4TrGdH1SxPKz0R2F95DMzUQDcVR4seWnDYRAPAXD9G6B+GXET4uAWX3ado1cLXcXutZ02wa344iu3F
 4/gVcvUG
 e2bOoge3xOXyoPp8tBpnAqusD3SRiqRc7tdBfeKh6L0QsaW9+GJRfXW697FD18NrZ7x6vk+FoszrX05dOpUrfI1gLDJuol1LWJLy1Sl+W57AnRzE+5Go74SWMUninS8Ivef3FWPQa8wUV2MJ2FAs6Mpn4/7N22yoRzM+EnJTUs3s6OJABbEyKkzBAKvt46uJiQX8PgALeW7nJ1Tw6PSfeiHRTUwN6dwubiDIpzXgjRtmOCI6VRRHNtgHfIaxIjC5P0vpYIKjf+tGFOVi6vEgYdxPik5jvRL4R5gJbtdc5yxV4wy9YbzYL2qHXdDSUBeAARHiXSGaSqniXKgQEnvpCUYxTTYwMk9sGBr2hN0tL8DF7QFSEhc82oBmcv5M2LrxR6iBbxgaY7eC3TK6Q/9ezI7ja281U/kVVrOiGxJ2PAS20ZiVNo8QrsDfbYVoXYu05C7IfjiO/SEREd/j9hQ+d/Zj40HODsL1twxgZ4o6O+VSTbEw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Every memory cgroup keeps, per NUMA node, an array of pointers to its
shrinker_info_units, sized for shrinker_nr_max ids. shrinker_nr_max is
the highest memcg-aware shrinker id ever handed out; every superblock
takes one, and it never comes down.

Keep the units in an xarray per memcg and node instead. Every memcg
then holds just the units it has, not an array sized for the host,
and growing shrinker_nr_max touches nothing that already exists.

The units are still allocated for every memcg up front.

Signed-off-by: Konstantin Khorenko <khorenko@virtuozzo.com>
---
 include/linux/memcontrol.h |   5 +-
 include/linux/shrinker.h   |   6 -
 mm/memcontrol.c            |   3 +-
 mm/shrinker.c              | 311 ++++++++++++++-------------------------------
 4 files changed, 100 insertions(+), 225 deletions(-)

diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
index c0833d853da1d..1835c5ef63f31 100644
--- a/include/linux/memcontrol.h
+++ b/include/linux/memcontrol.h
@@ -24,6 +24,7 @@
 #include <linux/page-flags.h>
 #include <linux/shrinker.h>
 #include <linux/irq_work_types.h>
+#include <linux/xarray.h>
 
 struct mem_cgroup;
 struct obj_cgroup;
@@ -83,14 +84,14 @@ struct mem_cgroup_reclaim_iter {
  * per-node information in memory controller.
  */
 struct mem_cgroup_per_node {
-	/* Set when the memcg is created, then only read. */
+	/* Set when the memcg is created, then mostly read. */
 	__cacheline_group_begin_aligned(memcg_pn_read_mostly);
 	struct mem_cgroup	*memcg;		/* Back pointer, we cannot */
 						/* use container_of	   */
 
 	struct lruvec_stats_percpu __percpu	*lruvec_stats_percpu;
 	struct lruvec_stats			*lruvec_stats;
-	struct shrinker_info __rcu	*shrinker_info;
+	struct xarray			shrinker_units;
 	struct obj_cgroup __rcu		*objcg;
 
 	__cacheline_group_end_aligned(memcg_pn_read_mostly);
diff --git a/include/linux/shrinker.h b/include/linux/shrinker.h
index 1a00be90d93a9..2eae68a7ff6c5 100644
--- a/include/linux/shrinker.h
+++ b/include/linux/shrinker.h
@@ -18,12 +18,6 @@ struct shrinker_info_unit {
 	DECLARE_BITMAP(map, SHRINKER_UNIT_BITS);
 };
 
-struct shrinker_info {
-	struct rcu_head rcu;
-	int map_nr_max;
-	struct shrinker_info_unit *unit[];
-};
-
 /*
  * This struct is used to pass information from page reclaim to the shrinkers.
  * We consolidate the values for easier extension later.
diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 3db9a0084198f..447fcf6a18240 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -4262,6 +4262,7 @@ static bool alloc_mem_cgroup_per_node_info(struct mem_cgroup *memcg, int node)
 	INIT_LIST_HEAD(&pn->objcg_list);
 
 	lruvec_init(&pn->lruvec);
+	xa_init(&pn->shrinker_units);
 	pn->memcg = memcg;
 
 	memcg->nodeinfo[node] = pn;
@@ -5976,7 +5977,7 @@ static void __init memcg_struct_check(void)
 	CACHELINE_ASSERT_GROUP_MEMBER(struct mem_cgroup_per_node,
 				      memcg_pn_read_mostly, lruvec_stats);
 	CACHELINE_ASSERT_GROUP_MEMBER(struct mem_cgroup_per_node,
-				      memcg_pn_read_mostly, shrinker_info);
+				      memcg_pn_read_mostly, shrinker_units);
 	CACHELINE_ASSERT_GROUP_MEMBER(struct mem_cgroup_per_node,
 				      memcg_pn_read_mostly, objcg);
 
diff --git a/mm/shrinker.c b/mm/shrinker.c
index 4fbdade6d2f6d..8881d9b33f578 100644
--- a/mm/shrinker.c
+++ b/mm/shrinker.c
@@ -19,48 +19,66 @@ void __init shrinker_unit_cache_init(void)
 	shrinker_unit_cachep = KMEM_CACHE(shrinker_info_unit, SLAB_PANIC);
 }
 
-static inline int shrinker_unit_size(int nr_items)
+static inline int shrinker_id_to_index(int shrinker_id)
 {
-	return (DIV_ROUND_UP(nr_items, SHRINKER_UNIT_BITS) * sizeof(struct shrinker_info_unit *));
+	return shrinker_id / SHRINKER_UNIT_BITS;
 }
 
-static inline void shrinker_unit_free(struct shrinker_info *info, int start)
+static inline int shrinker_id_to_offset(int shrinker_id)
 {
-	struct shrinker_info_unit **unit;
-	int nr, i;
+	return shrinker_id % SHRINKER_UNIT_BITS;
+}
 
-	if (!info)
-		return;
+static inline int calc_shrinker_id(int index, int offset)
+{
+	return index * SHRINKER_UNIT_BITS + offset;
+}
 
-	unit = info->unit;
-	nr = DIV_ROUND_UP(info->map_nr_max, SHRINKER_UNIT_BITS);
+static struct shrinker_info_unit *shrinker_unit_lookup(struct mem_cgroup *memcg,
+						       int nid, int shrinker_id)
+{
+	return xa_load(&memcg->nodeinfo[nid]->shrinker_units,
+		       shrinker_id_to_index(shrinker_id));
+}
 
-	for (i = start; i < nr; i++) {
-		if (!unit[i])
-			break;
+/*
+ * A memcg is visible to expand_shrinker_info() before it goes online, so
+ * a unit may already be there from either side.
+ */
+static int shrinker_unit_install(struct mem_cgroup *memcg, int nid, int index)
+{
+	struct xarray *units = &memcg->nodeinfo[nid]->shrinker_units;
+	struct shrinker_info_unit *unit;
+	int ret;
 
-		kmem_cache_free(shrinker_unit_cachep, unit[i]);
-		unit[i] = NULL;
-	}
+	if (xa_load(units, index))
+		return 0;
+
+	unit = kmem_cache_alloc_node(shrinker_unit_cachep,
+				     GFP_KERNEL | __GFP_ZERO, nid);
+	if (!unit)
+		return -ENOMEM;
+
+	ret = xa_insert(units, index, unit, GFP_KERNEL);
+	if (ret)
+		kmem_cache_free(shrinker_unit_cachep, unit);
+
+	return ret;
 }
 
-static inline int shrinker_unit_alloc(struct shrinker_info *new,
-				       struct shrinker_info *old, int nid)
+static int shrinker_units_install(struct mem_cgroup *memcg, int start, int end)
 {
-	struct shrinker_info_unit *unit;
-	int nr = DIV_ROUND_UP(new->map_nr_max, SHRINKER_UNIT_BITS);
-	int start = old ? DIV_ROUND_UP(old->map_nr_max, SHRINKER_UNIT_BITS) : 0;
-	int i;
-
-	for (i = start; i < nr; i++) {
-		unit = kmem_cache_alloc_node(shrinker_unit_cachep,
-					     GFP_KERNEL | __GFP_ZERO, nid);
-		if (!unit) {
-			shrinker_unit_free(new, start);
-			return -ENOMEM;
-		}
+	int nid;
+
+	for_each_node(nid) {
+		int index;
 
-		new->unit[i] = unit;
+		for (index = start; index < end; index++) {
+			int ret = shrinker_unit_install(memcg, nid, index);
+
+			if (ret)
+				return ret;
+		}
 	}
 
 	return 0;
@@ -68,18 +86,18 @@ static inline int shrinker_unit_alloc(struct shrinker_info *new,
 
 static void __free_shrinker_info(struct mem_cgroup *memcg)
 {
-	struct mem_cgroup_per_node *pn;
-	struct shrinker_info *info;
 	int nid;
 
 	lockdep_assert_held(&shrinker_mutex);
 
 	for_each_node(nid) {
-		pn = memcg->nodeinfo[nid];
-		info = rcu_dereference_protected(pn->shrinker_info, true);
-		shrinker_unit_free(info, 0);
-		kvfree(info);
-		rcu_assign_pointer(pn->shrinker_info, NULL);
+		struct xarray *units = &memcg->nodeinfo[nid]->shrinker_units;
+		struct shrinker_info_unit *unit;
+		unsigned long index;
+
+		xa_for_each(units, index, unit)
+			kmem_cache_free(shrinker_unit_cachep, unit);
+		xa_destroy(units);
 	}
 }
 
@@ -92,82 +110,22 @@ void free_shrinker_info(struct mem_cgroup *memcg)
 
 int alloc_shrinker_info(struct mem_cgroup *memcg)
 {
-	int nid, ret = 0;
-	int array_size = 0;
+	int ret;
 
 	mutex_lock(&shrinker_mutex);
-	array_size = shrinker_unit_size(shrinker_nr_max);
-	for_each_node(nid) {
-		struct shrinker_info *info = kvzalloc_node(sizeof(*info) + array_size,
-							   GFP_KERNEL, nid);
-		if (!info)
-			goto err;
-		info->map_nr_max = shrinker_nr_max;
-		if (shrinker_unit_alloc(info, NULL, nid)) {
-			kvfree(info);
-			goto err;
-		}
-		rcu_assign_pointer(memcg->nodeinfo[nid]->shrinker_info, info);
-	}
+	ret = shrinker_units_install(memcg, 0,
+				     shrinker_id_to_index(shrinker_nr_max));
+	if (ret)
+		__free_shrinker_info(memcg);
 	mutex_unlock(&shrinker_mutex);
 
 	return ret;
-
-err:
-	__free_shrinker_info(memcg);
-	mutex_unlock(&shrinker_mutex);
-	return -ENOMEM;
-}
-
-static struct shrinker_info *shrinker_info_protected(struct mem_cgroup *memcg,
-						     int nid)
-{
-	return rcu_dereference_protected(memcg->nodeinfo[nid]->shrinker_info,
-					 lockdep_is_held(&shrinker_mutex));
-}
-
-static int expand_one_shrinker_info(struct mem_cgroup *memcg, int new_size,
-				    int old_size, int new_nr_max)
-{
-	struct shrinker_info *new, *old;
-	struct mem_cgroup_per_node *pn;
-	int nid;
-
-	for_each_node(nid) {
-		pn = memcg->nodeinfo[nid];
-		old = shrinker_info_protected(memcg, nid);
-		/* Not yet online memcg */
-		if (!old)
-			return 0;
-
-		/* Already expanded this shrinker_info */
-		if (new_nr_max <= old->map_nr_max)
-			continue;
-
-		new = kvzalloc_node(sizeof(*new) + new_size, GFP_KERNEL, nid);
-		if (!new)
-			return -ENOMEM;
-
-		new->map_nr_max = new_nr_max;
-
-		memcpy(new->unit, old->unit, old_size);
-		if (shrinker_unit_alloc(new, old, nid)) {
-			kvfree(new);
-			return -ENOMEM;
-		}
-
-		rcu_assign_pointer(pn->shrinker_info, new);
-		kvfree_rcu(old, rcu);
-	}
-
-	return 0;
 }
 
 static int expand_shrinker_info(int new_id)
 {
 	int ret = 0;
 	int new_nr_max = round_up(new_id + 1, SHRINKER_UNIT_BITS);
-	int new_size, old_size = 0;
 	struct mem_cgroup *memcg;
 
 	if (!root_mem_cgroup)
@@ -175,13 +133,11 @@ static int expand_shrinker_info(int new_id)
 
 	lockdep_assert_held(&shrinker_mutex);
 
-	new_size = shrinker_unit_size(new_nr_max);
-	old_size = shrinker_unit_size(shrinker_nr_max);
-
 	memcg = mem_cgroup_iter(NULL, NULL, NULL);
 	do {
-		ret = expand_one_shrinker_info(memcg, new_size, old_size,
-					       new_nr_max);
+		ret = shrinker_units_install(memcg,
+					     shrinker_id_to_index(shrinker_nr_max),
+					     shrinker_id_to_index(new_nr_max));
 		if (ret) {
 			mem_cgroup_iter_break(NULL, memcg);
 			goto out;
@@ -194,38 +150,20 @@ static int expand_shrinker_info(int new_id)
 	return ret;
 }
 
-static inline int shrinker_id_to_index(int shrinker_id)
-{
-	return shrinker_id / SHRINKER_UNIT_BITS;
-}
-
-static inline int shrinker_id_to_offset(int shrinker_id)
+void set_shrinker_bit(struct mem_cgroup *memcg, int nid, int shrinker_id)
 {
-	return shrinker_id % SHRINKER_UNIT_BITS;
-}
+	struct shrinker_info_unit *unit;
 
-static inline int calc_shrinker_id(int index, int offset)
-{
-	return index * SHRINKER_UNIT_BITS + offset;
-}
+	if (shrinker_id < 0 || !memcg || mem_cgroup_is_root(memcg))
+		return;
 
-void set_shrinker_bit(struct mem_cgroup *memcg, int nid, int shrinker_id)
-{
-	if (shrinker_id >= 0 && memcg && !mem_cgroup_is_root(memcg)) {
-		struct shrinker_info *info;
+	unit = shrinker_unit_lookup(memcg, nid, shrinker_id);
+	if (WARN_ON_ONCE(!unit))
+		return;
 
-		rcu_read_lock();
-		info = rcu_dereference(memcg->nodeinfo[nid]->shrinker_info);
-		if (!WARN_ON_ONCE(shrinker_id >= info->map_nr_max)) {
-			struct shrinker_info_unit *unit;
-
-			unit = info->unit[shrinker_id_to_index(shrinker_id)];
-			/* Pairs with smp mb in shrink_slab() */
-			smp_mb__before_atomic();
-			set_bit(shrinker_id_to_offset(shrinker_id), unit->map);
-		}
-		rcu_read_unlock();
-	}
+	/* Pairs with smp mb in shrink_slab() */
+	smp_mb__before_atomic();
+	set_bit(shrinker_id_to_offset(shrinker_id), unit->map);
 }
 
 static DEFINE_IDR(shrinker_idr);
@@ -270,52 +208,44 @@ static void shrinker_memcg_remove(struct shrinker *shrinker)
 static long xchg_nr_deferred_memcg(int nid, struct shrinker *shrinker,
 				   struct mem_cgroup *memcg)
 {
-	struct shrinker_info *info;
 	struct shrinker_info_unit *unit;
-	long nr_deferred;
 
-	rcu_read_lock();
-	info = rcu_dereference(memcg->nodeinfo[nid]->shrinker_info);
-	unit = info->unit[shrinker_id_to_index(shrinker->id)];
-	nr_deferred = atomic_long_xchg(&unit->nr_deferred[shrinker_id_to_offset(shrinker->id)], 0);
-	rcu_read_unlock();
+	unit = shrinker_unit_lookup(memcg, nid, shrinker->id);
+	if (WARN_ON_ONCE(!unit))
+		return 0;
 
-	return nr_deferred;
+	return atomic_long_xchg(&unit->nr_deferred[shrinker_id_to_offset(shrinker->id)], 0);
 }
 
 static long add_nr_deferred_memcg(long nr, int nid, struct shrinker *shrinker,
 				  struct mem_cgroup *memcg)
 {
-	struct shrinker_info *info;
 	struct shrinker_info_unit *unit;
-	long nr_deferred;
 
-	rcu_read_lock();
-	info = rcu_dereference(memcg->nodeinfo[nid]->shrinker_info);
-	unit = info->unit[shrinker_id_to_index(shrinker->id)];
-	nr_deferred =
-		atomic_long_add_return(nr, &unit->nr_deferred[shrinker_id_to_offset(shrinker->id)]);
-	rcu_read_unlock();
+	unit = shrinker_unit_lookup(memcg, nid, shrinker->id);
+	if (WARN_ON_ONCE(!unit))
+		return 0;
 
-	return nr_deferred;
+	return atomic_long_add_return(nr, &unit->nr_deferred[shrinker_id_to_offset(shrinker->id)]);
 }
 
 void reparent_shrinker_deferred(struct mem_cgroup *memcg)
 {
-	int nid, index, offset;
-	long nr;
 	struct mem_cgroup *parent = parent_mem_cgroup(memcg);
-	struct shrinker_info *child_info, *parent_info;
 	struct shrinker_info_unit *child_unit, *parent_unit;
+	unsigned long index;
+	int nid, offset;
+	long nr;
 
 	/* Prevent from concurrent shrinker_info expand */
 	mutex_lock(&shrinker_mutex);
 	for_each_node(nid) {
-		child_info = shrinker_info_protected(memcg, nid);
-		parent_info = shrinker_info_protected(parent, nid);
-		for (index = 0; index < shrinker_id_to_index(child_info->map_nr_max); index++) {
-			child_unit = child_info->unit[index];
-			parent_unit = parent_info->unit[index];
+		struct xarray *parent_units = &parent->nodeinfo[nid]->shrinker_units;
+
+		xa_for_each(&memcg->nodeinfo[nid]->shrinker_units, index, child_unit) {
+			parent_unit = xa_load(parent_units, index);
+			if (WARN_ON_ONCE(!parent_unit))
+				continue;
 			for (offset = 0; offset < SHRINKER_UNIT_BITS; offset++) {
 				nr = atomic_long_read(&child_unit->nr_deferred[offset]);
 				atomic_long_add(nr, &parent_unit->nr_deferred[offset]);
@@ -485,61 +415,14 @@ static unsigned long do_shrink_slab(struct shrink_control *shrinkctl,
 static unsigned long shrink_slab_memcg(gfp_t gfp_mask, int nid,
 			struct mem_cgroup *memcg, int priority)
 {
-	struct shrinker_info *info;
-	unsigned long ret, freed = 0;
-	int offset, index = 0;
+	struct shrinker_info_unit *unit;
+	unsigned long index, ret, freed = 0;
+	int offset;
 
 	if (!mem_cgroup_online(memcg))
 		return 0;
 
-	/*
-	 * lockless algorithm of memcg shrink.
-	 *
-	 * The shrinker_info may be freed asynchronously via RCU in the
-	 * expand_one_shrinker_info(), so the rcu_read_lock() needs to be used
-	 * to ensure the existence of the shrinker_info.
-	 *
-	 * The shrinker_info_unit is never freed unless its corresponding memcg
-	 * is destroyed. Here we already hold the refcount of memcg, so the
-	 * memcg will not be destroyed, and of course shrinker_info_unit will
-	 * not be freed.
-	 *
-	 * So in the memcg shrink:
-	 *  step 1: use rcu_read_lock() to guarantee existence of the
-	 *          shrinker_info.
-	 *  step 2: after getting shrinker_info_unit we can safely release the
-	 *          RCU lock.
-	 *  step 3: traverse the bitmap and calculate shrinker_id
-	 *  step 4: use rcu_read_lock() to guarantee existence of the shrinker.
-	 *  step 5: use shrinker_id to find the shrinker, then use
-	 *          shrinker_try_get() to guarantee existence of the shrinker,
-	 *          then we can release the RCU lock to do do_shrink_slab() that
-	 *          may sleep.
-	 *  step 6: do shrinker_put() paired with step 5 to put the refcount,
-	 *          if the refcount reaches 0, then wake up the waiter in
-	 *          shrinker_free() by calling complete().
-	 *          Note: here is different from the global shrink, we don't
-	 *                need to acquire the RCU lock to guarantee existence of
-	 *                the shrinker, because we don't need to use this
-	 *                shrinker to traverse the next shrinker in the bitmap.
-	 *  step 7: we have already exited the read-side of rcu critical section
-	 *          before calling do_shrink_slab(), the shrinker_info may be
-	 *          released in expand_one_shrinker_info(), so go back to step 1
-	 *          to reacquire the shrinker_info.
-	 */
-again:
-	rcu_read_lock();
-	info = rcu_dereference(memcg->nodeinfo[nid]->shrinker_info);
-	if (unlikely(!info))
-		goto unlock;
-
-	if (index < shrinker_id_to_index(info->map_nr_max)) {
-		struct shrinker_info_unit *unit;
-
-		unit = info->unit[index];
-
-		rcu_read_unlock();
-
+	xa_for_each(&memcg->nodeinfo[nid]->shrinker_units, index, unit) {
 		for_each_set_bit(offset, unit->map, SHRINKER_UNIT_BITS) {
 			struct shrink_control sc = {
 				.gfp_mask = gfp_mask,
@@ -594,12 +477,8 @@ static unsigned long shrink_slab_memcg(gfp_t gfp_mask, int nid,
 			freed += ret;
 			shrinker_put(shrinker);
 		}
-
-		index++;
-		goto again;
 	}
-unlock:
-	rcu_read_unlock();
+
 	return freed;
 }
 #else /* !CONFIG_MEMCG */

-- 
2.43.0


