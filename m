Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 41DDF606A332
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 02:03:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AbquzHfc
Received: by kanga.kvack.org (Postfix)
	id 7C7B46B05BD; Sat, 19 Dec 2026 21:03:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 79EDF6B05BE; Sat, 19 Dec 2026 21:03:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6DCAE6B05BF; Sat, 19 Dec 2026 21:03:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 36DC16B05BD
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 21:03:24 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 5E388C1004
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 02:03:24 +0000 (UTC)
X-FDA: 85562714328.23.5AB4E33
Received: from mta0.migadu.com (out-13.mta0.migadu.com [91.218.175.13])
	by imf26.hostedemail.com (Postfix) with ESMTP id 33D0B140005
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 02:03:21 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=AbquzHfc;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf26.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.13 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797732202;
	b=fGwLGUWcS4N43jaovRrIegqm+xSrsnoDt9jFmo30WuyfyPK8cY5ntUuc8KQt0PQXzLy835
	JrgR7oyWcUjlDShkJeFjruO9suzZ/ppLoo9KIBuGIpYW83Or/AK/rvuqd6G/f+N90/agkp
	+wlaprFHqVkFApXo4BqupDV2Eff1FL4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797732202;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=p2HHR+7Xku/arnXOFX+eAnw7sTWLA55g7NGawMSa4os=;
	b=odsGByZ4PA86oMCG0y72xAuB3UfVUCBUu6G80h4D7ryQwh9Uq1h0KpYm7K9VDL/THQirZu
	7nZU8La0Qcs3EHkkwWJJw1s4wOX3XHdxS6/sH5idFaSB1I0Sw+xyM5S/Io0a5iTHS1wpQp
	2e6BVv6wVxWVZh5vUY8tIMglXnSVYZ0=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=AbquzHfc;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf26.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.13 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=KM57Guk7K/ExX7J62g7xRojjGhEvpOL25WD2t8VYzbI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797732200; v=1; x=1798337000;
 b=AbquzHfczsk8eXv7SkU2kYs/YPEvZWhMSLlfHNmRTdgL0zhnBXoC7nFzeqix8u8hU3vur9rW
 5+2bRjAI/LYESBwYp+JyU9sZRwp/HO//CQe8xJPHEmwaOQUUEC526cexLHHen8pTPjIUmi4pDLL
 W0nZcunQC9vUlk2RHXk8w5j8=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 47efbc82f7ee77d5;
	Sun, 20 Dec 2026 02:03:20 +0000
X-Mizu-Trace-ID: 47efbc82f7ee77d5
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
	linux-kernel@vger.kernel.org,
	Chris Down <chris@chrisdown.name>
Subject: [PATCH v5 6/8] cgroup: don't hold cgroup_mutex for cgroup.kill
Date: Sat, 19 Dec 2026 18:02:38 -0800
Message-ID: <20261220020240.1706607-7-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261220020240.1706607-1-shakeel.butt@linux.dev>
References: <20261220020240.1706607-1-shakeel.butt@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 33D0B140005
X-Stat-Signature: 79xc4558qu9qj5ji94cq3qx1w46x9jiw
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797732201-722810
X-HE-Meta: U2FsdGVkX18yjHFPljPUiL6JAfydP+pNV5rIDqLGMT46E2cHkE+q2PZhsOjNYbEwUB5TmdUIZul7kTW9HRxETaLCudtjf6eew341q1nlfMRedjsT5oQJZb9ahpK06zIPzhdP/S4n7mGjPkgywqYsB8hsmNo2GfB524MBH4GciW/aCGa8mk0ZxndksoIWDFHKipOujspXbOm7UtX5bp0SvXVZ9BEZU0DJbFHC1fZpvzhx/ebIv2eEgxzEMPili39f0aZqKe9lziuKpRACifzWxA2i630xCadUJVYJdo/77kCgiuaU/fO93rpcQOkXTpBXdwxrDuCBvzpNraqZ8Mcix7Cpphn1ZImKVyzovBSL+Mb559noKdyI9UECnMNxU4lH5QJG09DNeEJVyNi3C0jDcnZuhBvddJL5JgLjVXUiMsb7wPEU1Vo9JmBjrTkDF5f1HFtuJHeJrY6tFcBIUa5g040+ZBosglZcd8jhIAsNZI1BbXw4yL59DevrR8ank8t2POxuIaVJEUnEI8NA11PMayI6GHM0v8YvcCKxQi3w+u5hjaYaOvNG81P+EQovK3eE7KRf3N28BU8oPW0tBxZXWr+oVYiJ8n9yYGPpKtVaKYTX3mUtoZzS76yifWUNsQr3o4Y0O04cbeZzi9OSkuhsP0c70ba9wKEuhKPA+E3ahSZIPqDm2J2kshS89jsjwAPZl9zG2mbh6LF+BEnhw50eqO6azhLPbocBgWn/j8Ww74JpwEyjyHN4gMcKY9UqxxiPl/Jr66wo+a6+9d6BLkW7VObqWWhgUYbcplZn4yXHxVtBgcxoAt6BK1jrMjcx2cVWlbrfB5xcOg8PyDHhbLQ8WZzKNlC0cCMsvd6M7LzQOq/N8H7YB07+c0Dt2BuUxfNYEuZ5FM7A7GZ/llZEcwqgl768d1uf1uoo2ESJ+7bRMc8swwk2g8D7B6NWg26HvpL8+HlwfaZty49LgWotbGl
 afiQ7Y1m
 UahJMR1xyNcUpjbulysQPeaFJ4h7vUQ2bp4i3VVHX78t/T+a1oV4vt47wiS5dy0BIXNz6HSauXYJjCzLlEF2smb6xaAuJkXwyaOfp/YwdnvO7UYhHU3Ai9MucktARjZT7glVHqeL6Fn3ZsnMtjuA4vVoPsQHbB/8XXQICslDx+1DoDLYjKSa0tKnZ6ZXD2x4nrenvdI36BLicxZELKBKR8X4wqW6QHRtKqwPtzU3pvtpnT+z813lGesnGKgSePx08rlkt0mSktqrG70tQBgi1bRd6bN1uBG09bDelJHQEzLDgePmqbhU7h9CJxASm+DsTJLrq3m4SYUfRj4gyqKeXO0QdDAnFgZ+LHJ5pg1kgAbiCV+Zqec3ZhXPoabk0ldldClnEgcQgSirf3x2tOWBG+xCEkACptC+x/YrXv9/nYpPkvespqAMLKQ18yLoaVWmYB8ztRyyLgn0GfdURNVYa5ujWxFc+zW2GhCyW5twsBwZxR3k=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

cgroup.kill holds cgroup_mutex while it signals every task in the
subtree. It is often used when the system is already in trouble, so it
should not wait for other cgroup operations, and they should not wait
for it.

cgroup.kill has to kill every task that is in the subtree when it
starts. A task that moves into or out of the subtree during the kill,
or a thread that joins after a switch to threaded, may or may not be
killed. That leaves forks and moves inside the subtree. Without
cgroup_mutex:

 - The write pins the cgroup with cgroup_kn_break_active(), so rmdir
   doesn't wait for it. kernfs lets the write outlive its file since
   commit 071d8e4c2a3b ("kernfs: Relax constraint in draining guard").
   The walk runs under RCU, pins each cgroup while it kills its tasks,
   skips removed cgroups and empty subtrees, and reschedules in a big
   subtree without tasks.

 - Forks: a per-cgroup kill_mutex keeps one walk at a time on a cgroup's
   tasks, so kill_seq keeps a single writer. cgroup_post_fork() tests
   the kill_seq of the parent's cgroup, also for CLONE_INTO_CGROUP. A
   walk of that cgroup before the fork sampled kill_seq makes the fork
   fail on the parent's SIGKILL, one during the fork changes kill_seq,
   and a later one finds the child, or the move below makes the kill
   walk again.

 - Moves inside the subtree: a task can move from a cgroup the walk
   hasn't reached to one it has passed. A migration, or a
   CLONE_INTO_CGROUP fork, bumps subtree_migrate_seq of every cgroup
   whose subtree holds both its source and its destination, and the kill
   walks again if its count changed. The bump comes before the moves, so
   the walk confirms under css_set_lock that a subtree is empty before
   it skips it. Killed tasks in D state can still be moved and keep the
   kill walking, so it stops when the writer has a fatal signal pending.
   A writer inside the subtree gets SIGKILL from its own first walk, so
   a task that moves inside the subtree during that walk may survive.

The walk relies on the task iterator to return every task that stays in
a cgroup, which commit 32c7f8ae3bba ("cgroup: don't lose a task in
css_task_iter when a migration fails") and commit 75231d615966 ("cgroup:
Move tasks only to new css_sets") made true. cgroup-v2.rst documents the
moves that may go either way.

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
---
 Documentation/admin-guide/cgroup-v2.rst |   5 +-
 include/linux/cgroup-defs.h             |  12 +-
 kernel/cgroup/cgroup.c                  | 165 ++++++++++++++++++++----
 3 files changed, 154 insertions(+), 28 deletions(-)

diff --git a/Documentation/admin-guide/cgroup-v2.rst b/Documentation/admin-guide/cgroup-v2.rst
index 0a2b6459c184..6b4f77a45ac2 100644
--- a/Documentation/admin-guide/cgroup-v2.rst
+++ b/Documentation/admin-guide/cgroup-v2.rst
@@ -1056,8 +1056,9 @@ All cgroup core files are prefixed with "cgroup."
 	be killed. This means that all processes located in the affected cgroup
 	tree will be killed via SIGKILL.
 
-	Killing a cgroup tree will deal with concurrent forks appropriately and
-	is protected against migrations.
+	Killing a cgroup tree will deal with concurrent forks and with
+	migrations inside the tree appropriately. A process that moves into
+	or out of the tree while it is being killed may or may not be killed.
 
 	Writing this file fails with EOPNOTSUPP unless cgroup.type is
 	"domain" or "domain threaded", as killing cgroups is a process
diff --git a/include/linux/cgroup-defs.h b/include/linux/cgroup-defs.h
index ba4f34545974..0d604aba5a80 100644
--- a/include/linux/cgroup-defs.h
+++ b/include/linux/cgroup-defs.h
@@ -548,10 +548,20 @@ struct cgroup {
 
 	/*
 	 * Held for writing while cgroup.kill walks the cgroup's tasks, see
-	 * __cgroup_kill(). Writers hold cgroup_mutex.
+	 * __cgroup_kill(). Writers hold kill_mutex.
 	 */
 	seqcount_t kill_seq;
 
+	/* serializes the cgroup.kill walks of this cgroup's tasks */
+	struct mutex kill_mutex;
+
+	/*
+	 * Changes whenever a task moves between two css_sets that are both in
+	 * this cgroup's subtree, see cgroup_kill(). Written with
+	 * css_set_lock held.
+	 */
+	seqcount_spinlock_t subtree_migrate_seq;
+
 	struct kernfs_node *kn;		/* cgroup kernfs entry */
 	struct cgroup_file procs_file;	/* handle for "cgroup.procs" */
 	struct cgroup_file events_file;	/* handle for "cgroup.events" */
diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
index 22cc475cfa8f..9a2249a8a4e9 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -2337,6 +2337,8 @@ static void init_cgroup_housekeeping(struct cgroup *cgrp)
 	INIT_LIST_HEAD(&cgrp->pidlists);
 	mutex_init(&cgrp->pidlist_mutex);
 	seqcount_init(&cgrp->kill_seq);
+	mutex_init(&cgrp->kill_mutex);
+	seqcount_spinlock_init(&cgrp->subtree_migrate_seq, &css_set_lock);
 	cgrp->self.cgroup = cgrp;
 	cgrp->self.flags |= CSS_ONLINE;
 	cgrp->dom_cgrp = cgrp;
@@ -2933,6 +2935,24 @@ static void cgroup_migrate_notify_canceled(struct css_set *src_cset,
 				     CGROUP_TASK_MIGRATE_CANCELED, &ctx);
 }
 
+/*
+ * A task moves from a css_set of @src to one of @dst. Bump subtree_migrate_seq
+ * of every cgroup whose subtree holds both, so that a cgroup.kill of one of
+ * them walks again, see cgroup_kill(). The root can't be killed.
+ */
+static void cgroup_subtree_migrated(struct cgroup *src, struct cgroup *dst)
+{
+	int i;
+
+	lockdep_assert_held(&css_set_lock);
+
+	for (i = 1; i <= min(src->level, dst->level); i++) {
+		if (src->ancestors[i] != dst->ancestors[i])
+			break;
+		write_seqcount_invalidate(&src->ancestors[i]->subtree_migrate_seq);
+	}
+}
+
 /**
  * cgroup_migrate_execute - migrate a taskset
  * @mgctx: migration context
@@ -2999,6 +3019,9 @@ static int cgroup_migrate_execute(struct cgroup_mgctx *mgctx)
 	 */
 	spin_lock_irq(&css_set_lock);
 	list_for_each_entry(cset, &tset->src_csets, mg_node) {
+		cgroup_subtree_migrated(cset->dfl_cgrp,
+					cset->mg_dst_cset->dfl_cgrp);
+
 		list_for_each_entry_safe(task, tmp_task, &cset->mg_tasks, cg_list) {
 			struct css_set *from_cset = task_css_set(task);
 			struct css_set *to_cset = cset->mg_dst_cset;
@@ -4533,8 +4556,6 @@ static void __cgroup_kill(struct cgroup *cgrp)
 	struct css_task_iter it;
 	struct task_struct *task;
 
-	lockdep_assert_held(&cgroup_mutex);
-
 	/*
 	 * The walk can signal a forking parent after copy_process() passed its
 	 * fatal_signal_pending() check, and can pass the parent before the
@@ -4543,7 +4564,10 @@ static void __cgroup_kill(struct cgroup *cgrp)
 	 * cgroup_css_set_fork() sampled kill_seq, or if one started since. The
 	 * raw helpers don't require preemption to be off, which this walk
 	 * needs, and the readers never wait for the count to become even.
+	 * Several kills can walk this cgroup at once, and kill_mutex keeps one
+	 * writer at a time.
 	 */
+	guard(mutex)(&cgrp->kill_mutex);
 	raw_write_seqcount_begin(&cgrp->kill_seq);
 
 	css_task_iter_start(&cgrp->self, CSS_TASK_ITER_THREADED, &it);
@@ -4563,15 +4587,101 @@ static void __cgroup_kill(struct cgroup *cgrp)
 	raw_write_seqcount_end(&cgrp->kill_seq);
 }
 
-static void cgroup_kill(struct cgroup *cgrp)
+/*
+ * cgroup.kill doesn't hold cgroup_mutex. It kills every task that is in the
+ * subtree when it starts. A task that forks while it runs is handled with
+ * kill_seq, see __cgroup_kill(). A task that moves inside the subtree can go
+ * from a cgroup that the walk hasn't reached to one it has passed, so walk
+ * again until no task moved inside the subtree during a walk, see
+ * cgroup_subtree_migrated(). A killed task can't be moved once it starts
+ * exiting, but one in D state can, and moving such tasks can keep the walks
+ * going, so stop when the writer has a fatal signal pending. A writer inside
+ * the subtree gets SIGKILL from its own first walk and doesn't walk again. A
+ * task that moves into or out of the subtree races the kill, and may or may
+ * not be killed.
+ */
+static int cgroup_kill(struct cgroup *cgrp)
 {
 	struct cgroup_subsys_state *css;
-	struct cgroup *dsct;
+	unsigned int seq;
+	bool dead;
 
-	lockdep_assert_held(&cgroup_mutex);
+	scoped_guard(spinlock_irq, &css_set_lock)
+		dead = cgroup_is_dead(cgrp);
+	if (dead)
+		return -ENODEV;
+
+	/*
+	 * Killing is a process directed operation, i.e. the whole thread-group
+	 * is taken down. Only a valid domain (cgroup.type "domain" or "domain
+	 * threaded") contains whole processes. The subtree of a threaded
+	 * cgroup or of an invalid domain can hold threads of processes outside
+	 * of it, so refuse those. A switch to threaded can race this test, and
+	 * either outcome is fine: threads that join later move into the
+	 * subtree.
+	 */
+	if (!data_race(cgroup_is_valid_domain(cgrp)))
+		return -EOPNOTSUPP;
+
+	do {
+		seq = read_seqcount_begin(&cgrp->subtree_migrate_seq);
+
+		rcu_read_lock();
+		css_for_each_descendant_pre(css, &cgrp->self) {
+			struct cgroup *dsct = css->cgroup;
+			bool populated;
+
+			/* a big subtree without tasks can take a while */
+			if (need_resched() && css_tryget(css)) {
+				rcu_read_unlock();
+				cond_resched();
+				rcu_read_lock();
+				css_put(css);
+			}
 
-	cgroup_for_each_live_descendant_pre(dsct, css, cgrp)
-		__cgroup_kill(dsct);
+			/*
+			 * Removed cgroups can stay on the children list for
+			 * long, and only have exiting tasks. CSS_ONLINE doesn't
+			 * come back, so skip them without the lock.
+			 */
+			if (!data_race(css_is_online(css))) {
+				css = css_rightmost_descendant(css);
+				continue;
+			}
+
+			/*
+			 * A task that enters an empty subtree moved, and the
+			 * walk goes again. But a migration bumps
+			 * subtree_migrate_seq before it moves its tasks, so a
+			 * test without the lock can see a move half done, or
+			 * see the move but not the bump. Confirm "empty" under
+			 * css_set_lock, which waits for a migration in progress
+			 * and makes its bump visible to read_seqcount_retry().
+			 */
+			populated = cgroup_is_populated(dsct);
+			if (!populated) {
+				scoped_guard(spinlock_irq, &css_set_lock)
+					populated = cgroup_is_populated(dsct);
+			}
+			if (!populated) {
+				css = css_rightmost_descendant(css);
+				continue;
+			}
+			if (!css_tryget_online(css))
+				continue;
+			rcu_read_unlock();
+
+			__cgroup_kill(dsct);
+			cond_resched();
+
+			rcu_read_lock();
+			css_put(css);
+		}
+		rcu_read_unlock();
+	} while (read_seqcount_retry(&cgrp->subtree_migrate_seq, seq) &&
+		 !fatal_signal_pending(current));
+
+	return 0;
 }
 
 static ssize_t cgroup_kill_write(struct kernfs_open_file *of, char *buf,
@@ -4588,23 +4698,17 @@ static ssize_t cgroup_kill_write(struct kernfs_open_file *of, char *buf,
 	if (kill != 1)
 		return -ERANGE;
 
-	cgrp = cgroup_kn_lock_live(of->kn, false);
+	/*
+	 * No cgroup_mutex, see cgroup_kill(). Still drop the active
+	 * reference, so that removing the cgroup doesn't wait for a long walk.
+	 */
+	cgrp = cgroup_kn_break_active(of->kn);
 	if (IS_ERR(cgrp))
 		return PTR_ERR(cgrp);
 
-	/*
-	 * Killing is a process directed operation, i.e. the whole thread-group
-	 * is taken down. Only a valid domain (cgroup.type "domain" or "domain
-	 * threaded") contains whole processes. The subtree of a threaded
-	 * cgroup or of an invalid domain can hold threads of processes outside
-	 * of it, so refuse those.
-	 */
-	if (!cgroup_is_valid_domain(cgrp))
-		ret = -EOPNOTSUPP;
-	else
-		cgroup_kill(cgrp);
+	ret = cgroup_kill(cgrp);
 
-	cgroup_kn_unlock(of->kn);
+	cgroup_kn_unbreak_active(of->kn, cgrp);
 
 	return ret ?: nbytes;
 }
@@ -7269,7 +7373,6 @@ static int cgroup_css_set_fork(struct kernel_clone_args *kargs)
 
 	put_css_set(cset);
 	kargs->cgrp = dst_cgrp;
-	kargs->kill_seq = raw_seqcount_begin(&dst_cgrp->kill_seq);
 	return ret;
 
 err:
@@ -7403,11 +7506,23 @@ void cgroup_post_fork(struct task_struct *child,
 
 	/* init tasks are special, only link regular threads */
 	if (likely(child->pid)) {
-		struct cgroup *cgrp = kargs->cgrp ?: cset->dfl_cgrp;
+		struct cgroup *parent_cgrp = task_dfl_cgroup(current);
 
-		cgrp_flags = cgrp->flags;
-		/* see __cgroup_kill() */
-		kill_raced = read_seqcount_retry(&cgrp->kill_seq,
+		if (kargs->cgrp) {
+			cgrp_flags = kargs->cgrp->flags;
+			/* a move from the parent's cgroup, see cgroup_kill() */
+			cgroup_subtree_migrated(parent_cgrp, kargs->cgrp);
+		} else {
+			cgrp_flags = cset->dfl_cgrp->flags;
+		}
+
+		/*
+		 * Test the parent's cgroup, see __cgroup_kill(), also for
+		 * CLONE_INTO_CGROUP. If it is walked after the child is linked,
+		 * the kill is still running and walks again if the child landed
+		 * in its subtree.
+		 */
+		kill_raced = read_seqcount_retry(&parent_cgrp->kill_seq,
 						 kargs->kill_seq);
 
 		WARN_ON_ONCE(!list_empty(&child->cg_list));
-- 
2.53.1-Meta


