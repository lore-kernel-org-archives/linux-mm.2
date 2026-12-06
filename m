Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1F3B0606A321
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 11:40:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ei9UZRzv
Received: by kanga.kvack.org (Postfix)
	id 41D516B05C1; Sun,  6 Dec 2026 06:40:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3F4E56B05C2; Sun,  6 Dec 2026 06:40:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 30A1E6B05C3; Sun,  6 Dec 2026 06:40:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id EC9066B05C1
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 06:40:26 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id D17F580790
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 11:40:25 +0000 (UTC)
X-FDA: 85513365210.03.27B4AF6
Received: from mta1.migadu.com (out-135.mta1.migadu.com [95.215.58.135])
	by imf05.hostedemail.com (Postfix) with ESMTP id 8F214100008
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 11:40:23 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ei9UZRzv;
	spf=pass (imf05.hostedemail.com: domain of qiliang.yuan@linux.dev designates 95.215.58.135 as permitted sender) smtp.mailfrom=qiliang.yuan@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796557223;
	b=so3e+aSGuTo2PKynEa66HP7GKbrOdNfcX0y52hfmb7ZxuiU3koiUZoXq53s5nleK+9DAQ4
	W+YxRdZr2Uqdombstsu1XriKHS/xm/ZDhMIPsVXshVFnIOQwOn++sxzS9i5FJYRjP9YJvO
	u+9W5nlUngPIXq/yuI+YlMczjdt/sTg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796557223;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=v8EhtZeLQB3AsiaFhxd0hBkzc1SPy0E4cYhHzVij0KA=;
	b=dRNKtv/wcAz3gZ8aX9QUxNotKVoQVopdO5ZpIwtw9md975/xKnjKuHpV2lxnBBsSppFmRf
	Jgm3eJqVmZPBjHkQBYGDpx4xsK+bMNKCxx9E1nTTpKW/zRJdr7xjXM67oPeX9tJ2JuU/zl
	h+Xu8/Q6L/0t5FUojM87d9o6hYHznSA=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ei9UZRzv;
	spf=pass (imf05.hostedemail.com: domain of qiliang.yuan@linux.dev designates 95.215.58.135 as permitted sender) smtp.mailfrom=qiliang.yuan@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=OAs3lo8mp408p1fO8HyMNT5yRMrvhsIbtOeUkv/UZHE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796557222; v=1; x=1797162022;
 b=ei9UZRzvUY/21jR9v8qphD1Ooa0ZDQfdRnnV/b7S27ptUy3hOaAFVABUyzPdo3Tgu6TAm0C4
 151jYT3CEP2LchGFLMezMfhdgrWpnAKSmsIIAsDYwQbubUHYD1b3jsB2qBFETfUBTtkerGeR9dB
 JSH+Ghyzglv0LfgfUOOrHnd0=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 49f7ebadd5ded6cf;
	Sun, 06 Dec 2026 11:40:19 +0000
X-Mizu-Trace-ID: 49f7ebadd5ded6cf
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Sun, 06 Dec 2026 06:38:45 -0500
Subject: [PATCH 8/8] sched/numa: Share sampled accesses between the threads
 of a process
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-feat-numab-series-v1-8-2af21ad24718@linux.dev>
References: <20261206-feat-numab-series-v1-0-2af21ad24718@linux.dev>
In-Reply-To: <20261206-feat-numab-series-v1-0-2af21ad24718@linux.dev>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, Mel Gorman <mgorman@suse.de>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, 
 David Hildenbrand <david@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>
Cc: Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Valentin Schneider <vschneid@redhat.com>, Zi Yan <ziy@nvidia.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Kefeng Wang <wangkefeng.wang@huawei.com>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, Qiliang Yuan <qiliang.yuan@linux.dev>
X-Mailer: b4 0.13.0
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 8F214100008
X-Rspam-User:
X-Stat-Signature: cmpxbabpf7osm7ejfyoqjdsc8fwxpa7f
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796557223-899924
X-HE-Meta: U2FsdGVkX183ke/xmfy37OiznV0iUNxjAMRwKfSFihg2WawA8NMkd/MMNQmZsb1UVKri2elwOL4IaTSL61tbIb6OLTCtJ4gRsMqpIwKUrzPMf9FJlRkM0cO7MNKVzRtP6c0bdh7mqvt5HFMyKpUYcaGB+5XYy/NeAbWB+w3WRqEWxD963AKWRSST9NL5swj0kblQWGq4UUlqJzyndEzbJgfwDQevARCMyfofdctURjrMjgtt9UT79c1qv8HDJvvpTJaKF/3zVW4XsNxURCH56Re3H97mKNYGDISFbFd8FTC7bHYqdwibCxdT+JjuAr9j9WnQO6Vau8salxmKjLvWxIzs0/nI8x/T32aKxeRRBcsdJ9ZFzIQNZEOZ73z7uNB1Vo97D9fmxWeXdfc9IkMb7HFlNOC++oTHPNb1Ivvu8hRKa56Wx4bjPwzGKwb/G8Vg4DTyq0rJhJ7ux9A8vlwrOj+E4BeVHNpWaOxxRDJiIemrH409jTlUmE8pxe4jmbXdJq008nOYqOPs0tgeyKb1vIacNQg4xUBrY15pQP8ZpZk8YQNMFwoGfqsuV9NPQp/ZdgFBZshGlsTXFfHWBY0ptb+PHZYL6D7+EjYVuSacYz1nvP5K04+92neWM/W1jUGWKzYBv6O9IMM8vXJtiT/645YaWtoEnncn1animGOU8bFSc+zcSWhLy+opacDt8YmPhSC6/TZwq6p154IhK9ii/9yPCixmX0TzZ9SOBs8xpnsU/XW0BBeqfYxrpg8jOYJoeJAnTg+T/TRMCJPUZzFu9nAGQUYc4hoDBZyIiFsby7elurQAt/4Wz4zzgXXpdNEhOVDs9UEQzcDES0kVw5D8ftZqnU4/FLEOBt3aTo7ZcbUW2eniureV7szZigGAjYh3wzlN66Nf0DsiEuORVOknxYbxBrEOZDOrHwK51n46e4oC/cBwzflAfZiwo1aIlp4XmESpQvxX85TO7e16DTO
 qrpj+nAr
 9p6rZoPFShmSriF4Dhm7f07QCbsjd5NpUEWtCVbySPsxIgj4cVSOXGs+TzO8JBT5sACErMTSGupw2qRvCYiCmepR826mVgqpy7mVFyQTI/grCXHqZDBSZijpiZTkAdBu7yuVXl4ZcEP2X9BDekH1hbpntpL7GLk4KBvi0DJcwBOivunnb5B5Fd5bL3xmeJUrEoPi8lXc5LxSUtKTb21Op28nkbB9QCAN0By5u+CMnhl+WbsZtBwnN17ohKLzdaDlSn+FAdHBQ0TZi1GyVRPhin7sWxzeVsgAzh1xotM7K1gIf2cxbNQnPdrnb0+H7pwT3Tz5WHmOINLicYwoSG8rJbvXMp7zNhYzXc6+hTtaajMHIyI/6iJyXakyDH09rrx4mkxKfMvJMNMO2Hw9KUabqqIYGfpUa/14DQieA7q9xhiNxhPpEYGXDRLfPaT291jj97qns
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sampled accesses are accounted to the task that happens to run
task_numa_work(), and only one thread of a process scans at a time.

In a multi-threaded process the samples of the whole address space
therefore go to whichever thread won the scan. The threads that actually
use the memory get little or nothing, so they get no preferred node from
it and are never found to have stuck memory, and the previous patches do
not keep them near it.

Accessed bits do not tell which thread touched a page, so the best that
can be done is to share the samples. Keep the per-node counts in the mm,
let every thread remember how much of them it has folded in, and give
each thread an equal share of what it has not seen yet. A scan that
found accessed pages bumps a sequence count, which makes
task_tick_numa() queue task_numa_work() for the other threads too so
they fold their share in without waiting for their own scan. A new
thread starts from the current counts rather than claiming earlier
samples. A thread that has not folded for longer than one scan takes at
most what one scan can sample and drops the rest, and exec drops the
snapshot together with the old mm.

In an 8-node VM (2 packages of 4 nodes, 8 vCPUs and 4 LLCs per node,
SLIT 10/15/25/27, guest memory on host huge pages), each thread of a
process pins 1 GiB on node 0 as an io_uring buffer or maps it from
hugetlb, then times 2^20 dependent loads through it, starting from node
4. Per-thread means of the second half of 25 s runs, median (range) over
3 rounds alternating with the kernel without this patch; "worst" is the
slowest thread, "on package" the share of run time spent on the package
of the memory:

                    before          after  median   worst  on package (%)
  threads       chase (ms)     chase (ms)  change  change   before  after
  pinned 4   124 (115-220)  122 (117-130)     -2%    -41%       79     96
  pinned 8   143 (127-229)  142 (131-149)     -1%    -35%       73     94
  hugetlb 4  120 (113-217)  115 (113-125)     -5%    -42%       81     96
  hugetlb 8  128 (116-223)  124 (116-130)     -2%    -42%       66     92

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
 include/linux/mm.h       |   2 +-
 include/linux/mm_types.h |  10 ++++
 include/linux/sched.h    |   4 ++
 kernel/fork.c            |   7 +++
 kernel/sched/fair.c      | 117 +++++++++++++++++++++++++++++++++++++++--------
 mm/mempolicy.c           |  11 +++--
 6 files changed, 125 insertions(+), 26 deletions(-)

diff --git a/include/linux/mm.h b/include/linux/mm.h
index df33d4519fae0..938749ff2185c 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -5030,7 +5030,7 @@ void vma_set_file(struct vm_area_struct *vma, struct file *file);
 unsigned long change_prot_numa(struct vm_area_struct *vma,
 			unsigned long start, unsigned long end);
 unsigned long numa_sample_range(struct vm_area_struct *vma, unsigned long start,
-				unsigned long end, unsigned long *node_pages,
+				unsigned long end, atomic_long_t *node_pages,
 				bool all);
 #endif
 
diff --git a/include/linux/mm_types.h b/include/linux/mm_types.h
index 1ed35d258d2e3..5acae2c21b36a 100644
--- a/include/linux/mm_types.h
+++ b/include/linux/mm_types.h
@@ -1398,6 +1398,16 @@ struct mm_struct {
 
 		/* numa_scan_seq prevents two threads remapping PTEs. */
 		int numa_scan_seq;
+
+		/*
+		 * Pages found accessed by sampling accessed bits, per node.
+		 * Only ever grows; each thread folds what it has not seen yet
+		 * into its own NUMA statistics.
+		 */
+		atomic_long_t *numa_sample_pages;
+
+		/* Bumped by every scan that added to numa_sample_pages. */
+		int numa_sample_seq;
 #endif
 		/*
 		 * An operation with batched TLB flushing is going on. Anything
diff --git a/include/linux/sched.h b/include/linux/sched.h
index 6b10159dc34de..3967d84370587 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -1427,6 +1427,10 @@ struct task_struct {
 	unsigned long			*numa_faults;
 	unsigned long			total_numa_faults;
 
+	/* mm->numa_sample_pages as of the last time this task folded it in */
+	unsigned long			*numa_sample_seen;
+	int				numa_sample_seq;
+
 	/*
 	 * numa_faults_locality tracks if faults recorded during the last
 	 * scan window were remote/local or failed to migrate. The task scan
diff --git a/kernel/fork.c b/kernel/fork.c
index d55a7d21a8fb2..86b50bf070d9d 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -731,6 +731,9 @@ void __mmdrop(struct mm_struct *mm)
 
 	WARN_ON_ONCE(mm == current->active_mm);
 	mm_destroy_sched(mm);
+#ifdef CONFIG_NUMA_BALANCING
+	kfree(mm->numa_sample_pages);
+#endif
 	mm_free_pgd(mm);
 	mm_free_id(mm);
 	destroy_context(mm);
@@ -1104,6 +1107,10 @@ static struct mm_struct *mm_init(struct mm_struct *mm, struct task_struct *p)
 	spin_lock_init(&mm->page_table_lock);
 	spin_lock_init(&mm->arg_lock);
 	mm_init_cpumask(mm);
+#ifdef CONFIG_NUMA_BALANCING
+	mm->numa_sample_pages = NULL;
+	mm->numa_sample_seq = 0;
+#endif
 	mm_init_aio(mm);
 	mm_init_owner(mm, p);
 	mm_pasid_init(mm);
diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 515775a8db6ee..4809c06c4de6e 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -4148,6 +4148,10 @@ void task_numa_free(struct task_struct *p, bool final)
 	unsigned long flags;
 	int i;
 
+	/* Also on exec: the snapshot belongs to the old mm */
+	kfree(p->numa_sample_seen);
+	p->numa_sample_seen = NULL;
+
 	if (!numa_faults)
 		return;
 
@@ -4316,6 +4320,81 @@ static bool vma_is_accessed(struct mm_struct *mm, struct vm_area_struct *vma)
 
 #define VMA_PID_RESET_PERIOD (4 * sysctl_numa_balancing_scan_delay)
 
+static atomic_long_t *mm_numa_sample_pages(struct mm_struct *mm)
+{
+	atomic_long_t *pages = READ_ONCE(mm->numa_sample_pages);
+
+	if (pages)
+		return pages;
+
+	pages = kcalloc(nr_node_ids, sizeof(*pages), GFP_KERNEL | __GFP_NOWARN);
+	if (!pages)
+		return NULL;
+
+	if (cmpxchg(&mm->numa_sample_pages, NULL, pages)) {
+		kfree(pages);
+		pages = READ_ONCE(mm->numa_sample_pages);
+	}
+
+	return pages;
+}
+
+/*
+ * Fold the accesses sampled in @mm since the last call into the statistics of
+ * @p, as faults on the node of the pages. Accessed bits do not tell which
+ * thread touched a page, so give every thread an equal share.
+ */
+static void task_numa_fold_samples(struct task_struct *p, struct mm_struct *mm)
+{
+	unsigned long scan = READ_ONCE(sysctl_numa_balancing_scan_size);
+	atomic_long_t *pages = READ_ONCE(mm->numa_sample_pages);
+	unsigned long *seen = p->numa_sample_seen;
+	int nr_threads = get_nr_threads(p);
+	unsigned long cur, delta, max;
+	int nid;
+
+	p->numa_sample_seq = READ_ONCE(mm->numa_sample_seq);
+	if (!pages)
+		return;
+
+	if (!seen) {
+		seen = kcalloc(nr_node_ids, sizeof(*seen),
+			       GFP_KERNEL | __GFP_NOWARN);
+		if (!seen)
+			return;
+
+		/* Start from now, do not claim what was sampled earlier. */
+		for (nid = 0; nid < nr_node_ids; nid++)
+			seen[nid] = atomic_long_read(&pages[nid]);
+		p->numa_sample_seen = seen;
+		return;
+	}
+
+	/*
+	 * One scan samples at most its virtual budget. A thread that has not
+	 * folded for longer gets no more than that and drops the rest, so a
+	 * long sleep cannot swamp its statistics or overflow task_numa_fault().
+	 */
+	max = min_t(unsigned long, INT_MAX, MB_TO_PAGES(scan) * 8);
+
+	for (nid = 0; nid < nr_node_ids; nid++) {
+		cur = atomic_long_read(&pages[nid]);
+		delta = (cur - seen[nid]) / nr_threads;
+		if (!delta)
+			continue;
+		if (delta > max) {
+			seen[nid] = cur;
+			delta = max;
+		} else {
+			/* Keep the remainder for the next fold */
+			seen[nid] += delta * nr_threads;
+		}
+
+		task_numa_fault(-1 & LAST_CPUPID_MASK, nid, delta, TNF_UNMOVABLE |
+				(nid == task_node(p) ? TNF_FAULT_LOCAL : 0));
+	}
+}
+
 /*
  * The expensive part of numa migration is done from task_work context.
  * Triggered from task_tick_numa().
@@ -4333,10 +4412,10 @@ static void task_numa_work(struct callback_head *work)
 	struct vma_iterator vmi;
 	bool vma_pids_skipped;
 	bool vma_pids_forced = false;
-	unsigned long *node_pages = NULL;
+	atomic_long_t *node_pages;
 	unsigned long nr_sampled;
+	bool sampled = false;
 	bool sample_only;
-	int nid;
 
 	WARN_ON_ONCE(p != container_of(work, struct task_struct, numa_work));
 
@@ -4352,6 +4431,8 @@ static void task_numa_work(struct callback_head *work)
 	if (p->flags & PF_EXITING)
 		return;
 
+	task_numa_fold_samples(p, mm);
+
 	/*
 	 * Memory is pinned to only one NUMA node via cpuset.mems, naturally
 	 * no page can be migrated.
@@ -4394,13 +4475,10 @@ static void task_numa_work(struct callback_head *work)
 	if (!pages)
 		return;
 
-	node_pages = kcalloc(nr_node_ids, sizeof(*node_pages),
-			     GFP_KERNEL | __GFP_NOWARN);
+	node_pages = mm_numa_sample_pages(mm);
 
-	if (!mmap_read_trylock(mm)) {
-		kfree(node_pages);
+	if (!mmap_read_trylock(mm))
 		return;
-	}
 
 	/*
 	 * VMAs are skipped if the current PID has not trapped a fault within
@@ -4534,8 +4612,10 @@ static void task_numa_work(struct callback_head *work)
 				nr_sampled = numa_sample_range(vma, start, end,
 							       node_pages,
 							       sample_only);
-			if (nr_sampled)
+			if (nr_sampled) {
 				vma_set_access_pid_bit(vma);
+				sampled = true;
+			}
 
 			/*
 			 * Try to scan sysctl_numa_balancing_size worth of
@@ -4590,17 +4670,11 @@ static void task_numa_work(struct callback_head *work)
 		reset_ptenuma_scan(p);
 	mmap_read_unlock(mm);
 
-	/* Account the sampled accesses as faults on the nodes of the pages. */
-	if (node_pages) {
-		for (nid = 0; nid < nr_node_ids; nid++) {
-			if (!node_pages[nid])
-				continue;
-			task_numa_fault(-1 & LAST_CPUPID_MASK, nid,
-					node_pages[nid], TNF_UNMOVABLE |
-					(nid == task_node(p) ? TNF_FAULT_LOCAL : 0));
-		}
-		kfree(node_pages);
-	}
+	/* Have the other threads of the process fold the new samples in. */
+	if (sampled)
+		WRITE_ONCE(mm->numa_sample_seq,
+			   READ_ONCE(mm->numa_sample_seq) + 1);
+	task_numa_fold_samples(p, mm);
 
 	/*
 	 * Make sure tasks use at least 32x as much time to run other code
@@ -4633,6 +4707,8 @@ void init_numa_balancing(u64 clone_flags, struct task_struct *p)
 	/* Protect against double add, see task_tick_numa and task_numa_work */
 	p->numa_work.next		= &p->numa_work;
 	p->numa_faults			= NULL;
+	p->numa_sample_seen		= NULL;
+	p->numa_sample_seq		= mm ? mm->numa_sample_seq : 0;
 	p->numa_pages_migrated		= 0;
 	p->total_numa_faults		= 0;
 	RCU_INIT_POINTER(p->numa_group, NULL);
@@ -4689,7 +4765,8 @@ static void task_tick_numa(struct rq *rq, struct task_struct *curr)
 			curr->numa_scan_period = task_scan_start(curr);
 		curr->node_stamp += period;
 
-		if (!time_before(jiffies, curr->mm->numa_next_scan))
+		if (!time_before(jiffies, curr->mm->numa_next_scan) ||
+		    curr->numa_sample_seq != READ_ONCE(curr->mm->numa_sample_seq))
 			task_work_add(curr, work, TWA_RESUME);
 	}
 }
diff --git a/mm/mempolicy.c b/mm/mempolicy.c
index f4bb2a980072e..12db0d179b299 100644
--- a/mm/mempolicy.c
+++ b/mm/mempolicy.c
@@ -933,7 +933,7 @@ unsigned long change_prot_numa(struct vm_area_struct *vma,
 }
 
 struct numa_sample_walk {
-	unsigned long *node_pages;
+	atomic_long_t *node_pages;
 	unsigned long nr_young;
 	bool all;
 };
@@ -973,7 +973,8 @@ static int numa_sample_pmd_entry(pmd_t *pmd, unsigned long addr,
 			young = pmdp_test_and_clear_young(vma, addr, pmd);
 			young |= mmu_notifier_test_young(walk->mm, addr);
 			if (young) {
-				sw->node_pages[folio_nid(folio)] += HPAGE_PMD_NR;
+				atomic_long_add(HPAGE_PMD_NR,
+						&sw->node_pages[folio_nid(folio)]);
 				sw->nr_young += HPAGE_PMD_NR;
 			}
 		}
@@ -998,7 +999,7 @@ static int numa_sample_pmd_entry(pmd_t *pmd, unsigned long addr,
 		young = ptep_test_and_clear_young(vma, addr, pte);
 		young |= mmu_notifier_test_young(walk->mm, addr);
 		if (young) {
-			sw->node_pages[folio_nid(folio)]++;
+			atomic_long_inc(&sw->node_pages[folio_nid(folio)]);
 			sw->nr_young++;
 		}
 	}
@@ -1034,7 +1035,7 @@ static int numa_sample_hugetlb_entry(pte_t *pte, unsigned long hmask,
 		}
 		young |= mmu_notifier_test_young(walk->mm, addr);
 		if (young) {
-			sw->node_pages[nid] += pages_per_huge_page(h);
+			atomic_long_add(pages_per_huge_page(h), &sw->node_pages[nid]);
 			sw->nr_young += pages_per_huge_page(h);
 		}
 	}
@@ -1070,7 +1071,7 @@ static const struct mm_walk_ops numa_sample_ops = {
  * Return: The number of pages found accessed.
  */
 unsigned long numa_sample_range(struct vm_area_struct *vma, unsigned long start,
-				unsigned long end, unsigned long *node_pages,
+				unsigned long end, atomic_long_t *node_pages,
 				bool all)
 {
 	struct numa_sample_walk sw = { .node_pages = node_pages, .all = all };

-- 
2.43.0


