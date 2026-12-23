Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5E4EF606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 11:57:15 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 5C1E06B05B5; Wed, 23 Dec 2026 06:56:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 571B96B05B7; Wed, 23 Dec 2026 06:56:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 263556B05B9; Wed, 23 Dec 2026 06:56:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D22056B05BC
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 06:56:47 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 576361C56FD
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 11:56:47 +0000 (UTC)
X-FDA: 85575096054.07.D9B27D5
Received: from dggmsgout12.his.huawei.com (dggmsgout12.his.huawei.com [124.71.93.112])
	by imf27.hostedemail.com (Postfix) with ESMTP id 1108F40005
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 11:56:42 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=none;
	spf=pass (imf27.hostedemail.com: domain of yebin@huaweicloud.com designates 124.71.93.112 as permitted sender) smtp.mailfrom=yebin@huaweicloud.com;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798027005;
	b=z8Z/oy0xAf96uh20RYu7dkP52bizot2PreNv77iLyLYfMM3VjcTSzkoxMKUipoixRkxVcn
	/T5dwstTnHVuk7yOkyr3UMn47bEVQauPGdR62GVa0hHpMDIqrev+fQmxHlpPwvFiGKslmP
	epkbvAvUYJNiI8f8J1ez5g4D7t4v+Jc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798027005;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VuwfwwXhkOKqVu2brL16Y4A2IfUS+WoqhFFJ5gNqkcQ=;
	b=uXPI538RuOEyrkU0aOQsGj8CEOedyZULxchLBgNvK8x7K8bmPfhMT54TPX8G9ku0orSVjD
	CMDx9Gv3IX8BkcV13Ve03TZP/WLSDWteG+5Ms4Vbas97pe0fb9+vDMaBt1diALaV9kGq+v
	6HAyiTnLZPJgrkZDmAvwOEVVxKy95c8=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=none;
	spf=pass (imf27.hostedemail.com: domain of yebin@huaweicloud.com designates 124.71.93.112 as permitted sender) smtp.mailfrom=yebin@huaweicloud.com;
	dmarc=none
Received: from mail.maildlp.com (unknown [172.19.163.170])
	by dggmsgout12.his.huawei.com (SkyGuard) with ESMTP id 4jvVnF0zL2z20NG
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 19:55:45 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id 3A00D40570
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 19:56:39 +0800 (CST)
Received: from huaweicloud.com (unknown [10.50.87.132])
	by APP1 (Coremail) with UTF8SMTPSA id cCh0CgDnzpX2titrxW_TCA--.10773S10;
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
Subject: [PATCH v4 06/12] quota: serialize dq_dqb initialization in qtree_read_dquot()
Date: Wed, 23 Dec 2026 19:56:30 +0800
Message-Id: <20261223115636.275396-7-yebin@huaweicloud.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223115636.275396-1-yebin@huaweicloud.com>
References: <20261223115636.275396-1-yebin@huaweicloud.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:cCh0CgDnzpX2titrxW_TCA--.10773S10
X-Coremail-Antispam: 1UD129KBjvJXoW7tFyDXw1xAFyDJr4xZFW7twb_yoW8Zw1xpr
	n0yFZ5JFyUJryUZan5Jw4rZFy7K392ga1jqr95Cay7Xr1aqrn5XryYya4Yqr48Kry3ZFs3
	WF4Dta4kJrnxGrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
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
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 1108F40005
X-Stat-Signature: dzhhgyxfnd16q6rwx7ihwj45x9owonps
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798027002-23187
X-HE-Meta: U2FsdGVkX1+MZb4JLbQwwgkAtD63oXU0zKXWKXvqG9JxZxOkMUEqn0IIC4YEqujMvHkhyYuzGKahWv1AAbXfCMwLMib09dKXRNlecGtOymfvSqOydcT916iGI9Yt/vh0bAcd/f1MPOpISR5xgqI2yFCyemAGG/hkJ7el/oSsoAWxv0u/P2UIVEKPWNScgkY2/jMeWojYcFgJ8Dkn/nBCOsLepId3HowawwmvxqvA4lVb8RoPafXrNlrB2IzG1WOvEGQfSMTWaUgi7RCY1g6lclVNxJ8cn7mQIvT6Z9zKol6iOTWqKadRWJj07waJFIuLxH+XiI+dG5qOpM2EMeiHPCQKqFT8PDfE8iY39GLUP9YR+sHd+3G15kDbWzAccIFX+O+haD+zV7AQRzjsd73ys19U6Z5dNDkS6nOaQMzK9NRBmlYyVVvZkBqPijD03Sl1CLaqOC5PTlTRRePNglfNDg++iIbY7EXXVsQNP5ivqOgw0pReVRGOPlLyb+C0b+YrQ1/SzGyPSBTd3a3/jQE0swPI/nRfhbsuvRAwP3FI7L3Loq2eW8sO4W0AhLiQa2ndGrqC9e3+8FyTWzwxblocNQxAnePvUSQMtd9zl8Zq6yjUINHyTZeefVvscVkAdiBJKxB/Hpv+ITAQbapg6Ujgznt7DeBIl7lVastGiRXAHmn1aNyGO91Q/7YALEvJyMNs5uUBglXsKOnOjjRJzH4ErMfg8oaDHXAUBFvubz6AJy+8ulDe0awvnz5fArJ9Z6CNdWRKUCfDheJx2kHfAL2OjGcZadu0uO+s4fmKkIjDhJpZm0khKDk0+vtUsvFYxsWM4YEhwMol0hwpweIbCgIxr5ZK0DW6kNGiy8IRi1ralGitQSSjsOa9kd57J0C+JszBOZ6pdI9SdBHTgA7kA5RvIhNCMrzFDP4daMbsjHjIJsJO27J6TH5sQabVhYNLkILOgb7dfF+v0rX23leImfU
 IMWQawrN
 YCKxbwkDtxc+EzMbVx3DByDSBPPDXvjXmBkn2x9D5wSE170Pb9zPvgu+qRqDXw29YFwXSJNXvf72S4KFdklTwzwx8EkI3/4xkCP14eyqHA+OLj5BUHbSoF/RS92sMKT0ADn3JJl+k5CaULxI1Hbc1Gu7lj9DnMK2TnX3vsX1zE6IKvdKp1lrxot106/xmcpcHavfS0vXOspP2MLj2IK7osJAoFQ9cPQfhnwyEK5WqHk7s6GoQvxuCVdArOVo1Wta7gzmkf29qIUZiLrPUsDUVOhmq3HlSw41g7sZT
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ye Bin <yebin10@huawei.com>

qtree_read_dquot() clears dquot->dq_dqb when a quota entry does not exist
or when reading it from the quota file fails.  These two paths update
DQ_FAKE_B and zero dq_dqb without holding dquot->dq_dqb_lock, unlike the
successful read path which performs disk2mem_dqblk() under the lock.

Readers such as dquot_get_dqblk() only take dq_dqb_lock, not the dquot's
dq_lock, to copy dq_dqb.  Read-only dquot lookups keep the dquot inactive,
so a concurrent lookup can call qtree_read_dquot() again on a dquot that
another task is already reading.  The acquire-side locks only serialize
qtree_read_dquot() against other quota file operations, so the unlocked
writes can race with the reader.

Protect the absent-entry and read-error paths with dq_dqb_lock just like
the successful read path.

Fixes: 1ccd14b9c271 ("quota: Split off quota tree handling into a separate file")
Signed-off-by: Ye Bin <yebin10@huawei.com>
---
 fs/quota/quota_tree.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/quota/quota_tree.c b/fs/quota/quota_tree.c
index afceef3ddfaa..415896b0363f 100644
--- a/fs/quota/quota_tree.c
+++ b/fs/quota/quota_tree.c
@@ -741,8 +741,10 @@ int qtree_read_dquot(struct qtree_mem_dqinfo *info, struct dquot *dquot)
 					    from_kqid(&init_user_ns,
 						      dquot->dq_id));
 			dquot->dq_off = 0;
+			spin_lock(&dquot->dq_dqb_lock);
 			set_bit(DQ_FAKE_B, &dquot->dq_flags);
 			memset(&dquot->dq_dqb, 0, sizeof(struct mem_dqblk));
+			spin_unlock(&dquot->dq_dqb_lock);
 			ret = offset;
 			goto out;
 		}
@@ -758,8 +760,10 @@ int qtree_read_dquot(struct qtree_mem_dqinfo *info, struct dquot *dquot)
 			ret = -EIO;
 		quota_error(sb, "Error while reading quota structure for id %u",
 			    from_kqid(&init_user_ns, dquot->dq_id));
+		spin_lock(&dquot->dq_dqb_lock);
 		set_bit(DQ_FAKE_B, &dquot->dq_flags);
 		memset(&dquot->dq_dqb, 0, sizeof(struct mem_dqblk));
+		spin_unlock(&dquot->dq_dqb_lock);
 		kfree(ddquot);
 		goto out;
 	}
-- 
2.34.1


