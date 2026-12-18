Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ACFFA60740BE
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:25:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oJsc0NtU
Received: by kanga.kvack.org (Postfix)
	id 1F38C6B0607; Fri, 18 Dec 2026 14:24:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1CB136B0609; Fri, 18 Dec 2026 14:24:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0BA626B060B; Fri, 18 Dec 2026 14:24:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D49A06B0607
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:24:30 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 4DC611401D9
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:24:30 +0000 (UTC)
X-FDA: 85558080300.29.83FCDDE
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf09.hostedemail.com (Postfix) with ESMTP id 5B04F140005
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:24:28 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oJsc0NtU;
	spf=pass (imf09.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797621868;
	b=8CoHd0/cgbrN8bn5h49kf0DUuG/xUqkjCSRJnUeAmDHLUAMPPMglYOdJY+6MeCe1Iy1ank
	JdpJ4QqZoAW5qHjA9onGQwL3OubuNdoiqAiOUUaa0wd0kltA7kjTWJbv3/ntgnRk8RVBXA
	ftdr3I95vdXIEkStKBM35UzKrUbkiK0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621868;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mITfc1CSnrJlgCTvhxHpjvRS8xG3UOAR4DSLTp9F0YI=;
	b=h+0sievSpVsq5SFSltj6LDXMPdbMLTFEKPAbiZtcNB8zcwa5GoUAuMAH8eFNYohk5hlIGZ
	Qzxc2th3V2yuI+5ZMYvVs2hkZRg1OKvE2sJBRLwCW8Lf5K6OlLRIdjW/FvSPrqiw70559f
	E2ygbXsdqH37bF2G8x7aQbFJiWJyB2M=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oJsc0NtU;
	spf=pass (imf09.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A6722437E6;
	Fri, 18 Dec 2026 19:24:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58CBD1F000DA;
	Fri, 18 Dec 2026 19:24:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621867;
	bh=mITfc1CSnrJlgCTvhxHpjvRS8xG3UOAR4DSLTp9F0YI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=oJsc0NtUFSP0Ky1OweiJikpAQeM17rTuQYz/fKWkRISmEmEeZrBFxEn1Y8dmranLj
	 jBMjWp0wZQ3whSuMTCN7QX5/NaDhafaJ1xaMfimBtNHyXfRIZVMF1B0AuJ6AXpLi1e
	 C5V3ER8nZhz/2c8YFhUwfLA18sRN69lq0jREXsnz8WVrqRidzzChzkuEYTkMPreq1y
	 /eYNdHK7vVz1Rk6fGjn+uu2j+jXKXBEyz+KhvpWPG7++qLkbbhbWMglPpl79Xjv2o6
	 XWG9rycASxm4WyDHKBw64wXCZHX3ZH3h41uLJe2CCfAjx+L/N7O8ioItYoDRD1qTpa
	 H4aKZHEgJ0CJg==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:17:04 +0100
Subject: [PATCH RFC 66/83] fuse: claim the buffers of a reply instead of
 taking them out first
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-66-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=7950; i=brauner@kernel.org;
 h=from:subject:message-id; bh=Hh9wQ+ANCTrLQiT5RIQGffe3n4lVGtXFFwiMNaaVafE=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYcJFwqdL287wOXmIyg4KY3bdx8ZO2YPgE45i
 AD6D7l3PxaJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWHCQAKCRCOsFbVPuyx
 LZTWEACAPWOwKpwBAwDbhyMEIEAp9lpe1weHiyaf1lvej138Q0iyBUqkH81Eq4Hy//8TUQ/kaar
 TAKZ2LwU11+1/j8k/bMhDoUoBycrcHOQqlFQVe0d3f5NV8U4V2OOrt6dQ0ITUyC4+e3XuRbHJ1g
 z3cZ0u7F4rLWVqscJLnxrzgMp7/73W4EheT8WJNI8ZFWw7toxtWXTRn1R/DNaaFoIwJKjNHPg53
 0AxBcQd7OfLO15Ui2lQvOFLonE1SavkcHoL5Dh7Sdtr5ozRNMZXX1Ffe0xkdXCN6M0lAt7JlHXm
 N4J4Cmcl0iTi7mlDxUxNLRVV0zSofBwsOlEY1g7pGUZO25YV/wili1zPeT1Jj+EC+i8CEOawWb3
 pf2rxZV7rgF8u4LU5kI/Rx/vGNPAq/wU7BA1qYJPaz/xzgivAy2BYYygQY8TKO5sgEHBsHxd361
 cGF8qYur2iEYqNHMgThH0Jzt2yiCHpT0u13dRXnPQuQmmZSzUZaWjShculwuMLlUu/b5Hj6ApVN
 5JrguFCRRcblJFzIfGPBNO6U4ZK24mEIzt2ZlQyib6RKeEX70sEhAnQdovZLYnbiDa8cKGy54e8
 KFNtvAERW4/oW4d1FktMvmCkvvwF+W6WEigifyYsrzd1uqN4KZqsa4JT+UaBbWiOZWHycoFTJjj
 xilQcAdovwV2VIg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspam-User:
X-Rspamd-Queue-Id: 5B04F140005
X-Rspamd-Server: rspam03
X-Stat-Signature: r6j8jubt8ajoxh9e757ip7pwnd5p36i3
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797621868-878064
X-HE-Meta: U2FsdGVkX1+Cw57lRbbmq7w/2/TZdi/bA3v25xE4H/xSnIMbr9KihIP8Sjj6/ke0ij/ClhKjQ0mwOZxqN1sDh4b+DBJ3CbXsABdldSCILUoLkZiRvzc+JOCi69lqK9El23HdJlTg/H+Jh1WamBA1pvwm6RkZdPn1+CS/tP6mdwZO//iB99zY+yt+3ti/HX95cIE3j8Ajdp76laRfh462h13peljsyBZ/IqEMJ8RLmc85WLzclAnTMuXR0bEB64a8PXkk4PRL6A0WQ9S3/kXPoRCcK5jDkxB7j28C2qR/LHFOts5WD2JXWVCd19CZqbuoZu5L/Y6TMJ2FrRF/puAayJaBR9HQ2hI8LyjENlnaBHPMYP9DVh+I2FXHTFUJyISQ4PZLXPa7h63OHMeqtmBfKOqL02PGB+Z4qy7FByr2ZMe9WAM/ntdnJ+SX3Z0Rd2orlyFRFy6YQZcTxjOZHUCdsFAAY3dv14mAvrkMWP2W/pZ2oAV4cFYKWyWrjZcCAJzy9ejvVOJyu/b5zlwt5dA0HFTE/MF3700a7v60IaV65vvzcwnSyONwaM/JQ66Q/tQOQVcsD7H5mZj4QfqyBgnaG7xcxT+w2aajgAOv3NJH9QGqO1pqSjtPtSkbv4yX7oZyMgKqq5ZhgoIMNd9gc687GPBz9S1pDiyCk1wFqH2rXW0mLxR8MHEqR5Jqk6s6Jlbgm0TA1VH4628pdb5ql7ERaKmoGoDRZrBkWVziCLcgXiGjAeVlMfVR+Zoo3Dg+Jq6apYHECaAm86qQAeW1MUeQHT0lYstjX0wonZmePpbmJEPcnS1xTjM3WrBcyQCCGnlOliwu7mqAwBlGPimtbBcAoAxJDRLCGvX4nxIOU1tT5/7aUzHdznJXQYMiYCgTkpoaqBujBC8QW+0bGzQIxuAa38RoRHzBg6FehxfKd2YNGTfc9nJl5V2Vm7qgwOf1HIg6OfA7O6spyeQHnlGXuw6
 x1lH4lJm
 c1AMp2nP0WgHw8Xki5X/JLB9/7Pa++i19/4wcIgQkGWNIPhH3bX2cFkAcN9l/yXZQgTU24EWcwqC7iofk8mP/v4H1OLZLqnxUIHO1/VwIMWYKLlWVPaSFXLQb2CRtqgNv8gblBIlaJobq/sfTBr8Q6aVHeRRlxFV7L3zCP173FFCa8lf9L6HCFYafLfiVSvThUtPto78FluEuh6QrGkiCgUrqbzGc/Uod0F+PoEAYhOJS4vipaEyHH5Gs4nPvl1jMiSZBNpkwpEzUuiMK5HRtHwxQabXMGSG10FSHBBFITuibnSDjAezOwy80v1dIDhV72JElRMxr33MVyKxY/e2ZJJfYi1jBGWE7IWS8CcqtkxCjyr7xhOdTUuETGKln4DkSrjnof4pHrrrryqbvB6nx59TiHdJa9vLVLJUeXDlWKLPu4NChmmUt0rVcbY2CcH3m9ajnA48XpjfsL/MeBXiEy7d6ns7uDdlgyAW94M6Dg0h5xjrGN1sp7eKQje2FHafT0rhu
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

fuse_dev_splice_write() looks at every buffer of a reply with the pipe
locked. It adds up their lengths to see whether the pipe holds all of
the reply, moves them out of the pipe into its own array and releases
them once the reply is written. A reply can have as many buffers as the
pipe has slots and that's 65536 for root on x86-64. All other callers
walk up to PIPE_HOLD_BUFS buffers per lock hold.

The reply has to be taken as a whole though. If we just dropped the pipe
lock after PIPE_HOLD_BUFS buffers someone else could take the rest of
it. So claim the buffers instead, PIPE_HOLD_BUFS of them per lock hold.
The claim keeps all other tasks away from them while the pipe lock is
dropped in between. If the pipe holds less than the reply we end the
claim and fail with -EINVAL as before. In that case nothing was taken
out of the pipe.

We write the reply from copies of the buffers without the pipe lock as
before. Then we take it out of the pipe the way a splice() to a file
does, PIPE_HOLD_RELEASE buffers per lock hold, whether writing it worked
or not. This is what happened before as well. The last buffer keeps what
the reply didn't use of it so it doesn't need to be split with
pipe_buf_get() anymore. This also tells the writers about the space like
any splice() out of a pipe does.

Add pipe_claim_bytes() and pipe_consume_claimed() for this so fuse
doesn't have to know how claims work.

Note that other consumers now wait for the reply to be written instead
of reading what follows it in the meantime. This is what they do behind
a splice() to a file or a socket as well.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/fuse/dev.c             | 70 ++++++++---------------------------------------
 fs/splice.c               | 68 +++++++++++++++++++++++++++++++++++++++++++++
 include/linux/pipe_fs_i.h |  3 ++
 3 files changed, 82 insertions(+), 59 deletions(-)

diff --git a/fs/fuse/dev.c b/fs/fuse/dev.c
index aa67a16c6224..19c0d145d43e 100644
--- a/fs/fuse/dev.c
+++ b/fs/fuse/dev.c
@@ -1892,12 +1892,9 @@ static ssize_t fuse_dev_splice_write(struct pipe_inode_info *pipe,
 {
 	unsigned int head, tail, count;
 	unsigned nbuf;
-	unsigned idx;
 	struct pipe_buffer *bufs;
 	struct fuse_copy_state cs;
 	struct fuse_dev *fud = __fuse_get_dev(out);
-	bool was_full, taken = false;
-	size_t rem;
 	ssize_t ret;
 
 	if (!fud)
@@ -1935,48 +1932,16 @@ static ssize_t fuse_dev_splice_write(struct pipe_inode_info *pipe,
 			return -ENOMEM;
 	}
 
-	/* Writers only wait for space if the pipe is full. */
-	was_full = pipe_full(head, tail, pipe->max_usage);
-
-	nbuf = 0;
-	rem = 0;
-	for (idx = tail; !pipe_empty(head, idx) && rem < len; idx++)
-		rem += pipe_buf(pipe, idx)->len;
-
-	ret = -EINVAL;
-	if (rem < len)
-		goto out_free;
-
-	rem = len;
-	while (rem) {
-		struct pipe_buffer *ibuf;
-		struct pipe_buffer *obuf;
-
-		if (WARN_ON(nbuf >= count || pipe_empty(head, tail)))
-			goto out_free;
-
-		ibuf = pipe_buf(pipe, tail);
-		obuf = &bufs[nbuf];
-
-		if (rem >= ibuf->len) {
-			*obuf = *ibuf;
-			ibuf->ops = NULL;
-			tail++;
-			pipe->tail = tail;
-			taken = true;
-		} else {
-			if (!pipe_buf_get(pipe, ibuf))
-				goto out_free;
-
-			*obuf = *ibuf;
-			obuf->len = rem;
-			ibuf->offset += obuf->len;
-			ibuf->len -= obuf->len;
-		}
-		nbuf++;
-		rem -= obuf->len;
-	}
+	/*
+	 * The reply is taken as a whole. No other task gets the buffers that
+	 * hold it while we look at them and write them out without the pipe
+	 * lock.
+	 */
+	nbuf = pipe_claim_bytes(pipe, len, bufs);
 	pipe_unlock(pipe);
+	ret = -EINVAL;
+	if (!nbuf)
+		goto out_unlocked;
 
 	fuse_copy_init(&cs, false, NULL);
 	cs.pipebufs = bufs;
@@ -1985,21 +1950,8 @@ static ssize_t fuse_dev_splice_write(struct pipe_inode_info *pipe,
 
 	ret = fuse_dev_do_write(fud, &cs, len);
 
-	pipe_lock(pipe);
-out_free:
-	for (idx = 0; idx < nbuf; idx++) {
-		struct pipe_buffer *buf = &bufs[idx];
-
-		if (buf->ops)
-			pipe_buf_release(pipe, buf);
-	}
-	pipe_unlock(pipe);
-	/* Like a read(), tell the writers about the buffers that were taken out. */
-	if (taken) {
-		if (was_full)
-			wake_up_interruptible_sync_poll(&pipe->wr_wait, EPOLLOUT | EPOLLWRNORM);
-		kill_fasync(&pipe->fasync_writers, SIGIO, POLL_OUT);
-	}
+	/* The reply is used up even if writing it failed. */
+	pipe_consume_claimed(pipe, len);
 out_unlocked:
 	kvfree(bufs);
 	return ret;
diff --git a/fs/splice.c b/fs/splice.c
index 279534f9e4d1..bacef7615091 100644
--- a/fs/splice.c
+++ b/fs/splice.c
@@ -418,6 +418,74 @@ __pipe_consume_claimed(struct pipe_inode_info *pipe, size_t bytes)
 	return made_space;
 }
 
+/**
+ * pipe_claim_bytes - claim the buffers at the tail that hold @len bytes
+ * @pipe: the pipe, locked, its tail not claimed
+ * @len: how many bytes
+ * @bufs: space for as many buffers as @pipe holds
+ *
+ * For a consumer that takes @len bytes as a whole or not at all, like a
+ * splice() into /dev/fuse. Claim the buffers from the tail that hold @len bytes
+ * and copy them to @bufs, the last one cut to what @len takes of it. It only
+ * takes what @pipe holds now. One lock hold walks up to PIPE_HOLD_BUFS buffers.
+ * What was looked at stays claimed while the pipe lock is dropped in between.
+ *
+ * Return: how many buffers are claimed, or 0 if @pipe holds less than @len
+ * bytes. Nothing is claimed in that case. @pipe is locked.
+ */
+unsigned int pipe_claim_bytes(struct pipe_inode_info *pipe, size_t len,
+			      struct pipe_buffer *bufs)
+{
+	unsigned int end = pipe->head, tail = pipe->tail, n = 0;
+
+	while (len) {
+		struct pipe_buffer *buf;
+
+		if (n && !(n % PIPE_HOLD_BUFS)) {
+			pipe_claim(pipe, n);
+			pipe_unlock(pipe);
+			pipe_lock(pipe);
+		}
+		if (pipe_empty(end, tail + n)) {
+			/* What it looked at is claimed once it got that far. */
+			if (n >= PIPE_HOLD_BUFS)
+				pipe_unclaim(pipe);
+			return 0;
+		}
+		/* This may be a new ring. A resize keeps head and tail. */
+		buf = pipe_buf(pipe, tail + n);
+		bufs[n] = *buf;
+		bufs[n].len = min_t(size_t, buf->len, len);
+		len -= bufs[n++].len;
+	}
+	pipe_claim(pipe, n);
+	return n;
+}
+EXPORT_SYMBOL_GPL(pipe_claim_bytes);
+
+/**
+ * pipe_consume_claimed - take what was used of claimed buffers out of a pipe
+ * @pipe: the pipe, not locked
+ * @bytes: how many bytes of what pipe_claim_bytes() claimed were used
+ *
+ * Take @bytes out of the claimed buffers at the tail of @pipe and end the
+ * claim. The last buffer keeps what wasn't used of it. One lock hold takes up
+ * to PIPE_HOLD_RELEASE buffers out and the writers are told about the space
+ * every time.
+ */
+void pipe_consume_claimed(struct pipe_inode_info *pipe, size_t bytes)
+{
+	bool made_space;
+
+	pipe_lock(pipe);
+	made_space = __pipe_consume_claimed(pipe, bytes);
+	pipe_unclaim(pipe);
+	pipe_unlock(pipe);
+	if (made_space)
+		wakeup_pipe_writers(pipe);
+}
+EXPORT_SYMBOL_GPL(pipe_consume_claimed);
+
 /*
  * Returns the end of what one lock hold feeds. That's PIPE_HOLD_RELEASE buffers
  * from @tail, up to where the splice ends. The private pipe of a task isn't
diff --git a/include/linux/pipe_fs_i.h b/include/linux/pipe_fs_i.h
index 7858773452ed..90cc8481a335 100644
--- a/include/linux/pipe_fs_i.h
+++ b/include/linux/pipe_fs_i.h
@@ -397,6 +397,9 @@ void pipe_wait_readable(struct pipe_inode_info *);
 void pipe_wait_writable(struct pipe_inode_info *);
 
 int __must_check pipe_wait_unclaimed(struct pipe_inode_info *pipe, bool nonblock);
+unsigned int pipe_claim_bytes(struct pipe_inode_info *pipe, size_t len,
+			      struct pipe_buffer *bufs);
+void pipe_consume_claimed(struct pipe_inode_info *pipe, size_t bytes);
 
 struct pipe_inode_info *alloc_pipe_info(void);
 void free_pipe_info(struct pipe_inode_info *);

-- 
2.53.0


