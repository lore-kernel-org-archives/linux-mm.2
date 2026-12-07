Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A28A2606A31C
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 21:47:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EmO6q9Ir
Received: by kanga.kvack.org (Postfix)
	id 71E8F6B05B5; Mon,  7 Dec 2026 16:47:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6F3D96B05D9; Mon,  7 Dec 2026 16:47:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5E5826B05DA; Mon,  7 Dec 2026 16:47:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 322B66B05B5
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 16:47:24 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id A57F2405E2
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:47:23 +0000 (UTC)
X-FDA: 85518523566.14.1B1A2E2
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id 874A82000C
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:47:21 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EmO6q9Ir;
	spf=pass (imf31.hostedemail.com: domain of mason@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=mason@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796680041;
	b=f2RSGymeHuqx6GKuFPdZkOWSuK2fHHqpWN1nhDgB4WOGdJ5XEx3Ki5eEeqgnBbETu0hYOX
	a4FGM1rGGxiIWljCSdFaLJuQF2nDUmJxzTmxS0CQjFxwzwVTEPyBqeRtvzCchgkEBJ8amf
	WDrXXixOdih416vDWy6jBP5Au7enUU4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796680041;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Peb6lGp9gfQxt4QlQqymIddK9p8R2Ws4F1XL5hPegsk=;
	b=0fe+StK75Ln/bi95pbUE0VWIj+U0mv2opT1bi78OCMR0QE6eVO+sizq64v5ibWVx0rVG0m
	T8ryHHrdvscWA+zSjJP5POFlRPjVF1R9clvU2ytyaW83dZ0Ftd8AoJ3IPExv3L1B0a0pRh
	LERSXQfC7jETKDQCL4ZkhFu0ZIMS1ik=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EmO6q9Ir;
	spf=pass (imf31.hostedemail.com: domain of mason@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=mason@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D807444677;
	Mon,  7 Dec 2026 21:47:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D6E51F00A11;
	Mon,  7 Dec 2026 21:47:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796680040;
	bh=Peb6lGp9gfQxt4QlQqymIddK9p8R2Ws4F1XL5hPegsk=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=EmO6q9IrZtsZi+0ewRTHJWzJQ2P2VYxblNbZMzZLPE/ochRCekEcnC78+gOS9VNgK
	 Eqnl86ErjxfCQdZQtRC/Nky+HUQJ/pKuMYhamTKnBxTRt/NHpGJi7OpcR83q0W6eDr
	 Buk3UedhVRyIaJqG3SJMjQcq1Y0bU2ilEcPkuhVFBJoCcTZpRelEmL+K6QDgVLrBSw
	 57fu4gl8A/bHwxX4LjNM4EhPt/Gw+Gy5non7P+KC1SwsomriuVCj3D5bcHPhUqThry
	 qP5cff3lxvffdnPJJbR0GcHZlpQwZTtPQT/yoOuhHOvD/Z/7pss3b9nvJdymZ+Wa4E
	 3yxuiEUrfPPhw==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id E734E780043;
	Mon,  7 Dec 2026 16:47:19 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Mon, 07 Dec 2026 16:47:19 -0500
X-ME-Sender: <xms:ZykXa4da5hsjhTKH_1TTlE0pjxMGXJBREga3j_ixelJhbgb6NmUrwg>
    <xme:ZykXa1CpbDh1Ldp7lUd6EeBxRx0c6J6A2LO93u3T20T7k3ofL7_eiHKp8MWPr2Djx
    nQHE5JPP_zfV7Kx3Uttq7TVAkPh1MjqIiaG860UiTAA_bpHCjT5B00>
X-ME-Proxy-Cause: dmFkZTFIvAVLycLPWE37xVcinxZRX5/QWH+60Nc6xONrmEdasUZGiudEYwBndkMR13mVLN
    XVDKEJHTMMZ9ncocvKjZYnWTTsuPlFFRGkHZ2lGRKJv3M5czwAOtZ6RmiGZ1XTikJvjP3I
    JeCLvy1gVot9J5EfIbStiC04gTu5tgeafJWmxPhcEEPmQTTE0u1XNHknPB6hVNACE5bjLY
    P+xICQh3Z39BVqethSCsgF+Xdl0tuTm9g/Ugzja45KbPpBKyckGYIqHjg5ORbRaAoke7hu
    3ts4nKyQhbdmRtEPswZwvipES1sgAIjNGqI3bKPMIKIdScinxsZtCh5v41KtLqJtja4XTU
    M+Ih5gfU11MVoqVwN7jV/b6C4mxoz12OUL4a+zUzymjv3MPXH/5AnFQTf2RHvFU3bwPlUR
    NSh58nc0w4i0XBAUm+SmfjZ+S0Brn6TS/aSxUI9Kv8wSvdpm8IX0tQo670AJ1XqtfPGGH7
    amOfjTHQHkHlV7nBZfhWMGsjznjc/kqAQpeA9gSW3bLvJJuVHeKTH1mUomOoqrlvP5Bc/g
    7XfHKPjB0A6m2hk2TCQRNl6sEYbmHbaq2yh2AQrofWtghd6SX3Rtc6erQ0wXHgTK8wW5uV
    bLS40tuEiRgE+Jc6aZwiy5D6GARxu+OVxkZTW92+wcnm0UO1WIGf6yerEufw
X-ME-Proxy: <xmx:ZykXa-pwqgAi_Im1htor3vcm7A7--3wQoZxaZRBGDfzcM1SfOu9YtA>
    <xmx:ZykXa9ZYL6-0EuUyb3d7-bEJvVm8Qx7iinUqkImyh69Z94fTuQCo0g>
    <xmx:ZykXa8FGBshL-eB_73j3WL3Gh6j54j_b4UhFsaKhwZ9ENPaj_gKh5w>
    <xmx:ZykXa1wcyKu98fxfrVpXfsZt2v08INHx3-IM8KIyFMVHW393qwMYqQ>
    <xmx:ZykXa9D9ULWa73zplMExQa1pqHKhXHB47niUhMaN0_80cATk-mbRVA1H>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id B3087F60088; Mon,  7 Dec 2026 16:47:19 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AIz4UmlSrrao
Date: Mon, 07 Dec 2026 16:46:59 -0500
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
Message-Id: <20261207210718.14861-7-mason@kernel.org>
In-Reply-To: <20261207195925.14861-1-mason@kernel.org>
References: <20261207195925.14861-1-mason@kernel.org>
Subject: [PATCH v3 6/7] bpf: don't trust a task's parent and group leader
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 874A82000C
X-Rspam-User:
X-Stat-Signature: my548rerjm9pg3ufqeex4hwaupici5hj
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796680041-938661
X-HE-Meta: U2FsdGVkX1+wogIc64FF0LuRWINPxr/LgYDEF1HUgLWrtucbMxqbPUhwKQNaunThBx7kC8jv10juUtuufgRR2aWRcUF6I25ZegDPBrAlZE17sh0+DsTsF9KFw7etKHF0d0SKkxAjiOkSrM87V8yFHBkdZ6qA6n/Kfxi2/0GIXTT6WmYDeqU7NL6hR4c8y10Mqi4ccM+2HW42TwVr/nuDlRl3reEK+b+0RYvYoY9+74Bksa1xk8ApTvduaLHiNMk1jH4D3a6U2qMSSljj7zeizb+vwgnFkjXAmsCRWW3lQWUOHf28H+IZ2bnFKKYWEJykzo3e7MTFTOhDUPbQX5IYAWw5n+oRu/lFNH1hRes59NoR8T6DpZHYwnCr3bgwOeo7E1SZ6WvTeciFPNWM313p4VxNK1dm1mnZP4956ktjySKCZG4VbT5ImCut91XindRMWNPIMiv5lKNHUp5NVM2Uwr0rddTwVAe5JXrHA2S3BgAE6voKRv4j9AHMyigR1Vl9jom5l/vmpO30S3xh8vjYpMujSzKRpDmkceAJbUYC5ENL2OG7m0sNZ+G1EncHNyHn67q3uRPXVaqxqIYToxf5YNxOqsLMn2Hi8c8pI2AvM5mwOtbLvfUmxRgrPJRH5S1hwvTsfE6Wxea4rPdCWBTkVdJImXO3NSOwsJD0+tIz9+00v3v/hA5udlpV/CEeccT6y/lG8CPEDkYgCnAhygk/hgX/YotUVSLUQdjSUp+OiE3vKuM8mFY0KDZNX6z+8CiheIvol0w+XYedVMZBC4tRdZrSYRXQqldQMHkmxTEUJ+EdSA/f7JaLzqWaaU0A0lu19iQusp0phMmri5KS+VWWKTAmnCia1yqZyPBpXdMwqRRYFIrvM0m2LLfgMO8wv06Be+hJS9x1qztfnbclFd2ZO0Quu6cOYwzTxdbhE7TsmR2W3+xVFPliUTaEXr04hl6ykv5ZwGHQo5aSFuH0pbR
 TrsFCqII
 mfdiy/ihiq5U/NSzrHL8GknmuCoofyA+rs8xpQkgb7QSfxN1o7Hc4H0yviAQ7ZnYEtHwT/juk8vVW69cJL+a+ZUCfI+P/j7WmVC0hGmmFrIDwHZNcUrjj1bDj7zSZIsqwDg0fxJ8mBTMwCs7fckqWfUM0nEOSIolUXGNtD+RL3Pp2a4YpmUGeMDEO8+bvFuLAR71omXhj0m/YZChozy+wpmlnI0+frVYdTjoc63emW0q81e21zooSzDyJyy/EZcrqqz1LbM9XXSZXHO7PgY7vD6bEg14CU6FCxtKtGMJblPrEqTrqRNSEplZeHKTGROxBhIglt/YnWHntJoeF0gkHoVWjANiljc9UNIZ2byHovkNydNEEwGMVFGHQKDkFfi6FaFYIKRcPQqblxDoO67wBBT8XPGjmKci3mkHCncF7HEGWf35oSUdlhTMdi4aOlbDu27seRDP1IMBn5ZL3ODetPifseVZsgFjlahbdZJF7kZOFJYkKIoR9fCBmITQCKhRF9dF0VKWKgz6yIo4Yz/BHrTP2IaOkiLnbYu7D
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

BPF programs cause a use-after-free if they use the parent or group
leader of a task that has been reaped.

The verifier treats these pointers as valid in an RCU section, so
helpers and kfuncs accept them. But nobody updates them once the task
has been reaped, so they can point to tasks that were freed long ago.

The fix used here is to mark real_parent, parent and group_leader as
untrusted, so that programs can only read through them.

Programs that pass them, or a pointer read through them, to a task
helper or kfunc no longer load. They have to look the task up first. The
new bpf_task_from_pid_rcu() does that in all program types, and takes no
reference.

Fixes: fa28dcb82a38 ("bpf: Introduce helper bpf_get_task_stack()")
Signed-off-by: Chris Mason <mason@kernel.org>
---
 Documentation/bpf/kfuncs.rst                  |  7 +++-
 kernel/bpf/helpers.c                          | 28 +++++++++++++
 kernel/bpf/verifier.c                         | 26 ++++++++++--
 .../selftests/bpf/prog_tests/task_kfunc.c     |  2 +-
 .../selftests/bpf/progs/rcu_read_lock.c       | 42 +++++++++----------
 .../selftests/bpf/progs/task_kfunc_common.h   |  1 +
 .../selftests/bpf/progs/task_kfunc_success.c  | 19 ++++++---
 .../bpf/progs/verifier_global_ptr_args.c      |  7 +++-
 8 files changed, 97 insertions(+), 35 deletions(-)

diff --git a/Documentation/bpf/kfuncs.rst b/Documentation/bpf/kfuncs.rst
index 31389dd5c9f6d..a93ee23153140 100644
--- a/Documentation/bpf/kfuncs.rst
+++ b/Documentation/bpf/kfuncs.rst
@@ -94,8 +94,6 @@ or
 	BTF_TYPE_SAFE_RCU(struct task_struct) {
 		const cpumask_t *cpus_ptr;
 		struct css_set __rcu *cgroups;
-		struct task_struct __rcu *real_parent;
-		struct task_struct *group_leader;
 	};
 
 In other words, you must:
@@ -916,6 +914,11 @@ Here is an example of it being used:
 		return 0;
 	}
 
+bpf_task_from_pid_rcu() does the same without a reference:
+
+.. kernel-doc:: kernel/bpf/helpers.c
+   :identifiers: bpf_task_from_pid_rcu
+
 4.2 struct cgroup * kfuncs
 --------------------------
 
diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
index 0f4a709682406..542f62fbb25a7 100644
--- a/kernel/bpf/helpers.c
+++ b/kernel/bpf/helpers.c
@@ -3068,6 +3068,33 @@ __bpf_kfunc struct task_struct *bpf_task_from_pid(s32 pid)
 	return p;
 }
 
+/**
+ * bpf_task_from_pid_rcu - Find a struct task_struct from its pid by looking it
+ * up in the root pid namespace idr. This takes no reference, so the task is
+ * only valid until the end of the program's RCU read-side critical section.
+ * @pid: The pid of the task being looked up.
+ *
+ * Programs can only read through a task's real_parent, parent and group_leader.
+ * With this function, they can also pass these tasks to kfuncs and helpers. For
+ * example, this checks a task's process and all parents of it::
+ *
+ *	t = bpf_task_from_pid_rcu(task->tgid) ?: task;
+ *	bpf_repeat(100) {
+ *		if (!t->pid)
+ *			break;
+ *		p = bpf_task_from_pid_rcu(t->tgid);
+ *		if (p)
+ *			check(p);
+ *		t = t->real_parent;
+ *	}
+ */
+__bpf_kfunc struct task_struct *bpf_task_from_pid_rcu(s32 pid)
+{
+	/* For lockdep. The program is in an RCU section already. */
+	guard(rcu)();
+	return find_task_by_pid_ns(pid, &init_pid_ns);
+}
+
 /**
  * bpf_task_from_vpid - Find a struct task_struct from its vpid by looking it up
  * in the pid namespace of the current task. If a task is returned, it must
@@ -5289,6 +5316,7 @@ BTF_ID_FLAGS(func, bpf_call_rcu_tasks_trace, KF_IMPLICIT_ARGS)
 BTF_ID_FLAGS(func, bpf_dynptr_from_file)
 BTF_ID_FLAGS(func, bpf_dynptr_file_discard, KF_RELEASE)
 BTF_ID_FLAGS(func, bpf_timer_cancel_async)
+BTF_ID_FLAGS(func, bpf_task_from_pid_rcu, KF_RET_NULL | KF_RCU_PROTECTED)
 BTF_KFUNCS_END(common_btf_ids)
 
 static const struct btf_kfunc_id_set common_kfunc_set = {
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 85fec1f389277..050df2d26601f 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -6520,8 +6520,6 @@ void bpf_adjust_func_ptrs_after_remove(struct bpf_verifier_env *env, u32 off, u3
 BTF_TYPE_SAFE_RCU(struct task_struct) {
 	const cpumask_t *cpus_ptr;
 	struct css_set __rcu *cgroups;
-	struct task_struct __rcu *real_parent;
-	struct task_struct *group_leader;
 };
 
 BTF_TYPE_SAFE_RCU(struct cgroup) {
@@ -6613,6 +6611,13 @@ BTF_TYPE_SAFE_TRUSTED_OR_NULL(struct vm_area_struct) {
 	struct file *vm_file;
 };
 
+/* These can point to freed tasks, so programs can only read through them. */
+static const char * const untrusted_task_ptrs[] = {
+	"real_parent",
+	"parent",
+	"group_leader",
+};
+
 static bool type_is_rcu(struct bpf_verifier_env *env,
 			struct bpf_reg_state *reg,
 			const char *field_name, u32 btf_id)
@@ -6665,6 +6670,17 @@ static bool type_is_trusted_or_null(struct bpf_verifier_env *env,
 					  "__safe_trusted_or_null");
 }
 
+static bool is_untrusted_task_ptr(const struct btf *btf, const char *tname,
+				  const char *field_name, u32 btf_id)
+{
+	const struct btf_type *t = btf_type_by_id(btf, btf_id);
+
+	/* Compare names, as a module's BTF can have its own task_struct. */
+	return !strcmp(tname, "task_struct") &&
+	       !strcmp(btf_name_by_offset(btf, t->name_off), "task_struct") &&
+	       match_string(untrusted_task_ptrs, ARRAY_SIZE(untrusted_task_ptrs), field_name) >= 0;
+}
+
 /*
  * The member holds the kernel address of arena memory, which the rewritten
  * load turns into an arena pointer, see arena_member_fixup(). NULL needs no
@@ -6819,9 +6835,11 @@ static int check_ptr_to_btf_access(struct bpf_verifier_env *env,
 	if (ret != PTR_TO_BTF_ID) {
 		/* just mark; */
 
-	} else if (type_flag(reg->type) & PTR_UNTRUSTED) {
+	} else if (type_flag(reg->type) & PTR_UNTRUSTED ||
+		   is_untrusted_task_ptr(reg->btf, tname, field_name, btf_id)) {
 		/* If this is an untrusted pointer, all pointers formed by walking it
-		 * also inherit the untrusted flag.
+		 * also inherit the untrusted flag. Those in untrusted_task_ptrs always
+		 * get it.
 		 */
 		flag = PTR_UNTRUSTED;
 
diff --git a/tools/testing/selftests/bpf/prog_tests/task_kfunc.c b/tools/testing/selftests/bpf/prog_tests/task_kfunc.c
index 30d403028f984..b75fac0207530 100644
--- a/tools/testing/selftests/bpf/prog_tests/task_kfunc.c
+++ b/tools/testing/selftests/bpf/prog_tests/task_kfunc.c
@@ -175,7 +175,7 @@ static const char * const success_tests[] = {
 	"test_task_from_pid_arg",
 	"test_task_from_pid_current",
 	"test_task_from_pid_invalid",
-	"task_kfunc_acquire_trusted_walked",
+	"test_task_from_pid_rcu",
 	"task_kfunc_acquire_after_spin_unlock_non_sleepable",
 	"task_kfunc_acquire_after_spin_unlock_explicit_rcu",
 	"task_kfunc_acquire_after_spin_unlock_preempt_disabled",
diff --git a/tools/testing/selftests/bpf/progs/rcu_read_lock.c b/tools/testing/selftests/bpf/progs/rcu_read_lock.c
index cdb255addbc30..46a25b4f6b3c9 100644
--- a/tools/testing/selftests/bpf/progs/rcu_read_lock.c
+++ b/tools/testing/selftests/bpf/progs/rcu_read_lock.c
@@ -36,6 +36,8 @@ void bpf_rcu_read_lock(void) __ksym;
 void bpf_rcu_read_unlock(void) __ksym;
 struct task_struct *bpf_task_acquire(struct task_struct *p) __ksym;
 void bpf_task_release(struct task_struct *p) __ksym;
+struct task_struct *bpf_task_from_pid_rcu(s32 pid) __ksym;
+u32 bpf_cpumask_first(const struct cpumask *cpumask) __ksym;
 
 SEC("?fentry.s/" SYS_PREFIX "sys_getpgid")
 int get_cgroup_id(void *ctx)
@@ -71,7 +73,7 @@ int task_succ(void *ctx)
 
 	bpf_rcu_read_lock();
 	/* region including helper using rcu ptr real_parent */
-	real_parent = task->real_parent;
+	real_parent = bpf_task_from_pid_rcu(task->real_parent->tgid);
 	if (!real_parent)
 		goto out;
 	ptr = bpf_task_storage_get(&map_a, real_parent, &init_val,
@@ -90,12 +92,12 @@ out:
 SEC("?fentry.s/" SYS_PREFIX "sys_nanosleep")
 int no_lock(void *ctx)
 {
-	struct task_struct *task, *real_parent;
+	struct task_struct *task, *last_wakee;
 
 	/* old style ptr_to_btf_id is not allowed in sleepable */
 	task = bpf_get_current_task_btf();
-	real_parent = task->real_parent;
-	(void)bpf_task_storage_get(&map_a, real_parent, 0, 0);
+	last_wakee = task->last_wakee;
+	(void)bpf_task_storage_get(&map_a, last_wakee, 0, 0);
 	return 0;
 }
 
@@ -109,7 +111,7 @@ int two_regions(void *ctx)
 	bpf_rcu_read_lock();
 	bpf_rcu_read_unlock();
 	bpf_rcu_read_lock();
-	real_parent = task->real_parent;
+	real_parent = bpf_task_from_pid_rcu(task->real_parent->tgid);
 	if (!real_parent)
 		goto out;
 	(void)bpf_task_storage_get(&map_a, real_parent, 0, 0);
@@ -125,7 +127,7 @@ int non_sleepable_1(void *ctx)
 
 	task = bpf_get_current_task_btf();
 	bpf_rcu_read_lock();
-	real_parent = task->real_parent;
+	real_parent = bpf_task_from_pid_rcu(task->real_parent->tgid);
 	if (!real_parent)
 		goto out;
 	(void)bpf_task_storage_get(&map_a, real_parent, 0, 0);
@@ -144,7 +146,7 @@ int non_sleepable_2(void *ctx)
 	bpf_rcu_read_unlock();
 
 	bpf_rcu_read_lock();
-	real_parent = task->real_parent;
+	real_parent = bpf_task_from_pid_rcu(task->real_parent->tgid);
 	if (!real_parent)
 		goto out;
 	(void)bpf_task_storage_get(&map_a, real_parent, 0, 0);
@@ -160,12 +162,11 @@ int task_acquire(void *ctx)
 
 	task = bpf_get_current_task_btf();
 	bpf_rcu_read_lock();
-	real_parent = task->real_parent;
+	real_parent = bpf_task_from_pid_rcu(task->real_parent->tgid);
 	if (!real_parent)
 		goto out;
 
-	/* rcu_ptr->rcu_field */
-	gparent = real_parent->real_parent;
+	gparent = bpf_task_from_pid_rcu(real_parent->real_parent->tgid);
 	if (!gparent)
 		goto out;
 
@@ -215,7 +216,7 @@ int non_sleepable_rcu_mismatch(void *ctx)
 	task = bpf_get_current_task_btf();
 	/* non-sleepable: missing bpf_rcu_read_unlock() in one path */
 	bpf_rcu_read_lock();
-	real_parent = task->real_parent;
+	real_parent = bpf_task_from_pid_rcu(task->real_parent->tgid);
 	if (!real_parent)
 		goto out;
 	(void)bpf_task_storage_get(&map_a, real_parent, 0, 0);
@@ -236,7 +237,7 @@ int inproper_sleepable_helper(void *ctx)
 	task = bpf_get_current_task_btf();
 	/* sleepable helper in rcu read lock region */
 	bpf_rcu_read_lock();
-	real_parent = task->real_parent;
+	real_parent = bpf_task_from_pid_rcu(task->real_parent->tgid);
 	if (!real_parent)
 		goto out;
 	regs = (struct pt_regs *)bpf_task_pt_regs(real_parent);
@@ -278,7 +279,7 @@ int nested_rcu_region(void *ctx)
 	task = bpf_get_current_task_btf();
 	bpf_rcu_read_lock();
 	bpf_rcu_read_lock();
-	real_parent = task->real_parent;
+	real_parent = bpf_task_from_pid_rcu(task->real_parent->tgid);
 	if (!real_parent)
 		goto out;
 	(void)bpf_task_storage_get(&map_a, real_parent, 0, 0);
@@ -297,7 +298,7 @@ int nested_rcu_region_unbalanced_1(void *ctx)
 	task = bpf_get_current_task_btf();
 	bpf_rcu_read_lock();
 	bpf_rcu_read_lock();
-	real_parent = task->real_parent;
+	real_parent = bpf_task_from_pid_rcu(task->real_parent->tgid);
 	if (!real_parent)
 		goto out;
 	(void)bpf_task_storage_get(&map_a, real_parent, 0, 0);
@@ -318,7 +319,7 @@ int nested_rcu_region_unbalanced_2(void *ctx)
 	bpf_rcu_read_lock();
 	bpf_rcu_read_lock();
 	bpf_rcu_read_lock();
-	real_parent = task->real_parent;
+	real_parent = bpf_task_from_pid_rcu(task->real_parent->tgid);
 	if (!real_parent)
 		goto out;
 	(void)bpf_task_storage_get(&map_a, real_parent, 0, 0);
@@ -331,13 +332,12 @@ out:
 SEC("?fentry.s/" SYS_PREFIX "sys_getpgid")
 int task_trusted_non_rcuptr(void *ctx)
 {
-	struct task_struct *task, *group_leader;
+	struct task_struct *task;
 
 	task = bpf_get_current_task_btf();
 	bpf_rcu_read_lock();
-	/* the pointer group_leader is explicitly marked as trusted */
-	group_leader = task->real_parent->group_leader;
-	(void)bpf_task_storage_get(&map_a, group_leader, 0, 0);
+	/* the pointer cpus_ptr is explicitly marked as trusted */
+	(void)bpf_cpumask_first(task->cpus_ptr);
 	bpf_rcu_read_unlock();
 	return 0;
 }
@@ -349,7 +349,7 @@ int task_untrusted_rcuptr(void *ctx)
 
 	task = bpf_get_current_task_btf();
 	bpf_rcu_read_lock();
-	real_parent = task->real_parent;
+	real_parent = bpf_task_from_pid_rcu(task->real_parent->tgid);
 	bpf_rcu_read_unlock();
 	/* helper use of rcu ptr outside the rcu read lock region */
 	(void)bpf_task_storage_get(&map_a, real_parent, 0, 0);
@@ -364,7 +364,7 @@ int cross_rcu_region(void *ctx)
 	/* rcu ptr define/use in different regions */
 	task = bpf_get_current_task_btf();
 	bpf_rcu_read_lock();
-	real_parent = task->real_parent;
+	real_parent = bpf_task_from_pid_rcu(task->real_parent->tgid);
 	bpf_rcu_read_unlock();
 	bpf_rcu_read_lock();
 	(void)bpf_task_storage_get(&map_a, real_parent, 0, 0);
diff --git a/tools/testing/selftests/bpf/progs/task_kfunc_common.h b/tools/testing/selftests/bpf/progs/task_kfunc_common.h
index a0c599b58c290..ce8bc976c6d1e 100644
--- a/tools/testing/selftests/bpf/progs/task_kfunc_common.h
+++ b/tools/testing/selftests/bpf/progs/task_kfunc_common.h
@@ -35,6 +35,7 @@ struct {
 struct task_struct *bpf_task_acquire(struct task_struct *p) __ksym;
 void bpf_task_release(struct task_struct *p) __ksym;
 struct task_struct *bpf_task_from_pid(s32 pid) __ksym;
+struct task_struct *bpf_task_from_pid_rcu(s32 pid) __ksym;
 struct task_struct *bpf_task_from_vpid(s32 vpid) __ksym;
 void bpf_rcu_read_lock(void) __ksym;
 void bpf_rcu_read_unlock(void) __ksym;
diff --git a/tools/testing/selftests/bpf/progs/task_kfunc_success.c b/tools/testing/selftests/bpf/progs/task_kfunc_success.c
index 6545b124dee14..3ba739f308377 100644
--- a/tools/testing/selftests/bpf/progs/task_kfunc_success.c
+++ b/tools/testing/selftests/bpf/progs/task_kfunc_success.c
@@ -352,17 +352,24 @@ int BPF_PROG(test_task_from_pid_invalid, struct task_struct *task, u64 clone_fla
 }
 
 SEC("tp_btf/task_newtask")
-int BPF_PROG(task_kfunc_acquire_trusted_walked, struct task_struct *task, u64 clone_flags)
+int BPF_PROG(test_task_from_pid_rcu, struct task_struct *task, u64 clone_flags)
 {
-	struct task_struct *acquired;
+	struct task_struct *leader, *acquired;
+
+	if (!is_test_kfunc_task())
+		return 0;
 
-	/* task->group_leader is listed as a trusted, non-NULL field of task struct. */
-	acquired = bpf_task_acquire(task->group_leader);
+	leader = bpf_task_from_pid_rcu(task->tgid);
+	if (!leader || leader->pid != task->group_leader->pid) {
+		err = 1;
+		return 0;
+	}
+
+	acquired = bpf_task_acquire(leader);
 	if (acquired)
 		bpf_task_release(acquired);
 	else
-		err = 1;
-
+		err = 2;
 
 	return 0;
 }
diff --git a/tools/testing/selftests/bpf/progs/verifier_global_ptr_args.c b/tools/testing/selftests/bpf/progs/verifier_global_ptr_args.c
index 4c55b70df0724..067a21e20445c 100644
--- a/tools/testing/selftests/bpf/progs/verifier_global_ptr_args.c
+++ b/tools/testing/selftests/bpf/progs/verifier_global_ptr_args.c
@@ -11,6 +11,7 @@
 
 extern struct task_struct *bpf_task_acquire(struct task_struct *p) __ksym __weak;
 extern void bpf_task_release(struct task_struct *p) __ksym __weak;
+extern struct task_struct *bpf_task_from_pid_rcu(s32 pid) __ksym __weak;
 
 __weak int subprog_trusted_task_nullable(struct task_struct *task __arg_trusted __arg_nullable)
 {
@@ -318,10 +319,14 @@ __msg("Caller passes invalid args into func#{{.*}}")
 int memrcu_to_trusted(void *ctx)
 {
 	struct task_struct *cur = bpf_get_current_task_btf();
+	struct task_struct *parent;
 
 	if (!cur)
 		return 0;
-	return subprog_trusted_task_nullable(cur->real_parent);
+	parent = bpf_task_from_pid_rcu(cur->real_parent->tgid);
+	if (!parent)
+		return 0;
+	return subprog_trusted_task_nullable(parent);
 }
 
 __weak int subprog_char_untrusted(char *p __arg_untrusted)

