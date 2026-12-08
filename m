Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CF376606A336
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 21:42:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=a/WMBjtR
Received: by kanga.kvack.org (Postfix)
	id C1B086B05B5; Tue,  8 Dec 2026 16:42:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BCB6D6B05B7; Tue,  8 Dec 2026 16:42:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ABACB6B05B8; Tue,  8 Dec 2026 16:42:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 7A61C6B05B5
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 16:42:56 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 0B871C0260
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:42:56 +0000 (UTC)
X-FDA: 85522141152.03.FB44E04
Received: from mta0.migadu.com (out-227.mta0.migadu.com [91.218.175.227])
	by imf01.hostedemail.com (Postfix) with ESMTP id D67674000F
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:42:53 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="a/WMBjtR";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf01.hostedemail.com: domain of usama.arif@linux.dev designates 91.218.175.227 as permitted sender) smtp.mailfrom=usama.arif@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796766174;
	b=Ldp8KQANS5PD4XhkxH/zLjVPrxfQ+bvvJHAVSQAiALNqzMXdPk5gSY9FjtrtubhhROiOMT
	oAwdCF8+Ugb1KiDBmOVavgmLR6IQKWBg63QQAWI4c3/K3NaWQip4kZ9Q6JjhAD7dtd3uqM
	+mskufrcsRV+J5eFiWfw1FdKFWxRUlM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796766174;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=3kYVhBZ+N4JT6SDtKS4NfqdjRn7Z4Mt5/QJIXEWj4vM=;
	b=Y8GSdtRwD6hFQob+wGg6ZnW5gh+MmfNxgoj1gq0UQIynHGAJcJePkesHaUSxmVsUrJBfue
	yFnU5hhaTjgXjWUPIKqQZJugNDyUGXlE8Y2C88JzBAxVlTL9Zxx3B4wtzEbRQo7bKYF1gY
	V3LQMi/eIM6R70zs5d06/g/DzVXRC5U=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="a/WMBjtR";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf01.hostedemail.com: domain of usama.arif@linux.dev designates 91.218.175.227 as permitted sender) smtp.mailfrom=usama.arif@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=OCuRKrEWe9I7JWWtkLBhijPMb9P/OAHF5UNZVYV2JtQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796766172; v=1; x=1797370972;
 b=a/WMBjtROa/d/vC6ajKS9upHQfGDOqhhA02LpDiyKTWDEpyiXUbrKxhSocUUvUCWm34v9hKa
 HTzLipdybLvSe/0itCl+R17yh4/OUn5KElCxAM4xzF8bS90DD4AnCRhLTAN9ylUOS2tX9zTbMgc
 PVpZefkG/ET6SMT4bwFFVZ3k=
X-Envelope-To: linux-mm@kvack.org
Received: by mta12.migadu.com with ESMTPS id 542a2c32f37bf861;
	Tue, 08 Dec 2026 21:42:51 +0000
X-Mizu-Trace-ID: 542a2c32f37bf861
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
Date: Tue,  8 Dec 2026 13:42:48 -0800
Message-ID: <20261208214248.2212252-1-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 8smokxmhn4u8mn41z7oep461wuzudw8p
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: D67674000F
X-HE-Tag: 1796766173-195014
X-HE-Meta: U2FsdGVkX19gS1TRuqEwRX/HGiVI9w/2j3KeKhjiT5ekKVUlidoNYmAuwB9TuG/tK2oq1FMi3q1QdoQUm16qs1cuhiz833SRMHYT4uGxuKXbMaaWHpOyH0m0Rkx6tA6o30o1XDHH4JpZb8mRzJYkD3aXumesOyXvlH+6jeLJez+F5L5fuHL7jueqFqPY87kj5liZXTQPCai3lHaOrpdekxAA/sKAHvf5wSVQVLX5DYUc50Mb/q1028cc2uQgWj8NxHgYgVmLy7n6RpPlRrs6O6UjKPi/u0KzcB0DzU0juuONfoY4iejkFYL/xLtcVZXuY1LdonQ/AZreefWsb6ajs/Mq0qlwTALMJFoc3S169w02wwcbOS/AhrJ2C22Y7QCiyBLKRos17cX6KJ3BvG/C8BkPXWXo90Mul1ykyQALGtU0jpkE66OXZJIGmNIdS4eAnQpPZMR47nAXibJsGWEsNkaoW9qe/HsuqChrawItgUAiHIlwLtQummW0xoC+/beoFDhd9r5oreShXyMcPSmLmzNChsBcH1+BOMfKhKGoxTMxQp3DSt8oo2BAfuK5BR8ccPMUTzaRCvXK0gJAHH6k1bwmfKqRffvKOr7h+JVzMYSLVKXZbTHRqgrkdyypeROtOYiD28czlajYkcKHiE95Lgy9ez+FSqDiDokk8/d4ad7EdTx9umtb86R8KYDq7Jh05Lq9RIX58KzivLa9d+jr7gSXIa2qi4iSQiMMVdni8Z8TlQmj+5Wpn6m1V9/VjQywaxOxqDDmtioFVxKfiwCDX46RK/R1bpWYUtlrxgZHGGnwElHskvG6d48yjeaQFHSRrx66C51L6K19x3lF74LBeFnOHaPpUa7rtLq5APh7EgSVHtY2tC5fK+V2sDxOGX5wCs27cZFXSKq6tMQfl+QELsXx2Wh8Avp+9PFMZx18MbvcxarL2Gqs/QxKTycjXpmJy8xJ6aQN8d24pdbiG9s
 D6pTNU8b
 M+wFcZMuJsySJGYWcje0I2r6bXhY/z9wXiScLq0WJevm+DOyKZMYW7ebEBhiYaRIzQOdL6Ri99ZG5ndgkB/uQJBlekgt99af3VFbXnDzeEvuc5sEGlUk3fOmwNZxEmPeQCERaQB0pikEMkGHqceTJQWHtSyDk/Kyi1JYkq7mIZGinayrb0V9oYIuFmQFE5wb1damNXpq6+Hsa1WgoADd9/Re1TI8yu3QUCoAg+YgtYUJaEg+nrJD7uX086X5730Eh6pGju6jbTAsl32T0Z3rKwz49W0VMDP6gEVDG750r9fCuxRO7//8sudO9FqrEhJTEbV+AQuW51SiJVbN3W/D4fPLHPz89O2iyxi6uN3C+NOIW4Ry24YdzYL893y3v3VYA+XUuP2Y3YjUQQWnz+S9x3j2bML4VnahKFtDDk2uX2l0PvFjICkjVsvZXNa7utAbLYxdfj8am/QzFi1P179ZAPdRW1/II0FxZ5yBtfoq08n0izTM=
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
swap and memcg tables until all of its slots are free, and the zswap
xarray needs a node for every 64-slot range with an entry. Preferring
free clusters spreads long-lived entries across the device, so the
metadata grows with the device size rather than with the amount of
swapped memory.

On a Meta production host with a 256G swapfile behind zswap, replaying
two hours of swap slot allocations and frees with free-first populates
more than twice as many clusters as nonfull-first, ~180M of extra
metadata, and it is still taking fresh clusters at the end. Left
running, it would populate the whole swapfile, for 640M of swap and
memcg tables alone.

Let's fill nonfull clusters first for folios that swapout is unlikely
to write to the device: zswap is enabled and either writeback is
disabled for the folio's cgroup, or the zswap pool isn't full and
memory.zswap.max isn't 0 for the cgroup or an ancestor. Checking
writeback alone would miss the host above, whose workload has writeback
enabled but writes nothing to the device. Everything else keeps
free-first, including cgroups that swap to the device with
memory.zswap.max=0, and hibernation, which has no folio. Discard
devices keep spreading their writes. Pages that zswap rejects for other
reasons, or writes back later, may merge less well.

This is best effort: the current cluster is shared by all folios
swapped out on that CPU, or on the device for rotational disks, so the
check only decides where the next cluster comes from.

zswap's state and the cgroup settings can change at runtime, so
evaluate the policy once per allocation attempt. Otherwise, a change
between the two checks in cluster_alloc_swap_entry() could skip the
free list entirely.

Suggested-by: Nhat Pham <nphamcs@gmail.com>
Signed-off-by: Usama Arif <usama.arif@linux.dev>
---
v1 -> v2: https://lore.kernel.org/all/20261207210723.703678-1-usama.arif@linux.dev/
- Keep free-first for folios that will likely be written to the device:
  cgroups with memory.zswap.max=0 and swapout while the zswap pool is
  full, unless the cgroup has writeback disabled (Nhat)
- Restore free-first for hibernation, which has no folio
- Drop Nhat's Reviewed-by, since the patch changed enough (hope
  thats ok Nhat and you are ok to put Reviewed-by again if it
  looks good to you).
---
 include/linux/memcontrol.h |  5 +++++
 include/linux/zswap.h      |  6 ++++++
 mm/memcontrol.c            | 19 +++++++++++++++++++
 mm/swapfile.c              | 22 ++++++++++++++++------
 mm/zswap.c                 | 28 ++++++++++++++++++++++++++++
 5 files changed, 74 insertions(+), 6 deletions(-)

diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
index c683b1a15ae5a2..aaed2c5232e182 100644
--- a/include/linux/memcontrol.h
+++ b/include/linux/memcontrol.h
@@ -1971,6 +1971,7 @@ bool obj_cgroup_may_zswap(struct obj_cgroup *objcg);
 void obj_cgroup_charge_zswap(struct obj_cgroup *objcg, size_t size);
 void obj_cgroup_uncharge_zswap(struct obj_cgroup *objcg, size_t size);
 bool mem_cgroup_zswap_writeback_enabled(const struct mem_cgroup *memcg);
+bool mem_cgroup_zswap_max_is_zero(const struct mem_cgroup *memcg);
 #else
 static inline bool obj_cgroup_may_zswap(struct obj_cgroup *objcg)
 {
@@ -1989,6 +1990,10 @@ static inline bool mem_cgroup_zswap_writeback_enabled(const struct mem_cgroup *m
 	/* if zswap is disabled, do not block pages going to the swapping device */
 	return true;
 }
+static inline bool mem_cgroup_zswap_max_is_zero(const struct mem_cgroup *memcg)
+{
+	return false;
+}
 #endif
 
 
diff --git a/include/linux/zswap.h b/include/linux/zswap.h
index 94746fb71bb65c..2b2962f42334ac 100644
--- a/include/linux/zswap.h
+++ b/include/linux/zswap.h
@@ -34,6 +34,7 @@ void zswap_memcg_offline_cleanup(struct mem_cgroup *memcg);
 void zswap_lruvec_state_init(struct lruvec *lruvec);
 void zswap_folio_swapin(struct folio *folio);
 bool zswap_is_enabled(void);
+bool zswap_folio_skips_device(const struct folio *folio);
 bool zswap_never_enabled(void);
 bool zswap_is_present(swp_entry_t entry, unsigned int nr);
 #else
@@ -69,6 +70,11 @@ static inline bool zswap_is_enabled(void)
 	return false;
 }
 
+static inline bool zswap_folio_skips_device(const struct folio *folio)
+{
+	return false;
+}
+
 static inline bool zswap_never_enabled(void)
 {
 	return true;
diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index b75a61ddeded58..5891ec6d242b9e 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -6462,6 +6462,25 @@ bool mem_cgroup_zswap_writeback_enabled(const struct mem_cgroup *memcg)
 	return true;
 }
 
+/**
+ * mem_cgroup_zswap_max_is_zero - check whether memory.zswap.max disables zswap
+ * @memcg: memcg to check, or NULL
+ *
+ * Unlike obj_cgroup_may_zswap(), this ignores current usage.
+ *
+ * Context: RCU or a reference must keep @memcg alive.
+ * Return: true if memory.zswap.max is 0 for @memcg or one of its ancestors.
+ */
+bool mem_cgroup_zswap_max_is_zero(const struct mem_cgroup *memcg)
+{
+	for (; memcg && !mem_cgroup_is_root(memcg);
+	     memcg = parent_mem_cgroup(memcg))
+		if (!READ_ONCE(memcg->zswap_max))
+			return true;
+
+	return false;
+}
+
 static u64 zswap_current_read(struct cgroup_subsys_state *css,
 			      struct cftype *cft)
 {
diff --git a/mm/swapfile.c b/mm/swapfile.c
index d59fa82208620a..dc0a60c7894686 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -1025,12 +1025,20 @@ static bool __swap_cluster_alloc_entries(struct swap_info_struct *si,
 /*
  * Prefer a new cluster over a nonfull one if the device needs discard, to
  * spread out the writes, or if it is not synchronous, to keep the slots
- * of a swapout batch contiguous so that its writes can be merged.
+ * of a swapout batch contiguous so that its writes can be merged. Folios
+ * that zswap keeps off the device don't need that, so fill nonfull
+ * clusters first for them to keep the swap metadata compact.
  */
-static bool swap_prefer_free_cluster(struct swap_info_struct *si)
+static bool swap_prefer_free_cluster(struct swap_info_struct *si,
+				     struct folio *folio)
 {
-	return (si->flags & SWP_PAGE_DISCARD) ||
-	       !(si->flags & SWP_SYNCHRONOUS_IO);
+	if (si->flags & SWP_PAGE_DISCARD)
+		return true;
+	if (si->flags & SWP_SYNCHRONOUS_IO)
+		return false;
+	if (folio && zswap_folio_skips_device(folio))
+		return false;
+	return true;
 }
 
 /* Try use a new cluster for current CPU and allocate from it. */
@@ -1174,6 +1182,7 @@ static unsigned long cluster_alloc_swap_entry(struct swap_info_struct *si,
 	struct swap_cluster_info *ci;
 	unsigned int order = likely(folio) ? folio_order(folio) : 0;
 	unsigned int offset = SWAP_ENTRY_INVALID, found = SWAP_ENTRY_INVALID;
+	bool prefer_free;
 
 	/*
 	 * Swapfile is not block device so unable
@@ -1203,7 +1212,8 @@ static unsigned long cluster_alloc_swap_entry(struct swap_info_struct *si,
 	}
 
 new_cluster:
-	if (swap_prefer_free_cluster(si)) {
+	prefer_free = swap_prefer_free_cluster(si, folio);
+	if (prefer_free) {
 		found = alloc_swap_scan_list(si, &si->free_clusters, folio, false);
 		if (found)
 			goto done;
@@ -1215,7 +1225,7 @@ static unsigned long cluster_alloc_swap_entry(struct swap_info_struct *si,
 			goto done;
 	}
 
-	if (!swap_prefer_free_cluster(si)) {
+	if (!prefer_free) {
 		found = alloc_swap_scan_list(si, &si->free_clusters, folio, false);
 		if (found)
 			goto done;
diff --git a/mm/zswap.c b/mm/zswap.c
index 6a66b898ab4706..70a0504203f439 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -129,6 +129,34 @@ bool zswap_is_enabled(void)
 	return zswap_enabled;
 }
 
+/**
+ * zswap_folio_skips_device - check whether a folio will stay off the device
+ * @folio: folio about to be swapped out
+ *
+ * This is a hint: zswap_store() can still reject the folio for other reasons.
+ *
+ * Context: @folio must be locked. Does not sleep.
+ * Return: true if zswap is enabled and either writeback is disabled for the
+ * folio's cgroup, or the zswap pool isn't full and memory.zswap.max isn't 0
+ * for the cgroup or an ancestor.
+ */
+bool zswap_folio_skips_device(const struct folio *folio)
+{
+	struct mem_cgroup *memcg;
+	bool ret;
+
+	if (!zswap_enabled)
+		return false;
+
+	rcu_read_lock();
+	memcg = folio_memcg(folio);
+	ret = (!READ_ONCE(zswap_pool_reached_full) &&
+	       !mem_cgroup_zswap_max_is_zero(memcg)) ||
+	      !mem_cgroup_zswap_writeback_enabled(memcg);
+	rcu_read_unlock();
+	return ret;
+}
+
 bool zswap_never_enabled(void)
 {
 	return !static_branch_maybe(CONFIG_ZSWAP_DEFAULT_ON, &zswap_ever_enabled);
-- 
2.53.1-Meta


