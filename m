Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6C183606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 11:57:25 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 88CD96B05B7; Wed, 23 Dec 2026 06:56:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7E6116B05BB; Wed, 23 Dec 2026 06:56:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4FB4E6B05BF; Wed, 23 Dec 2026 06:56:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9339A6B05B7
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 06:56:47 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id D0DC1140713
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 11:56:46 +0000 (UTC)
X-FDA: 85575096012.23.CDAF014
Received: from dggmsgout11.his.huawei.com (dggmsgout11.his.huawei.com [124.71.93.99])
	by imf11.hostedemail.com (Postfix) with ESMTP id 2F61B4000D
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 11:56:44 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=none;
	spf=pass (imf11.hostedemail.com: domain of yebin@huaweicloud.com designates 124.71.93.99 as permitted sender) smtp.mailfrom=yebin@huaweicloud.com;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798027005;
	b=V40gT87bc/mzm6E3LXpoQJ+b+PcySg7NGuQo4TBtWgQmRNI3OQboXg9IFz9wH23IIEP4O3
	ukPyllP+ukc7wQdUkmEvw+N1Ctb+Bc8I7NT+BjuY49KlNh/IPMMTdmS1DZMXbJVLGKFvpI
	Q5OV2bEDSPBBcqhj5+j2u630cIaoa9Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798027005;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references; bh=BN6HUK7VB0q5IZUCPcqC7Iod6r84sNpsm0iu025/Kms=;
	b=bI4FE1eSCl9UniMoNUbq4AWOn9HKVP4QkCVgXUcOhDml4RmkDo+VYuHNYcad+paeh8ARyd
	HFqx9K5cbW2JNuajQYwBd04Pvj7aeMlJp2QaK05yO5FWPIccJBgXUgKc1VZ4qIXPxei5+7
	AHYuoAkaYsnHiXdVqpPy+uLsdNWtyXI=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=none;
	spf=pass (imf11.hostedemail.com: domain of yebin@huaweicloud.com designates 124.71.93.99 as permitted sender) smtp.mailfrom=yebin@huaweicloud.com;
	dmarc=none
Received: from mail.maildlp.com (unknown [172.19.163.198])
	by dggmsgout11.his.huawei.com (SkyGuard) with ESMTP id 4jvVnC02wkz1c1QD
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 19:55:43 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id 953F540574
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 19:56:38 +0800 (CST)
Received: from huaweicloud.com (unknown [10.50.87.132])
	by APP1 (Coremail) with UTF8SMTPSA id cCh0CgDnzpX2titrxW_TCA--.10773S4;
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
Subject: [PATCH v4 00/12] quota: fix dquot lookup and acquisition against freezing
Date: Wed, 23 Dec 2026 19:56:24 +0800
Message-Id: <20261223115636.275396-1-yebin@huaweicloud.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:cCh0CgDnzpX2titrxW_TCA--.10773S4
X-Coremail-Antispam: 1UD129KBjvJXoWxXF1UZF4rGFWUKF4kGrWktFb_yoW5KF1fpF
	ZxC3W3Ja48Jryxur4fJa1fAw1rXF48ua47Jr97CryUXFyDXF1rtFyIy3WFqry8ZrZxtwn8
	WF47t3s3Wr47ArJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvYb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4
	vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xIIjxv20xvEc7Cj
	xVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxV
	AFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2
	j2WlYx0E2Ix0cI8IcVAFwI0_JrI_JrylYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7x
	kEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwACI402YVCY1x02628vn2kIc2xKxwCY1x0262kK
	e7AKxVW8ZVWrXwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c
	02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_GFv_
	WrylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7
	CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v2
	6r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07
	j7l19UUUUU=
X-CM-SenderInfo: p1hex046kxt4xhlfz01xgou0bp/
X-Stat-Signature: kt4rj5675tntnkdhs6edrur1nx1bs1jm
X-Rspam-User:
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 2F61B4000D
X-Rspamd-Server: rspam01
X-HE-Tag: 1798027004-422865
X-HE-Meta: U2FsdGVkX1+6Wmc5VINeVFDUXaP4rru9xFlv/zp3WamfVN0tgH960wBBhrPL4xwyVQykj5KphhstXMHJFkqxfEpylvJEsGajL1xHrYnP0+W9C/OmhlIrJv6gZ+2c/2raCQe8Gby/PIGIneA1Pedt4JS8WupucL9omU8ms4tAbXdnNHwroNwc1Ns4QlX5RhHnlYITXFm0QMaj5Rx8yOj2uclpujwiEw7dSZeNbrcqtV0v6THtIIW+ijPm67RNzWw5ZCvUtWv4T2tcwFh+s0BNZhtStvcmMnfKEcmE/ZviQuosXfZUmKgIxHrbN2rgUVoahDvLY3jQvNzMuyTQtz3IUvhihnl+axebLNdO+nrP6FsGtwCHRvJIxMAenpuoAZtgkZUDtITnKj/bPu488Qot6YZO00pOEzzerotX31UjVL8OBGS6GmjBaJWvzK9aMo2C/2yk40JNI3YIi5gcmtTRWYLwUrbOUhBwG7a7YP/ONqlPHkD8vhcfM5nzjTcASBokmAKUJlG1EeEEv0aWO4XaXcaNy1kD6qTX2V/fRuXkrUlYS0a/CU5iZtRrCAacGU+1NmpeZf4IBSt1RdlKPY/3qxnnbACQfGEVJGW0yj+CrxWmvlrId+1vfKQk0QNwETs1qoczrFN/4lMdWA8883/BOX6XExor3zuBZXJBmD8ckKwFBoP6/GzSpYHca+5e85PsMjFkoZTcsoEaID80+H9OcaVKbHbDz7tSG0U49l4i9YTDp6Z6CbT/Z2UnrYn4oecKAfq+DkbNzFw4sRrqWD+3pPlSiwOPuL+PXv+gI0myCbhjaCCwy9WD0sbTsJDpJbTedHXPwJnrHmrBEPCWQC7STmw5DYgawdgUZm3/z+5swpxBOPv8fEYXsD17tYuVa5xHLsykIq5tpGdPbUW5Sd1S7RWb5e/MDfziBxf/aZNorIWR1MDiJRHjo85sps6Md11pYHsmIW824VzbYJ/f7B/
 r52P71Nw
 gaxzEsnctm639nnvmBra0qcvhGE9a/+xf54n6MYJMiSNWjiDMVLeH3bbJ8G6q0nanLeEThULm51nnv9/bWXUbIsJFYoFDdbJQoSiGvb6Oj4PtdI4u05RUZAWYNG5L4IuCSMOn9rbLGYleNKtfBqS7M69RRx75SRuQFsT8kUjsY8eL2uipNKtETshF/vetr+/KA1Lg83bMSmnGxea8Pi3VEXZsH+K3bFd2CnCRI3/sXvT39AQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ye Bin <yebin10@huawei.com>

This series fixes deadlocks, freeze-snapshot violations and concurrent
dq_dqb initialization races in quota paths that write to the filesystem
while holding s_umount for reading or while the filesystem is frozen.

Patch 1 adds a read-only flag to ->acquire_dquot() and dqget_readonly()
so a dquot can be read without instantiating it on disk.  Patch 2 updates
shmem to report the mount default limits without inserting an rb-tree entry
for read-only lookups.  Patches 3-4 use dqget_readonly() in
ext4_statfs_project() and f2fs_statfs_project(), which can be reached from
ustat(2) with s_umount held for reading.  Patch 7 implements the OCFS2
read-only lookup path and patch 10 uses read-only lookups for quota queries
so all Q_GET* and Q_XGET* commands are truly read-only.  Patch 6 serializes
dq_dqb initialization in qtree_read_dquot(), a race exposed by inactive
read-only dquots.

Patches 5, 8, 9 and 12 protect writable dquot acquisition with
sb_start_intwrite() in f2fs, jfs, ext2 and ext4, since dquot_initialize()
from a writable open is not covered by freeze protection.  Read-only
lookups return before taking it, avoiding a deadlock with thaw_super().
Patch 11 classifies Q_SYNC as a write command and skips frozen superblocks
in quota_sync_all() to prevent a similar freeze deadlock.

Changes in v4:
- Rework read-only dquot lookup to pass a read-only flag to
  ->acquire_dquot(), replacing the format ->read_dqblk() path and
  dqget_cached() helper; build dqget_readonly() on __dqget() and implement
  the OCFS2 read-only path in ocfs2_acquire_dquot().
- Keep Q_GETQUOTA/Q_GETNEXTQUOTA/Q_XGETQUOTA/Q_XGETNEXTQUOTA read-only and
  serve them via read-only lookup instead of forbidding Q_XGETQUOTA and
  Q_XGETNEXTQUOTA on frozen filesystems.
- Add freeze protection for f2fs, jfs and ext2 dquot acquisition.
- Serialize dq_dqb initialization in qtree_read_dquot() and wait for thaw
  for Q_SYNC.

Changes in v3:
- Rework the quota patch to simply forbid Q_XGETQUOTA/Q_XGETNEXTQUOTA on
  a frozen filesystem like Q_GETQUOTA/Q_GETNEXTQUOTA, as suggested by
  Jan Kara, instead of only waiting for the filesystem to thaw.
- Document in the ext4 patch that it depends on the preceding quota
  patch.

Signed-off-by: Ye Bin <yebin10@huawei.com>

Ye Bin (12):
  quota: pass read-only flag to ->acquire_dquot()
  shmem: support read-only dquot lookup
  ext4: use read-only dquot lookup in ext4_statfs_project()
  f2fs: use read-only dquot lookup in f2fs_statfs_project()
  f2fs: protect dquot acquisition against freezing
  quota: serialize dq_dqb initialization in qtree_read_dquot()
  ocfs2: support read-only dquot lookup in ->acquire_dquot()
  jfs: protect dquot acquisition against freezing
  ext2: protect dquot acquisition against freezing
  quota: use read-only dquot lookup for quota queries
  quota: wait for thaw for Q_SYNC
  ext4: protect ext4_acquire_dquot against freezing

 fs/ext2/super.c          | 31 ++++++++++++++++++-
 fs/ext4/super.c          | 39 ++++++++++++++++++++----
 fs/f2fs/super.c          | 22 +++++++++++---
 fs/jfs/super.c           | 35 +++++++++++++++++++++-
 fs/ocfs2/quota_global.c  | 33 +++++++++++++++++++--
 fs/quota/dquot.c         | 57 ++++++++++++++++++++++++++++++-----
 fs/quota/quota.c         | 16 +++++++---
 fs/quota/quota_tree.c    |  4 +++
 include/linux/quota.h    |  2 +-
 include/linux/quotaops.h |  3 +-
 mm/shmem_quota.c         | 64 +++++++++++++++++++++++++---------------
 11 files changed, 256 insertions(+), 50 deletions(-)

-- 
2.34.1


