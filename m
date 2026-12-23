Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 73BF5606A687
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 11:57:52 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 6AB846B05BF; Wed, 23 Dec 2026 06:56:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6343B6B05C3; Wed, 23 Dec 2026 06:56:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4861A6B05C2; Wed, 23 Dec 2026 06:56:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 26F926B05BF
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 06:56:57 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 9102E406A1
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 11:56:51 +0000 (UTC)
X-FDA: 85575096222.14.24B752E
Received: from dggmsgout12.his.huawei.com (dggmsgout12.his.huawei.com [124.71.93.112])
	by imf09.hostedemail.com (Postfix) with ESMTP id 5B622140007
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 11:56:48 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=none;
	dmarc=none;
	spf=pass (imf09.hostedemail.com: domain of yebin@huaweicloud.com designates 124.71.93.112 as permitted sender) smtp.mailfrom=yebin@huaweicloud.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798027009;
	b=MkL6/IiYbQtlj9eYn1ijVpuNvXcU5b0SzQg3ngCZ6qen8qwHDs6Fmub1lFACcbOLerMKxy
	6iDY25RIcPCCW1rGWK5Z6mG7pLg8HrJE/DO74lKDhC8EtgHJ6Wg8jtiAPlNX5D6j7wBnd9
	VlDYIbl540rePIhVvHV3v0t4a1MdbRs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798027009;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=I1C8H8zsg1+xUovslIC0ez2HlO3BkrNKxzUA4A8pPUY=;
	b=aJWFE6Q/JU6SHpmNjLhoMk/qjnkMjLhP8a2fxhUxjugXwqJvdhsnQOcBOrPYG0oED4YhPS
	FSMLjovVH+bVWXDI4FzgpTW825EeUJsKJlDPE/IpRvCiOecCZ70f4io87I5ukan+ZmDt1O
	O/NKIcXChYaRFRXQcefa+J3iFzSmWvI=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=none;
	dmarc=none;
	spf=pass (imf09.hostedemail.com: domain of yebin@huaweicloud.com designates 124.71.93.112 as permitted sender) smtp.mailfrom=yebin@huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.170])
	by dggmsgout12.his.huawei.com (SkyGuard) with ESMTP id 4jvVnF4njrz20d0
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 19:55:45 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id BB00E4056B
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 19:56:39 +0800 (CST)
Received: from huaweicloud.com (unknown [10.50.87.132])
	by APP1 (Coremail) with UTF8SMTPSA id cCh0CgDnzpX2titrxW_TCA--.10773S15;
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
Subject: [PATCH v4 11/12] quota: wait for thaw for Q_SYNC
Date: Wed, 23 Dec 2026 19:56:35 +0800
Message-Id: <20261223115636.275396-12-yebin@huaweicloud.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223115636.275396-1-yebin@huaweicloud.com>
References: <20261223115636.275396-1-yebin@huaweicloud.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:cCh0CgDnzpX2titrxW_TCA--.10773S15
X-Coremail-Antispam: 1UD129KBjvJXoW7uw45uryUAF1xKFW3ZFyxZrb_yoW8Cr4DpF
	srCF4rKFWvkF47uwsrJasxXa4fW3sru3W7Ary5ur12qr98tFW8tFy29345tF18ZrsxAw4r
	XFWFga93Ar1fWrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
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
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: espryawynhsbnxe93fnx4tj5kiyyzfc3
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 5B622140007
X-HE-Tag: 1798027008-527004
X-HE-Meta: U2FsdGVkX1+l1GIsBJkJJMtzD3KDFhJIagu/mz00Yjq+dWKTvap+nT/jtSZBMPOR5Vt6wYR/T4zab+vsDWmaiWvsSABJ9qBF56w6sxc3IBqJNOMmp4J3FM3i7uYKsM+VPPAaobOeYSg7oHndtZA8Lf6f9lLSG3s99EN0YB5igxtTWHnmgNcPaaevfKsyDbxAQVZBA+PSyE92O+VMwHaWW6hhUkZaWSSFN9wALDuF6VXgjOz1XTIF0yOVR8krW0H9O5mkqtMNmvBQJsR8Me2QumU+OfHC7vt73C/0WNyyszxCfX5a1MZaOCaXbzcNIHmLvt2RMgIDvluWVZozHyiu/oqE6aTJc54IkKFb99F61KvZQL0usAx1e04cFL50XanD96ExxqPmwFZhy42EzRaCKQCxsmwX3AFMmgOGG183EvTjmLlAqaZdpNNvGH6q7M0ZbLPLQXUsWl0IecGnEq24ipsAyitWcPWMobvY9Im1aly7/eNGx0HHP7K3f9jCRCmh4MU2oPy5YdTE+w1yC1nBLyzpjlMDgfF0KKczBtoVfOH7z7Kpk9xIbyWqDlN4/Q66nDOENy1NzN9dxx9JX8Vehhq+Kiv4nNGoVgSJz4fFsQvDmKggKkCGgxsv0V6gnQC4JfQNfFzLVUzTsPGYygwFTZcf5g3sWDg1IyT4h9eMR0OvKkcSVLOsjdmotx6jaSx0W4s1p1Ax/5KT8SM6T5/4NIMyoOCfCQtKWMBqTADNwWAp9qQdisABxTeAd2NWshxw8ICVC1fHcFsgxkTP4tbPyxiM2RFrVlPPeeO100zgFFkgkYTcYij4fXKfRl60Wyi5I6/2s1f55WvNUhZQWDj2RFoBGduIXlaxhwGGQYsR4ATAt74Ejii1iZpihpTAGmFlQCyLm5nIHx6fnbrsO7OtZdrYC4yNelWpU8Of7+YNz6oMpUli0DQZJPZ+3s/omivEYYOUgB7J2PndARZc7Hk
 R4QxCYK9
 JheH+Rciv945huJRAKtLFj2AxypJbp5FopQZa1AwryIvfxkq8UJIObEeBHy/+S5082O1DKtaniVhqz6kTLQP3ExqvzeEkMgypb0GxAe04h701rkLEHI6xBPTqgI42jPHXQDQ97G/T8D5430AxUcDEugAUcm83lF/W6iLTeSuLAV/7RozG0cFKHaF/NY7MHoDp3Kd6Mgt4+4ryA7tqouQdiBYmFfANK+DlxDqc9C8Nw6Oy5UjMlBUCat63NxMOP4aKIr2JgVYpmYVfNtOAb1TMfWXG8CEhnnu7D2Rz
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ye Bin <yebin10@huawei.com>

Q_SYNC may write dirty dquots and invoke ->sync_fs() and sync_blockdev().
It was classified as a read-only quota command, so quotactl(2) for a
device and quotactl_fd(2) could run it on a frozen filesystem while holding
s_umount for reading.  If the sync then blocks on the filesystem freeze
(e.g. in a transaction or filesystem specific sync code), thaw_super()
that needs s_umount for writing deadlocks.

Classify Q_SYNC as a write command so quotactl_block() waits for the
filesystem to thaw and quotactl_fd() takes mnt_want_write().  Also skip
frozen superblocks in quota_sync_all() used by Q_SYNC without a device,
since there is no safe way to wait for thaw while iterating superblocks
and a frozen filesystem was already synced before freezing.

Fixes: dcdbed853d9f ("quota: Fix deadlock with suspend and quotas")
Signed-off-by: Ye Bin <yebin10@huawei.com>
---
 fs/quota/quota.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/fs/quota/quota.c b/fs/quota/quota.c
index 791cb0f766d3..60c8476e5f68 100644
--- a/fs/quota/quota.c
+++ b/fs/quota/quota.c
@@ -55,6 +55,13 @@ static void quota_sync_one(struct super_block *sb, void *arg)
 {
 	int type = *(int *)arg;
 
+	/*
+	 * A frozen filesystem was already synced before freezing and must not
+	 * be written to.  There is no way to wait for thaw while iterating
+	 * superblocks with s_umount held for reading.
+	 */
+	if (sb->s_writers.frozen != SB_UNFROZEN)
+		return;
 	if (sb->s_qcop && sb->s_qcop->quota_sync &&
 	    (sb->s_quota_types & (1 << type)))
 		sb->s_qcop->quota_sync(sb, type);
@@ -776,7 +783,6 @@ static int quotactl_cmd_write(int cmd)
 	case Q_GETINFO:
 	case Q_GETQUOTA:
 	case Q_GETNEXTQUOTA:
-	case Q_SYNC:
 	case Q_XGETQSTAT:
 	case Q_XGETQSTATV:
 	case Q_XGETQUOTA:
-- 
2.34.1


