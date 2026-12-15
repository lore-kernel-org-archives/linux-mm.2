Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1DF8D606A6BC
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 20:54:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ogwVRR2Z
Received: by kanga.kvack.org (Postfix)
	id F3DD76B05B7; Tue, 15 Dec 2026 15:53:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EEE826B05B9; Tue, 15 Dec 2026 15:53:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DB6B16B05BA; Tue, 15 Dec 2026 15:53:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 8BE1C6B05B7
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 15:53:52 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id DBE481A07C7
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 20:53:51 +0000 (UTC)
X-FDA: 85547419062.03.81E290D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf02.hostedemail.com (Postfix) with ESMTP id 2C3A180012
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 20:53:50 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ogwVRR2Z;
	spf=pass (imf02.hostedemail.com: domain of tj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797368030;
	b=Z4sR3H/heizfhsFIxuAYfUCFtKGvWDFrd1L+RUJY1VDpHRo/gjoN7jUgatghr6qXClrNYc
	i0h4UoZ8hHyesjtCgCfCqgvrMKX10ijW0fiqYVG7CQR/tux2ynlhFsd685PRTA3Klaeq4n
	V3vJXWiql8zLicwUbjlC5wjw3XLSa1k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797368030;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1qZ8YSGeHd2Lo6SLwkyvf9hRwnSksKNM7M6792QUYrY=;
	b=UHRT1bHKlZXpIPjWde3HZtHd43GFjoYDATOh1V7Z00aRPn20C33syPia0mssaYUF/CWywO
	X/g61lPNBISTWGL7FdkwiOu1OcAOwYRx7ic80Gyq9CfqBIfmWrqBKR+//JtRI5kd7kULko
	xdhydQ6xVE8QFUz6BmSKEIeZcKQeLSo=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ogwVRR2Z;
	spf=pass (imf02.hostedemail.com: domain of tj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7100E458F2;
	Tue, 15 Dec 2026 20:53:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AE0A1F01566;
	Tue, 15 Dec 2026 20:53:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797368029;
	bh=1qZ8YSGeHd2Lo6SLwkyvf9hRwnSksKNM7M6792QUYrY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ogwVRR2ZFjmxWIRTYXcmJARrNwlCzoXQSRJHOkRyugPZm4ZpX+iT5vPTSF5nbdr/a
	 vE1QxkndaW8HSGtaNworlMrJmPqQnZF+KN/QITm8nDPvimDaPFOlTaZs6LnDDm9gIz
	 dcWwhTrNWWVJng4fyeQL7d9jN8U5VPgGIDF+zA5Qkxswen/eKgpUQ4N6nbILvo7LGk
	 xdFO+vcW57bnSgSb5K5LoNa3REPheUhFXTIxXof3cLH4GFWZ6E3fD+ITbxxatNTpXA
	 sSypZbsqAn293Z4WCUGpeKi3NUY1ml2l8g8J+3bF5YmXqIDLgccZoiFs36kjegkpge
	 CbO+K3b8+1kIg==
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
Subject: [PATCH 06/13] cgroup: Factor css_set iteration out of css_task_iter
Date: Tue, 15 Dec 2026 10:53:35 -1000
Message-ID: <20261215205342.1042564-7-tj@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215205342.1042564-1-tj@kernel.org>
References: <20261215205342.1042564-1-tj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 2C3A180012
X-Rspam-User:
X-Stat-Signature: nz8dhwoubwkrd6k7qjmyz3qfoa7yaw68
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797368030-554842
X-HE-Meta: U2FsdGVkX190IFcJGDizNQxDZDG6wBJysyXN3O1IOWStqIwOqPQwWk1Zz4i3sirP22FeWh3yexLiHPO2AlyXjwCPr4mpMTwFQz6HRsM412EBYCW3qvBqMpp0HKI/dqowMHMqQTk3Bcniux15R56iZxPejEp4M1NIYv4WVPTi6FTcNui1HUKq3H6PmJmyYpAqs6cq4CvEmnOS/orux12aEexn6ZmmUeXR3LG/jvfhn3eQJXiVqfIlaNtk5dGG0mpX3ssqCVPXy/rQzMtCAgpo34Bt4ZIYuWqGsyZ7Hq+znpWfYyPzifNv/+C68ZKVLp8tY/l8lPeCOnQnDmZ52KwVhHhn59WBEQY5bT9RfH3tAF0La7sk73LRHg9o1+/ID0jg8aeolgkm6tdzZmcDJgR6xv44IYX751nZzioSunKAoM3OkC3TFd0xEa0E7AJfesXxi2BnWZZDdzMrwNhXp5BFZ3Hv9lueIanEH0vM5UQ7IVrPb70mk/jGidDXKi9lvihYpCeut8TplEY0jqSOr8rUyBaG9vxfZ7nz7BV+MZcf4g8Ci5MCK3TV1/VyABKyyYfTWgeFHz1vG8NA4lm/uQedhW5hkFvRexjXgz96E1LQt9IBfNt4gfR8KcTd8g0/D0D6kOji0eEtJHMW8WMoDayHgkU5O/3shfvwl+sf4eTkeksqnJWySutsXDtSIGgxDgT/2VqLC6bsZy6jOoU3vwFkTz5tcNambfioU4hLdWkjFP0xlACzVviec/Nr7qPLxJ7k+6mk2L2smiAbF8FamS8BRPvi2yZ5exfGqXAkc1OCc1h0BJQW/5DxOnGR62WlbokbE8sADo8Qdf1QTHF3uJ1CsfNhbtmC8Km5tRGBeMDYUJk3wj8TUOmkLbC1TgRhOP7T1Tw4E2i1uD9SWiGy7PdHvM+xYGP+KIphi+dJiHjYSuVrW0BO2JuK5IXN+fz4FrtWMA2cDNDErFFhdl0LH1f
 vNj1Q9gi
 A2eimtLNtXwhrrOU3Z+Khu+uOSdK43RPW61Hs9Ktv30oICmXQ1ozB9tBgmiMw7RBfWnzKB4AKJiVKtHvpEoLI419yg29wxlpmXThk2tRJQz0/83ejpexXsTYa93ub7UgQFpA9C/3ZyMO3gqo3/TvQMu/cnr+50JYpPlGyq3wOov61hrpIpOlZLIlmFI6nOrIqvQgboSrx7xTJxpTEy5LCl0ptjxq5wPWCRCq55yLHpewDNVLqtXalKgL9uKquRPMp+m2cQNES6OZe4qdFt17+6+NQdviRRI9hUKmwRvQVuABx9B8oY6gvtpfOeXCnu9mq4aD3UYWJ6p37LEFeHoMYd/cxxDbWgbmy+zkOL8pZBbgpWkMekQ9dYPSpDQY+BHrVbacbByLY0UvvrGdsXLkiejTx1EwlDMLfTao+fRl4hp+ywRnNmUGhPWROo85c6+QlTObHJaveOkwXO1JUVF1dpCz8Q4BhxaW1odyFZ+l1QI0CAtcW5jb7DgVQx3pBQRWKNcpHme031HEeNMc6XUKjN4AAL91+yN3qKHq3cg41d/7LpRxXtJVbWvbA2btWg2GY50b5FPG+y38f76s=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The css_set iteration state of css_task_iter is in struct css_set_iter now,
but the code which works on it is still a part of css_task_iter and takes
the task iterator.

Turn it into css_set_iter_start/next/end(), css_set_iter_clear_cur_cset()
and css_set_skip_iters(), which take the css_set_iter, so that an iterator
over something other than tasks can use them.

- Whether to visit the threaded css_sets of a domain becomes ->threaded,
  which css_task_iter sets from CSS_TASK_ITER_THREADED.

- css_set_iter_start() takes the offset of the list in css_set which the
  iterator walks. css_set_iter_next() pins the css_set which it moves to,
  registers the iterator on it and points ->pos at the first entry of that
  list, so the user only moves ->pos forward. It also drops the css_sets at
  the end of the walk.

- css_set_skip_iters() replaces css_set_skip_task_iters() and takes the list
  node which is leaving. Only the address is compared, so it doesn't matter
  what kind of entry an iterator is walking, and ->task_iters of css_set
  becomes ->cset_iters for all of them.

No functional change.

Signed-off-by: Tejun Heo <tj@kernel.org>
Tested-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
---
 include/linux/cgroup-defs.h |   4 +-
 include/linux/cgroup.h      |  10 +-
 kernel/cgroup/cgroup.c      | 227 +++++++++++++++++++-----------------
 3 files changed, 131 insertions(+), 110 deletions(-)

diff --git a/include/linux/cgroup-defs.h b/include/linux/cgroup-defs.h
index 858c615ff0c8..db5bb39a6fed 100644
--- a/include/linux/cgroup-defs.h
+++ b/include/linux/cgroup-defs.h
@@ -326,8 +326,8 @@ struct css_set {
 	 */
 	struct list_head procs;
 
-	/* all css_task_iters currently walking this cset */
-	struct list_head task_iters;
+	/* all css_set_iters currently walking this cset */
+	struct list_head cset_iters;
 
 	/*
 	 * On the default hierarchy, ->subsys[ssid] may point to a css
diff --git a/include/linux/cgroup.h b/include/linux/cgroup.h
index a01f47485bf9..098f63ebe547 100644
--- a/include/linux/cgroup.h
+++ b/include/linux/cgroup.h
@@ -60,9 +60,17 @@ enum css_task_iter_flags {
 /*
  * Walks the css_sets of a css and, in each, the entries on one of its lists.
  * Embedded in the iterators below.
+ *
+ * ->pos is the next entry to look at in ->cur_cset. css_set_iter_next() sets it
+ * when it moves to a css_set and the user moves it forward as it consumes
+ * entries. Between steps, while css_set_lock isn't held, it can also be moved
+ * by css_set_skip_iters() when the entry it is on leaves the list and by
+ * css_set_splice_mg_tasks().
  */
 struct css_set_iter {
 	struct cgroup_subsys		*ss;
+	bool				threaded;
+	size_t				head_offset;	/* of the list to walk in css_set */
 
 	struct list_head		*cset_pos;
 	struct list_head		*cset_head;
@@ -75,7 +83,7 @@ struct css_set_iter {
 	/* the css_set being walked and the next entry to look at in it */
 	struct css_set			*cur_cset;
 	struct list_head		*pos;
-	struct list_head		iters_node;	/* css_set->task_iters */
+	struct list_head		iters_node;	/* css_set->cset_iters */
 };
 
 /* a css_task_iter should be treated as an opaque object */
diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
index f23782536702..d5618f6c5552 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -274,8 +274,6 @@ static u16 cgroup_feature_disable_mask __read_mostly;
 
 static int cgroup_apply_control(struct cgroup *cgrp);
 static void cgroup_finalize_control(struct cgroup *cgrp, int ret);
-static void css_task_iter_skip(struct css_task_iter *it,
-			       struct task_struct *task);
 static int cgroup_destroy_locked(struct cgroup *cgrp);
 static void kill_css_sync(struct cgroup_subsys_state *css);
 static void kill_css_finish(struct cgroup_subsys_state *css);
@@ -722,7 +720,7 @@ struct css_set init_css_set = {
 	.mg_tasks		= LIST_HEAD_INIT(init_css_set.mg_tasks),
 	.dying_tasks		= LIST_HEAD_INIT(init_css_set.dying_tasks),
 	.procs			= LIST_HEAD_INIT(init_css_set.procs),
-	.task_iters		= LIST_HEAD_INIT(init_css_set.task_iters),
+	.cset_iters		= LIST_HEAD_INIT(init_css_set.cset_iters),
 	.threaded_csets		= LIST_HEAD_INIT(init_css_set.threaded_csets),
 	.cgrp_links		= LIST_HEAD_INIT(init_css_set.cgrp_links),
 	.mg_src_preload_node	= LIST_HEAD_INIT(init_css_set.mg_src_preload_node),
@@ -863,16 +861,18 @@ static void css_set_update_populated(struct css_set *cset, bool populated)
 }
 
 /*
- * @task is leaving, advance task iterators which are pointing to it so
- * that they can resume at the next position.
+ * The entry at @node is leaving a list of @cset. Advance the iterators which
+ * are pointing to it so that they can resume at the next position.
  */
-static void css_set_skip_task_iters(struct css_set *cset,
-				    struct task_struct *task)
+static void css_set_skip_iters(struct css_set *cset, struct list_head *node)
 {
-	struct css_task_iter *it;
+	struct css_set_iter *csi;
 
-	list_for_each_entry(it, &cset->task_iters, csi.iters_node)
-		css_task_iter_skip(it, task);
+	lockdep_assert_held(&css_set_lock);
+
+	list_for_each_entry(csi, &cset->cset_iters, iters_node)
+		if (csi->pos == node)
+			csi->pos = node->next;
 }
 
 /**
@@ -887,7 +887,7 @@ static void css_set_skip_task_iters(struct css_set *cset,
  */
 static void css_set_splice_mg_tasks(struct css_set *cset)
 {
-	struct css_task_iter *it;
+	struct css_set_iter *csi;
 
 	lockdep_assert_held(&css_set_lock);
 
@@ -895,9 +895,9 @@ static void css_set_splice_mg_tasks(struct css_set *cset)
 		return;
 
 	/* an iterator which is done with ->tasks is at its head */
-	list_for_each_entry(it, &cset->task_iters, csi.iters_node)
-		if (it->csi.pos == &cset->tasks)
-			it->csi.pos = cset->mg_tasks.next;
+	list_for_each_entry(csi, &cset->cset_iters, iters_node)
+		if (csi->pos == &cset->tasks)
+			csi->pos = cset->mg_tasks.next;
 
 	list_splice_tail_init(&cset->mg_tasks, &cset->tasks);
 }
@@ -914,7 +914,7 @@ static void css_set_splice_mg_tasks(struct css_set *cset)
  * instead of moved, @to_cset can be NULL.
  *
  * This function automatically handles populated counter updates and
- * css_task_iter adjustments but the caller is responsible for managing
+ * iterator adjustments but the caller is responsible for managing
  * @from_cset and @to_cset's reference counts.
  */
 static void css_set_move_task(struct task_struct *task,
@@ -929,7 +929,7 @@ static void css_set_move_task(struct task_struct *task,
 	if (from_cset) {
 		WARN_ON_ONCE(list_empty(&task->cg_list));
 
-		css_set_skip_task_iters(from_cset, task);
+		css_set_skip_iters(from_cset, &task->cg_list);
 		list_del_init(&task->cg_list);
 		if (!css_set_populated(from_cset))
 			css_set_update_populated(from_cset, false);
@@ -1461,7 +1461,7 @@ static struct css_set *find_css_set(struct css_set *old_cset,
 	INIT_LIST_HEAD(&cset->mg_tasks);
 	INIT_LIST_HEAD(&cset->dying_tasks);
 	INIT_LIST_HEAD(&cset->procs);
-	INIT_LIST_HEAD(&cset->task_iters);
+	INIT_LIST_HEAD(&cset->cset_iters);
 	INIT_LIST_HEAD(&cset->threaded_csets);
 	INIT_LIST_HEAD(&cset->cgrp_links);
 	INIT_LIST_HEAD(&cset->mg_src_preload_node);
@@ -2127,7 +2127,7 @@ int rebind_subsystems(struct cgroup_root *dst_root, u32 ss_mask)
 		struct cgroup *scgrp = &src_root->cgrp;
 		struct cgroup_subsys_state *css = cgroup_css(scgrp, ss);
 		struct css_set *cset, *cset_pos;
-		struct css_task_iter *it;
+		struct css_set_iter *csi;
 
 		WARN_ON(!css || cgroup_css(dcgrp, ss));
 
@@ -2162,9 +2162,9 @@ int rebind_subsystems(struct cgroup_root *dst_root, u32 ss_mask)
 			 * finished when cset_pos meets cset_head, so only
 			 * update cset_head is enough here.
 			 */
-			list_for_each_entry(it, &cset->task_iters, csi.iters_node)
-				if (it->csi.cset_head == &scgrp->e_csets[ss->id])
-					it->csi.cset_head = &dcgrp->e_csets[ss->id];
+			list_for_each_entry(csi, &cset->cset_iters, iters_node)
+				if (csi->cset_head == &scgrp->e_csets[ss->id])
+					csi->cset_head = &dcgrp->e_csets[ss->id];
 		}
 		spin_unlock_irq(&css_set_lock);
 
@@ -2855,7 +2855,7 @@ static void cgroup_migrate_add_task(struct task_struct *task,
 
 	mgctx->tset.nr_tasks++;
 
-	css_set_skip_task_iters(cset, task);
+	css_set_skip_iters(cset, &task->cg_list);
 	list_move_tail(&task->cg_list, &cset->mg_tasks);
 	if (list_empty(&cset->mg_node))
 		list_add_tail(&cset->mg_node,
@@ -5326,28 +5326,56 @@ bool css_has_online_children(struct cgroup_subsys_state *css)
 	return ret;
 }
 
+static void css_set_iter_start(struct css_set_iter *csi, struct cgroup_subsys_state *css,
+			       bool threaded, size_t head_offset)
+{
+	lockdep_assert_held(&css_set_lock);
+
+	csi->ss = css->ss;
+	csi->threaded = threaded;
+	csi->head_offset = head_offset;
+
+	if (CGROUP_HAS_SUBSYS_CONFIG && csi->ss)
+		csi->cset_pos = &css->cgroup->e_csets[css->ss->id];
+	else
+		csi->cset_pos = &css->cgroup->cset_links;
+
+	csi->cset_head = csi->cset_pos;
+}
+
 /**
- * css_task_iter_clear_cur_cset - Drop the css_set a task iterator is walking
- * @it: the iterator of interest
+ * css_set_iter_clear_cur_cset - Drop the css_set an iterator is walking
+ * @csi: the iterator of interest
  *
- * Unregister @it from the css_set it is walking, if any, and unpin the css_set.
+ * Unregister @csi from the css_set it is walking, if any, and unpin the
+ * css_set.
  */
-static void css_task_iter_clear_cur_cset(struct css_task_iter *it)
+static void css_set_iter_clear_cur_cset(struct css_set_iter *csi)
 {
 	lockdep_assert_held(&css_set_lock);
 
-	if (it->csi.cur_cset) {
-		list_del(&it->csi.iters_node);
-		put_css_set_locked(it->csi.cur_cset);
-		it->csi.cur_cset = NULL;
+	if (csi->cur_cset) {
+		list_del(&csi->iters_node);
+		put_css_set_locked(csi->cur_cset);
+		csi->cur_cset = NULL;
 	}
-	it->csi.pos = NULL;
+	csi->pos = NULL;
 }
 
-static struct css_set *css_task_iter_next_css_set(struct css_task_iter *it)
+/**
+ * css_set_iter_next - Move on to the next css_set
+ * @csi: the iterator to advance
+ *
+ * Make the css_set which follows the current one the one @csi is walking and
+ * return it. ->pos is set to the first entry of the list which @csi walks. The
+ * list may be empty, in which case ->pos is at its head.
+ *
+ * Return %NULL if there is no more. The walk is over then: ->pos is cleared and
+ * the css_sets which @csi holds are dropped.
+ */
+static struct css_set *css_set_iter_next(struct css_set_iter *csi)
 {
-	struct css_set_iter *csi = &it->csi;
-	struct list_head *l;
+	struct list_head *l, *head;
 	struct cgrp_cset_link *link;
 	struct css_set *cset;
 
@@ -5359,8 +5387,8 @@ static struct css_set *css_task_iter_next_css_set(struct css_task_iter *it)
 
 		if (l != csi->tcset_head) {
 			csi->tcset_pos = l;
-			return container_of(l, struct css_set,
-					    threaded_csets_node);
+			cset = container_of(l, struct css_set, threaded_csets_node);
+			goto found;
 		}
 
 		csi->tcset_pos = NULL;
@@ -5371,6 +5399,16 @@ static struct css_set *css_task_iter_next_css_set(struct css_task_iter *it)
 	l = l->next;
 	if (l == csi->cset_head) {
 		csi->cset_pos = NULL;
+		/*
+		 * The walk is over. Drop the css_sets now as the iterator may
+		 * stay around for long, e.g. in an open cgroup.procs file which
+		 * was read to the end, and would keep them from being freed.
+		 */
+		css_set_iter_clear_cur_cset(csi);
+		if (csi->cur_dcset) {
+			put_css_set_locked(csi->cur_dcset);
+			csi->cur_dcset = NULL;
+		}
 		return NULL;
 	}
 
@@ -5384,7 +5422,7 @@ static struct css_set *css_task_iter_next_css_set(struct css_task_iter *it)
 	csi->cset_pos = l;
 
 	/* initialize threaded css_set walking */
-	if (it->flags & CSS_TASK_ITER_THREADED) {
+	if (csi->threaded) {
 		if (csi->cur_dcset)
 			put_css_set_locked(csi->cur_dcset);
 		csi->cur_dcset = cset;
@@ -5393,10 +5431,44 @@ static struct css_set *css_task_iter_next_css_set(struct css_task_iter *it)
 		csi->tcset_head = &cset->threaded_csets;
 		csi->tcset_pos = &cset->threaded_csets;
 	}
+found:
+	/*
+	 * We don't keep css_sets locked across iteration steps and thus need to
+	 * take steps to ensure that iteration can be resumed after the lock is
+	 * re-acquired. Iteration is performed at two levels - css_sets and the
+	 * entries on a list of each, which the user of @csi walks with ->pos.
+	 *
+	 * Once created, a css_set never leaves its cgroup lists, so a pinned
+	 * css_set is guaranteed to stay put and we can resume iteration
+	 * afterwards.
+	 *
+	 * Entries may leave @cset across iteration steps. This is resolved by
+	 * registering each iterator with the css_set currently being walked.
+	 * Whoever removes an entry calls css_set_skip_iters() first, which
+	 * advances the iterators whose next entry it is.
+	 */
+	css_set_iter_clear_cur_cset(csi);
+	get_css_set(cset);
+	csi->cur_cset = cset;
+	list_add(&csi->iters_node, &cset->cset_iters);
+
+	head = (void *)cset + csi->head_offset;
+	csi->pos = head->next;
 
 	return cset;
 }
 
+static void css_set_iter_end(struct css_set_iter *csi)
+{
+	if (csi->cur_cset) {
+		guard(spinlock_irqsave)(&css_set_lock);
+		css_set_iter_clear_cur_cset(csi);
+	}
+
+	if (csi->cur_dcset)
+		put_css_set(csi->cur_dcset);
+}
+
 /**
  * css_task_iter_advance_css_set - advance a task iterator to the next css_set
  * @it: the iterator to advance
@@ -5409,57 +5481,14 @@ static void css_task_iter_advance_css_set(struct css_task_iter *it)
 
 	lockdep_assert_held(&css_set_lock);
 
-	cset = css_task_iter_next_css_set(it);
-	if (!cset) {
-		/*
-		 * The walk is over. Drop the css_sets now as the iterator may
-		 * stay around for long, e.g. in an open cgroup.procs file
-		 * which was read to the end, and would keep them from being
-		 * freed.
-		 */
-		css_task_iter_clear_cur_cset(it);
-		if (it->csi.cur_dcset) {
-			put_css_set_locked(it->csi.cur_dcset);
-			it->csi.cur_dcset = NULL;
-		}
-		return;
-	}
-
-	/*
-	 * We don't keep css_sets locked across iteration steps and thus
-	 * need to take steps to ensure that iteration can be resumed after
-	 * the lock is re-acquired.  Iteration is performed at two levels -
-	 * css_sets and tasks in them.
-	 *
-	 * Once created, a css_set never leaves its cgroup lists, so a
-	 * pinned css_set is guaranteed to stay put and we can resume
-	 * iteration afterwards.
-	 *
-	 * Tasks may leave @cset across iteration steps.  This is resolved
-	 * by registering each iterator with the css_set currently being
-	 * walked and making css_set_move_task() advance iterators whose
-	 * next task is leaving.
-	 */
-	css_task_iter_clear_cur_cset(it);
-	get_css_set(cset);
-	it->csi.cur_cset = cset;
-	list_add(&it->csi.iters_node, &cset->task_iters);
-
 	/*
-	 * Start on ->tasks whether it has tasks or not. css_task_iter_advance()
-	 * moves on from an empty list like it does from one it is done with.
+	 * This starts @it on ->tasks whether it has tasks or not.
+	 * css_task_iter_advance() moves on from an empty list like it does from
+	 * one it is done with.
 	 */
-	it->cur_tasks_head = &cset->tasks;
-	it->csi.pos = it->cur_tasks_head->next;
-}
-
-static void css_task_iter_skip(struct css_task_iter *it,
-			       struct task_struct *task)
-{
-	lockdep_assert_held(&css_set_lock);
-
-	if (it->csi.pos == &task->cg_list)
-		it->csi.pos = it->csi.pos->next;
+	cset = css_set_iter_next(&it->csi);
+	if (cset)
+		it->cur_tasks_head = &cset->tasks;
 }
 
 /**
@@ -5472,7 +5501,7 @@ static void css_task_iter_skip(struct css_task_iter *it,
  * ->csi.pos is the next entry to look at. It isn't looked at until this
  * function gets to it, so it may be a task which is going to be filtered out or
  * the head of a list which @it is done with. This is what allows
- * css_task_iter_skip() to just move it to the next entry.
+ * css_set_skip_iters() to just move it to the next entry.
  */
 static struct task_struct *css_task_iter_advance(struct css_task_iter *it)
 {
@@ -5550,16 +5579,9 @@ void css_task_iter_start(struct cgroup_subsys_state *css, unsigned int flags,
 
 	spin_lock_irqsave(&css_set_lock, irqflags);
 
-	it->csi.ss = css->ss;
 	it->flags = flags;
-
-	if (CGROUP_HAS_SUBSYS_CONFIG && it->csi.ss)
-		it->csi.cset_pos = &css->cgroup->e_csets[css->ss->id];
-	else
-		it->csi.cset_pos = &css->cgroup->cset_links;
-
-	it->csi.cset_head = it->csi.cset_pos;
-
+	css_set_iter_start(&it->csi, css, flags & CSS_TASK_ITER_THREADED,
+			   offsetof(struct css_set, tasks));
 	css_task_iter_advance_css_set(it);
 
 	spin_unlock_irqrestore(&css_set_lock, irqflags);
@@ -5607,16 +5629,7 @@ struct task_struct *css_task_iter_next(struct css_task_iter *it)
  */
 void css_task_iter_end(struct css_task_iter *it)
 {
-	unsigned long irqflags;
-
-	if (it->csi.cur_cset) {
-		spin_lock_irqsave(&css_set_lock, irqflags);
-		css_task_iter_clear_cur_cset(it);
-		spin_unlock_irqrestore(&css_set_lock, irqflags);
-	}
-
-	if (it->csi.cur_dcset)
-		put_css_set(it->csi.cur_dcset);
+	css_set_iter_end(&it->csi);
 
 	if (it->cur_task)
 		put_task_struct(it->cur_task);
@@ -7602,7 +7615,7 @@ void cgroup_task_free(struct task_struct *task)
 
 	if (!list_empty(&task->cg_list)) {
 		spin_lock_irq(&css_set_lock);
-		css_set_skip_task_iters(task_css_set(task), task);
+		css_set_skip_iters(task_css_set(task), &task->cg_list);
 		list_del_init(&task->cg_list);
 		spin_unlock_irq(&css_set_lock);
 	}
-- 
2.56.1


