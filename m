Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0C3D5606A682
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 11:56:48 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 179A66B05B2; Wed, 23 Dec 2026 06:56:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 152826B05B3; Wed, 23 Dec 2026 06:56:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 041466B05B4; Wed, 23 Dec 2026 06:56:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D38F16B05B2
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 06:56:46 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 588F81C5759
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 11:56:46 +0000 (UTC)
X-FDA: 85575096012.30.D8DFD9C
Received: from dggmsgout12.his.huawei.com (dggmsgout12.his.huawei.com [124.71.93.112])
	by imf04.hostedemail.com (Postfix) with ESMTP id A58C440008
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 11:56:43 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=none;
	spf=pass (imf04.hostedemail.com: domain of yebin@huaweicloud.com designates 124.71.93.112 as permitted sender) smtp.mailfrom=yebin@huaweicloud.com;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798027004;
	b=XuDX9RMPzqc20l5y82x/kn66W0ZY/bsDf6a07UYvvvmEgWXH0/LaxMRQU1Y1/HWFtKqodx
	fbUCn2VG4AVijV0wONW7EkKlpmYidsjAABp91UBFFWEvTphDM4RRN9LroHhmxUyCS1quQW
	qxkcO3bsMPOtd2SHpSthiICFk7rqmXE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798027004;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=pLQKXhK7RZ1ZzsK37QTtDR4BR1nmXag1QrXAYtherEU=;
	b=v/P7lucRt8pNhVKTHeCYXNpwSgialsJgCTSZ5+LhnAccVqYotz0Ni6EReMCjin3WTDEp20
	kVnhPpaNUpYabLmHlAH+ea+m1FOfLkNd8qnNVcKroJPhgS0WN28h5YJtC7IZ4vgPYBBa0M
	sFZf4PbzQ/XBO7NIBjzMnxM1+TRpg+w=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=none;
	spf=pass (imf04.hostedemail.com: domain of yebin@huaweicloud.com designates 124.71.93.112 as permitted sender) smtp.mailfrom=yebin@huaweicloud.com;
	dmarc=none
Received: from mail.maildlp.com (unknown [172.19.163.198])
	by dggmsgout12.his.huawei.com (SkyGuard) with ESMTP id 4jvVnF1fpLz20QB
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 19:55:45 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id 4EE7840579
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 19:56:39 +0800 (CST)
Received: from huaweicloud.com (unknown [10.50.87.132])
	by APP1 (Coremail) with UTF8SMTPSA id cCh0CgDnzpX2titrxW_TCA--.10773S11;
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
Subject: [PATCH v4 07/12] ocfs2: support read-only dquot lookup in ->acquire_dquot()
Date: Wed, 23 Dec 2026 19:56:31 +0800
Message-Id: <20261223115636.275396-8-yebin@huaweicloud.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223115636.275396-1-yebin@huaweicloud.com>
References: <20261223115636.275396-1-yebin@huaweicloud.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:cCh0CgDnzpX2titrxW_TCA--.10773S11
X-Coremail-Antispam: 1UD129KBjvJXoWxGFWUWry3JFykWw1DXw1xAFb_yoW5Cr1kp3
	95Ca1YyF1kJF17uryfJw48u34S9w4vgF9rZrn7A34fJF1UKwnYqrn5t3WYqFW5t3yfAFn8
	XF1jqry5Wan7CrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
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
X-Rspamd-Queue-Id: A58C440008
X-Rspam-User:
X-Stat-Signature: qysxu6wpeqpxs7ja76h46dz5w7re4ot5
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798027003-368958
X-HE-Meta: U2FsdGVkX18A6eYmheyxqmTwgKxcUB74YcsaaY871XDcn0osbgvr2cTy37P9sIYedElWYHmXoNke0BqkMW6zvCUET789dsAxTUq0lJ5FMWkNvqGBYXAJkId0hnBfcV7/GmSRrJg7NnHlbVxMUt3YxPro4pLGtQ4/r3ifQbCzseYYibLtRXnDZy/RV7frhkTOAeX7r+9JWFwDoNGjN6ClJje6Yl15NWAukV1rZNYOPHwmlGpsSjKVZFyDsndnb0LAbtJLc+4qyknpkjGk38B81cr0hfSM/bOAfWdii8kHMUd/9NErLHoLHDjdt6czAUdsvV81IJgdk6Ft3tVslANYqGCAsIIVDwEMFYJmYaj4DQFP08+VcxRbWkzte3FLoHODktaRoDbJ5/ybnFG7XhWi10kp2gbIE+s+zNtQdMlNkg/Bp3NswU7Ckc7Sa1ZmbdYeTUIyV500DPak08xP3dzmGQS70d7PhtxjquzA/TlJhYNUQrdsZvWi4NARCmTj0qnWzsssOBBaNRnErMcVhoLueOZgpPat8jQ16Pn2nEBSyvy7zP9tUVO2GdWNOwC0HNsXx5fDcp29/Z3Bj7ZAv292D5mLs2uNyEmOzphUpWhMius//mJ/j//Gu/a/eSML4u+hWAmNAqxGTF0vVX7yz3UET/btSHEiOePgbiOZvqObQx1S3SoaAIKoTMt4qJqXKYifQcfassJZOC/21JH3I+0kWYcLHrI3J115k4nSOMkYGIwXGUeLdQg8lZWUJpqWANmpJqO4r7usX/sE+JmJ0w4al2Av94H6uDTgif4gmbdSlKiQXXa5Y/Bnx6Z3jGRz5iRgkzlM3lf09xngxnitEBFHregCMH0Nglx4qIevYOE+m99oUsKuj0TCi/YqnJq5pALhjhjxe2DaLOIJHpHXLtqqTS5y/rQUDaG5MD2wq1hUh2r2ELtDVbZW9BsIE1EAQwIp9rqlDlmM8TLQ0lYlgIO
 aJTIklF8
 FnrBLkNaU+mYzkESMIt6FtaqS9/TQ5nJe+F37KzG+c8SjU+RPJT7N1HKNtCpg/V2p46Yci7tk8pMzdkTC2fX2WCOv56atopwMZiWXPp76lUfWsZ4uztTtfhG/saS51G79h/Ha8v2SzgL+teqiwtwkXLZl/ddu4umQRC4TRwrTDBqoMNbRLdHQhxYlINmFdkIqfkhQdAidDVNv8u9rB1N0tntyw3I5pXWzSTASYopq8jK2UyjmsVS/pENQ6ZmVzaQQesUbEqPbxHX+B1eFU81XxxOwpjo3R9SPyb5n
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ye Bin <yebin10@huawei.com>

The VFS read-only dquot lookup now passes the read-only flag to the
filesystem's ->acquire_dquot() callback so each filesystem can handle its
own locking and on-disk state.  OCFS2 only implements acquire/release
operations and currently returns -EOPNOTSUPP for read-only lookups, which
would make quota queries fail.

Handle the read-only case in ocfs2_acquire_dquot(): read the structure from
the global quota file under the shared global quota file lock and the qinfo
lock, exactly like the read part of the normal acquire path but without
updating the on-disk use count or instantiating anything.  Drop the cached
offset before reading because another node may have deleted or relocated
the entry while the dquot sat on the free list.  Since the dquot stays
inactive, ocfs2_release_dquot() will not run to clear dq_off, so reset it
again before returning; a later normal acquire will then search for the
entry from scratch as well.

Signed-off-by: Ye Bin <yebin10@huawei.com>
---
 fs/ocfs2/quota_global.c | 33 ++++++++++++++++++++++++++++++---
 1 file changed, 30 insertions(+), 3 deletions(-)

diff --git a/fs/ocfs2/quota_global.c b/fs/ocfs2/quota_global.c
index 3ac33ce14aeb..bcfacf42e795 100644
--- a/fs/ocfs2/quota_global.c
+++ b/fs/ocfs2/quota_global.c
@@ -818,7 +818,9 @@ static int ocfs2_release_dquot(struct dquot *dquot)
 /*
  * Read global dquot structure from disk or create it if it does
  * not exist. Also update use count of the global structure and
- * create structure in node-local quota file.
+ * create structure in node-local quota file.  When @readonly is true, only
+ * read the structure without updating the on-disk use count or instantiating
+ * anything.
  */
 static int ocfs2_acquire_dquot(struct dquot *dquot, bool readonly)
 {
@@ -834,9 +836,34 @@ static int ocfs2_acquire_dquot(struct dquot *dquot, bool readonly)
 
 	trace_ocfs2_acquire_dquot(from_kqid(&init_user_ns, dquot->dq_id),
 				  type);
-	if (readonly)
-		return -EOPNOTSUPP;
 	mutex_lock(&dquot->dq_lock);
+	if (readonly) {
+		status = ocfs2_lock_global_qf(info, 0);
+		if (status < 0)
+			goto out;
+		status = ocfs2_qinfo_lock(info, 0);
+		if (status < 0)
+			goto out_global_ro;
+		/*
+		 * The global quota structure may have been deleted or relocated
+		 * by another node while this dquot sat on the free list.  Drop
+		 * the cached offset so qtree_read_dquot() searches for the entry
+		 * again instead of trusting a stale offset.
+		 */
+		dquot->dq_off = 0;
+		status = qtree_read_dquot(&info->dqi_gi, dquot);
+		/*
+		 * The dquot stays inactive, so ocfs2_release_dquot() will not
+		 * clear the cached offset.  Reset it so a later normal acquire
+		 * searches for the entry again instead of trusting a stale
+		 * offset.
+		 */
+		dquot->dq_off = 0;
+		ocfs2_qinfo_unlock(info, 0);
+out_global_ro:
+		ocfs2_unlock_global_qf(info, 0);
+		goto out;
+	}
 	/*
 	 * We need an exclusive lock, because we're going to update use count
 	 * and instantiate possibly new dquot structure
-- 
2.34.1


