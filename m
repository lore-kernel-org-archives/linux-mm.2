Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3B441606A333
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 03:19:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=Ak8f4LU/
Received: by kanga.kvack.org (Postfix)
	id 24B306B05D4; Mon, 21 Dec 2026 22:18:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 223376B05D5; Mon, 21 Dec 2026 22:18:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 09CA16B05D6; Mon, 21 Dec 2026 22:18:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id BC0A76B05D4
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 22:18:02 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 2ED90401B9
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:18:02 +0000 (UTC)
X-FDA: 85570160004.05.519AB0D
Received: from va-2-113.ptr.blmpb.com (va-2-113.ptr.blmpb.com [209.127.231.113])
	by imf29.hostedemail.com (Postfix) with ESMTP id 8A00E120012
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:17:59 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=2212171451 header.b="Ak8f4LU/";
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf29.hostedemail.com: domain of maxing.lan@bytedance.com designates 209.127.231.113 as permitted sender) smtp.mailfrom=maxing.lan@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797909480;
	b=yP4wT6I9YfnYAzEgYE9tW+g3yH/GC6hVpmrP1ujf+xUcipazDOrruf3OkDiuZs4JqU5bjO
	xIvX5UGNckPil6qS6OqaRP/y586R3Hq1kogfyZ5TkUaHVRNSnpHaAj9yqKHGmsJuYx46Mg
	/dN6s8pFaxFoghlgQzMHWDBGZI6k+cM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797909480;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=S6LwTrNtFPJGQe2zb8jBAfaU1sgAWQxn9/YeCYNj9AU=;
	b=1g/ZNkMKH73lHFHX9kx8jUffnoAtNnp/AO9p0X5ukVKzmEP56M1q4PcAzYmRoAOXAEYtRd
	tLHeeRkO/x2Cnfte4okG4Mu0nf4B608HTruYCNi8wlWup7LMJeQs+Q+pqkXrH7Psi29fnN
	TQqumAOPphC0Yslr0k5N9FnsXujMAbA=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=2212171451 header.b="Ak8f4LU/";
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf29.hostedemail.com: domain of maxing.lan@bytedance.com designates 209.127.231.113 as permitted sender) smtp.mailfrom=maxing.lan@bytedance.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797909473; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=S6LwTrNtFPJGQe2zb8jBAfaU1sgAWQxn9/YeCYNj9AU=;
 b=Ak8f4LU/qh+snrrup7EzqPm+vVXRaNAcwIxVxNImOND0VVHGGCUp/pPESWsLYGo1sq3m0Q
 DPPVD0hYW3vNfZc6xbxgYklbwZoo+bGNz3j+yhy2rylS87QGsNsyYpYEt0UO3rkUdmYqEO
 XOfhIg7dHHAWRLLgenKMHZAwfu643L4HoM8ulbGVuqFmb6oAp+BadLgMwr11fLlPwSEpVW
 dWUYOQFojxI3hEq0mLPsTaa9ia9D4+ujuqfT/k4f138/kWF4K1LCTksj9PMA6Yg5i2NHmo
 7jVgKyPWt4aNpoG2rONGDuycjA2oQn/58RlKT57FeN1A12fuvvTrX1asKK+uBQ==
Cc: "Shakeel Butt" <shakeel.butt@linux.dev>, 
	"Roman Gushchin" <roman.gushchin@linux.dev>, 
	"Michal Hocko" <mhocko@kernel.org>, "Jan Kara" <jack@suse.cz>, 
	<cgroups@vger.kernel.org>, <linux-mm@kvack.org>, 
	<linux-kernel@vger.kernel.org>
Subject: [PATCH] memcg, writeback: decouple foreign writeback from mem_cgroup_css_free()
X-Original-From: Xing Ma <maxing.lan@bytedance.com>
X-Lms-Return-Path: <lba+26b29ebdf+43c36e+kvack.org+maxing.lan@bytedance.com>
From: "Xing Ma" <maxing.lan@bytedance.com>
Message-Id: <20261222111737.1276827-1-maxing.lan@bytedance.com>
Date: Tue, 22 Dec 2026 11:17:37 +0800
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: 7bit
To: "Tejun Heo" <tj@kernel.org>, "Johannes Weiner" <hannes@cmpxchg.org>, 
	"Andrew Morton" <akpm@linux-foundation.org>
Content-Type: text/plain; charset=UTF-8
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: akdpsrm7ahimo64onzwy7wxxzrxdznxi
X-Rspamd-Queue-Id: 8A00E120012
X-HE-Tag: 1797909479-103374
X-HE-Meta: U2FsdGVkX18HmGqk0aDoxKtPzdXuwh6UwIGMDgBcScJ7jsrY++PaJ4UhwIzG51o2E8FMiPlC6jIocaNPjBIwbTQytjaL4TDpd7bxxopl6OHRxF7fZY95ehW3tTKNAGwm6Ucji/YZG0ESAFQ3gkv2b8+p2TsXvXqFCFfNS+b79zrGQ1m1M/6swjVmWTRWsYNafIemWagri7LpBcKsGAPwM2K6QYB4HWvNkj5/Q81X1fiFofpQiK7yJ05VEFeA5HK9Fq67zYbM95UyX4W5YCATV+m2LecStyYE1yF+evnbsS5IFG2ML25oiTY+PVRgBIbf5HQaKV05clWAQcdtAtqgYhKXnaHBOsoLIa5GGLupP45bFqbhto/2QrBxDAjnNMpjdiASz7KFydgtG+6PtM1UoEICq+pUSTIlCRSQ9wik9H6bXClgbYzz9DsusA7PNjDlA3m1LbOiZ8yq3b2kwj9uOF/nISXhjtx2wnSl/u3c19j4OmwOITQpLxSDrwcOB6VbbkGRZsRp2dzKAiijLE3+5+6IJN5XMRJRZwtfOAk47hKNF3t5qP7VE9bjfwYHf4edaZluOke19xETSvENgdJCVbrwrnlrBdJgq51XqANQBX/Qn9CTBMk72+aKaZ+6tR9cVQSWWBKn4XYTePSN0G1sxxBMW9qCzk2nJGEUK0qBsfuBg7Hnju7CyIKqRpgX3A08Cvhrgv7RKpLRpFHuepr+HRycnp6SU8fpDg8if/s/e2lIpjRzf11CO0Obn2mhHiI1bkXp1UfSab8f9yyA1HbktFTTZ+xIxo9TnZ4ObjBIVOh0KSWo/azT3/jkkVBSo4HOAkz/Lsrt5P7BIE0SG26RZauZe5Og1t/+sPO5UCc7/ZlIEgAEx1DQZZQ1DJRIyBbMYCTqNErjyCOglUhdhwnGAgCpqOlK+A949rIqsZO7hw2nD0D1jDFsq84JC9OCCrvDMD2b08PvGD08F33Q6fk
 SOP7NYMN
 X6ZGSvNj046bo1dYK5Qw5oV3QfsG5RayhHinoh7THpH4wOaOq1qShOptyLcwCN6/57dZvuwnTLxikApYQLMm9oOQyxw9vy8zSxuwAqlhJQjAWeCN9ab82Uy5Hev99O7hcDMJKvm2BQJSthbNVpg76enHy/BwDM3mrPBqGcNVAVBb/bIyNxEbz69eDvb6J9DkwMSGZTVsP3rCOIW45sjpRxCkzzi3zfKmOGI0hEWbvVQPY/ObIj3rjJShEinu/oN4yAtXZTc+Z9prChGR0v44xG20ykxu8Z4NkrrmGc36qcc62sy6cj9SYiIygw/PcUPeLjMGvyGqaEC6PGIB2Qe+3fhWQRxE9M9tdtrB0800RFb18NUQOVR2Ko6JNQJjJ8R8cOMyUxNQVSRXXEWCb7hQUA+xUYh21EqUaehxME8AW/NwuofJJOnJv0HTbgwpI6OD/sBDPhGcE0FuHjhslSAWAMouIJPgDcqfX0ZpxoTVS9QoVHGU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mem_cgroup_css_free() runs on cgroup_free_wq (WQ_PERCPU, max_active=1),
where it waits in wb_wait_for_completion(&memcg->cgwb_frn[i].done, NULL)
solely so in-flight foreign wb_writeback_work items will not dereference
memcg->cgwb_frn[i].done after mem_cgroup_free().  When the target block
device is slow, throttled, or stalled, this head-of-line blocks that
CPU's cgroup_free queue (and across CPUs under multi-cgroup churn,
stalls multiple per-CPU queues simultaneously), delaying teardown for
unrelated cgroups.

Offloading wb_wait_for_completion() to an unbound workqueue would still
tie up kworker threads and pin dying mem_cgroup structures (along with
their per-CPU and per-node allocations) for the duration of slow target
I/O, while pinning memcg->css would also delay css_release_work_fn() and
mem_cgroup_css_released().  Coalescing foreign flushes on the target wb
would require redesigning target-side writeback scheduling and ordering.

Instead, allow a heap-allocated struct wb_completion to free itself once
all work items referencing it finish, keeping struct wb_writeback_work,
wb_queue_work(), and cgroup_writeback_by_id() unchanged:

  - Under CONFIG_CGROUP_WRITEBACK, add paired
    wb_completion_alloc_async() (allocating a heap wb_completion with
    waitq == NULL and cnt == 1) and wb_completion_put(), keeping both
    allocation and kfree() encapsulated inside fs/fs-writeback.c
    without exposing a stack-unsafe initializer macro.  In
    finish_writeback_work(), when atomic_dec_and_test(&done->cnt)
    reaches 0 and waitq is NULL, free @done via kfree().  Guard
    wb_wait_for_completion() and wb_completion_put() with
    WARN_ON_ONCE() against mixing waited and non-waited completions,
    update wb_wait_for_completion()'s @bdi kernel-doc now that the
    sole NULL caller is gone, and explicitly check work->done->waitq
    in writeback_sb_inodes() before progress wakeups.

  - Change memcg_cgwb_frn.done to a pointer allocated lazily per slot
    in mem_cgroup_flush_foreign() via
    wb_completion_alloc_async(GFP_NOWAIT) and try_cmpxchg_release()
    (re-reading frn->done on allocation failure and continuing to
    remaining slots, leaving frn->at intact so subsequent
    balance_dirty_pages() passes can retry), and remove
    memcg_cgwb_frn_waitq.  Replace wb_wait_for_completion() in
    mem_cgroup_css_free() with
    wb_completion_put(memcg->cgwb_frn[i].done).  On x86_64 (LOCKDEP=n),
    struct mem_cgroup shrinks from 1600 B to 1472 B; memcgs that never
    flush foreign writeback allocate 0 extra objects, while a memcg
    that uses all 4 slots allocates 4 * 32 B (128 B total, kept until
    mem_cgroup_css_free()).

Lifetime and tradeoffs: mem_cgroup_flush_foreign() runs while the
issuing wb pins memcg->css, and
mem_cgroup_track_foreign_dirty_slowpath() runs under rcu_read_lock() in
mem_cgroup_track_foreign_dirty(), whereas mem_cgroup_css_free() runs
only after css release and a call_rcu() grace period (so no concurrent
writers remain when mem_cgroup_css_free() reads
memcg->cgwb_frn[i].done).  Each queued work increments done->cnt in
wb_queue_work() and decrements it in finish_writeback_work(), so
done->cnt cannot reach 0 until both mem_cgroup_css_free() drops the
initial reference and the last in-flight work finishes.  Removing the
mem_cgroup_css_free() wait also means source cgroup recycling is no
longer slowed by a stalled target device, so pending WB_SYNC_NONE
foreign works and their 32 B wb_completion objects remain queued on the
target wb until target writeback progresses (wb_shutdown() likewise
drains queued works via flush_delayed_work()), rather than blocking
cgroup_free_wq and pinning dying mem_cgroup objects.

Tested in 4-vCPU KVM on next-20261221 (scsi_debug, ext4, cgroup v2;
base -> patched):
  - 4-CPU dying-memcg storm (64 foreign-flushing + unrelated fast dying
    cgroups on throttled target): unrelated dying cgroups cgroup_free_wq
    queue-to-exec p99 29418.0 -> 0.51 ms (max 29420.0 -> 0.51 ms; base
    paired 192 works within the capture window while patched completed
    all 256), rmdir drain 24196 -> 466 ms, peak blocked
    wb_wait_for_completion() kworkers 4 -> 0; single-CPU HoL p99
    557.5 -> 0.89 ms (n=353/400).
  - Umount with active foreign flushes (source memcg css_free completed
    2.49 s before the last writeback_written event) completes cleanly
    (27/27 foreign works written).
  - 0 errors and kmemleak=0 B across all 4 KVM suites under KASAN +
    LOCKDEP + PROVE_LOCKING + kmemleak; 0 KCSAN reports in
    memcg_cgwb_frn_get_done, wb_completion_alloc_async/put,
    finish_writeback_work, and mem_cgroup_css_free under KCSAN_STRICT.

Signed-off-by: Xing Ma <maxing.lan@bytedance.com>
---
 fs/fs-writeback.c                | 57 ++++++++++++++++++++++++++++----
 include/linux/backing-dev-defs.h |  2 +-
 include/linux/backing-dev.h      |  4 +++
 include/linux/memcontrol.h       |  2 +-
 mm/memcontrol.c                  | 55 ++++++++++++++++++++++--------
 5 files changed, 98 insertions(+), 22 deletions(-)

diff --git a/fs/fs-writeback.c b/fs/fs-writeback.c
index e94a4f894..440bac745 100644
--- a/fs/fs-writeback.c
+++ b/fs/fs-writeback.c
@@ -171,9 +171,13 @@ static void finish_writeback_work(struct wb_writeback_work *work)
 	if (done) {
 		wait_queue_head_t *waitq = done->waitq;
 
-		/* @done can't be accessed after the following dec */
-		if (atomic_dec_and_test(&done->cnt))
-			wake_up_all(waitq);
+		/* @done can't be accessed after dec unless we own the kfree */
+		if (atomic_dec_and_test(&done->cnt)) {
+			if (waitq)
+				wake_up_all(waitq);
+			else
+				kfree(done);
+		}
 	}
 }
 
@@ -216,7 +220,7 @@ static bool wb_wait_for_completion_cb(struct wb_completion *done,
 /**
  * wb_wait_for_completion - wait for completion of bdi_writeback_works
  * @done: target wb_completion
- * @bdi: bdi work items were issued to, NULL for the memcg foreign flushes
+ * @bdi: bdi work items were issued to
  *
  * Wait for one or more work items issued to @bdi with their ->done field
  * set to @done, which should have been initialized with
@@ -229,6 +233,8 @@ void wb_wait_for_completion(struct wb_completion *done,
 {
 	unsigned long timeout, waited;
 
+	if (WARN_ON_ONCE(!done->waitq))
+		return;
 	done->wait_start = jiffies;
 	atomic_dec(&done->cnt);		/* put down the initial count */
 	wait_event(*done->waitq, wb_wait_for_completion_cb(done, bdi));
@@ -243,6 +249,44 @@ void wb_wait_for_completion(struct wb_completion *done,
 
 #ifdef CONFIG_CGROUP_WRITEBACK
 
+/**
+ * wb_completion_alloc_async - allocate a non-waited, self-freeing wb_completion
+ * @gfp: allocation flags
+ *
+ * Allocate a heap wb_completion with waitq == NULL and initial cnt == 1.
+ * The caller owns the initial reference and releases it via
+ * wb_completion_put() instead of wb_wait_for_completion(); the object is
+ * freed automatically once both the initial reference and all queued work
+ * items referencing it have completed.
+ *
+ * Return: pointer to the allocated wb_completion, or NULL on allocation failure.
+ */
+struct wb_completion *wb_completion_alloc_async(gfp_t gfp)
+{
+	struct wb_completion *done = kmalloc_obj(*done, gfp);
+
+	if (done)
+		*done = __WB_COMPLETION_INIT(NULL);
+	return done;
+}
+
+/**
+ * wb_completion_put - drop the initial reference on an async wb_completion
+ * @done: target wb_completion allocated by wb_completion_alloc_async()
+ *
+ * Release the caller's initial reference on a non-waited wb_completion
+ * (waitq == NULL).  If no work items are in flight, @done is freed
+ * immediately; otherwise, the last finish_writeback_work() frees it upon
+ * completion.
+ */
+void wb_completion_put(struct wb_completion *done)
+{
+	if (!done || WARN_ON_ONCE(done->waitq))
+		return;
+	if (atomic_dec_and_test(&done->cnt))
+		kfree(done);
+}
+
 /*
  * Parameters for foreign inode detection, see wbc_detach_inode() to see
  * how they're used.
@@ -2228,8 +2272,9 @@ static long writeback_sb_inodes(struct super_block *sb,
 		__writeback_single_inode(inode, &wbc);
 
 		/* Report progress to inform the hung task detector of the progress. */
-		if (work->done && work->done->progress_stamp && timeout &&
-		   (jiffies - work->done->progress_stamp) > HZ * timeout / 2)
+		if (work->done && work->done->waitq &&
+		    work->done->progress_stamp && timeout &&
+		    (jiffies - work->done->progress_stamp) > HZ * timeout / 2)
 			wake_up_all(work->done->waitq);
 
 		wbc_detach_inode(&wbc);
diff --git a/include/linux/backing-dev-defs.h b/include/linux/backing-dev-defs.h
index 7713fd60c..a7e8918d2 100644
--- a/include/linux/backing-dev-defs.h
+++ b/include/linux/backing-dev-defs.h
@@ -64,7 +64,7 @@ enum wb_reason {
 
 struct wb_completion {
 	atomic_t		cnt;
-	wait_queue_head_t	*waitq;
+	wait_queue_head_t	*waitq;	/* NULL: async, kfree() when cnt == 0 */
 	unsigned long progress_stamp;	/* The jiffies when slow progress is detected */
 	unsigned long wait_start;	/* The jiffies when waiting for the writeback work to finish */
 };
diff --git a/include/linux/backing-dev.h b/include/linux/backing-dev.h
index a021b12ff..a8eaa849d 100644
--- a/include/linux/backing-dev.h
+++ b/include/linux/backing-dev.h
@@ -41,6 +41,10 @@ void wb_workfn(struct work_struct *work);
 
 void wb_wait_for_completion(struct wb_completion *done,
 			    struct backing_dev_info *bdi);
+#ifdef CONFIG_CGROUP_WRITEBACK
+struct wb_completion *wb_completion_alloc_async(gfp_t gfp);
+void wb_completion_put(struct wb_completion *done);
+#endif
 
 extern spinlock_t bdi_lock;
 extern struct list_head bdi_list;
diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
index caef9f40c..045c331d9 100644
--- a/include/linux/memcontrol.h
+++ b/include/linux/memcontrol.h
@@ -174,7 +174,7 @@ struct memcg_cgwb_frn {
 	u64 bdi_id;			/* bdi->id of the foreign inode */
 	int memcg_id;			/* memcg->css.id of foreign inode */
 	u64 at;				/* jiffies_64 at the time of dirtying */
-	struct wb_completion done;	/* tracks in-flight foreign writebacks */
+	struct wb_completion *done;	/* tracks in-flight foreign writebacks */
 };
 
 /*
diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index d2f747b0c..8dc5488ff 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -101,10 +101,6 @@ static struct workqueue_struct *memcg_wq __ro_after_init;
 static struct kmem_cache *memcg_cachep;
 static struct kmem_cache *memcg_pn_cachep;
 
-#ifdef CONFIG_CGROUP_WRITEBACK
-static DECLARE_WAIT_QUEUE_HEAD(memcg_cgwb_frn_waitq);
-#endif
-
 static inline bool task_is_dying(void)
 {
 	return tsk_is_oom_victim(current) || fatal_signal_pending(current) ||
@@ -4005,6 +4001,31 @@ void mem_cgroup_wb_stats(struct bdi_writeback *wb, unsigned long *pfilepages,
  * As being wrong occasionally doesn't matter, updates and accesses to the
  * records are lockless and racy.
  */
+static struct wb_completion *
+memcg_cgwb_frn_get_done(struct memcg_cgwb_frn *frn)
+{
+	struct wb_completion *done = READ_ONCE(frn->done);
+	struct wb_completion *new;
+
+	if (likely(done))
+		return done;
+
+	new = wb_completion_alloc_async(GFP_NOWAIT);
+	if (!new)
+		return READ_ONCE(frn->done);
+
+	/*
+	 * Release-publish the initialized wb_completion; readers rely on
+	 * address dependency from READ_ONCE(frn->done).
+	 */
+	if (try_cmpxchg_release(&frn->done, &done, new))
+		return new;
+
+	wb_completion_put(new);
+	/* Re-read via READ_ONCE() to preserve address dependency on loss. */
+	return READ_ONCE(frn->done);
+}
+
 void mem_cgroup_track_foreign_dirty_slowpath(struct folio *folio,
 					     struct bdi_writeback *wb)
 {
@@ -4023,12 +4044,15 @@ void mem_cgroup_track_foreign_dirty_slowpath(struct folio *folio,
 	 * written out.
 	 */
 	for (i = 0; i < MEMCG_CGWB_FRN_CNT; i++) {
+		struct wb_completion *done;
+
 		frn = &memcg->cgwb_frn[i];
 		if (frn->bdi_id == wb->bdi->id &&
 		    frn->memcg_id == wb->memcg_css->id)
 			break;
+		done = READ_ONCE(frn->done);
 		if (time_before64(frn->at, oldest_at) &&
-		    atomic_read(&frn->done.cnt) == 1) {
+		    (!done || atomic_read(&done->cnt) == 1)) {
 			oldest = i;
 			oldest_at = frn->at;
 		}
@@ -4067,6 +4091,7 @@ void mem_cgroup_flush_foreign(struct bdi_writeback *wb)
 
 	for (i = 0; i < MEMCG_CGWB_FRN_CNT; i++) {
 		struct memcg_cgwb_frn *frn = &memcg->cgwb_frn[i];
+		struct wb_completion *done;
 
 		/*
 		 * If the record is older than dirty_expire_interval,
@@ -4074,13 +4099,18 @@ void mem_cgroup_flush_foreign(struct bdi_writeback *wb)
 		 * off again.  Also, don't start a new one if there's
 		 * already one in flight.
 		 */
-		if (time_after64(frn->at, now - intv) &&
-		    atomic_read(&frn->done.cnt) == 1) {
+		if (!time_after64(frn->at, now - intv))
+			continue;
+
+		done = memcg_cgwb_frn_get_done(frn);
+		if (!done)
+			continue;
+
+		if (atomic_read(&done->cnt) == 1) {
 			frn->at = 0;
 			trace_flush_foreign(wb, frn->bdi_id, frn->memcg_id);
 			cgroup_writeback_by_id(frn->bdi_id, frn->memcg_id,
-					       WB_REASON_FOREIGN_FLUSH,
-					       &frn->done);
+					       WB_REASON_FOREIGN_FLUSH, done);
 		}
 	}
 }
@@ -4314,7 +4344,6 @@ static struct mem_cgroup *mem_cgroup_alloc(struct mem_cgroup *parent)
 	struct memcg_vmstats_percpu __percpu *pstatc_pcpu;
 	struct mem_cgroup *memcg;
 	int node, cpu;
-	int __maybe_unused i;
 	long error;
 
 	memcg = kmem_cache_zalloc(memcg_cachep, GFP_KERNEL);
@@ -4370,9 +4399,6 @@ static struct mem_cgroup *mem_cgroup_alloc(struct mem_cgroup *parent)
 	memcg1_memcg_init(memcg);
 #ifdef CONFIG_CGROUP_WRITEBACK
 	INIT_LIST_HEAD(&memcg->cgwb_list);
-	for (i = 0; i < MEMCG_CGWB_FRN_CNT; i++)
-		memcg->cgwb_frn[i].done =
-			__WB_COMPLETION_INIT(&memcg_cgwb_frn_waitq);
 #endif
 	lru_gen_init_memcg(memcg);
 	return memcg;
@@ -4556,8 +4582,9 @@ static void mem_cgroup_css_free(struct cgroup_subsys_state *css)
 	int __maybe_unused i;
 
 #ifdef CONFIG_CGROUP_WRITEBACK
+	/* No concurrent writers remain after css release and call_rcu(). */
 	for (i = 0; i < MEMCG_CGWB_FRN_CNT; i++)
-		wb_wait_for_completion(&memcg->cgwb_frn[i].done, NULL);
+		wb_completion_put(memcg->cgwb_frn[i].done);
 #endif
 	if (cgroup_subsys_on_dfl(memory_cgrp_subsys) && !cgroup_memory_nosocket)
 		static_branch_dec(&memcg_sockets_enabled_key);

base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.39.5

