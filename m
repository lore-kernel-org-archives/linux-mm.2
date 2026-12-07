Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 67D59606A681
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 21:00:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=naHp/uOa
Received: by kanga.kvack.org (Postfix)
	id 8414F6B05CD; Mon,  7 Dec 2026 15:59:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7CABA6B05CF; Mon,  7 Dec 2026 15:59:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 645126B05D0; Mon,  7 Dec 2026 15:59:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 247726B05CD
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:59:37 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 8F08DC0908
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:59:36 +0000 (UTC)
X-FDA: 85518403152.03.A116106
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf07.hostedemail.com (Postfix) with ESMTP id B46FC4000E
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:59:34 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="naHp/uOa";
	spf=pass (imf07.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796677174;
	b=FgpIefTf2g6UA8Erf9ainEw+kNNR+3jj/B/ixEQgxUccyixYWWze5vIR/mjKcsXzBOXi09
	m2CX+5mVfMGjkd+VqCc4sj1Befg1rrAGa85HuZXUGn3HPbUzajwSmdWcTWLW6Z76ARdZQz
	0TwOvzctZZx4OLlmGffgDPzo6oMYZM8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796677174;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1rxGUPwhC5PnNK70vrECIrE43vxu7mBunSsj7T3FJVc=;
	b=6tYut3NVKggwqZ3KeITySsajoOnSrQoD2erMO1zaqhRaWguo2/67Mk2ziecnywwvxcbUrv
	UISctmVAF+bKv3P4eOZah2cXZZefAA7Tq0judpjYcAnr3BtF61zKs5mhGfp6806fC7ylmB
	w57P9LwMGT7wo6tH21+AYI9G3q+Vp9g=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="naHp/uOa";
	spf=pass (imf07.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 52076624A0;
	Mon,  7 Dec 2026 20:59:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEB1C1F00A04;
	Mon,  7 Dec 2026 20:59:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677174;
	bh=1rxGUPwhC5PnNK70vrECIrE43vxu7mBunSsj7T3FJVc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=naHp/uOa3M3phAdnltvMOSTZ1NBZwV+ZC4wSt8n9y/vAcDApbZFJnYeL6QvzCDHV7
	 PItyWrnNaUTIB6qsnU/+HwCnlcB53oSMjgztMpDy1PQhQCzLLXSGFtQ4lgnr/ebUsn
	 0UupOvoaLHgWsc+FKLWIeVotU+67jcnU6xhzGIDPVNrNP2YU/av2/UM48OWWJ3Vh/H
	 byPbh6xiFZhOQFKEbHBY9w4OMnrXULCJXrFAK0eYMqGeFaA9479pgOPzVZMjPyAytw
	 xhzpVVEI2/Cn6sJy8+4VNZHWP3a9DfA17IHAoZ1CGF8OVJzleK7Q6sVmHzxNGKqGlf
	 9SSG7ripdOwqg==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 07 Dec 2026 21:57:24 +0100
Subject: [PATCH RFC v2 19/21] proc: call task_vsize() without
 exec_update_lock held
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-work-exec-update_lock-v2-19-74de97910ece@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2783; i=brauner@kernel.org;
 h=from:subject:message-id; bh=dD/KVKXJFb8LgW3lC3lEC2VuniChMu1O4g9RSyyfV7c=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFx3ZJ8eSEnZc7+rHvLQqe8nSG6fOBTl4d/fx3
 dJDXrsIvQSJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxcd2QAKCRCOsFbVPuyx
 LddAD/4k5hRhZ/rZFYb+AmQvvDDvz6m4OGWB4nlKarIar03XTvdhY1aT2FgLCymO7qSpe51aGuX
 fijlH+xZrf78zBfccEpsoQRNK5aAKJ8a6b2WOsW14UWoEz9x4N7Z9aT8Ihg1fdaRbLNgVBCQgfX
 kFN2nJOW4zRKS0ZJc065zJPSRd13M5+noZpfd6AJpJVPTWLo5SbzWhtswOGUg1AcLeN4+WzYd1I
 FNgzzun3rYpmUoqQebotIkLlSmDRI9J7CT2t5yhUDrsiU3oLFEMpTRp75/sqZYAQDCL3MAZdHPz
 YI0nUSaVVHbbfkDEmqClFGVg1WwW4srfyVtVCWU/gBZzJJCecRXfvq6vkzV/m/ajjX0UCOL3gaD
 DH+2YB49w6XYNoTEevuSZi71KQ8SdQ8zXr6Q3QaeBEFdaQMjR4OCAT5/xh1oiYID0vw+Q2Xfv6b
 vLlCPVEb7zv/4taflW2X01qLNpEZ9nHDA3Y9z3Hror3rIRhHv4QQxyWEeufk996DG/00OFC9lAy
 BryFAJ3OIEuXuKN0y7Js1S0foqa+4BBQVDEe4RlExMKL3Pvi1lmao0bYx/ScuUCFjw0N0fd+Plv
 Eb6v9FjcySmBuEeLYeR+48G/Z4l8vI4tFOApRhRBAlpyJGBrMCVbhR9pi32oGyugPKXdHLxhGka
 bNNLLut1wjbJhSg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Stat-Signature: gwrpkm5afpzf3msjrt8tqzeofzkittjh
X-Rspam-User:
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: B46FC4000E
X-Rspamd-Server: rspam01
X-HE-Tag: 1796677174-648031
X-HE-Meta: U2FsdGVkX1/fyohw6ADAEDbN2+v/4OAif7WbPo29FKezMQGJB4rR62Ge0Z+rXxxD14vwOAWGdevQwTH6aG3KOYC6B3F1yH/CxEZVylIgFZ6HCbLaHuYpnr1MElFnmHmrNh7NuUlil7Zk2qdIjOevLRly8EkBs4+lLmDrgUP11gTIS9qEIKFaE1u3godCMXjuLf5QsCgGhJGAVCNm3XGsfLAwtEXBtdmfNJbjyJOc4AI91bOFl1U+gHOqIgrPHd0Im3KWo6L+4/N0kljT37FeiFmZCKUsfohOJzcEKVk6aHnlxzLv5VhGQr5GUr49NTSWpbsMizwcIlzgzrNYNuItR6lttX9h1jfHZINltQVmL3lvdFDuJRiz5dRfHL0ihksfVXYVi1dLiBuNpsIVzSnw975M1j8eyilzW35eb6ADEHe28LKQEEsibXhvQpFJX6Wc1ea227dOfO8rbxTHKlCtCzLc52jb9MZr+Zkpsumj+1b53H1j9CAm5SWZsplHYdivodWZ3XRj6soMWUSOShVR/Oyfqs2oZWUjVFtIyoCCRDz5sdqsyIbcY5lYN1O7c1tz8kI1zH1SblGJZbYMUhXkZXYLuyZdFAg+DYKJtJnsQjExZ4twXKNoXrtm4FdECC76ovr+CqO+I69CKgO+bemVA2lpPLPjq8l5pT38dA11UlPYUPfRP57C/CzwlZLC+dSK7TrqdT5yv29quuMflBlDLTOPuimQwqL8OOL1h8Wz1XtXGFBzuQfd9u1w4HXRSVnwJlqf5cc2rJ8dZ8IbrpaljcRwFaa9sznBVTqdFtAwcZ09mCcjdnh8tIoOGT2FghgnXn3YkgKPe6iSxVhUAusD4sOzUwULw55L3fOm2RNSLGeRV2M9mp0l76uaQwnhjR5ILT92YWjydrVq91EPBs+maw/oFeheBu2mD3xhppjA4VKtl5IMeYFvK7l6D0E6Fzm8GxSCK4L+TR3JD7W4GUB
 PUY/QjHA
 v1ADOHSP/LF8MSbXLabU1S8ndDk6ZkB43OpZoM2hfC9KEJ76efw/Rm+jWOnNCiwYFXC6hwNt7OizZtNSNmMGZlxMuLYQzGd4Ps9RNhtMd5h3kz5e2GX+N5TYv/+z5V2EAYKvUSYdH3h9hMkWp4OXWMdsGXWcYjVOpGqGxWHhRbja1gmyb1kUp06t1WXJZq105MIy3h7hsyyp89PTNQZJqcl1Vg367ps+ezYNAV1Imx4LVnXSgTf9/8WRaA4aM9GiqLdSGJduyP9Pw+wm9gV7COF03zo9qWNR7nl43Jugv3SnKsCdy4r7rdo5tgpJiVWINzKW0r6pv8sr5D9XyCn4Y8+D6JjoISosGU5Le54sXG/Xao1dkFS2gJe338E9MYO+sL38HL0Bimtgt7wGb5FkXoESQD64Gr+72IduswppqemLrIfoUY0sU0a0QlUKpu2nJSnXsYCOFpJCr/QCoQSzJBv7drABovv1GYFO7w026Ki2wEHmwMn0bMUK5m1Y1H6cfv1y4uIx9+Xkpv94=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since commit 6650527444da ("proc: protect ptrace_may_access() with
exec_update_lock (part 1)") do_task_stat() holds the exec_update_lock of
the task from the access check until the last field is printed. In
between it calls task_vsize() and without an MMU that takes the mmap
lock to add up the vmas:

  locks held by stat-reader/46:
   #0: (&p->lock){+.+.}-{4:4}, at: seq_read_iter+0x38/0x32a
   #1: (&sig->exec_update_lock){++++}-{4:4}, at: do_task_stat+0x50/0xd04
   #2: (&mm->mmap_lock){++++}-{4:4}, at: task_vsize+0x5e/0xd2

So a read of /proc/<pid>/stat waits for the mmap lock with
exec_update_lock held. And without an MMU the mmap lock can be held for
a long time. A private mapping of a file is read into memory with it
held for writing:

  locks held by holder/47:
   #0: (&mm->mmap_lock){++++}-{4:4}, at: vm_mmap_pgoff+0x56/0x136
   #1: (nommu_region_sem){+.+.}-{4:4}, at: do_mmap+0x21e/0xb02
   #2: (&sb->s_type->i_mutex_key#7){.+.+}-{4:4}, at: blkdev_read_iter+0xa6/0x1c0

The lock is only needed for the access check and for what is read from
the task depending on it. The mm is pinned and everything else is shown
to everyone anyway. So drop the lock once that is done and call
task_vsize() afterwards.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/proc/array.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/fs/proc/array.c b/fs/proc/array.c
index f6f75d206762..3ff6f2455e5e 100644
--- a/fs/proc/array.c
+++ b/fs/proc/array.c
@@ -493,7 +493,6 @@ static int do_task_stat(struct seq_file *m, struct pid_namespace *ns,
 	permitted = ptrace_may_access(task, PTRACE_MODE_READ_FSCREDS | PTRACE_MODE_NOAUDIT);
 	mm = get_task_mm(task);
 	if (mm) {
-		vsize = task_vsize(mm);
 		/*
 		 * esp and eip are intentionally zeroed out.  There is no
 		 * non-racy way to read them without freezing the task.
@@ -543,6 +542,17 @@ static int do_task_stat(struct seq_file *m, struct pid_namespace *ns,
 	if (permitted && (!whole || num_threads < 2))
 		wchan = !task_is_running(task);
 
+	/*
+	 * What depends on the access check has been read from the task or
+	 * comes from the mm that was pinned along with it. Don't hold
+	 * exec_update_lock for the rest, task_vsize() takes the mmap lock
+	 * without an MMU.
+	 */
+	up_read(&task->signal->exec_update_lock);
+
+	if (mm)
+		vsize = task_vsize(mm);
+
 	scoped_guard(rcu) {
 		scoped_seqlock_read (&sig->stats_lock, ss_lock_irqsave) {
 			cmin_flt = sig->cmin_flt;
@@ -662,7 +672,6 @@ static int do_task_stat(struct seq_file *m, struct pid_namespace *ns,
 		seq_puts(m, " 0");
 
 	seq_putc(m, '\n');
-	up_read(&task->signal->exec_update_lock);
 	if (mm)
 		mmput(mm);
 	return 0;

-- 
2.53.0


