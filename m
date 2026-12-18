Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F2B45606A6A5
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:22:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fg5jQdb0
Received: by kanga.kvack.org (Postfix)
	id C9BD96B066A; Fri, 18 Dec 2026 14:21:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C26F46B066C; Fri, 18 Dec 2026 14:21:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B145E6B066E; Fri, 18 Dec 2026 14:21:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 7CC7B6B066A
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:21:58 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id DD2AD408F7
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:21:57 +0000 (UTC)
X-FDA: 85558073874.01.6524CDC
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id 0D3BBC000D
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:21:55 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Fg5jQdb0;
	spf=pass (imf28.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797621716;
	b=jTsIMgd+vVsldTqPGk8elJ12BM9GXemx5+Gmxqf6YXs30cFsa3wem7RuW+TKNRKSd9TlQq
	VFFwGZ509XtHEmlvAxBuh9m30AlDdcoHRrlUtZxUbYZHMUeXr0cE/FJ4A5VveYfhtxQueb
	YizriDsjlp1GtP3Zr6TgomETSoj/tcg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621716;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Bn5QabsbqMqpPAJwuvtQDR4xSQnu4hWM1CKZcDNPkVI=;
	b=sJrzlV6r2ApFtaCQcp4+2RfT7eq3Dr6sNBD3IzKymn4UuuOdwfu+eViI4O6cUTlS8MwOIB
	9yFVsKoKFBQO3siDagYD25iVPrh//ebdM2bosVbnzzX/lJFKcJ9lFZjrYowxAg2Il7PGlF
	9u5HuuyptQ5FnQtYy8Y0/RsdBMZWuTI=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Fg5jQdb0;
	spf=pass (imf28.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 636144006C;
	Fri, 18 Dec 2026 19:21:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E72E11F000DA;
	Fri, 18 Dec 2026 19:21:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621715;
	bh=Bn5QabsbqMqpPAJwuvtQDR4xSQnu4hWM1CKZcDNPkVI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Fg5jQdb0zOnvg4QJbZT8qfNIWQrRKDVOjPOqS2smyHnocoCgw9umcQsP+sSexXBOf
	 0u/tVx5uosbofvOZK55LpYatxjcvJD9uYosd0Xz4jYZd54olEM0jOBGXiMmYXe6rza
	 88+/a0U8A6rgAi/ajujvHdI3gozSGUg21geN7DG8F5ZMQbcEubCtUOg3SFPqpxmwWm
	 DGZaks/0I5znMTps1UKGOpQkBv3pwt0hPum7rvOCpGLKYJnTYSTuHsCSWqJr3Y9tGY
	 rh680Qd9P8u3V4LpLMufitlY/wVP1d1ZgcvD2NvWmDzBUObETzmAFV9Qaw/K0CDz5Y
	 2JdGonWTxONjw==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:32 +0100
Subject: [PATCH RFC 34/83] splice: exchange the rings when filling an empty
 pipe from a file
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-34-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2942; i=brauner@kernel.org;
 h=from:subject:message-id; bh=r58ja1QFxuuTQxLFk83b0arDXu0ph0t8hOERNKWto/w=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYbU2/VKrN9qsUKx9nQwwiMt5ZKr/Z4P+u0Q/
 0wwe4qaF3aJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWG1AAKCRCOsFbVPuyx
 LUA3EACjT9nzQ+4OSNWldjuvVzoevEGr3lGhdNvSL/pXtIN7qpHuiDniWdIe822cNnD0j/8PcDG
 b5fu9Bg4G60PIVAYjUmIHWFYLmBhr0n+NIfn1PDP4mMdWseaZYzNgDiVEmYqL0qzM/sTLeTcBqU
 o+TYCGvslD3cP5+4SChPR1ugRP0LlKaol3R8K4IqRr0KxCBgRBtXV4304847WLM1jjexYiT4Sz8
 FefAhTe1DqwPw6rCy9CfFrw3DVcgLL/uFEyducjFmqhT7QIObXzB00qbUF/kVwXzLY1iGjUNRq5
 aUCizFT6rDndSQGVoTVudyU4Xt+GJcOUcvTDqQ+2O0M6LqzNG0sPZ96m2upoGklBbYs0SgBgX04
 GNwf/oUsXyLW1Z5fjQ+IcK27uTHOAw96JN0S4eSW/E301R4rQX4FYWOJMUs1CXFFL9/O9eiUOCA
 SZ6hpW7V8l5Is0SF5MM3MHw1Oqh1k9jycu3ihtH2J/KuWcPB0ccrrypDQft1emPCW2kWI6zysSL
 4BKueqwrFuhnZqcrYONT6Y6FbBVHgO9uUygF+pIAseN1yNsgMrzHu0CyYqO74h7hbKizMbVU4iQ
 JcYD4xzKZGTpwiJ5wGmC0H7SALr+rZyy5tUtc3F141az8I/K7Tw4uKh77HB26VTSQzhqLcElYf1
 rhZBO74ctDy4kfA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Stat-Signature: duksudq553gk1jfhiu7pqssdynn6gtdu
X-Rspam-User:
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 0D3BBC000D
X-Rspamd-Server: rspam01
X-HE-Tag: 1797621715-211990
X-HE-Meta: U2FsdGVkX18Jm/59jYB1cWYM78UrDrucf24wDhLMJPyZshh4Z8pBbezteHe3z8jh3SOf2/0D/Ac/SGTaUXUjoCzrxAc2XT0gP0K5s/NsuEIuOu2sv9EQ5w9yzLdWP2Mur+dcK1NT6TGMyzdCa289AVgJ0I/YKCaWFtGjKe+gdZ2PsNzwT0tz0CWbqDP/uOk9SbdhBj7omFC45Y1h9Y8+N39EkiFJ35jSyy3hNtB2FUVtzBjMQtwlLODO0m6p0oomf38Z9pTFTtc4JL22/dcU3kUGhzmNoHKbyPUY3g+HRBw6gT5JvWSal4LYriiZuVnJnZzYO7gJeZXlsBIfI4rDe+WDtgkDGPEfFU/MmdUTtlN4LTE5Shp+OIPZVnsJdRBhQ/6iBSkkEA78nEqNJHjvLjpaSBmG+/zWOYtQAAgrgG08dIbBj9q3i6rRcmQ8+GKsTWJYzSsHXaMx637rrg9ygQ8u6xbZvoOPXzlUJjSk+nsBJB4oWW1VaVG/fJczAvE47aDlqpIbwqIewqZRQUdFCvdJkoIuDGJCBbDN8BqErHbTfNX2HHfoKIjocRRPUkitEMmTTOIPP/ksYo6OXJqHp9aGbPtp7XbDMjrYe5n4Wmy2a+yxOnsfwgnHeX6mzZhnIUvTh5vADUgMrduKa/o7rISO5PIhRcZ9Um1DBokQNmqA6h1ZYIIhs3Rph8A9kHEFvq7tR8RLf4WIfzUEtiAblSbTiZHDUsIcqNo45Us+do4rvXemqNfAw7CCoCAaQSCH+k2vkBmwKkhREfbQOgwhHnolYXK0R4ws2qmFSQXJ4t3hjO/8lJUGMuaiLh2O9uwlo3WGaxOmI45HsGjAhLtEwD0OQUlTgfs5VoaX0D16lFGa8uwVC1n1pLB2fnO3jhNADQIThPEYySRl4R/1eYGOv6QkwLrGbmg0cBdFRT+f87X4VXiZf7uIX0oPRSk4wGuJqj2vRGiDuABd0cc+2Ol
 vt4yj+0y
 wClaBjvmwgcxNsHcpABNpuU9Tw3pDwsLI++MmrapFFV3Z/RGUoQBSz/3M5GX41Ina4OC4eVko6OGxuCtKe6WvbjX4ZMeD6Fa79eo9xlLcgobfs/hmmODNdF3ckyj466KABp54lD2m36gBBH5+MECLhmmml+x7MilaAaZ5eAvB5o8Rcisx9ULWoavoHMTO+ZSfliMvQ2+trk9wN7xdolWgH4jbDa3rZa8QMGEvbfmkLBtVIeX1mfcHliHQRw0kYQdTNJXdgrIIFKA7F9xB1vdAOkAvkIwQfUOTQ5cj0prkmsqQoSYMtnnxBMnsiZZL0RkfIdkDUSlUZOHdgndBnHTjPJ3xkuqf1dTpkcMqCLRRsYiGJ/hqp+tSj4VCoIbwttDzu6PMonEd/8CHJw0IiQF3hQdHguc0WszPWfTRUoaAxeL8ouPREO1kyJI8+KodnmhSM9K1+gE6q5HPQrNILrPqO5Vf+fxYIx3C+PoGzgBztA1cxvSP4Zcz7qyJrhakHxSogg9D
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A splice() from a file into a pipe reads into the private pipe of the
task and moves the buffers over when it has the pipe locked again.
Moving the buffers over looks at all of them once more. We don't need
that if the pipe is empty which it is whenever a task fills a pipe from
a file and empties it again before the next splice().

Instead, let the read fill the slots that the buffers are going to have
in the pipe. If both rings have the same size just exchange them then.
No one can see that half done. The ring of a pipe is only looked at with
the pipe locked and F_SETPIPE_SZ replaces it the same way.

Moving the buffers over takes 35 instructions per buffer. On a Graviton3
that is a 4-6% regression compared to what we have now for splicing a
file to /dev/null through a pipe and a 4% regression for sendfile() into
a pipe and for reading a file through a pipe. With the exchange there's
no regression for any of them.

A ring stays charged to the memory cgroup of the task that allocated it.
After an exchange that can be a different one than that of the task or
of the pipe that has it now. It is freed when the pipe is closed or the
task exits.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/splice.c | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/fs/splice.c b/fs/splice.c
index 41a69cd02ae0..de5ae4e3813f 100644
--- a/fs/splice.c
+++ b/fs/splice.c
@@ -1291,7 +1291,8 @@ static int splice_private_pipe_size(struct pipe_inode_info *pipe,
 
 /*
  * Move the buffers of the private pipe to @opipe, which is locked and has
- * slots reserved for them.
+ * slots reserved for them. If @opipe is empty and the buffers are in the same
+ * slots of a ring of the same size just exchange the rings.
  */
 static unsigned int splice_private_to_pipe(struct pipe_inode_info *pipe,
 					   struct pipe_inode_info *opipe)
@@ -1303,11 +1304,16 @@ static unsigned int splice_private_to_pipe(struct pipe_inode_info *pipe,
 			 opipe->max_usage))
 		return 0;
 
-	for (i = 0; i < nr; i++) {
-		struct pipe_buffer *buf = pipe_buf(pipe, tail + i);
+	if (pipe_is_empty(opipe) && head == tail &&
+	    opipe->ring_size == pipe->ring_size) {
+		swap(opipe->bufs, pipe->bufs);
+	} else {
+		for (i = 0; i < nr; i++) {
+			struct pipe_buffer *buf = pipe_buf(pipe, tail + i);
 
-		*pipe_buf(opipe, head + i) = *buf;
-		buf->ops = NULL;
+			*pipe_buf(opipe, head + i) = *buf;
+			buf->ops = NULL;
+		}
 	}
 	pipe->tail = tail + nr;
 	opipe->head = head + nr;
@@ -1338,6 +1344,8 @@ ssize_t splice_file_to_pipe(struct file *in, struct pipe_inode_info *opipe,
 		return ret;
 	}
 	reserved = pipe_reserve(opipe, splice_read_slots(in, len));
+	/* Read into the slots that the buffers will have in @opipe. */
+	pipe->tail = pipe->head = opipe->head;
 	pipe_unlock(opipe);
 
 	max_usage = pipe->max_usage;

-- 
2.53.0


