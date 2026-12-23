Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5F327606A68B
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 11:57:42 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id CC5BB6B05BB; Wed, 23 Dec 2026 06:56:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C9F366B05BE; Wed, 23 Dec 2026 06:56:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B8B0B6B05BF; Wed, 23 Dec 2026 06:56:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 3A1516B05BB
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 06:56:51 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 670A5C0694
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 11:56:50 +0000 (UTC)
X-FDA: 85575096180.09.5890208
Received: from dggmsgout13.his.huawei.com (dggmsgout13.his.huawei.com [124.71.94.104])
	by imf13.hostedemail.com (Postfix) with ESMTP id 63FAB20004
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 11:56:47 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=none;
	spf=pass (imf13.hostedemail.com: domain of yebin@huaweicloud.com designates 124.71.94.104 as permitted sender) smtp.mailfrom=yebin@huaweicloud.com;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798027008;
	b=rdS6l97nXTAJk4JZ/FPAdaE5XIiculrAgQV+AFkmLqcZCvPL0Vb4wweUst3KdUtn9hp6ap
	ZduRATx+8YRmeZ7ZEiUkeZbr9Q/Eb6jORsBjh7MiBFDh4EhuXy7T+UU+O5yjfeMgRUFI9n
	Ye2/XADD4Hg++erJXWCS44xZiAyYpao=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798027008;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=aw6NR7gCfwFKvMrRLcAB5h9FE9gwPp9S+laFBQuvpME=;
	b=H9BF8TL7hZGj1cmv8tWxCuu6tpWnZb5zatrSVMcWkZTLSRHLNSDRZ7qrySeU/Yp9IiyhW5
	ifhtTnM8omJET2vfQy/puDLbySqezO/VOK8p+ReCRTjpT+MFjFlkIWnhAftj8Ch3ZSJk+/
	/0Ml54bb1NCh2V0METlAQXq4Nlv5lp8=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=none;
	spf=pass (imf13.hostedemail.com: domain of yebin@huaweicloud.com designates 124.71.94.104 as permitted sender) smtp.mailfrom=yebin@huaweicloud.com;
	dmarc=none
Received: from mail.maildlp.com (unknown [172.19.163.198])
	by dggmsgout13.his.huawei.com (SkyGuard) with ESMTP id 4jvVnF5H01z1rrqx
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 19:55:45 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id 86B254057A
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 19:56:39 +0800 (CST)
Received: from huaweicloud.com (unknown [10.50.87.132])
	by APP1 (Coremail) with UTF8SMTPSA id cCh0CgDnzpX2titrxW_TCA--.10773S13;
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
Subject: [PATCH v4 09/12] ext2: protect dquot acquisition against freezing
Date: Wed, 23 Dec 2026 19:56:33 +0800
Message-Id: <20261223115636.275396-10-yebin@huaweicloud.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223115636.275396-1-yebin@huaweicloud.com>
References: <20261223115636.275396-1-yebin@huaweicloud.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:cCh0CgDnzpX2titrxW_TCA--.10773S13
X-Coremail-Antispam: 1UD129KBjvJXoW7Kw43Cry5Aw4xGw15JF13urg_yoW5JFyfpr
	Zxu3W5GFWUJr17u39xGa18Cw1rK34vgay7Jr4I9r1Yqr1UXw18KF1UK3sYvry8Jr9xXrnY
	qF4Utry7KF42krDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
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
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 63FAB20004
X-Rspam-User:
X-Stat-Signature: 7wy44tzg1g4scwhrcq49x3nc9ke5yh6d
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798027007-480813
X-HE-Meta: U2FsdGVkX1/mnVsl4sgnriJHrVFHFAZwgP5Chmyx1hjyB+PmaMX745Cg7m3MKiGQj++JcwvOX//VVOlAf2epLpGqk4KkubAnD2TK2esmkITP668EISV68kne/UU16XsAoFl3gSPS7f4zHoD83Nv+JDHF0yraGLI17VRZvkZ6Ju6PSudrKIlXlebdKURDzYkBffAinqpcfqqK7Dk/zJcTNmx9/nF/NUP544uKgPEqmvHwwGAi7EZZDrExiKxewFpxAw93qLo+Aq1tZ+DeDfZmnToIJlnLgXCSST8xFxNmuTY1xFiAZWa8ETLUL5n7shTcjRet6xyiGacW/mV399DPu+fzwG2wLbayjepAeqyMhF/vnT0talC+kvwEfllDSVFWBb3T8C/QW7Qy6bqOmU4oPcl4iK6EfCtQclRxJxd3zOd0aL2ThKoGk3D9Sutq/3qiJ9EbrzKlE6Cq9ZOSCvPy6PoFKPtfwRGQPp7ZquwzMifyGtZBcCL0VohNxSJQUuRwpOipfJeF1DHknrmRkE5lMHqZrfsEkgqQga1A3SgXTbkjdnu9VWor/gGaiV+DmF+hv0IKwODywl/i0cb6nOIBCvxpk1054f5mFEA31j6+X8wN9xoTootP1r0RjOz3nNq75npsXnDvtqKIF/Y8CbOItalo1nxr+b/Lyy+eMMubzaChVFFAPVlmU64mhRWDcfXJSssMcsCsAAis9Z++8C6k0jw7STHmbaLT+jMAvA1NxRtkDnt4+/3WAqY3Ml3ZaptUR6n9kFxuX9U6zZ0vJOJYp/bQL2fXE2PQxNUcNKQDGbHagzw+upf5Aa2FbyU/wgN87c5JhXONzBcQJCGLXDs5FdAJOrryl99IyVWnHEiw2F1ueCsDY95h5PlhDvQFBW8dDfBu6IhKFQN46Dd99xTX1GCPlUYGOZMUtJjU2+vpr7XULJijxI38ElgKnaPy6cSyRsKG1eLbYvx+MYgUSeu
 MnyLekXA
 qsVVN47xd2p1QCLuZbIIqjh8FCbAFGgNhzJ+kgocfHBT0w0MVty+XlyJz9i+pLfyntsVYL4oODh1zH2lNXjcdiKb/xXiiEcx4iiBsklziWL0r2XCQ0tVS8aCbS2JgLiLB5GW2mgSbAxdzYMRyqlHyNbJxin1Zo7Bf2msnDZ0OJZDLn8EInsCVyA+4bJIp13vUZSJpG69ATU5qU3NMLarADYNNiadpIYK4iMzcJGK9ocL6kB0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ye Bin <yebin10@huawei.com>

Writable open reaches dquot_initialize() through dquot_file_open() without
holding any superblock write (freeze) protection.  Quota acquisition may
write the quota file through ext2_quota_write(), which can dirty quota file
buffers after the filesystem reached SB_FREEZE_COMPLETE and violate the
freeze snapshot.

Add ext2-specific dquot_operations with ext2_acquire_dquot() that takes
sb_start_intwrite() before dquot_acquire() takes dquot->dq_lock for
non-read-only acquisitions, matching the freeze protection used by other
write operations.  Read-only lookups do not write the quota file and skip
the protection.

Fixes: 907f4554e252 ("dquot: move dquot initialization responsibility into the filesystem")
Signed-off-by: Ye Bin <yebin10@huawei.com>
---
 fs/ext2/super.c | 31 ++++++++++++++++++++++++++++++-
 1 file changed, 30 insertions(+), 1 deletion(-)

diff --git a/fs/ext2/super.c b/fs/ext2/super.c
index fa688e89ddf4..04dc5a846f7b 100644
--- a/fs/ext2/super.c
+++ b/fs/ext2/super.c
@@ -349,6 +349,35 @@ static struct dquot __rcu **ext2_get_dquots(struct inode *inode)
 	return EXT2_I(inode)->i_dquot;
 }
 
+static int ext2_acquire_dquot(struct dquot *dquot, bool readonly)
+{
+	int ret;
+
+	if (readonly)
+		return dquot_acquire(dquot, true);
+
+	/*
+	 * Writable open can reach quota acquisition without freeze
+	 * protection.  Take it before dq_lock so writing the quota file
+	 * cannot race with freezing.
+	 */
+	sb_start_intwrite(dquot->dq_sb);
+	ret = dquot_acquire(dquot, false);
+	sb_end_intwrite(dquot->dq_sb);
+	return ret;
+}
+
+static const struct dquot_operations ext2_dquot_operations = {
+	.write_dquot	= dquot_commit,
+	.alloc_dquot	= dquot_alloc,
+	.destroy_dquot	= dquot_destroy,
+	.acquire_dquot	= ext2_acquire_dquot,
+	.release_dquot	= dquot_release,
+	.mark_dirty	= dquot_mark_dquot_dirty,
+	.write_info	= dquot_commit_info,
+	.get_next_id	= dquot_get_next_id,
+};
+
 static const struct quotactl_ops ext2_quotactl_ops = {
 	.quota_on	= ext2_quota_on,
 	.quota_off	= ext2_quota_off,
@@ -1190,7 +1219,7 @@ static int ext2_fill_super(struct super_block *sb, struct fs_context *fc)
 	sb->s_xattr = ext2_xattr_handlers;
 
 #ifdef CONFIG_QUOTA
-	sb->dq_op = &dquot_operations;
+	sb->dq_op = &ext2_dquot_operations;
 	sb->s_qcop = &ext2_quotactl_ops;
 	sb->s_quota_types = QTYPE_MASK_USR | QTYPE_MASK_GRP;
 #endif
-- 
2.34.1


