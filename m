Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C13C36072085
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:21:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WrPGvDlI
Received: by kanga.kvack.org (Postfix)
	id 87A846B05F7; Fri, 18 Dec 2026 14:20:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 803986B05F8; Fri, 18 Dec 2026 14:20:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6CC7E6B05F9; Fri, 18 Dec 2026 14:20:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 414F76B05F7
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:20:46 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 33C0BA8660
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:20:41 +0000 (UTC)
X-FDA: 85558070682.12.15BD796
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf03.hostedemail.com (Postfix) with ESMTP id 8288520016
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:20:39 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WrPGvDlI;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797621639;
	b=g/yRujzvswZj6AsNSXeEaXzkJXOYv2Wsye6EwqaojlmwK39lK4JYXFkzB3Kfrec00e8mkr
	S+MMCmT4A8g/urpJ8dFPlGVIQlPmbqruLCCHyC1bg/aWd6AkGkMh7SB8s3mUGpCNtVxrpg
	Irsjzjc0CI1t30TbtrKCTYB7LJDeYEE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621639;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=H1a9n2P5mO+0v8Tztk7oKzHwMSL4hLS4YK8tiAq2ISo=;
	b=XxiMzC4ZvFQ2bYoHd8qlzlP/7xk1NV4vlSTIEZKRZoU5JTGghfDJU344VsDgVK+nCxsy37
	SP3LqKAex1wQVE/34P3GJxJ+ID9h5stba3XPXRD4PDi8TFTQRtw7f6IIiSFoUdTlu1Tjsc
	haUXxfUv4qxKyH6+U2kaODV2ds1jw4o=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WrPGvDlI;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 25ABD62E1B;
	Fri, 18 Dec 2026 19:20:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3BDE1F000DA;
	Fri, 18 Dec 2026 19:20:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621638;
	bh=H1a9n2P5mO+0v8Tztk7oKzHwMSL4hLS4YK8tiAq2ISo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=WrPGvDlIQWuvv+IB2A/t7A6gY3OdRqTEvhzfcn581YIZKl1Tu8BQCbX/F+tsslapB
	 mn2SqK1IUo6fKZx3Pp9XFkOt4i59ympEAam4KJ1u2gxvUxBfCLURTgmBxQ2lGF2LSh
	 r/BPwU+zkrOnFgNHonJTCRxY45UvQbsd/0rEjcjq7G8sMM7yoJSoNjWqW0eExZH/T1
	 xeTSGJSVofoPuEJZWE/5WxF1/x2XmZIxQ6D7/TDlDF3k2QcK5xSc6K832fFO31K5Do
	 PVlAS613nXqX47lOINXnj85vKrA2SzRyEeRovQEQeey8iPUwZy2z9zKJH8R7x3DVb7
	 NRZ3lpBkWTpjQ==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:16 +0100
Subject: [PATCH RFC 18/83] splice: add helpers for the private pipe of a
 task
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-18-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3243; i=brauner@kernel.org;
 h=from:subject:message-id; bh=tv1KZRW7d66XhGwoJA+lNCvFW+u4LwU2GJLreUc9az8=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYa6Us9SXmMzv3U3VQ+thFR9E9NqPRF3wc4s2
 /CMU0vFgd6JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWGugAKCRCOsFbVPuyx
 LZ7xD/9JzRFcs8JrNKpYMu0OWhPjMUkkAs2+Kjk7hFy6fxFlGluky9q1zj5Ev450CkEoNzjPXbM
 8SdkNad9VLuaTn1jaV98Yb/8ZgnIERp+xf9JojAxAHxdpVAqBH7txZK1RJwfodcgnnl99njSnLD
 4ulhGxN1YKaw4bGN/SsvT9BvARL/DrUnK/+Lqdla0cB2vCWIIHDO3IshjGz9MQCrqJ6swwAJvXJ
 0ozKq7nqdtYUOjooAFR8qMSDvKdaNAlIpRPh9UYYki4bv/UNFFqfJHjFlSDm6uVUixqWEfq7DJf
 vVAyeLUesDjSiZzl3af+eYbxVJIX0RttycULSPZ6557V2Fti5Z2DH0aK8G95TQajeRckeAAs2au
 ZaKiIEGuzyqFhhbvWbrsbLa61uT24q1bxmnlL4P1AWWospPwUAaG0GbhmR8hd4nlfg5wr67VApC
 U61RJhpKQkQXxp1AjrUly+1i7yfcGDFaTv3c2+VY2LQj9AD+S/2xn8xXJcetEgljUmsmgPbYt9s
 ChxdgP7u77gh9dqxtC/JHy+XsNiy+7p0jaNJuAw3mhhvv/NKUlo4NwotwSfNrc2DyVixNp4Smzo
 v+rs/Iasglhc/7HpFYHjoICm/M/YqOdk/OxYwQ9H/8aS12CVONGUfgpgzJ3TlPX2yTf2CYMjgxv
 GRg3AEoRS4oUyEw==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Stat-Signature: trpp57oz3c9mrranmz9zs63yb1z5zkpe
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 8288520016
X-Rspamd-Server: rspam07
X-HE-Tag: 1797621639-792727
X-HE-Meta: U2FsdGVkX18NM9fCsf5w2SmqOIdwNMv/O0fLXEYzV9Hu4v3hfbxK8PZtPe98LXmwdFN6Y1Xu5zpxN27Hpl71IUjmnTbs/sB4sKB0tb/KEQjZjDz/4L7ivXpFrFn35Qmt+1zhxw08Nk5lLh5/E5pnhd+2JVeQse0RXT7ftB4axkOKKKw7zNcmnv9x7lrdx0SqLKvwyfQfdo97BntR8znAHUQZL832YxpUA4s2DuRRGVEIsKpO/tkx05c2OcB1hdKyk2iTIRbGgkUcc41T2wtPqj7CmSKx5hi9SwKkAF1e+Ej2r0/XAVT2vcKJ3va3QBQr7IHCxeRGMoYTbN8MH5LOfgCg8bWm+/fWKJ/XbF2dRMl9Lm0az5CJG3vkruhg5neqGJRtwNGUUWS3O+HCI/fvhz+oPhZIdah5yIsvkbxugZogd+832qBUCydE0rRiD4navJQO9QWsYbIHRoIQ2vtlKPoeCaw7Fjndso69bLlpNrBYReddlP8zDjtveTfr+4R8F8sa6fWeU4MkXKQ57ZoDl8SYRNc8J6DkrfHxvzoInKi11tDD8O8AS2ZFxhtC2GBCncZBQWi0SJuS4JmVOmxGUkD+1NC7456re6DDrrc17IjL3EilLLUV38a5Wroncx4qmA/gD6IrYU9SYLy5vvY4r0djPsst3YzlL6CDhB5Tr5QFCWHFAE6+PuTveoZZp4Z+8SUeEgoMG/i5b2oE/VOqPUU8nKEGeE6ADlHS2gX2EDBuooatr5ecanVvBWtgIw1Ar6BNnoYhG+PLbvdYxpWI6StiJqnG883/qLjJIeJLP4Bex/WxFqtTLJOGOIIzt91zF8h5Tcz+RTk8L2BA4A3y3Qamlm6JBWyxlNEBvtXzEn/FMxJzWYWGCf9T/iVhb+NDnBmDrAt4rUQH5+BoiMA53CvLlEeaxl47hKNKtDMg26iWe7io7MtgPHvVFvaWVhzWPN3b+6k396NWf1I2P5N
 xb0i0gPl
 S4PcJ+e9ZGHba20Qyz/xZbpVkHjx5VRVzLjvKD+014mRoBXVfAqaZY/Orl+Hp4Ch2X4O+ljBJJSrDKT++ohv+5sT3oSYJfLwe1vbaEjzJELsvD2EFKKPoEHv9DBAVYjA/RUgkCDocCrCYpg+E4WbhZUY/9tCj1rnQl3SacMO7dR7FkgzhcngTkt3vv6A+wvzbjGoThElIAIWYJNVnW0eexIWX3vrnL76XYinHEXfipHvES4XgWcu1HBqKRHbbarR9+tAqkxq5xYlDDvH2db9v9wNRYhS9CqAhkPJ6Z9wDAV+aSLe7G7LXIypysT+JmUZiSkRAs2OBkPre8GJQwFYvIE2i3UCJrThdEYQYkUmLcOPO4VfDXamcbD6bPz0hVyit9XNqDpTsv+EbIGMAAe2JBIHCr1HU8K9NnSYvCi0bzs95M0QiKXpxvlvPmAwuWdrGzBotv6Nm12io74WsnxM1MLfNog==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Split out getting the private pipe of a task and dropping what an
incomplete transfer left in it from splice_direct_to_actor() so we can
use both for splice() into a pipe in later patches.

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/splice.c | 66 ++++++++++++++++++++++++++++++++++++++++---------------------
 1 file changed, 44 insertions(+), 22 deletions(-)

diff --git a/fs/splice.c b/fs/splice.c
index 104573339537..4acca4516b95 100644
--- a/fs/splice.c
+++ b/fs/splice.c
@@ -910,6 +910,45 @@ ssize_t vfs_splice_read(struct file *in, loff_t *ppos,
 }
 EXPORT_SYMBOL_GPL(vfs_splice_read);
 
+/*
+ * The pipe that is cached in the process for splicing without an explicit
+ * pipe. It is allocated on first use and lives as long as the process.
+ */
+static struct pipe_inode_info *splice_private_pipe(void)
+{
+	struct pipe_inode_info *pipe = current->splice_pipe;
+
+	if (likely(pipe))
+		return pipe;
+
+	pipe = alloc_pipe_info();
+	if (!pipe)
+		return NULL;
+
+	/*
+	 * We don't have an immediate reader, but we'll read the stuff
+	 * out of the pipe right after the splice_to_pipe(). So set
+	 * PIPE_READERS appropriately.
+	 */
+	pipe->readers = 1;
+
+	current->splice_pipe = pipe;
+	return pipe;
+}
+
+/* Release whatever an incomplete transfer left in the private pipe. */
+static void splice_private_pipe_reset(struct pipe_inode_info *pipe)
+{
+	unsigned int i;
+
+	for (i = 0; i < pipe->ring_size; i++) {
+		struct pipe_buffer *buf = &pipe->bufs[i];
+
+		if (buf->ops)
+			pipe_buf_release(pipe, buf);
+	}
+}
+
 /*
  * This is a special case helper to splice directly between two
  * points, without requiring an explicit pipe. Internally an allocated
@@ -922,7 +961,7 @@ static ssize_t splice_direct_to_actor(struct file *in, struct splice_desc *sd,
 	struct pipe_inode_info *pipe;
 	ssize_t ret, bytes;
 	size_t len;
-	int i, flags, more;
+	int flags, more;
 
 	/*
 	 * We require the input to be seekable, as we don't want to randomly
@@ -936,21 +975,9 @@ static ssize_t splice_direct_to_actor(struct file *in, struct splice_desc *sd,
 	 * neither in nor out is a pipe, setup an internal pipe attached to
 	 * 'out' and transfer the wanted data from 'in' to 'out' through that
 	 */
-	pipe = current->splice_pipe;
-	if (unlikely(!pipe)) {
-		pipe = alloc_pipe_info();
-		if (!pipe)
-			return -ENOMEM;
-
-		/*
-		 * We don't have an immediate reader, but we'll read the stuff
-		 * out of the pipe right after the splice_to_pipe(). So set
-		 * PIPE_READERS appropriately.
-		 */
-		pipe->readers = 1;
-
-		current->splice_pipe = pipe;
-	}
+	pipe = splice_private_pipe();
+	if (unlikely(!pipe))
+		return -ENOMEM;
 
 	/*
 	 * Do the splice.
@@ -1029,12 +1056,7 @@ static ssize_t splice_direct_to_actor(struct file *in, struct splice_desc *sd,
 	 * If we did an incomplete transfer we must release
 	 * the pipe buffers in question:
 	 */
-	for (i = 0; i < pipe->ring_size; i++) {
-		struct pipe_buffer *buf = &pipe->bufs[i];
-
-		if (buf->ops)
-			pipe_buf_release(pipe, buf);
-	}
+	splice_private_pipe_reset(pipe);
 
 	if (!bytes)
 		bytes = ret;

-- 
2.53.0


