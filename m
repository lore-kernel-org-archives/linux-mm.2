Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 24C6F606A693
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 10:29:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SVylSsHj
Received: by kanga.kvack.org (Postfix)
	id D9BE56B05B4; Mon, 21 Dec 2026 05:29:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D72686B05B5; Mon, 21 Dec 2026 05:29:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C61476B05B6; Mon, 21 Dec 2026 05:29:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 78E746B05B4
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 05:29:43 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id B32361414AF
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 10:29:42 +0000 (UTC)
X-FDA: 85567619004.21.CCE1AAB
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id 6975640003
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 10:29:40 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SVylSsHj;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of devnull+pavee.zheng.gmail.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+pavee.zheng.gmail.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797848980;
	b=xlwgDKpwMVDcsLCd349lAXJIkjBFAuwlInsvVuXrOqqpCPzP4nywTiS5I+OY1bfDakjhak
	E13SZn6/U/N2SIb72KCTSqrD4eynxpTJBigInKSria4tS6+omQiQee1iTqTpYvopbSup0w
	/r1x5VLEwUesnovpBSAkSOgkk8RO9cg=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797848980;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OkqL3rw+y/0KYlx9WdB8+soNbg+v+inaYINS5GaSC0o=;
	b=rYAEc/riQpbTxvPR8lx3CRI6NBtBimKL40x9WLZO1yf1VapUlPuGnekqB9KztC8TMx7dIa
	eG41Oo9JfgewN97vzQDNINUrBa3CXVtJ3D6RO5fgmJR/qqc916VLCXqYbUg5wArIdbXces
	rtuVp7Z9eOnqpysH9dlMTJ5XyGW8xkI=
ARC-Authentication-Results: i=2;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SVylSsHj;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of devnull+pavee.zheng.gmail.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+pavee.zheng.gmail.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BF0F64498D;
	Mon, 21 Dec 2026 10:29:39 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797848979;
	b=Nja/IaDKCYtJCCv+CnorSYHp2EnQhyxxhcgS6/5qjcHtRMXMbgFDk5OeMQQlN6i1EIiW
	 RZHplshsL2WFE6zJWksAF73tvJ5TmmkLNzKPOEwx2e8/vN6gl5JYFJQQ/uetqX5Fzu0b2
	 WkAChtbZkGCqQ+pYfB/O+SVXwDrrkZqHZK/QZ+FvytfyyfbviUFCos/i1niTK7IbyxKDm
	 WL9GuWvMeXiC/ki4szncEc7JJ2+ZG/WG4M+06LJV1aCGwMfR/40AqiONqlIm3nYgfPxHw
	 4h2PGnkyd+oKXyw70Y1+qig7WfY8brE2ZzIzMKdaB2NKqNQ6CJKoiWgF1hWjQu1lwDg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797848979;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OkqL3rw+y/0KYlx9WdB8+soNbg+v+inaYINS5GaSC0o=;
	b=UOzfWPvZhlSv7LdELJGUa4EVcnvDOzkByFNZr39NLchRLZHwdaYJNKcKDHc9ndgNlf7b
	 EA91Jzt2i93vXkmQEuffigRZlZs1KZL0WhLmIjN5euspIMxLON3AGbC/33STmdhkatvDv
	 qf3DzYWFZiKhiMjb3/ZButSDD/A6/XBsJ0Q4XXuhHn/4y40vNFaVwQknJpUsXHfNSyTXp
	 gDHyEovkUfRbM1HzYwqcvbLH1n4afENx2oIPV1NZFx5lBMwR15UC1Rw4oMeb7LhykrtfD
	 QPNPI57luc6X1C5Py1XwucRBqsvyZlHDw5YV13YDOOjWMyi3McwfAyqYypWC4JPC7bA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 91D681F000DB;
	Mon, 21 Dec 2026 10:29:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797848979;
	bh=OkqL3rw+y/0KYlx9WdB8+soNbg+v+inaYINS5GaSC0o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SVylSsHj23QGTojkE9TiZZUo8r4f2V4lIeRLhvieu78ZuVUefp1ps6vpSnrQfMYhk
	 6dFE0ynA+5POVIpEBbCPVmZooAnwwl1rvc2yh28DIULaiyDim6Bpf9yow21282WFC0
	 0IZ7U8g8Q+kmRs/AGwFw5ushRD8Lz24VumyXCuH5nyMbas/eB4Ys6n3RY6JfCzOR4I
	 J3zs09XPQ2QrNVdex+DrbgQDhwbbcyZ1gic6TWi4YQjRXa9XB8QiIt/w4Ac+qj2YT7
	 9OXcDVWBHqlhxuHT3+HxPw7OJUMxXnkM/7/YwJ9uNd3g/qHv7GgnX/MNkiSqq2mq9n
	 nNvYbLA+1YivQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1B77E56194;
	Mon, 21 Dec 2026 10:29:38 +0000 (UTC)
From: Pavee Zheng via B4 Relay <devnull+pavee.zheng.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 18:29:34 +0800
Subject: [PATCH 2/2] sched_ext: Order scx_cgroup_lock() before
 scx_fork_rwsem
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261221-patch-fix-kern4-scx-fork-hotplug-deadlock-v1-2-69cfb2ec7e8f@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797848976; l=13364;
 i=pavee.zheng@gmail.com; s=20261203; h=from:subject:message-id;
 bh=8xXl7VyfAf+HT+JFQSvtWNVnQi0SWXDiCDLTBdvvJA4=;
 b=ixqr0+9yOwXzQgf3GlDBqCP07m9NP4neGoLImpYavho5c5Qz0hzyG1NvPiByd9n8drlKVmQyz
 E8c/jd58QBuAR+mSYncgGHL9Uw9rGjMWGTjMFC9/fZk+BULST4hEpBu
X-Developer-Key: i=pavee.zheng@gmail.com; a=ed25519;
 pk=tKWX/JHvHgKJscWsVefc3+t39eSysVDI8/ZkQl1Rlyo=
X-Endpoint-Received: by B4 Relay for pavee.zheng@gmail.com/20261203 with
 auth_id=1729
X-Original-From: Pavee Zheng <pavee.zheng@gmail.com>
Reply-To: pavee.zheng@gmail.com
Content-Transfer-Encoding: 7bit
X-Stat-Signature: q3uwt6wpacktib8saxxyrrhuberrhzz1
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 6975640003
X-HE-Tag: 1797848980-959565
X-HE-Meta: U2FsdGVkX1+kuVtwHjKHOw3nc+N1EeMTRfXpEiV91S8qwY/IJK0Uxk/rAepI0uwfGJCwGjg7fqIu6sTpN2uSvKl2A5S4cx89031seiZ5VJ+WCW4BWbXMeXFvP5jBEyZD6VOMQJzV2Rw/G+FkGyDsZ37s3Lf//CVbSHcMvv1YfaDWvS8pvDPRVVGt+erWhxnnhSPrC6WVE2XXQS7UTGxUIVMCm+vbifBTtRzFl5qDbRavDXGXgxyWzAM2rK52ZrLLuYYdbHiKfkfbhxmgxhyP1CpSHV8RSoRsngAI90VIzCeBINMJbLWXkqODF58U44pvVk7FGM750pIsDjbF/FrgfXEPhQcV2q+c+00ssTIRTRc7FuZwhUahs+o8IaKhcF8qgduhVc9QjDNzV0+NYZamQOAjYKb7M4g46VEr3RNJT3iWI9vIM8t+8kDvmuiXdQcOa52NHcYO+Skwtvv4m4+c4/GhcYMDJJJBKliAeSp67D33dgVGixC/q52kZfzHw+ZmdrDiY8fkf9N+SQuj2J97EKWZb+ffxBIg3d+5fnduUqPJqZ/M1msp/cju/DLQFUP+g5yz6U2T2bGrFDlIL7AqPbqC8GBQM95M7oW6V8SMImi1FoQdmZGFWGJ40sjVfg/aXdQHOsZS1lrA/AoSgVwmRN/TFCB+QAvvLSGKUK+e7FX7m+cGlgBs5hUERTv4CSbLVGlQnBry4E5/ZDNeAwI+58TNWYGl8dP4yIWlz8PuShOuZ4eXB/Q01JD2D1JTAK1lP5OlqmWF7TRvC9Ta4O9lzD4rD7GuyF774FovqmNIp6dzDoyNpkcCVR9tKUgZErPg8jPF15cpb3zMmSc5CGY+6Qd5GKtz1fqP5sDE2SfQfKWvZKI3g/TeAXaxUwgbNE04axpQgza5ggNv7afCIfZo9Fb38driJYK0a/X9A/prJhLqacklWZvPgkJjQmuY1Y8RptJxVcb5EXXsULevfnR
 Jw1BHyKL
 hF02OFpsStK15UDADhWQ2lW4JUuYlsHrirq/b/5lZI5T+wMNij3th4MqpWONb8mjaJ2OvJSj59q0E2TLchIUndHF6Dg9gXOBGTjxL7aWUejDj4ihu06PjjguOARnZrBsn38Qh+rcxYrp5Op9wf/aAu6xnZX+hsckkumRqBKu2kSICBJYu+1O3iMkgp9aKPZPr9G4moUWk5mfoZLjZMIc+DVEjmftiIyP246U/5JmHIE/NaOfhpF/RpdPMxfr4x2z46aZ+gb5hl1XoQq12x6lerx9nT5E3XTpQnbHLDig7/+dMrG9OoIsMLLRoSrOrFxaWqwgbi+D50YdfzuQ+7XMi9/yn7RijIZueLlwmkk+Nf2fykTwoyYxVWNi8tH6rBBT3fQ1XHpi12jvSjaYMHTFYeoPNkqYM5JQuGMX/B4QTuBAVVG3u3RrIOsOqTXfyTHYJOhqHENx1VHYK64FIFcgniRKgqH3z1GQbE73KgKeiiujAbtNuzWuSpX4WiD+ZoU+KJlXxHG2xS0DiaIG7KAJqxVCEK2p1TqvaEB8cT0LN208fnIAdsiri4RaRlKY74dDPB/Tiebi/rOmI7aykx76/Os6vQt1Tdt1tRf08YHPmIGMYw6Ga3xJPsDeW6RjTF2Nwsv30pd9UxDMB6DZcN3w7aIKM4DJMHho5qra7PC+8XHdX8I1093GwVCWVv3O5sfWhDW9YX745nqZaPKVbvVYIphwG+jRON733SmH8Rg6lseIugrPQjWlBw/UAc1q27g401r6nBd1XCUn6R1v8BqJqY+XaUSbTCLeIDVWFLx3IiTiPA8XEdmH9/1QQ8YCB1vz/Hh+2zQJmciop5x61PJu9X+fRj8a7AlBo9XlNiJ2Ryf1YU4sHL7YqxQdDwdiHca3gPwAQ3XzNbhf7MuM9imLhKdoQaI+6Azr07JLskalaozhTIcKr8rhRPgf3uaiEQpgXEgZYqDquUTNnlSq4uJi0VlT2FDPn
 v+2ThoZz
 maw8CAATzih3l3DkcLA335IXk5AmNMQfHob0Cds4WC+wexCJ0rEJ41NwFIlJGNd7i+QQCWyR8ZA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Pavee Zheng <pavee.zheng@gmail.com>

scx_root_enable_workfn(), scx_root_disable(), scx_sub_enable_workfn(),
and scx_sub_disable() acquire scx_cgroup_lock() (which takes
cgroup_mutex whenever CONFIG_EXT_GROUP_SCHED or CONFIG_EXT_SUB_SCHED is
enabled) while holding scx_fork_rwsem for write. This forms a
lockdep-invisible 4-thread deadlock with cgroup operations and CPU
hotplug:

  SCX writer          cgroup.procs       _cpu_up()        kthreadd
  ----------          ------------       ---------        --------
  down_write(fork)    cgroup_lock()      cpus_write_lock()
  scx_cgroup_lock()   cgroup_attach_lock kthread_create()
    cgroup_lock()       cpus_read_lock()   wait_completion scx_pre_fork()
    [blocks]            [blocks]                           down_read(fork)
                                                           [blocks]

Because _cpu_up() waits on kthreadd through a completion, lockdep does
not detect this cycle.

Moving scx_cgroup_lock() outside scx_fork_rwsem on the write side alone
would invert the lock order against CLONE_INTO_CGROUP, which previously
acquired scx_fork_rwsem in sched_fork() before cgroup_can_fork() took
cgroup_mutex.

Defer scx_pre_fork() from sched_fork() to sched_cgroup_fork(), after
cgroup_can_fork() has acquired cgroup_mutex (for CLONE_INTO_CGROUP) and
cgroup_threadgroup_rwsem:

- Move sched_ext class selection out of sched_fork() and re-evaluate
  p->sched_class with __setscheduler_class() inside sched_cgroup_fork()
  under CONFIG_SCHED_CLASS_EXT, scx_fork_rwsem, and p->pi_lock before
  __set_task_cpu() and task_fork(); call scx_cancel_fork() if scx_fork()
  fails.
- Update copy_process() error paths to call sched_cancel_fork() only
  after sched_cgroup_fork() succeeds, before cgroup_cancel_fork() and
  exit_files().
- Reorder all four sched_ext writer paths (root/sub enable and disable)
  to acquire scx_cgroup_lock() before percpu_down_write(&scx_fork_rwsem)
  and release them in reverse order. In scx_root_disable(), acquire
  scx_fork_rwsem before scx_cgroup_exit() so an in-flight fork cannot
  call ops.init_task() after ops.cgroup_exit().

This establishes the consistent lock order scx_enable_mutex ->
cgroup_mutex -> cpu_hotplug_lock -> cgroup_threadgroup_rwsem /
scx_cgroup_ops_rwsem -> scx_fork_rwsem, ensuring sched_ext writers never
wait on cgroup_mutex while holding scx_fork_rwsem for write.

Fixes: a5bd6ba30b33 ("sched_ext: Use cgroup_lock/unlock() to synchronize against cgroup operations")
Fixes: ebeca1f930ea ("sched_ext: Introduce cgroup sub-sched support")
Cc: stable@vger.kernel.org # v6.18+
Signed-off-by: Pavee Zheng <pavee.zheng@gmail.com>
---
 kernel/fork.c          | 14 +++++++++-----
 kernel/sched/core.c    | 27 +++++++++++++++++----------
 kernel/sched/ext/ext.c | 47 ++++++++++++++++++++++++++---------------------
 kernel/sched/ext/sub.c | 10 +++++-----
 kernel/sched/ext/sub.h |  2 +-
 5 files changed, 58 insertions(+), 42 deletions(-)

diff --git a/kernel/fork.c b/kernel/fork.c
index 18b6dd851642..7282c6c57211 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -2291,7 +2291,7 @@ __latent_entropy struct task_struct *copy_process(
 
 	retval = perf_event_init_task(p, clone_flags);
 	if (retval)
-		goto bad_fork_sched_cancel_fork;
+		goto bad_fork_cleanup_policy;
 	retval = audit_alloc(p);
 	if (retval)
 		goto bad_fork_cleanup_perf;
@@ -2442,7 +2442,7 @@ __latent_entropy struct task_struct *copy_process(
 	if (need_futex_hash_allocate_default(clone_flags)) {
 		retval = futex_hash_allocate_default();
 		if (retval)
-			goto bad_fork_cancel_cgroup;
+			goto bad_fork_cancel_sched;
 		/*
 		 * If we fail beyond this point we don't free the allocated
 		 * futex hash map. We assume that another thread will be created
@@ -2594,6 +2594,9 @@ __latent_entropy struct task_struct *copy_process(
 	sched_core_free(p);
 	spin_unlock(&current->sighand->siglock);
 	write_unlock_irq(&tasklist_lock);
+bad_fork_cancel_sched:
+	/* Drop scx_fork_rwsem before cgroup_cancel_fork() and exit_files(). */
+	sched_cancel_fork(p);
 bad_fork_cancel_cgroup:
 	cgroup_cancel_fork(p, args);
 bad_fork_put_pidfd:
@@ -2632,9 +2635,10 @@ __latent_entropy struct task_struct *copy_process(
 	audit_free(p);
 bad_fork_cleanup_perf:
 	perf_event_free_task(p);
-bad_fork_sched_cancel_fork:
-	sched_cancel_fork(p);
-	/* ->release() of a file may need scx_fork_rwsem for write. */
+	/*
+	 * ->release() of a file may need cgroup_mutex and scx_fork_rwsem for
+	 * write, so exit_files() must run after sched/cgroup_cancel_fork().
+	 */
 	exit_files(p); /* blocking */
 bad_fork_cleanup_policy:
 	lockdep_free_task(p);
diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index f7a452123ef5..0f53c93a7a29 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -4917,17 +4917,10 @@ int sched_fork(u64 clone_flags, struct task_struct *p)
 	if (dl_prio(p->prio))
 		return -EAGAIN;
 
-	scx_pre_fork(p);
-
-	if (rt_prio(p->prio)) {
+	if (rt_prio(p->prio))
 		p->sched_class = &rt_sched_class;
-#ifdef CONFIG_SCHED_CLASS_EXT
-	} else if (task_should_scx(p->policy)) {
-		p->sched_class = &ext_sched_class;
-#endif
-	} else {
+	else
 		p->sched_class = &fair_sched_class;
-	}
 
 	init_entity_runnable_average(&p->se);
 
@@ -4947,12 +4940,22 @@ int sched_fork(u64 clone_flags, struct task_struct *p)
 int sched_cgroup_fork(struct task_struct *p, struct kernel_clone_args *kargs)
 {
 	unsigned long flags;
+	int ret;
+
+	scx_pre_fork(p);
 
 	/*
 	 * Because we're not yet on the pid-hash, p->pi_lock isn't strictly
 	 * required yet, but lockdep gets upset if rules are violated.
 	 */
 	raw_spin_lock_irqsave(&p->pi_lock, flags);
+#ifdef CONFIG_SCHED_CLASS_EXT
+	/*
+	 * Now that scx_fork_rwsem is held, re-evaluate p->sched_class under
+	 * p->pi_lock before __set_task_cpu() and task_fork() run.
+	 */
+	p->sched_class = __setscheduler_class(p->policy, p->prio);
+#endif
 #ifdef CONFIG_CGROUP_SCHED
 	if (1) {
 		struct task_group *tg;
@@ -4971,7 +4974,11 @@ int sched_cgroup_fork(struct task_struct *p, struct kernel_clone_args *kargs)
 		p->sched_class->task_fork(p);
 	raw_spin_unlock_irqrestore(&p->pi_lock, flags);
 
-	return scx_fork(p, kargs);
+	ret = scx_fork(p, kargs);
+	if (ret)
+		scx_cancel_fork(p);
+
+	return ret;
 }
 
 void sched_cancel_fork(struct task_struct *p)
diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index 49a4ef6ab6b2..900baf412d43 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -6548,8 +6548,8 @@ static const struct kset_uevent_ops scx_uevent_ops = {
 };
 
 /*
- * Used by sched_fork() and __setscheduler_class() to pick the matching
- * sched_class. dl/rt are already handled.
+ * Used by __setscheduler_class() to pick the matching sched_class. dl/rt are
+ * already handled.
  */
 bool task_should_scx(int policy)
 {
@@ -7657,19 +7657,22 @@ static void scx_root_disable(struct scx_sched *sch)
 
 	/*
 	 * Shut down cgroup support before tasks so that the cgroup attach and
-	 * migration paths don't race against scx_disable_and_exit_task().
+	 * migration paths don't race against scx_disable_and_exit_task(). Keep
+	 * scx_cgroup_lock() outside scx_fork_rwsem so we never wait on
+	 * cgroup_mutex while holding scx_fork_rwsem for write, and take
+	 * scx_fork_rwsem before scx_cgroup_exit() so an in-flight fork cannot
+	 * call ops.init_task() after ops.cgroup_exit().
 	 */
 	scx_cgroup_lock();
+	percpu_down_write(&scx_fork_rwsem);
+
 	scx_cgroup_enabled = false;
 	scx_cgroup_exit(sch);
-	scx_cgroup_unlock();
 
 	/*
 	 * The BPF scheduler is going away. All tasks including %TASK_DEAD ones
 	 * must be switched out and exited synchronously.
 	 */
-	percpu_down_write(&scx_fork_rwsem);
-
 	scx_init_task_enabled = false;
 
 	scx_task_iter_start(&sti, NULL);
@@ -7693,11 +7696,10 @@ static void scx_root_disable(struct scx_sched *sch)
 
 	scx_disable_dump(sch);
 
-	scx_cgroup_lock();
 	set_cgroup_sched(sch_cgroup(sch), NULL);
-	scx_cgroup_unlock();
 
 	percpu_up_write(&scx_fork_rwsem);
+	scx_cgroup_unlock();
 
 	/*
 	 * Re-balance the dl_server bandwidth reservations: detach ext_server
@@ -8952,19 +8954,23 @@ static void scx_root_enable_workfn(struct kthread_work *work)
 		sch->ops.flags |= SCX_OPS_HAS_CPU_PREEMPT;
 
 	/*
-	 * Enable the tid hash static key before taking scx_fork_rwsem so
-	 * static_branch_enable() -> cpus_read_lock() cannot deadlock against
-	 * CPU hotplug creating kthreads via kthreadd -> scx_pre_fork().
-	 * Concurrent scx_post_fork() inserts before scx_fork_rwsem are handled
-	 * by tolerating -EEXIST in the enable task walk below.
+	 * Enable the tid hash static key before taking scx_cgroup_lock() and
+	 * scx_fork_rwsem so static_branch_enable() -> cpus_read_lock() cannot
+	 * deadlock against CPU hotplug creating kthreads via kthreadd ->
+	 * scx_pre_fork(). Concurrent scx_post_fork() inserts before
+	 * scx_fork_rwsem are handled by tolerating -EEXIST in the enable task
+	 * walk below.
 	 */
 	if (ops->flags & SCX_OPS_TID_TO_TASK)
 		static_branch_enable(&__scx_tid_to_task_enabled);
 
 	/*
-	 * Lock out forks, cgroup on/offlining and moves before opening the
-	 * floodgate so that they don't wander into the operations prematurely.
+	 * Lock out cgroup on/offlining, task migrations and forks before
+	 * opening the floodgate so that they don't wander into the operations
+	 * prematurely. scx_cgroup_lock() must nest outside scx_fork_rwsem so
+	 * we never wait on cgroup_mutex while holding scx_fork_rwsem for write.
 	 */
+	scx_cgroup_lock();
 	percpu_down_write(&scx_fork_rwsem);
 
 	WARN_ON_ONCE(scx_init_task_enabled);
@@ -8979,11 +8985,10 @@ static void scx_root_enable_workfn(struct kthread_work *work)
 	 *
 	 * All cgroups should be initialized before scx_init_task() so that the
 	 * BPF scheduler can reliably track each task's cgroup membership from
-	 * scx_init_task(). Lock out cgroup on/offlining and task migrations
-	 * while tasks are being initialized so that scx_cgroup_can_attach()
-	 * never sees uninitialized tasks.
+	 * scx_init_task(). Cgroup on/offlining and task migrations are already
+	 * locked out above so scx_cgroup_can_attach() never sees uninitialized
+	 * tasks.
 	 */
-	scx_cgroup_lock();
 	set_cgroup_sched(sch_cgroup(sch), sch);
 	ret = scx_cgroup_init(sch);
 	if (ret)
@@ -9055,8 +9060,8 @@ static void scx_root_enable_workfn(struct kthread_work *work)
 		put_task_struct(p);
 	}
 	scx_task_iter_stop(&sti);
-	scx_cgroup_unlock();
 	percpu_up_write(&scx_fork_rwsem);
+	scx_cgroup_unlock();
 
 	/*
 	 * All tasks are READY. Finish patching all scx_enabled() sites before
@@ -9149,8 +9154,8 @@ static void scx_root_enable_workfn(struct kthread_work *work)
 	return;
 
 err_disable_unlock_all:
-	scx_cgroup_unlock();
 	percpu_up_write(&scx_fork_rwsem);
+	scx_cgroup_unlock();
 	/* we'll soon enter disable path, keep bypass on */
 err_disable:
 	mutex_unlock(&scx_enable_mutex);
diff --git a/kernel/sched/ext/sub.c b/kernel/sched/ext/sub.c
index 8850894ce9b2..2da08baa18b8 100644
--- a/kernel/sched/ext/sub.c
+++ b/kernel/sched/ext/sub.c
@@ -2052,8 +2052,8 @@ void scx_sub_disable(struct scx_sched *sch)
 		ecaps_report(sch);
 	cpus_read_unlock();
 
-	percpu_down_write(&scx_fork_rwsem);
 	scx_cgroup_lock();
+	percpu_down_write(&scx_fork_rwsem);
 
 	/*
 	 * An enable that failed before scx_link_sched() succeeded never owned a
@@ -2142,8 +2142,8 @@ void scx_sub_disable(struct scx_sched *sch)
 dump:
 	scx_disable_dump(sch);
 
-	scx_cgroup_unlock();
 	percpu_up_write(&scx_fork_rwsem);
+	scx_cgroup_unlock();
 
 	scx_ops_cid_sched_updated_disable(sch);
 
@@ -2390,8 +2390,8 @@ void scx_sub_enable_workfn(struct kthread_work *work)
 
 	scx_ops_cid_sched_updated_enable(sch);
 
-	percpu_down_write(&scx_fork_rwsem);
 	scx_cgroup_lock();
+	percpu_down_write(&scx_fork_rwsem);
 
 	/*
 	 * Set cgroup->scx_sched's and check CSS_ONLINE. Either we see
@@ -2522,8 +2522,8 @@ void scx_sub_enable_workfn(struct kthread_work *work)
 
 	scx_enabling_sub_sched = NULL;
 
-	scx_cgroup_unlock();
 	percpu_up_write(&scx_fork_rwsem);
+	scx_cgroup_unlock();
 
 	/*
 	 * Report the caps granted from ops.sub_attach() before bypass lifts and
@@ -2570,8 +2570,8 @@ void scx_sub_enable_workfn(struct kthread_work *work)
 	scx_enabling_sub_sched = NULL;
 err_unlock_and_disable:
 	/* we'll soon enter disable path, keep bypass on */
-	scx_cgroup_unlock();
 	percpu_up_write(&scx_fork_rwsem);
+	scx_cgroup_unlock();
 err_disable:
 	mutex_unlock(&scx_enable_mutex);
 	/*
diff --git a/kernel/sched/ext/sub.h b/kernel/sched/ext/sub.h
index 9d8e0624c54c..b1086e34dc7c 100644
--- a/kernel/sched/ext/sub.h
+++ b/kernel/sched/ext/sub.h
@@ -61,7 +61,7 @@ static inline bool scx_rescue_enabled(void)
 
 /*
  * cgrp->scx_sched is written by root/sub enable/disable under all of
- * scx_enable_mutex, scx_fork_rwsem and cgroup_mutex. A new cgroup inherits the
+ * scx_enable_mutex, cgroup_mutex and scx_fork_rwsem. A new cgroup inherits the
  * parent's sched under just cgroup_mutex but is not yet reachable by the other
  * two lock holders. Any one of the three locks stabilizes the association.
  */

-- 
Git-157)



