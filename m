Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E7FD7606E480
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:22:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W19nEhGR
Received: by kanga.kvack.org (Postfix)
	id BB2916B0667; Fri, 18 Dec 2026 14:21:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B3C0B6B066A; Fri, 18 Dec 2026 14:21:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9DB816B066B; Fri, 18 Dec 2026 14:21:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 71CC36B0667
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:21:53 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 010ADA8517
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:21:42 +0000 (UTC)
X-FDA: 85558073286.14.EFE7355
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf13.hostedemail.com (Postfix) with ESMTP id 313B12000A
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:21:41 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=W19nEhGR;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797621701;
	b=gGDNwBxG0rgqE8BRA2RJe5QxIqfRkUahUjXbKYhNNWlsHWEX6cyBX4bhBeDS2X4X//Cyaj
	H2S57pH+4meif8nJ9YviPC1ihg4GU2OPf5OgSn+srBDMqzuAPGNNhe1gnrXvCR6IldZEsH
	H/7Bu/xXX+4l9wGPsZRZIZK6WEMLbEs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621701;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6HHjrKls3A/vwLapmwTuIFMH3PDlJRYEDKPuQhvqxVI=;
	b=vPqcEyVsC3WTUXDJR5vxnbTA78mUrucvmKwgkoIvZ7yzi/92GN9Da+opvSwDCR3cDLWbE1
	a90Ma73lm4kjzCDCjFs7fkzPJUp4lY9zDtc2TqxRoum3M0yng+vAumiqV9gyuutFAaV6f0
	tuZqggGW0ieR2t/JI3RGU4aanAy2sNo=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=W19nEhGR;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7828140693;
	Fri, 18 Dec 2026 19:21:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D3181F000D9;
	Fri, 18 Dec 2026 19:21:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621700;
	bh=6HHjrKls3A/vwLapmwTuIFMH3PDlJRYEDKPuQhvqxVI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=W19nEhGRs801xJJBkpm5taDzg1Amv20v+oCLIcyUMyU6d/8JKzilPyvfkQF+D1KG7
	 PY22NZWOkt8DblvS7dqn2wG/FnRjt7FNpA4JiSytspgODJtm4HoU7yy3Tu7+oBU9eg
	 PV1XN+XsToYCZW++L1KbO1+wUe4WEdClA7i1FPqLivRwxpO3zs7Ri126CHoJqFxmeo
	 oHlfwB+1Qc1BvWPgnDs2sjXEfXnBiD6pz/Hxm/gq/TZzXb46ZEDZe8T4PGIxoEcxa+
	 qdSCpNjmF/RjnShL9c6nLbQAEZ2uZsqtxWK532UCELujrCD86vdv6OdadCvSbQlCgg
	 BlWUzTq2xJJ7w==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:29 +0100
Subject: [PATCH RFC 31/83] pipe: don't trim the page pool while a task
 waits for space
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-31-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3242; i=brauner@kernel.org;
 h=from:subject:message-id; bh=lzaSYNhCn4Ue7LxMTnZocl4uXuoTlBokIV76X7xT2EY=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYbQrWXYe9ZT/89yDFifs/Kk3f8ITRge4JRxY
 LX8rsZERWmJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWG0AAKCRCOsFbVPuyx
 LV13EACRtk1zd6mrjahnbXu4XhgeZ2JC7XWAtbj7i+yWffSAHEVXy3oZYt6IrwuUQWCqHfUMK7m
 g4NYE0VFkZMgOgIH8i9VxEJaGWMxFfd6CNTKIZvPIwrhhKY94bJRfizw2HjiIcmFFtaMiJOlgkK
 iJTg1JuG5TlRbTtFLx7/06AD1fFll4B2mP73HkiHlCVyFYCIGrQIPp6dySULOXjrhVX5s81dRf5
 INfcvm1UQA7uJGnSv6QcGyhGz15SoDcafmJWXtGyfutOsbYL20mmzVd+su3tk/tizvUNzHpVgld
 XFGXQ1IstIZlpSRGKjR65rQLhMvritJ9mhqOecnH/e4wXyoZNx7nsUdL9V5Z26NYFXsNs64Z9eX
 ytgun+kcHexbzMKgmpmZGmnOiSqtn3qy33WsS6c/ViGy4bgkOgiNuTN9U7hMlpiXTVNSee0NqOy
 NmpAt7rTlI5qclyO+sH+baD3Mzf7KxLggN/s/OHjm1LqudmBr6ZjB0MG6Wy1Hn6OSVIz9go9JPg
 HxUxZsxTHMeMrLu/4pihGl0Im/b2yw/75dBjnM63J6Hmo4QhIRSyDOp3Wws9t7RhWUrs8DwRp9/
 f5Ea0BeR+YXUEJmeVmnud+h+pYoSp3KUGNjRGLcosbQd3yUuhGG1oUmqDn0rky7s4rG+O89pYvJ
 3hjJt3VPBUfxKdg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Stat-Signature: 3ta5sa4jzebozdijnf99q4tbce8ik3sp
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 313B12000A
X-Rspamd-Server: rspam07
X-HE-Tag: 1797621701-56362
X-HE-Meta: U2FsdGVkX1+ZMn4BxVco4w5Du/MZMwHUO/nadsmEfSnNcMhTHeS/tWPJ3Eww+OLU4OjOJnnAUigVOKMFnrJcElmLxem7QCSmQfq0rFHxQ7ma5ZSEBNoXfyk6+k906gd8JTQciHlX4cExLfTgqS3Chr1lHG3xeRnj+atJ+AHBQ7A3NP3HN9uDvwxVWD4DMbJi/NL9uOdtDvWul+soxh3CIZm3g2i8UlxDmyVcuslnAA1xxSfLL+uIJIBWqIsD6mxONfdfC0hq8mktM7g03iOOER5yqyfaWm9kMRVcWOdlu2R31u5gG0Hyup3jY2YrW4bNaROTNEf549Uawc/ZnCjpdgzh8AFEwF0Yad2S3MH2W6m+aDqJGQHEnRt0OWmQNSVjeT1JdIyeOOJO8jWYjS/UrwdD/2V3aWwCaO2EI/PUlOw20TGQgUxno1te5pMaoJUON554QXscF75FBQEXRmMYgWwBxmlN0x37sk5Dk5eQEGT/yMlIG7X/XoD0wAh6DH5RJBrCt5oAUz5qwmyddYRF2osp8dtzEt9xn1Mts8rs7kMnNehecCA3JFpzxW2xSNAzqQwbNuN2yZ7Ec3JaRcHUBSr/1pA5RSYLdIUXwG6sYM+T0kQjIMljkFW+y1D1W0hHnNqnn7CdQdfk4lsab84UT9dUWVebJ+XlVT+UGHnTh3EN6f2REmk6AXnBXjou9n4avT9mgVi84KU/MF7+kltH0dfAmQ3j9Ff286fa+3EgYTVxwT3QcnOl3Le2kId8bc5uOBwEuGgkNyH40HrSxeZ9J1gREZObKsxMvmuTOss40qGtjGORZUFLBB6DwOWnCtQpzhdJuAH3iiN86b8R30evjcUX5Kr1Swb9jFccVZw/dh6y4Tydd3mGNc8+y+ZYvnhq3UrgcEOWyLGh9ET2m1HQu8t0pSJ5KW5pK0GDEEXb9MUjOAgspIlPlK6doEXavRmNJzNUiQ+9pAG4ObIRXso
 rdU5/43J
 573JEav+iY7t8BA7/gJtMRuQF4Rd+gLVGk5UQy1H/ypq1oWJiCTN5GaX5eaJxAzic3VoIUIGPr+JB4/D0kD9plIRT1o5TQiqFWA04ysReFf5I78koLu3UCZGRcY7KSw+b+3AgcRET7/I0mSiYUk/G09/K2hO9HbKSvd7S1n07dL3BB/bo1RgfDbisjRhGj+vzM33EyaTdCv2fygP7gXmIQgWmVrW+QsRsdsJmL4wGiV8v8NyUZK/upiggP4SsOV8+8KjMvvQ1BVNYtT0U/YLZoXaj3GSBLi8rMAhHIPUzmAEChtgfe6e2czQw3M1fgXXPjX7pyuGnC7jfGImnqRbignina1hmyELi+EYOeFUdHXTIdzEpfMW7ZBQ3bVxkbmiS565FxK6zTqpWWLxXQexEZ1cBJWfQbzP+QAblegbHH1wexi6xXc/bw0gJ239mSLnsph5jhbjJ2JKi8dXjTRKNYO3PR5wLs6+NcfU4
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A read() puts the pages of the buffers that it has taken out into the
page pool of the pipe and trims the pool to PIPE_PREALLOC_KEEP pages
before it drops the pipe lock. A writer that sleeps for space is woken
by that read() and tops up the pool before it takes the pipe lock. So
the pages are freed by the reader and the writer immediately allocates
them again.

pipe->space_waiters counts the tasks that sleep for space and a writer
among them is about to need the pages. So don't trim the pool while a
task sleeps for space. Then the writer only allocates the pages that the
reads didn't leave in the pool. The pool is trimmed by the first read()
or write() that ends with no task waiting.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c                 | 12 +++++++++---
 include/linux/pipe_fs_i.h |  3 ++-
 2 files changed, 11 insertions(+), 4 deletions(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index 8f2702de11c0..3dc08ab89a16 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -227,14 +227,20 @@ static void anon_pipe_prefill_and_lock(struct pipe_inode_info *pipe, size_t len)
 /*
  * Called with pipe->mutex held. Trim the pool down to PIPE_PREALLOC_KEEP under
  * the lock, drop it, then free the excess outside the critical section.
+ *
+ * We don't trim the pool while a task sleeps for space. A writer that sleeps
+ * for space is woken up next and takes the pages that a read has put into the
+ * pool. The pool is trimmed once no task sleeps for space anymore.
  */
 static void anon_pipe_trim_and_unlock(struct pipe_inode_info *pipe)
 {
 	struct page *excess[PIPE_PREALLOC_MAX] __uninitialized;
 	unsigned int nexcess = 0;
 
-	while (pipe->prealloc.count > PIPE_PREALLOC_KEEP)
-		excess[nexcess++] = anon_pipe_prealloc_pop(&pipe->prealloc);
+	if (likely(!pipe->space_waiters)) {
+		while (pipe->prealloc.count > PIPE_PREALLOC_KEEP)
+			excess[nexcess++] = anon_pipe_prealloc_pop(&pipe->prealloc);
+	}
 	__pipe_unlock(pipe);
 
 	while (nexcess)
@@ -773,7 +779,7 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 			wake_up_interruptible_sync_poll(&pipe->rd_wait, EPOLLIN | EPOLLRDNORM);
 		kill_fasync(&pipe->fasync_readers, SIGIO, POLL_IN);
 		wait_event_interruptible_exclusive(pipe->wr_wait, pipe_writable(pipe));
-		/* The read that made space has trimmed the pool. */
+		/* Top up what the reads that made space left in the pool. */
 		anon_pipe_prefill_and_lock(pipe, iov_iter_count(from));
 		pipe->space_waiters--;
 		was_empty = pipe_is_empty(pipe);
diff --git a/include/linux/pipe_fs_i.h b/include/linux/pipe_fs_i.h
index cdea5cfb0d4d..707538ee78be 100644
--- a/include/linux/pipe_fs_i.h
+++ b/include/linux/pipe_fs_i.h
@@ -66,7 +66,8 @@ union pipe_index {
  *
  * Each pipe keeps a small bounded pool of preallocated pages to reduce
  * allocation overhead during writes. The pool is bounded at PIPE_PREALLOC_MAX
- * and trimmed down to PIPE_PREALLOC_KEEP after a write completes.
+ * and trimmed down to PIPE_PREALLOC_KEEP when a read or a write completes
+ * unless a task sleeps for space.
  */
 struct anon_pipe_prealloc {
 	/* Before @pages so it doesn't share a cacheline with pipe->bufs. */

-- 
2.53.0


