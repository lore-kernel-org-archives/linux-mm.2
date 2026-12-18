Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F3639606D04B
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:20:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JVAUeKGs
Received: by kanga.kvack.org (Postfix)
	id 8C63F6B05DE; Fri, 18 Dec 2026 14:19:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 829C16B05E0; Fri, 18 Dec 2026 14:19:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6F16B6B05E1; Fri, 18 Dec 2026 14:19:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 436F46B05DE
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:19:49 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id B76B61A0966
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:19:48 +0000 (UTC)
X-FDA: 85558068456.18.6007DE5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id D28D020013
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:19:46 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JVAUeKGs;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797621587;
	b=5+F7bDe1xxfW4gG7J6Yp98zgbeU29Cqu03eXZQjNmYI2D97kI3YkDR7SzYQC6oPM8fwCiv
	4SWXDuRaprIPmxz5IeTDBqgDUFWv429qYtpsgNAHDDR+2JjRkc7YcZneeAz1HFGiZAoblH
	ITQnAms3RoOoPWaZj9B/9xq0EeiVHIc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621587;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fdVW+zm7kjV2TtnnPbrzzNkuc6Z14dUoBAoUfpNZYLo=;
	b=RGf8js8/iRetYhubeDmlYZqLJoAF8cVT1NOCQnrr916VBt+DLN7qZlbZQZ/BGVevBsu/dP
	UogxDHUTZb5um0HdyjSKm72XPVnHJXkys27HJ0VQAYSjCqPhw0KI9++XMde00gBiuIl+h5
	RISxEIJyxIrqXJ0bkbXdk+pvlWyiPUY=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JVAUeKGs;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2A8C7443D0;
	Fri, 18 Dec 2026 19:19:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67E991F000DD;
	Fri, 18 Dec 2026 19:19:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621586;
	bh=fdVW+zm7kjV2TtnnPbrzzNkuc6Z14dUoBAoUfpNZYLo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=JVAUeKGsXKLY6Qo9Od5/08E3+atEethvMVdQ1YeIvrviQ2XMmowYqKbRSp3OFRSVi
	 pTCmi/FEuqpjacLBSnQbMOfZmkG0xzTJGvvuUu7Im1fNH0+kMZkj4YJNCK9aKCHKUE
	 aT/4tB4DNTZU1AB3FmxvKEdYhrOSSRfsdClqEWLL+hypeGqc3bBKkn3jQCrU9fq1W7
	 Mz+qEtF5ojfj3vRHsW1WANhY31Rf+c37ASrCxBsHIk8iQrzOMGU/cBWsfaP9pcGWEK
	 ekFEOHcVzAV0UAH2nN737UXohuApatube+vw7XyD/xqrz4fr+BBJr7t6xCX+cVh9Mh
	 ce4rqzAXnrUuw==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:05 +0100
Subject: [PATCH RFC 07/83] fuse: wake up writers after taking a reply out
 of the pipe
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-7-363587629cf2@kernel.org>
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
 "Christian Brauner (Amutable)" <brauner@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=2105; i=brauner@kernel.org;
 h=from:subject:message-id; bh=rmyVGtVdT1ghP5Q2dqiQctG/lv9OclC+Slwg4/vBQK0=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYaoPX7SlrC8ebP5ouni4aculooLdKLEsgeC4
 wZGUQIv0/GJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWGqAAKCRCOsFbVPuyx
 LdheD/9omwoXCcrTZW14fA6p5Yovpocamhz84exQ/0rj9QLrkm28DOizd9+UcUsbLZIlMrCXN0A
 M0sIuu9Mh6dJLZ5N5F6zCNW5xdSt06PA8V5IAASdqB9bPUnFiTsB7qwLoUhpITzta/4iIMMIkR8
 MnrH1wOUQBDyNxYwB9UWNHr7j39+Zy7yaoDrvQwTYSbnYTL2g1Dmu82InFpgKRrBOEXY6ec2aS0
 MBkH50SmHL/vBX/2aAjg3aZGXB86hKMoRozSTbtmjClDERAjT6ROk364IaLZ4xdZ6lLgniUC3M2
 smpf+FMC3gLngdeXiDdavIWQR1njQKUgGhj8JWCKIgGvoRt0tcmC8I7tmkgkMF6LOzlJOjU0OzE
 CjF9rrdQ0w+p3fVhQfh/sh6A2w2wbvVq+/JlKn3AyuNkGYaxWo2lJtMuf6nVR/tSYeUdAwWinqf
 jZKuV3mvlTj/m9ZBXH1Z6tZV1wYlylSN22iMtO2ZTRdqqcWokhM8e2120j1Hf+G1I9Ed0qc70qT
 qr2OhCec8bBNediaScDWuAvCQf7FdNnLhAfq4ISZPvGXHKeS1Y83/Z6Y4koKRCOEPeA1kRQcCCV
 w091JqUX9TBwsF0SK2iyVqgovl1/UWugdmPalkYfSx4LXm6uRnEjoBVmJ4HjqVgYV9mt0iUrBm5
 oOGbGHQSdTpZqUQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: D28D020013
X-Stat-Signature: r9gxrxfgoxhreoc5eg54t84ojh7qcuaa
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797621586-776006
X-HE-Meta: U2FsdGVkX19hZriYvIZgGjNhB+sD6oUHudlpxWPJKqfnjjgApHl9/BKXYqw1WDzwJLT+ATWg7nPyrBABW1q75ReM86QoRJgaYePU8AAx5Cw990VLaxkWxnnTSqJGJQbxfsxQIEH+TcMo2bKTLiFqPsYlt+EhB5oOj+eLYelDwmFJpw+bOunQpZVZZjbiUQ7rx3V7bsYUhms0Ibzr1oeUe7pBocZZUoDko9/MRMAl+GYGsgVi0apYEaTl4QhuwxMBCSEBu75ateo9JwPCGTt5u13Fu4mYvzJA+MHfvN1MWF4PMJ4EwqqnsL/GHFwfMCb7oN4vuV7jPxfVuuuMTGKop9Nyuv1qaAimXrbwRuwm9Z1FR+uNJd+JV0bBqcu2zDskS+geMstbpHGWsCl+En6+Bt3G19Ogs4J4w/1mHwY9SfQOfsb9qFqhhe5UVs/lTEoFy3j8qwEQhnCA8wngZfhk7bLewvODgyhMS+tpHB8hgu/LheNLmKn9a02cGvMO6/cNR/Iyv/kg6wA0/hyiVi+f3h2GmAqfjwUTj8CUpDpJxqomHLCZTPi7tJzEn8Gm87F/7XVC0Q5LheYvuxqkjVCIk6URp5PpEV68LnNXrnM1MFa+2j7Uw5U5p7ZLwYBSo0bBy9tQEya3+PyedUzYgrhwwLJz9ucO6L43KCz1Q5UqFEnko2KY51ICnMYlawJOW+5ox8VuOHw2+gEnd//+1jxW4fr6CwL1Jl5DsXAL7FiJJb16+Znruh5BlfpZdmXi8MPQsrZurky1JG4YDpmk4a7w6O21OL9RuJL8XhCNTQ0FxsDOZpx2CtjjTkSsME3hkdEZ3txXK8L44FcKPmqLgzNwpzOyvhMTyycLlyUU02gAG5jlW+mfw6asDF1KGvHZIzcbSeETMi+Vp/dqHB73xSo9n8J5LCxHhMm1K7yjefpcnKS7dUWE+l9fvc4XWgQS36gHhD8mjIiBel9HsjWjBjK
 3R2iAF8D
 Rtdo8tYTiyamNpJJh2R9969wd/5U2xRGfq+o5lWlG2XMqsq7rnDOPe0RdlInQ/1sT22hw1WIkZIDl0p/N6Kk9kQbHr2k3wHMBnh+F0AMV/28rjTzRC/HDflzE7r9Rr4ZP5PXrPFV7u7R0JiQvTxCCN7vmeXCOwWV5bUcL1i3lHXjy5uVe9LhwJ+gNubk6WIB9rAgyvFhHDG55+mTWlKq/lcA9J2VHH5Vqk5u8/cvr1rzNORXn/0iZhlPV40isPmqzUb2ytlaL+x1pvGkN9EBA5Qu/n7aF1uE+iH8DM9tVM05gok0S+kHaVhR/QJSCYNEyII9xB0ekxI9ccDyXBmu91HmYf7BTS8Tl03SoTM/Fq1WZiZwKoHjTzESGI+ceMtZPs7mM05xqL8P932WfyvM0K5BYwuLaqP9Cb8wSwHYJ1cLZasDBL2bpurYgaacl6mm9yMXtHeglYMqAZDPCJfgZvvaUjWaj8F5WPPlLHkX3aPIJkkKJi+aFMMcmiw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

fuse_dev_splice_write() takes the buffers of a reply out of the pipe but
never tells the writers about it. A task that waits for space in a full
pipe keeps sleeping until someone else reads from the pipe or a signal
comes in. If splice() into /dev/fuse is the only thing that takes data
out of the pipe the task is never woken.

Do what read() does. When buffers were taken out of the pipe wake up
the writers if it was full and send SIGIO.

Fixes: dd3bb14f44a6 ("fuse: support splice() writing to fuse device")
Cc: stable@vger.kernel.org
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/fuse/dev.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/fs/fuse/dev.c b/fs/fuse/dev.c
index b198cc729cba..432f9c15499c 100644
--- a/fs/fuse/dev.c
+++ b/fs/fuse/dev.c
@@ -1896,6 +1896,7 @@ static ssize_t fuse_dev_splice_write(struct pipe_inode_info *pipe,
 	struct pipe_buffer *bufs;
 	struct fuse_copy_state cs;
 	struct fuse_dev *fud = __fuse_get_dev(out);
+	bool was_full, taken = false;
 	size_t rem;
 	ssize_t ret;
 
@@ -1907,6 +1908,8 @@ static ssize_t fuse_dev_splice_write(struct pipe_inode_info *pipe,
 	head = pipe->head;
 	tail = pipe->tail;
 	count = pipe_occupancy(head, tail);
+	/* Writers only wait for space if the pipe is full. */
+	was_full = pipe_full(head, tail, pipe->max_usage);
 
 	bufs = kvmalloc_objs(struct pipe_buffer, count);
 	if (!bufs) {
@@ -1939,6 +1942,7 @@ static ssize_t fuse_dev_splice_write(struct pipe_inode_info *pipe,
 			ibuf->ops = NULL;
 			tail++;
 			pipe->tail = tail;
+			taken = true;
 		} else {
 			if (!pipe_buf_get(pipe, ibuf))
 				goto out_free;
@@ -1970,6 +1974,13 @@ static ssize_t fuse_dev_splice_write(struct pipe_inode_info *pipe,
 	}
 	pipe_unlock(pipe);
 
+	/* Like a read(), tell the writers about the buffers that were taken out. */
+	if (taken) {
+		if (was_full)
+			wake_up_interruptible_sync_poll(&pipe->wr_wait, EPOLLOUT | EPOLLWRNORM);
+		kill_fasync(&pipe->fasync_writers, SIGIO, POLL_OUT);
+	}
+
 	kvfree(bufs);
 	return ret;
 }

-- 
2.53.0


