Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DA89C606D056
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:26:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nwGhi2dL
Received: by kanga.kvack.org (Postfix)
	id 12EAC6B0612; Fri, 18 Dec 2026 14:24:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0E1876B0613; Fri, 18 Dec 2026 14:24:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F12606B0614; Fri, 18 Dec 2026 14:24:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id BF90A6B0612
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:24:49 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 50A9F1607E0
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:24:49 +0000 (UTC)
X-FDA: 85558081098.15.77AD33B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id 7938D180010
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:24:47 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nwGhi2dL;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797621887;
	b=edhbO+NzyCMlGAjYl3F7p/h+lSuFadSfqh0JsGEj1jAk9Vje3R8/u/+Eone+TiA2HvBRMD
	tOgHQ89Lh+SiEOtrnpxQ66lmEXr92cTPUXYqG/+BBk3yA0RJvAXzVPJdTA6LCUuLjK4tah
	dGOGn4R7SXdhnGMn1iJZ4gZH5Y4Xf8s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621887;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+zE6D2/j3O4f8UeZxmdSYABEj6MoPSmZ1LUS4X+svN0=;
	b=RtetEahwfk4qHtqgoY01eLBU1OY4jI2E4ioES5XKvrRHZ7mA3wgp73ZYeHIa0oKuKH5d1g
	4jN6Y6JwHOSOvwhZ93qDxq6hkSLwrnQPwrlrfw/1z9kdA3oYslpu6Wiz1x2gBNMKsBND2v
	alyWLgAG3jzlB5DWxTzJRUI/trxJ6XU=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nwGhi2dL;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C8BFA437F5;
	Fri, 18 Dec 2026 19:24:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7895F1F000DC;
	Fri, 18 Dec 2026 19:24:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621886;
	bh=+zE6D2/j3O4f8UeZxmdSYABEj6MoPSmZ1LUS4X+svN0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=nwGhi2dLGvlGFtkLVuc1UyRWVZgciny8zmoLHxeZvHAAglwabUM+k6AIJllawnMEd
	 v2Ckr8yV4kcRLOqMy3zTKbrCJtmjFonfU4eKIu3PnLRFMv/H9cAlrn75tuI3m7b9tE
	 52pPsxaEhAM0e1U6lpwRvWoMaTffxxGYpZqZd+Y7e7D8yQ/3a7sLb5A0ERZyX7+i1u
	 7weGwUb7hkTVIcUCwNLeFkzMnMFXoX0gD1VfTmvdLD0CaN06QY8OisyRefoBpE0eze
	 105o0mNho5ZsjO/AcP8k6BAmigbl0H4JTOz1ue9Slf+P/Lq3c3KzJ0Jpf2IOnPBfUM
	 5BYnH8hz7nRSg==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:17:08 +0100
Subject: [PATCH RFC 70/83] pipe: skip the copy with the pipe locked if it
 keeps failing
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-70-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=10726; i=brauner@kernel.org;
 h=from:subject:message-id; bh=/WwetSj2PDRP0AqrKXpLkI9ISE/QabBSg02u8G6p0rY=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYcP5iY8SAZQNMgou8Qec5qkw4RO+Dqt0IGZG
 Ss2X5cM3riJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWHDwAKCRCOsFbVPuyx
 LV/zEAC5J7bB7r0td07Lebt/aJ3qBDIVCTfsqnsuHvAK5q/a4TM5NukcInrMCXEMl9LMS/B72a6
 P3ppr4L2JwGt1oTOQwIaGO6XmTtOWNKx/2gyzR3VnR+kTCXsNV/iIK3VKExqNHd3YW1fYS4ohpM
 2bIFOtMWnysUYbX5q0IjKoifnYg566PBuBwSADCLDA2nx7TA4sAt/HYLMnBK3Xtt5J/gFqzUw6V
 7XyfYeEzJgu8G6P8wuJlES8bJg4OP742or51r6c7BSjZgzoms1XL68/tbVCMtTr4DkDQEn5YGwT
 RWRLTdfuBNFP6q8XNiuSHKMxAuzcUphyotTdbRzJixYxN4tu3kiL14R/LQNMZkGz0c4uB7LMS6v
 9s05DzrYvljYvozjvxEnfnAQFwy4RyWfbLW/TG4tMjms4SZtOTjOqaV6h+oi758q9XVajEPIsV/
 6qCuQaazhwZwInI/nAxSSHpRtegp6gXVqTtJIEWuX6xK5ZakbAE8JWZwkvSetPSAbCwZs80sese
 8J2mlLACunyZO1ZtZujYqPrujm0GQMioxzy2lbA0O0Qyv8GazVyD7vOBGTjiQFFJCqto8b0xFqJ
 4BcyO04hXqfnh5B+XvIegajsuktQ5BQYP8ycB5FTi0tbcI9sylkYWVpoO+7zbQBzzMYRZndhuag
 88KP0Omu3NLh8hA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspamd-Queue-Id: 7938D180010
X-Stat-Signature: c4xddie95kmufw87gzo63uriizt6e834
X-Rspam-User:
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797621887-394718
X-HE-Meta: U2FsdGVkX1+cw85t8dEUbqoAPbatog3w3dtxtKOODwSO6CiEjmx4R/Z+DE2C7xshtHdv2osF6Q70EmBYFR3zD1FjWQnYDawb8hiGZiHb275RygxjktE39wQpr7XZjfeunKF5DMEEntr1F9Y1t18TGqQYWb4mgl22AduflsKpovBxiQg7u4K/y+iC95Gq6dIAfE2Rp+Ox+JVYVlXzbzlbKGyr3nE3rE+kiocONPrmsVRR97Dhsz86wep1aA+p3WhB54rTVDS7mZzQs8Z6OCzhyS+1IKN7NVpnOOvBygNXRXH2WgU7wu4didrQt31ZNiyj5VVjzFxZcxEuQ76tr5RyURfsHQNaxBFjgFaY+9bklrhzCQXD9xsJKJGxnRuVlo3LzFv5ejQMqVfSm9PDDOOE2hERaJIwAycgbJSgyXc5k4obs3nCt8LMiFCE/3SEZapxWHToN1RzVO3laQBoiXoFE8r92tylharlPHwDedR7Vy31ra/xkmrwZRqxGc0Yspo9kZ9821I9jliEFNkGWExYx0HOWWpZkPx+kTL1aQOEWqrK0aFix0evHxYKgyLwakFtTwx5fO0RWGG/gk6QAAuAAQ8cUZ+lxrL+wKkCmd4IrUFUWaUU7GFBSsaCie/6Hhfa2m6b2JGdfodcD5jHXFF+OCQq5s7wya9ZBtPNruD7SC+N0Uw8NpayuEwh9DgDOxHgYh52KupPoV+1hPXeAwJ998Hbj1jhWFpmIdndFDZ6A8EPvKSqpHFqyOOMJbY8hbSy5dOwGd0r/1LiE8apYoQ+GW6+YG3OEaWvQIKV31ytDLDu5fmFQr3j9Y5m4iJCLhFjj5O1TaI/KIZmvNPwYGAUmk1/vAfbGWUK5kmTfTcbORbKtzycEUqaw3cGpTJv1y/du9irY0JHelRyP1UAADdwBQXB9ZuiwSlc7mXRfNmriqeNdgAs/kBIMGUvX08nphQuPA3ZOP6mycPSBIh5sRA
 PKUK7k5Z
 orjYJBAIhoVUt3z6STHjGHzQK3BExmGXYmkngb+Hau8Kq6iPPrhd/Po78CcpC5Gq13cM5zCbFEU2VO8DhjOYCNjM0NIY8vRjznshMvvVnIsDDpC4LMDYX+C0UamGfRDyHesw9Jzk0r0lClLrbktyQZGWMGo4pceO9iqN/jbL1Pcuw78r1aJYPCMyg0t2TJLHn1Mh0cQqPSHw4lMWZaAfqSKz1QHfBmVvIYpS+ttDdBnLGmytYFKcjEYHkgptnSDhilRWjm49f1IJfuZAJqDoV6kqka0Vs+2j3g+cfJ6nBbl2SK8d85yjSDLeojeXHwVpN3vy7VVXDVJlFvsi82+cWjzd85Khpw+q7NjE3qmjjeXqWcGLTLUZ5/YX9RfralJDOOat3TSQMwvBjFRGkuA5sdMvdqZDPQo9/huXtePxc+rfZqpH3rsuHgleJUjmXh0wdHJ4/8g8EaCjirKXKawd6y4xoht/jj9TxErllMgr8bzJ3Uzm84kOGGK2x8AzkfKkWOBJm
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

read() and write() copy with the pipe locked and page faults disabled.
If the memory needs a page fault that copy comes up short and the call
copies again without the pipe lock where it takes the page fault. A
buffer that is touched for the first time does that once per page and
that's fine.

But some callers bring new memory with every call. For example,
Python's subprocess.run() reads the output of a child with one os.read()
after the other and each of them gets a new buffer. Such a caller has a
copy that comes up short with every call.

So we count for each side of a pipe how many consecutive calls had a
copy with the pipe locked that came up short. After two of them the next
call doesn't try and immediately copies without the pipe lock. A buffer
that is touched for the first time and a page that was reclaimed make
one copy come up short and the next call finds the memory there. Two
consecutive ones tell us that the caller brings new memory with every
call.

We can't tell when the memory is there again so a call has to try from
time to time. The first one tries after one call that didn't. Every time
that comes up short again twice as many calls don't try, up to 64. A
copy with the pipe locked that goes through ends all of it.

This is similar to how tcp_fastopen_active_should_disable() gives up on
TCP Fast Open for longer and longer after each failure and it limits
that to 2^6 as well. This way a caller that keeps bringing new memory
only has the failed copy once in 65 calls. Once the memory is there
again up to 64 calls copy without the pipe lock that didn't have to.

A read() counts once. After a copy that came up short it doesn't try
again. A write() counts every time it takes the pipe lock to copy.
Kernel memory needs no page fault. A copy to or from it is always tried
and doesn't reset the count.

The counts are two bytes for each side in struct pipe_miss. They go into
the group of fields that a read or a write looks at or changes with the
pipe locked. It is 54 bytes instead of 50 now.

On a machine with two EPYC 9965 a write() of 4 KiB and a read() of it
into memory that was never touched take 1330 ns without this series,
1757 ns without this change and 1359 ns with it. Python's
subprocess.run() takes 538, 558 and 528 us per MiB that it reads from a
child. A call whose memory is there checks two more bytes and the cases
that read and write such memory are level.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c                 | 95 ++++++++++++++++++++++++++++++++++++++++++++---
 include/linux/pipe_fs_i.h | 13 +++++++
 2 files changed, 102 insertions(+), 6 deletions(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index a3156a4c43e1..7f722732d3e2 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -734,6 +734,58 @@ void pipe_wake_writers(struct pipe_inode_info *pipe)
 	kill_fasync(&pipe->fasync_writers, SIGIO, POLL_OUT);
 }
 
+/*
+ * A copy with the pipe locked comes up short if the memory needs a page fault.
+ * Each side of a pipe counts the consecutive calls that this happened to in
+ * pipe->read_miss and pipe->write_miss. From PIPE_MISS_SKIP of them on the next
+ * call copies without the pipe lock immediately. The call after it tries again,
+ * and every time that comes up short twice as many calls don't try, up to 1 <<
+ * PIPE_MISS_SHIFT. A copy that goes through resets the count.
+ *
+ * A read counts once as it doesn't try again after a copy that came up short. A
+ * write counts every time it takes the pipe lock to copy. See "Page faults" in
+ * Documentation/filesystems/splice.rst.
+ */
+
+/*
+ * How many consecutive calls have to come up short before we skip the copy.
+ */
+#define PIPE_MISS_SKIP	2
+
+/*
+ * We skip up to 1 << PIPE_MISS_SHIFT calls before we try again.
+ */
+#define PIPE_MISS_SHIFT	6
+
+/* Should a call try to copy to or from @iter with the pipe locked? */
+static __always_inline bool pipe_try_locked(struct pipe_miss *miss,
+					    const struct iov_iter *iter)
+{
+	/* Kernel memory needs no page fault. */
+	if (likely(!miss->skip) || !user_backed_iter(iter))
+		return true;
+	miss->skip--;
+	return false;
+}
+
+/* A copy with the pipe locked came up short. */
+static noinline void pipe_copy_missed(struct pipe_miss *miss)
+{
+	if (miss->streak < PIPE_MISS_SKIP + PIPE_MISS_SHIFT)
+		miss->streak++;
+	if (miss->streak >= PIPE_MISS_SKIP)
+		miss->skip = 1 << (miss->streak - PIPE_MISS_SKIP);
+}
+
+/* A copy to or from @iter with the pipe locked went through. */
+static __always_inline void pipe_copy_hit(struct pipe_miss *miss,
+					  const struct iov_iter *iter)
+{
+	/* A copy to or from kernel memory says nothing about the next call. */
+	if (unlikely(miss->streak) && user_backed_iter(iter))
+		miss->streak = 0;
+}
+
 struct pipe_read_state {
 	struct pipe_inode_info *pipe;
 	struct iov_iter *to;
@@ -978,6 +1030,8 @@ anon_pipe_read(struct kiocb *iocb, struct iov_iter *to)
 		.to		= to,
 		.total_len	= iov_iter_count(to),
 	};
+	/* The last copy of this read with the pipe locked went through. */
+	bool hit = false;
 
 	/* Null read succeeds. */
 	if (unlikely(rd.total_len == 0))
@@ -1022,11 +1076,21 @@ anon_pipe_read(struct kiocb *iocb, struct iov_iter *to)
 			 * buffer to be confirmed with the pipe locked, and we
 			 * copy up to PIPE_HOLD_BYTES. Memory that needed a page
 			 * fault once likely needs more so we don't even try
-			 * then.
+			 * then, and neither if the reads before this one kept
+			 * coming up short.
 			 */
 			if (likely(!rd.unlocked && rd.ret < PIPE_HOLD_BYTES &&
-				   !pipe_buf_try_confirm(pipe, buf)))
+				   pipe_try_locked(&pipe->read_miss, to) &&
+				   !pipe_buf_try_confirm(pipe, buf))) {
 				written = pipe_buf_copy_nofault(buf, chars, to);
+				/*
+				 * A copy that comes up short is the last one
+				 * with the pipe locked.
+				 */
+				hit = written == chars;
+				if (unlikely(!hit))
+					pipe_copy_missed(&pipe->read_miss);
+			}
 			if (unlikely(written < chars)) {
 				/*
 				 * Copy this buffer and more without the pipe
@@ -1088,6 +1152,8 @@ anon_pipe_read(struct kiocb *iocb, struct iov_iter *to)
 		rd.wake_next_reader = true;
 		__pipe_lock(pipe);
 	}
+	if (hit)
+		pipe_copy_hit(&pipe->read_miss, to);
 	if (!pipe_has_data(pipe))
 		rd.wake_next_reader = false;
 	/* Consumed buffers may have refilled the pool; trim it and unlock. */
@@ -1261,7 +1327,7 @@ static __always_inline bool anon_pipe_write_locked(struct pipe_write_state *wr,
 						    mbuf->offset + mbuf->len,
 						    merge, from);
 		if (unlikely(bytes < merge))
-			goto undo;
+			goto missed;
 	}
 	while (iov_iter_count(from) &&
 	       !pipe_full(head, pipe->tail, pipe->max_usage)) {
@@ -1285,7 +1351,7 @@ static __always_inline bool anon_pipe_write_locked(struct pipe_write_state *wr,
 		bytes += copied;
 		if (unlikely(copied < PAGE_SIZE && iov_iter_count(from))) {
 			anon_pipe_put_page(pipe, page);
-			goto undo;
+			goto missed;
 		}
 		anon_pipe_buf_init(pipe_buf(pipe, head++), wr->filp, page, copied);
 	}
@@ -1295,8 +1361,12 @@ static __always_inline bool anon_pipe_write_locked(struct pipe_write_state *wr,
 	if (head != pipe->head)
 		pipe->head = head;
 	wr->ret += bytes;
+	if (bytes)
+		pipe_copy_hit(&pipe->write_miss, from);
 	return true;
 
+missed:
+	pipe_copy_missed(&pipe->write_miss);
 undo:
 	/* No one has seen it so the pages go back to the pool or are freed. */
 	while (head != pipe->head)
@@ -1433,6 +1503,16 @@ static bool anon_pipe_write_commit(struct pipe_write_state *wr,
 	return true;
 }
 
+/* pipe_try_locked() for a write. A full pipe only takes the merge bytes. */
+static __always_inline bool pipe_write_try_locked(struct pipe_write_state *wr)
+{
+	struct pipe_inode_info *pipe = wr->pipe;
+
+	if (likely(!pipe->write_miss.skip) || pipe_is_full(pipe))
+		return true;
+	return pipe_try_locked(&pipe->write_miss, wr->from);
+}
+
 /*
  * The write goes on without the pipe lock. We reserve the slots that the rest
  * needs, copy into our own pages and add them in one go, the first @merge bytes
@@ -1534,7 +1614,8 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 	for (;;) {
 		int error = 0;
 
-		if (unlikely(!anon_pipe_write_locked(&wr, mbuf, merge)))
+		if (unlikely(!pipe_write_try_locked(&wr) ||
+			     !anon_pipe_write_locked(&wr, mbuf, merge)))
 			error = anon_pipe_write_unlocked(&wr, merge);
 		mbuf = NULL;
 		merge = 0;
@@ -2709,10 +2790,12 @@ static void __init pipe_struct_check(void)
 	CACHELINE_ASSERT_GROUP_MEMBER(struct pipe_inode_info, pipe_rw, space_waiters);
 	CACHELINE_ASSERT_GROUP_MEMBER(struct pipe_inode_info, pipe_rw, flags);
 	CACHELINE_ASSERT_GROUP_MEMBER(struct pipe_inode_info, pipe_rw, wake_pending);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct pipe_inode_info, pipe_rw, read_miss);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct pipe_inode_info, pipe_rw, write_miss);
 #ifdef CONFIG_WATCH_QUEUE
 	CACHELINE_ASSERT_GROUP_MEMBER(struct pipe_inode_info, pipe_rw, note_loss);
 #endif
-	CACHELINE_ASSERT_GROUP_SIZE(struct pipe_inode_info, pipe_rw, 50);
+	CACHELINE_ASSERT_GROUP_SIZE(struct pipe_inode_info, pipe_rw, 54);
 
 	/* Read by every read and write, changed by fcntl() and ioctl() only. */
 	CACHELINE_ASSERT_GROUP_MEMBER(struct pipe_inode_info, pipe_read_mostly, fasync_readers);
diff --git a/include/linux/pipe_fs_i.h b/include/linux/pipe_fs_i.h
index ecb72b86958a..bae5e938dfd0 100644
--- a/include/linux/pipe_fs_i.h
+++ b/include/linux/pipe_fs_i.h
@@ -94,6 +94,16 @@ enum pipe_flags {
 	PIPE_CLAIM_WAITERS,
 };
 
+/**
+ * struct pipe_miss - copies with the pipe locked that came up short
+ * @streak: how many consecutive calls had one
+ * @skip: how many calls don't try before the next one does
+ */
+struct pipe_miss {
+	u8 streak;
+	u8 skip;
+};
+
 /**
  *	struct pipe_inode_info - a linux kernel pipe
  *	@lock: spinlock protecting the whole thing
@@ -115,6 +125,8 @@ enum pipe_flags {
  *	@space_waiters: number of tasks that sleep for space
  *	@flags: PIPE_* bits, see enum pipe_flags
  *	@wake_pending: wakeups to perform when the pipe is unlocked
+ *	@read_miss: the reads that couldn't copy with the pipe locked
+ *	@write_miss: the same for writes
  *	@r_counter: reader counter
  *	@w_counter: writer counter
  *	@fasync_readers: reader side fasync
@@ -149,6 +161,7 @@ struct pipe_inode_info {
 	unsigned int space_waiters;
 	unsigned long flags;
 	u8 wake_pending;
+	struct pipe_miss read_miss, write_miss;
 #ifdef CONFIG_WATCH_QUEUE
 	bool note_loss;
 #endif

-- 
2.53.0


