Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E269760A262C
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 00:28:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=qC1p3M8x
Received: by kanga.kvack.org (Postfix)
	id 9F8E06B0603; Tue,  1 Dec 2026 19:28:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9A9206B0607; Tue,  1 Dec 2026 19:28:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8BF9B6B060A; Tue,  1 Dec 2026 19:28:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 5D1326B0603
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:28:09 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 3911CA0153
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 00:28:08 +0000 (UTC)
X-FDA: 85497155856.14.2463102
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	by imf26.hostedemail.com (Postfix) with ESMTP id 952A5140003
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 00:28:06 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=efficios.com header.s=smtpout1 header.b=qC1p3M8x;
	dmarc=pass (policy=none) header.from=efficios.com;
	spf=pass (imf26.hostedemail.com: domain of mathieu.desnoyers@efficios.com designates 158.69.130.18 as permitted sender) smtp.mailfrom=mathieu.desnoyers@efficios.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796171286;
	b=hjXisi+Y17Vq07DZDtbWCLMRrsO/gtS28aHfhuB8mp9UDK0wVudV4gFTQguni0AeKw2nlW
	1Gbxv+k8cMcBWaJWAtfgQo7ZRx3hX9oKvhx5FBXkj7op3qx/nhED6l/4K7mVOSNeWzSy9e
	nnz52W7i6U/bULUGbK96nJZaYHtBhDk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796171286;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=aOJJxRNrH7OOJkC5NvHS9Nme/wtPZzsydxwUONV8Bqk=;
	b=wbC1V3u4nm6QgjfBDjglcPZg4vPM7ixnVPHd5dmcrusTLbqaZI3ylzIAEYkh+tJdtpBWNs
	IT5ShIn7Z4gBvVCVEE44pNauTj8yKwDFwSrrXhQQ6g/1H/nihSE7huM8bwJqUR1ieek6XX
	8B8oHRZh+TzYfh+D9/+l+NWqkQBMYyU=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=efficios.com header.s=smtpout1 header.b=qC1p3M8x;
	dmarc=pass (policy=none) header.from=efficios.com;
	spf=pass (imf26.hostedemail.com: domain of mathieu.desnoyers@efficios.com designates 158.69.130.18 as permitted sender) smtp.mailfrom=mathieu.desnoyers@efficios.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1796171285;
	bh=aOJJxRNrH7OOJkC5NvHS9Nme/wtPZzsydxwUONV8Bqk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=qC1p3M8xp1F9Gt8E93kTjRW59YZPemOkg4SMc/EmbhsxhhKFlTOwXSHS1cw3atksQ
	 xm/Z81yPErI2YqWUVJlAfWk9hhbESaW/sU8oH2eyGamIOvrgYT+2vEv8U+UxjzZyEa
	 yAJOxZVGftWI82MRmF1jE5gFoUB4hQdCFIVaiyixopDY628f48tuBx2GQoJSEI2nKA
	 7atFXnHW17qbmCXK8gpkwa2S9owZ9EiyyDsOm4QJcgcgLotP/qtWyll+y6OOrNvnE0
	 UF202hIU7YQSGyvLmmP+pa0fhFYoHsTalHqRwyl/pOLoRZyyLFdm2tOz/BfGy8V+vf
	 h5BOkdCrv8DjA==
Received: from thinkos.internal.efficios.com (unknown [IPv6:2606:6d00:100:4000:cacb:9855:de1f:ded2])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jfJWT4k9PzYgy;
	Tue, 01 Dec 2026 19:28:05 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: tglx@kernel.org,
	peterz@infradead.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	mingo@redhat.com,
	juri.lelli@redhat.com,
	vincent.guittot@linaro.org,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	paulmck@kernel.org,
	boqun@kernel.org,
	shuah@kernel.org,
	kees@kernel.org,
	viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	oleg@redhat.com,
	bestswngs@gmail.com,
	xmei5@asu.edu,
	xujiakai24@mails.ucas.ac.cn,
	linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	kmehltretter@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH v2 01/13] sched/mmcid: Move the execve() hooks into exec_mmap()
Date: Tue,  1 Dec 2026 19:27:49 -0500
Message-ID: <be70a178db85ef74c1c8366e235ed43ecfeac546.1796169827.git.mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796169827.git.mathieu.desnoyers@efficios.com>
References: <cover.1796169827.git.mathieu.desnoyers@efficios.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: eghmodtw9m3oegnenrxynfzzbprmd9p1
X-Rspam-User:
X-Rspamd-Queue-Id: 952A5140003
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796171286-203988
X-HE-Meta: U2FsdGVkX18CyToKFDEn+GDoBbXINyhrsfiI/D8iibk77MzbTAVKE8nu1QNdHwSxulti+1bqaF3q3wktyGVCIQBU9o21LEZ9DNucRUDAPCGCLe9FBHL3ek34QbW6MSFgbnU9oygZgqcE9jDwWI4zHot3mCoxQ+wobFokbEbmA1F1u9WExkwhVX/Jw+MhqAULhzvPTEYzqLzD9BRvDgqdwKPe08rssxBhStqzQq0A+IBQxVhwTNBEitciKyLH4amU50qdeH78oFGMTrb97APB4sH586kLfVZFQKU87lj8CW1K+5bN5RZVFvT7mnSsLQMasR6Vc6HV4ZsyeQO88QQoHMJJ9khycH93lSNvn6CZBsqtDVEUD9P2AmyecU70KNEhN4GluhVbuxeJoreif7Nm2H+myWrDh9QHhfhHmFREFYR2rz5UKBxdGCCU+dyuFLBacnq8wSb1YJJD4tZ2YLL3qxVySXpCBVr8ie5PZOMiq/Sc4ytzwAXIS+fwYxyKQsZYeRcE/0Xb+d9fQOYkek4xeD4VvZ9LswDmpZVFWf2ncVtGb4wkCBZBtZxfjrDcLdUyzCWmvMYZQd66kmuwP/b+lDTv2CkQqF9L4UR7eZtsZOHU25IzF+Cbc9S6l/FJ8EFQo0F8+plIYSF2HEzVloJoF9emme034eO1W3GB1eeis70goP1sY3fnkhJNIr0j9hT/VUjKRC1DxRDPD0+U61uWrEp5ArSWmL/4oTk6iWeyUuNJuaBeMvwHjuqeRN4NkHM6JIXGKw7YP300OlqweAYHc/3BHOOz0PSM7+E6RwWilHvBcbshhZ5bJoZm9gFRAWzP+tN0bowLOwpADfOk1au97TQw8fx7p4kpxRfFfIvE59nWPjhTOK5wUNNK3ecgm8HNZ8hvZr5jAvLsD4HsL38N7tyUG06C/qxXvJt9/lvvWRyjnLWDUISL2+Vk9DNIuEYXxiBZZfriuNTXiSqkONZ
 8/LWiVb0
 mqzcJNBW8bAC227q9OyvwFzFm0vTh78OwvliXTye7/bzLXZCmkeV6euycvI1TBlUB0BVZPCKdUODM6XslUikxMTVz4WPXjOTh0xbN2sQrmCF/fATa5wY/AXYuYQbEaUk7IH0yyWMZuXRlAIKgAX7kqse+JfzAQmZTirhKmcP3HftT5Nx8C6lVYf8GiYwWYrjk/TdSAhTqe6QzX+6eOP/2KSU/fBS/MKUDwk73E3Bb1tzmk/YFAGipjjwba0pAEE7J4RGFdfOzN2mnMk7JpBJTYwUk4zzna+0g1CmOrpfbgrETgM+6G4dBbZC3GgKyGKiP6/wws3zNWkt8f+tLo/F4ecDphMdPlwXwoJVcQrQBXnzDC1yVjhqc87LWX3lGX/snr6Sqo7G7lhpB+Mfb3jOj6vMTTCRj51gAgEvJ2zU234s2EXrZWjDig3Qvhz9RGg5HrFE8FrdVdve4lftCNI/oXwARcZmZgHEkQXPqtxapNWJQ66P29WUq0NtA0q/5cPUkKh9g4aAAikPV25pX2R7DQBErKGyyPIvSFqfqWmvbRGpmDkdpuAjw/hcFw0LLnE6L801YNpyV3gwjNk8vbDd2Isj0Su28OgPAbIsR
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

bprm_execve() makes the task leave the CID management of its mm at the
start of execve(). The task joins again at the end: the new mm on
success, the old one on failure.

sched_mm_cid_fork() handles the join. It is written for a fork() child,
which does not run yet. In per CPU mode the child gets no CID there. It
takes the CID of its CPU when it is scheduled in. When the join
switches the mode, the forking task runs the fixups. These are
mm_cid_fixup_tasks_to_cpus() and mm_cid_fixup_cpus_to_tasks(). A
successful execve() fits this design. The task is the first user of a
new mm, and the first user gets its CID at once.

A failed execve() does not fit. The task rejoins its old mm while it
runs. A failure before de_thread() leaves the other threads alive. The
CPUs can also still own CIDs of the old mm. This has three effects:

1. In per CPU mode, the task returns to user space with no CID. It
   reads an mm_cid of 0x80000000 until its next context switch. A
   program that indexes per-CID data with it would read out of bounds.
   mm_cid_execve_test of this series found it.

2. Per CPU mode can last down to one user. This happens with two or
   three possible CPUs, or when the mm counts one allowed CPU. The mm
   can count one allowed CPU while its task runs on other CPUs.
   mm_update_cpus_allowed() ignores an affinity change while the mm has
   no user, as inside a failed execve(). When that last user leaves,
   sched_mm_cid_exit() frees only the CID of its own CPU. Other CPUs
   keep theirs. The rejoin then takes a new CID, and a CID leaks. Case 2
   of mm_cid_execve_test of this series shows it: a single thread reads
   mm_cid 1. The comment above run_child_widened() in that test has the
   sequence as a diagram. On an earlier tip, a guest with two CPUs
   locked up after such a leak. This was not reproduced on tip
   sched/urgent.

3. The rejoin can switch the mm to per CPU mode. If the other users
   hold every CID, only the fixups can free one. The task runs them
   itself, and it can be preempted before them. A and B are two threads
   on CPUs 0 and 1 of a machine with two possible CPUs. The mm is in
   per task mode. C is the vfork() child of B:

   CPU 0                                CPU 1
   A: execve()
      sched_mm_cid_before_execve(A)
      users 2 -> 1, frees the CID of A
                                        B: vfork()
                                           sched_mm_cid_fork(C)
                                           users 1 -> 2, C takes a CID
                                           B and C hold both CIDs
   A: execve() fails
      sched_mm_cid_after_execve(A)
      sched_mm_cid_fork(A)
      users 2 -> 3, switch to per CPU mode
   A: is preempted before
      mm_cid_fixup_tasks_to_cpus()
   A: is scheduled in again
      mm_cid_schedin(A)
      no CID on A or on CPU 0
      mm_get_cid() loops

   A model in the Spin model checker found this. A reproducer makes a
   SCHED_FIFO task wake every 50us to preempt A. On tip sched/urgent,
   it hung each of four guests with two CPUs. On a fifth guest, the
   QEMU monitor showed a CPU in mm_get_cid() under __schedule().

Fix this by moving both hooks into exec_mmap(). The task leaves the old
mm after mm_exit_exec_release(). By then, de_thread() has killed the
other threads. Another process may still share the old mm: a vfork()
parent, or a task created with CLONE_VM and without CLONE_THREAD. The
leave is then an ordinary exit of one user. The task joins the new mm
once it is installed.

In between, only down_write_killable() and mmap_read_lock_killable()
can fail, and only with a pending SIGKILL. The task then dies. A tracer
cannot cancel a SIGKILL. It could cancel the SIGSEGV which
bprm_execve() forces on other failures past the point of no return. So
a task never rejoins its old mm. The last user no longer needs to free
the CID of its CPU in sched_mm_cid_exit().

Karl Mehltretter found that earlier versions of this change broke under
ptrace and with vfork(). He proposed the placement in exec_mmap().

With this change, mm_cid_execve_test, mm_cid_transition_test and
mm_cid_window_test no longer read 0x80000000 on guests with 2 to 64
CPUs. Case 2 of mm_cid_execve_test no longer leaks a CID. The
SCHED_FIFO reproducer completed 20000 attempts on each of four guests
with two CPUs.

Fixes: 653fda7ae73d ("sched/mmcid: Switch over to the new mechanism")
Suggested-by: Thomas Gleixner <tglx@kernel.org>
Suggested-by: Karl Mehltretter <kmehltretter@gmail.com>
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/all/awyrCYBrJS-CuBE8@gmail.com/
---
 fs/exec.c           | 13 ++++++++++---
 kernel/sched/core.c | 12 ++++++------
 2 files changed, 16 insertions(+), 9 deletions(-)

diff --git a/fs/exec.c b/fs/exec.c
index 8d2b14e1d455..d188f014871d 100644
--- a/fs/exec.c
+++ b/fs/exec.c
@@ -858,6 +858,15 @@ static int exec_mmap(struct linux_binprm *bprm)
 	/* Clean up futexes and release the mm */
 	mm_exit_exec_release(tsk, old_mm);
 
+	/*
+	 * The below lock acquisitions can only fail due to a SIGKILL. In
+	 * that case the task will die and even PTRACE won't be able to
+	 * resurrect it. So this is the safest place to leave MM CID
+	 * management as there is no way that this will go back to user
+	 * space.
+	 */
+	sched_mm_cid_before_execve(current);
+
 	ret = down_write_killable(&tsk->signal->exec_update_lock);
 	if (ret)
 		return ret;
@@ -908,6 +917,7 @@ static int exec_mmap(struct linux_binprm *bprm)
 	} else {
 		mmdrop_lazy_tlb(active_mm);
 	}
+	sched_mm_cid_after_execve(current);
 	futex_exec_done(tsk);
 	return 0;
 }
@@ -1853,7 +1863,6 @@ static int bprm_execve(struct linux_binprm *bprm)
 	 */
 	check_unsafe_exec(bprm);
 	current->in_execve = 1;
-	sched_mm_cid_before_execve(current);
 
 	sched_exec();
 
@@ -1866,7 +1875,6 @@ static int bprm_execve(struct linux_binprm *bprm)
 	if (retval < 0)
 		goto out;
 
-	sched_mm_cid_after_execve(current);
 	rseq_execve(current);
 	/* execve succeeded */
 	current->in_execve = 0;
@@ -1885,7 +1893,6 @@ static int bprm_execve(struct linux_binprm *bprm)
 	if (bprm->point_of_no_return && !fatal_signal_pending(current))
 		force_fatal_sig(SIGSEGV);
 
-	sched_mm_cid_after_execve(current);
 	rseq_force_update();
 	current->in_execve = 0;
 
diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 07ec834d54fd..3ad27670d67f 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -11060,7 +11060,7 @@ static void sched_mm_cid_fork(struct task_struct *t)
 		if (!mm->mm_cid.users) {
 			sched_mm_cid_add_user(t, mm);
 			t->mm_cid.cid = mm_get_cid(mm);
-			/* Required for execve() */
+			/* Required for execve() as the task is running */
 			pcp->cid = t->mm_cid.cid;
 			return;
 		}
@@ -11158,10 +11158,10 @@ void sched_mm_cid_exit(struct task_struct *t)
 		}
 		/* Last user */
 		scoped_guard(raw_spinlock_irq, &mm->mm_cid.lock) {
-			/* Required across execve() */
-			if (t == current)
-				mm_cid_transit_to_task(t, this_cpu_ptr(mm->mm_cid.pcpu));
-			/* Ignore mode change. There is nothing to do. */
+			/*
+			 * Ignore mode change. There is nothing to do as the MM
+			 * is going away in the common case.
+			 */
 			sched_mm_cid_remove_user(t);
 		}
 	}
@@ -11178,7 +11178,7 @@ void sched_mm_cid_exit(struct task_struct *t)
 	cancel_work_sync(&mm->mm_cid.work);
 }
 
-/* Deactivate MM CID allocation across execve() */
+/* Deactivate MM CID allocation across execve() switching the MM */
 void sched_mm_cid_before_execve(struct task_struct *t)
 {
 	sched_mm_cid_exit(t);
-- 
2.47.3


