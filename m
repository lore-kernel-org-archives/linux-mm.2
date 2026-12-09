Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4A901606A685
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 14:54:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vr7pgiDC
Received: by kanga.kvack.org (Postfix)
	id E4C576B05C9; Wed,  9 Dec 2026 09:53:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DFC476B05CA; Wed,  9 Dec 2026 09:53:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C9E956B05CB; Wed,  9 Dec 2026 09:53:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 8EF0A6B05C9
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:53:45 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 7BD9E1C3B7D
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:53:44 +0000 (UTC)
X-FDA: 85524738768.08.C5017C5
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id B7167180011
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:53:42 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Vr7pgiDC;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796828022;
	b=MptcbPyoJSESgc60fpuOVhTj2Tku6in+nRh8ADB91nlZbqf5G5yBdMb3SmSbd3FDXXiOD6
	QD/LAc6g4Aig6HuSzwxyb4K183zWFIjOcuW95K6XoB4JqmRWpQ3k0ZIT6Zp0COAItk3GwQ
	+W8SG/iPLZrQoRDas/zfJhAxYCOrvZA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796828022;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JYHJjZi8LIN+3Escolfnnx90Z71tmb5NMTEX4gQEuL4=;
	b=Wrj1ucS+1UDRQCgNsZ1IcVn6fCYowaF/b06omj0pUAwkMNfYZ3+Bg9OEQrBbL+Lr5tAMpC
	M16vc6agGuBFsZpuoPLR2i8E6wUiS/0erriPg7HyMIOnOLgVgKTanDGyTZbFvrXpci6vai
	B+yCzt9nOHptAfbT8/H1wns4tKe7YYk=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Vr7pgiDC;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5D9AB62517;
	Wed,  9 Dec 2026 14:53:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 379661F00A1F;
	Wed,  9 Dec 2026 14:53:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796828022;
	bh=JYHJjZi8LIN+3Escolfnnx90Z71tmb5NMTEX4gQEuL4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Vr7pgiDCr8GZ/JBfr4KSdwNgop2yH22DMfkkM3Ba7afNeBx80EvYyE4xZEiqC/+pw
	 rPZeJWow3OFInw4QInaAXxQmP4PJJ7Y3Hwpk46PypywaEEruPHX94D1SC5I/qZ8X8h
	 t27jkkivEzNw6WCHRSNbIDw35PgyFcNgpKMOlARIL5dgNmiy0HxRDjki0/Lc71o2pF
	 WQHr4fFdCscBEWECZ7H/bGOHSbbSchQb3RohdZFWHQSokWG/SYpKvIrOyXhzZYRW8c
	 34xobNMwqM3wUIuqnAmw/SLD7qEo0rYWTmr3lS+3brxoEc2kGjaKzwknJuPxr2zgVZ
	 BC1QUGUdT9Yyw==
From: Christian Brauner <brauner@kernel.org>
Date: Wed, 09 Dec 2026 15:51:57 +0100
Subject: [PATCH RFC v3 14/26] exec: drop exec_update_lock after the
 credentials are committed
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-work-exec-update_lock-v3-14-c581732d7247@kernel.org>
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
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=6549; i=brauner@kernel.org;
 h=from:subject:message-id; bh=9UPzqSZBzYgcY7kuDXa6Rz3+nYOZQzbCpIikLr3pOZY=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGWspbtywRbLfT1sAiXFkg1aRaklgGHESyDhbz
 HnQXO3nXZuJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxlrKQAKCRCOsFbVPuyx
 LXr7EADEunBaberNgJXXgLc6ABZIvEJsm/59JaSEMtRJ0D4xnjbHkZC1ZSd368auOHjKaNPo3Ye
 VEFgS6N9EF4xKo0t95Y705LqvDwxTRha7yex3SaQgS2lA/euVS6jhKXC0YRh80XNrxWyWpJtJR3
 GstGu16I3FIlzXysJOWy3Tbmzrqd9Yb1szAM/D3e8WLTYpshRRXQm8yk0CnYUFz4pb7Hpx88XjB
 7lAFPahcojF6CQWNwq2MuBzsq7+1HOEAdDqQaTCUrpSRFlTXjIPjXD4DlkeLW2AIU2x+wEktOeQ
 gYP/z3DAtOzVVd7/XAwVOsRSLyh+p43xWD0pX4ow+JClLQc5ZstQouymGCuWFocsObU9KbOyS31
 kuSRpMhoP6NMGPXp26ezD8ocExJsuZTwgmmJVNReUtVqVis1TC6ufNah9M5AlWJX3TQEvNysIIs
 aMt4AvtPX4yxuTFnk0yZyskrYetgFJX5zNMIUU5lDbxlCPCdIdgMXq+5zT5oC3jIgG5wGBnm0rI
 1jcNyPsHysddFdaNcuVptStoJVxZ1Y2NctN35LnkZv333ypfCn76F56TSyKAn4GyK6bdAJwDscC
 /6jhirI9UpuQVzdLAQXoZ2w/PLnSj6io4px4VghZX6nosVIicOCFdFke3OUXZMTMDkNv1Jx3MYA
 E8xCN5iwecvvBlQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspamd-Queue-Id: B7167180011
X-Stat-Signature: 7c8qb9cywtan6g87wzo918k969ep87of
X-Rspam-User:
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796828022-340728
X-HE-Meta: U2FsdGVkX1+Hmln66++NjRrkDyl4ARLZb9OOqNxsSJIh3XRkKDRh/SpvHj+a0QbUrPJvSQodYjckcuUKyl2BQv0i7UXvE8rO21WgVPKXLlveSv6Io3TAlgreR/oJVzgHBz1HKHeots444/OI8AV5VZIXwJ+FoFd2VimDgMAYB79zJNsx4pO/nH+oGiPHzkTPnzwYWVC7atoMD+yt1vPxs3vozLwtQb8bMK5heN/aCApITjbEyj7lWi+eGmpBT8f8xMiiDx2YTIbIsQBOTq71XsWqR3FLwyEmXv1lZ1xcDuSbn7JqCyW5c7cHoWF4aFJIprgbO5RrE+GWVpHqhGA7VnT1/xvpA1uRl6kGZuzh6ICDPGVfkLx5FlBV0t0Upo9D7v18DlkAqLLIDEp7ngp0RJoXbHpRzr7qdqBKWHyd+Sf60dXYYlQYu+X84n0TQCQ56fl5bvl1YSbN9LcKVij7NwJScL1KnuaLbdz7+advS1Ckavj1H+EieAi2Egn94pX1orR3UCqr2wyYpOcJbtDtiIUyYH8P5Cgsq76sVcfdaGj/TGaZbnvnbB666NsYcvJz0EMja+KDtWaqcvr4rjaKqkIeKPHMdarwkf5mX5XeUmBXEY1GCRHQcvk8t+3Uv4I4UlOq4TOEUesRPraHfhx4LHn4siqkxRD8KBaJPlMxCC5UCkyUIE0nhsPuSb+34qhqHlvcuJa/1HYZ1v5NFlz1Irk04E44Kh2/+axFNdC3jJnXIgZB+ockiGgOutlgyaL+VPHnWp//xffNzDcIECxWJeojhSs+U8SGc7lBSLayl0E9okj+InBBjCRsA6l6Xbra1mkVJfi7F6VALCCtbYXP/s+P1CHLUeifWUmE5xAFgEhMJNNmiSKdG8fJqiNF1WeAGASryDNSqGNaJ1qNLzC35V2sPyy/8KNX+mb5UGWiXKt5P+DwwGbnnavoBTSB/WLcz8pl8Y0haXM9NlbDXNo
 uWe+UIOv
 XFdVrkLNrazhHnqT5hYftZZN7QT6Q4PMoslhwJqmzV0HeVDLR1fzxW4r2wKSlHsMaXKhvGIcBkKf/myR6wj3v554nsFyIvwAhCXBpqbQKj/LAz8IdJBLEaOqY4Mo2mo/f9hWHzAEF0hOWQ5z6rTl5U47SlA82WtJk9s7HamgE6bdwIyHW1lp06p4+luvvdtSZL0Z0W90mn0l6OxkuYjdOnUQNEG/3RWEW+cLgSIGWwLBp+SoxxeSJMIOF2l2yczjfhPWteT0wI1LqkZF6nXc3YsMYQBGaTWxSlAb+PBMsRII+R4aK9M3en75rjYL21IBt663jtS/GPWx5WqJaEgAOhIzET4wdsqLYox3heIUiQvu1buSy6vwoJNlSZuDk0fYiSK/c4oZfC6xpfQoEneXaH9oMhDcsJU0VgnHDr+/qcDRZP6hy58FXv1Qa4HRueyqpqtyRSIOM0KNyhY5/2EGSQEApTHGBKP1RORODgU07wlDBRqAMjnNNQwY23Ld9I8g5q7+Zh1kMCJc136y0g3V13/5c5cYb4ZVeKqCN
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

exec_update_lock makes sure that nobody who takes it can see the new mm
together with the old credentials. It is taken in exec_mmap() and
currently held until setup_new_exec().

When it was added in commit eea9673250db ("exec: Add exec_update_mutex
to replace cred_guard_mutex") it was dropped at the end of
install_exec_creds(), right after the new credentials were committed and
the LSMs had been told about it. Back then the personality and the mmap
layout were set up before the credentials were committed. They only
ended up between commit_creds() and the unlock when commit df9e4d2c4a53
("exec: Move most of setup_new_exec into flush_old_exec") moved the
credential commit into flush_old_exec() and left the unlock in
setup_new_exec().

Once the mm, the exec state and the credentials are switched and
perf_event_exit_task() has run every reader is checked against the new
credentials. But we still do a bunch of work with exec_update_lock held:

- security_bprm_committed_creds() which is a sleepable hook for bpf lsm
  programs

- installing the execfd which may have to grow the file descriptor table

- the binfmt setting the personality

- arch_pick_mmap_layout() and arch_setup_new_exec()

So drop it right after perf_event_exit_task(). The LSM hooks don't move
relative to commit_creds() and cred_guard_mutex is still held until
setup_new_exec() so nothing changes for ptrace.

Note that a reader can now get at the new mm before the binfmt has set
the personality and setup_new_exec() has set mm->task_size. Until then
a read of /proc/<pid>/pagemap returns nothing and on x86
/proc/<pid>/maps doesn't show [vsyscall]. The mm is still being set up
at that point either way as the binary is only mapped afterwards.

While at it, fix the comments that still point to setup_new_exec(). It's
begin_new_exec() that commits the new credentials, changes whether the
task is dumpable and calls perf_event_exit_task().

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/exec.c            | 39 ++++++++++++++++++++++++---------------
 kernel/events/core.c |  2 +-
 2 files changed, 25 insertions(+), 16 deletions(-)

diff --git a/fs/exec.c b/fs/exec.c
index 767ba093f649..4c8cc99f9097 100644
--- a/fs/exec.c
+++ b/fs/exec.c
@@ -837,8 +837,10 @@ EXPORT_SYMBOL(read_code);
 /*
  * Maps the mm_struct mm into the current task struct.
  * On success, this function returns with exec_update_lock
- * held for writing. The replaced address space is stashed in
- * bprm->old_mm for setup_new_exec() to release outside the lock.
+ * held for writing. begin_new_exec() drops it once the new
+ * credentials are committed. The replaced address space is
+ * stashed in bprm->old_mm for setup_new_exec() to release
+ * outside the exec locks.
  */
 static int exec_mmap(struct linux_binprm *bprm,
 		     struct task_exec_state *new_state)
@@ -1193,8 +1195,8 @@ int begin_new_exec(struct linux_binprm * bprm)
 
 	/*
 	 * We have to apply CLOEXEC before we change whether the process is
-	 * dumpable (in setup_new_exec) to avoid a race with a process in userspace
-	 * trying to access the should-be-closed file descriptors of a process
+	 * dumpable to avoid a race with a process in userspace trying to
+	 * access the should-be-closed file descriptors of a process
 	 * undergoing exec(2).
 	 *
 	 * This can block on filesystem ->flush() and ->release() handlers,
@@ -1272,7 +1274,7 @@ int begin_new_exec(struct linux_binprm * bprm)
 
 	retval = exec_task_namespaces();
 	if (retval)
-		goto out_unlock;
+		goto out_unlock_exec_update;
 
 	me->flags &= ~(PF_RANDOMIZE | PF_FORKNOEXEC |
 					PF_NOFREEZE | PF_NO_SETAFFINITY);
@@ -1322,7 +1324,7 @@ int begin_new_exec(struct linux_binprm * bprm)
 
 	retval = set_cred_ucounts(bprm->cred);
 	if (retval < 0)
-		goto out_unlock;
+		goto out_unlock_exec_update;
 
 	/*
 	 * install the new credentials for this executable
@@ -1340,6 +1342,10 @@ int begin_new_exec(struct linux_binprm * bprm)
 	 */
 	if (task_exec_state_get_dumpable(me) != TASK_DUMPABLE_OWNER)
 		perf_event_exit_task(me);
+
+	/* The mm, exec state and creds are switched. Let readers back in. */
+	up_write(&me->signal->exec_update_lock);
+
 	/*
 	 * cred_guard_mutex must be held at least to this point to prevent
 	 * ptrace_attach() from altering our determination of the task's
@@ -1358,17 +1364,20 @@ int begin_new_exec(struct linux_binprm * bprm)
 		if (retval < 0) {
 			/* The reference was not consumed. */
 			fput(executable);
-			goto out_unlock;
+			goto out_unlock_cred_guard;
 		}
 		bprm->execfd = retval;
 	}
 	return 0;
 
-out_unlock:
-	up_write(&me->signal->exec_update_lock);
-	if (!bprm->cred)
-		mutex_unlock(&me->signal->cred_guard_mutex);
+out_unlock_cred_guard:
+	/* free_bprm() only unlocks cred_guard_mutex if bprm->cred is set. */
+	mutex_unlock(&me->signal->cred_guard_mutex);
+	return retval;
 
+out_unlock_exec_update:
+	/* bprm->cred is still set so free_bprm() unlocks cred_guard_mutex. */
+	up_write(&me->signal->exec_update_lock);
 out:
 	return retval;
 }
@@ -1410,7 +1419,6 @@ void setup_new_exec(struct linux_binprm * bprm)
 	 * some architectures like powerpc
 	 */
 	me->mm->task_size = TASK_SIZE;
-	up_write(&me->signal->exec_update_lock);
 	mutex_unlock(&me->signal->cred_guard_mutex);
 
 	/* The exec locks are dropped: release the old address space now. */
@@ -1433,9 +1441,10 @@ EXPORT_SYMBOL(finalize_exec);
 
 /*
  * Prepare credentials and lock ->cred_guard_mutex.
- * setup_new_exec() commits the new creds and drops the lock.
- * Or, if exec fails before, free_bprm() should release ->cred
- * and unlock.
+ * begin_new_exec() commits the new creds and setup_new_exec()
+ * drops the lock. If exec fails before the creds are committed
+ * free_bprm() releases ->cred and unlocks. If it fails after
+ * that begin_new_exec() unlocks.
  */
 static int prepare_bprm_creds(struct linux_binprm *bprm)
 {
diff --git a/kernel/events/core.c b/kernel/events/core.c
index e98c32a96f8d..aebcb5be199b 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -14918,7 +14918,7 @@ static void perf_event_exit_task_context(struct task_struct *task, bool exit)
  * When a task exits, feed back event values to parent events.
  *
  * Can be called with exec_update_lock held when called from
- * setup_new_exec().
+ * begin_new_exec().
  */
 void perf_event_exit_task(struct task_struct *task)
 {

-- 
2.53.0


