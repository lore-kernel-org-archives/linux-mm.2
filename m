Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CBE2E606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 16:44:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=cjecFtNQ
Received: by kanga.kvack.org (Postfix)
	id 598D76B05B9; Thu,  3 Dec 2026 11:44:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 56F7D6B05BB; Thu,  3 Dec 2026 11:44:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4AD386B05BC; Thu,  3 Dec 2026 11:44:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 4CE776B05B9
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:44:05 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id A2C151C3F16
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:44:04 +0000 (UTC)
X-FDA: 85503244008.24.80A24FA
Received: from mta1.migadu.com (out-128.mta1.migadu.com [95.215.58.128])
	by imf17.hostedemail.com (Postfix) with ESMTP id 9A79C4000A
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:44:02 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=cjecFtNQ;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf17.hostedemail.com: domain of baoquan.he@linux.dev designates 95.215.58.128 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796316243;
	b=DJ5hd4O2ntPMJ9VXKQIGye9RdSkhHsQ3tZ30u4GuDs0g49m9sA2JVpDG4QJb1uScQ9Mwsp
	7WXuCn3xbmbbCgyHgrPjFKH9rLUZTWaLsKFmF7jeO1s3MnF0W+vtkf31ifwnG27cLL4Qpz
	6v8r9C59hDMYAZd0+Z68gFkzJA/aa08=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796316243;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wqeYfKLkqkO2fo0Ok6Kpook35o5H/Hggacweb9IUcO8=;
	b=psC/F89JHuz+OkM4dmE43LbMJeB8H73OQLHX4y4QgyDrMWFAD0c3t0VshqUVl1wCsKl14X
	7gVoPrJ/6mL/r7jjqzgpIRswwSdY4yc6qQ+l7+UTjTCzMVS8Uz8/ADDx1rw5DElkutfa6+
	wdymN2NDFKJYzbnByfwERyiwRBKb4NE=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=cjecFtNQ;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf17.hostedemail.com: domain of baoquan.he@linux.dev designates 95.215.58.128 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=2bXaGVW2NID6qzPP0iSrWS/UKvSBqUCkOqdFi1F6OSc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796316241; v=1; x=1796921041;
 b=cjecFtNQmnSA62Y5NBU7z59m4A1hyKjz34UXbU8arlvX1l2c6nSs3ptyNc3RHFBgBtv/QzNi
 QDZnr8NbJv1JCJq3rHr93Q+F57+tsWjSDDim6UvNCrRt9iENC5EtcSlDWDM4TUhe2Gx1qX1kLSq
 By0z50IE1o0vmo4QJAi5g6Bc=
X-Envelope-To: linux-mm@kvack.org
Received: by mta11.migadu.com with ESMTPS id 055d53a05ed29414;
	Thu, 03 Dec 2026 16:44:01 +0000
X-Mizu-Trace-ID: 055d53a05ed29414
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
	Baoquan He <hebaoquan@kylinos.cn>,
	Kunwu Chan <chentao@kylinos.cn>
Subject: [PATCH v8 03/14] mm, swap: refactor free_swap_cluster_info to take swap_info_struct
Date: Fri,  4 Dec 2026 00:43:25 +0800
Message-ID: <20261203164336.864691-4-baoquan.he@linux.dev>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261203164336.864691-1-baoquan.he@linux.dev>
References: <20261203164336.864691-1-baoquan.he@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-type: text/plain
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspam-User:
X-Rspamd-Queue-Id: 9A79C4000A
X-Stat-Signature: ndwti4f81gckas3ey4kbp5tynx7ak4e7
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796316242-346139
X-HE-Meta: U2FsdGVkX18Hyjks1gjqqdNILCKVERW6ZBpq6tGKBCkilkp17NXS4X+pNuiGuOHL3xV2tqhlOChhl3P5JEa7k2ZTseZQLUnhu54fO+qCV56UQzl7AVRB4gy3wsBwK68EgBdGA9m7O3GpLPkvAdfLOfTcwf+6+IxhoOE2fvUbKqU2yG2JyHNaQfTx3iXicgbTwlXhLNjJoimQi2v9U+RPADsP89YILXhAdJ8/0XHx+dK2tXXdEjdpjluRxk6393byTL/axz8+ZQYHv2pc8GLHctB1MVyhqsJFTEYPmgw3w1z4F3GP22lZqCySsx4u7XZ7pq6I/ms5+COtlzbBYZvsRg3WtFbtB1UTyCXRQfX2FlhfB+zSZkVwbA0W2eLvOieasejpb5gsCcYjeTVpT+aEyxutgrQZ1Z2zZdnfV1W9C+fofJOh6q3mHDF8s983AWHYTcwkwNvmY/0CTzHchfZvBGmlWRD4XYIdtD4ly2XOXdNy9OchrwHWiZQM6ubIsLFzCOXlVox/0qp7URV0tI/kvKq9Q8bxavFQ4vtlTZFPwUgtHMB28QKSsPwh6ecR9NGZgrJIXgEewyPN9srVrpC8V+nfu7QSqElv7SSBT7urbgRtt5wJktCv0vEVaCprJxlJ8bLOyNuC6BJUw7qRlJgCTq4ZZYBStGegF7739O8bXvTS63rqORAZBvVY96ykowWP+/znLJRDo+7GnAA3t7SB8dWRYEIN8jC2Z/30ytRvwtSOQ8gnOfCG+HpCv9/yfpZGnTRd+jXv5DcxXzOBHNJqjIpdO+sZChCnu0vSdi9RTkehot75gkZz9NobpvzjCMzb9pwSNJ4AszSwb4Fm0nvjCjrAyquOh589yWmA9fkOXwimSWpFFWxeBaLmHVPOY+S4gYQ0szqIYvD1IBze1KppaAP1fdAR8I8Ak6XTLCErTkmV4BdotXy89T8F8plSH1MXNYo4fvJDdhIbz3MAGC1
 /OMPFAOC
 ymXXaPZqZFlkB7UIapmSuT45oPfnrSsQF/8z25AUxxJtycbzmqaX6jv76liff1uj+/5lkmaiV3cRbixNw/2VEaRkM3Wa97qQ4QReP60FojH/WbJB2HP3kiC/zjwTvWplZoRbhh1XtwD42w2ZFNw5lZfrvR5dD7O8L1V0npbGn3U4esysJVINCFklgud4Mm5U87PFWP0XBWU8edjXkuXEzYpHuBLgtnL/c0S1iWdIP3A+8I/YTdTTPBn083MdX6IXeqxRk/PhVbThj5RR36emB9Zb8FznyBWqbpUq3kPJJIAiZSTuruQmvygWwcLy4tkbg0Yhgkl7XpJ28npwVIFOhYa6uOkjSyNZo5H3DR4W7PyQQFx5i9cPQT6RUTVBpOyEPBMUhNlvAmgieOCduK6scesA5ECZeSKBs8Qyc2xWLpa4o5n/p0yzmBhn99f3f9Ll5tOgYhAtbCZHPY3mhZSPOXzUszNLoMcYvia6T+PunkA5pJsfhZm5lv9xYb3jo1CcK9OUaO1OZsIOlwefHPmDu7aC0w2Ue45kWX5idsNEPFZholYQJ2jdFppVhlf9yJGo0YXfVW2xTOcDyo5c=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Baoquan He <hebaoquan@kylinos.cn>

Change free_swap_cluster_info() to take struct swap_info_struct* instead
of (cluster_info, maxpages). It now extracts the fields from si and
clears si->cluster_info after freeing to avoid a double free on the
swapon() error path.

The new parameter also lets the xswap path access si->flags in the
function.

Reviewed-by: Chris Li <chrisl@kernel.org>
Reviewed-by: Kunwu Chan <chentao@kylinos.cn>
Signed-off-by: Baoquan He <hebaoquan@kylinos.cn>
---
 mm/swapfile.c | 26 ++++++++++++++------------
 1 file changed, 14 insertions(+), 12 deletions(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index 558c4b75bf92..35a079f2bb76 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -3208,14 +3208,17 @@ static void wait_for_allocation(struct swap_info_struct *si)
 	}
 }
 
-static void free_swap_cluster_info(struct swap_cluster_info *cluster_info,
-				   unsigned long maxpages)
+static void free_swap_cluster_info(struct swap_info_struct *si)
 {
+	struct swap_cluster_info *cluster_info = si->cluster_info;
+	unsigned long maxpages = si->max;
 	struct swap_cluster_info *ci;
-	int i, nr_clusters = DIV_ROUND_UP(maxpages, SWAPFILE_CLUSTER);
+	int i, nr_clusters;
 
 	if (!cluster_info)
 		return;
+
+	nr_clusters = DIV_ROUND_UP(maxpages, SWAPFILE_CLUSTER);
 	for (i = 0; i < nr_clusters; i++) {
 		ci = cluster_info + i;
 		/* Cluster with bad marks count will have a remaining table */
@@ -3227,6 +3230,7 @@ static void free_swap_cluster_info(struct swap_cluster_info *cluster_info,
 		spin_unlock(&ci->lock);
 	}
 	kvfree(cluster_info);
+	si->cluster_info = NULL;
 }
 
 /*
@@ -3254,11 +3258,9 @@ static void flush_percpu_swap_cluster(struct swap_info_struct *si)
 SYSCALL_DEFINE1(swapoff, const char __user *, specialfile)
 {
 	struct swap_info_struct *p = NULL;
-	struct swap_cluster_info *cluster_info;
 	struct file *swap_file, *victim;
 	struct address_space *mapping;
 	struct inode *inode;
-	unsigned int maxpages;
 	int err, found = 0;
 
 	if (!capable(CAP_SYS_ADMIN))
@@ -3350,10 +3352,6 @@ SYSCALL_DEFINE1(swapoff, const char __user *, specialfile)
 
 	swap_file = p->swap_file;
 	p->swap_file = NULL;
-	maxpages = p->max;
-	cluster_info = p->cluster_info;
-	p->max = 0;
-	p->cluster_info = NULL;
 	spin_unlock(&p->lock);
 	spin_unlock(&swap_lock);
 	arch_swap_invalidate_area(p->type);
@@ -3361,7 +3359,9 @@ SYSCALL_DEFINE1(swapoff, const char __user *, specialfile)
 	mutex_unlock(&swapon_mutex);
 	kfree(p->global_cluster);
 	p->global_cluster = NULL;
-	free_swap_cluster_info(cluster_info, maxpages);
+	free_swap_cluster_info(p);
+	p->max = 0;
+	p->cluster_info = NULL;
 
 	inode = mapping->host;
 
@@ -3728,6 +3728,8 @@ static int setup_swap_clusters_info(struct swap_info_struct *si,
 	if (!cluster_info)
 		goto err;
 
+	si->cluster_info = cluster_info;
+
 	for (i = 0; i < nr_clusters; i++)
 		spin_lock_init(&cluster_info[i].lock);
 
@@ -3791,7 +3793,7 @@ static int setup_swap_clusters_info(struct swap_info_struct *si,
 	si->cluster_info = cluster_info;
 	return 0;
 err:
-	free_swap_cluster_info(cluster_info, maxpages);
+	free_swap_cluster_info(si);
 	return err;
 }
 
@@ -4013,7 +4015,7 @@ SYSCALL_DEFINE2(swapon, const char __user *, specialfile, int, swap_flags)
 	si->global_cluster = NULL;
 	inode = NULL;
 	destroy_swap_extents(si, swap_file);
-	free_swap_cluster_info(si->cluster_info, si->max);
+	free_swap_cluster_info(si);
 	si->cluster_info = NULL;
 	/*
 	 * Clear the SWP_USED flag after all resources are freed so
-- 
2.54.0


