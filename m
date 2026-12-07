Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DC05A606A31C
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 21:00:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XlzKHKfh
Received: by kanga.kvack.org (Postfix)
	id EF9206B05CB; Mon,  7 Dec 2026 15:59:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E7E8F6B05CC; Mon,  7 Dec 2026 15:59:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C86BA6B05CD; Mon,  7 Dec 2026 15:59:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 919FF6B05CB
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:59:33 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id D6BBB80A1D
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:59:32 +0000 (UTC)
X-FDA: 85518402984.03.B40405B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf13.hostedemail.com (Postfix) with ESMTP id 266B220004
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:59:30 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XlzKHKfh;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796677171;
	b=7he0vSOMF37Y9w1LEF4CgYqql5LtW1I5zz5FXsfEVu78a/irHiQ+jSDkYlfCuE2EfoItbt
	O0F57qlRKXukn7L8MBk6e/5hmuiIYzX0vRglhkIy9UkrKAabmrf3ayi5fYjRtJGcs6a+6V
	50qdjrXOp4ogkX+t+ftqRbXYGlcYJPc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796677171;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Qc0A1OfGz/luYS6Zhqx/BkWIqLGjW+Ko5crbkRVePM0=;
	b=0WG3PWIXhA3kOWJVi+09cAl4SubtpewXnhO0JmEAwS2kdWhdoapUz1Gpt61Ht5bXccF0RB
	TRkOZFzMix+94QgJbtzVdF8rF8N6L6JAs3XGYzvYKiaUZCxc7gadd99ZnmQgSy96jDm2TW
	F/jiAj/oj96MAAi5rCKpa+LmpE9cglQ=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XlzKHKfh;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B95816245D;
	Mon,  7 Dec 2026 20:59:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B1F51F00A07;
	Mon,  7 Dec 2026 20:59:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677170;
	bh=Qc0A1OfGz/luYS6Zhqx/BkWIqLGjW+Ko5crbkRVePM0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=XlzKHKfhvdt39SPiogDu4oLxIkppfLtt3HQyAYpH03MfUOIzgbHQDrFOeJMnElIZ2
	 4Aynbc2fefD5Ioe3RN4VqPeOxGW6RF07AaFXUxiOFRr5meI5BaafaCt+xN9V2eZ9j5
	 wHDd/9PgM4pwRwF0ajIyhn7EdK3RxkKrr8DZAhaILwOs60O4kX4358UJd5ESDMD7Xw
	 22GRBsSqB0H4Z9ZEUx913wtAtRtt07+JuVfkJlG9f5mUuhnwM+ymcqv0kINZRNdHMR
	 8nBGXoRaWlcMkQSqu6ihQgV8jrZS1B2RcWzqDO/t1bm4wxVP+QX+R0+ovGE1DiJrxN
	 FdWgnHBm6ESbQ==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 07 Dec 2026 21:57:23 +0100
Subject: [PATCH RFC v2 18/21] proc: look up map_files vma without
 exec_update_lock held
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-work-exec-update_lock-v2-18-74de97910ece@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4359; i=brauner@kernel.org;
 h=from:subject:message-id; bh=bE6ZHWnvl9ipdblUfuzXDUjIL7tgLcnZaYFZvqupJIY=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFx3YqJtwN4V0u7SOT0cI23JfXs87dHuFCjnKa
 xE6rCjnpGaJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxcd2AAKCRCOsFbVPuyx
 LcrwD/9HAvPeQB8TJt0q/aXwGA3ieWGxOFOR5/BtTp+cI7vpDfLlwCe2pqMkmhwmazZtOJe3CKA
 A0jD9oyU6BJdw7LdyFydDP4IHC6YnZ41bgbXf2wiWsCSo42P9s1DSEJY9p023PLgJUeUHy9+hJe
 HrJFYHRKLIG0v6C0aRf8+C61jQ5c33CbcHWPkOXotfkCHGo57ZVqPY9v9xNSIZBVLdjNp+C2rxj
 TF2rmdNdTCFkbv4JVNMwMnfJWayGPfUBSKeAEfKWcck+0ZyyhXQGJPJAbAG4KkmdqAmCwiD/8el
 lVRjaSZ7YSmWbH9kT1KDSO6EwBMnWi74yqLppzlpDW1MD09MNa+oYSjEOCJOO8aWAeMM0A9jJNQ
 4yQ1FogPK08By7Ovhjwucw/C3d/4x/xYKe2XNs31hvSpQBdVjLYSjFGS5EnbB0JqtXxNWDuImaM
 hn7QVgdpw+VZCnaRrwITFkBQJc80OFmnsHVsZ+8H4jsmKRcnAjG0/nvP2sTtetmQWr1NnfIC844
 HTgHE6zt1WANSnq2j4OLhXnuwLMVOhAqVoL/HtmzVOYDhDguzqzMxrIm97/EvOhMWmBtImJFF9r
 lAKr4YGxcJ4l7nQUDcgTsjXgy4uf1FVOy/gHEedB7yFyZ2Ucd05EhEnlJ073BJ5qRSuApnidxIN
 VTiBqHxODltT46A==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 3oaifn3hdsafo55dcrsz1giu7o3hxwht
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 266B220004
X-HE-Tag: 1796677170-436360
X-HE-Meta: U2FsdGVkX1/MA30fMnihHcHlbV6CjqKujlGTwSbAsoIdTVeunjRAiWBnqlq2AI275py4+Xtr+9TV0EbMle4rH9w8+iO4Caqb1MUK+XJAhogcLMRvqH+hD7msuiTRrgmJ1KUb45hVpfolLVZjzEwJbXkT4NPxaDwGO20DHL9/V4CbGTnjh1nhQWvQ2RsOFaYfek7tC0WcJIa1s1DXmEqhwGDpBELlNBvPXyvnra7FZq5wMx9mYDtQIrsWBrmyJ7O/NnAxmgZXh4d3mTNN8BXtg5+xb2f0qTo4h5tQFNezBRphFRyRzyqtKfslfJEdIYKbPmRKX0A0kUzDEUNjnXSS6/p9SvUhQIZukfaIMcAXMO8uv6ducZtGlmWeEWYu5QNzBINq7Eke0LOEGLuWzQBr6kYYCgPMU6WeY9nW78ly6pIi8CHjCggRzgKxCh4b5wJpWOoXzpwfCfU406ZjnzhuD0vERuIJ5X1NSpvebCcsmAIdSFRgeeXzlTWBU9qyDqCmtAkuGHr5I9biQKOw9KR9ZZcMvGY9B8lOqyB31Nklpk18RM02PVYEPPy3hJhQOy3XGtFnhVGvBUektE1uSWfGhP5BmEcMEa+ESqeJvV0my05FPIMBp3POQuJXsvJWoJsh1A/yfAfQ25Z4wNbYba6x+OM99cVRlm17sdslicEsmXvqxG9T1On85HGOG+wpCvNtfWusxLM1tX4a8BWZ3jNX2QSDIKD5tbgknwq0zSisT4dNvhMMXWsi9h0qxnPVfGB3WOL5tSLPdMz/fQdihi2AgDlESOVxaTUZVzT7pS7NJ2sYWPFuJK5z1J3EejoScA+weICzIxQfEZpPRnt6TqozKHuqyGV2+Js5JNDr8qDjs7g1zJqQgQ6s28APe9mR97eKgSgb0GpXA4/cz8+J1UNT9ahhM5TQ6eK0Vd++dNLitceC4jEGLcm6nG3UKKt4pN63pQJQhyogjzOcXFsLt6R
 iuSSwKP2
 t7CTMvmTirGs8M1hrsgVJA9Hg3Ir5guBxqB4NWoochnAzOzsWNk5jJAVfDbGjec6eNUzSogHJNpMDXplgzp7t1v1tYd0+dEqjQKk1q/4TLuwy+7xC7zN9tL8EBWjoiyMPgy6Vu5BqfORSSdeBNNg28WeuOZ6nxNiucZuD5Zqw1FCWHbtfcUOjpHJgY7tTjQxI2RhT6yfxgxE19jdbYFlCLUWVfatlW/fINFKqcnWWY+oYHWdPj06mlDaF/oyMbdlgt5QxH7Ehr20Cc1OqMOZ4H9fUMvlIKhirOKtn3nYMBDfQ4WUWlpMZDYUAgt//pGytrTVVjYVnC0PjIYscaf14/q0RsCvPcERXsB3s0mTruymVJdeXrvgdIWphlACaArSwvs5Th12xYrMyboruS1nAn8g6ewPPjWHX87/EOqX7QAOTo+QrK4pqrBu6xwzRXpqer5nW0z2OczRnY9FwuVeRHv5o27ekUJSdao8WXaKwgwk6mJ8Odgb5VHwuQv+dsH7pTGPOvOUnFhaKK9T/4AIxXecmEDhE2A3KUzvoNpSdfv/aguEu4naP9TiLcA==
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
 fs/proc/base.c | 68 ++++++++++++++++++++++++++++++++++++++++++++--------------
 1 file changed, 52 insertions(+), 16 deletions(-)

diff --git a/fs/proc/base.c b/fs/proc/base.c
index 7685660c3624..b28bd6c57e1d 100644
--- a/fs/proc/base.c
+++ b/fs/proc/base.c
@@ -2228,18 +2228,40 @@ static const struct dentry_operations tid_map_files_dentry_operations = {
 	.d_delete	= pid_delete_dentry,
 };
 
-static int map_files_get_link(struct dentry *dentry, struct path *path,
-			      struct task_struct *task)
+/* Check the access and pin the mm with exec_update_lock held. */
+static struct mm_struct *map_files_mm(struct inode *inode)
+{
+	struct task_struct *task __free(put_task) = NULL;
+	struct mm_struct *mm;
+	int err;
+
+	task = get_proc_task(inode);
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
@@ -2260,7 +2282,6 @@ static int map_files_get_link(struct dentry *dentry, struct path *path,
 
 out_mmput:
 	mmput(mm);
-out:
 	return rc;
 }
 
@@ -2280,17 +2301,36 @@ proc_map_files_get_link(struct dentry *dentry,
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
@@ -2300,7 +2340,6 @@ proc_map_files_instantiate(struct dentry *dentry,
 			   struct task_struct *task, const void *ptr)
 {
 	fmode_t mode = (fmode_t)(unsigned long)ptr;
-	struct proc_inode *ei;
 	struct inode *inode;
 
 	inode = proc_pid_make_inode(dentry->d_sb, task, S_IFLNK |
@@ -2309,9 +2348,6 @@ proc_map_files_instantiate(struct dentry *dentry,
 	if (!inode)
 		return ERR_PTR(-ENOENT);
 
-	ei = PROC_I(inode);
-	ei->op.proc_get_link = map_files_get_link;
-
 	inode->i_op = &proc_map_files_link_inode_operations;
 	inode->i_size = 64;
 

-- 
2.53.0


