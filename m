Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4A250606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 11:57:20 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 720DC6B05B6; Wed, 23 Dec 2026 06:56:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6AADA6B05BE; Wed, 23 Dec 2026 06:56:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 326206B05BD; Wed, 23 Dec 2026 06:56:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id CC26F6B05BA
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 06:56:47 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 479CA160655
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 11:56:47 +0000 (UTC)
X-FDA: 85575096054.24.B74A35C
Received: from dggmsgout13.his.huawei.com (dggmsgout13.his.huawei.com [124.71.94.104])
	by imf26.hostedemail.com (Postfix) with ESMTP id 6D30C140002
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 11:56:43 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=none;
	dmarc=none;
	spf=pass (imf26.hostedemail.com: domain of yebin@huaweicloud.com designates 124.71.94.104 as permitted sender) smtp.mailfrom=yebin@huaweicloud.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798027005;
	b=Mu0jOrRyhJV6VoylBGFK/KDu763dDrirE9+WYYCU0PwQnmQlpH3syAeYnkYXU2e/fZn5en
	A7sUSmebIfMYIhLQ7uXlgKrA8hCOAf0QNYXTRuFGjxZS9QnD0L07ZO/D/QKIwly5nuHtog
	tJn9DgHuSFTNvEYZSBiSn5tSWbtbo2E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798027005;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=KNx3iNB6Avp6hToKwgpQy+toRiAYslODMiAkXiigTCg=;
	b=sv3McxhJr66/e2dyFDlUFc5eb2DMA4uSaToDzMxSE6dlG0yK9SnHzFS405X+BuwFCDfafF
	mpUs2EcIz07DT00CLvQ/0xPrQI8cQow/6Hyw/r8KmLN05nhYoWy02bcgRijFFIPtr+9H+a
	cMaJr+WEudQ+FcTYUZDJanj7nmsQJT0=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=none;
	dmarc=none;
	spf=pass (imf26.hostedemail.com: domain of yebin@huaweicloud.com designates 124.71.94.104 as permitted sender) smtp.mailfrom=yebin@huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.177])
	by dggmsgout13.his.huawei.com (SkyGuard) with ESMTP id 4jvVnG0Ls2z1rrrw
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 19:55:46 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id D298A40B44
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 19:56:39 +0800 (CST)
Received: from huaweicloud.com (unknown [10.50.87.132])
	by APP1 (Coremail) with UTF8SMTPSA id cCh0CgDnzpX2titrxW_TCA--.10773S16;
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
Subject: [PATCH v4 12/12] ext4: protect ext4_acquire_dquot against freezing
Date: Wed, 23 Dec 2026 19:56:36 +0800
Message-Id: <20261223115636.275396-13-yebin@huaweicloud.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223115636.275396-1-yebin@huaweicloud.com>
References: <20261223115636.275396-1-yebin@huaweicloud.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:cCh0CgDnzpX2titrxW_TCA--.10773S16
X-Coremail-Antispam: 1UD129KBjvJXoWxuFy8GryUZr4UKry5JF4rGrg_yoW5Xry5pr
	ZrCFn8tFW0934xu3y7Ga1rA34rJw1v9a43Jr9agryDJan8X3W8tFyxt34FvFyUJrWagFn8
	XF4jkryDGw42yrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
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
X-Stat-Signature: ctzyoex3m1466d3jqzdhfmknbg6on6g1
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 6D30C140002
X-HE-Tag: 1798027003-778559
X-HE-Meta: U2FsdGVkX1+IBsK0kiuPDz9CPR6OYcmOLoBKF1Zbe8s+DGvt2OFQ1WTwrZLr8QP+neqytRBhPi4FWwLUyRuJJd3iqjhSOxIZ460YTAuFwiqT7VP7P9kfFeQgzy9+q0giAjKdv8w3W4X5+/ve3az9N1a9XUXTjelJUypSM+7fzP/Nre9R7xcbN05kviI7X7pzWZOUtDgU4Kxer876CYpRzGJyfrIZvFAKkOfVmzGuHfZcS3pISvsQmVaTrE5T0r6MMaJpPEIvKBRbUIS9B5X7fxoWudGJWcD+qmkHm+w8LeVPrFt1XUwq0uBIMdusjrqQQvOLKa7TD53zfUQya3XIMEVzcxaSuZDC1zQKD60/153vf0wl5b8I/LFNe6qYE5YCOnApSiNLQMkfUThmXAuUvKNGSOCDoRpWBoftjXU1UCtPpDbUBjdD3G6U2NMWJMo4RDcReqe2EzFw+KRoMJ8gtVNC+BcaZqj2YeCEdtKb08aXhQDFGTKEVuuMoQhjGUYQCU6tthcRLLJS1TKa8f2c+cAP1lV5DdmmNJDKVY1Gw15KA03Hzk8c9gjm+/GD9TdVMjDgOtpHJN2JkrbWhvq9uZJHNleaD1L/qfQv4UkqxrWK0yQJO/LQEeWRzTydT2aKAF1cFAGYotiKcmT/63R25jpo6mKmSai2XEmPJJiTR4Dz0nuCb+X4IxDX63yuGERnucvf7Aq4HWvtSOydMQ4F5T8l7QJbxH/a5QRJmK6JzcGUlUqX7HiR84gtrGVDLBa0cm1+K1srXkL8pjy1DR3EK6921QF7tBbJWafQIQ+7nmmssTD9lKGPYbWXx+AAieHIr7nJYw2uEHeDxlQr2gIb0cUdKJbtmNIcWDr+8QJ0cNkZvRD3A8Dic2FcEffzXWIs/uCBq4x46kSUqaYOFB0ukuOqfkTeLBxGphAyipnC+5UrJk0F/3uGcdaYHzDfc02LOmv3eEjTtavKi8FRhlU
 bay9vOFB
 yYWFvKDPZWfRdaLT9egQKW6oZbVcWDMfwqvYXiKpRy2IeK9jcWNf2SCdZp2PioXhOoYZ3IAmGxGpql/ARXLXf+ZjVD8FmahFutvmopaDjyrrArhpxnIVsYwXUlctQ6GRP9d6fEmduINneybArig3Ue+cxO9h6XpBWBvKU7oLzarVOPbQyjZwm70dLpIqFDxYEWf/ZmFVeVq6TAn6T7B3SbBadqSyq/vHZp4eNAbBqghtZ1AR6yAjy8NI603kcmDTsyvl1xB55yUigqCiIxtnjIDKI/hCjKRQ+uQYF
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ye Bin <yebin10@huawei.com>

A writable open of a regular file reaches ext4_file_open() ->
dquot_file_open() -> dquot_initialize() without holding any superblock
write (freeze) protection, but dquot acquisition may need to write the
quota file.  If the filesystem reaches SB_FREEZE_COMPLETE in that window,
ext4_acquire_dquot() -> ext4_journal_start() hits

        WARN_ON(sb->s_writers.frozen == SB_FREEZE_COMPLETE);

in ext4_journal_check_start() and then sleeps in jbd2 until the filesystem
is thawed.

Take sb_start_intwrite() around the quota transaction when no transaction
is already running.  Running transactions are already protected against
freezing and taking sb_start_intwrite() inside one can deadlock.

This is safe now that statfs() and the quota query commands pass the
read-only flag to ->acquire_dquot() and return before taking this freeze
protection; otherwise it could deadlock with thaw_super() that needs
s_umount for writing.

Fixes: 907f4554e252 ("dquot: move dquot initialization responsibility into the filesystem")
Signed-off-by: Ye Bin <yebin10@huawei.com>
---
 fs/ext4/super.c | 23 ++++++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/fs/ext4/super.c b/fs/ext4/super.c
index e639e51e28df..7015a2b2137f 100644
--- a/fs/ext4/super.c
+++ b/fs/ext4/super.c
@@ -7182,14 +7182,31 @@ static int ext4_acquire_dquot(struct dquot *dquot, bool readonly)
 {
 	int ret, err;
 	handle_t *handle;
+	bool freeze_protected = false;
 
 	if (readonly)
 		return dquot_acquire(dquot, true);
 
+	/*
+	 * A writable open reaches dquot_initialize() and thus dquot
+	 * acquisition without any freeze protection.  Take it here so that
+	 * opening a file does not start a transaction on an already frozen
+	 * filesystem (which warns and then blocks in jbd2).  Running
+	 * transactions are already protected from freezing and taking
+	 * sb_start_intwrite() inside one can deadlock.
+	 */
+	if (!ext4_journal_current_handle()) {
+		sb_start_intwrite(dquot->dq_sb);
+		freeze_protected = true;
+	}
+
 	handle = ext4_journal_start(dquot_to_inode(dquot), EXT4_HT_QUOTA,
 				    EXT4_QUOTA_INIT_BLOCKS(dquot->dq_sb));
-	if (IS_ERR(handle))
+	if (IS_ERR(handle)) {
+		if (freeze_protected)
+			sb_end_intwrite(dquot->dq_sb);
 		return PTR_ERR(handle);
+	}
 	ret = dquot_acquire(dquot, false);
 	if (ret < 0)
 		ext4_error_err(dquot->dq_sb, -ret,
@@ -7198,6 +7215,10 @@ static int ext4_acquire_dquot(struct dquot *dquot, bool readonly)
 	err = ext4_journal_stop(handle);
 	if (!ret)
 		ret = err;
+
+	if (freeze_protected)
+		sb_end_intwrite(dquot->dq_sb);
+
 	return ret;
 }
 
-- 
2.34.1


