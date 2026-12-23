Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E46ED606A33F
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 11:57:36 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id BB8786B05B9; Wed, 23 Dec 2026 06:56:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AA0DD6B05BB; Wed, 23 Dec 2026 06:56:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6D13F6B05B9; Wed, 23 Dec 2026 06:56:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id A08CF6B05B6
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 06:56:47 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 2C4EE40418
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 11:56:47 +0000 (UTC)
X-FDA: 85575096054.12.16859D3
Received: from dggmsgout13.his.huawei.com (dggmsgout13.his.huawei.com [124.71.94.104])
	by imf14.hostedemail.com (Postfix) with ESMTP id AF322100019
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 11:56:42 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=none;
	spf=pass (imf14.hostedemail.com: domain of yebin@huaweicloud.com designates 124.71.94.104 as permitted sender) smtp.mailfrom=yebin@huaweicloud.com;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798027005;
	b=qtWgPFk6U9woR+qxsOshWxn6/xY5ysO/hpfVcQdw45QmY5qAO3K1UyBcuCsgVprDRkw8D/
	ud2aLwxltTeQ3H+jlOShQ+OZ4GSziIoj5SUIUIs5vB5YEOpIYfWcYdAy6oZ34RF9uDaDaE
	MkmOHizOYVIKLJp+gQTxMoEIRQeuJMY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798027005;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=COamOnMLujyhAlYby3f+RnEy4Oa0mE19cPr6DIDS7kI=;
	b=GqSMkLoI1xgkxlvrUslzGpQA39AWgPsyLD1IYvAJplN9bl3XBKK7WJ0B+1knpTWAQghvno
	Kd4cb5dnLIncDpTYPfHBM6rce7yaKEbNWzd0zfi1u5uPd248fy5l5AGt9T/BV+WPyH+k7o
	fQeYzmtPe1HdumK4Xl2wkIMCRY3+DQ8=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=none;
	spf=pass (imf14.hostedemail.com: domain of yebin@huaweicloud.com designates 124.71.94.104 as permitted sender) smtp.mailfrom=yebin@huaweicloud.com;
	dmarc=none
Received: from mail.maildlp.com (unknown [172.19.163.170])
	by dggmsgout13.his.huawei.com (SkyGuard) with ESMTP id 4jvVnF03WDz1rrC6
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 19:55:45 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id C811E4056E
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 19:56:38 +0800 (CST)
Received: from huaweicloud.com (unknown [10.50.87.132])
	by APP1 (Coremail) with UTF8SMTPSA id cCh0CgDnzpX2titrxW_TCA--.10773S6;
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
Subject: [PATCH v4 02/12] shmem: support read-only dquot lookup
Date: Wed, 23 Dec 2026 19:56:26 +0800
Message-Id: <20261223115636.275396-3-yebin@huaweicloud.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223115636.275396-1-yebin@huaweicloud.com>
References: <20261223115636.275396-1-yebin@huaweicloud.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:cCh0CgDnzpX2titrxW_TCA--.10773S6
X-Coremail-Antispam: 1UD129KBjvJXoWxWr4rAFy7Kr4Dur1xur4xXrb_yoWruFW7pF
	sxCrZ8tF4xXFyUWr4xXw17A34avF4vgwnxtrs3CryrtF17Cw1rKr1fK3yjvr9xJFWfuwnx
	WF48KayDWa13Xr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPFb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI8067AKxVWUXw
	A2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28CjxkF64kEwVA0rcxS
	w2x7M28EF7xvwVC0I7IYx2IY67AKxVW8JVW5JwA2z4x0Y4vE2Ix0cI8IcVCY1x0267AKxV
	WxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_
	GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx
	0E2Ix0cI8IcVAFwI0_JrI_JrylYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWU
	JVW8JwACjcxG0xvY0x0EwIxGrwACI402YVCY1x02628vn2kIc2xKxwCY1x0262kKe7AKxV
	W8ZVWrXwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E
	14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_GFv_WrylIx
	kGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAF
	wI0_Cr0_Gr1UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJV
	W8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUxeHq
	DUUUU
X-CM-SenderInfo: p1hex046kxt4xhlfz01xgou0bp/
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: ns61bg33e3hxec8oxxwj1qon5ix16r3z
X-Rspamd-Queue-Id: AF322100019
X-HE-Tag: 1798027002-845842
X-HE-Meta: U2FsdGVkX1/tlFECW66An4UBsJ/jq47xFn8q9AewxNWB8Wsp3d3eI+OIVgNiTFiUrZqwliy7vdcIhrxHs/sm5YzkvohRqND97pqep4lzboEtk9j6reG+6aJRavacOAOO3vT1Aw0IqzX7DVfQau0Bfw8kt9W+lxLNbeYWRYoSLU3KN77QTbnVNmC0rE+93sUJ7JTXzS34JKn/jOVmZfx0RNQq25cbsVAg5gq0lIqJT0TwH7plpfzh7ZOqSk90gM1RB3GXNluJgNy4Mpd1pbTMWKAoDzLnsxgTF0gNqh2WkM5nW7UTUH8MjRU78yuTqGwpfu1pVSSSCF4m7by4BT3ncmj/YLyy2wfo+iOxFKGRjmYJFSXzf4EaRypbI2nkQPTmjvLXcFzbJq6YqcQrtU2q14ZH/FrjVyVkbDQv/KUdGL5jCfQAPJ0iu3UjDbfZsJ88Bo+yP7ufxmSlYR3/t9x4dUnAoCYHwmTFV6AxZ25nyKSTa1SUwUvHTLN1GijJQS+gvbZHQTfH5Sf2ggK+hBV1bq8wVsicl65B3k3crFGYj+e6qTfWXjdpQGexfzVLruaam3uM1UeAkGvG2o0Ih2hlmFCnj0Cv+RdGSqVng9gAxGL2pLROImWohw7we4sFMf0o2PIXdLFkxetysvpQAat4fdEqeDKQjX2aqBbUmlwX1CuTKfqGmEX9ZTTzEYsyIxisFCdobf/nsjkvLRCzyYgrKMO3lD5APHYfPW3jnvTv/OYYMTmcscPi/j4m9qqwPWDvfPiYPA471YtCEKeJfFWqDP87kVe7gyIWiO7je4zxSN/Y1QRn1wAfPFlnSjySGNVUhxSgSR0cfT9bJ4jSaCWuiB2bbCdWg/jIRX5fYYvi2KJcBFa1q7GgqD05iBIyHIbQkMaUr9nq8KjMYwNqHQffU+cQpW7Ulb9Sy28MBkFR9h8TiJlgIqbVdf9l/5jxH2WMDg6mZ+rdjP3M4WcVHZn
 ZQNkulTw
 tSLC8Dy/rCQVX4z3Ewxjy1kStG8RuLMUcSgfdGZaxdzFvpIJ3eVFMRAzh5uqJWJ/52zhG7BfgzboVzTU05Cj9tWB+Y6SpRXverygicu2bdwqYayJZOauiCHtVmwhht2zdYI7EvgPe+ShuEI1nFGLil2vbopW5RkEJgkUyefRUvEWiiFKX7taA8COsSfKcAmSNGNjm64NsMJPyCXaaCShmMkt6gOji2ZPeQeX9EFLyHoA+2jo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ye Bin <yebin10@huawei.com>

Avoid creating a new rb-tree entry for read-only lookups.  Report the
mount default limits instead and do not set DQ_ACTIVE_B, so a subsequent
writable dqget() still creates the entry as usual.

Factor the mount default limit lookup into a small helper shared by
read-only lookups, new quota_id initialization and
shmem_is_default_dquot().

Signed-off-by: Ye Bin <yebin10@huawei.com>
---
 mm/shmem_quota.c | 62 +++++++++++++++++++++++++++++++-----------------
 1 file changed, 40 insertions(+), 22 deletions(-)

diff --git a/mm/shmem_quota.c b/mm/shmem_quota.c
index 63f0e797a12d..d6e967cf7261 100644
--- a/mm/shmem_quota.c
+++ b/mm/shmem_quota.c
@@ -162,9 +162,25 @@ static int shmem_get_next_id(struct super_block *sb, struct kqid *qid)
 	return ret;
 }
 
+static void shmem_default_limits(struct shmem_sb_info *sbinfo, int type,
+				 qsize_t *bhardlimit, qsize_t *ihardlimit)
+{
+	if (type == USRQUOTA) {
+		*bhardlimit = sbinfo->qlimits.usrquota_bhardlimit;
+		*ihardlimit = sbinfo->qlimits.usrquota_ihardlimit;
+	} else if (type == GRPQUOTA) {
+		*bhardlimit = sbinfo->qlimits.grpquota_bhardlimit;
+		*ihardlimit = sbinfo->qlimits.grpquota_ihardlimit;
+	} else {
+		*bhardlimit = 0;
+		*ihardlimit = 0;
+	}
+}
+
 /*
  * Load dquot with limits from existing entry, or create the new entry if
- * it does not exist.
+ * it does not exist.  For a read-only lookup never create an entry; report
+ * the mount default limits instead.
  */
 static int shmem_acquire_dquot(struct dquot *dquot, bool readonly)
 {
@@ -172,7 +188,7 @@ static int shmem_acquire_dquot(struct dquot *dquot, bool readonly)
 	struct rb_node **n;
 	struct shmem_sb_info *sbinfo = dquot->dq_sb->s_fs_info;
 	struct rb_node *parent = NULL, *new_node = NULL;
-	struct quota_id *new_entry, *entry;
+	struct quota_id *new_entry, *entry, default_entry;
 	qid_t id = from_kqid(&init_user_ns, dquot->dq_id);
 	struct quota_info *dqopt = sb_dqopt(dquot->dq_sb);
 	int ret = 0;
@@ -194,6 +210,16 @@ static int shmem_acquire_dquot(struct dquot *dquot, bool readonly)
 			goto found;
 	}
 
+	if (readonly) {
+		memset(&default_entry, 0, sizeof(default_entry));
+		default_entry.id = id;
+		shmem_default_limits(sbinfo, dquot->dq_id.type,
+				     &default_entry.bhardlimit,
+				     &default_entry.ihardlimit);
+		entry = &default_entry;
+		goto found;
+	}
+
 	/* We don't have entry for this id yet, create it */
 	new_entry = kzalloc_obj(struct quota_id, GFP_NOFS);
 	if (!new_entry) {
@@ -202,13 +228,9 @@ static int shmem_acquire_dquot(struct dquot *dquot, bool readonly)
 	}
 
 	new_entry->id = id;
-	if (dquot->dq_id.type == USRQUOTA) {
-		new_entry->bhardlimit = sbinfo->qlimits.usrquota_bhardlimit;
-		new_entry->ihardlimit = sbinfo->qlimits.usrquota_ihardlimit;
-	} else if (dquot->dq_id.type == GRPQUOTA) {
-		new_entry->bhardlimit = sbinfo->qlimits.grpquota_bhardlimit;
-		new_entry->ihardlimit = sbinfo->qlimits.grpquota_ihardlimit;
-	}
+	shmem_default_limits(sbinfo, dquot->dq_id.type,
+			     &new_entry->bhardlimit,
+			     &new_entry->ihardlimit);
 
 	new_node = &new_entry->node;
 	rb_link_node(new_node, parent, n);
@@ -230,9 +252,11 @@ static int shmem_acquire_dquot(struct dquot *dquot, bool readonly)
 		set_bit(DQ_FAKE_B, &dquot->dq_flags);
 	spin_unlock(&dquot->dq_dqb_lock);
 
-	/* Make sure flags update is visible after dquot has been filled */
-	smp_mb__before_atomic();
-	set_bit(DQ_ACTIVE_B, &dquot->dq_flags);
+	if (!readonly) {
+		/* Make sure flags update is visible after dquot has been filled */
+		smp_mb__before_atomic();
+		set_bit(DQ_ACTIVE_B, &dquot->dq_flags);
+	}
 out_unlock:
 	up_write(&dqopt->dqio_sem);
 	mutex_unlock(&dquot->dq_lock);
@@ -242,16 +266,10 @@ static int shmem_acquire_dquot(struct dquot *dquot, bool readonly)
 static bool shmem_is_default_dquot(struct dquot *dquot)
 {
 	struct shmem_sb_info *sbinfo = dquot->dq_sb->s_fs_info;
-	qsize_t bhardlimit;
-	qsize_t ihardlimit;
-
-	if (dquot->dq_id.type == USRQUOTA) {
-		bhardlimit = sbinfo->qlimits.usrquota_bhardlimit;
-		ihardlimit = sbinfo->qlimits.usrquota_ihardlimit;
-	} else if (dquot->dq_id.type == GRPQUOTA) {
-		bhardlimit = sbinfo->qlimits.grpquota_bhardlimit;
-		ihardlimit = sbinfo->qlimits.grpquota_ihardlimit;
-	}
+	qsize_t bhardlimit, ihardlimit;
+
+	shmem_default_limits(sbinfo, dquot->dq_id.type,
+			     &bhardlimit, &ihardlimit);
 
 	/*
 	 * Defaults are zero usage and soft limits, and the mount's hard limits.
-- 
2.34.1


