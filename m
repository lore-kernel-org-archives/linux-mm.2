Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 18700606A33A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 11:56:57 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id CCC3C6B05B8; Wed, 23 Dec 2026 06:56:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C7DC66B05B9; Wed, 23 Dec 2026 06:56:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B63266B05B9; Wed, 23 Dec 2026 06:56:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 9235F6B05B5
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 06:56:47 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 15C6EA06FA
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 11:56:47 +0000 (UTC)
X-FDA: 85575096054.09.1215A97
Received: from dggmsgout13.his.huawei.com (dggmsgout13.his.huawei.com [124.71.94.104])
	by imf11.hostedemail.com (Postfix) with ESMTP id 9BB124000F
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 11:56:42 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=none;
	spf=pass (imf11.hostedemail.com: domain of yebin@huaweicloud.com designates 124.71.94.104 as permitted sender) smtp.mailfrom=yebin@huaweicloud.com;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798027005;
	b=uSbDQ6iduHi/Bh19t5eVFQOV7I93iKSBMJJtZerOVcKGquGMPqPQ4q+jKgKnMU2K2SHjka
	C23ISlJiwTECUJfYdpTEtkZBZezU+UEOl93bdOo7/KsZ6aPc9VOvYCo3vELI0n7J/oiIYx
	tnSSvlaFD+bVkSUmGd9xc0f9wn31HjI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798027005;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=7ZGBPD4iRKWNz+I+4R0yxFLnfdAMt/ikqdfPJyPsTRA=;
	b=53DVzlp+T9y0bwIhoeDf+u93jn7TcNhcyYzZpfZtmCd0SJWgBoo803SpjVpSBqwf6PkARI
	GwEz6Jp06v/3v13uufm0ilVz9FPci4q7O2c3ulk0s49U6GaPaqeO15BXyZn68UNorflnnJ
	ITpw77ighz79dzYgjLOKfFXtnlRUmko=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=none;
	spf=pass (imf11.hostedemail.com: domain of yebin@huaweicloud.com designates 124.71.94.104 as permitted sender) smtp.mailfrom=yebin@huaweicloud.com;
	dmarc=none
Received: from mail.maildlp.com (unknown [172.19.163.177])
	by dggmsgout13.his.huawei.com (SkyGuard) with ESMTP id 4jvVnF0kWxz1rrjF
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 19:55:45 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id DF21E409FE
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 19:56:38 +0800 (CST)
Received: from huaweicloud.com (unknown [10.50.87.132])
	by APP1 (Coremail) with UTF8SMTPSA id cCh0CgDnzpX2titrxW_TCA--.10773S7;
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
Subject: [PATCH v4 03/12] ext4: use read-only dquot lookup in ext4_statfs_project()
Date: Wed, 23 Dec 2026 19:56:27 +0800
Message-Id: <20261223115636.275396-4-yebin@huaweicloud.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223115636.275396-1-yebin@huaweicloud.com>
References: <20261223115636.275396-1-yebin@huaweicloud.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:cCh0CgDnzpX2titrxW_TCA--.10773S7
X-Coremail-Antispam: 1UD129KBjvJXoW7ur4ruw1rtw18Zw17Zr4UCFg_yoW8GF1Dp3
	ykCF4fGF95ur1xuw4xGan7XryDKw4xWF9rWrWF9w18XFy7X34furyUta4YvFW8XrWfWrnY
	qF4UtryYy3yfK3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUP2b4IE77IF4wAFF20E14v26rWj6s0DM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI8067AKxVWUWw
	A2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28CjxkF64kEwVA0rcxS
	w2x7M28EF7xvwVC0I7IYx2IY67AKxVW8JVW5JwA2z4x0Y4vE2Ix0cI8IcVCY1x0267AKxV
	W8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv6xkF7I0E14v2
	6rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMc
	Ij6xIIjxv20xvE14v26r106r15McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_
	Jr0_Gr1lF7xvr2IYc2Ij64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7CjxVAaw2AFwI
	0_GFv_Wryl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG
	67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r4a6rW5MI
	IYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E
	14v26F4j6r4UJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr
	0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU8Ru
	WJUUUUU==
X-CM-SenderInfo: p1hex046kxt4xhlfz01xgou0bp/
X-Rspam-User:
X-Rspamd-Queue-Id: 9BB124000F
X-Rspamd-Server: rspam03
X-Stat-Signature: etx9b56qhf67w947p8hwgytiznqnz4jn
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798027002-214385
X-HE-Meta: U2FsdGVkX19ehD5+newwjpm4LPZGIJFEtGCoRyGWwbp68w9Jbae/HqL8NEZ2VCWxXoezZxzryg7qM7J+ZCtjTCYID5lOnPUXjrB9KZk7VMtipbqYRTy3/zOApPMit9JdP4+Qqu4GV77Pz9Lrw9rSAh2Bo68a3P1T9ufKMG+VRokO6nIppJ9f671+hLGaolOnLz5RRgSDESbhnFupqOSkE28nvhYAgeWBV8di1oYhYJGAvqUQDM8MYeCo52eV1YxN8J/1xtbF8yd7Zz3YGXRdM51+dc4ejQKuUidu/cXMnfIlNVZZ7mIulvw/9TQBfdwVVbqP5TsmiUmVuFe3qAq7vemeOV3Ja9GZMQnNqwJzcO2SWqcqbkWObvznrZkZ3yE0olQ7HzzNJKraUlW9+zfcLEyJ7i4CuIWbnZhjPljIyOpPxbL2BM25x0Oaf5+yqHQ+BU4U0D9TmXjTI+7VmfXbhESbExfipw09t/KTU9YnRq1cWLT8xuyxwn3Om+c5gOuej5ghun1jkiCVsvc0fpGU8eW82gY7rmU7ngifb/A5+sQpJaod1LFFeNhcD8DB23lKHQdwUdiTKb7emHQRI99bhsfO7mx1hO3avV8YBE0Rzyouf/LHLAtg5924iKt1BylyU0eAr+ylJ93kwXI2NdZt8bCqm3m3LHJDXvfxXbU0Fycq2J3PLCQSqdcxi4LsdY/MlHg6zFqwiZeQBk7UyI+GdpGsNa/R+Ohr8hJOIndoJrIRf2w7Ca2Wn6v/ibGo0n37707mhNdnD5drMMq8ztnY7+qhY5Un8JFp51RaZrX+iJXI0gB0s0fRLzRd3A8I6zbdzKw+xlDXu1/JOPXjZads/0URGh9zQlMpNcztxOveFZeBsdL7ov7Ca4P/shEMnqS+NYCeUEKhc6QpfY8VTwZPVLO9vAoAXiRSe4EiCMXEuZRNwRCUgmI3MhY1vz6ysT6HXl5gr/GAvJR08tKcnpQ
 k1pmdDIw
 hEgQHPjSuyH+en00UzTCD03bkFZcK6IFWjnNgIFhw3GfB7fyyLBh5xCoPVjLsXQsROXp7byMEuVycnFVEiXg7OVKq324/2N3p5AdQeIfeGqAzLVF688eGQJfUDb5r/hvudhFysq55YDxoATI+IKeGS/869Yy21ldy4JRmdSdScX3pm02m/Rs/j1NL8Q6ZuN7eEw1NzbwewVMUChzob0xHIP+72Ifx0RCOyMHFuglzvB9LbDUpZdniPsXkp595cQRDgnu0oK2j1bRM/B2mNUi52v1E87MXtgxKCZ8H
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ye Bin <yebin10@huawei.com>

ext4_statfs() can be reached from ustat(2), which holds s_umount for
reading.  Instantiating a not-yet-cached project dquot through
ext4_statfs_project() starts a transaction and deadlocks with
thaw_super(), which needs s_umount for writing.

Make statfs a truly read-only operation: use dqget_readonly(), which reads
the dquot from the quota file but never instantiates it on disk.  This
removes the deadlock; the reported limits come either from the quota file
or from an already active cached dquot, so the result may still reflect
in-memory changes of an active dquot.

Signed-off-by: Ye Bin <yebin10@huawei.com>
---
 fs/ext4/super.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/fs/ext4/super.c b/fs/ext4/super.c
index 8f2046ba1514..e639e51e28df 100644
--- a/fs/ext4/super.c
+++ b/fs/ext4/super.c
@@ -7063,7 +7063,12 @@ static int ext4_statfs_project(struct super_block *sb,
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


