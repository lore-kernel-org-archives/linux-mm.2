Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 33F74606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 16:44:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pV1IeC7J
Received: by kanga.kvack.org (Postfix)
	id 7E3C96B05BF; Thu,  3 Dec 2026 11:44:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7BA596B05C0; Thu,  3 Dec 2026 11:44:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6F8626B05C1; Thu,  3 Dec 2026 11:44:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 3B9FE6B05BF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:44:28 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id B56EF1A06BF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:44:27 +0000 (UTC)
X-FDA: 85503244974.29.0522FFB
Received: from mta0.migadu.com (out-75.mta0.migadu.com [91.218.175.75])
	by imf22.hostedemail.com (Postfix) with ESMTP id BC8FBC000C
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:44:25 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=pV1IeC7J;
	spf=pass (imf22.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.75 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796316266;
	b=BPcn3kZCiTRxa/T1RVVlpRCM0rP7Z5M+RVX8L+0gr3MOHBX0uUGByMH7y6mL6cFdo4XJ/6
	sncRBZCNd0lqidcE++FFLUyUvPRspKxqYRQlscKgbM+HPG8Pb5UGgiE1ItILYW20fwRmol
	hNdyjsxb4+eNH+D3pYQnvkulgzRVZWQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796316266;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cdSgugpkftqzOIkaqIninFyN6NpM7RgXI07YueRjrWI=;
	b=KWqNPxczMJVAjaWurs7Gn+s25xHC9ieIfDVxUwRlsW7DSj9pc33881fmRscJTIE/yazcxW
	6n4PWRMsopG2jHzhYkznUdIJIvB/cSdCPTb4CUtdZak8YlJjFpOvbvTkPerFpPhRAsun3R
	NAaRWOqUM8F991BkCqYCDINV3ezNvrQ=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=pV1IeC7J;
	spf=pass (imf22.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.75 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=6klAZhcqi6Lxv1H5Iuh6bSjCwyF2IL6jR8nNZYpIyqE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796316264; v=1; x=1796921064;
 b=pV1IeC7JpBer7uOdSandsRFXRd2puEzGidiYzg1Xep1Ih3JYdsBm3go/re5oU3m6KPAqmq1s
 a4LJWZDLBc5UCf1O8HDiZXtsnpzPSjeEcj50owrGzIdYG41sEWReTqfiDGX4M1Q9q708Yt0k5fG
 up5HhC0JNbp9H+moIavfFS+A=
X-Envelope-To: linux-mm@kvack.org
Received: by mta12.migadu.com with ESMTPS id 73b05876c02b44f8;
	Thu, 03 Dec 2026 16:44:24 +0000
X-Mizu-Trace-ID: 73b05876c02b44f8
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
Subject: [PATCH v8 07/14] mm, swap: refactor swapoff and add xswap_destroy
Date: Fri,  4 Dec 2026 00:43:29 +0800
Message-ID: <20261203164336.864691-8-baoquan.he@linux.dev>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261203164336.864691-1-baoquan.he@linux.dev>
References: <20261203164336.864691-1-baoquan.he@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-type: text/plain
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 4xacgxyrttynhqxs9ntrmef18j1xi5as
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: BC8FBC000C
X-Rspam-User:
X-HE-Tag: 1796316265-508341
X-HE-Meta: U2FsdGVkX1/20t1yznOLQ9+HUCPj6iRvMOFIByAdtRytKQwkuvTQUiAMkTUJLPNam3ASjSev0AXRKWXCbMsMpo9zZA1X5OAyHIEMYLxIgNAIAl0zkWiWJ3Z74D4A7fcJZD7MzoSjZrOdmljOcJ8pRxx2RkaVHoYZoJKBJXbd9j9UJfabLzXaoRIYSfYxQjbrkWHa3p4P8ht9lKhQ+VTQ0E6L/w7woa3JSv4+6xUxb86xnLxGwB5WvJPV09ITdNa/gd3cNJlM1NCiB7ZvL3B7BWqPkTrg5Z9EyRo4VmiRaEcQtIIOAxEnFmKACGsH11z6hPmLuhE24X1SS/ypGKGmUrAuamK99zmKQjKjmMvRPAahutKdKO1x3J38h0ofucAV3RyABu1I9lCoAta/zk67ybZI1mwKD+a28tPW9Rfa9YGuxruw0QCMjFxhU5+fCUImc6awtl+nPPcIDYd/AhIfkoyx968/u7zE+Ntp1G+qXlC0wp0gp9YZBI3W2B/AW6zFZqW5ZZcPd2KPCU8IjcNvVfzGx0+ZYhMIvyGI6uByulk/TcnA4/93c2ODa8Qv3so5SiciInzWAE6tdvtudbSQanlGe/6aXAHw0HUjSO92AioLzdSXtCLomaACWI9Pnxmp/oF+zuaWXOv1sKrHMNzQmU3NzbmeGa2Hdyh4GzWfgk3xgqPZIp2ydON8ZUKmw3LSlKVyJjNyWXhTBkdmTAk9iQn1zHCuUzoZi9XNsWb/HK1/m/0H1BFfQedp4G3rr7XRWgK7dB5DyD8Oy/ZTgek4hOjeTX6px9e/XvoW5mZmHgOhTUk/ZWNlaHBGKfS5juBTy2TzXKMS1wi3jx0AWH0TC9W9Gnk7BHUGop+IlOdDe90w7fAjrerLSsQv79ZaFaTSQsmhUdBTMFEQMzfyqTAHSF8g0jmAWHIf1BxZegl5bKcQWm7fmH8xoiE/uuDCrzWpiObihPl6RFHz73lIaYg
 8VBvSAxy
 DGIccjD12Q08senDaMFvIY1GGQF2JjJDP2ZW1cB9SDQcQifJjV7CGXe1G0VIjTkLzFngqdc8Ua1a67e346igETFe27LIzoZFT+SJesowwfpZOlvktXniiSHN9NdF0/Oi6EBggTFyJNQV86RGNDpv1pIapUnErL0DVx3dKpOXvEQA4yF63fEutEykJSic8NnhA34YQEAwLeJU2Eqh42qB5cpTaQZfAEIGEpa3eJ7r81xadTTJKQWiC9VwVXlMdbCYmuOrpRsNzLWP4yx92YrXsXmkHjqC/zTovNOLSiydwBdlgVflopcan1dGiNXiyvqkZuFcPYPoE2Bc2TEzwKzUZkFXyPGNajh1tJb9E1fe4hXjHoXEaMNc4HhS1PnhHtJq9NRN+4ui+q8GRlFXb1GcEOdQHgta+RXaGouFDQNr5oEVa6IyPzmfZlGObjzGLavq9ZZ8MaJKeeLv91MxGifqLgg0fo1XpflqUTw6LZ3LctCBFW39q2tp5Hmrs+JcALYqg+wlAbIfXAhICYgoJNyRRWBhiRhhqGUdi0qN44W9U7qZjd1kyz3ItiYAyGQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Baoquan He <hebaoquan@kylinos.cn>

Extract __swapoff() from sys_swapoff() so the teardown logic can be
shared, and make it work for file-less devices.

Add xswap_destroy(), reached through the name /proc/swaps prints.
"xswap" is not a path, so the name cannot be opened, and "swapoff -a"
passes it back unchanged.

A real file or directory keeps precedence: only a name that cannot be
opened (-ENOENT) is taken for the device, so a plain file is never
mistaken for it.  The name is compared with strcmp() against the one
name the kernel prints, so there is no parsing.

Destroy is serialized with create by xswap_ctl_lock, and it refuses a
device that is pinned for hibernation.

Signed-off-by: Baoquan He <hebaoquan@kylinos.cn>
---
 mm/swapfile.c | 148 +++++++++++++++++++++++++++++++++++++++++++-------
 1 file changed, 127 insertions(+), 21 deletions(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index 4e598ab8da65..1f319e365b68 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -69,6 +69,8 @@
 
 static int xswap_create(int prio);
 static int xswap_create_by_name(const char *name, int swap_flags);
+static int xswap_destroy(void);
+static int xswap_destroy_by_name(const char *name);
 
 /* Serializes create and destroy: at most one xswap device exists. */
 static DEFINE_MUTEX(xswap_ctl_lock);
@@ -77,6 +79,11 @@ static inline int xswap_create_by_name(const char *name, int swap_flags)
 {
 	return -ENOENT;
 }
+
+static inline int xswap_destroy_by_name(const char *name)
+{
+	return -ENOENT;
+}
 #endif /* CONFIG_XSWAP */
 
 static void swap_range_alloc(struct swap_info_struct *si,
@@ -3360,13 +3367,14 @@ static void flush_percpu_swap_cluster(struct swap_info_struct *si)
 	}
 }
 
+static int swap_info_remove(struct swap_info_struct *p);
+static int __swapoff(struct swap_info_struct *p);
 
 SYSCALL_DEFINE1(swapoff, const char __user *, specialfile)
 {
 	struct swap_info_struct *p = NULL;
-	struct file *swap_file, *victim;
+	struct file *victim;
 	struct address_space *mapping;
-	struct inode *inode;
 	int err, found = 0;
 
 	if (!capable(CAP_SYS_ADMIN))
@@ -3375,15 +3383,30 @@ SYSCALL_DEFINE1(swapoff, const char __user *, specialfile)
 	BUG_ON(!current->mm);
 
 	CLASS(filename, pathname)(specialfile);
+	if (IS_ERR(pathname))
+		return PTR_ERR(pathname);
+
 	victim = file_open_name(pathname, O_RDWR|O_LARGEFILE, 0);
-	if (IS_ERR(victim))
-		return PTR_ERR(victim);
+	if (IS_ERR(victim)) {
+		/*
+		 * /proc/swaps shows a name that cannot be opened; accept it
+		 * so swapoff -a works.  Only -ENOENT means "no such path",
+		 * so a file of that name keeps precedence.
+		 */
+		if (PTR_ERR(victim) != -ENOENT)
+			return PTR_ERR(victim);
+
+		err = xswap_destroy_by_name(pathname->name);
+		if (err == -ENOENT)
+			return PTR_ERR(victim);
+		return err;
+	}
 
 	mapping = victim->f_mapping;
 	spin_lock(&swap_lock);
 	plist_for_each_entry(p, &swap_active_head, list) {
 		if (p->flags & SWP_WRITEOK) {
-			if (p->swap_file->f_mapping == mapping) {
+			if (p->swap_file && p->swap_file->f_mapping == mapping) {
 				found = 1;
 				break;
 			}
@@ -3402,20 +3425,50 @@ SYSCALL_DEFINE1(swapoff, const char __user *, specialfile)
 		goto out_dput;
 	}
 
-	if (!security_vm_enough_memory_mm(current->mm, p->pages))
-		vm_unacct_memory(p->pages);
-	else {
-		err = -ENOMEM;
+	err = swap_info_remove(p);
+	if (err) {
 		spin_unlock(&swap_lock);
 		goto out_dput;
 	}
+	spin_unlock(&swap_lock);
+
+	err = __swapoff(p);
+
+out_dput:
+	filp_close(victim, NULL);
+	return err;
+}
+
+/*
+ * Drop @p from the avail and active lists and undo its accounting.  The
+ * caller must hold swap_lock and have checked that @p is WRITEOK and not
+ * pinned for hibernation.
+ *
+ * Returns 0, or -ENOMEM with swap_lock still held.
+ */
+static int swap_info_remove(struct swap_info_struct *p)
+{
+	if (!security_vm_enough_memory_mm(current->mm, p->pages))
+		vm_unacct_memory(p->pages);
+	else
+		return -ENOMEM;
+
 	spin_lock(&p->lock);
 	del_from_avail_list(p, true);
 	plist_del(&p->list, &swap_active_head);
 	atomic_long_sub(p->pages, &nr_swap_pages);
 	total_swap_pages -= p->pages;
 	spin_unlock(&p->lock);
-	spin_unlock(&swap_lock);
+	return 0;
+}
+
+/* Common swap teardown after list removal; shared by sys_swapoff() and
+ * xswap_destroy().
+ */
+static int __swapoff(struct swap_info_struct *p)
+{
+	struct file *swap_file = NULL;
+	int err;
 
 	wait_for_allocation(p);
 
@@ -3426,7 +3479,7 @@ SYSCALL_DEFINE1(swapoff, const char __user *, specialfile)
 	if (err) {
 		/* re-insert swap space back into swap_list */
 		reinsert_swap_info(p);
-		goto out_dput;
+		return err;
 	}
 
 	/*
@@ -3466,15 +3519,21 @@ SYSCALL_DEFINE1(swapoff, const char __user *, specialfile)
 	kfree(p->global_cluster);
 	p->global_cluster = NULL;
 	free_swap_cluster_info(p);
+	/*
+	 * The device is off swap_active_head and no longer WRITEOK, so no
+	 * reader can observe these; clearing them here needs no lock.
+	 */
 	p->max = 0;
 	p->cluster_info = NULL;
 
-	inode = mapping->host;
+	if (swap_file) {
+		struct inode *inode = swap_file->f_mapping->host;
 
-	inode_lock(inode);
-	inode->i_flags &= ~S_SWAPFILE;
-	inode_unlock(inode);
-	filp_close(swap_file, NULL);
+		inode_lock(inode);
+		inode->i_flags &= ~S_SWAPFILE;
+		inode_unlock(inode);
+		filp_close(swap_file, NULL);
+	}
 
 	/*
 	 * Clear the SWP_USED flag after all resources are freed so that swapon
@@ -3485,13 +3544,10 @@ SYSCALL_DEFINE1(swapoff, const char __user *, specialfile)
 	p->flags = 0;
 	spin_unlock(&swap_lock);
 
-	err = 0;
 	atomic_inc(&proc_poll_event);
 	wake_up_interruptible(&proc_poll_wait);
 
-out_dput:
-	filp_close(victim, NULL);
-	return err;
+	return 0;
 }
 
 #ifdef CONFIG_PROC_FS
@@ -4114,7 +4170,57 @@ static int xswap_create(int prio)
 	goto out;
 }
 
-/* A name, not a path: only -ENOENT from opening it gets here. */
+/* Tear down the file-less xswap device. */
+static int xswap_destroy(void)
+{
+	struct swap_info_struct *p = NULL;
+	unsigned int type;
+	int err;
+
+	mutex_lock(&xswap_ctl_lock);
+
+	spin_lock(&swap_lock);
+	/* Only a fully enabled device; a half-created one does not count. */
+	for (type = 0; type < nr_swapfiles; type++) {
+		struct swap_info_struct *q = swap_info[type];
+
+		if (q && (q->flags & (SWP_XSWAP | SWP_WRITEOK)) ==
+			 (SWP_XSWAP | SWP_WRITEOK)) {
+			p = q;
+			break;
+		}
+	}
+	if (!p) {
+		spin_unlock(&swap_lock);
+		err = -ENOENT;
+		goto out;
+	}
+	/* Refuse swapoff while the device is pinned for hibernation */
+	if (p->flags & SWP_HIBERNATION) {
+		spin_unlock(&swap_lock);
+		err = -EBUSY;
+		goto out;
+	}
+
+	err = swap_info_remove(p);
+	spin_unlock(&swap_lock);
+	if (!err)
+		err = __swapoff(p);
+out:
+	mutex_unlock(&xswap_ctl_lock);
+	return err;
+}
+
+/* /proc/swaps shows XSWAP_NAME; accept it so swapoff -a works. */
+static int xswap_destroy_by_name(const char *name)
+{
+	if (strcmp(name, XSWAP_NAME))
+		return -ENOENT;
+
+	return xswap_destroy();
+}
+
+/* The swapon counterpart of xswap_destroy_by_name(). */
 static int xswap_create_by_name(const char *name, int swap_flags)
 {
 	int prio = DEF_XSWAP_PRIO;
-- 
2.54.0


