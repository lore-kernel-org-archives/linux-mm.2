Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7191060A2624
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 11:56:50 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 8A6416B05B4; Wed, 23 Dec 2026 06:56:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 87E3F6B05B6; Wed, 23 Dec 2026 06:56:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 71E0F6B05B5; Wed, 23 Dec 2026 06:56:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 524986B05B3
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 06:56:47 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id CDE5516021E
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 11:56:46 +0000 (UTC)
X-FDA: 85575096012.21.4E0952D
Received: from dggmsgout12.his.huawei.com (dggmsgout12.his.huawei.com [124.71.93.112])
	by imf06.hostedemail.com (Postfix) with ESMTP id 8797C18000A
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 11:56:44 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=none;
	spf=pass (imf06.hostedemail.com: domain of yebin@huaweicloud.com designates 124.71.93.112 as permitted sender) smtp.mailfrom=yebin@huaweicloud.com;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798027005;
	b=OV7yMdmP33DmEFJRDKdcQz15UwUiEUhyvMXNChgtMltb18rZmZ5AChZEcGuxUejMLWRSKS
	i1SrtXZPLxIrJuixeR3MFSKkuyFmyPc6rHC+NaB2vAyKgdnqt2ycNzvPmgWOemyW2FcFks
	ERz8tv+M8YHEsTwKpyYh13wuuLIQxa0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798027005;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=tBpBk/vIz2VHPxjwk0mFw1v66uV7RELPXNqWgUUAnTA=;
	b=TSvkmbb+zj2vBkCTLcBr64gBMgQKOSkryUbJtV0zqLL4gOgNscyWO5D3+5PnMCFCqG/eUh
	W0ymH7v39wTOeBOivzLBBT/rikmNDaqPUGT3KwaaAHWdnFL4s+cIEmkl1UV/3Q8qhtxyR0
	8B3nW4mm+vQ82xwapc8a+I4fUdCmRJ0=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=none;
	spf=pass (imf06.hostedemail.com: domain of yebin@huaweicloud.com designates 124.71.93.112 as permitted sender) smtp.mailfrom=yebin@huaweicloud.com;
	dmarc=none
Received: from mail.maildlp.com (unknown [172.19.163.177])
	by dggmsgout12.his.huawei.com (SkyGuard) with ESMTP id 4jvVnD4tRDz20HH
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 19:55:44 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id B90CB409F7
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 19:56:38 +0800 (CST)
Received: from huaweicloud.com (unknown [10.50.87.132])
	by APP1 (Coremail) with UTF8SMTPSA id cCh0CgDnzpX2titrxW_TCA--.10773S5;
	Wed, 23 Dec 2026 19:56:38 +0800 (CST)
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
Subject: [PATCH v4 01/12] quota: pass read-only flag to ->acquire_dquot()
Date: Wed, 23 Dec 2026 19:56:25 +0800
Message-Id: <20261223115636.275396-2-yebin@huaweicloud.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223115636.275396-1-yebin@huaweicloud.com>
References: <20261223115636.275396-1-yebin@huaweicloud.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:cCh0CgDnzpX2titrxW_TCA--.10773S5
X-Coremail-Antispam: 1UD129KBjvJXoW3Zr1DGryDtw1xJFW7Aw4rAFb_yoWDtr17pF
	4DC3WrKFW8JFy5uwn7Gw48Z34agw1vgF9rtryxCa4YqF1Utr18tF48t34Yyry5JrW3Arn0
	qF4jkry7GF4fCrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPYb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI8067AKxVWUGw
	A2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28CjxkF64kEwVA0rcxS
	w2x7M28EF7xvwVC0I7IYx2IY67AKxVW8JVW5JwA2z4x0Y4vE2Ix0cI8IcVCY1x0267AKxV
	WxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_
	GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx
	0E2Ix0cI8IcVAFwI0_JrI_JrylYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWU
	JVW8JwACjcxG0xvY0x0EwIxGrwACI402YVCY1x02628vn2kIc2xKxwCY1x0262kKe7AKxV
	W8ZVWrXwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E
	14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_GFv_WrylIx
	kGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAF
	wI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r
	4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07j7jjgU
	UUUU=
X-CM-SenderInfo: p1hex046kxt4xhlfz01xgou0bp/
X-Stat-Signature: 8ujc7ret61uip51w74dtgyn31j5eun7c
X-Rspam-User:
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 8797C18000A
X-Rspamd-Server: rspam01
X-HE-Tag: 1798027004-211482
X-HE-Meta: U2FsdGVkX18UlR5AIIs4gSOmCXP9iZtaAScen4o/9OaGMAjkf4uWxSYphduYbytExLHUs6hODjaUnc3aMi9mo1+zV3n/bf1pRrkpgWSUB1Y/shd1LZFUmgFky5vEPi1utsvKst8FnlvqzRy821QofTTiJqSrjd9lPdjCiTDlw4ALdYOdbGEOcmEdr8wrw9SfxAUagUs6rPyKX4QOVyazUmQYX6iI/1Pk1MMER+AxyzljHU6JS80FK5Q0TGT3yNRGHxAEl2nY0o2elwOU7vTtCvvUXSKpZDeBFCmZxaEgwLnDjMYn9WJQtTVXAOKfxNLIGvxOX1ATsEhg8MPb4I9RMWSM6fq4hdF0b+ztBC8MKhhS44SrgJDjxvopNUsVSjpG5gLkRaq7/iTirdszL5tR8tr84Hjvl8wnSNCTP2IoT1qeJChYZAHUm5y530PA/eh8v8UfUHmdLVPx+1+s8SWuZnkc+OCq41KtES2Q7HBWm1VP4FNFs98Tf7qbb7Co2SJJ34X6C3wVefX3QGUC90jygYtWMbwzQ4CcxbbQNlCmWTcQU6sXk1RSE5317TMoVj+q30TJLPLlA2DuHj5dIbWCENLNvQ28zfA/42kcrBE3NiccvQXm4vaLfATpYle5L5W/k2RkM3+dUfOo3QIm5vfNDSYGEQ3UaZDnBAeerTb72R9vIHVCP8x09olzcr709zoW9f1Gw30ME/LJwqnFx526lwuVjgtY893fifsEOCrrMtH1aGAocyTMQozsmB3oNtILt8c3/GqxCceC8jgo0msA16ygLJY0vczpYpue3wYR4nvrlvNNEuZLNjV2zy450h6j1VLld63lj7+ew4KgVHZYQGFwmUHmeoRqcDPCqmCerOueqBM4loQO6q5Q5cyTkpP7VwrvQdAfmieimYU3V42KurSNdxER7i/qofM5PeOldzjJAdGFzHv5Tb5Bvttk2A9DFID+jw6mn9jA7fVAK2o
 WdsGiRxq
 LPtqEzraQOZV4f/2T6yO1RLvLdHz2jXd4YmXAGPoQAXvgysjYlEzVa2IDTtX5bKoYS4mxuGpKKLpVgqC4GXV4jUdRphqPZGNSjeVSOgOQ+X4PSW3C2L7SJNdKCOmcLJK+FmWt35M0vJvTRbVo4TII5Ow2J4LcQF+v36J4Xl08xJzZTMjXzWEyHw6bk+qAhmVWZElBysvSlXTgoCF9OcCVtVE++X0n1BYn8Mpoa+hWyZS3l1k5cubSEqXPOolFOQdyuzb2QFJIfEVObqvhTnVTZ83rDeyjFDJ6fjRv
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ye Bin <yebin10@huawei.com>

Some callers need the quota usage and limits of a dquot but must not write
to the filesystem.  Examples are statfs(), which may be reached through
ustat(2) with s_umount held for reading and can thus deadlock with
thaw_super(), and quota queries issued on a frozen filesystem or on a
read-only filesystem where quotas are still active.

dqget() cannot be used there because loading a not-yet-cached dquot goes
through ->acquire_dquot(), which may allocate a new quota structure and
start a transaction (commit_dqblk()/write_file_info()).

Add a read-only flag to ->acquire_dquot() so each filesystem can decide how
to read a dquot without instantiating it on disk.  The generic
dquot_acquire() uses the flag to only call the format's ->read_dqblk(),
never instantiate the dquot on disk and never set DQ_ACTIVE_B.  A dquot
obtained this way is fully usable for reading its usage and limits and is
promoted to an active dquot by a later dqget() if needed.

Factor the common lookup code out of dqget() into __dqget() and add
dqget_readonly() on top of it.  Update existing ->acquire_dquot()
implementations for the new argument: ext4 bypasses its transaction for
read-only lookups, f2fs keeps its quota_sem protection around the lookup,
and ocfs2 returns -EOPNOTSUPP until it implements a read-only path.  The
shmem implementation is adapted to the new prototype; its read-only
handling is added by the following patch.

Signed-off-by: Ye Bin <yebin10@huawei.com>
---
 fs/ext4/super.c          |  9 +++++---
 fs/f2fs/super.c          |  4 ++--
 fs/ocfs2/quota_global.c  |  4 +++-
 fs/quota/dquot.c         | 48 +++++++++++++++++++++++++++++++++++-----
 include/linux/quota.h    |  2 +-
 include/linux/quotaops.h |  3 ++-
 mm/shmem_quota.c         |  2 +-
 7 files changed, 57 insertions(+), 15 deletions(-)

diff --git a/fs/ext4/super.c b/fs/ext4/super.c
index b021cbeb5f3a..8f2046ba1514 100644
--- a/fs/ext4/super.c
+++ b/fs/ext4/super.c
@@ -1702,7 +1702,7 @@ static const char * const quotatypes[] = INITQFNAMES;
 #define QTYPE2NAME(t) (quotatypes[t])
 
 static int ext4_write_dquot(struct dquot *dquot);
-static int ext4_acquire_dquot(struct dquot *dquot);
+static int ext4_acquire_dquot(struct dquot *dquot, bool readonly);
 static int ext4_release_dquot(struct dquot *dquot);
 static int ext4_mark_dquot_dirty(struct dquot *dquot);
 static int ext4_write_info(struct super_block *sb, int type);
@@ -7173,16 +7173,19 @@ static int ext4_write_dquot(struct dquot *dquot)
 	return ret;
 }
 
-static int ext4_acquire_dquot(struct dquot *dquot)
+static int ext4_acquire_dquot(struct dquot *dquot, bool readonly)
 {
 	int ret, err;
 	handle_t *handle;
 
+	if (readonly)
+		return dquot_acquire(dquot, true);
+
 	handle = ext4_journal_start(dquot_to_inode(dquot), EXT4_HT_QUOTA,
 				    EXT4_QUOTA_INIT_BLOCKS(dquot->dq_sb));
 	if (IS_ERR(handle))
 		return PTR_ERR(handle);
-	ret = dquot_acquire(dquot);
+	ret = dquot_acquire(dquot, false);
 	if (ret < 0)
 		ext4_error_err(dquot->dq_sb, -ret,
 			      "Failed to acquire dquot type %d",
diff --git a/fs/f2fs/super.c b/fs/f2fs/super.c
index 2f9ef2abfba8..c7eb784b9656 100644
--- a/fs/f2fs/super.c
+++ b/fs/f2fs/super.c
@@ -3719,13 +3719,13 @@ static int f2fs_dquot_commit(struct dquot *dquot)
 	return ret;
 }
 
-static int f2fs_dquot_acquire(struct dquot *dquot)
+static int f2fs_dquot_acquire(struct dquot *dquot, bool readonly)
 {
 	struct f2fs_sb_info *sbi = F2FS_SB(dquot->dq_sb);
 	int ret;
 
 	f2fs_down_read(&sbi->quota_sem);
-	ret = dquot_acquire(dquot);
+	ret = dquot_acquire(dquot, readonly);
 	if (ret < 0)
 		set_sbi_flag(sbi, SBI_QUOTA_NEED_REPAIR);
 	f2fs_up_read(&sbi->quota_sem);
diff --git a/fs/ocfs2/quota_global.c b/fs/ocfs2/quota_global.c
index 77b8f0363e94..3ac33ce14aeb 100644
--- a/fs/ocfs2/quota_global.c
+++ b/fs/ocfs2/quota_global.c
@@ -820,7 +820,7 @@ static int ocfs2_release_dquot(struct dquot *dquot)
  * not exist. Also update use count of the global structure and
  * create structure in node-local quota file.
  */
-static int ocfs2_acquire_dquot(struct dquot *dquot)
+static int ocfs2_acquire_dquot(struct dquot *dquot, bool readonly)
 {
 	int status = 0, err;
 	int ex = 0;
@@ -834,6 +834,8 @@ static int ocfs2_acquire_dquot(struct dquot *dquot)
 
 	trace_ocfs2_acquire_dquot(from_kqid(&init_user_ns, dquot->dq_id),
 				  type);
+	if (readonly)
+		return -EOPNOTSUPP;
 	mutex_lock(&dquot->dq_lock);
 	/*
 	 * We need an exclusive lock, because we're going to update use count
diff --git a/fs/quota/dquot.c b/fs/quota/dquot.c
index 9c6a42669fea..9be4206c9271 100644
--- a/fs/quota/dquot.c
+++ b/fs/quota/dquot.c
@@ -474,10 +474,14 @@ void mark_info_dirty(struct super_block *sb, int type)
 EXPORT_SYMBOL(mark_info_dirty);
 
 /*
- *	Read dquot from disk and alloc space for it
+ *	Read dquot from disk and alloc space for it.  When @readonly is true,
+ *	only read the dquot into memory without instantiating it on disk (never
+ *	call ->commit_dqblk() or ->write_file_info() and do not set
+ *	DQ_ACTIVE_B), so it can be used from contexts that must not write to the
+ *	filesystem.
  */
 
-int dquot_acquire(struct dquot *dquot)
+int dquot_acquire(struct dquot *dquot, bool readonly)
 {
 	int ret = 0, ret2 = 0;
 	unsigned int memalloc;
@@ -493,6 +497,8 @@ int dquot_acquire(struct dquot *dquot)
 	/* Make sure flags update is visible after dquot has been filled */
 	smp_mb__before_atomic();
 	set_bit(DQ_READ_B, &dquot->dq_flags);
+	if (readonly)
+		goto out_iolock;
 	/* Instantiate dquot if needed */
 	if (!dquot_active(dquot) && !dquot->dq_off) {
 		/* An error made the filesystem read-only. */
@@ -975,7 +981,8 @@ static struct dquot *get_empty_dquot(struct super_block *sb, int type)
  *   a) checking for quota flags under dq_list_lock and
  *   b) getting a reference to dquot before we release dq_list_lock
  */
-struct dquot *dqget(struct super_block *sb, struct kqid qid)
+static struct dquot *__dqget(struct super_block *sb, struct kqid qid,
+			     bool readonly)
 {
 	unsigned int hashent = hashfn(sb, qid);
 	struct dquot *dquot, *empty = NULL;
@@ -1023,11 +1030,16 @@ struct dquot *dqget(struct super_block *sb, struct kqid qid)
 	/* Wait for dq_lock - after this we know that either dquot_release() is
 	 * already finished or it will be canceled due to dq_count > 0 test */
 	wait_on_dquot(dquot);
-	/* Read the dquot / allocate space in quota file */
 	if (!dquot_active(dquot)) {
-		int err;
+		/*
+		 * Read the dquot / allocate space in quota file.  With @readonly
+		 * the filesystem only loads the dquot without instantiating it
+		 * on disk.  Filesystems where an inactive cached dquot can be
+		 * changed on disk by another node (e.g. clustered filesystems)
+		 * are responsible for re-reading it in ->acquire_dquot().
+		 */
+		int err = sb->dq_op->acquire_dquot(dquot, readonly);
 
-		err = sb->dq_op->acquire_dquot(dquot);
 		if (err < 0) {
 			dqput(dquot);
 			dquot = ERR_PTR(err);
@@ -1047,8 +1059,32 @@ struct dquot *dqget(struct super_block *sb, struct kqid qid)
 
 	return dquot;
 }
+
+struct dquot *dqget(struct super_block *sb, struct kqid qid)
+{
+	return __dqget(sb, qid, false);
+}
 EXPORT_SYMBOL(dqget);
 
+/*
+ * Get reference to a dquot, loading it from the quota file if needed, but never
+ * writing to the filesystem.  Unlike dqget() this passes @readonly to
+ * ->acquire_dquot() so it does not instantiate the dquot on disk, and is thus
+ * safe to call from contexts that hold s_umount for reading or that otherwise
+ * must not write, e.g. statfs() on a frozen filesystem, or quota queries on a
+ * frozen/read-only filesystem.
+ *
+ * The returned dquot is either fully active or merely loaded into memory; in
+ * both cases its usage and limits are valid for reading.  A
+ * caller that needs the dquot to be instantiated on disk still has to go
+ * through dqget().
+ */
+struct dquot *dqget_readonly(struct super_block *sb, struct kqid qid)
+{
+	return __dqget(sb, qid, true);
+}
+EXPORT_SYMBOL(dqget_readonly);
+
 static inline struct dquot __rcu **i_dquot(struct inode *inode)
 {
 	return inode->i_sb->s_op->get_dquots(inode);
diff --git a/include/linux/quota.h b/include/linux/quota.h
index 89a0d83ddad0..860e0762a18f 100644
--- a/include/linux/quota.h
+++ b/include/linux/quota.h
@@ -325,7 +325,7 @@ struct dquot_operations {
 	int (*write_dquot) (struct dquot *);		/* Ordinary dquot write */
 	struct dquot *(*alloc_dquot)(struct super_block *, int);	/* Allocate memory for new dquot */
 	void (*destroy_dquot)(struct dquot *);		/* Free memory for dquot */
-	int (*acquire_dquot) (struct dquot *);		/* Quota is going to be created on disk */
+	int (*acquire_dquot)(struct dquot *dquot, bool readonly); /* Acquire or read dquot */
 	int (*release_dquot) (struct dquot *);		/* Quota is going to be deleted from disk */
 	int (*mark_dirty) (struct dquot *);		/* Dquot is marked dirty */
 	int (*write_info) (struct super_block *, int);	/* Write of quota "superblock" */
diff --git a/include/linux/quotaops.h b/include/linux/quotaops.h
index 7346efc85d43..95e4686db5d3 100644
--- a/include/linux/quotaops.h
+++ b/include/linux/quotaops.h
@@ -45,6 +45,7 @@ int dquot_initialize(struct inode *inode);
 bool dquot_initialize_needed(struct inode *inode);
 void dquot_drop(struct inode *inode);
 struct dquot *dqget(struct super_block *sb, struct kqid qid);
+struct dquot *dqget_readonly(struct super_block *sb, struct kqid qid);
 struct dquot *dqgrab(struct dquot *dquot);
 
 static inline bool dquot_is_busy(struct dquot *dquot)
@@ -81,7 +82,7 @@ static inline int dquot_suspend(struct super_block *sb, int type)
 int dquot_resume(struct super_block *sb, int type);
 
 int dquot_commit(struct dquot *dquot);
-int dquot_acquire(struct dquot *dquot);
+int dquot_acquire(struct dquot *dquot, bool readonly);
 int dquot_release(struct dquot *dquot);
 int dquot_commit_info(struct super_block *sb, int type);
 int dquot_get_next_id(struct super_block *sb, struct kqid *qid);
diff --git a/mm/shmem_quota.c b/mm/shmem_quota.c
index d191ebda3f00..63f0e797a12d 100644
--- a/mm/shmem_quota.c
+++ b/mm/shmem_quota.c
@@ -166,7 +166,7 @@ static int shmem_get_next_id(struct super_block *sb, struct kqid *qid)
  * Load dquot with limits from existing entry, or create the new entry if
  * it does not exist.
  */
-static int shmem_acquire_dquot(struct dquot *dquot)
+static int shmem_acquire_dquot(struct dquot *dquot, bool readonly)
 {
 	struct mem_dqinfo *info = sb_dqinfo(dquot->dq_sb, dquot->dq_id.type);
 	struct rb_node **n;
-- 
2.34.1


