Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7BD2460A6F54
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 20:54:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IxotXfGA
Received: by kanga.kvack.org (Postfix)
	id EC8DB6B05B4; Tue, 15 Dec 2026 15:53:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E520D6B05B5; Tue, 15 Dec 2026 15:53:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D678A6B05B6; Tue, 15 Dec 2026 15:53:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 90C656B05B4
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 15:53:48 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id BDFDFC084B
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 20:53:47 +0000 (UTC)
X-FDA: 85547418894.30.98F993A
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf03.hostedemail.com (Postfix) with ESMTP id 1D59520015
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 20:53:45 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IxotXfGA;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of tj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797368026;
	b=KjOihGlHFiKCWJK0XBRgO6HNnt4oZxnvx3T25s8UPy1wwIYWe/9yaJw7Bu+9U7dsm6fS/w
	99r+Zomi3D53HIX8o8NjoKwsvv6YKiE+c8sukKCNbTP+8J6GRrcfSSyIbrE4zDQzKHXkkU
	P7lFDjm26p3KVjYYlo2pLmrWHX96Vjs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797368026;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8vuIQlPkmX8/acpmpj8hci1YMzs+bO+O/BYs1vvTCe0=;
	b=zHIc2X6eBWaUvHyjlQnz4j+DEa2Va8EG2NIcF2aVFrrery270oa5MC/J9ul6+BsvQNgoxB
	s7BLOVKwakSl2xlb8Wa1vcYulvp5OBpTZXXgtvBG3JeadzadH+gEP9/ICEpAeIuKRcC8wW
	FMy5jGJSe/B+UOzpAU4Fm5wfrBCLvbg=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IxotXfGA;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of tj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 831F6620E8;
	Tue, 15 Dec 2026 20:53:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A1C11F01564;
	Tue, 15 Dec 2026 20:53:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797368025;
	bh=8vuIQlPkmX8/acpmpj8hci1YMzs+bO+O/BYs1vvTCe0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IxotXfGAtFaw0l8fVMDKIIFUgNct/g5cSouqdXBTFBaGVWR2v5Kiy3brB1KYd3Rin
	 wgc3y5TntfVMafe5Pqb1f1H94BiiR+FcGOAPTsN4OgKRFBWDIfeu8Hw1jO5ksSnclL
	 owmrtI6cDulv9QWHIUHnz5M90BowN7WVOxziAS+QOnQszHvBD8gk+RGBAj8GyirSQE
	 Hx/EB4i+UdnAAoeWYr/eCNw4y8wgxBLiOsEkPZYqBkLJOewHJHi8rfBcxqB9votjp6
	 y1KGEYIyJ3WvU5KWD/Pc8O3iRSIH+w1GtA8bud5jBehAS4HGToeIqLygol7DXyGAWh
	 /Wr122Mf4KEnA==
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
	Zhan Xusheng <zhanxusheng1024@gmail.com>,
	Tejun Heo <tj@kernel.org>
Subject: [PATCH 02/13] cgroup: Use signal_struct to track which css_set a process belongs to
Date: Tue, 15 Dec 2026 10:53:31 -1000
Message-ID: <20261215205342.1042564-3-tj@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215205342.1042564-1-tj@kernel.org>
References: <20261215205342.1042564-1-tj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: mfeotjt7x1mc56yj77h8p1oswx83g6em
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 1D59520015
X-Rspamd-Server: rspam07
X-HE-Tag: 1797368025-909264
X-HE-Meta: U2FsdGVkX18O81FiVJVqoNRljh6mOIa6kRi07fz/ck02/2zG8oLqBzgdebZ68oqbU/vq7xLaTw67BKIsWlgijb766WeMUP8YzGFlxUePKDjmj8xlRCg3BVFNGrEJvkq4wCXJ+wAU0VAijPgfr7P/kXpc+ReTiZGLZ3xJ1n8VUy8/mDi6uTD0JvXWrZqleBTQ6K7Lod3bDvU18utDj1L0O0F+K9YU/qqOn3zWFOlBr8T7H/XPQqZGsxI+SC6s/GXc08HG4oZ3btDAwm1yS6EH7t4fHRDs4S4rt1Zz+nrVxNRj0VrEUJmNJ4bHsAojWN61UY3bPe3sS4l993p5NrELMlkMxhOGfDNZTJfuR3ny2zIbPllzSILOmnAIHZKZja+wOH5H9e9ZAJ6oa2q5XZMrIS4fnM46sIfQayfsAiaOrZhYg3sqa7U3wJrlTUkVIn7i3WgTJmAgHw8+AMDVMtrPt1uWESaJ0a7IWn3eDCZR4W7Uo9ZielmMdhCYSJrSOPqjCVc/5DobMWm/4JgGDBZN9SeohflXK2Y/KIKu8esavsqSi3llbBf+vaR24hVUY/4eh2AH3uYCRMkiz8HSJwHa04nMUe4Lz0T950TrF8oFyGlEej2swHhemDHeIDn0hKXSM7dyC8ARXPGHkA+UxsKZZiVTca3mQK/YuNZj/pCw/n1T2MIz8u6rE2W6pKMSRKgzWyJNVl0fVYU/u3m7ixCZO/HwZYiSvh43J9SjO2HOyWCLlJV60cJVsy58DECGXKh1yEe0CJDsh6PY0hot3VQunY9VGORHAJeimS5Xiiv45kzokOCG2NEPyVdbT9y6uT+MhoagZzjrhnxQKyGdQRzlOu6iN3qh93PjbZc/4DiD43ojUACjy/Tfj7dAprQ7e8f3JWX09x+mn+em89wKz7YoyAvzXDEkSw21KZI7JP8E2UFJlDSat76YwxyffxXFspG5PpH9pmnbNJWdx/iVeLq
 QBF1D/kT
 A9KQEeyIBzhqzKLEEh5cHbrJ9QKpKRC1FzkvPlquTFKtYj7y5waJAmNfOESExV6s+vQMLN+Vrnius+EdS8m65S9TTKvfInu6V01pB/XhH96nRhbB2iuTLX8P0yiVOPLW2vZWl4KQQFxhG+KdFrWBbX3q1ZzIUX/sFVAKxvwtKijJ2kFFNdkKO85jckgeRVhvD63cLCP/F+I7SMonVrJ+3rbUhmxPViSYOlb5PbHBwfHx8HAe32Ff9QWYiY2YrkufBUQk1jmU1RppSXqAM2ggwZLZHMWl9U3HSnoD2oqOnFzq0A/CZqZ+DEYExCedvK7ZZnMuAzdds690OTlmN3Dq6TkyTkL5h14rbC/Ld96NFOHF7xNgOcZPvyOZBV6+VyTMKilw/0iO2LX8IkwpIClp5Hhkfl82w79Bv22QZ90ymJX0dAKd4CkJTYHxFw9BoxnFlxilSK7bklXXbUR4F1IzykpPMa5PpJf5CtAlCLYd0Q7YskG5i5DPtnqOc+oZl6tbJHqaG8Jo529g8241cs0Gw0DTYXjDIZHYUCc2/WoWRlKSQBKlAMkhkXo/RJiZMWPX5LoceR3ym3+l4hAvnBwnUDU80uk8u63kItesUR8lPK+4oBr1X26fLuWoVjg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

cgroup tracks membership per task. Each task points to a css_set and is on
its task list. On cgroup2, resource domains are per process though. Outside
of threaded subtrees, all threads of a process are in the same cgroup,
resources such as memory are consumed by the process rather than by one of
its threads, and the primary interface, cgroup.procs, lists and moves
processes.

As cgroup has nothing which stands for the process, it uses the thread group
leader in its place. A process is in the cgroup which its leader is in, and
a walk over the processes of a cgroup is a walk over the leaders.

That breaks down when the leader exits while other threads live on. An
exiting task is not migrated, so a cgroup.procs write or a
cgroup.subtree_control change moves the live threads and leaves the leader
behind. From then on, the process is where its leader was left and not where
it runs.

- cgroup.procs of the cgroup which the process was moved to doesn't list it,
  and the one it was moved out of still does.

- The memcg OOM killer finds its victims by walking the processes of a
  cgroup. An OOM in the cgroup which the process runs in can't find it, and
  one in the cgroup it left can pick it.

A task_struct can't stand for a process. The leader can exit early and is
replaced by exec from another thread. signal_struct can. All threads of a
process share one, and it lasts as long as the thread group does.

Use signal_struct to give the process a membership of its own. Link it to a
css_set, the domain css_set of the process's live tasks, and move it when a
migration changes that of a task. As an exiting task isn't migrated, the
process follows the tasks which are, and stays where it is once no live task
is left.

On cgroup1 hierarchies, the tasks of a process can be moved one by one and
to different cgroups. Such a process has no one cgroup which it is in and
any choice is wrong for some of its tasks. The process follows the task
which was migrated last.

Tasks keep their own css_sets and nothing changes for controllers.

- In a threaded subtree, the tasks of a process can be in different cgroups.
  Their css_sets all point to the same domain css_set, which is the one the
  process is linked to, so the process stays put while its threads move
  inside the subtree. Exec from a non-leader thread needs nothing either as
  the new leader's domain css_set is where the process already is.

- The process stays linked until its signal_struct is freed, which can be
  after its tasks are gone from the css_set task lists. ->cset_nr_tasks
  counts the tasks which are still on them.

The process holds a reference on its css_set. Count it in the debug
controller's accounting of css_set references.

cgroup_signal_fork(), which initializes the new fields, also takes over
initializing ->cgroup_threadgroup_rwsem from copy_signal() and init_signals.

Nothing reads the membership yet.

v2: Initialize ->cgroup_threadgroup_rwsem in cgroup_signal_fork() (Oleg).

Reported-and-tested-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
Link: https://lore.kernel.org/all/20261124033547.2373352-1-zhanxusheng1024@gmail.com/
Signed-off-by: Tejun Heo <tj@kernel.org>
Cc: Oleg Nesterov <oleg@redhat.com>
---
 include/linux/cgroup-defs.h     |  6 ++++
 include/linux/cgroup.h          | 59 +++++++++++++++++++++++++++++++++
 include/linux/sched/signal.h    |  9 +++++
 init/init_task.c                |  3 --
 kernel/cgroup/cgroup-internal.h |  2 --
 kernel/cgroup/cgroup.c          | 50 ++++++++++++++++++++++++++++
 kernel/cgroup/debug.c           | 14 +++++---
 kernel/fork.c                   |  5 ++-
 8 files changed, 136 insertions(+), 12 deletions(-)

diff --git a/include/linux/cgroup-defs.h b/include/linux/cgroup-defs.h
index 01b7b6ae1a07..858c615ff0c8 100644
--- a/include/linux/cgroup-defs.h
+++ b/include/linux/cgroup-defs.h
@@ -320,6 +320,12 @@ struct css_set {
 	struct list_head mg_tasks;
 	struct list_head dying_tasks;
 
+	/*
+	 * The signal_structs of the processes which belong to this css_set,
+	 * linked through ->cset_node. Protected by css_set_lock.
+	 */
+	struct list_head procs;
+
 	/* all css_task_iters currently walking this cset */
 	struct list_head task_iters;
 
diff --git a/include/linux/cgroup.h b/include/linux/cgroup.h
index f3c65991acac..d965b894393a 100644
--- a/include/linux/cgroup.h
+++ b/include/linux/cgroup.h
@@ -10,6 +10,7 @@
  */
 
 #include <linux/sched.h>
+#include <linux/sched/signal.h>
 #include <linux/nodemask.h>
 #include <linux/list.h>
 #include <linux/rculist.h>
@@ -183,6 +184,8 @@ void cgroup_task_dead(struct task_struct *p);
 void cgroup_task_release(struct task_struct *p);
 void cgroup_task_free(struct task_struct *p);
 
+void put_css_set_locked(struct css_set *cset);
+
 int cgroup_init_early(void);
 int cgroup_init(void);
 
@@ -607,6 +610,60 @@ static inline struct cgroup *task_dfl_cgroup(struct task_struct *task)
 	return task_css_set(task)->dfl_cgrp;
 }
 
+/**
+ * signal_css_set - Obtain the css_set a process belongs to
+ * @sig: the signal_struct of the process
+ *
+ * The css_set of a process is tracked separately from those of its tasks and
+ * tells which cgroup the process is in.
+ *
+ * It is the domain css_set of the process's live tasks, which is the same for
+ * all of them on cgroup2, and changes when a migration changes that of a task.
+ * Exiting tasks aren't migrated, so the process stays where it is once no live
+ * task is left.
+ *
+ * The pointer is RCU protected and changes under css_set_lock. It is
+ * init_css_set until cgroup_post_fork() links the process, and stays so for an
+ * idle task, which is never linked.
+ */
+static inline struct css_set *signal_css_set(struct signal_struct *sig)
+{
+	return rcu_dereference_all(sig->css_set);
+}
+
+/**
+ * cgroup_signal_fork - Initialize the cgroup fields of a new signal_struct
+ * @sig: the signal_struct of the new process
+ *
+ * Like a new task, @sig points to init_css_set without being linked to it until
+ * cgroup_post_fork(). An idle task's signal_struct stays that way.
+ */
+static inline void cgroup_signal_fork(struct signal_struct *sig)
+{
+	init_rwsem(&sig->cgroup_threadgroup_rwsem);
+	RCU_INIT_POINTER(sig->css_set, &init_css_set);
+	INIT_LIST_HEAD(&sig->cset_node);
+}
+
+/**
+ * cgroup_signal_free - Unlink a process from its css_set
+ * @sig: the signal_struct being freed
+ *
+ * @sig is not linked if the fork which allocated it failed or if it belongs
+ * to an idle task.
+ */
+static inline void cgroup_signal_free(struct signal_struct *sig)
+{
+	if (list_empty(&sig->cset_node))
+		return;
+
+	WARN_ON_ONCE(sig->cset_nr_tasks);
+
+	guard(spinlock_irqsave)(&css_set_lock);
+	list_del(&sig->cset_node);
+	put_css_set_locked(signal_css_set(sig));
+}
+
 static inline struct cgroup *cgroup_parent(struct cgroup *cgrp)
 {
 	struct cgroup_subsys_state *parent_css = cgrp->self.parent;
@@ -808,6 +865,7 @@ static inline int cgroupstats_build(struct cgroupstats *stats,
 				    struct dentry *dentry) { return -EINVAL; }
 
 static inline void cgroup_fork(struct task_struct *p) {}
+static inline void cgroup_signal_fork(struct signal_struct *sig) {}
 static inline int cgroup_can_fork(struct task_struct *p,
 				  struct kernel_clone_args *kargs) { return 0; }
 static inline void cgroup_cancel_fork(struct task_struct *p,
@@ -818,6 +876,7 @@ static inline void cgroup_task_exit(struct task_struct *p) {}
 static inline void cgroup_task_dead(struct task_struct *p) {}
 static inline void cgroup_task_release(struct task_struct *p) {}
 static inline void cgroup_task_free(struct task_struct *p) {}
+static inline void cgroup_signal_free(struct signal_struct *sig) {}
 
 static inline int cgroup_init_early(void) { return 0; }
 static inline int cgroup_init(void) { return 0; }
diff --git a/include/linux/sched/signal.h b/include/linux/sched/signal.h
index 8804580416ad..ab2b48bc4963 100644
--- a/include/linux/sched/signal.h
+++ b/include/linux/sched/signal.h
@@ -230,6 +230,15 @@ struct signal_struct {
 
 #ifdef CONFIG_CGROUPS
 	struct rw_semaphore cgroup_threadgroup_rwsem;
+
+	/*
+	 * The css_set the process belongs to and the node on its ->procs.
+	 * Protected by css_set_lock. See cgroup_post_fork().
+	 */
+	struct css_set __rcu *css_set;
+	struct list_head cset_node;
+	/* the number of tasks on css_set task lists, see cgroup_post_fork() */
+	int cset_nr_tasks;
 #endif
 
 	/*
diff --git a/init/init_task.c b/init/init_task.c
index ce7c2b07d855..4be56ef7d84e 100644
--- a/init/init_task.c
+++ b/init/init_task.c
@@ -29,9 +29,6 @@ static struct signal_struct init_signals = {
 	},
 	.multiprocess	= HLIST_HEAD_INIT,
 	.rlim		= INIT_RLIMITS,
-#ifdef CONFIG_CGROUPS
-	.cgroup_threadgroup_rwsem	= __RWSEM_INITIALIZER(init_signals.cgroup_threadgroup_rwsem),
-#endif
 	.cred_guard_mutex = __MUTEX_INITIALIZER(init_signals.cred_guard_mutex),
 	.exec_update_lock = __RWSEM_INITIALIZER(init_signals.exec_update_lock),
 #ifdef CONFIG_POSIX_TIMERS
diff --git a/kernel/cgroup/cgroup-internal.h b/kernel/cgroup/cgroup-internal.h
index 8c6da05ee9bb..1b86bba4e18a 100644
--- a/kernel/cgroup/cgroup-internal.h
+++ b/kernel/cgroup/cgroup-internal.h
@@ -189,8 +189,6 @@ static inline bool notify_on_release(const struct cgroup *cgrp)
 	return test_bit(CGRP_NOTIFY_ON_RELEASE, &cgrp->flags);
 }
 
-void put_css_set_locked(struct css_set *cset);
-
 static inline void put_css_set(struct css_set *cset)
 {
 	unsigned long flags;
diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
index aa745ca1853d..93a8e6164381 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -721,6 +721,7 @@ struct css_set init_css_set = {
 	.tasks			= LIST_HEAD_INIT(init_css_set.tasks),
 	.mg_tasks		= LIST_HEAD_INIT(init_css_set.mg_tasks),
 	.dying_tasks		= LIST_HEAD_INIT(init_css_set.dying_tasks),
+	.procs			= LIST_HEAD_INIT(init_css_set.procs),
 	.task_iters		= LIST_HEAD_INIT(init_css_set.task_iters),
 	.threaded_csets		= LIST_HEAD_INIT(init_css_set.threaded_csets),
 	.cgrp_links		= LIST_HEAD_INIT(init_css_set.cgrp_links),
@@ -955,6 +956,39 @@ static void css_set_move_task(struct task_struct *task,
 	}
 }
 
+/**
+ * css_set_move_proc - Move a process to the domain of a css_set
+ * @sig: the signal_struct of the process to move
+ * @to_cset: the css_set whose domain css_set to move it to
+ *
+ * Called for every task which is migrated, with the css_set the task is moving
+ * to. See signal_css_set() for where a process belongs.
+ *
+ * On cgroup2, all tasks of a process have the same domain css_set, so following
+ * any of them is following the process. On cgroup1 hierarchies, the tasks of a
+ * process can be moved one by one and to different cgroups. A process then has
+ * no one cgroup which it is in, and whichever its css_set points to is wrong
+ * for some of its tasks. It follows the task which was migrated last, which is
+ * as good as any other including the leader. Those css_sets differ only in
+ * their cgroup1 memberships, so the process is still in the right cgroup on
+ * cgroup2.
+ */
+static void css_set_move_proc(struct signal_struct *sig, struct css_set *to_cset)
+{
+	struct css_set *from_cset = signal_css_set(sig);
+
+	lockdep_assert_held(&css_set_lock);
+
+	to_cset = to_cset->dom_cset;
+	if (from_cset == to_cset)
+		return;
+
+	get_css_set(to_cset);
+	rcu_assign_pointer(sig->css_set, to_cset);
+	list_move_tail(&sig->cset_node, &to_cset->procs);
+	put_css_set_locked(from_cset);
+}
+
 /*
  * Hash table of css_sets, for finding an existing one. The key is the csses and
  * the cgroup on the default hierarchy. css_sets which only differ in their
@@ -1430,6 +1464,7 @@ static struct css_set *find_css_set(struct css_set *old_cset,
 	INIT_LIST_HEAD(&cset->tasks);
 	INIT_LIST_HEAD(&cset->mg_tasks);
 	INIT_LIST_HEAD(&cset->dying_tasks);
+	INIT_LIST_HEAD(&cset->procs);
 	INIT_LIST_HEAD(&cset->task_iters);
 	INIT_LIST_HEAD(&cset->threaded_csets);
 	INIT_LIST_HEAD(&cset->cgrp_links);
@@ -2983,6 +3018,7 @@ static int cgroup_migrate_execute(struct cgroup_mgctx *mgctx)
 			css_set_add_nr_tasks(to_cset, 1);
 			css_set_move_task(task, from_cset, to_cset, true);
 			css_set_add_nr_tasks(from_cset, -1);
+			css_set_move_proc(task->signal, to_cset);
 			/*
 			 * If the source or destination cgroup is frozen,
 			 * the task might require to change its state.
@@ -6756,6 +6792,7 @@ int __init cgroup_init_early(void)
 	cgrp_dfl_root.cgrp.self.flags |= CSS_NO_REF;
 
 	RCU_INIT_POINTER(init_task.cgroups, &init_css_set);
+	cgroup_signal_fork(init_task.signal);
 
 	for_each_subsys(ss, i) {
 		WARN(!ss->css_alloc || !ss->css_free || ss->name || ss->id,
@@ -7372,6 +7409,18 @@ void cgroup_post_fork(struct task_struct *child,
 		WARN_ON_ONCE(!list_empty(&child->cg_list));
 		css_set_add_nr_tasks(cset, 1);
 		css_set_move_task(child, NULL, cset, false);
+
+		/*
+		 * A process stays linked to a css_set until its signal_struct
+		 * is freed. ->cset_nr_tasks counts its tasks on css_set task
+		 * lists, which are the ones the controllers see.
+		 */
+		if (!(kargs->flags & CLONE_THREAD)) {
+			get_css_set(cset->dom_cset);
+			rcu_assign_pointer(child->signal->css_set, cset->dom_cset);
+			list_add_tail(&child->signal->cset_node, &cset->dom_cset->procs);
+		}
+		child->signal->cset_nr_tasks++;
 	} else {
 		put_css_set(cset);
 		cset = NULL;
@@ -7462,6 +7511,7 @@ static void do_cgroup_task_dead(struct task_struct *tsk)
 	cset = task_css_set(tsk);
 	css_set_move_task(tsk, cset, NULL, false);
 	css_set_add_nr_tasks(cset, -1);
+	tsk->signal->cset_nr_tasks--;
 	/* matches the signal->live check in css_task_iter_advance() */
 	if (thread_group_leader(tsk) && atomic_read(&tsk->signal->live))
 		list_add_tail(&tsk->cg_list, &cset->dying_tasks);
diff --git a/kernel/cgroup/debug.c b/kernel/cgroup/debug.c
index aba243b5fd5f..c530a635ccde 100644
--- a/kernel/cgroup/debug.c
+++ b/kernel/cgroup/debug.c
@@ -37,6 +37,12 @@ static u64 debug_taskcount_read(struct cgroup_subsys_state *css,
 	return cgroup_task_count(css->cgroup);
 }
 
+/* the references that the tasks and processes of @cset hold on it */
+static int css_set_nr_member_refs(struct css_set *cset)
+{
+	return cset->nr_tasks + list_count_nodes(&cset->procs);
+}
+
 static int current_css_set_read(struct seq_file *seq, void *v)
 {
 	struct kernfs_open_file *of = seq->private;
@@ -52,8 +58,8 @@ static int current_css_set_read(struct seq_file *seq, void *v)
 	cset = task_css_set(current);
 	refcnt = refcount_read(&cset->refcount);
 	seq_printf(seq, "css_set %p %d", cset, refcnt);
-	if (refcnt > cset->nr_tasks)
-		seq_printf(seq, " +%d", refcnt - cset->nr_tasks);
+	if (refcnt > css_set_nr_member_refs(cset))
+		seq_printf(seq, " +%d", refcnt - css_set_nr_member_refs(cset));
 	seq_puts(seq, "\n");
 
 	/*
@@ -142,8 +148,8 @@ static int cgroup_css_links_read(struct seq_file *seq, void *v)
 			}
 		} else {
 			seq_printf(seq, " %d", refcnt);
-			if (refcnt - cset->nr_tasks > 0) {
-				int extra = refcnt - cset->nr_tasks;
+			if (refcnt - css_set_nr_member_refs(cset) > 0) {
+				int extra = refcnt - css_set_nr_member_refs(cset);
 
 				seq_printf(seq, " +%d", extra);
 				/*
diff --git a/kernel/fork.c b/kernel/fork.c
index 674eaa56caf6..267b5ec8a99a 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -764,6 +764,7 @@ static inline void free_signal_struct(struct signal_struct *sig)
 {
 	taskstats_tgid_free(sig);
 	sched_autogroup_exit(sig);
+	cgroup_signal_free(sig);
 	/*
 	 * __mmdrop is not safe to call from softirq context on x86 due to
 	 * pgd_dtor so postpone it to the async context
@@ -1788,9 +1789,7 @@ static int copy_signal(u64 clone_flags, struct task_struct *tsk)
 	tty_audit_fork(sig);
 	sched_autogroup_fork(sig);
 
-#ifdef CONFIG_CGROUPS
-	init_rwsem(&sig->cgroup_threadgroup_rwsem);
-#endif
+	cgroup_signal_fork(sig);
 
 	sig->oom_score_adj = current->signal->oom_score_adj;
 	sig->oom_score_adj_min = current->signal->oom_score_adj_min;
-- 
2.56.1


