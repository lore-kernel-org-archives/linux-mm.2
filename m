Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CB0B7606D741
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:22:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kl+1ZnoZ
Received: by kanga.kvack.org (Postfix)
	id 4D31A6B065B; Fri, 18 Dec 2026 14:21:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 435556B065D; Fri, 18 Dec 2026 14:21:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 289F56B065E; Fri, 18 Dec 2026 14:21:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id DCB8C6B065B
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:21:19 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 33FF5C0931
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:21:19 +0000 (UTC)
X-FDA: 85558072278.28.F36BB02
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf19.hostedemail.com (Postfix) with ESMTP id 7271D1A0002
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:21:17 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kl+1ZnoZ;
	spf=pass (imf19.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797621677;
	b=hwEe+6EmFP4BtZyxBfta4tpX+BeVnHnlMldii/n/xujY0BqvkMovJfsp6nYlXkzmJHKRyo
	U76eErfa5CH8jN/YugqRAie9BZTRDENdzZ+VtAT5QVZ/ykFvUYr68On9NxxGw0lnoNsPzg
	c7zlzj6rm1sivqcqJXRFzNUQv6XPOJs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621677;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=TyobQ85uwbtu6GstPTqFti/8ZulGy0DG0KCHwIMWeIM=;
	b=Dyw1tGjsdn/qenuJNLwVxNPfDbXGSKsdyd8074Jvye3HaoddPI7Pl20Fsx0buePq8AkYv4
	WR30qyv53pAtYVsuh2jBoYcxYS8mqmMYezn431KD3i6ZJkMHTdf2PyUHHyCXOFA/8pWpx8
	o9aP6C/D97eAADX8LmFIshXfKTpC7Rk=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kl+1ZnoZ;
	spf=pass (imf19.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0BA8960DFE;
	Fri, 18 Dec 2026 19:21:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8774C1F000D9;
	Fri, 18 Dec 2026 19:21:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621676;
	bh=TyobQ85uwbtu6GstPTqFti/8ZulGy0DG0KCHwIMWeIM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=kl+1ZnoZE3ovESpW9UtfXJIAxO5Ib+1hRN1UTSZPo0iknrR2dtbV4oChbsoblquUI
	 cKCNXgk6Zw9Kbh5BzYCk3ErGN+93Or6xyqk7iXSof1EAvY+ITbIwk9EOBkIh1BEk9q
	 29pA+i/fLkh25bmiK04lPWfoixltYecp9YZrZIWRodhgcp3nuAia/10fsZUoRFCpxr
	 jQlUk5FQMin8icX9AMaDlHZ+ChJbS4+ro9Qtq0ZT8273dhHB8pXiUH4vBjem/VmnVW
	 zV+5XYoAN5CXDRNwx8CNECyltU40j1TjDtVaYRu3cpQoP3lNBEY3XyCVkWPuCkCQxS
	 menPYOZd9jnVg==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:24 +0100
Subject: [PATCH RFC 26/83] pipe: don't charge the private pipe of a task to
 its user
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-26-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5483; i=brauner@kernel.org;
 h=from:subject:message-id; bh=ge8LT+dAHMMbVbcGA/kd+dEj42JoQO7JJpr0ZfpVpjQ=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYbIU8X68pamHXO4S3kGU91HbtABri8cJn7B4
 UMvbRMXJYCJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWGyAAKCRCOsFbVPuyx
 Le9xEADmjEsRBjueWmBsvzsvP983LJUtX4MeuzI5I8HmLMCgf87PcaO7sgrwIRQVH1c7V0p/+Ce
 Sn+00jV+lh2LV3y8Q4Jn99TzU82Nj7+ZFjTdpbo/1AQOydQLjy6NnFejfDXn6elN+nLGX0VoUkx
 bfXeRmCotM8g1MXaKDfYqiqK9nyLhr+Ft+IjjoowiNjJSiZ4j75bklkInF5b7S4k1//amyRC46o
 w+5W52hzHCx2szm08UDOTJTmrtqcJKvPqWFdBazZRefKZ2pXYJDTUll2p9glQLrQZR6Th1l4w0y
 zsuUphifUZcgPaEDCTeFokQn1/Gpk1LL19okVtZM4xGvg5uFieuNZHganpH0ktNXMlnW5J1AbEQ
 mhTbXKur2uVJnsQzmg4m802+pUSKC3RA/MdU1q39+eu4PKk2cY4H08fFttpUJpzKC8J7mkqT9p/
 4a4IQC3/6j+b1nj3f7zVFjki1GHf67cIH20LY7dO5ZL9WpzaKIzM28WLa+qi1sUJ0Lh3IX36sGO
 GaFBvy3qri2jU6gpoI1l2MLHoPB7Pd4a/U8RUxt+DqSpgfGAWhVoAEZbU30LfBl1ozaWIvGJEcy
 YJo3R1NmINHZrmPCKZZnf5s/gVWRdRp57WkERj49GwQCmXx5gTxhGRzGBmsP879g1vf6CtTNkUO
 ujHi6u762N9JcAQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 7271D1A0002
X-Stat-Signature: fbr5fxukee4md7u66maj8nqj5syxnwpf
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797621677-61049
X-HE-Meta: U2FsdGVkX18FXKV6Cxh1YcrvFHgNCFFO7rT19w//yRgc7n75Ps2aFi+hSWlBraQ83tZofIzZO8sSSoa6piKpZ0lABFaIryQUhhFvjPYZj8udid5rf+HOrYoYAEqZlF5BPrMLS9EBllYnKm3ySGZFovQHDne4BSXebCji+1F53D9Y5+NqT0FA5vD1Ho/3ixu70Rnei8MfRe5XSsYAhThycLhqPEPQ43h/d7d8DCemUP4caz1Ds0TI1zFokNnnnhBLT40LqhHj6rxt8FUCmqY/oAKDIfCnVlxQcRw5k7dNKyB0Iq8jAotpmhFhp/Hm0kurTkOCau2ieDvIrcFO1uW4iZwQWN3HZ4gdaheIJpbusC78ZyAdf5uRmbkP4L15kf5D/iSB+Ct8d8g0VxaRMe+zu7xrPRgJgSqM/C7SayZB2sF2+gALxgFtHkfX3qvFg2VKwZpxr0k6ikMc/sMt1J7UWXtgqgSeIALTA5aFtKnWGAUXY0s4JE34TfFUhcT3LffcoOFZzgk5AfgrbU1UtapHNoWNOgjG/hSD01cSBBQxKRl9s8Y6Lxb1AnMmir+GdFKcx3Wmhv70CksZaAhCyBeTPaBmfnil7i+kbGi7gY1PjATsft/Q3bzkUY1bepNE9+NsJ6wdRCqicdeZTmqfRDxkqa4iwWWwDRUyWk5iaxnN0PaWOSqYh4kzB8zw2Y6FiLLRxZFkK8bq9eqSyUz/xRlm0ptiTos7iFa6olABnxYDXNaSWpZKyYCMFKVd578a4pCGJLph1rm9y9mDG8U08qema9Ai9vxi7xzLrc3DbBHZxcUCtolVR2VjGAHuf304KOkvNRfN0pEovCmh53ha+Dtvg4jNO8nm+s5PP7Wktxgqe0rJRLlkgM0+AIhVK1n3RBNocdrUCtekr/+T7MXhps3jW8/1aldOx3Nm7Wh/joI408W4gbFBnSy30iXX2d+euHbYoJhnKlVui1Idn7V7Wel
 wQddW2vR
 puri/3CigWAkbheuHmGj4u/IU2CGed4O0ngiB8Dma0DpFqA82QBYJ8ezrHSBssFHnsjAWL1u4A5pWZzg0Np85SqzwL6WY/bhXmpIbjHBcP1tEDbCjIeeG3JxZ2auYpnMj1OeutWuua1nEsyGXoUc2G0n5xWentdR8jEBsn8PU25R7AMrqoU2ZabBeiHLW6MpguTHCYm3Gi53kj6/rOFjJEBAg/YZWPVhjZcWKhbIxvrSL7jF86AACRqz0jZh82j0uJ88dwfnP83J0n84yF0ax8jC2b6GVqUCop3oparXKCzuZvDTt9yt4sQg8q2IPOhLR22zFwgHJSDDrgsxsd5sBF0m6t8wZXdYGu3mbupUrgHbMRcKzwzf85Buq9+fo9I5Xan6VcfSqM9+6UI4Ia96lxQupf42z+zj4rZveSPyhX0r4dQ0Rpo9itdfEWeqc4uIJ4bq8pHeRXDfZ9aOYTIhoX5tIoW3E+kxWEdR7bV8kkZeOqVS88IMce/I+bQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

sendfile() between two files and everything else that ends up in
splice_direct_to_actor() goes through a pipe that the task keeps for
that purpose. It is allocated with alloc_pipe_info() on first use and
freed when the task exits.

alloc_pipe_info() charges the 16 buffers of that pipe to the user and
applies the limits on the pipes of a user to it. This has two effects
since commit 759c01142a5d ("pipe: limit the per-user amount of pages
allocated in pipes"). A sendfile() between two files fails with -ENOMEM
for a user that is at fs.pipe-user-pages-hard if the task hasn't done
one before. And each task that has done one keeps 16 of the pages that
the user may have until it exits so new pipes shrink earlier than they
should.

The limits are there to bound the memory that a user can pin by filling
pipes. The private pipe is empty whenever the task isn't in the middle
of a transfer and no other task can access it. So it doesn't pin
anything and we don't need to charge it. Add alloc_private_pipe_info()
which doesn't charge the user and doesn't apply the limits and use it
for the private pipe.

Note that this is a user-visible change. sendfile() between two files
works for a user at the hard limit now.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c   | 45 +++++++++++++++++++++++++++++++++------------
 fs/pipe.h   |  1 +
 fs/splice.c |  2 +-
 3 files changed, 35 insertions(+), 13 deletions(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index 27dc8ec0bc6c..f6b5a4f820e3 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -869,11 +869,10 @@ bool pipe_is_unprivileged_user(void)
 	return !capable(CAP_SYS_RESOURCE) && !capable(CAP_SYS_ADMIN);
 }
 
-struct pipe_inode_info *alloc_pipe_info(void)
+static struct pipe_inode_info *__alloc_pipe_info(struct user_struct *user)
 {
 	struct pipe_inode_info *pipe;
 	unsigned long pipe_bufs = PIPE_DEF_BUFFERS;
-	struct user_struct *user = get_current_user();
 	unsigned long user_bufs;
 	unsigned int max_size = READ_ONCE(pipe_max_size);
 
@@ -884,15 +883,20 @@ struct pipe_inode_info *alloc_pipe_info(void)
 	if (pipe_bufs * PAGE_SIZE > max_size && !capable(CAP_SYS_RESOURCE))
 		pipe_bufs = max_size >> PAGE_SHIFT;
 
-	user_bufs = account_pipe_buffers(user, 0, pipe_bufs);
+	if (user) {
+		user_bufs = account_pipe_buffers(user, 0, pipe_bufs);
 
-	if (too_many_pipe_buffers_soft(user_bufs) && pipe_is_unprivileged_user()) {
-		user_bufs = account_pipe_buffers(user, pipe_bufs, PIPE_MIN_DEF_BUFFERS);
-		pipe_bufs = PIPE_MIN_DEF_BUFFERS;
-	}
+		if (too_many_pipe_buffers_soft(user_bufs) &&
+		    pipe_is_unprivileged_user()) {
+			user_bufs = account_pipe_buffers(user, pipe_bufs,
+							 PIPE_MIN_DEF_BUFFERS);
+			pipe_bufs = PIPE_MIN_DEF_BUFFERS;
+		}
 
-	if (too_many_pipe_buffers_hard(user_bufs) && pipe_is_unprivileged_user())
-		goto out_revert_acct;
+		if (too_many_pipe_buffers_hard(user_bufs) &&
+		    pipe_is_unprivileged_user())
+			goto out_revert_acct;
+	}
 
 	pipe->bufs = kzalloc_objs(struct pipe_buffer, pipe_bufs,
 				  GFP_KERNEL_ACCOUNT);
@@ -903,7 +907,7 @@ struct pipe_inode_info *alloc_pipe_info(void)
 		pipe->r_counter = pipe->w_counter = 1;
 		pipe->max_usage = pipe_bufs;
 		pipe->ring_size = pipe_bufs;
-		pipe->nr_accounted = pipe_bufs;
+		pipe->nr_accounted = user ? pipe_bufs : 0;
 		pipe->user = user;
 		mutex_init(&pipe->mutex);
 		lock_set_cmp_fn(&pipe->mutex, pipe_lock_cmp_fn, NULL);
@@ -911,13 +915,28 @@ struct pipe_inode_info *alloc_pipe_info(void)
 	}
 
 out_revert_acct:
-	(void) account_pipe_buffers(user, pipe_bufs, 0);
+	if (user)
+		(void) account_pipe_buffers(user, pipe_bufs, 0);
 	kfree(pipe);
 out_free_uid:
 	free_uid(user);
 	return NULL;
 }
 
+struct pipe_inode_info *alloc_pipe_info(void)
+{
+	return __alloc_pipe_info(get_current_user());
+}
+
+/*
+ * For the pipe that a task splices through on its own. It is empty between
+ * calls so it isn't charged to the user and the user's limits don't apply.
+ */
+struct pipe_inode_info *alloc_private_pipe_info(void)
+{
+	return __alloc_pipe_info(NULL);
+}
+
 void free_pipe_info(struct pipe_inode_info *pipe)
 {
 	unsigned int i;
@@ -927,7 +946,9 @@ void free_pipe_info(struct pipe_inode_info *pipe)
 		watch_queue_clear(pipe->watch_queue);
 #endif
 
-	(void) account_pipe_buffers(pipe->user, pipe->nr_accounted, 0);
+	/* The private pipe of a task was never charged to anyone. */
+	if (pipe->user)
+		(void) account_pipe_buffers(pipe->user, pipe->nr_accounted, 0);
 	free_uid(pipe->user);
 	for (i = 0; i < pipe->ring_size; i++) {
 		struct pipe_buffer *buf = pipe->bufs + i;
diff --git a/fs/pipe.h b/fs/pipe.h
index 0ed0ad2e1a17..8d400f1d876d 100644
--- a/fs/pipe.h
+++ b/fs/pipe.h
@@ -14,6 +14,7 @@ static inline bool pipe_is_private(const struct pipe_inode_info *pipe)
 	return !pipe->files;
 }
 
+struct pipe_inode_info *alloc_private_pipe_info(void);
 void pipe_double_lock(struct pipe_inode_info *, struct pipe_inode_info *);
 void pipe_double_unlock(struct pipe_inode_info *, struct pipe_inode_info *);
 
diff --git a/fs/splice.c b/fs/splice.c
index 52ca3595aaf9..47e79831d68b 100644
--- a/fs/splice.c
+++ b/fs/splice.c
@@ -920,7 +920,7 @@ static struct pipe_inode_info *splice_private_pipe(void)
 	if (likely(pipe))
 		return pipe;
 
-	pipe = alloc_pipe_info();
+	pipe = alloc_private_pipe_info();
 	if (!pipe)
 		return NULL;
 

-- 
2.53.0


