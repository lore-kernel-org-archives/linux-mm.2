Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 89ED9606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 13:12:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WCURz/GQ
Received: by kanga.kvack.org (Postfix)
	id 9F4F76B05B6; Sat,  5 Dec 2026 08:12:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9CBB96B05BB; Sat,  5 Dec 2026 08:12:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8E1C76B05BC; Sat,  5 Dec 2026 08:12:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 66DE26B05B6
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 08:12:57 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id ACCD7140362
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 13:12:56 +0000 (UTC)
X-FDA: 85509969552.02.90D9E41
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf07.hostedemail.com (Postfix) with ESMTP id 9D0D440010
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 13:12:54 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="WCURz/GQ";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of mason@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=mason@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796476374;
	b=FDLIPln5MKqJtPXFy4oL3UnE7c1aaGOhh0lGotox+HwCBzo4Pjxen5GIU5JzMnZIsR05Sg
	TQT/UjHk0wDlq7P7imLG520dTPftuORw+PsdJt5/PwcO/2Bvh78JzsCIvU4wo1XqiU454k
	E5af7+3bJ83dYm5M8cBD5f2GFsXPZH4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796476374;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0eln7ggYcfiQHv+vERHjy8vzT7SxgrlgyRJkkJ1mOXE=;
	b=iFhWZEBI8eVNPuo1WRuMXz8C9ElivwlHy8GIeFTAVbrhjZrltCGvTkjhCSNb7AJvfJxfZI
	XwEpez7777Ktw0I6Smmq13drled/uOhwQjp4YKG4U62zeRryzyNT6d69O3OVmrsaY3GekA
	OC+rS1Uq1h1keQdFi38XCg9P0gDLfL4=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="WCURz/GQ";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of mason@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=mason@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3DC6E6117B;
	Sat,  5 Dec 2026 13:12:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85C391F00A10;
	Sat,  5 Dec 2026 13:12:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796476374;
	bh=0eln7ggYcfiQHv+vERHjy8vzT7SxgrlgyRJkkJ1mOXE=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=WCURz/GQm0FjX0apHt+UA3NNEEJoyDppfwsnmGg0hHgqb/Av+ZNErmdEqskDm9KNx
	 xCJfblfQNkHemlCDLVTupuUUt8s6BwCZ0SgO0eOQfR6fZ3FhOZ2u85YoU3D0vF6+u6
	 o+J//fZFODYWZw6m2HigV/kdvh6vImvdFqaisMRlALn19iREqWgWTYDGsAD3iGKvDG
	 t3bEkeKLfWGkimQQHi/G1j0Cm1jzR/yAuxcHq8Qrhb2xHCGUvzotkR7u8U0UrGtr73
	 gMWh+zsOXo6P0DREvHsuXd8XiQbCEPf8nA5q7r35lSbTCxWJ1Izz4TgVRLLSsuJp/D
	 9bYOs0fbkJIeA==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id E33BB780043;
	Sat,  5 Dec 2026 08:12:51 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Sat, 05 Dec 2026 08:12:51 -0500
X-ME-Sender: <xms:0w0Ua9OXsEALkcsU1Wp_DveYPMU0CMcs8d_5QTVo7M4dh3bk7LWjWQ>
    <xme:0w0Ua6wKq_8gZkRPVqc1myJVPuH_tntPLzpUs-Onp027GE0PHgYkKqRs_74r3E72d
    zEfZhNQaLPctslyhHJeFkNQ59PObWE3aqXUuLxaz3TB-batH_Se_c5B>
X-ME-Proxy-Cause: dmFkZTG2z1lP+la6ZTh+FeIAPpdva49rz+ZMWlkFNpAYSMiW4Kf0223VUI632ajwD+deSv
    QSSGr+iYB7MdDLZwl6xQP40Qg6OGe3e0No2qdOpR5mKlhszFOGiV6kaHv0AUQvIwTZ1K7L
    9NwaFiXVSL9VYHwKdepFNo7b4aKcAcrpCLbDeuAThYEzxnFtjUBriV8S9aYccE6Q+dp8Hi
    xcxbKadWpvyF+1Tf1mx6Tq3iKUclLku4EQJsb3RfwFG8QznyJsMKRpOglsEZjPmW2C+2c6
    tQLlBZb1dljSsf32JCOxWeJi/PKrRtbJJnNdeAlZmK0FO+YLQyXPT4y/r22IDwEaJRLfYx
    Fu46sn3mIzu6LTEKSxRgGXV72tfSzwIfakZI61kZjssRyg1Q2HnNJFiAkjRhgwLzIbu5Tg
    oqTWh4DN82hoaSvDQ603PaPOns705MZ3sS4Y3LldUK8ns7DnjLDnHJcEBuznnUAGZq/Icu
    P1YpZJHAtDkkVkDxUA3Ty0BMUxVcDHvaqBkNiWGSLZT6EGrPP++Aa8o26OlDa93USjwKg1
    aMDs+NQSWp2UKmWeSLpgPXJoRE9mIipGaDMryu4izkyHoIZgu/rfQVgE1il1pV1VJw6/sB
    n3nUQUiJDRviJKh5eXRCkwznkRMGohGT+ZLupyr2xkftyMOuA/AZDCB08phg
X-ME-Proxy: <xmx:0w0Ua2FwNYdKLupaZTZdi_63LysxAwVjl06fNovDg6Us2DcL_JY4GQ>
    <xmx:0w0Ua-S5-E0iBrQhFpDITc76pkX4tspgu43AzSbAo4M8YP9D9pQx0A>
    <xmx:0w0Ua5EzjYrXFsY3B1TZI7QvkD8BpxXgyD3pAahKYO6X7-EkPD_yeA>
    <xmx:0w0Ua34y7X6fUc1voqpg2K-K9XIHHNf9Wzuhhi_OfuRrnzLt0r5-AQ>
    <xmx:0w0Ua2mWENQuc04gLCGH2lC9RTNXXokI5rzIvjCKpvEliMrP_edMSU3b>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 98347F60088; Sat,  5 Dec 2026 08:12:51 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AuvvtD4j5FdZ
Date: Sat, 05 Dec 2026 08:12:31 -0500
From: "Chris Mason" <mason@kernel.org>
To: brauner@kernel.org, oleg@redhat.com, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: akpm@linux-foundation.org, peterz@infradead.org, mingo@redhat.com,
 kees@kernel.org, viro@zeniv.linux.org.uk, jack@suse.cz, tj@kernel.org,
 hannes@cmpxchg.org, mkoutny@suse.com, bsingharora@gmail.com,
 eddyz87@gmail.com, memxor@gmail.com, yonghong.song@linux.dev,
 martin.lau@linux.dev, song@kernel.org, jolsa@kernel.org,
 emil@etsalapatis.com, ihor.solodrai@linux.dev, sched-ext@lists.linux.dev,
 cgroups@vger.kernel.org, linux-fsdevel@vger.kernel.org, linux-mm@kvack.org,
 mason@kernel.org
Message-Id: <20261204233428.14861-5-mason@kernel.org>
In-Reply-To: <20261204233428.14861-1-mason@kernel.org>
References: <20261204233428.14861-1-mason@kernel.org>
Subject: [PATCH v2 4/8] fork: don't leave stale parent pointers in a new task
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Stat-Signature: egf571n5bnufepcs9sra6kehp7kionq3
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 9D0D440010
X-Rspamd-Server: rspam07
X-HE-Tag: 1796476374-248039
X-HE-Meta: U2FsdGVkX19wFAKpSllGkA2GCubDZEEOsKcUOfQA4yZUsLu9aHFA+wBaJd9CCyhuMLTWWlVV/OlwHJOMccQKBaydWJzcVJ2TTuCX3BqAtHVJH+8uE6hNXrkRNTfYuHMKH7rBLVZFbsJCCTDnlPC6SGt6R2B+rdcUhVM/hUZw//kwpqnfjFsO/d+LxlgEoqLqjbbbZw98R9UiO9pIhwa569GsW6yLaZY7sCS/AV47XsjPiN+x/5D/n0hqNI63CJlNR5D1vCzmQDVDRFQLneQPmGsn2KNvfj9SEewFq8WPB1+izrTwO+1L33gCK1/VF+ixClnm+VtKD3LhDrLXejpFF/wIt+3vMhfmAJtRDuQJfeF/j4kG1LFrG347wbO+Z9VgqakPFZHnY6LkSDM+zwtvHQmYpriDaJIS79j5kDiShK47N5/A1urdy9bpOM5fX+kyTpIJHiAvSo5PIGCP/0H58VwX82bd6BrsRld32+TUOb24DyQohOa/ruYA0bE3KE/knGlNbOjvoJHJ5rWBq7WdAAUI4g6KBjZxKxCwFCxkA1fQnLVP1fTFHo9Ys4J7/x/fyW+c7gHcO82916ehp22VXhQNjBDjzhwUMCaMDP+hBiW/dKGM4win01XzIDfGckOHjQFwOqmkFGNbswS6rNa5a3L0zWbenvqXWz5fUyA4oxVQ6bQsCPJxe+mspUrjrPX+x1uMm1TgOacg0BOtBXnZg26DpBVTJspOoW94BQJPNPsh2XG/UG89L+E2eZimuFse32CmTJ6/C3m5hOSsMgosV/3ZlVfoa3Nw2nxauHVJ/SzxZqncwccairgTFLJonUm2czi3wYPkLJctoxixsaM6s916JU+0utvMpQVKZaDcjKQPiYwfEN2bbX1YiUm3UiMx4i+I00A72b16HAE5OiHjV0DDikYV/4Gm/VduLxksKFrGZ12oVMbezZ7I0Ug2HTaUIvxhIweMEWV6Ypy1qi5
 xVPqKw+3
 FSmeD/FDWxUp3IsW4IBONVqYEovuEcgfJQPM/tj5GI0VTPXNNEDDu2F8B+EhASL9AMNdNhIfJC6mH3da95NIuflHoAB1OV2dnGCy+/3/oieXsNrCD27H8tce4Iu8ToBAixVw/e88UHkNN4jgH+sCohHx7mj9ZHPMeSHdyFs50YhhyU+bHFKnFW7lrmbIQfzOzPSkajNJ672sR/04gzW+lvk0ki/wEvXs6wxaTTIzORGD2t4R1mltyixLb393J4B+p01tWhXXryglYggFSSaSc0D4oAV+ZcOR4DNDUcQN/2X+VvgP9JAwzIoyPc3J7cw1PEqHC5EMhnrf5hmXNYVjiYjpkCy6AQ8N6LOIiqzJ0BMjxMYdcOV47EMgPJ008AJk6WmHKz3JgC+dkrmcEzuoorokkCniETbcDY9Me3zg8kP2+l+KUQ3VjLH3tI5iOCDBGlAoVzNbUglnFF4ATA7Nl2wFZ/y4SWUSa4ym+xzWCTMtG1t0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

copy_process() causes a use-after-free in BPF programs if the forking
task's parent is freed during the fork.

forget_original_parent() doesn't find a new task until copy_process() has
added it to the process tree. But BPF programs can dereference its
real_parent before that, in the task_alloc LSM hook and in sched_ext's
ops.init_task():

    copy_process()                      parent exits
    ==============                      ============
    p = dup_task_struct(current, node)
      /* copies real_parent */
                                        forget_original_parent()
                                          /* doesn't find p */
                                        release_task(parent)
                                          /* freed after a grace period */
    security_task_alloc(p)
      BPF program:
        p->real_parent->pid
          /* use-after-free */

If the fork fails, the same can happen in ops.exit_task(), and later in a
BPF program attached to free_task(), when the forking task can be gone too.

pid_alive(p) catches none of this, as thread_pid is copied too.

The idle threads from fork_idle() never get into the process tree, but BPF
programs see them in sched_switch. Their real_parent is init's first
thread, which is freed if another thread of init calls execve().

The fix used here is to use the forking task as the parent during the
fork, and init_task if the new task never gets into the process tree.

Signed-off-by: Chris Mason <mason@kernel.org>
---
 include/linux/pid.h |  1 +
 kernel/fork.c       | 17 +++++++++++++++--
 2 files changed, 16 insertions(+), 2 deletions(-)

diff --git a/include/linux/pid.h b/include/linux/pid.h
index 185bf0cde2d14..26eee52fb1e30 100644
--- a/include/linux/pid.h
+++ b/include/linux/pid.h
@@ -319,6 +319,7 @@ static inline pid_t task_tgid_nr(struct task_struct *tsk)
  * @p: Task structure to be checked.
  *
  * Test if a process is not yet dead (at most zombie state)
+ * and no longer being forked.
  * If pid_alive fails, then pointers within the task structure
  * can be stale and must not be dereferenced.
  *
diff --git a/kernel/fork.c b/kernel/fork.c
index d55a7d21a8fb2..c99d7147f1f1d 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -928,6 +928,14 @@ static struct task_struct *dup_task_struct(struct task_struct *orig, int node)
 	if (err)
 		goto free_tsk;
 
+	/*
+	 * pid_alive() has to fail until copy_process() links the task. @orig is
+	 * a safe parent until then, as it can't exit during its own fork.
+	 */
+	tsk->thread_pid = NULL;
+	RCU_INIT_POINTER(tsk->real_parent, orig);
+	RCU_INIT_POINTER(tsk->parent, orig);
+
 	err = alloc_thread_stack_node(tsk, node);
 	if (err)
 		goto free_tsk;
@@ -2480,14 +2488,12 @@ __latent_entropy struct task_struct *copy_process(
 
 	/* CLONE_PARENT re-uses the old parent */
 	if (clone_flags & (CLONE_PARENT|CLONE_THREAD)) {
-		p->real_parent = current->real_parent;
 		p->parent_exec_id = current->parent_exec_id;
 		if (clone_flags & CLONE_THREAD)
 			p->exit_signal = -1;
 		else
 			p->exit_signal = current->group_leader->exit_signal;
 	} else {
-		p->real_parent = current;
 		p->parent_exec_id = current->self_exec_id;
 		p->exit_signal = args->exit_signal;
 	}
@@ -2520,6 +2526,10 @@ __latent_entropy struct task_struct *copy_process(
 
 	/* No more failure paths after this point. */
 
+	/* Not earlier, as nobody updates it if the fork fails. */
+	if (clone_flags & (CLONE_PARENT | CLONE_THREAD))
+		p->real_parent = current->real_parent;
+
 	/*
 	 * One for the user space visible state that goes away when reaped.
 	 * One for the scheduler.
@@ -2678,6 +2688,8 @@ __latent_entropy struct task_struct *copy_process(
 	 * can access it concurrently anymore, but prevent later access.
 	 */
 	p->mm = NULL;
+	/* current can exit before p is freed. */
+	reset_parent_and_leader(p);
 	WRITE_ONCE(p->__state, TASK_DEAD);
 	exit_task_stack_account(p);
 	put_task_stack(p);
@@ -2718,6 +2730,7 @@ struct task_struct * __init fork_idle(int cpu)
 
 	task = copy_process(&init_struct_pid, 0, cpu_to_node(cpu), &args);
 	if (!IS_ERR(task)) {
+		reset_parent_and_leader(task);
 		init_idle_pids(task);
 		init_idle(task, cpu);
 	}


