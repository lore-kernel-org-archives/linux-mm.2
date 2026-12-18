Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 34803606BF5F
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:24:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GrOoLawq
Received: by kanga.kvack.org (Postfix)
	id DFF306B068E; Fri, 18 Dec 2026 14:23:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DAFC16B068F; Fri, 18 Dec 2026 14:23:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C9E866B0690; Fri, 18 Dec 2026 14:23:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 947226B068E
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:23:38 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 061A8C09B0
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:23:38 +0000 (UTC)
X-FDA: 85558078116.14.2A570CD
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id 3BD1FA0013
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:23:36 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GrOoLawq;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797621816;
	b=6t6s/Xhbrt7lTuw9wD5JSBSN1SHin6IgxKFhr/ldmqegzsFuRQndML8Lnx4dXDI85YLWfs
	t3+rar9LKyMoYsnsq9Lu/OAnOG8BsLaNac7vHGAsNV1kAKiKNc7LsZnBXE5bFwp9EwOFPe
	vwQMpbtqzrth6Ymt/Z8iW7gZ31rAKO0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621816;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=x63hEo52RXWFHZgFnXOeIoniqhmceZVHwQbpH6XqQAg=;
	b=LcxFlAcNbwLXa8dIwummJCWMYBQgQ/+c6mQnbjlVTr6MhWe2VoQVUj5vDXitXo51hGrFri
	mf279K6W+1Fqf98D6Fnu9qvWqrURQ/AN5o/DCec+h57G/IYexRzidpSf+APtXDeUf06paY
	uGh1A6I+UbYjujjiCFSFGgMsoT34S2U=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GrOoLawq;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C8D6D60F94;
	Fri, 18 Dec 2026 19:23:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 533441F000D9;
	Fri, 18 Dec 2026 19:23:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621815;
	bh=x63hEo52RXWFHZgFnXOeIoniqhmceZVHwQbpH6XqQAg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=GrOoLawqSxXH65LzekF1fWYd1w8Qz32sxQN5NVDeytyr5MFNnrsgH3K2w+7IDDfbL
	 DxN3cHp2vUzTskCRhDYl85tbDL1GvoBipy/yXP5dd+fsrIbQod/bBPSLRhGWkvs6e7
	 ThkEzgHteWyKc+hDvvUbHjB/+g0QyB49+xQ8qa/FrCNhNtWdbDHgkb8OCqApZxn/zh
	 RdiyuTN/uPjOIbTQSdLOgjPb4amhKcHXA1kni56Xc+V1g5w2a/jtBjIJvtd/k/fYb3
	 7LD1yZU8CbdQeknrvgWEGx88MitpNQVc7856g5BsLRihJGZUqiPEzheVTiu8ixmgty
	 CNnpZKFRHXtLA==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:53 +0100
Subject: [PATCH RFC 55/83] splice: add splice_batch_fill()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-55-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6805; i=brauner@kernel.org;
 h=from:subject:message-id; bh=n8Wy4rmUPOc+HPAGLprA/loRMmDNdH9HY2x3Ad1855A=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYb3mVCl+jYDc5RD06IB0AELNPcl0eabgRugP
 f/LslOTTFSJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWG9wAKCRCOsFbVPuyx
 LSTxEACVymjMwTJSAeLsC9GQRDNlQmZfMF5fQOxwy6cPpFnch4WTClqSNZoqVesuMV12lZYaKpw
 bgSZUu9Ry8jCZ/Kxy0HVIxXB3kWrbnFWdQOANKoo43o5JW/AjYKp120p/3O7UjvJNzlAWqCKB5j
 CInsmHckCXdY/L4YShFsNBtm8ygVs1GMBElNohNc+4pG4EibuBNqfEWGY47Xq4bw5UOgoh6WAPn
 3jEuUAmK5wBeYz6RyA2EVJxa5XxT1kn6pbVVO8QLzGAkrfPY34kN5yGglo/H1uuQkMdIoEEu82d
 RVcpWUDJFBmBDiQjjAGtfS48wAh57alAcqf4mIAczX9WzAY0i475422PFT9FwQCBpIFaTuDQyho
 n+J1OB09WZvG98Sa2NkhwofgcWfHqe0iKXLiDJeBac+n/76Dy0ailuozLaM0+jl9mi1Y93mdPZO
 6qR1KSjvhDJoU8HjWQF/B7cip1KvnxKxc+VI/f35HViZiv1xew7r5S3pcJ38b/5bz8VUfzquB/F
 6oJMKUWbeQrpFuzarJz/TDaVIqveSXkgSNgCqK6qrCsqA9zhO00WzfkWu+5DsYbSyjwbQxynt4m
 NRYQlidOKxq1ZVWMxM3Mz5GsEe2WsPL2Z2tcW5RPe84OiwDamN7FkeWubI/N7Jqf3+xPF8L/DqV
 AEBJiL06NLaXKaQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Stat-Signature: 3fpyb1tdgxgyto4o4u5rgrnau5nphdz7
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 3BD1FA0013
X-HE-Tag: 1797621816-51158
X-HE-Meta: U2FsdGVkX1+ZQQBs7YLSflb541IkQ2vcqxweu85W7J3UpoLiV6p6dPjjk8q74ENvQRKKr6rzaFVCAZVtUr5kAEdTHVZVYaZyW8azXHz4gmEiL2VHM6FpmRR6owmOu6o2i4vdT7Wjx++T0ri9opsllTXdB5IE84Me2PnioA5hvyQnt6LTVZx8GDQSG28nTHKevHihb61FM0b4d4CozRr/+jHFihlRF94wmmwtUyQ6NdN9av8L34r+8koqHl+vxuFl6rsuA5KYSvG38Ak1q9dBw5OodbJkBjP85ggpmmZumO8I6Txm6vKaarcOedi38g+nKgLF4uvANhSvP6tti2IdNQ1gmSDtxkZfSO7AEr2iegCC4FdtarhdcG6GUTbdrVGQwq2Fntn7gBY8dGc9yBSbet741fAPttPu8N3durJs8hi5Ft0JQVGfgCGMGAqyRk3NuRWg8wWJxi/HWD0YDKi+UHfazuRsdziDx6EfdO55tehkGQQVKc+o1nA3apo7BrsjtRyWtlFnxRXeSG+5ntGRP24pw/SLGJNnebBk1I4Zxr0MsvFEgPeewni4DXHaO64RXHFAR1MxmIxE/kL3ShFod5YDhjy6x0xW/xmQPwLUcryAzKturGymUaQLUPL0GJBG22HuLKwv9q6rmnrOm7tURaS9UNbiDHN7EctObG6BWw2SZ1zWw75iLxBI0J05afHquTSi535J1Of+NwOs3RrD15X9eTZK9n13gKcSyJIDt91/1pWkSHHwZoVsrrazF4KPCHreYWuqCqGlQI6YzyMNx8eNEEbyehB7NttTLn1WzPuKWDpIE6tCiW/LvpdzO0y6CmOSXupQoc3xJbgJXBQC3QputnK/MSF2o5pZxouzwtexXSBiqcAdxaHYC8BEM05pw1LwqpI3WrI1NE9mZKAB9RmkltFMHsO2LE38Rnh+SYbAsTgbexMvxgaGYIhQ1sTQsLBLaXy0o+b52GGCykT
 vLEtcG70
 fbp2DAJt2XOASbtuOav0UEVS50pOGu7+lFqa8il7Irkdwh/pv2bDvNdBS0R5agyvtcmxZzoOpHHK1CFbujGuJhRLtOZSnR86Stch+dOEBi/49An2iwdg+DYgrmM0LAqiN2VqeDMcfqrJrZrorfZ0gPKvR71GmQhRul25t/xEwxvSN/WI3WszTqQ3CGOLYNFXgb2DXIS+8KGevb9YT4jlN9brUR1mnpBFpAjHz2D+EY38qyNooKDPKFSEvpdVxMXho4cHPrIdsOd+qRM/b2h9USOuUh4MS0K+7s28Ry5ExRnqU53SOlYr1iCOUWDcb4OlDyOlocTJ4VfXNkgCiUELxetNg3tySx3N5jDkJ06msxo90m3hUxYB5p/sddEqRfd0US9gSsZxjMcs9wjFw08TUnBxxnSzWDQ+d2I/1xPwrE4Ae75n29faOG6rl1zdQvxPiAn6feEPFYqxVgcj6ZTMCxgTMcgoJ/PSshJEkURndgAyMRhgPmX0lvnghMgAUSfK8BP2h4BrZ7Gr3mMU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

iter_file_splice_write() and splice_to_socket() both collect the buffers
at the tail of the pipe in a bio_vec array before they write them out.
They collect them up to where the splice ends, as many as the array has
space for and as many bytes as the splice still wants, and skip the
buffers that hold no data. Add splice_batch_fill() for that and a struct
splice_batch that has the number of segments, their bytes and where the
batch ends.

Both confirm every buffer while they collect them. If that fails
iter_file_splice_write() gives up and splice_to_socket() still sends
the buffers before that one. That stays as it is here. The next patch
changes how buffers are confirmed for both of them.

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/splice.c | 132 ++++++++++++++++++++++++++++++------------------------------
 1 file changed, 66 insertions(+), 66 deletions(-)

diff --git a/fs/splice.c b/fs/splice.c
index 2a92b3463e4d..5d8192b6f006 100644
--- a/fs/splice.c
+++ b/fs/splice.c
@@ -618,6 +618,51 @@ ssize_t splice_from_pipe(struct pipe_inode_info *pipe, struct file *out,
 	return ret;
 }
 
+/* The buffers at the tail of a pipe that a splice writes out in one go. */
+struct splice_batch {
+	unsigned int nr;	/* segments */
+	unsigned int tail;	/* behind the last buffer */
+	size_t len;		/* bytes in the segments */
+};
+
+/*
+ * Note in @bvec what the buffers at the tail of @pipe hold, for a write of up
+ * to @sd->total_len bytes that ends at @sd->end. We take up to @max segments
+ * and skip zero-length buffers. Returns the error of a buffer that can't be
+ * confirmed. @b has the buffers before that one in that case.
+ */
+static __always_inline int
+splice_batch_fill(struct pipe_inode_info *pipe, const struct splice_desc *sd,
+		  struct splice_batch *b, struct bio_vec *bvec,
+		  unsigned int max)
+{
+	unsigned int tail = pipe->tail, n;
+	size_t left = sd->total_len;
+	int ret = 0;
+
+	for (n = 0; !pipe_empty(sd->end, tail) && left && n < max; tail++) {
+		struct pipe_buffer *buf = pipe_buf(pipe, tail);
+		size_t this_len = buf->len;
+
+		/* zero-length bvecs are not supported, skip them */
+		if (!this_len)
+			continue;
+		this_len = min(this_len, left);
+
+		ret = pipe_buf_confirm(pipe, buf);
+		if (unlikely(ret))
+			break;
+
+		bvec_set_page(&bvec[n], buf->page, this_len, buf->offset);
+		left -= this_len;
+		n++;
+	}
+	b->nr = n;
+	b->tail = tail;
+	b->len = sd->total_len - left;
+	return ret;
+}
+
 /**
  * iter_file_splice_write - splice data from a pipe to a file
  * @pipe:	pipe info
@@ -657,11 +702,9 @@ iter_file_splice_write(struct pipe_inode_info *pipe, struct file *out,
 
 	splice_from_pipe_begin(&sd);
 	while (sd.total_len) {
+		struct splice_batch b;
 		struct kiocb kiocb;
 		struct iov_iter from;
-		unsigned int head, tail;
-		size_t left;
-		int n;
 
 		ret = splice_from_pipe_next(pipe, &sd);
 		if (ret <= 0)
@@ -677,34 +720,15 @@ iter_file_splice_write(struct pipe_inode_info *pipe, struct file *out,
 			}
 		}
 
-		head = sd.end;
-		tail = pipe->tail;
-
 		/* build the vector */
-		left = sd.total_len;
-		for (n = 0; !pipe_empty(head, tail) && left && n < nbufs; tail++) {
-			struct pipe_buffer *buf = pipe_buf(pipe, tail);
-			size_t this_len = buf->len;
-
-			/* zero-length bvecs are not supported, skip them */
-			if (!this_len)
-				continue;
-			this_len = min(this_len, left);
-
-			ret = pipe_buf_confirm(pipe, buf);
-			if (unlikely(ret)) {
-				if (ret == -ENODATA)
-					ret = 0;
-				goto done;
-			}
-
-			bvec_set_page(&array[n], buf->page, this_len,
-				      buf->offset);
-			left -= this_len;
-			n++;
+		ret = splice_batch_fill(pipe, &sd, &b, array, nbufs);
+		if (unlikely(ret)) {
+			if (ret == -ENODATA)
+				ret = 0;
+			goto done;
 		}
 
-		iov_iter_bvec(&from, ITER_SOURCE, array, n, sd.total_len - left);
+		iov_iter_bvec(&from, ITER_SOURCE, array, b.nr, b.len);
 		init_sync_kiocb(&kiocb, out);
 		kiocb.ki_pos = sd.pos;
 
@@ -712,7 +736,7 @@ iter_file_splice_write(struct pipe_inode_info *pipe, struct file *out,
 		 * The write can take a long time so don't keep the pipe locked
 		 * for it.
 		 */
-		pipe_claim(pipe, tail - pipe->tail);
+		pipe_claim(pipe, b.tail - pipe->tail);
 		splice_unlock(pipe, &sd);
 		ret = out->f_op->write_iter(&kiocb, &from);
 		pipe_lock(pipe);
@@ -722,11 +746,11 @@ iter_file_splice_write(struct pipe_inode_info *pipe, struct file *out,
 			pipe_unclaim(pipe);
 			break;
 		}
-		if (unlikely(ret > sd.total_len - left)) {
+		if (unlikely(ret > b.len)) {
 			WARN_ONCE(1,
 				  "Splice Exceeded! ret=%zd tot=%zu left=%zu\n",
-				  ret, sd.total_len, left);
-			ret = sd.total_len - left;
+				  ret, sd.total_len, sd.total_len - b.len);
+			ret = b.len;
 		}
 
 		sd.num_spliced += ret;
@@ -782,59 +806,35 @@ ssize_t splice_to_socket(struct pipe_inode_info *pipe, struct file *out,
 
 	splice_from_pipe_begin(&sd);
 	while (sd.total_len) {
-		unsigned int tail, bc = 0;
-		size_t remain = sd.total_len;
+		struct splice_batch b;
 
 		ret = splice_from_pipe_next(pipe, &sd);
 		if (ret <= 0)
 			break;
 
-		tail = pipe->tail;
-
-		while (!pipe_empty(sd.end, tail)) {
-			struct pipe_buffer *buf = pipe_buf(pipe, tail);
-			size_t seg;
-
-			if (!buf->len) {
-				tail++;
-				continue;
-			}
-
-			seg = min_t(size_t, remain, buf->len);
-
-			ret = pipe_buf_confirm(pipe, buf);
-			if (unlikely(ret)) {
-				if (ret == -ENODATA)
-					ret = 0;
-				break;
-			}
-
-			bvec_set_page(&bvec[bc++], buf->page, seg, buf->offset);
-			remain -= seg;
-			tail++;
-			if (remain == 0 || bc >= ARRAY_SIZE(bvec))
-				break;
-		}
-
-		if (!bc)
+		/* What comes before a buffer that can't be confirmed is sent. */
+		ret = splice_batch_fill(pipe, &sd, &b, bvec, ARRAY_SIZE(bvec));
+		if (!b.nr) {
+			if (ret == -ENODATA)
+				ret = 0;
 			break;
+		}
 
 		msg.msg_flags = MSG_SPLICE_PAGES;
 		if (flags & SPLICE_F_MORE)
 			msg.msg_flags |= MSG_MORE;
-		if (remain && pipe_occupancy(sd.end, tail) > 0)
+		if (b.len < sd.total_len && pipe_occupancy(sd.end, b.tail) > 0)
 			msg.msg_flags |= MSG_MORE;
 		if (out->f_flags & O_NONBLOCK)
 			msg.msg_flags |= MSG_DONTWAIT;
 
-		iov_iter_bvec(&msg.msg_iter, ITER_SOURCE, bvec, bc,
-			      sd.total_len - remain);
+		iov_iter_bvec(&msg.msg_iter, ITER_SOURCE, bvec, b.nr, b.len);
 
 		/*
 		 * The socket can take a long time so don't keep the pipe locked
 		 * for it.
 		 */
-		pipe_claim(pipe, tail - pipe->tail);
+		pipe_claim(pipe, b.tail - pipe->tail);
 		splice_unlock(pipe, &sd);
 		ret = sock_sendmsg(sock, &msg);
 		pipe_lock(pipe);

-- 
2.53.0


