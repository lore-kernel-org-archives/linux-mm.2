Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0848F606A336
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 11:48:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aX5fmf8L
Received: by kanga.kvack.org (Postfix)
	id 1ECF06B05B2; Mon, 21 Dec 2026 06:48:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1C3F26B05B3; Mon, 21 Dec 2026 06:48:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0DAE86B05B4; Mon, 21 Dec 2026 06:48:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D5CBA6B05B2
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 06:48:51 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 6BB3681499
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 11:48:50 +0000 (UTC)
X-FDA: 85567818420.09.2A8A33F
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	by imf03.hostedemail.com (Postfix) with ESMTP id AFC8720006
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 11:48:48 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=aX5fmf8L;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf03.hostedemail.com: domain of studyjinhuang@gmail.com designates 74.125.82.178 as permitted sender) smtp.mailfrom=studyjinhuang@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797853728;
	b=luDrv1vUC3ZIy9fIjwMjZ12nCRbUrUeENsNHy2vAvnFStrYCb/2zcTxSu6K8sNXLb0GNxS
	mZxDzSN0qjUSZUyu7TnwsJykmOCAeoHkfpk1B2WYVkTUreDGqTbc9SIXyyUzC15YfUsxir
	GBsZF+2GVxPdIG02qfHWS/AZA55gd1g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797853728;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=6eCAiCIx+t5U4cQGMAT5q/0ovB8acnZ848p2mpCeLwQ=;
	b=otwC2TM6bjOuSklVIzQtuaV89OULbT9qa4pg+qtCKyt0F7ZtzBT0pGXDGypyLGYNSLRQkG
	3ChdXW7TBxF2xcbBWvNhxi0lrFsWH5yQRX0w8ROo7FKqUfG2kIHFenLYRU4jqGnuLU1h1B
	e76pnXpte9RDLDQjUAbb3PCC41h7KNY=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=aX5fmf8L;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf03.hostedemail.com: domain of studyjinhuang@gmail.com designates 74.125.82.178 as permitted sender) smtp.mailfrom=studyjinhuang@gmail.com
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38ab58f2d41so2530133eec.0
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 03:48:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797853727; x=1798458527; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6eCAiCIx+t5U4cQGMAT5q/0ovB8acnZ848p2mpCeLwQ=;
        b=aX5fmf8LhZTz5b6PJ8g7UlmRh3T9YDMp11kGwMmkxyoUen+6kn1CBmR2h3NN6sN4RB
         5gTxauDBfTgm9G41Oa3UzRq3Ke+xyHyKQV5whx3utfNo9YcQGGnqnDAA9XzkwY6Mxn1I
         h9LfmoWHsmXlFCvdhIeZOFq2ttVJxz/fL/cpTL+vLmnc5gy+uUVZs0j3JIqXKrPEO7az
         h4ag6uAub/mE7obzEOU80zVEKEXkAZnQsNyK4H7Wltu74c6IAghroOxQZEwqpDePZjWZ
         CqUrzxx/MHnk2d7t2MR2AiZuld5Gy/g+NY3lxPuefokrb9lE5t2TzdENtBmBvpgEu2eg
         6g/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797853727; x=1798458527;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6eCAiCIx+t5U4cQGMAT5q/0ovB8acnZ848p2mpCeLwQ=;
        b=fgL7FtfI1R1pZezt4tyR+TNI+dbbTC2oNq6IV8xu/nN60TJQoM6vU0GuuzBNzstu7p
         oFbh+UjaNFv1NPancQlbnmBCFIiwhA2B/ncRWWSNQSQYCWzUT0QKLaJFdncuUscB2H/I
         ny2j7yYHhhFPGvZM3jGz+EmdPYXhykzEWkoFoA7xYPVGTo4t7nV2aOw8H1wlH4bH1LtH
         LUIjVGwW9+TdGwhZXJm6scbW1/+w02WQDr1TP1eqqRZt2ufGdmfN/WItNSHMKl6aXG5O
         /ytospFFGCDcF8jKcM7LBoHPTKIUd1xsR27cOhaBZNqLwVbIModTPPbad32N4+6wmwb2
         bkQw==
X-Forwarded-Encrypted: i=1; AL+hErH0h8RA8Oe3Hy8m0XHi6RcNWLSSHSqM8RtOYffdAyUBGqvO9BV3vh6xjyO+yG/OGqo9ZtEFxoAXKg==@kvack.org
X-Gm-Message-State: AB4q+uHs75EYFNIq94k+D/mB4C5qgx76u3kD1kLmTOhSCF713S2BYsM9
	tyUmogyCw8Rs/YmWxMxMO5WYzZ3WVZ+/jqG2qA28V2X8TbhloyWnilw4
X-Gm-Gg: AZFdTZcmLqAYFxNyTES/rnqd7eKLcWVGKPO6cwnWu4vQy+9lbDQIWC9ASKRslSPAeeI
	ofB+iJlLYoKducYKsGnWBoAzaVwQWl4DaDOwadSencRZcAtdm7fU2P3FAXWQ/9jDthFEqqZw7DS
	f9QJhObacpENWUtZ2oz3Z+euT4CcYk8CeYyPlFqLAlZicsMIwB9qDnXUF1IIINNuUFuO/8g2deT
	Z84WQVmnjjYWJENyDsUqUXiLXoEeFuS0n+nZbxYdioLDq4xVaA3CM6b2tdvu6aT7qPcUna8GApC
	TC1/PIfAvOchVgmNWlTn9Qe/XCKf1VvPl/+7zJIISAivdrmkQXWFZdJQHmGFEbRaBvDTEYZU31j
	ME+21sJ/CWp1RFo+BQv6idUnq4YliYRZyZ7lqyTQlbxu0ucrX0ANbKtyX0UCD9t3YcQWdohKy0c
	jCLkSeR+iB04XCNAWZgI+EG37+Fda0jIZgIro3d0EAKfS66mtl4EptZavuTRuzoWWp/kmPby8AM
	E9bbujcgCXDyaVE8gwYlRiHSHGZ+z/6V8LHXdedz64Fj8HxXTRXSWNDIQX2N6AFdR4DKp20Xqp7
	fU7aTNkKNB/1+4yu8k4FHtRTpVEHDdPQZ6G+5EcKzuSJJinLhV/3zX7JA1fGqx4QBA==
X-Received: by 2002:a05:693c:2d88:b0:386:cffd:bda6 with SMTP id 5a478bee46e88-38a9a346013mr10833462eec.5.1797853727292;
        Mon, 21 Dec 2026 03:48:47 -0800 (PST)
Received: from jin-INTEL.cs.utah.edu ([155.98.68.8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm30123059eec.24.2026.12.21.03.48.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:48:46 -0800 (PST)
From: Jin Huang <studyjinhuang@gmail.com>
To: akpm@linux-foundation.org,
	muchun.song@linux.dev,
	osalvador@kernel.org
Cc: david@kernel.org,
	hongfu.li@linux.dev,
	linux-mm@kvack.org,
	Jin Huang <studyjinhuang@gmail.com>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH] hugetlbfs: fix fallocate() not dropping setuid or updating mtime
Date: Mon, 21 Dec 2026 04:47:50 -0700
Message-ID: <20261221114750.102995-1-studyjinhuang@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: AFC8720006
X-Stat-Signature: stny4uctdw95had7kqtfcj441qahaood
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797853728-57894
X-HE-Meta: U2FsdGVkX18NZCd4Dovzss5Ij65Lj7WPBVI7WXiJ25XnQFuN/22JmIwXeRAX2oMvZxLUswIGbhzKWxeILzgOq+8vVf0ieLF5DxR3q7xFFW3uxW0GiDY6sEoggYE04/rQg7q3y//Jk8kfHul6k+eGAFatXEh2l4UDD4clAn702daXqLAK68mUChH/xrHxzf0Hb4a1hLJGJ6aRCmls+ejbXiksXduEFzxH+HqOl73fV1/JIpdiMKib+oyU17kqB1sAYYKxexN04ZzGZhBqdS/LkwzdEvmOuuIpR3MQN7kDyCGRcCAl4EO/AzrxZlV3qQoVtkxxVgWoTXx44twiEgCnr1B44hRWCp+Eb1PQ4CbNHA1R4PIgHFqVUN6deTs8j1TiDf+CZhAPSYgCgKRCVZG+M+GYPtb2yDbmO6NBYm3k7Yzv0xYLYIufe1cw8VrbbKBeUJ0dJ0KfRYWmn88+ZZUhFofRyt8ZkywEoA1L/lndVN/KrLMvhzBo7D7D3du6rnTGR0mW6xw4+5I0o7n8xJD8gcGrfuO0Za+QC0Pyu71h2MblsUcByfPxIQ4CQYu8IQakF4UWQ0PCuQkArokJWbDSfqGumiXkjbFTYK+eI87gUY5zN/jtjC/K+Ny8hL52/jNBd+PN6ExjXSE1NZT4ep8zgek3U3kR8SfJzFdsopu1GhIUTUlJ9T0iccgzYpLque2OJXDBgqBQu12nWtmmUtaRxSVrz8RX44fDYCHUkD1B2LVe6T6AOe1SyiJwKwy7jfdgkvZ2g035d5ZE/6oEKMG44dYKZoGjWmZ0S9xy38xjjmk6lhh1QvLzdQCtPvINaknnof7ACncMEl0oy2R1l5kzh5vEAVTP25MX1M+Y8beF7bciMsVK80Mp83c4grJfJpwME5aJ1CDtxTes05d+QCPH1yuydX1ss7XMJ6Hw0K3nWNTE76zHWaNF62D07skXMhhmf64R6VzpSQ2QycNfhY9
 p0bS8zFx
 BdgqfDuLn1J5cdTshMzqxkpgnjvHCOM8UdrSJbAYMxP8eSXU8nrCtGQD999pjKDMk4NeXTeufyYYhtY+jkTukNeRBix8JeuxnxPG2vm6/0l5Li/5FC638MUqcj1TQukuT/Du7Fr+oZPg9csxScr8lfRgw1gf5ue6CV8TR3eNgYXUkhBOIrbG8U7zlWLL6j/qI8Rw1V7wLkRGbCeJjivkuQce/oHZLotuNe6D4pd3XqvqOJqFDyOZ0B7o65XTNxHhuhkOetMjQZu0UfJ/umAXht2ODa+SV+jxhOfuXtP+eTfZEs1oP4T6PlhADynTYv3OqoNfjRKWiDIzwwympNwuTXCFHqHw7xp8q2o5fE72lflG+YjPyCZyZyy81qAkS+Q+LY/fcIEgRHh746LF0C4IQPOGOMHNnaVogC/kV4MR2oNjLHioUriMPipX1HLShX+4YolgXX2yirLOXO3NhQVmVMJWXRnx3DCD+HkhKkPp/oysOWZ0LA/QR6rXR7TllP6jkNlgHkVMWHOfTF0qPjR8u7jJNMvd/7Fya7keRg1s2dWzdqUBrLL29ialTWi+47LAJMwzGB0CZ8hEOT7AXB6H6h5JgAGE4GiruA/HvyfDddni+7+oC/FVfIQQesoEsF6dvW/20EFKip6DlMv8Af9+kLiKG5CsrDPpf7dCr0BKuA/qmGo/Ds1a7UGcuHbG4HkXi8IQ3x4fLZSrLe8U=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

fallocate() can change the contents of a file, by punching a hole or by
extending it. Like write(), it should therefore drop the setuid and
setgid bits if the caller lacks CAP_FSETID, and update mtime and ctime.
The VFS leaves that to ->fallocate(), but hugetlbfs never drops the
bits, updates only ctime when preallocating, and updates neither
timestamp when punching a hole.

Call file_modified() in both cases, as other filesystems do. Call it
before changing the file, so that the operation fails without side
effects if the bits cannot be dropped. This also drops the bits and
updates the timestamps if a preallocation fails halfway, which is
correct because hugetlbfs keeps the huge pages it allocated up to that
point.

The impact is low: a user with read and write access to the file can
also change it through a shared mapping, which does not drop the bits
either.

Fixes: 70c3547e36f5 ("hugetlbfs: add hugetlbfs_fallocate()")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-b239631f-47a7-4b7b-9062-1750cf879088
Signed-off-by: Jin Huang <studyjinhuang@gmail.com>
---

Based on mm-stable, because several hugetlbfs fixes queued there change
both functions. Applies unchanged to mm-unstable, mm-new and
next-20261218. On current mainline only the context of the hole punch
hunk differs; I can send that version if needed.

Commit a65c9cc06ac8 ("hugetlbfs: don't update i_size and ctime when
fallocate() is interrupted") stopped an interrupted fallocate() from
updating ctime. With this patch it updates ctime and mtime, for the
reason given above. i_size is still left alone.

No Cc: stable because the impact is low. Precedents differ: the same
change to tmpfs, commit 15f242bb65b8 ("mm/shmem: tmpfs fallocate use
file_modified()"), did not have it, those to ext4 and fuse did.

Tested on x86_64 in a VM with KASAN, lockdep and DEBUG_ATOMIC_SLEEP:
- An unprivileged user punches holes in, and preallocates, a 06777 file
  owned by root. Before, the bits and mtime stayed the same. Now
  hugetlbfs does the same as tmpfs and ext4.
- If the bits cannot be dropped, because the file was opened through an
  idmapped mount that does not map its owner, fallocate() now fails with
  -EOVERFLOW and leaves the data alone. Before, it zeroed the data.
- No problems with sealed memfds, RLIMIT_FSIZE, callers that have
  CAP_FSETID, MADV_REMOVE on files and SysV segments, or 30 s of
  concurrent fallocate(), MADV_REMOVE, truncate and chmod on one file.
- The hugetlb mm selftests and the memfd hugetlbfs tests pass.
I can share the reproducer.

Tool use: Sashiko found the bug. The analysis, the fix, this changelog
and the tests were done with an AI coding assistant (Claude Opus 5.5 in
Claude Code).

 fs/hugetlbfs/inode.c | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/fs/hugetlbfs/inode.c b/fs/hugetlbfs/inode.c
index 1c61fe65e121..e95f1a377611 100644
--- a/fs/hugetlbfs/inode.c
+++ b/fs/hugetlbfs/inode.c
@@ -662,13 +662,15 @@ static void hugetlbfs_zero_partial_page(struct hstate *h,
 	folio_put(folio);
 }
 
-static long hugetlbfs_punch_hole(struct inode *inode, loff_t offset, loff_t len)
+static long hugetlbfs_punch_hole(struct file *file, loff_t offset, loff_t len)
 {
+	struct inode *inode = file_inode(file);
 	struct hugetlbfs_inode_info *info = HUGETLBFS_I(inode);
 	struct address_space *mapping = inode->i_mapping;
 	struct hstate *h = hstate_inode(inode);
 	loff_t hpage_size = huge_page_size(h);
 	loff_t hole_start, hole_end;
+	int error;
 
 	/*
 	 * hole_start and hole_end indicate the full pages within the hole.
@@ -688,6 +690,12 @@ static long hugetlbfs_punch_hole(struct inode *inode, loff_t offset, loff_t len)
 		return -EPERM;
 	}
 
+	error = file_modified(file);
+	if (error) {
+		inode_unlock(inode);
+		return error;
+	}
+
 	/* If range starts before first full page, zero partial page. */
 	if (offset < hole_start)
 		hugetlbfs_zero_partial_page(h, mapping,
@@ -735,7 +743,7 @@ static long hugetlbfs_fallocate(struct file *file, int mode, loff_t offset,
 		return -EOPNOTSUPP;
 
 	if (mode & FALLOC_FL_PUNCH_HOLE) {
-		error = hugetlbfs_punch_hole(inode, offset, len);
+		error = hugetlbfs_punch_hole(file, offset, len);
 		goto out_nolock;
 	}
 
@@ -761,6 +769,10 @@ static long hugetlbfs_fallocate(struct file *file, int mode, loff_t offset,
 		goto out;
 	}
 
+	error = file_modified(file);
+	if (error)
+		goto out;
+
 	/*
 	 * Initialize a pseudo vma as this is required by the huge page
 	 * allocation routines.
@@ -840,7 +852,6 @@ static long hugetlbfs_fallocate(struct file *file, int mode, loff_t offset,
 
 	if (!(mode & FALLOC_FL_KEEP_SIZE) && offset + len > inode->i_size)
 		i_size_write(inode, offset + len);
-	inode_set_ctime_current(inode);
 out:
 	inode_unlock(inode);
 

base-commit: 68d9de88d78d51fdc175aef5cb7b8be61336bc86
-- 
2.43.0


