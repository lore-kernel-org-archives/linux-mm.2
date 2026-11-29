Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 43E5F606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 15:08:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AIlMifAx
Received: by kanga.kvack.org (Postfix)
	id D01AB6B05BB; Sun, 29 Nov 2026 10:08:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CB2456B05BC; Sun, 29 Nov 2026 10:08:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B79BD6B05BD; Sun, 29 Nov 2026 10:08:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 8F9BF6B05BB
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:08:54 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 974921C40EC
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 15:08:52 +0000 (UTC)
X-FDA: 85488488904.11.C987E15
Received: from mta1.migadu.com (out-106.mta1.migadu.com [95.215.58.106])
	by imf06.hostedemail.com (Postfix) with ESMTP id 71A5218000E
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 15:08:50 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=AIlMifAx;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf06.hostedemail.com: domain of baoquan.he@linux.dev designates 95.215.58.106 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795964930;
	b=TqT1Pq5+Bl9BTKy61eN44AvgjcPejBamj6qrqFTBgU4IHo4qLB1cxWglYyk4Thh9PhrNcA
	6P481PR3t5f385/7Zv375CEdnorZgBuAPyQcP6PH/tGxpb9RtSA+J9it/AMs5T9wqGUVfe
	XZKLCrfLzyRkHyj0jGqxDvhTFdj/Lh8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795964930;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cdSgugpkftqzOIkaqIninFyN6NpM7RgXI07YueRjrWI=;
	b=f7aOi7Q1LXlsDWP1Rrtu025/PYN1BIuqr3iDH5jGfDMMOPHjo/8hKtDPSLMF5giAvIlkga
	4B0GVcrbPBc71vcVTRBxQ69SeJ75Mtf/7WrLiHl1hYuyxA/VrJKnoZKxrJYT00DzU16lwd
	9DJQDJWvQtUdT5p5ZaxejLUwppkoHMM=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=AIlMifAx;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf06.hostedemail.com: domain of baoquan.he@linux.dev designates 95.215.58.106 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=6klAZhcqi6Lxv1H5Iuh6bSjCwyF2IL6jR8nNZYpIyqE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795964929; v=1; x=1796569729;
 b=AIlMifAxG3ytuqOYqZeLolJuFJJWVeWDz5V3lgll5dWi7Gj2XSgK9GQXP64y9MVDDRZhksR3
 i5l1tXLyUjDoOg25VgifeptfSAkaIlXA1U582xVyV/axsKDA4bcmpn4pAEUv/Focd7qRLoTTCQX
 qVXjKjED+MthuR2Q2Sb0/sJQ=
X-Envelope-To: linux-mm@kvack.org
Received: by mta11.migadu.com with ESMTPS id 7680b13321e5abf1;
	Sun, 29 Nov 2026 15:08:49 +0000
X-Mizu-Trace-ID: 7680b13321e5abf1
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
	Baoquan He <hebaoquan@kylinos.cn>
Subject: [PATCH v7 07/14] mm, swap: refactor swapoff and add xswap_destroy
Date: Sun, 29 Nov 2026 23:07:48 +0800
Message-ID: <20261129150755.191662-8-baoquan.he@linux.dev>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261129150755.191662-1-baoquan.he@linux.dev>
References: <20261129150755.191662-1-baoquan.he@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-type: text/plain
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 3wsk43fbc4xs3s6q5mqnert1o634e4tg
X-Rspamd-Queue-Id: 71A5218000E
X-Rspam-User:
X-Rspamd-Server: rspam03
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795964930-192263
X-HE-Meta: U2FsdGVkX19XqlZflay+S1yMczuwzcPiY/nelSaC1RUtxWsvV05XrBXqVLWKbISMa3to4lMtoy3VKagAH/q1+3OjIdiRet4rwmmg1efNoQfPh9+HYp5oohmqc3oa5d57D4CXU6EEPCIdDOQMO06p1TvPKc2fnhBUChuKGK3VQ9ymA8Fr5g5NnqWbUk2krJWHxKLDwRz2yAblokbyZo64RKTxpxe97czT+L6JO72O78DOl1b+zNrffiWMsCDmiDW7JDSvKXA2a6TYN2Q8aA8JZwksuQ1VMVjth+HCKwrdjObd2q2Nvv4KsrKk7fPQGgVT7pHmGOmtmfJMngXHjErPu/R5juToagVWD1FWL8MId9elF2pan5ZDdHr0HW17Ye/mpT9C5YkCwv+rv9A7Rw8zibr4KKnVkNnGfaMHVv7tkhGvrCepGD5UEEiVNYMJe+DVL8/iS/ycSf8enbDQPXrY5d//PuINRrHjmxrYFcfQIBQb37QtZH56vm3izarnAb61tDFy0YusVYZCFE21+iZ89WBC+WXePKdVb4t6RZhDiWpzjNMlANAN7fzhKcaGc/578gWW/nsI0AcNALOtTaPhCZxK8ENqmplamJe76xXeetOIbig6EGYVyalxHvK7+tMRWMRDt75Aztaf8Pn5S/BaZBMhn7+eIEzc5uufB+KLx232kzQAIlduOEbPndwfYZVXYQ/PzhYCXLBtILjZJLst1rWp2+PaAfflIDIj4JDnxy5USunJGt69UvjDRhCUYOwEvM73A+hDrhU+lRmevoBvsFYPs8hgKhElSz0vTawypTu8Ck/b74ImlgI/MuBtIts1WtwOT6bWrXSeoWg2mNVycQeDsJbmCmTDncjy8SvBis9BcEKYAhC/x61YMm6uMgz61yUKu0ua2MgOXMzhbIsXlCZEksxbT5jhNgcmyo/eyIPAVSDKZy2hjCgEOteqwb3k30gMCNJkK23GjkC6awc
 XJiKhgtH
 xcW4ku9PIDukVkmRKkR1Anrf6lAwYg/9Zkguxk8E68FVrj9vzo8p5LFKdscYeUZLQuUblXsnIq8+WrM/2vfRM/iVAQCHu++E6I4JMHh92tWKuSB3YWnBwW7t324T3BWY10kAyRp9lzjmC20KbWkRoKestxYfXDwtoDYoUmiOKWH0/XHp4s8DXfk5x5GwosybQepDBWY4by5SIbCP1aB7SL3HBIavfXktFey52Tej96ksrwxVoo1yTHdIcvuFV6bpnddF02TBZMtF8p3OEk3mDjvVNSO8pZYVbRzYAWaWdBfNPOCQ6Nt0YtOiHO/GbIg34xTiGI8RBx1BJT9r3Qt2OcgdCFxO9VOJu6IAVL8FLk9vBcfPA0rGiJOUsv6Hq5utvcfRgGz7eLj16bkLbkggbVVlPz1JXRG6EQ9FQfIqGZ9DvQ/0wY6NoPHAegN4yInQF4mjGFI0id4M2YnYkOs99WEcW6bs7Cfnj3aJwenIdOwHkVOK7SdbSuYe2EfxP+cLORvk+jH2mZwTFwP2UB48s3dvFIXPNmxixC6trei73zZxZ4NKFFhohmAfj2w==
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


