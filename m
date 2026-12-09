Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C83BA606A68C
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 14:53:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fx5TwX8B
Received: by kanga.kvack.org (Postfix)
	id 39BEC6B05B9; Wed,  9 Dec 2026 09:53:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3258C6B05BB; Wed,  9 Dec 2026 09:53:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1EE106B05BC; Wed,  9 Dec 2026 09:53:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E77C96B05B9
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:53:03 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id E41941C3BD2
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:53:02 +0000 (UTC)
X-FDA: 85524737004.04.9E98A4C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf20.hostedemail.com (Postfix) with ESMTP id 1F5071C0002
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:53:00 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fx5TwX8B;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796827981;
	b=k39tWufuoG11lHHg5REbUuY7LhoE3YCUsw9GsgUqtPNZNLEpkFyaGZ4t+dcx+Qw67KeLOi
	MLDpzKzhNJtd4hZDeLWwVpUN7lwY+Bh/eblJRWxZKVpj6BAlDsuySHx+gc63I5pYjVLwWW
	5DQbm1+0UqbsvmzN0Ir9C74vSe4tTOw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796827981;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=E8ZlNpLNK/uheJ6uwTEofSmK50wHs/m0Kdwa1Hn9iGo=;
	b=u3JarirRobGOPmbcNNdFJbhoAAJ0xXWG9iZrsN7rUU9VgKzP+2Mwe8HW81H34T4VoKwDb+
	rXnWsh3lKGg2WYLyWFtmG4lsc4An2afth9op6C3Ovl1EfPg+aY6Ievod9LS7OcoWzPJ3aM
	EXWPWR80Bx075sPoajACdtdO692g1Uk=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fx5TwX8B;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7177A452B2;
	Wed,  9 Dec 2026 14:53:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21D961F00A21;
	Wed,  9 Dec 2026 14:52:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796827980;
	bh=E8ZlNpLNK/uheJ6uwTEofSmK50wHs/m0Kdwa1Hn9iGo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=fx5TwX8BjyJMcGAnC4e022xvqHz/2K7rUm8xWMNjrGEzKYa0hN5Yt9rqY0XYAxhtc
	 ZS0T7k+m4lTQkUx+bkfUCth3+ZAzLA5Gv6KAxobkfLPLZy8XdcoD0CyrBclAY9AKLW
	 qtvkowbzShTPI2sV8SszPcUYXoWf3rbUdiCuLOj9W4oRNyx8+ZUPBo+aeIAOliS/Ph
	 UoHo5VU+K+yEpcrNjmtvBJnumYuoj85OORmiy6KoRRvN/j475m0zktbouIPSox/+dZ
	 VvjOK1iHAg73w+AkvOp/eBh+oz/i8KPUZGWBt8ysTbICIkPa0WAw6p2YRm1TvW6r05
	 2HDnRybXjETdQ==
From: Christian Brauner <brauner@kernel.org>
Date: Wed, 09 Dec 2026 15:51:45 +0100
Subject: [PATCH RFC v3 02/26] kcmp: look up epoll target without
 exec_update_lock held
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-work-exec-update_lock-v3-2-c581732d7247@kernel.org>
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
 "Christian Brauner (Amutable)" <brauner@kernel.org>, stable@vger.kernel.org, 
 "Serge Hallyn (AMD)" <sergeh@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=6295; i=brauner@kernel.org;
 h=from:subject:message-id; bh=vw0t7TOyy0wuvhEqUk/5ooOZvmB93MW/oJhRzA+odr8=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGWsW34mzPjAw6ytIKoGx5jygXzylWVi7sIttK
 dytFOPdA6qJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxlrFgAKCRCOsFbVPuyx
 LT80D/9XhmZUbg0Nykq3DR2Ccej9hnYA9nuONV3z9ngAi923cmqwHd9rhxqE70BNWtldQpzWHfK
 k+E4x2xxrwjyiee456vTTPAqqlG0KUDft5WfpaeUqjLdIdO82PKPeYPX7T04GqbMqU46uePD3Bh
 m3DZWODJt7ObAunSLWHtadQ5LD23Rt+eJqQdgfThrrT1JY3862WMrNaPfJiALVPY0r4cgakTvyI
 aR1e+u8DOYJm7yAxgjIg9HiOGV6TA3jHJQteVh7o3Y/lqmoA+IZ5XJKvEJfvwTo81DurQ6BhzYk
 DUOHO1QVYfdK2sVqxcVCsxpWp2Mc8qyglR9FkKBHIO62ejgRxcJB22+1sQGKemgAwUZxjJprLdX
 gAn4IBHfo7V9yPHTIoXlTzJR6hYknCN56HstzLKkTlw17pP9QBfoawVUF3DE4OT4DLmmcv+XZ1C
 9ZFygqDWr9qHXd9w+RscF6fYNJJg6yFICE7sqnzTaxB00918H7wpHExfm9UOnICpm2qOnHCib6f
 2EThhhWOVBolOHC3UDgQlj5eO0Q5DcB40L+SfirOIOpXcb2KLdGOND5s5me7kYR0hmSifNIgpCp
 NnS0G01grpQGIjuRSYkLNOtA3pITFo4WJUjQfCBO5hdxKIyZJBj66wvf4EDNqGg8AUnrIHDkZKV
 cz2nLTmu5lX5H3g==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspamd-Queue-Id: 1F5071C0002
X-Stat-Signature: uo3ri1y43peaco1zucmu86ccdpjoya1u
X-Rspam-User:
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796827980-546665
X-HE-Meta: U2FsdGVkX18N2wkkbT/XHPrqdHmThpHSkeC7yqETX3UpUAxLKTBSvTC7leu7QQioCABN0QJY+wsPkmvscIZ/d757ABJjUzbdymMK8jDZ12Ges2oXYjJO3hGfWIut8foodN3hGcU3AT0qEsyMvjUj1YBidFj8+DS/tCO/UFU++diM2wLzvb+p7w4n35sKrZAa9BouKVk4Xd+9h/A8tDhkRVuiaQ+o+0+HoJ/D2Q1jfpsdY1yBwC3HER1VmPRUpG4I8pbHwUew4hZWieHJT4fUWv/YQvWhOECL9K36x9upv02NnPd6nvPn29Met9t8q0eHtE3wYw4E7CaWp6IY50u4ifW1+w2ZB+PT6bgrVBXnbLdgRW0gkrJCdNMYw8ZgCPeDuqxCRhIkQuHtrw9avgExO42cV9I9P/efmxbW2x85nOVnJYqwiXxR2CF3Saj/oh2TnzpVy44Y0RK4qhxAOe9qJWm5Ci3y9AHsSWnc7KfB810cvGCiF6o72+9yMN1fIkJ24j0uI1HFbIRf5O2xJEndJWAixGcl4U2jRc0N0eLMnBW44s6pVzpnf/CY+Y1+VLWpe5U3hQGdPjdwgCCE6IJF7UdgvKws/VmroDKcPogOMUvqWHj4s74XvPNj7//P68lt+QvqQhczAbvqGuBIfbzSkzFxq4UbX8FfmnP6PUxO0RupsVDvqkSiVFdB684Q+IJ9bvNg7DmdO4xcUvLphaNJHl+VEELwo289fCGmb8aRLA3LWzZocUvLvsBoKEeMmvG56mQO7OefStrV5IT0jxjmrtmpz5kn1zw1jXMww37j6pqGE4e+bV1MKJpL1YBdLwFVUDUY1CfBHYCLRpcMZAHvyzZN/DUJDZ6tZ+FvCaI6aYqrqZys+mo97D3IHTweJpflgLZZO6CflxF5hOFzRCGImnNzcehrmsMobHxLaw9MGrXeeKRKcw9s0dc9I4cE2TT8ERG6VcCjHv7c/vpukB9
 wmjU4ZI+
 kDQmD0SjAqYXDo3ceA/tLyzYJK8oDBpnsvXwZFvYXeKL1NU4qDOWsPra7+QqhT2kGeXbRSpVh23mGOsthusv+N1vk4A4GFrA0aUAdcbaFtTTePb7umN5xSq5awEWcRX+oDYBYNe+l8AsB41E2RT+JF/izA0XvIc/c+OTlPnFpdAk1zK5QpKZy5kM0m+tb+wmnq+Z52VS7B++DJBRy3rfau4r5ls3l1HVS1kvJZl3YpepbeWZWEuFhEjTLbo3JrYFwyjliDqOQ4GU++a+izPPnQtyq0Ho/SZxzRlsXsS4oecQlbFA/TjOfr9syWVHebcGn5eu1IOrhcGrXFuaFJuzh2TWvF91pWnY3E4VVKwjMMRefgQ60Ys0lDiUqfrfGImRd2yue9OzY0eTHAYxzvE3xZMO6B8xCVshS2GAZw/I1us6ctHOa8JMkEfFPOMIEBgYMcZfroc0GKepcw4F5ht8BhIEijGz5h5vyZ7vQsRZm4nB0GIMUt2jsPeH9/ubMyTpvuXQsYjYvtKrIotc=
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


