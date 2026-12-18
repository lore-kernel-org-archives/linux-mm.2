Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7B077606D056
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:25:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tv0JHdvU
Received: by kanga.kvack.org (Postfix)
	id 5C4E86B060B; Fri, 18 Dec 2026 14:24:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 576486B060D; Fri, 18 Dec 2026 14:24:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 48B6B6B060F; Fri, 18 Dec 2026 14:24:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 150196B060B
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:24:40 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 988D8A094D
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:24:39 +0000 (UTC)
X-FDA: 85558080678.19.74C872C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf10.hostedemail.com (Postfix) with ESMTP id C9953C0018
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:24:37 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Tv0JHdvU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797621877;
	b=p+E/TvphnvPqI254ib4lDHXmEAt2GIwWLxf7hefJOw1YG9Hj1gIGu4qDOOTtLczqKOoJL2
	R0NyKQsg+klJF0jqFkSWStgnsog0HyXeqi0sOykaOTGYvnyN1XhbAl9+x+Hi0fhAhaA82n
	+jlirPiC8XWC7Pwrkgcz2tHZurySoEI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621877;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=QYZ7EfZ/RvpJdN8B5vCQLEUaTPiZXu1tnOCY/Uhf2dA=;
	b=GW2XFXY+i6NnBtn+WfpD8dsEk7fZiT7QT1pgmwXKMUUMJy3rTjp0lAKp4LHWuGX0jm+L1t
	w5dBN9MmcCKkSY6Mz/D4wYP5kM1vOh8O8s71zKnUql/1iIWI5QtAc9jD0mROyPiagoT49z
	UivuCqXjD9c+lRULvBr+b6RKWADhGfU=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Tv0JHdvU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 727DB60F94;
	Fri, 18 Dec 2026 19:24:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDE6E1F000DB;
	Fri, 18 Dec 2026 19:24:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621877;
	bh=QYZ7EfZ/RvpJdN8B5vCQLEUaTPiZXu1tnOCY/Uhf2dA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Tv0JHdvUiZTYilTLnJnH1YdD3C+p/hcQzqGTz2c6Vr3su5EG3SVgIvoSjc5j0ZIls
	 57i1aaKz0hUxr02mVSs1PM/HEdZhL5jSM5dWmzWFSRRcBmvbq2l/OlV9FqfsqHt36z
	 4/er3eKerJIdrAiG88uLY0uGVuv/t1zYFLAsUxgayETaSWAckQQQl8B/yFTe0qLtn7
	 58UL4k97moxYNpdOtHNGV8AiX3x0dSiaimbwG67VLjafDq42G6uAvjZejqb6zKMGC9
	 svBwpm75nlZU82imkc3JVNI9Aptz/AfwVm4iEEsne6/mCGR0uDY5OLp0XGYtw3h7/Y
	 XGsTsNMSwQj5w==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:17:06 +0100
Subject: [PATCH RFC 68/83] watch_queue: post notifications with the pipe
 locked
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-68-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6831; i=brauner@kernel.org;
 h=from:subject:message-id; bh=k8e5b9edtrt21wKc4CR5Y99KdIUzMkZ9cSzQpxj/NAg=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYcMtZnsfKSK6XJkkU/PLdockGdAJkD67k7Sw
 /Kb4tFr97uJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWHDAAKCRCOsFbVPuyx
 LUngEADdbDZ9F5AmoXonPO9zq+EVNoANJMXAl9gSCOnczRImJIwzUnFTOhuV90t6LWTCaPP7zT2
 ++ykK+2PO6eiKL4gT01FqBzi5soDT17w8a5SYhC+v4jwvrFdy5BzsT9+7/zvUthi83m3QedcjGe
 ZDtX2CQ+pbcgMwyMBr2huypX7t4ElpjtX7k8Ue2U7tox4sh0cFB2/v5pAXEj2xW+X69C8womfyl
 p3Sl7GI+6h6LbSoob+7s5otTG2NS6Mia383aOWfHsfbQTgmrOK5T+LvcyDLkP5wU262gu4hBEYu
 z52FiFEl99mcM9q9LAVYMolkQTe085mRSAIzAyYqrUjTrkkoEUh+9LtEvSmcsxyS7EfsdhWxu3V
 lrncjPAfKX9TzlUUiNqs3uF/emOkrkW6ATwAt3HtMW3TsgLDk1SGbSHzS1PTVPoZYHgprNdOq7D
 RUxUHNyRJqprtZtXkAC7xulKtpUUMyMLTMqjX9/ArObMIchm58jIO7szv+fx/U5W/2Vc1Epp+1W
 3vu+lpg3n5HgY91OYPqWu5bTG9bdlZPwvA4meS2eX6G5cJAWd6LZ6sWF7dZMyM1MH1R8mNqHVkn
 993JisQpTm354pXIKXjcKAJzhuJIV1YYRIgt04xHvOmf/TAihCEh8WcIve12wz5XFXxrTMfmThX
 SSReNQp4v3X6ACg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: sn6g6n44ho7nngtpx3efnyad1dqzkmxo
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: C9953C0018
X-HE-Tag: 1797621877-627535
X-HE-Meta: U2FsdGVkX1+xEuP9E1zNe+0RM5UKe+/Gcclwk3+UlSGVK2c9oyxj9YuW01wf++9/yua2+ds+EOm2FDQvKdexWPUdUDLZtPSWKDMXoWPHcDuo+b2SQU/U27UnJUb6BVT4eE3VPvNZwX77vZAxHnL/0CMRea43SdCXRdylkRF0aggIl8v22Ku2R2RMsQv/Hpvlywj+iJHPzQRzDBPTi0uLS29o+B6p/xBSF36rpzQyStW32IW5M68h1WhTNL8en1kEAC/40+8/F6b0hfBlWVj3XdkZRMAxlvFprfBXdB4BbhqsaQeUpOKY1H1KazUFWwpj7g++dPc9by6s6WRJl+4uKJTJfzpyxdZx9bBnAikaFJA8XVq8iLZ9pE2rAR2ur6HTO0Jo10a5+NDCYiA/zGN3Jzb/GRrYi3zsXP29uHqemSJ/qsuQiJFoV81GSLeUeJpBhcF899koplHk8DUE8vhcuBtRxPxNG8+SmuzGyhQsncpU1Hb2mf/FVs5y44q8BEo20XCqSp+mDNQG8p682KyJ3CICQ3r31CS4yePe9rGT1WUJXKe6laiKB/NjYB1n5RViFl7A9ueGYoFh2SbfbEzu2N9rlikzK2p6m14Ar0ksN+NO5N3JAwZgorJhy9dEfYQza/n1XPDW8ObKVS0qahVzgxaY+1sp6iiotXv47KFPiJ8UHaF+BXyIVPTZfRu8MlTFY5n9H0bEZLJ7LvWvG4rvk90++ehX3ExxHhlWwFjIQsoV5VgG5NQ9Iv8g3NbJhstuwLFA1S8HAD9YTmIVcqKJeTHP8RoN617TNs43f9OxSdO+6tg3yqDpa5ZMbK5FUyonMW6yUyVv3YI0VblGDkx55IhN445OcXZqndlPb9UoiwSXsLD/+QBF4GqM/TnBdjAZ7a4PX8UspiGLLpFVuUYKqq1sAuUxNbTL/+wp8ClKyE6GL0ea1qTreEkr115xk18tegQjfHMp7jUTu+g9spS
 My5OqQMF
 X35VhWeFKm5jORpx9IYhUOEy8cGbTs3kxQPn0lluK3Am9iAmZUDrgjNIUYaKn4sbeJiJotnMQumLeWpM69+1AEVgd7eF51hXupT4HVkHC9kAnZzrnuZ6pqY3XlFxglbhXBhXlzUjyIjnTY4HzVL6qdbDIudw47BU/hllRyAK76Xo4IoWMkhC49hMdd17PqIotZ0bkT1Hogr3ipbgC2QK3Dlwm5wEi2Z+W571tWNgyjo6PJ1RzJiIxXM53DkzFBJ2sWdLBJYptnpyeONyvZcswW3JZMHmQJgg8bDFEDbqQSx4bcrdYEgNsu0gwheqe4KrIb25yKxOG1JLXB602VkgJbjrGq7j3ZmQYt3KOMqJgjr1VEcane56f6MhCmB2Urt3cKxIFCsY21aFtEeQln7a8keaqrYi1mun70SQPC6gK8D6ldWETfdP6oQxA2IOHfkISjI5XtE6N8DRP5leWj17nHa9pn1sXM0FP9F++gM493EJqXrDk8mQczZUmwj51wciWccD4t9X6OMWpS0AM2nZoBPOC4gxrV6KFeO8KymKrOlcVTa4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since commit c73be61cede5 ("pipe: Add general notification queue
support") the ring of a pipe that is a watch queue has a second lock.
Notifications are posted without the pipe mutex so
post_one_notification() takes pipe->rd_wait.lock and so does every
caller that moves the tail or replaces the ring of such a pipe. Now that
the pipe lock is a spinlock we can let post_one_notification() take it
instead and wake the readers once the pipe lock is dropped.

So the head of a watch queue doesn't change under the task that has the
pipe locked anymore. Read the head without a barrier in read() and in
pipe_end() and store it without one in post_one_notification(). And
treat a watch queue like any other pipe in pipe_wake_claim_waiter().

Note that interrupts stay enabled with the pipe lock held. This means
notifications can't be posted from softirq context or with a lock held
that is taken in softirq context anymore. That's fine as the keyring
code is the only user of watch queues and it adds notifications from
process context with nothing but sleeping locks held.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c            | 42 +++++++++---------------------------------
 fs/pipe.h            |  5 +----
 kernel/watch_queue.c | 13 +++++++------
 3 files changed, 17 insertions(+), 43 deletions(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index d569ee250813..3ce7a79ab4e4 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -569,8 +569,7 @@ static struct task_struct *pipe_wake_claim_waiter(struct pipe_inode_info *pipe)
 	struct wait_queue_entry *wait;
 	bool handoff = false;
 
-	/* Lockless: a watch queue adds to its pipe without the pipe lock. */
-	if (pipe_is_empty_lockless(pipe))
+	if (pipe_is_empty(pipe))
 		return NULL;
 
 	spin_lock_irq(&pipe->rd_wait.lock);
@@ -775,8 +774,7 @@ static void pipe_read_set_end(struct pipe_read_state *rd)
 {
 	if (rd->unlocked && rd->ret)
 		return;
-	/* Read ->head with a barrier vs post_one_notification() */
-	rd->end = smp_load_acquire(&rd->pipe->head);
+	rd->end = rd->pipe->head;
 	rd->unlocked = true;
 }
 
@@ -840,26 +838,11 @@ static inline unsigned int pipe_update_tail(struct pipe_inode_info *pipe,
 {
 	pipe_buf_release(pipe, buf);
 
-	/*
-	 * If the pipe has a watch_queue, we need additional protection
-	 * by pipe->rd_wait.lock because notifications get posted with only
-	 * that lock, not the pipe lock
-	 */
-	if (pipe_has_watch_queue(pipe)) {
-		spin_lock_irq(&pipe->rd_wait.lock);
 #ifdef CONFIG_WATCH_QUEUE
-		if (buf->flags & PIPE_BUF_FLAG_LOSS)
-			pipe->note_loss = true;
+	/* Notifications are posted with the pipe locked as well. */
+	if (pipe_has_watch_queue(pipe) && (buf->flags & PIPE_BUF_FLAG_LOSS))
+		pipe->note_loss = true;
 #endif
-		pipe->tail = ++tail;
-		spin_unlock_irq(&pipe->rd_wait.lock);
-		return tail;
-	}
-
-	/*
-	 * Without a watch_queue, we can simply increment the tail
-	 * without it - the pipe lock is enough.
-	 */
 	pipe->tail = ++tail;
 	return tail;
 }
@@ -913,7 +896,7 @@ static noinline int anon_pipe_read_unlocked(struct pipe_read_state *rd)
 	__pipe_lock(pipe);
 
 	/* Writers may have added to what may be a new ring. */
-	head = smp_load_acquire(&pipe->head);
+	head = pipe->head;
 	tail = pipe->tail;
 	for (i = 0; i < copied; i++) {
 		unsigned int old_tail = tail;
@@ -1016,8 +999,7 @@ anon_pipe_read(struct kiocb *iocb, struct iov_iter *to)
 		/* This may drop the pipe lock so look at the pipe after it. */
 		if (!anon_pipe_read_loss(&rd))
 			break;
-		/* Read ->head with a barrier vs post_one_notification() */
-		head = smp_load_acquire(&pipe->head);
+		head = pipe->head;
 		tail = pipe->tail;
 
 		if (!pipe_empty(head, tail) && !pipe_claimed(pipe)) {
@@ -1060,8 +1042,7 @@ anon_pipe_read(struct kiocb *iocb, struct iov_iter *to)
 				/* More to do? The pipe may look different now. */
 				if (!rd.total_len)
 					break;
-				/* Read ->head with a barrier vs post_one_notification() */
-				if (pipe_empty(smp_load_acquire(&pipe->head), pipe->tail))
+				if (pipe_is_empty(pipe))
 					break;
 				continue;
 			}
@@ -2414,16 +2395,13 @@ int pipe_resize_ring(struct pipe_inode_info *pipe, unsigned int nr_slots,
 	if (!bufs)
 		return 0;
 
-	spin_lock_irq(&pipe->rd_wait.lock);
 	mask = pipe->ring_size - 1;
 	head = pipe->head;
 	tail = pipe->tail;
 
 	n = pipe_occupancy(head, tail);
-	if (nr_slots < n + pipe->reserved) {
-		spin_unlock_irq(&pipe->rd_wait.lock);
+	if (nr_slots < n + pipe->reserved)
 		return -EBUSY;
-	}
 
 	/* Every buffer keeps its index so head and tail stay as they are. */
 	for (; n; n--, tail++)
@@ -2440,8 +2418,6 @@ int pipe_resize_ring(struct pipe_inode_info *pipe, unsigned int nr_slots,
 		pipe->nr_accounted = nr_slots;
 	}
 
-	spin_unlock_irq(&pipe->rd_wait.lock);
-
 	/* This might have made more room for writers */
 	wake_up_interruptible_poll(&pipe->wr_wait, EPOLLOUT | EPOLLWRNORM);
 	return 0;
diff --git a/fs/pipe.h b/fs/pipe.h
index d06313f9399f..134feb8376bb 100644
--- a/fs/pipe.h
+++ b/fs/pipe.h
@@ -52,10 +52,7 @@ static inline bool pipe_has_data(struct pipe_inode_info *pipe)
 static inline unsigned int pipe_end(const struct pipe_inode_info *pipe,
 				    unsigned int end)
 {
-	/*
-	 * READ_ONCE() as a watch queue adds to its pipe without the pipe lock.
-	 */
-	unsigned int head = READ_ONCE(pipe->head), tail = pipe->tail;
+	unsigned int head = pipe->head, tail = pipe->tail;
 
 	if (pipe_occupancy(end, tail) > pipe_occupancy(head, tail))
 		return tail;
diff --git a/kernel/watch_queue.c b/kernel/watch_queue.c
index 7629a65e0514..d26598fce01d 100644
--- a/kernel/watch_queue.c
+++ b/kernel/watch_queue.c
@@ -100,7 +100,7 @@ static bool post_one_notification(struct watch_queue *wqueue,
 	unsigned int head, tail, note, offset, len, nr_notes;
 	bool done = false;
 
-	spin_lock_irq(&pipe->rd_wait.lock);
+	spin_lock(&pipe->lock);
 
 	head = pipe->head;
 	tail = pipe->tail;
@@ -128,19 +128,20 @@ static bool post_one_notification(struct watch_queue *wqueue,
 	buf->offset = offset;
 	buf->len = len;
 	buf->flags = PIPE_BUF_FLAG_WHOLE;
-	smp_store_release(&pipe->head, head + 1); /* vs pipe_read() */
+	pipe->head = head + 1;
 
 	if (!test_and_clear_bit(note, wqueue->notes_bitmap)) {
-		spin_unlock_irq(&pipe->rd_wait.lock);
+		spin_unlock(&pipe->lock);
 		BUG();
 	}
-	wake_up_interruptible_sync_poll_locked(&pipe->rd_wait, EPOLLIN | EPOLLRDNORM);
 	done = true;
 
 out:
-	spin_unlock_irq(&pipe->rd_wait.lock);
-	if (done)
+	spin_unlock(&pipe->lock);
+	if (done) {
+		wake_up_interruptible_sync_poll(&pipe->rd_wait, EPOLLIN | EPOLLRDNORM);
 		kill_fasync(&pipe->fasync_readers, SIGIO, POLL_IN);
+	}
 	return done;
 
 lost:

-- 
2.53.0


