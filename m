Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6E5F7606D067
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:25:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nsyQrghQ
Received: by kanga.kvack.org (Postfix)
	id 7C10B6B060F; Fri, 18 Dec 2026 14:24:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 771F76B0610; Fri, 18 Dec 2026 14:24:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 639D46B0612; Fri, 18 Dec 2026 14:24:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 40AD66B060F
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:24:46 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id A78C5C09AB
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:24:44 +0000 (UTC)
X-FDA: 85558080888.01.3B3FFDE
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf19.hostedemail.com (Postfix) with ESMTP id BE8771A0014
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:24:42 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nsyQrghQ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797621883;
	b=joYZfxY75uLHhG7Ep4t/65Ji9GRZXl0eAPHG8ZXnc5QKfjm1IvwGs/RlxxCGqCCXHcdyLl
	b3miUvXJTOAitf99YRlo9jVowFGS6sw0QcEaZlPp3Cbu3SyXU8xx+4Zn9QItQiakA1W3LA
	Qohz5kZKoa/LjDkCHr9KAcPlAKmhHyI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621883;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qA34m6K1xF4COeDh8hslZa4QNAMlmyIN1tesH93MWMI=;
	b=szxNt/IvuVifXN8kjUp4zItO1N17snqk0Z0R5YAZJg1nxUTUuqS/1ClOYqdp6KuurRm98x
	jm8+lkmfIUYJwgQQWDDI/IUmtrUI0s8z9pPsoMG8dQt+UC//JyjIPBBsG3uRYM14aThDPJ
	xYYTE2IPB1lgqbvYZTtLhiaYa0Wn+ik=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nsyQrghQ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1BB15434B3;
	Fri, 18 Dec 2026 19:24:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB6F41F000DA;
	Fri, 18 Dec 2026 19:24:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621882;
	bh=qA34m6K1xF4COeDh8hslZa4QNAMlmyIN1tesH93MWMI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=nsyQrghQFw8+OSdrWlsxIrtZaszIcb3wamiEsnAg3k3hMUIOhu04gvWybngJE0WaQ
	 KUXFgadJ6pyiZo/ADyOA6ZClxfHHGUtdenf+npYKj9tgc0uGUAhq5+EUlbEEqsm9Qm
	 XSthkoPws5LdxEiUYYvHiHMuokZSYIHtXMJS41shKZ5fG7hv56jzIHWZl2O4fg58zZ
	 7io7HpovMpVYtiaUOOiBhigO1+LOwhyf6Itj8njVB0Ek6OO6mzHlNgotLwhLnbv9eq
	 OLVQ4WbJXnX6XLGEFBh+jgokwHY9sdHvX8NxDDFMhDFsxDc8+0FFt6YGNT2Ce7+ZqC
	 QKppyxuBahxAw==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:17:07 +0100
Subject: [PATCH RFC 69/83] pipe: reorder struct pipe_inode_info for the
 spinlock
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-69-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=7760; i=brauner@kernel.org;
 h=from:subject:message-id; bh=9/3XhOOd6JTch941KuvCC8LpTYKgR0PpMJVFFQNnDE0=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYcOdtl+janSaIROQ/tNrWi4WUWCLhGEh5jvE
 XefxbXN6lGJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWHDgAKCRCOsFbVPuyx
 LU4PD/9zrFz9lpXYp7ZLCKfdjpIFyrxrVvJbxbjsyXyeP4qD+rKgvhsVRUZ7ulgDarDpZ95eU3O
 Xgv7CAklZdSpZjB6A2psfMM9/xUOvATKOENgcWM+fL5ALyfPl4fCVxRm1qo0fj1xpa4uCiQChwJ
 rHM1u21OJglF+CVVi+cBml2wG7zOkJz+SG6v8vmAkO/ijV49VEWrIMPfM7ITqTQNS3u2Fh0Urbs
 kgtPCchTy12TMSP7sskbvWrToo1rF6hzdZx1Ikv0KxwTqXBb2KSKf2156s5vXezvYSrywZo9hym
 RzCD3i9YK0xsNgg8gHl7kTuHQFshvACafpTraqYQT/sxAns/LNZFE6yvpPyTcFnS99JlJUNMQjg
 FK85LV620xzMwbeeu8p/lgfaOGE6RK5nByGuMoONkXiMXVyZVCi0gAIJSIHQkZ/1gm0GCbgKX9F
 Qayrig/PNJtlIWDP9KnchRgtjAS8mC6kExdKUIVYRz1LqKmLlTGwHm9m3nAXR3n8IxlW+ku+6PD
 vMM1e9P0+jsoyXDU9X8Z9/rZ80tPM0uT/ItgaY4hdZs2/5MVw9KjQAGOtb2b1X8lMUMcGeKupRW
 TNOPqC4HLZS89fYiKfqiwGjekJa+QA5T60XS6tzTI7EP1rVVifE/r/NNZxwGnBR7jiFL+niD9er
 8Rea6zMrKJPALuA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: ktai6ed5i6thq6367rkt8zb6wsztdzsy
X-Rspamd-Queue-Id: BE8771A0014
X-HE-Tag: 1797621882-189570
X-HE-Meta: U2FsdGVkX1+8q8h+xYAvGe/aU/vGjyNrEDOgHqwo/EMiPADAORyeDs5i/0ZKQ3Wqyy/dpbh1Vd6si7PTwYr/zaquHojZPv9Hp0OhLuWYTKoE6SOkO0kCHfZ2Eu63him3oGx8cj2uBtxfMGJ2c9Fs+BPYAHeBWsXbqDymvGT2iO9o98TqXx+g1PisgXFeskH5sjD8uYvK/6o9H3y4oaOpetNn2u0mUjHoLC8tndDfASTrup0aIFWu7SFNDYgN0pVTsFT5X++nBfeZZVHl8cl2r3YOlvXUIEfRfpPgyfkYM2gHXFH8SzZFSjdciMdXGyUxOpZm4XLXUFnHFURW5XiJoC55eYP3rj32bpm0G16WIVmr9KqcbqEo8JCOnLXlzAOYpH49jJcE8NMN5Q9rO+osD/LU+U7Y8obUk4qiNIG7f+9uONGzZg7PEXylLuR3NRLx6x2g3oGnN9PNxiek4fU7x+uh1+Q65Q/Fu78+R2ESdPMLo4Q6S2KAIVQaymEpPVeBS+F78gKCmP3wXVC6txpMaqqAxypac91R7OiQg5djkyFVLyijsWG/lw9fDTtYzFxCV4NQi6VQ1M28SxOVP0KqlMOQUY291WQyNJ8rDKYRkLjDRQEFws/fQelCz/zMVjgbvrc06FvqV99+EsN/LSgbJnR68eVlKvsMzVZvdALSX1AlRQPHOOyIb82YZYTv/UHKiITMGEhSjbgNASCzsjDCRg3UEv+XxyKDg0U38TzPnG90AzJ082+kXIJ51//4HRIlUi5Jk3KgZEr+aKW8UY8AJAqHxy1f5e3o36dOpxts7VoV/QiL7gVGvKJdwxylBdzOaCOy3h3UUbuMXKDNdcq+5JFKSzjuG02wqNp7svd8z02ItOZNmq3Zjj8OaEUWXerIN3V9+Feas1TMh9fpJa7VYIBwDwnc9U9aD+T3UCqFgM2sLcYPU+497YJOiAFVrQNE6j1EsmMgCjH8mgrNBrF
 gt97oVpC
 7ZTqpvMaf4xVX3yPwp6GY7GhU8EqS74vPL8Jw7LZM1weUQO7u327fzCcoRdbWUTvUUrxd5Pk8zgZtEKUb8McGBHJGIuAhJwTK4l/sYELo7CyJ77SW1ZfzeBnEdhp9Kglbk7yA3JwXrDdwWB7PxPN/RNPeNPClgBUbPaqTEXuAcT5CsdNUbWiDEmOp6L6X9Wcltea3ldLENtFPIgZB2ljSZZ+uWa+td0SyjK/JqmtyfDUixKAjK1JS56k0JAIdK4kcgc9jAh8heHjuzUDks9mbEhSfhlRDrrbhIwplDvY/g1qNoSfJ+y3q+qVPqP4DOWQT7BFV+r+hbwL2kDkK3JkxpZpT4MFaUycOlb6hlX3+SL3EQ+eDZdIrOKBZXlgbO3JcI3lZHmJMS3OHwNuavv7roDAE+bFahkfoMYNd9ve5xOjaUxsUj+w3CvYl7y1yccprqoPjpq6VZsdLYdmM+QC8eeyEo88siqcZ0bKaPpgMsExLC5jyitNoznZU+gdcKGhwuytGfQAkP4vOqB0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The pipe lock is the first member of struct pipe_inode_info and as a
spinlock it is 16 bytes smaller. All members behind it moved up and
head and tail are on the cacheline of the lock now. Readers write to
tail and writers to head with the pipe lock held and every task that
spins on the lock reads that cacheline. That's pointless cacheline
ping-pong.

So we group the members by who uses them:

- The lock and the wait queues. pipe->user fills what is left of their
  cacheline. It is only used when a pipe is allocated, when its size is
  changed and when it is freed.
- What a read or a write looks at or changes with the pipe locked. This
  starts a cacheline of its own. The count of the page pool is behind it
  on the same cacheline, where it was before. A read or a write changes
  head or tail and takes a page from the pool or puts one back.
- What every read and write looks at and only fcntl() and ioctl()
  change. These are pipe->bufs, the fasync pointers and the watch queue.
- nr_accounted, r_counter and w_counter. Reads and writes don't use
  them.

pipe->wake_pending and pipe->note_loss would fit into the hole behind
the lock. But then the task that holds the lock writes to the cacheline
that all other tasks spin on. So we keep them behind pipe->flags.

pipe_struct_check() checks at build time that the members stay in their
groups like tcp_struct_check() does it for struct tcp_sock.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c                 | 49 ++++++++++++++++++++++++++++++++++++++++++++++-
 include/linux/pipe_fs_i.h | 33 +++++++++++++++++++++++++------
 2 files changed, 75 insertions(+), 7 deletions(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index 3ce7a79ab4e4..a3156a4c43e1 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -2685,10 +2685,57 @@ static const struct ctl_table fs_pipe_sysctls[] = {
 };
 #endif
 
+/*
+ * The fields of struct pipe_inode_info are grouped by who uses them, see there.
+ * If you move one you have to say so here.
+ */
+static void __init pipe_struct_check(void)
+{
+	/* The lock and the wait queues. */
+	CACHELINE_ASSERT_GROUP_MEMBER(struct pipe_inode_info, pipe_wait, lock);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct pipe_inode_info, pipe_wait, rd_wait);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct pipe_inode_info, pipe_wait, wr_wait);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct pipe_inode_info, pipe_wait, user);
+
+	/* What a read or a write looks at or changes with the pipe locked. */
+	CACHELINE_ASSERT_GROUP_MEMBER(struct pipe_inode_info, pipe_rw, head_tail);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct pipe_inode_info, pipe_rw, max_usage);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct pipe_inode_info, pipe_rw, ring_size);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct pipe_inode_info, pipe_rw, readers);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct pipe_inode_info, pipe_rw, writers);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct pipe_inode_info, pipe_rw, files);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct pipe_inode_info, pipe_rw, claimed);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct pipe_inode_info, pipe_rw, reserved);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct pipe_inode_info, pipe_rw, space_waiters);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct pipe_inode_info, pipe_rw, flags);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct pipe_inode_info, pipe_rw, wake_pending);
+#ifdef CONFIG_WATCH_QUEUE
+	CACHELINE_ASSERT_GROUP_MEMBER(struct pipe_inode_info, pipe_rw, note_loss);
+#endif
+	CACHELINE_ASSERT_GROUP_SIZE(struct pipe_inode_info, pipe_rw, 50);
+
+	/* Read by every read and write, changed by fcntl() and ioctl() only. */
+	CACHELINE_ASSERT_GROUP_MEMBER(struct pipe_inode_info, pipe_read_mostly, fasync_readers);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct pipe_inode_info, pipe_read_mostly, fasync_writers);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct pipe_inode_info, pipe_read_mostly, bufs);
+#ifdef CONFIG_WATCH_QUEUE
+	CACHELINE_ASSERT_GROUP_MEMBER(struct pipe_inode_info, pipe_read_mostly, watch_queue);
+#endif
+	CACHELINE_ASSERT_GROUP_SIZE(struct pipe_inode_info, pipe_read_mostly, 32);
+
+	/* Reads and writes don't use these. */
+	CACHELINE_ASSERT_GROUP_MEMBER(struct pipe_inode_info, pipe_cold, nr_accounted);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct pipe_inode_info, pipe_cold, r_counter);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct pipe_inode_info, pipe_cold, w_counter);
+	CACHELINE_ASSERT_GROUP_SIZE(struct pipe_inode_info, pipe_cold, 12);
+}
+
 static int __init init_pipe_fs(void)
 {
-	int err = register_filesystem(&pipe_fs_type);
+	int err;
 
+	pipe_struct_check();
+	err = register_filesystem(&pipe_fs_type);
 	if (!err) {
 		pipe_mnt = kern_mount(&pipe_fs_type);
 		if (IS_ERR(pipe_mnt)) {
diff --git a/include/linux/pipe_fs_i.h b/include/linux/pipe_fs_i.h
index 95c04ec2a508..ecb72b86958a 100644
--- a/include/linux/pipe_fs_i.h
+++ b/include/linux/pipe_fs_i.h
@@ -99,6 +99,7 @@ enum pipe_flags {
  *	@lock: spinlock protecting the whole thing
  *	@rd_wait: reader wait point in case of empty pipe
  *	@wr_wait: writer wait point in case of full pipe
+ *	@user: the user who created this pipe
  *	@pipe_index: the pipe indeces
  *	@note_loss: The next read() should insert a data-lost message
  *	@max_usage: The maximum number of slots that may be used in the ring,
@@ -112,46 +113,66 @@ enum pipe_flags {
  *	@claimed: number of buffers at the tail that a consumer has claimed
  *	@reserved: number of free slots that are reserved
  *	@space_waiters: number of tasks that sleep for space
+ *	@flags: PIPE_* bits, see enum pipe_flags
  *	@wake_pending: wakeups to perform when the pipe is unlocked
  *	@r_counter: reader counter
  *	@w_counter: writer counter
- *	@flags: PIPE_* bits, see enum pipe_flags
  *	@fasync_readers: reader side fasync
  *	@fasync_writers: writer side fasync
  *	@bufs: the circular array of pipe buffers
- *	@user: the user who created this pipe
  *	@watch_queue: If this pipe is a watch_queue, this is the stuff for that
  **/
 struct pipe_inode_info {
+	/* The lock and the wait queues. */
+	__cacheline_group_begin(pipe_wait);
 	spinlock_t lock;
 	wait_queue_head_t rd_wait, wr_wait;
+	/* Cold. It fills what is left of the cacheline of the lock. */
+	struct user_struct *user;
+	__cacheline_group_end(pipe_wait);
 
+	/*
+	 * What a read or a write looks at or changes with the pipe locked. It
+	 * starts its own cacheline so head and tail aren't on the cacheline of
+	 * the lock.
+	 */
+	__cacheline_group_begin(pipe_rw) ____cacheline_aligned;
 	union pipe_index;
 
 	unsigned int max_usage;
 	unsigned int ring_size;
-	unsigned int nr_accounted;
 	unsigned int readers;
 	unsigned int writers;
 	unsigned int files;
 	unsigned int claimed;
 	unsigned int reserved;
 	unsigned int space_waiters;
-	unsigned int r_counter;
-	unsigned int w_counter;
 	unsigned long flags;
 	u8 wake_pending;
 #ifdef CONFIG_WATCH_QUEUE
 	bool note_loss;
 #endif
+	__cacheline_group_end(pipe_rw);
+
+	/* Its count is on the cacheline of head and tail. */
 	struct anon_pipe_prealloc prealloc;
+
+	/* Read by every read and write, changed by fcntl() and ioctl() only. */
+	__cacheline_group_begin(pipe_read_mostly);
 	struct fasync_struct *fasync_readers;
 	struct fasync_struct *fasync_writers;
 	struct pipe_buffer *bufs;
-	struct user_struct *user;
 #ifdef CONFIG_WATCH_QUEUE
 	struct watch_queue *watch_queue;
 #endif
+	__cacheline_group_end(pipe_read_mostly);
+
+	/* Reads and writes don't use these. */
+	__cacheline_group_begin(pipe_cold);
+	unsigned int nr_accounted;
+	unsigned int r_counter;
+	unsigned int w_counter;
+	__cacheline_group_end(pipe_cold);
 };
 
 struct pipe_buf_operations {

-- 
2.53.0


