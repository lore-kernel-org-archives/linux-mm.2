Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CA61E606B9D9
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:24:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KpI6ACCG
Received: by kanga.kvack.org (Postfix)
	id D3A866B0685; Fri, 18 Dec 2026 14:23:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CC6206B0687; Fri, 18 Dec 2026 14:23:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BB3256B0688; Fri, 18 Dec 2026 14:23:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 899DD6B0685
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:23:00 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 0A784A86DF
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:23:00 +0000 (UTC)
X-FDA: 85558076520.08.F1CBD2E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id 3C65E140010
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:22:58 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KpI6ACCG;
	spf=pass (imf23.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797621778;
	b=InDjCj2tvWgHdJraTMxNa1GpDrO3hWGYzRM5qldXVi+rm93TswPAsYPQYUJqhSxI3ekO5R
	VgsP9fR3WENSdtdWFJfIy/wL913QHnlC2VkDxSXeUj8bbg9bLWDn/8+BWGFF8TTXLw3XZg
	SF9BTz/0hE5qZ66+d8Vqqcukg75XeUU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621778;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0+cP9Foe1wooILRz9I7VlBVPY4LCIB6hqcBo76mPTDM=;
	b=s+/SoFJWRTO1GiZ3Mt8uXR3TE1GTYc4pvllsliOQRtj/RCE2LQt4VH63dT1fsi7Z4yxHQc
	ykq81Ps9CbsYWv+5or04Il86NWcWGSEUSjZhbLZDEIfgB5mkyv5UqjZcbCpymRKzVa5mYC
	bqjlnYEz9tDDFF0xSZfpPAMM/ahqGRA=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KpI6ACCG;
	spf=pass (imf23.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8D65542466;
	Fri, 18 Dec 2026 19:22:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DC751F000DA;
	Fri, 18 Dec 2026 19:22:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621777;
	bh=0+cP9Foe1wooILRz9I7VlBVPY4LCIB6hqcBo76mPTDM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=KpI6ACCGaRgLlqQwYYpaeUdv6MyIEDjAVbaC1Qhf2ly4gORoA06+bnADTiOz4jLrR
	 jtz1NULvwdg9f4vaxMm0KOaZQFpWhzXiU5lXt6VdAb29XYhOnaNnjLGTT2F5sChwe/
	 4tn61NSojFlZ7kMrbQBAMnT7Kj2u1OEkyG9TuUir9xgPnwoZpXy8utCdOdT5pJ4y64
	 BFBg+6U1+og2AeL8FvG7PJNBJnvacas5DKkaf4DwGca9m69GoAzw8EyZThaIA/tBIu
	 rdFAwXfU2j+yx+vTmIwVGueWTkBeOBe+OAua4tYLUcUh7RjLVF1DFf3+1WNL4uM9C4
	 mKIPejPul5GZg==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:45 +0100
Subject: [PATCH RFC 47/83] pipe: add anon_pipe_buf_init()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-47-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1896; i=brauner@kernel.org;
 h=from:subject:message-id; bh=OZ4HZIpy/AgN5a/HRllJQu12E66N1Ot6quSdQKTr6rE=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYbqHFCxXA83D+I5BSrnKZDytA0Ex3+nfIixi
 HJx5HFshzyJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWG6gAKCRCOsFbVPuyx
 LbWiD/9Bv9RFL+PYEaTNnfYMogKMXPgWC/UI9IxXV0c77hw8jGhN6Rh0Xq3mTfumChbsmPZCl2z
 Crx+2aZQLHmFPRqAGffSulkY9gSa6k7Ije7PsCd9HOgQzegWsT8P4hx6UItqtyfqvbH2IDhQ7W9
 0eMPQz33pquUrCZtoKt+JugCo8O3oqqOK4s5ahrZWYZfd50eqjuEXknTOhd/yo48aj8diQ5fyJy
 vwJDOO/M72I5qtW6WTlppzY9+SFXsJBBKKLm/ziWHaZbKEq9XlfXiDG3xVyaz4tMaE3kdLn/onT
 v0Moj8kcVduyCtvFvkGYDWIoMrxHBnYLyfTc1IDbIjwYH0LvCucISJIjcR5St3eP2s6449t0ze1
 5OP6QfqsQdPGtJDt1su07nBcITtMpvUOaKcCZBkhrXXTJAifJ5f+3yR7FR6QPukZQ8BpRlJnLRW
 g/iD3SXiqTH0Cip+8odYgll3IWzlEUxffukQCWxLI9JZ9R7BpPpbbIdIyk0gH9fEF8jZvlFiH4Y
 0bG9ZrS6Bew4CQW21oR+qiIGo509PEv6rBLsAWyqbjPWuA7oRihQlBcNFrHRJmvngz6TNtCt7hE
 ZYZDPwjuCeK4vdU8h3/nkuhrepSDn2XxYq2iqONsw9rjW89DYtIm7AClwUiU1pgXdqwEJc9GslC
 R29dPlwj9seMc1g==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspam-User:
X-Rspamd-Queue-Id: 3C65E140010
X-Rspamd-Server: rspam03
X-Stat-Signature: 5xdmn8xqyypy47qrrkpebaxuxxin7zux
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797621778-607811
X-HE-Meta: U2FsdGVkX19EDoa7t97UwzPYdmhfSlXGGG+B4K5DpMVfSJC9tIoBuNkR3x5z2XCGIvTbJNW4ffyLsx41SduPlaC0cea8N9ORRsrAkUknCRWIQC0eOPR8FKn42dZ8hmMj3j6XFIemcI5Rm0qktywLUaB9IprHZCTlgAjSHvd+uW7FsC8/CgYIpQKBZ5CDiK5xAzOfKdjWSu3NMQzOnEhKIhnTFNKS6x3CE/Se3gBf1TQziQFjtvzEy5p90lZvOCoMXfILo/ZgO4kGdaa30eG3d1IkB3xUN3PKTgF7CyeKEexOto/t4vZOfub4QHbYrsG/lfi3+W90an10gB6v1/56f8+90RZ8tls0nuKiMe1ZDyzIj85+AKBiqyNQR7+TCgSCKt8grDPSpTcM+lpFPw2CY4bgiuq6QAa+1O7IZUXEAG7W1UmOk8XIcjYz+D4abt8gPb2cBsU1A7CNRypsE0BGx7Ml6bxgjcmeZxeu2suAnd8p55/IurN5AIF6QYR9/Bmr3LEJOZeonsEytmsbak9kMk5DiDXionB2RuGYLXQjblGpTR4+KVbrNIdPIW44qrlAgW8BYU4raqoMLq1sdhcYTAB8YMKNFTyELq4g/QeRMFgaBlHxT0l95yr1QKrYBfeG+XhLujsmBNk1dDHg7ZtvE2SOCm8kXoTOYrdmfDN0FMNjB4h6zbTra855bQUKgxv34ntfbYp9Gb9FOx1VzCrMDus3kQQx2mS9Sb2ZoMe2E4G+ks7FzePBmj1WOK2hv2lvDpQ9wO7VaRIH71ESzSdRtMs9LJcY4Q9NK6bL47C20LtPpWVjV9JlzvNENdeO9X/teWyCHvqIqhDFMP3z5Dd5eGJkG/Y/Al6nhCU1YdhPJysGLJFPdhHsOPOYuAalCE59Nd01rrR8gQK9CVudGRisVtoRxuke+P9+CIjFHCdxmZhGjcRSmmJ0f5UdAc79Phk7Qt0qMqiKR7ykRoheQEE
 HgmaaOOF
 NHqWUg7OvDVDnizo7sw+LtSnRHCxszDCItsIHwC9jl9lIUQ0W1okdAw0tq4M9oqaCiwcOZNnM/ljUGcu4Kzxd7Q/IstErNVmlp12654WzAIqo9NpumNDyFVNCRWCsp816tpukxH9IIUiNLu8eIefHxW1wYoiung2TvZZKhpNCeUaOd1ENeokgfTIPR0bTK1rX8mUurxrWQEngdwbgP7gIyNy2o+7ISFC3Gxw4Xp6mhLVCftOpNDvFDcPReQpb3FjSHJGODBbLMamPqYaISoPDb0qp5enEJMBJ7jrwGM7VvwFgKHXMjlYwpYnM2aEKPOlhV9o4EAbibfujU6TWGeCVXp8TMmXZpXap2Q18+0knqk6x5czV4j+zZgvYMXUIrGeb44T7eI4hZPloqtq8P+egPNrvX4BNZJpcaRZYt9FKaWzLK4FvpC8Jv6gKgGOn7mVDUOd11GmymMlSMXzYI1s7PEuu2F4rUOn2AvIzBIeCLCgfjQaG2gkYcZ350X2DMk7lmnD9YojgdpvaaOQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Split out initializing the pipe buffer for a page of a write into a tiny
helper. We will use it in later patches for writes that copy into their
pages without the pipe lock and only add them to the pipe afterwards.

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c | 25 ++++++++++++++-----------
 1 file changed, 14 insertions(+), 11 deletions(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index 171f22201127..3bd1863c1cbf 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -1140,6 +1140,19 @@ static bool anon_pipe_no_readers(const struct pipe_inode_info *pipe,
 	return true;
 }
 
+static inline void anon_pipe_buf_init(struct pipe_buffer *buf, struct file *filp,
+				      struct page *page, size_t len)
+{
+	buf->page = page;
+	buf->ops = &anon_pipe_buf_ops;
+	buf->offset = 0;
+	if (is_packetized(filp))
+		buf->flags = PIPE_BUF_FLAG_PACKET;
+	else
+		buf->flags = PIPE_BUF_FLAG_CAN_MERGE;
+	buf->len = len;
+}
+
 static ssize_t
 anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 {
@@ -1216,7 +1229,6 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 	for (;;) {
 		head = pipe->head;
 		if (!pipe_full(head, pipe->tail, pipe->max_usage)) {
-			struct pipe_buffer *buf;
 			struct page *page;
 			size_t len;
 			int copied;
@@ -1239,16 +1251,7 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 
 			pipe->head = head + 1;
 			/* Insert it into the buffer array */
-			buf = pipe_buf(pipe, head);
-			buf->page = page;
-			buf->ops = &anon_pipe_buf_ops;
-			buf->offset = 0;
-			if (is_packetized(filp))
-				buf->flags = PIPE_BUF_FLAG_PACKET;
-			else
-				buf->flags = PIPE_BUF_FLAG_CAN_MERGE;
-
-			buf->len = copied;
+			anon_pipe_buf_init(pipe_buf(pipe, head), filp, page, copied);
 			ret += copied;
 
 			if (!iov_iter_count(from))

-- 
2.53.0


