Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F1FBD606A6AC
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 08:48:45 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 1138C6B062D; Wed,  2 Dec 2026 03:48:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 025AD6B05DC; Wed,  2 Dec 2026 03:48:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E56476B062E; Wed,  2 Dec 2026 03:48:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id A3CEA6B05DC
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 03:48:36 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 1CF5F120228
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:48:36 +0000 (UTC)
X-FDA: 85498417032.01.ED7F80A
Received: from lgeamrelo07.lge.com (lgeamrelo07.lge.com [156.147.51.103])
	by imf10.hostedemail.com (Postfix) with ESMTP id 1F7C9C000D
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:48:32 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=none;
	dmarc=pass (policy=none) header.from=lge.com;
	spf=pass (imf10.hostedemail.com: domain of youngjun.park@lge.com designates 156.147.51.103 as permitted sender) smtp.mailfrom=youngjun.park@lge.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796201314;
	b=NxPPZ9HdTsHJIqyfQeLOFoUITbh1fx4AgNpx9LjJERVq/dMIXEB14X/kOplnz8zyjLEOuU
	DXz/V4tiFpFNVM8rF8QHqxkVbxJCY/q8PBetTw4e03X5RXKFrjdxVbeSHpAvlTMRVSnGe6
	Z5vSOfEk+Up3BYALnM0dxP43RFki/oQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796201314;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Bfbm8H9t855BRAOO74c+L9pvXgvi1tGrROb5yMgHNU8=;
	b=hrj2I5eyUd+KkuvTBUWXLTWDp9cgNkxcHDux+VgLa1beu4c1ubZ8KbYFYIlMxBCBETTq+l
	Px8exqWtu8XbnmA5dIHe0+sCzlrAlK5SFmbq3idRZSlNxki/IFVmgPLCBLxTCo9hdzjllO
	BobsK8cTee3mNfE/y7oOEz9epZyFMSg=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=none;
	dmarc=pass (policy=none) header.from=lge.com;
	spf=pass (imf10.hostedemail.com: domain of youngjun.park@lge.com designates 156.147.51.103 as permitted sender) smtp.mailfrom=youngjun.park@lge.com
Received: from unknown (HELO yjaykim-PowerEdge-T330.lge.net) (10.177.112.156)
	by 156.147.51.103 with ESMTP; 2 Dec 2026 17:48:31 +0900
X-Original-SENDERIP: 10.177.112.156
X-Original-MAILFROM: youngjun.park@lge.com
From: Youngjun Park <youngjun.park@lge.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org
Cc: Johannes Weiner <hannes@cmpxchg.org>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Yosry Ahmed <yosry.ahmed@linux.dev>,
	Lian <lianux.mm@gmail.com>,
	Youngjun Park <youngjun.park@lge.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v12 3/3] mm: swap: add debugfs to set memcg max swap tier
Date: Wed,  2 Dec 2026 17:48:26 +0900
Message-Id: <20261202084826.2131931-4-youngjun.park@lge.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202084826.2131931-1-youngjun.park@lge.com>
References: <20261202084826.2131931-1-youngjun.park@lge.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 894sgmnr5eygah8hkkqomfywo88mg5m5
X-Rspamd-Queue-Id: 1F7C9C000D
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796201312-343638
X-HE-Meta: U2FsdGVkX1+Y5FHS5R8IjwKT/8HL9goFbW2CTNf3DRF+JR8QGJ58WPJIXIMkov+IqD1MHz8Jh8ICvLel4fI5Z0pYxmEIf5MkKyVBAdQNehvKABZYXn3Xtev4+zmHYXym3dwavKX4TJknPKg57kjvmTxIXEh96nICwaoqYL22I9PdDpYsHmzwzdDCc8OcLq0mr43WV2mwnqZAfaeIP5ZylJVb2gXlaOlULPuN42j5ahI1AHR6Ve5vBNhhoe3kSm8dhvFoEtrjsnPWNmxxRRpWJqzmuyeB+OHyRpsAeMd6WOUjHNq7hNzMeB9NPMkzPMUFwgggxwYUfPrArpk3i0c88ddd1FaAOdR5uRfR7KnG+bh9lxf1rgQN2uyOPUj6JA5LzDTKrAamjBob81IuYih4o7YVy/Lm6DYmZJrgb2nNNOmkPfbO4i46oFbHI9d4XUyeEeJNNBV75kpHUf4cnNoXLPelCAQtgR9YcDKHWvZOz5aXIYHGIsFwrSSGI9yXaYRg7ZOXjjzhgJHLDQVmSYbh0iEx02cQ4byVgLMO3XZ6XUikZ5uRlRSGoYXO8Ia7Pehni4MaqfDZok88Rgk14C8vaffniXEfYSraRgBdnvaTpCrKlzAbhVZ8Jmzx2Hbw7leZRooeQ5mBNmyYqkRSh249bD4KdTQBH0L9tPJyfsmj6qylu20Kkxnlctr5kJLO2TRY3gh2VYY9S5CGJopv/u68USP0Gow5aClqaTgK0P8M5rShqfw7+ZzWL235zckhylwSAuOAlwo1iPLB5Fq9lxjpDlDMwyJ1n4FPm4LYBfjeWma5cmU/hQpc0Mny0xIK0Lj7iePAi367e0SO8XhRHuwNE/KvKa/1XSQU9GZffT/H4bQWc4ZLulJbihN2qT5jIDfcJ27BGLIDhe5Lpt6yxcJlBQRLDEdVsnAgf7tjRMIAKfMx0CstaLc0vn1Jd2TjodNXvXALuyRb+YXOvtURChC
 gp02JIx/
 CpfDHQsP2QgLoBQQjAli3EdnIVlwQ1wZHW231TZ/tKvA46WKkJrXAmKnk4rbSW8PxHPbPtpUHIjgrkvqgA3z4HI+qRzPLTliBOHhT7z1HGTnvs1oocCHX/UCUUzP/x7kITD9ZgWmgURAlYRgCx3RbrWBU6WOVjBNmv+4tdQfGBAxIF3ufCcVUbYwyO1fYJh5Az1zyr5LUqXMTiLG8tN6Mx0PHg3luoS/r4GE2RaNe+tCtE7foRL1Yz5OAetjUVicgWnjyE5Nj+Lpag9ytqLeXpm+B+SkpY8yz63Gv+hkY5fafzYy40XJZ0sLoh7HbiCBRqb4Hy0VJLSeiaoT2ZqmdLLec72MuGy+RaHsC1vQIsbN7a8I47XThFATYrV06EbFgZzjvIDRhIuQhLyc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add /sys/kernel/debug/swap/memcg_tiers to give a memory cgroup a maximum
swap tier, which is a swap priority. The effective maximum is the lowest
one among the cgroup and its ancestors, so a child cannot use a tier
its parent cannot. A child may set a lower max than its parent, but a
higher one has no effect.

  # swapon -p 100 /dev/nvme0n1p2
  # swapon -p 50 /dev/sdb2
  # echo "/batch 50" > /sys/kernel/debug/swap/memcg_tiers
  # cat /sys/kernel/debug/swap/memcg_tiers
  /batch 50

/batch then only gets swap from sdb2. Writing "max" removes the limit:

  # echo "/batch max" > /sys/kernel/debug/swap/memcg_tiers

Limits are keyed by cgroup ID, which is never reused, so a cgroup
recreated with the same path starts without a limit. The entry of a
removed cgroup is listed as [removed:<id>] until it is removed by ID:

  # rmdir /sys/fs/cgroup/batch
  # cat /sys/kernel/debug/swap/memcg_tiers
  [removed:142] 50
  # echo "142 max" > /sys/kernel/debug/swap/memcg_tiers

This is a step before tiers are made explicit in memcg, which would
come with memory.swap.prio.max (or memory.swap.tiers.max) once virtual
swap lands. memcg itself is not touched.

Suggested-by: Johannes Weiner <hannes@cmpxchg.org>
Signed-off-by: Youngjun Park <youngjun.park@lge.com>
---
 mm/swapfile.c | 213 +++++++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 210 insertions(+), 3 deletions(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index d30ee41f8217..6acf177cb2df 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -33,6 +33,8 @@
 #include <linux/capability.h>
 #include <linux/syscalls.h>
 #include <linux/memcontrol.h>
+#include <linux/cgroup.h>
+#include <linux/debugfs.h>
 #include <linux/poll.h>
 #include <linux/oom.h>
 #include <linux/swapfile.h>
@@ -1439,14 +1441,219 @@ static inline short swap_tier(struct swap_info_struct *si)
 	return si->prio;
 }
 
+#if defined(CONFIG_MEMCG) && defined(CONFIG_DEBUG_FS)
 /*
- * Highest swap tier the memcg of @folio may allocate from. No limit
- * can be set yet.
+ * Per-memcg maximum swap tier (priority), set through debugfs.
+ *
+ * This is a step before tiers are made explicit in memcg
+ * (memory.swap.prio.max or memory.swap.tiers.max).
+ *
+ * The cgroup may only use swap tiers at or below its max. The effective
+ * max is the lowest one among the cgroup and all its ancestors.
+ */
+struct memcg_swap_prio {
+	struct list_head node;
+	u64 id;
+	short max;
+	struct rcu_head rcu;
+};
+
+static LIST_HEAD(memcg_prio_list);
+static DEFINE_MUTEX(memcg_prio_lock);
+
+static struct memcg_swap_prio *memcg_prio_find(u64 id)
+{
+	struct memcg_swap_prio *r;
+
+	list_for_each_entry_rcu(r, &memcg_prio_list, node,
+				lockdep_is_held(&memcg_prio_lock)) {
+		if (r->id == id)
+			return r;
+	}
+
+	return NULL;
+}
+
+/* Highest swap tier the memcg of @folio may allocate from. */
+static short swap_memcg_max_tier(struct folio *folio)
+{
+	struct mem_cgroup *memcg;
+	struct memcg_swap_prio *r;
+	short max = SWAP_TIER_MAX;
+
+	if (mem_cgroup_disabled())
+		return max;
+
+	rcu_read_lock();
+	if (list_empty(&memcg_prio_list))
+		goto out;
+
+	for (memcg = folio_memcg(folio); memcg;
+	     memcg = parent_mem_cgroup(memcg)) {
+		r = memcg_prio_find(mem_cgroup_id(memcg));
+		if (!r)
+			continue;
+		max = min_t(short, max, r->max);
+	}
+out:
+	rcu_read_unlock();
+
+	return max;
+}
+
+static void memcg_prio_free(struct memcg_swap_prio *r)
+{
+	list_del_rcu(&r->node);
+	kfree_rcu(r, rcu);
+}
+
+static int memcg_prio_parse(const char *tok, short *val)
+{
+	if (!strcmp(tok, "max")) {
+		*val = SWAP_TIER_MAX;
+		return 0;
+	}
+
+	return kstrtos16(tok, 0, val);
+}
+
+static int memcg_prio_show(struct seq_file *m, void *v)
+{
+	struct memcg_swap_prio *r;
+	struct mem_cgroup *memcg;
+	char *buf;
+
+	buf = kmalloc(PATH_MAX, GFP_KERNEL);
+	if (!buf)
+		return -ENOMEM;
+
+	mutex_lock(&memcg_prio_lock);
+	list_for_each_entry(r, &memcg_prio_list, node) {
+		memcg = mem_cgroup_get_from_id(r->id);
+		if (memcg) {
+			if (cgroup_path(memcg->css.cgroup, buf, PATH_MAX) < 0)
+				strscpy(buf, "?", PATH_MAX);
+			mem_cgroup_put(memcg);
+		} else {
+			snprintf(buf, PATH_MAX, "[removed:%llu]", r->id);
+		}
+		seq_printf(m, "%s %d\n", buf, r->max);
+	}
+	mutex_unlock(&memcg_prio_lock);
+	kfree(buf);
+
+	return 0;
+}
+
+static int memcg_prio_open(struct inode *inode, struct file *file)
+{
+	return single_open(file, memcg_prio_show, NULL);
+}
+
+/* Set (or remove, for SWAP_TIER_MAX) the max tier of memcg @id. */
+static int memcg_prio_set(u64 id, short max)
+{
+	struct memcg_swap_prio *r;
+	int ret = 0;
+
+	mutex_lock(&memcg_prio_lock);
+	r = memcg_prio_find(id);
+	if (max == SWAP_TIER_MAX) {
+		if (r)
+			memcg_prio_free(r);
+		else
+			ret = -ENOENT;
+	} else if (r) {
+		WRITE_ONCE(r->max, max);
+	} else {
+		r = kzalloc_obj(*r);
+		if (r) {
+			r->id = id;
+			r->max = max;
+			list_add_tail_rcu(&r->node, &memcg_prio_list);
+		} else {
+			ret = -ENOMEM;
+		}
+	}
+	mutex_unlock(&memcg_prio_lock);
+
+	return ret;
+}
+
+/*
+ * "<cgroup path> <max_prio>" sets the limit, "<cgroup path> max" removes it.
+ * An entry of a removed cgroup is shown as [removed:<id>] and can only be
+ * dropped by "<id> max".
  */
+static ssize_t memcg_prio_write(struct file *file, const char __user *ubuf,
+				size_t count, loff_t *ppos)
+{
+	char *buf, *target, *maxs, *rest;
+	struct cgroup_subsys_state *css;
+	struct cgroup *cgrp;
+	short max;
+	u64 id;
+	int ret = -EINVAL;
+
+	if (count >= PATH_MAX + 32)
+		return -EINVAL;
+	buf = memdup_user_nul(ubuf, count);
+	if (IS_ERR(buf))
+		return PTR_ERR(buf);
+
+	rest = strim(buf);
+	target = strsep(&rest, " \t");
+	maxs = rest ? strsep(&rest, " \t") : NULL;
+	if (!*target || !maxs || !*maxs || (rest && *rest) ||
+	    memcg_prio_parse(maxs, &max))
+		goto out;
+
+	if (*target == '/') {
+		cgrp = cgroup_get_from_path(target);
+		if (IS_ERR(cgrp)) {
+			ret = PTR_ERR(cgrp);
+			goto out;
+		}
+		css = cgroup_get_e_css(cgrp, &memory_cgrp_subsys);
+		cgroup_put(cgrp);
+		if (!css)
+			goto out;
+		id = mem_cgroup_id(mem_cgroup_from_css(css));
+		css_put(css);
+	} else if (kstrtou64(target, 0, &id) || max != SWAP_TIER_MAX) {
+		goto out;
+	}
+
+	ret = memcg_prio_set(id, max);
+out:
+	kfree(buf);
+
+	return ret ? ret : count;
+}
+
+static const struct file_operations memcg_prio_fops = {
+	.open		= memcg_prio_open,
+	.read		= seq_read,
+	.write		= memcg_prio_write,
+	.llseek		= seq_lseek,
+	.release	= single_release,
+};
+
+static int __init swap_memcg_debugfs_init(void)
+{
+	struct dentry *root = debugfs_create_dir("swap", NULL);
+
+	debugfs_create_file("memcg_tiers", 0644, root, NULL,
+			    &memcg_prio_fops);
+	return 0;
+}
+late_initcall(swap_memcg_debugfs_init);
+#else
 static inline short swap_memcg_max_tier(struct folio *folio)
 {
 	return SWAP_TIER_MAX;
 }
+#endif /* CONFIG_MEMCG && CONFIG_DEBUG_FS */
 
 /*
  * Fast path try to get swap entries with specified order from current
@@ -1495,7 +1702,7 @@ static void swap_alloc_slow(struct folio *folio)
 	spin_lock(&swap_avail_lock);
 start_over:
 	plist_for_each_entry_safe(si, next, &swap_avail_head, avail_list) {
-		/* Skip tiers above the memcg limit. */
+		/* Skip tiers (priorities) above the memcg limit. */
 		if (swap_tier(si) > max)
 			continue;
 		/* Rotate the device and switch to a new cluster */
-- 
2.34.1


