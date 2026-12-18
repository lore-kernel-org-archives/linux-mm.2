Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 729C26074090
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:22:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=McNkLH+7
Received: by kanga.kvack.org (Postfix)
	id DACD16B0657; Fri, 18 Dec 2026 14:21:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D5CD76B0659; Fri, 18 Dec 2026 14:21:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C26B96B065A; Fri, 18 Dec 2026 14:21:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 915D56B0657
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:21:13 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id DBD89A7657
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:21:09 +0000 (UTC)
X-FDA: 85558071858.03.220CB57
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf16.hostedemail.com (Postfix) with ESMTP id 0CB0C180004
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:21:07 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=McNkLH+7;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797621668;
	b=t+1l69LTXQESkuXlxOCIgl0+rB2wQ2D+/cBHTDWLXMRBM4fum2M6sY1eSJoiveRnOY0MNl
	OjluGyoXasq0np8JMBQ61115/hYWZtwQSsrUNSgeVH+JARb9P3Hjlpmu5fQdKKUTz0xbhE
	NzXnJfD6Z2cmFLRbKb5r0jOM6ad/4Rg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621668;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eYGYYZh8geCe4nspWvqNg1M/pxaFM1Z35CJgvRy/2Pc=;
	b=sEeHanG6WdQUCDrLkdzyRgqA2ThcOq3Yf+q9NKU364SSx+66OUxnFyLhGwn7YEUJyix5po
	YJZy4kc7SzmPMXX7nqvChrDCr2bzqSLXD0jkti8XCw5KMyuIrtBrTEQtj2rgTLWUeqSa39
	OUvb73v+wHi2Y/SDM8b7iTuzLIkXK6k=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=McNkLH+7;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8F24B60F94;
	Fri, 18 Dec 2026 19:21:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 163E61F000D9;
	Fri, 18 Dec 2026 19:21:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621667;
	bh=eYGYYZh8geCe4nspWvqNg1M/pxaFM1Z35CJgvRy/2Pc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=McNkLH+7sNTOliSXPw9vLaL16I92DGhmxgmPc7dXS+Y7/3T5XlAFmK/UfCOFFC/Qn
	 /3X2xtFrKMkdQOWgtpluEJgT7ku5AU/qKmuhNuZbGF/dtiRXA1LcZyQzYzYr0V3t3I
	 enxA42w2BN4EGIuSSs3lWYy2WFfwv6yyt6hWRiGdBMlc+CHzb7YaIpuQWXZZrd8f+u
	 p8EwbtVGCxU5FVcGCMW9wUNiDa1y5U/B9vT/n+xHogWs567sJQzuJnW47mlWpMN+iz
	 TdH5qCXWAy3Eo/dFfw3u17uYM8SNY+7HiJGa0Ky/MN16JR/6eD6IrSc45UGXc+CcIe
	 IYl9kQ8xuTfuw==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:22 +0100
Subject: [PATCH RFC 24/83] pipe: look for readers when a write starts and
 after it has waited
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-24-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2839; i=brauner@kernel.org;
 h=from:subject:message-id; bh=kdd8PX/BGXEBbdBj3nx/jTnKi68qNixaGKLicv2etVU=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYbE1q8Z3OTkFbjZ19OGQaA/lqporSRXu92SQ
 1dc4/WY0kOJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWGxAAKCRCOsFbVPuyx
 LUapD/9vRsVanCHfeHwxNQ79GYB3rEGOhIMHFv9ni3dqH+3mhQ3paYwfAH4WA0i/gMCP4h6jmAr
 RMp7Iz1ZZp3DgZoBCfEdiSHGfHtKtbq0Vf1qSDX/KeRhLmDcVZpGArtZDeflJUhavE4CW0sq9G0
 hEI3DLkkXTLe0E3EZSJhARG6j/HVa+CW5jppFfPLvO7tXjg8ZJZ8AzwEON2JQfFkMHhz+k61YqV
 vSuisfDUKsZQkYu5lXp+U3D79pe6Kl4S5SuG7CQDSVcYTzt0wRYOwwdI0+90K1D7EqiFmu/zTKN
 ZUBmWxLXCo6bWg9iXHe52W5zcTvlYYk5n0oq3aIDuBCW2G7T/a1PbJrM554lDEccHus2c0xNKA2
 M2f5BC+WenIepFBQ2+97b7GfFCdkv/qmpGpr8kuSNJYiQaXkNyEAPzashfPYy/qEXPwtHG+kMvT
 66lp1U9oqt13G5oLoyuOndGcQKIr2GIFil+CuJ4R5XvuBJye1lM9qNtLBgFFOtr832dWhm57Xs2
 Jh+lspF2P5PM/GefhygywI7Inos25m0H1dFyL/NSuWKn+HgLZZ3zI/pwX6shcWcBHCuzxFxsJzs
 Vt+f6tZxb3MBHvk8K4rQj2cta2fMbya7eAJR8mRnJS5acm4pVmRmzr/MyHNULYpmbMS4VuUvxbp
 oBNnksJsWOmV/PQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Stat-Signature: 4cptjiiiij5wqkxxje443tuk3y5gbz6r
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 0CB0C180004
X-HE-Tag: 1797621667-814583
X-HE-Meta: U2FsdGVkX1/xE/unMnSacUi40qgiLo71X75KZm0/bpq/0JRNpilSSfal09CY0Y6xjgNt98pkZkRNkv8YuVGZhTj75e+BKta7ujT7Sknbbj2yM32yReAHs1oHhqNm0xshb2i+/ca0sDQpG8+ysjU799vGt45X8yzDB+YThR1wKjFGLTM+p39buWXNHyAdj5BwGOdYOkZ/HQA7hW4VkpuMAWr9YkftBx/D05P9Q8oc32r6xXUpRcw9kHHLbS3shGRddlfn6fmy2g9noSy7GQQxqA7Xeea5vJ3O/QxPZSbIM5fDBgmNy1WW6UvGbMJ4fkkXSPEp3clZ8H8bMBVDv3g8wevJ9/pyycZ5G+8kngPbp4xkE//fujJ/7WDIuQB/0Dme1ApqDAzdL/SZgl2XSVAWtr0Nwz9LlX72+yVkgMBnbB+tvqo7d5WraDmmHTmsNpDS4BscdA6QtEXB4s6jDGyvdF0fBRe91YUtXD852gCefv8WUmOGvhx0zS/I63mXgnNU54k+79276EMbaSRPLDzvT6qq+bF4JZyxx8Q/9j/B8U5wHNgOrIVSPQLSGMm0PMyk2WSFCKZWvABTkiIytaWurpZyHst5zpwdRTJvHA6WqoCl6j/u8e+9HLLx8oS9Ldd/Ceo+CAatoQeFFbWYTkgj4EyHn5/HqnBJ8uABbuRMWAm4j2OT9ujreelYJsLRObsMs7Cc/TawzoYMDFcOuRFFs2w0c/XJnTIX6Jr2QxS01SyfEHNQkd6hnjUzSHjwRtYcNq/AHnxG2KklNyeqiALYPjhDpjeAH0svWVhmZf016wqPwCBntE0QCMv91ZrzUStkah0/AJYf+wd7DGMKQBpk2/asxtjb2WhJkSSyJxHj+c4q5q1d8u+XdjcWily5ExShnxN9tJ3aMlBpYSspCDWahdokJPh1VUSBoBfpmxPqBagN8ZmmFVF0NU1KuLSaz81XrpGzCpYMcI80WJEQFyD
 zfaArNVX
 uUZImH+zD6R79mpaPPNUqvlVRenskrH4eyudUSqobXFkeITFWb1meMAFHbe631yaJC/rXdNBj83qdQj226mHotywmk1xqmCwkVlfzhALx4pU+pyJaHZDV8S+tc4fpnV0qp/4H5VJeQh7P9sY7c6QWt3HXqtvVJ0lvtJPGqA/i0m89w/AVL8f2VOayKZSPTYWx/SGaROmSj/zHFSZojVJ1QEpZ5qnalX5T69c928WYEfqo0mGRv2ZC41WfOLakddFofRNI9ta3EAbhHHk16Qrj35Qfu0k3k4lTF/B+DgtxZGqAKJGHgJwu2Q1N3SesQFERCy+V4yTuog1ph/atcVDOSNbrGA4yFD8e76XIId6VhF1eAGAWZypKnwcFREiI6NSAGAnadNwm0jvqGCj91lNl+f5M+jADqIH1A6B9N974c34Opoqu0FaXdveWda2F8GR8p5aks2xv9aiPaC9PQNUWC2VJiWvCL+QZK2PrqoUuC6RKEPXRD08D/jzqpg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

anon_pipe_write() checks whether the pipe still has readers before it
copies each page. The last reader can only go away while the pipe isn't
locked and a write only drops the pipe lock to wait for space. So the
checks in between can't find anything that the one at the start of the
write didn't.

Only check when the write starts and every time after it has waited for
space. Later patches let a write drop the pipe lock while it copies,
e.g., for a page fault. The last reader can then go away in the middle
of a write that fits into the pipe. Such a write has always gone in as a
whole and must not start to end early with SIGPIPE.

While at it, add anon_pipe_no_readers() for the two places that check.

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c | 35 ++++++++++++++++++++++++-----------
 1 file changed, 24 insertions(+), 11 deletions(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index 7d15ce76c8be..27dc8ec0bc6c 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -481,6 +481,19 @@ static inline bool pipe_writable(const struct pipe_inode_info *pipe)
 		!READ_ONCE(pipe->readers);
 }
 
+/*
+ * A write to a pipe without readers gets SIGPIPE unless the caller opted out.
+ */
+static bool anon_pipe_no_readers(const struct pipe_inode_info *pipe,
+				 const struct kiocb *iocb)
+{
+	if (likely(pipe->readers))
+		return false;
+	if ((iocb->ki_flags & IOCB_NOSIGNAL) == 0)
+		send_sig(SIGPIPE, current, 0);
+	return true;
+}
+
 static ssize_t
 anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 {
@@ -511,9 +524,12 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 
 	anon_pipe_prefill_and_lock(pipe, total_len);
 
-	if (!pipe->readers) {
-		if ((iocb->ki_flags & IOCB_NOSIGNAL) == 0)
-			send_sig(SIGPIPE, current, 0);
+	/*
+	 * We look for readers now and after each wait for space. If the last
+	 * reader goes away while we copy we still finish a write that there is
+	 * space for.
+	 */
+	if (anon_pipe_no_readers(pipe, iocb)) {
 		ret = -EPIPE;
 		goto out;
 	}
@@ -552,14 +568,6 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 	}
 
 	for (;;) {
-		if (!pipe->readers) {
-			if ((iocb->ki_flags & IOCB_NOSIGNAL) == 0)
-				send_sig(SIGPIPE, current, 0);
-			if (!ret)
-				ret = -EPIPE;
-			break;
-		}
-
 		head = pipe->head;
 		if (!pipe_full(head, pipe->tail, pipe->max_usage)) {
 			struct pipe_buffer *buf;
@@ -631,6 +639,11 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 		anon_pipe_prefill_and_lock(pipe, iov_iter_count(from));
 		was_empty = pipe_is_empty(pipe);
 		wake_next_writer = true;
+		if (anon_pipe_no_readers(pipe, iocb)) {
+			if (!ret)
+				ret = -EPIPE;
+			break;
+		}
 	}
 out:
 	if (pipe_is_full(pipe))

-- 
2.53.0


