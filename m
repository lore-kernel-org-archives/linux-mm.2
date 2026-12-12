Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 76620606A691
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 01:30:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BsBWCH6q
Received: by kanga.kvack.org (Postfix)
	id ED88A6B05B4; Fri, 11 Dec 2026 20:30:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E1BEB6B05B6; Fri, 11 Dec 2026 20:30:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CB53D6B05B9; Fri, 11 Dec 2026 20:30:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4E5016B05B4
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 20:30:36 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id AE2C380C1F
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 01:30:35 +0000 (UTC)
X-FDA: 85533601230.19.BEF32DE
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf29.hostedemail.com (Postfix) with ESMTP id F2ABA12000E
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 01:30:33 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BsBWCH6q;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of tj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797039034;
	b=ZTBTTwwQUVKgjgXUY0WBuc/vusO0suVBFG+zBKUZ9S364VIBFVJvUA7YFEsa2YLSolxiGx
	mLmbw8AQq8XGIIB7DNsbTUBsEno9hb/HEoqj/9KFslpIxzokDLUN83x+YCEHewX5d2XUJG
	ddOcNqPS2hfy2kXoaPN1Tb1BQHZFfkY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797039034;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4QROdpp8st7MhFWIZoc20v3yy3VjG4JT/zMKWbpAXWc=;
	b=DVSu6Q1Bfgyjv08xyKFjma6CXEKQ/bw09X1dG8EA2FlutRPUPtlxe5fa9epXhXB3WrhcgN
	QF0RhhFCjY0heQYlPwLoZFawyNqEiQ52LRtnCAHduK5xbb0l2dxWTccVJjwjjTdf0fUdm6
	2hWz5wWKVv0zpxzAgoZVcto6S1jSCx8=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BsBWCH6q;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of tj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C553240495;
	Sat, 12 Dec 2026 01:30:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 803A11F01569;
	Sat, 12 Dec 2026 01:30:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797039031;
	bh=4QROdpp8st7MhFWIZoc20v3yy3VjG4JT/zMKWbpAXWc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BsBWCH6q05Lgw9zNhnYibRRBJKCi+i3QlE0IYipjqJAluSjQIjYwJgNSLx7ZmwnIU
	 A6j/yYj1+o4A64d5iD5/slXwQ5rLa9xGmXiJIEowB3wiqxx0P9LeSSctc0dffz5Hiy
	 AnN7lI47s9P+jrLXr4WPrImePNkAXzLuNrk4MbUm1EXBW1/9iisO2UaaFROF1nOyiW
	 KI7O92C/FpZH3r4BA369MhpQNETHnD/JJThOEvy7oQG49FyhefdlMiD2XSx9WEFo2u
	 YyrJZxCNpNHJ++hwCeAJpKMkzrO8nW3Y+RWWCDDF5Np67KjK345yC5rWy5kdt8SRZu
	 93fs+IQfN5Eiw==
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
Subject: [PATCH 02/13] cgroup: Use signal_struct to track which css_set a process belongs to
Date: Fri, 11 Dec 2026 15:30:17 -1000
Message-ID: <20261212013028.2105011-3-tj@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212013028.2105011-1-tj@kernel.org>
References: <20261212013028.2105011-1-tj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: F2ABA12000E
X-Stat-Signature: hqxkwbhxqygawawkijeoc7toxa6u1a5p
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797039033-211660
X-HE-Meta: U2FsdGVkX1+RZsJ1Lx1RVlGa78puvw5tYqbuKme7+gpxCdmjw1g1usaAW4vuyphpPiSNk4M487DM89/mIz+VddjN8WDOQ5RmFPrB6P/GAu8zkpzi+PmMb3veRbtFItn/iPN33aFSoBzBPs42KnY5SIN+qsqWMkIWYPT0xoVqQiNIaa7ypbfKo6WAvkSa+/oYltq9K1ZWyq6ttlXeIqbvfCzcWB0DnoQZYsXlSgTieMNB6ugrS+rCbvP9dU9LXqCPwhzHwz3SL67Ae4Ne4nktHdMU1XFnHrYh+LAOAkQOlX+aqSJ1pusgLC5nh79NSfPDIvB0B0S8daTaqKxSdEfSUNysS9t+yBDz+Wt0xRYDnTgU+U4MdH66xvh9jGt57xxyxyLU/W/eQyO8lIkShN+jq5uaw7FhGfvrIe1PcehZg2ZUgEY2TFslv6ItcHGGv2aJwifXT+RywhAK6XBSQjl79PU8iPe08kCz6KOLQcep2uT4HL+aemhTk99ZPIs3LuhtyMZfeXslrywJ5iRZG4u9A/iiJiJZCEBHioTwWztnkwqXUxI5w9NHk430HoZOyq+lT+77Wf2V/VSgiQJY0jAlh5aBy7XaD7NDamXD9bCXLAfUwKgfT7YOQUmhT7LNsv3Bqlv9j1t4UdUWQ+B1VWH7gJjNRn24+YYp4UqorkklMwO2KdtogLvP1IE3iUBN3vUONJpHGpfR8MEuwsbEVSuPyRetEqVtei0EytN88auWhygc9IX3TalIjFgQIjxM4AR4l4mvsiHRcHM6sECYbLgsq9JPpJNqkGbO6cL2WAz//l33EXoaq/tpe9xLrzqQMPqV3TLqaCP/uM/OLUJjz1xGyS2IYxyWUkmfEttVzUgzWMRlFTz/W+FmjdNqDC4rww3BtQnYTr00AjhMInVqf1raB13w3+5wuPZx3C/6WZGtzOBgu4HP8qJBrr4kF2d2OZzw0gDN5WuFs5adcCQ1tGH
 xdqTb942
 OFyPih3lM3NiU2FxTVa3oa0y/m2nfMHXNrEgO+H04cGcLHcGh1/BapVzSk5dbyJstk+88N/N9Cz0aX2GfhtEIAbj8k4KU0aETbzeisznurwMVnq+xoaqR9iQtMnneLvkoF4aeJIG+SG8VMhdjofELu4Gl3UxXeLerRQfA+bXjuNzGX3CdtyFM7ArK/GXhahWpnw4Wp1p9w2yN3uzP7giSOybEYiZecV4eAP8zB4RkRDNH1JgP2lbnOIzFde0/yU4Tz6jKHBJqB/kxeWq9YCzpJCOtAXf8dErR1UZm5DXbh0VPdlEMFjCI3hRbpH4B99zj2qr40snx3YPQnzbRWwtLHHN0NeMdUoaoHJw8mbZZ/opemJmcxsb/+Xz/xnwrgspcOmQj14te9AlwnMZ85R1nEPmKxZ2GJLBA4/Kd4y1ecFJU/9Ws017wQm7G1Pl9Twe9gBpQdG46hG1lIkZmmIdJldnnLeY1yZvN+VGTklxicW4pM0KcOJj/db5HX1cpnMbXdX06zNImtvhea6V++T4hPfazOQrbOFyfPcId9c0bq+JmTFKFilrZRBPrEKzJ+hgVJ33kQ2PrXB5xbfbTAn9upWCDVIJBCo4A590W/g9koPg9U0TkT1BcZdTKTs/ZC/B+BDnw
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

Nothing reads the membership yet.

Reported-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
Link: https://lore.kernel.org/all/20261124033547.2373352-1-zhanxusheng1024@gmail.com/
Signed-off-by: Tejun Heo <tj@kernel.org>
Cc: Oleg Nesterov <oleg@redhat.com>
---
 include/linux/cgroup-defs.h     |  6 ++++
 include/linux/cgroup.h          | 58 +++++++++++++++++++++++++++++++++
 include/linux/sched/signal.h    |  9 +++++
 kernel/cgroup/cgroup-internal.h |  2 --
 kernel/cgroup/cgroup.c          | 50 ++++++++++++++++++++++++++++
 kernel/cgroup/debug.c           | 14 +++++---
 kernel/fork.c                   |  2 ++
 7 files changed, 135 insertions(+), 6 deletions(-)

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
index f3c65991acac..da54d86d9070 100644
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
 
@@ -607,6 +610,59 @@ static inline struct cgroup *task_dfl_cgroup(struct task_struct *task)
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
@@ -808,6 +864,7 @@ static inline int cgroupstats_build(struct cgroupstats *stats,
 				    struct dentry *dentry) { return -EINVAL; }
 
 static inline void cgroup_fork(struct task_struct *p) {}
+static inline void cgroup_signal_fork(struct signal_struct *sig) {}
 static inline int cgroup_can_fork(struct task_struct *p,
 				  struct kernel_clone_args *kargs) { return 0; }
 static inline void cgroup_cancel_fork(struct task_struct *p,
@@ -818,6 +875,7 @@ static inline void cgroup_task_exit(struct task_struct *p) {}
 static inline void cgroup_task_dead(struct task_struct *p) {}
 static inline void cgroup_task_release(struct task_struct *p) {}
 static inline void cgroup_task_free(struct task_struct *p) {}
+static inline void cgroup_signal_free(struct signal_struct *sig) {}
 
 static inline int cgroup_init_early(void) { return 0; }
 static inline int cgroup_init(void) { return 0; }
diff --git a/include/linux/sched/signal.h b/include/linux/sched/signal.h
index 612be9ebd1b5..ddf4ce315168 100644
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
index 674eaa56caf6..9940621091c4 100644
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
@@ -1791,6 +1792,7 @@ static int copy_signal(u64 clone_flags, struct task_struct *tsk)
 #ifdef CONFIG_CGROUPS
 	init_rwsem(&sig->cgroup_threadgroup_rwsem);
 #endif
+	cgroup_signal_fork(sig);
 
 	sig->oom_score_adj = current->signal->oom_score_adj;
 	sig->oom_score_adj_min = current->signal->oom_score_adj_min;
-- 
2.56.1


