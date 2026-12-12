Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C9A3E606A31D
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 01:31:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kT6hQEEk
Received: by kanga.kvack.org (Postfix)
	id 738076B05BA; Fri, 11 Dec 2026 20:30:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6A0536B05BB; Fri, 11 Dec 2026 20:30:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5138D6B05BC; Fri, 11 Dec 2026 20:30:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 226D66B05BA
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 20:30:40 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id B3F19140BA1
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 01:30:39 +0000 (UTC)
X-FDA: 85533601398.15.A6C6D74
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf09.hostedemail.com (Postfix) with ESMTP id 07BB2140010
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 01:30:37 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kT6hQEEk;
	spf=pass (imf09.hostedemail.com: domain of tj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797039038;
	b=E+lmeRZPrOipTaOm03Wtk3hZy/w2kUJwVd4r/E0RDBPKElQH+Guq0m/h0RiE7ud93ttn0J
	RF/ouuYXikD5Cm5A3AzqPqOreXjP6PzUL0qxftLFlcaUOgM1BPZsBILBR1txSD/Y/oHT0v
	OKc22zVXl3jPEItbNXvg7j09grU4PWQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797039038;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UBDu/bkp6zOTwWsKcOTaL2rEtVRkym9nrSNaNRNdL4E=;
	b=NZ8MBBGMScusH5lyBjHllpnoZwsJs0NtrOQFxY5opbI7BrY0wA03lb+gJFympcFjfCNcsg
	Ct5tINSQWZcpluVOned1Hsa5R6GSjusdLJV1IhAm6u7ObemWuetkZqd+ZczhJMenp8aHuu
	PA1e1EXy8flnQBp08kX4OqD/sGUGxiE=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kT6hQEEk;
	spf=pass (imf09.hostedemail.com: domain of tj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C2E8543E45;
	Sat, 12 Dec 2026 01:30:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DA5E1F01566;
	Sat, 12 Dec 2026 01:30:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797039037;
	bh=UBDu/bkp6zOTwWsKcOTaL2rEtVRkym9nrSNaNRNdL4E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kT6hQEEk/2FQPZHpg+BsxT2hbVrnFh37WYRKoG42/ILHW5XOXY6TS1Ez8QY/BGF1j
	 ak7QzQZ7WFGLPepxUIR2GhKMHO53Rwbn6TMvakbrDo0pCMcbaZMRnOoKkH/BCvx0uR
	 4XMJ6+/opoVi8cvdiNM/2ti/m94w6SHamM7bigk0EM20q4r5aLDX9vvhKv9XYXvT+V
	 smSkM+aFXge4M2Cw11NV1nUKQiRg48ts4m+LRgVWhUtM75nzpLkruUNOVq/ARYJSHj
	 DAqx4NdIErt2NrK3QitxAZPjcMnXg+tpzc8xy5IzIM7RZAc7YiN5YzO4W2RY94rmef
	 akGAjLkzBXZwA==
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
	Tejun Heo <tj@kernel.org>,
	Michal Hocko <mhocko@suse.com>
Subject: [PATCH 08/13] cgroup: Add css_proc_iter and list cgroup.procs through it
Date: Fri, 11 Dec 2026 15:30:23 -1000
Message-ID: <20261212013028.2105011-9-tj@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212013028.2105011-1-tj@kernel.org>
References: <20261212013028.2105011-1-tj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 4wmpr4jwmzyysptn6wjqtffs9b4ekumc
X-Rspam-User:
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 07BB2140010
X-Rspamd-Server: rspam01
X-HE-Tag: 1797039037-108285
X-HE-Meta: U2FsdGVkX1+U03w1/zzQydJctlN1tWGqsOCtNynxtXhEu29cKrSo3OYnKQLRNoUVhGzxPaBXANXDDe6kNN7kkampIIYSEGJJm/sJy3l/K7+UvLKQXCPZQdBNA2WyJ81YF1ccHt9IrmbLyHUNAvGUxj7BQVfwZdY6+oiJMkIHoUbm51ZW2dG0LaiS2XAl4d7t6aceIVvvtbvIYvqqsXqtn8LnOFTfNYoQ6pmZIhr0AC81Jz2wb5P8mdpapxp36Nnv+NMnnxye947cjWGkPvhsnQVe6a4dmhlgi/qxj90NcCX8MTHhKDpt0gnDNHRQycnzk9oMSsF13wmrVmCpNfT9FOIMq4gqVGWxonC03YFW65vnWls5+IW1KQu6ECJF7KHHFAWYoNrlSpDi2MdLhScPcOsMPIzcCyK7fTdYhyTUhMR2T5BcMBOmMpC/xlZLWVL++DPyJ3az02c2ghCGRNIaXf1A89tVhlUBLHMSQlS0usohw/b0EkhsRnOaFTjco0bJFxa5xiWS6hVuSzcpxxyIp1WoX7wR4haajjb0gjmThu4poBtQUqp7sN0P8e7tw/fzTtG7+xnaZSU9vfE4NUq9HsTSRbx9btFpufv6FTm3jizewr/tRortlgJK2kfzArSuA+3Sytw0fbh2oTSnJPTSsSmK3WRFEREe+9bn3IIluT+OoXxPMczDX9xdtCZ47MD08jlZV+74pUKpzK6tFzNCpuGtx7isM1TNO+N8A0EHskpVJcXUvHi+/66NE+BY23HuJa50MQox3xhBTcSThusKIb29DxCIZCKszugaI14iASYqqKSZnUguUxJAPbplSN+myJIL7S5IN8iDADG28/wGqHgCJz42pOYy0IMGcVzn2Nt634SHkPtwwP/jf2d0TJgcKHD4hVBq1lisj9MNtHZG2dMpt74FcvdcanX9nG55xv77G1Cd0+X0F0EKTJj4S/gg8E1pvTw+aFa4BzaEggb
 +HpbLafr
 aCVdNYaaFg+Y3QrlnOtMUrIZGJgrBq03b/SMWS/D/qeVmD4n8M3hAj3s0ju1k3TlsorE52dzOse8iXT+/M2Yr9VwwubyL5nHada7Sfk4CbFheBQwVevI4vw0OEiins58cXrnL7fkehmGb2DSyHPAfBWJBaJhi1/3hhLLGL095Me/sy5gM1o5NIZmh9Xi4wl1/e7Mv1JXRU6uugC6vNj81kHkM3iEg3/USWLhC5HJ8GWJDtSc3G3g98JAMfKSHvMkhz1PcYB4k6w3dH5NPWmy1rRxo5uQ+8jbxRmT7LVTSCuucLfBzjJMK3sTTHXn6QQ05nqJ1y/qq8V6JRv1vQVasas0JinN23iVVBGJ19ajGvqvIGsS3N0x1/NOXJF7T+CBqeQS2cFgeZRvXR4LB/9YY4yRLzu7tZiAYQ7pgv3u0yFFAR17DDHaZsGDoMXruLdnauDbQe56wL3RelhrYQe+IRHSIfxjO5LeBu+L8L4bNMC4XcoziFFoWqFeNc0JfLgdfYh/vfaNFn3qJD+MfJOdtLARL4wxuPnZ8YMef92f7jArjx/oEiKV3G+LF/ytehtGXYKvXnIIDCqfdA68fcgugf3GDNLhEpRNazR7Rb0TvTaKY0FI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

cgroup.procs is produced by walking tasks and picking the leaders, so it
lists a process where its leader is. When a process is migrated while its
leader is exiting, the leader stays in the old cgroup, and cgroup.procs
lists the process there and not where its threads are.

Add css_proc_iter, which walks the processes that belong to a css, and
switch cgroup.procs to it. The iterator yields the signal_struct of each
process, pinned until the next step. A process is now listed in the cgroup
its css_set is in, which is where its threads were migrated to.

A walk shows live processes by default, as before. CSS_PROC_ITER_WITH_DEAD
also shows a process all of whose tasks are exiting, for as long as any of
them is on a css_set task list.

css_proc_iter is built on css_set_iter like css_task_iter is. A process's
entry can move or go away between two steps of a walk, and
css_set_skip_iters() moves the iterators which are about to visit it to the
next entry first. It is called from cgroup_signal_free(), which is inline in
cgroup.h, so make it available there. A process which stays in the css
throughout a walk is visited at least once.

There is one exception, which walks of tasks already have. A walk of a
thread root can miss a process if one of its tasks is moved on a cgroup1
hierarchy meanwhile, as the process can then move to a css_set which the
walk has passed. See find_existing_css_set().

cgroup_file_ctx gets ->procs.proc_iter for cgroup.procs. The task iterator
next to it is only used by cgroup.threads now and becomes ->procs.task_iter.
cgroup_threads_start() is the only caller of __cgroup_threads_start() left
and absorbs it.

Signed-off-by: Tejun Heo <tj@kernel.org>
Cc: Oleg Nesterov <oleg@redhat.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Zhan Xusheng <zhanxusheng@xiaomi.com>
---
 include/linux/cgroup.h          |  19 +++
 kernel/cgroup/cgroup-internal.h |   3 +-
 kernel/cgroup/cgroup.c          | 223 +++++++++++++++++++++++++++-----
 3 files changed, 213 insertions(+), 32 deletions(-)

diff --git a/include/linux/cgroup.h b/include/linux/cgroup.h
index a4ccb5e6ef60..9ee92daf6c9f 100644
--- a/include/linux/cgroup.h
+++ b/include/linux/cgroup.h
@@ -95,6 +95,18 @@ struct css_task_iter {
 	struct task_struct		*cur_task;
 };
 
+enum css_proc_iter_flags {
+	CSS_PROC_ITER_WITH_DEAD = (1U << 0), /* include processes with no live task */
+};
+
+/* a css_proc_iter should be treated as an opaque object */
+struct css_proc_iter {
+	struct css_set_iter		csi;
+	unsigned int			flags;
+
+	struct signal_struct		*cur_sig;
+};
+
 enum cgroup_lifetime_events {
 	CGROUP_LIFETIME_ONLINE,
 	CGROUP_LIFETIME_OFFLINE,
@@ -202,6 +214,7 @@ void cgroup_task_release(struct task_struct *p);
 void cgroup_task_free(struct task_struct *p);
 
 void put_css_set_locked(struct css_set *cset);
+void css_set_skip_iters(struct css_set *cset, struct list_head *node);
 
 int cgroup_init_early(void);
 int cgroup_init(void);
@@ -230,6 +243,11 @@ void css_task_iter_start(struct cgroup_subsys_state *css, unsigned int flags,
 struct task_struct *css_task_iter_next(struct css_task_iter *it);
 void css_task_iter_end(struct css_task_iter *it);
 
+void css_proc_iter_start(struct cgroup_subsys_state *css, unsigned int flags,
+			 struct css_proc_iter *it);
+struct signal_struct *css_proc_iter_next(struct css_proc_iter *it);
+void css_proc_iter_end(struct css_proc_iter *it);
+
 /**
  * css_for_each_child - iterate through children of a css
  * @pos: the css * to use as the loop cursor
@@ -676,6 +694,7 @@ static inline void cgroup_signal_free(struct signal_struct *sig)
 	WARN_ON_ONCE(sig->cset_nr_tasks);
 
 	guard(spinlock_irqsave)(&css_set_lock);
+	css_set_skip_iters(signal_css_set(sig), &sig->cset_node);
 	list_del(&sig->cset_node);
 	put_css_set_locked(signal_css_set(sig));
 }
diff --git a/kernel/cgroup/cgroup-internal.h b/kernel/cgroup/cgroup-internal.h
index 1b86bba4e18a..c4d230482d84 100644
--- a/kernel/cgroup/cgroup-internal.h
+++ b/kernel/cgroup/cgroup-internal.h
@@ -75,7 +75,8 @@ struct cgroup_file_ctx {
 
 	struct {
 		bool			started;
-		struct css_task_iter	iter;
+		struct css_task_iter	task_iter;	/* cgroup.threads */
+		struct css_proc_iter	proc_iter;	/* cgroup.procs */
 	} procs;
 
 	struct {
diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
index a6816c01550c..5e9bbde6c093 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -864,7 +864,7 @@ static void css_set_update_populated(struct css_set *cset, bool populated)
  * The entry at @node is leaving a list of @cset. Advance the iterators which
  * are pointing to it so that they can resume at the next position.
  */
-static void css_set_skip_iters(struct css_set *cset, struct list_head *node)
+void css_set_skip_iters(struct css_set *cset, struct list_head *node)
 {
 	struct css_set_iter *csi;
 
@@ -979,6 +979,7 @@ static void css_set_move_proc(struct signal_struct *sig, struct css_set *to_cset
 	if (from_cset == to_cset)
 		return;
 
+	css_set_skip_iters(from_cset, &sig->cset_node);
 	get_css_set(to_cset);
 	rcu_assign_pointer(sig->css_set, to_cset);
 	list_move_tail(&sig->cset_node, &to_cset->procs);
@@ -5635,15 +5636,132 @@ void css_task_iter_end(struct css_task_iter *it)
 		put_task_struct(it->cur_task);
 }
 
-static void cgroup_threads_release(struct kernfs_open_file *of)
+/**
+ * css_proc_iter_advance - Advance a process iterator by one process
+ * @it: the iterator to advance
+ *
+ * Return the next process which @it should visit and move @it past it, or %NULL
+ * if the walk is over. See css_task_iter_advance() for how ->csi.pos is used.
+ */
+static struct signal_struct *css_proc_iter_advance(struct css_proc_iter *it)
+{
+	struct signal_struct *sig;
+
+	lockdep_assert_held(&css_set_lock);
+repeat:
+	if (!it->csi.pos)
+		return NULL;
+
+	/* walk ->procs of the css_set, then move on to the next css_set */
+	if (it->csi.pos == &it->csi.cur_cset->procs) {
+		css_set_iter_next(&it->csi);
+		goto repeat;
+	}
+
+	sig = list_entry(it->csi.pos, struct signal_struct, cset_node);
+	it->csi.pos = it->csi.pos->next;
+
+	/*
+	 * Hide processes with no live task by default. CSS_PROC_ITER_WITH_DEAD
+	 * shows them for as long as any of their tasks is on a css_set task
+	 * list.
+	 */
+	if (it->flags & CSS_PROC_ITER_WITH_DEAD) {
+		if (!sig->cset_nr_tasks)
+			goto repeat;
+	} else if (!atomic_read(&sig->live)) {
+		goto repeat;
+	}
+
+	return sig;
+}
+
+/**
+ * css_proc_iter_start - Initiate process iteration
+ * @css: the css to walk processes of
+ * @flags: CSS_PROC_ITER_* flags
+ * @it: the process iterator to use
+ *
+ * Initiate iteration through the processes which belong to @css, see
+ * signal_css_set(). A process which stays in @css throughout the iteration is
+ * visited at least once. One which is migrated may be visited more than once or
+ * not at all.
+ *
+ * As with tasks, a process in a thread root can be missed if one of its tasks
+ * is moved on a cgroup1 hierarchy during the iteration. See
+ * find_existing_css_set().
+ *
+ * The caller can call css_proc_iter_next() to walk through the processes until
+ * the function returns NULL. On completion of iteration, css_proc_iter_end()
+ * must be called.
+ */
+void css_proc_iter_start(struct cgroup_subsys_state *css, unsigned int flags,
+			 struct css_proc_iter *it)
+{
+	memset(it, 0, sizeof(*it));
+
+	guard(spinlock_irqsave)(&css_set_lock);
+
+	it->flags = flags;
+	/* processes are on domain css_sets, there's nothing on threaded ones */
+	css_set_iter_start(&it->csi, css, false, offsetof(struct css_set, procs));
+	css_set_iter_next(&it->csi);
+}
+
+/**
+ * css_proc_iter_next - Return the next process for the iterator
+ * @it: the process iterator being iterated
+ *
+ * Return the signal_struct of the next process, or %NULL when the iteration
+ * reaches the end. The signal_struct stays pinned until the next call or
+ * css_proc_iter_end().
+ */
+struct signal_struct *css_proc_iter_next(struct css_proc_iter *it)
+{
+	struct signal_struct *sig;
+
+	if (it->cur_sig) {
+		put_signal_struct(it->cur_sig);
+		it->cur_sig = NULL;
+	}
+
+	guard(spinlock_irqsave)(&css_set_lock);
+
+	/*
+	 * @sig passed the filters, so one of its tasks is on a css_set task
+	 * list and can't be freed while css_set_lock is held. The task holds a
+	 * reference on @sig.
+	 */
+	sig = css_proc_iter_advance(it);
+	if (sig)
+		it->cur_sig = get_signal_struct(sig);
+
+	return it->cur_sig;
+}
+
+/**
+ * css_proc_iter_end - Finish process iteration
+ * @it: the process iterator to finish
+ *
+ * Finish process iteration started by css_proc_iter_start().
+ */
+void css_proc_iter_end(struct css_proc_iter *it)
+{
+	css_set_iter_end(&it->csi);
+
+	if (it->cur_sig)
+		put_signal_struct(it->cur_sig);
+}
+
+static void cgroup_procs_release(struct kernfs_open_file *of)
 {
 	struct cgroup_file_ctx *ctx = of->priv;
 
 	if (ctx->procs.started)
-		css_task_iter_end(&ctx->procs.iter);
+		css_proc_iter_end(&ctx->procs.proc_iter);
 }
 
-static void *cgroup_threads_next(struct seq_file *s, void *v, loff_t *pos)
+static void *cgroup_procs_next(struct seq_file *s, void *v, loff_t *pos)
 {
 	struct kernfs_open_file *of = s->private;
 	struct cgroup_file_ctx *ctx = of->priv;
@@ -5651,48 +5769,96 @@ static void *cgroup_threads_next(struct seq_file *s, void *v, loff_t *pos)
 	if (pos)
 		(*pos)++;
 
-	return css_task_iter_next(&ctx->procs.iter);
+	return css_proc_iter_next(&ctx->procs.proc_iter);
 }
 
-static void *__cgroup_threads_start(struct seq_file *s, loff_t *pos, unsigned int iter_flags)
+static void *cgroup_procs_start(struct seq_file *s, loff_t *pos)
 {
 	struct kernfs_open_file *of = s->private;
 	struct cgroup *cgrp = seq_css(s)->cgroup;
 	struct cgroup_file_ctx *ctx = of->priv;
-	struct css_task_iter *it = &ctx->procs.iter;
+	struct css_proc_iter *it = &ctx->procs.proc_iter;
 
 	/*
-	 * When a seq_file is seeked, it's always traversed sequentially
-	 * from position 0, so we can simply keep iterating on !0 *pos.
+	 * All processes of a threaded subtree belong to the domain cgroup of
+	 * the subtree. Only threads can be distributed across the subtree.
+	 * Reject reads on cgroup.procs in the subtree proper. They're always
+	 * empty anyway.
 	 */
+	if (cgroup_is_threaded(cgrp))
+		return ERR_PTR(-EOPNOTSUPP);
+
+	/* see cgroup_threads_start() for the handling of *pos */
 	if (!ctx->procs.started) {
 		if (WARN_ON_ONCE((*pos)))
 			return ERR_PTR(-EINVAL);
-		css_task_iter_start(&cgrp->self, iter_flags, it);
+		css_proc_iter_start(&cgrp->self, 0, it);
 		ctx->procs.started = true;
 	} else if (!(*pos)) {
-		css_task_iter_end(it);
-		css_task_iter_start(&cgrp->self, iter_flags, it);
-	} else
-		return it->cur_task;
+		css_proc_iter_end(it);
+		css_proc_iter_start(&cgrp->self, 0, it);
+	} else {
+		return it->cur_sig;
+	}
 
-	return cgroup_threads_next(s, NULL, NULL);
+	return cgroup_procs_next(s, NULL, NULL);
 }
 
-static void *cgroup_procs_start(struct seq_file *s, loff_t *pos)
+static int cgroup_procs_show(struct seq_file *s, void *v)
+{
+	struct signal_struct *sig = v;
+	struct pid *tgid;
+
+	/* the tgid is detached when the process is reaped, skip it then */
+	guard(rcu)();
+	tgid = sig->pids[PIDTYPE_TGID];
+	if (tgid)
+		seq_printf(s, "%d\n", pid_vnr(tgid));
+	return 0;
+}
+
+static void cgroup_threads_release(struct kernfs_open_file *of)
+{
+	struct cgroup_file_ctx *ctx = of->priv;
+
+	if (ctx->procs.started)
+		css_task_iter_end(&ctx->procs.task_iter);
+}
+
+static void *cgroup_threads_next(struct seq_file *s, void *v, loff_t *pos)
 {
+	struct kernfs_open_file *of = s->private;
+	struct cgroup_file_ctx *ctx = of->priv;
+
+	if (pos)
+		(*pos)++;
+
+	return css_task_iter_next(&ctx->procs.task_iter);
+}
+
+static void *cgroup_threads_start(struct seq_file *s, loff_t *pos)
+{
+	struct kernfs_open_file *of = s->private;
 	struct cgroup *cgrp = seq_css(s)->cgroup;
+	struct cgroup_file_ctx *ctx = of->priv;
+	struct css_task_iter *it = &ctx->procs.task_iter;
 
 	/*
-	 * All processes of a threaded subtree belong to the domain cgroup
-	 * of the subtree.  Only threads can be distributed across the
-	 * subtree.  Reject reads on cgroup.procs in the subtree proper.
-	 * They're always empty anyway.
+	 * When a seq_file is seeked, it's always traversed sequentially from
+	 * position 0, so we can simply keep iterating on !0 *pos.
 	 */
-	if (cgroup_is_threaded(cgrp))
-		return ERR_PTR(-EOPNOTSUPP);
+	if (!ctx->procs.started) {
+		if (WARN_ON_ONCE((*pos)))
+			return ERR_PTR(-EINVAL);
+		css_task_iter_start(&cgrp->self, 0, it);
+		ctx->procs.started = true;
+	} else if (!(*pos)) {
+		css_task_iter_end(it);
+		css_task_iter_start(&cgrp->self, 0, it);
+	} else
+		return it->cur_task;
 
-	return __cgroup_threads_start(s, pos, CSS_TASK_ITER_PROCS | CSS_TASK_ITER_THREADED);
+	return cgroup_threads_next(s, NULL, NULL);
 }
 
 static int cgroup_threads_show(struct seq_file *s, void *v)
@@ -5820,11 +5986,6 @@ static ssize_t cgroup_procs_write(struct kernfs_open_file *of,
 	return __cgroup_procs_write(of, buf, true) ?: nbytes;
 }
 
-static void *cgroup_threads_start(struct seq_file *s, loff_t *pos)
-{
-	return __cgroup_threads_start(s, pos, 0);
-}
-
 static ssize_t cgroup_threads_write(struct kernfs_open_file *of,
 				    char *buf, size_t nbytes, loff_t off)
 {
@@ -5843,10 +6004,10 @@ static struct cftype cgroup_base_files[] = {
 		.name = "cgroup.procs",
 		.flags = CFTYPE_NS_DELEGATABLE,
 		.file_offset = offsetof(struct cgroup, procs_file),
-		.release = cgroup_threads_release,
+		.release = cgroup_procs_release,
 		.seq_start = cgroup_procs_start,
-		.seq_next = cgroup_threads_next,
-		.seq_show = cgroup_threads_show,
+		.seq_next = cgroup_procs_next,
+		.seq_show = cgroup_procs_show,
 		.write = cgroup_procs_write,
 	},
 	{
-- 
2.56.1


