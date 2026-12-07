Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BC429606A689
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 20:59:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W2shOe3U
Received: by kanga.kvack.org (Postfix)
	id D71066B05C6; Mon,  7 Dec 2026 15:59:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D21E46B05C8; Mon,  7 Dec 2026 15:59:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BE8796B05C9; Mon,  7 Dec 2026 15:59:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 61D556B05C6
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:59:17 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 935001409ED
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:59:16 +0000 (UTC)
X-FDA: 85518402312.27.AEE5B37
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf27.hostedemail.com (Postfix) with ESMTP id D400C4000E
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:59:14 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=W2shOe3U;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796677154;
	b=SsSesBC97xtG22lbn6b8dDDkDTzxNTdr0AwYD4OxeTK8sWb+YNwZ8rbNctN5a68QL//Tie
	tAuOrvLpalKdRONyPAcjzRPd6klQHriPRUxnUr7MzPGU2jgoQ0awV8ZdpOTTSpjFKUG+Qm
	950B9X5XSCZNEEuaECX0TdnMQ3TKlQk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796677154;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qUCQhR4lSCcx8zi1yYehZHRnpIaaiSX+Wy8XRxInjTU=;
	b=eoM39dH3ArJOLSb6Zillq3+023R3+gBs9wdHMkMMIr8tBQD75ACqMeHUvIbykAawZMDxXf
	proEqj2DDNeiMhGgKm9QjRfAHtmOF6jFczhMbxZ4YqH32T6NEkkOXGnhn8TPH4xo+1WLx4
	xGbIVXuR3wOohrIt0kDov+21ckC99to=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=W2shOe3U;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7298562489;
	Mon,  7 Dec 2026 20:59:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2D611F0093B;
	Mon,  7 Dec 2026 20:59:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677154;
	bh=qUCQhR4lSCcx8zi1yYehZHRnpIaaiSX+Wy8XRxInjTU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=W2shOe3UtlLkAC3OsQAe8WuI4KWL6CoUTncFWMklLDEIR0UDg3L7AhbCujZwqPzJc
	 xreWnbvvbDxmpeWU1uFFg+kOrHXNdms1WwE4ipPBdS1Y3VtRrVPqIkquCuoWipq72N
	 nCchMamlBzo4pFUolTnrLgHz8I4zew9ohrNNZbC2FrxgHixO6wpJlXrCY/TRdNW2DK
	 R8iixq/dhtMN8gUcu+pl4scG3W5DLviWxmGf4MPFPbh1dXT6Le46fRk5XWWnnNWJoZ
	 xDKvvLSnxiYYeZHWNx4wcXbOLijVyqf1oDX6L0tTtVnbfL/BD+ryQFakZcUCKZc0Ja
	 fIhnUYGXM3UkQ==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 07 Dec 2026 21:57:19 +0100
Subject: [PATCH RFC v2 14/21] exec: drop exec_update_lock after the
 credentials are committed
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-work-exec-update_lock-v2-14-74de97910ece@kernel.org>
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
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=6206; i=brauner@kernel.org;
 h=from:subject:message-id; bh=NEyJ5NrUYEIrbPHawJ4e8ck4WGwHr8M+IF1+GxSnl8w=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFx3RX9GaZ0MJP1rjk4UcXj+hoRodQfTANaef1
 e1PcDp4YEKJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxcd0QAKCRCOsFbVPuyx
 LfPoEADVGM3i7xV9ijlzxuY3VbjyIeBmh81ZrNu5o14pehDQSI3UDmnYnFf0TF2VB/2TmcdtjQ0
 dbu/weikV/A80oj1w1NL7Ms9acBB2u6tuqDAxb2Hsp0OELSZiPwUyXXSesLflfhH8naAeVbNsIx
 5y7AE5ulX7Zj7b+imDSHxuQHtjXRBbppBZ7Kl1+uoZPZrXNkAefOFZxgtDU2gZh3aBZOY2zq2Lp
 INcf13PP/9mRnw3zRmSpJyDDkmr10avdPUGyhXW5LWKzEV61yRalhURmMRxJju7MRcu+mqhHvzK
 YFSre9nNaGhHzWIkoUfcPg/GPLakfx/m0eOuF94DkPgtimgpe8gmmd155TOsDJhSHyB/UcnmyQ+
 nJ7p8twUYIlVsennXLfK7B83zDpN8oBYHhAqfYsnb5wgUOVCS6MjOtem5eMftkcryLjOX9TIOZA
 pILZstloYdVcFDECINX3rjhvvgWMmjpRK7dfeewhTay5JA5QyQ9buYGO/QIYMV5xtsEBOizdSuM
 jAj0V9scrrVe3TkD5KidXewNUUT16lis/HE6clcz2wFTEuGCDIaWH7KoSJm/E6nQRvYGma1BkmA
 AG9pCrYzpkfR0GLDNpMGQWzKePRAwmk4tCy+rjPdbB1mZ3KXZI0NIphaQ7SiwFvpi0B/ryqOsfg
 ot3mWkAsAX6CSKA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspamd-Queue-Id: D400C4000E
X-Stat-Signature: nmmwkjco979n7u85r4m6x47bkj446auu
X-Rspam-User:
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796677154-545427
X-HE-Meta: U2FsdGVkX1+y72j+L8Mwcjl0i4nSoc7ETX5wPjEHJg1AMuQAKkFF4gMC7DbGBM/Bxa7qvHE+bmJztNAbV2WiD+YKQdMxNoSHWy7Ha3dbJQdcHWTFcQWt4YPHwBSKlNodX3/NHVk0x9Ycu2L7P3R46Odi4f+gfmEdSaYfgv777zeLjkypanwNnjhs3Xd/xao/mS8c8Mys+JL5LwaAydA3Ssw0M0xYmDiXFWBSGoSo0yLK4SIyuYeNlV6hMgO4QFYRCk2kORfcCrA4JrHha2Y8FsH5+mc8clmSrquIOaHcaniQeCdN3flm2Bn3Rv8M+s1intIWnBztEnUe827ig+PdMAbygu0t+wW5HMRzEX+aSay7pZRHIN5CqOSqQ+KYKRr+FzoteywJcZvqh1UgQw5vrn0r5cJXAva+BtMic2taTl4xr3jWPN0PYOCURiNZ4Tgf55hQwvDW0do3YaUcDHyM0CgD6WvQWS+tGC30+EOHCt+MG5BVo/r1aEeHNOhD/hHsQYrKUdFWPl4A7ifyqQkdT39BQCwA08vO8sVcvonPxReEFIB0R3re76WYPfLhlhPO5yk7A0HGsniC+xiHt011U4LEDN0EC0UdygHMROECd8jTx+RqDppdnDYRs+hWKL4lx9r203gXqRAS0dTzVFR1jUhE6YRzcP+Q+LeddVUP4UQWXGPV95/qrF5u05aOfsQJtzUZH9tx/XlJvaOcsZalHWN/32r7LjROCBBvzIR/TBFP9BtQmw0pKnkw5uMXIVUsPvs/HpXHrHubQ4evkIvNenkfPvATh718eKFXHPy0BYPoypho2q4Cvif2G03rsDyag6r4iLQvtg4R98LProCPdaY8pHKHAxLCcwqjQOm6QwFTYWAtUBiTTBAIPFvYP2w2cXrTE38nB1DKUiqsehxBl67UF9MPTf0vkwYVbLUivdb25k9UwJsXt8xoX8kWtMYc+RDH+6eOczTWBDVTxCw
 eZbqoqUv
 +sHdFZK1+H4EEhCLeotIgA81trtMYNhytDZ6iLpDXTrHeTr4XANTyglncT3uGazfdHe2hTtQzp4PJRMQkuBqOiktlJ6pCNtyyMJlQh8Ai79KkX6VreqoemRLjkwVTs0p3r1OFmse5d5KWMu8Ltgs0JVvP4MdNz/h/uMVQqP2nHAf/S26rqHPnaHW3FnIHul5/cKsL3skWccO6Sh+PDuYbpMXnwB8Uc8KuqnBhkobiMSIB7+MTaDtzFf4LJpQCPOZ/a7Qc5wT520JvEmrIFHIy21McoqdHvZGi8DErIC74cDilfuTHf4YjI7qZBKJggour7VYXdjIK8sRV3T3X54tHgwg1WR4ymMX5VXEdDWc0N8+qKewyE00xmdgtRwJQ/NbaRJyBUYnTiYUzKseWVYLVyl9m4570boN3UCEC4vzDjyaqCfUmldX/+6Zcc7vm6kHz+teO+SOGbWRKM7iuot6WSJm03aVw1mBec8h7uq0NERYsJEX2gtTxzI6pe1Agonj3GNn/xNcsC1+By3QZgSnZa4RLgFRcoKbW5fir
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

While at it, fix the comments that still point to setup_new_exec(). It's
begin_new_exec() that commits the new credentials, changes whether the
task is dumpable and calls perf_event_exit_task().

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/exec.c            | 39 ++++++++++++++++++++++++---------------
 kernel/events/core.c |  2 +-
 2 files changed, 25 insertions(+), 16 deletions(-)

diff --git a/fs/exec.c b/fs/exec.c
index 29c81c39bc3e..e039313cefee 100644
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
index a44d00aa2b4b..41f703b98475 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -14911,7 +14911,7 @@ static void perf_event_exit_task_context(struct task_struct *task, bool exit)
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


