Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E569D606A335
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 14:55:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FOZGEd9L
Received: by kanga.kvack.org (Postfix)
	id D160C6B05DA; Wed,  9 Dec 2026 09:54:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C9E896B05DB; Wed,  9 Dec 2026 09:54:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B666D6B05DC; Wed,  9 Dec 2026 09:54:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 91F7C6B05DA
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:54:21 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 2DA6240430
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:54:21 +0000 (UTC)
X-FDA: 85524740322.17.65FCE06
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id 60EE6C0018
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:54:19 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FOZGEd9L;
	spf=pass (imf10.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796828059;
	b=s2Ehh2pcTbPGz4T5WZnO6uvX9teNfJkDNWAsK5pxEYtpfAq3M0Dz4HYSakIo0M8plmT1RM
	v/jyorP40CzUCMMeG+G93lwU9r5xtDLYDqti1rkFVjVtL2TPBh4rwGUwdT8Ec1n+7Fn8Lg
	0JkTFleZM/Ob4ezsZGrG3HQUndAV+/Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796828059;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rj+qUVmQu4v+2o67Xc6RY/kx2MPrKU8XP0t+QNStudA=;
	b=p+tTx1vS4Q7vzbJKGvsyni2A7Z/CQ+zmV1tKtyH+sXerlMUxOlOtZke6UKWW34oYl5Txy1
	M9xmjBBNbqiOoyLbk3NnCO6Y9MEJxym9PaZqZG6CsNqYWl4PfyqHoVKRk2NCuNJEUE5ugp
	Y8sowyu7qFMjAIG678/dZDKuW0YSj5A=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FOZGEd9L;
	spf=pass (imf10.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AC4AD40985;
	Wed,  9 Dec 2026 14:54:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD0DF1F0092B;
	Wed,  9 Dec 2026 14:54:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796828058;
	bh=rj+qUVmQu4v+2o67Xc6RY/kx2MPrKU8XP0t+QNStudA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=FOZGEd9LSJh6nVQGG7febWss28vCzxOF0vMcUGrtcZJkP2OOX26+qGnB9SgNFnTLD
	 5tk2+t26oZDQNLoFs/YPLuXj5j7XxGbO75IdrUYN2CTig8g8/yBNFEtcOTgqyvj1LO
	 evzB3OkXua6MZxhMZPivtFLdcMj24Jt22ZrV5VlOwgHAQuGa1UOTJ+p0UbqAc0U6Am
	 ToxLf2eiZvudTKGodfXJr51UT8n3UYrh+SXI+yUdKhuDTSDvkBDdGLUPF9OKPdkO5e
	 kqp3dr8a1JSPvUs4P9nMUi6XhTU2lqH61VYR/jD/mmVO0ZQPtPyAnr3uPp/7hxfHxQ
	 qs3yiPeYzGa/A==
From: Christian Brauner <brauner@kernel.org>
Date: Wed, 09 Dec 2026 15:52:08 +0100
Subject: [PATCH RFC v3 25/26] vfork: wake up the parent once the child has
 left the mm
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-work-exec-update_lock-v3-25-c581732d7247@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5379; i=brauner@kernel.org;
 h=from:subject:message-id; bh=wCup3ZdHnHosuBTN/9Wob1l0H920eW0+Qv37W2dW064=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGWs7IBoAoC7JZSD2mFe3hb6COCdrWLsAWdM93
 YOebDPCWcSJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxlrOwAKCRCOsFbVPuyx
 LcQVD/0Y7E8r+jzIzg96dHtSLZEjlEKDxOtkNWyP6AQ0Omo87Tj+FdAK5Qx1diEE3ZBYoq7iCP5
 T0fN1PJlG6I6VGxg6fkIUMeL7tGPl08dFb0hk3WhJMcElVr5X0H1SixboRHcrsTHSKrsshiiqy4
 btV13bFUeNNC4hZ9qv/4thD5aouuhpZmTAnpgGmQk+agEdDkN9ALo9aorTjnCbeviOyhiMkpkkV
 iowAFiBT4eeHSMdhUi5zSDGDF1EDWo9YXtuBX+nZyodDRXd/HcMFTd9kv+84Kne9irw9abZW21M
 SCa1lAPI5XywxUpRdoyltX4k7RLQlJA+kpYX+XwRg8O0H0+fP7GJe4KTE33YvnqFa6cFZKhao1C
 bRZboB3Xu1w6Q+Ux1/Cf9xmx339fKk+rr3yNAJQTxJ2aiqkzFnIq31HbDryGZ+JOmTo8GaOAIrh
 7y6xAiYDBZdOMR1GyoNi6C3bSHhizKxKcjHe0cjTTIpGOoNped6hrliUzpr56hbliL4Z2vnKSiw
 PTUDJm+W0oU3me6+v+dI/cVaoAc+4AN379xtb0Ae1sbPA1x6h3whQiomcLY6R0jxAsbLa8emcsp
 iLTsFmaDgnQknheOg8R8bC3d2jiDkOV7jbaqOXWLeZ2+RG7Lf9F9kbh1ccejhDA328t+eGTtZww
 A4kzkmCwihFjTHg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Stat-Signature: d7gk5qxytqjkuoe4trpjapqwxsow3ous
X-Rspam-User:
X-Spam-Status: No, score=-24.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 60EE6C0018
X-Rspamd-Server: rspam01
X-HE-Tag: 1796828059-494057
X-HE-Meta: U2FsdGVkX1/CMoefOLE4fxxyFnYKDbP5JQtrTIWf63bv+IAzjaIYMm5R0Ke0Ktib5slMCqVCAiYzt5t+3XdfKsYwLOnfFDNCXSdwLNEe3bJ96cXGNE+mihVw9wa3KIxEWVRDm3ZPKTMHPTOuyFv2UqH5VsVbK6axmWzzgGRTqopgnCsEXFajgUAg2NCwychA84w/BGITqUuoVINILJTt2GBOKDu6J3PX/vBxMdMDNVS+zoCZo68fsLli9sCDPYkDkXgg5k//OKVWxYTa2EXyeZijmGGwfi+RGKiKA2/dOv+MjnS0jL4ICwEe6JvltDlB2mdGRDHHl/SLAvagO19Vq5wy8xpTU8gv9FhRc9AOm6yJIRauEKw0O+luTH1CUIpPepr9UwN2I4g5+m63VDwiFY03fKSqc164Glgq8/eb8/uaJb+1sj/TLW3tIP+eKwn+ksTanRD95W/YAnLxS9ag/cTIoB0o8AqZYDfhifb33z0bDDDuikQ4NAoWOIdHKEHY7jCf+N2UvAh0M8tb4+gdRXlZlt5s83Z7u3xP85lvtpvb0WciUgeKTBh/pDfwT7cp7h+yria2/nuN5AgpyX+DgP/1mjnJ5BrZOjhhGvci0nrwOnkGLIY/sseDLf11qrXMyOwtMI/3Aq9c0gy4NCfrzQ9+XPciI5kdB4V5uKLckyAQoKFdZpbcNQaAxNnH9Rco3b5G9mdtip7TDWlo2hhqignKooG1wA4+y0jado31Vl6k2nnzYqa4NWOO0C2NqCowHXFQYeREY3JtjtkfRKirzG7g4JZ5T9mLg0gi2jvAI4iucPTU/mujX9n50U8ddEiY8cU7r3JiFHTelqS4Rp/jULCb1VaqwoSZ0dD72YNF4E2LjGAPiFSIJDZE/r8jGWDaOnJC2b0gXUgXzqyGStj+Ig49icwmgU8m61vOLwYgZ9Ma0pZUCdJJoYUOq/6E7tkc7nz2I+QzjqrD3ul7hOv
 OYEfoFS3
 qPlnp2dPVKmyMHQ03C2+9Tuk0KQxQGV/SWZGWZAoHK37kjXw9SKT2z2u3gyGvas8iQnY0L67fXaGTKGfqGNSjIK+RytmJcPv/yRbTQ/OhS8tiGXlLla6heJ1rSHNTAOT40S4uhTbyBR9xKfrGhCbNFG+JWkX3DdWut4qBlVnkfh3SysQZ9gi3AD385ivBsBsNFyv7h57vlXNiJQLyCmJ/B7ZTpFYbGYbh41yiixFa8O92U+H2vUhMNSPgfZcn3oQRCKerShOHXRcvE5n/RsjR6dH/EkHLoMDM2PuWBkRALru4cn8EdpVKUNfkifB83T2f7N2/8pRpb8L9vi3kvvKUmK5RH6z5khaZGe5B9UZuSdjxUoZSswwU0W9DtwMUifE4ea6aFmw1glIwDSRuzvlehTHLgP8bZxsaCbjMWhwvxCZFTPb/TTmkJOrNjfQRBXOxt9Ue2I915JQPRIUWLF4Z/f4xBLaU+8wzUTDlDt9nY9DhidobnZnCZS0muv2IgdyEZt0+dW+QOPF7BJptipxFOVniFQ==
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
index 87ea944d3183..e709b64909a7 100644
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


