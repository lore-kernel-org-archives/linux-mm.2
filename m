Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4AC0A60A2634
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 14:53:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jw23gUzM
Received: by kanga.kvack.org (Postfix)
	id 0DD2E6B05BD; Wed,  9 Dec 2026 09:53:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 018AD6B05BF; Wed,  9 Dec 2026 09:53:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DF8C86B05BD; Wed,  9 Dec 2026 09:53:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id AE8CD6B05BD
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:53:10 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 45CE01202CF
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:53:10 +0000 (UTC)
X-FDA: 85524737340.20.FC8EE41
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id 6D7D7A001C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:53:08 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jw23gUzM;
	spf=pass (imf15.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796827988;
	b=Myn+jL37RpDmTLUFn5kYmWO9ZlvjBDRkcpwxul6UzMo/p3uBQePgX02qqyG3jczg88q01v
	sH66eSApONZFw6+Vr18qNB02874MqrIeDVp7M3h3ovM6YymI9YAGkKUMRbMBb5vR5pPwBX
	QbPNWgEUEWl+OJ/Si+1rZxfXh1kCFTY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796827988;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mEl1kMi+Eyj28Q4lzPi26Ax7ikgQPWPG+xySdtoBKe4=;
	b=GRoLMuMOM1oSWOcIz9Rp9Qro4bo7PocSPy7mr9SO7JdtXurYWFSeP4jUE2GQZQXSnk2FJf
	JgaIRtLak0BFDnIWRJEBwmB2yJ0tu4CAeB1a4Y8Rx6ONHM2rhHayAm1qU5wwAMGYzAqiFK
	5G8mwbVlQcogPdjp6zKIwSeArgmBrmE=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jw23gUzM;
	spf=pass (imf15.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A704942A73;
	Wed,  9 Dec 2026 14:53:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 879ED1F00A20;
	Wed,  9 Dec 2026 14:53:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796827987;
	bh=mEl1kMi+Eyj28Q4lzPi26Ax7ikgQPWPG+xySdtoBKe4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=jw23gUzMLs6I6D/sT5Q6PWgaQOaTim+8Dw6OwvqToDLiaLVPcVqRbdMfWnBPDjYwU
	 XZ9tizJQpLl4ud8A3E2rZhFpSXF6J5Mw8FZFBAq169zYH70+X98z0qiADwqlu9tKkI
	 pdpOah4lZn71sgjpTaJpghxJ9bo7a/xMgul+tnm1FiU6Tuk57XU5qXyfB3Yob80nQx
	 EZuFhFDkJ2kAMKCYSVGZ29m1xOV+nQJbd2aQ//jhQhoK5bJObPh4dHnXzW3sr0U9GQ
	 bHZZcxdOlQn1PeGajJhU2jJKso6JVU5pvRgzK28b//OzS+HIwXFSARHncXYEuOUX+4
	 kR6ODvPoPMflw==
From: Christian Brauner <brauner@kernel.org>
Date: Wed, 09 Dec 2026 15:51:47 +0100
Subject: [PATCH RFC v3 04/26] perf: look up address filter files without
 ctx->mutex held
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-work-exec-update_lock-v3-4-c581732d7247@kernel.org>
References: <20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org>
In-Reply-To: <20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Jann Horn <jannh@google.com>, 
 Linus Torvalds <torvalds@linux-foundation.org>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, 
 selinux@vger.kernel.org, Kees Cook <kees@kernel.org>, linux-mm@kvack.org, 
 linux-security-module@vger.kernel.org, apparmor@lists.ubuntu.com, 
 David Hildenbrand <david@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=13746; i=brauner@kernel.org;
 h=from:subject:message-id; bh=HfDkkTzOqq7DXl2CNJPAA9FBNGx25qI12KwHaY7csZ0=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGWsZp5A7KVDKnc3ZcOIZixPIKoBFUIw8TfmLk
 afIJiD8bSOJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxlrGQAKCRCOsFbVPuyx
 LTKJD/0Z0to/5JbN3THxDbEFrL5g328i9YtBs1mrOddpOHD9U/xXXTYjLiikR8NLs2F3SdRfqOn
 3I5sn3FG1Snpduhmz9fBGLwdjT96IXV7VLjxTo3u5a1HkPdb2js6jCmNB4PpnV0vOHDv0ae1fk/
 jAf+nA7BHFipH56lErdoyow+eemHDQS/WFyiYbBXK0DffkAyjXoMVnN5druEOPpbgtr0AWmu/0J
 GJpTV9V5KXb5QKjJM4pr5I0cInsx/rwrXhdJUd19inWEpk4rv6lZ5r2lk2ia2vktuxYIj4tETxv
 ZdkI2LtRrq/cJEt6uPoUY865s8zYCVfGnmMBVZENEWqQW59BeT8rS8rIeYzek5bG3m32PpxS713
 un7tHBQbO4Q4+abfqmsTlUVxmVCOlJI+ZIsx0lnTCFwcr1c2iB94PVTFYlt0aP20W7SUMUE1cPs
 OfpE1F2g2NvFnSi8KnUiDm6uB+nPlCtxv1rpkzpZU495f4ena3VZnPzpr32UfGunhvLbb5FiNnc
 lKO0BEAeZgXqN0vfnLtE4TaO1Tx+oqz9C/+nLnG3iHueS2yfJECoBQIK2Htvqa++7uLqliGcxGl
 eaLdsKcahu1byK1lYzEvsc8LuWmz8yWsZNoDGf10hpsgXv/CNOtcgwKUnMG2RNh0T+bA7K69LUt
 nX2SJ6OK76oKaAA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Stat-Signature: 6gen4gabqj9i8d8z74ta3euxug8fz96e
X-Rspam-User:
X-Rspamd-Queue-Id: 6D7D7A001C
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796827988-158757
X-HE-Meta: U2FsdGVkX19W7BQ3QT38qzUHo/jKeRD2rU30lZx7iUrrF+Ypedz+Ij+Q7kbJEfuzI4hAJXds1n3bTK9DsgA2yPc5hb0fwNcHl8WwF3DklNSxlBJLWNhe4jC0jL+GEIrkPXo7POCDLZZEx/Q0ZBsulyR6tsErBoAGvM1NeVWhgWms+hbyi1RcCkOSKCb4BZo43T8LE7djYjDznB3wDW5sEO/RA5Vok2WaHUEWt5KDZGwccJ8lrWl08e8aG/Vk4IktRsS7MP246VMWJIVmHJpYQRgBst3rBFdbzHPy329fuNF6Kn6jIZVgZ6bHMDLhF6BkPAujh/+zD0Q1fjbIWqIHglovqCu1gGACMlCntRgxRO+yQCF9yXHTkGWUU3R3UGJ70St7qZq2gm/An881fPNvhzSfmhWVMvGK1Fyb5ZfoPU04msiZOZuqBSoPiit/cT7hBxQtpbot0+mbvvPakN2Or/K/U7JaxCXgCH2GCUsaXZJ5QMAzTaCAiiXh2CzzTw12GFcWCpCr9QSCidBYq9V9kVFzv8vhOinrX/ssUYuS8Jnh7J6VWXxfJavk6+f3lqs36fk6mMDE5Lhbr0UG94i7xpAbaqhcIEqEfGPIG992kvdSixss80i3Ue8LBL9aBGii72Mr7PlmocF1g9RrIZ63pFjyRY00o4ZNgyI69redYyHH9Nz10VKPyE3NHtxfOypaJGkVgLAz+A8nOt9ShJlKamy43T9JC+SrA0M+P7QmN9WyrEYA3BT2WWoCgSuQ+EdgypoN/KAxI+n67XQf1wNStvETMpR8c0Diez7rloPi6bW5S4NiUcKxGPtXIMq+heLv+C8I/DEy4xi52oHGqMIsmpBWB6Q22QHQPHzww7MJ4JkphjDmBQrrG15bX7IEp+r4ystXfstlQMymQ1ZcS17lNVwwvRyNWHBLsq/yxcIuHnnIGkhqPRHP+oHs87jQ+GH/1rSFjm0Fl12RJOGSGQe
 YR1410+h
 Nx84LzM7Lj82okLp9DZvUZLY3az8WzPxz1qvYRUrKMkp2d8/vryrVSkwG+LASk1lyVn6sqAfgKhpvH7PcTx1NhT/e0sr5VTdNiVBHZ8ka+0tIdCWqblqGHaFiqQIdOuER3CsnT0GbU6j4EgRJuJF9uIwbbiymWip4uKTeHiCwCC3naU94Qh1Ql9sY2fsV4kTNk0R7B00VQ2O9YVopb55pyTT26gB1x8VLQAgS52tmqZV/ns8j3+CCRsyxG0Ie2YbhjLhmxvMOOymStTdSXJrQxXU3k9CR8Xrw1RcfZrOJfH9IZ4TpdzSa1ahI0TE7iCzQov5caZc4xE64x0Z93K6bKd+yTbgGepKaJV7ZLWWKFXp07iwNFxgm0QECo5ZNKataUC2WRyrSgAuR+NCHBEGIWaUSZz3awut1Sk4D1Lt5po3XvihJNDsKPv7z8FZOLAzXU2HBC/TnsKJrfUdJ/b10qmQbRjOm/zwqBHCDGmmMCjKKgOVHK3teUkm+OSU+vbef7MnKRTYPkvZgtCn9uU69Fjt7cILQcXs53AnzxSUlZLOK8LaJHqKd4R9PehQDDg7Y+nBySEVyYXna6WSK3j5ixe4svbONzjv1Vfs2sJ/qdGudHlsE18RX+6VD9A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Peter Zijlstra <peterz@infradead.org>

Christian Brauner <brauner@kernel.org> says:

Peter posted this as a diff without a commit message (cf. [1]). So the
commit message is mine. What I changed in his diff is listed at the end.

PERF_EVENT_IOC_SET_FILTER parses the address filters with the mutex of
the event's context held. A filter can name a file and the parser looks
that file up with kern_path(). So the mutex is held for as long as the
lookup takes and on a FUSE filesystem it's the caller who decides how
long that is.

perf_event_exec() takes that mutex with exec_update_lock held. So an
exec of the task the event counts for hangs past the point of no return
until the lookup is done and can't be killed. And everyone who needs the
exec_update_lock of the task waits with it.

It gets worse. Since commit 6255da28d4bb ("proc: protect
ptrace_may_access() with exec_update_lock (FD links)") looking up
/proc/<pid>/exe takes the exec_update_lock of the task. So with such a
file in a filter the ioctl takes the two locks the other way round:

  WARNING: possible circular locking dependency detected
  ------------------------------------------------------
  perf-addr-filte/113 is trying to acquire lock:
  (&sig->exec_update_lock){++++}-{4:4}, at: call_proc_get_link+0x4f/0x110

  but task is already holding lock:
  (&ctx->mutex){+.+.}-{4:4}, at: perf_event_ctx_lock_nested+0xb2/0x200

         CPU0                    CPU1
         ----                    ----
    lock(&ctx->mutex);
                                 lock(&sig->exec_update_lock);
                                 lock(&ctx->mutex);
    rlock(&sig->exec_update_lock);

and an exec of the task deadlocks with it:

  task:exec-task       state:D pid:114
  Call Trace:
   __schedule+0x53e/0x13f0
   schedule+0x36/0x100
   schedule_preempt_disabled+0x11/0x20
   __mutex_lock+0x7bf/0x11f0
   perf_event_exec+0xb9/0x640
   begin_new_exec+0x622/0xf90
   load_elf_binary+0x12a/0x1990
   bprm_execve+0x39d/0x870
   do_execveat_common.isra.0+0x165/0x180
   __x64_sys_execve+0x38/0x50
   do_syscall_64+0x110/0x600
   entry_SYSCALL_64_after_hwframe+0x77/0x7f

  task:paf-setter      state:D pid:116
  Call Trace:
   __schedule+0x53e/0x13f0
   schedule+0x36/0x100
   schedule_preempt_disabled+0x11/0x20
   rwsem_down_read_slowpath+0x186/0x5f0
   down_read_killable+0x78/0x1b0
   call_proc_get_link+0x4f/0x110
   proc_pid_get_link+0x3c/0x70
   pick_link+0x52b/0x640
   step_into_slowpath+0x16a/0x3a0
   path_lookupat+0x169/0x2e0
   filename_lookup+0x124/0x230
   kern_path+0x2c/0x50
   _perf_ioctl+0xbd9/0xea0
   perf_ioctl+0x50/0x90
   __x64_sys_ioctl+0xb4/0x100
   do_syscall_64+0x110/0x600
   entry_SYSCALL_64_after_hwframe+0x77/0x7f

Note that the filter never contains a procfs file. kern_path() follows
/proc/<pid>/exe to the binary and the parser wants a regular file. IOW,
procfs is only walked through and exec_update_lock is taken in the
middle of that walk.

The parser doesn't need the mutex. So parse the filters in perf_ioctl()
before the mutex is taken and only validate and install them with the
mutex held. The filter of a tracepoint doesn't need the mutex either. So
set it from there as well instead of dropping the mutex for it in the
middle of the ioctl.

The parser bumped the event's count of file based filters as it went
along and looked at event->ctx->task. Count the file based filters when
the new filters are installed and test PERF_ATTACH_TASK instead.

This also makes the count exact. It was only ever reset when a set of
filters was refused. So once an event had a file based filter every
later set took the mmap lock of the task and for a task without an mm
the new ranges were never written.

I fixed five things in Peter's diff:

- perf_event_set_filter() checks has_addr_filter() again before it
  calls ->addr_filters_validate(). Only intel_pt and coresight have that
  method so every other event ended up calling a NULL pointer.

- perf_addr_filters_splice() uses list_splice_init(). perf_ioctl() frees
  what is left on its list after the ioctl and with list_splice() that
  was the filters that had just been installed.

- perf_event_is_tracing() is only declared with CONFIG_EVENT_TRACING.

- perf_ioctl() reads event->attach_state with READ_ONCE().
  perf_event_itrace_started() updates it without ctx->mutex.

- perf_ioctl() only parses the filters of an event that has address
  filters. Every other event ended up with an error from the parser or
  from the lookup instead of EINVAL.

I also rebased it on top of commit 037a68742191 ("perf/core: Check
perf_allow_kernel() in PERF_EVENT_IOC_SET_FILTER") and carried the check
over to where the filter of a tracepoint is set now.

[1]: https://lore.kernel.org/r/20261127091852.GD83911@noisy.programming.kicks-ass.net

Fixes: 6255da28d4bb ("proc: protect ptrace_may_access() with exec_update_lock (FD links)")
Cc: stable@vger.kernel.org
Suggested-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Co-developed-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 kernel/events/core.c | 157 +++++++++++++++++++++++++++------------------------
 1 file changed, 83 insertions(+), 74 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 45b160eef6f6..319bd0aed7d6 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -6643,16 +6643,24 @@ static inline bool is_perf_file(struct fd f)
 
 static int perf_event_set_output(struct perf_event *event,
 				 struct perf_event *output_event);
-static int perf_event_set_filter(struct perf_event *event, void __user *arg);
+static int perf_event_set_filter(struct perf_event *event, struct list_head *filters);
 static int perf_copy_attr(struct perf_event_attr __user *uattr,
 			  struct perf_event_attr *attr);
 static int __perf_event_set_bpf_prog(struct perf_event *event,
 				     struct bpf_prog *prog,
 				     u64 bpf_cookie);
 
-static long _perf_ioctl(struct perf_event *event, unsigned int cmd, unsigned long arg)
+struct perf_ioctl_ctx {
+	unsigned int cmd;
+	unsigned long arg;
+	struct list_head filters;
+};
+
+static long _perf_ioctl(struct perf_event *event, struct perf_ioctl_ctx *ctx)
 {
 	void (*func)(struct perf_event *);
+	unsigned long arg = ctx->arg;
+	unsigned int cmd = ctx->cmd;
 	u32 flags = arg;
 
 	if (event->state <= PERF_EVENT_STATE_REVOKED)
@@ -6703,7 +6711,7 @@ static long _perf_ioctl(struct perf_event *event, unsigned int cmd, unsigned lon
 	}
 
 	case PERF_EVENT_IOC_SET_FILTER:
-		return perf_event_set_filter(event, (void __user *)arg);
+		return perf_event_set_filter(event, &ctx->filters);
 
 	case PERF_EVENT_IOC_SET_BPF:
 	{
@@ -6762,10 +6770,23 @@ static long _perf_ioctl(struct perf_event *event, unsigned int cmd, unsigned lon
 	return 0;
 }
 
+#ifdef CONFIG_EVENT_TRACING
+static inline bool perf_event_is_tracing(struct perf_event *event);
+#endif
+static void free_filters_list(struct list_head *filters);
+static int
+perf_event_parse_addr_filter(int event_node, bool event_task, char *fstr,
+			     struct list_head *filters);
+
 static long perf_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 {
 	struct perf_event *event = file->private_data;
 	struct perf_event_context *ctx;
+	struct perf_ioctl_ctx ic = {
+		.cmd = cmd,
+		.arg = arg,
+		.filters = LIST_HEAD_INIT(ic.filters),
+	};
 	long ret;
 
 	/* Treat ioctl like writes as it is likely a mutating operation. */
@@ -6773,10 +6794,45 @@ static long perf_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 	if (ret)
 		return ret;
 
+	if (cmd == PERF_EVENT_IOC_SET_FILTER) {
+		int cpu = READ_ONCE(event->cpu);
+		int node = cpu == -1 ? NUMA_NO_NODE : cpu_to_node(cpu);
+		bool task = READ_ONCE(event->attach_state) & PERF_ATTACH_TASK;
+		char *filter_str __free(kfree) =
+			strndup_user((void __user *)arg, PAGE_SIZE);
+
+		if (IS_ERR(filter_str))
+			return PTR_ERR(filter_str);
+
+#ifdef CONFIG_EVENT_TRACING
+		if (perf_event_is_tracing(event)) {
+			ret = perf_allow_kernel();
+			if (ret)
+				return ret;
+
+			return ftrace_profile_set_filter(event, event->attr.config,
+							filter_str);
+		}
+#endif
+		/*
+		 * The ranges are allocated when the pmu has address filters
+		 * and stay until the event is freed.
+		 */
+		if (!event->addr_filter_ranges)
+			return -EINVAL;
+
+		ret = perf_event_parse_addr_filter(node, task, filter_str,
+						   &ic.filters);
+		if (ret)
+			return ret;
+	}
+
 	ctx = perf_event_ctx_lock(event);
-	ret = _perf_ioctl(event, cmd, arg);
+	ret = _perf_ioctl(event, &ic);
 	perf_event_ctx_unlock(event, ctx);
 
+	free_filters_list(&ic.filters);
+
 	return ret;
 }
 
@@ -12008,9 +12064,8 @@ void perf_bp_event(struct perf_event *bp, void *data)
  * Allocate a new address filter
  */
 static struct perf_addr_filter *
-perf_addr_filter_new(struct perf_event *event, struct list_head *filters)
+perf_addr_filter_new(int node, struct list_head *filters)
 {
-	int node = cpu_to_node(event->cpu == -1 ? 0 : event->cpu);
 	struct perf_addr_filter *filter;
 
 	filter = kzalloc_node(sizeof(*filter), GFP_KERNEL, node);
@@ -12053,8 +12108,17 @@ static void perf_addr_filters_splice(struct perf_event *event,
 	raw_spin_lock_irqsave(&event->addr_filters.lock, flags);
 
 	list_splice_init(&event->addr_filters.list, &list);
-	if (head)
-		list_splice(head, &event->addr_filters.list);
+	event->addr_filters.nr_file_filters = 0;
+
+	if (head) {
+		struct perf_addr_filter *filter;
+
+		list_splice_init(head, &event->addr_filters.list);
+		list_for_each_entry(filter, &event->addr_filters.list, entry) {
+			if (filter->path.dentry)
+				event->addr_filters.nr_file_filters++;
+		}
+	}
 
 	raw_spin_unlock_irqrestore(&event->addr_filters.lock, flags);
 
@@ -12204,7 +12268,7 @@ static const match_table_t if_tokens = {
  * Address filter string parser
  */
 static int
-perf_event_parse_addr_filter(struct perf_event *event, char *fstr,
+perf_event_parse_addr_filter(int event_node, bool event_task, char *fstr,
 			     struct list_head *filters)
 {
 	struct perf_addr_filter *filter = NULL;
@@ -12231,7 +12295,7 @@ perf_event_parse_addr_filter(struct perf_event *event, char *fstr,
 
 		/* filter definition begins */
 		if (state == IF_STATE_ACTION) {
-			filter = perf_addr_filter_new(event, filters);
+			filter = perf_addr_filter_new(event_node, filters);
 			if (!filter)
 				goto fail;
 		}
@@ -12317,7 +12381,7 @@ perf_event_parse_addr_filter(struct perf_event *event, char *fstr,
 				 * different processes.
 				 */
 				ret = -EOPNOTSUPP;
-				if (!event->ctx->task)
+				if (!event_task)
 					goto fail;
 
 				/* look up the path and grab its inode */
@@ -12328,11 +12392,8 @@ perf_event_parse_addr_filter(struct perf_event *event, char *fstr,
 
 				ret = -EINVAL;
 				if (!filter->path.dentry ||
-				    !S_ISREG(d_inode(filter->path.dentry)
-					     ->i_mode))
+				    !S_ISREG(d_inode(filter->path.dentry)->i_mode))
 					goto fail;
-
-				event->addr_filters.nr_file_filters++;
 			}
 
 			/* ready to consume more filters */
@@ -12361,9 +12422,8 @@ perf_event_parse_addr_filter(struct perf_event *event, char *fstr,
 }
 
 static int
-perf_event_set_addr_filter(struct perf_event *event, char *filter_str)
+perf_event_set_filter(struct perf_event *event, struct list_head *filters)
 {
-	LIST_HEAD(filters);
 	int ret;
 
 	/*
@@ -12375,71 +12435,20 @@ perf_event_set_addr_filter(struct perf_event *event, char *filter_str)
 	if (WARN_ON_ONCE(event->parent))
 		return -EINVAL;
 
-	ret = perf_event_parse_addr_filter(event, filter_str, &filters);
-	if (ret)
-		goto fail_clear_files;
+	if (!has_addr_filter(event))
+		return -EINVAL;
 
-	ret = event->pmu->addr_filters_validate(&filters);
+	ret = event->pmu->addr_filters_validate(filters);
 	if (ret)
-		goto fail_free_filters;
+		return ret;
 
 	/* remove existing filters, if any */
-	perf_addr_filters_splice(event, &filters);
+	perf_addr_filters_splice(event, filters);
 
 	/* install new filters */
 	perf_event_for_each_child(event, perf_event_addr_filters_apply);
 
-	return ret;
-
-fail_free_filters:
-	free_filters_list(&filters);
-
-fail_clear_files:
-	event->addr_filters.nr_file_filters = 0;
-
-	return ret;
-}
-
-static int perf_event_set_filter(struct perf_event *event, void __user *arg)
-{
-	int ret = -EINVAL;
-	char *filter_str;
-
-	filter_str = strndup_user(arg, PAGE_SIZE);
-	if (IS_ERR(filter_str))
-		return PTR_ERR(filter_str);
-
-#ifdef CONFIG_EVENT_TRACING
-	if (perf_event_is_tracing(event)) {
-		ret = perf_allow_kernel();
-		if (!ret) {
-			struct perf_event_context *ctx = event->ctx;
-
-			/*
-			 * Beware, here be dragons!!
-			 *
-			 * the tracepoint muck will deadlock against ctx->mutex,
-			 * but the tracepoint stuff does not actually need it.
-			 * So temporarily drop ctx->mutex. As per
-			 * perf_event_ctx_lock() we already have a reference on
-			 * ctx.
-			 *
-			 * This can result in event getting moved to a different
-			 * ctx, but that does not affect the tracepoint state.
-			 */
-			mutex_unlock(&ctx->mutex);
-			ret = ftrace_profile_set_filter(event,
-							event->attr.config,
-							filter_str);
-			mutex_lock(&ctx->mutex);
-		}
-	} else
-#endif
-	if (has_addr_filter(event))
-		ret = perf_event_set_addr_filter(event, filter_str);
-
-	kfree(filter_str);
-	return ret;
+	return 0;
 }
 
 /*

-- 
2.53.0


