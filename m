Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 86BD9606A681
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 11:57:32 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id AA2C46B05BD; Wed, 23 Dec 2026 06:56:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9B3CA6B05BE; Wed, 23 Dec 2026 06:56:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5BF466B05BA; Wed, 23 Dec 2026 06:56:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C32BF6B05B5
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 06:56:47 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id E5F621C575A
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 11:56:46 +0000 (UTC)
X-FDA: 85575096012.28.F0106F0
Received: from dggmsgout13.his.huawei.com (dggmsgout13.his.huawei.com [124.71.94.104])
	by imf08.hostedemail.com (Postfix) with ESMTP id BD3BE16000F
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 11:56:42 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=none;
	spf=pass (imf08.hostedemail.com: domain of yebin@huaweicloud.com designates 124.71.94.104 as permitted sender) smtp.mailfrom=yebin@huaweicloud.com;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798027005;
	b=yIji9ntZTrACyLhsOEVEmwAtCl5mxufLewC17IG5z04gzlreSBFYLJmloE7u27MLfsSbcW
	cpd0TCqE/k/EDw33qeoLvM4zGf1dB26YgcPXPEJeAwIWvb21Ll69l6qjPEmUAJCd2EJknc
	FHO5E7LYFBumMCYA+Od6O0AtOLjMc9w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798027005;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=hKkYL/MwSuuMWNWLnE46MpYQ5/u+FOWJCw5ef2hFbEg=;
	b=yDgxKV9VollOR9sZRzhVBDgGfit0VHv7Dxrz1MPqfxeJ+KO3gYSkOfx2CO3EUaon8XrUIF
	lW74FRa4e7iVaZCvmT4QErdI49jB7F3vscmqxSO4HdAwFWgEKklqHU+G//tsgjC/0GVukI
	qHYGPi4dRDdQrah0yZRVaH3VKj6+OIg=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=none;
	spf=pass (imf08.hostedemail.com: domain of yebin@huaweicloud.com designates 124.71.94.104 as permitted sender) smtp.mailfrom=yebin@huaweicloud.com;
	dmarc=none
Received: from mail.maildlp.com (unknown [172.19.163.170])
	by dggmsgout13.his.huawei.com (SkyGuard) with ESMTP id 4jvVnF4h3Fz1rrrD
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 19:55:45 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id 722F04056B
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 19:56:39 +0800 (CST)
Received: from huaweicloud.com (unknown [10.50.87.132])
	by APP1 (Coremail) with UTF8SMTPSA id cCh0CgDnzpX2titrxW_TCA--.10773S12;
	Wed, 23 Dec 2026 19:56:39 +0800 (CST)
From: Ye Bin <yebin@huaweicloud.com>
To: Jan Kara <jack@suse.cz>,
	Theodore Ts'o <tytso@mit.edu>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>,
	Mark Fasheh <mark@fasheh.com>,
	Joseph Qi <joseph.qi@linux.alibaba.com>,
	Dave Kleikamp <shaggy@kernel.org>,
	Hugh Dickins <hughd@google.com>
Cc: linux-ext4@vger.kernel.org,
	linux-f2fs-devel@lists.sourceforge.net,
	linux-fsdevel@vger.kernel.org,
	ocfs2-devel@lists.linux.dev,
	linux-mm@kvack.org,
	jfs-discussion@lists.sourceforge.net,
	Andreas Dilger <adilger.kernel@dilger.ca>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Joel Becker <jlbec@evilplan.org>,
	Heming Zhao <heming.zhao@suse.com>,
	David Hildenbrand <david@kernel.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Christoph Hellwig <hch@infradead.org>,
	Al Viro <viro@zeniv.linux.org.uk>
Subject: [PATCH v4 08/12] jfs: protect dquot acquisition against freezing
Date: Wed, 23 Dec 2026 19:56:32 +0800
Message-Id: <20261223115636.275396-9-yebin@huaweicloud.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223115636.275396-1-yebin@huaweicloud.com>
References: <20261223115636.275396-1-yebin@huaweicloud.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:cCh0CgDnzpX2titrxW_TCA--.10773S12
X-Coremail-Antispam: 1UD129KBjvJXoWxGry7tFykAFyfXw4rJFy8Grg_yoW5tr1xpF
	sru3Z5tF4UGF17uws3Ja1kA34F934kZ3y2yr4Iq34Sq3WYqw18tF1Ut34YvryfCrZ3Jrn8
	XF40gry2grW7CFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPvb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI8067AKxVWUAV
	Cq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28CjxkF64kEwVA0
	rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI8IcVCY1x0267
	AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv6xkF7I0E
	14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7
	xfMcIj6xIIjxv20xvE14v26r106r15McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Y
	z7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7CjxVAaw2
	AFwI0_GFv_Wryl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAq
	x4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r4a6r
	W5MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_JFI_Gr1lIxAIcVC0I7IYx2IY6xkF
	7I0E14v26r4UJVWxJr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14
	v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJbIYCTnIWIevJa73UjIFyTuY
	vjxUxrcTDUUUU
X-CM-SenderInfo: p1hex046kxt4xhlfz01xgou0bp/
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: BD3BE16000F
X-Rspam-User:
X-Stat-Signature: qq1jow38oa9osr16n3fyix14tombjdpt
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798027002-404865
X-HE-Meta: U2FsdGVkX1+fWlg8JpVuO6yUeOJvgAdR/SIbPWzTe56SsGzvecgR0cgLAvlrYIZIORSavxV5T9wKGLBRHReC5m3No5Q8YCJJ3V0nSmyPQ0VwT75dKpVA7D2PO0FUfvvtoTYc/1XEa/dnjvCJ8Y6y9AEsyxQgyF3+80xIVlaEYLb7wNDZwnemPqLUux7wqYimfuHRpM53g2Kci9oZAzwyN/0mTCvPH1e8EB9rp3EkeAe/jt/41oxQ9xMwjkWz7HOE0+V6VyEE4NGIDHZ8fBccOjmegavs9DTARh/qUDUau0SIxHn3PIt5mBwpfFBzFWhNcjIKMg7DxGlnIatiEhH1RmloTPpUMlMmmtIS6RUDQpPQF7oQFA+8MIr03xDFwkmX8OpLvSJKOe72Us2H6c8N6tE2xu9qZ9+bW7rlIxzNCHeTKCPpITBRYKw6xd6MMhr5ZEKv6MMkansOytCtCH1g2N69iPtUpatJdvVs5LRppst/qJQ/Bc4vFcJiHzMo0/jqg4ZEkPC//FCsHtjsWNvYtyizNVnd06EJziMPwCr8LdjwaEovC74RTfP7g/bbdNTecVp5roL8wx6lKeC/nFiID6h+5y8SvuN6htkKModaNIp6j02OchcWP4wYLN0aR6D4OQKrI9JW5K4RhGs/MGjtnJzVjI5VdQInhQL5F7mHQs5OJtsqAJNsoiZotwQ0GBnEjF8/0MTOAuQDSkTmmCrKxtzugFD2kicoIoouDVnZLiy/pTRLRfelmk5njQVFWffUKEwcWJqyl/B6QwWa4SiSxUwQG4fGrJI4od5NsjtrQXBnRFpho/are6qracIZJq/Lso2cGDvl//lIzjUblh3x2S6DyX1PTVtUHW04joV1uzXgCHJr5qbt6f62egMFXsUnRAPcDudKRyXop6QX3OIRqKIELay2HojysHm9ZC6hYp+LLj5PgrFqvinM7aZTXpiYkpQ6rKdvnuYRL4G8+J8
 D9vpaHR0
 rUd7NWwKL7ywm1sXAFdR1lnT7k2N4o4Ebmtexut2kd5CUNLfQZLF8bkEopzLh3b9CG7TAB/QUHjtG/spGJ2dJv2de34VBqwHDh+KeBDT93Ck73FlHbP4lPfw4wRF7HoRIq1GAzLXg5f/NNlx1VAKn5VkYPqDCgQzR8pglHPg/dIp3iFH1WEtfmwyBrb8aDMs+laLTxjIil5HhWju7pWsYSLP9nyrYyY2J29jnDIMiT01ntPU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ye Bin <yebin10@huawei.com>

Writable quota acquisition may need to extend the quota file.
jfs_quota_write() calls jfs_get_block(..., create=1), which for a new
quota entry enters extAlloc() -> txBeginAnon().  txBeginAnon() sleeps on
log->syncwait while log_QUIESCE is set by jfs_freeze() until
jfs_unfreeze() clears it, and the acquisition path already holds
dquot->dq_lock and dqio_sem at that point.

A read-only quota query on a frozen filesystem holds s_umount for reading
and waits for dq_lock/dqio_sem, while thaw_super() needs s_umount for
writing, so the blocked quota acquisition and thaw_super() deadlock.

Protect non-read-only quota acquisition with sb_start_intwrite() before
dquot_acquire() takes dq_lock, matching the freeze protection added to
ext4.  If the filesystem is already frozen, the task now blocks before
taking any quota locks; otherwise freeze_super() waits for the acquisition
to finish before calling jfs_freeze() and setting log_QUIESCE.  Read-only
lookups skip the protection as they do not write the quota file.

Fixes: 907f4554e252 ("dquot: move dquot initialization responsibility into the filesystem")
Signed-off-by: Ye Bin <yebin10@huawei.com>
---
 fs/jfs/super.c | 35 ++++++++++++++++++++++++++++++++++-
 1 file changed, 34 insertions(+), 1 deletion(-)

diff --git a/fs/jfs/super.c b/fs/jfs/super.c
index e7b43c2860a3..176b32ed66a0 100644
--- a/fs/jfs/super.c
+++ b/fs/jfs/super.c
@@ -42,6 +42,9 @@ static struct kmem_cache *jfs_inode_cachep;
 
 static const struct super_operations jfs_super_operations;
 static const struct export_operations jfs_export_operations;
+#ifdef CONFIG_QUOTA
+static const struct dquot_operations jfs_dquot_operations;
+#endif
 static struct file_system_type jfs_fs_type;
 
 #define MAX_COMMIT_THREADS 64
@@ -510,7 +513,7 @@ static int jfs_fill_super(struct super_block *sb, struct fs_context *fc)
 	sb->s_export_op = &jfs_export_operations;
 	sb->s_xattr = jfs_xattr_handlers;
 #ifdef CONFIG_QUOTA
-	sb->dq_op = &dquot_operations;
+	sb->dq_op = &jfs_dquot_operations;
 	sb->s_qcop = &jfs_quotactl_ops;
 	sb->s_quota_types = QTYPE_MASK_USR | QTYPE_MASK_GRP;
 #endif
@@ -821,6 +824,36 @@ static struct dquot __rcu **jfs_get_dquots(struct inode *inode)
 	return JFS_IP(inode)->i_dquot;
 }
 
+static int jfs_acquire_dquot(struct dquot *dquot, bool readonly)
+{
+	int ret;
+
+	if (readonly)
+		return dquot_acquire(dquot, true);
+
+	/*
+	 * Quota acquisition may extend the quota file and start a JFS
+	 * anonymous transaction in extAlloc().  Take freeze protection
+	 * before dq_lock so we either finish before jfs_freeze() sets
+	 * log_QUIESCE or block before holding any quota locks.
+	 */
+	sb_start_intwrite(dquot->dq_sb);
+	ret = dquot_acquire(dquot, false);
+	sb_end_intwrite(dquot->dq_sb);
+	return ret;
+}
+
+static const struct dquot_operations jfs_dquot_operations = {
+	.write_dquot	= dquot_commit,
+	.alloc_dquot	= dquot_alloc,
+	.destroy_dquot	= dquot_destroy,
+	.acquire_dquot	= jfs_acquire_dquot,
+	.release_dquot	= dquot_release,
+	.mark_dirty	= dquot_mark_dquot_dirty,
+	.write_info	= dquot_commit_info,
+	.get_next_id	= dquot_get_next_id,
+};
+
 static int jfs_quota_on(struct super_block *sb, int type, int format_id,
 			const struct path *path)
 {
-- 
2.34.1


