Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1C16E606A32F
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 20:58:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PjkBFoDM
Received: by kanga.kvack.org (Postfix)
	id B73AC6B05B2; Mon,  7 Dec 2026 15:58:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B236D6B05B3; Mon,  7 Dec 2026 15:58:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9EADD6B05B4; Mon,  7 Dec 2026 15:58:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 5DA626B05B2
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:58:27 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 0D5571A09DF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:58:25 +0000 (UTC)
X-FDA: 85518400170.28.2667969
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf08.hostedemail.com (Postfix) with ESMTP id 370CE160006
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:58:23 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PjkBFoDM;
	spf=pass (imf08.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796677103;
	b=jbvCkUvXpzfSfyoJX3wft6uziXakukaIeglpvpromk0bMe0OabTVXEozE4VJkFLWg8Dxd/
	jNPEo4Nm9pC8KPu/7bs8uhwM+ZyY41qiZTuO+BlhTkxlLKjf/u5jwrTySCMs+Q582X03lt
	EycIpmhvNl1ToVOYQreLAF6sU9dXqu8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796677103;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=E8ZlNpLNK/uheJ6uwTEofSmK50wHs/m0Kdwa1Hn9iGo=;
	b=PHY4VODk+Qg1g+slhoyBdcrAIWySN4skE+DF3jEmtFGY1GEinjloDhwgykWpSwutjgY7i7
	saENIfA2wKFler+NFXyMczvLowdcL7Ig36nWoCX5wOWVaCuxxKMDfmRKI+Q4WAoGvCbJw7
	TKoPM0bA/OEZsYvFUUJRkDx3jGQ1zvo=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PjkBFoDM;
	spf=pass (imf08.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id ECED5456DB;
	Mon,  7 Dec 2026 20:58:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 967CF1F00936;
	Mon,  7 Dec 2026 20:58:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677101;
	bh=E8ZlNpLNK/uheJ6uwTEofSmK50wHs/m0Kdwa1Hn9iGo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=PjkBFoDMC4642kw5uuQxk+xzxCIufT0gBaklWIyEife/arjyuHZ8ZJAUaLpy3Kho1
	 qNOTGOR0yCK7uMb3OBUN9nFOqoGNhDJGj8NRxankvO2Jy14t0KruC2ro//x/r0ScrS
	 /tcA4ymOpvQ0h3w0Q3f0OTbvBd2jtKxa7DbSCwMHmlnW4pzzXG9ylihcoHJifJGfPZ
	 0HobyIGezm31e10BwMVW1p1ddOiSNVMC1f6MSHCmJufZnQZQx0mMsCQP4nhdyrdX6n
	 LEGkvkypx8muRa7GPnBSpiw24yOEEHN+Ke3Gk1F0eoSToT/crzLqnxkGi3vzuaw0h5
	 Ows9LDJOXRtaA==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 07 Dec 2026 21:57:07 +0100
Subject: [PATCH RFC v2 02/21] kcmp: look up epoll target without
 exec_update_lock held
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-work-exec-update_lock-v2-2-74de97910ece@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6295; i=brauner@kernel.org;
 h=from:subject:message-id; bh=vw0t7TOyy0wuvhEqUk/5ooOZvmB93MW/oJhRzA+odr8=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFx2+prfB8kDIu8ycQaQZaj+kfJLWH6EcAuiRQ
 u9+GGx8DTWJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxcdvgAKCRCOsFbVPuyx
 LW6zEADSZlC2ZuyTzjy5PC2jubGL6BuJSeMVcokxUrFIQGRuhbuLUGpXfps9QN69Hwjmt6ILcak
 d5NB9tjd3mDj28oRtB28YuNz+qxQa4EcEs6/QAvlJxCdzacE5P6UYRqsay4LvwGrlG8MBFBAMcX
 GQ6+YXtyqDCOYNrrB9+Vrr81fga6GxO06XeGBMgO5CkidoT/x/tm89PwNOYyZ6Zd93bFb75LUSf
 PrZsvXXntdfBDqAw0IGDuNbLas2OJFJZ0pIKGaCce0SNcPtUWd7wirL0DmkfPXl2iOvyT7x4LYQ
 nCKkghpbtsogoO+fvm9zqFW9KI/XlH8gQC/Z1QyX1/0C6nnqqsinOfhGUcvK27+8CTNWje0eP/D
 DCGdovl54msMdGSz42XpYknyW8282DbJJGeDhxFcVB0mLljAcmkDEHQ9elpjhM5NSgaeMnUs7Ml
 mVw8ZmSETFKrKWOMWZkRjC8xA/1spyUMnbtw/eyFhS7BZWBlC6EMI2IFAHjByR0bcyUmrQRj20x
 zB0l1CLVCcf9wf+rcpCmBwLwmvx/s7nkX6Z1UoppUpgxwBHO02QUkJvkF2AFLLd0xOdLDHwAevK
 /0WwzvTr0fJz84BlmRDAOu8w4ikj9L4TAZeZc+npA/24B5LdPLG6la6zZoSyyvnxjuWDMYo7TN2
 oGt62u3E02sdyOg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 370CE160006
X-Stat-Signature: fwbbzgxzy6cftoo4eftrie84y89pyajy
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796677103-103065
X-HE-Meta: U2FsdGVkX19xAz0vFbF86DS+0LHq4ZbzLDFwWDmRz3zhXdoeavuX4PxeaNbVywEIFreqO7DypHNvYyrXUh1lscllC80y9G0Ckmu86r7Yy4p/AdLOw7l2BdXJx85XNFegDSw8tvPuTFfoggm5IkJ+7HXc06l+J0xld+N8mPQuy/o4DCIyzbVX5Vsxk4gb6fq811CYfo4HWFZV3gq+rAVD0eR4l1zMT+eqrkokPMbaZ2yu2qdU+/5qnA+4J1HG9Vi2AvTGs3JHUmjFxuLmeMNNiWvNXMJI6s4brkAFZV4lUHh3aBOkRBtl+MfsgSOnhrkeYqXB5LICcFPON3Qp8+4FwxiN2TXJSKlDhv4YKT2Hl8iyVupXlAUrQ85/1w99DFfuWVFRjwFZbT63vkKCowJVAC2stU5a6GoO2SMLAVHkN4GQPfXqvU0yV2Cdr0Kotu7NDfZOyppjKC+aRDJw98ijxdw19RqHu84nMastWUE9+OckxxQlGgBzeaVXvuh9vVDJJJ/DgTpzpBHad1E0aGweZn+UFZGccT8fOr5H+RxNqxdVLfp4Ju6ay4qaWKPDuzBE++QbiOy2+ZQWoWClr86v3zUjONj5Tf5jsXFNgAQ52fQP1RYf3onVqV5IQLrTZdGfB22j8XbA2rG0Lfu788K4fEiAg2krXyR8XNyCYfxMZcsEnQ5wD3AcbI6JwsSOJSPbz2PkG7MxvrI0bXRWzFuQw/UdmL5XHFST5hm110SMgRBlY9+MKnwpYq8u8q2d2DgcGirKbpDIenCeNGJBqKHXKaO8UIvwvmoPpI2377I/HujMKYYXkOqre912T3RBTUUe1j/tTSLTk4Tde7qN6Xfhs3wb0eBXoawPJmAXRshK7/3CDVRBLGd+j7FZSib5CxyJrn8ZVzXr30vTls/D3HicQ2FPDcMFGpvQiUnz7dYqRgeIHf/gNJdVelm1IRLaFE81UOlOxAVyaayOr4srJUM
 Ya40PsBi
 RK9EcHA8BIaMw9lpUQgFrvkXuDBUncZi7JGzXIPDWe5SwMfQNNSI3NxPCKeteJM2zLebnKVSnsyYEqsKhoFYmhUgP00YWkHmMTwkZr7WcO+efZ/mQ3YDe6iq5Ud3sHbtcWpW3rt1fUwiHwFKDs6JWMr52hOqEPt7ZenBiODm/j7N99EJw4nHM7LXc7kIEeVC6axPr8OfsVp9rn3bM06baZVt0NCRGpt2POMsGZDzbYTUKLSxM2U7Ecc6icuntfangBhDpt0UKNPPOz3msUrN4obnfbZmqv95SK4ZSjqI2HAg5wwLeuDTzzwBmkejBSjob1JoiFBFRJL9/m+jT7mHWNNs4CaBEljcZ6JlOlH4EqEY9hfMtYH5iULpaI9p0XP3pziKQ72gR9hnzLpN3DYiDGoLyW/6aKqNyyXZgBXNNtKF3MpBBtN/XxiyTSSjPd0Ciw5B49uPerIiM5uq4j/Zc8xmhxRxZD9w5HFyUotWJodOGUR8/0SWuEMM9szG5glQbW37CAmapwIgq0v0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

kcmp(KCMP_EPOLL_TFD) holds exec_update_lock and two things both of which
are susceptible to page fault induced, userspace controlled delays:

(1) copies struct kcmp_epoll_slot from userspace

   locks held by kcmp-reader/233:
    #0: (&sig->exec_update_lock){++++}-{4:4}, at: __do_sys_kcmp+0x2ec/0xb10
    #1: (&sig->exec_update_lock/1){.+.+}-{4:4}, at: __do_sys_kcmp+0x210/0xb10

(2) takes the mutex of the epoll file to look up the target file.

   locks held by epoll-waiter/236:
    #0: (&ep->mtx){+.+.}-{4:4}, at: ep_send_events+0x10a/0x9f0
   locks held by kcmp-caller/237:
    #0: (&sig->exec_update_lock){++++}-{4:4}, at: __do_sys_kcmp+0x2ec/0xb10
    #1: (&sig->exec_update_lock/1){.+.+}-{4:4}, at: __do_sys_kcmp+0x210/0xb10
    #2: (&ep->mtx){+.+.}-{4:4}, at: get_epoll_tfile_raw_ptr+0xa5/0x190

In the meantime an exec of either task waits for exec_update_lock past
the point of no return. And everyone else who needs the exec_update_lock
of that task queues up behind the exec. So a read of /proc/<pid>/stat
hangs as well:

  task:exec-task       state:D pid:235
  Call Trace:
   __schedule+0x1691/0x4b00
   schedule+0xe0/0x2e0
   schedule_preempt_disabled+0x11/0x20
   rwsem_down_write_slowpath+0x472/0x1820
   down_write_killable+0x1ba/0x240
   begin_new_exec+0xa4b/0x2df0
   load_elf_binary+0x340/0x4af0
   bprm_execve+0x772/0x1400
   do_execveat_common.isra.0+0x3d9/0x540
   __x64_sys_execve+0x8c/0xc0
   do_syscall_64+0x110/0x600
   entry_SYSCALL_64_after_hwframe+0x77/0x7f

  task:stat-reader     state:D pid:238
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

All it takes is being allowed to kcmp() the two tasks.

Stop that and copy the slot before the locks are taken. With the locks
held only take a reference to the epoll file and look up the target
after they have been dropped. The epoll file is still taken from the
task after the access check and with exec_update_lock held.

Note that the target is now looked up a moment later. So if the task
execs in between and keeps the epoll file the caller may get to compare
a target that only the new image registered. The caller still only gets
at the epoll file while it's allowed to look at the task and all it
learns is how two files compare.

Fixes: 0791e3644e5e ("kcmp: add KCMP_EPOLL_TFD mode to compare epoll target files")
Cc: stable@vger.kernel.org
Reviewed-by: Serge Hallyn (AMD) <sergeh@kernel.org>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 kernel/kcmp.c | 72 +++++++++++++++++++++++++++++++++++++++++------------------
 1 file changed, 50 insertions(+), 22 deletions(-)

diff --git a/kernel/kcmp.c b/kernel/kcmp.c
index 76476aeee067..8102e5825efc 100644
--- a/kernel/kcmp.c
+++ b/kernel/kcmp.c
@@ -94,6 +94,34 @@ static int kcmp_lock(struct rw_semaphore *l1, struct rw_semaphore *l2)
 	return err;
 }
 
+static void kcmp_unlock_tasks(struct task_struct *task1,
+			      struct task_struct *task2)
+{
+	kcmp_unlock(&task1->signal->exec_update_lock,
+		    &task2->signal->exec_update_lock);
+}
+
+static int kcmp_lock_tasks(struct task_struct *task1,
+			   struct task_struct *task2)
+{
+	int ret;
+
+	ret = kcmp_lock(&task1->signal->exec_update_lock,
+			&task2->signal->exec_update_lock);
+	if (ret)
+		return ret;
+
+	/*
+	 * One should have enough rights to inspect task details.
+	 */
+	if (ptrace_may_access(task1, PTRACE_MODE_READ_REALCREDS) &&
+	    ptrace_may_access(task2, PTRACE_MODE_READ_REALCREDS))
+		return 0;
+
+	kcmp_unlock_tasks(task1, task2);
+	return -EPERM;
+}
+
 #ifdef CONFIG_EPOLL
 static int kcmp_epoll_target(struct task_struct *task1,
 			     struct task_struct *task2,
@@ -102,18 +130,26 @@ static int kcmp_epoll_target(struct task_struct *task1,
 {
 	struct file *filp, *filp_epoll, *filp_tgt;
 	struct kcmp_epoll_slot slot;
+	int ret;
 
+	/* This may fault so do it before exec_update_lock is taken. */
 	if (copy_from_user(&slot, uslot, sizeof(slot)))
 		return -EFAULT;
 
-	filp = get_file_raw_ptr(task1, idx1);
-	if (!filp)
-		return -EBADF;
+	ret = kcmp_lock_tasks(task1, task2);
+	if (ret)
+		return ret;
 
-	filp_epoll = fget_task(task2, slot.efd);
+	filp = get_file_raw_ptr(task1, idx1);
+	filp_epoll = filp ? fget_task(task2, slot.efd) : NULL;
+	kcmp_unlock_tasks(task1, task2);
 	if (!filp_epoll)
 		return -EBADF;
 
+	/*
+	 * This takes the epoll mutex which is held across page faults. So
+	 * do it after exec_update_lock has been dropped.
+	 */
 	filp_tgt = get_epoll_tfile_raw_ptr(filp_epoll, slot.tfd, slot.toff);
 	fput(filp_epoll);
 
@@ -153,19 +189,16 @@ SYSCALL_DEFINE5(kcmp, pid_t, pid1, pid_t, pid2, int, type,
 
 	rcu_read_unlock();
 
-	/*
-	 * One should have enough rights to inspect task details.
-	 */
-	ret = kcmp_lock(&task1->signal->exec_update_lock,
-			&task2->signal->exec_update_lock);
-	if (ret)
-		goto err;
-	if (!ptrace_may_access(task1, PTRACE_MODE_READ_REALCREDS) ||
-	    !ptrace_may_access(task2, PTRACE_MODE_READ_REALCREDS)) {
-		ret = -EPERM;
-		goto err_unlock;
+	/* Takes and drops exec_update_lock itself. */
+	if (type == KCMP_EPOLL_TFD) {
+		ret = kcmp_epoll_target(task1, task2, idx1, (void __user *)idx2);
+		goto out;
 	}
 
+	ret = kcmp_lock_tasks(task1, task2);
+	if (ret)
+		goto out;
+
 	switch (type) {
 	case KCMP_FILE: {
 		struct file *filp1, *filp2;
@@ -203,18 +236,13 @@ SYSCALL_DEFINE5(kcmp, pid_t, pid1, pid_t, pid2, int, type,
 		ret = -EOPNOTSUPP;
 #endif
 		break;
-	case KCMP_EPOLL_TFD:
-		ret = kcmp_epoll_target(task1, task2, idx1, (void *)idx2);
-		break;
 	default:
 		ret = -EINVAL;
 		break;
 	}
 
-err_unlock:
-	kcmp_unlock(&task1->signal->exec_update_lock,
-		    &task2->signal->exec_update_lock);
-err:
+	kcmp_unlock_tasks(task1, task2);
+out:
 	put_task_struct(task1);
 	put_task_struct(task2);
 

-- 
2.53.0


