Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0BAE4606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 16:56:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RNOZzEYl
Received: by kanga.kvack.org (Postfix)
	id 0BA1D6B05B9; Wed,  9 Dec 2026 11:55:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 01ADB6B05BA; Wed,  9 Dec 2026 11:55:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E9A876B05BB; Wed,  9 Dec 2026 11:55:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B45536B05B9
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 11:55:57 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 4145B8047E
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:55:47 +0000 (UTC)
X-FDA: 85525046334.02.4FEC809
Received: from mta1.migadu.com (out-89.mta1.migadu.com [95.215.58.89])
	by imf05.hostedemail.com (Postfix) with ESMTP id 2CD94100004
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:55:44 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=RNOZzEYl;
	spf=pass (imf05.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.89 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796835345;
	b=KElTPp6I30kUI++DRNSHdt1QuJuczzn3qDPo0lPWRBpsj7OtI/xUe2q2C+z9qEjSE3USfA
	k3m03Fh5p/yuwRhyZBRSQiaQHL0AWovxsy4TkO+rI8pwU/5ZbVYVnNQZdmRQNYCAcFaBPJ
	bb5nYcOr7Ap2ivAjS/nrkBK08d15noE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796835345;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EVxW35l7Sx17sElZ7aeWT9bibid3MTXdYqrtvc/UbCU=;
	b=QxseZREYWoB5vVY+gho6K4cx7CGS4wVUMRiCXDv6m//IudKviLTJhV4gK859IJTVrEi1ib
	uYVvxPMVkU8zVm8mxwHf28F56DUWjNnAYMmmXjAICOo52ZhP+MG0d3AhmYnH5J8ilX0jJI
	LLjJgPTP9sxfIjolmtsl88CuSknhD3E=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=RNOZzEYl;
	spf=pass (imf05.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.89 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=xeFKpMm1cN0i/HJH2kObUexgUYdX6pRXmICgIlXUGrM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796835343; v=1; x=1797440143;
 b=RNOZzEYlIdIjwFz+4dQUGQWnl2IieK6L8u33zy3pODzTCFjXlsDeu6olBPBSUjPa/EkrTNyO
 XAb0VvaBRjH5zWvyy1Yurm7Fc051zBo96QRyGPiD5mizf8fwAD/q59ZMX/KUdZzmdkhl62LGDVQ
 fvz1nTIWkSI5JgiTi7s3oXkY=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 3d5e4729f44bde3f;
	Wed, 09 Dec 2026 16:55:43 +0000
X-Mizu-Trace-ID: 3d5e4729f44bde3f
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
	stable@vger.kernel.org
Subject: [PATCH v4 1/8] cgroup: kill a child forked while cgroup.kill runs
Date: Wed,  9 Dec 2026 08:55:18 -0800
Message-ID: <20261209165525.3433580-2-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261209165525.3433580-1-shakeel.butt@linux.dev>
References: <20261209165525.3433580-1-shakeel.butt@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 2CD94100004
X-Rspam-User:
X-Stat-Signature: 3qhsmsgd6j9nk88aejnj4uocm71uy7es
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796835344-988827
X-HE-Meta: U2FsdGVkX19jpITClPtFtb+h/wbXtewpXixLcvjhHWG6py0QnRoUZ46r6617Az8p3fqe63F6WU/sR8/2G/hscYnLeXtHa6RV8BJ8j4drOtfIt8xEUp6Ng7w2u90BSIBMpIKh3WzPHx0T8J2grz6isRdbnHKEprgqSrgka3Sdgk6jfXjGbEqiYoONDT8RWzjFKSaA6XXfMR460/l44LE074m0Dm/fjp5oB36wQMYyuW3DBc/KkFTV8k1Uw/NjS7nJBHsrEYK4nAHE1DNreyaLaGTVCsHUgJvhYZYBmecF9yvt2gLAofruseLo64lpLRcO76XJWE8dxpPrnwX08/K3JjS2HQjMILJbjB7tXZ6w+LZrWUewzu5u+cFENWLyOyYqQQyYKjGC1aoV511R5wEdUTWZuWw9t9PCFWQMu7+6/UhEVvLYm8VyA8vx7mEcL1eX9pLvVaQRB3QVCIKXEcdSsu/273EAtbUwX3ZAX8i4jefAxN/zVM7Ltamo9FEgUWUKM4HREQMP3YdWvfSuzPWsdYKquBoKfGMfbyita9j+5Um5vRSXie9hTWQa+RY4YXWtb+mOMWGBaMf9CMuZEkUpvZRHscbEAP6NG95qJ5zdF2qBiUqIKEALz8+t3X+sdTsEhxfH7L0XaUFAvhu3mS8+Y3YYW6fctTAx06wA1SuMz1tdcOQjqncO8cpIZzmGTQvWn42K9wYVpAJp4BNDRq1mLkfWPrIyabjbytgsp1uP4oXOClxJ8ybCqlMZPv2KQYqGQLFUhoA2IWTJG1yHr9ES1s6FDgM2ushVAXO0xI/U8HK34bMrsFziPpbZHGoEhuVOjY0kI+5bjLi9AgsbE+eC7+hNZQp0ajLymoBOm2IxcQNrnRwLHt3XZS+TRdiPUmYC6/5m/E/zNcxYwrODbCcrNt5FzQ6KHlY7n2DBp5k8/+Wakt6Pca22oXlZuMzuBqmb97rz2TlaAbiTPK95nVq
 is9kZseR
 DiLU/1DVDpolp05Uv2tRg/OoBMk+fpAJD+BzKINg50b0fcbA2AZwJ8362kxZw+YuPNp1vrDfjv0nfDctNG3O8sk+u6QPTKI6E9a9rihtKaiRh3JdnHGpCqMOh3Y+8+CYjvjtaPuGJwnWnyw83lntF6F297YDckg7HgFxvoqIPf3AdnRDKc5Ru9yv0CH/8aXoMtglO1fZ1HNMj7Y/DMaN+m8lALTuAf/y3w+LWUfBi/Zj4htuchO4DWHrLMObT3oyUE92zuuEOVt+utHjY12WKul2wcw0/TZ73ngtoWCVdVZK+aCA7tcOW3/VUfMpBb30UsM7tW5TGlQD7OpcZSbauIj6vvZ/kdAVdQhopLnOKC4/k+25UfsuiTmRSeMu+MbdmtJdjsOTw1CPkezxyE5hjoFNcYvxRa0GkpDefIkrG7DYALHu9jtAVwEkOHt4w7e7eu6UvWi8Cs/WPl2D50mdcRhK/dg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A process forked while cgroup.kill is walking its parent's cgroup can
survive the kill:

  kill                               fork
  ----                               ----
  kill_seq++
                                     cgroup_can_fork() reads kill_seq
  iterator returns the parent
  and moves on
                                     copy_process() sees no SIGKILL yet
                                     and commits to the fork
  send SIGKILL to the parent
                                     cgroup_post_fork() links the child
                                     behind the iterator; kill_seq is
                                     unchanged, so the child lives

The fork read kill_seq after the kill started, so the check from commit
b69bb476dee9 ("cgroup: fix race between fork and cgroup.kill") misses it.
The window is the gap between the iterator step and send_sig(), and
preemption can stretch it.

Make kill_seq a seqcount and hold it for writing while __cgroup_kill()
walks the tasks. cgroup_post_fork() kills the child if
read_seqcount_retry() fails, that is, if a walk was running when the fork
sampled kill_seq or one started since. A walk that ended before the
sample has already sent SIGKILL to the parent, so the fork fails. A walk
that starts after the child is linked finds the child. CLONE_INTO_CGROUP
forks hold cgroup_mutex across both reads, so the check never fires for
them.

The walk is preemptible and the readers never wait for the count to
become even, so use the raw write helpers.

Reproduced in a VM with a sleep between the iterator and send_sig(): the
child survived in 5 of 5 runs, and in 0 of 5 with this patch.

Fixes: b69bb476dee9 ("cgroup: fix race between fork and cgroup.kill")
Cc: stable@vger.kernel.org # v5.14+
Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
---
 include/linux/cgroup-defs.h |  6 +++---
 kernel/cgroup/cgroup.c      | 37 +++++++++++++++++++++++--------------
 2 files changed, 26 insertions(+), 17 deletions(-)

diff --git a/include/linux/cgroup-defs.h b/include/linux/cgroup-defs.h
index cbfe8937647c..a3e2b570f8cf 100644
--- a/include/linux/cgroup-defs.h
+++ b/include/linux/cgroup-defs.h
@@ -528,10 +528,10 @@ struct cgroup {
 	int nr_threaded_children;	/* # of live threaded child cgroups */
 
 	/*
-	 * Sequence number for cgroup.kill. Incremented with both cgroup_mutex
-	 * and css_set_lock held. Readers hold either one.
+	 * Held for writing while cgroup.kill walks the cgroup's tasks, see
+	 * __cgroup_kill().  Writers hold cgroup_mutex.
 	 */
-	unsigned int kill_seq;
+	seqcount_t kill_seq;
 
 	struct kernfs_node *kn;		/* cgroup kernfs entry */
 	struct cgroup_file procs_file;	/* handle for "cgroup.procs" */
diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
index e5f92b92362a..02f4f57b41f7 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -2134,6 +2134,7 @@ static void init_cgroup_housekeeping(struct cgroup *cgrp)
 	INIT_LIST_HEAD(&cgrp->cset_links);
 	INIT_LIST_HEAD(&cgrp->pidlists);
 	mutex_init(&cgrp->pidlist_mutex);
+	seqcount_init(&cgrp->kill_seq);
 	cgrp->self.cgroup = cgrp;
 	cgrp->self.flags |= CSS_ONLINE;
 	cgrp->dom_cgrp = cgrp;
@@ -4330,9 +4331,16 @@ static void __cgroup_kill(struct cgroup *cgrp)
 
 	lockdep_assert_held(&cgroup_mutex);
 
-	spin_lock_irq(&css_set_lock);
-	cgrp->kill_seq++;
-	spin_unlock_irq(&css_set_lock);
+	/*
+	 * The walk can signal a forking parent after copy_process() passed its
+	 * fatal_signal_pending() check, and can pass the parent before the
+	 * child is linked.  So hold kill_seq for writing during the walk:
+	 * cgroup_post_fork() kills the child if a walk was running when
+	 * cgroup_css_set_fork() sampled kill_seq, or if one started since.  The
+	 * raw helpers don't require preemption to be off, which this walk
+	 * needs, and the readers never wait for the count to become even.
+	 */
+	raw_write_seqcount_begin(&cgrp->kill_seq);
 
 	css_task_iter_start(&cgrp->self, CSS_TASK_ITER_THREADED, &it);
 	while ((task = css_task_iter_next(&it))) {
@@ -4347,6 +4355,8 @@ static void __cgroup_kill(struct cgroup *cgrp)
 		send_sig(SIGKILL, task, 0);
 	}
 	css_task_iter_end(&it);
+
+	raw_write_seqcount_end(&cgrp->kill_seq);
 }
 
 static void cgroup_kill(struct cgroup *cgrp)
@@ -6970,7 +6980,7 @@ static int cgroup_css_set_fork(struct kernel_clone_args *kargs)
 	spin_lock_irq(&css_set_lock);
 	cset = task_css_set(current);
 	get_css_set(cset);
-	kargs->kill_seq = cset->dfl_cgrp->kill_seq;
+	kargs->kill_seq = raw_seqcount_begin(&cset->dfl_cgrp->kill_seq);
 	spin_unlock_irq(&css_set_lock);
 
 	if (!(kargs->flags & CLONE_INTO_CGROUP)) {
@@ -7034,7 +7044,7 @@ static int cgroup_css_set_fork(struct kernel_clone_args *kargs)
 
 	put_css_set(cset);
 	kargs->cgrp = dst_cgrp;
-	kargs->kill_seq = dst_cgrp->kill_seq;
+	kargs->kill_seq = raw_seqcount_begin(&dst_cgrp->kill_seq);
 	return ret;
 
 err:
@@ -7154,7 +7164,7 @@ void cgroup_post_fork(struct task_struct *child,
 		      struct kernel_clone_args *kargs)
 	__releases(&cgroup_threadgroup_rwsem) __releases(&cgroup_mutex)
 {
-	unsigned int cgrp_kill_seq = 0;
+	bool kill_seq_changed = false;
 	unsigned long cgrp_flags = 0;
 	bool kill = false;
 	struct cgroup_subsys *ss;
@@ -7168,13 +7178,12 @@ void cgroup_post_fork(struct task_struct *child,
 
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
+		/* see __cgroup_kill() */
+		kill_seq_changed = read_seqcount_retry(&cgrp->kill_seq,
+						       kargs->kill_seq);
 
 		WARN_ON_ONCE(!list_empty(&child->cg_list));
 		cset->nr_tasks++;
@@ -7209,7 +7218,7 @@ void cgroup_post_fork(struct task_struct *child,
 		 * child down right after we finished preparing it for
 		 * userspace.
 		 */
-		kill = kargs->kill_seq != cgrp_kill_seq;
+		kill = kill_seq_changed;
 	}
 
 	spin_unlock_irq(&css_set_lock);
-- 
2.53.1-Meta


