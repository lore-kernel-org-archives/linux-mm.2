Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6D906607208F
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:24:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MheLLSoJ
Received: by kanga.kvack.org (Postfix)
	id C03D66B068B; Fri, 18 Dec 2026 14:23:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B8C946B068C; Fri, 18 Dec 2026 14:23:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A54516B068D; Fri, 18 Dec 2026 14:23:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 795BC6B068B
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:23:25 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id D3D5C80970
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:23:24 +0000 (UTC)
X-FDA: 85558077528.14.EF41765
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id 092BB2001A
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:23:21 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MheLLSoJ;
	spf=pass (imf03.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797621802;
	b=vcXIkE791BIsDuKkiocWKp5DE/gmrHvaj4BZlYfhj+8wZQeW4MGxITBjVjl/Amy4VDMB+B
	Ro9z6wxy+Qi2ozww6Omw6tbY32eLDdHEYLdL89Sn9gZ4MMLyKv2EfbVeLxadCRrm5v9j9l
	+iOGeH+vwWFrtK3HryyHZP4IPksQPvw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621802;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=L++mPzAKvuIaDqsAwwHVc78Sk0IpBQfK6n8B8gzf3k0=;
	b=HyWH49dvLHyRPY/XvJ0fr66LKyeOvIpVjNlKRT3y9pRzQ4s1NoKe//Hw4J3YwPOEIeqWLT
	ta9CmPFLBWiOH5SBUJEkqVvNlaIW9UXt6RJtiYumQ4scbnBY67JgN/pwM9vtJUeRjJG3w7
	SBwwGm3IG9ho2GfYwE4Sol6XZLy4vEc=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MheLLSoJ;
	spf=pass (imf03.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 51EB642E7B;
	Fri, 18 Dec 2026 19:23:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 056FA1F000DA;
	Fri, 18 Dec 2026 19:23:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621801;
	bh=L++mPzAKvuIaDqsAwwHVc78Sk0IpBQfK6n8B8gzf3k0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=MheLLSoJx4LGBdzT+Frn1yDYHQm7d9egdhVrjmribbBEexmkztDhjVzz0k15CRIw7
	 GTjbfs0jGeBPy31bY5lupnBRx6m4ESLK4AdJunbVyPYqrQAtj7uQRX0smYUkgt5BtG
	 V9JFqnNZcrxor3qtwmULWV6MYzcNAMMUKLGrg7e1VtJ2+9LbDekG553eDmLYEkkgaG
	 K1nFL/AKz0irgdM+8sNMQ62icf3ps2IpVHJlctxT3w4oI307YhoP8nzUwni+8kO6Lt
	 +ZdJSo/lZ6Mw/zzYSjxb7n7Vur9QWkPhdOUwPxwkLABpKEMwhIZi0wSMddVq1/oquF
	 YbmCWmoQzRUew==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:50 +0100
Subject: [PATCH RFC 52/83] pipe: don't sleep for pages with the pipe locked
 when writing
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-52-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5719; i=brauner@kernel.org;
 h=from:subject:message-id; bh=PzRor3DeetR7NY7fqUHz7gn1pHsHWFbNFh0N6wJttvg=;
 b=kA0DAAoBjrBW1T7ssS0ByyZiAGslhvKhLcQQGJ0xrd9W4pIqnym96KVteyFaD7pctz5n0RiLm
 okCMwQAAQoAHRYhBO27a3LjkS29V1IRMI6wVtU+7LEtBQJrJYbyAAoJEI6wVtU+7LEtm+oP/3F5
 U3+cxhYkOD1VoiIzHyLjCQMwWkvd6SmHRLw1sMbOdyEuqB4dCKxHJSlG7CzdyeDGmN2Vx3fLBs8
 oVIu9mPe3FxJLm5MqyAgVA14aiuj1aXHISkLdMkaqsyAxu3NNNBCECul8hBvlZ220HmeLthHCBH
 EQrIeMOzue1quOyYo3ZWTfWSgY8uPA1P6HZZ/44TgtG3u+Cdh9F787xmXeYG12cuwS9YZq+Ag/i
 bwb9w8fScCcA7HXS89zXfR71zsRk1qNtbLdWNYTg3kG6SUBu1u2UexeEBLuh0iF8MZeOv0gGFxp
 5leGCRF3ihG8ZG/leOGrB0NiO1lP2M3far9n4HN/tQP22xYSUA9zvcUWQr9s3GIyJrBasUaUgAi
 tg9n260qjX4W4PHQgSuZE5dmowhGVUdBsg2r/QrvJyRQUt+y7YnTPmmD4mj+txlteyzlulDYyFy
 0uTlpq+VLbN8a3jL76jB1BAWuJB33NgZtcXIcGC2hQ57l6k/D0A+TfztrFPoAP3apC/ykLMmWmq
 IcF1QGS/CSQBD13mvV7WgrRqjxd1hH7EJGBxsP1N/G1KDE037HULyKo/hCmSi1a8bV0xxLS15+F
 1tVqZZbsSbtA0PsLwfug3v1HpbxpmsL3G3RXaumwCwMaCgFmGQHTW6YAYXdo1CMeter889Zk+zK
 PNwup
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 092BB2001A
X-Rspam-User:
X-Stat-Signature: qebywc8rujz7bs8nfthpyc9cjgt18ztx
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797621801-553657
X-HE-Meta: U2FsdGVkX19tXKgJUhMDm9S4YX7ooz7KYNHxHUJiD437M4JVS/WyZb3x6W0//wYR7EXccDKweTdYJHJwnvGdLjDjEhMigaRzBXzgAMMh7zesj0SltO7Uv+PpENeaNSSOD4F02uhfDdJHX/ZiVQk5X6N+bvNc0h3QiGyZ/hBRQBQj6WXoqUgvxe4l8Jl91OLUoDwuHbBA6jtbTA2JbVY5vXRNXzKsXXwYU53MbVCWq3X+VLpFFbrFvlaKqTsYr9anWllbW43ms0uE56DYqqEXP8FlbqZzuphM2ryfHz7+awrpXjZtMsvUwKx7VUA7Mp3Ty9CZxPU5eiXFwwbsMzAspofYju12JRugS3lFZG4J9kp6ZIU39ROK5v5maPw18D0Z0T9UukdNnT8VpIN14gckUu2lgVi85XPmTlzvfq+cGTcJU7w+gpN2ECQIgC0n3CfufqBf/rqHMRSmYYPypOspdHOTKkHJt677/7GJjWwST8sDRiZQlrauuyBy+7csy1Dt//wl6MMglyPgAnObbYZwjke5wbwTwcpKjYAuKp36YGnprvLSCtISAsOdLyq+Fp4bu6DhJPy2+MUi10dfW8HKCi5zmJMuAyAxPTSLAxPC4K1cBQShs5aBiyYVZ6APZBt2/8Osa9DNsvMZs19PuwRKFOAHr2d4PO7TQ899LMoS3I9Uw6njH+0BXgOFEX6rmMxo/EDtBGe6Ar4+ns47iZ/EIcT+Yd5bjKQUbRF9Vp0AKFfNNeBTwH+/cEwIYNdFrMxDtmmertd1zQxT2uz7P41UtWmvFMth2QSN1c430UFC7H/MsGid/aa5tWhORgJBt2yiBvySXX1713JYx7wfnq0uE/cyGHzGvUmxM7Yo4rJAX01SQZqAFY/ZK6VskvDOwnZspeBW2kqpwhMrBhgjdwNSO837Ar+KSp1muhJPhcDuk/NbbJltaZHf9PaWHt2mn1fg7Izz9d1D6Uqt8OK5Ne+
 dSFc5ELx
 Kb2ExdR2YXCyEs95Tg3muXbgqBae2L80Sk+ohUOIDwJti1thmSOqn2qFHgGf3a841FM9cBUZrerkyXySFUZHhl6Bp2fvWviKuHh2wIFU4V7oeAY9VDvpeBzHkI8w3ADmRTNvZYppeWOLAglpWMQT6EuQyWDIbCm3QYJd2Ld9M8vnuUmDDio/gE/5OzK02kdxJQClz5WP3Ca5YjZnvRMhJj7OOEVoiiUVQxAjSp0ajZ+8EgXr+d9B6XaUJkyXoygLtknoeT2VaHlNvP3du7W10mu8ERwhrRqpmRyQHV26HiScSQEQSCqckqBsZegOg/ozYEzmgKb4o2Dkz1iRU5oxNiNpnJp9YsztJiLK7BDxNWhruwYeWgDan8TvpwQzuSzmzOgo+hinJ1Xgyh72U9f4pUVirsZ9fJZ2Dw/PoRJFNxh3ocgeaCfBEgv1/8Qvsdv0pYlF3BPVlFQm6crD9fQoM7j0yRFl2vsAmPf9f
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A write() fills the pool of the pipe before it takes the pipe lock but
the pool only holds eight pages. Every page after them is allocated with
the pipe locked and that allocation can enter reclaim or be throttled
for seconds in a memory cgroup that is over memory.high. All other tasks
that want the pipe wait for that too. A FIONREAD waits behind such a
write():

  __mem_cgroup_handle_over_high+0x57a/0x7c0
  try_charge_memcg+0xb87/0x1100
  __memcg_kmem_charge_page+0x1dd/0x610
  __alloc_frozen_pages_noprof+0x6af/0x30b0
  alloc_pages_noprof+0x12/0x90
  anon_pipe_write+0xb1d/0x1f50
  vfs_write+0xa68/0xf90

So don't let these allocations sleep. With the pipe locked we still take
the pages of the pool first but allocate the rest without direct
reclaim. A memory cgroup that is over memory.high then throttles the
task when it returns to userspace. If such an allocation fails the write
goes on as if its memory needed a page fault. It can sleep for the pages
there. This is what xas_alloc() does with the xa_lock held and
xas_nomem() once it is dropped. As long as memory isn't tight nothing
changes for a write.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c | 51 +++++++++++++++++++++++++--------------------------
 1 file changed, 25 insertions(+), 26 deletions(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index ced7239ca1bc..4c3da5eb2416 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -50,8 +50,10 @@
  */
 #define PIPE_MIN_DEF_BUFFERS 2
 
-/* The pages of a write(). */
+/* The pages of a write(). With the pipe locked we don't do direct reclaim. */
 #define PIPE_PAGE_GFP		(GFP_HIGHUSER | __GFP_ACCOUNT)
+#define PIPE_PAGE_GFP_NOWAIT	((PIPE_PAGE_GFP & ~__GFP_DIRECT_RECLAIM) | \
+				 __GFP_NOWARN)
 
 /*
  * The max size that a non-root user is allowed to grow the pipe. Can
@@ -215,10 +217,9 @@ static bool anon_pipe_prealloc_push(struct anon_pipe_prealloc *prealloc,
 
 /*
  * Top up the pipe's own pool, then take pipe->mutex and return with it held.
- * The shortfall is allocated outside the lock; the push and the caller's write
- * then run under a single lock acquisition, avoiding a separate prefill
- * lock/unlock cycle. anon_pipe_get_page() drains the pool instead of allocating
- * under the lock.
+ * With the pipe locked a write takes its pages from the pool first so this is
+ * where we allocate them, before the lock is taken. What the pool is missing
+ * then is allocated with the pipe locked, without sleeping.
  */
 static void anon_pipe_prefill_and_lock(struct pipe_inode_info *pipe, size_t len)
 {
@@ -279,19 +280,6 @@ static void anon_pipe_trim_and_unlock(struct pipe_inode_info *pipe)
 		put_page(excess[--nexcess]);
 }
 
-static struct page *anon_pipe_get_page(struct pipe_inode_info *pipe)
-{
-	struct page *page;
-
-	/* Drain the prealloc pool before allocating. Called with mutex held. */
-	page = anon_pipe_prealloc_pop(&pipe->prealloc);
-	if (page)
-		return page;
-
-	/* FWIW: This is called with pipe->mutex held */
-	return alloc_page(PIPE_PAGE_GFP);
-}
-
 static void anon_pipe_put_page(struct pipe_inode_info *pipe,
 			       struct page *page)
 {
@@ -1242,10 +1230,10 @@ static bool anon_pipe_add_merge(struct pipe_inode_info *pipe, struct file *filp,
 /*
  * Add what @pipe has space for under this lock hold. The first @merge bytes go
  * to @mbuf, the last buffer, and the rest into pages of the pool. If the pool
- * runs out we allocate the pages here. We copy with page faults disabled and no
- * one sees the new buffers before the head is stored at the end. Returns false
- * if the memory needs a page fault or a page can't be had. Nothing went in
- * then.
+ * runs out we allocate the pages here, without sleeping. We copy with page
+ * faults disabled and no one sees the new buffers before the head is stored at
+ * the end. Returns false if the memory needs a page fault or a page can't be
+ * had without sleeping. Nothing went in then.
  */
 static __always_inline bool anon_pipe_write_locked(struct pipe_write_state *wr,
 						   struct pipe_buffer *mbuf,
@@ -1265,10 +1253,20 @@ static __always_inline bool anon_pipe_write_locked(struct pipe_write_state *wr,
 	}
 	while (iov_iter_count(from) &&
 	       !pipe_full(head, pipe->tail, pipe->max_usage)) {
-		struct page *page = anon_pipe_get_page(pipe);
+		struct page *page = anon_pipe_prealloc_pop(&pipe->prealloc);
 
-		if (unlikely(!page))
-			goto undo;
+		if (unlikely(!page)) {
+			/*
+			 * The pool is empty. Allocate with the pipe lock held
+			 * but don't sleep for it, like xas_alloc() does with
+			 * the xa_lock held. If that fails the write goes on
+			 * by reservation where it may sleep for the memory,
+			 * like xas_nomem() does once the lock is dropped.
+			 */
+			page = alloc_page(PIPE_PAGE_GFP_NOWAIT);
+			if (unlikely(!page))
+				goto undo;
+		}
 		len = min_t(size_t, PAGE_SIZE, iov_iter_count(from));
 		copied = copy_folio_from_iter_atomic(page_folio(page), 0,
 						     len, from);
@@ -1427,7 +1425,8 @@ static bool anon_pipe_write_commit(struct pipe_write_state *wr,
  * The write goes on without the pipe lock. We reserve the slots that the rest
  * needs, copy into our own pages and add them in one go, the first @merge bytes
  * to the last buffer if it still takes them. We do that for memory that needs a
- * page fault, after anon_pipe_write_locked() put nothing in.
+ * page fault and for pages that can't be had without sleeping, after
+ * anon_pipe_write_locked() put nothing in.
  */
 static noinline int anon_pipe_write_unlocked(struct pipe_write_state *wr,
 					     size_t merge)

-- 
2.53.0


