Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 06959606A689
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 14:54:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oNXJOPRw
Received: by kanga.kvack.org (Postfix)
	id 068C36B05C8; Wed,  9 Dec 2026 09:53:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EE64E6B05C9; Wed,  9 Dec 2026 09:53:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DADFC6B05CA; Wed,  9 Dec 2026 09:53:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 9B50E6B05C8
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:53:38 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id C981640430
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:53:37 +0000 (UTC)
X-FDA: 85524738474.22.10E1046
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf24.hostedemail.com (Postfix) with ESMTP id F282618000D
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:53:35 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oNXJOPRw;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796828016;
	b=gj4aoobgj966PdPvTj1RkN5X2q2JS56mIP+UCo91rh5cCiUQyx1UnK1NZJ10e/rs5j47/x
	ozNsbLHb/z6my4brE9Wuv6rnSgzUclny7YEHvPhsJnpOJum3QsWQ1JhG9ZeqSJ8bnxfYU5
	QFQzTHbwGc3zPIL+8YmSvk1lqbZYzuc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796828016;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=E+GmoikyvcPbLgMwpi7XsdTsI6hPR09ctLdKHINFOxc=;
	b=gM6mMcQYN+g9+qvH58YPe177LuHGcNCsm6OhcESu6uSx7wUoh6KQmB+8vGVwKJISX+eYNp
	tuZkbW+uXdzIV0H3j7DIdosrnrrGzqqTQBuMZRIz3uVLhDCFzGr1vXiLYLauTiIz+wIKGY
	sVhsv2W/IAaH9L+dVFeBn65OFSqIn0k=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oNXJOPRw;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5029D455DF;
	Wed,  9 Dec 2026 14:53:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31CBA1F00A17;
	Wed,  9 Dec 2026 14:53:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796828015;
	bh=E+GmoikyvcPbLgMwpi7XsdTsI6hPR09ctLdKHINFOxc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=oNXJOPRwbgwiEX6eEHCZEBtYTSjbXe34RG3NTUiAP+Jzyn+BijWBHMvwUpitoX1iU
	 DPjL0jAiRgRb1/qxQwwUGxd2KiE9lGi9pQw3TwYXifVgjYhKcJbN+ZMbN35YLolZeL
	 ajW5BuNuLebQ/oPbA52RWrPsQAaRR8koQsp+TPDxsPizeMFG3AinXyDeCdYUd/S1F+
	 pV7EaVs8TrDn7QIHgAUKoFlnG47GHBWTG8iEsOad99AFuUyqCKH0JyMB2jBV1ZH0cz
	 Fe3V+hwwErw1LMrMjxfcSV/KCSaHb5AOrVNBI82kP6W4xZF7nTno7jqXphgy5o0ERM
	 VDPDLZPX/yM0Q==
From: Christian Brauner <brauner@kernel.org>
Date: Wed, 09 Dec 2026 15:51:55 +0100
Subject: [PATCH RFC v3 12/26] selinux: revalidate inherited files before
 taking exec_update_lock
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-work-exec-update_lock-v3-12-c581732d7247@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6343; i=brauner@kernel.org;
 h=from:subject:message-id; bh=udUcaRc3DH/+bBb4OFkfUO7YoTBQRnYe4YLeIiShRIo=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGWsm2Gp0elN8yYKneCnyjxzsmR2aNKRQAV0wO
 TfNFeUQAjqJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxlrJgAKCRCOsFbVPuyx
 LQjQEACA8+0oTDzBED0nQXA3XdiZKD9fVhXcJ4p7ujU6lfK/6+1BwJ7M+OSfHNVLCL200ek6HYe
 W6QmZw6nF9MbMkPTWBsPd/cMD9yX2VjBAR6DRy3GyM8XYRwiMqPZhE6anKp5SOhX65v9kwnhvkt
 2d6bfQGBBBbaBdQMbV+2mHTOpEZ+YiTM5UTuMtCkq/tlLkTnaVGrdPN+h9gr1yNCg4ylZZ6FBze
 yZUm1WOuf5ktB6IHBUusdn28fmlsRkrCORhSraouvwoCJjnp9QPi4kO18nzEo7yF2/UYPnlfm8E
 d030pxkyymms8Da7pGo7V0+MsOJt4A/XQwe2QpXMqpvL3OXkMy268myIVHbpzKTvzDo9mT3xLc8
 KKWLuq/yptYYr8cInDU9cIFIHks5a0UrmyKIrQtBTSRkj3GGCiWo3lBB/jpyKexbqJFHtPOoBW1
 wntvEx0irMgtHw+PxyVaY7u16MsB3mxp6JRuV/EjfPbzHpuEVwkmcBuUi+R3yOIIfwTcaFPmwS8
 +LWI5GzP07nmiRMd2Z1tLbGe3P4bpoq++ZnLHuP2ISBRnWsut0Y4i7HDSQsSSdBuzV/u7YcMQbr
 f0pawxmQvxubQs+peXYVO038cnFBcr4GvsXWYVUO0M0yKMtO3jE4GeCVhTzjkM6Y9ZjMDQwVE2Q
 +vTS7SHMm35xs7A==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspamd-Queue-Id: F282618000D
X-Stat-Signature: r8kyucwwf4om6zbmdugnue9i68hjf9s8
X-Rspam-User:
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796828015-775303
X-HE-Meta: U2FsdGVkX1+FZS4XugsKXS0aXtxD9jw1ecsU0WbRh3C6fu6qZkPUGjYROgQMTFg58EUiOxDR3o+UpzI1yTu3pdAE/DFkqtNSIcIAqllXRQ68gH3Wopq0zf81joinkts5sIiCHGx8/f2StPft6Ft6ppeFSyvu1qx/9FdzyVOcLr83C1OLP8FGqtY8x0UfMxky6YR4dsnPeIrED1zLaxza0fHu/q0yV9YqXwtwhuXdGRpJGwTIHWE2KKA8WQGa6cliOAFaDCMpDsAo4iA/o780SlExIeZglqJ32LQuYi1lJrVoHlejxbBb7A4UaneYm2a3NvSZScE9d9yYPYzcpwkgcb/ITjOQPXZHZuVmHu1XgtF1anwt1lCOyBgjeT17gjZB0yH0e/33H6EYIZFSn6SGzvb/4GKAlejMPerNDfhjVbjPrpfyrin94qrwtyNLCm0owiz8Xv05HYaLQI8Sr45uXOyJBx9zVSdIPC8V+8o2AaJGlV0Peq3RhaGzkCAMhWfQaQyaDKxKsbyLIsHbwQcfSdjvT6PNDbL5KYvQuEH5IWjKkaFE8JyLQQqfsic9U5/7wW171cp/fSt7QbUADYIP7keK8vhBN9T8O8hThePTfa073LEnoLfXJX+qRjZtdx3LXiaBLk3g5xqCn5giwd3rNub4zb643EqFaA3K0Ho0et8Ryvww4V9edYEA1CSl11QNjohuhkTudNtBa2D1NJsG532Ns626sGyorf7UiucrCTIx0/zs+GOAmE8C682wStkGCII8iGZdzVPS3CcNqf4NrfPVdGMBFxb14vMQy0MkMuWpQ4Lof5QI4NCUr3fLWROJMO0CLesa+Hn39/Ql6Hhob6kTO3obyORvIu2ZdbVQDU+u/FljGMCmkBVinRdd5G5Oo5pTrcrLFPUKukwsRzBUW8eGGGFxCP93Jf2pAJJ+XRGI5ovrgfBywOdU5V1/i2Lo1cvPse4e/WOts+8NJQI
 fO0NKVNd
 1jWdnkDdc9Pda9ZxLvu2VyXvGduf2qit8AjEr7eiFuBNEgdwdrhs8CU6LE/XTw0914y4k7AZ7f8ZPeATCgbw8uvcZEnZ3oupF1Nd6EwFFIoZ/jyaRbND40ILZHejyEK9E4HA+MX9w0Phx9+x0MVclgg1+0E/hDzd9E0Ut0Rae5vsxDwCnZbQxIiPepcBOiGwUZGvrkZcKqSgDLgemI8apvT/jjXtheHlZSQNG6WUk23shoFQYVRQg9x2NQ5m9dVvhHvOlYQ599emHkeC+BYu82EZSv5unCgpFnbC8VjRM1HWkYIYp+xzyWZoitY8UM25ObRvoQhliQd8kATA3t1gHYPPGhLnwrhjzuVOckrpywwiNXV6/Pa3sSRPUx5i9IWeZ0rV2ROJMl95oDDve9THz55VYDg7V5Hr3rLxRcIrBnzUXxa1o/5FXCf4t5c7a8FRK+HbfiAV86HbOsw6UxBtDUv3zFugfSMP4XdKRMxnVrGNb2YTqjljDJKINtW9pB9q5r3ZU6FdhpydfU2HrK+L6MGCNhdD9BE+1bqXgab/0tV1UxPg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When an exec transitions to a new SID flush_unauthorized_files()
revalidates the controlling terminal and the inherited files against the
new SID. Files the new SID isn't allowed to use are replaced with the
null device. This is done from selinux_bprm_committing_creds() which
runs with exec_update_lock held for writing.

Replacing a file closes the old one and so calls its ->flush() method
which can block waiting on the filesystem. So a hung filesystem blocks
everyone who needs the exec_update_lock of that task. And a FUSE server
that looks at the task it serves the flush request for deadlocks:

  exec                                 FUSE server
  begin_new_exec()
    exec_mmap()
      down_write(exec_update_lock)
    security_bprm_committing_creds()
      flush_unauthorized_files()
        replace_fd()
          filp_close()
            fuse_flush()
                                       do_task_stat()
                                         down_read(exec_update_lock)

With a FUSE server that reads /proc/<pid>/stat of the task that sent the
flush request the exec hangs until the server is killed:

  task:se-target       state:S pid:143
  Call Trace:
   __schedule+0x53e/0x13f0
   schedule+0x36/0x100
   request_wait_answer+0x1a9/0x320
   fuse_chan_send+0x110/0x250
   fuse_flush+0x1af/0x1f0
   filp_flush+0x33/0x90
   filp_close+0x12/0x30
   do_dup2+0xbf/0x1b0
   replace_fd+0x7e/0xd0
   selinux_bprm_committing_creds+0x1a7/0x2d0
   security_bprm_committing_creds+0x1e/0x30
   begin_new_exec+0x6dc/0xf90
   load_elf_binary+0x12a/0x1990
   bprm_execve+0x39d/0x870
   do_execveat_common.isra.0+0x165/0x180
   __x64_sys_execve+0x38/0x50
   do_syscall_64+0x110/0x600
   entry_SYSCALL_64_after_hwframe+0x77/0x7f

  task:se-fuse         state:D pid:142
  Call Trace:
   __schedule+0x53e/0x13f0
   schedule+0x36/0x100
   schedule_preempt_disabled+0x11/0x20
   rwsem_down_read_slowpath+0x186/0x5f0
   down_read_killable+0x78/0x1b0
   do_task_stat+0x87/0x10c0
   proc_single_show+0x67/0xe0
   seq_read_iter+0x11c/0x480
   seq_read+0x127/0x1c0
   vfs_read+0xd8/0x4a0
   ksys_read+0x7c/0x110
   do_syscall_64+0x110/0x600
   entry_SYSCALL_64_after_hwframe+0x77/0x7f

The flush is a forced request so the exec can't even be killed while it
waits for the reply.

This is the same problem that commit e780259b54e6 ("exec:
do_close_on_exec() before taking exec_update_lock") fixed for
close-on-exec files.

Fix this by moving the revalidation of the inherited files into the new
bprm_revalidate_files hook which is called before exec_update_lock is
taken.

Note that the files are now revalidated before exec resets the signal
handlers. If the new SID may not inherit the signal state a signal that
the old image handles and that arrives in between is now flushed instead
of killing the task. That's what already happens to such a signal if it
arrives a moment earlier during exec.

Fixes: 6650527444da ("proc: protect ptrace_may_access() with exec_update_lock (part 1)")
Cc: stable@vger.kernel.org
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 security/selinux/hooks.c | 40 +++++++++++++++++++++++++++++++++-------
 1 file changed, 33 insertions(+), 7 deletions(-)

diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
index ebad9760038b..5c964602b110 100644
--- a/security/selinux/hooks.c
+++ b/security/selinux/hooks.c
@@ -2480,14 +2480,12 @@ static int match_file(const void *p, struct file *file, unsigned fd)
 	return file_has_perm(p, file, file_to_av(file)) ? fd + 1 : 0;
 }
 
-/* Derived from fs/exec.c:flush_old_files. */
-static inline void flush_unauthorized_files(const struct cred *cred,
-					    struct files_struct *files)
+/* Reset the controlling tty if the new task SID isn't authorized to use it. */
+static void flush_unauthorized_tty(const struct cred *cred)
 {
-	struct file *file, *devnull = NULL;
 	struct tty_struct *tty;
+	struct file *file;
 	int drop_tty = 0;
-	unsigned n;
 
 	tty = get_current_tty();
 	if (tty) {
@@ -2512,6 +2510,14 @@ static inline void flush_unauthorized_files(const struct cred *cred,
 	/* Reset controlling tty. */
 	if (drop_tty)
 		no_tty();
+}
+
+/* Derived from fs/exec.c:flush_old_files. */
+static inline void flush_unauthorized_files(const struct cred *cred,
+					    struct files_struct *files)
+{
+	struct file *devnull = NULL;
+	unsigned n;
 
 	/* Revalidate access to inherited open files. */
 	n = iterate_fd(files, 0, match_file, cred);
@@ -2531,6 +2537,20 @@ static inline void flush_unauthorized_files(const struct cred *cred,
 		fput(devnull);
 }
 
+/*
+ * Close files for which the new task SID is not authorized. Called before
+ * exec_update_lock is taken as closing files may block in the filesystem.
+ */
+static void selinux_bprm_revalidate_files(const struct linux_binprm *bprm)
+{
+	const struct cred_security_struct *new_crsec = selinux_cred(bprm->cred);
+
+	if (new_crsec->sid == new_crsec->osid)
+		return;
+
+	flush_unauthorized_files(bprm->cred, current->files);
+}
+
 /*
  * Prepare a process for imminent new credential changes due to exec
  */
@@ -2544,8 +2564,13 @@ static void selinux_bprm_committing_creds(const struct linux_binprm *bprm)
 	if (new_crsec->sid == new_crsec->osid)
 		return;
 
-	/* Close files for which the new task SID is not authorized. */
-	flush_unauthorized_files(bprm->cred, current->files);
+	/*
+	 * A session leader that loses its controlling tty hangs up its
+	 * foreground process group and so itself. That has to happen after
+	 * the signal handlers have been reset so the tty isn't revalidated
+	 * together with the inherited files.
+	 */
+	flush_unauthorized_tty(bprm->cred);
 
 	/* Always clear parent death signal on SID transitions. */
 	current->pdeath_signal = 0;
@@ -7695,6 +7720,7 @@ static struct security_hook_list selinux_hooks[] __ro_after_init = {
 	LSM_HOOK_INIT(netlink_send, selinux_netlink_send),
 
 	LSM_HOOK_INIT(bprm_creds_for_exec, selinux_bprm_creds_for_exec),
+	LSM_HOOK_INIT(bprm_revalidate_files, selinux_bprm_revalidate_files),
 	LSM_HOOK_INIT(bprm_committing_creds, selinux_bprm_committing_creds),
 	LSM_HOOK_INIT(bprm_committed_creds, selinux_bprm_committed_creds),
 

-- 
2.53.0


