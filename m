Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D7312606A32C
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 18:41:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BgoGEv6n
Received: by kanga.kvack.org (Postfix)
	id 4936B6B05C1; Fri,  4 Dec 2026 13:41:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3F5746B05C2; Fri,  4 Dec 2026 13:41:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2E41B6B05C3; Fri,  4 Dec 2026 13:41:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id EDE026B05C1
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 13:41:24 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 56A87160565
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 18:41:24 +0000 (UTC)
X-FDA: 85507168488.11.1454F7E
Received: from mta0.migadu.com (out-58.mta0.migadu.com [91.218.175.58])
	by imf13.hostedemail.com (Postfix) with ESMTP id 508822000D
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 18:41:22 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=BgoGEv6n;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf13.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.58 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796409682;
	b=bUIYyBFVeIpmVUhEB2Da1CVOGbVsoFBIDueuoQL+wZ8tWkRmPdrymocMrm9AvogJk0j+z6
	ORZKZaXO897D+hG01w3Z3C0P2aWzHYzRr9jK/SL9p+x5zEIJldDTcRhBGlAqgBaN0614Ks
	vb2xcpBGZgPu74Oz6zrne3/nrKigVKw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796409682;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=J3FFmpO455H0c/xC7jG5Xc46xyiDdHO+qPItfVcBsrY=;
	b=WOdRNF7nxsWB4hJcorkF5bElp7vhsXTpEifRArOO6FPuGaK0OzHSNhg5NBiHzu+D3FJUHr
	GSF6+DkbdQ8efk2GReVUv0k2WkeQsHrhYgG93+7xdwufDvmenJO1EmJ0qhBIYdX/jk1YhI
	vA0cwtkhUdZsmLsnchL3Q0mEUbopqAY=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=BgoGEv6n;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf13.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.58 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=xUuUM+xN7DeEfTHeaN6rww6tcE3kPEiTrFjLen3LbFg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796409681; v=1; x=1797014481;
 b=BgoGEv6n/baN0ASOiwF66RDCW8yXwa2elev5MTJG1XrNuJyglhmy1NT/RhsElwiWfZx5RnvA
 iI3+tcgBYP2IVRBIIxpzI7xeAmp94+UQLq4tHBM0KNnmh3pwgCJ+jWwIs+I8yDZLf0VO+BbCgrb
 Lkm31/AE996rNQDrEYDCKFLg=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 7b75f543f2df2cdd;
	Fri, 04 Dec 2026 18:41:21 +0000
X-Mizu-Trace-ID: 7b75f543f2df2cdd
X-Migadu-Flow: FLOW_OUT
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Tejun Heo <tj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Koutny <mkoutny@suse.com>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Christian Brauner <brauner@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Suren Baghdasaryan <surenb@google.com>,
	"T . J . Mercier" <tjmercier@google.com>,
	Usama Arif <usama.arif@linux.dev>,
	Meta kernel team <kernel-team@meta.com>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 11/12] cgroup: don't hold cgroup_mutex for cgroup.kill
Date: Fri,  4 Dec 2026 10:40:40 -0800
Message-ID: <20261204184041.1489976-12-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261204184041.1489976-1-shakeel.butt@linux.dev>
References: <20261204184041.1489976-1-shakeel.butt@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 508822000D
X-Stat-Signature: edouxii79k6xrhzwwrng7ajnpxnmhe59
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796409682-133275
X-HE-Meta: U2FsdGVkX1/GPLfSC1baKPN9aFvzGZy5ld7y/W3t2B5neuKjrW3D6WTeFfTXNek1IvXMtGdaP3RKUUV1mAGELtaEMKd1YI3X4ur+8ot7LYSfaF54l0tQ/RPNSkBRu4mBiOtpZ2J5mnHUOHDxP8JefW0L/CcINiREC0OdIV0IYq3X8nKfwe/fvjFjTfbuH1eurrB8M7VaPoijJpN2m/am+GaK5Ja3PLP30dhu6It0Sb8GA7KP60PpSmFLsv/ZSq7/ZbH2mEWZvBY9cuIdYYcZMhbhHP4Obij9vabHUZoytVtWUypzmgr/ntcV4aqfw/05/fcMF3HWsmqm2HuVmVUHrqqqwHDzAMgZ7f1hqICeW0PshuxA+Z2TuevpGYL9zfQrzSc+4Nagiv/CVIam799yeaKkNcw8RdvY2MUsIQpL5ohmsW62iQe71O2pcNeN/e88Vn6oG3WScqvDncg62jBfBrWaUOieHeuSovz71AwW74TXSWcJrf3dhmGF2Eqsc1Vzk8MQvyulq1r2Sgku3c+AgLjRb6MBtCEp2u+LgoZWM0+2IbTIRuMQyhBje3NuwgwPyV7bJUJvuN58o0ah9XyMxKk92IPgV0cTqNrb8wn+uNc7ws7WEFLF79SkAznSoKvc5Mcf5ajRmBGYpHhP/HHVZqRBH5CdyfRzH+6EzYHJcM6izlgeINeQGqSUXOK3b6nAm24MFakUpolWXePngBUkDnBxu+vKMDBNSnfEZVgdVF+R3YuTuUx032rvq0ykR6fPztZf1kr472DomIrKXSmZkjF/2teJz321wxNXXu7W+ZAGbW1QezG0hQQ1Il5/KaAyMQBiApESfIG4aHcAKo1bF2X04gvW5PNg0PGrSsl8W3g5m/3qEMzxk7lO1Csds9TgNTOVXZmWhwMrGyIO7rN9D/WidRziIUj7kUsRQEA0XbGXPuM0aS2EJgCoYgpg66e3hnIfQYuvtzLVTnRsxeH
 MiGJGTx6
 7eF4tuuL3CdkNcGrlC9zJR/+blp7QqwXeeMdv4ufvo4jkJDYkTCqG8pSxiHaOXo0qrC0aM9pZR7QW1IriPm8yz8rDVToXzLry1kBe5Ol1wk34V91iAPbrA2IG+TeCjpabZ3FycovuMeuHp8najrIvC+E88pOt490qy3aTkJSLs9cmckU/t+bkmLH/SJM0ur5XQGh37MhNbqKJzGQy2aRrgS7eoeMDzjEmowFJJU2bCdNVkjwBgBsRUmA5dwdkuFOlBMRjua50tf+Hskq5V7p/TiIz76XOB5jDE62ZpuzceC4QzBntciICQ39j8GMF35M67boJGFghfCd7HvnU+wyvLfF8LhIgtIa1kjTg6VprM0TScG48R6vaG2/tu7CStrahIqYs8NHpWFt3ZgUm7Y8HKl/7ikuCbs+FwNsbj6aiQ/xeVhjXyRapseIVLyyovCZD/juETahpI6NjaO5TeLfIuNUhhL3VsMyyB29QZ1yVE50diNLTY5idcAS47hdVwk872xMbTowy4SRT61N9TAyTihuk9L7nhgzUojlm
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

cgroup.kill holds cgroup_mutex while it signals every task in the subtree.
It is often used when the system is already in trouble, so it should not
wait for other cgroup operations, and they should not wait for it.

cgroup_mutex kept the cgroup and its subtree stable, and blocked
migrations, CLONE_INTO_CGROUP forks and switches to threaded during the
kill. Replace it:

 - Pin the cgroup with cgroup_kn_break_active(), which also drops the
   kernfs active reference so that rmdir doesn't wait for the kill. rmdir
   can now remove the cgroup during the kill. The reference keeps the
   cgroup in memory, the walk skips removed cgroups, and kernfs lets the
   write outlive the removal of its file. Commit 071d8e4c2a3b ("kernfs:
   Relax constraint in draining guard") removed a warning that this
   overlap could trigger. Walk the subtree under RCU, pin each cgroup
   while its tasks are killed, and skip empty subtrees.

 - Count the running kills in the top cgroup (nr_subtree_kills). When a
   task leaves a css_set in a subtree being killed,
   cgroup_migrate_execute() kills it. This covers moves out of the
   subtree, moves inside it, and css_set changes from controller changes.
   Tasks that move in are left alone. A list of running kills lets
   migrations skip the check when no kill runs.

 - The walk sends SIGKILL from the writer, and a pid namespace init
   ignores it unless the writer is outside the init's pid namespace. In
   cgroup_migrate_execute(), current is the migrating task instead. So
   each kill records its writer's pid, and a task that leaves the subtree
   gets a forced SIGKILL only if one of the writers is outside its pid
   namespace. Otherwise a pid namespace init is left alone, as the walk
   would leave it. cgroup_post_fork() decides the same way for a child it
   kills: the parent can be a thread of a pid namespace init, and with
   CLONE_THREAD and CLONE_INTO_CGROUP the child can land in a cgroup that
   the walk has already passed.

 - Kill a CLONE_INTO_CGROUP child if its parent's subtree was being killed
   at any time during the fork.

 - Several kills can now walk one cgroup at once. Instead of an odd
   kill_seq, bump it when a walk starts and when it ends, and count the
   walks in nr_killing.

 - Only an empty cgroup can switch to threaded, but threads from outside
   could join it while a kill of it still runs, and the checks above
   would kill their whole process. The switch also moves the threaded
   cgroups below the cgroup into the new domain. So the switch fails with
   EBUSY while the cgroup, or a cgroup below it, is being killed.
   cgroup.kill returns right away for an empty subtree, which has nothing
   to kill, and nothing can enter the subtree during the switch, so no
   such kill can start during the switch. A CGRP_THREADED flag is set
   under css_set_lock when the switch succeeds, and cgroup.kill fails with
   EOPNOTSUPP if the cgroup or one of its ancestors has it. cgroup.kill
   checks for a removed cgroup in the same section.

The walk relies on the task iterator to return every task that stays in
a cgroup during the walk. This needs "cgroup: don't lose a task in
css_task_iter when a migration fails".

Document that a process moved out of the tree or inside it during a kill
is killed, and so is a CLONE_INTO_CGROUP child that a process in the tree
creates outside of it. Also document that a process moved in may or may
not be killed, and the new EBUSY.

Tested in a VM, with sleeps added by a debug patch that is not part of
this series. Tasks moved inside or out of the subtree, and a
CLONE_INTO_CGROUP child of a task in it, all died, and so did a task
whose migration failed during the walk. A pid namespace init that moved
during a kill died when the kill was written from the host, and survived
when it was written inside its namespace, as it does with the walk. So
did an init whose thread created a thread in a cgroup the walk had
passed and then exited. With the matching check turned off, these tests
failed. A switch to threaded
of the cgroup, or of an ancestor, during a kill failed with EBUSY, and a
kill during a switch that failed returned 0. With the EBUSY check turned
off, an outside thread that joined took its whole process down. The
test_kill and test_core selftests pass with lockdep on.

Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
---
 Documentation/admin-guide/cgroup-v2.rst |  11 +-
 include/linux/cgroup-defs.h             |  18 +-
 include/linux/sched/task.h              |   1 +
 kernel/cgroup/cgroup.c                  | 312 +++++++++++++++++++++---
 4 files changed, 298 insertions(+), 44 deletions(-)

diff --git a/Documentation/admin-guide/cgroup-v2.rst b/Documentation/admin-guide/cgroup-v2.rst
index 9539f3a99a2f..8fa190eaf65f 100644
--- a/Documentation/admin-guide/cgroup-v2.rst
+++ b/Documentation/admin-guide/cgroup-v2.rst
@@ -1057,11 +1057,18 @@ All cgroup core files are prefixed with "cgroup."
 	tree will be killed via SIGKILL.
 
 	Killing a cgroup tree will deal with concurrent forks appropriately and
-	is protected against migrations.
+	is protected against migrations: a process that is moved out of the
+	tree, or between its cgroups, while the tree is being killed is killed
+	as well, and so is a process that a process in the tree creates
+	outside of it with CLONE_INTO_CGROUP.  A process that is moved into
+	the tree, or created in it with CLONE_INTO_CGROUP from outside, while
+	the tree is being killed may or may not be killed.
 
 	In a threaded cgroup, or a cgroup below one, writing this file fails
 	with EOPNOTSUPP as killing cgroups is a process directed operation,
-	i.e. it affects the whole thread-group.
+	i.e. it affects the whole thread-group.  Writing "threaded" to
+	"cgroup.type" fails with EBUSY while the cgroup, or a cgroup below
+	it, is being killed.
 
   cgroup.pressure
 	A read-write single value file that allowed values are "0" and "1".
diff --git a/include/linux/cgroup-defs.h b/include/linux/cgroup-defs.h
index 0dae54b033e9..44e69e784057 100644
--- a/include/linux/cgroup-defs.h
+++ b/include/linux/cgroup-defs.h
@@ -72,6 +72,13 @@ enum {
 
 	/* Cgroup is frozen. */
 	CGRP_FROZEN,
+
+	/*
+	 * cgroup.type is threaded.  Set under css_set_lock when a switch to
+	 * threaded succeeds, so that a kill and the switch exclude each other,
+	 * see cgroup_enable_threaded() and cgroup_in_threaded_subtree().
+	 */
+	CGRP_THREADED,
 };
 
 /* cgroup_root->flags */
@@ -528,11 +535,16 @@ struct cgroup {
 	int nr_threaded_children;	/* # of live threaded child cgroups */
 
 	/*
-	 * Sequence number for cgroup.kill, odd while a kill is walking the
-	 * cgroup's tasks. Incremented with both cgroup_mutex and css_set_lock
-	 * held. Readers hold either one.
+	 * cgroup.kill state, protected by css_set_lock.  A kill bumps
+	 * kill_seq when it starts and when it ends walking this cgroup's
+	 * tasks, and nr_killing counts such walks in progress.
+	 * subtree_kill_seq and nr_subtree_kills do the same for whole kills
+	 * of the subtree rooted here.  See cgroup_kill().
 	 */
 	unsigned int kill_seq;
+	unsigned int nr_killing;
+	unsigned int subtree_kill_seq;
+	unsigned int nr_subtree_kills;
 
 	struct kernfs_node *kn;		/* cgroup kernfs entry */
 	struct cgroup_file procs_file;	/* handle for "cgroup.procs" */
diff --git a/include/linux/sched/task.h b/include/linux/sched/task.h
index 90ed5bc3c7af..bc1c17fcafea 100644
--- a/include/linux/sched/task.h
+++ b/include/linux/sched/task.h
@@ -45,6 +45,7 @@ struct kernel_clone_args {
 	struct cgroup *cgrp;
 	struct css_set *cset;
 	unsigned int kill_seq;
+	unsigned int subtree_kill_seq;
 };
 
 /*
diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
index 644bc653b180..070d15f4031d 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -2635,6 +2635,116 @@ void cgroup_attach_unlock(enum cgroup_attach_lock_mode lock_mode,
 	cpus_read_unlock();
 }
 
+/*
+ * A cgroup.kill write in progress.  It lives on the writer's stack and is on
+ * cgroup_kills, which is protected by css_set_lock.
+ */
+struct cgroup_kill_ctx {
+	struct list_head node;
+	struct cgroup *cgrp;		/* the cgroup written to */
+	struct pid *writer;		/* see cgroup_kill_leaving_task() */
+};
+
+static LIST_HEAD(cgroup_kills);
+
+/**
+ * cgroup_subtree_kill_seq - sample the cgroup.kill state of a cgroup's subtrees
+ * @cgrp: cgroup of interest
+ * @killing: if not %NULL, set to %true if a kill of @cgrp's subtree or of an
+ *	     ancestor's subtree is in progress
+ *
+ * Returns a value that changes whenever such a kill starts or ends.  The root
+ * can't be killed.
+ */
+static unsigned int cgroup_subtree_kill_seq(struct cgroup *cgrp, bool *killing)
+{
+	unsigned int seq = 0;
+	int i;
+
+	lockdep_assert_held(&css_set_lock);
+
+	for (i = cgrp->level; i > 0; i--) {
+		struct cgroup *anc = cgrp->ancestors[i];
+
+		seq += anc->subtree_kill_seq;
+		if (killing && anc->nr_subtree_kills)
+			*killing = true;
+	}
+	return seq;
+}
+
+/**
+ * cgroup_kill_forced - would a running kill force its SIGKILL to a task
+ * @task: task of interest
+ * @cgrp: cgroup of interest
+ * @killing: if not %NULL, set to %true if a kill of @cgrp's subtree or of an
+ *	     ancestor's subtree is in progress
+ *
+ * Returns %true if the walk of such a kill would force its SIGKILL to @task.
+ * The walk sends SIGKILL from the writer, and a pid namespace init ignores it
+ * unless the writer is outside its pid namespace, see send_signal_locked().
+ * Code that kills on behalf of a kill runs in another task's context, so it
+ * decides for the writers here.
+ */
+static bool cgroup_kill_forced(struct task_struct *task, struct cgroup *cgrp,
+			       bool *killing)
+{
+	struct pid_namespace *ns = task_active_pid_ns(task);
+	struct cgroup_kill_ctx *kill;
+	bool force = false;
+
+	lockdep_assert_held(&css_set_lock);
+
+	list_for_each_entry(kill, &cgroup_kills, node) {
+		if (!cgroup_is_descendant(cgrp, kill->cgrp))
+			continue;
+		if (killing)
+			*killing = true;
+		if (!pid_nr_ns(kill->writer, ns))
+			force = true;
+	}
+	return force;
+}
+
+/**
+ * cgroup_kill_leaving_task - kill a task that leaves a subtree being killed
+ * @task: task leaving a css_set of @cgrp
+ * @cgrp: cgroup of interest
+ *
+ * If a kill of @cgrp's subtree or of an ancestor's subtree is in progress,
+ * kill @task the way the walk of that kill would, see cgroup_kill_forced().
+ * current is the migrating task, not the writer.
+ */
+static void cgroup_kill_leaving_task(struct task_struct *task,
+				     struct cgroup *cgrp)
+{
+	bool killing = false, force;
+	unsigned long flags;
+
+	lockdep_assert_held(&css_set_lock);
+
+	force = cgroup_kill_forced(task, cgrp, &killing);
+	if (!killing || (task->flags & PF_KTHREAD) ||
+	    !lock_task_sighand(task, &flags))
+		return;
+	if (force || !(task->signal->flags & SIGNAL_UNKILLABLE))
+		send_signal_locked(SIGKILL, SEND_SIG_PRIV, task, PIDTYPE_TGID);
+	unlock_task_sighand(task, &flags);
+}
+
+/* Is a kill of @cgrp, or of a cgroup below it, in progress? */
+static bool cgroup_subtree_killing(struct cgroup *cgrp)
+{
+	struct cgroup_kill_ctx *kill;
+
+	lockdep_assert_held(&css_set_lock);
+
+	list_for_each_entry(kill, &cgroup_kills, node)
+		if (cgroup_is_descendant(kill->cgrp, cgrp))
+			return true;
+	return false;
+}
+
 /**
  * cgroup_migrate_add_task - add a migration target task to a migration context
  * @task: target task
@@ -2820,6 +2930,10 @@ static int cgroup_migrate_execute(struct cgroup_mgctx *mgctx)
 			struct css_set *from_cset = task_css_set(task);
 			struct css_set *to_cset = cset->mg_dst_cset;
 
+			/* a task can't leave a subtree being killed */
+			if (unlikely(!list_empty(&cgroup_kills)))
+				cgroup_kill_leaving_task(task, cset->dfl_cgrp);
+
 			get_css_set(to_cset);
 			to_cset->nr_tasks++;
 			css_set_move_task(task, from_cset, to_cset, true);
@@ -3810,6 +3924,22 @@ static int cgroup_enable_threaded(struct cgroup *cgrp)
 	    !cgroup_can_be_thread_root(dom_cgrp))
 		return -EOPNOTSUPP;
 
+	/*
+	 * cgroup.kill doesn't hold cgroup_mutex.  The switch moves @cgrp and
+	 * the threaded cgroups below it into the domain of @cgrp's parent.
+	 * Threads of outside processes could then join a cgroup that a running
+	 * kill walks, and the kill would take their whole process down.  So
+	 * don't switch while a kill of @cgrp, or of a cgroup below it, runs.
+	 * No such kill can start until we're done: the subtree is empty,
+	 * nothing can enter it while we hold cgroup_mutex, and cgroup_kill()
+	 * returns right away for an empty subtree.
+	 */
+	spin_lock_irq(&css_set_lock);
+	ret = cgroup_subtree_killing(cgrp) ? -EBUSY : 0;
+	spin_unlock_irq(&css_set_lock);
+	if (ret)
+		return ret;
+
 	/*
 	 * The following shouldn't cause actual migrations and should
 	 * always succeed.
@@ -3825,6 +3955,13 @@ static int cgroup_enable_threaded(struct cgroup *cgrp)
 		parent->nr_threaded_children++;
 
 	cgroup_finalize_control(cgrp, ret);
+
+	/* new kills of @cgrp fail from now on, see cgroup_kill() */
+	if (!ret) {
+		spin_lock_irq(&css_set_lock);
+		set_bit(CGRP_THREADED, &cgrp->flags);
+		spin_unlock_irq(&css_set_lock);
+	}
 	return ret;
 }
 
@@ -4348,12 +4485,15 @@ static ssize_t cgroup_freeze_write(struct kernfs_open_file *of,
  * Is @cgrp threaded, or below a threaded cgroup?  When a cgroup turns threaded,
  * the threaded cgroups below it join its new domain, also those below a thread
  * root.  So a cgroup below a threaded cgroup can hold threads of processes that
- * live outside of it.
+ * live outside of it.  CGRP_THREADED is set under css_set_lock when a switch to
+ * threaded succeeds, see cgroup_enable_threaded().
  */
 static bool cgroup_in_threaded_subtree(struct cgroup *cgrp)
 {
+	lockdep_assert_held(&css_set_lock);
+
 	for (; cgrp; cgrp = cgroup_parent(cgrp))
-		if (cgroup_is_threaded(cgrp))
+		if (test_bit(CGRP_THREADED, &cgrp->flags))
 			return true;
 	return false;
 }
@@ -4363,18 +4503,16 @@ static void __cgroup_kill(struct cgroup *cgrp)
 	struct css_task_iter it;
 	struct task_struct *task;
 
-	lockdep_assert_held(&cgroup_mutex);
-
 	/*
-	 * kill_seq is odd while this walk is in progress.  The walk can signal
-	 * a forking parent after copy_process() passed its
-	 * fatal_signal_pending() check, and can pass the parent before the
-	 * child is linked.  cgroup_post_fork() therefore kills the child if
-	 * kill_seq was odd when cgroup_css_set_fork() sampled it, or if it
-	 * changed since.
+	 * The walk below can signal a forking parent after copy_process()
+	 * passed its fatal_signal_pending() check, and can pass the parent
+	 * before the child is linked.  cgroup_post_fork() kills a child that
+	 * is linked while a walk is in progress (nr_killing), or after one
+	 * started or ended since cgroup_css_set_fork() sampled kill_seq.
 	 */
 	spin_lock_irq(&css_set_lock);
 	cgrp->kill_seq++;
+	cgrp->nr_killing++;
 	spin_unlock_irq(&css_set_lock);
 
 	css_task_iter_start(&cgrp->self, CSS_TASK_ITER_THREADED, &it);
@@ -4393,18 +4531,86 @@ static void __cgroup_kill(struct cgroup *cgrp)
 
 	spin_lock_irq(&css_set_lock);
 	cgrp->kill_seq++;
+	cgrp->nr_killing--;
 	spin_unlock_irq(&css_set_lock);
 }
 
-static void cgroup_kill(struct cgroup *cgrp)
+/*
+ * cgroup.kill doesn't hold cgroup_mutex, so tasks can migrate, the subtree can
+ * grow and CLONE_INTO_CGROUP forks can run while it walks.  Tasks that are in
+ * the subtree when the kill starts (nr_subtree_kills raised) can't get out:
+ *
+ * - a regular fork links the child next to the parent, see __cgroup_kill();
+ * - cgroup_migrate_execute() kills a task leaving a css_set of a cgroup in the
+ *   subtree, which covers moves out of the subtree, moves between its cgroups
+ *   and css_set changes from controller changes;
+ * - cgroup_post_fork() kills a CLONE_INTO_CGROUP child whose parent is in the
+ *   subtree while it is being killed.
+ *
+ * Both decide whether the SIGKILL is forced like the walk would, see
+ * cgroup_kill_forced().
+ *
+ * Tasks that join the subtree from outside after the kill started may or may
+ * not be killed.  So a kill of an empty subtree has nothing to do.
+ *
+ * Killing is a process directed operation, i.e. the whole thread-group is
+ * taken down, so act like we do for cgroup.procs and refuse threaded cgroups
+ * and the cgroups below them, see cgroup_in_threaded_subtree().  A cgroup can't
+ * switch to threaded while it, or a cgroup below it, is being killed, see
+ * cgroup_enable_threaded().  So every process with a thread in the subtree is
+ * entirely inside it.
+ */
+static int cgroup_kill(struct cgroup *cgrp)
 {
+	struct cgroup_kill_ctx kill = { .cgrp = cgrp };
 	struct cgroup_subsys_state *css;
-	struct cgroup *dsct;
+	int ret = 0;
 
-	lockdep_assert_held(&cgroup_mutex);
+	spin_lock_irq(&css_set_lock);
+	if (cgroup_is_dead(cgrp))
+		ret = -ENODEV;
+	else if (cgroup_in_threaded_subtree(cgrp))
+		ret = -EOPNOTSUPP;
+	/* an empty subtree has nothing to kill, see above */
+	if (ret || !cgroup_is_populated(cgrp)) {
+		spin_unlock_irq(&css_set_lock);
+		return ret;
+	}
+	kill.writer = get_pid(task_pid(current));
+	list_add(&kill.node, &cgroup_kills);
+	cgrp->subtree_kill_seq++;
+	cgrp->nr_subtree_kills++;
+	spin_unlock_irq(&css_set_lock);
+
+	rcu_read_lock();
+	css_for_each_descendant_pre(css, &cgrp->self) {
+		/*
+		 * A task that enters an empty subtree later comes from
+		 * outside, or from the part being killed and is killed then.
+		 */
+		if (!cgroup_is_populated(css->cgroup)) {
+			css = css_rightmost_descendant(css);
+			continue;
+		}
+		if (!css_tryget_online(css))
+			continue;
+		rcu_read_unlock();
+
+		__cgroup_kill(css->cgroup);
+		cond_resched();
+
+		rcu_read_lock();
+		css_put(css);
+	}
+	rcu_read_unlock();
 
-	cgroup_for_each_live_descendant_pre(dsct, css, cgrp)
-		__cgroup_kill(dsct);
+	spin_lock_irq(&css_set_lock);
+	list_del(&kill.node);
+	cgrp->subtree_kill_seq++;
+	cgrp->nr_subtree_kills--;
+	spin_unlock_irq(&css_set_lock);
+	put_pid(kill.writer);
+	return 0;
 }
 
 static ssize_t cgroup_kill_write(struct kernfs_open_file *of, char *buf,
@@ -4421,22 +4627,17 @@ static ssize_t cgroup_kill_write(struct kernfs_open_file *of, char *buf,
 	if (kill != 1)
 		return -ERANGE;
 
-	cgrp = cgroup_kn_lock_live(of->kn, false);
+	/*
+	 * No cgroup_mutex, see cgroup_kill().  Still drop the active
+	 * reference, so that removing the cgroup doesn't wait for a long walk.
+	 */
+	cgrp = cgroup_kn_break_active(of->kn);
 	if (IS_ERR(cgrp))
 		return PTR_ERR(cgrp);
 
-	/*
-	 * Killing is a process directed operation, i.e. the whole thread-group
-	 * is taken down so act like we do for cgroup.procs and only make this
-	 * writable in non-threaded cgroups.  The cgroups below a threaded cgroup
-	 * can hold threads of processes outside of them, so refuse those too.
-	 */
-	if (cgroup_in_threaded_subtree(cgrp))
-		ret = -EOPNOTSUPP;
-	else
-		cgroup_kill(cgrp);
+	ret = cgroup_kill(cgrp);
 
-	cgroup_kn_unlock(of->kn);
+	cgroup_kn_unbreak_active(of->kn, cgrp);
 
 	return ret ?: nbytes;
 }
@@ -7085,9 +7286,18 @@ static int cgroup_css_set_fork(struct kernel_clone_args *kargs)
 		goto err;
 	}
 
+	/*
+	 * cgroup.kill doesn't hold cgroup_mutex.  Sample the target, which the
+	 * child joins, and the subtrees containing the parent, which the child
+	 * leaves, see cgroup_post_fork().
+	 */
+	spin_lock_irq(&css_set_lock);
+	kargs->kill_seq = dst_cgrp->kill_seq;
+	kargs->subtree_kill_seq = cgroup_subtree_kill_seq(cset->dfl_cgrp, NULL);
+	spin_unlock_irq(&css_set_lock);
+
 	put_css_set(cset);
 	kargs->cgrp = dst_cgrp;
-	kargs->kill_seq = dst_cgrp->kill_seq;
 	return ret;
 
 err:
@@ -7209,7 +7419,7 @@ void cgroup_post_fork(struct task_struct *child,
 {
 	unsigned int cgrp_kill_seq = 0;
 	unsigned long cgrp_flags = 0;
-	bool kill = false;
+	bool kill = false, killing = false, force = false;
 	struct cgroup_subsys *ss;
 	struct css_set *cset;
 	int i;
@@ -7221,13 +7431,22 @@ void cgroup_post_fork(struct task_struct *child,
 
 	/* init tasks are special, only link regular threads */
 	if (likely(child->pid)) {
-		if (kargs->cgrp) {
-			cgrp_flags = kargs->cgrp->flags;
-			cgrp_kill_seq = kargs->cgrp->kill_seq;
-		} else {
-			cgrp_flags = cset->dfl_cgrp->flags;
-			cgrp_kill_seq = cset->dfl_cgrp->kill_seq;
-		}
+		struct cgroup *cgrp = kargs->cgrp ?: cset->dfl_cgrp;
+
+		cgrp_flags = cgrp->flags;
+		cgrp_kill_seq = cgrp->kill_seq;
+		killing = cgrp->nr_killing;
+
+		/*
+		 * A CLONE_INTO_CGROUP child leaves the parent's cgroup.  Don't
+		 * let it out of a subtree that was being killed at any time
+		 * during the fork.  @current's cgroup is pinned by the
+		 * threadgroup lock.
+		 */
+		if (kargs->cgrp &&
+		    cgroup_subtree_kill_seq(task_dfl_cgroup(current),
+					    &killing) != kargs->subtree_kill_seq)
+			killing = true;
 
 		WARN_ON_ONCE(!list_empty(&child->cg_list));
 		cset->nr_tasks++;
@@ -7262,8 +7481,22 @@ void cgroup_post_fork(struct task_struct *child,
 		 * child down right after we finished preparing it for
 		 * userspace.
 		 */
-		kill = kargs->kill_seq != cgrp_kill_seq ||
-		       (kargs->kill_seq & 1);
+		kill = killing || kargs->kill_seq != cgrp_kill_seq;
+
+		/*
+		 * Kill the child the way the walk would.  current, the parent,
+		 * can be a thread of a pid namespace init that a writer outside
+		 * its namespace kills, and with CLONE_THREAD | CLONE_INTO_CGROUP
+		 * the child can land in a cgroup that the walk has passed.  If
+		 * no kill is running anymore, its walk has already signalled the
+		 * parent's thread group, and SEND_SIG_NOINFO from the parent
+		 * decides the same way.
+		 */
+		if (kill && cset)
+			force = cgroup_kill_forced(child, cset->dfl_cgrp, NULL) ||
+				(kargs->cgrp &&
+				 cgroup_kill_forced(child, task_dfl_cgroup(current),
+						    NULL));
 	}
 
 	spin_unlock_irq(&css_set_lock);
@@ -7288,7 +7521,8 @@ void cgroup_post_fork(struct task_struct *child,
 
 	/* Cgroup has to be killed so take down child immediately. */
 	if (unlikely(kill))
-		do_send_sig_info(SIGKILL, SEND_SIG_NOINFO, child, PIDTYPE_TGID);
+		do_send_sig_info(SIGKILL, force ? SEND_SIG_PRIV : SEND_SIG_NOINFO,
+				 child, PIDTYPE_TGID);
 
 	cgroup_fork_child_unlock(child);
 	cgroup_css_set_put_fork(kargs);
-- 
2.53.1-Meta


