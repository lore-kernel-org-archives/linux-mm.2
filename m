Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 81051606A31C
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 20:58:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Af4O59nt
Received: by kanga.kvack.org (Postfix)
	id A13436B05B4; Mon,  7 Dec 2026 15:58:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 975866B05B5; Mon,  7 Dec 2026 15:58:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 816CD6B05B7; Mon,  7 Dec 2026 15:58:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 2401D6B05B4
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:58:30 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 51179A0A96
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:58:29 +0000 (UTC)
X-FDA: 85518400338.09.0F83AAB
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf25.hostedemail.com (Postfix) with ESMTP id 9A08CA000A
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:58:27 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Af4O59nt;
	spf=pass (imf25.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796677107;
	b=q1iXKHVTYZUm5SDtQsYKYXaSVpZHg50xZbqw0Ne52VHbaKEkx5pnniJlL9v8tWlwY+YTs1
	twsKfcemMij0sAT5S0xSubsuXfPztXpVFZq/FA+bxbLawArQiWStpeKFrpV9lp20uaEwxj
	W1KnLxWMDKxG6XP2Kr82y65QhVXqokM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796677107;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6snUCaPvr4txoEWoQJJS8X/Kcgpa74EOiyjwbhCNkhc=;
	b=vXmUN3W4erUubptILoyc3XbIkQ3oSZaSZjOe/Rx8Hj/zTGgzlkw+FbnDoORiWSM9jSlFHS
	UqphSsGOb5EVGExkLuXSZObPoqqEvwqXRfXOCK0virlY/DJ9g2DuOCduVK9V1EMeNyLZ7x
	1NrfeVsjbVx6pxM+3gAbgtp2LMgCRW4=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Af4O59nt;
	spf=pass (imf25.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 33FF062453;
	Mon,  7 Dec 2026 20:58:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DBA61F00A10;
	Mon,  7 Dec 2026 20:58:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677106;
	bh=6snUCaPvr4txoEWoQJJS8X/Kcgpa74EOiyjwbhCNkhc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Af4O59ntW21YzKxjJy3ZzpsH4JvjwnDS7KKnZcOJ6MPpHRlGOG3s2+zdWWaeXH5nc
	 8JWOhgQU5yGsrmpf1bmY4d7SxMtaqtOXTdZ5JpmZm5ov8+vtrrYxRXOHwcr9+Gb1v5
	 xiGlX5QiDbCFPuuop2XRKKP6EjDTd+sIlJ6eB7efUM+TnR8Co8pjpQrifEklIEW0gX
	 fAdrY19o5M7vnxcV3E5cfqY+aT+75sEXB+4cBwrrqkdJ8P4ya1ej4qxMSjvDY36hyh
	 fMR8XR9Va/SE+k4YEuvllvYMwmlidSBuWHkNSlLFDZV8qCCY+zBA9a5csmx8TV3ypd
	 f0l80yLIZfZVQ==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 07 Dec 2026 21:57:08 +0100
Subject: [PATCH RFC v2 03/21] perf: copy counter values after dropping
 ctx->mutex
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-work-exec-update_lock-v2-3-74de97910ece@kernel.org>
References: <20261207-work-exec-update_lock-v2-0-74de97910ece@kernel.org>
In-Reply-To: <20261207-work-exec-update_lock-v2-0-74de97910ece@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Jann Horn <jannh@google.com>, 
 Linus Torvalds <torvalds@linux-foundation.org>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, 
 selinux@vger.kernel.org, Kees Cook <kees@kernel.org>, linux-mm@kvack.org, 
 linux-security-module@vger.kernel.org, apparmor@lists.ubuntu.com, 
 David Hildenbrand <david@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>, stable@vger.kernel.org, 
 "Serge Hallyn (AMD)" <sergeh@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=6310; i=brauner@kernel.org;
 h=from:subject:message-id; bh=jCC9Ssmug/rdXrHvQ2/SkKHZciwuTr5yLbo6MUQaKDI=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFx2/eXDmNbhbOyFF0W+bWIl37+bK6g91qjZNn
 +FUiC5B9UuJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxcdvwAKCRCOsFbVPuyx
 LVUSD/9rV9zgi722hFVvwQaJ/I+vGYeqeFb7SVrSRwjRZMQU0+rrMjbKA4D6EE4HNDYdsQr1ijC
 MO8I20SxGvmymENVZUEjEvdURDTiAOMD9ZuhtOwrVHzUjOWaCsOQqAQylwGAEHHYXMWc6S7B6C6
 FJs661ye8ZOSx6sgE7sH1XLI4YvQzuSaQFBTlQBA4UecHC3ESlHb31VdWYYXRCy7TVZgODOY2St
 RcU2neLAO2oW+qCVvJsJEUkSkVzGovoMpSe8fctys6/wFxvU+nPzzTV40WFjAj7PP/yQ7xK9ygB
 BtiEeZ4+larJrY5Plu0ZvCSOgKhdo9/s8L16kwM3O+F/5b1WnnmEAoaAGpEHlS/5irU1bh4eoUe
 Motl5/1rAlmUZ83pRupA0BoIbmHEfXuB7Pv+EtoTxy/OEwnf7Yf7c//FkflIyHvf8anE9n2ujlx
 HYeXBi5XerUTXd2FaZ5ZXVPYr91zhwQ0zGKAO9b1WrHgxImJNlqB2ROzeJveLHr9ZXXqb2kprsq
 LeIYvZ3VutJlM067DjU+WcQJYWCgBEJ+LEG20h0LvMY1vQhnx5CVA7s3gIvqZQYqm3CMBNwJRUo
 dDmmro29e2xMzEtIseeNBLI9XMAv6xOq09TPahIeMhsMGvgZeJ8yWTEhd/EPMFcZdAEfXCO11S1
 or1xK/dSUw3kwzg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Stat-Signature: rocqw8hkfp4i8nhk8rwsohha7pp6hykw
X-Rspam-User:
X-Rspamd-Queue-Id: 9A08CA000A
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796677107-152605
X-HE-Meta: U2FsdGVkX19yq7g2y01pbQw49Y8lPoQNVdMyU7xGUnfyFXCgN+hFtap1ni6Fce7sDwQ/wSyCE0Ghikd5ZC25Nc3j64I7IjaXl9ckbqqEU2HisF7yu3XbfHkTU2mlXzWupljLOz5ZMqet4kWTn8kgfPqN5L7Bx06TAVjniIWlYpzopVGNaS0DJvB/GS2XjF0HuNixvHSe1n4glimn6/h1zzAdxV8XUICSW7kcBiSr1kIoJ5EEB/4TThAZi90T7PUCpVYLljhpGSmmFhcn3i5sXo1wnvHHK3ubqKvDBpGy1EBQ9gXXbsht6dvmYkWRdzcjbbW8DvraQs/mbGtzVA+nHRRNHE1lOvzrwcw3UMdGkS0UB5pezF3b3Sg6e8ls8x1wBO2UUZI0QHA0f4P30eyxJfW5tuv0D/4MLRhQqZtC5CDAx/U4BLvK47y7uJ/fZ60KLsWnd23bTOtWRvlh4WTTJQ29RhkR1LnZwS9bCM6viuVMhnnOzGX5tDOfLXLl/dR618t6AtR6N4/dEmvZMxmeNjYIww2pwVC0RqarkiU6IiswS+PDyIhFujnrCLqEWVV8WIk2s5hAx12dhUfCKbmTs1hHRwX75OPqa3MDuw3RzDyMD4NtX/HgoOE31yiRE3ihTSzVBFVCK7TjsvSZXqkXfn9r6eOZ3vVQFJFTtJR7xZFebga2MuyWrqxPf4ZnSkzGpd+omWu0ghEC31g0J6nsXuN8JWNnVPFAUIMi721UpGB2Khy+gG0uB/gPod6HavNkJxOUhHDONpVzxXQ3VXPhHkcYhOMpC27eFRRMUkMCeuyLTuwP3lkvIoGhgvyWu8Cnq+Q++y5esnYy4vaMkyyDLqjZABVevn8RlCx3M4mYoZB87WjMGgcOP57XrGmdjD5gOr+iybDRaVFoeeB19I4fVdxrxTD54BP0MMUW2FKzlSXDPeP03p4dD3O/aOxPiLBW2lDjNpFYvm4jtRhPMCK
 tTJiBTJl
 ULy0J5LZph3ExOeRvVzaEDjnoVBUkBNAbie8AOeAWnScY1pE5CXLgYs0TKywrj/VSFA318t56mE+L8rSBZ0l2hSre7KUcVNzZcC4O25WcE2PoGU1rIdsKv+Y9UQdvXgq//LKpZ0ImLU081Q09owGiLg/mGKMEIUxow2k9OnjGUVwJ34B1I6CRme+dX94UW8ERMOLWeS3lyVX4ZriLoFCwT6qkg/Po2NAnYQ0jEuXgLF/iVIzArsok5EeeCEOhaH+wL1IuL4v+L/eNRHWBjN+M66lZ9zW1fTJ51Eld5ZdDOI27t+VJK48ai13ccqb4claRKmOJQwyQEk5JaNNIaClFM939fqap6/rnTJJCjV5085frXobGLZyQHt0N6GSp6T0hjgRICb3vJkaUVtAYrkLu2Qc1bTEKM6k/UhB+Mut82d4ZyvQmZtll+pjIfAvcvh7Yc+DDuAWLduHXE1W9h66Dru/AQrAgeXnJzmcFdKsdR5EUGHI/nPNahmjnTA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

perf_read() copies the values to userspace with the mutex of the
event's context held. If that faults the mutex is held for as long as
the fault takes. With a buffer in a mapping of a file on a FUSE
filesystem or in a range registered with userfaultfd it's the caller who
decides how long that is:

  locks held by perf-reader/212:
   #0: (&ctx->mutex){+.+.}-{4:4}, at: perf_event_ctx_lock_nested+0x18f/0x360

Since commit 2e498d0a74e5 ("perf: Add support for event removal on
exec") perf_event_exec() takes that mutex whenever the task has a perf
context. And begin_new_exec() calls it with exec_update_lock held. So an
exec of the task the event counts for hangs past the point of no return
until the fault is resolved. It can't be killed either:

  locks held by exec-task/211:
   #0: (&sig->cred_guard_mutex){+.+.}-{4:4}, at: bprm_execve+0xb7/0x1400
   #1: (&sig->exec_update_lock){++++}-{4:4}, at: begin_new_exec+0xa4b/0x2df0
   #2: (&ctx->mutex){+.+.}-{4:4}, at: perf_event_exec+0x17e/0xe40

  task:exec-task       state:D pid:211
  Call Trace:
   __schedule+0x1691/0x4b00
   schedule+0xe0/0x2e0
   schedule_preempt_disabled+0x11/0x20
   __mutex_lock+0x6d7/0x2700
   perf_event_exec+0x17e/0xe40
   begin_new_exec+0x1c1e/0x2df0
   load_elf_binary+0x340/0x4af0
   bprm_execve+0x772/0x1400
   do_execveat_common.isra.0+0x3d9/0x540
   __x64_sys_execve+0x8c/0xc0
   do_syscall_64+0x110/0x600
   entry_SYSCALL_64_after_hwframe+0x77/0x7f

And everyone who needs the exec_update_lock of the task waits with it.
Since commit 6650527444da ("proc: protect ptrace_may_access() with
exec_update_lock (part 1)") that includes a read of /proc/<pid>/stat:

  task:stat-reader     state:D pid:214
  Call Trace:
   __schedule+0x1691/0x4b00
   schedule+0xe0/0x2e0
   schedule_preempt_disabled+0x11/0x20
   rwsem_down_read_slowpath+0x5cc/0x10c0
   down_read_killable+0xf1/0x5f0
   do_task_stat+0x13b/0x2870
   proc_single_show+0x110/0x1d0
   seq_read_iter+0x2e4/0x1280
   seq_read+0x29b/0x550
   vfs_read+0x171/0xb20
   ksys_read+0x111/0x250
   do_syscall_64+0x110/0x600
   entry_SYSCALL_64_after_hwframe+0x77/0x7f

The values are gathered in a kernel buffer anyway. So hand that buffer
to perf_read() and copy it out after the mutex has been dropped. What a
read returns goes into a struct on the stack of perf_read() that the
helpers fill in.

Fixes: 2e498d0a74e5 ("perf: Add support for event removal on exec")
Cc: stable@vger.kernel.org
Reviewed-by: Serge Hallyn (AMD) <sergeh@kernel.org>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 kernel/events/core.c | 43 +++++++++++++++++++++++++------------------
 1 file changed, 25 insertions(+), 18 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 365fe0e38ae4..45b160eef6f6 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -6196,8 +6196,15 @@ static int __perf_read_group_add(struct perf_event *leader,
 	return ret;
 }
 
-static int perf_read_group(struct perf_event *event,
-				   u64 read_format, char __user *buf)
+/* What a read of an event returns, filled in with ctx->mutex held. */
+struct perf_read_buf {
+	size_t	count;		/* room in the buffer of the reader */
+	u64	values[5];	/* a single event */
+	u64	*group_values;	/* PERF_FORMAT_GROUP, allocated */
+};
+
+static int perf_read_group(struct perf_event *event, u64 read_format,
+			   struct perf_read_buf *rb)
 {
 	struct perf_event *leader = event->group_leader, *child;
 	struct perf_event_context *ctx = leader->ctx;
@@ -6226,23 +6233,20 @@ static int perf_read_group(struct perf_event *event,
 
 	mutex_unlock(&leader->child_mutex);
 
-	ret = event->read_size;
-	if (copy_to_user(buf, values, event->read_size))
-		ret = -EFAULT;
-	goto out;
+	rb->group_values = values;
+	return event->read_size;
 
 unlock:
 	mutex_unlock(&leader->child_mutex);
-out:
 	kfree(values);
 	return ret;
 }
 
-static int perf_read_one(struct perf_event *event,
-				 u64 read_format, char __user *buf)
+static int perf_read_one(struct perf_event *event, u64 read_format,
+			 struct perf_read_buf *rb)
 {
 	u64 enabled, running;
-	u64 values[5];
+	u64 *values = rb->values;
 	int n = 0;
 
 	values[n++] = __perf_event_read_value(event, &enabled, &running);
@@ -6255,9 +6259,6 @@ static int perf_read_one(struct perf_event *event,
 	if (read_format & PERF_FORMAT_LOST)
 		values[n++] = atomic64_read(&event->lost_samples);
 
-	if (copy_to_user(buf, values, n * sizeof(u64)))
-		return -EFAULT;
-
 	return n * sizeof(u64);
 }
 
@@ -6278,7 +6279,7 @@ static bool is_event_hup(struct perf_event *event)
  * Read the performance event - simple non blocking version for now
  */
 static ssize_t
-__perf_read(struct perf_event *event, char __user *buf, size_t count)
+__perf_read(struct perf_event *event, struct perf_read_buf *rb)
 {
 	u64 read_format = event->attr.read_format;
 	int ret;
@@ -6291,14 +6292,14 @@ __perf_read(struct perf_event *event, char __user *buf, size_t count)
 	if (event->state == PERF_EVENT_STATE_ERROR)
 		return 0;
 
-	if (count < event->read_size)
+	if (rb->count < event->read_size)
 		return -ENOSPC;
 
 	WARN_ON_ONCE(event->ctx->parent_ctx);
 	if (read_format & PERF_FORMAT_GROUP)
-		ret = perf_read_group(event, read_format, buf);
+		ret = perf_read_group(event, read_format, rb);
 	else
-		ret = perf_read_one(event, read_format, buf);
+		ret = perf_read_one(event, read_format, rb);
 
 	return ret;
 }
@@ -6307,6 +6308,7 @@ static ssize_t
 perf_read(struct file *file, char __user *buf, size_t count, loff_t *ppos)
 {
 	struct perf_event *event = file->private_data;
+	struct perf_read_buf rb = { .count = count };
 	struct perf_event_context *ctx;
 	int ret;
 
@@ -6315,9 +6317,14 @@ perf_read(struct file *file, char __user *buf, size_t count, loff_t *ppos)
 		return ret;
 
 	ctx = perf_event_ctx_lock(event);
-	ret = __perf_read(event, buf, count);
+	ret = __perf_read(event, &rb);
 	perf_event_ctx_unlock(event, ctx);
 
+	/* The copy can sleep in a page fault. Don't hold ctx->mutex for it. */
+	if (ret > 0 && copy_to_user(buf, rb.group_values ?: rb.values, ret))
+		ret = -EFAULT;
+
+	kfree(rb.group_values);
 	return ret;
 }
 

-- 
2.53.0


