Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1DC4A606A32F
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 02:03:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HOkORSMt
Received: by kanga.kvack.org (Postfix)
	id CF6F06B05B2; Sat, 19 Dec 2026 21:02:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CCE7D6B05B4; Sat, 19 Dec 2026 21:02:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BE3DF6B05B6; Sat, 19 Dec 2026 21:02:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 918B56B05B2
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 21:02:59 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id E98DB160ED6
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 02:02:58 +0000 (UTC)
X-FDA: 85562713236.12.8696131
Received: from mta1.migadu.com (out-188.mta1.migadu.com [95.215.58.188])
	by imf13.hostedemail.com (Postfix) with ESMTP id 0519520004
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 02:02:56 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=HOkORSMt;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf13.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.188 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797732177;
	b=B2f/35nEJ4r0a1JxhNHNgLdzxFBIhXxeGIOL/AzGJGWun6qf1Nm5n8+p9qhQzjwddLmnLT
	Bv9fBQKG2L3cBHK3dAWMocAybAGwRzmBnXR7z/CU5sdvW+rol3KFH9scWtTbYczoD3dVM3
	S0UkuNeqL8I4VQN+F3LtGhpJ6CyoQJg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797732177;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pred/+rLGaiOobnapWI5wBtmeZlhAYY4MZLD5Hpve+0=;
	b=x/2FcirNTBCyTsemcJ9HKtccuVXSKWvJxBqxqTms7ttYfp8/R/jTYDOibgu5NUskdDie4L
	9JWvGhYviEPvpcrskWssj28qZvns41PEh/MaN9ZCZbxME4AGgFHv7Pqmu5HNHoIC9V8ENy
	0eWJuey11Ctr81WWjrsG4G/JJJG9T6s=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=HOkORSMt;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf13.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.188 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=PxHgR2CfjppcXXexdagaofV3pJYIzIzYyYlWDfFgTvM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797732175; v=1; x=1798336975;
 b=HOkORSMtjk4vqUjzh5ik9DkXn+o6UTnb5Hjw0R71jkY83tCHzB+hrfmIsDVsb7EJojlssHV/
 A6I7+SXue2K35c1UiRJ4NF0myW7sabq4EQ4IbCYCbtJKfxqSIqxuNAHJ3CZBhnRIKIuFjXeZ5sX
 nwttongkNaD/STyWj/dlMOTQ=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 047f3e3441a4c836;
	Sun, 20 Dec 2026 02:02:55 +0000
X-Mizu-Trace-ID: 047f3e3441a4c836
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
	stable@vger.kernel.org,
	Chris Down <chris@chrisdown.name>
Subject: [PATCH v5 1/8] cgroup: kill a child forked while cgroup.kill runs
Date: Sat, 19 Dec 2026 18:02:33 -0800
Message-ID: <20261220020240.1706607-2-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261220020240.1706607-1-shakeel.butt@linux.dev>
References: <20261220020240.1706607-1-shakeel.butt@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 8chgg3j351ut9f8emuhzrgpfz68sd7qo
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 0519520004
X-HE-Tag: 1797732176-347697
X-HE-Meta: U2FsdGVkX1/TTxH3QnYMM8M4ucxuKIXIiwI3wmaXdG0dtwOzRqMnz5JvyI9laFRlENMdrMhLrBcNzCfRwFi5M4EYA2P7NdFbiUJf9XpEOUhw/jGnKePerfRf0CisMBimBk81nopF/lG9RN7GL68CZExrNw3cr7HTerDuXWDLszZgp4Hg2JNH5XahuBV1GBYiPjBHF01iPKb8BmMAGOQf43jRy+BtoqdIrwrmBpBecwiiopKEgv2N0aAIiSJGfRXdtat0jzplmbSmA2+aItlAwLY1xZ0jOdx1FwC+JNGnY96Sk/sz43jmjfUFjnypr3wkMIXoaWEZrx8Q4Fhk4nQoyzFiqAPR3Zf9ZIcQ+wYsQdu9DgZ13Jl2hmm35WyVQlvhpCDsIGsg73bJan65vM0Wi64Wdg8KbZ8mXnTbMz58tifK6alleIOvr34qXBUlOMzwfIbe+z6yvFC5jB42lZOG+KeyDjHmTa/VgD7HlRxzWqGqSByqlqBotbh7cl8FOP2VkFApQy/pfcdOE4Kcc7Hs7p5KzoRrxGzX2Z/uC20dva/TWy+vAHsSefB4mPn+B46bvdVB4dAOKeVf/sW63uFsn1oGDXoyz79zlwNrZxp5ktQiyEsnNtv7cuTahrEfZq8hEMVOOnwKYTxLMREeAkC/R1oIC02ilyetIjTPnIYsb3NpGDb/+ucl4CGbxjXS55t6M631R1BtWYc+iIyTpmJ3Eo+j3QDzGTO3BmpXePKAjsmznq9OjwTcwEkHUi+cx0lLcZkdlNKxgkAxhruOc5ysNsVasyHE8+jfwkZpyiSJQX3Cf8tAvs1j4nAy9mI+HNcpLRKC9awnt9I7Z0esyCqtJNH9HrRYsenU9o6s1Q3b1VHLfrTznd3UdHB4oL+YiuMfZIb4rCyhDGEuPFNHC+56YMG4Vz9CCXEDCurJJc9qLNA8naioHymw5rp0NN5+QQw+yaoyupVs4w+iKfpDPx8
 WlVxfw9P
 a/dRWZrx3+Bxq7ZIsb+lTSewqFHSCifJl794GoMST61vXc2hY0CYdeNpLSyrtGKMUweVWDGO/K05Fh8IAgjjrWoatJPry/rHlPpmiv7vG/mhp8iMVH58oC8yOEB6v3Z01ATqunf4USpNapgEh4rd8KS6IDnQBdi+zLVolG9gnrcKSCIUxJs4amUMY/J2FY3n4S8o2WdV2j/j7Nathx4jnR177Sv28mIsFV0GeP1d6jp++snb+i16W8QrHZysUIg6SavAMWs/j4FxSNyPuH+DomfQwKaySwjTHh3L2g1dKadOWPuLGsmg8ClvQ/xqsNo8SYodDNmMvT2yDGMHyTHDpfgUiWuJFUFQNLLUU6Lramd+RrIQazimhg4QuybOPyEut/jGSoFB5LZ2Mccb8JAo/FMo/H3hTUsEnkG3yKEo0hIKO/LC6xWMCupqckVnnAYRTJCUlu1NkwncmDkPUMa2dlQCTmg==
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
Reviewed-by: Chris Down <chris@chrisdown.name>
Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
---
 include/linux/cgroup-defs.h |  6 +++---
 kernel/cgroup/cgroup.c      | 37 +++++++++++++++++++++++--------------
 2 files changed, 26 insertions(+), 17 deletions(-)

diff --git a/include/linux/cgroup-defs.h b/include/linux/cgroup-defs.h
index 01b7b6ae1a07..ae0ff2d7bd4b 100644
--- a/include/linux/cgroup-defs.h
+++ b/include/linux/cgroup-defs.h
@@ -543,10 +543,10 @@ struct cgroup {
 	int nr_threaded_children;	/* # of live threaded child cgroups */
 
 	/*
-	 * Sequence number for cgroup.kill. Incremented with both cgroup_mutex
-	 * and css_set_lock held. Readers hold either one.
+	 * Held for writing while cgroup.kill walks the cgroup's tasks, see
+	 * __cgroup_kill(). Writers hold cgroup_mutex.
 	 */
-	unsigned int kill_seq;
+	seqcount_t kill_seq;
 
 	struct kernfs_node *kn;		/* cgroup kernfs entry */
 	struct cgroup_file procs_file;	/* handle for "cgroup.procs" */
diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
index aa745ca1853d..a5b2e418663b 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -2314,6 +2314,7 @@ static void init_cgroup_housekeeping(struct cgroup *cgrp)
 	INIT_LIST_HEAD(&cgrp->cset_links);
 	INIT_LIST_HEAD(&cgrp->pidlists);
 	mutex_init(&cgrp->pidlist_mutex);
+	seqcount_init(&cgrp->kill_seq);
 	cgrp->self.cgroup = cgrp;
 	cgrp->self.flags |= CSS_ONLINE;
 	cgrp->dom_cgrp = cgrp;
@@ -4511,9 +4512,16 @@ static void __cgroup_kill(struct cgroup *cgrp)
 
 	lockdep_assert_held(&cgroup_mutex);
 
-	spin_lock_irq(&css_set_lock);
-	cgrp->kill_seq++;
-	spin_unlock_irq(&css_set_lock);
+	/*
+	 * The walk can signal a forking parent after copy_process() passed its
+	 * fatal_signal_pending() check, and can pass the parent before the
+	 * child is linked. So hold kill_seq for writing during the walk:
+	 * cgroup_post_fork() kills the child if a walk was running when
+	 * cgroup_css_set_fork() sampled kill_seq, or if one started since. The
+	 * raw helpers don't require preemption to be off, which this walk
+	 * needs, and the readers never wait for the count to become even.
+	 */
+	raw_write_seqcount_begin(&cgrp->kill_seq);
 
 	css_task_iter_start(&cgrp->self, CSS_TASK_ITER_THREADED, &it);
 	while ((task = css_task_iter_next(&it))) {
@@ -4528,6 +4536,8 @@ static void __cgroup_kill(struct cgroup *cgrp)
 		send_sig(SIGKILL, task, 0);
 	}
 	css_task_iter_end(&it);
+
+	raw_write_seqcount_end(&cgrp->kill_seq);
 }
 
 static void cgroup_kill(struct cgroup *cgrp)
@@ -7163,7 +7173,7 @@ static int cgroup_css_set_fork(struct kernel_clone_args *kargs)
 	spin_lock_irq(&css_set_lock);
 	cset = task_css_set(current);
 	get_css_set(cset);
-	kargs->kill_seq = cset->dfl_cgrp->kill_seq;
+	kargs->kill_seq = raw_seqcount_begin(&cset->dfl_cgrp->kill_seq);
 	spin_unlock_irq(&css_set_lock);
 
 	if (!(kargs->flags & CLONE_INTO_CGROUP)) {
@@ -7227,7 +7237,7 @@ static int cgroup_css_set_fork(struct kernel_clone_args *kargs)
 
 	put_css_set(cset);
 	kargs->cgrp = dst_cgrp;
-	kargs->kill_seq = dst_cgrp->kill_seq;
+	kargs->kill_seq = raw_seqcount_begin(&dst_cgrp->kill_seq);
 	return ret;
 
 err:
@@ -7347,7 +7357,7 @@ void cgroup_post_fork(struct task_struct *child,
 		      struct kernel_clone_args *kargs)
 	__releases(&cgroup_threadgroup_rwsem) __releases(&cgroup_mutex)
 {
-	unsigned int cgrp_kill_seq = 0;
+	bool kill_raced = false;
 	unsigned long cgrp_flags = 0;
 	bool kill = false;
 	struct cgroup_subsys *ss;
@@ -7361,13 +7371,12 @@ void cgroup_post_fork(struct task_struct *child,
 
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
+		kill_raced = read_seqcount_retry(&cgrp->kill_seq,
+						 kargs->kill_seq);
 
 		WARN_ON_ONCE(!list_empty(&child->cg_list));
 		css_set_add_nr_tasks(cset, 1);
@@ -7402,7 +7411,7 @@ void cgroup_post_fork(struct task_struct *child,
 		 * child down right after we finished preparing it for
 		 * userspace.
 		 */
-		kill = kargs->kill_seq != cgrp_kill_seq;
+		kill = kill_raced;
 	}
 
 	spin_unlock_irq(&css_set_lock);
-- 
2.53.1-Meta


