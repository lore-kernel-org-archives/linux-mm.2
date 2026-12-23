Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D3C37606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 11:57:08 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 4138B6B05B3; Wed, 23 Dec 2026 06:56:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 375076B05BA; Wed, 23 Dec 2026 06:56:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 23C1C6B05B3; Wed, 23 Dec 2026 06:56:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D2AB76B05BD
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 06:56:47 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 4BA011406F7
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 11:56:47 +0000 (UTC)
X-FDA: 85575096054.26.455FD80
Received: from dggmsgout12.his.huawei.com (dggmsgout12.his.huawei.com [124.71.93.112])
	by imf15.hostedemail.com (Postfix) with ESMTP id 5024BA001D
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 11:56:44 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=none;
	spf=pass (imf15.hostedemail.com: domain of yebin@huaweicloud.com designates 124.71.93.112 as permitted sender) smtp.mailfrom=yebin@huaweicloud.com;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798027005;
	b=lFi8aKqwaC41weOi6j+qKyxLTEM7fLAqzPCPHCKfOLSHCirK4QT2khH6kmuh/n8sJoKzeg
	0YOEdbL5r11dAW1jBAe7ewe+99Y0VdKessw5xiV9S0VKD4hDFTKf2ZcBtPd8xawRsc2+XL
	mtE7sKkGgLqPR/w8xxWgYLciUtnW9f0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798027005;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=KPKC7t6C4xmQeg1vo8+dPa8jekv31Gqjdavm6+BFcuQ=;
	b=zlTGND3pEHtmCwYQlVGuC+b3A0NMXk+Pi8CEjEOLFKArIFwbSLPdG+WwywBUnWkLghDzKB
	M6AUnx2QwhqfbvEl7sFCW3En5uVcxtvsmei7HzpZiO0YIMCaRmzy6kJLpvopy6IT6ALC57
	xSGPetd5HuW+zr83vq/pXwkKGw6KQ4A=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=none;
	spf=pass (imf15.hostedemail.com: domain of yebin@huaweicloud.com designates 124.71.93.112 as permitted sender) smtp.mailfrom=yebin@huaweicloud.com;
	dmarc=none
Received: from mail.maildlp.com (unknown [172.19.163.177])
	by dggmsgout12.his.huawei.com (SkyGuard) with ESMTP id 4jvVnD75Q5z20Gr
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 19:55:44 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id 18C6F40A1C
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 19:56:39 +0800 (CST)
Received: from huaweicloud.com (unknown [10.50.87.132])
	by APP1 (Coremail) with UTF8SMTPSA id cCh0CgDnzpX2titrxW_TCA--.10773S9;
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
Subject: [PATCH v4 05/12] f2fs: protect dquot acquisition against freezing
Date: Wed, 23 Dec 2026 19:56:29 +0800
Message-Id: <20261223115636.275396-6-yebin@huaweicloud.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223115636.275396-1-yebin@huaweicloud.com>
References: <20261223115636.275396-1-yebin@huaweicloud.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:cCh0CgDnzpX2titrxW_TCA--.10773S9
X-Coremail-Antispam: 1UD129KBjvJXoW7Kw43Cry5Aw4xGw18Zry7Wrg_yoW8Cr17pr
	Z3Ca98KFWDGrW8uws3Kan5A3s5trW8W3Z8Gr4S9F1jqw1UXF1rta1ft34Fvry8Cr9Ivrn0
	qF4jkrWrGFW7A3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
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
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: ia54xh1rz3nnxiaquzqjrchtpgbnnen7
X-Rspamd-Queue-Id: 5024BA001D
X-HE-Tag: 1798027004-937359
X-HE-Meta: U2FsdGVkX18ixR5k3S5UpzHMxp/9xQh0pfn6KDtwDXo56tpVANf6dKSEbXPLylARWcDfJcV1lhsTCjni2Hu1LZUmcHuVEBq63KV3G/QgAbH/VjS9WwJiB9ruPbk7a5bZYXmvnhkWIWF3qkD0ZgUpF7HwKH+HWxCi6dOMAGDjbm9nowwHz+g+odzyXH3cCFimC4500oiARvy/qUeGmZ3za7HRjMWiJK6G/UjpQ57adMkAhwNzK0U5zKRc625RpsaoQiGZQzOD1U5lYNixDC4ETWXvr/igcAoPd/0n3lpWcx6F/RQ4swMYsj5DDHXwcMo+S/14772+bQg00KAXZMNUq0qGS7kQ6oWiJZ3fZypZgWTn6KRix9q73DBtcF5IEl4XhU1xlXOCiHLB4jZQl258BJmFa9TMnONwknUBrTZK2K4sogxJxk2ftTQ7NH11UQhPcbZSKcIsfZhTcuyY8lgJP4/IBjXwVoTykDBu+6UXMiJZUeTAf1W9ocJrTijOcCVMDXq6+Hkp5qnBUPLwhTO0XWiRBP0IGHv0Cc9uABqQ5tUCZfwMSM17KXxmdOuSnulDBt2iZGN+4pkR7X6XeQ/sP8LGVUFMzDCHH/GQtuS0Hos2lJiIrfcz2errfLWFmc096WHG0IvvZxppozK6YHhgd9lpMimQAKZNU5U9a8NrYx5SZlVFNcIhDtNN9EEZuElCdtrkysHD11ufCxZDs2fKyldnp2+ewVjNUg1XLV/q3dDGFKYXbzmlpW5nT+FWWFGPCeHXemhBB+tmjkJ5/okWmeYUKMCGeD9wMDEh/amZK2Ew6J3bPFftoHdu7MXlyI8HsuMSudqfBNlaigC1OOaoG/dkiV10geOBDVUHOeGZ+CqJ9AEN7qJdaLgNbsRAy2CBR3KpO1YG5xqMs3iwjj2jHW4Ll4DmHekb8/BZoYiQG6Dzd96w4QlUnaaF0ihjZQmBGav9Vh1WxKPVy7q9+aj
 RbUX4xWv
 vswCTpbX7SRcx+ZTcyIsXi3c0MmqW2Igks0zvomFCwPNi4aIvO6SlXhMKHC/JsGLQd2iOq+2XA56GLdvZ+IDICUv5mdjiuNo49P9gGBSD/lWaL9HwteAQGoYJvohoIitVerTPbA6l7PvHHykefQ/WM8Ctm0GEyWTvGoSQEt8QPSkUIGWC0xs5S+648cVm6d4Uf3Ccx+CDxo7F3geaJQIgCSjFIW6z0qqtu6tLTieY5LLlSDU=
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
write the quota file through f2fs_quota_write(), which can dirty quota
file pages after the filesystem reached SB_FREEZE_COMPLETE and violate
the freeze snapshot.

Take sb_start_intwrite() around the writable acquisition in
f2fs_dquot_acquire() before taking quota_sem and dquot->dq_lock, matching
the freeze protection used by other write operations.  Read-only lookups
do not write the quota file and skip the protection.  Also do not mark the
quota file as needing repair when a read-only lookup fails, since such a
lookup cannot modify the quota file.

Fixes: 907f4554e252 ("dquot: move dquot initialization responsibility into the filesystem")
Signed-off-by: Ye Bin <yebin10@huawei.com>
---
 fs/f2fs/super.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/fs/f2fs/super.c b/fs/f2fs/super.c
index f3e2088d8e17..d6b94ecc2daf 100644
--- a/fs/f2fs/super.c
+++ b/fs/f2fs/super.c
@@ -3729,11 +3729,20 @@ static int f2fs_dquot_acquire(struct dquot *dquot, bool readonly)
 	struct f2fs_sb_info *sbi = F2FS_SB(dquot->dq_sb);
 	int ret;
 
+	/*
+	 * Writable open can reach quota acquisition without freeze
+	 * protection.  Take it before quota_sem and dq_lock so writing the
+	 * quota file cannot race with freezing.
+	 */
+	if (!readonly)
+		sb_start_intwrite(dquot->dq_sb);
 	f2fs_down_read(&sbi->quota_sem);
 	ret = dquot_acquire(dquot, readonly);
-	if (ret < 0)
+	if (ret < 0 && !readonly)
 		set_sbi_flag(sbi, SBI_QUOTA_NEED_REPAIR);
 	f2fs_up_read(&sbi->quota_sem);
+	if (!readonly)
+		sb_end_intwrite(dquot->dq_sb);
 	return ret;
 }
 
-- 
2.34.1


