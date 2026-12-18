Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 35AAE607765A
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:22:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gfbOcKdM
Received: by kanga.kvack.org (Postfix)
	id 7E1916B0663; Fri, 18 Dec 2026 14:21:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 790E96B0665; Fri, 18 Dec 2026 14:21:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 67FCD6B0666; Fri, 18 Dec 2026 14:21:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 2F11A6B0663
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:21:39 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 4D3D9A0955
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:21:38 +0000 (UTC)
X-FDA: 85558073076.12.A07C1AA
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf11.hostedemail.com (Postfix) with ESMTP id 7608040012
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:21:36 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gfbOcKdM;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797621696;
	b=PZPddUFPtCqRMXnWXxxgVa5w8xuc5VrS/WuWej+oySrcOHXvdATGTF1vo+HOlbjUJA1C2b
	USt97SBrMKxuSBVTCMkDG/TpZAqWGEql362z6k2Y1wpZstIPvhuLBoO/Ad3K34/fKdJ4i2
	S73dl9yzY1SanxcAWpykkrDcr3xb+qQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621696;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ASbtblzLXY1ksnPsxmoU/+hoe0QlgAHrSBMxeYHG+Z8=;
	b=TKRjk0yyWqcxnGeCRR1+eNmbEge8/gzSjVzsOD8Gmfp2qm/mPHF4fsYzL3jNPIL6Mkkur8
	5tKFlzgG+nQGAL2Y2URcelno9jCom1QFgvWE/U4fDVL8v4A6B9DEsEeuue/BOu1fKPGeYh
	sJM9COY5jDI+FbXTU2NGvmeqQDg8UMo=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gfbOcKdM;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C46BD43DBC;
	Fri, 18 Dec 2026 19:21:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76F931F000D9;
	Fri, 18 Dec 2026 19:21:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621695;
	bh=ASbtblzLXY1ksnPsxmoU/+hoe0QlgAHrSBMxeYHG+Z8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=gfbOcKdMhi4Qv984J62bEg2O4Mz/mILWK2jlfNcMkluXUkrYv9bRUdbS5EctWMW3k
	 jm5WEnHmvhpD20n0VBa/2640Z1nF6+XX7yAWUgHDX/TgbbTWMPSiPX+L97UD39l812
	 Kk4ZP44cw1dX8L8Y+nbMqkHOnrUIJ4pivvFpRmbYonKNUywlyU1QW/JGly7gmruoGf
	 WRHLzOAcTe0T2dvboDeqKUUuBU2dFLKeYFiqQEevQV7uiXHhFwbbxOo9k4AXlHp2PD
	 HEcuTU2Y4A9QnzcXS4OXC3s2qw4SmaCxAoRJUXKXnlaW0BFj8bJW/rS7fZj6Uxq4iQ
	 kymvHM36JO96w==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:28 +0100
Subject: [PATCH RFC 30/83] pipe: leave a slot for each task that waits for
 space
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-30-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=7182; i=brauner@kernel.org;
 h=from:subject:message-id; bh=5xs279TFlO8YH8N4vTLdT09+zYvWGRLjyx1XkXlAon8=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYbOY1W3OpCR7kOhYvPlh4/MLekLZj3WY8xOO
 NieSdJDJ0GJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWGzgAKCRCOsFbVPuyx
 LYAWD/wPtILesenfgLvPFSAkRf4tydWa0PoHhbq1TbRPU48o/Yvjle1Ht0q+t7/FBoqLeUvOGSN
 tosykn8FZMX5hPLUjqLYeC8W62gcsvaQWRQGPBX6D6ZiQfGO0XJ6I9DA7e+14yxTKb27jY/FbH3
 lWR/Z3uqQ9nkJKQUIR8q5xemT5zJCydJVFonE55bH4Xnfj+eUq51WF+vee7Ka14ZDWw7t24/BVB
 RE/pXL4mfzrrotdzEa62wRG0nElqclw2OWnHAF/t+CeERmjcKrdsrQcPGU7N5rR1uQT3nnPjlP2
 PglP5URtfekhfI2y5sUW3g/FF48tKjbTV61G3kbVSVfq5aq/XcCmqKrui1QPwdfqKt5xHCw4WKU
 CPKQ95nb2xyuK+2ggZMAMcYIxzVqKNhEZV5lIz+jaBkWrmT+DhHbCcpnuHPjvZBTni5ViQrvWA/
 gylIGBQ3oHoaN8uD4hFu6JYr13ixFWzaV3iyE+dtuJb5BAz8Bs3WFc6I4d82NkAHX+5J8G/llmq
 jf70OsTo3AE+X6qsZMEMZ0IalOo0U/uLCIL9w9z6XXT6Q17p4LeHn6oF83FnS1C0NEN7h5BZNF0
 zgs+2eVB6a4sjxb2XrBDu7Y1BjoJbTZP/j3vWXhLGlpCLovVmFjAlFKKptErWtsZ4BxyTMPxjNn
 oFZ+SCTjTwcuyaA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Stat-Signature: 7gium9c1mc6cj4shfucad499g6twphmf
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 7608040012
X-HE-Tag: 1797621696-167749
X-HE-Meta: U2FsdGVkX18Lr8blOH9BieP32QSOFsMrYVzrsPDfX7eF4B/c3eGwehUqK2vUiTI2rBA3NR4dMk84PanIB1jOuSpWXeCBjHRX+6+d18phr/RE6hzv7fkDp5lQWQvUYuRK8r4nxKQVXlHBGx0gCyAuhH7IXcLFJwwU7GoCJZHUyPPEusvR4Kllaeot0hzAL9n+15wuW+bGggbQHGjNfAeQGndh/G5qnKMQdyE6zr9jzYI0TkL4CquiKCPtk6f0Ojf9zW+FPpBCrrEtuhdb23pv1SsrVmqXqI4RO0wejgmmdX746Bj2tbpBj2b11PelNzU9wIw2Qn8TEwQOM/3JMMPDB5OrxXruyv082/BBFhiI2AM/p1bkremYMnwFW1nf57a8aZCGUQFlvar6R6G0ipDqRIgbh339kxOQaL8tY0WFR7jjdKBTSMD0lZ7WLZeftKOqBUKfo6HM563vkIXcbzr21KSrroK3YPhaFbGed1epQBRF7kYRdPxE21qrf2ng+Cpfqv8cI3bBI3jRHqJjUO6UvvP/wYH/sBIU0jhG0as/6/xohEjdJwGFE41LL8MhWeot1O/ANimnLnHZgVoSYuQqWuuMW1k0YenbSKvrQC5GQ0rVjG/4MEjqpFTEZNX8nPnyp1VjKUtEsInh6pkVgYlee+zYZGCnW99IyHzgi6Qaqz6nzEUxMFfoWnpt1g2tNuhKmSMGXfe1yfamy2wttmdGluxRUSVZdycavz7cCiL9qBg7wOnGVQ5hRLiuIcF5Nk9IeviJC/zXte0It6iqP3RDkFiv7cKYbtLT27pVISz04M0LHCzX7MTc+0fs6SXxHLiSPY0LiYT3P4JHr6XDlV1jCZGGbOk/R7pgXWBBIs4+ObLVDNITA+6rNiJNn62XHNL5soVkjsn6woOGctmt06QllNcCrMU6wzl1cpGavr5wKGaY9clycFhT6CKmPQ398rWOKwsbq9O0PuxBaOAC5rZ
 vyWLq9Cf
 Mny4PdCCOYjoEKJbbm5l47Hq6eBAV2H3e7xYOyelKbJN79dp6U3AmJUIYq3xgAOEmDBvXZbwFpqX/wqPcMXYQXUqpw5666xZ+tBQnZHPnFIvhsQ9XbJ72I7ard82LO+R3fdjOEGrHiuQOqHhH18VHMhOgE6O9BihbKjcMc8XQ3ZSVIuPsc8GdhrPjuiyf6jv3JZY02jTrcP9VrSgOJ+BEhMtF+PMEW0FoRw166BRqmbdcaVBuQ8UO8foBHSmMs3p5Y9Q24z5dYINj/I9QibN9ibAPR/kuK15TuGQxcIADtk2E19MS1vBB05atrHqrldb+GARQMOObt3zwmx8sgXc0i4AuFrVDzUY0Mm8D4NoZJys5M2t3Us0eroIfsZX5I2bLmXk8FmE96GY6m1PGYalEGO4isjTGBByXqksB6l9q0n0NWZC9lKLhbVop63c5lwyeGAzAKmrg+kJE8lDx9JiSwED/aodzq89aOVpI
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A reservation shouldn't take all of the space when a task waits for it.
The tasks that sleep for space are woken when there is some and look for
it without the pipe lock. A splice() that is immediately called again
has taken its next reservation at that point. If that were all of the
space every time they would never get any. With the pipe locked for the
read we got that from the mutex. A task that waited for it ultimately
got it.

So a task that sleeps for space counts itself in pipe->space_waiters
until it has the pipe lock again and pipe_reserve() leaves a slot for
each of them. We leave up to half of the free slots so the splice gets
its share as well. That's the rule that XFS has for a new caller at its
log grant heads. It gives the tasks that wait there a chance at the
space first (cf. xlog_grant_head_check()). The tasks that sleep for
space are woken when a reservation ends or a reader makes space during
one like the tasks that were told that there is none.

tee() and splice() between two pipes look for space in the output with
only that pipe locked and drop the lock to take both. If they had to
sleep for that space they still count until they hold both locks.
splice_lock_pipes() takes both locks for them.

Note that a task that doesn't sleep for space gets no slot. A task that
is told to retry because of O_NONBLOCK or by poll() is woken when there
is space and has to be faster than the next reservation. This includes
all writes through io_uring. A socket does the same for a task that
writes to it that way. Currently, such a caller ultimately gets the pipe
because it sleeps on the pipe lock whatever it requested.

We increment the count with the pipe locked before the lock is dropped
so a task that reserves can't miss it. We decrement it when the lock is
held again. A task that was woken still counts until then. This causes a
wakeup that we didn't need and a reservation is a slot smaller than it
had to be.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c                 | 25 ++++++++++++++++++++++---
 fs/splice.c               | 11 ++++++++++-
 include/linux/pipe_fs_i.h |  2 ++
 3 files changed, 34 insertions(+), 4 deletions(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index cc459c682aa6..8f2702de11c0 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -336,10 +336,25 @@ static unsigned int __pipe_reserve(struct pipe_inode_info *pipe, unsigned int nr
 	return nr;
 }
 
+/*
+ * Returns how many of the free slots of @pipe, which is locked, a fill may
+ * take. We leave a slot for each task that sleeps for space, up to half of
+ * them.
+ */
+static unsigned int pipe_fill_slots(const struct pipe_inode_info *pipe)
+{
+	unsigned int free = pipe_free_slots(pipe);
+	unsigned int sleepers = pipe->space_waiters;
+
+	if (unlikely(sleepers))
+		free -= min(sleepers, free / 2);
+	return free;
+}
+
 /* Reserve up to @nr free slots of @pipe, which is locked. */
 unsigned int pipe_reserve(struct pipe_inode_info *pipe, unsigned int nr)
 {
-	return __pipe_reserve(pipe, min(nr, pipe_free_slots(pipe)));
+	return __pipe_reserve(pipe, min(nr, pipe_fill_slots(pipe)));
 }
 
 /* Give back the @nr slots that pipe_reserve() returned. */
@@ -392,7 +407,7 @@ void pipe_end_reserve(struct pipe_inode_info *pipe)
 	if (pipe_is_full(pipe))
 		return;
 	marks = pipe_clear_nospace(pipe);
-	if (marks & BIT(PIPE_NOSPACE))
+	if ((marks & BIT(PIPE_NOSPACE)) || pipe->space_waiters)
 		pipe->wake_pending |= PIPE_WAKE_SPACE;
 	if (marks & BIT(PIPE_ASYNC_NOSPACE))
 		pipe->wake_pending |= PIPE_WAKE_SPACE_SIGIO;
@@ -407,7 +422,7 @@ static bool pipe_read_made_space(struct pipe_inode_info *pipe)
 {
 	if (likely(!pipe->reserved))
 		return true;
-	return pipe_clear_nospace(pipe);
+	return pipe_clear_nospace(pipe) || pipe->space_waiters;
 }
 
 static inline unsigned int pipe_update_tail(struct pipe_inode_info *pipe,
@@ -752,6 +767,7 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 		 * after waiting we need to re-check whether the pipe
 		 * become empty while we dropped the lock.
 		 */
+		pipe->space_waiters++;
 		__pipe_unlock(pipe);
 		if (was_empty)
 			wake_up_interruptible_sync_poll(&pipe->rd_wait, EPOLLIN | EPOLLRDNORM);
@@ -759,6 +775,7 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 		wait_event_interruptible_exclusive(pipe->wr_wait, pipe_writable(pipe));
 		/* The read that made space has trimmed the pool. */
 		anon_pipe_prefill_and_lock(pipe, iov_iter_count(from));
+		pipe->space_waiters--;
 		was_empty = pipe_is_empty(pipe);
 		wake_next_writer = true;
 		if (anon_pipe_no_readers(pipe, iocb)) {
@@ -1321,9 +1338,11 @@ void pipe_wait_readable(struct pipe_inode_info *pipe)
 
 void pipe_wait_writable(struct pipe_inode_info *pipe)
 {
+	pipe->space_waiters++;
 	pipe_unlock(pipe);
 	wait_event_interruptible(pipe->wr_wait, pipe_writable(pipe));
 	pipe_lock(pipe);
+	pipe->space_waiters--;
 }
 
 /*
diff --git a/fs/splice.c b/fs/splice.c
index 0de4f51e7f0c..bcb35643fcc8 100644
--- a/fs/splice.c
+++ b/fs/splice.c
@@ -1613,11 +1613,14 @@ static int ipipe_prep(struct pipe_inode_info *pipe, unsigned int flags)
 
 /*
  * Wait for data in @ipipe and for space in @opipe if we can and lock both
- * pipes. Returns 0 with both pipes locked or an appropriate error with neither.
+ * pipes. If we found space with the lock of @opipe held we count as sleeping
+ * for it until both pipes are locked. Returns 0 with both pipes locked or an
+ * appropriate error with neither.
  */
 static int splice_lock_pipes(struct pipe_inode_info *ipipe,
 			     struct pipe_inode_info *opipe, unsigned int flags)
 {
+	bool counted = false;
 	int ret;
 
 	/*
@@ -1633,6 +1636,10 @@ static int splice_lock_pipes(struct pipe_inode_info *ipipe,
 	if (pipe_is_full_lockless(opipe)) {
 		pipe_lock(opipe);
 		ret = wait_for_space(opipe, flags);
+		if (!ret) {
+			opipe->space_waiters++;
+			counted = true;
+		}
 		pipe_unlock(opipe);
 		if (ret)
 			return ret;
@@ -1644,6 +1651,8 @@ static int splice_lock_pipes(struct pipe_inode_info *ipipe,
 	 * could deadlock (one doing tee from A -> B, the other from B -> A).
 	 */
 	pipe_double_lock(ipipe, opipe);
+	if (counted)
+		opipe->space_waiters--;
 	return 0;
 }
 
diff --git a/include/linux/pipe_fs_i.h b/include/linux/pipe_fs_i.h
index 8dd3ccca0c81..cdea5cfb0d4d 100644
--- a/include/linux/pipe_fs_i.h
+++ b/include/linux/pipe_fs_i.h
@@ -107,6 +107,7 @@ enum pipe_flags {
  *	@writers: number of current writers of this pipe
  *	@files: number of struct file referring this pipe (protected by ->i_lock)
  *	@reserved: number of free slots that are reserved
+ *	@space_waiters: number of tasks that sleep for space
  *	@wake_pending: wakeups to perform when the pipe is unlocked
  *	@r_counter: reader counter
  *	@w_counter: writer counter
@@ -130,6 +131,7 @@ struct pipe_inode_info {
 	unsigned int writers;
 	unsigned int files;
 	unsigned int reserved;
+	unsigned int space_waiters;
 	unsigned int r_counter;
 	unsigned int w_counter;
 	unsigned long flags;

-- 
2.53.0


