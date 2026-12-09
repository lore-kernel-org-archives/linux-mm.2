Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A76DD606A32D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 14:55:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kfQyNGMc
Received: by kanga.kvack.org (Postfix)
	id 39ECC6B05D7; Wed,  9 Dec 2026 09:54:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 34E976B05D8; Wed,  9 Dec 2026 09:54:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1EFAD6B05D9; Wed,  9 Dec 2026 09:54:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id EE3816B05D7
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:54:14 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 8D5571203FE
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:54:14 +0000 (UTC)
X-FDA: 85524740028.25.EF0D4C0
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf29.hostedemail.com (Postfix) with ESMTP id B5F32120011
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:54:12 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kfQyNGMc;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796828052;
	b=yiwJJLf9xK/clmj87HyRBZ66jOjbrEHLBOrMFPnQmjZ9CxrmXzzC53CB8wQYKr704i4msg
	2JFikk2lwuoQrseUXwOBD3mDbQSd8qW8vLYw8D7ACZhfD8zUquhvL0nRlBUtegeU2V6cy9
	d/uT0onmFIje5N+zqWOeId+TOoBbcMk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796828052;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=J3s0SUuAnZjLSOIM25zJN/QCtdV3TW1WtHfc2PzftPI=;
	b=SEq0+i53M1XzY3U1pndAZlBt8hj+osJGHngz5ZHPSJtHU8BJzuzbIKDxTosC4Guju49/Ab
	hpTvF1jzPkKlI0uKAwqHrRC2ntfSQ6697jTwXjPVIlroteT0IAscSZDGDb5IxawMMwDOm3
	vuNFLpRBBivoN5xhyWnj5UlaqtCjyis=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kfQyNGMc;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 134C4401B4;
	Wed,  9 Dec 2026 14:54:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 223301F00A1C;
	Wed,  9 Dec 2026 14:54:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796828052;
	bh=J3s0SUuAnZjLSOIM25zJN/QCtdV3TW1WtHfc2PzftPI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=kfQyNGMcjW2qiN6+qaAV/w8/A0jjccsji5oRUuSIEzF0iESnS0Q/AmyeJBBsbOeBg
	 oDwZ/7FloxrAAFsS9lGIauoki5DILmM9MnijRInqR7zzUQ9u/8DKpmmUnFMEJ5KJdg
	 foCjF96Tru1BFmAwVDQaS/tOV/bUlbFKaew1Ole9lP1dOVXJsCaLmARjXxEqeo5PKz
	 mbZaQa+nEYE1A6mdv8Ffk+i9aclw62KriUGrCW5LqiZtEniG83yRWbWR9HvOW1dbUg
	 O97c9WncQVGAPf2PgXetD9Y5GW10sa/rPRyKy60zs5Uqea3bLDmmExBwivekopcpA0
	 QNrmbpsszlozw==
From: Christian Brauner <brauner@kernel.org>
Date: Wed, 09 Dec 2026 15:52:06 +0100
Subject: [PATCH RFC v3 23/26] proc: look up map_files vma without
 exec_update_lock held
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-work-exec-update_lock-v3-23-c581732d7247@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4343; i=brauner@kernel.org;
 h=from:subject:message-id; bh=iSpmaZVDptxFSg0JLLYXYolpfRTdIVQ8NhPiSsHE3pg=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGWs4Js+ycy/oV+U2ULM7yV4ixRzUpOWGjZXRB
 7fulM2eApyJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxlrOAAKCRCOsFbVPuyx
 La2oD/9SwB0kYaSc1WhePoCLZwB1jklgcSt6nsazPpR972vwSnv1Y0kzZX+LVk+htA3ACYm3lKi
 odijNr8aC3+on/JacaC6qU0iHN+AKmICnEA44+yNl8b0agFNPix2Tofsw11Rw8LLIEMNX22pXYX
 fXNrBk43mZAASz7Ul6nQZSMIQIa/aRA+9G4rHu+YUrr9sH9SQPvFqOwv9CVv3rr6nw5jvITZKtr
 WmOn6yLSFAK5kltQXRj/kwofQqsrIGhzETG/ZaXCoN0Xp81sjwfnT4N3V7OQpFWOkWRNaD4tQG+
 DBz3N5fDE8FknjCTcRyG6J+m4d/RcIEofXUIWlNIn7RNl7i1rqkTd7D3pp34mg1uzFffZZGEj0o
 lUco9my483LdwSbEOchCrkia0UTYqcRau0NnmIrYg73Oe9A20cpZO+EGPXY52BYkJKgOEsBh0P8
 szGfyWVO/5yCQ6cpEjCRtveINwnHKSRb6eqARORugg+qZOPq97KtGXaXSNnO/OB3VVkiaHDhHx9
 JiikZFYBsT0D1JPnykzkHbW0KN7oKeuZTDt7/kUfGbhdc37U7HKF6EabJr8PJvV+32CcrJz1THm
 a2/zrAo2QGAr4z/dgZxWMOvtrncPGF78rS7zu8Tc0GaCObUG2D7Zj06jAgOa8X7+5MoDt6XSpcr
 6BuwHLdFPlPRsiA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Stat-Signature: 3ndpibexzub1xbur51x56jwmbcz5g9af
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: B5F32120011
X-Rspamd-Server: rspam07
X-HE-Tag: 1796828052-945485
X-HE-Meta: U2FsdGVkX1/M/xZdgCYebPHU1xIXs1gLRfFNvt8rpqg2uLWhPhcYUqcxhHI3g5kcWvQcMHY9T9qVaWzn3RHVnvqpvZtIhmaDbp4AKEpuPSNPeGdQe5Isq6+xORBQOHkVG2UnWCYbvxcBgnyxD2tOzX1KLehL4xCR054mvw3aDdXIEfbEmlyH2v41Xgh3NHbrcZhkzz5VQmoyBK52zGELH6KtqLEv8hyVhQwtIHDpkb/EhQDd5pjejO4TUpzIBMPW8FoVJ4u10DsbvMMqPq6zX/5u3FLwB7Nx0m8KfbPmBgm5JxrAk/rCrushmngafOkXE5S+gATl5XKRQizPHTa1tRAcP7pbwLRE6kilcRBlcW8+3KcGabFXXOybvM2/latiVsCMBjuXljpl9PPoGd5ojM82O4FzGBfAxDboPmsvRdOlbyCO4GBDuWFPPPCfo5BD9ZErPDaJNXBtMquCNqSPSlSjp1l7vOkJiYlq8wv6DWgtviKHwsnGq3lMs6wMciuOlIbP6ekoJPzG9KT21z0bRDGoRZqErSNM58aot0V4imrP5ROWqHF6CzjOrFBQq4DDJzDp/NbNJ9kHRdDX2OGn1FC4y+xdIOKgRb+36FzkbMA7Zp1bOc/u+srousp+G8a6NwarxcX8l8ca/hwb7uhCTR8LLe3wm/rv93+4xQbY0kHJleyiHx9XW7taVCjFsrFsOvEmjqgfjGcRGDMF29lDR8+2GOmvCjr2wJIKu9+qtNMTbbEL3uHmlj2fMdo0BxQle45e4fhMK7ihoSzORPgxKcdr10sC9Ewb6SOTKZnyPFq20A4vry5p0kJF09VEjNlzb/xMigoKUQg73U1Uxi5UbHTJGRLPExHQtOiQUFkbixmEIl5YymFiLCUDdxxq34ut6I7f0AYN5QOd7jXoxMdFO4a8JbLkald0bD+jH+FpR8qd3u3CVUKXs9L2ii/7gvWsfbaXh7I21gbDEZik1Sd
 71qFrQ0h
 wWOui9sH7S+kJAlTRbFqbJXa1zJVHL7WVYRAspzO6x4NjR4RfRwCUuszeCkeoRjsKzPR3M9KgLuwrciC687UCqamcfKAaaIPpO1ltN5GAk5IPfH8JlISTe7pX+VkfcGvTSr+gfAH9hDCTGu/bEQ8ktjDO7J1gdRriGilYSyqfL9fq2NPAqe4z+MrFAgJMtm5ucJhHnffiENFKbrd0jFckjJkfQtoCKC5cvFjj85cf8Sbm+miQ6bQ8cjCGsQIRjYK6sAEzdWy/phWGSzadOh3z/aKQWFf1pEAfMDOaZsbsbVSs6k0ImyWW0ZLhRW/SrjBXSTqE9xqc63Hd0pSolNg8c5o4XXmTdmhi8LItz+f/c4pebYN3dimEkC4oK6UnJMKvJwBDszzOADDNZ4+8KJswpE2e7at1LreqMUces88uTdbOdcY5vnHa42xFTA2zb+GlDm0c5AUR64Cgsg0RL4ct8mmUJq3J/6hMZEbZpuTSs6D/M8ZKa1fpS00DoIBh816MBSIDHHiPZ+/UEyoiq/DobNVDSXCD8ZfBqFn/3KUlT3ro2s5NV+TFR0kibxCMdCdBNhhl
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since commit 6255da28d4bb ("proc: protect ptrace_may_access() with
exec_update_lock (FD links)") the links in /proc/<pid>/map_files are
resolved with exec_update_lock of the task held. To find the file
map_files_get_link() looks up the vma and for that it waits for the mmap
lock of the mm.

So whoever reads such a link makes an exec of the task wait for the mmap
lock of its old mm although exec_mmap() doesn't take that lock anymore.
And everyone else who wants to look at the task queues up behind the
exec.

The lock is only needed for the access check and to get at the mm the
check was made for. So only do that with the lock held and look up the
vma afterwards.

The links don't go through call_proc_get_link() anymore so they don't
need ->proc_get_link().

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/proc/base.c | 67 ++++++++++++++++++++++++++++++++++++++++++++--------------
 1 file changed, 51 insertions(+), 16 deletions(-)

diff --git a/fs/proc/base.c b/fs/proc/base.c
index 7685660c3624..dfc9e15b396c 100644
--- a/fs/proc/base.c
+++ b/fs/proc/base.c
@@ -2228,18 +2228,39 @@ static const struct dentry_operations tid_map_files_dentry_operations = {
 	.d_delete	= pid_delete_dentry,
 };
 
-static int map_files_get_link(struct dentry *dentry, struct path *path,
-			      struct task_struct *task)
+/* Check the access and pin the mm with exec_update_lock held. */
+static struct mm_struct *map_files_mm(struct inode *inode)
+{
+	struct task_struct *task __free(put_task) = get_proc_task(inode);
+	struct mm_struct *mm;
+	int err;
+
+	if (!task)
+		return ERR_PTR(-ENOENT);
+
+	err = down_read_killable(&task->signal->exec_update_lock);
+	if (err)
+		return ERR_PTR(err);
+	if (ptrace_may_access(task, PTRACE_MODE_READ_FSCREDS))
+		mm = get_task_mm(task) ?: ERR_PTR(-ENOENT);
+	else
+		mm = ERR_PTR(-EACCES);
+	up_read(&task->signal->exec_update_lock);
+	return mm;
+}
+
+/* The vma lookup waits for the mmap lock so do it without exec_update_lock. */
+static int map_files_get_link(struct dentry *dentry, struct inode *inode,
+			      struct path *path)
 {
 	unsigned long vm_start, vm_end;
 	struct vm_area_struct *vma;
 	struct mm_struct *mm;
 	int rc;
 
-	rc = -ENOENT;
-	mm = get_task_mm(task);
-	if (!mm)
-		goto out;
+	mm = map_files_mm(inode);
+	if (IS_ERR(mm))
+		return PTR_ERR(mm);
 
 	rc = dname_to_vma_addr(dentry, &vm_start, &vm_end);
 	if (rc)
@@ -2260,7 +2281,6 @@ static int map_files_get_link(struct dentry *dentry, struct path *path,
 
 out_mmput:
 	mmput(mm);
-out:
 	return rc;
 }
 
@@ -2280,17 +2300,36 @@ proc_map_files_get_link(struct dentry *dentry,
 			struct inode *inode,
 		        struct delayed_call *done)
 {
+	struct path path;
+	int error;
+
 	if (!checkpoint_restore_ns_capable(&init_user_ns))
 		return ERR_PTR(-EPERM);
 
-	return proc_pid_get_link(dentry, inode, done);
+	if (!dentry)
+		return ERR_PTR(-ECHILD);
+	error = map_files_get_link(dentry, inode, &path);
+	if (!error)
+		error = nd_jump_link(&path);
+	return ERR_PTR(error);
+}
+
+static int proc_map_files_readlink(struct dentry *dentry, char __user *buffer,
+				   int buflen)
+{
+	struct path path;
+	int error;
+
+	error = map_files_get_link(dentry, d_inode(dentry), &path);
+	if (!error) {
+		error = do_proc_readlink(&path, buffer, buflen);
+		path_put(&path);
+	}
+	return error;
 }
 
-/*
- * Identical to proc_pid_link_inode_operations except for get_link()
- */
 static const struct inode_operations proc_map_files_link_inode_operations = {
-	.readlink	= proc_pid_readlink,
+	.readlink	= proc_map_files_readlink,
 	.get_link	= proc_map_files_get_link,
 	.setattr	= proc_nochmod_setattr,
 };
@@ -2300,7 +2339,6 @@ proc_map_files_instantiate(struct dentry *dentry,
 			   struct task_struct *task, const void *ptr)
 {
 	fmode_t mode = (fmode_t)(unsigned long)ptr;
-	struct proc_inode *ei;
 	struct inode *inode;
 
 	inode = proc_pid_make_inode(dentry->d_sb, task, S_IFLNK |
@@ -2309,9 +2347,6 @@ proc_map_files_instantiate(struct dentry *dentry,
 	if (!inode)
 		return ERR_PTR(-ENOENT);
 
-	ei = PROC_I(inode);
-	ei->op.proc_get_link = map_files_get_link;
-
 	inode->i_op = &proc_map_files_link_inode_operations;
 	inode->i_size = 64;
 

-- 
2.53.0


