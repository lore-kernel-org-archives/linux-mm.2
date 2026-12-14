Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D9A43606A329
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 03:00:10 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 5DFA06B05DB; Sun, 13 Dec 2026 22:00:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5B81C6B05DD; Sun, 13 Dec 2026 22:00:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4A7C06B05DC; Sun, 13 Dec 2026 22:00:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0B7DC6B05DA
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 22:00:08 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 2EF3614021D
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:00:08 +0000 (UTC)
X-FDA: 85541084496.10.A05AA2F
Received: from lgeamrelo03.lge.com (lgeamrelo03.lge.com [156.147.51.102])
	by imf26.hostedemail.com (Postfix) with ESMTP id C3A2A140006
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:00:05 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=none;
	spf=pass (imf26.hostedemail.com: domain of youngjun.park@lge.com designates 156.147.51.102 as permitted sender) smtp.mailfrom=youngjun.park@lge.com;
	dmarc=pass (policy=none) header.from=lge.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797217206;
	b=8JyhsuAJFgsDQqv/xxLIO8LYQhkh1hTqJqLI5Zg7JA1tp9yQG93fzm6ROnRWMCmGp/9jQU
	VjqDvDQnCNbenROaCVtXMPyQVnby6c1aEGl20qdE9RX7eTMXifHEppJL3dIzi2hiC0+3CM
	KOLlr7aM57Gu8gAiFNmHqMnZbvwjc0s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797217206;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ML8/Px2mlIbld0bMk21fcrPrvbg4yltWOs4rT0EVfcM=;
	b=MLoNva3z+Ht7SNmqMyPfjrnCct4bRMBTholm2WM1pUj2x5h7VcosH21YUG1vlKfHhRXYVY
	hKvZ5P3ZFOdTr/mlKWIFOL+iqw/wW3qdWHbB2OzqR11gIVuvfcTdpLDBaanCHRVsKs7F6C
	hAFjTEQ7GdjNqCYvPEtvIFT7WWLXbjY=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=none;
	spf=pass (imf26.hostedemail.com: domain of youngjun.park@lge.com designates 156.147.51.102 as permitted sender) smtp.mailfrom=youngjun.park@lge.com;
	dmarc=pass (policy=none) header.from=lge.com
Received: from unknown (HELO yjaykim-PowerEdge-T330.lge.net) (10.177.112.156)
	by 156.147.51.102 with ESMTP; 14 Dec 2026 12:00:03 +0900
X-Original-SENDERIP: 10.177.112.156
X-Original-MAILFROM: youngjun.park@lge.com
From: Youngjun Park <youngjun.park@lge.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org
Cc: Youngjun Park <youngjun.park@lge.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Yosry Ahmed <yosry.ahmed@linux.dev>,
	Lian Wang <lianux.mm@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v13 2/2] mm: swap: add debugfs to set memcg max swap priority
Date: Mon, 14 Dec 2026 11:59:56 +0900
Message-Id: <20261214025956.3098618-3-youngjun.park@lge.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214025956.3098618-1-youngjun.park@lge.com>
References: <20261214025956.3098618-1-youngjun.park@lge.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: C3A2A140006
X-Rspam-User:
X-Stat-Signature: zjtqgjffn1wfhe5f7i66ka8jzri6zjjw
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797217205-371007
X-HE-Meta: U2FsdGVkX1/gNHOp2sUMD9VKwz8r4R3Q7EapnQl4K8y3EOorhu6o8E08snzKxmbLIGMJBRPGGVFcHaj8n87BOzbKp9vupCqVOaotOAqqipINACQ1zARHkTwL1Sg7ihAzYZHjF7imCXjaqoYQh5noFSZX1E8+7NMDhGWs95RgE9Lhh3g/uNOCs52JbMP80vnS1Cf8rT61XRbZwFWm3Ux7WWyd0hEHKHTywNNatVhfsxjX2gOaSHiQ8tQBR0N+kowhan3tKhBvJfCZB5shpcoKwn/xluJYo3ASDABTVs6JFOrpdAXEso+nLRgyXMYFmFfLG1YTr8f99LZ3bv8biwFv1NP6XIJDFmDIajD28rvpOSf3rVAjnUhp/9hWmYj0x2tvhqljc3HQoKRPYhV5vZfEfRFkUeKMDgU8sEkQrqFeMGOuuNCM9Mb4jB0T5Yd/xkLihmX52wdEpr9UTnttPBrRHR1cAr0pLetTESIMZswUIYdB8p0TWnexqU8NiQHFfMwMLJftUv5sKXHDY32s/aR1f+0WE4jF0a49EXMD7w3spiugbaO95GwBbU1QSVluAIGXL1Xfodunr5DZO2neVRqbYg7BayapIXHry23Y1FuDXS3HU8Smp3Kfe1fv/sUIJYkVVeUVEQsAga9Y5cxz9/fXcT8TAnWyn7FVgjm+31ihqN/wNhC9VxSisbS7vI+/5k6Y+C9/Jur2qXcqFCBN+o3gxcw39wHoBg4mj0xSQIuqGNEhV048rZcTdamtm+b2LjWyKAzdQsWlI7MsUnruLO4FGh2LiyPzXapASq1TBbHAcQFHrL9TJSfeuysNVyOLC9hy1aQV96i+9+PB4u9x7r2BbmErlTooewz4mHR1SG3mDa3Yf6EWF5Vzd6TPJ2G6/6va6dosrJXBIovPhLyGXxs2koHyBy/S5Wz7mVlLODMpfgYq7+zKgybX8MumW1ntuNx1Vu9zM4mMI9SD5UCofIf
 7All/2+O
 Mv0e6XGPSoMkW9ra1vArNpoxCvd8zpuKNNS6FV5WpGL9ifaFKCOTgf9M+J7FVWgqrNvymJg5Xcqv7s7XgotW9HDpg+f+kW/Qr9nCqeFnIxZgyIuui/bvBEaLJSnHjfriGB5gFra9oiv+ecKCREjp1f5J7dlH+O9xDDkZCx9X9y9CP2CbB+NWjPMPJHGPxGZUTIuTr4i2h/K+otoFqjrADkPftn+rMtDFrdWeymLwilKEkdZNEMrpt3d0WQNS1cGVu34tAbySyj4vokQxw6zv4WG+4te3+HRLe7/SJ9Jou8dq67uMasCqr1TgSv0JYjtc7XI1CBSpGLVI3i6+roYtHQBcbYyU1QwVS64pkwVG8+lw2WR9qe8Vg2MwzNDP3AqpbkNILXZKw9X1rPt0ztB/paUGXPn7muaEh0XZ4
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add /sys/kernel/debug/swap/memcg_prio_max to give a memory cgroup a
maximum swap priority. The cgroup is named by its memcg ID, as in
/sys/kernel/debug/lru_gen. The effective maximum is the lowest one among
the cgroup and its ancestors, so a child cannot use a device its parent
cannot. A child may set a lower max than its parent, but a higher one
has no effect.

  # swapon -p 100 /dev/nvme0n1p2
  # swapon -p 50 /dev/sdb2
  # id=$(stat -c %i /sys/fs/cgroup/batch)
  # echo "$id 50" > /sys/kernel/debug/swap/memcg_prio_max
  # cat /sys/kernel/debug/swap/memcg_prio_max
  142 /batch 50

/batch then only gets swap from sdb2. Writing "max" (or 32767) removes
the limit:

  # echo "$id max" > /sys/kernel/debug/swap/memcg_prio_max

The ID is never reused, so a cgroup recreated with the same path starts
without a limit. The entry of a removed cgroup is listed as [removed]
until it is removed by ID:

  # rmdir /sys/fs/cgroup/batch
  # cat /sys/kernel/debug/swap/memcg_prio_max
  142 [removed] 50
  # echo "142 max" > /sys/kernel/debug/swap/memcg_prio_max

This is a step before a memcg interface such as memory.swap.prio.max.
memcg itself is not touched.

Suggested-by: Johannes Weiner <hannes@cmpxchg.org>
Suggested-by: Barry Song <baohua@kernel.org>
Signed-off-by: Youngjun Park <youngjun.park@lge.com>
---
 mm/swapfile.c | 171 ++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 171 insertions(+)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index 2f5674324b68..de765be60432 100644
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
@@ -1430,10 +1432,179 @@ static bool get_swap_device_info(struct swap_info_struct *si)
 /* SWAP_PRIO_MAX, the highest swap priority, means no limit. */
 #define SWAP_PRIO_MAX	SHRT_MAX
 
+#if defined(CONFIG_MEMCG) && defined(CONFIG_DEBUG_FS)
+/*
+ * Per-memcg max swap priority, set through debugfs. The effective max of a
+ * memcg is the lowest one among the memcg and all its ancestors.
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
+static short memcg_max_swap_prio(struct mem_cgroup *memcg)
+{
+	struct memcg_swap_prio *r;
+	short max = SWAP_PRIO_MAX;
+
+	for (; memcg; memcg = parent_mem_cgroup(memcg)) {
+		r = memcg_prio_find(mem_cgroup_id(memcg));
+		if (r)
+			max = min_t(short, max, READ_ONCE(r->max));
+	}
+
+	return max;
+}
+
+static short folio_max_swap_prio(struct folio *folio)
+{
+	short max = SWAP_PRIO_MAX;
+
+	rcu_read_lock();
+	if (!list_empty(&memcg_prio_list))
+		max = memcg_max_swap_prio(folio_memcg(folio));
+	rcu_read_unlock();
+
+	return max;
+}
+
+static int memcg_prio_show(struct seq_file *m, void *v)
+{
+	struct memcg_swap_prio *r;
+	char *buf;
+
+	buf = kmalloc(PATH_MAX, GFP_KERNEL);
+	if (!buf)
+		return -ENOMEM;
+
+	mutex_lock(&memcg_prio_lock);
+	list_for_each_entry(r, &memcg_prio_list, node) {
+		/* buf is left untouched if the cgroup is gone */
+		strscpy(buf, "[removed]", PATH_MAX);
+		cgroup_path_from_kernfs_id(r->id, buf, PATH_MAX);
+		seq_printf(m, "%llu %s %d\n", r->id, buf, r->max);
+	}
+	mutex_unlock(&memcg_prio_lock);
+	kfree(buf);
+
+	return 0;
+}
+
+static int memcg_prio_check_id(u64 id)
+{
+	struct mem_cgroup *memcg;
+	int ret = 0;
+
+	memcg = mem_cgroup_get_from_id(id);
+	if (!memcg)
+		return -ENOENT;
+	/* An ancestor is returned if the memory controller is off on @id */
+	if (mem_cgroup_id(memcg) != id)
+		ret = -EINVAL;
+	mem_cgroup_put(memcg);
+
+	return ret;
+}
+
+static int memcg_prio_set(u64 id, short max)
+{
+	struct memcg_swap_prio *r;
+	int ret = 0;
+
+	mutex_lock(&memcg_prio_lock);
+	r = memcg_prio_find(id);
+	if (max == SWAP_PRIO_MAX) {
+		if (r) {
+			list_del_rcu(&r->node);
+			kfree_rcu(r, rcu);
+		}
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
+/* "<memcg_id> <max_prio>" sets the limit, "<memcg_id> max" removes it. */
+static ssize_t memcg_prio_write(struct file *file, const char __user *ubuf,
+				size_t count, loff_t *ppos)
+{
+	char buf[64], *target, *maxs, *rest;
+	short max;
+	u64 id;
+	int ret;
+
+	if (count >= sizeof(buf))
+		return -EINVAL;
+	if (copy_from_user(buf, ubuf, count))
+		return -EFAULT;
+	buf[count] = '\0';
+
+	rest = strim(buf);
+	target = strsep(&rest, " \t");
+	maxs = rest ? strsep(&rest, " \t") : NULL;
+	if (!maxs || !*maxs || (rest && *rest) || kstrtou64(target, 0, &id))
+		return -EINVAL;
+	if (!strcmp(maxs, "max"))
+		max = SWAP_PRIO_MAX;
+	else if (kstrtos16(maxs, 0, &max))
+		return -EINVAL;
+
+	if (max != SWAP_PRIO_MAX) {
+		ret = memcg_prio_check_id(id);
+		if (ret)
+			return ret;
+	}
+
+	ret = memcg_prio_set(id, max);
+
+	return ret ? ret : count;
+}
+DEFINE_SHOW_STORE_ATTRIBUTE(memcg_prio);
+
+static int __init swap_memcg_debugfs_init(void)
+{
+	struct dentry *root = debugfs_create_dir("swap", NULL);
+
+	debugfs_create_file("memcg_prio_max", 0644, root, NULL,
+			    &memcg_prio_fops);
+	return 0;
+}
+late_initcall(swap_memcg_debugfs_init);
+#else
 static inline short folio_max_swap_prio(struct folio *folio)
 {
 	return SWAP_PRIO_MAX;
 }
+#endif /* CONFIG_MEMCG && CONFIG_DEBUG_FS */
 
 /*
  * Fast path try to get swap entries with specified order from current
-- 
2.48.1


