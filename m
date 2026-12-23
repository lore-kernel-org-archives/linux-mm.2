Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7B755606A69A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 11:57:47 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 2645B6B05BE; Wed, 23 Dec 2026 06:56:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 215916B05BF; Wed, 23 Dec 2026 06:56:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0B5BF6B05C0; Wed, 23 Dec 2026 06:56:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D266E6B05BE
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 06:56:53 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 5E5901C5759
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 11:56:53 +0000 (UTC)
X-FDA: 85575096306.28.A168F8C
Received: from dggmsgout13.his.huawei.com (dggmsgout13.his.huawei.com [124.71.94.104])
	by imf22.hostedemail.com (Postfix) with ESMTP id 3BD95C0009
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 11:56:50 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=none;
	dmarc=none;
	spf=pass (imf22.hostedemail.com: domain of yebin@huaweicloud.com designates 124.71.94.104 as permitted sender) smtp.mailfrom=yebin@huaweicloud.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798027011;
	b=Ird3wRERNS29jW3xHU+LQiLuuNBKUQ48c0X6NWcwFYnqifvRt/t+0SB7h5DTyIpOuDFi5J
	i1WeE5HIhDoOTYxXYRJfH+2L80LqHy57ZPjrpUw5oCh2yzOEgDTfiGczTi3fMUKFdmwrkT
	xV8kfhuo0BxmF5heO7dsWjmRKXnjHoU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798027011;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=R/QivKj1Nb7VKaOVd0NsWoHK7cA3bWCAWBxsBmsVUSQ=;
	b=OXwzkO4jwKOvBP6H9Ic8oA2pcjgD01sN/woohqFbLyvRW8bRLR5o76eiZ7HahtOnFgTSIZ
	iHlOLDBYXj2by3M0PmnyNP25byMBrkbXIs8No8/OnK1L3L8Roz6Yn5x3Y1LTa5lJWv+7rq
	JJiOSt0jfLM+rvKbteAYYccn/vWecqk=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=none;
	dmarc=none;
	spf=pass (imf22.hostedemail.com: domain of yebin@huaweicloud.com designates 124.71.94.104 as permitted sender) smtp.mailfrom=yebin@huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.177])
	by dggmsgout13.his.huawei.com (SkyGuard) with ESMTP id 4jvVnF5p7rz1rrqS
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 19:55:45 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id 9831940B23
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 19:56:39 +0800 (CST)
Received: from huaweicloud.com (unknown [10.50.87.132])
	by APP1 (Coremail) with UTF8SMTPSA id cCh0CgDnzpX2titrxW_TCA--.10773S14;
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
Subject: [PATCH v4 10/12] quota: use read-only dquot lookup for quota queries
Date: Wed, 23 Dec 2026 19:56:34 +0800
Message-Id: <20261223115636.275396-11-yebin@huaweicloud.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223115636.275396-1-yebin@huaweicloud.com>
References: <20261223115636.275396-1-yebin@huaweicloud.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:cCh0CgDnzpX2titrxW_TCA--.10773S14
X-Coremail-Antispam: 1UD129KBjvJXoWxArW3ArWxCrWrXF15Xr43KFg_yoW5Aw4rpr
	4kCFsYgayrGF1q939rJa15Xa4Fvws7uFWDGry0kr1jvryDJr4rGFy2kas0yryjvrZxArn0
	qFWI9as7tw43WrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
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
	W5MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Gr0_Xr1lIxAIcVC0I7IYx2IY6xkF
	7I0E14v26r4UJVWxJr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14
	v26r4j6F4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJbIYCTnIWIevJa73UjIFyTuY
	vjxUxrcTDUUUU
X-CM-SenderInfo: p1hex046kxt4xhlfz01xgou0bp/
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 3BD95C0009
X-Stat-Signature: eum8o7hu7xonyt1q4mekzz6j3jecqcrn
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798027010-463619
X-HE-Meta: U2FsdGVkX18Rf8lnnCMJ6er7e9c4c9mMjRMMAGIEYlW+9pui6zd/XRZOj7OGc+rmCClA3bwfWIUDAS2BeFACL+AW+DYeRZWeMYi8HcVLGCFf9Zi37hZB54JcAH6gMG4fVXJEBhyFJdwqbuxVVjpmUVay+z99hB+9lrFJMR1EOaZb8gRcukXVrNiKIc/kTtCJt0rdh/FQE6Jt/O5pnjN/yIsN2hHOZAj3PEqub263FO+J40x4MnjOh8rkG0dOyQhE/wz9TFE/Z8Spf1Z9XP+CtxYUCZGzBd0N/FOaJW+pXvwuLqR/0c36hY5LwZie+eQTxceOhIBVA1qyMznDiVqZuwcJZ86RBrgFcasy9rY46Xo20+AA1yAr0i0ISMlixAGJoOmO7WSjxywbk/DBCh9eibp0vhX78CDAIxpTNeqwCf5e4hlwtlr/zAHb1XCnxSJV0fEsqDYbAP2ZjF73aSUAWhMLZQTuIidtAoyDDAm/uH42PMeQDQCvnAmBSIV1qlosAr5sNv0h/Wy+L7ok2xCGqk1QKfI76awP+K1SCwzz6VWG9GU9KPbdXjA6p8Af5XWY4KQIaNkCq/Vz53G8ItkQCECNwIJgfOJ7OFlfe/qGADKC7uQPz2AodLl4ZFdAZYv8tgH5tEKJTuQYjuHJHx6nQkkGSEKCgR+nhK6P3n4+SyewLVgEyttPwSWpXJXDor4AAfb2vKAfWm3fTbcoWj2aEOyGSh+nWSVnLeJN/3GdST8sotnWy9UrkmU0uj5UztCiA4bmmoy1NZ88Ju/0vcy+pKgLvS3Q/gP1r+W88JFa9POdLYY6jFgmY0eEHVMqxmRReXDeYigHfZ943Vi+mCKlrKxhj5TjythxHq6wqs8vSbTMqIsSkabKYcdHiejl3xSqbIpQAIjNP+mDAUgnllZkXEfgq5WM8BLZU47/BOLNxXwqDVdMBC4h2dAkOcM0DxsNX5cNB67z7WfZmq+zJhf
 eyel6MeL
 z6uKNYXek2TNvS9LUYQPXrG64aYNrXggZZkFs/M+HBH3hg0ngphyLK5ZwZxlySUXNN7dHU4YjITuu33YGJLRJEyAGcv8y+3s2DPl43NAPcyDzpi/wyO/5RyvlBRc+FQm1L6Lp+4NIk3ot8MDrbJjNpOblcifGNTloGiH7iN9xaWRGYqLw4LGqqFxc34916eoMNANKJBTcPgJPH1mjXNS9R3DefeRWqK4Bh/03RUw1lccQj3w=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ye Bin <yebin10@huawei.com>

Q_GETQUOTA and Q_GETNEXTQUOTA are read-only queries, but they had to be
treated as write commands because dqget() instantiates a not-yet-cached
dquot, which may allocate a new quota structure and start a transaction.
On a frozen filesystem this deadlocks with thaw_super(): quotactl holds
s_umount for reading while ext4_acquire_dquot() waits for the freeze
protection, which thaw_super() can only drop after taking s_umount for
writing.  The write classification also made quotactl_fd() reject them
with -EROFS on a read-only mount.

Now that dqget_readonly() reads a dquot without instantiating it, use it
for ->get_dqblk() and ->get_nextdqblk() and classify Q_GETQUOTA and
Q_GETNEXTQUOTA as read-only, alongside the Q_XGETQUOTA/Q_XGETNEXTQUOTA
commands that were already handled as reads.  They can be served on a
frozen filesystem without taking write access, and on a read-only
filesystem where quota remains active, matching their documented read-only
semantics.  Filesystems that suspend quotas on remount-ro keep returning
-ESRCH as before.

Signed-off-by: Ye Bin <yebin10@huawei.com>
---
 fs/quota/dquot.c | 9 +++++++--
 fs/quota/quota.c | 8 +++++---
 2 files changed, 12 insertions(+), 5 deletions(-)

diff --git a/fs/quota/dquot.c b/fs/quota/dquot.c
index 9be4206c9271..6c5983924305 100644
--- a/fs/quota/dquot.c
+++ b/fs/quota/dquot.c
@@ -2705,7 +2705,12 @@ int dquot_get_dqblk(struct super_block *sb, struct kqid qid,
 {
 	struct dquot *dquot;
 
-	dquot = dqget(sb, qid);
+	/*
+	 * Queries are read-only operations and may be issued while the
+	 * filesystem is frozen and s_umount is held for reading (quotactl
+	 * holds it), so they must not instantiate the dquot on disk.
+	 */
+	dquot = dqget_readonly(sb, qid);
 	if (IS_ERR(dquot))
 		return PTR_ERR(dquot);
 	do_get_dqblk(dquot, di);
@@ -2726,7 +2731,7 @@ int dquot_get_next_dqblk(struct super_block *sb, struct kqid *qid,
 	err = sb->dq_op->get_next_id(sb, qid);
 	if (err < 0)
 		return err;
-	dquot = dqget(sb, *qid);
+	dquot = dqget_readonly(sb, *qid);
 	if (IS_ERR(dquot))
 		return PTR_ERR(dquot);
 	do_get_dqblk(dquot, di);
diff --git a/fs/quota/quota.c b/fs/quota/quota.c
index 89c3f9f5bb7b..791cb0f766d3 100644
--- a/fs/quota/quota.c
+++ b/fs/quota/quota.c
@@ -767,13 +767,15 @@ static int quota_rmxquota(struct super_block *sb, void __user *addr)
 static int quotactl_cmd_write(int cmd)
 {
 	/*
-	 * We cannot allow Q_GETQUOTA and Q_GETNEXTQUOTA without write access
-	 * as dquot_acquire() may allocate space for new structure and OCFS2
-	 * needs to increment on-disk use count.
+	 * Quota queries read the dquot with dqget_readonly(), which never
+	 * instantiates the structure on disk, so they are safe to run on a
+	 * frozen or read-only filesystem and do not need write access.
 	 */
 	switch (cmd) {
 	case Q_GETFMT:
 	case Q_GETINFO:
+	case Q_GETQUOTA:
+	case Q_GETNEXTQUOTA:
 	case Q_SYNC:
 	case Q_XGETQSTAT:
 	case Q_XGETQSTATV:
-- 
2.34.1


