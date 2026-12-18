Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C0D086071367
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:24:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P4oy6Hsu
Received: by kanga.kvack.org (Postfix)
	id 23F656B0689; Fri, 18 Dec 2026 14:23:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1C89E6B068A; Fri, 18 Dec 2026 14:23:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 01AEB6B068B; Fri, 18 Dec 2026 14:23:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id CD0E96B0689
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:23:14 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 47792C09A9
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:23:14 +0000 (UTC)
X-FDA: 85558077108.17.97C3672
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id 7052C180009
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:23:12 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=P4oy6Hsu;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797621792;
	b=Hx7d35f3HQV/AlGUTI9U9keMEmudMfNRaNjtoMyZaVxL83wfYzQSLifZNTPAcDS1Zl2O+p
	jZHqazC9KAPC4aPa9INRmmJC/QUMADS9rEsmxKD0Frmfu6uG90aRP9jw4vYSw+3ojGc0P3
	CA8k+M84O6L8xYGmc4kQUhoCnNn+6wg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621792;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nEKsHiyHMxwtofjVA6hj5rqSeQ/IwsigVsD/78hCYHE=;
	b=gPwsySpHtyZ2MOsrgexiAPa5wWSTLVh5YBXsGxT+fx9cPEDk4SnC/9XYui6cqrA57LVTC8
	cPXj7y1tmXV9JjmT6gWDkg/5Mi6nzl1UHbl31+QV+V0D4gcDKc8pkzN3zKdzr4QE5jiaWH
	7Ycrn3PYGXZaQ/Y2bLeEa0RwVS32OeA=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=P4oy6Hsu;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C6B8243FCC;
	Fri, 18 Dec 2026 19:23:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F0771F000DB;
	Fri, 18 Dec 2026 19:23:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621791;
	bh=nEKsHiyHMxwtofjVA6hj5rqSeQ/IwsigVsD/78hCYHE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=P4oy6HsuqIhLHHCzAjgfbEqPSYyvJfQreDgipXfEp8cb8b9TXSikFYdRxqEMj9fxx
	 LoaipaLsM6L3agaS/aYUDQCylDQrAhm5U7Ojc2f7a+u6MFRBn1ilvpQBtX+8BhOLhN
	 0cD4ZxESr+42FZWV6uC2u4qMenxpv2vaPiVLXnwcjs8yDr0vLIjAJXswEa53N/hlgf
	 Dd9Kw8bn8NnggxvB6MP/SzPXd4BRvFsu874H+sTrKXZ9AjAOgVFWwmIBV/WYaviAtY
	 lw5kj2Y7R/zubXiNL8bgMGc6mseaCEWRPJs5Zq4ABSHiwnCRxqusp7tUIFUDBdkaEc
	 yFmEeC3U+Q+8g==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:48 +0100
Subject: [PATCH RFC 50/83] pipe: add anon_pipe_merge_buf()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-50-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2214; i=brauner@kernel.org;
 h=from:subject:message-id; bh=KQCt+McpdBMLy2p/mx1Scj5+d6O117eTuPtdD8/YxNQ=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYbuHI1+o8D4J3ffpYyz135rQYSagMP6DKray
 rCQTYa/qY6JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWG7gAKCRCOsFbVPuyx
 LWiREAC6DJHBf6v2xwAmpmXH/hyNTWaGKvfhaFOxSlgjEcCYz7bd2N43o78YvXP5w/nbboV6E2v
 TvQaRqQEx8SwCovMhiwFT1zg6/qRN9qMp1dIi1BXrwThvnMHlbiwQ/S4QtPPQ8CK3sVIkqIKkzE
 N4QvGgeh2+cygJ/7hNWiR/f2Y6jxbkuX9dx/Tw7rNkgygH4pyqENwuAdHZC5ymWqMtYjxA/KzjR
 Jx7v5nRXWulX14MkMqzm0GDYxKWXlkqN5TXl6J32bTynff+ZLHT6iUC0dTD4luMF7QVXDILKLBa
 c9oEktZ7EV6J+GcEr7oQc9L1br5erW6Upxzr17oOMP/4MBru75TbIRj8tJycMuuOGTXSNHkJSil
 EdDUObZaBOrCq1dzkgi0W9Upe/YBjFE4cq1bpLf/F7y54/CPTzlA3Kalnp31IKuYsWbA3mkg8Bu
 ktEJ/ktMUfytoaJ8lAR4MVCVn+vlRJiDgFY5FfcsslpSTr1e56NL9pKsqgsD3yShHifEsaZAdOL
 o6b4QtNFXxLRcBa/2KBGiTOnjGGLdjpWyJ2KofnefX3fW+RMSdOLGiQv4w9+OePPwlI/itRJKgl
 v+lKES0eK7ZvMg/5NiDzdXHVCPWoSxdfeBQ0UXKVpr+vnxNIL94MOTMupBwB2HKJtD3vdOu/0Xp
 0PXE47x0vJlEYSg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 7052C180009
X-Stat-Signature: oabh8msqpp1gf9ehwc3ry95aa8c5yiky
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797621792-190441
X-HE-Meta: U2FsdGVkX19Yb0HadQfJvuMEdBmyDmFby/lylwjyxjsB9noPcTaNquJn6C+8VUKJ15DSzWe+h1URHZYuOuiFORSC0SK8NKmi3lMnruesAmFo+RDd8S5U1h1cE7wOIW5wB47n/YBHPUfgwgdGY9GCQkeFaoLezSAbI8P9/2EhZuo7247oN5QHPnBSOgVgEa9u3xxAvfB8b8L/l++ExnwYjgwwUxKAITvSW7W022VBWzZjHQ95PCH0jyql7Ys0MtWrd4BsbhHKJ2QHE88etbavYqoE5whoRjzHIzxKCKte2tpkfgV7+mMISVMruEdQ2ZMb4fhggr6t2Aq+s4sGrQhiiawjCYS8/uAMWerFKrTw5Yq7GYUH/cGVrP8ez94efEu5b7VKA7YQ0CZo1hDa4lN5xNB1AnQm63Fwfm1sTCDEoOdNxAFaUN1NkskrOdti5o8X1K1qUJpausXzKBLOXlzpGi0OS4sogtdjBXNaSJpSPyrgUcO+QTbvhmzwXqQ1Wt9SxR8WlG5ODgJn3oJnoif1WinO89YMTNbgg1EOAwIRx/DZx3SxAfQB4ypqcUZBKS/K/qUBw6WURloZOHhw8GzEeLbaNHb+RQycvUfcQ+ERdLSttSQHkxlmr++mZ80nNwx9Viu1ofIApc0aMKrIKOK3lfmYQZ8JiohxmMFtSph2RN6r4W3L8MklqLi1DRCRLI3DwKh4HTrm0K/sJKP4hQ9ygUpNHU6tSpnPc2FxJOAEhA6eTPeEFko/KR4cWQMsyQytHkP6HkYIyvfRQdnEbn+dPekVo8guD/xWhWIzqNU3MJtI3qSSPCxc7SIjyE6u9SLtv8HfgKjPrTc2q5GfSWeMDT4tdOnHM8+SBEDAuAOf7VZp1vg6C5A7ti5IoZ7skqgAyx4GGH2Ha/lS7ijh2T94LLztRrgLoCunkv9mqcQviu6SNysJlmtkFLb5GVp4YTBC+imrIVIAKSq7gQlBN89
 AEGGLGtb
 mMIxbDFk/pSUpy7bvcxXSsjqlSZItd6c95RVnR70zbqXyU324Nkpf0UdHqFixnSv32pc0/nyL+lhvHyve/+Ji24OavPSt0jsJW5IQGwcWfINz7CucB2i6LMhTTg9LkLttriPAsN9nk8+5aoS+CwIMzl8TuQ5RSd/LBGz6XTlOWSWJw3ztMbsJNjZevvVKVW6ugffcDiV7IlzWtBdGK6JYHbyxC7BGt5nOcwAaTjNUo7oGdAGhAy5jwwyjTxDLBRgmcK51ifIvxkIqHgpSwvlp0pxN1QydbxZOxd1boSNsO0bc6Qr7ggew6E/O8rphRsgeNgQkA0bP8QKXwiwfZFeSxEJfArwEtbXC3d0HatxP3pt4quYGZMiowpsTVt3PNK8LoGpV75CBnDjQLeImaHX+HA1h0fSAygb3cf2Pc+76nv9fPMrfPnOihN5tY/tVag8EjWcHUTWeQoVgtK+E/6Z6rMHcBA00xBzMELKgqpTm5YiDq9x07C2UA0jAPOZ+bFfIWxbpmjOh6hKdE+g=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Split out the check whether the last buffer of the pipe takes the first
bytes of a write into a helper. The next patch needs it in a second
place, for a write that looks at the pipe again after it copied without
the pipe lock.

The helper also confirms the buffer. A write used to fail if that
failed. Now the bytes go into their own buffer. That doesn't matter as
only the buffers of write() itself can be added to and they have no
->confirm().

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c | 27 ++++++++++++++++++---------
 1 file changed, 18 insertions(+), 9 deletions(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index c94fedcd1d67..ac388526c8ed 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -1162,6 +1162,19 @@ static inline void anon_pipe_buf_init(struct pipe_buffer *buf, struct file *filp
 	buf->len = len;
 }
 
+/* The last buffer of @pipe, which isn't empty, if it takes @len more bytes. */
+static struct pipe_buffer *
+anon_pipe_merge_buf(struct pipe_inode_info *pipe, size_t len)
+{
+	struct pipe_buffer *buf = pipe_buf(pipe, pipe->head - 1);
+
+	if (!(buf->flags & PIPE_BUF_FLAG_CAN_MERGE) ||
+	    buf->offset + buf->len + len > PAGE_SIZE ||
+	    pipe_buf_confirm(pipe, buf))
+		return NULL;
+	return buf;
+}
+
 static ssize_t
 anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 {
@@ -1221,16 +1234,12 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 	wr.was_empty = pipe_empty(head, pipe->tail);
 	chars = total_len & (PAGE_SIZE-1);
 	if (chars && !wr.was_empty) {
-		struct pipe_buffer *buf = pipe_buf(pipe, head - 1);
-		int offset = buf->offset + buf->len;
-
-		if ((buf->flags & PIPE_BUF_FLAG_CAN_MERGE) &&
-		    offset + chars <= PAGE_SIZE) {
-			wr.ret = pipe_buf_confirm(pipe, buf);
-			if (wr.ret)
-				goto out;
+		struct pipe_buffer *buf = anon_pipe_merge_buf(pipe, chars);
 
-			wr.ret = copy_page_from_iter(buf->page, offset, chars, from);
+		if (buf) {
+			wr.ret = copy_page_from_iter(buf->page,
+						     buf->offset + buf->len,
+						     chars, from);
 			if (unlikely(wr.ret < chars)) {
 				wr.ret = -EFAULT;
 				goto out;

-- 
2.53.0


