Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F0A8E606A684
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 21:00:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GI9OtJy2
Received: by kanga.kvack.org (Postfix)
	id 50D736B05CF; Mon,  7 Dec 2026 15:59:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4BDAC6B05D0; Mon,  7 Dec 2026 15:59:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 385946B05D1; Mon,  7 Dec 2026 15:59:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id CE3216B05CF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:59:40 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 47A33A88CF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:59:40 +0000 (UTC)
X-FDA: 85518403320.03.E4AADE5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id 684801C0008
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:59:38 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GI9OtJy2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796677178;
	b=KgDL94yCWUoKIl42qiuSPP1wfo69dYUPWTvkh9cenKq0CJtYb/fZPpXuY3cP06w+7J0kOu
	D5YGsuJ/FqCEJClakHHNvigjSeP9AQGtzEY+30JEwffC7ygfai/vNpOtXjBX32DpXIo4Cy
	hcjndS3qI5zsHZWHpl+asS+3+aGMEWU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796677178;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Ty6rV0LJG/+r/p0jIsK4QKurHzJ1yZLcYjTLp37GXUE=;
	b=1ovRgcwYeCIbM/B0wQdiiBOXWzBUHcaYzhGtzu2vLSd0zdVgTY7oHAyT5i9jTqkg4ZN7Ab
	6u2tiHD+E2r10WgN9Z+WqgShnejCVQEVF2/zOLbiMmmhDpnO8LlPUDR1aSg6zPEGv9nyVk
	g2ndwS1+o8VoqzQK0WAai5ooTwlTtwY=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GI9OtJy2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9BF3B41576;
	Mon,  7 Dec 2026 20:59:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 889711F00A06;
	Mon,  7 Dec 2026 20:59:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677177;
	bh=Ty6rV0LJG/+r/p0jIsK4QKurHzJ1yZLcYjTLp37GXUE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=GI9OtJy2Z6zecbuSGGoO7B1FR7bV18kjvEHMXorrmH/cOVuv5Da6Azwd/vXZciyfH
	 2joXttG9HrbA2zlN1t3cxwoKT72/TwZ2vOp8xryN71S1uR48CfowQhhh7HZ3oMTqIm
	 8YYcl/J5MHuIx6Lnb2ssh+UtuEQi3ZqqNgBxYkga5rBCaUEfE2B8+mhJJpgJtJAxdp
	 dKmSNWYYGYvJ3oHrNuBKWpz86te/mWRcMR3Cn2aEq8e7Zl/cf9Ba3OYXlcoJow3ogl
	 WHwHo6n7ScKv2iWMwh7RS3PRVaM3rcF05oW8b7oxwSff3wTA8jgVmpeyK/apNxBxxr
	 6MskSJuGEylug==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 07 Dec 2026 21:57:25 +0100
Subject: [PATCH RFC v2 20/21] vfork: wake up the parent once the child has
 left the mm
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-work-exec-update_lock-v2-20-74de97910ece@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5379; i=brauner@kernel.org;
 h=from:subject:message-id; bh=NwPYjRUbIIMagGTBd0MrbkO8PeoxAynihBf2+2G5UKg=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFx3b/AiPDqDSyuW/5zhO2zRsHtihxOwXIj7AI
 8PaH5fsFUqJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxcd2wAKCRCOsFbVPuyx
 LfHZD/0Wo8F4yAm6upyF2hzl5zly4rY3tLSOuFk3YDKWy4V39nr5mJ94uidO1JObLG3YXYbgCAx
 AHjCEqjD1dppXiTtEamsvOGtGjd9Nnct+02dq1Kc6ltq2T564fA+C/OBYLTHKuspuQLursxmiPq
 pZUblDLoX6nKDrrZnBhBj3VPTouu2finoFuSLX2Lrm8xTiOh3Uqozq6rnSaC58c8FeYeVcFv2lV
 1JE70Ov9A2YHbzX2Jypb8CLInpc4dc8Va79Mwe743kloebkIaDan9xqlH52Qg8pJXrwCjU31iFw
 3Xh4414klGCKcGof497eOBGU3Y/U/HkH1re7C57XDpsjoDFPrlDdZBLT9Km4Np1Ycd1WxjhRDKK
 OYgSCztTBwe1xQ7wvfHhTwTFzc4aQCisikq6zF1zxjmxe9O+FZox9wjK6pClVS1Pqfyqm3+SJzF
 KtZhgMVNamN4cpszgn2nCHAcF0DnhMKLQGJwi/LxiuBn4gxj6krLkYkwwVaivTv90GLBnlcJbKL
 YIlElTZIEDEdPSl296A8eciol/Rx66WjBeW1nq0V/yYqyB7ce+Mh2iTjt/EE9YpTe4q9cTagxM9
 s8ONWQEaVs3op4nSZ85nBxyQDf8Vm9Mg1s9S98IesBP6eDVTod8pKR3U1Tyob6WaLGCA2jlNGm0
 XVQ/qjna9U1q+TA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Stat-Signature: futp1uaaogb7giqsr5qxygp37wf6oix7
X-Spam-Status: No, score=-24.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 684801C0008
X-Rspamd-Server: rspam07
X-HE-Tag: 1796677178-24928
X-HE-Meta: U2FsdGVkX1/mTy4Pm3ZwwUnQcYUVb71sTPcporZewhJz3xhLp5fmQQT+czgvf88nfMiBJaHh2L+CZuPK+hiLA8E6+FZKi98AQUuv10Ox7IsdTmIVSwDesY2uvfRYS7DoCjdiG5nPDvBZqMQvxfgP1mYrbBXFlxtHMoFE5HB+mpIsOfoJw/NWhaY3ipPmj6ssWmDEKxxnMPmyV4CkqoT8orbGU1/rtDvsOeKKC+F7SBQA3eFtt/41uHY61oYBDHc9znsol303cB+nCJJZJBiAu5XnklYyRsx1FjBDHMZBsKmNhXKw/sSGpLDCZcs3Q+Z5z0qyvD9+ASgock/CzsDubSYXoxghVa0SNqyjj/OD8LX1SyS3WdaxJKtkN+eJMpq/gQMApyOvVmmrQLJuW6kzOwJws0CHC1alJrQTS9giqQYtc1xDte+sXqehBZl0oqhY88kRZ0XgnuGuvvPjc9qqOQkSb2x/O0Bwfq01xfQKtAAXdHWnXA8puCBs0JW4fJcyRGnhDya4d+mbqTnHm0rpKDlghbilBKhkeu/pdF1LsAHHtdb5G9mfpnsoe+/agMcz+8jADWkvxGVwPdEn/kk5j6gQSg8DFLw+vXYLeuMsTRU6RiCeyDFhNVEKayHYIyJNEpOt+y2ckrIQFBSB5C0cUJlRrQ1Q1MvMd7b53Tra/PiqLFNV2BOxT5OlHwKdsCTvPBdGQqASKCIPZLqX8V9O93su/chfWq9+dtD834TUsjFncR9b/zTUpemypxYYLpf3eanmQaxMHwtfpdpLAzxa4x7dKdoOWUcmMwLE5UI707KWvsFNhtvZAZT9KfjAuERHwubdj59/+A6bcVp5UEcCLsgI8bdpXT0i5o5UsGX1NzHl/di2WafqDB6OhQhQks7lXU9tqxQMIIY84Ehniawmjiu7BReam8mnjlTGjWA9WbcQB/Yj+mzRHHCCERAWCQtGJDdm/uiCrsV47ZKctAm
 5ZwWH36Y
 93cfIuppjNNS0FDdPtDpuS1Sk2LhCWVlDJZAcUXyeflWlvUPcJa//Ixf/dZFqPflS3UQmmXGHYAnMjuH+sS/zW40pejLMxlOYlwKXydHK/n5u3zo4HTw18X1F+KHCX+XBSaQK6ofdRYpqMQMG4Hdd28364XWjJe5r+bLhZJO/HLL10dqJKsTria9z3fJqjdjfeJC5A64IEzFWTe6/IGzfrLjV4lZqwzVjoF7SqLt0yprzodzUiXuNfRSGxe92YVVLtZSDF8MdSK3qZGJNDS4lG7Fkn2A6he4pfjyLr5QDosgpqzTON88wz0gQdyJHbmVGxuoc/lyMljM4L9Fdjnif5sJyBnJDer8saa3zxV/3dukJOvF8W0H7IOJYXs3usmRo/vbHzSgHRrTzBoTytuvbq2pNa9KUvtgDPF5RAtYTFWKy643XTlksqFO6UWv1dA0+DbpyVHeegpV006uw5nVqO6QZaJbm5X2omB7kg5FcdM1QSbATVAJ9FgjOFwBxvbLmeJ2LXDm8gculfG4kinoGv2TNTg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A task that called vfork() sleeps until the child has released the mm in
mm_release(). But exec_mmap() releases the old mm, then waits for
exec_update_lock and only then switches to the new mm. And exit_mm()
releases the mm and only then drops it. So the parent is woken up while
the child is still on its mm.

It wasn't meant to be that way. When mm_release() was added in 2.2 it
was called after the task had been switched away from the mm. exec only
moved it in front of the switch in 2.5.56 because deactivate_mm() and
the write to the child tid address need the old mm (cf. [1]).

The release has to stay where it is as it can sleep in a page fault for
as long as userspace likes. So take the wakeup out of mm_release(). Wake
up the parent in exec_mmap() once the task has switched to its new mm
and in exit_mm() once it has dropped the mm.

While at it, fix the comment above mm_release(). It hasn't been called
after the mm was removed from the task since 2.5.56.

[1]: https://git.kernel.org/pub/scm/linux/kernel/git/history/history.git/commit/?id=03a85f8e25d52e15112eb5e146e2766337217ed5

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/exec.c                |  3 ++-
 include/linux/sched/mm.h |  4 +++-
 kernel/exit.c            |  7 ++++++-
 kernel/fork.c            | 24 ++++++++++++++----------
 4 files changed, 25 insertions(+), 13 deletions(-)

diff --git a/fs/exec.c b/fs/exec.c
index 1def3165fa51..3cedcbdfedb1 100644
--- a/fs/exec.c
+++ b/fs/exec.c
@@ -851,7 +851,6 @@ static int exec_mmap(struct linux_binprm *bprm,
 	struct mm_struct *old_mm, *active_mm;
 	int ret;
 
-	/* Notify parent that we're no longer interested in the old VM */
 	tsk = current;
 	old_mm = current->mm;
 	/* Clean up futexes and release the mm */
@@ -894,6 +893,8 @@ static int exec_mmap(struct linux_binprm *bprm,
 		mmdrop_lazy_tlb(active_mm);
 	}
 	futex_exec_done(tsk);
+	/* We've left the old mm so a vfork() parent can run again. */
+	complete_vfork_done(tsk);
 	return 0;
 }
 
diff --git a/include/linux/sched/mm.h b/include/linux/sched/mm.h
index d7c6a942aa7e..2adfba621713 100644
--- a/include/linux/sched/mm.h
+++ b/include/linux/sched/mm.h
@@ -158,9 +158,11 @@ extern struct mm_struct *mm_access(struct task_struct *task, unsigned int mode);
 
 /*
  * Remove the current tasks stale references to the old mm_struct on exit() and
- * exec(). Cleans up futexes as well.
+ * exec(). Cleans up futexes as well. A parent that sleeps in vfork() is only
+ * woken up by complete_vfork_done() once the task has left the mm.
  */
 extern void mm_exit_exec_release(struct task_struct *, struct mm_struct *);
+void complete_vfork_done(struct task_struct *tsk);
 
 #ifdef CONFIG_MEMCG
 extern void mm_update_next_owner(struct mm_struct *mm);
diff --git a/kernel/exit.c b/kernel/exit.c
index 38de318a07aa..6120f0dc3b17 100644
--- a/kernel/exit.c
+++ b/kernel/exit.c
@@ -554,8 +554,11 @@ static void exit_mm(void)
 	struct mm_struct *mm = current->mm;
 
 	mm_exit_exec_release(current, mm);
-	if (!mm)
+	if (!mm) {
+		/* kthread_stop() waits for this. */
+		complete_vfork_done(current);
 		return;
+	}
 
 	sched_cache_exit_mm(current);
 
@@ -579,6 +582,8 @@ static void exit_mm(void)
 	enter_lazy_tlb(mm, current);
 	local_irq_enable();
 	task_unlock(current);
+	/* We've left the mm so a vfork() parent can run again. */
+	complete_vfork_done(current);
 	mm_update_next_owner(mm);
 	mmput(mm);
 	if (test_thread_flag(TIF_MEMDIE))
diff --git a/kernel/fork.c b/kernel/fork.c
index 6d7ca36f2611..7981e9e14c84 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -1412,10 +1412,21 @@ struct mm_struct *mm_access(struct task_struct *task, unsigned int mode)
 	return mm;
 }
 
-static void complete_vfork_done(struct task_struct *tsk)
+/**
+ * complete_vfork_done - wake up whoever waits for @tsk in vfork()
+ * @tsk: task that execs or exits
+ *
+ * A parent that sleeps in vfork() must not run before the child is off its
+ * mm. So this is called once @tsk has switched to its new mm in exec or has
+ * dropped its mm in exit. kthread_stop() uses this completion as well.
+ */
+void complete_vfork_done(struct task_struct *tsk)
 {
 	struct completion *vfork;
 
+	if (!tsk->vfork_done)
+		return;
+
 	task_lock(tsk);
 	vfork = tsk->vfork_done;
 	if (likely(vfork)) {
@@ -1449,8 +1460,8 @@ static int wait_for_vfork_done(struct task_struct *child,
  * mmput is called whenever we stop holding onto a mm_struct,
  * error success whatever.
  *
- * mm_release is called after a mm_struct has been removed
- * from the current process.
+ * mm_release is called when the current process is about to
+ * leave a mm_struct in exec or in exit. It's still on it.
  *
  * This difference is important for error handling, when we
  * only half set up a mm_struct for a new process and need to restore
@@ -1482,13 +1493,6 @@ static void mm_release(struct task_struct *tsk, struct mm_struct *mm)
 		}
 		tsk->clear_child_tid = NULL;
 	}
-
-	/*
-	 * All done, finally we can wake up parent and return this mm to him.
-	 * Also kthread_stop() uses this completion for synchronization.
-	 */
-	if (tsk->vfork_done)
-		complete_vfork_done(tsk);
 }
 
 void mm_exit_exec_release(struct task_struct *tsk, struct mm_struct *mm)

-- 
2.53.0


