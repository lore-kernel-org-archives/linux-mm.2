Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B4CA06072FC8
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:25:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c+MfzWUz
Received: by kanga.kvack.org (Postfix)
	id DD9786B0693; Fri, 18 Dec 2026 14:24:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D8A7C6B0694; Fri, 18 Dec 2026 14:24:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C51D46B0695; Fri, 18 Dec 2026 14:24:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 810B56B0693
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:24:02 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id CB94C1608E4
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:24:01 +0000 (UTC)
X-FDA: 85558079082.01.D472193
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id ED77D100011
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:23:59 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=c+MfzWUz;
	spf=pass (imf05.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797621840;
	b=rlpQjpjnbq9q2A0FJju74BlicVds2VxR+05fyVT+hGbcHQfrZFBPjUyNXCS/8wHcRoIAo8
	zk9yEFULQbdE2GEcyFrEbIu+ZG/4LhWGEkstCNP9V3GPmIzcUdkadn5YOqtbAWoydu1sTX
	rRiNrNVTwduN7c8rixL4BCQFh5e1JJo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621840;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tQzN1dguMOCIMO31FR6ybOoMwwNvwZX4ozCLBcPIdjU=;
	b=6t0avg1Ja/y5umOHttP5aJaEmTY6KcECI615o4NzCCICho6035TX05AxgBcxiLHzr8wmXp
	pVjnmVUfFSwo3AGgT/2H6/jmRi+uUukr4dgMtNPbdBi84G5k/SMgcu4wiPBp/sIPSdIvb8
	ehttJFw8/J3POQvkq7RpRguk4/A6dEs=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=c+MfzWUz;
	spf=pass (imf05.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4730F40414;
	Fri, 18 Dec 2026 19:23:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0F661F000D9;
	Fri, 18 Dec 2026 19:23:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621839;
	bh=tQzN1dguMOCIMO31FR6ybOoMwwNvwZX4ozCLBcPIdjU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=c+MfzWUzrpGf0mEwVuBOcsWA2UAjAICZIz7IUIWfx4bk+LvyfT9YvahEbeOBw4YJs
	 RmWeb38dRpJL3vopGy6Q+xqXRyX8mUZ6YVC5WCThcG5GJBw3qE0sosIO0UTqDrs737
	 oGX3uOExSw5gc8ou7NYoGL2J1XDB5LiFzKpY1Z3GgEkq8S9960mlJl/pWiUtotNxM4
	 7L7jGAfkRgHHEMW3uQVCRMmVDzGOWQpqcy2bRP4r97HbqR7n2Qq47D7N8NLMZBOSxJ
	 L87nNpemXUHw1w2t80V5UhujqyLNCH+qiz8swn+CaLd6UR8xA5ZkbG8v9RiiT9HVX/
	 /il7YOgNhhMBA==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:58 +0100
Subject: [PATCH RFC 60/83] fuse: allocate the buffers of a splice without
 the pipe lock
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-60-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3696; i=brauner@kernel.org;
 h=from:subject:message-id; bh=CGValEbTHiAHQ061cdI/9Px2j5CtbXLm8y7fVByTCU4=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYb/cFe3Dz+87DTv8ZzhKNIO5+6weapkpb/AD
 DAZfp3pw8mJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWG/wAKCRCOsFbVPuyx
 LYOQEACD8Wesw2ZwqAqrE5/vZPqAf9+NmR+L3MW15+iWX3vuZWwvFGu+mugZsIzTawMD1KPkDaG
 GsLrJmF9d6ffgZmjCnO5r5qKuUk/7F9BVYrwJ8bBqwSBcn7ziksou5H8uMqE562vfoOsf3ThQBi
 AILyB0zRGntSXVffIxX63Xj7RLysjrLmiPMYHzpOeMIyziAmcuQA34ypSpvIMsKUIff5ttIKZqP
 EfzD8zYLCf3fj1kjITK6L/b0MJkVGZE4/vp34e50HrBC4Z2hI8uSew8JgEPDefUL7s9T3sYl+OK
 Fr7QlJgwc/oVxBxYQt/g/pHN4kUvEqhZIV2FuIhsYFBmTQz+H/PQ3PIqjIKeByinFlBJ9D2YG09
 00IAquQVF2kgVzLcWPad6NtA7Ppmt092Bl5k8TNj4Pzu/1tSfcfdSu8vGcW4kbvUq8zDnQkKE2h
 utLGomro4Il2wlIL3mro0aXFyNe+bzehGh1fxWzIWDcpB7rfRBu+G8PDAGfN9ktvs0atEj6WY+x
 Ij74F1ogxC6Q3M9Sy1lOa8DCXI6xMUB1653GV9tp2ToAf0Y4rKY/6EMpBmgO64IxsXOxzl42MKx
 1D9d0DOsJpxLIS+jF9qctlDZvIIQrU9Cv6aG0ZkeN6eTDX4Bl3d0/h5BfiGhOy65tk3rGYrXPmh
 P1GkFN2tfXVrFjg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspam-User:
X-Rspamd-Queue-Id: ED77D100011
X-Rspamd-Server: rspam03
X-Stat-Signature: d7rwcewo8n8yn4i64i1q6u79smosgy3c
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797621839-855796
X-HE-Meta: U2FsdGVkX197CsoZ6IjL3hKYp7KtrmbtkFM3+W8pZv1DvMSArTHhHR6LDhpwgYzoIW6YjnD3g4CUXG7l3AfysnEv2BpLMAgR96xvwbY28DhmSCmep60bzzzR+xiC2+4V+En2Uc5He4MTXJJ3LSMo67sD0Gk60hKT9a7u6fuepRll+BhCuTKbY7U/p5yw7L4qYyCP9rhungKWx1+Vw9pT8BPJEy/VQ2kSLdxmrxTfmRylgAwqyE99658L/JZjsCGTY8EgA0XjtgFQPhXU48WazUkWvVi6WJxi7ysAg2eRBeYYbIm6dMuUSwgEbq/vuvRS3M5GfunGgsZ7g8rXT6xtCKxCKi657wV0r6dSkcIFfjHlUWfQuCviE2tyhTWanszjCWQ44mWRtV4KOXGQn1pmNVAdpJChWgavLNCqZSuAk7/Fe2owPaaFGRD9kgwX42aeK6I+qowO6ASZmwVKBLAQ/1YyH8oGf5ecBezYaNYWkpWqrwdN0JovaW1S6G94GzVG/288GOICC6JhRJcaiRTsjHla3Sq5u/C1KLd686onP9kHL5gLMVEe1WCJpNLmp6R/QUMoVEAOW0B+0Hkph5O6erlrCymCBmMSMyCXap5hLrG3ojxKBpD+HPEsw3wQJVl15t7/azCMSz1RnypieTvo/lWpecBh/+RZ3JLSRVcX6Y+RWkgu2qvtKJb+tWlZzWVZacYnJznAH5K2k2UUiTm6lbe2ISmu+EGn2lVN8QqlrgJua792qERZzPN0cuDmTL77vvaiITrJUdCtMQV8Lrbw4JIpncJ7Yq7NZLb4o/fsZMYfThTqcE1HoGvKm4+iz2wBdEkE0+eSH6zptSgAu494E1JhIkZpbjO6WaFCWlRcioRa1FF/c4UPTnyjs75pzmEGgpazYVCNtWsSZ+m/4W65zXcsR4jnGujM/YyZF279MvFXzoSncXs1vpHbKnI4VCvqypmX90VLReaQscwE4BQ
 l8M8u050
 fwlMSoWVZv6EJ47W/agU8wW5l7WRj8v/OmrTsMj01sU4XB8GFI7LXrd9492F91OYkWMGR1e6XeQVI78Ls4cOQOyiCDsPfCtuMDaj2ydrJnGkh5Hr9sFrdpuNmShDjrE/UZ4hA50fdd+mOuZvDA5vGw9tMBgiqy0Nyzy+kCT7EGhHAF+I7F+Lb9pN4ILqd0KTo+M8Oj46VrU/sqdADdpB8hGhmBWBZjiXKyNdrCNSZjj3MabZEu9ghuxBwwrHaGsTqAhYFB8lxrFHwdxhERBkXWqQBgXdD2/HJkNmq0jFnr98YVaSdzdHvkYrPrXGMENVsQUGY2LPniMS0Be3RxAYHie4XcLGPBGJ4bqjnrgzWk2zA7d8QuhAFzU1MgIg+4HS/Uu4dcQB9ETbGQp7Xv/KoUa+wGuGLUzUZVLyBBZxGsXtoLLeNOS3cO3yQ/kDSChqxUd9xJk8Mg/G+co53HEa22C+vYUs3fRms6I8Z
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

fuse_dev_splice_write() allocates the array that it moves the pipe
buffers to with the pipe locked. Allocate it before the pipe is locked
for what is in the pipe at that point. If there's more once the pipe is
locked we drop the lock, allocate a bigger one and look again. An
allocation that failed is reported after waiting for a claim as before.

Add pipe_buf_usage_lockless() for the estimate.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/fuse/dev.c             | 48 +++++++++++++++++++++++++++++------------------
 include/linux/pipe_fs_i.h | 13 +++++++++++++
 2 files changed, 43 insertions(+), 18 deletions(-)

diff --git a/fs/fuse/dev.c b/fs/fuse/dev.c
index a93dd7f6fa88..aa67a16c6224 100644
--- a/fs/fuse/dev.c
+++ b/fs/fuse/dev.c
@@ -1903,28 +1903,41 @@ static ssize_t fuse_dev_splice_write(struct pipe_inode_info *pipe,
 	if (!fud)
 		return -EPERM;
 
-	pipe_lock(pipe);
+	/* For what is in the pipe now, allocated without the pipe lock. */
+	count = pipe_buf_usage_lockless(pipe);
+	bufs = kvmalloc_objs(struct pipe_buffer, count);
 
-	/*
-	 * This doesn't wait for data but another task may still be at
-	 * the tail.
-	 */
-	ret = pipe_wait_unclaimed(pipe, flags & SPLICE_F_NONBLOCK);
-	if (ret)
-		return ret;
+	for (;;) {
+		pipe_lock(pipe);
 
-	head = pipe->head;
-	tail = pipe->tail;
-	count = pipe_occupancy(head, tail);
-	/* Writers only wait for space if the pipe is full. */
-	was_full = pipe_full(head, tail, pipe->max_usage);
+		/*
+		 * This doesn't wait for data but another task may still be at
+		 * the tail.
+		 */
+		ret = pipe_wait_unclaimed(pipe, flags & SPLICE_F_NONBLOCK);
+		if (ret)
+			goto out_unlocked;
 
-	bufs = kvmalloc_objs(struct pipe_buffer, count);
-	if (!bufs) {
+		head = pipe->head;
+		tail = pipe->tail;
+		if (bufs && pipe_occupancy(head, tail) <= count)
+			break;
+
+		/*
+		 * It filled up in the meantime so allocate a bigger one and
+		 * check again.
+		 */
+		count = pipe_occupancy(head, tail);
 		pipe_unlock(pipe);
-		return -ENOMEM;
+		kvfree(bufs);
+		bufs = kvmalloc_objs(struct pipe_buffer, count);
+		if (!bufs)
+			return -ENOMEM;
 	}
 
+	/* Writers only wait for space if the pipe is full. */
+	was_full = pipe_full(head, tail, pipe->max_usage);
+
 	nbuf = 0;
 	rem = 0;
 	for (idx = tail; !pipe_empty(head, idx) && rem < len; idx++)
@@ -1981,14 +1994,13 @@ static ssize_t fuse_dev_splice_write(struct pipe_inode_info *pipe,
 			pipe_buf_release(pipe, buf);
 	}
 	pipe_unlock(pipe);
-
 	/* Like a read(), tell the writers about the buffers that were taken out. */
 	if (taken) {
 		if (was_full)
 			wake_up_interruptible_sync_poll(&pipe->wr_wait, EPOLLOUT | EPOLLWRNORM);
 		kill_fasync(&pipe->fasync_writers, SIGIO, POLL_OUT);
 	}
-
+out_unlocked:
 	kvfree(bufs);
 	return ret;
 }
diff --git a/include/linux/pipe_fs_i.h b/include/linux/pipe_fs_i.h
index 556c8b3a88f8..72e11b2ec08f 100644
--- a/include/linux/pipe_fs_i.h
+++ b/include/linux/pipe_fs_i.h
@@ -276,6 +276,19 @@ static inline bool pipe_is_full_lockless(const struct pipe_inode_info *pipe)
 	return pipe_full(idx.head, idx.tail, max_usage);
 }
 
+/**
+ * pipe_buf_usage_lockless - The number of buffers without the pipe lock
+ * @pipe: the pipe
+ *
+ * Like pipe_is_empty_lockless(), for an estimate.
+ */
+static inline unsigned int pipe_buf_usage_lockless(const struct pipe_inode_info *pipe)
+{
+	union pipe_index idx = { .head_tail = READ_ONCE(pipe->head_tail) };
+
+	return pipe_occupancy(idx.head, idx.tail);
+}
+
 /**
  * pipe_buf_usage - Return how many pipe buffers are in use
  * @pipe: the pipe

-- 
2.53.0


