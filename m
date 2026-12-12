Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8D329606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 01:31:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UQ7UmTwf
Received: by kanga.kvack.org (Postfix)
	id 5B8316B05C2; Fri, 11 Dec 2026 20:30:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4C4AA6B05C3; Fri, 11 Dec 2026 20:30:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3666E6B05C4; Fri, 11 Dec 2026 20:30:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 040666B05C2
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 20:30:46 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 6F280120BBB
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 01:30:45 +0000 (UTC)
X-FDA: 85533601650.10.93BF9BB
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id CAE6A8000C
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 01:30:43 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UQ7UmTwf;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of tj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797039044;
	b=cJpqlYO013fboofZ/Cxm5YCeHRH17MbP2mReYq0hwnGEhhoolAX/tmR4E2MttadxCorqlt
	9dslE9c6dv2z8Z5z+hd8nFPKpmrToNnIoZEnriaFrs6LdZLAXNVjQ531QhGyD3Zqb/goVR
	GbGfPw89S5N+0POAVCzomC494hWq2Hs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797039044;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=17OIJd1jHMIKf8mMMs6QpwdbuT8heyS3BjfCXbPSFso=;
	b=rDmAmFvU81ElyV7c+W4mowUKPlIALPcpzAB1H2iWIsfaJKW1rPF4g6fZWqtoLD7dDRS8Ct
	EZihsowI4sk8LDHvdQwyxGREhQiaOhhV8SEaBXe1RQzdwHsgjrt5TzjO8thZMPPYMCo0xn
	iJmK5Ktmb1csy2FA9pHr3dstkxNNwEw=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UQ7UmTwf;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of tj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CF88241A12;
	Sat, 12 Dec 2026 01:30:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C5A91F01569;
	Sat, 12 Dec 2026 01:30:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797039042;
	bh=17OIJd1jHMIKf8mMMs6QpwdbuT8heyS3BjfCXbPSFso=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UQ7UmTwfsfyLxQgecI6Hq2BhyZw2IZlvrEjnOji2Ktk0PgUkz701CAyINDq6PR1ys
	 iMXkRDSUDlbynauKTm616dNMwbUAQNCAoErTQ8RcqcePGKI0qDF9l3dv0r8RYFWxB1
	 sFAqGdQ6uof/I+YRFX2RWaDluPyMxYsulpqulvdWsCQ2Ku8wCtacnWfup00dmVZEbf
	 hB+yAGHHFrQ5+TFgLHRoz01w9nt4bx8fI6jl9EUkereAEeOwC1+MkjouxA7ufShc6W
	 KT02Ju/orYx2z5rvPm+R3Mdt2DaoMiln8LPo7IvsA5WuqHymmuJG/Dhdm2GVCSiSJA
	 +euVef1rudQIQ==
From: Tejun Heo <tj@kernel.org>
To: Johannes Weiner <hannes@cmpxchg.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>
Cc: cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	bpf@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	Oleg Nesterov <oleg@redhat.com>,
	Zhan Xusheng <zhanxusheng@xiaomi.com>,
	Tejun Heo <tj@kernel.org>
Subject: [PATCH 13/13] cgroup: Remove CSS_TASK_ITER_PROCS and css_set->dying_tasks
Date: Fri, 11 Dec 2026 15:30:28 -1000
Message-ID: <20261212013028.2105011-14-tj@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212013028.2105011-1-tj@kernel.org>
References: <20261212013028.2105011-1-tj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: yz31hc3f83b1i67ahzefwr7ehk3ipba8
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: CAE6A8000C
X-HE-Tag: 1797039043-24910
X-HE-Meta: U2FsdGVkX18SshE4WzDg/Q47mJVFIXi+WMgctIhJQi0x6Sx1ReWhanMvIVAXzWE6XSIIOBvGLJG0K1yebSahLgxwKg/z4rp1ZCXWO4P0fKa0PLLwVr+cDNJEHjLUgnIotVcV0/ragMz5qdz7jt54Axu731BuuQbJzpDrb//ADZItYu0IB6B3gWd0mvOwGSqZ1KL/40e7PLy/qugG3CkNCF+UKgdq24lmcj8Kl8zVuJ0Gsv6farcU1y+3ticfROcxUOyByU3zb8SBzU9c2hRCvdyycUFjN6zc7SsWi8ESKNeqaJi0+XMMqNVritrglP58Qtd8dcjXIqy9VGrlWtVXxqNOq/EeEkGd2iVG1T7GYAw2ghYwIPyVmHu8rWtIjk27WT5tI/u8o2+l9uDDFCWStLzeQw9orCiBGKCJB6HDi5ARypoURiBIu9EfXEGtX87M4HQ2RqJxo7i+La4UD67KOSttW+kW0D7WRz2edwol8q4JUaLc7MAMHnIr2i2epcfD19CwytZKW0koYijVzvg0LgGom+E0j8ITon1ccPq0dW4h3B9uU1XGXKioci52DzdIkXgqijH1M5M4d33L+ZW5QrHHxYTdgedrCwNiUrHRyJtQRO4KIr1A1yavNAqI6MBwuHW/XnixRGIRm6D84Mjaxru6bg4Mr1mEVRs5Y9b4/Xgto4qJjz8aFbEfjwWAN8Ax0N7HLtdYsq+RyxWjWFJkaFBNwQtL7urnAowl5+GJYNkeS8DJ77mgzlfEhx7TKgG49fR9vlGwUmzDNLQn/g0K/bf9wk4eTTfM2mOPuplHn4Y2PBGAfgSmfrth86XZ60NDE+xTICFaCtiJXdbtAyoGFkWinMud8wOy8hnORAAxrcvFgWsyuiucyEZHiHag6qvN8OHXbqiA/lnckvDju1dOMMBpSHe/QGrvfDLWGu/5PLu8/4iIlwxxt5OQoNA21FFBixiogtocWoxCeiPvoPc
 PLTxYy8A
 Q6PwD4kdqCKrgeuqhWvDU9fTwP3Cioq1bJDA4s8XLFpPzgL9GVtahYlBPfnQHfohO2O7iInQPDmDoDC7zOwdviUGfZKL4KlDx9Op/CdoQiKN9q6Sq5unnRExr7vfINY6l19bxaYT8uX/DDJxYgESiRXmIEfBXQjtxQPzEOXAo/6cKZOf0tfnDCFCT/RdI9JuMR2QGJEHcsQwD/KXyE06q8RLSXLu9wRSH/aT+2kOqWc8QB6LW5la06Arm9dSufWVDSIj9oc0J83NZMGe5/ocTBlm9aM5hByR/kU+CB1vDw/ky5doD7OaRgX6KmWU3pdQZoRqFhO0CPzJ0BbfazCppcd9lUXaJUjfdLuU6guzChgAnpZ8ESlzv9iL6owNcnRo6VmkYiZey4oN9+ASkp1AH4C876fNYwwkLPLbWh8rXQ/UCw2heHeP9n6RNaUO4L9tQqG+r52CT0+hrUq5yBUJNMnJUbRnfA3J89D8A+BXdoCLvMK1/XY2WuiENgTmL+9u1XGf8
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Processes are walked with css_proc_iter and CSS_TASK_ITER_PROCS has no users
left. Remove it. css_set->dying_tasks only existed to keep a dead leader
with live threads visible to such walks, so remove it too. A dead leader now
leaves the css_set lists like any other task. The remaining walks see the
same tasks as before, as a walk without the flag always skipped
->dying_tasks.

A task is taken off the lists by cgroup_task_dead() while it is still
referenced, so a task that css_task_iter_next() finds always has a
reference. The tryget and the retry loop which 057dac23d329 ("cgroup: Avoid
iteration of dying tasks with zero refcount") added go back to a plain get.

->cur_tasks_head of css_task_iter only told ->dying_tasks apart and goes
away too, and with it css_task_iter_advance_css_set(), which is down to
setting it.

Signed-off-by: Tejun Heo <tj@kernel.org>
---
 include/linux/cgroup-defs.h |  1 -
 include/linux/cgroup.h      |  2 -
 kernel/cgroup/cgroup.c      | 88 ++++++-------------------------------
 3 files changed, 13 insertions(+), 78 deletions(-)

diff --git a/include/linux/cgroup-defs.h b/include/linux/cgroup-defs.h
index db5bb39a6fed..1eeab85784e2 100644
--- a/include/linux/cgroup-defs.h
+++ b/include/linux/cgroup-defs.h
@@ -318,7 +318,6 @@ struct css_set {
 	 */
 	struct list_head tasks;
 	struct list_head mg_tasks;
-	struct list_head dying_tasks;
 
 	/*
 	 * The signal_structs of the processes which belong to this css_set,
diff --git a/include/linux/cgroup.h b/include/linux/cgroup.h
index e6c15e904bd9..5c71ce58da33 100644
--- a/include/linux/cgroup.h
+++ b/include/linux/cgroup.h
@@ -52,7 +52,6 @@ struct kernel_clone_args;
 #define CGROUP_HAS_SUBSYS_CONFIG	(CGROUP_SUBSYS_COUNT > 0)
 
 enum css_task_iter_flags {
-	CSS_TASK_ITER_PROCS    = (1U << 0),  /* walk only threadgroup leaders */
 	CSS_TASK_ITER_THREADED = (1U << 1),  /* walk all threaded css_sets in the domain */
 	CSS_TASK_ITER_WITH_DEAD = (1U << 2),  /* include exiting tasks */
 };
@@ -91,7 +90,6 @@ struct css_task_iter {
 	struct css_set_iter		csi;
 	unsigned int			flags;
 
-	struct list_head		*cur_tasks_head;
 	struct task_struct		*cur_task;
 };
 
diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
index c288d68ae941..dbad6a0d3a8e 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -718,7 +718,6 @@ struct css_set init_css_set = {
 	.dom_cset		= &init_css_set,
 	.tasks			= LIST_HEAD_INIT(init_css_set.tasks),
 	.mg_tasks		= LIST_HEAD_INIT(init_css_set.mg_tasks),
-	.dying_tasks		= LIST_HEAD_INIT(init_css_set.dying_tasks),
 	.procs			= LIST_HEAD_INIT(init_css_set.procs),
 	.cset_iters		= LIST_HEAD_INIT(init_css_set.cset_iters),
 	.threaded_csets		= LIST_HEAD_INIT(init_css_set.threaded_csets),
@@ -1460,7 +1459,6 @@ static struct css_set *find_css_set(struct css_set *old_cset,
 	cset->dom_cset = cset;
 	INIT_LIST_HEAD(&cset->tasks);
 	INIT_LIST_HEAD(&cset->mg_tasks);
-	INIT_LIST_HEAD(&cset->dying_tasks);
 	INIT_LIST_HEAD(&cset->procs);
 	INIT_LIST_HEAD(&cset->cset_iters);
 	INIT_LIST_HEAD(&cset->threaded_csets);
@@ -5470,28 +5468,6 @@ static void css_set_iter_end(struct css_set_iter *csi)
 		put_css_set(csi->cur_dcset);
 }
 
-/**
- * css_task_iter_advance_css_set - advance a task iterator to the next css_set
- * @it: the iterator to advance
- *
- * Advance @it to the next css_set to walk.
- */
-static void css_task_iter_advance_css_set(struct css_task_iter *it)
-{
-	struct css_set *cset;
-
-	lockdep_assert_held(&css_set_lock);
-
-	/*
-	 * This starts @it on ->tasks whether it has tasks or not.
-	 * css_task_iter_advance() moves on from an empty list like it does from
-	 * one it is done with.
-	 */
-	cset = css_set_iter_next(&it->csi);
-	if (cset)
-		it->cur_tasks_head = &cset->tasks;
-}
-
 /**
  * css_task_iter_advance - Advance a task iterator by one task
  * @it: the iterator to advance
@@ -5514,19 +5490,13 @@ static struct task_struct *css_task_iter_advance(struct css_task_iter *it)
 		return NULL;
 
 	/*
-	 * We go through cset tasks, mg_tasks and dying_tasks, when consumed we
-	 * move onto the next cset.
+	 * Walk ->tasks and then ->mg_tasks of the css_set, then move on to the
+	 * next css_set.
 	 */
-	if (it->csi.pos == &it->csi.cur_cset->tasks) {
-		it->cur_tasks_head = &it->csi.cur_cset->mg_tasks;
-		it->csi.pos = it->cur_tasks_head->next;
-	}
+	if (it->csi.pos == &it->csi.cur_cset->tasks)
+		it->csi.pos = it->csi.cur_cset->mg_tasks.next;
 	if (it->csi.pos == &it->csi.cur_cset->mg_tasks) {
-		it->cur_tasks_head = &it->csi.cur_cset->dying_tasks;
-		it->csi.pos = it->cur_tasks_head->next;
-	}
-	if (it->csi.pos == &it->csi.cur_cset->dying_tasks) {
-		css_task_iter_advance_css_set(it);
+		css_set_iter_next(&it->csi);
 		goto repeat;
 	}
 
@@ -5534,29 +5504,14 @@ static struct task_struct *css_task_iter_advance(struct css_task_iter *it)
 	it->csi.pos = it->csi.pos->next;
 
 	/*
-	 * Hide tasks that are exiting but not yet removed by default. Keep
-	 * zombie leaders with live threads visible. Usages that need to walk
-	 * every existing task can opt out via CSS_TASK_ITER_WITH_DEAD.
+	 * Hide tasks that are exiting but not yet removed by default. Usages
+	 * that need to walk every existing task can opt out via
+	 * CSS_TASK_ITER_WITH_DEAD.
 	 */
 	if (!(it->flags & CSS_TASK_ITER_WITH_DEAD) &&
 	    (task->flags & PF_EXITING) && !atomic_read(&task->signal->live))
 		goto repeat;
 
-	if (it->flags & CSS_TASK_ITER_PROCS) {
-		/* if PROCS, skip over tasks which aren't group leaders */
-		if (!thread_group_leader(task))
-			goto repeat;
-
-		/* and dying leaders w/o live member threads */
-		if (it->cur_tasks_head == &it->csi.cur_cset->dying_tasks &&
-		    !atomic_read(&task->signal->live))
-			goto repeat;
-	} else {
-		/* skip all dying ones */
-		if (it->cur_tasks_head == &it->csi.cur_cset->dying_tasks)
-			goto repeat;
-	}
-
 	return task;
 }
 
@@ -5583,7 +5538,7 @@ void css_task_iter_start(struct cgroup_subsys_state *css, unsigned int flags,
 	it->flags = flags;
 	css_set_iter_start(&it->csi, css, flags & CSS_TASK_ITER_THREADED,
 			   offsetof(struct css_set, tasks));
-	css_task_iter_advance_css_set(it);
+	css_set_iter_next(&it->csi);
 
 	spin_unlock_irqrestore(&css_set_lock, irqflags);
 }
@@ -5608,14 +5563,9 @@ struct task_struct *css_task_iter_next(struct css_task_iter *it)
 
 	spin_lock_irqsave(&css_set_lock, irqflags);
 
-	while ((task = css_task_iter_advance(it))) {
-		/* a task on dying_tasks with zero refcount is only valid for
-		 * RCU readers, not even interesting for
-		 * CSS_TASK_ITER_WITH_DEAD, find another one */
-		it->cur_task = tryget_task_struct(task);
-		if (it->cur_task)
-			break;
-	}
+	task = css_task_iter_advance(it);
+	if (task)
+		it->cur_task = get_task_struct(task);
 
 	spin_unlock_irqrestore(&css_set_lock, irqflags);
 
@@ -7710,9 +7660,6 @@ static void do_cgroup_task_dead(struct task_struct *tsk)
 	css_set_move_task(tsk, cset, NULL, false);
 	css_set_add_nr_tasks(cset, -1);
 	tsk->signal->cset_nr_tasks--;
-	/* matches the signal->live check in css_task_iter_advance() */
-	if (thread_group_leader(tsk) && atomic_read(&tsk->signal->live))
-		list_add_tail(&tsk->cg_list, &cset->dying_tasks);
 
 	if (dl_task(tsk))
 		dec_dl_tasks_cs(tsk);
@@ -7795,16 +7742,7 @@ void cgroup_task_release(struct task_struct *task)
 
 void cgroup_task_free(struct task_struct *task)
 {
-	struct css_set *cset = task_css_set(task);
-
-	if (!list_empty(&task->cg_list)) {
-		spin_lock_irq(&css_set_lock);
-		css_set_skip_iters(task_css_set(task), &task->cg_list);
-		list_del_init(&task->cg_list);
-		spin_unlock_irq(&css_set_lock);
-	}
-
-	put_css_set(cset);
+	put_css_set(task_css_set(task));
 }
 
 static int __init cgroup_disable(char *str)
-- 
2.56.1


