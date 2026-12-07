Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3EE8D606A333
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 20:59:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mNIzakho
Received: by kanga.kvack.org (Postfix)
	id E33096B05C5; Mon,  7 Dec 2026 15:59:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DBDA46B05C6; Mon,  7 Dec 2026 15:59:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C85426B05C7; Mon,  7 Dec 2026 15:59:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 54F596B05C5
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:59:13 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 9EEDB4048F
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:59:12 +0000 (UTC)
X-FDA: 85518402144.22.9F86EBD
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf29.hostedemail.com (Postfix) with ESMTP id D975A120012
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:59:10 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mNIzakho;
	spf=pass (imf29.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796677151;
	b=uteW6O/oMWTsZKEQdPm7uKb96uFjunDz1WQ3+gfiaiEA0IYYwR1C8PHMky/ibsBgQbbXQs
	Wi5wIwWklLjya99jQfVzxy20GpkyMMb4vMntoop4aomeqZd137WOVeVmf5Um+2x5uKAxT6
	LITWkQeE3cq3YWJlQIcpbb88tbv0lAs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796677151;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=u7jfm+AOK05lgyKDjZVcNePMiNXtb8z3FPiXFJdGVvo=;
	b=WT2Fui5OEncNNrQ4Oo62t6o8edCj+sVY5M8J/8kaM0sr5q9wYxrbkjRsEAGIDYu2TszoW/
	5jUqVbb5/pzZiDvMvxv7LYbpkvFUHWEF740a9zoSxoIwVbNEiW/Y9afQCpLSg2rMt91LPT
	u7aLRjs9mWsipOJToGDjUDLdYtvG3po=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mNIzakho;
	spf=pass (imf29.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3BE47441DA;
	Mon,  7 Dec 2026 20:59:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 14F4E1F00A04;
	Mon,  7 Dec 2026 20:59:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677150;
	bh=u7jfm+AOK05lgyKDjZVcNePMiNXtb8z3FPiXFJdGVvo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=mNIzakhowrluTuS1oO7QfvsydbBpUGtjqjtRJzGUuyyKU4SeBbTUJf+gm+ZfvBhJB
	 SclWqIDA5nSFCPqxULohT5ep+qb2DV1XR7KNcklZlAAT6Q2Z+GG/AuOSNzUMZ9uXRi
	 9dN7L36j8krkYIcHxIkYkqt/9BlY006CNgAcQzaGzHdBTWlSTOE28K02qn9tlE9oLP
	 NUUl92Ku2Iv4L1GE8PjHRQysIt0sfR5PnliAnTRyY8O2Bk7zST+CLDST/BhoS9Q7MY
	 /ROXGb0zim89cc7KoUlhD+Jrch98iZY9LGpb+YBhuVjLkXkOMijn5zrgExFiTx0nNg
	 ooVBYfwsfiJCA==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 07 Dec 2026 21:57:18 +0100
Subject: [PATCH RFC v2 13/21] apparmor: revalidate inherited files before
 taking exec_update_lock
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-work-exec-update_lock-v2-13-74de97910ece@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4838; i=brauner@kernel.org;
 h=from:subject:message-id; bh=wzjR94Hub3Ga49h4K7kNMGoLn6JtRoSnUegf9Fujy2o=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFx3QIuiuWwfgjI3nyLLB8JlP3cZjX27wyWGYY
 Yx7XqFPImiJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxcd0AAKCRCOsFbVPuyx
 LRnSD/0e1NCq2Ew1GotF4GFTqM9Xe9N3D2OZT5CWEK0CBwzqNZStMuHtCb8QVPL44RlmPbKwT8E
 Re1e4oBEy4awr1GU58mMKFmIk7lKOjeacPjQ0nGdCPLW8HEPgK4n5KCKWRBHKfhXWj0iG94wph2
 fuACgAzz8BaUi57onZkbZpzNICA/QtU0QWYTZbRUjlsds7Vb028AUbQMepuDkDqGsQER0QTaaU3
 iz7N9LCKutm4amFNqEx8qBBt0cFIpe+XwvF4fcYBgyA5k3727e9E1kefLMjAr0nhfs6Nq95Do2C
 Js22uUADz0PVUKIeh2J/tXwmaKKGNT+JCDmaGxx0tzhBhs5rXom0O0EBKrv9wfV5wwsvvb8uW4R
 uzOdrirDb/BtebVDdNHNaRof9DTlyeMt/eyB65Le7IO3d/+60G7fzSI1UVOq6WTUSKC10GAzFzU
 OxgCR8avU7qnWjUb2zkacwgD/aqlWvt8svltY8Mi8rR7J3b1VIDSZQTsWibz5Y9JYbggHHQlcEV
 o+fpICdItT7w2pXkcekNicEXFJSTseNeJ0zqOoNNgKbJlK4uOntYvyS5Sp0LafkivYhZXFvAtPR
 dX/Yqpf07bllvshXSfv9byrS0zXu+fP/tQFZ+m3BKYWZCi+BPpsOz6Dt4jTNvpGiKju0oxopR0V
 feOIY33fLAdrmWw==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: D975A120012
X-Rspam-User:
X-Stat-Signature: hu1b3km1pnp7asip6ri8xbmu9ceptoai
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796677150-754592
X-HE-Meta: U2FsdGVkX1+U5IhlPE66Mhcn+zuRo2RV4VtGCrubOW7TZ89VxmJ0A/mUb5c3mfkmpAcp9w8Uvw94eRIoXgOrzqIi1mG8Z9V5t1XnKjsTtfpHerRNs1+mAeaYiVC1xHzeREDy+2BQZp0tI3s3tFMCPa+NHheIly8hF2SOzMOtY+bJzYgwJAFnOMdyFFJN24X73beEseAkX3FemZA4fPoXbLfBuHyTPh4aS76adXn7yp3Y/a62E6sWSThLoJS93tYuUv5zrNMESjEVb2F21yvXhiN8y6pRM0opft/iEJb62Lmtgz4ThAM4/uegG5XTkXSeh0F2jV7OP3LppsBPKZ/sMDxoPKO+ou0RSD6/s3CLtGaWL1LWg4EpBZXmtUg7dDRoy87MCAMup2A7FkfVqmUSWJQ5ijONTqiRwzXee7FortfU9siaAekt/3RC4Ru44DOg3GiZeieIclXxoK5EoLsKBI59/LUnKFDOrGCilGuxkKH4nFWQSsFLSy12TS7W0TGO8Q1QsHxNOwpuhAwuQqrqsQS6NK3ZZeXQPjjzSE4YYl2m1y1YS3VpfVeLHovE3BEse5ajd4bp8GPRKzvS6Fwvc22GOE47sNl2Cews1hcb3rUD0A371NxVXF7qdx/Fje31GZbbpt2r9IuQWJYykPoITlXoWwtUnd6D93X8cSsSbdQn4EaPS5bYJNai67ugJ7D9qdGiHOhuns7aI3/e6h4QxGgCH7SdGEbTtiKpybY8u0eZ8ZLHjmcw2CjNifR64a8G7P/g8JfkDt6CgYn85b2GKO9wuHrrUnE1OgaT4Wd4IvxvtVq4P4MDxpGjMd9PART9TYorye8NFZiGzNulnKmdnnBufwKjC90Xa2xfJhcsQB3wl787M9TlMZeSt0QZYn5pVSp485QnoVvV/WimqMzeE2P5jwGeIm0zTczKYLMwGEW+a912bPvIMjiQ/V1wYulHzfOHeukCZsWpSAti34D
 OEpHeP03
 P7AMOVq3jTWUps+Xrul1Ht1Gd7gTtlW7++a3pS9frRtenn7y9iwehaLVoab8hFuu1r/5CV1YbvKTSg6hhPZve6B5N3QHEBKEQniSa9yHJsHjFCTlgPL18re1epKRJpAvjxzUluofi/pSU3fOSfRbHMkN5t96jsKDK0Kh9LWV7QO+8HVECLJgq3tDRqY1uKQHQe2kGhoLWLiS6hd84YhFGDJMSOlQCpy/DoRRPEx+Ck6pqIlUPxEpPbpyVriSYztkOUlh4NwdmvhZ1umQgx6CrB+zgTy7ebw4GDpfpchqaLYlN7lTGz/E98SxltFcaw5DpOz7rBrgm5X0/i/lvQGii/uPdHJuNYbfVPFfEncLgy+32uBxyAT9AN1leQDbZc9FLwVokOw+PIlKgKXzT30PIFLl6xdFj/1DmkE+D/3OSSuBPorrGiKO1f9X2f8ZjhkvEDn4Elr99AYvMkGGBXtO0k8EOqX/JFHQ4XXIHsdRUwEonALpZZdaTS3s1jdMFYRjfBBdGkrfDp8DocHPj5pxX0+UIkVYiRUNBrOIL
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When an exec changes the profile aa_inherit_files() revalidates the
controlling terminal and the inherited files against the new label.
Everything the new label isn't allowed to use is taken away from the
task. This is done from apparmor_bprm_committing_creds() which runs with
exec_update_lock held for writing.

Taking a file away closes it and so calls its ->flush() method which can
block waiting on the filesystem. So a hung filesystem blocks everyone
who needs the exec_update_lock of that task. And a FUSE server that
looks at the task it serves the flush request for deadlocks:

  exec                                 FUSE server
  begin_new_exec()
    exec_mmap()
      down_write(exec_update_lock)
    security_bprm_committing_creds()
      aa_inherit_files()
        replace_fd()
          filp_close()
            fuse_flush()
                                       do_task_stat()
                                         down_read(exec_update_lock)

With a FUSE server that reads /proc/<pid>/stat of the task that sent the
flush request the exec hangs until the server is killed:

  task:aa-target       state:S pid:98
  Call Trace:
   __schedule+0x53e/0x13f0
   schedule+0x36/0x100
   request_wait_answer+0x1a9/0x320
   fuse_chan_send+0x110/0x250
   fuse_flush+0x1af/0x1f0
   filp_flush+0x33/0x90
   filp_close+0x12/0x30
   aa_inherit_files+0x191/0x2a0
   apparmor_bprm_committing_creds+0x61/0x90
   security_bprm_committing_creds+0x19/0x30
   begin_new_exec+0x6dc/0xf90
   load_elf_binary+0x12a/0x1990
   bprm_execve+0x39d/0x870
   do_execveat_common.isra.0+0x165/0x180
   __x64_sys_execve+0x38/0x50
   do_syscall_64+0x110/0x600
   entry_SYSCALL_64_after_hwframe+0x77/0x7f

  task:aa-fuse         state:D pid:97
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
 security/apparmor/lsm.c | 23 +++++++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/security/apparmor/lsm.c b/security/apparmor/lsm.c
index eaebc3c60c5a..e40619b0f4ba 100644
--- a/security/apparmor/lsm.c
+++ b/security/apparmor/lsm.c
@@ -951,10 +951,13 @@ static int apparmor_setprocattr(const char *name, void *value,
 }
 
 /**
- * apparmor_bprm_committing_creds - do task cleanup on committing new creds
+ * apparmor_bprm_revalidate_files - revalidate inherited files on exec
  * @bprm: binprm for the exec  (NOT NULL)
+ *
+ * Called before exec_update_lock is taken as closing files may block in
+ * the filesystem.
  */
-static void apparmor_bprm_committing_creds(const struct linux_binprm *bprm)
+static void apparmor_bprm_revalidate_files(const struct linux_binprm *bprm)
 {
 	struct aa_label *label = aa_current_raw_label();
 	struct aa_label *new_label = cred_label(bprm->cred);
@@ -965,6 +968,21 @@ static void apparmor_bprm_committing_creds(const struct linux_binprm *bprm)
 		return;
 
 	aa_inherit_files(bprm->cred, current->files);
+}
+
+/**
+ * apparmor_bprm_committing_creds - do task cleanup on committing new creds
+ * @bprm: binprm for the exec  (NOT NULL)
+ */
+static void apparmor_bprm_committing_creds(const struct linux_binprm *bprm)
+{
+	struct aa_label *label = aa_current_raw_label();
+	struct aa_label *new_label = cred_label(bprm->cred);
+
+	/* bail out if unconfined or not changing profile */
+	if ((new_label->proxy == label->proxy) ||
+	    (unconfined(new_label)))
+		return;
 
 	current->pdeath_signal = 0;
 
@@ -1860,6 +1878,7 @@ static struct security_hook_list apparmor_hooks[] __ro_after_init = {
 	LSM_HOOK_INIT(cred_transfer, apparmor_cred_transfer),
 
 	LSM_HOOK_INIT(bprm_creds_for_exec, apparmor_bprm_creds_for_exec),
+	LSM_HOOK_INIT(bprm_revalidate_files, apparmor_bprm_revalidate_files),
 	LSM_HOOK_INIT(bprm_committing_creds, apparmor_bprm_committing_creds),
 	LSM_HOOK_INIT(bprm_committed_creds, apparmor_bprm_committed_creds),
 

-- 
2.53.0


