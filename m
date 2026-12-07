Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D2B9C606A681
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 20:59:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cv1XhhIT
Received: by kanga.kvack.org (Postfix)
	id CD4AE6B05C3; Mon,  7 Dec 2026 15:59:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C84DF6B05C4; Mon,  7 Dec 2026 15:59:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B4C1B6B05C5; Mon,  7 Dec 2026 15:59:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 721416B05C3
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:59:10 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 51BA480AEC
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:59:08 +0000 (UTC)
X-FDA: 85518401976.09.28C8E45
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id 4CAD84000C
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:59:06 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cv1XhhIT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796677146;
	b=O0ABxXRgB4rioTsaBF0W0Y1okj2TtM91IOrwi/xscBxGcPw76DYoev47o62RE6Oc/sT0SC
	2qpzJeub0LDyOQPQVGP/mj3m1ydJzbbdrGW2H95XPh9hE4ameKEkQBc7HTOAWK2ecI9ZrK
	jat5Adx/SwnJg+SNKKAixuyg/Kfiq1I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796677146;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Pzz7v5bfj4oAZN4F2zxsSXXyr4Mx56eZA7Oqk2sgXLg=;
	b=doShpHJCnVrJsPg0sVlUx2X0ibu42A1JLsyidH/WPmpnPv9t8Yhlp18gGGHiGq6gDPbE2g
	wEWJbFUEu2zuHDYVh9ctAHT1q1dAFTlhgXAgf9xsCXQEg9p8TcLvgwKKGiFcCwHWNXj9EI
	AmFuanlvVOE9NkGD87ELcYlyimnFxLA=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cv1XhhIT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A188E449EE;
	Mon,  7 Dec 2026 20:59:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67C251F00A10;
	Mon,  7 Dec 2026 20:59:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677145;
	bh=Pzz7v5bfj4oAZN4F2zxsSXXyr4Mx56eZA7Oqk2sgXLg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=cv1XhhIT9B22eldxkUIiYYOCbcrEBgPA4RGNTVcK2pOlbfmJUydxhRtKJR5cYNWVk
	 qekupNkKTCI3+7fEbrUHLwGIol/Z3c/1jalzsNfLNEtmK8m0zn30xT99b5jWFRnlsP
	 hOOkXVwDPIl4Wqxnar2Fd4vSNy88cmFT1z3H/m1cp4EpzbQ6csHeN1wAe8qJNz20aW
	 0Oz0CoAO3r1nA1mk8SG4QWrHII9hLN9x8nhDNhotdCF1xd4cwZ2CtQkBC/6qwe0Yxb
	 JxExzSlD0lcWeMRTY1bXkncMo4Tc18yDvGdRU6kiSYbB38KzO1edHvG/p0zQIwZHSU
	 yqea4UxJfE8IQ==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 07 Dec 2026 21:57:17 +0100
Subject: [PATCH RFC v2 12/21] selinux: revalidate inherited files before
 taking exec_update_lock
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-work-exec-update_lock-v2-12-74de97910ece@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4550; i=brauner@kernel.org;
 h=from:subject:message-id; bh=enAMi0sdLLlOlVCinjta89VEVgTR9x+U+QMu52IPUzI=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFx3OWwy510lariP0SyFFVEImmdAX14qYVpFlp
 tftsRw+GOqJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxcdzgAKCRCOsFbVPuyx
 Lc1+D/91G/UfMcgj+z1yJevB2+bcJ0klwfAtE2yJY82JyP6xCq53MDKxvEYNRYCOrYHGbiH+Nk8
 P6imfwujywUwRuLExkdG3hpzx95GBEmLzxrRRILrnq+f8d6j4t6EKJ7S4Fxc7PhSdlmEgm5yw9F
 dwhHHqaJl9YysTvO7G7Ektzw5JlUzQnzWYrIRKc28rRD2NQhw6MASKg52g4nBCIGB/Kdd3DexnN
 fsKsF6PVv+5vVZPAajusbd9OpYxdBUl3p074fbMsSNt40SDLxDcZu9sM7RJHDDMLu/P8xp3Dmxn
 f4KefGHLw2HouqAntdnV7ckaE5PGQ8bw9v5XVEH8xPhzOFL38Gwsc1Uh5ChIiccASMurC2ZPITK
 TQeWDIChctn7MmeirhhjjDexum6CaBJECtLLMnXcI0hdoiXoMBCC0X9YgdgUsgRu4FiB08xtGy3
 gEOfcLdZ/tMBoJdwkijILIH5h4nKFP9FaGBLUu3B1pl/2owt8XIoUORdunr72yl87CYM/tRMqR0
 N75l5PTbLZ8JRI/ovtBVJk4qDgJPox5VrKDRSOCDctE6kS4HATnQAz2aBRy/9sKyrggoYRVuLTP
 0wf12zjqn6adRyG6eCugS4E40jrJcSjshc5QRk497oao0dKWPsXWqdXR09PJlGBRWu1gHPh5mK1
 Os1CMk51rMOxvcw==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: jhuctdmfp9c5nbzcjd77sc3qiss18q31
X-Rspamd-Queue-Id: 4CAD84000C
X-HE-Tag: 1796677146-680546
X-HE-Meta: U2FsdGVkX1/A+FHY1bGQ4dMpliagV8t4U/CSZhTocOxmaSfOEL9NQ1TEqV0UHv95Bc5LhPWwfjZMQIbvg06u4qoxB20TSJ9Dv7yn5XAOUyDFi2r00Jx4y6t+GeJ5lrZFuR6tcUu5VZMdnhGWaKkmt0lvJ1+d4zMosoN7usJuwoczZQG9tImIeYsgZL4aBA/nO1/m4C6/ypz2TJRfvmnZzV2l8fM/4ch1h1orJbEETW9M/b3c94QNuuEFT2EqxeK51/F6+z9heSioUL/IRwjogiMl2IwAkyiUoQZNsR9d5z2uXJIO2zp1iGXM6upUEYzKCaqxG7uZ4GWbrJa3LaPPCc2+6brY8a+VYtRTsk8x+06b9mX4l3eWxp+XyThXKAgRsjWFnI9cH2NGe8B4lFQrdMM/Ki4npS0Dnf1zU0/J48SYYsXIentPm+dFx8P42PSw/95unXkH9C7FjgXIlJTukjZlHgqNigF9/Dc+tvDYKiod6Lr4g8MT1P1lJDLKLrg81mTNjptcd78Utx62bkfznfKJyzc5GCrQO6DUKEELESe5aDvntMx4icdA7CkEUHJ5vMksCONX6NgjULXUgQ6o52wxd+IUadzMkd3N8fzWzHUz5K15yZ47m9qCqdeCKFNGPWWyLNCYNdddsFEjXcs8egcR/D+FQ3OZd5oPoqb1kmGW0aEwFu9kBhaoE40fSF+ZyhbiFm+h61Y+WpcjdoWK9DQmKGKmUAqwtYlbDfIfxPs258P/k0CNXQqqcbXXKvivOEEw2akJMZubTWHODDwiUjXEcwkgPS5SQpU+8TMjO+Xl09B8Xj4aw/00yUQezGZl7YWGebLv82WZcpN+XMs4C3TOVYzj7AWtRu8nhSYdeD5LDQZl1A8vTYteAxF5Ltawt5Nq+5N1g8Wxg5dRkq6ZKkig6H3S774QZAbFjKg9/lU+phlEQNEUkMEarzbdLzrTCWpkPEu75C1FXyPuYEN
 bjTIJ7vd
 C+lz7GwBp3vJ12QylEC0K5c5WP7fkSMmE/O2a2SuGsRYGXzvKwWSbT+h/7ZwkbN6uZPmHMsVMegl0N96fWZYbFRapzqvZnjAfCaUX1vq298JLJ9FaRrVW28MbKr3RQWV762k1jiBvlYbf4FTIuVXKj0wPJJmv/rJ55mrv/B8Xhe4LVLHsdwDqLBnr0tCOqQDMJt1ijtcK86i/E1z+VbrHyRaA894NY3Ae7WxKAYk76Uf4LZdVkodlmNfEReNQP2Np7y+cbthFoDYweebZqxKJICGtA007RYloR3TJqw+F2VMwnzXXH7P2XlPQJMobRcde/WQzswkZRLJB8H8vlccAJwIIDMFGUp4OQjslPk74/DtQu/vb8Ih2lbS0kLxkMLyHiE//xWfQLDUnDaYANs/XkNzmkpFnnVK5L9hh+3B+jpn5BlC24AbJfxo11jx/gVl5U0Vj1gtzca+Rp3kRyK/IT9sTsRil0l6SzsmRrhKHlG+mYvvEEBibW8JGhFIFnusIvDxII+TRIsZUQCPJhQAt95mspFqzfdGhWumd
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

Fix this by moving the revalidation into the new bprm_revalidate_files
hook which is called before exec_update_lock is taken.

Fixes: 6650527444da ("proc: protect ptrace_may_access() with exec_update_lock (part 1)")
Cc: stable@vger.kernel.org
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 security/selinux/hooks.c | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
index ebad9760038b..9e12bf079a82 100644
--- a/security/selinux/hooks.c
+++ b/security/selinux/hooks.c
@@ -2531,6 +2531,20 @@ static inline void flush_unauthorized_files(const struct cred *cred,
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
@@ -2544,9 +2558,6 @@ static void selinux_bprm_committing_creds(const struct linux_binprm *bprm)
 	if (new_crsec->sid == new_crsec->osid)
 		return;
 
-	/* Close files for which the new task SID is not authorized. */
-	flush_unauthorized_files(bprm->cred, current->files);
-
 	/* Always clear parent death signal on SID transitions. */
 	current->pdeath_signal = 0;
 
@@ -7695,6 +7706,7 @@ static struct security_hook_list selinux_hooks[] __ro_after_init = {
 	LSM_HOOK_INIT(netlink_send, selinux_netlink_send),
 
 	LSM_HOOK_INIT(bprm_creds_for_exec, selinux_bprm_creds_for_exec),
+	LSM_HOOK_INIT(bprm_revalidate_files, selinux_bprm_revalidate_files),
 	LSM_HOOK_INIT(bprm_committing_creds, selinux_bprm_committing_creds),
 	LSM_HOOK_INIT(bprm_committed_creds, selinux_bprm_committed_creds),
 

-- 
2.53.0


