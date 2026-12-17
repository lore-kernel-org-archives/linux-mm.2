Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C12D3606A323
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 13:35:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iSVhmRI+
Received: by kanga.kvack.org (Postfix)
	id 778CD6B05BE; Thu, 17 Dec 2026 08:35:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7502D6B05BF; Thu, 17 Dec 2026 08:35:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6661A6B05C0; Thu, 17 Dec 2026 08:35:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 32F326B05BE
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:35:15 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id B2E1DA7C44
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:35:09 +0000 (UTC)
X-FDA: 85553571138.17.399C81C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id 8E556A001A
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:35:07 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iSVhmRI+;
	spf=pass (imf15.hostedemail.com: domain of devnull+clusk.northecho.dev@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+clusk.northecho.dev@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797514507;
	b=c9Q/w+rC6mzawWdlxL7c96uQc065nnEAwOi4OeJ8UfSTMM62lLvAuGPo+7pbC6DsazauE9
	7FMMcB5wNGLh2dzdzdNw0DrI5xMkNytEgGkQTUIiHk2aqqzwecdhfwrNzJui2WAzxpInVj
	82AvK1vh7L+CC6maetJ+YI40zcQV9mk=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797514507;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4PUvMGglw77E8a/QZfvtxdWxlaCy/KEyh1GJ4965Ib8=;
	b=bFplCQEct3L9loFB65Lk1y/WeyJpTuA1d5MyGX1N+Gv2HyBE0LjStCoTt6kdTSS2yoEtJl
	z0BNYW/ivyCI+qn9sE5ZXkkJGy8rdSEku9rg445NNXfYXnf7s5CvI2QXLtIQdPHsyzsKzz
	uGT9IHo3zcRpkAGuD3FtYSTcDEF+ZUg=
ARC-Authentication-Results: i=2;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iSVhmRI+;
	spf=pass (imf15.hostedemail.com: domain of devnull+clusk.northecho.dev@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+clusk.northecho.dev@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1F572625F1;
	Thu, 17 Dec 2026 13:35:07 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797514506;
	b=zEKZoMCUVzj8dDTrqKdFJGy9jkHRXxSkJls/XXLeIE7dwsXwkvoUIPYXhBt7CYRHXFWk
	 qbICT4vjw4/keZyck5P4wFLGMVx/VaNviWf3TdqXR80bckxvakjRmrRNv+gyCZdK6xQaJ
	 V1zJYjNV3vzp+jtTIRD4a2F0s4V5+tyUNHq8vMDXxFYtJDPDC8q/Ybgw5H8q/EiDKKXKB
	 6n6Gdlp42GdrF7xJRqB2cMohLUb0tBEmdrXvIQj+M5TNNgObzyggjgN1YjMNS74oDobuU
	 JYe1/ZqmuerfK9GXLUG4fXaFB7VtTnL3FfJGx8XaSarN29Kdwev6W7Tf4mtUZnaFaFQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514506;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4PUvMGglw77E8a/QZfvtxdWxlaCy/KEyh1GJ4965Ib8=;
	b=eWR+8WMRYY72arnR6F0WqGdKCQQZZWv4AyPR6xTscMhRV3JL4WTOZoiVsmW2OhdehEU1
	 Jt/SFeMMXH0y+AeMcfJQqJUJZHV0SmSEb3cEpIgJaW2KphMqeszMhxRAWRapENkbB1H8s
	 gJ9V+QoKEL13xzo6urR3QYBcVVmihTaCC1MvJYuucmTBasdI2vQWtBdQHkDD1+OF5MTMZ
	 g8Yto0sw6gABlReXTin1OVco2xIhW1Z6Jt+0pzdnnnyvGbcqazrGC2D/91KeAT/xeEE0y
	 tDq0inTWPJDdZAVpELp096aoPlXjs5Rs1Re+XvOo17j/4ND2ada3XgKI0ANLKOpyY/A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5D5FC1F01565;
	Thu, 17 Dec 2026 13:35:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797514506;
	bh=4PUvMGglw77E8a/QZfvtxdWxlaCy/KEyh1GJ4965Ib8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=iSVhmRI+ii3q0z6hIGib1hU0DF6hwpz2k+LqkqoUsVGLvSw4gO41BmQ6b7kZeKLlk
	 a5Ce0425cyAKeeTfOsL98VdLmFr9buveTOfnoh5SAzMk0+gPYoXi37KV2G9ZxPKW5d
	 j7O3IF5TxZt8vSeMjxLl/5isWJqtbWpG1bXu/M597F6GFBX947qYv72v0i4xDqWC6y
	 CfIq9fuKExDc32VHZUJCllXu+5UEMZ5IkQ7E3wgcghj8GKE3sLtsCG/sbpRo7RCt0A
	 FOkhZ6NobsFLWgY/QKiWPU6bW1lIglTQugSDkSN5hJYKhkgLiyRoHMUVYVetCOZyzn
	 eLsHDAjoB+Ukw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DA35D54CC2;
	Thu, 17 Dec 2026 13:35:04 +0000 (UTC)
From: Christopher Lusk via B4 Relay <devnull+clusk.northecho.dev@kernel.org>
Date: Thu, 17 Dec 2026 08:34:55 -0500
Subject: [PATCH v6 1/4] iomap: add a flags argument to iomap_zero_range()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261217-b4-ext4-eintr-v6-1-f54730d2cbb5@northecho.dev>
References: <20261217-b4-ext4-eintr-v6-0-f54730d2cbb5@northecho.dev>
In-Reply-To: <20261217-b4-ext4-eintr-v6-0-f54730d2cbb5@northecho.dev>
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
 Zhan Xusheng <zhanxusheng1024@gmail.com>, Jonathan Corbet <corbet@lwn.net>, 
 linux-ext4@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, 
 linux-doc@vger.kernel.org, gfs2@lists.linux.dev, ntfs3@lists.linux.dev, 
 ntfs@lists.linux.dev, exfat@lists.linux.dev, 
 Christopher Lusk <clusk@northecho.dev>, Christoph Hellwig <hch@lst.de>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797514504; l=6900;
 i=clusk@northecho.dev; s=20261128; h=from:subject:message-id;
 bh=gqhbR80Cgw2PeioFAyO5yzHzyskPUAlhzkSqksfhxJ4=;
 b=Pry4eFu/0vwA5vHVHujvR8w122Zj81+9B9IW9X9Fgw8JLAUQ3wKz1rRETsscIN97oKDlJRUH2
 bKoMmhylsYCA1rQHe4fLdTj5Hps9Rqnff+j2lWqC2SEQJvFnmeptnhU
X-Developer-Key: i=clusk@northecho.dev; a=ed25519;
 pk=ZM3GLuxrIQN40dt+s1cLwHjpuFeiMfiEYnQ/qyYhVGo=
X-Endpoint-Received: by B4 Relay for clusk@northecho.dev/20261128 with
 auth_id=1681
X-Original-From: Christopher Lusk <clusk@northecho.dev>
Reply-To: clusk@northecho.dev
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 8E556A001A
X-Stat-Signature: pbnmjyq4niwcwfwchi6b1ew9ou4xjz8y
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797514507-178495
X-HE-Meta: U2FsdGVkX1/H9vOYAKYtiPFmAkZ7+Hb2/ZIp202lhCWAvl867aIz+Pq0I4JPYhQpQ/gzWb/8Y2hGR5ZmfjzkyF8bm5p/4upK6Q6lQ4HqJjX1SeqZNNUWKC1OqmqpZmOkIQWaQhzpqTgn3FEZVBzFanYc7j1x2sC+O/ExN43AmQNDn7Lb6k2jKbtFXovCJpaShri9PpJKeYkw6hP9YXV8TejIIoYhwavZxadxriwqsohhf1v+KiqlOi3c6yX8LtlTV7O4fnq5b5LL9V8vJrOOxSMVCE6NjR/MIbDfKCWVtrj/lEYZfQpToTW1vZiTW5j4nhwm4IO1Kw8fKMiz+l/hnBOakNGTLLxzYFdvehms52t9KpXUZ47b6ecHmfmLiVrKN7o6BlOPuiSlfb49Z4RVtL0E7poRNvLmOVOMLOW14x6wIrRz2qIS4kEdeW9J7skftRpRLZGq3dbN4ePh4NuA5qKgum8EwD/n8FegxnwBEiC8KuGoxmaRrFzTjRtFXPjPjMNGvpLjvHtzHeOWLJ+7Usxg5bl7GZpQvZpPbYZn9ce6gKvuAxvg7rwRlQhtsKUUazc7NnB/qQBgZFvUx44cMTB5j2OQ0+/6m9xTlWK8RUdYkFU/o7dRZzBxrjrB+3VR0yigJA3G5RRCsuGMOXmFmRoyzcvFHalKlhDra4YLsuBo3dWtL+eiSdfKMvwX/bw6uh4uOUMMVuUqYlQDUPQU6CsbL7sTIVzVquNkhQJL2fFq5qASpfcuS4ZF2dqlfju3Y5krPyo/xmALGcBpw5hC0k8eyJEnKK9UZd6B03ITa2E5Tbmhdw7b/G5ZaPqI2YUY9tG8ye3y79EzQqytfXczhxzyXUWLSW765TuYBdUz1zR9ufV3gICUE6jIIpv2lHWA9u5QV1aQpStA6EWyeV2M/j9sFVO+MeuhZgz/qu8TsZ15fDgK//SsQ6G8qYrsuHJjlhZpLC/lQku4jxFNkSQ
 K0FkGQ+2
 ulw77YhIjHObzbmbKw/YvfL2afNd1I60CrZAmif1o4e4IPpHHY065YFMBpzWFNExYfwe+p3CY6XQdiUh9UvBja/lLeZWysWxgbtf/IGBDbLGm55Nw862cmxa1ZRtkoZu0GVs+NXkt5YbqhKGKKqw0yxRHcNzwdOLKBhahSfAUnBg9Dz88OzYsRTOxynI3W15D53FVlno4fr71hprxxSas54Zbtp4j226xOxeaen5eYBkUoSbdWak5ZtXtFU8gxsbkakpiH2d6zUQQL/WXHTcIZIFu71GXhWH+pFPem5YL+/RAh1dzvkVEmBLhSsEO39zMBMhWQG0kLlV+e+/C4pQDJLRllvQim8gZ8fudlBBBWM4O7QD82AqahkX369HiAD6TK7LCJ4RyPCI4ggBCMufEdgD4+evyeflb29rDG9H7lFxUQQaP+w7YwQ36CtJ7CaMwROkpI6HzaMMzpVEujnnC526Twt82gXuKBzbhsMERl6jk7yHL3j0jj11N/CiMFxbK/BVTyxUwVQlnEEJJOINl9iKWq9dzaLa4gyVgyxE7z8m+dYPbyM7mO7fxn21LolFyOgMWNh/jncUKdM3ZlW4h2WUDb7QRmLi8IECbzBrge3u+J0EfYjAKTzbxWfGv7OQsQmKX99BB7xYjfBUPY1xDFqwP4ZP3tFIP/vAzftEGMFLzHo05yCg8t4W+woDsnr0V9m5ljpdZ5HbiFhydEJbyB4EKkpRQt2Pq0TGo4zfdROWbcNhEP2lVBMZ45xxed1m1YRMGx5vKgxWHAtsUt5nBkq78MmV0IZHY11cnwVMK26PUsteMqxdS0CX13jbW9pW4AO2U
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Christopher Lusk <clusk@northecho.dev>

Add a flags argument that is ORed into the iter flags. All callers pass
0, and any other value is rejected for now.

No functional change.

Suggested-by: Christoph Hellwig <hch@infradead.org>
Signed-off-by: Christopher Lusk <clusk@northecho.dev>
Reviewed-by: Christoph Hellwig <hch@lst.de>
---
 fs/ext4/inode.c        |  2 +-
 fs/gfs2/bmap.c         |  2 +-
 fs/iomap/buffered-io.c | 10 +++++++---
 fs/ntfs/file.c         |  4 ++--
 fs/ntfs/inode.c        |  2 +-
 fs/ntfs/iomap.c        |  2 +-
 fs/ntfs3/file.c        |  7 ++++---
 fs/xfs/xfs_iomap.c     |  2 +-
 include/linux/iomap.h  |  3 ++-
 9 files changed, 20 insertions(+), 14 deletions(-)

diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index 07a62d8569d3..109eebfe87d3 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -4906,7 +4906,7 @@ static int ext4_block_iomap_zero_range(struct inode *inode, loff_t from,
 
 	ret = iomap_zero_range(inode, from, length, did_zero,
 			       ext4_iomap_zero_next, &ext4_iomap_write_ops,
-			       NULL);
+			       NULL, 0);
 	if (ret)
 		return ret;
 
diff --git a/fs/gfs2/bmap.c b/fs/gfs2/bmap.c
index 09884f698d91..b233e6eb3745 100644
--- a/fs/gfs2/bmap.c
+++ b/fs/gfs2/bmap.c
@@ -1321,7 +1321,7 @@ static int gfs2_block_zero_range(struct inode *inode, loff_t from, loff_t length
 		return 0;
 	length = min(length, inode->i_size - from);
 	return iomap_zero_range(inode, from, length, NULL, gfs2_iomap_next,
-			&gfs2_iomap_write_ops, NULL);
+			&gfs2_iomap_write_ops, NULL, 0);
 }
 
 int gfs2_clear_beyond_eof(struct inode *inode, loff_t end)
diff --git a/fs/iomap/buffered-io.c b/fs/iomap/buffered-io.c
index 25915c0f5e1c..06d64417b18c 100644
--- a/fs/iomap/buffered-io.c
+++ b/fs/iomap/buffered-io.c
@@ -1770,14 +1770,15 @@ EXPORT_SYMBOL_GPL(iomap_fill_dirty_folios);
 int
 iomap_zero_range(struct inode *inode, loff_t pos, loff_t len, bool *did_zero,
 		iomap_iter_next_fn next,
-		const struct iomap_write_ops *write_ops, void *private)
+		const struct iomap_write_ops *write_ops, void *private,
+		unsigned int flags)
 {
 	struct folio_batch fbatch;
 	struct iomap_iter iter = {
 		.inode		= inode,
 		.pos		= pos,
 		.len		= len,
-		.flags		= IOMAP_ZERO,
+		.flags		= IOMAP_ZERO | flags,
 		.private	= private,
 		.fbatch		= &fbatch,
 	};
@@ -1785,6 +1786,9 @@ iomap_zero_range(struct inode *inode, loff_t pos, loff_t len, bool *did_zero,
 	int ret;
 	bool range_dirty;
 
+	if (WARN_ON_ONCE(flags))
+		return -EINVAL;
+
 	folio_batch_init(&fbatch);
 
 	/*
@@ -1830,7 +1834,7 @@ iomap_truncate_page(struct inode *inode, loff_t pos, bool *did_zero,
 	if (!off)
 		return 0;
 	return iomap_zero_range(inode, pos, blocksize - off, did_zero, next,
-			write_ops, private);
+			write_ops, private, 0);
 }
 EXPORT_SYMBOL_GPL(iomap_truncate_page);
 
diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 1861d0f07fef..7f7f4ca8ac52 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -1323,7 +1323,7 @@ static int ntfs_punch_hole(struct ntfs_inode *ni, int mode, loff_t offset,
 				   end_offset);
 			err = iomap_zero_range(vi, offset, to - offset,
 					       NULL, ntfs_seek_iomap_next,
-					       &ntfs_iomap_folio_ops, NULL);
+					       &ntfs_iomap_folio_ops, NULL, 0);
 			if (err < 0)
 				goto out;
 		}
@@ -1339,7 +1339,7 @@ static int ntfs_punch_hole(struct ntfs_inode *ni, int mode, loff_t offset,
 		if (from < ni->initialized_size) {
 			err = iomap_zero_range(vi, from, end_offset - from,
 					       NULL, ntfs_seek_iomap_next,
-					       &ntfs_iomap_folio_ops, NULL);
+					       &ntfs_iomap_folio_ops, NULL, 0);
 			if (err < 0)
 				goto out;
 		}
diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index b799e6668a69..6a12ea170280 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -2597,7 +2597,7 @@ static int __ntfs_extend_initialized_size(struct inode *vi,
 			err = iomap_zero_range(vi, old_init_size,
 					       offset - old_init_size,
 					       NULL, ntfs_seek_iomap_next,
-					       &ntfs_iomap_folio_ops, NULL);
+					       &ntfs_iomap_folio_ops, NULL, 0);
 			if (err)
 				goto out;
 		}
diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
index b459d3e6e5fa..8b4941c10339 100644
--- a/fs/ntfs/iomap.c
+++ b/fs/ntfs/iomap.c
@@ -368,7 +368,7 @@ static int ntfs_zero_range(struct inode *inode, loff_t offset, loff_t length)
 				NULL,
 				ntfs_zero_read_iomap_next,
 				&ntfs_zero_iomap_folio_ops,
-				NULL);
+				NULL, 0);
 }
 
 static int ntfs_write_simple_iomap_begin_non_resident(struct inode *inode, loff_t offset,
diff --git a/fs/ntfs3/file.c b/fs/ntfs3/file.c
index 6c84a3e1c7fe..91c7ebd40378 100644
--- a/fs/ntfs3/file.c
+++ b/fs/ntfs3/file.c
@@ -319,7 +319,8 @@ static int ntfs_extend_initialized_size(struct file *file,
 	}
 
 	err = iomap_zero_range(inode, valid, new_valid - valid, NULL,
-			       ntfs_iomap_next, &ntfs_iomap_folio_ops, NULL);
+			       ntfs_iomap_next, &ntfs_iomap_folio_ops, NULL,
+			       0);
 	if (err) {
 		ni->i_valid = valid;
 		ntfs_inode_warn(inode,
@@ -559,7 +560,7 @@ static long ntfs_fallocate(struct file *file, int mode, loff_t vbo, loff_t len)
 		if (tmp > from) {
 			err = iomap_zero_range(inode, from, tmp - from, NULL,
 					       ntfs_iomap_next,
-					       &ntfs_iomap_folio_ops, NULL);
+					       &ntfs_iomap_folio_ops, NULL, 0);
 			if (err)
 				goto out;
 		}
@@ -577,7 +578,7 @@ static long ntfs_fallocate(struct file *file, int mode, loff_t vbo, loff_t len)
 		if (vbo < end_a && end_a < end) {
 			err = iomap_zero_range(inode, end_a, end - end_a, NULL,
 					       ntfs_iomap_next,
-					       &ntfs_iomap_folio_ops, NULL);
+					       &ntfs_iomap_folio_ops, NULL, 0);
 			if (err)
 				goto out;
 		}
diff --git a/fs/xfs/xfs_iomap.c b/fs/xfs/xfs_iomap.c
index 50eae7ff6145..5e334cb6df18 100644
--- a/fs/xfs/xfs_iomap.c
+++ b/fs/xfs/xfs_iomap.c
@@ -2392,7 +2392,7 @@ xfs_zero_range(
 				      xfs_dax_write_iomap_next);
 	return iomap_zero_range(inode, pos, len, did_zero,
 			xfs_buffered_write_iomap_next, &xfs_iomap_write_ops,
-			ac);
+			ac, 0);
 }
 
 int
diff --git a/include/linux/iomap.h b/include/linux/iomap.h
index 78a1b7603a4f..6d1146890911 100644
--- a/include/linux/iomap.h
+++ b/include/linux/iomap.h
@@ -453,7 +453,8 @@ unsigned int iomap_fill_dirty_folios(struct iomap_iter *iter, loff_t *start,
 		loff_t end, unsigned int *iomap_flags);
 int iomap_zero_range(struct inode *inode, loff_t pos, loff_t len,
 		bool *did_zero, iomap_iter_next_fn next,
-		const struct iomap_write_ops *write_ops, void *private);
+		const struct iomap_write_ops *write_ops, void *private,
+		unsigned int flags);
 int iomap_truncate_page(struct inode *inode, loff_t pos, bool *did_zero,
 		iomap_iter_next_fn next,
 		const struct iomap_write_ops *write_ops, void *private);

-- 
2.56.1



