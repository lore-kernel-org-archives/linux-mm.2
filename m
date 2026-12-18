Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3383D60720A8
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:24:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FjQkNBb/
Received: by kanga.kvack.org (Postfix)
	id 9E16A6B068F; Fri, 18 Dec 2026 14:23:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 991E96B0690; Fri, 18 Dec 2026 14:23:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 832EA6B0691; Fri, 18 Dec 2026 14:23:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 5AB0D6B068F
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:23:43 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id CF5E61608EC
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:23:42 +0000 (UTC)
X-FDA: 85558078284.09.E38B092
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf06.hostedemail.com (Postfix) with ESMTP id 18618180009
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:23:40 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="FjQkNBb/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797621821;
	b=f5Tdyotv/EJ23gTwCyxMIiKXZ5+WseSPPMadLtp9GaimIoo7K+2URvYfvE6OQNT5XYt8qX
	0tPDEY2y7zN+EXG3THmhaS5tRWgPtZfYlk2cuxtSkn16zNOiNDtHvHOK7QVYz0EDSNvD47
	sWIq5+3jiYKWsqH5BbawziuzANcaifA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621821;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YRH6LeclC+9O9+ur0bL3JLKFCH/Qsr2lyeJ5DL092kQ=;
	b=b/bTXaB6+14RvwRYkbkqlG2u9dixmegRilVRoSXBnXiu2PfGG3NICVzMPg3jqDNXyBvEJT
	CftaSnGs7MBG+KAFD9YiWm9KaSo0Q9EkAhGMHYX98SmSI1rhQTXW+j/ZptCH31bd7SYERL
	0xDf8d8fBUN8q/kLHC8l3SfW0ZqbmYo=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="FjQkNBb/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A242F62C8A;
	Fri, 18 Dec 2026 19:23:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FA481F000DA;
	Fri, 18 Dec 2026 19:23:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621820;
	bh=YRH6LeclC+9O9+ur0bL3JLKFCH/Qsr2lyeJ5DL092kQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=FjQkNBb/KiiH1kVU1NZ8UdUGTsQcVwnZ9jewRkrru0cwF03eh6WE0F5Hswq3Ph+VV
	 /BY6JVOfUetGC7BnZBTGle+6eLXB+bkQmgp3DzVIWD2EHnxxy6NVa+/4NAQHej68Hv
	 AI72PiH+Rr0Lg+xxPySgTF+2QtGCf9h9o7qPafKDNKmoJ3Ctz+hgBV9lkhdIXH4ifn
	 rHx1sdpzg207DHj6v178QzPBWq6WNlnwLaX2s6NHqnoFsBWX2yWLrkoaBFFFQRDt80
	 57LaIV/df7dr71ipEO+wUaNB7mda6lghqBm6DFlIGWc9RuA0BoTFiRIS96jhhS0T6E
	 GKZBdI02dE1YA==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:54 +0100
Subject: [PATCH RFC 56/83] splice: confirm buffers without the pipe lock
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-56-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Linus Torvalds <torvalds@linux-foundation.org>, 
 Jeff Layton <jlayton@kernel.org>, Chris Mason <mason@kernel.org>, 
 Josef Bacik <josef@toxicpanda.com>, David Hildenbrand <david@kernel.org>, 
 linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, 
 netdev@vger.kernel.org, Alexander Viro <viro@zeniv.linux.org.uk>, 
 Jan Kara <jack@suse.cz>, fuse-devel@lists.linux.dev, 
 linux-kernel@vger.kernel.org, virtualization@lists.linux.dev, 
 linux-unionfs@vger.kernel.org, linux-doc@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, bpf@vger.kernel.org, linux-mm@kvack.org, 
 Jens Axboe <axboe@kernel.dk>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=8950; i=brauner@kernel.org;
 h=from:subject:message-id; bh=iniPVwWEtALM/37aG0H1YBu8w/6kNqRPQ57EtucxbiA=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYb5C9+dZjEO/QqyB1h3a4b71Yt2KOJDO486f
 GWWSMxZUcmJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWG+QAKCRCOsFbVPuyx
 Lbt6EACpbSo097wel09Bhu2S1+jOZRk9l7eeeg7MHh8effcmBOPiIDhIMi/pY/anKiPP62bBeci
 /1CK+h6mlQubn8X1+gqJicqQIPQJ9j7GRr8X82hPh8YpUbLGC0jPvUJcYolEBwNFzp5uAMaoC2x
 v3gM3AA2L3m128aTiXxOhyGy+KEuYeJxuRwimQwiQUbQUHe+2JycIyQUcvPwDzCp1XPs79mfNMl
 xniijZrDmgX5P7hMt/t6CSUH8Du89vCDDSBjT93bMNT7FiOdMOWGypuy0k15+Q7inLPG9i9ScaP
 dGqxqxnilNT0U+gcMs9Z8N59OqE5PuwmIkHKMxlj5HPraUYDbeFzH2ABkJSF0nT53GhQVgcwr/b
 Whms5FMGhR/n36p1Kp3suyqZOUuwe/wxGTZQywPxvThBqq59EnEUxmZ/rTEquOlAUW56PpVxp5T
 A8B8X9pJzo9oylz8EMmztIfT3agJbECGV9TG+uGbofZqMoHEllElKpEnyRVv3ZFb5qaLrBNdKj3
 ig6+0QFDyUBnoZz850beIUSgxn+OZvPUuJche+Fto4PAsYbhCQzAPZfO7VOdhM0H+FTpVRe0tqu
 JnnRyREhy8XAMQH/m2oDPOibiKQKVbSGnR6kjWPskS2Hdkj6wEKiuvQcyyTZe4zBvTaqV38jD1j
 9dbsWUSlgpJM2tA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 36x6jz6nztxnqzfc1ra1qe91dxkwqtc8
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 18618180009
X-HE-Tag: 1797621820-957936
X-HE-Meta: U2FsdGVkX1/8t+t4dq8dMLqGfYs9s2BjZgaD1NFvXDIp28uctUD+/iPg2R3Bih8NnQY6p1EuYx5DeQBcj3XixJFuYl81dcqLkuWNdJiaLD453Xb8YFjVM79PsXHAXYAVey6QE0B9yef+dLBothFFV1LROKK3vgTffyqkoM7aJYPvXxd2lhgnkDTuQQRYyqJYOKaz+xg3gdGKe/Z73cXiVorRKrbrJ0mFmEVL6/iLH0GOnzGdrvy7z3WFgtSb69tSUKzlGOrlQKo0GjFaUh8PzdbtRs5QZYsXTFfRXtpnmYYuY4lrrKZJ4t4qOD4j4guJvpO+nR6k4rXfzriqv9moSFMxWlOBcjEKpAssdW9qkhOCPMvaNVv3L4oSOCgmUHjamkbrsok2cULUlQhgKAxKQNh3EO5O5ofx3Md9IX8vrjiG5+kpb2WQ0RMBaAEbOwGVPkGleyrJeopap3vk0SqzYGFqyhgw4cbrirslmoPc8zaZw3MG+qdP0WJRAKJFJMh6UWZlj/d0RgCgKuE+vmJ598JawJ6dqK9oz1ryC33t/g9Osa45AZGF4rvqdhJodBHtk9dCwTLnngDPksTgje/Z3a1jADgtOeEAgkbu6lFcb0ES3ukN4t14ffuVmfVKbxwZUQBltwtdsnoCDEhTExsU5Ss6uY0den+1D31W4WqMxKRztYx98sOEOEPdacbZYIgHsxWIrITa52mSxZhGJkv3KxalC7+1VyFcSm500kE5SR1ZV1YsDtZkKn4b39fUXYssA2Y12bTtJJa7ZMSjsyQOAKdWspf5ZRlkWecGVlUHl2CActHRW6H3Nsqee2cNf6m7oprfxMWtCz3zXau/i/jl59RJHzwr9O6Hnvb6nipX2de8HZuPbcGnkqrLFVe2ASGrUpjdTRV7ZCD5vfCVIRpRaxkfg9XQLCK+wnqhGdgr1Vea0rfs8cOJrxDmHCFySD1roDZjK4U6sQ9eQ9AV6Z2
 Z0sGsSjG
 X0igIYo5jlFaPR9MeWfx0pEPiNeXRhNGp6vNWzuTLP+debUXrfxBF97ug8e+3EZN/iYaLtJDb9X9t+GgK4NQe7/lVdifPK4a+AF3jg+5BEAkG3mSRQeoJQAwDChdVCyaCfedwxcFu8t9JqiUn95aqOimRv3jPnnblcY6yguP4qv/IbWNtfREbPfrLxYFc/7Nbvr8+L/Oq/k7r22OFlAFA5rqDqaH6VFR2n4wgpl75F8JB1CWWIbo+sEG5wfz377IkhtnwPI2vVlfxIAr1suXg7ZaKPif4yD77uqy3PtRmUeXmy2pYHjLcsZcPM6zbzuDAeMvfPqdujmyI3ZDRKonbyphF0pYOHAC1sNHOne0MgutvpnE6L6qmPvUViGHUdG1gNsBOBjhW5eDv6ArJHPj55tpH2I2FdkF83puak8aZgv38JBPDRnNQOusj1KNUdO5oQus69LZGkFAK4oKLgn0Vj0ZUHWCSxzspIvye
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

splice() out of a pipe confirms buffers with the pipe locked as well.
Let's do what read() does. Only use pipe_buf_try_confirm() with the pipe
locked. A buffer that it doesn't confirm is claimed and confirmed
without the pipe lock.

splice_from_pipe_feed() claims just that buffer and takes the pipe lock
back before it hands the buffer to the actor so the actors still run
with the pipe locked.

iter_file_splice_write() and splice_to_socket() drop the pipe lock for
the write anyway. A buffer that has to wait can only be the first of
what they write in one go. Otherwise the batch ends before it. We
confirm it right before the write and if that fails the splice ends
there. splice_batch_fill() and the new splice_batch_unlock() do that for
both of them. The batch has a copy of that buffer which is only filled
in and looked at if it is needed. So mark the batch __uninitialized to
not zero it for every write.

When a buffer fails to be confirmed a splice to a file now writes the
buffers before it first and ends at it as read() and a splice to a
socket already do. So far a splice to a file never wrote them.

__splice_from_pipe() can claim a buffer now and it drops the pipe lock
for it. Similar to all other consumers that do that it only takes what
was in the pipe when it started. splice_from_pipe_feed() goes up to the
head that splice_from_pipe_next() remembered.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/splice.c | 118 +++++++++++++++++++++++++++++++++++++++---------------------
 1 file changed, 78 insertions(+), 40 deletions(-)

diff --git a/fs/splice.c b/fs/splice.c
index 5d8192b6f006..20ada9fe6310 100644
--- a/fs/splice.c
+++ b/fs/splice.c
@@ -357,6 +357,26 @@ static inline void splice_unlock(struct pipe_inode_info *pipe,
 	}
 }
 
+/*
+ * Confirm the buffer at the tail of @pipe without the pipe lock as that may
+ * wait. @pipe is locked when we are called and the buffer is claimed in the
+ * meantime.
+ */
+static noinline int splice_confirm_tail(struct pipe_inode_info *pipe,
+					struct splice_desc *sd)
+{
+	/* We use a copy as the ring may be resized in the meantime. */
+	struct pipe_buffer buf = *pipe_buf(pipe, pipe->tail);
+	int ret;
+
+	pipe_claim(pipe, 1);
+	splice_unlock(pipe, sd);
+	ret = pipe_buf_confirm(pipe, &buf);
+	pipe_lock(pipe);
+	pipe_unclaim(pipe);
+	return ret;
+}
+
 /*
  * Take @bytes out of the claimed buffers at the tail of @pipe, which is locked.
  * The last one keeps what @bytes doesn't take of it. Returns whether the
@@ -409,7 +429,7 @@ static bool __pipe_consume_claimed(struct pipe_inode_info *pipe, size_t bytes)
 static int splice_from_pipe_feed(struct pipe_inode_info *pipe, struct splice_desc *sd,
 			  splice_actor *actor)
 {
-	unsigned int head = pipe->head;
+	unsigned int head = sd->end;
 	unsigned int tail = pipe->tail;
 	int ret;
 
@@ -420,11 +440,15 @@ static int splice_from_pipe_feed(struct pipe_inode_info *pipe, struct splice_des
 		if (sd->len > sd->total_len)
 			sd->len = sd->total_len;
 
-		ret = pipe_buf_confirm(pipe, buf);
-		if (unlikely(ret)) {
-			if (ret == -ENODATA)
-				ret = 0;
-			return ret;
+		if (unlikely(pipe_buf_try_confirm(pipe, buf))) {
+			ret = splice_confirm_tail(pipe, sd);
+			if (ret) {
+				if (ret == -ENODATA)
+					ret = 0;
+				return ret;
+			}
+			/* The ring may be a different one now. */
+			buf = pipe_buf(pipe, tail);
 		}
 
 		ret = actor(pipe, buf, sd);
@@ -620,26 +644,29 @@ ssize_t splice_from_pipe(struct pipe_inode_info *pipe, struct file *out,
 
 /* The buffers at the tail of a pipe that a splice writes out in one go. */
 struct splice_batch {
-	unsigned int nr;	/* segments */
-	unsigned int tail;	/* behind the last buffer */
-	size_t len;		/* bytes in the segments */
+	unsigned int nr;		/* segments */
+	unsigned int tail;		/* behind the last buffer */
+	size_t len;			/* bytes in the segments */
+	bool confirm;			/* @first has to be confirmed */
+	struct pipe_buffer first;	/* a copy of the first buffer then */
 };
 
 /*
  * Note in @bvec what the buffers at the tail of @pipe hold, for a write of up
  * to @sd->total_len bytes that ends at @sd->end. We take up to @max segments
- * and skip zero-length buffers. Returns the error of a buffer that can't be
- * confirmed. @b has the buffers before that one in that case.
+ * and skip zero-length buffers. A buffer that has to wait to be confirmed can
+ * only be the first one. @b has a copy of it for splice_batch_unlock() in that
+ * case.
  */
-static __always_inline int
+static __always_inline void
 splice_batch_fill(struct pipe_inode_info *pipe, const struct splice_desc *sd,
 		  struct splice_batch *b, struct bio_vec *bvec,
 		  unsigned int max)
 {
 	unsigned int tail = pipe->tail, n;
 	size_t left = sd->total_len;
-	int ret = 0;
 
+	b->confirm = false;
 	for (n = 0; !pipe_empty(sd->end, tail) && left && n < max; tail++) {
 		struct pipe_buffer *buf = pipe_buf(pipe, tail);
 		size_t this_len = buf->len;
@@ -649,9 +676,16 @@ splice_batch_fill(struct pipe_inode_info *pipe, const struct splice_desc *sd,
 			continue;
 		this_len = min(this_len, left);
 
-		ret = pipe_buf_confirm(pipe, buf);
-		if (unlikely(ret))
-			break;
+		/*
+		 * A buffer that has to wait to be confirmed can only be the
+		 * first one.
+		 */
+		if (unlikely(pipe_buf_try_confirm(pipe, buf))) {
+			if (n)
+				break;
+			b->first = *buf;
+			b->confirm = true;
+		}
 
 		bvec_set_page(&bvec[n], buf->page, this_len, buf->offset);
 		left -= this_len;
@@ -660,7 +694,20 @@ splice_batch_fill(struct pipe_inode_info *pipe, const struct splice_desc *sd,
 	b->nr = n;
 	b->tail = tail;
 	b->len = sd->total_len - left;
-	return ret;
+}
+
+/*
+ * Claim the buffers of @b and drop the pipe lock for the write. We do the
+ * wakeup that is due for the splice. A first buffer that has to wait to be
+ * confirmed is confirmed here. Returns 0 if the batch can be written.
+ */
+static __always_inline int
+splice_batch_unlock(struct pipe_inode_info *pipe, struct splice_desc *sd,
+		    struct splice_batch *b)
+{
+	pipe_claim(pipe, b->tail - pipe->tail);
+	splice_unlock(pipe, sd);
+	return b->confirm ? pipe_buf_confirm(pipe, &b->first) : 0;
 }
 
 /**
@@ -702,7 +749,7 @@ iter_file_splice_write(struct pipe_inode_info *pipe, struct file *out,
 
 	splice_from_pipe_begin(&sd);
 	while (sd.total_len) {
-		struct splice_batch b;
+		struct splice_batch b __uninitialized;
 		struct kiocb kiocb;
 		struct iov_iter from;
 
@@ -721,13 +768,7 @@ iter_file_splice_write(struct pipe_inode_info *pipe, struct file *out,
 		}
 
 		/* build the vector */
-		ret = splice_batch_fill(pipe, &sd, &b, array, nbufs);
-		if (unlikely(ret)) {
-			if (ret == -ENODATA)
-				ret = 0;
-			goto done;
-		}
-
+		splice_batch_fill(pipe, &sd, &b, array, nbufs);
 		iov_iter_bvec(&from, ITER_SOURCE, array, b.nr, b.len);
 		init_sync_kiocb(&kiocb, out);
 		kiocb.ki_pos = sd.pos;
@@ -736,9 +777,11 @@ iter_file_splice_write(struct pipe_inode_info *pipe, struct file *out,
 		 * The write can take a long time so don't keep the pipe locked
 		 * for it.
 		 */
-		pipe_claim(pipe, b.tail - pipe->tail);
-		splice_unlock(pipe, &sd);
-		ret = out->f_op->write_iter(&kiocb, &from);
+		ret = splice_batch_unlock(pipe, &sd, &b);
+		if (likely(!ret))
+			ret = out->f_op->write_iter(&kiocb, &from);
+		else if (ret == -ENODATA)
+			ret = 0;
 		pipe_lock(pipe);
 
 		sd.pos = kiocb.ki_pos;
@@ -762,7 +805,6 @@ iter_file_splice_write(struct pipe_inode_info *pipe, struct file *out,
 			sd.need_wakeup = true;
 		pipe_unclaim(pipe);
 	}
-done:
 	kfree(array);
 	splice_from_pipe_end(pipe, &sd);
 
@@ -806,19 +848,13 @@ ssize_t splice_to_socket(struct pipe_inode_info *pipe, struct file *out,
 
 	splice_from_pipe_begin(&sd);
 	while (sd.total_len) {
-		struct splice_batch b;
+		struct splice_batch b __uninitialized;
 
 		ret = splice_from_pipe_next(pipe, &sd);
 		if (ret <= 0)
 			break;
 
-		/* What comes before a buffer that can't be confirmed is sent. */
-		ret = splice_batch_fill(pipe, &sd, &b, bvec, ARRAY_SIZE(bvec));
-		if (!b.nr) {
-			if (ret == -ENODATA)
-				ret = 0;
-			break;
-		}
+		splice_batch_fill(pipe, &sd, &b, bvec, ARRAY_SIZE(bvec));
 
 		msg.msg_flags = MSG_SPLICE_PAGES;
 		if (flags & SPLICE_F_MORE)
@@ -834,9 +870,11 @@ ssize_t splice_to_socket(struct pipe_inode_info *pipe, struct file *out,
 		 * The socket can take a long time so don't keep the pipe locked
 		 * for it.
 		 */
-		pipe_claim(pipe, b.tail - pipe->tail);
-		splice_unlock(pipe, &sd);
-		ret = sock_sendmsg(sock, &msg);
+		ret = splice_batch_unlock(pipe, &sd, &b);
+		if (likely(!ret))
+			ret = sock_sendmsg(sock, &msg);
+		else if (ret == -ENODATA)
+			ret = 0;
 		pipe_lock(pipe);
 
 		if (ret <= 0) {

-- 
2.53.0


