Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 444AF606A33C
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 20:55:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ATBu/yjx
Received: by kanga.kvack.org (Postfix)
	id E06B76B05BE; Tue, 15 Dec 2026 15:53:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DDD776B05C1; Tue, 15 Dec 2026 15:53:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C583D6B05C2; Tue, 15 Dec 2026 15:53:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 65D606B05BE
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 15:53:59 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id D92CFA089C
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 20:53:57 +0000 (UTC)
X-FDA: 85547419314.17.44DBE20
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id 2491D20011
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 20:53:55 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="ATBu/yjx";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of tj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797368036;
	b=5aGzUuPYVzzj6RE8nckbrjJRK7uh5ROSRREiSrLiQpyQBJYETrabgO3ZyJ9Qds0+V/yp4u
	qs7GuyACZt7daA8I97+ZplwFpKGn1batqWp1fpes3V39C92GwBhay1Z39TAlP7lvqADCRv
	mxpOSrnQcIPMe0rFaRXrqLy7mX41km8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797368036;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=j4VDNe3nUYiA0N3puqCX8zTRNe3GYoj10EyKC/9bcjk=;
	b=KQnKO6U3XybCt4UPHRYZA//CUiYF5VpPMgOVaUZDwlj2A5oXKuiQs7ZNx6CpLgMvg8yo2Z
	TMqhy0wP4OeG8SCi4xM9zAShSMWdEG2VmqcAmRaukLBKu9en+scRfVo57Tn+XYe2hRHKjG
	rnBmoRR0uPWEpvThpH9/KAFywwPKlzw=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="ATBu/yjx";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of tj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6D70540719;
	Tue, 15 Dec 2026 20:53:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29E0B1F0156A;
	Tue, 15 Dec 2026 20:53:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797368035;
	bh=j4VDNe3nUYiA0N3puqCX8zTRNe3GYoj10EyKC/9bcjk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ATBu/yjxgmL917y3adBl4/Wfp86IP6fm4jhBSF+lNKf1N6Z/u1ZLbD9T5biyrpQoR
	 qIWkLJZR4W9XUbYfDjDZwLkctmBfvoXR8u8stwuaiZ6QngjzJO8Llzy8wtGbZsggPX
	 8QJXIT0XgmQOIxeYL+UQX4QYHLEZpf2x9c2aH9gbhODRgsAEP6006asTQPKvZXe9Bm
	 /ynhs21CHst8WtohnNV0AIcXPHSljVt2cpEsWWoseaszdzsD8D97shSxu2Fcd6fTbx
	 6o1hNIHEu5iPsXpyTXQYHP3nxyp9w3/YZvun0D/pIxPZB2DOwsSYMJpkTyz5HM3GnT
	 nCbljMU236lqg==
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
	Zhan Xusheng <zhanxusheng1024@gmail.com>,
	Tejun Heo <tj@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Chuyi Zhou <zhouchuyi@bytedance.com>
Subject: [PATCH 12/13] bpf: Add the css_proc iterator and drop CSS_TASK_ITER_PROCS from css_task
Date: Tue, 15 Dec 2026 10:53:41 -1000
Message-ID: <20261215205342.1042564-13-tj@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215205342.1042564-1-tj@kernel.org>
References: <20261215205342.1042564-1-tj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: p1o6wgq4m1984m4wdned55nin1w79qwf
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 2491D20011
X-HE-Tag: 1797368035-59803
X-HE-Meta: U2FsdGVkX1+4T3sG1t/2mAdme0PyyC5MB4ET/HDQoIqE3bZbcz/sCwmmegiHm0Av9Z9Nerc8Gz1sRaUIDS9F/qnkRhAx5T0wA4d76542OrwpEMB2YTu7c8xZsTg0z1s4BOBNCcziVyFAd7XglLz+3flsXG+y/xZ32k9iYqZ7JrYVm/XBp/amdS1sCce7aPySRKHqCOL1BQ504bKMZUNrH201goR+Kn1hw98n0eJnqbpjk6Ciwf7qVlQVZW1DM4uhGa8qbBmXk5M+BSKn/m1tgq869SinMrGZCdJZqLCs7qZd+X2AxP6dGSV8aHnahkTkruSuIEujWYixnPS9bu57gshxIDvVmPPAvisfADAHnFFJEdrk2lMZoWQlYr/QSJJ+bT9OK8SZM1To/8t7n/peGyjWt+4Gqwh7KjERm/nYt268jtQv3EuP4221Q66v9+/j+Fn+azlzpcmX4EcJ1qgRFbpdQLkoiUF/XQSuTijW4vrGp4ZO2dBZ1zeF8owaLBJX0taibdL2cZ12gvjdujr44MlY/+cZzBljZYdl44dADDPhS8cdTVECdKtGKZ62nGIbREPRU/Y2Ehk7EaV3kStaZzb6XqtMKLAMy6QWAbRDoZxByX041G3V8Et2/lyO3lyibddfOcuC1QBgOzd8ycVVAFX4vhjfGrFR8FXelELQ7ksKyCV4zl3/kQDH2nDkSm4xiUoHN5woCyyi526Bba0PM6euWJW0Dr/U9MxH1qiVJalTxvs/7MloOmjpICZKcSq2nOnvvdQlWMu3tQABQNZA71CoiSSRTGsNbQJwt+qEpcIZSPKAHSv8V7YwIxgH9Qz5/4eyQ08sN5O8rqvccFZb4bZ3L7As/Hj25MN25BlFk0RsFUe14CToumQG56jDnCfw+8/A4RKYJ7LVbg8YaCNJKoerQ0+4HZ2mcTOc+rVPxT0FpksLTxv+B0cYa/qC9kDqtlW4jar3dZIu0vZRMMe
 saHO0EK/
 24dtxF+WdZONntGgCceN+bSv+rYiPBTsF16bm9DUSXMNk2Dw/AJUQUkFpVVY9JKIYX3kndYYqKqQO2+1n8OtpPSLWQ422+1xw677lBcMI/auJfEAruuKIDtx/XySrFXsZkS2p0bEC8RQ60/h6vz1eP4NQN3edC8JV/a+d5+A8d1L9LoW/+co2ti7F0vp2ag85vL/5QOM3Ouk65J5SYsQKzSssBufrHXVd8UmpGg0Wg3EejXOCIJ5goEv+9RUAM/7pSrXQQayA1GGpquV7OkMGROrBV1OEGzjUXsKhT6WDUACrNVAzlkcGXRK9CVbKqvaD+XhlFKcHxuUAaaB3arsQ4/vwgygwuYPGBVD8cVStcSog7/z1AFgh/QsupvZmpmnNQYW0lwxDR0/7wUui4VRN/UOVgZp3NWokDEM8ndrxDlZYIpfcMOxmUPmklQWDHd12QPSxkRMqKdDGxtYlbwTdXGf2fVkPrO2O7A+PMltWRXj47HPJBqkaybiLPPR7Gw+cV3IcKhE6Nx7IiNHaH9uiV3x5STU8vD+8k9/FefxLxT/zF/nd9BcznOh3O0g6u/SzmSoJ7mmzOEsu43Q1XIi92/GkKUIUxpX4JyUVyrcchuLS9s3xr4rTjH5lwpjXj5XwuTDIvETd8lXvoedGjVBWqAl4EHW/kCwA9+uH2dYQFD1IkboLsDm0MIT32pJeJL6lBk3asg6Xge36y+QQFEChwxp3Og==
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
Tested-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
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


