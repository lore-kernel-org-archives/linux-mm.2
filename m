Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4564C606A334
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 14:53:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qc6JezdT
Received: by kanga.kvack.org (Postfix)
	id 522A76B05B7; Wed,  9 Dec 2026 09:53:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4D2B26B05B8; Wed,  9 Dec 2026 09:53:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3C1E16B05B9; Wed,  9 Dec 2026 09:53:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 14CEB6B05B7
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:53:00 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 957A0A7DE8
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:52:59 +0000 (UTC)
X-FDA: 85524736878.29.A8DD63F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf13.hostedemail.com (Postfix) with ESMTP id C894920007
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:52:57 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Qc6JezdT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796827977;
	b=d8iJrvsbJdFPj+cOJvz8wJYf+G4TGwvztgRLHzBK0F1vSPbgz00tiEs4fBTlXc81N5wYFC
	KicFtjjRc6y1Ha4mpyb5+VVUCLyAlpl4YvGl1tDlK8DW4rnLge1c/2HgJdeKwd3bChVUzJ
	gRf9bNoHx8TCVaAzzJJmQZ6E1MZN588=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796827977;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=QawX6rt6bhyIbAMdXOb0h/vKdTCwlO6RLZs00fN4G8Q=;
	b=tcafV88vB4btR2BQoc8t6cwjDrCmgOTV2bw+q8e3audW9wcaWqIN9RdckfG5tL5va2aDg1
	eNSha2dfnnIqRpI+LyYi0OkKCql7luRCxybRdiV1g9ggMiagCOF7YM9xIMDIsjZfJTfn/N
	CfYvfk/z9RxvTFlqoGFdViYE4oBZJd8=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Qc6JezdT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BC43044F2C;
	Wed,  9 Dec 2026 14:52:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B59A1F00936;
	Wed,  9 Dec 2026 14:52:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796827976;
	bh=QawX6rt6bhyIbAMdXOb0h/vKdTCwlO6RLZs00fN4G8Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Qc6JezdTx6HpjyujBnEADzPvaDM2ofLdwxpTvWrwZyRYgzlFR+BvPo2MFkL6mJR2M
	 RxESc2M1NRJK/vkn0ecRjVIs4zd0flCWunAWTaFLRX87AJd0KEcfxT+hYz8/4tcOur
	 Y7gbYgdfEhJDJz4nVop0ikfsWp4BM9U4RFoKH6ERz5NiR0yMFtyFyqnTaD/UPlpaWd
	 ilboI0raMk/Nm56Z797N9jj0DJ9Py0mfY5dQ5v7B2nvfhBOK5I/hxhw3BeYjXtKGg+
	 vLHhahIMEyRF2JSRYSzs0WNOWAJY7uOUptZlPO0n3FtFYW0MXPI/Mmarz3I/PpnHkx
	 dppYZpLCcWAHg==
From: Christian Brauner <brauner@kernel.org>
Date: Wed, 09 Dec 2026 15:51:44 +0100
Subject: [PATCH RFC v3 01/26] proc: copy namespace link after dropping
 exec_update_lock
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-work-exec-update_lock-v3-1-c581732d7247@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2853; i=brauner@kernel.org;
 h=from:subject:message-id; bh=VDNo3f9XJU73zIOfCXI8YAazvaGDX6TlaG2kI4oixLc=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGWsUuz7c1cuyrG/tZ6nl7+uLRrYk/WVdjV20A
 IRzAa/HafmJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxlrFAAKCRCOsFbVPuyx
 LVUuD/90t7cvgPAk7r3Qz4ibORh8FbJoF9SuwUrAmz95PQUbNgF9TnSh256QkuPgVZETlyshaZm
 cGlOopHdSTkdjO3sIh/bFJaFFZx1CAil88rm0NTn0fg5FJ7VyKSqOdxn7sIHaIijpwTYk+zq1vY
 ubVa/NZ9bA98nqAAKvDmzZhqxytTr8p50JgYfP3dPuZlMizPjx0W6LxrOJ6ruBH83GuWny5iXkp
 pr45kT+wZkf1T7jSuQ8ZMKXLtL4WZL1bulmjBIwUAEDBTdjtzrqNcOo1uJPj6SD35uGqW7iOCOW
 xC78nE+fy1AGlpmencuqvkUSb0Cu2VNkEvMYq0W6msdR9vY+Gj7FTxrDYKT8sAWJOBPkm/YwjTx
 PfaY1yL+xsbSZsZ5Oj/W4szre3whKFLzr6nVIkDFHSUWmQlQzOwpaeMXMGl2KcNEGvL9/GfNt3g
 QWeWzlVlTCIPliSTNSrUE3mGWefAZpdZPmupkiMJMaUABSpxSxa7Bq2K8CJ7kmCKkV7pAl29j3B
 oeRWXXLq7NiJkEbcilj9m5gS9i60D16mZa/hwWz9gpJEKexeH0IIeqCIv0kVGc3K6FVD9uuADa7
 tPR/waslghe0DqaLZdNTD9oQzNXqN/LK2UO4UeV/UvU5kwsgXncApma11nYgP7OdIXLvinXTy1i
 07QywP6nbhdo3eA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Stat-Signature: ax8tpzwtsorgn5ep85osctpgi5i3cnwr
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: C894920007
X-Rspamd-Server: rspam07
X-HE-Tag: 1796827977-686161
X-HE-Meta: U2FsdGVkX19J2AmnhfloFL35uB4XOFmJB/co4xa7uy6e82hXKuLiiCR1YwlmvrqqrjAgofTOe2tf2J1iejgRrhz/J0WcfiMrmCCa0lBhUPweD/YOGW6ey6BpIgnpKU0DAVtRjyq0vrMdmbsfFjW0m8CmvJLwztSsEca7ZTB/O6r8LWuZ4QVfjohH1BSdyE+a39itnoC9TC+EWF4Lyehe18wUaWVZ5kDxl4ncTRZjc2aEGbWGw+acaRqjFLLU8DtCoONjyWVIUsvskfe3tFVqKHeVv2hmxvwjxekpFgXHgebtLrykM6hSMvXNoig/NcB+uOZYxt1Zdl+sFgkSu68jb0sh64DIrpsw1jBABNmNEaElGP/FMjD4pp7X354CXwpVLSUY/doFkAb+ml+rhPTinzX8MMSgZkX+wCKkcrDP5JP8oSYUzPrGwzEWkZ4JmV0VtWhxVtP7cHUZ+Q3sc3piCItW01AnG2lVZ7b/01mue+YW6poqf9MK9iFLLJDQU3sffjigNzS+7XaOmnjiOqNjAaI3BI0N8ilDdxMZoWMqwXZubfppim1W8ghDtV+1QAXh0fyGlXp9Oolv0KmZP1Tp+gMYBUknzg1L5tcqxKxfTvYcoDXwa5KgYeY8iA8zvEi2Vn1R3MLADIza1VsGaCYVev7HL3/8VCUxRtpboYpl+pDxLl0MJWUlbJbM0oqE/4R90KNR1A9wlYvbe7gcY8OAV6F0Or8ndczBO7NCXqUdkEDUcUakaf1bJjey/mITOVrfUcZ0oybCDFEAceQpguQ6CRQTkruZw0OuvZAr3iWLspZ8OW0XL1ysu5e45R3EbjHsqOr5gGOjwx0tQax7nmXqlBPzst0mcRrBFFd94GJzPqKbQYh+cjKPbVHTeh0do8zWRtclDEGmwSqRNCtYTluj+/wd19hqYiEZgpZgwWrWEVL569TkSw0T82DaE5ChsB+ieXxYCxVtddHE4o05oSK
 6HwXCGTQ
 f3iil3KynbMboJAmdtMfLDFGaZyM+UOC8EadVQfxghj5p7ZvSH27XNd5M2pjknM5xZBWPK4D0ruZ7e4DxyYHSv9iXce/1KAG77ssJY7DwYon0bQyAhds8zO2DufT8PmnUpa1Lnk5xFFknanlMPb16PAf2HtooSKhc2Fpr0tf+qEXBN30l82LbSw0kTAYw7jCZQFYdWCqxtfKLKymMv6UGJ+ZuD1GdZuQqRIFEOE9mLEk4WsPGFV40Z92u2zwP2sTvZkvvdWFl0hqOzEegOaY6Ekckky78vkEX3cD67dJMFI0LT5rxzzpVF30w0YzKv8ocnSLGOBAuFnkEbh3AP295Sv3Xg/vDJoFSPKMDdJ3Or0508oLjS6+xslMQmMXeSvN8TUifIKkf8lJvRShfGyEiIf0FLHjXAUG1QqrM8xR0OOisfOB2xaJAU0FimhPZtHGHnJ4Vq/PdEon8YO8BT0yVeHHegfd1qDhtMgHD/ufp7s6WWlW9m0m3mlCCE/Oyv5HYv02AszybN5+iaVo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

proc_ns_readlink() copies the name of the namespace to userspace under
exec_update_lock. If that faults the lock is held for as long as the
fault takes. With a buffer in a mapping of a file on a FUSE filesystem
or in a range registered with userfaultfd it's the caller who decides
how long that is:

  locks held by ns-reader/230:
   #0: (&sig->exec_update_lock){++++}-{4:4}, at: proc_ns_readlink+0x180/0x340

In the meantime an exec of the task waits for exec_update_lock past the
point of no return. And everyone else who needs the exec_update_lock of
the task queues up behind the exec. So a read of /proc/<pid>/stat hangs
as well:

  task:exec-task       state:D pid:229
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

  task:stat-reader     state:D pid:231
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

All it takes is being allowed to read the namespace links of the task.

The name is formatted into a buffer on the stack anyway. So drop the
lock before it's copied out.

Fixes: 6650527444da ("proc: protect ptrace_may_access() with exec_update_lock (part 1)")
Cc: stable@vger.kernel.org
Reviewed-by: Serge Hallyn (AMD) <sergeh@kernel.org>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/proc/namespaces.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/fs/proc/namespaces.c b/fs/proc/namespaces.c
index ea6ec61a0430..4c91ccbed21e 100644
--- a/fs/proc/namespaces.c
+++ b/fs/proc/namespaces.c
@@ -92,12 +92,11 @@ static int proc_ns_readlink(struct dentry *dentry, char __user *buffer, int bufl
 		goto out_put_task;
 
 	res = -EACCES;
-	if (ptrace_may_access(task, PTRACE_MODE_READ_FSCREDS)) {
+	if (ptrace_may_access(task, PTRACE_MODE_READ_FSCREDS))
 		res = ns_get_name(name, sizeof(name), task, ns_ops);
-		if (res >= 0)
-			res = readlink_copy(buffer, buflen, name, strlen(name));
-	}
 	up_read(&task->signal->exec_update_lock);
+	if (res >= 0)
+		res = readlink_copy(buffer, buflen, name, strlen(name));
 out_put_task:
 	put_task_struct(task);
 	return res;

-- 
2.53.0


