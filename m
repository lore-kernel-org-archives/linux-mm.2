Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2DA4C606A6B6
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:23:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jMIlhkm7
Received: by kanga.kvack.org (Postfix)
	id 7E2686B0673; Fri, 18 Dec 2026 14:22:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 76BBC6B0675; Fri, 18 Dec 2026 14:22:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 633596B0676; Fri, 18 Dec 2026 14:22:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id AD1DF6B0673
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:22:19 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 2C5E21C4363
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:22:17 +0000 (UTC)
X-FDA: 85558074714.10.DC3753F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id 3BC3E180014
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:22:15 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jMIlhkm7;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797621735;
	b=wsJ4QwqmOymLVV9yL2W8TkbNCDFPvLKfMRdl+mDfeNzU6prV5dZ3DNsAPhLVjHhkK8w2CT
	HSNnVlWPcrp70/AZRInCUjy6/3j/HqTKOHTOusY3SXMcn03BQM2y2DwWAUuwzFOlFjLb+z
	3gs6gY5yEBosuJmhg8cGQZYsDy/0xZw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621735;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=P8iqkoj8HeXckVfpscGBMf+w2UB/wem/SdDooQvx53U=;
	b=NPU7tDBT0GvZx7G5lYT0TE+JoDTpT1CA9+yLKDSgeJgEW/KP09HV6J4/v1mLgf96GDndIe
	ZOrlag2NWiGJNlG36rivUBTw0VTO/J9POluSKFbWbigjzgmZki8yJlTAk/nwUjPEddrAKl
	PF0TGOUqW37xh76pYobrOxQzjFDxlCQ=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jMIlhkm7;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8507F40133;
	Fri, 18 Dec 2026 19:22:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B0151F000D9;
	Fri, 18 Dec 2026 19:22:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621734;
	bh=P8iqkoj8HeXckVfpscGBMf+w2UB/wem/SdDooQvx53U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=jMIlhkm7HWkV3SlUecUE3YOC4DxXc3+ngCiNW1qGHFLJtsbi18/YLon/ON7yqWcFZ
	 iKDom1DHXzoitGXkPJYlVPZu5nRnqM3tzQHdqwPmkd4w1/1iLL8OKCDGO+s9uirzQc
	 ckThlOoOKzy9+sWBpL4G7jXbkie2/n2rOvwii/tRGLvY6h4l7YybIXswb4Qm61U2VH
	 pmnQX+hZdG4mDCqHdG4Lc6HHSOq3vCZV50Vbl9Xeabf/ITNgRwFTjY81B8idVnAMjl
	 Oi0DeFAnVGX+pCt9SAGcNQbgiobBtpg1N4mCuSQQFqSDZZ2JoqRfL1bFTVx0FTXliq
	 TJUsqmw7H9jvQ==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:36 +0100
Subject: [PATCH RFC 38/83] splice: don't hold the pipe lock across
 ->write_iter()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-38-363587629cf2@kernel.org>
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
 "Christian Brauner (Amutable)" <brauner@kernel.org>, 
 syzbot+002fb7b2d0bc53bf7e75@syzkaller.appspotmail.com
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=7145; i=brauner@kernel.org;
 h=from:subject:message-id; bh=M1nx0jioVCyZq3o8lr+UFxyX7EPU5UKqfHulgAmR1PE=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYbbXrLLQkevUWOvStgdJzMXZtw03mzAnA3lP
 fQrHMv2rwaJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWG2wAKCRCOsFbVPuyx
 LcBND/9a99D5bChQxr387BIc1ASdRQC3VC7TUQH6eV1u3EKcyyd7SX2t8tD2bUjEKGiLYC4LAEP
 xFtE6+SfUHnPBCyDHU3ApHBTddApfiTe/fod1lklpC500wQqa0icD8Sl9En6HrLLyg+Guxrmut9
 jK0m6yhtfMrxBvyMgBujgDUVU8ykJBuFdRahlqedq88mviaznw//0+LycXw5A3d203FZQvYtfne
 k0zARGarBOkptWJuP6jvel5eqR+ulWi+Gsy0WW1JvMGcNcGumegl6XHvGp7CrI/lJP7gwAbWbpX
 t4mzYxmlWnov1bZjO97QGho2XDZQPyLkk0N0ZTlJAu7Pm4qJme1Mdp9036t22AdBZrcymJBAfmY
 eqeYfo2o/exQGzImQJoTnjljBiEdsYCRmVfTif9aKTJjifWsRU9czoCk3H5E/c7Rj4FvDawzzbH
 UhZ5miOTYHrDoeltQAWmnmh9jMDwRJowzdVI1zW99S2PY3Tr/62/OR8e6vv+HcmZYRncxriiYIu
 JDciZjMBx96Nqo44R7kHk2DgoSxRHQ6PBlQfPTkNvzM6U6UubtFDbdJ45ESpWcYcLiq9pLR5elM
 J7qLrVNC91+Ip39ajmAYB84b9CZ8AnoEb5CqmLIuEoPDnyC/+bB1gNyX7AfFDDlWOO8LNoQS0BR
 Hmh2hbDUktUj8cg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Stat-Signature: 47pufyswo5yexkuf55i7ecy3wyscpg7n
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 3BC3E180014
X-Rspamd-Server: rspam07
X-HE-Tag: 1797621735-925128
X-HE-Meta: U2FsdGVkX18Kg9Aq1v+rD/xYqvqs45MOY3xePm4zl/Vr3QmwXGoKgb+G9F1RvEvqB+BAtKetpveDa1ZwxzE3T0a9iYJ9ZaxVjFdThVhNwEv1hupzGG4WWvsfBhWmgM5JwTC6DDsxbxxW2MCdSfTAKPBIBJPkbAVXQUpt7qfP0qfc9DJRkvBg1dKQp1gROWKBUJ9zydmIKmLyc/p+wUeczpl42jcZV4t6uhV5i0s7NhAJoocHH9tctwIwj9Xc1sIJxyCVUfETfavy0dKti4iqZFLIiNOqaqrtoreGsvSHvHzAMu9Srcxgz2cYm6OEaq0YRnBNiML600yM2FeFitdMy/pqm26em/Wo4Y2rxIn5dG0Cxxy2NB6mJlQKY81IFRlAH/0eMpUtnGDKULT9lXnHa1iT7DPmqbl01dDBHRV6p7SFu2WAw1ZM27k+K3ZjikERgvaBRMnHbi3bDFj5sX6eZTAraXKGShKNWZO0AANH48jazejIczmUR7mdIhaLqS9AgJKyupCJPjGtXK+czTYIYVjjdrfRPKh0an5oSWxhGHVpjaFG5fFY+CVhHtNhQOwYg8Sv1eBHoyS400+xbXMD6+OIK4OvKQdKoY8QNziiCwvG8AxG5pN80e556b2K14HKxdItA3e8YjToa37it+8+ghscTiqsOyuQUH2rxFo3SXlOqHmHTut7/SxZT3mdayd6z5EUM9Rn6W9cs8qvpl33umfTBYbZPkAe8YtLXkaCJK4KI104kwlfIp/upoLGMjQSd+4OoHKSBUer/k024btH+j85oWLgH9LvOcR8Y7BsbPiZ6a6RmsbpXwEzUligwJD267EWV+Qbc2CPl5yehyf26qrnhkO/L14sUlHjkd/wkSwoJYrdDaxEoXtTDfVhUm8ihozmHu2PrTqqkeqC39ixl6Fq0dzLTsvSAuNj6yOK0Rqq2b4bMMKcjN+uf9z0+ibCE1vQPFYFbzjP5W+ZGQm
 uabRoJAC
 s9aY0EFtC6knWTLNj5QLoL/DLACAs8VgX6iS5P9GDO/wzrVJV2bO8hxjSUr83w1fc4jYXYJAdWG5+ILNwh9JLgHB0fpfd14dnPdJyE1GZdVuRqKZUwruPdE4N2KjiIukXloykz4oZEqB94EW461PhgWcR7MyddYVHtokn0FeMR9JznuL9wAabXB6tBbL+m22RSzRr5UYHpmLW76TfzCTwUTKcWnbPHYKAxLqVSmaiqZPQTL4ruzgblEtbySSyuMdougB/Idh5q2f7vfhwAIZJuvJ804ta+ohaKZxk3DN8my1dKuMNk+q5MbuGfNAhpBFdrDGr+EDwrtkec//o6oBtbKTGrnLJjrjOcpKK5EBo07g7WI8q4gP7F2ZSA50unr0sZ2i42ulWWJy439wQRvxRrM60Yfu5GIZ9qfaC11C06OpWbtm4sumUjMaNf4sKg/AAj9d8dDX/lIPisOGZrc9dnuXvW6VJpPoUUc32++f/xb0L6Hzo1Ig2Qm/SbxN7O8ppERakLNU3LyxNbH8o8Ecw2JVOJ4/35CJemLhgznq7cg2VY9x3A8gAi+guycGy9ylV+sOUMODtsUDFhd71hnrTKoCLyi6guW5pti9vXdGgXBW8YEmXJkVtKMV7dnzMRBbLEsgUUogM+zn+A6/I/Zr5z9rnuxRTyH24Jd2uMeO23gte8ZSZ7xCRG8vPKkkJ3YlAk0Y8Gl6qmI4goAzBX7JXYAYVxcyUF1wqHCBw+xfYo0mmLS5S2/7bnWCQ+OD8RW2pNFvrs8AMw34LNCg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

iter_file_splice_write() calls ->write_iter() with the pipe locked. A
write to a tty that is flow controlled or to a file on FUSE or NFS takes
as long as the other side likes and no one else gets to use the pipe
until then. A reader behind a splice() into a FUSE file:

  anon_pipe_read+0x14d/0x1040
  vfs_read+0x7e5/0xb20
  ksys_read+0x1b0/0x250

  request_wait_answer+0x3ca/0x790
  fuse_chan_send+0x46c/0x790
  fuse_perform_write+0xa90/0x12c0
  fuse_file_write_iter+0x6e5/0x8b0
  iter_file_splice_write+0x870/0x11b0
  do_splice+0x92b/0x2100
  __do_splice+0x273/0x2a0
  __x64_sys_splice+0x15a/0x260

It also puts the pipe lock outside of everything that ->write_iter()
takes. syzbot found a cycle through kernfs and autofs that way. A
splice() into a sysfs file takes of->mutex with the pipe locked and a
write to /sys/power/resume looks up a path with of->mutex held. If that
walks into an autofs mount the request for the daemon is written into a
pipe:

  Chain exists of:
    &pipe->mutex --> &of->mutex --> &sbi->pipe_mutex

   Possible unsafe locking scenario:

         CPU0                    CPU1
         ----                    ----
    lock(&sbi->pipe_mutex);
                                 lock(&of->mutex);
                                 lock(&sbi->pipe_mutex);
    lock(&pipe->mutex);

Claim the buffers that go into the write, drop the pipe lock for
->write_iter() and take it again afterwards. What was written is removed
from the pipe as before and what wasn't is still there. If earlier
iterations made space in the pipe the writers that wait for it are woken
before the write and not after it as they can use it immediately now.
When the splice is done the first waiter is woken up for what is left.

Add splice_unlock() which drops the pipe lock and wakes the writers if
earlier iterations made space. It will be used in follow-up patches as
well.

How the write blocks and what the splice returns doesn't change. But the
pipe can be written to and opened while the write is going on. Other
readers of the pipe wait for the write like they did on the pipe lock
but a non-blocking one gets -EAGAIN now.

Writers can fill the pipe again during the write and keep the splice
going without a scheduling point. So we only let it take what was in
the pipe when it started, as it did with the pipe locked.
splice_from_pipe_next() remembers the head that it sees while nothing
was spliced yet and the splice ends there. A resize doesn't change head
and tail anymore so that still is the same place afterwards.

A writer can still add to the last of those buffers if it has space. The
splice takes that as well. It is less than a page and it is what was
written next.

The private pipe that sendfile() between two files uses was never
locked. Nothing changes there.

Reported-by: syzbot+002fb7b2d0bc53bf7e75@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=002fb7b2d0bc53bf7e75
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.h              | 20 ++++++++++++++++++++
 fs/splice.c            | 36 ++++++++++++++++++++++++++++++++++--
 include/linux/splice.h |  1 +
 3 files changed, 55 insertions(+), 2 deletions(-)

diff --git a/fs/pipe.h b/fs/pipe.h
index d04068436bc1..007fe521b988 100644
--- a/fs/pipe.h
+++ b/fs/pipe.h
@@ -39,6 +39,26 @@ static inline bool pipe_has_data(struct pipe_inode_info *pipe)
 	return !pipe_is_empty_lockless(pipe) && !pipe_claimed(pipe);
 }
 
+/*
+ * A consumer that drops the lock of @pipe only takes what the pipe held when it
+ * started to take. It remembers the head at that point as @end and ends there.
+ * Head and tail only count up so that is still the same place later. Returns it
+ * for @pipe, which is locked, or the tail if another task took what was left
+ * while the pipe wasn't locked.
+ */
+static inline unsigned int pipe_end(const struct pipe_inode_info *pipe,
+				    unsigned int end)
+{
+	/*
+	 * READ_ONCE() as a watch queue adds to its pipe without the pipe lock.
+	 */
+	unsigned int head = READ_ONCE(pipe->head), tail = pipe->tail;
+
+	if (pipe_occupancy(end, tail) > pipe_occupancy(head, tail))
+		return tail;
+	return end;
+}
+
 void pipe_claim(struct pipe_inode_info *pipe, unsigned int nr);
 void pipe_unclaim(struct pipe_inode_info *pipe);
 int __must_check pipe_double_wait_unclaimed(struct pipe_inode_info *ipipe,
diff --git a/fs/splice.c b/fs/splice.c
index 50dda274b538..5ced2a8af6df 100644
--- a/fs/splice.c
+++ b/fs/splice.c
@@ -344,6 +344,17 @@ static void wakeup_pipe_writers(struct pipe_inode_info *pipe)
 	kill_fasync(&pipe->fasync_writers, SIGIO, POLL_OUT);
 }
 
+/* Drop the pipe lock during a splice and do the wakeup that is due. */
+static inline void splice_unlock(struct pipe_inode_info *pipe,
+				 struct splice_desc *sd)
+{
+	pipe_unlock(pipe);
+	if (sd->need_wakeup) {
+		wakeup_pipe_writers(pipe);
+		sd->need_wakeup = false;
+	}
+}
+
 /**
  * splice_from_pipe_feed - feed available data from a pipe to a file
  * @pipe:	pipe to splice from
@@ -471,6 +482,15 @@ static int splice_from_pipe_next(struct pipe_inode_info *pipe, struct splice_des
 	if (eat_empty_buffer(pipe))
 		goto repeat;
 
+	/*
+	 * A splice only takes what the pipe held when it started to take, like
+	 * it would with the pipe locked for all of it. So it ends at that head.
+	 */
+	if (!sd->num_spliced)
+		sd->end = pipe->head;
+	else if (pipe_empty(pipe_end(pipe, sd->end), pipe->tail))
+		return 0;
+
 	return 1;
 }
 
@@ -627,7 +647,7 @@ iter_file_splice_write(struct pipe_inode_info *pipe, struct file *out,
 			}
 		}
 
-		head = pipe->head;
+		head = sd.end;
 		tail = pipe->tail;
 
 		/* build the vector */
@@ -657,10 +677,21 @@ iter_file_splice_write(struct pipe_inode_info *pipe, struct file *out,
 		iov_iter_bvec(&from, ITER_SOURCE, array, n, sd.total_len - left);
 		init_sync_kiocb(&kiocb, out);
 		kiocb.ki_pos = sd.pos;
+
+		/*
+		 * The write can take a long time so don't keep the pipe locked
+		 * for it.
+		 */
+		pipe_claim(pipe, tail - pipe->tail);
+		splice_unlock(pipe, &sd);
 		ret = out->f_op->write_iter(&kiocb, &from);
+		pipe_lock(pipe);
+
 		sd.pos = kiocb.ki_pos;
-		if (ret <= 0)
+		if (ret <= 0) {
+			pipe_unclaim(pipe);
 			break;
+		}
 		if (unlikely(ret > sd.total_len - left)) {
 			WARN_ONCE(1,
 				  "Splice Exceeded! ret=%zd tot=%zu left=%zu\n",
@@ -690,6 +721,7 @@ iter_file_splice_write(struct pipe_inode_info *pipe, struct file *out,
 				ret = 0;
 			}
 		}
+		pipe_unclaim(pipe);
 	}
 done:
 	kfree(array);
diff --git a/include/linux/splice.h b/include/linux/splice.h
index 0e6c955dc6ff..61efdde080aa 100644
--- a/include/linux/splice.h
+++ b/include/linux/splice.h
@@ -43,6 +43,7 @@ struct splice_desc {
 	loff_t *opos;			/* sendfile: output position */
 	size_t num_spliced;		/* number of bytes already spliced */
 	bool need_wakeup;		/* need to wake up writer */
+	unsigned int end;		/* the head when it started to take */
 };
 
 struct partial_page {

-- 
2.53.0


