Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6D0F9606A33F
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 07:23:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=ZkMDC7bt
Received: by kanga.kvack.org (Postfix)
	id 65B906B05B0; Wed,  9 Dec 2026 02:23:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5E4CF6B05B1; Wed,  9 Dec 2026 02:23:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4D3BF6B05BC; Wed,  9 Dec 2026 02:23:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 2552D6B05B0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:23:08 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 9ADFF160292
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 07:23:07 +0000 (UTC)
X-FDA: 85523603214.30.1748F37
Received: from outbound.baidu.com (outbound.baidu.com [180.76.5.236])
	by imf09.hostedemail.com (Postfix) with SMTP id 50C9C140003
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 07:22:59 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=temperror ("DNS error when getting key") header.d=baidu.com header.s=selector1 header.b=ZkMDC7bt;
	dmarc=pass (policy=quarantine) header.from=baidu.com;
	spf=pass (imf09.hostedemail.com: domain of "prvs=md17972D7CCB=zhangyili01@baidu.com" designates 180.76.5.236 as permitted sender) smtp.mailfrom="prvs=md17972D7CCB=zhangyili01@baidu.com"
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796800986;
	b=Wch3kyNwDAtZo4TydTgWgllNQAP8zQpu/ToRa8kEp+re3fowpohSwW+9WWa0Y7r6kubuhK
	+aB1vizMiQ9JjArhRBoDCYZpoVofI5pUi6u7KaQfyO4luD3Ckri+v60lsvEfCp5s75E33f
	MSB5uRK6YkyoUzP2bwA7uL1RQeIOiWI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796800986;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=0flEC5V6DLRW3OLqY2FwRpVmWofUKpQ2zzIHcAiILzw=;
	b=HDoVhtdaokDcPbVs95u/ryJPWru9MElIPcI6gfS6KEfwHK8U4ODUFnQSyeQ5XBDNXof/ht
	4eCcwJInIEidEJsMF1XGK4l8HtQCW1fv370wxyy8HYOH4Di0MfMLx39eVTMJQ5fImBJWcd
	o37o53Ie+jp2Oaf3QYXiO8ad913EgvE=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=temperror ("DNS error when getting key") header.d=baidu.com header.s=selector1 header.b=ZkMDC7bt;
	dmarc=pass (policy=quarantine) header.from=baidu.com;
	spf=pass (imf09.hostedemail.com: domain of "prvs=md17972D7CCB=zhangyili01@baidu.com" designates 180.76.5.236 as permitted sender) smtp.mailfrom="prvs=md17972D7CCB=zhangyili01@baidu.com"
X-MD-Sfrom: zhangyili01@baidu.com
X-MD-SrcIP: 172.31.51.15
From: Yili Zhang <zhangyili01@baidu.com>
To: <muchun.song@linux.dev>, <osalvador@suse.de>
CC: <david@kernel.org>, <linux-mm@kvack.org>, <linux-fsdevel@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, Yili Zhang <zhangyili01@baidu.com>
Subject: [PATCH] hugetlbfs: fix symlink creation always failing with -EINVAL
Date: Wed, 9 Dec 2026 15:22:44 +0800
Message-ID: <20261209072244.1614-1-zhangyili01@baidu.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: bjhj-exc10.internal.baidu.com (172.31.3.20) To
 BJKJY-Exc19.internal.baidu.com (172.31.51.15)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=baidu.com;
	s=selector1; t=1796800975;
	bh=0flEC5V6DLRW3OLqY2FwRpVmWofUKpQ2zzIHcAiILzw=;
	h=From:To:CC:Subject:Date:Message-ID:Content-Type;
	b=ZkMDC7btLZcjzJdetizbU8/LtF9HQ+l3W4EiYXMacN1H/2miQ2gwApg/fkevIFfBJ
	 SheYToPwuELaNdcG/P8SloXNUTDv/wi9Jl7bkWXV5vsZlzcSuTD0BotV4Tpv7GBAyF
	 f7JuLx8R9KqQkBX92wcTKNymUVgBsI2MExFR3GbEJfCLvklozvvhu3c1/bLIfP8Tp+
	 MUMJKBkU9MO5gsL07+U8PQoq+6+4gns0ZYo2Wq/vXOu9zXQrQG8rw5YTlo6UxQkXxu
	 0kictCYpHcWpoSa37N1SN1j0Iyq+Mq96mbSLhhUklKjeT5BW/OLvN3tfWbX+7Mgowl
	 HMwCykKd2XWmg==
X-Stat-Signature: 657eo71zjdhjufbf4ir7s6a8dphqfr8p
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 50C9C140003
X-Rspamd-Server: rspam07
X-HE-Tag: 1796800979-159593
X-HE-Meta: U2FsdGVkX1/K66opb2kYPAB/+ntOsmpCzeUGMlgqffwvwtryC0rIbpEgt1uJXZOjAMGr5aZyCF5bilVBNuKsOm/t6bEG5YjXtOgfpP2miNOpUl8CI43QsrVCrTUhZPK0LYNxWzIRjHsPVqZ9JfOanXW3QaSNmU54v5DxZMsFBLv4TuvfxOTzMU6LKodTVDrIMyTjrFZzyV3T/vHovd06k3DGOJ4zrzaDKEhiWOibSmHdDkFBvSexjtWAdiDpb17hqjKA7ToZnQxbHN1crzl5zQzccqSDNCZ5oNuf6dcjhyNZxkUt1mwmE148Xeo9I9akiIVmmNTzB+2JfWyCzM7mHTua04BXZMSV6dGFZiCkPLi1eqxAL6JcAmzRMn7iHzs4dzjWI5V2Z9MS+B2qb4D2WpSs2jx+1sYTc4kp1ofWCofZjtiHuqOkqbjrS21N/SH7hXgyYklAiXcABt3TjpVFyIaLf+Up6m5djtywSehiqXZJg5mZzxHYEXdxxkO2UcBpQfcCKxT5SCLoVsv5knligHJDabGuwfN3+/GKug21l0Cw9i4RIA5OtDKqk7Opxa2HiZP1QMSHIzX5qRtG96WiGfCQ8C6DTdXQvpSNu1hg29dhepUI6nvAniUG7Rt6mjAKZ17ARgglwIXsGrt6p7qUEfFRN07A4tAhruAsoSdlNvdTFS/l/J0ldqfMcwa4rZBj0TID2j5gBd/jb0iQ3DVlbJBo9ZtZkmZtlJMzYn8k9Z3oH5W20/KhAJtRltCxkkFRU2giD48+YF8r49mNQcKDcpx2bbRSeepOKRiYYKslsRm1bZbZ3I4RPi6SujRjfJ95j34xgK/+HZr2gQMFZTIOYbHZftnOPfXqn/7F/a+7+3S+N795g46ml0nadwh8lzREcZSPOEbs4nAmFkfnXgbxEwhnWm7pF4AS9ajRzstX1PVixZiIzp5Q+4w8IkkfHQHQ3i+jZ1JLYcRqPCTXCth
 vxGENAqf
 MDv82lnCf+GC2XE9TL8obrSCy7Zwl/ZPNBBvvr++OnOL9LVPXzH94o+KwtBnCyURgRxg9bTwUFSgKe1x3x6TwFxfKkuSNhh7kAcS2Bh59NJKF59nfGzmUqy5jmFIB7suixEJnF31as+pkOa1SIAvmjqSdr794UQ3g/ykDwVXIF59o1C6fmGotRhMXQQCxv+2SCqWj2BBBQhPPB0WXqm7JhfYUyE8n0BZbkyRe2mF3Y8z1N5wvyVvRGOzW2yrWBKGn2wOuPQXnuH9R5AzdfCAx8nSkBCHnBG6xMcZk+ueX0cOwpHb33YeNJFuXFEk56f5K4kkVrI+jg8rtz6MZA+ayw780NrYzvhw/NrJ4ENVQMU99cu77pCAFtWFvwnLgz8SIAdsjtCfcB8Iu+urQIKhds/lufTe++UXUrEAlpmAyO0ZorI8vpc0m/20kZ60gI+pbnzEtiim+Ddt5U8w=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

hugetlbfs_symlink() stores the target through page_symlink(), which
calls a_ops->write_begin().  hugetlbfs has no write path, so its
write_begin() returns -EINVAL unconditionally, and symlink(2) on
hugetlbfs has never worked.

Store the target in a kmalloc'ed buffer attached to the inode instead,
the way shmem implements fast symlinks.  symlink(2) limits the target
to PATH_MAX bytes, so this is always a small allocation and no
shmem-style folio fallback is needed.  This drops the resv_map
allocation for S_IFLNK inodes as well: a symlink cannot be mapped,
faulted, or truncated, so it has no use for a reservation.

Signed-off-by: Yili Zhang <zhangyili01@baidu.com>
---
 fs/hugetlbfs/inode.c | 37 ++++++++++++++++++++++---------------
 1 file changed, 22 insertions(+), 15 deletions(-)

diff --git a/fs/hugetlbfs/inode.c b/fs/hugetlbfs/inode.c
index f83c85caf874..2dc5b62c1b52 100644
--- a/fs/hugetlbfs/inode.c
+++ b/fs/hugetlbfs/inode.c
@@ -608,7 +608,7 @@ static void hugetlbfs_evict_inode(struct inode *inode)
 	remove_inode_hugepages(inode, 0, LLONG_MAX);
 
 	resv_map = HUGETLBFS_I(inode)->resv_map;
-	/* Only regular and link inodes have associated reserve maps */
+	/* Only regular inodes have associated reserve maps */
 	if (resv_map)
 		resv_map_release(&resv_map->refs);
 	clear_inode(inode);
@@ -922,7 +922,7 @@ static struct inode *hugetlbfs_get_inode(struct super_block *sb,
 	 * Reserve maps are only needed for inodes that can have associated
 	 * page allocations.
 	 */
-	if (S_ISREG(mode) || S_ISLNK(mode)) {
+	if (S_ISREG(mode)) {
 		resv_map = resv_map_alloc();
 		if (!resv_map)
 			return NULL;
@@ -957,8 +957,7 @@ static struct inode *hugetlbfs_get_inode(struct super_block *sb,
 			inc_nlink(inode);
 			break;
 		case S_IFLNK:
-			inode->i_op = &page_symlink_inode_operations;
-			inode_nohighmem(inode);
+			inode->i_op = &simple_symlink_inode_operations;
 			break;
 		}
 		lockdep_annotate_inode_mutex_key(inode);
@@ -1022,22 +1021,28 @@ static int hugetlbfs_symlink(const struct mnt_idmap *idmap,
 			     struct inode *dir, struct dentry *dentry,
 			     const char *symname)
 {
-	const umode_t mode = S_IFLNK|S_IRWXUGO;
 	struct inode *inode;
-	int error = -ENOSPC;
+	char *link;
+	int len;
 
-	inode = hugetlbfs_get_inode(dir->i_sb, idmap, dir, mode, 0);
-	if (inode) {
-		int l = strlen(symname)+1;
-		error = page_symlink(inode, symname, l);
-		if (!error)
-			d_make_persistent(dentry, inode);
-		else
-			iput(inode);
+	inode = hugetlbfs_get_inode(dir->i_sb, idmap, dir, S_IFLNK | 0777, 0);
+	if (!inode)
+		return -ENOSPC;
+
+	len = strlen(symname) + 1;
+	link = kmemdup(symname, len, GFP_KERNEL);
+	if (!link) {
+		iput(inode);
+		return -ENOMEM;
 	}
+
+	inode->i_size = len - 1;
+	inode_set_cached_link(inode, link, len - 1);
+	d_make_persistent(dentry, inode);
+
 	inode_set_mtime_to_ts(dir, inode_set_ctime_current(dir));
 
-	return error;
+	return 0;
 }
 
 #ifdef CONFIG_MIGRATION
@@ -1199,6 +1204,8 @@ static struct inode *hugetlbfs_alloc_inode(struct super_block *sb)
 
 static void hugetlbfs_free_inode(struct inode *inode)
 {
+	if (S_ISLNK(inode->i_mode))
+		kfree(inode->i_link);
 	kmem_cache_free(hugetlbfs_inode_cachep, HUGETLBFS_I(inode));
 }
 
-- 
2.27.0


