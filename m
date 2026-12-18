Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6093C60720A8
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:24:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j/R2PSXZ
Received: by kanga.kvack.org (Postfix)
	id 859F46B068D; Fri, 18 Dec 2026 14:23:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7E34E6B068E; Fri, 18 Dec 2026 14:23:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 65D7C6B068F; Fri, 18 Dec 2026 14:23:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id CC09F6B068D
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:23:33 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 35D7A1207D3
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:23:33 +0000 (UTC)
X-FDA: 85558077906.22.5276D27
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf04.hostedemail.com (Postfix) with ESMTP id 663EB4000E
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:23:31 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="j/R2PSXZ";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797621811;
	b=fGO2xrJXhPEYyd6SRWL6N/5WJkJgZsk99If1nmEAKSspZVRgQ3AvAcnLE/prC8YiBWmp1L
	oEB8IL10/Ewod5856EgmEa/q4gfpJwY7YTBwVFJGI52InHHjOoi2nwMg/LwQgJdU036B5M
	8Z+zswE9pbewnQCRj8Jyz+pY3j8ZNVc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621811;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ERNM7eaiFwWxqZUClvKvWU1D4qsOB72RIZ5FPFWeqAQ=;
	b=QBuyITyRrANzczXOTfiszcTgZhlRIekSZngmvRgDENP8i3TLYL+bjMPlZUASzZ62ImuGsh
	zqCbNv1g17/Zo4cawmMcML08BNv96niuI/pHC5MwrwUDUyjWuTnRSCxY+9yT2xePP0ePJ6
	yx+411WZL69LSmbCKP+QLQ2yIDh+hKc=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="j/R2PSXZ";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1FB5760F94;
	Fri, 18 Dec 2026 19:23:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B8841F000DA;
	Fri, 18 Dec 2026 19:23:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621810;
	bh=ERNM7eaiFwWxqZUClvKvWU1D4qsOB72RIZ5FPFWeqAQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=j/R2PSXZy7vtPfJV6UGFxVyOCx5jfnIrJdKePRw8T6Aeif/g1sVm9sOtfE9Mds+qh
	 WZu+j75lXfJt/EVeHD5rg/I+BxS6hu03DDFk8fKtcLtOCI3zuMODjQC2K5LDEtU4If
	 vGH0OwzvPHsIV0BpyCKxcTNV26TS5j5DR32vCeOCe28ESvKbyFn7c3SXXfR5NTnkuO
	 g5ByTBQ1UEjwuL7VsVAtkoh9Pb2B33IymHk8C+s0dnAZXTDeBKK4ptDEpTpgMQa7uQ
	 6VWDgx3eJQ3pI5Fpa7LjdwKP1wBHDwbyejBRDiuWkqJYtcdRL9EnJaH9u2BvVI/YpF
	 ZGJUgzDYSEBbw==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:52 +0100
Subject: [PATCH RFC 54/83] pipe: confirm buffers without the pipe lock when
 reading
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-54-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=8471; i=brauner@kernel.org;
 h=from:subject:message-id; bh=l+Wff9vwR/chIRuWj+EoTh98/rQvtQoHn9nuGKqBFng=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYb1BLUtiy2qW1MnDNrmAWt35jHbOzp1h/hyt
 dSeQxrbkRyJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWG9QAKCRCOsFbVPuyx
 LUSxEACJUthPfdWAJCzob0N4ky6HGhviBqJWKyKA9VIibJh/o/MATGNPIO855E1ABgGXd11h3ax
 yQx3ome+5+VcnkrMHaj62Pa2qjx6+aLN+RQw/3LiOBcVAUs677J5ctX+nammUMqXkfRRSE7FknT
 4qIYuz42x/Mkyb4iyPDHVeAYYW5HQgvCngvLYliiXRhlOp96CobqHzf4TrH9BRSe7TykDcD3X7l
 tf0rRvflg9PErBvF/5c2F6gXMyL9yLsX1uJUxpDV8llMsDdTVgH4Md32xbDzIli4oEs1g0/Su9K
 VSgboWA0HauAcLeR7olWCqqP6WfoDI7Vq1z+DmVarp3jNi1mS0zUaUlVLFRzsJnt41o/n91g8Af
 s8J0g6QW2hKD7V44q/dkJQxXTwCByRVNhBiOj7tQDpHScuz+Z8IWJJd6TfbeTR7aor0akdbUs+U
 95ePcI4N1/wZ0Dwyx05bWrJOXVPhECKneFYoOkJgL8gtmAI/Zr0iaUIVEufy7rWGQVAtOr46p6h
 w8FMbAK7ieFqXkv4fTPNNlOc+VGzLa2hyLmi1BTLKPVTkyQOQUOwTv5nMVfsDfp3KMjLxGCIIaR
 O3NC4OE0V0goy6bF8bUG379Ca7TUmToj0CJEXNwAZt17WDScir+8aitkzsTLGb3dsPn4oUyh+As
 HoKrhjTd4CmQGkQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: or6bjfhqu8o9gh6wsuqssj48jwck88x7
X-Rspamd-Queue-Id: 663EB4000E
X-HE-Tag: 1797621811-179020
X-HE-Meta: U2FsdGVkX1/uTYql7k8TQyu/HuajrOgPkEb3cgAI/l+d3BiZBuQXIgsRjQlr78Hsu838E2pCxf7u8skQ3y9fqqcp618bAYZneIxunz0cNpmalCtiV/5fN2Gr2VkjB0mEDhurdY3gjI20oUUb1GQ+4Jypjv18kwtEviIv8y0lktbA0+qApTYecXYlIYXVuz0sV3ZOqWsTswB/iNzPt5Z/rxreiHspcVdsYOaNh3+2U79Aw3Y0zijREipT8d+Au1eq8aoOR1kfAfyjWCi7fJE0a0jnM5OK5EXrDbKdBSkKRvgIcMtg7LZrmLS4LoVZyNQCDNbLOKSOUAiXlw7pgmRgY0caioq3dqP7GE/1DxguhpzNsTECtsLNPdSArR4fSWmUuoawGhgXgof9qqy0iLF+0QjgENTbrzVikqxEqnDoCpyXwku3v00Yl2pQzUJ4oJnczyIhUFC4f/NJeqfgx/Q/qSiISh2byse3wuvlFkSkntCSop20YYEVxCXbuAcOmeoRhU48bMIJot1UWHwt9RgxM5EBFmli02kHkaFCaYZ6XF6aYleQi5fejSgSjNxAcGFxRjLNQzSlO1c2rxiHeZXR7K/FkwGuOxuT8pNjyayws4gxLhZT5BnWenaLc3Fu5uyRRfPRE9TriZqBM6iWLBI4xgvFmtPdfMRQWkt+X82Rl0S2YBbixgeRoKotvW+Jtyd5s9MWaistss1KaIR/vAZumNAAntAbpQPPKzOiKooCfgKjzHDf64sbexUYBWOR2jy4+7kk4/sNnglsUc5HPcizlQnX2T+wTcdQAMnA+uNBsrkoqnqzUzkQPkTqbbA4UHWs6Udt83qNYFpup4xdWbvIHgie+JswnofGhuzG0I47IG6sgVtXVlSmZtfEyu91JgvgIpPerbiOkpW17fHXLF3za30ijUd+AE8/3bWmldriPmigUFVO8iF4XD3/JDXmDCPnUc9hnP5eyjDDQ88FhUi
 ttISuTGV
 BCg2+dINega7mp73HQDPD847TVtfByKammhoNkeeYf3+QynCrxar465Wda5TsAx52vzigXSKMFR6p0cyuS2fKDpc25poVXT24WQ6ZA3d1McpXRzD5yaeMZrlw3xkOpgl+2DOzIoerXAtg8QCqGqzYoGLh6h47rbD5S21kz56OBzvlmdN1iwjUY+SXE9LkAcDVS9/3G8C9/OUDjQnO1BQMawg85fxGGFt/6WYRHgjh8d0EJeMMQtlOsHKesFuAWMx6QRypXJrePgYqjg3GaNqnKuXckoT8NSrTJdMH/cQ3CbI21GIcLCxyDv3Ah0mJtf8KaBKAZIeZonzz7pmVnABoO4qPqZmLAwuw7wIHNvlRYgsQ8vK7LjFQBWj2ydBSJu5fiZ+ucq0XWAcpUc0sZ6tJ0UYkyfPD21WJA5Qm5bgOvktrgs2RKD8nmWAh35NLv6Jp+VxmycC2KApQxsfeBn5SVcZ5UtDPAEpj4ff+
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A read() from a pipe confirms the buffer at the tail with the pipe
locked. For a page cache buffer whose folio isn't uptodate that means
waiting for the folio lock. Filesystems that give up on a folio (ext4
when a delayed allocation fails for good or ecryptfs when writeback
fails) clear PG_uptodate and leave the folio in the page cache. The next
read of the file locks it and reads it again for as long as the device
or the server takes. All other tasks that want the pipe wait for that
too. A writer waits behind such a read():

  anon_pipe_prefill_and_lock+0x189/0x480
  anon_pipe_write+0x184/0x1f70
  vfs_write+0xa68/0xf90
  ksys_write+0x1b0/0x250

  folio_wait_bit_common+0x261/0x7a0
  page_cache_pipe_buf_confirm+0x157/0x1a0
  anon_pipe_read+0x47d/0x1c40
  vfs_read+0x7e5/0xb20
  ksys_read+0x1b0/0x250

So we only use pipe_buf_try_confirm() with the pipe locked. A buffer
that it doesn't confirm is read like memory that needs a page fault. We
claim it with the buffers behind it and confirm and copy them one by one
without the pipe lock. They are confirmed from their copies on the stack
as ->confirm() takes a buffer and the ring may be resized in the
meantime. If a buffer fails to be confirmed the read ends there as
before.

vmsplice() to user memory does the same.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c   | 52 ++++++++++++++++++++++++++++++----------------------
 fs/pipe.h   |  5 +++--
 fs/splice.c | 22 +++++++++-------------
 3 files changed, 42 insertions(+), 37 deletions(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index 4c3da5eb2416..347524ae012a 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -768,9 +768,9 @@ static void pipe_read_set_end(struct pipe_read_state *rd)
 }
 
 /*
- * Claim the confirmed buffer at the tail of @pipe, which is locked, and those
- * behind it that @total reaches, up to @head. Copy them to @bufs, the last one
- * cut to what @total takes of it, and return how many.
+ * Claim the buffer at the tail of @pipe, which is locked, and those behind it
+ * that @total reaches, up to @head. Copy them to @bufs, the last one cut to
+ * what @total takes of it, and return how many.
  */
 unsigned int pipe_claim_tail(struct pipe_inode_info *pipe, size_t total,
 			     unsigned int head, struct pipe_buffer *bufs)
@@ -790,24 +790,33 @@ unsigned int pipe_claim_tail(struct pipe_inode_info *pipe, size_t total,
 		    pipe_empty(head, tail + n))
 			break;
 		buf = pipe_buf(pipe, tail + n);
-		if (!buf->len || (buf->flags & PIPE_BUF_FLAG_PACKET) ||
-		    pipe_buf_confirm(pipe, buf))
+		if (!buf->len || (buf->flags & PIPE_BUF_FLAG_PACKET))
 			break;
 	}
 	pipe_claim(pipe, n);
 	return n;
 }
 
-/* Returns how many of the @nr buffers in @bufs were copied to @to in full. */
-unsigned int pipe_copy_claimed(const struct pipe_buffer *bufs, unsigned int nr,
-			       struct iov_iter *to)
+/*
+ * Confirm the @nr claimed buffers in @bufs and copy them to @to. Returns how
+ * many were copied in full and in @error why not all of them.
+ */
+unsigned int pipe_copy_claimed(struct pipe_inode_info *pipe,
+			       struct pipe_buffer *bufs, unsigned int nr,
+			       struct iov_iter *to, int *error)
 {
 	unsigned int i;
 
+	*error = 0;
 	for (i = 0; i < nr; i++) {
+		*error = pipe_buf_confirm(pipe, &bufs[i]);
+		if (*error)
+			break;
 		if (copy_page_to_iter(bufs[i].page, bufs[i].offset,
-				      bufs[i].len, to) < bufs[i].len)
+				      bufs[i].len, to) < bufs[i].len) {
+			*error = -EFAULT;
 			break;
+		}
 	}
 	return i;
 }
@@ -867,12 +876,16 @@ anon_pipe_consume(struct pipe_read_state *rd, struct pipe_buffer *buf,
 	return tail;
 }
 
-/* Copy a batch to memory that needs page faults, without the pipe lock. */
+/*
+ * Copy a batch without the pipe lock. This is for memory that needs page faults
+ * and for buffers that have to wait to be confirmed.
+ */
 static noinline int anon_pipe_read_unlocked(struct pipe_read_state *rd)
 {
 	struct pipe_buffer bufs[PIPE_DEF_BUFFERS] __uninitialized;
 	struct pipe_inode_info *pipe = rd->pipe;
 	unsigned int head, tail, copied, nr, i;
+	int error;
 
 	pipe_read_set_end(rd);
 	head = pipe_end(pipe, rd->end);
@@ -883,7 +896,7 @@ static noinline int anon_pipe_read_unlocked(struct pipe_read_state *rd)
 	}
 	nr = pipe_claim_tail(pipe, rd->total_len, head, bufs);
 	pipe_read_unlock(rd);
-	copied = pipe_copy_claimed(bufs, nr, rd->to);
+	copied = pipe_copy_claimed(pipe, bufs, nr, rd->to, &error);
 	__pipe_lock(pipe);
 
 	/* Writers may have added to what may be a new ring. */
@@ -899,7 +912,7 @@ static noinline int anon_pipe_read_unlocked(struct pipe_read_state *rd)
 			break;
 	}
 	pipe_unclaim(pipe);
-	return copied < nr ? -EFAULT : 0;
+	return error;
 }
 
 #ifdef CONFIG_WATCH_QUEUE
@@ -1009,19 +1022,14 @@ anon_pipe_read(struct kiocb *iocb, struct iov_iter *to)
 				chars = rd.total_len;
 			}
 
-			error = pipe_buf_confirm(pipe, buf);
-			if (error) {
-				if (!rd.ret)
-					rd.ret = error;
-				break;
-			}
-
 			/*
-			 * We don't take page faults with the pipe locked.
-			 * Memory that needed one once likely needs more so we
+			 * We don't take page faults and don't wait for the
+			 * buffer to be confirmed with the pipe locked. Memory
+			 * that needed a page fault once likely needs more so we
 			 * don't even try then.
 			 */
-			if (likely(!rd.unlocked))
+			if (likely(!rd.unlocked &&
+				   !pipe_buf_try_confirm(pipe, buf)))
 				written = pipe_buf_copy_nofault(buf, chars, to);
 			if (unlikely(written < chars)) {
 				/*
diff --git a/fs/pipe.h b/fs/pipe.h
index 67e3f6914c4c..403ba2d5d3b3 100644
--- a/fs/pipe.h
+++ b/fs/pipe.h
@@ -101,8 +101,9 @@ int __must_check pipe_double_wait_unclaimed(struct pipe_inode_info *ipipe,
 					    struct pipe_inode_info *opipe);
 unsigned int pipe_claim_tail(struct pipe_inode_info *pipe, size_t total,
 			     unsigned int head, struct pipe_buffer *bufs);
-unsigned int pipe_copy_claimed(const struct pipe_buffer *bufs, unsigned int nr,
-			       struct iov_iter *to);
+unsigned int pipe_copy_claimed(struct pipe_inode_info *pipe,
+			       struct pipe_buffer *bufs, unsigned int nr,
+			       struct iov_iter *to, int *error);
 void pipe_wake_writers(struct pipe_inode_info *pipe);
 
 /* The maximum number of slots that a reservation takes. */
diff --git a/fs/splice.c b/fs/splice.c
index a385e6756cde..2a92b3463e4d 100644
--- a/fs/splice.c
+++ b/fs/splice.c
@@ -1728,6 +1728,7 @@ static noinline int vmsplice_feed_user_unlocked(struct pipe_inode_info *pipe,
 {
 	struct pipe_buffer bufs[PIPE_DEF_BUFFERS] __uninitialized;
 	unsigned int copied, nr, i;
+	int error;
 
 	nr = pipe_claim_tail(pipe, sd->total_len, sd->end, bufs);
 	/* Wake the writers for the space made so far like read() does. */
@@ -1736,7 +1737,7 @@ static noinline int vmsplice_feed_user_unlocked(struct pipe_inode_info *pipe,
 		pipe_wake_writers(pipe);
 		sd->need_wakeup = false;
 	}
-	copied = pipe_copy_claimed(bufs, nr, sd->u.data);
+	copied = pipe_copy_claimed(pipe, bufs, nr, sd->u.data, &error);
 	pipe_lock(pipe);
 
 	/* The ring may be a different one now. */
@@ -1747,14 +1748,16 @@ static noinline int vmsplice_feed_user_unlocked(struct pipe_inode_info *pipe,
 			break;
 	}
 	pipe_unclaim(pipe);
-	if (copied < nr)
-		return -EFAULT;
+	if (error == -ENODATA)
+		return 0;
+	if (error)
+		return error;
 	return sd->total_len ? 1 : 0;
 }
 
 /*
- * splice_from_pipe_feed() for user memory. A page fault there is taken
- * without the pipe lock.
+ * splice_from_pipe_feed() for user memory. A page fault there and waiting for
+ * a buffer to be confirmed happen without the pipe lock.
  */
 static int vmsplice_feed_user(struct pipe_inode_info *pipe,
 			      struct splice_desc *sd)
@@ -1771,15 +1774,8 @@ static int vmsplice_feed_user(struct pipe_inode_info *pipe,
 		if (!len)
 			return 0;
 
-		ret = pipe_buf_confirm(pipe, buf);
-		if (unlikely(ret)) {
-			if (ret == -ENODATA)
-				ret = 0;
-			return ret;
-		}
-
 		/* Memory that needed a page fault once likely needs more. */
-		if (likely(!unlocked))
+		if (likely(!unlocked && !pipe_buf_try_confirm(pipe, buf)))
 			copied = pipe_buf_copy_nofault(buf, len, sd->u.data);
 		if (unlikely(copied < len)) {
 			/* Copy this buffer and more without the pipe lock. */

-- 
2.53.0


