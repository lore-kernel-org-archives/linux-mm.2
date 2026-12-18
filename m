Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1B4F9606A332
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:21:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JtCX9/O6
Received: by kanga.kvack.org (Postfix)
	id A02476B0653; Fri, 18 Dec 2026 14:21:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 98B8F6B0655; Fri, 18 Dec 2026 14:21:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8539C6B0656; Fri, 18 Dec 2026 14:21:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 41F9C6B0653
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:21:01 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 949F71A0979
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:21:00 +0000 (UTC)
X-FDA: 85558071480.22.40E092B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id BEFBE18000F
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:20:58 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="JtCX9/O6";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797621658;
	b=55cJ22wKYtpo21mFWc5MBB9E2nrfcS0FbjPsYHe+kd+ErEMJZEQl3mLw/fc1bUIIQlY57q
	dntNI+WNrq4Y5zC5I8OHXP5Vf0FllGSDWOkDOSU9VospfdZHD5dzRBYEheJB0UHKK9BrSU
	3mbNFOYDf1mALy4lrNlajvvXOZ4tsjE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621658;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vKyIfu85ve54nTZmbFGNckTkfuakZpgP2QtSiM2SaHc=;
	b=smO8qWyLQiR9xBlA3NNdLCbOm/vbONlH/wotA14QMYjNb5e09hI+e9f37i43KSOqsYXLBD
	lcxky3idZdktUANF/eQ13nH1umeWGt9iZrlEi+aFLYbthplAo1ujpf98NzdUbQCm+nu276
	Z3Fg/OWDzQTScMCbtZseOj/Sqv89Xxo=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="JtCX9/O6";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E965E43D70;
	Fri, 18 Dec 2026 19:20:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C7841F000DB;
	Fri, 18 Dec 2026 19:20:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621657;
	bh=vKyIfu85ve54nTZmbFGNckTkfuakZpgP2QtSiM2SaHc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=JtCX9/O6kcwhLl5n6N4ZyJWr9OU3AOQLUiHiswYcTQzyozkx7Ey2s24/F7C9NYPaZ
	 2cP+Ar297iTn0MGEoZ1ipiKgEJxaSqgyAFdmDPHYe8pDD9pq+Yr35TpZpuZjdu21E5
	 6E8TrOPuotbysaiJboEgJ+sh2QdHdIAenlAcY2XkTbunb6PZLUwKozDKv5ebIS16VG
	 g+3Z6IYyDKdznfzFIFpjyyJ7/Vcm1ngAe4Om3MF877TaNYIMha/AdeAHNpbUOD9O8S
	 5vA3XXTnHhKsDvlM5hM48RCs2OdGa2lYfoGg/I6R9bYSXqCu3qrnWnL3ZBmZVwDC06
	 ygnqFSB8duwuw==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:20 +0100
Subject: [PATCH RFC 22/83] pipe: put pseudo_edgetrigger into pipe->flags
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-22-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3531; i=brauner@kernel.org;
 h=from:subject:message-id; bh=CVy41F6rwalyHIQ5GSzJ2JGtxHAycNKHr57x6BJF8qM=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYbBR0eW9eRyj/1uo8OCaUD88WCNyBcnSqopz
 7WV82AI/BeJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWGwQAKCRCOsFbVPuyx
 Lf8yEADgWQcD174WrMRGMvsH1Ipbnx/ygKGzSyjvBKCh0OY+izF6Me3O9GGtEGzqeoI8pK51alw
 2WfFYg5u29OAjC4JRZZ/LhM/6pl043/cTN/jwVUU07eStPT4x7qXk9kIa4rljmrMcm+fdLvIZrl
 HU90a+OhkdxZD+Hw8Aa1yBYEM9VJO2a8tGy3NfcmGvUv46r6hHkMWVwRA39baB+HFFGHR5tFkQV
 RVDuEOctEZEo4nb5Xo8562iLz3kkoft2Nx8pQBUKj8Yfbm29FCf2pgCph/Dd/4UodCOwTmbS5td
 T27FuJKWfmt3ByDPhloewXGcSBawzi8DxMrdT3VxVlnbWeZ/e9wRhAoqgk3laHjCd1s0gLMKL0Q
 ejv2ayU55xWdqtxAlnqWOmAtScjMS9IxOoQ1iDLyIs+yoGVVJ/3ccKouiOvDpQzRjcrtLOMlOOp
 uKAbKjbbvbvk3CFhDymVxn73KNqRyHxx0X2wqRm7GnkkyfBHcHjktd4QDETHxFDGSZdrNuHp0u5
 klylQ2+IvKEh4x6wHJmBLRmqKFttIa5FC8zv9Z8hX8eVS7mSM9j/rqV87KPL/MGTkv8CDOa/TR0
 xeNSl8XBp7MbZthZTUvf67M6KPgFV3yG9Id3xKXwEv7r52+w9Vn0RFBM4WcvBs3MoYvobcbcm/P
 e4pdzeYsBobdo4Q==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Stat-Signature: oud3zdosj4ghwub9a5t4wxcrzejtizcd
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: BEFBE18000F
X-Rspamd-Server: rspam07
X-HE-Tag: 1797621658-21644
X-HE-Meta: U2FsdGVkX1/Xm5f6DCZKLwhmOkPV6D2S2JcaU0ExFRxuTu3tVsnW3Pt4SonnLBTW4VtFgUCr88a+/MIClHU0PsjqUnj2jmea8DaIHi2VaPfuug04CC+2RxDbC9IRxBAiTo1seZ8uBmaA7oZ9xD+eC3lYuOE8yzceDfPP4gnh61Fz719zaQwcDForbmsMthvWb031T1JEgu7NYDCaepZcLkvdA5kY6B/gXGJsDOcgakFRJ3L0om8swgMWztdm4moSLQZ6odmHL5hWtzOlHE7EV71zcxJdwgjrXpzJuR77UKp0AL0RkpPMYNohDJzutvXZIfZgAJRkqq3amwDpFBa1kOUwQN6q+dGgQIXF9ORiLXvwigqsw6W31mScca4O5eK5AIbKVsR1w6aAQ2cTCfOwvZ6dUxIjUp7GKMrRgoui7V47I9iRZFu5lMICnmEczRQukGEuP0fdaPQZJLrREbHf1/BTr4/3nlPtiaASNwvJQpuSyxsyQ6CWJF4pMt0al0VNqaCxY+fccJh/TyQt5gSJxjCB3zOHL0yTHSlz2Eo66EUs8d4zwM1hSgMNlx6yzwLcn4u96mIRBHlNSBaigvbef7kNOpejNqeJt0L+sKIB43K36oLoaw8tNi0I69Zb5dwjpnYAlDSoNOK7t5PNPmM63GweGdRVDEXUPa4RI5UrTFKmElCOglbms69kVZO84jkDGsrd5It9AObjWy1dFbd3sQHb06czK0RsvUfDrvQkL3AbfEJ9RKIL+rI88X0wS+DP5V8LWCtIqwlCxqmwqvTAPa2SEU0lNjd212ijAQncxjTeHmo1aASsd+nZC4hzH6B6I4BMEZ2gvbpXZGO96JZyWYu1nTq+PU1j/Z00IutzJL7L6hNPAr43WZu4v+TKhzA3aXHseOMRBNzJMQSG28ZUDgd+klj0IPRTZxlWnt0qD0rPOCzkXu5iBbaqd01pElMdHJ5fxjPekxv8JrK/+wz
 egJ9KeZc
 mBc4bKZpGmvdRCmpB18D96gO70HLupqGlke5RuVdUpAsllXoHbHRgxNeOKJyo8wmZyusL7q11rvYVrbdWmTxxpxig3BogpSYEIz8VNLe8eynMcfkoUe6T9FVvcdT9R/Sb8SYTixd8DW1Edc0qZAmkXJ31Jd1waG9DkJ8jKuVjmw28ZCNO804sHM2YUB17Et0WHLmVf/ImEyd039KSzHQ29Am6x4171uqd0Yu0dlMjVbkt6dDHIixdsxSg2N3Dzzayv3yrklVFzhaKtvVUFBdPhDFE9ILpRozmjG06uJT3Vr1bPQWxH0Pvs9EPW+G3+D+hKynoM5PP/rUlc2Z6lyAo13quMqsy8Xp7of+1tGmKvjZqSCKOGMaUcdnkb/1tFSneuF0R6T5lMhCOq9KHoy+Qrv6sfVLlObe+jcrEIokKg3YzIZ18Z9cMlQy7s/DCjuAnozbxB4ydfxIQ2pTD2Gh65SQFIaAIQhoCNxGyp5ZDD14vbmLpa1VvC85O4BCILAArGg4NpAmEZouBm7g=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following patches set a couple of marks on a pipe and some of them
are set without the pipe lock, e.g., from poll(). That's what the
socket layer does with SOCK_NOSPACE. So let's keep them as bits in
pipe->flags that are only changed with atomic bitops.

Start with pseudo_edgetrigger. poll() sets it without the pipe lock and
anon_pipe_write() looks at it after it dropped the pipe lock.

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c                 | 10 +++++-----
 include/linux/pipe_fs_i.h | 14 ++++++++++++--
 2 files changed, 17 insertions(+), 7 deletions(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index b2fee64aecc2..7d15ce76c8be 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -646,9 +646,9 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 	 * how (for example) the GNU make jobserver uses small writes to
 	 * wake up pending jobs
 	 *
-	 * ->pseudo_edgetrigger enables per-write wakeups, see pipe_poll()
+	 * PIPE_PSEUDO_EDGETRIGGER enables per-write wakeups, see pipe_poll()
 	 */
-	if (was_empty || READ_ONCE(pipe->pseudo_edgetrigger))
+	if (was_empty || test_bit(PIPE_PSEUDO_EDGETRIGGER, &pipe->flags))
 		wake_up_interruptible_sync_poll(&pipe->rd_wait, EPOLLIN | EPOLLRDNORM);
 	kill_fasync(&pipe->fasync_readers, SIGIO, POLL_IN);
 	if (wake_next_writer)
@@ -721,14 +721,14 @@ pipe_poll(struct file *filp, poll_table *wait)
 	/*
 	 * Legacy epoll(EPOLLET) users depend on historical per-write wakeups,
 	 * see 3a34b13a88ca ("pipe: make pipe writes always wake up readers")
-	 * and the ->pseudo_edgetrigger check in anon_pipe_write().
+	 * and the PIPE_PSEUDO_EDGETRIGGER check in anon_pipe_write().
 	 * Currently io_uring sets EPOLLET for multishot polls, so it gets the
 	 * same behaviour.
 	 */
 	if ((filp->f_mode & FMODE_READ) &&
 	    wait && (wait->_key & EPOLLET) &&
-	    unlikely(!READ_ONCE(pipe->pseudo_edgetrigger)))
-		WRITE_ONCE(pipe->pseudo_edgetrigger, true);
+	    unlikely(!test_bit(PIPE_PSEUDO_EDGETRIGGER, &pipe->flags)))
+		set_bit(PIPE_PSEUDO_EDGETRIGGER, &pipe->flags);
 
 	/*
 	 * Reading pipe state only -- no need for acquiring the semaphore.
diff --git a/include/linux/pipe_fs_i.h b/include/linux/pipe_fs_i.h
index 3619f650d1b9..8cb2fc9e8056 100644
--- a/include/linux/pipe_fs_i.h
+++ b/include/linux/pipe_fs_i.h
@@ -74,6 +74,16 @@ struct anon_pipe_prealloc {
 	unsigned int __data_racy count;
 };
 
+/*
+ * Bits in pipe->flags. Some of them are set without the pipe lock so they are
+ * only changed with atomic bitops.
+ *
+ * PIPE_PSEUDO_EDGETRIGGER: has an EPOLLET consumer, enable per-write wakeups
+ */
+enum pipe_flags {
+	PIPE_PSEUDO_EDGETRIGGER,
+};
+
 /**
  *	struct pipe_inode_info - a linux kernel pipe
  *	@mutex: mutex protecting the whole thing
@@ -90,7 +100,7 @@ struct anon_pipe_prealloc {
  *	@files: number of struct file referring this pipe (protected by ->i_lock)
  *	@r_counter: reader counter
  *	@w_counter: writer counter
- *	@pseudo_edgetrigger: has an EPOLLET consumer, enable per-write wakeups
+ *	@flags: PIPE_* bits, see enum pipe_flags
  *	@fasync_readers: reader side fasync
  *	@fasync_writers: writer side fasync
  *	@bufs: the circular array of pipe buffers
@@ -111,7 +121,7 @@ struct pipe_inode_info {
 	unsigned int files;
 	unsigned int r_counter;
 	unsigned int w_counter;
-	bool pseudo_edgetrigger;
+	unsigned long flags;
 #ifdef CONFIG_WATCH_QUEUE
 	bool note_loss;
 #endif

-- 
2.53.0


