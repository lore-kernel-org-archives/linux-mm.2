Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CE138606A329
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 14:15:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XJwnSVdn
Received: by kanga.kvack.org (Postfix)
	id 031F26B05C2; Thu, 17 Dec 2026 09:15:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F28236B05C3; Thu, 17 Dec 2026 09:15:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E14B86B05C5; Thu, 17 Dec 2026 09:15:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B552F6B05C2
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 09:15:21 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 45303A7C60
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 14:15:20 +0000 (UTC)
X-FDA: 85553672400.26.4AA3A62
Received: from mta1.migadu.com (out-110.mta1.migadu.com [95.215.58.110])
	by imf28.hostedemail.com (Postfix) with ESMTP id DE419C0021
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 14:15:17 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=XJwnSVdn;
	spf=pass (imf28.hostedemail.com: domain of usama.arif@linux.dev designates 95.215.58.110 as permitted sender) smtp.mailfrom=usama.arif@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797516918;
	b=5sWIFQETnkxrCSpIXIgcMLU7lBLrL0VcUjQnIyG/HFpv0mzy/CGUlyXQ//aTvjbQCmzPN+
	henbSgBwysdX/jXUtgyQInKSIAPUYEJmlMv4GMMsjJGsRU/dyINoWxPzo4L3/bIDMNvo4w
	W0UjVyBoCeJpebbyFbybVPsLK6N7ins=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797516918;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=TnnwCXcngpqU7eT8YCsX/qsrPBqHp5jkHjUVyaTgv0Q=;
	b=nQDzR3hUOfSgMQ2C9kkIS0daVLzsigqNrqoDm8WDc7YYihLXrHF0GmOzi6XU+lgpxmmGu0
	QODjLZEjzlDDSzSIBexAdbF6yKuVTJRIbRMS6NGuC8rEWSGbmPipm2Pj0AlK9JIWrzvffr
	5sGnthwQvb59wQuB1J0Z9WGjNj1N+CA=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=XJwnSVdn;
	spf=pass (imf28.hostedemail.com: domain of usama.arif@linux.dev designates 95.215.58.110 as permitted sender) smtp.mailfrom=usama.arif@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=l/rzhajAW6TLfYMLvO208vAxwjymBG4D5bxt8xRXFRU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797516916; v=1; x=1798121716;
 b=XJwnSVdn0TANOuk4KZ6MUoK160Lhztvtc3iYG6zCiZwdipsZpV8aptPee/SIpqwo2ibyCGwq
 q1lOwUVnq/tU2/31VccYC+0i7isBTwuZhqqx6Tzfz56gxyxwLVfZxF8HzzmnfZmHMLxAgxF3cNy
 3lQH1pXNtQoHAvhzdfWsDKiY=
X-Envelope-To: linux-mm@kvack.org
Received: by mta12.migadu.com with ESMTPS id 3d03c78c89bf221c;
	Thu, 17 Dec 2026 14:15:15 +0000
X-Mizu-Trace-ID: 3d03c78c89bf221c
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
Subject: [PATCH v3] mm, swap: prefer nonfull clusters when zswap is enabled
Date: Thu, 17 Dec 2026 06:15:11 -0800
Message-ID: <20261217141511.3973653-1-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: DE419C0021
X-Rspam-User:
X-Stat-Signature: wapdwzaiguedpak6q5tuxnjgetn6op1r
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797516917-746858
X-HE-Meta: U2FsdGVkX18w1QH6hyH/9mMHPXpcb1NDOxLgroZm6Vy/XVq6OzZucETlK6q1yVxSUegoeB2aM8AM2oHBVP3dxVBatpvewnQirmIgg3UzulGdzKvji50/HSFwTTGs3/uFnBYfhBPAJQbSkKk6HVMRA07+XlJ/VrXm/eAuQbCyGiCM7dS3SJUcbrll5fCeN1or0er0nOVQjAY8WlSIurizzd15kf/DewtxerIZEfAjPWV/12GtYdfRLt7JA/na38F7h+W/MvpY8RMOc7amcv26VAuMY3R817k4/k5MNtmfse45PHa9i8v3zg8lXTNpCdl3pdv6AxLzncH8eSk9t07QMp/12U3KDCWtF4o54E2mRqG3vXR/6u8TTNXea+qKPdW3JoacpqMUgFsl95nC2g8Ec7eXGyMVo0GRvU6b78n9EvKabWazg7gXKqx4bLYgIH5iB14mSmt6di2uQbG3m9fruxRQei6Me9erE0BFrPlZH5qTpCTULl4UVjAjADJ7IM+yptnlZNcqL86kNrzMo0Jsi0iDyYkXqNCa2FcBfnpFxZLl3b/81DNOi53PnqJMsIwVRhIvlPn3CF+ruGVNlw5ZiVuJ51Zxzifnc/Z9K4ZxKzR/TrkZAYGRq4M41uo9oQanG5Z2oNZ6z3Ve/gs1YpPTEx3LGdWQMlNlRGX2QUwfp4ZtzDr95T4/n+1XG2a3hjviqqvuugTIhpXqPwBBgfFdmz8ZUC24+DK+uUqLnE9TJSe3OBV55C/QoW20mJCnwhFUIPvIFD6n3nGLe/oU3xwjvSdRS5SkoaVqJl2IaZ2t7CLqGmcUD9rxkAJTUZOYq7BFYjkybwHibL67R+aZQ+LuuOA2Ugmat4jg+E1MBiBW5Cfz+FAeFZ6tROymJc3bUdscqL9CcKOIwg5FGfLqc2oInuQ6o7h//cM0fhmKEBIqjBB25HMrjdfdWIw8YrJHJ+mnAAHiyjVA9DnTyXi3o2o
 r/v1z6yT
 Vgduc5q8jQc0cPNTz9LpDSjGPpiDjJecGqtCvWemb4WvWdEW1TOT26q12WzAHKcfEtGNKPT16/pG1KWKXCClb1DDyf3yjc6K67dtWDHIwERETMTmtjW5jvks/0sjEIF1WBMAk2LBOu1D3W3jD5AnkiKu//xQqvLwQl3m040kOYU08BZLbLAMamZmdehmdM+13z9Iod8DSfWSs5tKofLlbMs4eOWRW+p+eEKFv4Lu63Iaymk3Ff0Hw56fayV6bQtA6l0sFke3x33uG0BciACnMUv6ygJxOkAYB82l38zzUo72bvXeSkygfcL2IDlEpF0W7cfXe2pQ9BAPv5R5fctYRpJP1WnDt+khJwq/L7C3w91sqb5Zy9NrAbzjO1iRBZge1QYMgJpxud04IJp+kjLernqwSLQjlvy1wJ5s5QaRyKg0/bZ+f1Vk2hemLuD88jrPbNjB2p3Tlg0r/6S9pcLXeLtxRABjWtKaenm/D5yK5aW2R5Hs=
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
disabled for the folio's cgroup, or the zswap pool isn't full, the zswap
shrinker is off, and memory.zswap.max isn't 0 for the cgroup or an
ancestor. Checking writeback alone would miss the host above, whose
workload has writeback enabled but writes nothing to the device. With
the shrinker on, most stored pages can end up written back to the slots
allocated at swapout, so keep free-first there. Everything else keeps
free-first too, including cgroups that swap to the device with
memory.zswap.max=0, and hibernation, which has no folio. Discard
devices keep spreading their writes. Pages that zswap rejects, or
writes back when a cgroup hits its memory.zswap.max limit, may merge
less well.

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
v2 -> v3: https://lore.kernel.org/all/20261208214248.2212252-1-usama.arif@linux.dev/
- Rename mem_cgroup_zswap_max_is_zero() to mem_cgroup_zswap_enabled()
  and zswap_folio_skips_device() to folio_swap_to_device_likely(),
  inverting both (Yosry)
- Keep free-first while the zswap shrinker is enabled, since most stored
  pages may then be written back to the device (Alexandre)

v1 -> v2: https://lore.kernel.org/all/20261207210723.703678-1-usama.arif@linux.dev/
- Keep free-first for folios that will likely be written to the device:
  cgroups with memory.zswap.max=0 and swapout while the zswap pool is
  full, unless the cgroup has writeback disabled (Nhat)
- Restore free-first for hibernation, which has no folio
- Drop Nhat's Reviewed-by, since the patch changed significantly
---
 include/linux/memcontrol.h |  5 +++++
 include/linux/zswap.h      |  6 ++++++
 mm/memcontrol.c            | 21 +++++++++++++++++++++
 mm/swapfile.c              | 20 ++++++++++++++------
 mm/zswap.c                 | 30 ++++++++++++++++++++++++++++++
 5 files changed, 76 insertions(+), 6 deletions(-)

diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
index c683b1a15ae5a2..72b049473e7d70 100644
--- a/include/linux/memcontrol.h
+++ b/include/linux/memcontrol.h
@@ -1971,6 +1971,7 @@ bool obj_cgroup_may_zswap(struct obj_cgroup *objcg);
 void obj_cgroup_charge_zswap(struct obj_cgroup *objcg, size_t size);
 void obj_cgroup_uncharge_zswap(struct obj_cgroup *objcg, size_t size);
 bool mem_cgroup_zswap_writeback_enabled(const struct mem_cgroup *memcg);
+bool mem_cgroup_zswap_enabled(const struct mem_cgroup *memcg);
 #else
 static inline bool obj_cgroup_may_zswap(struct obj_cgroup *objcg)
 {
@@ -1989,6 +1990,10 @@ static inline bool mem_cgroup_zswap_writeback_enabled(const struct mem_cgroup *m
 	/* if zswap is disabled, do not block pages going to the swapping device */
 	return true;
 }
+static inline bool mem_cgroup_zswap_enabled(const struct mem_cgroup *memcg)
+{
+	return true;
+}
 #endif
 
 
diff --git a/include/linux/zswap.h b/include/linux/zswap.h
index 94746fb71bb65c..24a8c68946f64c 100644
--- a/include/linux/zswap.h
+++ b/include/linux/zswap.h
@@ -34,6 +34,7 @@ void zswap_memcg_offline_cleanup(struct mem_cgroup *memcg);
 void zswap_lruvec_state_init(struct lruvec *lruvec);
 void zswap_folio_swapin(struct folio *folio);
 bool zswap_is_enabled(void);
+bool folio_swap_to_device_likely(const struct folio *folio);
 bool zswap_never_enabled(void);
 bool zswap_is_present(swp_entry_t entry, unsigned int nr);
 #else
@@ -69,6 +70,11 @@ static inline bool zswap_is_enabled(void)
 	return false;
 }
 
+static inline bool folio_swap_to_device_likely(const struct folio *folio)
+{
+	return true;
+}
+
 static inline bool zswap_never_enabled(void)
 {
 	return true;
diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index b75a61ddeded58..63ed5ea7eb4c03 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -6462,6 +6462,27 @@ bool mem_cgroup_zswap_writeback_enabled(const struct mem_cgroup *memcg)
 	return true;
 }
 
+/**
+ * mem_cgroup_zswap_enabled - check whether memory.zswap.max allows zswap
+ * @memcg: memcg to check, or NULL
+ *
+ * Unlike obj_cgroup_may_zswap(), this ignores current usage. It also doesn't
+ * check whether zswap itself is enabled.
+ *
+ * Context: RCU or a reference must keep @memcg alive.
+ * Return: false if memory.zswap.max is 0 for @memcg or one of its ancestors,
+ * true otherwise.
+ */
+bool mem_cgroup_zswap_enabled(const struct mem_cgroup *memcg)
+{
+	for (; memcg && !mem_cgroup_is_root(memcg);
+	     memcg = parent_mem_cgroup(memcg))
+		if (!READ_ONCE(memcg->zswap_max))
+			return false;
+
+	return true;
+}
+
 static u64 zswap_current_read(struct cgroup_subsys_state *css,
 			      struct cftype *cft)
 {
diff --git a/mm/swapfile.c b/mm/swapfile.c
index d59fa82208620a..37a05fc58c7bfb 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -1025,12 +1025,18 @@ static bool __swap_cluster_alloc_entries(struct swap_info_struct *si,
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
+	return !folio || folio_swap_to_device_likely(folio);
 }
 
 /* Try use a new cluster for current CPU and allocate from it. */
@@ -1174,6 +1180,7 @@ static unsigned long cluster_alloc_swap_entry(struct swap_info_struct *si,
 	struct swap_cluster_info *ci;
 	unsigned int order = likely(folio) ? folio_order(folio) : 0;
 	unsigned int offset = SWAP_ENTRY_INVALID, found = SWAP_ENTRY_INVALID;
+	bool prefer_free;
 
 	/*
 	 * Swapfile is not block device so unable
@@ -1203,7 +1210,8 @@ static unsigned long cluster_alloc_swap_entry(struct swap_info_struct *si,
 	}
 
 new_cluster:
-	if (swap_prefer_free_cluster(si)) {
+	prefer_free = swap_prefer_free_cluster(si, folio);
+	if (prefer_free) {
 		found = alloc_swap_scan_list(si, &si->free_clusters, folio, false);
 		if (found)
 			goto done;
@@ -1215,7 +1223,7 @@ static unsigned long cluster_alloc_swap_entry(struct swap_info_struct *si,
 			goto done;
 	}
 
-	if (!swap_prefer_free_cluster(si)) {
+	if (!prefer_free) {
 		found = alloc_swap_scan_list(si, &si->free_clusters, folio, false);
 		if (found)
 			goto done;
diff --git a/mm/zswap.c b/mm/zswap.c
index 6a66b898ab4706..1159f364887506 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -129,6 +129,36 @@ bool zswap_is_enabled(void)
 	return zswap_enabled;
 }
 
+/**
+ * folio_swap_to_device_likely - check if a folio likely goes to the swap device
+ * @folio: folio about to be swapped out
+ *
+ * This is a hint: zswap_store() can still store or reject the folio for
+ * other reasons.
+ *
+ * Context: @folio must be locked. Does not sleep.
+ * Return: true if zswap is disabled, or if writeback is enabled for the
+ * folio's cgroup and the zswap pool is full, the zswap shrinker is enabled,
+ * or memory.zswap.max is 0 for the cgroup or an ancestor.
+ */
+bool folio_swap_to_device_likely(const struct folio *folio)
+{
+	struct mem_cgroup *memcg;
+	bool ret;
+
+	if (!zswap_enabled)
+		return true;
+
+	rcu_read_lock();
+	memcg = folio_memcg(folio);
+	ret = (READ_ONCE(zswap_pool_reached_full) ||
+	       READ_ONCE(zswap_shrinker_enabled) ||
+	       !mem_cgroup_zswap_enabled(memcg)) &&
+	      mem_cgroup_zswap_writeback_enabled(memcg);
+	rcu_read_unlock();
+	return ret;
+}
+
 bool zswap_never_enabled(void)
 {
 	return !static_branch_maybe(CONFIG_ZSWAP_DEFAULT_ON, &zswap_ever_enabled);
-- 
2.53.1-Meta


