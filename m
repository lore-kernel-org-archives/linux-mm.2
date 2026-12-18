Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C480F606C698
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:25:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pe96jYGh
Received: by kanga.kvack.org (Postfix)
	id A7F076B05FC; Fri, 18 Dec 2026 14:24:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A38196B0602; Fri, 18 Dec 2026 14:24:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 91F986B0602; Fri, 18 Dec 2026 14:24:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 586D76B05FB
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:24:21 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id BAF164091A
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:24:20 +0000 (UTC)
X-FDA: 85558079880.09.C04FEBE
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf24.hostedemail.com (Postfix) with ESMTP id EC00A180012
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:24:18 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Pe96jYGh;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797621859;
	b=Z4wI40bhuwVJFZ7U3Vr9zFTwyx7Yug1Kmpp4f4PZLtpoRnI8SjjHPlOBsnIdLa7Sy8AFkh
	a4IcwflcMwRmTuLvU99cRKMTkbLzLcIrrW7Vt9fDYiA8Q2hspq6GKq86a136uci+1aDSIc
	hA/RHdljKeQ6lEKXq0Sw9d93vaFeMnM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621859;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/sRQlbYn2gPY1R2Z1l8yFRYlAT2eWkSLsNfgMbZGsps=;
	b=tA01oUJL2TawanvAeix0O6ffn98yL2xbbly2y0a45wwyC79mO2tM1mVuz1K5fNen/57eVN
	q7zSVoN0Jbich0iL9TIk/6igEumZ+FtH8Iu4RtAiUcBd+gyM9yh2xsWRCVExGxA4MYUsUl
	+90VOQlG+0DMsmeL5qLMMkDAUD6nX78=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Pe96jYGh;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 48D644167A;
	Fri, 18 Dec 2026 19:24:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFAFD1F000DA;
	Fri, 18 Dec 2026 19:24:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621858;
	bh=/sRQlbYn2gPY1R2Z1l8yFRYlAT2eWkSLsNfgMbZGsps=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Pe96jYGh3e66Qo/7wgCiiXJjIf9e9Q1Ou5QYh+x6MVvl8M8pSe0Z8Gx0niO2ysU+4
	 PRVN7fDOZj9NUQVvBrg0+Yag/fSrSouitPsUXy/lUxcMfIlj/ay72rdELCgc2KwUW9
	 s37gO7BaX/FmrqvXs58/zmldw4fWpK14AAvZczBLzdAWYWAkYKSUxnAGzgt1QLcnPz
	 9DmBFLZNFBuWxEmQGN+Nj4mzMnQsCZsvJOX3NZXP7few7AQCREsFQav0q+4L9JcnKL
	 Ehx+S7Hzsyu+OtnMqqctkl1GS0Sq1VPSpAmt/qCmyGp0ohCXdggCJzBR908EzQ6WON
	 rJMWtJvA6DEAQ==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:17:02 +0100
Subject: [PATCH RFC 64/83] pipe: bound what is copied under one lock hold
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-64-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=7071; i=brauner@kernel.org;
 h=from:subject:message-id; bh=0nmA76E9HpRSXsJkmAJItdpnQIQi0PZdaCsSJDc+fMU=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYcFWqCPUPTAN63XaFWo/6FNq5QbMVnekhE5W
 WrqbpBYvpWJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWHBQAKCRCOsFbVPuyx
 LVs9D/4vsbREY/zhWYSThu80iGK4HoHrb5AonX36MmxKx87l7bk8hMP+Ju80iS4NkCP0Trd4Yf5
 6ugDGv9INnN5WwdaapG5DUNDv1iOVY8uDdUdQd6fsYKbnXcISoCwObznbaGl1brsNjC87i5NYfH
 QOQhX6w4lW60gvu7WK/jov5IdAOmmCcv9c/5qwh4feoWiP21m66tiOUamGDF5VcqV42uSdHiIqU
 0yeMbpyeIP5lTWG17+pfbvUPcAtpuq6VtI8wPEF27+ldIpO3TRQD5J9kDyiwUmc29Ktud6OE/d5
 mjLE19HZx1zfgNSQpBWhS3TrbUgp/omSNPE6lVE/vcu+L0jtPwde/fsDwFykK6mi5U4s7jYjoqV
 X145z6pmYhL2wksNHl5NFnTz2jA9qWh3oAQlp3SEBZYMuYthnYimaBOj8ya6bf3z9DPy6/9805O
 czm+mCIf3MQlfLSxMqUXFdfQD5oW8CxCEq1g/8o2l4324ncnOMVDvsJ7Qa/8LI5lz0zeSlY0aFs
 DHNUQYmYIc5c5hsK7uHaMnLE4OYPicgPKHckOUpmZ8+TniFLlhXK2WeKhYFOlxqjXnWqZ2O8ybc
 kSY6wrZLyEO9spluc6Sk7hK8upEGwLsFbEXONRz0jfIilwesFWUCqauwl4i6KjlRVz4gTlZ7U08
 cqTrfhe9h0PYGTw==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Stat-Signature: wddaxy4m7ba5cj591beqmnp74gs7h68e
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: EC00A180012
X-Rspamd-Server: rspam07
X-HE-Tag: 1797621858-42125
X-HE-Meta: U2FsdGVkX1/v1PLEIyawAsP1tH7WMGHfyxJBa1rBXaDSsCOa15tNZT6okBDcUDZ3CCus+C/mjL6c4pBHD8dcNA4YIWSu5V+ukofJhLC9L7dje2ItkbXnYP102ziAl2aEn3qt4sJMDXQ1sFR9fmcc8EHZvQrBONOj62Nl2AFBU/JNKNG8iyWL+9Hk4vPrdM9ghHDkEhzOHI4vQ5OyYYNKVr5YWTujr0NnQ9MT5v9t+sCjDoR7SuGrpZ346lE/mNMczti1mlU8BB4YSppStk6y2K/rtjsUbqttrmR0ZpfIKwMzl7HFiLFtOkzxaOCE8KKPkJSE6qKeUiKNm8QVSxQkPEvxMRLAIJ3H6D6fKJZrk2fnf2cDJAuDP/8VNx/RX0ZevXMXT8FXam4NFPhKn6BmSGY9kJ9uXsz1AdlKhOxK0fpIbFEAukEqKWD2xfw/pawGxkcI7w+E88mX9ZsQ+yA498ZxmufLq6nnozOsQQC7HZwXsyRsujM9B6eE6YNaMiLFv28tZXjMW/gjrPCSVd0jct1aFklIDbzIHt6eO+jK63quFHhLlp6jSVHHbrslGNq/0UWT5yqq0jRoISY6SvCPvV6EcCD2emDzcLOMHcNRwptW5IIHbqVqyhgy7owrvELzIdAqKnn4QMZnlfr/bKIkPDKtTcDzVc6pydCvKS8y8xyDT30nJx4fnxx0NeQAfQywDbzTR6avveuWyjbIVBOdcy6UyV2Imq2tQQk5qDL/aq3FTYlsedm4luCCOEj2e/EW2FYHDs/JrDq6EubyaU4yFNL9225YGfqwyYEgSrhoxsEryfqvUc2iV1vT31TFM3/7jxsUc+Vxe6mPY8G5/qgwq8RdRrxRaPJ4N0s2d4WLjlDS2KCSbSNLqbNyMJOuUkkRAJimqC4fiWgorQdsEAUaX0bUpY759homSrkK9m3LSvY4yxJKrjzs2TBVBko/8mVG0onfUqoR+AMdUOH8QiA
 lfJvUyU2
 7xfUhrk9x+kF4en/Pexnl+VaUGgAAfG8DJOhNx81z+1E8IOxP/jFAiRcEhA43b8O5uGIXhv+yIjM90QBH98+fY75WvlG2QXVLXSAHFSm52EAPLvZ3fhLpfnqCKDuSbJjyhpaOqAfDRALkAXCKxBV+Uwv448Jh/G4tPZ8xJ1hDaKeUFPHnZdfzB9IPOi+UdLPI9L8vDqF7qb/ujkrno/TLh78Yw114gnZNpoUGANugVC3mUG+5xzaJjIOmxXKbl2xFGh1CqMwn2oyllA+GOfUIew2US+BuzV9Qh0NxXamA3lpOqA3lBR79dGEIGiDoNIn3dUCWBoQn5tbhSJ9gZfa7kP3p8N2jnqQ7/0FZTKAEkzeXVbOthkIHBLBhtw3bcKglVVpvq80Dppj/im/1ZPVDXYXsATnEGjBhHXadGzPHv1qYqQ7aPPbTct4xdqhFpEIR1cCONZF62OpVbGr+r+MVzgNPFiJfiK1YTO1i
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Nothing sleeps with the pipe lock held anymore. But one lock hold can
still copy as much as the pipe holds. A read() or a vmsplice() to memory
copies whatever is in the pipe and a write() that fits copies all of its
pages. For a pipe of the default size that is 64 KiB. For the biggest
pipe an unprivileged user can have it is 1 MiB and for the biggest ring
it is 256 MiB. All other tasks that want the pipe wait for that.

So let's bound it. One lock hold copies up to 64 KiB. This is what a
pipe of the default size holds with 4 KiB pages so nothing changes for
such a pipe. With 64 KiB pages it holds 1 MiB. The pipe lock is going to
be a spinlock and a realtime task that shares the CPU with a copy of
1 MiB under it runs up to 43.9 us late in 99.9% of its wakeups. With
this bound it's 6.5 us. That's why we use the same bound on every page
size. A write() into a bigger pipe whose first bytes go behind the data
in the last buffer can be over that by less than a page.

A read() or a vmsplice() to memory that has copied that much goes on
like after a page fault. We claim a batch of buffers, copy them without
the pipe lock and remove what was copied in one go. The claimed buffers
can't go anywhere in the meantime and other readers wait like they do
behind a read that takes a page fault. Similar to such a read the call
only takes what the pipe holds at that point.

A write() that has space for more than that goes on like after a page
fault as well. We reserve the space, copy into new pages without the
pipe lock and add them in one go. A write that fits still goes in as a
whole unless it has more than PIPE_HOLD_BUFS pages. vmsplice() into a
pipe doesn't copy. It links up to PIPE_HOLD_BUFS pages.

Note that this is a user-visible change:

- Others see the space that a write() of more than 64 KiB reserved as
  taken while it copies. They wait for space or get -EAGAIN. Currently,
  they sleep on the pipe lock for that time.
- Nothing of such a write is in the pipe until all of it is copied. A
  write that is throttled by memory.high of its cgroup while it
  allocates leaves readers and poll() without data for that long.
  Currently, it is throttled once the data is in the pipe.
- Others find the data claimed while a read() of more than 64 KiB copies
  its batches. They wait in order or get -EAGAIN. Currently, they sleep
  on the pipe lock for that time.
- A read() takes the pipe lock again for each batch after the first
  64 KiB.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c   | 26 ++++++++++++++++++--------
 fs/pipe.h   |  4 ++++
 fs/splice.c |  8 ++++++--
 3 files changed, 28 insertions(+), 10 deletions(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index e5758b750c61..8b12f7cf8489 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -1037,11 +1037,12 @@ anon_pipe_read(struct kiocb *iocb, struct iov_iter *to)
 
 			/*
 			 * We don't take page faults and don't wait for the
-			 * buffer to be confirmed with the pipe locked. Memory
-			 * that needed a page fault once likely needs more so we
-			 * don't even try then.
+			 * buffer to be confirmed with the pipe locked, and we
+			 * copy up to PIPE_HOLD_BYTES. Memory that needed a page
+			 * fault once likely needs more so we don't even try
+			 * then.
 			 */
-			if (likely(!rd.unlocked &&
+			if (likely(!rd.unlocked && rd.ret < PIPE_HOLD_BYTES &&
 				   !pipe_buf_try_confirm(pipe, buf)))
 				written = pipe_buf_copy_nofault(buf, chars, to);
 			if (unlikely(written < chars)) {
@@ -1253,8 +1254,9 @@ static bool anon_pipe_add_merge(struct pipe_inode_info *pipe, struct file *filp,
  * to @mbuf, the last buffer, and the rest into pages of the pool. If the pool
  * runs out we allocate the pages here, without sleeping. We copy with page
  * faults disabled and no one sees the new buffers before the head is stored at
- * the end. Returns false if the memory needs a page fault or a page can't be
- * had without sleeping. Nothing went in then.
+ * the end. Returns false if the memory needs a page fault, a page can't be had
+ * without sleeping or more than PIPE_HOLD_BYTES of the write would fit. Nothing
+ * went in then.
  */
 static __always_inline bool anon_pipe_write_locked(struct pipe_write_state *wr,
 						   struct pipe_buffer *mbuf,
@@ -1265,6 +1267,14 @@ static __always_inline bool anon_pipe_write_locked(struct pipe_write_state *wr,
 	unsigned int head = pipe->head;
 	size_t copied, len, bytes = 0;
 
+	/*
+	 * If more than PIPE_HOLD_BYTES of the write would fit don't copy it
+	 * with the pipe locked. It goes by reservation.
+	 */
+	if (unlikely(iov_iter_count(from) > PIPE_HOLD_BYTES) &&
+	    pipe_free_slots(pipe) > PIPE_HOLD_BYTES / PAGE_SIZE)
+		return false;
+
 	if (mbuf) {
 		bytes = copy_folio_from_iter_atomic(page_folio(mbuf->page),
 						    mbuf->offset + mbuf->len,
@@ -1446,8 +1456,8 @@ static bool anon_pipe_write_commit(struct pipe_write_state *wr,
  * The write goes on without the pipe lock. We reserve the slots that the rest
  * needs, copy into our own pages and add them in one go, the first @merge bytes
  * to the last buffer if it still takes them. We do that for memory that needs a
- * page fault and for pages that can't be had without sleeping, after
- * anon_pipe_write_locked() put nothing in.
+ * page fault, for pages that can't be had without sleeping and for more than
+ * PIPE_HOLD_BYTES, after anon_pipe_write_locked() put nothing in.
  */
 static noinline int anon_pipe_write_unlocked(struct pipe_write_state *wr,
 					     size_t merge)
diff --git a/fs/pipe.h b/fs/pipe.h
index 403ba2d5d3b3..5022207025e1 100644
--- a/fs/pipe.h
+++ b/fs/pipe.h
@@ -3,6 +3,7 @@
 #define _FS_PIPE_H
 
 #include <linux/pipe_fs_i.h>
+#include <linux/sizes.h>
 #include <linux/uaccess.h>
 #include <linux/uio.h>
 
@@ -106,6 +107,9 @@ unsigned int pipe_copy_claimed(struct pipe_inode_info *pipe,
 			       struct iov_iter *to, int *error);
 void pipe_wake_writers(struct pipe_inode_info *pipe);
 
+/* The maximum that is copied under one lock hold, on every page size. */
+#define PIPE_HOLD_BYTES	SZ_64K
+
 /* The maximum number of slots that a reservation takes. */
 #define PIPE_HOLD_BUFS		256
 
diff --git a/fs/splice.c b/fs/splice.c
index 8f3120d6f9d8..6bba25a0968d 100644
--- a/fs/splice.c
+++ b/fs/splice.c
@@ -1812,8 +1812,12 @@ static int vmsplice_feed_user(struct pipe_inode_info *pipe,
 		if (!len)
 			return 0;
 
-		/* Memory that needed a page fault once likely needs more. */
-		if (likely(!unlocked && !pipe_buf_try_confirm(pipe, buf)))
+		/*
+		 * We copy up to PIPE_HOLD_BYTES with the pipe locked. Memory
+		 * that needed a page fault once likely needs more.
+		 */
+		if (likely(!unlocked && sd->num_spliced < PIPE_HOLD_BYTES &&
+			   !pipe_buf_try_confirm(pipe, buf)))
 			copied = pipe_buf_copy_nofault(buf, len, sd->u.data);
 		if (unlikely(copied < len)) {
 			/* Copy this buffer and more without the pipe lock. */

-- 
2.53.0


