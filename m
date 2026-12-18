Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2699F6070894
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:23:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DzA2qA8j
Received: by kanga.kvack.org (Postfix)
	id 376276B0683; Fri, 18 Dec 2026 14:22:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3000B6B0685; Fri, 18 Dec 2026 14:22:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1C8A76B0686; Fri, 18 Dec 2026 14:22:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D404A6B0683
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:22:55 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 588F614096A
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:22:55 +0000 (UTC)
X-FDA: 85558076310.23.A46D1D4
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id 7821D4000E
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:22:53 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DzA2qA8j;
	spf=pass (imf27.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797621773;
	b=dRScSWyrvf6ZKSrXCbZcP/xT4V5Rn+qkQFKimT9SMkttGx+cNNRzDmXNW3SfjIEGIEAjqX
	/oMRXzP9YjU7PqzCzRD10IxruzTnQU3pUYXe8nWC3ucp3abFXjciD7Y2dOgDWojhGQos3W
	+6p8m0ORwiCJxEdJdAKktIlw/r1YvQY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621773;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nwUBONqHdWKsamJSfrPPxH5twjfMajv/uS3BhqxylHs=;
	b=MwoekZb+yzXXgLook/zCBA9rV1TQrcuyqNigYyaI00Wk1ZrRWcZSUvYixNSkoH5RpS9qon
	KwxgClc5dQXvcSQIXUloxcqrs6BgKqFiqEdkj1ewDh99jeAZtTUPzzq1Wo9aOqE6MiAjwN
	mgE+WGXHCSGMHJmvb2uHjWzrdt5MoaQ=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DzA2qA8j;
	spf=pass (imf27.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C522A42466;
	Fri, 18 Dec 2026 19:22:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7499C1F000D9;
	Fri, 18 Dec 2026 19:22:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621772;
	bh=nwUBONqHdWKsamJSfrPPxH5twjfMajv/uS3BhqxylHs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=DzA2qA8jAXEk64Xcif/bXXlXpvUnd9tDEH5vhbv+UT4hE7ecgIHetmBBziFUI+fxq
	 lFV4bdxn1ehTAT/yxlq2H6ZnGcYiGphY1WG3USGv931k/rjgP5xRVc0QjpKes9ny7Q
	 BxrcQg6v7G0W6GSYTVgPvnG9meQ5Kx9zUpNcXuwHnhU6/ys03ZDZLmqV7Osmgo7pGg
	 qOWzEW4iPGJffQlwWmV+ekoOi0vIaY/oIiKm0tD4XSi6srqUYkhA/bWy7F5NUszIYH
	 9O+kxhjh9Dbqic830seGH6ZA6DYvXwiCRzhMn+932qAaAXwmTwy5rtstweEKdljWvp
	 IMK63HSRI2RWQ==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:44 +0100
Subject: [PATCH RFC 46/83] splice: don't fault with the pipe locked in
 vmsplice_to_user()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-46-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5570; i=brauner@kernel.org;
 h=from:subject:message-id; bh=FygxvO4cMdlODPGbGDYk7sTDp/Vq9DE2Oc3/uZe/U9U=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYbowEln7EdNj/VIJeMErK2yYAA65zHHtlKAU
 Qt2qaev8/GJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWG6AAKCRCOsFbVPuyx
 LcbnEADNhzvCiqwgU3o9UqdWi3tNBxrgySLQ2buvPeTk1efDlde0h7igbF1NJU+oWkYvPJG5kY2
 WFW5OaAHM8We1gaRR4shABd1gFqXa+wjuGuOl12l1F6GcfsNGnfbVuuCaVK5VT0Td0WgTpMe6UF
 gzE3UznaM7LGYSUIazrHKkg8Om9p7E8IEdNZP4oACkj18Tf+DCzgcHEM1u1K0Bz+tTH7eyWgl3A
 mXq4dUDs1XhwF/LpzErY6a5+o/mgQ83f3C7tGQiKZbDdI7qPbZ+m8UGVkP3EdVEAjefG9XxrpMY
 0vT+b2h+9xWGrNzreaXrL39jqkHr0EwxgU9LHrUcgJUpQD6RwL5pm2hU6VS6lwMkAQIdjIH+sy2
 6KtMXuKX4Ouy9oW9laHc2v8sjyt3G8I8In31JT5Q706nNbdX5gV7IO1gHO4VURUJQxrmAzz9kQ6
 wlhuiRM+vQb1wxOXWny/hgV2mtd83JlGPeINqCJycyN/r13SXWu8hDW68MuVpUKWhoKXYCA046v
 R6pa5ebNOKyyuWl0gPX5DHWAxYTiG1CkTlog0ZqgmlSJz8vxAPwbF7tZoyxRlyKb+KLyQ1H/aKb
 I0Ulk9eCkAmHwZ+msl0ce7cLbzIt+QIaExy2YZ62iDcFIOTVY3tWMcFNCLKu14Aqa0qxxw34x0D
 Uul9mB5YLFXR07g==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 7821D4000E
X-Rspam-User:
X-Stat-Signature: cb9kwizfkp953cdxyhtxnnfkukj7h6kb
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797621773-813740
X-HE-Meta: U2FsdGVkX18lPvJizz7A3KFcqtFw9gaxQ0RcKFODF9CXW20ffknKJ6iwS0b0wJ492l2dnPSsoYJM7Gj0i6sJMUCgPNpASgZCka7W4Rv/ZPfNvtWpDwQWTx5buE9g83qTgvYe6MlcQRORdd6bubp9Xf99ElVKy93JxbWQrx/NzvJnoG+SnAroMDraByt74Rv4VcMiiaPlQqAvMfkpfNWZBMAMmvj8As+sCQ1/eIt07YH3Esn4i8RCQkbGpDiHSvu8LD6MADQS4vtueunFd2CiLzDKUOhsdq0VKML8UK6BjcnH3SIS+jDO/NIdOdrtDe34ZE5vYbpxL8q+uz6a13aLI/uXGN25brFBGqgadaqoWvhKZfkpdnkCMlmjnoizXyHVt2Ro7kvBsgp5KKbt7FNpSNi2i7Wdx1ATt8oP7rp0f9kKuobRkVE8cC0noq7ntYvj0JJUn1iAs8dDA2n3ROr/S23hOD4QgWphM+/50/o9qTKzWpdxcpK5nyUx8YAUvvGhHHxwmH+e/T8EnC53Bbutu0/adau1ckg+Qu7hp/Wsd4h+5FwYYgI/9EmqeNxF7uUUGgLFIuz12DU9Ji1kCWeoMpQlQrb48CohC8US5FlTP4H26687ZO+mE0k8DqWupCh5xbigoBQPdeWN7zTrRjtNmTbi7DJzvKtCBCZwPugADNJwnOKFJO1B1vsJoFSCRUdSJna+U6Ufj04/Of0aJHIWqmea8HZMHpIjlkYAsoLl1+FzoKb2QU29q9US4x130UtUVbuNrHH2I/PXEFTvimic7g9LfkYQgqd5PBO4CJkagjp0CYy57i4LRlXmql7s5x93qLzD+d3bfG9Lk7Yejf8mSajEAEnbAXWl+QvQQnncU9O1RXPgCVf5XECzZTHu29h0GbI/06I2uMJHG3XDLsPgVDfEFdqndX6Na9x4hby9Rb5b5Xm95Q61oBbZlm7sgmqq33fHiAn285KevYt6+Se
 MWvVsCYF
 hlTkOHpK76KSXwAC8yAYRwTiNa+lKeYyKpBli4Jj+qCg1FyYDRAF8OcmX4AjONcIUZCAeno6c+DoMzFNECA4QNRb2Pq7oPXVkWnlHCMcQnS8gBh1ayJ20aeaBKgbS/kQGwkcAD2PpI9/N6C2SX3yMEM1rRm4FIJ/YDQTT6Cgvt92aaM9FMBaoRsUGS4WGqgM7iRs0Tni9FL3y1YGH+nSqF3Zd6TJNtweRuBEZF/X5nvhET1uhY1g4fHQRjQ8DC3RhrGOmXPD0GBWhWsapPk7nXhsvVSXgkVAW1N3gxjTmrgw54Sfo9AV6YNccJPcaG+9H6j0wiP4JyDLt4KgBb8b9i51epbY1yG23bwY6EBJJYiOzeqYz22pI2w6Vn5KwhawcH3aHP1gSGNVTallg+njd2sLNQIckKOiWylCb9vHJO/5XGcyiCO9b9E7kxilN4TPR6fGbPrz9nRZYgv3UmThZ2dkM6Wdb8SBDBjyRy962wppQeztdQs5CQDwGGFh/dOkUUVkWABQbLR7zpzw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

vmsplice() on the read end of a pipe copies to user memory with the pipe
locked just like read() did. Do what read() does now. Copy with page
faults disabled and if that comes up short claim a batch of buffers with
pipe_claim_tail() and copy them without the pipe lock. Like for read()
we tell the writers about the space that was made so far before we
drop the pipe lock and the call doesn't return more than what was in
the pipe when it ran into the page fault.

An actor of __splice_from_pipe() can't drop the pipe lock. The caller
holds on to the buffer and that may be in a new ring afterwards. So give
vmsplice() its own loop.

Update the comment of __splice_from_pipe() while at it. None of the
actors that it names exists anymore.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/splice.c | 116 +++++++++++++++++++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 108 insertions(+), 8 deletions(-)

diff --git a/fs/splice.c b/fs/splice.c
index 7d080567a45a..90455a090d34 100644
--- a/fs/splice.c
+++ b/fs/splice.c
@@ -563,8 +563,7 @@ static void splice_from_pipe_end(struct pipe_inode_info *pipe, struct splice_des
  * Description:
  *    This function does little more than loop over the pipe and call
  *    @actor to do the actual moving of a single struct pipe_buffer to
- *    the desired destination. See pipe_to_file, pipe_to_sendmsg, or
- *    pipe_to_user.
+ *    the desired destination. See pipe_to_null or pipe_to_sg.
  *
  */
 ssize_t __splice_from_pipe(struct pipe_inode_info *pipe, struct splice_desc *sd,
@@ -1701,11 +1700,101 @@ static size_t vmsplice_link_pages(struct pipe_inode_info *pipe,
 	return total;
 }
 
-static int pipe_to_user(struct pipe_inode_info *pipe, struct pipe_buffer *buf,
-			struct splice_desc *sd)
+static bool vmsplice_feed_user_consume(struct pipe_inode_info *pipe,
+				       struct splice_desc *sd, size_t len)
 {
-	int n = copy_page_to_iter(buf->page, buf->offset, sd->len, sd->u.data);
-	return n == sd->len ? n : -EFAULT;
+	struct pipe_buffer *buf = pipe_buf(pipe, pipe->tail);
+
+	buf->offset += len;
+	buf->len -= len;
+
+	sd->num_spliced += len;
+	sd->pos += len;
+	sd->total_len -= len;
+
+	if (buf->len)
+		return false;
+	pipe_buf_release(pipe, buf);
+	pipe->tail++;
+	sd->need_wakeup = true;
+	return true;
+}
+
+/* Copy a batch without the pipe lock. Returns like vmsplice_feed_user(). */
+static noinline int vmsplice_feed_user_unlocked(struct pipe_inode_info *pipe,
+						struct splice_desc *sd)
+{
+	struct pipe_buffer bufs[PIPE_DEF_BUFFERS] __uninitialized;
+	unsigned int copied, nr, i;
+
+	nr = pipe_claim_tail(pipe, sd->total_len, sd->end, bufs);
+	/* Wake the writers for the space made so far like read() does. */
+	pipe_unlock(pipe);
+	if (sd->need_wakeup) {
+		pipe_wake_writers(pipe);
+		sd->need_wakeup = false;
+	}
+	copied = pipe_copy_claimed(bufs, nr, sd->u.data);
+	pipe_lock(pipe);
+
+	/* The ring may be a different one now. */
+	for (i = 0; i < copied; i++) {
+		/* Only the last buffer of a batch can have data left. */
+		if (!vmsplice_feed_user_consume(pipe, sd, bufs[i].len) &&
+		    WARN_ON_ONCE(i + 1 < copied))
+			break;
+	}
+	pipe_unclaim(pipe);
+	if (copied < nr)
+		return -EFAULT;
+	return sd->total_len ? 1 : 0;
+}
+
+/*
+ * splice_from_pipe_feed() for user memory. A page fault there is taken
+ * without the pipe lock.
+ */
+static int vmsplice_feed_user(struct pipe_inode_info *pipe,
+			      struct splice_desc *sd)
+{
+	bool unlocked = false;
+
+	/* Up to where the pipe ended when the splice started to take. */
+	while (!pipe_empty(sd->end, pipe->tail)) {
+		struct pipe_buffer *buf = pipe_buf(pipe, pipe->tail);
+		size_t len = min_t(size_t, buf->len, sd->total_len);
+		size_t copied = 0;
+		int ret;
+
+		if (!len)
+			return 0;
+
+		ret = pipe_buf_confirm(pipe, buf);
+		if (unlikely(ret)) {
+			if (ret == -ENODATA)
+				ret = 0;
+			return ret;
+		}
+
+		/* Memory that needed a page fault once likely needs more. */
+		if (likely(!unlocked))
+			copied = pipe_buf_copy_nofault(buf, len, sd->u.data);
+		if (unlikely(copied < len)) {
+			/* Copy this buffer and more without the pipe lock. */
+			iov_iter_revert(sd->u.data, copied);
+			unlocked = true;
+			ret = vmsplice_feed_user_unlocked(pipe, sd);
+			if (ret <= 0)
+				return ret;
+			continue;
+		}
+
+		vmsplice_feed_user_consume(pipe, sd, len);
+		if (!sd->total_len)
+			return 0;
+	}
+
+	return 1;
 }
 
 /*
@@ -1730,8 +1819,18 @@ static ssize_t vmsplice_to_user(struct file *file, struct iov_iter *iter,
 
 	if (sd.total_len) {
 		pipe_lock(pipe);
-		ret = __splice_from_pipe(pipe, &sd, pipe_to_user);
+
+		splice_from_pipe_begin(&sd);
+		do {
+			ret = splice_from_pipe_next(pipe, &sd);
+			if (ret > 0)
+				ret = vmsplice_feed_user(pipe, &sd);
+		} while (ret > 0);
+		splice_from_pipe_end(pipe, &sd);
 		pipe_unlock(pipe);
+
+		if (sd.num_spliced)
+			ret = sd.num_spliced;
 	}
 
 	if (ret > 0)
@@ -1834,7 +1933,8 @@ static ssize_t vmsplice_to_pipe(struct file *file, struct iov_iter *iter,
  *	- Lots of nasty vm tricks, that are neither fast nor flexible (it
  *	  has restriction limitations on both ends of the pipe).
  *
- * Currently we punt and implement it as a normal copy, see pipe_to_user().
+ * Currently we punt and implement it as a normal copy, see
+ * vmsplice_feed_user().
  *
  */
 SYSCALL_DEFINE4(vmsplice, int, fd, const struct iovec __user *, uiov,

-- 
2.53.0


