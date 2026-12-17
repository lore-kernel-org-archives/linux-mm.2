Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 41EE8606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 13:36:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fkj4Yyl4
Received: by kanga.kvack.org (Postfix)
	id 68E896B05C0; Thu, 17 Dec 2026 08:35:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6659B6B05C1; Thu, 17 Dec 2026 08:35:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 555A46B05C2; Thu, 17 Dec 2026 08:35:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C0AFE6B05C0
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:35:25 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 17E761A02F5
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:35:10 +0000 (UTC)
X-FDA: 85553571180.14.50AC76F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf08.hostedemail.com (Postfix) with ESMTP id 01EF9160018
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:35:07 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Fkj4Yyl4;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of devnull+clusk.northecho.dev@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+clusk.northecho.dev@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797514508;
	b=U2mL5o4FBCgXrXQlB+sonIctaabFUaO3mV41sr/n5gJaN3pJFdRdrdRYEOEGX5EfcLBLU1
	oDTOHXgGTxNv6wqMrSsO/2K2jVWWwrPbKhwJQ1I4hJfZArPHwtBsZH0YaMVEQBCY00SHkH
	t4BKvpn601F+p7vtBwjeotpXWTSQV3g=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797514508;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FxiP1pvXfIPVuyAEt6uKFiqwsfwZgg9+j9W2ePaEGtc=;
	b=VLQU8VRqXmIGA/TfyHTk8ijrkEkZG3rYN9kAoDyU2guBtV1MDgGG6vhkmGLc9lYEF7JOmG
	3Av0njQnpd+eILNYRDOnWbxHhMIz5mtHn9wlj1oDDabJ+5fc0xvSqLVOFnWxYKS1KaBBa+
	oDVOE3XUwke83KHuNpSZjNHzZe55jV8=
ARC-Authentication-Results: i=2;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Fkj4Yyl4;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of devnull+clusk.northecho.dev@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+clusk.northecho.dev@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7B27A625FE;
	Thu, 17 Dec 2026 13:35:07 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797514507;
	b=vBdkhHN3X56VhURA7Amcp3TFY9yHQKCREm3SYkP0C6uJZCBfBITD/KoAqzjXxKszpuhW
	 m6KeJZqKtSFF6PEmi4FUHTXio4TksT+OeoGdJdk6ZOlmtP26u9uY5Cfvu+EL85SkNwbUP
	 xnAP5SukGQqhjScx3Fq/jS6KrWR8IaM8P5LR9t4k4pXs901LkPr/IOtQ6Vo0L7ZpS8mqh
	 zFiSDdYbI9v+o4Jav9iUwL2h4LpqA6InahmfAL57gXw6dVlsJ1le7r1dyLXU4MdtZQMS2
	 dxjYR9DfOz94v/KOqpiumD3f+3ziUNCWqTjTypSXUhTfOcz9tGEvF3TYA+555bWsQIw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514507;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FxiP1pvXfIPVuyAEt6uKFiqwsfwZgg9+j9W2ePaEGtc=;
	b=zj/2ByM1Sgsb+Ti1dgzDa+CTt28jjtNZio0RcCt0iMt/wnOPL/M1R8X5GlKDdftpj8R5
	 sG22zH3OTdgIXPQ8JHtslFtUhdjq77lnXT+v9xX0fxN94B5rfUmXGfvNrErRZHVN9VSaa
	 qCgd/19epphTyUHrOPnqvzCbg4AUJmTmXJdlb7G/dqj1ZNLeLsrdoebuBkR0hLST8NuKa
	 yoV43G/98YPvr2uvuhRbXYc7mY2RUaO2IGvMc6GHy1qdYgxQC/67XYqXZTDHWX//Q+vac
	 sf7b6ACXWMgZYOZGc1a/U89/mDRF947GQ6CMyAFTejvUpm1/LfzabIjNmz7Tsco8Mqw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 93F3F1F01566;
	Thu, 17 Dec 2026 13:35:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797514507;
	bh=FxiP1pvXfIPVuyAEt6uKFiqwsfwZgg9+j9W2ePaEGtc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Fkj4Yyl4Dqc5ckBM8iuhBgE6jiPOjcjYWF7ha32qOxtyTg0lvi51+Nou2j121yNyq
	 Z+xOhCqJOv2Wu340fKKSrUZrpAAUrTJVHGJiTA8hQ0XAEBRQ6+WdM71kMqtD7hf5d+
	 LYjqO9fGkhHiWahXFl7YYFvPmPhJ56qLa2XBLhl+VfSricF4rG1GHxXHK+dfDdUL63
	 IZOIDXukWeSnKgYSyIo9QDrdvFJFYeGPVizfsVaJAm7zFxfKEHy+00hByrKkowkEMs
	 +QbfqoaomRIkD8B9Y0Kustmoh41C9SKaIp0HWU2FszlKN0RhiCS08h0k4Sbo66yaRH
	 dnXB9Kf/e+fKQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 201DB54CD1;
	Thu, 17 Dec 2026 13:35:05 +0000 (UTC)
From: Christopher Lusk via B4 Relay <devnull+clusk.northecho.dev@kernel.org>
Date: Thu, 17 Dec 2026 08:34:56 -0500
Subject: [PATCH v6 2/4] iomap: add IOMAP_KILLABLE
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261217-b4-ext4-eintr-v6-2-f54730d2cbb5@northecho.dev>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797514504; l=5352;
 i=clusk@northecho.dev; s=20261128; h=from:subject:message-id;
 bh=If2N7blk+llp5dPC5yYX3SYz0Uby88jSgTEiv7U4/ns=;
 b=kVRtkW4I5pwQW/4rF29J9mtzPbAtTctr0Q+5PGlaL8J1NOUVg5OPo2xngEG1LaIz+Uo/LwgCQ
 LHw1hHh3wFMAl3+j3oXF4xWaZSlndG9+UtXTj7MRn6x0zmn9069EDOM
X-Developer-Key: i=clusk@northecho.dev; a=ed25519;
 pk=ZM3GLuxrIQN40dt+s1cLwHjpuFeiMfiEYnQ/qyYhVGo=
X-Endpoint-Received: by B4 Relay for clusk@northecho.dev/20261128 with
 auth_id=1681
X-Original-From: Christopher Lusk <clusk@northecho.dev>
Reply-To: clusk@northecho.dev
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 6fh17qung9jtjeckguon58j4kwz465hq
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 01EF9160018
X-HE-Tag: 1797514507-631543
X-HE-Meta: U2FsdGVkX1/xV8oCJ7KD951V72aCQNpLI1ixCGin9dUUINk0ne/ePuCszHKze8guqtkXAaAlJf+5L2YqE8tJP7ig7LzEkE2voiLfrlyd6jeifCHtu940iPYNGZJiM3jwOOUohQ2hzRYGsMGPimbWPpZ2EHcU5zEGI4YZwyuDmbTwgUwAYngs+I5sYQgkuV5IKE7NyalG49ZcZF/kaNm4EA/q0Nkn9me/r8lJbKneC1vNMalfv6PA4ErUIfKGQaVePrxx9t0ibn0Pdz24srVuQOYTDmEO/OgZOySFflo1ImXFYzhN8hfc+COp5jTMxPJEI9A1a3FEiqtbWqhIq4MTMuhVk6E7lFM0BU3HaVJI+i9zJ9WzImLB1l3w3Evxm0E3MAvKMlxIFwUS6vHzRoFwqmSX5wQh73Jy5AnRCP4LAkSCcoqbdiAA52O1Wv11O4cACL3d2waCApoanUABCRg8KiuQiVo+BE8MAzTGQNykDRaPHbtJjZXVqJn1p7TWU/mAkn6FnlAi7YgkNt/MAuln8MUfol2DEKMPszAarhGCGiq7cnPbmJvjcNIGPp86rPkg+2C6xTqvZK+S2he6oRL9bWzTjCIuF+daavaKFASjYE588hkWI47JSOMwWF9o0jnWf7E7XLo/yE0c13PXltu98QzK5ppoCrkvP+AK4CvIf2+i6irTNuYy1enQnDbpgLzwetpe06pnAdkmFnkkUHQNI+DyjWZhm2OhoPvMkJx7CFRbwz7+KlsPFsMc61b4Kfi9FUgv+DAdOicc51fQGXV/D4ToVSWW3e+xzxYFTNO6RW52N2iioVMSBO1B72J2t8ECbNeezFQZTUqU7zpjTg59MBWrC0rAjWCE5VDH6oH9M6ZyespBlEch3R1AxovWieyVZL6nTAv4cSZu4Dh5DtWoel3sqzbygBzCAyw4fa3AxX66zMEVT7Tz3pAkVowWMQLC4eHUFO/OGyCtXN4HWOK
 po12RR+f
 1Yih7akpSFjqXc+KDgOjtOwhhpIhltnHw5X/dVGipb67n8BVcp+nLhKy7q4TK3Tnxg90LyYJMhCiI2TlTKj2I78OL0XF6WmVIB0KvhwOWKPyVSnc4aC9P87pSuuSizZzAzaMVpODkpD8i3DApmNAiWYQDuF8kKc6s6RrmeAXNZjcwmKZsfckiSXXuLH9Hz+qSGFj9/7TzO19u9TuSPnq/UYWV8eYNjNk2SrBDjHvmvy5YK6/vuOZaz4K50ojLy9sQlGCdErodt9tJbzBjhFxAr9ILEaNkuODkMIxEfJkNjzLXtc+nhSnpBHjk5GhuFdeKRslvRsTkDSKQpbp5hBcO5auQZOUXTi4bkfyveBUWerVE3brv40jNv5ODZF7uW2L+3as7Y+MTjeQfxW9GMzOqJKOCwCT3TCqgwc8oxHnXYRvlSEUqYxtpfV+un9iSd/Pbi4jgyCSIttKzq5h/dVMV7VQl7lrUqCLgyvBinMFag1IlLp+dmsuwXJISBle/c3OERUZktF6QbbzsPRNE7QMerwMg7SDQ4tGHm3Bl/sxr79+bIq5V0s1ywOZswcF86lw+eWv3txN5dgFubvpecTeKw+LY1W8zQdtpnJoLNpFwQ9LetBP/SXYa4X4r+xb8M1COtBTBos2J1+cOC+i9j+ERk9EKw+EB/mCitMem53AvXnxIxLhYsTghgd3MzGDRfidpfGm/OsP0np4hIhI5WZiSJ2+6FyJgAgRGQeYvT5oZdATvIp01SnfsVckp8/gRx+dNTjEjThDYdt16Z3O3p6gFm0gDBOYJr4uFbyqZc3URFIhuS9VrTd1eklw+83zcg8LW8mRr9ecAy/EP6pi9IfcC5f/L/A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Christopher Lusk <clusk@northecho.dev>

Add an iter flag for operations that stop when a fatal signal is
pending. Set it for buffered writes and unshares, and let callers of
iomap_zero_range() pass it.

No change in behaviour yet: iomap_write_begin() still stops all three
for a fatal signal.

Suggested-by: Christoph Hellwig <hch@infradead.org>
Signed-off-by: Christopher Lusk <clusk@northecho.dev>
Reviewed-by: Christoph Hellwig <hch@lst.de>
---
 Documentation/filesystems/iomap/design.rst     |  6 ++++++
 Documentation/filesystems/iomap/operations.rst | 10 +++++-----
 fs/iomap/buffered-io.c                         |  6 +++---
 fs/iomap/trace.h                               |  3 ++-
 include/linux/iomap.h                          |  1 +
 5 files changed, 17 insertions(+), 9 deletions(-)

diff --git a/Documentation/filesystems/iomap/design.rst b/Documentation/filesystems/iomap/design.rst
index 508e63ce205c..d720d6f74288 100644
--- a/Documentation/filesystems/iomap/design.rst
+++ b/Documentation/filesystems/iomap/design.rst
@@ -440,6 +440,12 @@ operations:
    after the I/O completes, if it isn't already being used by another
    thread.
 
+ * ``IOMAP_KILLABLE`` is set when a buffered operation may stop with
+   ``-EINTR`` if a fatal signal is pending.
+   ``iomap_file_buffered_write`` and ``iomap_file_unshare`` always set
+   it.
+   Zeroing sets it only if the caller passes it to ``iomap_zero_range``.
+
 If it is necessary to read existing file contents from a `different
 <https://lore.kernel.org/all/20191008071527.29304-9-hch@lst.de/>`_
 device or address range on a device, the filesystem should return that
diff --git a/Documentation/filesystems/iomap/operations.rst b/Documentation/filesystems/iomap/operations.rst
index a5784dee0850..b46c82fc70c2 100644
--- a/Documentation/filesystems/iomap/operations.rst
+++ b/Documentation/filesystems/iomap/operations.rst
@@ -236,8 +236,8 @@ Buffered Writes
 
 The ``iomap_file_buffered_write`` function writes an ``iocb`` to the
 pagecache.
-``IOMAP_WRITE`` or ``IOMAP_WRITE`` | ``IOMAP_NOWAIT`` will be passed as
-the ``flags`` argument to ``begin``.
+``IOMAP_WRITE | IOMAP_KILLABLE`` or ``IOMAP_WRITE | IOMAP_KILLABLE |
+IOMAP_NOWAIT`` will be passed as the ``flags`` argument to ``begin``.
 Callers commonly take ``i_rwsem`` in either shared or exclusive mode
 before calling this function.
 
@@ -280,7 +280,7 @@ Filesystems can call ``iomap_zero_range`` to perform zeroing of the
 pagecache for non-truncation file operations that are not aligned to
 the fsblock size.
 ``IOMAP_ZERO`` will be passed as the ``flags`` argument to
-``begin``.
+``begin``, with ``IOMAP_KILLABLE`` if the caller passes it.
 Callers typically hold ``i_rwsem`` and ``invalidate_lock`` in exclusive
 mode before calling this function.
 
@@ -290,8 +290,8 @@ Unsharing Reflinked File Data
 Filesystems can call ``iomap_file_unshare`` to force a file sharing
 storage with another file to preemptively copy the shared data to newly
 allocate storage.
-``IOMAP_WRITE | IOMAP_UNSHARE`` will be passed as the ``flags`` argument
-to ``begin``.
+``IOMAP_WRITE | IOMAP_UNSHARE | IOMAP_KILLABLE`` will be passed as the
+``flags`` argument to ``begin``.
 Callers typically hold ``i_rwsem`` and ``invalidate_lock`` in exclusive
 mode before calling this function.
 
diff --git a/fs/iomap/buffered-io.c b/fs/iomap/buffered-io.c
index 06d64417b18c..c736777d7ce2 100644
--- a/fs/iomap/buffered-io.c
+++ b/fs/iomap/buffered-io.c
@@ -1300,7 +1300,7 @@ iomap_file_buffered_write(struct kiocb *iocb, struct iov_iter *i,
 		.inode		= iocb->ki_filp->f_mapping->host,
 		.pos		= iocb->ki_pos,
 		.len		= iov_iter_count(i),
-		.flags		= IOMAP_WRITE,
+		.flags		= IOMAP_WRITE | IOMAP_KILLABLE,
 		.private	= private,
 	};
 	ssize_t ret;
@@ -1647,7 +1647,7 @@ iomap_file_unshare(struct inode *inode, loff_t pos, loff_t len,
 	struct iomap_iter iter = {
 		.inode		= inode,
 		.pos		= pos,
-		.flags		= IOMAP_WRITE | IOMAP_UNSHARE,
+		.flags		= IOMAP_WRITE | IOMAP_UNSHARE | IOMAP_KILLABLE,
 	};
 	loff_t size = i_size_read(inode);
 	int ret;
@@ -1786,7 +1786,7 @@ iomap_zero_range(struct inode *inode, loff_t pos, loff_t len, bool *did_zero,
 	int ret;
 	bool range_dirty;
 
-	if (WARN_ON_ONCE(flags))
+	if (WARN_ON_ONCE(flags & ~IOMAP_KILLABLE))
 		return -EINVAL;
 
 	folio_batch_init(&fbatch);
diff --git a/fs/iomap/trace.h b/fs/iomap/trace.h
index d36a77b854aa..9b7f8a8255bb 100644
--- a/fs/iomap/trace.h
+++ b/fs/iomap/trace.h
@@ -104,7 +104,8 @@ DEFINE_RANGE_EVENT(iomap_zero_iter);
 	{ IOMAP_UNSHARE,	"UNSHARE" }, \
 	{ IOMAP_DAX,		"DAX" }, \
 	{ IOMAP_ATOMIC,		"ATOMIC" }, \
-	{ IOMAP_DONTCACHE,	"DONTCACHE" }
+	{ IOMAP_DONTCACHE,	"DONTCACHE" }, \
+	{ IOMAP_KILLABLE,	"KILLABLE" }
 
 #define IOMAP_F_FLAGS_STRINGS \
 	{ IOMAP_F_NEW,		"NEW" }, \
diff --git a/include/linux/iomap.h b/include/linux/iomap.h
index 6d1146890911..bea9cfd54b3a 100644
--- a/include/linux/iomap.h
+++ b/include/linux/iomap.h
@@ -212,6 +212,7 @@ struct iomap_write_ops {
 #endif /* CONFIG_FS_DAX */
 #define IOMAP_ATOMIC		(1 << 9) /* torn-write protection */
 #define IOMAP_DONTCACHE		(1 << 10)
+#define IOMAP_KILLABLE		(1 << 11) /* stop for a fatal signal */
 
 /*
  * Return the existing mapping at pos, or reserve space starting at pos for up

-- 
2.56.1



