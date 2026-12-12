Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9EE0D606A338
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 13:58:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J6G7a+50
Received: by kanga.kvack.org (Postfix)
	id 4A4C56B05B1; Sat, 12 Dec 2026 08:58:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 455286B05B2; Sat, 12 Dec 2026 08:58:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 31C8B6B05B3; Sat, 12 Dec 2026 08:58:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0B5BA6B05B1
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 08:58:18 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 9ED7380CC2
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 13:58:17 +0000 (UTC)
X-FDA: 85535485434.13.31D0800
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf17.hostedemail.com (Postfix) with ESMTP id 7736640013
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 13:58:15 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=J6G7a+50;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of devnull+clusk.northecho.dev@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+clusk.northecho.dev@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797083895;
	b=D6suwvLDrJaebH3r8pkvMJSzaigoFaSABTgB6Kn12+eNbvddjzUaC+dierlk0tFAZxhfqG
	HdcW590xhdx13xLa7RQ7U4jrZk0p2X17IQGPLJZg3SzxrKHtTC5Mh7XGPHMBo4hYHFHVxD
	eoIIVNr44cacFjALZGMBrL4RP+QIgVk=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797083895;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=o6rD1g3RLLU2mQjaPse12+YRXei65cKu2YmSom1ylQM=;
	b=gM78Tkoxu7ybOm1D4jz453+H9dLKz5Tr+BZmgmQLtiN8qu1LAtQnjSYnQoJoppL7R/wvkW
	tM8j9wqgX78MQ/e7rDjjv7ATXYumG97MzE9ZPp7SP3Gsr0PVB5JT9WAia5SvHm4AMfsRNf
	VFiZuJVOxuHjwOuKNjr2QTFJx6p2mqo=
ARC-Authentication-Results: i=2;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=J6G7a+50;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of devnull+clusk.northecho.dev@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+clusk.northecho.dev@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B2CB3441E0;
	Sat, 12 Dec 2026 13:58:14 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797083894;
	b=gxpALqKaptEhqKG19F9K9TwW1H6gzadTMRbfgXxfafHr3ALAysB537z1LQBPN0yjbfIh
	 Lhvzi4LNBxXplHD46zSDBP4AfFUbfSqy+//mb3kgfAVfHNry8yFGo34kI3P8Ve37MXs+a
	 tcYKrUuTBpfOJ7VHu8+Iy9wofLOCV3CUiGmRJpBTa/B2oua2VFvql5BtNN+Yn+kD2m1V1
	 sAYbzwlxiz3p/2ocJSaySXcQmJAcdoRcydf12EXu9QkPsXKIizMKjVnzN2cKu83qKUblr
	 Og+w+0S2C3sIdfiw25Izs76vZ+BTgIPHcgo6/woqYRX1DUtMJHEC++c3sDcYeI3u26Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797083894;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=o6rD1g3RLLU2mQjaPse12+YRXei65cKu2YmSom1ylQM=;
	b=ADMjpMc2PTL8jGRUisSJE4IDR3jkzOmIYZuFl9x9N4HNYn0MhdXhr1IJlr45VNnCvA+N
	 H7wXR957tSapzQ/s3jKi7vHLrhvE08BNckGfBxjH5xk2sZud1cqO9DwRY9vMLUwIWtGsu
	 WjfPyIfv8zEcRYxIGbsKqVsKVkV02NWKaqwHrKpveY9q31o7mirerTuTrpE0nIpg3jQum
	 3iI3bnveMCbhCepsRIsWxAsjqmBqd6KUjX+eQ3SA+seSzfOBSUGX2VdL1FRhPSCw1Fdwa
	 P07cYKT9QLup97YdHg7IYOtVbsExF1DeZMPt7C5xJVjpPsFukfFgY86q5O31IZMatfg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 95A4A1F01564;
	Sat, 12 Dec 2026 13:58:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797083894;
	bh=o6rD1g3RLLU2mQjaPse12+YRXei65cKu2YmSom1ylQM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=J6G7a+50x3SMo42bbECL8uXsjgz3/lM2rhiyWVtbyDWJCPLfsmEgMeR7cscLh/x0C
	 ILzqQ7qnpHbuLeQaLIV/pF73fwPIj466RoVGKdNl1see1RJux/0T2mV7H7hyM/9y9Z
	 3O6NRok8KFFTjdIkLrfX55bHsKvV3nKWHxqZQY4ZM06Mjcp5aHvap60SxKJTZK+9+4
	 tDwsDdLQmBC23azPls2IQMcQWySsl0I21Ives/+nnuaH4v0aWvH5Y+jE9tm/FM/Vog
	 l/tpo5jZSxBxZD4rqLkARXfrqL8bvHEabLGncdjlW1jCKIJEdAvUNaGlKqS27NSiTq
	 b2qMLNVIzB9xg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 22D8F52EE8;
	Sat, 12 Dec 2026 13:58:13 +0000 (UTC)
From: Christopher Lusk via B4 Relay <devnull+clusk.northecho.dev@kernel.org>
Date: Sat, 12 Dec 2026 08:58:04 -0500
Subject: [PATCH RFC v4 2/3] ntfs3, ntfs: extend the initialized size with
 iomap_zero_range_killable()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261212-b4-ext4-eintr-v4-2-08bf52277046@northecho.dev>
References: <20261212-b4-ext4-eintr-v4-0-08bf52277046@northecho.dev>
In-Reply-To: <20261212-b4-ext4-eintr-v4-0-08bf52277046@northecho.dev>
To: Christian Brauner <brauner@kernel.org>, Theodore Ts'o <tytso@mit.edu>, 
 Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: Christoph Hellwig <hch@infradead.org>, Michal Hocko <mhocko@suse.com>, 
 Andreas Dilger <adilger.kernel@dilger.ca>, 
 Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>, 
 Ojaswin Mujoo <ojaswin@linux.ibm.com>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Zhang Yi <yi.zhang@huawei.com>, Carlos Maiolino <cem@kernel.org>, 
 Andreas Gruenbacher <agruenba@redhat.com>, 
 Sungjong Seo <sj1557.seo@samsung.com>, Yuezhang Mo <yuezhang.mo@sony.com>, 
 Zhan Xusheng <zhanxusheng1024@gmail.com>, linux-ext4@vger.kernel.org, 
 linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 linux-mm@kvack.org, gfs2@lists.linux.dev, ntfs3@lists.linux.dev, 
 ntfs@lists.linux.dev, exfat@lists.linux.dev, 
 Sashiko <sashiko-bot@kernel.org>, Christopher Lusk <clusk@northecho.dev>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797083892; l=2023;
 i=clusk@northecho.dev; s=20261128; h=from:subject:message-id;
 bh=FzELzQKBDZsOY5b5AQRY9NfJmo0lI19eTh6BvNlNgNQ=;
 b=B9rErLeS8SPhiG4wCP4Glyej2jpRCytEQ1O4VEb26rTYBxG0vNBa2XlGkowFvNuuZUw7XmSIQ
 8XwW0enWhbCD4sg/5CV7VpVl+DEK28qnwN+sfVAlPVCrV6UhWPxpLRH
X-Developer-Key: i=clusk@northecho.dev; a=ed25519;
 pk=ZM3GLuxrIQN40dt+s1cLwHjpuFeiMfiEYnQ/qyYhVGo=
X-Endpoint-Received: by B4 Relay for clusk@northecho.dev/20261128 with
 auth_id=1681
X-Original-From: Christopher Lusk <clusk@northecho.dev>
Reply-To: clusk@northecho.dev
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: dczk5da6ty8qujmgc9byo8wae8o6ecbj
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 7736640013
X-HE-Tag: 1797083895-975778
X-HE-Meta: U2FsdGVkX19Ex/bkF14MWfgXcpn2Tr1bOqBA3Jn2X4uG60gryINnUee89XuXhftMoSiJwoTapjnXfNzlAYRUChpjHi3l8EJc81gbayvhXC/fGwsLtH9na8PGlmlK02WAdQVipY1Zfv8CtroVyAzWUGNwc4stRQDsQ+Uh6NChQ9AwfSm+zRjxIZSZTKU2Y5EIzSQ+7ozbmgRp/pt3y6v9fq0EHLu4O7PGJhWpb85lQq1TrlaNSf40Mbee+qKDie0/iBRIDLL90JReSaDkQN2pprIBmU4QAb/HM6N1xfFAJ42z/0koMCi2Mb+PCBYjseF456YmIubb/HtGCzSiBRTRpE+qeIRJENmRnExTxQlWd3ReazLAzwHbnRECHd7ANdE4dFU2DTy7mlk8islhQrg+IUsI2HbEYV2ZhNVEoF+hPxmruelA4RlGL/oJLj8/zrPpaYzmh4Su1HCkhUcWzWOxU+PqwpjFTWXfKTwGV8sOvG8OgcQewEkgqI2ue1UqCQlpQRBQo/2VU2E9dPr7DH+7LVv66VuOWeJpIeRkghqPsP3/Xx4ACZD6Xl4zlSfDfJ2knvbYiTEOuTepcfRMQNPwbW8DmK+buh7qAbFIL00XkQbh5fJ02LSOngn1vhvKpFSv69c6SMYFIotX5imWr7pOD76HYb+xjG7ugHwUbWeYsAgAvbfNQxgrpz3bVDvhnZ/6hPBt+cAYy1db36o/0IQdRmL9l4YPgFR4/r9FK1ChKTkVCqDWAbvX/LqpxH6xuwfuwhZVaVmsFTzAZbENwMYelPDMTM3lKIxGcILOKPD6n8AncaL1twnkBcTesGuJ+aMUm33Y/r+etZ2kyH9OXSKx6f3/L4ezXbYbJ3QdmLcDtLv1/zKVj/P42CAQo9cGwHYRbzuaajdDM18+7fCPfy7rq86vVTPcnaSTnr/zrTjC2WOz0BQtJ34ENe2+5n3MzPfJOH6ruu6BZ63f//eTxEQ
 e5zZYlQB
 jN2awromrfIgOYMoJWF6KkkDhNRsPComMDsHWgVoUBlheU0Z8w4Jv61djRrRBeUQkmxm54oa30hfe+br0+7eZCMCkC74cGsy9j7+0KSe59vSHkXCnsnWEX7Cj9bsu189Cw1zf4Qdb6W+no31cJh7s0R63GZHdMBQb0NQTPiHGCAQ/onChJhDApB0lONxbaeYeOAhiJeKXvl2t1bmSED2/glgcxzBh0lFFmn9vTcy+voCng5xkgbrp29ZouDj7Je5SixKuiI2QvJF/djbX+2hwmvzTXYhakomL5Y7lZsUrqeNCyBXS4onaW+WybaB1cGGRFe3i0pYfLkQ7xFDR343WZjibtLePHsUfYwyxo11jYHdIekWLd6mZWBRfc5b+8osuh3N3e70Iw3TD806LdQKl5teydatwQzQqsovgk5ud5Td7d74Ny9c0PTYrQO5d8KF0aOZz8l8s50aBGjmZWqcWyAaKC5niXU18urBDznnpc5tNAX1WmiDFh2NNz7aU3nJNH9/hCDZryiUOQjCDxZpgO+pf805bHUNWgGkI21CJk7ljbtTPGCPGNaSClizB29mHE4OsYaxTu+Zy8p325nNPxHq2lUNVy9Rd6b4qKBMEt3tB9Ja12UuubooqhXbppRVsBC0smy3HtYwID5XE3xlRep8iwJMnOXl7qbTxuc8VyDbTvJ6IVfEorea4FbB04ncMKgf8IZrcL4/Pj+N8XqIw+Ug/P0nCOoCLecqa7S5gFyAFOKWYsQRzmgTVruMU0cZFb7fKPcFd3gjjYz6SHnf8hL/7Um23pnLSE3KFh7fN/a8g0JWNayXb9+XX9pqAIFDKvSjXBLkVoGmwsMY9yy3KK15FjA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Christopher Lusk <clusk@northecho.dev>

ntfs3's ntfs_extend_initialized_size() and ntfs's
__ntfs_extend_initialized_size() zero from the initialized size up to
a write or mmap past it. Where the blocks are allocated, iomap zeroes
all of them, and the range is as large as the user makes it; from mmap
this runs under mmap_write_lock.

Use the killable variant so that this zeroing still stops for a fatal
signal after the next patch. No functional change on its own.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20261209-b4-ext4-eintr-v3-1-9257e6d3c8ef@northecho.dev?part=1
Signed-off-by: Christopher Lusk <clusk@northecho.dev>
---
 fs/ntfs/inode.c | 8 ++++----
 fs/ntfs3/file.c | 5 +++--
 2 files changed, 7 insertions(+), 6 deletions(-)

diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index b799e6668a69..9a66b22882c7 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -2594,10 +2594,10 @@ static int __ntfs_extend_initialized_size(struct inode *vi,
 		truncate_pagecache_range(vi, old_init_size, clear_size - 1);
 
 		if (old_init_size < offset) {
-			err = iomap_zero_range(vi, old_init_size,
-					       offset - old_init_size,
-					       NULL, ntfs_seek_iomap_next,
-					       &ntfs_iomap_folio_ops, NULL);
+			err = iomap_zero_range_killable(vi, old_init_size,
+					offset - old_init_size,
+					NULL, ntfs_seek_iomap_next,
+					&ntfs_iomap_folio_ops, NULL);
 			if (err)
 				goto out;
 		}
diff --git a/fs/ntfs3/file.c b/fs/ntfs3/file.c
index 6c84a3e1c7fe..9866c2e1b055 100644
--- a/fs/ntfs3/file.c
+++ b/fs/ntfs3/file.c
@@ -318,8 +318,9 @@ static int ntfs_extend_initialized_size(struct file *file,
 		return 0;
 	}
 
-	err = iomap_zero_range(inode, valid, new_valid - valid, NULL,
-			       ntfs_iomap_next, &ntfs_iomap_folio_ops, NULL);
+	err = iomap_zero_range_killable(inode, valid, new_valid - valid, NULL,
+					ntfs_iomap_next, &ntfs_iomap_folio_ops,
+					NULL);
 	if (err) {
 		ni->i_valid = valid;
 		ntfs_inode_warn(inode,

-- 
2.56.1



