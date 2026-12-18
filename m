Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8508C606BF57
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:21:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KM7BsxlA
Received: by kanga.kvack.org (Postfix)
	id E205B6B05F3; Fri, 18 Dec 2026 14:20:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DCFF36B05F6; Fri, 18 Dec 2026 14:20:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CBF2A6B05F7; Fri, 18 Dec 2026 14:20:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 617FA6B05F3
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:20:37 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id D06881608BC
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:20:36 +0000 (UTC)
X-FDA: 85558070472.12.37AFAE6
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf19.hostedemail.com (Postfix) with ESMTP id 069511A0017
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:20:34 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KM7BsxlA;
	spf=pass (imf19.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797621635;
	b=0uua10JaWt74LYeh8T3MuqQP1AbnmGiTmrF90q1b+rZi7R7OOpXRQZRsqeinHDnerBKN91
	469EnRGWkwJ7jm+fYNhEr3uuNeryc1uIGGzn19nLzbLTvE81qROVaXkdtOK/kRZdvINJNA
	wi3DYjPMsdC+Hzq2etwU4zwkUkGJSP0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621635;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4U3rFtTtL1+tJhOvc6uW9XleMU+XQIFKY7X/EqZTM/M=;
	b=H4apx8q9s85LLVzGD0CuAld29QVkvilOoACDKU5a5rHaJeUefUf95UiUhmhILrGqTkhYRs
	zBzYe9gZerOxBdkUSgVEwqzOpBkvzckp3TkVoSanPQVytTuLR6K4VdZuKWNS3sGHme4GGZ
	LFIyb6flWS+6IMR4Rvo2hnj8E46dX2o=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KM7BsxlA;
	spf=pass (imf19.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 47D3841136;
	Fri, 18 Dec 2026 19:20:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E75CE1F000DB;
	Fri, 18 Dec 2026 19:20:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621634;
	bh=4U3rFtTtL1+tJhOvc6uW9XleMU+XQIFKY7X/EqZTM/M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=KM7BsxlAMuYeW8hDsCV0eX3OrwoLecmhbf+L1T5IC+Wr+I5VtOZAJ62YpKoKPyohA
	 ykfsn2XzUYCtarVZ2UMWIhUQfGuJtaNqXDckfzSj21MvAMvhJnAc6tdubiC7b79Hg3
	 hI8cXMzKFkAFVcHnlLoZDJ4QCg7REgU5Z9bSFaub9+Kp5DPHof0E2UF8U85uEc16WT
	 bsAZ61b5so3NFzIJp6G6OTF6tDwOiGa3p2rHRxtjxeLyD2UPWCbis/mYDAzQnl6X/f
	 svaFRZwB6A08QtFGXtN03Lh9Exhx9ufI99lNuWzhE3SwlpYVX7iKU6LSHVV9qUnfxV
	 gEA8oMyaooaxw==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:15 +0100
Subject: [PATCH RFC 17/83] pipe: add __pipe_lock() and __pipe_unlock()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-17-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=7292; i=brauner@kernel.org;
 h=from:subject:message-id; bh=TUkgtVlBkE4wZ8k0zPNkwx/sKRl60LM++HsoTlTNi2o=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYa5DhogNIMPm/W6ARinkLZU8YF+ldBfsg6ni
 zHJ9sixomOJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWGuQAKCRCOsFbVPuyx
 LRGUD/9KqEebbOp6WHET+qbrhtAYtcrLml+yCO1AS3QGM5gmvBMmiNMecKQ2db8OkikyhjDtkWH
 BeiULSMSIpLWKh5/IPBVOjvOjigepMegVwGkQAsey8nUnSCvqYnilCymybNvyIFneOQfliucXif
 1WBFPecFxiccgz73RbrKY17Y27ydyZ7r8hDBDyW7bAEVWHMBEtFQtKALNQkba1nxHxxgrhAuKVs
 tsOXzDFyBjKjNJKT9JlDnXsXfhm567edps6EDhXvMzNAm9B5OWby4Fg+AVKfP1/dIX2+RQCchOg
 BhkHGGhYEjuis46rp/gLzGJJxvcejJm6gakL3sp7iSr5eCLN9sxGTYnXOeKDHAitXJu9MUZVIxR
 gXPdh+MhoZCoaHtfEB5K8vYwybPeq0ojtoeXoVZpjvFPKtljLZGXu1oWaN916ota7vhla54FJF9
 IT0w6udo+WO/quOReaT6DnkHRfP/nxFuKvhOzkFQz1AG6RydIWfYSHoainxHswbWz+Ln4WX0v/E
 Z2BuoPNAlN8By1ZL4SJhJUMYQEEJaxFFjKQCWxO7fTnXR5cOqm0nsJIeSR6VNy4b1KMAZV8szCj
 Sg0/qqzDMTxPn0jRmN7+nKjo6F6HsEi0cAlTJldipKEU+GnvVX/zlC/Il9tpf+6mU7Axn1njh4s
 8WF+E3hN5xRKchA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 069511A0017
X-Rspam-User:
X-Stat-Signature: y85tpqonoydpnmae15o8c77kmrahgwj5
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797621634-443594
X-HE-Meta: U2FsdGVkX1/BpjQ9zwFH9yWI9Zp183fBUbl0+Bevu6ZDEATLlFniXNLhye/RC1YHZxjlYBsWq6KexW3VjmDub/89fkGXSZokQ45bhPbunn1E4AVdbq9U0FUZCy+6FIbhZqmZw7+Xtry7fMbOQ5EAZ6QTDxEiZdqptDuWrrvbB0et+C5LRSWvETawSpxUXZybQ1ns/VLMO1tkhLUk8auyYGEan78O4cTFOWDKocpKE0CGmxz50e+O9sIlVB/CK5PuGmC0FOdQGfcMmQ7hrfjOd7ydtgB+kDDzQsADPsw1rzOYjDr8OHS21oal9Bxo4quM36raFry03VBBh9p/bXLPtPZfTIOgZNNAHIxjZGDJWEhrvKuotaY/iqbxdF7V1eOymCsbh173iF1/P5Zr8CXw4Zkl1W0oP4N9Q5OyPCKcjEut6VMhQYSDjjUclz4V5CTxZcT74NWF4lXnUf65pMcOyeOSBgToJoaBLhYuJ97w1PLsE0wWts3i+gdVOh4KElOlRjdAvSPc7i6aygC9ejfFdJ0nbExtPP/nK5Jo014aIjMUwLZIGgWmSnM/rHOznCvfizNxivO6zB2V+6jgRqXJAbEWTvHdMBZ5tVu8CC2MLF7JKfWtIkWEv9Cqc2kJX/lGg2TPZbcM5Pnd4xsU7ggRBMAHqeOYzdoTIMMFJnhU37C5oB3MiuWCiJ69aqOqQilJbhIPhuWwWgBoWQ2iiQG+a6IzFp9U6UE47DUnX6TbF7g7r7g0hQkZnjy4V7D68ibgL6zhq83ejX5pRB9qn5fVTEf7C22pdXNmWmecMgSZfmWD50PVNJG/tzKI3+vVrYNuCfCPhAnXNcSBfXSH83FN32yvTBpasMesQGINz6Tju/1vdQ942k8CjXA0Oi3PjK2xgdZiXavt1cYEDN2vhQqoV1GKupWS86ui+cmW8EyhN/qZp8OLcU+kGKnJvIGaN3t7QMZcVtgFt3REW6RUsVj
 Z0/dbA9I
 VZuoCISW+ZAb4SnQK1UD1nCqcIj40P8oKyC/YSFO5jCi02RNFOFnZGni7DzZJfReR9RW2wcfEJGMJR00o8lS2ZX8u5K3Hbjf3nysxlHyZ/llmCDDwxSLGzfbocpTs0PX2HzoWtBqqMNeuN6zy504P9yMaZjPb9oc5F9WtBBgWa3vGJP6OmiV9Ru3ooi1hNV6TVuLn/k6XiJR9+SplYYXEkbS/0TF/zLVAKRBoF+IJG7dExeT71LV6utI0ROYGksr0AhSZmvrO5gMJnH3oAxatsIbQDtPQORTe7oEeFkxdkFWD6ZMWe2O5RZElOam2wxZoEQ4ZG7mdghIoX/MdHZQDnkxjWfGSikxAYv/EFIPKyh7EXTbnBBmr4V4DYL7i2rjQit2IMwWd56zgL2O/uvEYA/KZRVLlGJ1ucX0PLkqFyyEMJuZbcxC8XbeSireWFDOPTlwZNrnXQgz9L9bYmuy/e50YFQAQdlHkA2XN5BXfPdqCVuOAGh1IUPCTuvT/1t/UJyYn3f9Ypq0//JY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

fs/pipe.c takes and drops the pipe lock with mutex_lock() and
mutex_unlock() in all places where it knows that the pipe has files. Add
__pipe_lock() and __pipe_unlock() for that and let pipe_lock() and
pipe_unlock() call them. We had both from commit ebec73f4752b
("introduce variants of pipe_lock/pipe_unlock for real pipes/FIFOs")
until commit 85f273a6a1e4 ("fs/pipe: Convert to lockdep_cmp_fn").

wait_for_partner() drops the lock that fifo_open() took that way with
pipe_unlock() and takes it again with pipe_lock(). A FIFO always has
files so use the new helpers there as well.

This is in preparation for later patches where unlocking a pipe has to
do more than drop the lock and where the pipe lock becomes a spinlock.
With the helpers both only need to change in one place.

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c | 60 ++++++++++++++++++++++++++++++++++++------------------------
 1 file changed, 36 insertions(+), 24 deletions(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index 6cf7c995a6f3..46cc273ff094 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -86,17 +86,29 @@ static int pipe_lock_cmp_fn(const struct lockdep_map *a,
 }
 #endif
 
+/* pipe_lock() for a pipe that has files. */
+static __always_inline void __pipe_lock(struct pipe_inode_info *pipe)
+{
+	mutex_lock(&pipe->mutex);
+}
+
 void pipe_lock(struct pipe_inode_info *pipe)
 {
 	if (pipe->files)
-		mutex_lock(&pipe->mutex);
+		__pipe_lock(pipe);
 }
 EXPORT_SYMBOL(pipe_lock);
 
+/* pipe_unlock() for a pipe that has files. */
+static __always_inline void __pipe_unlock(struct pipe_inode_info *pipe)
+{
+	mutex_unlock(&pipe->mutex);
+}
+
 void pipe_unlock(struct pipe_inode_info *pipe)
 {
 	if (pipe->files)
-		mutex_unlock(&pipe->mutex);
+		__pipe_unlock(pipe);
 }
 EXPORT_SYMBOL(pipe_unlock);
 
@@ -159,7 +171,7 @@ static void anon_pipe_prefill_and_lock(struct pipe_inode_info *pipe, size_t len)
 	need = want - have;
 
 	if (!need) {
-		mutex_lock(&pipe->mutex);
+		__pipe_lock(pipe);
 		return;
 	}
 
@@ -171,7 +183,7 @@ static void anon_pipe_prefill_and_lock(struct pipe_inode_info *pipe, size_t len)
 		pages[n++] = page;
 	}
 
-	mutex_lock(&pipe->mutex);
+	__pipe_lock(pipe);
 	while (n && anon_pipe_prealloc_push(&pipe->prealloc, pages[n - 1]))
 		n--;
 
@@ -194,7 +206,7 @@ static void anon_pipe_trim_and_unlock(struct pipe_inode_info *pipe)
 
 	while (pipe->prealloc.count > PIPE_PREALLOC_KEEP)
 		excess[nexcess++] = anon_pipe_prealloc_pop(&pipe->prealloc);
-	mutex_unlock(&pipe->mutex);
+	__pipe_unlock(pipe);
 
 	while (nexcess)
 		put_page(excess[--nexcess]);
@@ -320,7 +332,7 @@ anon_pipe_read(struct kiocb *iocb, struct iov_iter *to)
 		return 0;
 
 	ret = 0;
-	mutex_lock(&pipe->mutex);
+	__pipe_lock(pipe);
 
 	/*
 	 * We only wake up writers if the pipe was full when we started reading
@@ -417,7 +429,7 @@ anon_pipe_read(struct kiocb *iocb, struct iov_iter *to)
 			ret = -EAGAIN;
 			break;
 		}
-		mutex_unlock(&pipe->mutex);
+		__pipe_unlock(pipe);
 		/*
 		 * We only get here if we didn't actually read anything.
 		 *
@@ -430,7 +442,7 @@ anon_pipe_read(struct kiocb *iocb, struct iov_iter *to)
 			return -ERESTARTSYS;
 
 		wake_next_reader = true;
-		mutex_lock(&pipe->mutex);
+		__pipe_lock(pipe);
 	}
 	if (pipe_is_empty(pipe))
 		wake_next_reader = false;
@@ -610,7 +622,7 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 		 * after waiting we need to re-check whether the pipe
 		 * become empty while we dropped the lock.
 		 */
-		mutex_unlock(&pipe->mutex);
+		__pipe_unlock(pipe);
 		if (was_empty)
 			wake_up_interruptible_sync_poll(&pipe->rd_wait, EPOLLIN | EPOLLRDNORM);
 		kill_fasync(&pipe->fasync_readers, SIGIO, POLL_IN);
@@ -667,7 +679,7 @@ static long pipe_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
 
 	switch (cmd) {
 	case FIONREAD:
-		mutex_lock(&pipe->mutex);
+		__pipe_lock(pipe);
 		count = 0;
 		head = pipe->head;
 		tail = pipe->tail;
@@ -676,16 +688,16 @@ static long pipe_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
 			count += pipe_buf(pipe, tail)->len;
 			tail++;
 		}
-		mutex_unlock(&pipe->mutex);
+		__pipe_unlock(pipe);
 
 		return put_user(count, (int __user *)arg);
 
 #ifdef CONFIG_WATCH_QUEUE
 	case IOC_WATCH_QUEUE_SET_SIZE: {
 		int ret;
-		mutex_lock(&pipe->mutex);
+		__pipe_lock(pipe);
 		ret = watch_queue_set_size(pipe, arg);
-		mutex_unlock(&pipe->mutex);
+		__pipe_unlock(pipe);
 		return ret;
 	}
 
@@ -779,7 +791,7 @@ pipe_release(struct inode *inode, struct file *file)
 {
 	struct pipe_inode_info *pipe = file->private_data;
 
-	mutex_lock(&pipe->mutex);
+	__pipe_lock(pipe);
 	if (file->f_mode & FMODE_READ)
 		pipe->readers--;
 	if (file->f_mode & FMODE_WRITE)
@@ -792,7 +804,7 @@ pipe_release(struct inode *inode, struct file *file)
 		kill_fasync(&pipe->fasync_readers, SIGIO, POLL_IN);
 		kill_fasync(&pipe->fasync_writers, SIGIO, POLL_OUT);
 	}
-	mutex_unlock(&pipe->mutex);
+	__pipe_unlock(pipe);
 
 	put_pipe_info(inode, pipe);
 	return 0;
@@ -804,7 +816,7 @@ pipe_fasync(int fd, struct file *filp, int on)
 	struct pipe_inode_info *pipe = filp->private_data;
 	int retval = 0;
 
-	mutex_lock(&pipe->mutex);
+	__pipe_lock(pipe);
 	if (filp->f_mode & FMODE_READ)
 		retval = fasync_helper(fd, filp, on, &pipe->fasync_readers);
 	if ((filp->f_mode & FMODE_WRITE) && retval >= 0) {
@@ -815,7 +827,7 @@ pipe_fasync(int fd, struct file *filp, int on)
 		if (retval < 0 && read_ret > 0)
 			fasync_helper(-1, filp, 0, &pipe->fasync_readers);
 	}
-	mutex_unlock(&pipe->mutex);
+	__pipe_unlock(pipe);
 	return retval;
 }
 
@@ -1156,10 +1168,10 @@ static int wait_for_partner(struct pipe_inode_info *pipe, unsigned int *cnt)
 
 	while (cur == *cnt) {
 		prepare_to_wait(&pipe->rd_wait, &rdwait, TASK_INTERRUPTIBLE);
-		pipe_unlock(pipe);
+		__pipe_unlock(pipe);
 		schedule();
 		finish_wait(&pipe->rd_wait, &rdwait);
-		pipe_lock(pipe);
+		__pipe_lock(pipe);
 		if (signal_pending(current))
 			break;
 	}
@@ -1204,7 +1216,7 @@ static int fifo_open(struct inode *inode, struct file *filp)
 	filp->private_data = pipe;
 	/* OK, we have a pipe and it's pinned down */
 
-	mutex_lock(&pipe->mutex);
+	__pipe_lock(pipe);
 
 	/* We can only do regular read/write on fifos */
 	stream_open(inode, filp);
@@ -1274,7 +1286,7 @@ static int fifo_open(struct inode *inode, struct file *filp)
 	}
 
 	/* Ok! */
-	mutex_unlock(&pipe->mutex);
+	__pipe_unlock(pipe);
 	return 0;
 
 err_rd:
@@ -1290,7 +1302,7 @@ static int fifo_open(struct inode *inode, struct file *filp)
 	goto err;
 
 err:
-	mutex_unlock(&pipe->mutex);
+	__pipe_unlock(pipe);
 
 	put_pipe_info(inode, pipe);
 	return ret;
@@ -1486,7 +1498,7 @@ long pipe_fcntl(struct file *file, unsigned int cmd, unsigned int arg)
 	if (!pipe)
 		return -EBADF;
 
-	mutex_lock(&pipe->mutex);
+	__pipe_lock(pipe);
 
 	switch (cmd) {
 	case F_SETPIPE_SZ:
@@ -1500,7 +1512,7 @@ long pipe_fcntl(struct file *file, unsigned int cmd, unsigned int arg)
 		break;
 	}
 
-	mutex_unlock(&pipe->mutex);
+	__pipe_unlock(pipe);
 	return ret;
 }
 

-- 
2.53.0


