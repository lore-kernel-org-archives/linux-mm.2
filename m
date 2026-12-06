Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 71DFE606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 15:59:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=D6ZizTjt
Received: by kanga.kvack.org (Postfix)
	id 56E4E6B05B2; Sun,  6 Dec 2026 10:59:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5452B6B05B3; Sun,  6 Dec 2026 10:59:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 45C506B05B4; Sun,  6 Dec 2026 10:59:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 1B1266B05B2
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 10:59:17 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 9EB61C07C6
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 15:59:11 +0000 (UTC)
X-FDA: 85514017302.07.AE32C92
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	by imf21.hostedemail.com (Postfix) with ESMTP id 652AD1C000B
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 15:59:09 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=D6ZizTjt;
	spf=pass (imf21.hostedemail.com: domain of oleg@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=oleg@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796572749;
	b=zsa4vCNV73pgq/i+ESs4xe8pzqagy+Hu5lhfQSg1PKH4bqolT1c15PZ4dH/6A7iMbjT4AW
	b8M9K9lkS2FDStX2X5qvXHIO/i9ZgsbRGS+9J2jBhVeZX4SH8G5oyBiu5xxg2+uWq8ht8f
	Odhq69duvFuo7i2GthMGo58TO7dMMuo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796572749;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IFJs9FiQ9qI6sPfMJ4UQvHCeahC5LL+nQ3dJzYM8aFM=;
	b=W99FnljZMFQEXqZzgN6p7FPUHBaPJjtTLyMEi0h2nzS08wVr6uFY6EGdOzc0f2H8/2UGE5
	/5rXr4OzKT98qc32IIAgM0ZefTPhNOa8qXkYuBXfyrvhjUi5K4eNwQap4ZVEJb8MoZZhRD
	Gloa0q7bkNb/7SK8H6kS3puPhq1ySL4=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=D6ZizTjt;
	spf=pass (imf21.hostedemail.com: domain of oleg@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=oleg@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796572748;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=IFJs9FiQ9qI6sPfMJ4UQvHCeahC5LL+nQ3dJzYM8aFM=;
	b=D6ZizTjtZt2cG/MwtJWIgE/FAHofJNDy03OnLJEAAklyPEV7j1/DY7CJ/3x/ylomVMBu6p
	UsBj1pDSt9oXqLcVlJgthcv+0+djDLloWC3ciWuIUk3+bS03LKLqnj5vIJOsxbSfGmzJ28
	N5qY+sHkTP3cjJBAyR9Ev4sf0bCip/k=
X-MC-Rep: binary re single
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-445-KxC3eqGVP266BCS1wgPDJw-1; Sun,
 6 Dec 2026 15:59:05 +0000
X-MC-Unique: KxC3eqGVP266BCS1wgPDJw-1
X-Mimecast-MFC-AGG-ID: KxC3eqGVP266BCS1wgPDJw_1796572741
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 51EC61954B19;
	Sun,  6 Dec 2026 15:59:00 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id 4123A345;
	Sun,  6 Dec 2026 15:58:51 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Sun,  6 Dec 2026 16:59:00 +0100 (CET)
Date: Sun, 6 Dec 2026 16:58:50 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Chris Mason <mason@kernel.org>
Cc: brauner@kernel.org, ast@kernel.org, daniel@iogearbox.net,
	andrii@kernel.org, bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Felix Kuehling <Felix.Kuehling@amd.com>,
	amd-gfx@lists.freedesktop.org, akpm@linux-foundation.org,
	peterz@infradead.org, mingo@redhat.com, kees@kernel.org,
	viro@zeniv.linux.org.uk, jack@suse.cz, tj@kernel.org,
	hannes@cmpxchg.org, mkoutny@suse.com, bsingharora@gmail.com,
	eddyz87@gmail.com, memxor@gmail.com, yonghong.song@linux.dev,
	martin.lau@linux.dev, song@kernel.org, jolsa@kernel.org,
	emil@etsalapatis.com, ihor.solodrai@linux.dev,
	sched-ext@lists.linux.dev, cgroups@vger.kernel.org,
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
Subject: [PATCH] introduce signal_struct->group_leader
Message-ID: <axWGOnzsTXMjcyRj@redhat.com>
References: <20261204233428.14861-1-mason@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261204233428.14861-1-mason@kernel.org>
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
X-Mimecast-MFC-PROC-ID: OY67UbeEawGfN0PQopKREnsOXOINtIpdRQi6v4A2Ks4_1796572741
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 652AD1C000B
X-Rspam-User:
X-Stat-Signature: 9fkuy3i9fdac3ihdaij4hc6ya4tiznwd
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796572749-231019
X-HE-Meta: U2FsdGVkX1/bL1Vx73FCoaqPAn3WeEvTx9EgzkmYvdR6wq0cTe2KCn/n4/ZT9/drZO3+HhqvJPaHwwx6J7IxG9sXGJFr1gSCgsYSyRM9YiGyngc6xnj0c9AVtKWlmfZ88DvizqZrer3YhgaVKs/ie/RLy1UJ2DkM++PKMQTs0ybYMTTAfFNND42sWBrVD1/N+os+l4R/TPscbEG/k8SjeGtRasSmNSj5HWD9+mDR/+CZ3M7Xp1u27cmVMd/N25pCMPj37IwHEal5IytwnpDjP68AqrNfmOjWpBqutkU1TcWkbHiZQWW94qSoPhEimbq62pLQExtJHNGTMCZA+KT/hQnh9yvTGbgLKJPI4NuYgCtU1M01xiANYhoxt0C5tR2iDUc3+ETYNYxI4pBbDF4MfZdvfYLFUwjvg/CAAjVTSQsTK+LPeB23cqaKr0UUE0gqKfEBKt6vZGEcAsKcxSUf5if9bUm2jom0ZD0cxb2KX1qX6vKQKcTUOFHspvmYijN5kigspjoloymwXZg2bQ3qp0EfDYa/KXI+NAiZYMeImELzF21vZiHE9dh3+QJQJcmpHyqaa3XCneWSPCfIOeHo66VgyYvj1N3qbXjhTUCj5c8tOJ5pKFP3/tEcPop1cuJXjyBvQ1ixafUsCzH2pKdy54NlY36K3XVMDTs6tLux44tzkJEoXpxkyNDiNnzy6VNm9CQ5QsyMdppIwg1mETOhADHTM31Vj2f0YG/QpmL9Juzd9FDXnyIcs0zclFOMtnnfIKpgadf/YVg/9gL521i+pH0744rzQRmDDertq9spxuxJ34jV9Ym2b3YOzPleFYE7bC5xpms/jMSVBAA5tpCNhLv6A5szPF6QKiCgFap1dyTJIiyoP0btj6qBmcZIwMuUl3CGtQm+RajHAuk9ZzJkBrWgFGwX+oO44UwGoZWiM1dmTlYILJDa2Jox4ES06u27ld5MAYCQHIzMo92kyIW
 Ut6DUjsL
 /8kRCzH6/b9RY2D83GACW0hjYG6KONIWaQM3WBdWhRScKA5fJoWrP3iEWonNlnsyDPOs0pJgEAcv9dvN5c2yYUPgHOwG9LPwT15Zr2QJZgMGezgzEBu1rldoI90fTreaDaYdt/GwFpuTGnLGilkKpUn9huVioaf2K7EQM7ADkoKKYCecyjSLL5ieg0T/o7ifxF3THpN7mC/cVTG990dfYy8L+adCAjgAKWQmfDRz5DPUSApbeXVSJ7X7B4OEEuvgMDFlRsRwvjn4mh4KBRofpKJv4IdjF1cveyTJJdhCPQMfa2mrJFyl2VullnfDG7xYvRibBkpJHl/KhKIU5N1pjNGlthYlNhxz/8nz9cOxZ69m32wywSdXmiG3iRQgFBl8DdZ7OMI967OEeAOjtgh+UcOSbrSkrBxJYwNKavB5tufU6lTlRXbRa7H8/yXH8SmSQlwsfNryMHZQqza5pl303lXj+6Lo3JRXzmUwqtEQYb5s2FmPNPf7kuY61exWjsJTRm1tcbkD0IiMnPx2UTstkrsr4ONQjls/Agj2dlr4rBAaNY6wuX84QGHyNKoF58i9ffoC8H7RhaJGZeuxw0k5XxA9ee/+rzrsnoNKQQtO/CBnfY+g2DebicgOWxrw7rdGbHaUyI+QechEpiIjtsnwJW4Dp1Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

which currently "mirrors" task_struct->group_leader pointers. Once we
change the current users of ->group_leader to use task_group_leader()
we can kill the task_struct->group_leader member.

Not for inclusion, just a draft to get an early review from AI.
I am sure I missed something, I didn't even try to check this patch,
not to mention test it.

Why. task->group_leader points to nowhere if task exits, and people
often use it incorrectly. For example bacct_add_tsk() does

	delta = now_ns - tsk->group_leader->start_time;

and tsk->group_leader can already be freed. With this patch it can do

	scoped_guard (rcu)
		delta = now_ns - task_group_leader(tsk)->start_time;

task_group_leader(tsk) always returns an rcu-safe pointer.

If same_thread_group(tsk, current) == T than this pointer is stable
and can be dereferenced lockless.

Otherwise, it must be dereferenced under rcu/tasklist and its
->usage may be zero if the leader has already exited.

NOTE! the patch moves cgroup_task_free() from __put_task_struct() to
free_task() to ensure that signal->group_leader still has ->cgroups
even if it has alredy exited/reaped but there is another reference
to its sub-thread which keeps ->signal.

Is it fine? In particular in the err paths in copy_process() ?
Is it enough?

Signed-off-by: Oleg Nesterov <oleg@redhat.com>
---
 fs/exec.c                    |  1 +
 include/linux/sched/signal.h |  9 +++++++++
 init/init_task.c             |  1 +
 kernel/fork.c                | 20 ++++++++++++++++----
 4 files changed, 27 insertions(+), 4 deletions(-)

diff --git a/fs/exec.c b/fs/exec.c
index 8d2b14e1d455..9030fc6919d4 100644
--- a/fs/exec.c
+++ b/fs/exec.c
@@ -1015,6 +1015,7 @@ static int de_thread(struct task_struct *tsk)
 		list_replace_rcu(&leader->tasks, &tsk->tasks);
 		list_replace_init(&leader->sibling, &tsk->sibling);
 
+		rcu_assign_pointer(sig->group_leader, tsk);
 		tsk->group_leader = tsk;
 		leader->group_leader = tsk;
 
diff --git a/include/linux/sched/signal.h b/include/linux/sched/signal.h
index 85c71db615e3..357e1b5b22b1 100644
--- a/include/linux/sched/signal.h
+++ b/include/linux/sched/signal.h
@@ -99,6 +99,9 @@ struct signal_struct {
 	int			quick_threads;
 	struct list_head	thread_head;
 
+	// rcu-safe but ->usage can be 0
+	struct task_struct      *group_leader;
+
 	wait_queue_head_t	wait_chldexit;	/* for wait4() */
 
 	/* current thread group signal load-balancing target: */
@@ -256,6 +259,12 @@ struct signal_struct {
 						 */
 } __randomize_layout;
 
+static inline struct task_struct *task_group_leader(const struct task_struct *p)
+{
+	// assert same_thread_group() || rcu || tasklist
+	return rcu_dereference_raw(p->signal->group_leader);
+}
+
 /*
  * Bits in flags field of signal_struct.
  */
diff --git a/init/init_task.c b/init/init_task.c
index ce7c2b07d855..7bef6abd6ab2 100644
--- a/init/init_task.c
+++ b/init/init_task.c
@@ -21,6 +21,7 @@
 
 static struct signal_struct init_signals = {
 	.nr_threads	= 1,
+	.group_leader	= &init_task,
 	.thread_head	= LIST_HEAD_INIT(init_task.thread_node),
 	.wait_chldexit	= __WAIT_QUEUE_HEAD_INITIALIZER(init_signals.wait_chldexit),
 	.shared_pending	= {
diff --git a/kernel/fork.c b/kernel/fork.c
index d55a7d21a8fb..127ab96408f8 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -532,6 +532,10 @@ void put_task_stack(struct task_struct *tsk)
 
 void free_task(struct task_struct *tsk)
 {
+	// false if called by bad_fork_free:
+	if (tsk->exit_state)
+		cgroup_task_free(tsk);
+
 #ifdef CONFIG_SECCOMP
 	WARN_ON_ONCE(tsk->seccomp.filter);
 #endif
@@ -775,26 +779,33 @@ static inline void free_signal_struct(struct signal_struct *sig)
 
 static inline void put_signal_struct(struct signal_struct *sig)
 {
-	if (refcount_dec_and_test(&sig->sigcnt))
+	if (refcount_dec_and_test(&sig->sigcnt)) {
+		// can't do this in free_signal_struct()
+		free_task(READ_ONCE(sig->group_leader));
 		free_signal_struct(sig);
+	}
 }
 
 void __put_task_struct(struct task_struct *tsk)
 {
+	bool free;
+
 	WARN_ON(!tsk->exit_state);
 	WARN_ON(refcount_read(&tsk->usage));
 	WARN_ON(tsk == current);
 
 	unwind_task_free(tsk);
 	io_uring_free(tsk);
-	cgroup_task_free(tsk);
 	task_numa_free(tsk, true);
 	security_task_free(tsk);
 	exit_creds(tsk);
 	delayacct_tsk_free(tsk);
-	put_signal_struct(tsk->signal);
 	sched_core_free(tsk);
-	free_task(tsk);
+	// Explain why this check can't be false positive/negative
+	free = rcu_access_pointer(tsk->signal->group_leader) != tsk;
+	put_signal_struct(tsk->signal);
+	if (free)
+		free_task(tsk);
 }
 EXPORT_SYMBOL_GPL(__put_task_struct);
 
@@ -1770,6 +1781,7 @@ static int copy_signal(u64 clone_flags, struct task_struct *tsk)
 	atomic_set(&sig->live, 1);
 	refcount_set(&sig->sigcnt, 1);
 
+	RCU_INIT_POINTER(sig->group_leader, tsk);
 	/* list_add(thread_node, thread_head) without INIT_LIST_HEAD() */
 	sig->thread_head = (struct list_head)LIST_HEAD_INIT(tsk->thread_node);
 	tsk->thread_node = (struct list_head)LIST_HEAD_INIT(sig->thread_head);
-- 
2.55.0



