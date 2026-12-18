Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4A9A4606B256
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:23:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Je3o8a5r
Received: by kanga.kvack.org (Postfix)
	id 60E5E6B067B; Fri, 18 Dec 2026 14:22:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 549B86B067D; Fri, 18 Dec 2026 14:22:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 411B26B067E; Fri, 18 Dec 2026 14:22:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id EA2A76B067B
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:22:36 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 4747BC09B0
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:22:36 +0000 (UTC)
X-FDA: 85558075512.29.38DCF78
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf04.hostedemail.com (Postfix) with ESMTP id 7F6804000E
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:22:34 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Je3o8a5r;
	spf=pass (imf04.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797621754;
	b=O/pabl8dW9+oITcLiD7xwdPYHAa81ced7J0WPUZ42JXzwGp0qkduU2JKgxrh9wgnjV8xqP
	GJ8liZkqynsaNc+Vi98uHZHnEsdn4p1pWXhqhln1P9t8rUMeP18qd9fGY0eiPwx+uTDIDO
	wAGKndv4yqDzdWOncXD49ZhPJdp83zM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621754;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=G80ThSoijhEr2cWSGbPbv3YNcDFyttw2EISfrPlcY1c=;
	b=tqjjsqeLtFz7dUUzxejsYr76r+D8o+fR/Q/5MBlYxT6LMNVSIUcTY6k/v9zHXNeUnuJGzI
	yMtFIpHCxE2hIwDM0B2LNrbDtOitDFsxl4JcqbS1EenCiCQmitiDEnNqURBWUJWQHgDQ7t
	HBtTIBbvWd87hKUrcdytUNSPj24zwlk=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Je3o8a5r;
	spf=pass (imf04.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0D9D160F94;
	Fri, 18 Dec 2026 19:22:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EBB11F000DB;
	Fri, 18 Dec 2026 19:22:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621753;
	bh=G80ThSoijhEr2cWSGbPbv3YNcDFyttw2EISfrPlcY1c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Je3o8a5r0AR4eYxY1CvDpGi4WrEWvUkjw+kCNcblRf53QsNwUIj2H3ctgw2lrXLC/
	 uFvZaYvLyWzFI8ddgWEWMQ4P8+dwebnm3gObdNrSNoNp3NWoyC9tSMcUuqK+3DSrkp
	 sZqDy0pKljWkuAIlY8F+LZVtLkQELxkGIO81qSAfzzP5+4GC6P4UBNMi0+N6hnhgiA
	 MZev7uKOhwX6NbeBw9LtgAYfzx/xiMyHX/jv5rYczVubuReZ5mzRCNyeHX8SXESNNS
	 B06PGvvUHy48GBuUi/hzs3GR8YHnV4ZpOWwXJ3ZwHACrmlAkPzGOei5zOrVY7CycLe
	 Ms/4QSi0gZXPQ==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:40 +0100
Subject: [PATCH RFC 42/83] pipe: add struct pipe_read_state
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-42-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5662; i=brauner@kernel.org;
 h=from:subject:message-id; bh=hk19CB8CL1hcZn+8WqPjU2od4VShwRKVD6JT3/ei/t8=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYbiFXIYCHlLzAJFoth/VDVBx8o1btI0m3/jw
 eFxDYrXf0mJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWG4gAKCRCOsFbVPuyx
 LS4nD/4nJgs5EPqeldvIpCRTl7dLaAYKQli/SmSK5lIHJs0Z1Dlynt9FzvBCLiJ3yKoomAJtD6X
 FNlpGgDOQGb0eqAuk4Pyv6qHFWeWa10wXliBlh7Bq1y8OMqSU82NU+pfp3pJprtv+wHJ1kEAqA8
 piIMX4NoIFzhJJYxzvDMrrLIgd917Z51Stn1ePm9zm0Y+OX4H5ld2FryOjx52kjVdlDsA6TZkG+
 sgtPA2papQTn7LczFnuR1Bue8YRVOjQ/Rj2hpQMmkAFJ0dFMAgIr4P4VGaLVDEdGf4F1yH8zqDx
 kwituIeNYOuztuRThbYvDd7E504aqzFATFK/LJEYJD5idWqs2t23O98UeVhETJWfEFZs+/gjJ9c
 SfYQTPCiVEUD9uUMsGzquBh36rpj/nhQ9s0b3WLWc7lAi/EF8C6Aiory+bwaTryZzSOJ185BWki
 W9waSFMIWxiX6U0jRc2K4D5ysX7xvvl8KpRFG8k4dbLBW540YdhPfpU+rXB+8RYQdA2glYUiMQN
 giNuMY2BcKgOekFkf0nAAVKE+hbhgs2SYwQVGkdrJbu52HFarTYICbmyCXQfnfM8dlRI4aRaNkh
 SREKxpqP5MfdKUmS+o6/Wz6UWvOZfRnlSKD85yZ3lTFIdfUv/ifJIKvfTqXf9iA9uIMPWdtLBi5
 MQpeBEx8qRyV1Mw==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 7F6804000E
X-Rspam-User:
X-Stat-Signature: r9niy9ot4anew8qy7xhxb9woz4yicc3n
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797621754-201536
X-HE-Meta: U2FsdGVkX18xeXyHmT4p7E8fwjggf23eTNpYLX9MeX40ozFu/XzsYOwCPeO+Bb0Pfm77feuVRBeSZ92I2UZQtERuTjYRGJJ4YU6hkBtts+/AjJJb+pe+nvBBWlIep/eUcnNfOS3Ja/o2px/4otyy+MdJN12O+we8sIDagzvbtUv2qADgLpiQxzErPP+aDdh5BCEg3Lp0GvB1c8To1b9PfkswOv0kjG7WkdlzHSf2kxK5uINJeIwELL5iPfRHS29sNTcqLSjKFpUXvzS0s795vz4KD5U0tN2jcOrAISQ2zHhKe5JmAG7ZhWGOgENlFdGzjdODiufMps4A8oF/JilLZ8cKTtEQX6GdAJYKSlkD1Z7bQUMRJLAaz8ZDrA8MpgAOzPmyctu8o70u8fh4dZQz6Mq7pIjEVg/+qkGtMuSKTIVyJW91pwMDvLKsFEC2YYOf56JHKtApN8G2oPirP93E35dbe+hILma4j+LJJIA4XCHSP9Fb/waVc5IFLnHg9LVc6KWLTzRNp7ztXVbiD4jK7lp3r8lQNM0QX5H4AaoBoYRqy/9J2aDpqteFz1uCihH3OSHBtS3ul7pHC7ovKpa5svkgSpv2R9GB2pxE6B97f0CJ1PpynXo7ZdTnlY/yOmloILI0ZuBmSouIx1vaNc+ezUnaM3DqwPgAQf3wVhwUdpqQKMrj7P7FK1A01+W2pPEepvhGstxUPC3uj37y86j0N6esIWjHVCw0P+/+JtMB+EGoHC/jnWEaKf1+rYx6gjPLLT5V09hcHQW3FObxtdYwOEkTzvbBkx4zQXVLaMUYlgGYjwK8kLechGrblnUGR0rpgA6afOVctvh+jEUf66qZGL03tqTDDW1a45RO7hcw/LKep1UxSIHzASWCyLk+w0bBVFbjZKYwu7Nkc6KdTPCc1tUa1+ZSXnhrTKY1cshRsexGPek0s1ptmpMgQkmQuNsu8N21sQP2gGZ09bMgTUc
 mdnwf86z
 KLuM+yTCHXKY8PJ4A81Llvdj5cpoCCxjhcCPZQzqH10lzPiAGr4k0wwecsxIiR6OTpq1PJ3RjjZScFKwLeNfDOAl79Qf5qthNN0/0szDRgsUkb4B+FF1rFl6V/lEj2hO+ExJufJiIyZ/rzv+5cJpacARUP69xHOAFKvLBruMeOIrIWqzIY07cSu4xOZ4lsnWsbyIf4Fd3IBH3NZjWJHycxoSFWN7iRUQXmq8tINjZSpxJzW1LuwtQSqN9D7gBqPECL/eJjIhwfyieY127eb1aQFahzYXYoBJxDNbp36C3qJXHxW09HEwgdXQxzF+Sd9DDpLUit6vEBjBhDIZ1hMy87DCh/7bDnEbJcWdw/Y+nLQzxK/idn7IwLoZU0uuONHg3ikrdERcVdU39gLuaxP9rHhLjqB1z1l8sphy7Lwm1/ialC0CQHVww25eYf5tGe+feW7uvCgJtW4+CMdw1qQVWMSfKRo0IhNHHZGRtbj0t5crYbxRJNRGoFscqTeNu+hM14HFz1KdvAJYDh6YyBGX22sJwRjw1sFtcGiN0FwNerDuMdHQVCHpEhDAp75QadNUxurBvKmxesvQgxak=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

anon_pipe_read() keeps what it has read so far, how much more it may
read and the wakeups that are due in local variables. Move them into a
struct. The next patches split helpers out of anon_pipe_read() that need
all of them.

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c | 82 +++++++++++++++++++++++++++++++++++----------------------------
 1 file changed, 46 insertions(+), 36 deletions(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index b81f44799922..f1169044acc4 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -725,6 +725,15 @@ int pipe_double_wait_unclaimed(struct pipe_inode_info *ipipe,
 	return 0;
 }
 
+struct pipe_read_state {
+	struct pipe_inode_info *pipe;
+	struct iov_iter *to;
+	size_t total_len;	/* how much more it may read */
+	ssize_t ret;		/* what it has read, or an error */
+	bool wake_writer;	/* it made space */
+	bool wake_next_reader;	/* it was woken up exclusively */
+};
+
 static inline unsigned int pipe_update_tail(struct pipe_inode_info *pipe,
 					    struct pipe_buffer *buf,
 					    unsigned int tail)
@@ -758,17 +767,18 @@ static inline unsigned int pipe_update_tail(struct pipe_inode_info *pipe,
 static ssize_t
 anon_pipe_read(struct kiocb *iocb, struct iov_iter *to)
 {
-	size_t total_len = iov_iter_count(to);
 	struct file *filp = iocb->ki_filp;
 	struct pipe_inode_info *pipe = filp->private_data;
-	bool wake_writer = false, wake_next_reader = false;
-	ssize_t ret;
+	struct pipe_read_state rd = {
+		.pipe		= pipe,
+		.to		= to,
+		.total_len	= iov_iter_count(to),
+	};
 
 	/* Null read succeeds. */
-	if (unlikely(total_len == 0))
+	if (unlikely(rd.total_len == 0))
 		return 0;
 
-	ret = 0;
 	__pipe_lock(pipe);
 
 	/*
@@ -788,9 +798,9 @@ anon_pipe_read(struct kiocb *iocb, struct iov_iter *to)
 		if (pipe->note_loss) {
 			struct watch_notification n;
 
-			if (total_len < 8) {
-				if (ret == 0)
-					ret = -ENOBUFS;
+			if (rd.total_len < 8) {
+				if (rd.ret == 0)
+					rd.ret = -ENOBUFS;
 				break;
 			}
 
@@ -798,12 +808,12 @@ anon_pipe_read(struct kiocb *iocb, struct iov_iter *to)
 			n.subtype = WATCH_META_LOSS_NOTIFICATION;
 			n.info = watch_sizeof(n);
 			if (copy_to_iter(&n, sizeof(n), to) != sizeof(n)) {
-				if (ret == 0)
-					ret = -EFAULT;
+				if (rd.ret == 0)
+					rd.ret = -EFAULT;
 				break;
 			}
-			ret += sizeof(n);
-			total_len -= sizeof(n);
+			rd.ret += sizeof(n);
+			rd.total_len -= sizeof(n);
 			pipe->note_loss = false;
 		}
 #endif
@@ -814,35 +824,35 @@ anon_pipe_read(struct kiocb *iocb, struct iov_iter *to)
 			size_t written;
 			int error;
 
-			if (chars > total_len) {
+			if (chars > rd.total_len) {
 				if (buf->flags & PIPE_BUF_FLAG_WHOLE) {
-					if (ret == 0)
-						ret = -ENOBUFS;
+					if (rd.ret == 0)
+						rd.ret = -ENOBUFS;
 					break;
 				}
-				chars = total_len;
+				chars = rd.total_len;
 			}
 
 			error = pipe_buf_confirm(pipe, buf);
 			if (error) {
-				if (!ret)
-					ret = error;
+				if (!rd.ret)
+					rd.ret = error;
 				break;
 			}
 
 			written = copy_page_to_iter(buf->page, buf->offset, chars, to);
 			if (unlikely(written < chars)) {
-				if (!ret)
-					ret = -EFAULT;
+				if (!rd.ret)
+					rd.ret = -EFAULT;
 				break;
 			}
-			ret += chars;
+			rd.ret += chars;
 			buf->offset += chars;
 			buf->len -= chars;
 
 			/* Was it a packet buffer? Clean up and exit */
 			if (buf->flags & PIPE_BUF_FLAG_PACKET) {
-				total_len = chars;
+				rd.total_len = chars;
 				buf->len = 0;
 			}
 
@@ -851,10 +861,10 @@ anon_pipe_read(struct kiocb *iocb, struct iov_iter *to)
 
 				tail = pipe_update_tail(pipe, buf, tail);
 				if (was_full && pipe_read_made_space(pipe))
-					wake_writer = true;
+					rd.wake_writer = true;
 			}
-			total_len -= chars;
-			if (!total_len)
+			rd.total_len -= chars;
+			if (!rd.total_len)
 				break;	/* common path: read succeeded */
 			if (!pipe_empty(head, tail))	/* More to do? */
 				continue;
@@ -862,11 +872,11 @@ anon_pipe_read(struct kiocb *iocb, struct iov_iter *to)
 
 		if (!pipe->claimed && !pipe->writers)
 			break;
-		if (ret)
+		if (rd.ret)
 			break;
 		if ((filp->f_flags & O_NONBLOCK) ||
 		    (iocb->ki_flags & IOCB_NOWAIT)) {
-			ret = -EAGAIN;
+			rd.ret = -EAGAIN;
 			break;
 		}
 		/*
@@ -874,10 +884,10 @@ anon_pipe_read(struct kiocb *iocb, struct iov_iter *to)
 		 * read.
 		 */
 		if (pipe->claimed) {
-			ret = pipe_wait_unclaimed(pipe, false);
-			if (ret)
-				return ret;
-			wake_next_reader = true;
+			rd.ret = pipe_wait_unclaimed(pipe, false);
+			if (rd.ret)
+				return rd.ret;
+			rd.wake_next_reader = true;
 			continue;
 		}
 		__pipe_unlock(pipe);
@@ -892,20 +902,20 @@ anon_pipe_read(struct kiocb *iocb, struct iov_iter *to)
 		if (wait_event_interruptible_exclusive(pipe->rd_wait, pipe_readable(pipe)) < 0)
 			return -ERESTARTSYS;
 
-		wake_next_reader = true;
+		rd.wake_next_reader = true;
 		__pipe_lock(pipe);
 	}
 	if (!pipe_has_data(pipe))
-		wake_next_reader = false;
+		rd.wake_next_reader = false;
 	/* Consumed buffers may have refilled the pool; trim it and unlock. */
 	anon_pipe_trim_and_unlock(pipe);
 
-	if (wake_writer)
+	if (rd.wake_writer)
 		wake_up_interruptible_sync_poll(&pipe->wr_wait, EPOLLOUT | EPOLLWRNORM);
-	if (wake_next_reader)
+	if (rd.wake_next_reader)
 		wake_up_interruptible_sync_poll(&pipe->rd_wait, EPOLLIN | EPOLLRDNORM);
 	kill_fasync(&pipe->fasync_writers, SIGIO, POLL_OUT);
-	return ret;
+	return rd.ret;
 }
 
 static ssize_t

-- 
2.53.0


