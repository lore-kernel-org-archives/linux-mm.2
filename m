Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5368F606A330
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 16:45:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TjrJrVpY
Received: by kanga.kvack.org (Postfix)
	id C2BB56B05C6; Thu,  3 Dec 2026 11:44:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C00E66B05C7; Thu,  3 Dec 2026 11:44:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B3EC66B05C8; Thu,  3 Dec 2026 11:44:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id F274A6B05C6
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:44:46 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 79A8DA0723
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:44:46 +0000 (UTC)
X-FDA: 85503245772.13.F9F48BD
Received: from mta0.migadu.com (out-104.mta0.migadu.com [91.218.175.104])
	by imf07.hostedemail.com (Postfix) with ESMTP id 7974F40013
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:44:44 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=TjrJrVpY;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf07.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.104 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796316284;
	b=nL0AUS313dmFIIJbmwNfzICuSO3079PRR2RII3UWUDm+O48KOs7InpVK3E9b062La3ru5R
	Zt8ehQ84qY6HYgw00Pgjx1tsKpWwrX6Qvyp0cCbOOjnUNc3iC80Z1r70LSrwuZMnRm2nxf
	42WahZfRY1h9XM09nceq2fjhO3Rr4qk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796316284;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=se62igYXlhOUOBZXZV1pYOhpinrPWU56OExY5t8xWek=;
	b=4lmL8ByMzQgIuDHvQkIWZa1pPz5o97/kOUMf2j4dQyFPVmyA+sW4YWhWHDT+WnEYZigAMo
	fzvCrWYokeKSLY1FxFxSajPlMQrSr5UCNtFHD5g5ffYZuCxPKmnIGXT4lYDJrr0nqbZSFQ
	rZVQriXMTaJiMt3a7z5Ybbh/WRU7nlY=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=TjrJrVpY;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf07.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.104 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=wtMtWm4FzUBYo6Svgz7BBHjAHfIYhcH6B81FRwWi790=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796316282; v=1; x=1796921082;
 b=TjrJrVpYweEg2aKOdrlM+Fcr+cly8Wk4GtW0GkkpWbHDqESwwwDEBXdSK4ws8DVHYsDBkiHL
 J4d3HodimngNxp7wLa6ohdsMyTe0CQHsghz2p5KjM3eLIyhGSy5/SfLtQY0F+C/wHfG7qpNZ/T1
 zTFmsDMSQZVmi9R9FFSdbnFY=
X-Envelope-To: linux-mm@kvack.org
Received: by mta12.migadu.com with ESMTPS id 2f42fff9ba134dfd;
	Thu, 03 Dec 2026 16:44:42 +0000
X-Mizu-Trace-ID: 2f42fff9ba134dfd
X-Migadu-Flow: FLOW_OUT
From: Baoquan He <baoquan.he@linux.dev>
To: linux-mm@kvack.org
Cc: akpm@linux-foundation.org,
	david@kernel.org,
	corbet@lwn.net,
	chrisl@kernel.org,
	kasong@tencent.com,
	urezki@gmail.com,
	hannes@cmpxchg.org,
	yosry@kernel.org,
	nphamcs@gmail.com,
	baohua@kernel.org,
	youngjun.park@lge.com,
	kunwu.chan@gmail.com,
	klarasmodin@gmail.com,
	baoquan.he@linux.dev,
	Baoquan He <hebaoquan@kylinos.cn>
Subject: [PATCH v8 12/14] mm, swap: add debugfs counters for xswap
Date: Fri,  4 Dec 2026 00:43:34 +0800
Message-ID: <20261203164336.864691-13-baoquan.he@linux.dev>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261203164336.864691-1-baoquan.he@linux.dev>
References: <20261203164336.864691-1-baoquan.he@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-type: text/plain
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 7974F40013
X-Stat-Signature: iunpewfrh9ixg77kocnxrdkm1g4p6ojz
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796316284-787651
X-HE-Meta: U2FsdGVkX18paDB1LYlMVTMuAZtFUbfWLyl9Mzbg2s1Ft1sAu38fyCJ8I/7nykmGfN0v5DXpN4wu0zG41nPgtmQQZSP+mp8mc5jJTUx8WaFsEj9ttmG2/z7zuXoEljwo3lpjkISbe7FenKYz2OODoD083+lnXhBZSmM9u33fWyxuLgV7bRE2/yTPEG6WXeg4uwz4h9R57CeE3D+2h4etTf4YNDmmuqEvD1ICuUkAB0xCmBPUkr+PQ+Jc4zGuZWTZTB8tZP+Db1BjOJkDK3iYO8Na4O/w0IDmKGUGewIat5kxr8c5htWEtxr/+LUg2oZST5fAThqCYiZEK4pX0iLIn2nVk3Xa4dD8LZbzrYb+GJI1xYsvUalpJmQOsXfwE9Dp9mXaOJGN9BUxderQwC9o+vHHoEL1cHqYCiKX4pCi6RUTRceiqB297F1dI9I2GcfwZrfCwIfqW3LghlEqP4m0cHnVyFqmdXrxJyCbrXWyxDqMsm7bPUcXxWz6tChw2mmD3PNCPXJxFh1DTnyaZeb4TQdZP27H8BUdZmL7wSS98PyNtvn4Y8w0lgO1dw6ifiU9uVgp2yg837WVbPwEXfHMgN9bY2BExLOrcNYyhTkli3OMxGl620NMAGsgdSHY13qjHMI06aiYjLmMee62ApoNVEIVDquHVvoYNPRZFg+GJEhEuogORMkMuF7ZzDLfeCuewaZ0IjfmoLOImooSiG+GSU/QPDdgvHq1WiAMcGes7M5BRquDC/Go0RGu/Ul67sMUjwyVc+IT75bMgCDCmMakhdww2sC71T8/UUKh7UMu/n7DQXLasSb02LVsl48z2VEhMC13MdgNO93RVgwg+3SRYIunndr4eXy2yXIl+s96aN+YTtUtS5JjDEaiOSeN0nfKvNmU0wpzyRkRrQOYj22pP9jtv2lVHALsTNvQZG/vJhHuD9FJgVZM1wwfKvcaXhb20BkqnY8UzckiwzWowq0
 yTj2hA46
 PP7Vb2zdKfD6hz2cbOZVtR4Emb8WRSxM2TZ/rHlodst0Cu2+R9m1V+TG/7neaey3tuNL/pUZlyjF1BoHZnrBQ/ZRNoPBJRgC8WFHgWIJzpTS7Jw+HeEnWBpwnu9yVm08MpS6uZTGsD0b9oTMEJaD0zYofgdK4Ln0lxVmnR+j5ZMhntE4eOFRdjmIEegnu2ERVT/nLXsaaSAqrfjcZl+UW4Pkxv/xUXJKv1VzIvxTTkq+f2+RmKV+dpru05Gpd+Wc+2Y2qZzOfwLmiUH5X3Ecw6RuCflaejI9EUwBTWs3TxiLkRJ5ShaoU1F05JlQbF3nvncYlIPcwA7rCq5Tob46M3e4AvrGEntu5/KlZWqjf66dlfuZ0n1yY++xB+IEbmqQDveEFMBucAlHxRLmWzWopTNbt5H2EstpD2qIROZcc/f8yRLcoWBHAMCrEJPsw501w6Pq3dKCpvrhM7zAwpM8PlY6jysZGqLhAOyPAa7eBMz1A1Kd9BC1vtpPkCQYk5yYYhEhakKpZi8tAFQA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Baoquan He <hebaoquan@kylinos.cn>

The mapped range and the grow count are not visible from userspace.
This makes it hard to check if the grow thresholds work: we cannot see
how large the mapped range is, how much it grows, or how much free tail
it keeps.

Put this information in debugfs. It is a debugging aid, not a stable
interface, so it does not belong in sysfs or the ABI:

  # cat /sys/kernel/debug/xswap/xswap.stats
  type 0
  clusters_max 2038783
  clusters_mapped 255
  usage_pages 91456
  tail_free 16
  grows 3

Signed-off-by: Baoquan He <hebaoquan@kylinos.cn>
---
 include/linux/swap.h |  1 +
 mm/swapfile.c        | 69 ++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 70 insertions(+)

diff --git a/include/linux/swap.h b/include/linux/swap.h
index 55649ad5b145..7979b56e5224 100644
--- a/include/linux/swap.h
+++ b/include/linux/swap.h
@@ -246,6 +246,7 @@ struct swap_info_struct {
 	unsigned long		nr_clusters_max;/* total clusters in the xswap address space */
 	unsigned long		nr_clusters_mapped; /* currently mapped cluster count */
 	struct mutex		xswap_lock;	/* serialize map/unmap operations */
+	struct dentry		*xswap_debugfs;	/* mapped range and counters */
 	atomic_long_t		xswap_grows;	/* grow operations so far */
 #endif
 	struct list_head free_clusters; /* free clusters list */
diff --git a/mm/swapfile.c b/mm/swapfile.c
index 4d6a46346b93..b2d24e1a24f0 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -43,12 +43,14 @@
 #include <linux/suspend.h>
 #include <linux/zswap.h>
 #include <linux/plist.h>
+#include <linux/debugfs.h>
 
 #include <asm/tlbflush.h>
 #include <linux/leafops.h>
 #include "swap_table.h"
 #include "internal.h"
 #include "swap.h"
+
 #define DEF_SWAP_PRIO  -1
 
 /*
@@ -81,6 +83,7 @@
 
 static bool xswap_should_grow(struct swap_info_struct *si);
 static unsigned long xswap_grow(struct swap_info_struct *si, bool force);
+static void xswap_debugfs_del(struct swap_info_struct *si);
 static int xswap_map_clusters(struct swap_info_struct *si,
 			      unsigned long start_idx, unsigned long nr,
 			      bool link_free);
@@ -3470,6 +3473,7 @@ static void free_swap_cluster_info(struct swap_info_struct *si)
 			}
 			spin_unlock(&ci->lock);
 		}
+		xswap_debugfs_del(si);
 		vfree(si->cluster_info);
 		si->cluster_vm = NULL;
 		si->cluster_info = NULL;
@@ -4102,6 +4106,7 @@ static int xswap_map_clusters(struct swap_info_struct *si,
 	mutex_unlock(&si->xswap_lock);
 	return 0;
 }
+
 static bool xswap_should_grow(struct swap_info_struct *si)
 {
 	unsigned long mapped = READ_ONCE(si->nr_clusters_mapped);
@@ -4156,6 +4161,68 @@ static unsigned long xswap_grow(struct swap_info_struct *si, bool force)
 	return nr_new;
 }
 
+static ssize_t xswap_debugfs_read(struct file *file, char __user *buf,
+				  size_t count, loff_t *ppos)
+{
+	struct swap_info_struct *si = file->private_data;
+	struct swap_cluster_info *ci;
+	unsigned long mapped, tail = 0;
+	char tmp[192];
+	int len;
+
+	/*
+	 * Count the free clusters at the end of the mapped range.  The
+	 * xswap_lock keeps the range from moving under the scan.
+	 */
+	mutex_lock(&si->xswap_lock);
+	mapped = READ_ONCE(si->nr_clusters_mapped);
+	if (si->cluster_info) {
+		while (mapped - tail > 1) {
+			ci = &si->cluster_info[mapped - tail - 1];
+			if (READ_ONCE(ci->count) ||
+			    READ_ONCE(ci->flags) != CLUSTER_FLAG_FREE)
+				break;
+			tail++;
+		}
+	}
+	len = scnprintf(tmp, sizeof(tmp),
+			"type %d\nclusters_max %lu\nclusters_mapped %lu\nusage_pages %lu\ntail_free %lu\ngrows %lu\n",
+			si->type, READ_ONCE(si->nr_clusters_max), mapped,
+			swap_usage_in_pages(si), tail,
+			atomic_long_read(&si->xswap_grows));
+	mutex_unlock(&si->xswap_lock);
+
+	return simple_read_from_buffer(buf, count, ppos, tmp, len);
+}
+
+static const struct file_operations xswap_debugfs_fops = {
+	.read	= xswap_debugfs_read,
+	.open	= simple_open,
+	.llseek	= default_llseek,
+};
+
+static struct dentry *xswap_debugfs_root;
+
+static void xswap_debugfs_add(struct swap_info_struct *si)
+{
+	if (!xswap_debugfs_root)
+		xswap_debugfs_root = debugfs_create_dir("xswap", NULL);
+	if (IS_ERR_OR_NULL(xswap_debugfs_root))
+		return;
+
+	/* One device, so one file: /sys/kernel/debug/xswap/xswap.stats. */
+	si->xswap_debugfs = debugfs_create_file("xswap.stats", 0444,
+						xswap_debugfs_root, si,
+						&xswap_debugfs_fops);
+	if (IS_ERR(si->xswap_debugfs))
+		si->xswap_debugfs = NULL;
+}
+
+static void xswap_debugfs_del(struct swap_info_struct *si)
+{
+	debugfs_remove(si->xswap_debugfs);
+	si->xswap_debugfs = NULL;
+}
 #endif /* CONFIG_XSWAP */
 
 static int setup_swap_clusters_info(struct swap_info_struct *si,
@@ -4378,6 +4445,7 @@ static int xswap_create(int prio)
 	 */
 	si->ops = &swap_bdev_ops;
 
+	si->xswap_debugfs = NULL;
 	atomic_long_set(&si->xswap_grows, 0);
 
 	error = setup_swap_clusters_info(si, NULL, maxpages);
@@ -4389,6 +4457,7 @@ static int xswap_create(int prio)
 		goto bad_swap;
 
 	mutex_lock(&swapon_mutex);
+	xswap_debugfs_add(si);
 	si->prio = prio;
 	si->list.prio = -si->prio;
 	si->avail_list.prio = -si->prio;
-- 
2.54.0


