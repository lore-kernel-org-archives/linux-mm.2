Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 17C7D607E3E5
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:24:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A9V3XeQL
Received: by kanga.kvack.org (Postfix)
	id 155616B0687; Fri, 18 Dec 2026 14:23:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0DE526B0688; Fri, 18 Dec 2026 14:23:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EE9786B0689; Fri, 18 Dec 2026 14:23:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C13D86B0687
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:23:07 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 1DA1F1A0975
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:23:07 +0000 (UTC)
X-FDA: 85558076814.20.8763616
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id EE33540014
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:23:02 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=A9V3XeQL;
	spf=pass (imf12.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797621783;
	b=aqbOFIoxgQKxOaEOeM1QvjKc2Mx84GdcNZIXZSmEExy2fkU0oaeEgsPSo4GIIpeKn/B3Vf
	aqPXXD0jsqxEK7h/nQUIkBAPN3keoRYZD7gpVAqhGhrf8DMH4b3fDOvUNNnjuprtYbdatB
	IpC4Zd+5DgZqF3nQJIlR/i5CFhXA/jo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621783;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pS8jP0FtH/aMX2870/sa64sWITPDaQ2A4UqbyMW8AG4=;
	b=3VubnrNbr241loMQBn4j4+KDrLA+tcdcHZSLQe0VpCps6XybxFscSHqIiYPuFv1/gx86Rw
	hcVi6rdimdb8i0n6KCSiU3wGBk9YlsUO3Fb5W7MAXksDR9x46M5x7OOIsEE13k620g/wgV
	U/X0Hp/WtxMW2Z63Vi79OjY4htfVuKg=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=A9V3XeQL;
	spf=pass (imf12.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4B38942387;
	Fri, 18 Dec 2026 19:23:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA8F91F000DA;
	Fri, 18 Dec 2026 19:22:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621782;
	bh=pS8jP0FtH/aMX2870/sa64sWITPDaQ2A4UqbyMW8AG4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=A9V3XeQLWnSh0PUX9/2kpgTNP8+H+Q4ofu2zeino1wEDnTIEna5btvhqEOGsAMJD6
	 ciqc1r67G29fpnEBQU083227ZxEEa4ni72tP8+QK/KIYDKlxUB5v77adHz6KIOPNjF
	 f0bclXYUw1YT+x9bDwskirkb9zbcFZ/gwMDMaisXWu9KcBVhvXI/TCthxRGvhZ658H
	 G0cbooItJeYzsjZdw8Q/8E1gSkthU1Tw81kVACjx8pURrfFgCJp88aqPtu6hQdwAm4
	 16/VP1NN+Cbz+kyiY3UtaWPKbyk8M3IoQ7Rg+UabkJ4FvTImnMPWWRnAdHOKMXV/Ox
	 kcfuz9/dyxhTw==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:46 +0100
Subject: [PATCH RFC 48/83] pipe: add the buffers of a write once per lock
 hold
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-48-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3260; i=brauner@kernel.org;
 h=from:subject:message-id; bh=UrFT4NAAQgRO9FQheo1i7JVR724R+aa+75rv1+m3+48=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYbrdEsqvl9YzsCcP+Om4rIBP7KhJBQ6oA1aR
 JEWTwCUV/qJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWG6wAKCRCOsFbVPuyx
 LToOD/9NpwCW2MQK9fJODwVZBndqt4e4tMJJKqBtlTvX+ocz8AnKz3JKI3wa8tl92icMD9bClFU
 ET7OAxGs9912Vn/iqI0goey59FY0q/Xf7WMSW+gRE/ooEs7XBvkOZ81h1JD1azgQu7Ouau+tTZp
 rEhrE53OPyfpKAiI2LlnLaqEkq4AneV0qzQWBFHz56W3qPdHd0dJWZxMgUMGawWnsWpQ6LjwLLy
 ZviSzBtciHdP5XiLpKugadZclt3vyEQzKRQRB18woDHOhGV1i60bXPAn+UO8e5MzkzZ6dFen5Wc
 xtxGH5QZfIVFxIwZ5o4ptijWhW7PlV47nINTFvrDSzxx72bO3eFz0e3MS7qTbNrnPJ9KeMPuGVZ
 OBVzTt5RJIZGrTIDuR8SlrE9Kb1hagQBBDM5b4hRtrDF75NCMsNC7+YN3s+Wun+Iifqy0kNG9ql
 ac6GVDvGPuVzJe/1BXYUsc680iOZh99ARynTi3owT+M6yiiN0NtvqKifF/Hz5kWa0qylAm/CB5Q
 gzv+DSj+7ulqEvlFYx3DI0tgx7DCjME9Szy9ugFCSEtrP9cUg1ECjlR/McgTBNqpz1vD5K+0mJw
 Zgt6DZlBODvtxl2FQu1c6/9tsSjH+oBwUsdLhjseXqr4LxQtTlOuWTWQ+y5qKXtNmGzkIBKLxKs
 +ZPTDbq0vyodhLw==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspam-User:
X-Rspamd-Queue-Id: EE33540014
X-Rspamd-Server: rspam03
X-Stat-Signature: 3xtbf39gotwc8uodg57fqpqwimcyzezw
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797621782-100551
X-HE-Meta: U2FsdGVkX1/A7GsGZIyhjRTycA1leKCws8AFd4Jrxca/2m5vlOvS+7QH+n6uxVDZx1PgmmOGts5ho6UEGpfWtAsd3zavx49tCGOiEZbHFejMJAv/VJ7n5clVWdU6oV2z3R9lAdKDdfdCUAAbD06hD16pxYKfyy+NnHlNz+ibhVCz7NubI5suZKmd7tpZ75mjkpwRKpjdHnhMARJUEK1ASyScfmx2CxBLMC5d0QyHNzWp+sE79Ip5cn2UncTW32KMYhqXIRDWr4JNBym83f428oj4Z69O7IkXIdKengvEN+gdu1NNW8KZlIMgkyLBo4q0HZ1g/9OAgexHyvU6U8/uXCOI7gw/z8qKzGLh0z77IMU2tKcsmgbw4YehMDUpUx5LWKCWdOciiPt4vjTd7pWcGbJqmFCvLrYbXOWhq0o8di8M0lzQZ9RsO5og3KG6TBKLmSImwVJnGF+XvdtAFRFT3CCbi0XrqRGl2UvISM6ahoMVPuAAzEGT5pU80NYJSRGqmUAEfYmbG4hAq3Jq9Zz9E9ElfXvkJo80WH4I2N1KlKtuhSLF/XZpf6SpYLahvTYFCybWrllFMBXCvBY25op3lUp7a8fmAorWuaaynztA0J2DKERWMK5iIdys0IkQO5Upd0Nm6un6DdqP8lrQdoxDk34n2hgnIfTIb2VnSVcKK5R4qJ6EuyrlDCfRKV5ZVGI2B9uLI1xJLxG5G80E7i/DjZ57IrVfRuN92T/qsek/z7WXpcnOfhe4HHiyNeFt0N4vPQAcN0hOUZnq//ezxu0GCUSR1P+buf3ljKoWzxOL+n1tB8JJPagKRxqFA67LDI6xRh6LCyHo5Y5XiP5NqW77K3zGUeKUaKkpROOA+JVM1hrzolxLNMITWK10HlPhG44UB3lPP9topIep2cuVQkGucvO9a+2bvh/i0g/PtCVgmUlrQkW6kkf90HjFytl5mS7a5QYxKI5bv+JcsGN6Cw5
 tFLm0mSD
 zm2/D+sZI+ONcZAalM/pKxTFc+72JqCzPlyGO/UCCH5KI8Jb7H+g4yyt5G5vIJdWCyB4mmkomrw2ZvZGkoYIIbqyzoNQW1k7O9JXig7eKovk2JCdOwp/jZ9aPcLTxdUzkEF69l+MagJH9nCDUdC1QOtZq6c4SW5pY0AE9ncti7vK8fSnTsRhhHnO/eyf96hTClwVtNcOZ959c8G4/5Thw+SF5P2f4jDhSPUw7pf2YcZ2kYk4qwKNdxEZJlK/QzzoH6GTDGUq9had7oJ85v7SltRCWekiQ1iPZ6gGeOGMXt14AEJCezmgQq+yLwbomxkKdRWjD7NCguALm4CIr8XgRwpZrjLAblbbvjq8Q11jhN6cCDLfe8UTauyOf+++7om6dO6418zG3GY/Cyjo5LbUSZPac9+bX0iTQ4Vwo33knnzd2wAb1teAbMf+OYXs29vWFJUWfMphG1ExIP26bpYBjwi0Nr3STwkud0y316h4maSlGw/ZDfu5YtvpAc940qDd/6YtN
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

anon_pipe_write() stores the new head of the pipe for every page that it
adds. No one can take anything out of the pipe before the write drops
the pipe lock. All that the early store does is let poll() and the wait
conditions, which look at the head without the pipe lock, see buffers
that can't be read yet.

Keep the head in a local variable and store it when the write is done or
has to wait for space.

This is in preparation for a write that has to drop the pipe lock in the
middle and must not have shown anything of itself at that point.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c | 23 ++++++++++++++++++-----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index 3bd1863c1cbf..10ff77395a3d 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -1183,6 +1183,12 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 
 	anon_pipe_prefill_and_lock(pipe, total_len);
 
+	/*
+	 * The buffers we add are only seen once @head is stored in the pipe.
+	 * That is done when we are through or have to wait for space.
+	 */
+	head = pipe->head;
+
 	/*
 	 * We look for readers now and after each wait for space. If the last
 	 * reader goes away while we copy we still finish a write that there is
@@ -1201,7 +1207,6 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 	 * page-aligns the rest of the writes for large writes
 	 * spanning multiple pages.
 	 */
-	head = pipe->head;
 	was_empty = pipe_empty(head, pipe->tail);
 	chars = total_len & (PAGE_SIZE-1);
 	if (chars && !was_empty) {
@@ -1227,7 +1232,6 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 	}
 
 	for (;;) {
-		head = pipe->head;
 		if (!pipe_full(head, pipe->tail, pipe->max_usage)) {
 			struct page *page;
 			size_t len;
@@ -1249,9 +1253,8 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 				break;
 			}
 
-			pipe->head = head + 1;
-			/* Insert it into the buffer array */
 			anon_pipe_buf_init(pipe_buf(pipe, head), filp, page, copied);
+			head++;
 			ret += copied;
 
 			if (!iov_iter_count(from))
@@ -1260,6 +1263,9 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 			continue;
 		}
 
+		/* What went in so far can be read while we wait. */
+		pipe->head = head;
+
 		/* Wait for buffer space to become available. */
 		if ((filp->f_flags & O_NONBLOCK) ||
 		    (iocb->ki_flags & IOCB_NOWAIT)) {
@@ -1289,7 +1295,8 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 		/* Top up what the reads that made space left in the pool. */
 		anon_pipe_prefill_and_lock(pipe, iov_iter_count(from));
 		pipe->space_waiters--;
-		was_empty = pipe_is_empty(pipe);
+		head = pipe->head;
+		was_empty = pipe_empty(head, pipe->tail);
 		wake_next_writer = true;
 		if (anon_pipe_no_readers(pipe, iocb)) {
 			if (!ret)
@@ -1298,6 +1305,12 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 		}
 	}
 out:
+	/*
+	 * A merge needs no new head so keep the cacheline of head and tail
+	 * clean.
+	 */
+	if (head != pipe->head)
+		pipe->head = head;
 	if (pipe_is_full(pipe))
 		wake_next_writer = false;
 	anon_pipe_trim_and_unlock(pipe);

-- 
2.53.0


