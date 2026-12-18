Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 67F2F606D043
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:25:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gDe7gEy/
Received: by kanga.kvack.org (Postfix)
	id EC4C76B05FB; Fri, 18 Dec 2026 14:24:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E9BE26B0602; Fri, 18 Dec 2026 14:24:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D8A586B0603; Fri, 18 Dec 2026 14:24:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 9DF2E6B05FB
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:24:21 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 07CB2160752
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:24:16 +0000 (UTC)
X-FDA: 85558079712.15.BFF41B2
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id 2CF3D180009
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:24:14 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="gDe7gEy/";
	spf=pass (imf06.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797621854;
	b=oZqP5ISUff7SAcrH869ru3P4n+1nHX0SAeCS1fNEAkmTEkLVBWpCsvpuDAy2RHFjYdhfK1
	a3TI1pEPeHsDnehDhr4dPwZVlURuI8hTRcNXnEE1st0hQTTdr1CR2KUwXuaHrikxXZ/1+v
	DC+Euo7Z5c0zhSFP8ln9+mDA486U2ag=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621854;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LDJPPzuuGy8Lz2RSti9KSM6IxqLeOSNa7/QFVLiE6J4=;
	b=5gPLdYmLWDMdQ+tptHtYtneVtK0IUivZ8j+kXYZe2sS9G+Y06K6WVKH3eP4Uo3gx5stJ1e
	tuiVlqlfAU5SCB0UNq//WxbceKVhmm1+PpUFd87eZgNp6cRy4QKsiAk4x7EUEyD41V50je
	5sX5H8bIV1HM4I52iR/T/1u3sL2ULhs=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="gDe7gEy/";
	spf=pass (imf06.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9397D441E5;
	Fri, 18 Dec 2026 19:24:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4577F1F000D9;
	Fri, 18 Dec 2026 19:24:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621853;
	bh=LDJPPzuuGy8Lz2RSti9KSM6IxqLeOSNa7/QFVLiE6J4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=gDe7gEy/bUalLa2c6nuSOa22YFkLe12wNieKgr5mlbncEF8VnmdzfLGKFqVxYqAX8
	 +hhf9mi0jDauLnTqEuCYdIF5EX0FQnkjqcA/i/OCjbyLCepzRspItT08erDCqMf/+F
	 4xrjAMI5155TIUhhiwM6XlUBZZ+M2gPyK3NZqgMG0JM1r9Jd0zcRz/CDh5gHOIoPF3
	 70ayL98I2pgnWXJd3PaF+pCTBmoFP+LKDUEeJ6cjylSJLvsh4jyTkOz8U+tQ5m9vSo
	 J3+M+nDzYd89ToAa25PlOSVx7ptAHRS/pfKSM8xLjO9YutH+nOHeVf6wjRGQJ0bY+A
	 Rg+o2374naQKQ==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:17:01 +0100
Subject: [PATCH RFC 63/83] pipe: don't allow ->release() to sleep
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-63-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4055; i=brauner@kernel.org;
 h=from:subject:message-id; bh=jfvdyvei+ZyijzBkJOKH0UnCZIOpF8H94J0jPvdIOuo=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYcEA2tkXF47v23n0yFYv7SXcRNajlxaIpbtw
 hr7C4sfgduJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWHBAAKCRCOsFbVPuyx
 LcplD/0XgdeWBoP+mVTryo4Y03EZaLscAgWpbErihZQAgU9ipAORXZd1vDhyYM6oYItjVh2bi7q
 xUUW6N0VvUOidG2U2kw4mBpFbIfdUjP5Z4s+kBxE+irJUWNuChur40BZycQ/nwUvGOdfZeJcAXl
 wOiNFAiABSWBuvUuJ7ooCz30tT42qf4lAJsiq6d4p1UUGHbygIyF4jrBOe8ZUcXsc28cKt0Vlfi
 gv0Bto9YZ808Goo7QXRW3LNrmGiWMs81tuqXQRH4Tz3t+LgMplaC2dB4LacErJNnpoI3AV6FFbq
 BeDoMpSrXvdDmQhJrDJJJs/F8X7/iSVpsbGLrQOJpSee4dk6L9GrlaX36oJbv4I0dBqj66coLL8
 ZFDmUleODaB47hW+zP/bamaQCVhhoqGNovuQH1spazCYbN0oXD/OwW/fYFdZnq+0zM4LLgSUtkO
 htfhGXAtwAleN4CSnSWXdaQipzwk871hIUfvt9w3KxE+AkiBrwfY4svBsrirYSaD/5iSfe2HkkZ
 x8HsfM88X6VV1NGUeS84aK9ik7wMpAb36i7qZxci36i6ozwHXM/xyE9ToGj8+oeijSJK8wk7WhI
 G1n5axjV62L35I8/yrvlPLEukpx52/b3mWP4FIa5MVjP4VeaU8C2WhUohhSdcTQupHEXVrCU/hD
 mbBDXHRNXM9AG0w==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Stat-Signature: fde1se4ei1nyb6pa5icmjupfofrrg75y
X-Rspam-User:
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 2CF3D180009
X-Rspamd-Server: rspam01
X-HE-Tag: 1797621854-528713
X-HE-Meta: U2FsdGVkX1/vgx9pIjrCEyHPRQ7caHNioO2H4mPVDx5mlwFz7ohTGUkfxcKH/Oj70+ZrtM+bwkuwfO6E8soq/jMJ2r1FGYVvKSgic9XvlkMNBtRo4/iZ21O2Byh6xr38n6TAZP2Vggk4sygOfI3xca9hgPk30VYJhmAimjaMrkJIrynCa9bdd2eedlqSc7XTLsH3Asy9U47HC/9iBtO2uqcROJBks77ro2OT+CKdJclmP9aa0Daf4uVpMEXQHHyscqom0PijQDCBE7rUk5x8s07/1PlPAfCWOE1HQLQAp7YS3mmumkamAkI8nNafXH/9GUS+vS1Yjcht+DWKxsyoREgTRvunYIIBMPljRglAk/zWeWzM6wgiHqSh8QT8KjKiQfFbxB0MOXWw+iEObTGp0CoKUQfdePX5gGy/n8ggg3x5FlRFyvStpBn99649GPQzB58S3IVk2sE4UDOpXhVc3F6JW93gG0qcHJmi0voFQs9SyPzThJVsywpYZ7T/ZLGnfNc2271ic8qpLsHvRB67otjMLAa3uaLT90QrTUiHErHRF3AEInxlh+E4Qoz6eysyPtPyrqBnHHl14g2Xhi47aM70i7Uyg+GJ+lsL6N+0nWVxY8Q926ag+TBxZnyVN7Sd/NWRL37Srdnq/nB6UUZXHIbMia35CtTpQjE2fQsVSIxFROUYtmX5o9FiUVGPH5xrQbwquxsaFTr1KgOGz1zq1jRujHAyNrYpj4HOtsNxMt4cu5wWhtc+76Lxk77BfMBF8yBPuyKiY2qlOQRl/p7wZAitKQdZlQi7dHT4BaPIYMZli5CriS5/oONsXbwvEn0whqnSfQ5MkVmLwJ9gWCT7BfATYh0eUtupEXUw+mm0nIR8Ah4hwRlW80QYPLp0QHgBlK2fU2XeDb7jGOz04xFqsgZ1i6fqdNxakZgXZloldl5PkNLXc0RBJiauHrnFoQWUJyaLUwbPGpHjrCueqDB
 kRMnq4fa
 3+hkucaCaxlGBhrdSyn0AF13B9D9AsfHZke3cfv/r5aaUdZ/IB++BXBmZh13hPNruAunAxD1t04UaEG+XFCqIggavD8RnBQJXMaMU9LTaAhLYA24UCmqVzKIfGGZwjmnR1lTXAwFZtTX5NeRf+mEx6Zm8LaB7+ow7IKMZqGMU5AFl6Gl6qVv1SY3Kv95zBrxxiwII5U9avOVKtx8suzNSbetg8oYeWPl/fXzuGcu6GtPRZDTpTTLN5ilVRkwiJBx8zkPVn0nrj2LiAkznHqn83PVKqGyPptPOD/nOF65jJvDAIsqGbnHDj2aJZb4RkRe64OwIwe0KrHKWBLQkzYxPmV9DqlvsmXA6USmNKfpWa2kUH2udTTz6H6P34su5NxRpYkgZ4RPLXI6WvQKTy+LGOQzS4WpW/jB9YpHjzC8sEQJDcMmAfvJeN4TsipGbGwlmsDJH6sxu7m62ggmVfobJZW9qMhPLtvvJzXmG
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A consumer calls the ->release() of a buffer with the pipe locked. If it
sleeps there all other tasks that want the pipe have to wait for it. The
only ->release() that did was the one of SMC and it doesn't anymore.

A later patch turns the pipe lock into a spinlock so we can't allow
->release() to sleep at all. Document that in pipe_fs_i.h and let
pipe_buf_release() check it with non_block_start() and non_block_end()
like the mmu notifiers do it for the callbacks that they don't allow to
block. With CONFIG_DEBUG_ATOMIC_SLEEP a ->release() that calls anything
that might sleep is reported. This also works where ->release() is
called without the pipe lock, for the last close of a pipe and for the
private pipe of a task.

pipe_buf_release() stays inline as read() calls it for every buffer that
it uses up. Only a kernel with CONFIG_DEBUG_ATOMIC_SLEEP calls
__pipe_buf_release_nosleep() in fs/pipe.c for the check. This way
pipe_fs_i.h doesn't have to include linux/sched.h for it.

These are all ->release() methods that we have:

  anon_pipe_buf_release()         fs/pipe.c
  generic_pipe_buf_release()      fs/pipe.c
  buffer_pipe_buf_release()       kernel/trace/trace.c
  watch_queue_pipe_buf_release()  kernel/watch_queue.c
  zero_pipe_buf_release()         mm/shmem.c
  smc_rx_pipe_buf_release()       net/smc/smc_rx.c

They put a page, free memory, set a bit or queue work.
pipe_buf_release() is the only caller of ->release().

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c                 | 13 +++++++++++++
 include/linux/pipe_fs_i.h | 15 +++++++++++++--
 2 files changed, 26 insertions(+), 2 deletions(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index e91b27c1dc2b..e5758b750c61 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -329,6 +329,19 @@ void generic_pipe_buf_release(struct pipe_inode_info *pipe,
 }
 EXPORT_SYMBOL(generic_pipe_buf_release);
 
+#ifdef CONFIG_DEBUG_ATOMIC_SLEEP
+/* What pipe_buf_release() calls to check that ->release() doesn't sleep. */
+void __pipe_buf_release_nosleep(struct pipe_inode_info *pipe,
+				struct pipe_buffer *buf,
+				const struct pipe_buf_operations *ops)
+{
+	non_block_start();
+	ops->release(pipe, buf);
+	non_block_end();
+}
+EXPORT_SYMBOL_GPL(__pipe_buf_release_nosleep);
+#endif
+
 static const struct pipe_buf_operations anon_pipe_buf_ops = {
 	.release	= anon_pipe_buf_release,
 	.get		= generic_pipe_buf_get,
diff --git a/include/linux/pipe_fs_i.h b/include/linux/pipe_fs_i.h
index 72e11b2ec08f..7858773452ed 100644
--- a/include/linux/pipe_fs_i.h
+++ b/include/linux/pipe_fs_i.h
@@ -168,7 +168,8 @@ struct pipe_buf_operations {
 
 	/*
 	 * When the contents of this pipe buffer has been completely
-	 * consumed by a reader, ->release() is called.
+	 * consumed by a reader, ->release() is called. It must not sleep
+	 * as the reader holds the pipe lock.
 	 */
 	void (*release)(struct pipe_inode_info *, struct pipe_buffer *);
 
@@ -331,10 +332,17 @@ static inline __must_check bool pipe_buf_get(struct pipe_inode_info *pipe,
 	return buf->ops->get(pipe, buf);
 }
 
+void __pipe_buf_release_nosleep(struct pipe_inode_info *pipe,
+				struct pipe_buffer *buf,
+				const struct pipe_buf_operations *ops);
+
 /**
  * pipe_buf_release - put a reference to a pipe_buffer
  * @pipe:	the pipe that the buffer belongs to
  * @buf:	the buffer to put a reference to
+ *
+ * ->release() must not sleep. With CONFIG_DEBUG_ATOMIC_SLEEP that is checked
+ * for every caller, also for one that doesn't hold the pipe lock.
  */
 static inline void pipe_buf_release(struct pipe_inode_info *pipe,
 				    struct pipe_buffer *buf)
@@ -342,7 +350,10 @@ static inline void pipe_buf_release(struct pipe_inode_info *pipe,
 	const struct pipe_buf_operations *ops = buf->ops;
 
 	buf->ops = NULL;
-	ops->release(pipe, buf);
+	if (IS_ENABLED(CONFIG_DEBUG_ATOMIC_SLEEP))
+		__pipe_buf_release_nosleep(pipe, buf, ops);
+	else
+		ops->release(pipe, buf);
 }
 
 /**

-- 
2.53.0


