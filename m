Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B39BC606A339
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 11:57:02 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 23DB66B05BC; Wed, 23 Dec 2026 06:56:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1C4F76B05BB; Wed, 23 Dec 2026 06:56:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 01A136B05BE; Wed, 23 Dec 2026 06:56:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 753026B05B3
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 06:56:47 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id E8BE31206C8
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 11:56:46 +0000 (UTC)
X-FDA: 85575096012.30.096BE17
Received: from dggmsgout12.his.huawei.com (dggmsgout12.his.huawei.com [124.71.93.112])
	by imf14.hostedemail.com (Postfix) with ESMTP id 98EF610001A
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 11:56:44 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=none;
	spf=pass (imf14.hostedemail.com: domain of yebin@huaweicloud.com designates 124.71.93.112 as permitted sender) smtp.mailfrom=yebin@huaweicloud.com;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798027005;
	b=nNtOzmnyKDhjnNb8Adr73Nc5xPnxw8ThrShSpDF4R/LB+eoXaAtc+WrpA9xh6i637B1fEL
	aNuCzFxNMTENPk5aGDD+yMukOWUusxbDfHjMw9CSBtocIjNNXArqPcsINnkQIggRn5zxeU
	d8rfGAPoQSogeQBBdQHOl0bH97t/aNE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798027005;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=sHvQFYCpm10UMJLUhaQ5TZLvy9zP/CXSpP/Eiho7vjI=;
	b=ZRATh8uIwHS30HDxZLju/xbNBeqBeN4UmU1UqFupT0xkNbjXuPJEGmg/OYiwkU9qD0Hfr9
	cckuu2uKOoStTJ5L1iUtrocFy9o6VRXF2EB1DwcRqrZ5tzRBaYwAMJ5tjuj8/nEJzZTfVZ
	XcS6L5P57eU4gLVzu73JOMwgZCiPLFI=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=none;
	spf=pass (imf14.hostedemail.com: domain of yebin@huaweicloud.com designates 124.71.93.112 as permitted sender) smtp.mailfrom=yebin@huaweicloud.com;
	dmarc=none
Received: from mail.maildlp.com (unknown [172.19.163.170])
	by dggmsgout12.his.huawei.com (SkyGuard) with ESMTP id 4jvVnD6JG0z20Hs
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 19:55:44 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id EED184056E
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 19:56:38 +0800 (CST)
Received: from huaweicloud.com (unknown [10.50.87.132])
	by APP1 (Coremail) with UTF8SMTPSA id cCh0CgDnzpX2titrxW_TCA--.10773S8;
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
Subject: [PATCH v4 04/12] f2fs: use read-only dquot lookup in f2fs_statfs_project()
Date: Wed, 23 Dec 2026 19:56:28 +0800
Message-Id: <20261223115636.275396-5-yebin@huaweicloud.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223115636.275396-1-yebin@huaweicloud.com>
References: <20261223115636.275396-1-yebin@huaweicloud.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:cCh0CgDnzpX2titrxW_TCA--.10773S8
X-Coremail-Antispam: 1UD129KBjvdXoWrZr17Gw1UKryrCry5tF13urg_yoWkZrcE9w
	4S9FW093yfAF1Sgw47Kr4UX392gw4SvF1DWr1ayF15Jr4YqFWfXF4qq3sxWr15WFW5J398
	GwnFqFW0gFy8WjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbgxYFVCjjxCrM7AC8VAFwI0_Wr0E3s1l1xkIjI8I6I8E6xAIw20E
	Y4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l82xGYIkIc2x26280x7IE14v26r126s
	0DM28IrcIa0xkI8VCY1x0267AKxVW5JVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xG
	Y2AK021l84ACjcxK6xIIjxv20xvE14v26ryj6F1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14
	v26r4UJVWxJr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAF
	wI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2
	WlYx0E2Ix0cI8IcVAFwI0_JrI_JrylYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkE
	bVWUJVW8JwACjcxG0xvY0x0EwIxGrwACI402YVCY1x02628vn2kIc2xKxwCY1x0262kKe7
	AKxVW8ZVWrXwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02
	F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_GFv_Wr
	ylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7Cj
	xVAFwI0_Gr1j6F4UJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI
	0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8Jr0_Cr1UYxBIdaVFxhVjvjDU0xZFpf9x
	07j7GYLUUUUU=
X-CM-SenderInfo: p1hex046kxt4xhlfz01xgou0bp/
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: 1qqczna6tgmkk5q1ugi4ah1zh6nixyuh
X-Rspamd-Queue-Id: 98EF610001A
X-HE-Tag: 1798027004-341370
X-HE-Meta: U2FsdGVkX18o6mh32DAHTiRjd3is980SHVxfSXJ52GlmEB0+vAILntvFdQ7ioTt/S8W4DVAH8s+e+RwyfQM+W7y53fIjgee0qCZ32EbK54U8dl9HvdUk7lktyZQoAKwlYjVyR4JU5tM7chIlVQ5GWYuGFox+ocs4rBzyxLyqhWFdWnbqEjAwIT/8KOkGPdN0xjcKTEuysX12TWHwwF+ozratAYZM7eC6jTF8HFKaPlQBjXrJbOEUP3vwlGPp6VzwwocGKx65QHGIJsDjipmqbWkZnNFRLU0qAIG6/8oMrMhDCt8XPuujepAl9yJed2CpcvjbwDm7u+ieEiduLcAYj4LUVP0Dq05LX9ii4dMVANZwvWRrgG5vwU3azCHimb3KPNkDJo9K6dzg4P9Tg0ySfNdjBPn6qmUzLikOUne3h6VQIgC6CII76hwk++e8tb7BwnJquVb/y3XT9rqflca+IUbcwDrvHwcD2Me6d3umkHdj79bkbUFy4IUkGFEsSxVrgHZO0US2ut1nD60SvlpTRN38TmfuVeT20y9JfVNyRD+bG9pETiuFlqcHwd7pHU++jvH3+dYqIRViGmCu1nGjwx1GYLN7ALfenVFuoAn6afdSBu6HhUcSbmtr1F1+e2u6jaSr5jV+y5Sj210J6eolRUJAGp+cc6b5MinrnfkE5D1WRZ6MXGPhXfkG54TMTpeVlyhZ8LbJNWQSfzvBe1/Fk7BUtb993pVusAcONhjdREjWG5LgM5X1E1mxmIu4whfrO4p2NjBV+lXi2DzoFsHCgDq4YB6c4Tfd/geYdZVDUlh2Ol6AmUjkPEl80fTT45FJo0Bm0eCA/Wf3fUwSZqhhwFzB4LApD95cDz4aY4XTiBFQx4bSxxaAAexxMchi0trpWIJQPX/DFwy6nOvEy0sh4DU/FB7dndvVPlxRx09hSGPkeuR2jRqEvsAIHZgfIKxX6dZU0sZf+ATD9W76vY+
 Byl+1b0n
 3JATLfCY0o5dAOE/GQ5Il3tDjX3FKtfwJsSsb0kyLguzGCr1u3ggbuMRt6osHEpiLBK6H1HCNj+p3xeUOMlgPjilujFuY3/drUaNo9gB5YifHrozT+5lXtmb53worJi4/HiB7BhE89K4k5xaLqb/BHMCKyJRkUwsWaM4wPNjssH+ohI5fUOlLWnDRlVEkGuNaCwRZqZYB3bWTqWDZleduOP4pm1aeHo4ZQcDUBTfD8kPvMq5caQdookvLTy+NkXiQTAVPoVWk3DIYyzepFHC2mh2+U1xFCG85JvvT
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ye Bin <yebin10@huawei.com>

Like ext4, f2fs_statfs() can be reached from ustat(2) with s_umount held
for reading.  Instantiating a not-yet-cached project dquot via dqget()
writes to the quota file and can deadlock with thaw_super().

Use dqget_readonly() so statfs never instantiates dquots on disk and reads
limits either from the quota file or from an already active cached dquot.

Signed-off-by: Ye Bin <yebin10@huawei.com>
---
 fs/f2fs/super.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/fs/f2fs/super.c b/fs/f2fs/super.c
index c7eb784b9656..f3e2088d8e17 100644
--- a/fs/f2fs/super.c
+++ b/fs/f2fs/super.c
@@ -2229,7 +2229,12 @@ static int f2fs_statfs_project(struct super_block *sb,
 	u64 curblock;
 
 	qid = make_kqid_projid(projid);
-	dquot = dqget(sb, qid);
+	/*
+	 * statfs() can run with s_umount held for reading (ustat(2)) and on a
+	 * frozen filesystem, so it must not instantiate (and thus write to) the
+	 * quota file.  Use a read-only dquot lookup instead.
+	 */
+	dquot = dqget_readonly(sb, qid);
 	if (IS_ERR(dquot))
 		return PTR_ERR(dquot);
 	spin_lock(&dquot->dq_dqb_lock);
-- 
2.34.1


