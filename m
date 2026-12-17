Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 805DF606D1AD
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 23:33:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MimpxZTl
Received: by kanga.kvack.org (Postfix)
	id E880E6B0600; Thu, 17 Dec 2026 18:32:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E127C6B0602; Thu, 17 Dec 2026 18:32:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CFF626B0603; Thu, 17 Dec 2026 18:32:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4D01E6B0600
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:32:32 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id C40D1804E1
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:32:31 +0000 (UTC)
X-FDA: 85555076502.29.4AE94CE
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	by imf07.hostedemail.com (Postfix) with ESMTP id EF56F40016
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:32:29 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=MimpxZTl;
	spf=pass (imf07.hostedemail.com: domain of 3DHEkawcKCN8CHBSEPOHPPHMF.DPNMJOVY-NNLWBDL.PSH@flex--bgardon.bounces.google.com designates 209.85.167.199 as permitted sender) smtp.mailfrom=3DHEkawcKCN8CHBSEPOHPPHMF.DPNMJOVY-NNLWBDL.PSH@flex--bgardon.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797550350;
	b=blB/r6FBX2kY3ALykaf0JTMT87QX2U58OXc6Mkh4THu0897DbAAF/nCG0d93RzenYGiEXh
	W5ubXkYP6MNhl6EWfdvhUAn6SLFx6SFjkKazdMnzLcKehewIw8wcU15HGwYLdWrCpAbwIc
	ptbZRZCEgz7y2y1dOIZ9Flz8cx30cq0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797550350;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rNC7ogcw69jAK8PH6pIWBNoOAUvMFpzGwhJRetjKcEE=;
	b=UgHviKAKYYC/ICaevHZ+5IEa5KN/QgVxs2zVbrnmzcSIAIl3x1ktdYpFGwVWetBu94l9SM
	fq0C1oQPXSkBC0r5hgQ8X3g4ou64l00tesUUf0Ira2Beix16AG5vI0g5zuwzfHqa0olABQ
	xajuKjHkgtiRdyKNejXks7ZJi/b5EPU=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=MimpxZTl;
	spf=pass (imf07.hostedemail.com: domain of 3DHEkawcKCN8CHBSEPOHPPHMF.DPNMJOVY-NNLWBDL.PSH@flex--bgardon.bounces.google.com designates 209.85.167.199 as permitted sender) smtp.mailfrom=3DHEkawcKCN8CHBSEPOHPPHMF.DPNMJOVY-NNLWBDL.PSH@flex--bgardon.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-574f8578e48so1992605b6e.2
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:32:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797550349; x=1798155149; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rNC7ogcw69jAK8PH6pIWBNoOAUvMFpzGwhJRetjKcEE=;
        b=MimpxZTlVLI0mBhvVGuz8hAk6tuzQTXcYX1r+F1IA4U5bEQ0NvkdBu7afbxtJcAq2i
         S76KJdN1NOPsxyvg5D+4gSOgR5IxgAgn2/bTrwxSupkrnhQWcnuTdfQXpi1z5vHzxDHJ
         6Oh+v4+ybeeXMm6xzWhra7b/nKazdAGh43mqC/wSRXxesvYNYJJUM6uPEfXKe1Zg3OIn
         7QndCEvtMQJJsQcB3wqkjC2Rvv30cvtA6ue4FQgZkK7GzerDgBc0MwCTE+qO63BKZOJb
         4RZJFqkVqKsy5cOSOQJ8N4VDJflqj3bioFBTC0c5a8f4M6wq62lK0723XMcZZr8ZkTQl
         oQvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550349; x=1798155149;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rNC7ogcw69jAK8PH6pIWBNoOAUvMFpzGwhJRetjKcEE=;
        b=nnJcaGt7HfT5tgot1NHGc1SftyU3J1lCekVvhbrqJe6uzENqlcH5jGtnGF6N1JX/l9
         mvueDQbkBS0e2PVmnvaeKwLGYaH+SdK47jkVL7CjnjZoVFCQR0UoEUy62xN+xNBqy4/K
         biW7PC+RVJBYwQZfYgx0c348Ncmt4W5ab3cMyk97Cpd1FMfUEN6t2BPySRohgZAaYRod
         G5myjyE/H8HNshnyRgi6tNdt+fn2xAURIOKnagYWGIy5xIA7LwYdxTgBcUdQyRCJP0HU
         UMgxon+dleWfiewbmmXPwUie2MlXlMNKvZhnVv6E4CeZp5H0+iLk6oRxVRidotk4JUXv
         AIrA==
X-Forwarded-Encrypted: i=1; AL+hErHWkdmgLa9Ge39R49diIc2+xhirfXaMs9c5NQZ9zWOO9WkeTdreXe7dXIhbqvSVIgEBSvaPN1Z7sQ==@kvack.org
X-Gm-Message-State: AB4q+uELU79HJmVphdhHffmVrP51vIQLEhHcEnFmyMXuZnNE8FLy7+I9
	K8u9/nOtIjaIagn66LSTX0BbvEoi0QP99p1plqakY9hoZUZnOQaonX19acnFUmduFY689hVIfB8
	VNuaBx6A0xQ==
X-Received: from ioof4.prod.google.com ([2002:a5d:8264:0:b0:9eb:3fa6:6257])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:13d6:b0:580:3703:485d
 with SMTP id 5614622812f47-5827233dbf9mr2710911b6e.62.1797550348857; Thu, 17
 Dec 2026 15:32:28 -0800 (PST)
Date: Thu, 17 Dec 2026 15:31:35 -0800
In-Reply-To: <cover.1797549893.git.bgardon@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <cover.1797549893.git.bgardon@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <9e445f2f7e5ac740136265f3aa5743f8b783fbdc.1797549893.git.bgardon@google.com>
Subject: [PATCH bpf-next v6 06/36] mm, bpf: introduce bpf_oom_kill_process()
 BPF kfunc
From: Ben Gardon <bgardon@google.com>
To: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Tejun Heo <tj@kernel.org>, Lian Wang <lianux.mm@gmail.com>
Cc: JP Kobryn <jp.kobryn@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, David Rientjes <rientjes@google.com>, 
	Suren Baghdasaryan <surenb@google.com>, Josh Don <joshdon@google.com>, 
	Sweet Tea Dorminy <sweettea-kernel@dorminy.me>, Chuyi Zhou <zhouchuyi@bytedance.com>, 
	Yafang Shao <laoar.shao@gmail.com>, Chris Down <chris@chrisdown.name>, 
	Peter Zijlstra <peterz@infradead.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
	Ingo Molnar <mingo@redhat.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, 
	linux-mm@kvack.org, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ben Gardon <bgardon@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: EF56F40016
X-Rspam-User:
X-Stat-Signature: tb8zgzper4cuhgsajrwaok9j7hzkj8mw
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797550349-904830
X-HE-Meta: U2FsdGVkX19/UYr++mb65arXGAu6sPuUXt8ayyZIq2Yx/MQ1e2VDlMJnuiYIhv1sQqGgE6wbp4WLtlq//pNWnuGBlJX2zoirmzI6erzujCYWrz1aDb8p3j7HnGcldTZGkY3j8uJauZsdALMyhDK4E2CYMAgnndzt7BojAp3sMkq3wc3MeEpJ1v5/4SbuJJGfXnnnPwkeoRAlByZVf6UmDWCNU+hbD0plUjoQKXi9cm14Mrj0mM6fvctSg4FYW0Fuuvvu03a7KlSIZQz0HpgBJ4EaCMNZ8ywcxfcRnn0HXjDdy3ssUk7YmXebesqkmhKCTyThd1PSFCG8B4+wRCZZ0htxtLquRHiBXdmlzNQRoZeUHRImRAiqnJlFj/FBpPcspVDX/BpjZPc1oF2Y7oXrtFyYnCIjiCMrsHMOPBq/nchHzxFQ7PVuV3fiQxcmzt/DWJLWWThuMO8zmjPTPW5A1AtQuCjYAIJWjsXZZ1Ov1qJHBtisfIRscaPFPFPmOMIA34icp7U+L3VCwIxh9jGVsD199+K93V44/X2NduqjwidVP4VVUmmJ5Xd/fT3p/vDFuuQ67v9Rp1EomBCxKCY5axl15eVN0OlZsN7TkPidHc6fx9Es3Q0BWxHQmj48OBarHa/QHDOrplcsj0ZVNE8gBLb0HzF+zylmV/ULrF/fkUMxTwiCEiUHoixURyZMLE2y2warE71ZY5gp2t5UkEHzOkPPTwljqjhyt8D7l3NcKvm64hvHq4LGTwm7KZRAtHsYTh3ej+ZFhDyBaaYO1JWk7Vs2QqeF0nJwR9PXnpN5sTBYwpa9kcH3SIcVD8lfGcTtlvpszYoI8H2nTEnoicU839J9rJSjYrA+xz/92mG9dsm+geBuBp6OSXJ4lQbexgm8L0buMbDkWIApXB4kRiwB8csFvi0bL51m7e4BTKR3pApjb4HhGU5Ow2TRRTDyXDDmwpjiQISQWKUZIznmpPZ
 9Rf43cPQ
 xNhppeyY9KgMGmsrdXpJRSGISZYhdJf3q76qI1EA6Tgog7nTC11L37JFFZjYF8tBGNGoLMTwwc0qS5m53Tm3Vfydf/VuWg9VsaSezKiU6N591KPdMzBkXYQXcwSWPk1xTD17mldHR7AxeB1LO0ELHlTCKVEtOu1ygEWFyIemXvs31BxkFfa7tc6bZZd83JNN6Q98z5974JfgLO+L7+NCyy6JxbJaYtOSRmg0gaHSgL9rttncx3TR9DsdrZYxj+dD0NCdsfc1No9YdbqJCS81JDR93Upf/TEP2LvS+OcKBLIAySNhLezxYwqcG8VkWJjezwjNKQUdS4hE6UkD6Nw3lxLQ+Bas8k606mdTHIi9H8gVCww1fEE4rtk1olTXpNr49lJPVNVDk/SMP38iAkKDdYxLM4kTYqh7mVqpuqTRpCm4ZJ3F83L+YwW98jwQ26W8YaNCd4Qt6IiqAUSHigEwBXw0XzLE7gjRhw827GWLo7I1paeU2yDRnkkoK9/FHND5TgEEtOc20Hy5KASisagm/3PcXNLAq/KHTbPceQuPA/Y/KFknpleUf3Tdb/6c1gCKj0sbHjykjeutqqQTQaM197oxhsF4mpXbAGKlHmSXqRnwijnIB4Xunz1432L0uBoEPnndZueU0UlY+XWw7nM6rn+1IhXP3sGvHGs8mgVtcvJ5S+mejRLHr7KLldt7ziog9Fefwk0oFVnVE0XrgXinjKHBh5TjxFEXhij6YCHV9JnNW1AVshbLc6gtHCfBEOFJbHLnG5JQ7eNv5KF84k7scgtUAH1U3+oqdLYLzP70csXPyh4EOpeN6QRfawbWkaN495Gi74lBkrWgk8pmame55mfG0Jc9Ztw39jzwyh6s1DMJxRp4fX6Kja4ujnXE5OS6naXFcqXOeh7z0RJ6QceicV8FrYE5AJxEewNq1
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Roman Gushchin <roman.gushchin@linux.dev>

Introduce bpf_oom_kill_process() for bpf_oom_ops programs to terminate a chosen
process through oom_kill_process(), preserving the existing path used by the
kernel OOM implementation.

Init/kernel threads (unkillable), tasks protected with OOM_SCORE_ADJ_MIN, tasks
with no live mm or MMF_OOM_SKIP set, and tasks outside oc->memcg's hierarchy
during a memcg-scoped OOM are rejected in the kernel.

Signed-off-by: Roman Gushchin <roman.gushchin@linux.dev>
Co-developed-by: Ben Gardon <bgardon@google.com>
Signed-off-by: Ben Gardon <bgardon@google.com>
---
v4 -> v5:
- Add bpf_oom_kill_process to bpf_oom_sleepable_kfuncs.
- Reject in_vfork(p) tasks under task_lock(p) with -EBUSY (matching
  oom_badness()) so killing a vfork child cannot bypass a parent's
  OOM_SCORE_ADJ_MIN protection.

v3 -> v4:
- Guard BPF OOM kfunc block with CONFIG_CGROUP_BPF && CONFIG_MEMCG so
  !CONFIG_MEMCG builds do not fail resolve_btfids.
- Use find_lock_task_mm() and reject tasks with no live mm or
  MMF_OOM_SKIP set (-ESRCH) in addition to oom_unkillable_task() and
  OOM_SCORE_ADJ_MIN checks.
- Add mem_cgroup_task_in_hierarchy() and reject tasks outside oc->memcg
  with -EINVAL during memcg-scoped OOMs.
- Fix bpf_oom_kfunc_filter() to check btf_id_set8_contains() and use
  default-deny so BPF_PROG_TYPE_EXT (freplace) on non-OOM struct_ops
  cannot bypass the filter.

v3: https://lore.kernel.org/all/20260127024421.494929-9-roman.gushchin@linux.dev/
---
 include/linux/memcontrol.h |  20 +++++++
 mm/bpf_oom.c               |   1 +
 mm/oom_kill.c              | 112 +++++++++++++++++++++++++++++++++++++
 3 files changed, 133 insertions(+)

diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
index 69e1bcc67c58..bc30d7baecd7 100644
--- a/include/linux/memcontrol.h
+++ b/include/linux/memcontrol.h
@@ -892,6 +892,20 @@ static inline bool mem_cgroup_is_descendant(const struct mem_cgroup *memcg,
 	return cgroup_is_descendant(memcg->css.cgroup, root->css.cgroup);
 }
 
+static inline bool mem_cgroup_task_in_hierarchy(struct task_struct *task,
+						const struct mem_cgroup *origin)
+{
+	struct mem_cgroup *memcg;
+	bool ret = false;
+
+	rcu_read_lock();
+	memcg = mem_cgroup_from_task(task);
+	if (memcg)
+		ret = mem_cgroup_is_descendant(memcg, origin);
+	rcu_read_unlock();
+	return ret;
+}
+
 static inline bool mm_match_cgroup(struct mm_struct *mm,
 				   const struct mem_cgroup *memcg)
 {
@@ -1513,6 +1527,12 @@ static inline u64 cgroup_id_from_mm(struct mm_struct *mm)
 
 static inline void mem_cgroup_flush_workqueue(void) { }
 
+static inline bool mem_cgroup_task_in_hierarchy(struct task_struct *task,
+						const struct mem_cgroup *origin)
+{
+	return true;
+}
+
 static inline int mem_cgroup_init(void) { return 0; }
 #endif /* CONFIG_MEMCG */
 
diff --git a/mm/bpf_oom.c b/mm/bpf_oom.c
index 947fa39aa4ef..5ae6c10caef8 100644
--- a/mm/bpf_oom.c
+++ b/mm/bpf_oom.c
@@ -128,6 +128,7 @@ static bool bpf_oom_ops_is_valid_access(int off, int size,
  */
 BTF_SET_START(bpf_oom_sleepable_kfuncs)
 BTF_ID(func, bpf_mem_cgroup_flush_stats)
+BTF_ID(func, bpf_oom_kill_process)
 BTF_SET_END(bpf_oom_sleepable_kfuncs)
 
 static bool bpf_oom_is_kfunc_allowed(const struct bpf_prog *prog,
diff --git a/mm/oom_kill.c b/mm/oom_kill.c
index fa9088c965b6..438e440486be 100644
--- a/mm/oom_kill.c
+++ b/mm/oom_kill.c
@@ -1258,3 +1258,115 @@ SYSCALL_DEFINE2(process_mrelease, int, pidfd, unsigned int, flags)
 	return -ENOSYS;
 #endif /* CONFIG_MMU */
 }
+
+#if defined(CONFIG_CGROUP_BPF) && defined(CONFIG_MEMCG)
+
+__bpf_kfunc_start_defs();
+/**
+ * bpf_oom_kill_process() - Terminate a process via the kernel OOM handler
+ * @oc: pointer to oom_control structure describing the OOM context
+ * @task: task to be terminated
+ * @message__str: reason string logged in the OOM report
+ *
+ * Terminate @task using the kernel OOM machinery: emit the OOM report,
+ * update memcg OOM events, trigger asynchronous OOM memory reclamation,
+ * and honor memory.oom.group recursive behavior.
+ *
+ * Kernel-enforced safety constraints:
+ * - Tasks exempt via oom_unkillable_task() (init and kernel threads) are
+ *   rejected with -EPERM.
+ * - Tasks with oom_score_adj == OOM_SCORE_ADJ_MIN (-1000), or tasks
+ *   outside @oc->memcg's subtree during a memcg-scoped OOM, are rejected
+ *   with -EINVAL.
+ * - Tasks with no live mm or with MMF_OOM_SKIP set return -ESRCH.
+ * - Tasks currently in vfork() (in_vfork()) return -EBUSY.
+ *
+ * Return: 0 on success, or a negative errno on failure.
+ */
+__bpf_kfunc int bpf_oom_kill_process(struct oom_control *oc,
+				     struct task_struct *task,
+				     const char *message__str)
+{
+	struct task_struct *p;
+
+	if (oom_unkillable_task(task))
+		return -EPERM;
+
+	p = find_lock_task_mm(task);
+	if (!p)
+		return -ESRCH;
+
+	if (oc->memcg &&
+	    (!mem_cgroup_task_in_hierarchy(p, oc->memcg) ||
+	     !mm_match_cgroup(p->mm, oc->memcg))) {
+		task_unlock(p);
+		return -EINVAL;
+	}
+
+	if (p->signal->oom_score_adj == OOM_SCORE_ADJ_MIN) {
+		task_unlock(p);
+		return -EINVAL;
+	}
+
+	if (mm_flags_test(MMF_OOM_SKIP, p->mm)) {
+		task_unlock(p);
+		return -ESRCH;
+	}
+
+	if (in_vfork(p)) {
+		task_unlock(p);
+		return -EBUSY;
+	}
+
+	/* paired with put_task_struct() in oom_kill_process() */
+	get_task_struct(p);
+	task_unlock(p);
+
+	oc->chosen = p;
+	oom_kill_process(oc, message__str);
+	oc->chosen = NULL;
+
+	return 0;
+}
+
+__bpf_kfunc_end_defs();
+
+BTF_KFUNCS_START(bpf_oom_kfuncs)
+BTF_ID_FLAGS(func, bpf_oom_kill_process, KF_SLEEPABLE)
+BTF_KFUNCS_END(bpf_oom_kfuncs)
+
+BTF_ID_LIST_SINGLE(bpf_oom_ops_ids, struct, bpf_oom_ops)
+
+static int bpf_oom_kfunc_filter(const struct bpf_prog *prog, u32 kfunc_id)
+{
+	if (!btf_id_set8_contains(&bpf_oom_kfuncs, kfunc_id))
+		return 0;
+
+	if (prog->type == BPF_PROG_TYPE_STRUCT_OPS &&
+	    bpf_oom_ops_ids[0] &&
+	    prog->aux->attach_btf_id == bpf_oom_ops_ids[0])
+		return 0;
+
+	return -EACCES;
+}
+
+static const struct btf_kfunc_id_set bpf_oom_kfunc_set = {
+	.owner		= THIS_MODULE,
+	.set		= &bpf_oom_kfuncs,
+	.filter		= bpf_oom_kfunc_filter,
+};
+
+static int __init bpf_oom_init(void)
+{
+	int err;
+
+	err = register_btf_kfunc_id_set(BPF_PROG_TYPE_STRUCT_OPS,
+					&bpf_oom_kfunc_set);
+	if (err)
+		pr_warn("error while registering bpf oom kfuncs: %d\n", err);
+
+	return err;
+}
+late_initcall(bpf_oom_init);
+
+#endif /* CONFIG_CGROUP_BPF && CONFIG_MEMCG */
-- 
2.98.0.rc1.299.g237ac43ce3-goog


