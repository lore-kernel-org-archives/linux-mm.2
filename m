Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 375A5606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 11:20:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AckBpKC0
Received: by kanga.kvack.org (Postfix)
	id 451066B078A; Thu, 10 Dec 2026 06:20:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 402696B078B; Thu, 10 Dec 2026 06:20:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2F1346B078C; Thu, 10 Dec 2026 06:20:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 0AFF86B078A
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 06:20:06 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 987E7160694
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:20:05 +0000 (UTC)
X-FDA: 85527829170.02.9D71AB1
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	by imf09.hostedemail.com (Postfix) with ESMTP id E380514000A
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:20:03 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=AckBpKC0;
	spf=pass (imf09.hostedemail.com: domain of studyjinhuang@gmail.com designates 209.85.214.171 as permitted sender) smtp.mailfrom=studyjinhuang@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796901604;
	b=ZyuKsz99HwQ7D/ysT4e6CKRB16eKc1MV8pB09wZTnJN7uuHn/EJOm2Rtc5QJ/Mb1xbzFs8
	2oumZI+UUfhbb+Dk+lcoFRAHy+HQiisuQhdLQSml/QWf6CjUt9Ks5onukUBsxW+ZCwutKM
	miAltVK5ANWbmHA8Jjnfzy6WQ0sz/34=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796901604;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=jwdINQATbAc0jxUcr4fFI1IU2EyP0ohIgfMDyvM9kho=;
	b=POjlvRJ0O74na86eyxwvb/59+fyVtupoCIenO+lR1DC+n7hv1n36RAzWfYL//8TnXEfMnQ
	6U5mLpKTmp/ar+XN82YYshZZg0I7LYXgz/wJP8PwsjFQGwJGlMF/+2qk2ITg7R1NIluc1o
	/bWJBqYE/MWtB0UiB7adW28BE6pps/A=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=AckBpKC0;
	spf=pass (imf09.hostedemail.com: domain of studyjinhuang@gmail.com designates 209.85.214.171 as permitted sender) smtp.mailfrom=studyjinhuang@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f1d18fbb98so15264685ad.3
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:20:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796901603; x=1797506403; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jwdINQATbAc0jxUcr4fFI1IU2EyP0ohIgfMDyvM9kho=;
        b=AckBpKC0hhPHa4oj7dqkzpXM4Q6kDS+ytLHjkc1hJXqgiijVyIYTmHGa/areGLMB1N
         8bAhz9o9VwO6wm9Px3Blf0dJogYjQZmftXMsJ3c+1ta7By1y+vOgfkiNnyMKy4JDPXWs
         qHoxWAckEi2da/zopClEkjLusitqdVfDXeGevlM643LxSepkUOOQ7jskgE92HBOfCnDm
         W/JDIXK3hNUQDyV/ouu/2rSqrtLQdVVcmq5n1BpNgedCM+mUVzUpOMN7/rDq87HhyI+A
         rbrtWqDDOQtvy4g/7DwgcUcRjiBKHIcnchGA32NJFl7ywm/ZLLUoKN/y7IiKFjtp0XL4
         YHOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901603; x=1797506403;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jwdINQATbAc0jxUcr4fFI1IU2EyP0ohIgfMDyvM9kho=;
        b=oarL+hqhBMoVQcSEAK0vNLXt2ca/prJZothqHcI1yy+AOgZGND36WgSAMWvkeDmstE
         UumIV0b6jLKsXuhOqE0sBjnSw+5wlToNgnJQEVrFZ7WtRxyn9kzYnM77HP3hQMyPZZAp
         UEyIyOXah+A+0tvUB8imZyn7yG5NhjVLyk8Mh7sawwP083ZwrMwOEsU5CI17ZfViIwAf
         PSPTdYYXLOokzDUYKvN6xb51EFYMeBowAmr8t2VM0V8VFvyinhAi4z0OXUaPGOyjA3Qn
         u9xpIqY97RcUUP2ve2Dy+v48uoB94KwIBniPw3Cs+R9MnBNqJt+21h+rST/NgAaYhxiD
         jMaw==
X-Forwarded-Encrypted: i=1; AL+hErF+ay5SNi2m4vbIfarx/LiFL9/R/gKQWXoOsqg4lfxttSTCeR+mBQKzExziFJQs6+Qm6+cbSGAv7A==@kvack.org
X-Gm-Message-State: AB4q+uGSVUWFSW/iDenbBUBM5QlaBrgNrKlEy5IFlqwtU3R0LYX4SHO1
	1PO2+y5GjFpl+gHP3qFmyXJ8oGInpdlETrRVMxqP1wVNR2IemeCw164k
X-Gm-Gg: AZFdTZcdEnOh0v45Y+BxgJSvWxa/StklqqCckhs8O2VmREpCSdn8pP+TUWGCGaGnbRR
	U0HA+VZcqQgrLmddoMtKun/FwkTnf94v5XC9gS7JB0Ly1/q7BY07VCUPhUwZKkVi95VyuPEbrDO
	4gXH8WQuRWjAhSGw+s0+cyQyUpcXjTF/P24hnWxgV90GY62PQ4FnhOt47jwEDZ02pJpDUXT8sgI
	usqv03wtx9o1NkzLX9qxSNK8jCOIxUF+o9oQo0evIyHRDdg4y577Tl5/MZZ1dKWEJVSaTWj4rP2
	iCSYgF3bfx/kdgBpkBgLk56CpSJJ8TVfI2bbqRhz8bxS6w7Ymrv1hfagr9tIHmo/8QcYYiYyBJ7
	8driWA2y5DX1VPvdrtxjBjDMHZZORj1R0GGWa6CYJb9rMHF8P4G2BhU29TQPAfwpJIMOJ8amArz
	vXwX96F0JxbR6Ikaja49U0J2w/qmiXHRhlmr40SPlGdqp4GZA2A54rLgM4ta1ECe3mi8JXi1YOk
	ipg0f+iFfSqErnpHwfKt4yQ7UlCV4+eoBFtqFM5GafqieszxonOWE5YBUjHZU6NZc9It03sb9BV
	cIm1u5rhzFCFdY6i3h3+GFZ9RZbubeFEUNcGtHSxFG4u
X-Received: by 2002:a17:903:324d:b0:2ed:146c:cbbb with SMTP id d9443c01a7336-2f42c3ebb96mr58493695ad.17.1796901602622;
        Thu, 10 Dec 2026 03:20:02 -0800 (PST)
Received: from jin-INTEL.cs.utah.edu ([155.98.68.8])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c40effbsm38319525ad.72.2026.12.10.03.20.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:20:02 -0800 (PST)
From: Jin Huang <studyjinhuang@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@kernel.org>
Cc: David Hildenbrand <david@kernel.org>,
	Hongbo Li <lihongbo22@huawei.com>,
	Christian Brauner <brauner@kernel.org>,
	linux-mm@kvack.org,
	Jin Huang <studyjinhuang@gmail.com>,
	Sashiko <sashiko-bot@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH] hugetlbfs: fix stale i_mode in hugetlbfs_destroy_inode tracepoint
Date: Thu, 10 Dec 2026 04:19:50 -0700
Message-ID: <20261210111950.852198-1-studyjinhuang@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: E380514000A
X-Stat-Signature: s9b5jxitp8d667m8mzxc4emf64nsxh7n
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796901603-448642
X-HE-Meta: U2FsdGVkX1/YN9hOMz8BtQ2tG5JMXCDuxrtMQuo92wXj4QGH3MppdRCcHILTOoT7p3HjIjMo61A2W3NSbtzmgnjhKVOxwd83Nf2RqhD1xAbcKnynZO3RFFnmwQr6ckdbqnH9jdMYiAjEe2+QU+UXiW7YBr517EGCL9L8WUqWRmmhTiK4eIxZvhm4Vpk5LysVwiEKilORK2xeGANiubr1Ad4vfzObmZ7DvUR2xIKXz749BU+c4XtQ8C+Stk1ZfOIFvUy3YKWJvPVH4y3BJee73YwARqsXYt2FhcMpzkPRzAwSwl2r3SAvvZd7zJjcaf/oln89JX8KLv5IbajxhG88nqyM6d55apNv0EFn/2QxvnE/FVn08rWEcGsSDrUJ25G3q4Fnoj+1rgqMVGAKanNKa/T2S7qsADErFrFZFKfGqOanfwhO0HsgFLakrcWHJUe3r0nwvlwlQJH5whN/wJOeA6IIEyhMGk5W1BNEogdlpwPsSfIooWtL4duEByQJ9sRGDTtT/35ScgUfwMA2hCHWDssETWP7gDHumxzNEsGw+p8BeBMVa7v9zsBrMjDuPRUgzWXXHngrnjxsbNb1gGRcjyOYbLBlMTpcJFVrF1PGjNC09rZS+l+Wurp2ROn0qCb5x4bpQBdEFBywWE4OBpIvE1vZS9/7Yh2DmJXFaGweKGXBjvsHARvw27LnEBbJNNbpd+AxHnysNwBj1PnPS3haQ3VgOFLgbODaUXzhrJGhAFFXjtSAQxJ02bZEch1NEiOtNyFHv0Ur4HMmSmlG5QYC3jX5of9DqagZmvDaO2s7zucJKmgVd1cdvscvk1e3sJeia6ybymfRSvGoa8VHzHwPXR0//Qy4tEJuaCDZ3q4+Yh3+rno/PFAY4WXU/3d98oUfs8vDUjTGCvXJ2Y/XjUC8OCqXR3LhIuaf15h4cGW949gvcvkJwnalJwWBcYFC2389QTaUBYS+9L23AnE2s5+
 tOFbtEXH
 236AQsHKqiEwY4k7ibvALeAFV7SI837qlTI+Fb6NL3XwaPunIJCKtd0I8eff+ooZ3hx6eziw9Gv0a0/5ZU03MXJKijtI7ic06OhnnW5+Jifqk4X1vFf64AxYjInieiNwkwSsaDC6gTBo4SmPkB9jXRcrGKlyo1gVVq3tm+QZZGRCtO63T6gQ6vbygIUkwVEZ1kBe8hCYiEF91wdiskp9FwiS0RT+o0pfYL4go4D4103PqR/RGFhquVkxwhZz40gWzZkabtbHi8MO13nBwZC0cmzwAY2dHi/SsRp683iLxKzU8jy1RtXWTAMWXEVSLlL5PkcSZp63q4yIjkCUuohh6yNQssCp9FkTLiWIHBdCWDw8MpKcu0qu2YlRoho0aOfIZ2VxfuvAvnJkBfK5yVt5ZI8/Bkq5Mg6AP8+rXsObX/jpACQ6Zx2OL2uFYOFvvtL2UaECsfqJ0PjplnD+YvJu4PGfVx6LP28Ybm1HLRe/iH+H3zNdRtKWuLj5PwjBTF9uX3UX/3MvsdJgd8NNsSkO4VDcTHhcTFY06J5PVWWW/azYUJyAUS2eC7E8TtKJXMBtKdetvD3ZqJwHqxUiytZEwnMGjuDeaeKdWTphYui+Aq3JWhU9qugc00b630nKqOTp1rubYEkN2mEt4uOkt751O5dOkmTbR/0LzC9e3Xl+LhvlZVhjVAAyrCWgIZ9NpTtFurTB/xTpDAK5Q+xOqS/Jku1JwhhTgmV9jv6xE
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If security_inode_alloc() fails in inode_init_always(), e.g. because
the LSM inode blob cannot be allocated, alloc_inode() passes the inode
straight to ->destroy_inode().  hugetlbfs_destroy_inode() then emits
the hugetlbfs_destroy_inode event, which records i_mode, but nothing
has set i_mode yet: hugetlbfs_get_inode() sets it only after
new_inode() returns, and inode_init_always() does not reset it.  The
event thus reports the mode of the hugetlbfs inode that last used the
slab object, next to ino 0:

  hugetlbfs_destroy_inode: dev 0,62 ino 0 mode 0100751 size 0 nlink 1 ...

Zero i_mode in hugetlbfs_alloc_inode(), as xfs_inode_alloc() does.

Fixes: 014ad7c42a69 ("hugetlbfs: use tracepoints in hugetlbfs functions.")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-e475efcf-eddb-4811-8c0f-aa346aae02fc
Cc: stable@vger.kernel.org
Signed-off-by: Jin Huang <studyjinhuang@gmail.com>
---

Reproduced on 07aa4b02beee without kernel changes (x86_64 virtme-ng
guest, Landlock enabled, slab_nomerge): after hugetlbfs inodes of mode
0751 are freed, failslab fails the next lsm_inode_cache allocation of
the test task (cache-filter, task-filter, ignore-gfp-wait=N), so the
following file creation fails with ENOSPC.  The event reported
"ino 0 mode 0100751" without this patch and "ino 0 mode 00" with it.
The normal create/remove path still records the right modes, and the
hugetlb mm selftests and the memfd hugetlbfs tests pass.

On this path the event also records stale seals.  "hugetlbfs: zero all
hugetlbfs-specific fields of new inodes" [1], now in mm-unstable, fixes
those but leaves i_mode stale.  Both patches add a line at the same spot
in hugetlbfs_alloc_inode(); with both lines kept, the same test on
mm-unstable reports "ino 0 mode 00 ... seals 0".

[1] https://lore.kernel.org/20261208-hugetlb_fixes_2-v3-22-c58829b0625c@kernel.org

Tool use: the analysis of the report, the fix, this changelog and the
tests above were done with an AI coding assistant (Claude Opus 5.5 in
Claude Code).

 fs/hugetlbfs/inode.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/hugetlbfs/inode.c b/fs/hugetlbfs/inode.c
index f83c85caf874..7425aa662390 100644
--- a/fs/hugetlbfs/inode.c
+++ b/fs/hugetlbfs/inode.c
@@ -1194,6 +1194,7 @@ static struct inode *hugetlbfs_alloc_inode(struct super_block *sb)
 		hugetlbfs_inc_free_inodes(sbinfo);
 		return NULL;
 	}
+	p->vfs_inode.i_mode = 0;
 	return &p->vfs_inode;
 }
 
-- 
2.43.0


