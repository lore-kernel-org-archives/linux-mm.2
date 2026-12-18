Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0F48960704C6
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:23:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LKa8Pn6k
Received: by kanga.kvack.org (Postfix)
	id 524E46B067F; Fri, 18 Dec 2026 14:22:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4D5F76B0681; Fri, 18 Dec 2026 14:22:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 375166B0682; Fri, 18 Dec 2026 14:22:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 0B1046B067F
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:22:46 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 8CAE21608E6
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:22:45 +0000 (UTC)
X-FDA: 85558075890.06.2A2142B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id D03571C0017
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:22:43 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LKa8Pn6k;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797621763;
	b=nxdNoBkVRQIo3YLYgmqusRs9uPbIjQTKKKD0vdzBiWuEK5lEKk2SsL1bAUtr06nFEzF4Ci
	VkV+M6aDcq/1pkL/GuJxy7wE1yh86efm+4aHwoUPeP85CxMLIoHAGo9Qq5G1SGA3WUAbVo
	cxzSa3z3PFmENF8/k6OovApQAAd8ozQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621763;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bdKfJPQS4Thb9VddVbAQMAycXWzhBffok/TbJ6GOPdQ=;
	b=Yvgf2e3CV8JCobY8oTxrhEwlMaWoI0bTmpUU0Ds6jf7CVOOVl3k012i0APtZg/dRtcFewQ
	zNlYPCqTwl23+3/i5Qpdj/B8D6oHBeT0xSeDnjoUg09rz5QkwlVW1XrPNMM+MYVBK/Wykq
	YU3Mq3gN5ftBQOHFldWZxdZGnclpm5w=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LKa8Pn6k;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7E70F62770;
	Fri, 18 Dec 2026 19:22:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F20E01F000D9;
	Fri, 18 Dec 2026 19:22:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621763;
	bh=bdKfJPQS4Thb9VddVbAQMAycXWzhBffok/TbJ6GOPdQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=LKa8Pn6kvFipVWfzFAMZBYb27r3AXs5x5bBL9nVSbY0XeO5cYHaAMwjlE0XmCvkia
	 quq7+NLNBpzMQF6zkTdGQ/sUEPZQLaZMufXFBH6gKN5/zJ9fKUNXd4rkaYWTB9qtfd
	 ugcymN1s4q2Sxe19u3yi3+4zeITSzo8B/7UrDc4S1R13S6OHrz9BYt4bMfgZUEn0bX
	 y+2Fq+z5yiloGCzIhBTL0frQdsEvPMYHzRr/5w11AOSP+cHFYBePSWZxVOUPoCENwq
	 bW5WhGJfyccMyL741w3FYJFDoiDOLc464nomOEe0IxjThAFFWozm7mQ2nakOjBAlC+
	 Jp5JiCkOVmb2Q==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:42 +0100
Subject: [PATCH RFC 44/83] pipe: add anon_pipe_read_loss()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-44-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2769; i=brauner@kernel.org;
 h=from:subject:message-id; bh=rwN1Kj/xFHHJsRHk4rnV0PCX20dvAxmC5fUnb3Wly5U=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYblqwaVknkLyWUB1D1/yA9GnPK4H8VuNmstp
 LTnLKW+FOKJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWG5QAKCRCOsFbVPuyx
 LRwBEACxC/sluwWx1yDBkxc7QS9nPUeKuDIlIGI+pwPF9Lbpyd/Af5spDrzi+S/Kz974wcS3Eu+
 yCPsm+qVgbrb+EfEqPgkK9kIaygf/bKjuyShhtSWwRUg4CLPQ3zx/HmAayirrzrJZwsZxFKrmTd
 W+yX2EMA4H2rpAXdo37/LCguKPG44bi8rLTAH0KRMb++yKgPqb/bBASmtHmA7gwsSM48hop5vft
 5guVBbkz4KVf0ur30OFQ5ia45ioXxvXuGFEtG9BT8yu3b72TvO+YK5bokA7B+5tp8G+nQoQTAwX
 YY00TJbYHHaDe41M6ZR5Qs8j/T2GIoqiksvaTxPDE5Yj5hT9ryeUZLs8YdxD0N2qcUP7iHr4yQG
 0ggldqBTlHaacFRQ3LuK2gWrKQPVOCLErS66i9laBN149yFymxntOsrL397bpzQWs7APD+86qQR
 4YsUd6/4Z2a/ID6ApS1a8DHv3Qn6L3BwsSaFFlaPvSTkx1pRBq6gQxN6A5ypHHn9FibFI/kaL+P
 P50/PGRmxXick7QLjPaG8ugduf7DBm+5ouUMtdbQL+Sze8PI4oo0XosEIPh6wUY7GP/ngYMV3AS
 x0gQJwu9QAvYPYHpXv0f33SE1XMBLv8esGnITtOYZ16K+zt6JqiWS8hVYcQLmSgrWxXFMFoGJ+c
 bPbmF1fHeUnD/4g==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 18aqeb8o8cxq5mh1es7jj4eubnpodc3n
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: D03571C0017
X-HE-Tag: 1797621763-891468
X-HE-Meta: U2FsdGVkX1+sVDCHUYbBdtuXpENNbzxgjW87CT5jva7yxY9JRVzMRMs9+T7HJCFInSr3pORKvm9YT2YGi4bG9AyUt40LmmsSFoYMvUkz36YPTMqGcXzsSDEsXNNAyFh7GYKgxU3er6iA/kTP4I6iyBZs14Podonfe0xJiUG1M4B6tZnlu4pAyygsFHToljMZI3/Mhlfrw8171Xs8tZm2ybtUHzv0ICUJDaN2suGXuPhUf8ypT26zyoVNZmTa66AU/3PF6S0gENdyY7YspUJlo6X74GqTGK/mmDGj33/+q+4hTA409xMXtDgIuTTXTeixNUcggB7J3rT/cSJgq1XEf5rWyeyNvWKkniCydg/WDTHSW51dfY4DQ7TLc7J3CSqPn2D25F/UDK91ICDiVIUmKdrVW+N6oTPbqExmM+21DWB+F2dnCBhtSZax7hBZlibpf+uPG3up25vrFXXLXmNJ8j/muhN/xZdd5klHBd2R1ckf2qjcrZhrw8stFWpChG+jVBwsg+Xv75W0RmcWkR2WBJYUfE8xNi0F4Xn7HBar67Ie6YoPgZMbiN4cLbnmajtCgxId6OCAvCbIVrNcWCG8//EiDNoyuy5CmLlt1PS4JQdh/rkm+0p+wbNcbKLD9azjstoVaZXTE58ZnDMNb+Vshliqpp3Kxxb2AG74PKZyYY434DZTCEYmZN9bEx8l90rv4VaWqSOK7krDBfsJKWRuWp1Xj/zuzE7qm/arTCYiLGgI+rUYB/oDeLO6dYHe/dU0hwTbSX4T/VSzp1TNlMfl4KGUmU6xZ7/6eTyWkvvM7XUXgW+w3N69f/XGKZhbJskBuZ0+GhcDNkGgnyRzD+Qzdui1NtDSxQNpimU0R0Ed7XzQAfLH3lRpDjAMhiLIqKUJ6vUW78fCZU9293i9AOTayqVgSHclYShUDRAH5l3ZsXi8mSeT50ztJx3fiLNbi4AcFGrOBKsAj+9Q87s6qRR
 BC2Dk+Dr
 mi7++tG7J8vnHTz+ieBQ+UyplZpg9TPx1ocldTB6AbKV1/AVfhmicT3/qdV9SrKgMPaMihLs1jE1qRzRjqx8loiyLvKovDThLmCyq3AoPDX6NgIC7nMkyYpFaoRQSKd2dsR/7GxbE1UczZTin7sPfpLhsW2zUJRryAvXU7sXxjTI0O9+xFUVdlZZedeHp6yVgNVGPVXSJqPsUlY8H7B94CDydA/TGhV9BG0ik5U+QLyWIzeHu6aWuz7sHwUfDckfMQe7pxDh27rnn/UXG5ROfTHOLYMQBmNazvB30r0qxDOQ/b3HWDK7n4Ip6ApYKc9zJoQgbK2AWsMdONCrbXyhIKX278HW2+kKrhCfO5FF8lokPH0W62Pp+B+n9vXCzFiU34PB3csFz/9mitF+0y5tv5e6v4wF04dFulfsYl3/25cIOM50hXZTQRl8VUv3IVDtVDJTyYNEqx3BjRjeW3gMJuxfZXDpV6xWY8fVOk1K0dL771tcy3JccuI0gUaFzZuCz5/D92vckQwane+5DzAFfsEEuaLt9Kit6MGSb3CEBYcGJbbCmucqtQ5HtMIJlZg+E+58rEvW769TXYCk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A read from a watch queue that has lost notifications puts a
notification about that before the data. Move the code for that out of
the loop of anon_pipe_read() into a helper. Without CONFIG_WATCH_QUEUE
the helper is a stub so the loop doesn't need an #ifdef anymore.

The next patch lets that copy drop the pipe lock if the memory needs a
page fault.

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c | 67 +++++++++++++++++++++++++++++++++++++++++----------------------
 1 file changed, 44 insertions(+), 23 deletions(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index 9edc7a167209..ebbcd47f7ac5 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -789,6 +789,48 @@ anon_pipe_consume(struct pipe_read_state *rd, struct pipe_buffer *buf,
 	return tail;
 }
 
+#ifdef CONFIG_WATCH_QUEUE
+/*
+ * A watch queue has lost notifications so tell the reader first. Returns false
+ * if the read is over.
+ */
+static noinline bool __anon_pipe_read_loss(struct pipe_read_state *rd)
+{
+	struct watch_notification n;
+
+	if (rd->total_len < 8) {
+		if (rd->ret == 0)
+			rd->ret = -ENOBUFS;
+		return false;
+	}
+
+	n.type = WATCH_TYPE_META;
+	n.subtype = WATCH_META_LOSS_NOTIFICATION;
+	n.info = watch_sizeof(n);
+	if (copy_to_iter(&n, sizeof(n), rd->to) != sizeof(n)) {
+		if (rd->ret == 0)
+			rd->ret = -EFAULT;
+		return false;
+	}
+	rd->ret += sizeof(n);
+	rd->total_len -= sizeof(n);
+	rd->pipe->note_loss = false;
+	return true;
+}
+
+static __always_inline bool anon_pipe_read_loss(struct pipe_read_state *rd)
+{
+	if (likely(!rd->pipe->note_loss))
+		return true;
+	return __anon_pipe_read_loss(rd);
+}
+#else
+static inline bool anon_pipe_read_loss(struct pipe_read_state *rd)
+{
+	return true;
+}
+#endif
+
 static ssize_t
 anon_pipe_read(struct kiocb *iocb, struct iov_iter *to)
 {
@@ -819,29 +861,8 @@ anon_pipe_read(struct kiocb *iocb, struct iov_iter *to)
 		unsigned int head = smp_load_acquire(&pipe->head);
 		unsigned int tail = pipe->tail;
 
-#ifdef CONFIG_WATCH_QUEUE
-		if (pipe->note_loss) {
-			struct watch_notification n;
-
-			if (rd.total_len < 8) {
-				if (rd.ret == 0)
-					rd.ret = -ENOBUFS;
-				break;
-			}
-
-			n.type = WATCH_TYPE_META;
-			n.subtype = WATCH_META_LOSS_NOTIFICATION;
-			n.info = watch_sizeof(n);
-			if (copy_to_iter(&n, sizeof(n), to) != sizeof(n)) {
-				if (rd.ret == 0)
-					rd.ret = -EFAULT;
-				break;
-			}
-			rd.ret += sizeof(n);
-			rd.total_len -= sizeof(n);
-			pipe->note_loss = false;
-		}
-#endif
+		if (!anon_pipe_read_loss(&rd))
+			break;
 
 		if (!pipe_empty(head, tail) && !pipe_claimed(pipe)) {
 			struct pipe_buffer *buf = pipe_buf(pipe, tail);

-- 
2.53.0


