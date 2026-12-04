Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 49792606A32C
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 19:15:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iybpJsbA
Received: by kanga.kvack.org (Postfix)
	id DDFDE6B05B6; Fri,  4 Dec 2026 14:15:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DB72E6B05B7; Fri,  4 Dec 2026 14:15:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C597A6B05B8; Fri,  4 Dec 2026 14:15:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 94A176B05B6
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 14:15:41 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id E98D5A05A8
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 19:15:40 +0000 (UTC)
X-FDA: 85507254840.17.5BB02F8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	by imf22.hostedemail.com (Postfix) with ESMTP id 36E79C0003
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 19:15:38 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=iybpJsbA;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf22.hostedemail.com: domain of reinette.chatre@intel.com designates 192.198.163.17 as permitted sender) smtp.mailfrom=reinette.chatre@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796411739;
	b=R3Yb5lrSdQkZFZd2/MZFteQbficvYtYMEIieU1BADkmYE393c1BhkD1tRvWENpQOdT3a1s
	du/aoqN2VLnzRltJmVCxucI7twz26wbIJX7a4LJt+XOP7QX9Gq0XpKANTk30vwqT6a5ju7
	qfH5HoJDBD/VC5EUzovArcj6MiDw5Zg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796411739;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7W9KuahNhpYZbRbHCNo5mxshBjtpBV+VW1I5oEZUAV4=;
	b=bynjgGaRqGCI3cwPEpAldhGKg7oDbdEsNMEOf9pK8UUpNhTx+ikWsO73b0AjIvMNdhsI+i
	PS1qf1xBvtpfTIlCsX7kj++JDmFr9DMbGrFJGF/h3wptxAoX+pnHPPlnpqYlX+uNXgGMzZ
	Eth5tISRvVwrd3Rd+pe4Xi0LQs96C+A=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=iybpJsbA;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf22.hostedemail.com: domain of reinette.chatre@intel.com designates 192.198.163.17 as permitted sender) smtp.mailfrom=reinette.chatre@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796411738; x=1827947738;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=7W9KuahNhpYZbRbHCNo5mxshBjtpBV+VW1I5oEZUAV4=;
  b=iybpJsbAbmj9V6q+5a0W+tWLGR7+2u1TQC4ZOYq3KrAdFprxkR14xv9s
   r3Lq5jrbzCn/38ndThg+jCpf6GYkSbDI/7AAEu94MGXuJ46uO2cELG8GH
   8imzrJwat4XnZ1xqc/RjFn8RgKq2ckGxpB9Q3pTUbuQ2ohkKArTLF4Fg3
   7jHNIMrTkLBeZni0B9w9ubtq1MN39ypclQvgFoeoNJJv3fFI/gZ7TLqJ4
   hI9MAGmth8il44EmOElOg5Oq3YrTxpbzerF+ypZUofkGi9eDGAnpRuPSe
   LwrwdSKTV4UPeTTsso0+knBDO6WURUiBgPgreFqLg2PC3q1nsmWF0jpxg
   A==;
X-CSE-ConnectionGUID: YvgqioT1Rx6kUNtaqQR8Sw==
X-CSE-MsgGUID: 8gMCxcW5Rf2taEmNGj44cw==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5410881"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5410881"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 11:15:36 -0800
X-CSE-ConnectionGUID: PkqrVNeKRQ2hVHnsIgwdaA==
X-CSE-MsgGUID: 4SuBDSE4Ry6AA3eOL0ABtg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="15793142"
Received: from rchatre-desk1.jf.intel.com ([10.165.154.99])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 11:15:35 -0800
From: Reinette Chatre <reinette.chatre@intel.com>
To: kees@kernel.org,
	mingo@redhat.com,
	peterz@infradead.org,
	juri.lelli@redhat.com,
	vincent.guittot@linaro.org,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	david@kernel.org,
	ljs@kernel.org,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	surenb@google.com,
	mhocko@suse.com,
	tony.luck@intel.com,
	ben.horgan@arm.com,
	bp@alien8.de,
	tglx@linutronix.de,
	dave.hansen@linux.intel.com,
	Dave.Martin@arm.com,
	james.morse@arm.com,
	babu.moger@amd.com,
	fustini@kernel.org,
	jedrzej.wasiukiewicz@intel.com
Cc: fenghuay@nvidia.com,
	peternewman@google.com,
	yu.c.chen@intel.com,
	x86@kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	patches@lists.linux.dev,
	reinette.chatre@intel.com
Subject: [PATCH v2 2/4] fork,arm,x86,fs/resctrl: Fix stale resource group assignment vs copy_process()
Date: Fri,  4 Dec 2026 11:15:14 -0800
Message-ID: <a157cbf2e2db3ef6a1d81e99395845b4c96681b7.1796411500.git.reinette.chatre@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1796411500.git.reinette.chatre@intel.com>
References: <cover.1796411500.git.reinette.chatre@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 4fg6r8azy7b117edds1h6qqayhh9wy1a
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 36E79C0003
X-Rspamd-Server: rspam07
X-HE-Tag: 1796411738-383290
X-HE-Meta: U2FsdGVkX1+HTmjjf4PL8+Hp7IxMUXlKRK90iK3dx9pXpM/UrZSdEIZcUTOOVxPkcdMdf803RZUJl6pTDvGEmb0/Hq22S/BS6rmV+MukfnUJ1CksOQqETjS73qPaiiz+hOLQqztMVJpPWH9Z9I6VgnYnNKfdGVQqHoQ4thWDYTbzGOenJO6FKk+fhQTEXGg4MR7wHCmln3d3ssL57+lKCcaaXZB1p2x2VfTYASuUupLn8jXzwt+m7JpEgMfqgf7WIUCGZy13QY0Gcu11RP2CaRXT9S49ykDT+myNXjPgw7YGJnEMINaymFoSP7QKmMR26MSlfky4itXtXKOkZWuKHv8o2XmqV5P0gdGTI9v1Y/+GboJju7cg3ycnWclHrEM2d2IR5XCREYnEjEXim6ljrNy+hX9llxlwsxb7r4mPYaNzf7PtSKyPQVdEPfQ/faeMYthwHWoEc6YmPRI9sdd3gQhqfOFsIUgeFo+D5NLTqiQxr90YUaWj6tY9rQEfd7zxwyNgTvioABGHEdIuDsR76sYDAA8HxMDVC5cGewHGujcSO+WI8i5si0MtfVicfRh9pn66AuRaBXsU7jd2fD3Y8zwKSPHCUX5CSr3dNTtHrOx4kP9qRTtdVmONrwQZaKqDulun/AUDePvmL037/QAiEw4PZoVu4alpCYt1CtHom39uZp81qw9B/KGezqMbK1LHGFSrKC0CqKiDgSvb3TtHooUuXbgPnB2p3EzMH37BLGBlux5qIYPxn5yBTWRO73Ss6s65hyOiHCV9LPZbqGwlyJigw7m7x3wWmaRQp8TyOgSA+kFy8XOnLgzRPdfLoWNyvPojXsizYwQhMvy/YeNRtBtA4vgUMpY7w9d57qu35CK2XcmGM1i6FAxZyNDr/dc7BWfKvbAha2ayddPmBgC+C6yFpI/xUjhW6F0sWSzzhAts0VgUgeUEnnJ7gas4vIJGk4DEq3KF3GQStDONSEK
 NqpUHkkb
 JEyoTaQB3oXMMKFVYb6mKCJHMNemYVnsviFECS0WmMx+nRQZHHtpIubuRIZks3gnqy+JCID2tQNUuGU1cEaPPxqG8uvM3Re3eqby7yoDHDMnwU+DhuWgls7iHU1UVXBBNrrCRBEnqElDxjJI7P7XlLrOr9E05BsN7UKAmzJ4s8j99oZ1NnlyHuhht9RNR33UVjxrHz9apwxt3W0iTPODDgV/jKMOzCSJJ7SfkQ8+lMwjS2U2bAvk4dCGAkLkviy8sZ6zNmzsbN8iOHIZss5esgu/gqByg5H8H8PshwQZMWAJFJQDg9uxMOcq4fRFgBR37VzvoIjcyBhtwl2bLLhGiojculZHl6IIRzWi9n1O9Twt5LRqQ5/qaGhyhKyLss73leyAxDyjSCeL6x0SqwUQv3ejA88p8o/t4gfndbZwoPOeTU59Fq380jIgDClCJlD12r5ti
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

During fork a task's CLOSID and RMID are copied into the new task by
dup_task_struct(), early in copy_process() without holding tasklist_lock
or any lock that resctrl takes. The new task becomes visible to a walk of
the task list later in copy_process(), after it is linked onto the task
list while the tasklist_lock is held for write.

Removing a resource group moves all of its tasks to another group by
walking the task list while holding the tasklist_lock for read, and then
frees the CLOSID and RMID of the removed group. A task that copies its
parent's CLOSID and RMID before the walk reaches the parent is missed by
the walk: it is not on the task list yet, and it cannot get there while
the walk holds the tasklist_lock. By the time it is added to the task list
the CLOSID and RMID it was initialized with have been freed.

    CPU0                                CPU1
    ====                                ====

  fork()
    copy_process()
      dup_task_struct()
        /*
         * New task inherits the
         * parent's CLOSID and RMID.
         */
                                    rdtgroup_rmdir_{ctrl,mon}()
                                      rdt_move_group_tasks()
                                        read_lock(&tasklist_lock)
                                        for_each_process_thread()
                                          /*
                                           * Parent is moved out of
                                           * the group. New task is
                                           * not on the task list
                                           * and is not moved.
                                           */
      write_lock_irq(&tasklist_lock)
        /* Waits for the walk. */
                                        read_unlock(&tasklist_lock)
      /* Lock acquired. */
      list_add_tail_rcu(&p->tasks, ...)
      write_unlock_irq(&tasklist_lock)
                                      free_rmid()
                                      closid_free() /* ctrl only */

    New task and every task it creates use the freed CLOSID and RMID.
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

The new task and every task it goes on to create keep using a CLOSID
and RMID that resctrl believes are unused. Once those identifiers are
handed to a resource group created later, the strays appear in that
group's tasks file, their memory accesses are counted in its monitoring
data, and they are subject to its allocation policy, while the group
intended for them does not control or monitor them.

Introduce resctrl_copy_process() to copy the parent's CLOSID and RMID
into the new task from copy_process(), while the tasklist_lock is held
for write. The walk holds the same lock for read for its full duration,
so the new task is either already on the task list and assigned by the
walk, or the copy happens after the walk completed and observes the
parent's new resource group.

resctrl_copy_process() reads two values that some architectures store
separately. __rdtgroup_move_task() assigns them with two stores while
holding only rdtgroup_mutex, which resctrl_copy_process() cannot take,
so those reads can fall between the two stores and leave the new task
with the CLOSID of one resource group and the RMID of another. Assign
them from __rdtgroup_move_task() while holding tasklist_lock for read
as well, so that resctrl_copy_process() observes both as intended.

Add an architecture call to perform the copy because CLOSID and RMID are
stored per architecture and cannot be read and written as independent
values on all of them.

Fixes: f3cbeacaa06e ("x86/intel_rdt/cqm: Add rmdir support")
Reported-by: Jedrzej Wasiukiewicz <jedrzej.wasiukiewicz@intel.com>
Signed-off-by: Reinette Chatre <reinette.chatre@intel.com>
Tested-by: Chen Yu <yu.c.chen@intel.com>
---
Changes since RFC:
- Make the MPAM resctrl_arch_copy_closid_rmid() a static inline in
  include/linux/arm_mpam.h instead of an out-of-line function in
  drivers/resctrl/mpam_resctrl.c. (Ben)
- Drop the note to MPAM maintainers.
- Add Chenyu's Tested-by tag.
---
 arch/arm64/include/asm/mpam.h  |  6 ++++++
 arch/x86/include/asm/resctrl.h |  7 +++++++
 fs/resctrl/rdtgroup.c          | 21 +++++++++++++++++++++
 include/linux/arm_mpam.h       |  8 ++++++++
 include/linux/resctrl.h        | 28 ++++++++++++++++++++++++++++
 kernel/fork.c                  |  3 +++
 6 files changed, 73 insertions(+)

diff --git a/arch/arm64/include/asm/mpam.h b/arch/arm64/include/asm/mpam.h
index 05aa71200f61..65b4677bd6fe 100644
--- a/arch/arm64/include/asm/mpam.h
+++ b/arch/arm64/include/asm/mpam.h
@@ -62,6 +62,12 @@ static inline void mpam_set_task_partid_pmg(struct task_struct *tsk,
 	WRITE_ONCE(task_thread_info(tsk)->mpam_partid_pmg, regval);
 }
 
+static inline void mpam_copy_task_partid_pmg(struct task_struct *dst,
+					     struct task_struct *src)
+{
+	WRITE_ONCE(task_thread_info(dst)->mpam_partid_pmg, mpam_get_regval(src));
+}
+
 static inline void mpam_thread_switch(struct task_struct *tsk)
 {
 	u64 oldregval;
diff --git a/arch/x86/include/asm/resctrl.h b/arch/x86/include/asm/resctrl.h
index 8f6edcdcfd87..199ca9af0089 100644
--- a/arch/x86/include/asm/resctrl.h
+++ b/arch/x86/include/asm/resctrl.h
@@ -153,6 +153,13 @@ static inline void resctrl_arch_set_closid_rmid(struct task_struct *tsk,
 	WRITE_ONCE(tsk->rmid, rmid);
 }
 
+static inline void resctrl_arch_copy_closid_rmid(struct task_struct *dst,
+						 struct task_struct *src)
+{
+	WRITE_ONCE(dst->closid, READ_ONCE(src->closid));
+	WRITE_ONCE(dst->rmid, READ_ONCE(src->rmid));
+}
+
 static inline bool resctrl_arch_match_closid(struct task_struct *tsk, u32 closid)
 {
 	return READ_ONCE(tsk->closid) == closid;
diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
index 57ab090072c2..ebf780fc5fe9 100644
--- a/fs/resctrl/rdtgroup.c
+++ b/fs/resctrl/rdtgroup.c
@@ -657,12 +657,28 @@ static int __rdtgroup_move_task(struct task_struct *tsk,
 		return -EINVAL;
 	}
 
+	/*
+	 * Hold tasklist_lock for read so that resctrl_copy_process(), which
+	 * holds it for write, cannot read the CLOSID and the RMID of @tsk
+	 * while only one of the two has been updated.
+	 *
+	 * Hold tasklist_lock just for the @tsk update. A CPU running @tsk
+	 * keeps using the CLOSID and RMID that resctrl_arch_sched_in()
+	 * applied when @tsk was last scheduled in, so
+	 * update_task_closid_rmid() below has to interrupt that CPU for the
+	 * new resource group to take effect. Leave that until after
+	 * tasklist_lock has been dropped: a CPU waiting for tasklist_lock
+	 * for write waits with interrupts disabled, and @tsk's CPU is the
+	 * one that may be waiting, because @tsk may be forking.
+	 */
+	read_lock(&tasklist_lock);
 	if (rdtgrp->type == RDTMON_GROUP)
 		resctrl_arch_set_closid_rmid(tsk, rdtgrp->mon.parent->closid,
 					     rdtgrp->mon.rmid);
 	else
 		resctrl_arch_set_closid_rmid(tsk, rdtgrp->closid,
 					     rdtgrp->mon.rmid);
+	read_unlock(&tasklist_lock);
 
 	/*
 	 * Ensure the task's closid and rmid are written before determining if
@@ -2959,6 +2975,11 @@ static void schemata_list_destroy(void)
  * If @mask is not NULL the cpus on which moved tasks are running are set
  * in that mask so the update smp function call is restricted to affected
  * cpus.
+ *
+ * Tasks created while this walks the task list are handled by
+ * resctrl_copy_process(), which tasklist_lock serializes against this walk.
+ * A new task is either visible to the walk and moved with the others, or
+ * resctrl_copy_process() assigns it after the walk completes.
  */
 static void rdt_move_group_tasks(struct rdtgroup *from, struct rdtgroup *to,
 				 struct cpumask *mask)
diff --git a/include/linux/arm_mpam.h b/include/linux/arm_mpam.h
index 002f56e15362..8b6fe0542221 100644
--- a/include/linux/arm_mpam.h
+++ b/include/linux/arm_mpam.h
@@ -8,6 +8,8 @@
 #include <linux/resctrl_types.h>
 #include <linux/types.h>
 
+#include <asm/mpam.h>
+
 struct mpam_msc;
 
 enum mpam_msc_iface {
@@ -81,6 +83,12 @@ static inline unsigned int resctrl_arch_round_mon_val(unsigned int val)
 	return val;
 }
 
+static inline void resctrl_arch_copy_closid_rmid(struct task_struct *dst,
+						 struct task_struct *src)
+{
+	mpam_copy_task_partid_pmg(dst, src);
+}
+
 /**
  * mpam_register_requestor() - Register a requestor with the MPAM driver
  * @partid_max:		The maximum PARTID value the requestor can generate.
diff --git a/include/linux/resctrl.h b/include/linux/resctrl.h
index 10dfdca7f4bf..32d8bf9ca9ba 100644
--- a/include/linux/resctrl.h
+++ b/include/linux/resctrl.h
@@ -7,6 +7,8 @@
 #include <linux/list.h>
 #include <linux/pid.h>
 #include <linux/resctrl_types.h>
+#include <linux/sched.h>
+#include <linux/sched/task.h>
 
 #ifdef CONFIG_ARCH_HAS_CPU_RESCTRL
 #include <asm/resctrl.h>
@@ -729,6 +731,32 @@ extern unsigned int resctrl_rmid_realloc_limit;
 int resctrl_init(void);
 void resctrl_exit(void);
 
+#ifdef CONFIG_RESCTRL_FS
+/**
+ * resctrl_copy_process() - Give a new task the resource group of its parent.
+ * @child:	The new task, which is not yet on the task list.
+ *
+ * Call from copy_process() while tasklist_lock is held for write. Serialized
+ * against rdt_move_group_tasks() and __rdtgroup_move_task() that hold
+ * tasklist_lock for read.
+ *
+ * dup_task_struct() copies the parent's CLOSID and RMID into @child before
+ * @child is linked onto the task list. If the parent is moved out of a
+ * resource group that is being removed, that group's CLOSID and RMID are
+ * freed once the walk completes, leaving @child with stale assignments.
+ *
+ * Bring @child up to date with the parent.
+ */
+static inline void resctrl_copy_process(struct task_struct *child)
+{
+	lockdep_assert_held_write(&tasklist_lock);
+
+	resctrl_arch_copy_closid_rmid(child, current);
+}
+#else
+static inline void resctrl_copy_process(struct task_struct *child) { }
+#endif
+
 #ifdef CONFIG_RESCTRL_FS_PSEUDO_LOCK
 u64 resctrl_arch_get_prefetch_disable_bits(void);
 int resctrl_arch_pseudo_lock_fn(void *_plr);
diff --git a/kernel/fork.c b/kernel/fork.c
index d55a7d21a8fb..b6aa49fe43bc 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -105,6 +105,7 @@
 #include <linux/stackprotector.h>
 #include <linux/user_events.h>
 #include <linux/iommu.h>
+#include <linux/resctrl.h>
 #include <linux/rseq.h>
 #include <uapi/linux/pidfd.h>
 #include <linux/pidfs.h>
@@ -2494,6 +2495,8 @@ __latent_entropy struct task_struct *copy_process(
 
 	klp_copy_process(p);
 
+	resctrl_copy_process(p);
+
 	sched_core_fork(p);
 
 	spin_lock(&current->sighand->siglock);
-- 
2.56.0


