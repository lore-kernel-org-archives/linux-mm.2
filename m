Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5C156606A336
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 11:37:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cz0vsFE3
Received: by kanga.kvack.org (Postfix)
	id 05F826B05B4; Sat, 12 Dec 2026 06:37:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 037556B05B5; Sat, 12 Dec 2026 06:37:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E8F6D6B05B6; Sat, 12 Dec 2026 06:37:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 63DE66B05B4
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 06:37:31 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id E621E809CA
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:37:30 +0000 (UTC)
X-FDA: 85535130660.21.A08B673
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id 4B060A0007
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:37:29 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cz0vsFE3;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of tj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797075449;
	b=dE+Qd/dbAeKyw81nc6oS3k8knhc2+IlZca2Tl4eIRtdBCpvAuDxW7d59PE84fADXR6KcPS
	brX0JFCWyPL/CvFCfAY4ESuQmQhodmC7jASlz2b5Vg3cQ4o3tCG0NZrX7/avRoOHlOCndF
	mOnv/uo50NYwxho1HeJFr8UhT/dOQII=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797075449;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DVPXB5cwB9somkR9VQoThrozAB7sJf/xVGX9lfU6F1U=;
	b=DixFFtnR5cD+DGvtNhDoP8XzgQsQbwk1wesjPcrRdr/57Gclns0SSsQKBxbSzHmbWZ433g
	682g/4RA4EH1p5e3+zlQX/ULsHmRJLb0FFKkTGMyJdxQ5hZZf1ztax+x6QgIzMNVfEqm4q
	xAnGjdvuC9SxZpGtL3bzuCYzr1ZhYLI=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cz0vsFE3;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of tj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AD9D5601D2;
	Sat, 12 Dec 2026 11:37:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39DFA1F01566;
	Sat, 12 Dec 2026 11:37:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797075448;
	bh=DVPXB5cwB9somkR9VQoThrozAB7sJf/xVGX9lfU6F1U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cz0vsFE3wNZtl7rA+0cw1OP5CbUm3XfDtvTYyeD+ENXUPJFkZkgwZYWjweoHmWS9P
	 FkR6Va+cQWiRl/TkKxYEM3yyI+OBK2QFUbnX9d0xPW7hqRBa6UXlGzBhp1xh/I1U8D
	 QGUF4QJQbXergMs5v9Oiu0fny44774gzxg7Pyn3GQC5owbbX5HatX8+A1xjdNLEI70
	 +0X3o7Zzam1pDWsSCFjIzVWAKVZrJ5DB54cMxj+AHLz9HCvevJPiRKIYmqxD0QXKma
	 K0iOVDp8qGxVgJy4sObF9Tfw4DW/T4BQ7oKLiG5UxSmDVk/dURF8sOSkCiupIJdiF6
	 tdRyi6c4WLd0w==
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
	Tejun Heo <tj@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Chuyi Zhou <zhouchuyi@bytedance.com>
Subject: [PATCH v2 12/13] bpf: Add the css_proc iterator and drop CSS_TASK_ITER_PROCS from css_task
Date: Sat, 12 Dec 2026 01:37:27 -1000
Message-ID: <20261212113727.2771912-1-tj@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212013028.2105011-13-tj@kernel.org>
References: <20261212013028.2105011-13-tj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: x8juof3umfn9mfkeqn8x81crk9pg7y5m
X-Rspamd-Queue-Id: 4B060A0007
X-HE-Tag: 1797075449-413188
X-HE-Meta: U2FsdGVkX1+iiEIPMJSP/7Lhmv963k61cNT6SBpRA9cKc3T3jqeyUsBWCK2wU89i4pa2tBsgLIeDJCrxF96T/LSKqoUTwlacGSZsptqrkS5KIl8vwpuPfKmcOrmPKP99BEwzDTIRhpSQ1S4ZMNXqoOBTzJMRmMSx0eN/euU1ttGsV7uROd3tYq7Tt4Et2e/b8gxS8rIhNygQLFbgwU0js7YJZFeefdrfg6dEovVAoHGG95Qnhtt52E4cTAd7SxujRUZ0tyma5/1sJcmmdAc3jxRu6WZsjxAbDcxz9XmanN9nMSOgDlG6vAV7H4CTB9kvXnLXgpfml0jcwEtVpjfxclVhWqUAHIMRBKoTu2Vb5pbbZC1kv3dyuPIAonhEYm7j1BwcB2N4ZQIQkV4/VThomdh/SmuSgokJTVSM1B04tcN+mfkb3qC8E6PGlxDDkRgP6NWAKTxtMCmHBtjAJmUIgnJgZCcZkrOLBB79sWZRAOIo7AM/pgF+4P1UK0+ikdNq4lBe/W5JCNtqxYPu85ttlMP3w+BOdqPc+l7zEMcjTSD93MgGDkk+QciLd6/q05HrMvxxfLvnYqZdHxCg2UQCwuTzYNEKo7E8xjXELLwPvbKGWf1vYOcxmrOPQkIYo+ljk7wwPYz52VEo87oXIlDIlNv7DPnNXFnI6K1eJ/2xrLbSPkpDCg2ddSWvPvTEmTWJ80hnZdf/W6p/j6deYi3Ae5AYhwGDSUO08eWTqZ99qs0wGsPZgL6dwTyrHaPErETdBUVgMrLYT2TdJ5QL49DyPPdXeC3FSUNBPTKjdQRAU4nOB/ynpS2ncO+489TP6KJmk2YjlPPVEhRkXEGLUMo4vHz7hFLJxY0nMd7zribl90S3s9XEoQzIywXaiA+xR1+OS5HVfsyww9s+H3rllmEUqsFkamqwjGxlJZ+/YsZPFM4C7DKw2DTaLHpYAYIhM+ceRajO4DlvYXdIH6tbpfJ
 z3VNZ3l4
 pS+kgtkk7jw/p8sfstORUhySGYIl/kPXysCFp0WDCesOXtIU8FpXXhI0JyaNof1r76f5IcZW+PeV4bV0pmpA2ETtWZR8/U2ZAPsqQbBZu1B+G6NaD+TLgsmIYomresobliOgiAk3ebNhI67f8EgszvXnm2N1v5d21xOYmVfT8LXtMMdtZhR/4QtZSV6aXA6GkTVt9AqoocH6uz+q7IMlQtK+KQwhF7tTDqnxue4JGh4xGLEXtPoQK+V4W1GznH21xWlVp4O2utWnR8pJrVwjz2uOqRjIRbzP8XPnP1npNnPLB/G0K2jhBBcpfrShW7wRZb7G7O/BrqaWPtB4dP5NzpzSdSWSoozolo7mzMrNv8hFLbnb6r8oABJzsVHV7X0TByn1yzchzsnpsrx3alkV0p3tYO8tiUExp6SeeWg0/Aslnu6rhEXQ/DbpvC80YFbISpnCcjyIAqukjzLvFlLxMZKEyXigrdw1MeWmgNgQPbkxrYMRtuxUWi85AhngWDoFOmuNA9pKRCMicI5oNUkXHIdHpbdU1456V01Tx0K/Oi+CbsgkG8gtP3G3Hdmt05BZG1rvdRPfjTHj+gql/jmKlNCL4WREYyHsE+eTK0G5dWRXpfSxyGm4r4Jc5AGOheYDvKN19p2BHM6EOWtj/rLzGXMNxiBu8SAa8TcNawCSC2xMf0tKflJdVKKy7PA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A walk of a css's tasks with CSS_TASK_ITER_PROCS returns the thread group
leaders in it, and that is how cgroup.procs and the memcg OOM killer listed
processes. It is wrong for a process which is migrated while its leader is
exiting. The leader is left behind, so the process is found in the old
cgroup and not where its threads run.

cgroup now tracks which css_set a process belongs to through its
signal_struct, and the kernel users walk processes with css_proc_iter.
CSS_TASK_ITER_PROCS is going away, and the following patch removes it. The
css_task BPF iterator takes the flag, has the same problem, and is its last
user. Keeping it would also mean keeping css_set->dying_tasks, which holds
exited tasks only so that a walk can find a dead leader with live threads.

Add the css_proc open-coded iterator on top of css_proc_iter. It yields the
signal_struct of each process, as the leader may be gone, and
bpf_task_from_signal() returns the leader of one if it is still there. The
iterator takes css_set_lock like css_task does and is allowed in the same
program types.

The css_task iterator no longer takes any flags. bpf_for_each() ignores a
failing constructor, so a loop which passes CSS_TASK_ITER_PROCS would
silently run zero times if the flag were only rejected at run time. Have the
verifier reject it so that such a program fails to load with a message which
points to css_proc. The selftests are the only users in the tree and are
converted.

v2: Mark the flags precise so that state pruning can't skip the check.

Signed-off-by: Tejun Heo <tj@kernel.org>
Cc: Oleg Nesterov <oleg@redhat.com>
Cc: Alexei Starovoitov <ast@kernel.org>
Cc: Daniel Borkmann <daniel@iogearbox.net>
Cc: Andrii Nakryiko <andrii@kernel.org>
Cc: Eduard Zingerman <eddyz87@gmail.com>
Cc: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: Chuyi Zhou <zhouchuyi@bytedance.com>
---
 kernel/bpf/helpers.c                          | 22 +++++++
 kernel/bpf/task_iter.c                        | 58 ++++++++++++++++---
 kernel/bpf/verifier.c                         | 48 ++++++++++++---
 .../testing/selftests/bpf/bpf_experimental.h  |  7 +++
 .../selftests/bpf/progs/iters_css_task.c      | 41 ++++++++-----
 .../selftests/bpf/progs/iters_task_failure.c  | 22 ++++++-
 6 files changed, 168 insertions(+), 30 deletions(-)

diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
index 58e357302850..adcb2ce17ab4 100644
--- a/kernel/bpf/helpers.c
+++ b/kernel/bpf/helpers.c
@@ -3065,6 +3065,24 @@ __bpf_kfunc struct task_struct *bpf_task_from_vpid(s32 vpid)
 	return p;
 }
 
+/**
+ * bpf_task_from_signal - Find the leader task of the process which a
+ * signal_struct represents. If a task is returned, it must either be stored in
+ * a map, or released with bpf_task_release().
+ * @sig: The signal_struct of the process.
+ */
+__bpf_kfunc struct task_struct *bpf_task_from_signal(struct signal_struct *sig)
+{
+	struct task_struct *p;
+
+	guard(rcu)();
+	p = pid_task(sig->pids[PIDTYPE_TGID], PIDTYPE_TGID);
+	if (p)
+		p = bpf_task_acquire(p);
+
+	return p;
+}
+
 /**
  * bpf_dynptr_slice() - Obtain a read-only pointer to the dynptr data.
  * @p: The dynptr whose data slice to retrieve
@@ -5120,6 +5138,7 @@ BTF_ID_FLAGS(func, bpf_task_get_cgroup1, KF_ACQUIRE | KF_RCU | KF_RET_NULL)
 #endif
 BTF_ID_FLAGS(func, bpf_task_from_pid, KF_ACQUIRE | KF_RET_NULL)
 BTF_ID_FLAGS(func, bpf_task_from_vpid, KF_ACQUIRE | KF_RET_NULL)
+BTF_ID_FLAGS(func, bpf_task_from_signal, KF_ACQUIRE | KF_RET_NULL)
 BTF_ID_FLAGS(func, bpf_throw)
 #ifdef CONFIG_BPF_EVENTS
 BTF_ID_FLAGS(func, bpf_send_signal_task)
@@ -5167,6 +5186,9 @@ BTF_ID_FLAGS(func, bpf_iter_task_vma_destroy, KF_ITER_DESTROY)
 BTF_ID_FLAGS(func, bpf_iter_css_task_new, KF_ITER_NEW)
 BTF_ID_FLAGS(func, bpf_iter_css_task_next, KF_ITER_NEXT | KF_RET_NULL)
 BTF_ID_FLAGS(func, bpf_iter_css_task_destroy, KF_ITER_DESTROY)
+BTF_ID_FLAGS(func, bpf_iter_css_proc_new, KF_ITER_NEW)
+BTF_ID_FLAGS(func, bpf_iter_css_proc_next, KF_ITER_NEXT | KF_RET_NULL)
+BTF_ID_FLAGS(func, bpf_iter_css_proc_destroy, KF_ITER_DESTROY)
 BTF_ID_FLAGS(func, bpf_iter_css_new, KF_ITER_NEW | KF_RCU_PROTECTED)
 BTF_ID_FLAGS(func, bpf_iter_css_next, KF_ITER_NEXT | KF_RET_NULL)
 BTF_ID_FLAGS(func, bpf_iter_css_destroy, KF_ITER_DESTROY)
diff --git a/kernel/bpf/task_iter.c b/kernel/bpf/task_iter.c
index 2ee7b3b3c10b..e58fc1a424ad 100644
--- a/kernel/bpf/task_iter.c
+++ b/kernel/bpf/task_iter.c
@@ -1067,14 +1067,8 @@ __bpf_kfunc int bpf_iter_css_task_new(struct bpf_iter_css_task *it,
 	BUILD_BUG_ON(__alignof__(struct bpf_iter_css_task_kern) !=
 					__alignof__(struct bpf_iter_css_task));
 	kit->css_it = NULL;
-	switch (flags) {
-	case CSS_TASK_ITER_PROCS | CSS_TASK_ITER_THREADED:
-	case CSS_TASK_ITER_PROCS:
-	case 0:
-		break;
-	default:
+	if (flags)
 		return -EINVAL;
-	}
 
 	kit->css_it = bpf_mem_alloc(&bpf_global_ma, sizeof(struct css_task_iter));
 	if (!kit->css_it)
@@ -1104,6 +1098,56 @@ __bpf_kfunc void bpf_iter_css_task_destroy(struct bpf_iter_css_task *it)
 
 __bpf_kfunc_end_defs();
 
+struct bpf_iter_css_proc {
+	__u64 __opaque[1];
+} __attribute__((aligned(8)));
+
+struct bpf_iter_css_proc_kern {
+	struct css_proc_iter *css_it;
+} __attribute__((aligned(8)));
+
+__bpf_kfunc_start_defs();
+
+__bpf_kfunc int bpf_iter_css_proc_new(struct bpf_iter_css_proc *it,
+		struct cgroup_subsys_state *css, unsigned int flags)
+{
+	struct bpf_iter_css_proc_kern *kit = (void *)it;
+
+	BUILD_BUG_ON(sizeof(struct bpf_iter_css_proc_kern) != sizeof(struct bpf_iter_css_proc));
+	BUILD_BUG_ON(__alignof__(struct bpf_iter_css_proc_kern) !=
+					__alignof__(struct bpf_iter_css_proc));
+	kit->css_it = NULL;
+	if (flags & ~CSS_PROC_ITER_WITH_DEAD)
+		return -EINVAL;
+
+	kit->css_it = bpf_mem_alloc(&bpf_global_ma, sizeof(struct css_proc_iter));
+	if (!kit->css_it)
+		return -ENOMEM;
+	css_proc_iter_start(css, flags, kit->css_it);
+	return 0;
+}
+
+__bpf_kfunc struct signal_struct *bpf_iter_css_proc_next(struct bpf_iter_css_proc *it)
+{
+	struct bpf_iter_css_proc_kern *kit = (void *)it;
+
+	if (!kit->css_it)
+		return NULL;
+	return css_proc_iter_next(kit->css_it);
+}
+
+__bpf_kfunc void bpf_iter_css_proc_destroy(struct bpf_iter_css_proc *it)
+{
+	struct bpf_iter_css_proc_kern *kit = (void *)it;
+
+	if (!kit->css_it)
+		return;
+	css_proc_iter_end(kit->css_it);
+	bpf_mem_free(&bpf_global_ma, kit->css_it);
+}
+
+__bpf_kfunc_end_defs();
+
 #endif /* CONFIG_CGROUPS */
 
 struct bpf_iter_task {
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 26a5ee0708a3..57228a486214 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -9096,6 +9096,7 @@ static bool is_kfunc_arg_scalar_with_name(const struct btf *btf,
 static bool is_bpf_cast_to_kern_ctx_kfunc(const struct bpf_call_arg_meta *meta);
 static bool is_bpf_dynptr_clone_kfunc(const struct bpf_call_arg_meta *meta);
 static bool is_bpf_iter_css_task_new_kfunc(const struct bpf_call_arg_meta *meta);
+static bool is_bpf_iter_css_proc_new_kfunc(const struct bpf_call_arg_meta *meta);
 static bool is_kfunc_dynptr_write(struct bpf_call_arg_meta *meta);
 static bool is_bpf_obj_drop_kfunc(u32 func_id);
 static bool is_bpf_percpu_obj_drop_kfunc(u32 func_id);
@@ -9121,7 +9122,8 @@ static int process_kf_arg_ptr_to_rbtree_node(struct bpf_verifier_env *env,
 					     struct bpf_reg_state *reg,
 					     argno_t argno,
 					     struct bpf_call_arg_meta *meta);
-static bool check_css_task_iter_allowlist(struct bpf_verifier_env *env);
+static int check_css_task_iter_allowlist(struct bpf_verifier_env *env,
+					 struct bpf_call_arg_meta *meta);
 
 struct bpf_reg_types {
 	const enum bpf_reg_type types[10];
@@ -10179,10 +10181,11 @@ static int check_func_arg(struct bpf_verifier_env *env, u32 arg, u32 slot, u32 p
 		break;
 	}
 	case ARG_PTR_TO_ITER:
-		if (is_bpf_iter_css_task_new_kfunc(meta) &&
-		    !check_css_task_iter_allowlist(env)) {
-			verbose(env, "css_task_iter is only allowed in bpf_lsm, bpf_iter and sleepable progs\n");
-			return -EINVAL;
+		if (is_bpf_iter_css_task_new_kfunc(meta) ||
+		    is_bpf_iter_css_proc_new_kfunc(meta)) {
+			err = check_css_task_iter_allowlist(env, meta);
+			if (err)
+				return err;
 		}
 		err = process_iter_arg(env, reg, arg, argno, insn_idx, meta);
 		if (err < 0)
@@ -13667,6 +13670,7 @@ enum special_kfunc_type {
 	KF_bpf_preempt_disable,
 	KF_bpf_preempt_enable,
 	KF_bpf_iter_css_task_new,
+	KF_bpf_iter_css_proc_new,
 	KF_bpf_session_cookie,
 	KF_bpf_get_kmem_cache,
 	KF_bpf_local_irq_save,
@@ -13747,8 +13751,10 @@ BTF_ID(func, bpf_preempt_disable)
 BTF_ID(func, bpf_preempt_enable)
 #ifdef CONFIG_CGROUPS
 BTF_ID(func, bpf_iter_css_task_new)
+BTF_ID(func, bpf_iter_css_proc_new)
 #else
 BTF_ID_UNUSED
+BTF_ID_UNUSED
 #endif
 #ifdef CONFIG_BPF_EVENTS
 BTF_ID(func, bpf_session_cookie)
@@ -13807,6 +13813,11 @@ static bool is_bpf_iter_css_task_new_kfunc(const struct bpf_call_arg_meta *meta)
 	return is_kfunc_call(meta, special_kfunc_list[KF_bpf_iter_css_task_new]);
 }
 
+static bool is_bpf_iter_css_proc_new_kfunc(const struct bpf_call_arg_meta *meta)
+{
+	return is_kfunc_call(meta, special_kfunc_list[KF_bpf_iter_css_proc_new]);
+}
+
 static bool is_bpf_obj_new_kfunc(u32 func_id)
 {
 	return func_id == special_kfunc_list[KF_bpf_obj_new] ||
@@ -14884,19 +14895,38 @@ static int process_kf_arg_ptr_to_rbtree_node(struct bpf_verifier_env *env,
  * Any sleepable progs are also safe since bpf_check_attach_target() enforce
  * them can only be attached to some specific hook points.
  */
-static bool check_css_task_iter_allowlist(struct bpf_verifier_env *env)
+static int check_css_task_iter_allowlist(struct bpf_verifier_env *env,
+					 struct bpf_call_arg_meta *meta)
 {
 	enum bpf_prog_type prog_type = resolve_prog_type(env->prog);
+	bool is_task = is_bpf_iter_css_task_new_kfunc(meta);
+	int err;
+
+	/* bpf_for_each() ignores a failing constructor, deny the flags here */
+	if (is_task) {
+		if (!tnum_equals_const(cur_regs(env)[BPF_REG_3].var_off, 0)) {
+			verbose(env, "css_task_iter no longer supports CSS_TASK_ITER_PROCS and CSS_TASK_ITER_THREADED, use css_proc_iter\n");
+			return -EINVAL;
+		}
+		/* the check relied on the value, keep pruning from losing it */
+		err = mark_chain_precision(env, BPF_REG_3);
+		if (err)
+			return err;
+	}
 
 	switch (prog_type) {
 	case BPF_PROG_TYPE_LSM:
-		return true;
+		return 0;
 	case BPF_PROG_TYPE_TRACING:
 		if (env->prog->expected_attach_type == BPF_TRACE_ITER)
-			return true;
+			return 0;
 		fallthrough;
 	default:
-		return in_sleepable(env);
+		if (in_sleepable(env))
+			return 0;
+		verbose(env, "%s is only allowed in bpf_lsm, bpf_iter and sleepable progs\n",
+			is_task ? "css_task_iter" : "css_proc_iter");
+		return -EINVAL;
 	}
 }
 
diff --git a/tools/testing/selftests/bpf/bpf_experimental.h b/tools/testing/selftests/bpf/bpf_experimental.h
index 2893bf06ff25..3f3536053ca9 100644
--- a/tools/testing/selftests/bpf/bpf_experimental.h
+++ b/tools/testing/selftests/bpf/bpf_experimental.h
@@ -336,6 +336,13 @@ extern int bpf_iter_css_task_new(struct bpf_iter_css_task *it,
 extern struct task_struct *bpf_iter_css_task_next(struct bpf_iter_css_task *it) __weak __ksym;
 extern void bpf_iter_css_task_destroy(struct bpf_iter_css_task *it) __weak __ksym;
 
+struct bpf_iter_css_proc;
+extern int bpf_iter_css_proc_new(struct bpf_iter_css_proc *it,
+		struct cgroup_subsys_state *css, unsigned int flags) __weak __ksym;
+extern struct signal_struct *
+bpf_iter_css_proc_next(struct bpf_iter_css_proc *it) __weak __ksym;
+extern void bpf_iter_css_proc_destroy(struct bpf_iter_css_proc *it) __weak __ksym;
+
 struct bpf_iter_task;
 extern int bpf_iter_task_new(struct bpf_iter_task *it,
 		struct task_struct *task, unsigned int flags) __weak __ksym;
diff --git a/tools/testing/selftests/bpf/progs/iters_css_task.c b/tools/testing/selftests/bpf/progs/iters_css_task.c
index 9ac758649cb8..625304658842 100644
--- a/tools/testing/selftests/bpf/progs/iters_css_task.c
+++ b/tools/testing/selftests/bpf/progs/iters_css_task.c
@@ -13,18 +13,38 @@ char _license[] SEC("license") = "GPL";
 struct cgroup *bpf_cgroup_acquire(struct cgroup *p) __ksym;
 struct cgroup *bpf_cgroup_from_id(u64 cgid) __ksym;
 void bpf_cgroup_release(struct cgroup *p) __ksym;
+struct task_struct *bpf_task_from_signal(struct signal_struct *sig) __ksym;
+void bpf_task_release(struct task_struct *p) __ksym;
 
 pid_t target_pid;
 int css_task_cnt;
 u64 cg_id;
 
+/* count the processes in @css whose leader is target_pid */
+static int count_target_procs(struct cgroup_subsys_state *css)
+{
+	struct signal_struct *sig;
+	struct task_struct *task;
+	int cnt = 0;
+
+	bpf_for_each(css_proc, sig, css, 0) {
+		task = bpf_task_from_signal(sig);
+		if (!task)
+			continue;
+		if (task->pid == target_pid)
+			cnt++;
+		bpf_task_release(task);
+	}
+
+	return cnt;
+}
+
 SEC("lsm/file_mprotect")
 int BPF_PROG(iter_css_task_for_each, struct vm_area_struct *vma,
 	    unsigned long reqprot, unsigned long prot, int ret)
 {
 	struct task_struct *cur_task = bpf_get_current_task_btf();
 	struct cgroup_subsys_state *css;
-	struct task_struct *task;
 	struct cgroup *cgrp;
 
 	if (cur_task->pid != target_pid)
@@ -36,11 +56,7 @@ int BPF_PROG(iter_css_task_for_each, struct vm_area_struct *vma,
 		return -EPERM;
 
 	css = &cgrp->self;
-	css_task_cnt = 0;
-
-	bpf_for_each(css_task, task, css, CSS_TASK_ITER_PROCS)
-		if (task->pid == target_pid)
-			css_task_cnt++;
+	css_task_cnt = count_target_procs(css);
 
 	bpf_cgroup_release(cgrp);
 
@@ -58,7 +74,6 @@ int cgroup_id_printer(struct bpf_iter__cgroup *ctx)
 	struct seq_file *seq = ctx->meta->seq;
 	struct cgroup *cgrp = ctx->cgroup;
 	struct cgroup_subsys_state *css;
-	struct task_struct *task;
 
 	/* epilogue */
 	if (cgrp == NULL) {
@@ -73,11 +88,7 @@ int cgroup_id_printer(struct bpf_iter__cgroup *ctx)
 	BPF_SEQ_PRINTF(seq, "%8llu\n", cgroup_id(cgrp));
 
 	css = &cgrp->self;
-	css_task_cnt = 0;
-	bpf_for_each(css_task, task, css, CSS_TASK_ITER_PROCS) {
-		if (task->pid == target_pid)
-			css_task_cnt++;
-	}
+	css_task_cnt = count_target_procs(css);
 
 	return 0;
 }
@@ -88,13 +99,17 @@ int BPF_PROG(iter_css_task_for_each_sleep)
 	u64 cgrp_id = bpf_get_current_cgroup_id();
 	struct cgroup *cgrp = bpf_cgroup_from_id(cgrp_id);
 	struct cgroup_subsys_state *css;
+	struct signal_struct *sig;
 	struct task_struct *task;
 
 	if (cgrp == NULL)
 		return 0;
 	css = &cgrp->self;
 
-	bpf_for_each(css_task, task, css, CSS_TASK_ITER_PROCS) {
+	bpf_for_each(css_task, task, css, 0) {
+
+	}
+	bpf_for_each(css_proc, sig, css, 0) {
 
 	}
 	bpf_cgroup_release(cgrp);
diff --git a/tools/testing/selftests/bpf/progs/iters_task_failure.c b/tools/testing/selftests/bpf/progs/iters_task_failure.c
index 566a1d3dffea..bdbea5e91cd3 100644
--- a/tools/testing/selftests/bpf/progs/iters_task_failure.c
+++ b/tools/testing/selftests/bpf/progs/iters_task_failure.c
@@ -143,7 +143,27 @@ int BPF_PROG(iter_css_task_for_each)
 		return 0;
 	css = &cgrp->self;
 
-	bpf_for_each(css_task, task, css, CSS_TASK_ITER_PROCS) {
+	bpf_for_each(css_task, task, css, 0) {
+
+	}
+	bpf_cgroup_release(cgrp);
+	return 0;
+}
+
+SEC("?fentry/" SYS_PREFIX "sys_getpgid")
+__failure __msg("css_proc_iter is only allowed in bpf_lsm, bpf_iter and sleepable progs")
+int BPF_PROG(iter_css_proc_for_each)
+{
+	u64 cg_id = bpf_get_current_cgroup_id();
+	struct cgroup *cgrp = bpf_cgroup_from_id(cg_id);
+	struct cgroup_subsys_state *css;
+	struct signal_struct *sig;
+
+	if (cgrp == NULL)
+		return 0;
+	css = &cgrp->self;
+
+	bpf_for_each(css_proc, sig, css, 0) {
 
 	}
 	bpf_cgroup_release(cgrp);
-- 
2.56.1


