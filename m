Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5B791606A681
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 01:30:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iavwxiSs
Received: by kanga.kvack.org (Postfix)
	id DC6C16B05B7; Fri, 11 Dec 2026 20:30:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D7C6A6B05B8; Fri, 11 Dec 2026 20:30:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C662F6B05B9; Fri, 11 Dec 2026 20:30:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 977BC6B05B7
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 20:30:37 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 1E370120B83
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 01:30:37 +0000 (UTC)
X-FDA: 85533601314.14.D32DDA3
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id 7308D10000B
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 01:30:35 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iavwxiSs;
	spf=pass (imf05.hostedemail.com: domain of tj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797039035;
	b=3/Cs3tWXGm73rKlkJ/rkTuu6z1rn8cSOFsQ0YXQHo5tztZi78zbs8jl827k4vNyd2dAVS4
	BuEbuyyAbzIjBx045O0G1gcgsu4/UiBgkIpnAVHSFlZPR8e+VDvFAnynLm2uq+27/DXS8m
	khgAAROrHKQWrD1Wm/OFUpCpc3PSi6k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797039035;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uA1RG/UXPvOgWp0nKR7oE8yrO8g3sp4yL7AZeaUO7N0=;
	b=i79k/jyqgc8pUkycL/VWNJFOJKS1b+YdteSnFCV4yPnPRiCXdoQLoMXBI3aDXKiEJFplMr
	s47o5Ukv2JQyvSo6K6RLakdoyT4fPh7QDdv4kss6G9dVFlfE85Cyx5LDbNe05h9GOTGevs
	EH/KL1e9swRY+Tr0N6kBOHA6YcxmzXg=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iavwxiSs;
	spf=pass (imf05.hostedemail.com: domain of tj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BF52440D3D;
	Sat, 12 Dec 2026 01:30:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 870E21F01572;
	Sat, 12 Dec 2026 01:30:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797039034;
	bh=uA1RG/UXPvOgWp0nKR7oE8yrO8g3sp4yL7AZeaUO7N0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iavwxiSskxv1FkuTCiJMzffetRtzAlsTnUdSbWBRiUFx9b1YUismez2AE+91fE/Yp
	 u6o0QOyi170A/VjmiizXA89l5F5XIN4iG7T9h4vZE3WUZ9ZbuQ9tI0ZvZMYayvNt8T
	 tMHd1FXBApZXLLzpkOL2jVYLA/LLrbPxoIoKGLQ1r12djpYE3FhcqM7NX6I8Z3GO7/
	 95jeswV8rA/+SNIcPzeHSIypEg6a3tyQHoLzOu/yTX29qn2fJff9kTp9PNvvftsYCl
	 keArDtX3RW2FTn3G4wJAbKneNFelI3dcp5urXtg0dlkeed706CVHa+bJCLN6dDL7Ur
	 q81kbFNCawDbw==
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
Subject: [PATCH 05/13] cgroup: Move the css_set iteration state of css_task_iter into its own struct
Date: Fri, 11 Dec 2026 15:30:20 -1000
Message-ID: <20261212013028.2105011-6-tj@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212013028.2105011-1-tj@kernel.org>
References: <20261212013028.2105011-1-tj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 7308D10000B
X-Stat-Signature: 5i1jf8xhcoc98ujfj4xhqw31qpszxbzz
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797039035-518349
X-HE-Meta: U2FsdGVkX1+2Mb0mjoPEW8KxsBwbr/FfWXM3llJfuTyuKyDLmEoUjj2IKcwCSgHSZyLeuqdrITSqukKdPBCPCQc/AGzHCkSGi2pdwEphB4gvwWMoCd99SDDUKbWDeug6RXdzHnBsotYEN2zpgn80qS+fU65fQr4QWdIpXv8wsvv2iglKo8tXczqblvjX+veWtjMVmijfa1MvXmowTAveC13yPFataYQO7pkmtb8/+oSr4VIFMhtx+g6WDNZDGXfHwgzeNcjULag8cCrjWUcDlnHHI800hMiEQN1/AQ0JXbqR4cm+O6ggEGw51O7oya4as3m2lgoebSdt59OicvNDQNR9mHHI4ORwYN4SMv0Ycz43cKeT93mz6mFHAuH+kwhGxCZ2hT4Ek1pe64fOcuZoVKZz4WnEGagZr0nKSwaSIgxB4Su2MeF7tYLRYbHktocYNnTBVNRT7CZhyNa8cJQaKcQm2KCf5t9zGczDG3zL8hOPyjaNcmKdz+yIJ2o+ksI59vHtTx6eXRG1yjFJ7RHg2uzmWWaURswBFoNR9MqnReplYIIP7t3PdX/Y1b4F7vYlc/oZJ576bkuq26J+gHceufFRsblKfG+KDZqm1x48hXRq2EX4A09rsOl9lzZTETZKvMOtb5JqxtjtsddaZYLEBuHYIXYglbIXFt/Aa7i/4w+LpG8qPdbYbb/5wPatGXXigBu3QWAW1fStyAw5vwWzsI5+S9ebLTl6bkDwKpYX/cTVM8D8eUytbAQ2EM3Db8SSCaoUjI02IeUByFN/Le7peI3x4S9tNa0MAdk3E0YmoePPBjiE2EWXxcbS/2uB+5gFh0vURjeVzDQG2N23NBg2nLHQtvm5OlksYCL82a5MWy/H4WnVQBXgBn/7CfFrkqCqrj29uagRFX/6xXDTrdQPHqEirXySLUCitpIrg8+eTkxzSUAN/wfgd+mauxpk+BFTrDR+4tkfcAdyOWk2mWz
 TZqF0xog
 EvT/dsXE7vMRlrAfzThjy4Atby7C0+Z+35ESShh/QTfdisBOnFdqEGkfSY3ucaIbF/XJyr/nc//nLrXA2FKRXabqXaYgv5JPkWaXgQdp2crJzfJsocx8FON1u9+N3iBpGvxuNA48khm2S/Axwdgo1+BhLxE+yKw9qsbtZGN6eM9yqWMhxQsV7md/cdEYYpOjlhTVAuAJsqwU2TIvRpQayIudGvmL85geJmE4uNfLyX/B17mSPXN890Rub1lRNRSBgFJX8CkFgXj654skoMzr42zIdy14Kcw4wJraf6KUngtaG40u2sHraTz5k7uvk7KR+6ymvWv8gyupi97i5lr01huK0dH18XvcjEjHcSxjdg4FCCe2YZYPH+ohg9rHJcqQe7bfsUVxsbE+5QBW5I4trXgJS9oaQqQwJfQxLG26txCcggSjGVgYXYrpoyoEitc72oJ/ypXBIVxVjuy5syzJkx9m/hMFl3KlmgtbUoollQPzKXDT4LO8YKTFF1kMelt9LekmX
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

css_task_iter walks the css_sets of a css and the tasks on each. Most of its
state is about the former and about holding a position on a list of the
css_set being walked, neither of which is specific to tasks.

An iterator over the processes of a css is going to be added and needs the
same. To prepare for sharing it, move that state into struct css_set_iter
and embed it in css_task_iter as ->csi. ->task_pos becomes ->csi.pos. No
functional change.

Signed-off-by: Tejun Heo <tj@kernel.org>
---
 include/linux/cgroup.h |  24 ++++++---
 kernel/cgroup/cgroup.c | 119 +++++++++++++++++++++--------------------
 2 files changed, 77 insertions(+), 66 deletions(-)

diff --git a/include/linux/cgroup.h b/include/linux/cgroup.h
index 25445a308e63..ca05a678f222 100644
--- a/include/linux/cgroup.h
+++ b/include/linux/cgroup.h
@@ -57,10 +57,12 @@ enum css_task_iter_flags {
 	CSS_TASK_ITER_WITH_DEAD = (1U << 2),  /* include exiting tasks */
 };
 
-/* a css_task_iter should be treated as an opaque object */
-struct css_task_iter {
+/*
+ * Walks the css_sets of a css and, in each, the entries on one of its lists.
+ * Embedded in the iterators below.
+ */
+struct css_set_iter {
 	struct cgroup_subsys		*ss;
-	unsigned int			flags;
 
 	struct list_head		*cset_pos;
 	struct list_head		*cset_head;
@@ -68,15 +70,23 @@ struct css_task_iter {
 	struct list_head		*tcset_pos;
 	struct list_head		*tcset_head;
 
-	struct list_head		*task_pos;
+	struct css_set			*cur_dcset;
 
-	struct list_head		*cur_tasks_head;
+	/* the css_set being walked and the next entry to look at in it */
 	struct css_set			*cur_cset;
-	struct css_set			*cur_dcset;
-	struct task_struct		*cur_task;
+	struct list_head		*pos;
 	struct list_head		iters_node;	/* css_set->task_iters */
 };
 
+/* a css_task_iter should be treated as an opaque object */
+struct css_task_iter {
+	struct css_set_iter		csi;
+	unsigned int			flags;
+
+	struct list_head		*cur_tasks_head;
+	struct task_struct		*cur_task;
+};
+
 enum cgroup_lifetime_events {
 	CGROUP_LIFETIME_ONLINE,
 	CGROUP_LIFETIME_OFFLINE,
diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
index 5268f430bf37..f23782536702 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -871,7 +871,7 @@ static void css_set_skip_task_iters(struct css_set *cset,
 {
 	struct css_task_iter *it;
 
-	list_for_each_entry(it, &cset->task_iters, iters_node)
+	list_for_each_entry(it, &cset->task_iters, csi.iters_node)
 		css_task_iter_skip(it, task);
 }
 
@@ -895,9 +895,9 @@ static void css_set_splice_mg_tasks(struct css_set *cset)
 		return;
 
 	/* an iterator which is done with ->tasks is at its head */
-	list_for_each_entry(it, &cset->task_iters, iters_node)
-		if (it->task_pos == &cset->tasks)
-			it->task_pos = cset->mg_tasks.next;
+	list_for_each_entry(it, &cset->task_iters, csi.iters_node)
+		if (it->csi.pos == &cset->tasks)
+			it->csi.pos = cset->mg_tasks.next;
 
 	list_splice_tail_init(&cset->mg_tasks, &cset->tasks);
 }
@@ -2159,12 +2159,12 @@ int rebind_subsystems(struct cgroup_root *dst_root, u32 ss_mask)
 			 * all css_sets of scgrp together in same order to dcgrp,
 			 * patch in-flight iterators to preserve correct iteration.
 			 * since the iterator is always advanced right away and
-			 * finished when it->cset_pos meets it->cset_head, so only
-			 * update it->cset_head is enough here.
+			 * finished when cset_pos meets cset_head, so only
+			 * update cset_head is enough here.
 			 */
-			list_for_each_entry(it, &cset->task_iters, iters_node)
-				if (it->cset_head == &scgrp->e_csets[ss->id])
-					it->cset_head = &dcgrp->e_csets[ss->id];
+			list_for_each_entry(it, &cset->task_iters, csi.iters_node)
+				if (it->csi.cset_head == &scgrp->e_csets[ss->id])
+					it->csi.cset_head = &dcgrp->e_csets[ss->id];
 		}
 		spin_unlock_irq(&css_set_lock);
 
@@ -5336,16 +5336,17 @@ static void css_task_iter_clear_cur_cset(struct css_task_iter *it)
 {
 	lockdep_assert_held(&css_set_lock);
 
-	if (it->cur_cset) {
-		list_del(&it->iters_node);
-		put_css_set_locked(it->cur_cset);
-		it->cur_cset = NULL;
+	if (it->csi.cur_cset) {
+		list_del(&it->csi.iters_node);
+		put_css_set_locked(it->csi.cur_cset);
+		it->csi.cur_cset = NULL;
 	}
-	it->task_pos = NULL;
+	it->csi.pos = NULL;
 }
 
 static struct css_set *css_task_iter_next_css_set(struct css_task_iter *it)
 {
+	struct css_set_iter *csi = &it->csi;
 	struct list_head *l;
 	struct cgrp_cset_link *link;
 	struct css_set *cset;
@@ -5353,44 +5354,44 @@ static struct css_set *css_task_iter_next_css_set(struct css_task_iter *it)
 	lockdep_assert_held(&css_set_lock);
 
 	/* find the next threaded cset */
-	if (it->tcset_pos) {
-		l = it->tcset_pos->next;
+	if (csi->tcset_pos) {
+		l = csi->tcset_pos->next;
 
-		if (l != it->tcset_head) {
-			it->tcset_pos = l;
+		if (l != csi->tcset_head) {
+			csi->tcset_pos = l;
 			return container_of(l, struct css_set,
 					    threaded_csets_node);
 		}
 
-		it->tcset_pos = NULL;
+		csi->tcset_pos = NULL;
 	}
 
 	/* find the next cset */
-	l = it->cset_pos;
+	l = csi->cset_pos;
 	l = l->next;
-	if (l == it->cset_head) {
-		it->cset_pos = NULL;
+	if (l == csi->cset_head) {
+		csi->cset_pos = NULL;
 		return NULL;
 	}
 
-	if (it->ss) {
-		cset = container_of(l, struct css_set, e_cset_node[it->ss->id]);
+	if (csi->ss) {
+		cset = container_of(l, struct css_set, e_cset_node[csi->ss->id]);
 	} else {
 		link = list_entry(l, struct cgrp_cset_link, cset_link);
 		cset = link->cset;
 	}
 
-	it->cset_pos = l;
+	csi->cset_pos = l;
 
 	/* initialize threaded css_set walking */
 	if (it->flags & CSS_TASK_ITER_THREADED) {
-		if (it->cur_dcset)
-			put_css_set_locked(it->cur_dcset);
-		it->cur_dcset = cset;
+		if (csi->cur_dcset)
+			put_css_set_locked(csi->cur_dcset);
+		csi->cur_dcset = cset;
 		get_css_set(cset);
 
-		it->tcset_head = &cset->threaded_csets;
-		it->tcset_pos = &cset->threaded_csets;
+		csi->tcset_head = &cset->threaded_csets;
+		csi->tcset_pos = &cset->threaded_csets;
 	}
 
 	return cset;
@@ -5417,9 +5418,9 @@ static void css_task_iter_advance_css_set(struct css_task_iter *it)
 		 * freed.
 		 */
 		css_task_iter_clear_cur_cset(it);
-		if (it->cur_dcset) {
-			put_css_set_locked(it->cur_dcset);
-			it->cur_dcset = NULL;
+		if (it->csi.cur_dcset) {
+			put_css_set_locked(it->csi.cur_dcset);
+			it->csi.cur_dcset = NULL;
 		}
 		return;
 	}
@@ -5441,15 +5442,15 @@ static void css_task_iter_advance_css_set(struct css_task_iter *it)
 	 */
 	css_task_iter_clear_cur_cset(it);
 	get_css_set(cset);
-	it->cur_cset = cset;
-	list_add(&it->iters_node, &cset->task_iters);
+	it->csi.cur_cset = cset;
+	list_add(&it->csi.iters_node, &cset->task_iters);
 
 	/*
 	 * Start on ->tasks whether it has tasks or not. css_task_iter_advance()
 	 * moves on from an empty list like it does from one it is done with.
 	 */
 	it->cur_tasks_head = &cset->tasks;
-	it->task_pos = it->cur_tasks_head->next;
+	it->csi.pos = it->cur_tasks_head->next;
 }
 
 static void css_task_iter_skip(struct css_task_iter *it,
@@ -5457,8 +5458,8 @@ static void css_task_iter_skip(struct css_task_iter *it,
 {
 	lockdep_assert_held(&css_set_lock);
 
-	if (it->task_pos == &task->cg_list)
-		it->task_pos = it->task_pos->next;
+	if (it->csi.pos == &task->cg_list)
+		it->csi.pos = it->csi.pos->next;
 }
 
 /**
@@ -5468,7 +5469,7 @@ static void css_task_iter_skip(struct css_task_iter *it,
  * Return the next task which @it should visit and move @it past it, or %NULL if
  * the walk is over.
  *
- * ->task_pos is the next entry to look at. It isn't looked at until this
+ * ->csi.pos is the next entry to look at. It isn't looked at until this
  * function gets to it, so it may be a task which is going to be filtered out or
  * the head of a list which @it is done with. This is what allows
  * css_task_iter_skip() to just move it to the next entry.
@@ -5479,28 +5480,28 @@ static struct task_struct *css_task_iter_advance(struct css_task_iter *it)
 
 	lockdep_assert_held(&css_set_lock);
 repeat:
-	if (!it->task_pos)
+	if (!it->csi.pos)
 		return NULL;
 
 	/*
 	 * We go through cset tasks, mg_tasks and dying_tasks, when consumed we
 	 * move onto the next cset.
 	 */
-	if (it->task_pos == &it->cur_cset->tasks) {
-		it->cur_tasks_head = &it->cur_cset->mg_tasks;
-		it->task_pos = it->cur_tasks_head->next;
+	if (it->csi.pos == &it->csi.cur_cset->tasks) {
+		it->cur_tasks_head = &it->csi.cur_cset->mg_tasks;
+		it->csi.pos = it->cur_tasks_head->next;
 	}
-	if (it->task_pos == &it->cur_cset->mg_tasks) {
-		it->cur_tasks_head = &it->cur_cset->dying_tasks;
-		it->task_pos = it->cur_tasks_head->next;
+	if (it->csi.pos == &it->csi.cur_cset->mg_tasks) {
+		it->cur_tasks_head = &it->csi.cur_cset->dying_tasks;
+		it->csi.pos = it->cur_tasks_head->next;
 	}
-	if (it->task_pos == &it->cur_cset->dying_tasks) {
+	if (it->csi.pos == &it->csi.cur_cset->dying_tasks) {
 		css_task_iter_advance_css_set(it);
 		goto repeat;
 	}
 
-	task = list_entry(it->task_pos, struct task_struct, cg_list);
-	it->task_pos = it->task_pos->next;
+	task = list_entry(it->csi.pos, struct task_struct, cg_list);
+	it->csi.pos = it->csi.pos->next;
 
 	/*
 	 * Hide tasks that are exiting but not yet removed by default. Keep
@@ -5517,12 +5518,12 @@ static struct task_struct *css_task_iter_advance(struct css_task_iter *it)
 			goto repeat;
 
 		/* and dying leaders w/o live member threads */
-		if (it->cur_tasks_head == &it->cur_cset->dying_tasks &&
+		if (it->cur_tasks_head == &it->csi.cur_cset->dying_tasks &&
 		    !atomic_read(&task->signal->live))
 			goto repeat;
 	} else {
 		/* skip all dying ones */
-		if (it->cur_tasks_head == &it->cur_cset->dying_tasks)
+		if (it->cur_tasks_head == &it->csi.cur_cset->dying_tasks)
 			goto repeat;
 	}
 
@@ -5549,15 +5550,15 @@ void css_task_iter_start(struct cgroup_subsys_state *css, unsigned int flags,
 
 	spin_lock_irqsave(&css_set_lock, irqflags);
 
-	it->ss = css->ss;
+	it->csi.ss = css->ss;
 	it->flags = flags;
 
-	if (CGROUP_HAS_SUBSYS_CONFIG && it->ss)
-		it->cset_pos = &css->cgroup->e_csets[css->ss->id];
+	if (CGROUP_HAS_SUBSYS_CONFIG && it->csi.ss)
+		it->csi.cset_pos = &css->cgroup->e_csets[css->ss->id];
 	else
-		it->cset_pos = &css->cgroup->cset_links;
+		it->csi.cset_pos = &css->cgroup->cset_links;
 
-	it->cset_head = it->cset_pos;
+	it->csi.cset_head = it->csi.cset_pos;
 
 	css_task_iter_advance_css_set(it);
 
@@ -5608,14 +5609,14 @@ void css_task_iter_end(struct css_task_iter *it)
 {
 	unsigned long irqflags;
 
-	if (it->cur_cset) {
+	if (it->csi.cur_cset) {
 		spin_lock_irqsave(&css_set_lock, irqflags);
 		css_task_iter_clear_cur_cset(it);
 		spin_unlock_irqrestore(&css_set_lock, irqflags);
 	}
 
-	if (it->cur_dcset)
-		put_css_set(it->cur_dcset);
+	if (it->csi.cur_dcset)
+		put_css_set(it->csi.cur_dcset);
 
 	if (it->cur_task)
 		put_task_struct(it->cur_task);
-- 
2.56.1


