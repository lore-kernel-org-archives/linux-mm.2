Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0CB22607766A
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:22:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lMi1ObGi
Received: by kanga.kvack.org (Postfix)
	id CC3206B0665; Fri, 18 Dec 2026 14:21:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C73FD6B0667; Fri, 18 Dec 2026 14:21:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B3B9F6B0668; Fri, 18 Dec 2026 14:21:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 6F0F06B0665
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:21:48 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id E2696A095A
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:21:47 +0000 (UTC)
X-FDA: 85558073454.05.78CD455
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf09.hostedemail.com (Postfix) with ESMTP id 009F6140019
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:21:45 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lMi1ObGi;
	spf=pass (imf09.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797621706;
	b=s2NsE0wE5lv8W2xopZfKXyz2lr/Lihxqw2y1l5tXsmcdzbS3R588Dixy1YbBHhdjtdgWe0
	cx0y3abaFk2WC1E9QW2kkEe79l6R8kj+v4/cOwiZGFyrMRdMBrXtGDJ6IGxUHaKO+4GhGy
	xO2lOfydak65Qi5Fs8UIsh4m6FSmmT8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621706;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tV5V0rmW5dFVewcdi1U6UMoahSv7zM+EffrkGzdpFL0=;
	b=6tDjCuFjHFS0g1m15fmfWHBorvXcQ6BRUDtHA6fP8K2C5Xj/asVWr+l+fSfsfOswZU7eNE
	zdDgecl9aYzCOyjA21dNCVgaVcvldLlb73wbN3zRoMpwkaHK5aIx2cYoDbk3hosQl3kN4c
	LeVz1/orDd8rF+gt1LaLbqSIY5fsj5k=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lMi1ObGi;
	spf=pass (imf09.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 494464087C;
	Fri, 18 Dec 2026 19:21:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D445C1F000D9;
	Fri, 18 Dec 2026 19:21:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621705;
	bh=tV5V0rmW5dFVewcdi1U6UMoahSv7zM+EffrkGzdpFL0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=lMi1ObGixUgVYmtfI7u3279nyyC3mmKwTtBx2fqAF21sTRq1IdVoFkkcqHuijzTf/
	 1vaIl94bw780TheV2uSdnMpuUNpZLX744cbchy0Lat75BPJM9wKclg98glQJ4macm5
	 zuGwu0Pw0h4rq/wm6siyBAmjuWjIuyyod3B1yO8svChw7MRd3z1G8+X0Kqfh81fzQL
	 Ekf2t2gaQqoTu3mjH3Jd2itqB3HfYYRNse6d48EwN71gyJZ2wC4ld4mfomikA9tzse
	 315+T8Aa8bfeMF8kIVgqjNgPtV/baF6FEg50hl9vz79mPzX3D6yM6Xwhzk36d78u4b
	 4/TCwMfIoF0OQ==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:30 +0100
Subject: [PATCH RFC 32/83] splice: don't fault with the pipe locked in
 vmsplice_to_pipe()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-32-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=12423; i=brauner@kernel.org;
 h=from:subject:message-id; bh=xQXprg0bSAvv8MLaDsf69VwotqXsLVPnRiNFrq07H9o=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYbRzAGMuofs8s1bDGg2pOfoJt1xsZDoXQ4LY
 6jUqodhzXSJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWG0QAKCRCOsFbVPuyx
 LaVID/496j1sFyGKOeUJzzSlgAQcv8l8//vfmhT7E2MMXcwsInPRS1l10MXVFnTo7JvQG772AVD
 OJ5q6yOte40XcgUt0nRpO1lokTu90ZjTKFdoGTIEsiX0mD9Nh6lSK7mr+4Z2LlyWqNQnOggMqsI
 afeU+A6UQucH4e7xoHqfw9+p+apImRZIu2h5la/QE2PAV6ERlWNlWpFzGc3AeVZCKYNa/l/7WKI
 JuyeY2SouK3TlDinpd6G/oecldHQMCJ3oV/c7Z2jrPOQ8SEHpDfeXgNkkeThYxdUlIBa2aKPaeJ
 LpFCiLZ7gb3D/3uq9BfR16Zc+GhNtPGTCJ4a6/TA8lv3FeETfXBTB72S5AxdUm4ZxR7odG7Puhm
 G+uhh53KtSmyNKckYVWtmD9SoBiHk8/gtpfiarTbVxKbG5E+qMgr9rj0dJwn2+bvOMEhMYA0k9W
 1rZ016Pf2Q4NWi0jLD2h6jemzckp/YW3dgWYu6TN7fCdBbb/l+yzb06q7q+Z6eb0//fDr20bR8X
 MhuOVZWL6Bw2HAtnT2+7OAcSnwKTGDC3BaLbt7AfuwAav8MR5LKl6BkDrnkuiECG5aJf4Mwn76N
 cr9hn1sft6GdlCAJ0dVaUlpmp/oowWbnNLPX2T1OrQnpNWVGpdYtrUz1Qy48Q3wbWgsJJI3O3kQ
 pKWUUqKIysFCihg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 009F6140019
X-Rspam-User:
X-Stat-Signature: 71zukcugj75uxstnh7czg5swj4937s1x
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797621705-20648
X-HE-Meta: U2FsdGVkX19zaw6DklXFye1dcb/9pX3oEo6r71kZMEdlVSoA7A20NybXLPvyImekg24WR6DiysleJfnUb+/+RaT75wBd0ZyDkXH6hQlTXBV0FK3L1v3YHb8ZFpIIj+yWmvHufRZrvTlP2H1G1RagQN/Ja/ebLEYKz9QPl3aGNMgcpHynuyqj7A8tFgl5xk8uQoG0VcCnX0MMGoUhfW6wUdegz8hUXH0qmgQrsZG2DMJeH9J4vR35L9A9bXWuwAKWT1N4glxO2bLI83MZ3rCaeMC2Aw7Xj2O7mbIQVxSemusbhYtAhEoqK9CYBim/WIst6nxFUUX5CNyj3nhlUCkiuX87X6d+6V3yQ/DF10jdikQ2bERkVxJuzv+6oWdq3RBsQSl22WFBMI3fPQWJHXmKS6HLzAalw5ichZTb0dChA+HQYKkX00tYz4/d0frq/9ZMOxj2IgGL0U40bZgxS8pNbqDC1oirNse0W5Y8NSOL//dvw+HoNLNf6LQJOySH+uFBzTLs5S95RnoGVQjdXc7pPJKN9Aaoz0FKszZcyyO1b++JgZ3lp0syi1fOWfEgsGzHuWkjPXNMyVgwrTu+upQ/DnJFOwNem3is1vjjocSsjZbxpkZDEmfk8yEF2rBRrAGA4oWLQsCIwEsnLSPssOSj4FRDhcO8sOTmimBQkCMOvsFu/2a3W9uynY8imjd18UPqCP4L4YXeim7Kxsd4U88m3H8YdvJG5TDBiL0PTbDyRrPt8vG6RDpb6pjV+/WUGXf6SnnZ7JGEK0dKEJCnQGV/DdAQowT3kdTkyhs7hCSqVexqFzVpF5hv7OP/zXmDtW95sdTyCBh/+1VxNaOwuZTKOyvqnhyTtXFaaT2RJtSKQ4D9l/0GENz1YEDefIAN36zTDvrZTaDv3JlmefrYIJu/Rvb+ZhBcDAAOGcMPmUHkAbNN0qenwq/PuXLJwq2QudA73twUzymGxEEtaHrWPf5
 CunFwr38
 7tCIzeCaV8Kdd+sJIfDyzhjSUrX2rgoo/aWQKr3vfvbwon6OfJwP3vDROtsZKA2BFuH8/kHuTPewaZtsTQVA92HpwUUK6X6JLzE4siyPB49vZ9Fj4iy1yx7bsmuOmafGLMdQY8rbRHP7UkX0hMq3vAFHw1ZF4Mpy7q7qla2S+dyfOTzYNzItRPLLZG/LE6I2rDFMLVdZnnxcOz8SuXrf/KPdGLJSopcCV6bQ4tFfa7GSghSfmdpkt+6zxlw4klpUsfuCTOR5orbUwLX2gV+qpwSEVNhMX60H4cu1UN2NpENRF6NHoT8/XyffFU0Y1TxpG5lSyp4jWZyyHmdcgUzBe1GkmsD74/u0ThlP9FvayUtSv8saQXZGj0VN98Fma8QviGzqS5s6E0xEfC+QuloleE6L3a46zepGHClXPIiunilts0X+NY2oRnzlH+PSbYD9A/5i70fCh+4Ag0Z/R4KphYfJkAqCn85DsNpE+5g73ntm0f0Ld8Cskpk5bxPjzfTO4qfI6eEBhSudoPE0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

vmsplice() into a pipe looks up the pages behind the user memory with
the pipe locked. This faults them in and may take a long time. With a
mapping of a FUSE file that is as long as the server likes and no other
task gets to use the pipe until then.

Wait for space like before. Pages that are there don't need a page fault
so we can use get_user_pages_fast_only() for them first. It takes
neither page faults nor the mmap_lock so the pipe can stay locked. If
all of the pages of a call are there they go straight into the slots
behind the head of the pipe which no other task sees before the head is
stored at the end. The pipe lock is taken once as before and up to
PIPE_HOLD_BUFS pages are looked up in one lock hold.

Otherwise drop the pages that were looked up and reserve the space like
a splice() into a pipe is going to do. Reserve a slot for each page that
the call touches and drop the pipe lock. Take references on all of the
pages without it, take the pipe lock again, give the reservation back
and link all of the pages in one go. Whatever was looked up fits. One
call is still one piece in the pipe. Readers are woken once and nothing
that others write ends up between its segments.

Without the pipe lock we keep the pages in an array until they are
linked. The one on the stack can hold 16 pages which is what a pipe of
the default size has space for. A call that reserves more allocates its
array which is up to 4 KiB as a reservation is up to PIPE_HOLD_BUFS
slots. It fails with -ENOMEM if it can't and nothing of that call is in
the pipe then.

As before only the wait for space at the start blocks. A full pipe and a
pipe without readers are dealt with before the memory is looked at and
a bad address behind a good page returns what is good.

We take the pipe lock again no matter what happened as the reservation
has to be given back. The last reader may have gone away in the
meantime. We link the pages anyway. Like a write that fits into the pipe
the call doesn't end early.

A reader may make more space while the pages are looked up. The call
still returns what there was space for when it started. If we went back
for the rest the call would be two pieces in the pipe. But the caller
may assume that the pipe is full when it gets a short count and wait for
space and a read only wakes the writers when it takes something out of a
full pipe.

So a call that used up the space that it could take and has more to
give sets PIPE_NOSPACE as if it had been told that there is no space. It
also wakes the writers when it is done if the pipe has space then.

Note that this is a user-visible change:

- While vmsplice() looks up its pages others see the space that it
  reserved as taken. They wait for space or get -EAGAIN. Currently, they
  sleep on the pipe lock for that time.

- Like any reservation a vmsplice() leaves a slot for each task that
  sleeps for space. With such writers it can return less than there is
  space for. A writer that got the pipe lock between two calls had the
  same effect.

- A call fills up to PIPE_HOLD_BUFS slots. It can return less than there
  is space for in a bigger pipe.

- If a page isn't there the pipe lock is taken twice and the pages
  before it are looked up twice.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c   |   2 +-
 fs/pipe.h   |   1 +
 fs/splice.c | 211 ++++++++++++++++++++++++++++++++++++++++++++++++++----------
 3 files changed, 179 insertions(+), 35 deletions(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index 3dc08ab89a16..5c17d8c96a00 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -347,7 +347,7 @@ static unsigned int __pipe_reserve(struct pipe_inode_info *pipe, unsigned int nr
  * take. We leave a slot for each task that sleeps for space, up to half of
  * them.
  */
-static unsigned int pipe_fill_slots(const struct pipe_inode_info *pipe)
+unsigned int pipe_fill_slots(const struct pipe_inode_info *pipe)
 {
 	unsigned int free = pipe_free_slots(pipe);
 	unsigned int sleepers = pipe->space_waiters;
diff --git a/fs/pipe.h b/fs/pipe.h
index 16c2815fc814..f82fa9e8737d 100644
--- a/fs/pipe.h
+++ b/fs/pipe.h
@@ -17,6 +17,7 @@ static inline bool pipe_is_private(const struct pipe_inode_info *pipe)
 struct pipe_inode_info *alloc_private_pipe_info(void);
 void pipe_double_lock(struct pipe_inode_info *, struct pipe_inode_info *);
 void pipe_double_unlock(struct pipe_inode_info *, struct pipe_inode_info *);
+unsigned int pipe_fill_slots(const struct pipe_inode_info *pipe);
 unsigned int pipe_reserve(struct pipe_inode_info *pipe, unsigned int nr);
 void pipe_unreserve(struct pipe_inode_info *pipe, unsigned int nr);
 void pipe_end_reserve(struct pipe_inode_info *pipe);
diff --git a/fs/splice.c b/fs/splice.c
index bcb35643fcc8..e8889b998ea7 100644
--- a/fs/splice.c
+++ b/fs/splice.c
@@ -1394,49 +1394,140 @@ static ssize_t __do_splice(struct file *in, loff_t __user *off_in,
 	return ret;
 }
 
-static ssize_t iter_to_pipe(struct iov_iter *from,
-			    struct pipe_inode_info *pipe)
+/*
+ * iov_iter_get_pages2() for the pages that are there. It takes no page fault
+ * and no mmap_lock so the pipe may stay locked. It stops at the first page that
+ * isn't there.
+ */
+static ssize_t vmsplice_get_pages_fast(struct iov_iter *from,
+				       struct page **pages,
+				       unsigned int maxpages, size_t *start)
 {
-	struct pipe_buffer buf = {
-		.ops = &user_page_pipe_buf_ops,
-	};
-	size_t total = 0;
-	ssize_t ret = 0;
+	size_t len = min(iter_iov_len(from), iov_iter_count(from));
+	unsigned long addr = (unsigned long)iter_iov_addr(from);
+	int got;
 
-	while (iov_iter_count(from)) {
+	if (!len)
+		return 0;
+	*start = offset_in_page(addr);
+	maxpages = min_t(size_t, maxpages, DIV_ROUND_UP(len + *start, PAGE_SIZE));
+	got = get_user_pages_fast_only(addr - *start, maxpages, 0, pages);
+	if (got <= 0)
+		return 0;
+	len = min_t(size_t, len, got * PAGE_SIZE - *start);
+	iov_iter_advance(from, len);
+	return len;
+}
+
+/*
+ * Add the pages behind @from to @pipe, which is locked and has space for @max
+ * of them. No one sees the buffers before the head is stored at the end.
+ * Returns how many there were and their bytes in @total, or 0 if one of the
+ * pages isn't there. Nothing went in then.
+ */
+static unsigned int vmsplice_link_fast(struct pipe_inode_info *pipe,
+				       struct iov_iter *from, unsigned int max,
+				       size_t *total)
+{
+	unsigned int head = pipe->head, n = 0;
+	size_t bytes = 0;
+
+	while (n < max && iov_iter_count(from)) {
 		struct page *pages[16];
+		unsigned int maxpages;
 		ssize_t left;
 		size_t start;
-		int i, n;
+		int i;
 
-		left = iov_iter_get_pages2(from, pages, ~0UL, 16, &start);
-		if (left <= 0) {
-			ret = left;
-			break;
+		maxpages = min_t(unsigned int, max - n, ARRAY_SIZE(pages));
+		left = vmsplice_get_pages_fast(from, pages, maxpages, &start);
+		if (left <= 0)
+			goto fault;
+		bytes += left;
+		for (i = 0; left; i++) {
+			size_t size = umin(left, PAGE_SIZE - start);
+
+			*pipe_buf(pipe, head + n++) = (struct pipe_buffer) {
+				.page	= pages[i],
+				.offset	= start,
+				.len	= size,
+				.ops	= &user_page_pipe_buf_ops,
+			};
+			left -= size;
+			start = 0;
 		}
+	}
+	pipe->head = head + n;
+	*total = bytes;
+	return n;
 
-		n = DIV_ROUND_UP(left + start, PAGE_SIZE);
-		for (i = 0; i < n; i++) {
-			int size = umin(left, PAGE_SIZE - start);
+fault:
+	while (n)
+		pipe_buf_release(pipe, pipe_buf(pipe, head + --n));
+	iov_iter_revert(from, bytes);
+	return 0;
+}
 
-			buf.page = pages[i];
-			buf.offset = start;
-			buf.len = size;
-			ret = add_to_pipe(pipe, &buf);
-			if (unlikely(ret < 0)) {
-				iov_iter_revert(from, left);
-				// this one got dropped by add_to_pipe()
-				while (++i < n)
-					put_page(pages[i]);
-				goto out;
-			}
-			total += ret;
+/*
+ * Take references on up to @max pages behind @from and note in @bvec what of
+ * each goes into a pipe. Returns the error that stopped it early, if any.
+ */
+static ssize_t vmsplice_get_pages(struct iov_iter *from, struct bio_vec *bvec,
+				  unsigned int max, unsigned int *nr)
+{
+	unsigned int n = 0;
+	ssize_t left = 0;
+
+	while (n < max && iov_iter_count(from)) {
+		struct page *pages[16];
+		unsigned int maxpages;
+		size_t start;
+		int i, npages;
+
+		maxpages = min_t(unsigned int, max - n, ARRAY_SIZE(pages));
+		left = iov_iter_get_pages2(from, pages, ~0UL, maxpages, &start);
+		if (left <= 0)
+			break;
+
+		npages = DIV_ROUND_UP(left + start, PAGE_SIZE);
+		for (i = 0; i < npages; i++) {
+			size_t size = umin(left, PAGE_SIZE - start);
+
+			bvec_set_page(&bvec[n++], pages[i], size, start);
 			left -= size;
 			start = 0;
 		}
 	}
-out:
-	return total ? total : ret;
+	*nr = n;
+	return left;
+}
+
+/*
+ * Link the @nr pages in @bvec into @pipe, which is locked and has space for
+ * them. They all show up at once.
+ */
+static size_t vmsplice_link_pages(struct pipe_inode_info *pipe,
+				  const struct bio_vec *bvec, unsigned int nr)
+{
+	unsigned int head = pipe->head;
+	size_t total = 0;
+	unsigned int n;
+
+	for (n = 0; n < nr; n++) {
+		if (WARN_ON_ONCE(pipe_full(head, pipe->tail, pipe->max_usage))) {
+			put_page(bvec[n].bv_page);
+			continue;
+		}
+		*pipe_buf(pipe, head++) = (struct pipe_buffer) {
+			.page	= bvec[n].bv_page,
+			.offset	= bvec[n].bv_offset,
+			.len	= bvec[n].bv_len,
+			.ops	= &user_page_pipe_buf_ops,
+		};
+		total += bvec[n].bv_len;
+	}
+	pipe->head = head;
+	return total;
 }
 
 static int pipe_to_user(struct pipe_inode_info *pipe, struct pipe_buffer *buf,
@@ -1482,12 +1573,22 @@ static ssize_t vmsplice_to_user(struct file *file, struct iov_iter *iter,
  * vmsplice splices a user address range into a pipe. It can be thought of
  * as splice-from-memory, where the regular splice is splice-from-file (or
  * to file). In both cases the output is a pipe, naturally.
+ *
+ * Pages that are there go in with the pipe locked. If one isn't there we may
+ * need a page fault to get at it and we don't take page faults with the pipe
+ * locked. So we reserve slots for all of them in that case and one call stays
+ * one piece in the pipe.
  */
 static ssize_t vmsplice_to_pipe(struct file *file, struct iov_iter *iter,
 				unsigned int flags)
 {
+	/* For a pipe of the usual size. vmsplice_get_pages() fills it in. */
+	struct bio_vec stack[PIPE_DEF_BUFFERS] __uninitialized;
+	struct bio_vec *bvec = stack;
 	struct pipe_inode_info *pipe;
-	ssize_t ret = 0;
+	unsigned int want, reserved = 0, nr;
+	size_t total = 0;
+	ssize_t ret;
 
 	pipe = get_pipe_info(file, true);
 	if (!pipe)
@@ -1497,12 +1598,54 @@ static ssize_t vmsplice_to_pipe(struct file *file, struct iov_iter *iter,
 
 	pipe_lock(pipe);
 	ret = wait_for_space(pipe, flags);
-	if (!ret)
-		ret = iter_to_pipe(iter, pipe);
+	if (ret) {
+		pipe_unlock(pipe);
+		return ret;
+	}
+	want = min_t(unsigned int, iov_iter_npages(iter, PIPE_HOLD_BUFS),
+		     pipe_fill_slots(pipe));
+	nr = vmsplice_link_fast(pipe, iter, want, &total);
+	if (!nr) {
+		/*
+		 * There are still @want slots as nothing changed under the
+		 * lock.
+		 */
+		reserved = pipe_reserve(pipe, want);
+		pipe_unlock(pipe);
+
+		/*
+		 * A reservation is up to PIPE_HOLD_BUFS slots so this is up to
+		 * 4k.
+		 */
+		if (reserved > ARRAY_SIZE(stack))
+			bvec = kmalloc_objs(*bvec, reserved);
+		if (bvec)
+			ret = vmsplice_get_pages(iter, bvec, reserved, &nr);
+		else
+			ret = -ENOMEM;
+
+		/* The reservation goes back no matter what happened. */
+		pipe_lock(pipe);
+		pipe_unreserve(pipe, reserved);
+		total = vmsplice_link_pages(pipe, bvec, nr);
+	}
+	/*
+	 * It came up short because the space ran out, even if a slot was left
+	 * for other tasks.
+	 */
+	if (nr == want && iov_iter_count(iter))
+		pipe_set_nospace(pipe);
+	/* No task was kept out by a call that fit without a reservation. */
+	if (reserved || iov_iter_count(iter))
+		pipe_end_reserve(pipe);
 	pipe_unlock(pipe);
-	if (ret > 0) {
+
+	if (bvec != stack)
+		kfree(bvec);
+	if (total) {
 		wakeup_pipe_readers(pipe);
 		fsnotify_modify(file);
+		return total;
 	}
 	return ret;
 }

-- 
2.53.0


