Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1074E607134E
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:24:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GlqKXmSS
Received: by kanga.kvack.org (Postfix)
	id B18DD6B0688; Fri, 18 Dec 2026 14:23:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AC8D06B0689; Fri, 18 Dec 2026 14:23:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 969A36B068A; Fri, 18 Dec 2026 14:23:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 214746B0688
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:23:11 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 64A3AA0964
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:23:09 +0000 (UTC)
X-FDA: 85558076898.13.2580AE8
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id A2342C0019
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:23:07 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GlqKXmSS;
	spf=pass (imf28.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797621787;
	b=t1rIZXkHks7e5fWtZ0cC5tGKA/w9HSpqDNUZ473wiMfVj0rFLd9hdjAxqXoM3uajefRd2F
	gLYZQcjU0d0jIxyVYupTH/pqK1qNhuUWKphSViiWejhLIQ0laVztNOkCENgTM9R5N82K/y
	UU5oMw/FmTyLT0c+OqPryNFvf8ujF5w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621787;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=azkQe/yFX1VzdWsALt48bGF+oEgzoucunkzZz/r9BCc=;
	b=s2Q8UQrtI3x7OaO8QlssUYP55ndR6b1IImXUDm/BtMaWr7t2budGscIlaJbASgoz/gMKDW
	fu78idJCelNj0tFw+fkwzS5r+JHuIbXLHT1cvoh/xYKpeMSiqFwE6AsxTgujW4b1qvAsgx
	NsBMDJvVEpSk7yctGwC6xhAfhwJ7srE=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GlqKXmSS;
	spf=pass (imf28.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 030E8411DA;
	Fri, 18 Dec 2026 19:23:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A678D1F000DC;
	Fri, 18 Dec 2026 19:23:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621786;
	bh=azkQe/yFX1VzdWsALt48bGF+oEgzoucunkzZz/r9BCc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=GlqKXmSSjifn5esgJ/i9EfxfShCyHoAMyfvU1TCipuNjhMbqtP3eaWBC6jODVxzB2
	 Vin0WYTFic8hL8z+8vkOtfGWpy7iixqxnxzlplvDRqT9h5w/VADHWFOgK7nHM6rsuF
	 xW9yF/Ehih3hlHMyNXC14J1IT5EyML+mABgtQcpnmvCzTzge5CYGNdX2wUYe4POiLw
	 f+ohnPipBwFpvWaufr0ms96ugZaIEA+ffqjmEiAm7DNP+8BiTWUPcHgLvKVmPWKd5U
	 lOZZoUIY1Nb437CXQ+mf6vj6khwYiYuOlRzV9oBXgAQe33LsP52h7lKk8DamqtB1X5
	 phws8MEzMzU3g==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:47 +0100
Subject: [PATCH RFC 49/83] pipe: add struct pipe_write_state
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-49-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5959; i=brauner@kernel.org;
 h=from:subject:message-id; bh=YxTO/Fv8LwbnTEGOH5Ox+i6lQ0aMivYVOWhsgz3q1JU=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYbthSTkwtre9bsTRajCadCn0JAlNM+z8Ldkj
 l2j9E3+6gGJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWG7QAKCRCOsFbVPuyx
 LSHTD/9//mPJV6Hbi5SfHQ1KLZAFRPDbNP10iCBxd2UVRKxcdIzWMxm3AC7hC0Q7EdijQxSznKx
 f8xH53jP6ye9s6/dmaJarpJV0MJthQqYwI1f+wPp/jXyV+62JHrX1GmKOpV8xHtJucZWEB/R2aA
 t+sUBY/gJsnz+Pw0rrtxOlpZSyR4mbPnPYJO0++CRFahFBFlhgKYtHALMB0Xkcmj1/IL6/XwjWc
 FeGEZw7b2PZmdjmOdP1jVE2BwOtwrUi0Jn2S4PomP48HRc0Nb6k9T4wfJ0EvuXMJLBBslcLDp1C
 Y7s27IwzE/ZeIGI1aSh0OxzdnQacUqTwQqw647F+P6k2Zbd53ChKmJMZnl1h2y8U89ULBP2Ol5A
 ZB6yayekKl+SNPkd2vjCwJMaPeVEUXZ3LQ/D/3hkiGD/qDl/DLosYsQHsPrD/IgCoIvXqGZkW3C
 FJsgLD6M8vW7H3O3y7cZW+fA8xQabq9iKlwJeK2LnrHlZBtzVtwl31Az5ug2qH1Qx+iSJLRjf7M
 NH5y9ltrWCkJ7HJXAevfChMGRgXPx7ccPL2FjsVv2i4eTaxOMdKMe/CNJd7622aWB8M3NaDB8FM
 EMfbIAoP1fNrO8KvJyA+zcnI9drVG+J0Swlq/PuOea+bBGif2pMvmPQ7rpJhCPKLmdEreTs6MiP
 Lv0u43grTbiwqgg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Stat-Signature: yobx8gsp9q4qws15jehjztind8fbgghk
X-Rspam-User:
X-Rspamd-Queue-Id: A2342C0019
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797621787-455971
X-HE-Meta: U2FsdGVkX18XbsENFJu5OcbWwTa6TW1wZ0E4lVbfhaQyV+0igi2z6zm+VJNjbu6eavVLOxWP1bN22aA6rkh2rOE/N9vftNoxB+/ZBAwt88fwm2lP+U7rmOSmRkLtj7Tu7JQNaZ+3gleDc2E4z9UbMx3adVx12TItRSmtuMvE51bQGL/aPafhfYxmjAlL3UKdTHEwNgcj7lo6h3sD31UX7knuH1WjjZd6As0bv8P0s17YNRq5CJmo8EYKWXiKOccxlM7O2zjRnHplcWI/RTelq/HQRCY3+dQSzx5I+0V29WJDJ0boXUnbxK20JvEyWAK7rk8mk7oIGCy9wXt3O8BfG7PHBb5eEMsa3cNKPWnRW5zd7KV5oBL6DWbbpQTNyR5GVqp5LNZr23MxuX4G548ong9n4FRltSAc2nPGD1KOjKDplMnr6YWsEE8gM0wqLQ+R9/gYe9KK9gPQDzHKPk3rXTNbNSOpPk0WUG5HZwYwK3c0iqsKr3P488ZVxbx5q1gzr3v+InmbqqS9EaRsQVckbLKVUtsTih/Sbz0fDr/rrgb+PHxgeWGg3vbgGNvmeipZMJ70G+etm2SYSAVLQIjBLxvyhhYhFoiq4Z4G01MNjWyOFOcP7QbWI25ucz3991QywwA61dn6eO3rCxuMyoGgd6gSiywyDQDTkeVTFGmLH19s0kit5i4W/JizQWdpdJV0v39G1gxdeK0qg4UtlD14O104Zw7MX2sTU2jlFRCdRnllV42I7vlsOWpK3BgowI4Ttz1TTo+ASQQI4oSN7XnB4eVQ0+7yogyZ3KlqHUbxgJardHt23AHgvAOYsXn4j96Czt3Ds2J5wqxzNvk2oYMulTCaTJQq3jjzogQeSwmUU31ldxfNjvHfDHri85xLv1N4XvUNTQ8IGhwDiAtPNh8cn8r60BfhTg3p9Ryudh60MtX+4VGgkBpDERiR5BBolpjQ+MKzw6/hnS6DGFEuVZx
 eZauSNxd
 Qkc6KWZxAvStasAnL2LA5xdqOh2E+diQ3ZorkIyBJc8P9HqCrFgkD8NDDFLIcl295E21IrTkl0DCnvm94P+TsWfjfWQY7jKL9+DOL1Fkc4BTjlEmeuJBSfNoRJybcqK5QsLJMihKIyuNhAFffaODEY3lGxACfx371h9j2zq2M/AHOy+MAPDSbfzNF5eUN2AEMzjz1dSZ76HQMkklTzfkOSfiTdWEYe4ggsVq9AZ4AQJGMwCQvF1Repe4bO4uakwKgRH3dGHP/jiavVtXQ1i01os4hCTcWSJwcCdL4W2JIKEPApGWJcDYdHiYf7KcE6YeJBfAf9LVXyJCk5xMuxnPKUzBa7Euf9d2oxiUW4XsvX1nWjc72cY8o4QmtQ8BVlVsuFy6NW/Y8ff5hVfiNSAYakq7pZ2C6nk+X/jcjhIxIT6XzB2xhIAFgTKHSPgf7XLo3WEl2wNkoFXBsRWH7MxMqJJN2jHNnjpjbEvc30Ll4+afy1/Cp+kCO/njbkupiYAlNckO6iDU91j1LRdA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

anon_pipe_write() keeps what it has written so far and the wakeups that
are due in local variables. Move them into a struct like the one that
anon_pipe_read() has. The next patches split helpers out of
anon_pipe_write() that need all of them.

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c | 71 ++++++++++++++++++++++++++++++++++++---------------------------
 1 file changed, 41 insertions(+), 30 deletions(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index 10ff77395a3d..c94fedcd1d67 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -1127,6 +1127,15 @@ static inline bool pipe_writable(const struct pipe_inode_info *pipe)
 	return !pipe_is_full_lockless(pipe) || !READ_ONCE(pipe->readers);
 }
 
+struct pipe_write_state {
+	struct pipe_inode_info *pipe;
+	struct file *filp;
+	struct iov_iter *from;
+	ssize_t ret;		/* what it has written, or an error */
+	bool was_empty;		/* the pipe was empty when it took the lock */
+	bool wake_next_writer;	/* it was woken up exclusively */
+};
+
 /*
  * A write to a pipe without readers gets SIGPIPE unless the caller opted out.
  */
@@ -1158,12 +1167,14 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 {
 	struct file *filp = iocb->ki_filp;
 	struct pipe_inode_info *pipe = filp->private_data;
+	struct pipe_write_state wr = {
+		.pipe	= pipe,
+		.filp	= filp,
+		.from	= from,
+	};
 	unsigned int head;
-	ssize_t ret = 0;
 	size_t total_len = iov_iter_count(from);
 	ssize_t chars;
-	bool was_empty = false;
-	bool wake_next_writer = false;
 
 	/*
 	 * Reject writing to watch queue pipes before the point where we lock
@@ -1195,7 +1206,7 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 	 * space for.
 	 */
 	if (anon_pipe_no_readers(pipe, iocb)) {
-		ret = -EPIPE;
+		wr.ret = -EPIPE;
 		goto out;
 	}
 
@@ -1207,25 +1218,25 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 	 * page-aligns the rest of the writes for large writes
 	 * spanning multiple pages.
 	 */
-	was_empty = pipe_empty(head, pipe->tail);
+	wr.was_empty = pipe_empty(head, pipe->tail);
 	chars = total_len & (PAGE_SIZE-1);
-	if (chars && !was_empty) {
+	if (chars && !wr.was_empty) {
 		struct pipe_buffer *buf = pipe_buf(pipe, head - 1);
 		int offset = buf->offset + buf->len;
 
 		if ((buf->flags & PIPE_BUF_FLAG_CAN_MERGE) &&
 		    offset + chars <= PAGE_SIZE) {
-			ret = pipe_buf_confirm(pipe, buf);
-			if (ret)
+			wr.ret = pipe_buf_confirm(pipe, buf);
+			if (wr.ret)
 				goto out;
 
-			ret = copy_page_from_iter(buf->page, offset, chars, from);
-			if (unlikely(ret < chars)) {
-				ret = -EFAULT;
+			wr.ret = copy_page_from_iter(buf->page, offset, chars, from);
+			if (unlikely(wr.ret < chars)) {
+				wr.ret = -EFAULT;
 				goto out;
 			}
 
-			buf->len += ret;
+			buf->len += wr.ret;
 			if (!iov_iter_count(from))
 				goto out;
 		}
@@ -1239,8 +1250,8 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 
 			page = anon_pipe_get_page(pipe);
 			if (unlikely(!page)) {
-				if (!ret)
-					ret = -ENOMEM;
+				if (!wr.ret)
+					wr.ret = -ENOMEM;
 				break;
 			}
 
@@ -1248,14 +1259,14 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 			copied = copy_page_from_iter(page, 0, len, from);
 			if (unlikely(copied < PAGE_SIZE && iov_iter_count(from))) {
 				anon_pipe_put_page(pipe, page);
-				if (!ret)
-					ret = -EFAULT;
+				if (!wr.ret)
+					wr.ret = -EFAULT;
 				break;
 			}
 
 			anon_pipe_buf_init(pipe_buf(pipe, head), filp, page, copied);
 			head++;
-			ret += copied;
+			wr.ret += copied;
 
 			if (!iov_iter_count(from))
 				break;
@@ -1270,13 +1281,13 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 		if ((filp->f_flags & O_NONBLOCK) ||
 		    (iocb->ki_flags & IOCB_NOWAIT)) {
 			pipe_set_nospace(pipe);
-			if (!ret)
-				ret = -EAGAIN;
+			if (!wr.ret)
+				wr.ret = -EAGAIN;
 			break;
 		}
 		if (signal_pending(current)) {
-			if (!ret)
-				ret = -ERESTARTSYS;
+			if (!wr.ret)
+				wr.ret = -ERESTARTSYS;
 			break;
 		}
 
@@ -1288,7 +1299,7 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 		 */
 		pipe->space_waiters++;
 		__pipe_unlock(pipe);
-		if (was_empty)
+		if (wr.was_empty)
 			wake_up_interruptible_sync_poll(&pipe->rd_wait, EPOLLIN | EPOLLRDNORM);
 		kill_fasync(&pipe->fasync_readers, SIGIO, POLL_IN);
 		wait_event_interruptible_exclusive(pipe->wr_wait, pipe_writable(pipe));
@@ -1296,11 +1307,11 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 		anon_pipe_prefill_and_lock(pipe, iov_iter_count(from));
 		pipe->space_waiters--;
 		head = pipe->head;
-		was_empty = pipe_empty(head, pipe->tail);
-		wake_next_writer = true;
+		wr.was_empty = pipe_empty(head, pipe->tail);
+		wr.wake_next_writer = true;
 		if (anon_pipe_no_readers(pipe, iocb)) {
-			if (!ret)
-				ret = -EPIPE;
+			if (!wr.ret)
+				wr.ret = -EPIPE;
 			break;
 		}
 	}
@@ -1312,7 +1323,7 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 	if (head != pipe->head)
 		pipe->head = head;
 	if (pipe_is_full(pipe))
-		wake_next_writer = false;
+		wr.wake_next_writer = false;
 	anon_pipe_trim_and_unlock(pipe);
 
 	/*
@@ -1326,12 +1337,12 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 	 *
 	 * PIPE_PSEUDO_EDGETRIGGER enables per-write wakeups, see pipe_poll()
 	 */
-	if (was_empty || test_bit(PIPE_PSEUDO_EDGETRIGGER, &pipe->flags))
+	if (wr.was_empty || test_bit(PIPE_PSEUDO_EDGETRIGGER, &pipe->flags))
 		wake_up_interruptible_sync_poll(&pipe->rd_wait, EPOLLIN | EPOLLRDNORM);
 	kill_fasync(&pipe->fasync_readers, SIGIO, POLL_IN);
-	if (wake_next_writer)
+	if (wr.wake_next_writer)
 		wake_up_interruptible_sync_poll(&pipe->wr_wait, EPOLLOUT | EPOLLWRNORM);
-	return ret;
+	return wr.ret;
 }
 
 static ssize_t

-- 
2.53.0


