Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D5217606A324
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 22:56:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GKtaDTDX
Received: by kanga.kvack.org (Postfix)
	id 671126B05BB; Mon, 14 Dec 2026 17:56:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 647E76B05BC; Mon, 14 Dec 2026 17:56:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4C3336B05BD; Mon, 14 Dec 2026 17:56:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 926B56B05BB
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 17:56:48 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id ED8C540504
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 22:56:47 +0000 (UTC)
X-FDA: 85544100054.02.5000AAB
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id 31596A0013
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 22:56:46 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GKtaDTDX;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797289006;
	b=yqcb/X3WgYbk6dsVH/vB1EOUyYYpnYnxDsuOWjNGGOjak9El98aX1+BAmtq/YXGfk1JWjV
	8tu+m6fXWOT8z9hTlKCtdFOfj/2MRKORWeLZ0LvPNyjAZFFcI3o73dNlIkauMToJlWwYp1
	USJmFK8TD76RoypUJkIOCmhDQ6Z0naQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797289006;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Dugl+iZOWMh3lysclTmw4qddy4+qTClapiuBY3aHMhM=;
	b=GftcGcmlUJjuwsgSlN7pYtfb+nz36896oEhgA+pCV+ghWCTbLPw8W6iBlF6M18N+JxvhdY
	T11YSn2zxxLtg8E1QWHeGEcz9PeUUByaTcdd1pFH3RZSno3yJmiluCwO3bfp29HtHZLwu7
	r29bBv7EWOFLxCyotC0kaS++a4Tpz4g=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GKtaDTDX;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 817E1434A7;
	Mon, 14 Dec 2026 22:56:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4DE41F0156A;
	Mon, 14 Dec 2026 22:56:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797289005;
	bh=Dugl+iZOWMh3lysclTmw4qddy4+qTClapiuBY3aHMhM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=GKtaDTDXlpE2GdLrcoMToROq3UYUqSEdmhEL2S9GWtyS22OOxFTnP3TjdNMJ3mCn2
	 FCnPF9cM+z8I3f25miZ/isKk0JdyJMfQEXRrd8aYiAwMrNfZzrpgRNaOpqBzsFkJIU
	 VHNgM32VeFLqD7uBaJ1tvpPL0YymQdM4faWhT5XV0ic5FsTcPDWFL6SH0XqEVqVlF+
	 btv2fDyxqQnkYtagWdScDWtScA/skq10NGXeiXgn4KGwmxwT3kwLkiyUHUMPkpN74D
	 HPA5UJD44iuzrAjsRPAZX3m1QpGDmw5k4J7Rr3yD8eB5eoQCtQAbT+Cfc0zcIQJOKz
	 cphn1kKNP/0bw==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 14 Dec 2026 23:56:08 +0100
Subject: [PATCH 4/6] block: move FMODE_HAS_METADATA to fop_flags
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-work-fmode-cleanups-v1-4-5ca8e0129dc6@kernel.org>
References: <20261214-work-fmode-cleanups-v1-0-5ca8e0129dc6@kernel.org>
In-Reply-To: <20261214-work-fmode-cleanups-v1-0-5ca8e0129dc6@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Christoph Hellwig <hch@lst.de>, Jan Kara <jack@suse.cz>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, 
 Amir Goldstein <amir73il@gmail.com>, Jeff Layton <jlayton@kernel.org>, 
 Chuck Lever <cel@kernel.org>, linux-nfs@vger.kernel.org, 
 linux-block@vger.kernel.org, linux-mm@kvack.org, 
 Linus Torvalds <torvalds@linux-foundation.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=4445; i=brauner@kernel.org;
 h=from:subject:message-id; bh=JaHk+Xp/kABIfoDrRYFCZCEX3h6Wx47Q0zPGrCC1f6Y=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIHQWs7ML/DqjuvRJV6hBzZy03waa/47g/6hlS
 8J90HNB1wGJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayB0FgAKCRCOsFbVPuyx
 LcbGD/9HrykAmE9kwnc7yUltx8loQoPmL42tcfR3lFxNAdUmRy7eDS5RdSk1WQ0jZ5tSiOya5FL
 0C7hUyp6QJbfLerIzjHi+GGAnytltw/niVczwt3j9x8F6p7ECNwl58gSF3fLqI1gayJYIo6txgg
 n9+2gsY3bfcQvqBcnTOe86KGg+4WfCFPI8ReGGYcvz3zenvVcCOAWTjZgISHY5+LQjO9qazbUDu
 is1IWTURakUlJjZTbpSGxoLO/iCT1gbzoNfVDm7qeUR0Jv9jKSJGAtccrRJ2RAHuJ3vbMT+Uagn
 KTYgx2EH1PTZNd23gpLeKYktPfHioMH1wtmW4VCRpZeb6b2rxP1NiKUZqwJ9PwI6Uf64b/WFzBh
 2BZbT+ghJKpmDM4Ls2r4L4D9BMsyw+s7LF9XVKBYRLOeM765x37qzSJH7GXC1rB7nUKFZLkLcBJ
 rL4SzsxG/gjqGRYt6AD8xm3SABMiW40P22SuE51P2MYchqpd3nwbLT8sGRuzNHHE1tNKDTf1vqr
 vFe1f7FzJc1oBkn/ZGSCfWNv7RdJw51X3wPexuL730KcLvdo/XT7xFDLROkY+pi9m4cxK/q35mo
 fmMSCK1sy5ptm4SgJYeuWP66TbIMmt0oa5pIt8R+wTlxYvmLADKXKMlAEvwVSajP4r1tbDGZVdq
 5HYFKw5vItimbHw==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspamd-Queue-Id: 31596A0013
X-Stat-Signature: zy95g7ynj3xsbuqgc3oxiqa1dadg4kto
X-Rspam-User:
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797289006-469090
X-HE-Meta: U2FsdGVkX1+pDemNgVS0SNAo9vrEdZ6kIqSiOVKWqY2FwJPKpN76kZIXrug9uEOm2ERBwnaAeaa/wkXtv4eF9f7X9RGlWN2BlsUjsdR3sQqDv1Pnley/MSqfClmI2oC2XYR5PVuJkundlfXjOimI8MxemxXAhKHC9+E2MEmOA9NqhY11aOOtOYKWmEd2AMO/CNUNG85NlIt4Mk7RXAvDyliKYZX9+kjApruhAMeJgJSGQ6iLnx5VEzx8+ZH3wxQFYsvJbpBIcdcHVrOK7mt4ZThrhc3iDI0H5bC3MT7cgOMAHRtsFKzalJoG291FlnFTaEVo+NYxd+Dew1M2N0BB21t1H2rRlp8vxacZjfa6lHQYAqPb96u+ViHomKPVpAawLYXGEXkdvkegXscysbVJGLYfSFOy7dKlXodSGmL3MLn2XSsioXm4wWAOR5KMoYi5REahHYJrQz7cbxNh/zL1/39vX7cYvxSlKY4DzuXaKwOZ+JVQ4SP2jv5759o/waMscwXxC7O+G57EQIbVPepOpBOIZze0/aKorcQWWZvKvZuN9//AsvmIBPk0CKx+PKXjjZYjpN5L6zWWQPGXFp030GWrqMvW0Ie5ydbQ0w7s8DPSbRkVgEMjEfls8QZ1vANfeZ0MeAigO/etF2LqztgLgoOD2rwDRBw7gpfpWZk3CKXhAge0aSgcIM+IFkod9N0TFvnZqTWrXIlUR+pRoOBnbsr3kBdhuim/K3HdxZu5RqoNXQKhWY3BIV1PUwjNM5oYNDT1YqY5xVvxFqUYj86RMuorTqo/NHx+YPmxRaQJR61UCyP21NfJSIr4iP5ftnqvFJDam5HMSHJQQa0jbHdw0JJiYnUhB/7Lxs1doyFnl6g+ZzsL1FO5FiOU9SsNu+KfuTlZz3Xgc0Ftag4rMldHvweeHjEkKAu0U85lWN5nKz2b0yxEHxoB0g+98Ruk6o4XNygy91bp4JbSms10q/A
 OtP1/Ebh
 rBO0SOK5E3MaKUCmSDF9HTELGtBhryCQ3r3LV8iFd+Ri0gvaBnjETx5Zuo29PXHh6hVvns/dMuzLbuMaqBpPm03tTbjxH1v+tqibgbDGoGYbmAFhngdsGzs78deru1L3rnl3Nq5x/h8RrhgwUH4OBnXHC3SRwOeUi+F70m2jVtv6TULqU+KnvLFcimPnR6dc5w9oKUFuPn6HbCecacV490w5vFZteMkJLrgxJ0PWIMjRiThwromFBhnl1CU1mEtcGGsSNiaJuwWGuegVDdpNy/bb4tba3wcVQFrtC43snNE8ZigektJTx0ca2e3Tm7+92qAihZGL653zKpKTqe+OFftug1+ZxVJ31b9deasNhORwoNbL5XQ4/lxZlov7YtmJggGiqS4Zm3i3vE9tRMKJ2svpzmLkuiDPdpUifl6Yi5k+7I8u8fWPwTXKDRc29GQzOUR0kNa4Dbu96qD6cj7uIC3l8sbqLx/pJZlCImtqxWuu2+rALCPOk7od0n/1ryioqZuRj/N9ss8u+Zu8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

blkdev_open() raises FMODE_HAS_METADATA if the disk has an integrity
profile and io_uring checks it before it passes IOCB_HAS_METADATA and a
uio_meta down to ->read_iter() and ->write_iter(). What io_uring really
needs to know is whether those methods understand IOCB_HAS_METADATA at
all. That's a property of def_blk_fops and doesn't need to use up an
FMODE_* bit. Move it to ->fop_flags and free up FMODE_* bit 13.
def_blk_fops only raises FOP_HAS_METADATA with CONFIG_BLK_DEV_INTEGRITY
so nothing changes without it.

Whether the disk has an integrity profile is now checked for each I/O.
blkdev_read_iter() and blkdev_write_iter() fail metadata I/O for a disk
without one with -EINVAL before doing anything else.
bio_integrity_map_iter() would fail it too but only after we've updated
the timestamps and invalidated the page cache.

Note that a disk that gets an integrity profile after it was opened now
accepts metadata I/O without having to be reopened. And without O_DIRECT
io_uring now fails metadata I/O for a disk without an integrity profile
with -EOPNOTSUPP instead of -EINVAL as it doesn't know about the disk
anymore. That's meaningless as the I/O fails either way.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 block/fops.c       | 12 +++++++++---
 include/linux/fs.h |  5 +++--
 io_uring/rw.c      |  2 +-
 3 files changed, 13 insertions(+), 6 deletions(-)

diff --git a/block/fops.c b/block/fops.c
index 084379778413..1fb25c873aae 100644
--- a/block/fops.c
+++ b/block/fops.c
@@ -676,8 +676,6 @@ static int blkdev_open(struct inode *inode, struct file *filp)
 
 	if (bdev_can_atomic_write(bdev))
 		filp->f_mode |= FMODE_CAN_ATOMIC_WRITE;
-	if (blk_get_integrity(bdev->bd_disk))
-		filp->f_mode |= FMODE_HAS_METADATA;
 
 	ret = bdev_open(bdev, mode, filp->private_data, NULL, filp);
 	if (ret)
@@ -756,6 +754,9 @@ static ssize_t blkdev_write_iter(struct kiocb *iocb, struct iov_iter *from)
 	bool need_sync = false;
 	ssize_t ret;
 
+	if ((iocb->ki_flags & IOCB_HAS_METADATA) && !bdev_get_integrity(bdev))
+		return -EINVAL;
+
 	if (bdev_read_only(bdev))
 		return -EPERM;
 
@@ -842,6 +843,9 @@ static ssize_t blkdev_read_iter(struct kiocb *iocb, struct iov_iter *to)
 	ssize_t ret = 0;
 	size_t count;
 
+	if ((iocb->ki_flags & IOCB_HAS_METADATA) && !bdev_get_integrity(bdev))
+		return -EINVAL;
+
 	if (unlikely(pos + iov_iter_count(to) > size)) {
 		if (pos >= size)
 			return 0;
@@ -1034,7 +1038,9 @@ const struct file_operations def_blk_fops = {
 	.splice_write	= iter_file_splice_write,
 	.fallocate	= blkdev_fallocate,
 	.uring_cmd	= blkdev_uring_cmd,
-	.fop_flags	= FOP_BUFFER_RASYNC | FOP_DONTCACHE,
+	.fop_flags	= FOP_BUFFER_RASYNC | FOP_DONTCACHE |
+			  (IS_ENABLED(CONFIG_BLK_DEV_INTEGRITY) ?
+			   FOP_HAS_METADATA : 0),
 	.init_dma_buf_io_ctx = blkdev_init_dma_buf_io_ctx,
 };
 
diff --git a/include/linux/fs.h b/include/linux/fs.h
index 687c609b0086..07a260bf9293 100644
--- a/include/linux/fs.h
+++ b/include/linux/fs.h
@@ -141,8 +141,7 @@ typedef int (dio_iodone_t)(struct kiocb *iocb, loff_t offset,
 /* Expect random access pattern */
 #define FMODE_RANDOM		((__force fmode_t)(1 << 12))
 
-/* Supports IOCB_HAS_METADATA */
-#define FMODE_HAS_METADATA	((__force fmode_t)(1 << 13))
+/* FMODE_* bit 13 */
 
 /* File is opened with O_PATH; almost nothing can be done with it */
 #define FMODE_PATH		((__force fmode_t)(1 << 14))
@@ -1999,6 +1998,8 @@ struct file_operations {
 #define FOP_DIR_EOF		((__force fop_flags_t)(1 << 9))
 /* Directory: parked at LLONG_MAX for callers that take 63-bit positions */
 #define FOP_DIR_EOF64		((__force fop_flags_t)(1 << 10))
+/* Supports IOCB_HAS_METADATA, ->read_iter/->write_iter validate it */
+#define FOP_HAS_METADATA	((__force fop_flags_t)(1 << 11))
 
 /* Wrap a directory iterator that needs exclusive inode access */
 int wrap_directory_iterator(struct file *, struct dir_context *,
diff --git a/io_uring/rw.c b/io_uring/rw.c
index fc6de4e25ceb..92e02524bd43 100644
--- a/io_uring/rw.c
+++ b/io_uring/rw.c
@@ -881,7 +881,7 @@ static int io_rw_init_file(struct io_kiocb *req, fmode_t mode, int rw_type)
 	if (req->flags & REQ_F_HAS_METADATA) {
 		struct io_async_rw *io = req->async_data;
 
-		if (!(file->f_mode & FMODE_HAS_METADATA))
+		if (!(file->f_op->fop_flags & FOP_HAS_METADATA))
 			return -EINVAL;
 
 		/*

-- 
2.53.0


