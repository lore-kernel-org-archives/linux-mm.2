Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CD4FA606A690
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 21:47:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EgzvN+iv
Received: by kanga.kvack.org (Postfix)
	id D11A96B05D6; Mon,  7 Dec 2026 16:47:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CE9586B05D7; Mon,  7 Dec 2026 16:47:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C25A46B05D8; Mon,  7 Dec 2026 16:47:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 955306B05D6
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 16:47:12 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 010C81C45CB
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:47:11 +0000 (UTC)
X-FDA: 85518523104.09.1262A3A
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf11.hostedemail.com (Postfix) with ESMTP id DEEEC40008
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:47:09 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EgzvN+iv;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of mason@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=mason@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796680030;
	b=g4wRCKxh7Mi4fyAzPb0hu3a3BDsNl+hPrlB1fXDk1KV+emkTzlHtOaXnglOzzS3pdTQk98
	dUh+45qFk7IYpq8UjQuKtXSOSx3cnvh50PfaI3hxl0EDV5i+9OnfeIvjCCt4sDm3fbS4bP
	kvX2VeO3IRBhNfLlxZMJU4P0nnco5/o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796680030;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XKfdvnwSGo2JP5K6cDzGMmy4rcmpkWB5XEQ3CccJXHw=;
	b=6tx4lzP6wXlBcxFTiY3j4FZaJcvLRruvwJPDpJfl4bY3QIxgNwad8KO68Io2It3qFeHPc7
	ACQpUsqGbOdX8dTBLjcShQBWDuvF4jzRBIp88zs4fts+RDOWMzStAqXjfGJlmHZahH9Zlm
	MbDTPcfMJbA8pMmVvtoROT/838/BXuk=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EgzvN+iv;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of mason@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=mason@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 80F2060CA9;
	Mon,  7 Dec 2026 21:47:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D174D1F0093B;
	Mon,  7 Dec 2026 21:47:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796680029;
	bh=XKfdvnwSGo2JP5K6cDzGMmy4rcmpkWB5XEQ3CccJXHw=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=EgzvN+ivUReXuLW+WU/rRvAxwqE9lkn7wT+pbWMkXm1KTgTIOlqafnQ5Jze6PLjkY
	 RYP8PJx/ojz4WI7y93cHm7sfv4I1x3Vmcxk4x7eNT97hu+BZFAH/9ZNuLeN8kexv1D
	 Y5m+as+8st4KSP/HMwOz7AD6KSmmP/rxYDrd06cBtQKQU890akWL0XdOTQew59YPP9
	 3VbDXmvQNPgVU2zyLxWuddrgu4bcTkkRjn21wpPlMkzUeCbWKu4NHnxeUAQ656C/NY
	 9QQFGzUqBcfQv4QGrbmwgYlTdy68e2RlDYhq81e2Q8WAEnBC1LszlyPpR4tWvS/ETu
	 4Mc/YyqngxAOA==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 68D04780043;
	Mon,  7 Dec 2026 16:47:08 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Mon, 07 Dec 2026 16:47:08 -0500
X-ME-Sender: <xms:XCkXa5PNGZNr8OPS6ABXym6L0Gea87LgssRItwf_4-Zgh5sVSsemzA>
    <xme:XCkXa2xtwanF5C5gHHlAdJZ2u7qBEPY_Myx2Qit9KqONygTxq40wbsnWTWAd5PJ1W
    Tq8tbeGI4XU19XGOU_JV5y8fWCUs8BX9s4iwCDZ3pRHGzgmf4b0NOU>
X-ME-Proxy-Cause: dmFkZTGgIY9nDAcDRexlE0RPwe0OnOMwrdtsXrDmQcdgO/kEzOOIUfkk1iOZW13/ly/7gP
    +gRMlpnkRglTnBzz7wBnHc6M7FBYCZNaz++ritpB8AYCOCAu9XOY0SOSwvN0CQX7V/iS+s
    Uj5QdevZEzawtX2Dw6M+igp+xJRYZA/L0m++i+CFC0KgHvxCNtsTzTV62HpMBHOimopcY6
    ujZLebKlJGXzXAhVbsJluy+N5EAVNjQ0qVk+T6VNLZbb2QGEMDYms0JzsYppT7u345krDh
    PNaicNrmoeNI14Hq4KwjjGXTXxHk9RZroVufzLPBWqKIMmeZBqm6YgZliQugYQA1o8YGJM
    UHWC8eITx5EOWd3dnMGVnhm7DPsxDs30xEfaoEjl9oeJcBObGYxgcUT38ZGFDxnQ8UuUm2
    asJ7cLuU6Cn6Kfl8SrYAUMqIUiV1onHolJPrVbpvkBYvWWU9TzPcducV+5ErrvXoe5Km/C
    FhxzbL1mDSoWfLueKYitOvlhDPWlQJ2SkUF0DR9gHyMFO95v1yM0nZXHAZ0L/DEMUe2UJQ
    pvsBFF2XRTOw5HSkipPdOPe/IfbQjR88/LkLtDUOH7lD0BtZxoRI+mYl3UJ6t8YvbfBagv
    aucWH6gdktWw1bA1cEV0HdwOc3IoaOXqdYzOzIGoj7cSRsaFMCCnKp/uTR+Q
X-ME-Proxy: <xmx:XCkXa_aniemxz9hgS0ofeNpP5FA0XfGRXot4_QUQmou25V-tMpiNBw>
    <xmx:XCkXa_KQvogLmieVIVnRRii9ELXeUVZsAWL5RNL2ZrfytnK_qNLSCQ>
    <xmx:XCkXa61SOhgs228hhqnoPvnTDc9uZHeFJk_CPSR3dYcD1cFB6b9khg>
    <xmx:XCkXa9g3Nzq4v3TYyajCsnMvNNn-5zTj_7XTdZvJaUvX8omJdBw1Rw>
    <xmx:XCkXa5wZoQsVnrOCp3dccfbFX9NsE25CXdEMYKQXSorZe5FT_1hCt_Aj>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 37B06F60088; Mon,  7 Dec 2026 16:47:08 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AIz4UmlSrrao
Date: Mon, 07 Dec 2026 16:46:47 -0500
From: "Chris Mason" <mason@kernel.org>
To: brauner@kernel.org, oleg@redhat.com, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: "Felix Kuehling" <Felix.Kuehling@amd.com>, amd-gfx@lists.freedesktop.org,
 akpm@linux-foundation.org, peterz@infradead.org, mingo@redhat.com,
 kees@kernel.org, tj@kernel.org, bsingharora@gmail.com, eddyz87@gmail.com,
 memxor@gmail.com, yonghong.song@linux.dev, martin.lau@linux.dev,
 song@kernel.org, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, jason.wessel@windriver.com, danielt@kernel.org,
 dianders@chromium.org, kgdb-bugreport@lists.sourceforge.net,
 sched-ext@lists.linux.dev, linux-mm@kvack.org, mason@kernel.org
Message-Id: <20261207195925.14861-8-mason@kernel.org>
In-Reply-To: <20261207195925.14861-1-mason@kernel.org>
References: <20261207195925.14861-1-mason@kernel.org>
Subject: [PATCH v3 7/7] selftests/bpf: test untrusted task pointers
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: wd9gy4pynxbt6r3g866qdi7bha1qzd1w
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: DEEEC40008
X-HE-Tag: 1796680029-806196
X-HE-Meta: U2FsdGVkX1/qdf891Bs+jGZIm77AHNbE/Qe2OH3jK0GmhxPp29xAWUu2I6aJLdavqK5n4Z51j1eIQi9UBGoYGxY4pCyVOK57FL8E/04y3SXSYd6VXTsvZUP+a/3GLIKtOX+Vh13QUv1xDlvkMtwZ+550x6ngU0JPUVqDwJffh5w+XKoSinVvCVdayv2Oi1RnGx+CuDs3zhqlNjn9tB3qVnIkft2aE7IT/YkX22dbgYzs6tQQ49YAlvCM8DSOcvEZ0xnT39WGIAQJEGlWtZgWHNpbLi5yWpXXhu/l5/VzH4GWs4HOwjNee4HJpeukrjPO8pWTPLsvdQxjL0XaYSomgu6NZRYtYLpGv490Q1zCiimxQ18PUVS+s5mnlpbS7s1zq82Xpy7NsXSNytcasyU16BDGI66FD6MkY5KNlsx+BKjftGfGuybYAB2qPn8eW19QLBrO58kI21Szcd2A4XGvqi1/H+69KILIHYF42mEYDhOh5OhH0RcS/WRj979rAiXtP9V63+nfYI4gl6k1wNy0b3XIZxP9UeeaUEqYLgSbnKffVrgNoHiMgU4jRDZ9ftXCKtPIPFV5cy/87Ok1UYqocKtHxWxdWuFCVj8fWCAG4BJgu+cT6C3dlAZDJzMtD2EFlkNjYKjRuqV1WtGvCza8QgFFjBPOFXBNnGdQRnWdsS4D4QYhSiZN9wFnXuvz1jN4EXw+OBcj4VS4M+OS0qETxnzH8XOpB06IN31NP/3hRM1XtiRJNr5JcO+2Ptzuk7ba1pBwR2t3sLYwfUvJMvBkMMNbel4NEvOgX5bpbw1GjZvHjp0TSQchuUFO2Q+lfFwH2AWXtFYuRU7Vhay4mr0byvHgJvQLntkl40AF037I04GTPKqRsxImBBgTYfqXj/D+IUEY44+cbc31OZQokImE6OZv+Ew1hTqCcMQEfU831Rmg8j94lAmfaRYKgg6LK8zlWoTzf4YfVWK4dAH3i+f
 9RPO+thY
 jvNG1kUsBhTwEPby9TejGfptYtY3h8ROEP/Zrd0c48H0+/pmEEMGSOvMICQoC0C/dM3HAXYZvtODOMLpudpXLTWykfgeMz7OG6Bfy3NgmntkRsgIAVWnuoif1B7gMsaP23e5ymfAMqRyeSuTjyOfg/WEJHOAqCxsBaV5hQmduo3GNTB5A33l7991PzfybvtLlN4L4ssfRh14xfyjISwsijSIp4l8ttf+kH/cbGpgWLqJMdCIi4xR60nJW1TXKDrILdswI65HfanZXHXesMNGJBM7o91+1MCHYn/HQf+Ym7epnTbG4KQ0N6IQymsTIqGKVJggVhpb8iXZyk4N4Dp8Ga5WYMsO/LETvUt0Z3sp+ciUhwm7wz3/RoD1sfeC6r2sg4BRn5BQy/ukGjiHWdGSjHJY7B3VJoA8gKeQQo6QXstZSEbw74re/quYXKQXlnjQfce4yeusp2286dO/AQuc9m777g6+PGNQ3I6bVdcbmZ2imWMM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Check that the verifier rejects programs that pass a task's real_parent,
parent or group_leader to a helper or kfunc. Also check that programs
can look these tasks up with bpf_task_from_pid_rcu() instead.

Signed-off-by: Chris Mason <mason@kernel.org>
---
 .../selftests/bpf/prog_tests/task_kfunc.c     |  1 +
 .../selftests/bpf/progs/task_kfunc_failure.c  | 49 +++++++++++++++++++
 .../selftests/bpf/progs/task_kfunc_success.c  | 22 +++++++++
 .../bpf/progs/verifier_kfunc_prog_types.c     | 12 +++++
 4 files changed, 84 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/task_kfunc.c b/tools/testing/selftests/bpf/prog_tests/task_kfunc.c
index b75fac0207530..9dd4985e1bc86 100644
--- a/tools/testing/selftests/bpf/prog_tests/task_kfunc.c
+++ b/tools/testing/selftests/bpf/prog_tests/task_kfunc.c
@@ -176,6 +176,7 @@ static const char * const success_tests[] = {
 	"test_task_from_pid_current",
 	"test_task_from_pid_invalid",
 	"test_task_from_pid_rcu",
+	"test_task_from_pid_rcu_ancestors",
 	"task_kfunc_acquire_after_spin_unlock_non_sleepable",
 	"task_kfunc_acquire_after_spin_unlock_explicit_rcu",
 	"task_kfunc_acquire_after_spin_unlock_preempt_disabled",
diff --git a/tools/testing/selftests/bpf/progs/task_kfunc_failure.c b/tools/testing/selftests/bpf/progs/task_kfunc_failure.c
index 12c8ac6099cae..a825500e00a4c 100644
--- a/tools/testing/selftests/bpf/progs/task_kfunc_failure.c
+++ b/tools/testing/selftests/bpf/progs/task_kfunc_failure.c
@@ -316,6 +316,55 @@ int BPF_PROG(task_kfunc_from_lsm_task_free, struct task_struct *task)
 	return 0;
 }
 
+SEC("tp_btf/task_newtask")
+__failure __msg("R1 type=untrusted_ptr_ expected=ptr_, trusted_ptr_, rcu_ptr_")
+int BPF_PROG(task_untrusted_real_parent, struct task_struct *task, u64 clone_flags)
+{
+	/* Once a task has been released, its parent can be freed. */
+	bpf_task_pt_regs(task->real_parent);
+	return 0;
+}
+
+SEC("tp_btf/task_newtask")
+__failure __msg("R1 type=untrusted_ptr_ expected=ptr_, trusted_ptr_, rcu_ptr_")
+int BPF_PROG(task_untrusted_parent, struct task_struct *task, u64 clone_flags)
+{
+	bpf_task_pt_regs(task->parent);
+	return 0;
+}
+
+SEC("tp_btf/task_newtask")
+__failure __msg("R1 type=untrusted_ptr_ expected=ptr_, trusted_ptr_, rcu_ptr_")
+int BPF_PROG(task_untrusted_group_leader, struct task_struct *task, u64 clone_flags)
+{
+	bpf_task_pt_regs(task->group_leader);
+	return 0;
+}
+
+SEC("fentry/__set_task_comm")
+__failure __msg("R1 type=untrusted_ptr_ expected=ptr_, trusted_ptr_, rcu_ptr_")
+int BPF_PROG(task_untrusted_group_leader_legacy, struct task_struct *task, const char *buf,
+	     bool exec)
+{
+	/* The task is a legacy ptr_to_btf_id, but its leader isn't. */
+	bpf_task_pt_regs(task->group_leader);
+	return 0;
+}
+
+SEC("tp_btf/task_newtask")
+__failure __msg("R1 must be a rcu pointer")
+int BPF_PROG(task_kfunc_acquire_group_leader, struct task_struct *task, u64 clone_flags)
+{
+	struct task_struct *acquired;
+
+	/* Can't invoke bpf_task_acquire() on group_leader, which is untrusted. */
+	acquired = bpf_task_acquire(task->group_leader);
+	if (acquired)
+		bpf_task_release(acquired);
+
+	return 0;
+}
+
 SEC("tp_btf/task_newtask")
 __failure __msg("access beyond the end of member comm")
 int BPF_PROG(task_access_comm1, struct task_struct *task, u64 clone_flags)
diff --git a/tools/testing/selftests/bpf/progs/task_kfunc_success.c b/tools/testing/selftests/bpf/progs/task_kfunc_success.c
index 3ba739f308377..a1216d1b83c68 100644
--- a/tools/testing/selftests/bpf/progs/task_kfunc_success.c
+++ b/tools/testing/selftests/bpf/progs/task_kfunc_success.c
@@ -374,6 +374,28 @@ int BPF_PROG(test_task_from_pid_rcu, struct task_struct *task, u64 clone_flags)
 	return 0;
 }
 
+SEC("tp_btf/task_newtask")
+int BPF_PROG(test_task_from_pid_rcu_ancestors, struct task_struct *task, u64 clone_flags)
+{
+	struct task_struct *ancestor, *t = task;
+
+	if (!is_test_kfunc_task())
+		return 0;
+
+	err = 1;
+	bpf_repeat(100) {
+		if (!t->pid)
+			break;
+		/* If this process is gone, its parent may still be there. */
+		ancestor = bpf_task_from_pid_rcu(t->tgid);
+		if (ancestor && ancestor->pid == pid)
+			err = 0;
+		t = t->real_parent;
+	}
+
+	return 0;
+}
+
 SEC("fentry/" SYS_PREFIX "sys_getpgid")
 int BPF_PROG(task_kfunc_acquire_after_spin_unlock_non_sleepable)
 {
diff --git a/tools/testing/selftests/bpf/progs/verifier_kfunc_prog_types.c b/tools/testing/selftests/bpf/progs/verifier_kfunc_prog_types.c
index 1fce7a7e8d030..397b391d43136 100644
--- a/tools/testing/selftests/bpf/progs/verifier_kfunc_prog_types.c
+++ b/tools/testing/selftests/bpf/progs/verifier_kfunc_prog_types.c
@@ -63,6 +63,18 @@ int BPF_PROG(task_kfunc_perf_event)
 	return 0;
 }
 
+SEC("kprobe")
+__success
+int BPF_PROG(task_kfunc_kprobe)
+{
+	struct task_struct *leader;
+
+	leader = bpf_task_from_pid_rcu(bpf_get_current_task_btf()->tgid);
+	if (leader)
+		bpf_task_pt_regs(leader);
+	return 0;
+}
+
 /*****************
  * cgroup kfuncs *
  *****************/

