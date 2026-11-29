Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 42910606A339
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 15:08:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FIG8KLlW
Received: by kanga.kvack.org (Postfix)
	id 649786B05B3; Sun, 29 Nov 2026 10:08:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5F9E96B05B4; Sun, 29 Nov 2026 10:08:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5105F6B05B5; Sun, 29 Nov 2026 10:08:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 241F26B05B3
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:08:30 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 8BDC340826
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 15:08:28 +0000 (UTC)
X-FDA: 85488487896.16.17C4B30
Received: from mta0.migadu.com (out-115.mta0.migadu.com [91.218.175.115])
	by imf14.hostedemail.com (Postfix) with ESMTP id 7693B10000E
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 15:08:26 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=FIG8KLlW;
	spf=pass (imf14.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.115 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795964906;
	b=vWDnmNXyZKdBCuGaHhWEJySrJx+F4fq4i8j1J9jAn9Jqw8OxxRf2IOs4sNnmTrVAdPU+6V
	HRF93XREC6oUJwdTFqFfqfD2WIAwGAZW+iCKZBF71TABT42ePK3DwMbjaCl+pbX2GIEF+r
	zQH70SrDYL4Rc6ARjTYKJac96A038Q4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795964906;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wqeYfKLkqkO2fo0Ok6Kpook35o5H/Hggacweb9IUcO8=;
	b=CKYVvUC5q/79xc+HgL1LTaDHp96EbxM4JihtuRk+ZoCJgkJ9H1tuAEgRk9NrY9AaEGt11k
	R42UX+tJlIcEt+AABMvT1w+hRwW85QnwCu21owKxj508hRNs/nJ2ZIDJZs6xKha8BPUucI
	FbFB1cX+7ls2h3wof1Sb6I8rMd12WI8=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=FIG8KLlW;
	spf=pass (imf14.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.115 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=2bXaGVW2NID6qzPP0iSrWS/UKvSBqUCkOqdFi1F6OSc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795964904; v=1; x=1796569704;
 b=FIG8KLlWQPIWs4LN9Z3TuWVvNEJ7wcJtSEHqhT2j27U+yDvEGJ+PornDwEVBtOx/k7zoMHJZ
 eIGv8SmbrRSe+/GIe8nU1ZPiOaxngiYgpoSDsXIUNlpXidZKG3xoEvseksEZ1FO0pFR9z4AS2k3
 q1UGWpEfYmHoMkX/747D5SZ8=
X-Envelope-To: linux-mm@kvack.org
Received: by mta11.migadu.com with ESMTPS id e76d2066e95306e2;
	Sun, 29 Nov 2026 15:08:24 +0000
X-Mizu-Trace-ID: e76d2066e95306e2
X-Migadu-Flow: FLOW_OUT
From: Baoquan He <baoquan.he@linux.dev>
To: linux-mm@kvack.org
Cc: akpm@linux-foundation.org,
	david@kernel.org,
	chrisl@kernel.org,
	kasong@tencent.com,
	urezki@gmail.com,
	hannes@cmpxchg.org,
	corbet@lwn.net,
	nphamcs@gmail.com,
	baohua@kernel.org,
	youngjun.park@lge.com,
	shikemeng@huaweicloud.com,
	yosry@kernel.org,
	chengming.zhou@linux.dev,
	kunwu.chan@gmail.com,
	klarasmodin@gmail.com,
	linux-kernel@vger.kernel.org,
	baoquan.he@linux.dev,
	Baoquan He <hebaoquan@kylinos.cn>,
	Kunwu Chan <chentao@kylinos.cn>
Subject: [PATCH v7 03/14] mm, swap: refactor free_swap_cluster_info to take swap_info_struct
Date: Sun, 29 Nov 2026 23:07:44 +0800
Message-ID: <20261129150755.191662-4-baoquan.he@linux.dev>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261129150755.191662-1-baoquan.he@linux.dev>
References: <20261129150755.191662-1-baoquan.he@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-type: text/plain
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 7693B10000E
X-Stat-Signature: 9asw1dfai6nfqe4arg5yj4zswr7n5jmf
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795964906-471498
X-HE-Meta: U2FsdGVkX190UwOBnQ/e2Gdu+QQNKJ+3MTCmBTUUShabbQngCTrvou5dPH0EBNo0xpRTewDkgJxObIfSxiPnU+qMSqvYgz2bN/+0AqZiNjypxa7OhYp1o9k6YbRa/ycYIBdc2CUnr5STZMGecXzMluAkKezr1wXA0oycoqcu+Mu9wP3aCPFnqqMpHI/09BtPgA5OXfvs5+WoXDGs7+8CRBjqAh1Kq75aC6oY7qoatphAlHbtSQd+oeyEVA10m2xm6sRS5IepEbURBzgP1GI9dzF6Q/0yy5At85Yy4bcE7yeOQaPO2QE3aYCCfnzLrbhdpCNUdqvPmUplPl2wE4FUR4Zf2Xe+el3BOHlosJlAgCzgCU7MFqxgdiLVAhtREupqNSfXbQfpiOCRNF3xXlMpDkA4o3cuR4qIXqsfa8bi+jUnTsnfyKa0b7OBR6nPz8nS7tKlN6rk6+/OR2FwoD5B/eBsSyW+eavXcbksWuGI9fTzu/amTp4rOQTk5nN2B0fYaIDv2wV8MQYlF+qpGY3+gkM0JxBI0NA07j6pXF+nKbd4YlbZSn6O0qxnJBVm5FpjrdChgSaykVC88ohl0jTq7xKrZMokQ3+PCvoFJZdS6eJcNEvVQiEkhJAKxKMia5gsygLiRuvGm4MPmiGiJ7BrJqEwb/+l6jeR7lxnGsiP0MT69fpZsZKZ8coTuOJqWhjNMgYZhRfjpVPhrwLU1dS5eLmreUYp0zoRspIJRFcXqNk16GZxudB+eAgyua+snin0YhtKLACUVMEs65eilNAZDkm5CengMFpwtHrhWAnChgp6V0NmMSpsMG2tJrKpTERTKEysVSbI6Zb+VgPpmpLmyi1JR9KtDfnvBgxmynFitrM1oU0HvcDn5tZxJU7mVhqs4xB1V9kWXlKP+8vSK0MOtd8BIqkbyb85zXvSINmKwHz5kUrBzbMkxhXTpaM1UXzIDZY9fP9u+kFvJkF7+PN
 0WKMWkxi
 3LCUdjxTI+BlrQRda7QyAilG/4gGHM+EEaChddMfM65UwOmmctdd3GuVq1gLzF25tFuNRYgxrl3/N2rny/WuA45ngEWaNLcUM4QodcLqNCq9d4ymi9sqGRlo7ANtWCP1QtC9gwwgkAfIY0Z1+lNb1sVWDPvDHkUAhQvJHElD92269gXjAwVpBbjCEXFisXyEm+yyb1q7fpDl1BLENWCojDOSLHAVdi46AY9ElrkJNwQAonsv6wdWYBCD5OboAbMDENKbUnKgTzSdoApDy+7tOBN2oWWEjR9PyoJE0CTvSpqiFUz3X+C3d9bP1/ZBpAdhKYEZ30QvhHR3ACK40D7Nbz0dGytrZmwYXuD7CwyFxt+QCt40rduvYQ4ujrqM970XB64/DpIp7X3Q9svpCo727YL+mtL4KX+9+22z1dgX8AUfi3o9hitL9pLFWECcyL7YTQ79H6+0o6NukofXJKqp9hGOHEEv2kuG75STH2GZPUaWXrU4/eceFCfBBDaxNPSMnihsrzCzMfendfE4w57ud6VKtb67jtrL2U4kB0NxolZlEZyLmO6EPtpnvxI9Lwy8TsejYUBUgkBrbTGM=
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


