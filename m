Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B662F606A31C
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 20:58:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HiPJTHJ8
Received: by kanga.kvack.org (Postfix)
	id 754946B05B5; Mon,  7 Dec 2026 15:58:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7054D6B05B7; Mon,  7 Dec 2026 15:58:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5A5FF6B05B8; Mon,  7 Dec 2026 15:58:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 230176B05B5
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:58:38 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 6376CA0A93
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:58:33 +0000 (UTC)
X-FDA: 85518400506.15.73423B5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id 8F3E82000A
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:58:31 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HiPJTHJ8;
	spf=pass (imf31.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796677111;
	b=wU18QxB0GWKyD3ws0Q91ZTDI9tvbZhek4abhBXgGqt1yVcvkX6N4XOA1ovddWFvXxrD7eu
	8397gZvGDutHBANNwLamSf2I79nNQpQDlkO3F1B4i5Uw37BmdN5eYcMWssgfge6n8xkwnf
	TMI90ZKq9dAokpJcc7sLTmp3rLcTCuo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796677111;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3iY+VZ4BUO+Bu8JCgmv+toUSV8d/7DClWXClzdo60tw=;
	b=vdqGj/48AWeRwTXzPvay1DO/4lunwlyK/kkX4Hx4PKNmNw9J6tPTGqP61N2wVlQa41hp26
	RaVkGHCeIEY3zbUBCdZZOy5IsVuaiYpOMRRkOImjyynRXbx9YitiSDobAXxyuSSqtpCptR
	BginSL8BtuMEinQlG87ek2m+27oGW3w=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HiPJTHJ8;
	spf=pass (imf31.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D68A74537F;
	Mon,  7 Dec 2026 20:58:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 783441F00936;
	Mon,  7 Dec 2026 20:58:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677110;
	bh=3iY+VZ4BUO+Bu8JCgmv+toUSV8d/7DClWXClzdo60tw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=HiPJTHJ8jZ4IXGiZnIEK+0dy0hy/FvWIMPAnUbIJGyW4HuHLHrSup5TOiU1OcRvs1
	 x9O+EpOXsZQL0va3as3RlBEXYoW2QzvPPOJjnpaqZogex/0LnB7tEnZ2az0LlqAQKG
	 DLVFX7EibjIwDLxMYZrVHkj4I8PCcZ2f3iI7RYr+zolBMJTkGV3n28kXQ/NqMSZrhl
	 hPxozMNWar8rBVezxyZLyFv7gaQGKLSwvXniS0M83Kzpe7QcRd9YIhUiLzjeboyyC/
	 uAnenNZXf6KQfg63BnImc53Zi52ENTQgol6Y/pj1IpnaJeksRxE7eh3rr9/oO6ZXwH
	 h7rRS+o0J+lUA==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 07 Dec 2026 21:57:09 +0100
Subject: [PATCH RFC v2 04/21] perf: look up address filter files without
 ctx->mutex held
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-work-exec-update_lock-v2-4-74de97910ece@kernel.org>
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
 "Christian Brauner (Amutable)" <brauner@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=13383; i=brauner@kernel.org;
 h=from:subject:message-id; bh=xP2XUqMYU5X2TFhUdKzvif4AXNvYUKgJKc3BHrC8cUE=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFx3BnS+kCdsLzCwPb429Q16Sj5wFL9SWg0xWS
 tpT5Fjem8+JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxcdwQAKCRCOsFbVPuyx
 LbmuD/wPIsKalLjVBYQOOZbVh5kTO9TA9OA/rsO3v2jYKfJabeMdfr+bZ6wfx8epPO0aIgOY/q/
 I07NWjt96oSjHMmNsi+OM2yfqv7A+1PQ0ocwLgh3ym+Qq6CNxqm/qTKrbfOalC5S1kTD4mkBl/w
 hd8mu9KSrvh1n3ozo0LrOjUX0S/SjG2TM8yOPHYKyqB8ZuPJEQ5LuCH+LfmyA+sCgV7J0hIDe0c
 BZERBtWKl4DF+3H5UGKKz1XnIECjMpDbfE/ne1enP2oe2vFG5Yf6D20pWM8NOVouTVBoU2roP/m
 SxvFqCTEu5RRVHA7PC6g5rpr5MjjkHWQLA6m3BTx0KL7PTBikAlbyplbD91fpxpDv2fm2Rv9FVN
 L/cJQZlnmEUjFk8P6BE1lQ5BszjswanulxA6OxIWFB5W6cuXDWWaQitrpOJnjaIVnypQKlA2vEJ
 5a8ItuF4k073hREkP5LUqYmFLJTUfxgZlCsXJEyvX1mcvjj0JKvagbjt1IS2T3HDZ+30k2CPcaS
 yW+7NjpQSTrQTMhPbNkqcVbsUzA527xUHR0Dh2C4RYEd4uVANOHI5CipakYgA6sKuSOy56fTCM4
 cNnkuSCrREv+CTB1Im/gplD3w/mZzKVXlpk4s99kCgzvLiv8cz9VWafVG70DYGp//DxlH6IyVlN
 /xK91x/ngJOdV4Q==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 8F3E82000A
X-Rspam-User:
X-Stat-Signature: d5ncwnw5eyyq6mwyir9hbcdd6m89oiwd
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796677111-190946
X-HE-Meta: U2FsdGVkX18yxhbFLX9A+0nQvnastjs+8zQiXsc255LM6mP63SD6LVTetuw50JDP5PpkB5FVKTHr8efnr/ScrOHm+e3lY9576T07ECIEWQRkNZsngTYGg5hXc9r5LiUCX67F280mKX+CWm9Gd+okTCW6jbKdwLVlh6v0BLZ9ehGqS9xrUdH8t+Kpt3khjiNdxOHyJRQTY3sIMvaxlc7Tyo0alPkRgvI7Q6DczQyjkVgMiiws6va+93N4VQYw/uOK0amFvmjoA4g0LaonWW9J6aMB+GsRuLjc6llPDFluo0AhB9gq6GHUHTrTk0bRDIldwjwZzPO3FP8ZBcOsaY9w0mq/IxmXqFokFF8M8U3Y0FqCpgKkcny7VJsrU16HL17ng1CnJM0XxdK4PFkEh0yzWUbiRak1DmqZ5FMafoAreugKEA5syyhZ/OeQ2dg3dXPuM+8Ig4pGCdzwYEHIDU7f3XXHZNGYIBfF04d1XKXqFs3xjC9SiH30+CAf4k5s3waco/nmQQwD1xorFnJFV2eFaRWpdHOFqNiUkVU47sqaCKPQZFMeOSw23a8Dy5Qsn68LLk/RfE+L5Oejz7NPgnMikQTSM2otEUxPZFBUiL2jFj8kdAY5cWXVgHcvk53/xZn3ePSanO5NUQ6xLI68brxzmwm9PYbxTjp/YEk1b6Ab7v2qs8QGzZKMzGVYRpjHrL/e+CsyOXJjNaYN4SVY/maqj8D/0tJEWpQmJtrpepgwyz14/lKhGNy7Xbbk2C5GhWGeOsTPInkn3MQ9nVeKQ0uqjUvq73A4TIoom4/87x/MVeYczWQ8nJWeDwAoVYgj93hC2mIB/N9NLKK0TT7dU1uX4G1uDNQJH31f/LZppC46Bp0MajaUhYz89AuaBTkeFaZ21bcTVU7rCLeCkg29ogmb+Z05vuPyUZT/7HxMvlVY6L2o8fsDGssEN8JhNquPc8bJQFvD5F7UZQtYHA6Jc2F
 LEaneJCO
 x2kzjmEf59GxyQN6yzNq+HDR7359h/c8MUQcAAAWNQCRnhi6YzrRSegN2wNMHg6UgtNpn0h1S9WzQT5cHQKpDrBqeV5RHX7bMi9IUohv/CUZXDX+sTlEy9cUxgt6zjPijs5Sni96AQUWVztPaRNpCloRUtPs0nf2446h1jB9cGO7oQEGu+o2XSbojzFMsC/aelqGHAp1+23Ixx6aPKD+s10DKjFolv33wXa5QP619tUK0/4fei+b3YPba2tGhNtdEy9mtRvQdnd8eJzsOvaf4K+nKX4WD4igc+FqLREBO7fUDqS25GZ6mH7ct13FuohHLqhrJF0LiZnJlSHOaNjqrTFBhXSYW9ccg0OGifkd6CRO0N02Uh/2QU0vqseofwhEVJi3kMCdmdFRq4VkLb24m6OpcjlIzetv4Fw/Pb5SR4wMrPm9bOtOe5wRiLfMYd2/P/zz4xPqLhiVPaxEwCrQijxuvpQiDpchqJCSBJPRKCBT7gOQx9WIve43NBDo6b+qCoS/dRDIqyXR02bSeVU0OZN6mPd1oyThz+DwSePhwuR4TVbAtQVi7pE5QClJSLlygAcioAJtFKwjuaM13w/rpSdZflN6rIQYmiA6fs+crZ4ryfWY=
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

I fixed four things in Peter's diff:

- perf_event_set_filter() checks has_addr_filter() again before it
  calls ->addr_filters_validate(). Only intel_pt and coresight have that
  method so every other event ended up calling a NULL pointer.

- perf_addr_filters_splice() uses list_splice_init(). perf_ioctl() frees
  what is left on its list after the ioctl and with list_splice() that
  was the filters that had just been installed.

- perf_event_is_tracing() is only declared with CONFIG_EVENT_TRACING.

- perf_ioctl() reads event->attach_state with READ_ONCE().
  perf_event_itrace_started() updates it without ctx->mutex.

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
 kernel/events/core.c | 150 ++++++++++++++++++++++++++-------------------------
 1 file changed, 76 insertions(+), 74 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 45b160eef6f6..68574a7ac68f 100644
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
@@ -6773,10 +6794,38 @@ static long perf_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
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
 
@@ -12008,9 +12057,8 @@ void perf_bp_event(struct perf_event *bp, void *data)
  * Allocate a new address filter
  */
 static struct perf_addr_filter *
-perf_addr_filter_new(struct perf_event *event, struct list_head *filters)
+perf_addr_filter_new(int node, struct list_head *filters)
 {
-	int node = cpu_to_node(event->cpu == -1 ? 0 : event->cpu);
 	struct perf_addr_filter *filter;
 
 	filter = kzalloc_node(sizeof(*filter), GFP_KERNEL, node);
@@ -12053,8 +12101,17 @@ static void perf_addr_filters_splice(struct perf_event *event,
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
 
@@ -12204,7 +12261,7 @@ static const match_table_t if_tokens = {
  * Address filter string parser
  */
 static int
-perf_event_parse_addr_filter(struct perf_event *event, char *fstr,
+perf_event_parse_addr_filter(int event_node, bool event_task, char *fstr,
 			     struct list_head *filters)
 {
 	struct perf_addr_filter *filter = NULL;
@@ -12231,7 +12288,7 @@ perf_event_parse_addr_filter(struct perf_event *event, char *fstr,
 
 		/* filter definition begins */
 		if (state == IF_STATE_ACTION) {
-			filter = perf_addr_filter_new(event, filters);
+			filter = perf_addr_filter_new(event_node, filters);
 			if (!filter)
 				goto fail;
 		}
@@ -12317,7 +12374,7 @@ perf_event_parse_addr_filter(struct perf_event *event, char *fstr,
 				 * different processes.
 				 */
 				ret = -EOPNOTSUPP;
-				if (!event->ctx->task)
+				if (!event_task)
 					goto fail;
 
 				/* look up the path and grab its inode */
@@ -12328,11 +12385,8 @@ perf_event_parse_addr_filter(struct perf_event *event, char *fstr,
 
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
@@ -12361,9 +12415,8 @@ perf_event_parse_addr_filter(struct perf_event *event, char *fstr,
 }
 
 static int
-perf_event_set_addr_filter(struct perf_event *event, char *filter_str)
+perf_event_set_filter(struct perf_event *event, struct list_head *filters)
 {
-	LIST_HEAD(filters);
 	int ret;
 
 	/*
@@ -12375,71 +12428,20 @@ perf_event_set_addr_filter(struct perf_event *event, char *filter_str)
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


