Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C9424606A334
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 10:29:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zbk14htw
Received: by kanga.kvack.org (Postfix)
	id C62A16B05B3; Mon, 21 Dec 2026 05:29:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BF4196B05B5; Mon, 21 Dec 2026 05:29:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AB3936B05B4; Mon, 21 Dec 2026 05:29:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 7C6A36B05B0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 05:29:42 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 0300F1C5109
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 10:29:41 +0000 (UTC)
X-FDA: 85567619004.29.D82F4F0
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf01.hostedemail.com (Postfix) with ESMTP id D35BD40008
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 10:29:39 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Zbk14htw;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf01.hostedemail.com: domain of devnull+pavee.zheng.gmail.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+pavee.zheng.gmail.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797848980;
	b=5Qaob3y4hIglDzFN0BXF80g4YI634oiKkwI97MvZYoxEMtp44yrtAeF80bSfTlezXCYrxL
	XU2vWDlf1OdeFJP4LN2bljVskfRLZlY9f7ajGu9mqfuhSz7TsClfpPjomq/k/0Iq1OHwpZ
	vJb4tTqPnmzy0Qdoc08f7GbPHe+jZbw=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797848980;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DDN2vq/UTM7qq25fAiTgVG6TqP8R7AKhfoULti0YW60=;
	b=n8SNUo0EDjJOWjUojhAqzvRwIw5MEroilCSaCDN2eCb10LgfnyQugnS+1Nmmp5OWdNBAmS
	6M8jG7N3B7btxuhYXcSZ7qiaZFUukCn+90K9cOaSWk7A2ukXX9IYJrv64PBOaEpvaTj4zM
	bpCm9t9WGtnBpOJbwzKJ5CzMbSdLZTU=
ARC-Authentication-Results: i=2;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Zbk14htw;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf01.hostedemail.com: domain of devnull+pavee.zheng.gmail.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+pavee.zheng.gmail.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 213144497E;
	Mon, 21 Dec 2026 10:29:39 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797848979;
	b=I/3pA1T6NhzDr/H05npp85MB1O/KWxjzDucVTLp9U9JfuZO6HtImGbW15jhb2T1NlL1Q
	 U5Ox1/xNRQuI9nt4JwvV0JkWujPcOLE+lDozqoo7/jRsuKgiQlNjVXtAXoZ+oS9nrUvbb
	 tzNCVhIe551YSYtomVL+uK6AXI3+ZdYZAnTK6YkafWWyJxg8GIX01LzPS+3EFLwKvSliL
	 CBIEnPWx59pdHQ90Rir2zddX/QYWKQg1eDFO6OViLK15AgFeOb0ZJsrowPU6tSxzmnzmc
	 tol3jT59ebFoWuvDfgoQbEh/Z38hbuA6HzJqHSKdWaPo3BJm5IfYULx1SO4zn6cd/nw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797848979;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DDN2vq/UTM7qq25fAiTgVG6TqP8R7AKhfoULti0YW60=;
	b=GvXPzQtkfxLDj3AsEibFApghdhhj8pgjX4P/b5V2VsqeNoVbalXIYG4E1mKyR66JhbuJ
	 6jzNi+Y3hGwsK3lB1PEevloQIujjnOHjBcecyfwxhBUfWljXE3pKcuGAQq2NSRPs2D9xI
	 Y1BYvvrfRjsJ/1KAswOMQkgpDV3w1ptUFJHcubRhcn5aJOCN1sJCQRj/+XvBLuKT6bsW8
	 QW0rsqh6Qo+xDq3Wbv6HMb4uP2MozJy01BAiT1cmm8kWlT0TkhFhx4bDonUvR7aKRJiUD
	 M7HA503zRjJG8o6/ocmKeqoAJeF6Rmcpn0X72DEeGfvzErBJsFVW8WBbaxyh2ltJzBw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5377B1F000DA;
	Mon, 21 Dec 2026 10:29:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797848979;
	bh=DDN2vq/UTM7qq25fAiTgVG6TqP8R7AKhfoULti0YW60=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Zbk14htwTbNGRhmlmCn+owIVcV3sThLEnueaeKmC1za343ejoh1wsGJo8vRb0dyTB
	 1csrxdY0BqVABhTmgVm800CCI+FoafKCkp5i97/UdpLAaLI9DGJKbobs+be6Xs2ohu
	 diUaBGAQudpYiinjeoLnHcNf0SbzjjPSIKfYPMs7BzyJTp9Sr/QboNWvqx/J+/gL7S
	 kvmhYbwvFhELr8zAnVvH3el9NCpIdDs9BiS7aWJ9yPIGA+7Gh0ShNdC3nXUsUTu4v9
	 tT7ksxBakiLuHxvPrII2Ztr6+xoL4uL1BkmRnaaGSX3Q1xFZ0dFbjrBiIcgOsw2CzA
	 orJZqwIHokQaw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D478956186;
	Mon, 21 Dec 2026 10:29:37 +0000 (UTC)
From: Pavee Zheng via B4 Relay <devnull+pavee.zheng.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 18:29:33 +0800
Subject: [PATCH 1/2] sched_ext: Enable __scx_tid_to_task_enabled outside
 scx_fork_rwsem
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261221-patch-fix-kern4-scx-fork-hotplug-deadlock-v1-1-69cfb2ec7e8f@gmail.com>
References: <20261221-patch-fix-kern4-scx-fork-hotplug-deadlock-v1-0-69cfb2ec7e8f@gmail.com>
In-Reply-To: <20261221-patch-fix-kern4-scx-fork-hotplug-deadlock-v1-0-69cfb2ec7e8f@gmail.com>
To: Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>, 
 Andrea Righi <arighi@nvidia.com>, Changwoo Min <changwoo@igalia.com>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>
Cc: Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, 
 Cheng-Yang Chou <yphbchou0911@gmail.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
 Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>, 
 sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org, 
 bpf@vger.kernel.org, linux-mm@kvack.org, 
 Pavee Zheng <pavee.zheng@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797848976; l=5306;
 i=pavee.zheng@gmail.com; s=20261203; h=from:subject:message-id;
 bh=+MuONV2qC8U1RvnhdjNHYKOKy8k1s5jFuzL4W4ymD0E=;
 b=D8ellbad6HI6GYOU0eQxnfLBEJUZPuJQygFf/vMSdwG/aMCa8nIcxR6S8/VFPAYqBBHG4fcCS
 y4yUU+hlmZyAtqFKE2mwZUY+zluFzKpqD9/zUsmmzqLlWAjCq8aAckx
X-Developer-Key: i=pavee.zheng@gmail.com; a=ed25519;
 pk=tKWX/JHvHgKJscWsVefc3+t39eSysVDI8/ZkQl1Rlyo=
X-Endpoint-Received: by B4 Relay for pavee.zheng@gmail.com/20261203 with
 auth_id=1729
X-Original-From: Pavee Zheng <pavee.zheng@gmail.com>
Reply-To: pavee.zheng@gmail.com
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: D35BD40008
X-Rspamd-Server: rspam03
X-Stat-Signature: 8ft4wzj4nwk1c6sigp6bjbs8cg95z59u
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797848979-744862
X-HE-Meta: U2FsdGVkX1+1hMK+Ne372FvsQrO8adpVC9kwqC+u4ngS3kVGc2v8y6XzECpZ7tFWtebLIxvgvph8qaZs+YhNaTzU9ebieCuU2yRJMg1e/v0lJGoV5Jomj7S4bMTd9bx5LNi5LB4vA79nnnCL//ttysmr5yqSpsQcxb07CPCAfHEWSaUghH3a/zJOalz5nd5+ASvwjOfz4tJUlZ8cfbRehkzSYGB4EfPHWC+YCyfkIbpati3DwQ62en4lWCZuP9778JjO0cXdwpeMUeqizp1BJ0TD86WXndvsVS9rDAON3aHV0leKaDPkkgAnPpAJxIaqAf7kBXfvUlMx8RLMGQGCpN64ZLhZ/UqCxTMOsLEu1YUzFUblwuozOgtHq9DcMC8WgAZGcqL6ojgUukx4+FyzjVMp66GQsyK3j7CK0j6jU2FBTdBwWKnNmDWWYqp4ji/a52Vs8Nzg3Glfo2z5XGmzB4qro/a84DrR0qAcbzbVsF2bX5BhXbivHlTP2zGm/1xpkxWDDQnlVOoECtsaQDFYZrHrQgal4eFP+VDPQY6k6nlbuYMJGX87i+LKryw+tzr+ljGJZyTiUMv/GBWQyctvnrGVLTR1PKMZvY7yBJtgKGWO9bvi5kHUzypDg7c1wgbpHG+xzuA8ZTHz9W6joAup7sg2VF4u7MYjgImlOoaLU8/oSQlkt5NMR4ai9JgH7hqE62yVG5yCWuY5ATWuG+eqlGSaoCHj/mwe1G4mjiQQElU8XZU3wyFreCen2ksjx5jj4n6plv8t0mwNB+jxzvrMRmO6F9GDQ0VP4wrvdhHHhf4zPwnVmhmnlLMJIE/2KeBX4Inrcmu90SrH8C6dEpitdBZabkqT83ag9rlIUgJUhAJIW0YG3JkHFu/xJIWn/lju9F07VTRru8sSg4W/JVrvaPIaMl6LSI5JCkG5UsXxycedxVV+CkMpLA2cXIie6coEbrxZxctOonG0QUkH5bD
 MxPMq1wB
 q34PS7LgifPxIW+B+lH/Shnfuv/kMPLC0c191OdmvPuSGtN2gMjTPjDASUTywVWmdRBD7Pkjq+DOdZ/1EVI2Wi9lBBtJlbd2qcWzNE+Xv32FrfnlsN4xV7aKrpYStmfOdj9BDigjlYGez5kUOtTitI1LvViTtiJY3UNk3Q6ZoscGP+74wGCaOO0Mae8jLchTLGCf4Hkyv/EO6LHcXbFIgzZ6jJlrOt0p1e9trEl2Y0wglB2QUqQaZOKKzuLEl9yj6dje7CtTu9MOgRyBdAcOlPinOYLD+z/TmE3BJWgcDbrWMUFDJ0fkNKM6Hoxb5dIXlT/Fu0o61UJohDJTZTNwvgarwXWUr0u6M+Fu92EZI0vetjOfxzb4o4rMhLLh21thpJ/VvEOkPePmUqw66pEC4wwOrHukCMPHk08OsgX9zsKTyPahk4+wPLkGXvhl4UykomiyYZuJnnzOxRtsjcJQ1zonGFBU/C3og4iwaYzNM+hBL1av0uvhGjEferuM7TK9VugsXR0IV75RU4uwYAMaK0vkXv2YjU+ae9ATnzV0WIUrY3HUBRZndtURWDJVHF0JlUPbqd0InwZgMBTEXOwmWdCVw7D+JXl+AbE5Rd5wyEuD/1gXnKXHNTYd93LrUfIsU6+/Lftuz5Z0x7dWPJmA0RndsuDso2toXro7sU2ueaoO/BwP5qPwZmX5UK8AMO78Y620HKs9BeO5q8sMAGVJ8E4c6JYKqs1GVLHp8dAlcMzSbKjZiot3LW16F0/U7dqFH8SR/2WCoYOaZ13GFUT/Zn3YmBUU80dgz1ZUQtpAlgl4shrNBlSWK7NgmHEOXlrW5cfouuB83l2xOUwAf6wSlbLiL73nDISXIGSXbuCbg7HOJWHCpBhzuBzKDy004tGIDaHaOd+hSF/OVJCO9tj264qcSLfiZsES4oqiw77tkuWihQeNo6Cp6Naal75D4dbKDFzUIRp4XIgHlZtUWZVqZGYBc1K+E
 y1w6ZuM7
 dAeYX3+JSAzhXM2E1lQ9mGOc92tFcDO5AEHcVuaNNUPulW3xKpoPMfIYEtG11Db1hL0W/4lqJnk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Pavee Zheng <pavee.zheng@gmail.com>

scx_root_enable_workfn() calls
static_branch_enable(&__scx_tid_to_task_enabled) while holding
scx_fork_rwsem for write. With CONFIG_JUMP_LABEL enabled,
static_branch_enable() acquires cpu_hotplug_lock for read, which
deadlocks against CPU hotplug creating per-CPU kthreads via kthreadd:

  scx_root_enable_workfn()  _cpu_up()                 kthreadd
  ------------------------  ---------                 --------
  down_write(fork_rwsem)    cpus_write_lock()
  static_branch_enable()    smpboot_create_threads()
    cpus_read_lock()          kthread_create_on_cpu()
      [blocks on hotplug]       wait_for_completion() scx_pre_fork()
                                                        down_read(fork)
                                                          [blocks]

Because _cpu_up() waits on kthreadd through a completion, lockdep does
not detect this cycle.

Move static_branch_enable(&__scx_tid_to_task_enabled) before
percpu_down_write(&scx_fork_rwsem) under scx_enable_mutex alone, keeping
the zero-overhead static key on fork, exit, and scx_bpf_tid_to_task().
rhashtable_init(&scx_tid_hash) has already completed, and static-key
patching synchronizes visibility before any CPU enters the enabled
branch.

Between static_branch_enable() and percpu_down_write(&scx_fork_rwsem), a
concurrent scx_post_fork() may already insert a newly forked task into
scx_tid_hash. Because p->scx.tid is globally unique and monotonic,
rhashtable_lookup_insert_fast() returning -EEXIST during the initial
enable task walk can only mean scx_post_fork() already inserted that
task (and leaves the existing hash node untouched). Teach
scx_tid_hash_insert() to allow -EEXIST only for the enable iterator. If
a task inserted by scx_post_fork() exits before or during
ops.init_task(), sched_ext_dead() removes it from both scx_tasks and
scx_tid_hash under scx_tasks_lock and the !list_empty() check prevents
re-insertion; if a fork misses the static-key flip,
percpu_down_write(&scx_fork_rwsem) drains it before the enable walk
inserts it.

Fixes: 41e3312861ea ("sched_ext: add p->scx.tid and SCX_OPS_TID_TO_TASK lookup")
Cc: stable@vger.kernel.org # v7.2+
Signed-off-by: Pavee Zheng <pavee.zheng@gmail.com>
---
 kernel/sched/ext/ext.c | 26 +++++++++++++++++---------
 1 file changed, 17 insertions(+), 9 deletions(-)

diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index 6e1ce8681352..49a4ef6ab6b2 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -4901,7 +4901,7 @@ static u64 scx_alloc_tid(void)
 	return ta->next++;
 }
 
-static void scx_tid_hash_insert(struct task_struct *p)
+static void scx_tid_hash_insert(struct task_struct *p, bool allow_exist)
 {
 	int ret;
 
@@ -4910,7 +4910,7 @@ static void scx_tid_hash_insert(struct task_struct *p)
 	ret = rhashtable_lookup_insert_fast(&scx_tid_hash,
 					    &p->scx.tid_hash_node,
 					    scx_tid_hash_params);
-	WARN_ON_ONCE(ret);
+	WARN_ON_ONCE(ret && !(allow_exist && ret == -EEXIST));
 }
 
 void scx_pre_fork(struct task_struct *p)
@@ -4976,7 +4976,7 @@ void scx_post_fork(struct task_struct *p)
 	scoped_guard(raw_spinlock_irq, &scx_tasks_lock) {
 		list_add_tail(&p->scx.tasks_node, &scx_tasks);
 		if (scx_tid_to_task_enabled())
-			scx_tid_hash_insert(p);
+			scx_tid_hash_insert(p, false);
 	}
 
 	percpu_up_read(&scx_fork_rwsem);
@@ -8951,6 +8951,16 @@ static void scx_root_enable_workfn(struct kthread_work *work)
 	if (sch->ops.cpu_acquire || sch->ops.cpu_release)
 		sch->ops.flags |= SCX_OPS_HAS_CPU_PREEMPT;
 
+	/*
+	 * Enable the tid hash static key before taking scx_fork_rwsem so
+	 * static_branch_enable() -> cpus_read_lock() cannot deadlock against
+	 * CPU hotplug creating kthreads via kthreadd -> scx_pre_fork().
+	 * Concurrent scx_post_fork() inserts before scx_fork_rwsem are handled
+	 * by tolerating -EEXIST in the enable task walk below.
+	 */
+	if (ops->flags & SCX_OPS_TID_TO_TASK)
+		static_branch_enable(&__scx_tid_to_task_enabled);
+
 	/*
 	 * Lock out forks, cgroup on/offlining and moves before opening the
 	 * floodgate so that they don't wander into the operations prematurely.
@@ -8960,10 +8970,6 @@ static void scx_root_enable_workfn(struct kthread_work *work)
 	WARN_ON_ONCE(scx_init_task_enabled);
 	scx_init_task_enabled = true;
 
-	/* flip under fork_rwsem; the iter below covers existing tasks */
-	if (ops->flags & SCX_OPS_TID_TO_TASK)
-		static_branch_enable(&__scx_tid_to_task_enabled);
-
 	/*
 	 * Enable ops for every task. Fork is excluded by scx_fork_rwsem
 	 * preventing new tasks from being added. No need to exclude tasks
@@ -9039,10 +9045,12 @@ static void scx_root_enable_workfn(struct kthread_work *work)
 		/*
 		 * Insert into the tid hash. scx_tasks_lock is held by the iter;
 		 * list_empty() guards against sched_ext_dead() having taken @p
-		 * off the list while init ran unlocked.
+		 * off the list while init ran unlocked. A concurrent
+		 * scx_post_fork() may already have inserted @p before
+		 * scx_fork_rwsem was acquired, so allow -EEXIST here.
 		 */
 		if (scx_tid_to_task_enabled() && !list_empty(&p->scx.tasks_node))
-			scx_tid_hash_insert(p);
+			scx_tid_hash_insert(p, true);
 
 		put_task_struct(p);
 	}

-- 
Git-157)



