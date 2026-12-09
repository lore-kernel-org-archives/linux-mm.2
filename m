Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BBE69606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 18:33:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ohTOJxoB
Received: by kanga.kvack.org (Postfix)
	id 4C4166B05BD; Wed,  9 Dec 2026 13:33:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 49AEB6B05BE; Wed,  9 Dec 2026 13:33:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 389F56B05BF; Wed,  9 Dec 2026 13:33:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 061986B05BD
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 13:33:08 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 76E9BA7F72
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:33:08 +0000 (UTC)
X-FDA: 85525291656.07.BBDF7D5
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	by imf05.hostedemail.com (Postfix) with ESMTP id AE6BD10000A
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:33:06 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=ohTOJxoB;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf05.hostedemail.com: domain of 34Z4ZawcKCOQHMGXJUTMUUMRK.IUSROTad-SSQbGIQ.UXM@flex--bgardon.bounces.google.com designates 209.85.167.197 as permitted sender) smtp.mailfrom=34Z4ZawcKCOQHMGXJUTMUUMRK.IUSROTad-SSQbGIQ.UXM@flex--bgardon.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796841186;
	b=uoanWnvFtAC8FFN7FT6pk91UQkFuIo33seJuaP1law50EjlqUO2i7qzG+jqIhOIo0GUtEl
	VjvWbMiQRYhutT0Vi/HLES2Zuu2Y6K7eNHmBsE+PzOnv+qrX7DIOtNDoveFU1oKv4j0Xm/
	J+0q1FaauTDTzsOTI/mxoLeA8o3MpgA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796841186;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xMlhkVnxkq6iwrjh3T2jnvogbe9npgKcGH46tu2xMus=;
	b=ZStr+twdOR5z8Az8MMEPNpZeY7lumk6wq+mdPupDhA/3G5XYaFQ7rSDbKf9Sii4LnJq+5f
	1meaIjp9sJitj1Ot6eoAye62LekWCQZBvprOKHWvpwcToGupcXAktbFmRZKlYR9w4gOr6U
	ZOWuOG2PQaaG6wH48LXsPIjT6dOeE2c=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=ohTOJxoB;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf05.hostedemail.com: domain of 34Z4ZawcKCOQHMGXJUTMUUMRK.IUSROTad-SSQbGIQ.UXM@flex--bgardon.bounces.google.com designates 209.85.167.197 as permitted sender) smtp.mailfrom=34Z4ZawcKCOQHMGXJUTMUUMRK.IUSROTad-SSQbGIQ.UXM@flex--bgardon.bounces.google.com
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4cbf700ddccso995843b6e.0
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 10:33:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796841186; x=1797445986; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xMlhkVnxkq6iwrjh3T2jnvogbe9npgKcGH46tu2xMus=;
        b=ohTOJxoB6pvu1ad2qDDdUVlWSnkCfKFHisEjwAWTs1ihkjLVuj2FKd8G1wiXxQeoxX
         5mdpqMJkO+XLqp4Fff7r86026YuYlFkOZpjuaYiA2MDe+rqUW2YQWHCPBt8c77WBh4x4
         TvjGSUyA6qiUBfPFZbmK922t6YG3qa9uTrlKMPPsmQ05IY9jEf0prlRHjuJpAJnmQiWO
         rCYy434/PknRmZcXLW/KHyAcyG8y61geq1YLbnTq5cGPm83zZgrVy0FhL4f7LmeaAi80
         oGzonH8sKKRxjKRD2bByPygeRsmJRg/NKV54PeIIz5R1a625wsUWVpeb8MMA80freR01
         bdaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841186; x=1797445986;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xMlhkVnxkq6iwrjh3T2jnvogbe9npgKcGH46tu2xMus=;
        b=SSGnphXsB36TjTqj4weeAPepP+oRZhRKhjsL+CZ1+J2R7LVF6eeZ18eYFYuTsGSXim
         xWFRw3r69igh4s0oYDU3MotdF6tDyYKQrq1DdPzVtOOs87zhdp+LNKkxFxGhFxW6osv5
         lNR6Didv5gJZwLyrF1+s9KmPqn0Te9HxrIJaEeYjPsIfsI3WcFFM5lL1U2hycwk/mYZG
         7SpWP551RYZOMtBQhEhniCvs44NL/ya7na/AugmQaGCpasZYVC7bnlIv7foVbMvUQauH
         PppELoYiswu5kNao7rT5FabnXEhMZxpItEg/Wng1cZ5fhmaCf8LtOiD6qncmx05Xr9fv
         Fzww==
X-Forwarded-Encrypted: i=1; AL+hErE8RdHIaOubv3maUaDl7y2y9XdPE4XwPYKq+AcbpViyUEY1udbqRRRQl1oMlZhEvvG3skLeWM7u5A==@kvack.org
X-Gm-Message-State: AB4q+uHHDMarCp+57XTdEl0qHTFh0+1m0f0xaq3SlMjUuGaBKz3pvMJi
	eG82cUxoLyQHA8GR/6u6aweTpFeRziS/vuT2NPhtR8HanUCw42FJu8/87BAGqAw833FS6rx7FN6
	svRUpp++iAQ==
X-Received: from iofm6-n1.prod.google.com ([2002:a05:6602:83c6:10b0:9ea:45a0:994])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:bcd:b0:57f:870e:faf4
 with SMTP id 5614622812f47-57f93faad2dmr2909166b6e.64.1796841185485; Wed, 09
 Dec 2026 10:33:05 -0800 (PST)
Date: Wed,  9 Dec 2026 10:32:24 -0800
In-Reply-To: <20261209183232.2129429-1-bgardon@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261209183232.2129429-1-bgardon@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209183232.2129429-6-bgardon@google.com>
Subject: [PATCH bpf-next v5 05/13] mm, bpf: introduce bpf_oom_kill_process()
 BPF kfunc
From: Ben Gardon <bgardon@google.com>
To: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Tejun Heo <tj@kernel.org>
Cc: JP Kobryn <jp.kobryn@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	David Rientjes <rientjes@google.com>, Suren Baghdasaryan <surenb@google.com>, Josh Don <joshdon@google.com>, 
	Sweet Tea Dorminy <sweettea-kernel@dorminy.me>, Chuyi Zhou <zhouchuyi@bytedance.com>, 
	Yafang Shao <laoar.shao@gmail.com>, Lian Wang <lianux.mm@gmail.com>, benbwgardon@gmail.com, 
	bpf@vger.kernel.org, linux-mm@kvack.org, cgroups@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ben Gardon <bgardon@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Queue-Id: AE6BD10000A
X-Stat-Signature: h3aoxe1wyc9fpycnz8mke3z6rqyyqbrs
X-Rspam-User:
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796841186-634063
X-HE-Meta: U2FsdGVkX1+RV0GobRbDLKAyul+rslOK7YfLwU91FpHuZKhAKKxZpXlgrv8J6aw6xIjroMhbWLreI9MWwrFb3Pmx3ePlqC5mQXRxpa1tXP0IKGfQoS4AiMIyJ8vmoue4qaP/KJfmropjKc1sV9HqJr2eBDQOqFBEtvfo4sGv2UuCiRpxa5Xx4n0EX2B2Gtf6QClfwdWOfgjf3DrCUhJQiPOwwJc5jyF6fazXOlY0L+8iFdrVfBIjYQlue8jVQmTYRkcxdd4o9z12oXGTyCBFQahhZ4Q1Z5feUgC5tiZN6tCGlysaRdGaj+kviqdoDDIjMvVztpbYRZQQEXhmbMP2rnC175NGeeBbA5pX6BVGPDIdiM9mR58UUquud0F4cnwotIX5DrPJoITxcd4q+6aJa02i7z/HAmwead5Sv2nSo1UUkW+6WlPSEma0++756KSlR+xmP0DFdp47U0QUKboszOseqGFoFitLe+76cn6dgpO2rUtGFpHOsBRzxVIu0UsZPpDbfrGybQQHbsIkxqYwzMC/ed1W26r/9yuwvQI/Yrvvlj6rnX0iN/wNFpIZ5N4B2ItSr9QZB8Nx655/jhHQObijY6aDMdmWiHnjyJ9UvvYbpMzbuOU1G8clLmj50uJZNc5y56Fi3mhtC3SvcBz4b9qCwSIGO7Gs/pNu/is8rVjcxtIM88UKfpwPZcVC9l4xNkZIG+cs/xAAc9blnNwEMxLPzFGD+O3PWoBEqahgEKnlkVlFARksJFoEuSalpiwCkyjmGqocMT9sGPL3dgXHLX5C3oZdeqiSCUMXSWtyQ8myzfyXKbNurXQcbede/pxxmNHQdlsvl763LrIxT/v8nll7QNVuih0WxGjX5BbUB3SJH8iwZD+dBYSWNA40sr77dQSr0H9WGBSFYumftf5u94EDBnzrsQKRXQb3zVJQ5V6qR+XDmMy8rWCOtqaZoJSXyxmpDFDs1AFX44ZfdzA
 4Y10JDAI
 xcmfY66tqoywzYrfL+b3ryKg6Kxkh8ty4qZA6Af+ZyQbmp/zuqJ3zo10VcT01REwf4ip42BCpnRLaYbE6+KgQ7iXosbs+wJpN1XYp2OjIsM+4s7F9At528uxrTbnKSOVyPwAVnjc9+G0TMkYU9yL01b5tzNJFldlLkch92VRZIdppPkJ862geMJcXgpbXFN6xRtDBOJt9RfljNfiUULcgT2GZR2SLon2t+wTeHLlA115rjZK3VNgnGs01RLp8Aixos2UMBmFoX1KjewXriVDRjFWu979rrowYgq24LacrF3/WJvtEyLEo3VjlGT3kwr1greQAuy4QiZ528XkoNN9FPv/6bo176LNAMx0ipE8zdTL2kaHDZxktyo0hIAim9yYoZ4D40Zakn+KdsR18OD+9DURC3lenxACbqpzmAFGMpaUKNgqLAkmKWoJrJFu7IWFePLGSQHyXozmq2PoMDZGKMdT2UFRGVo6NYgB3ckJ1Jl3SN10FSw2dRypjZyi6nhkS8pziR6eq+y9XvBT3E2D/H3k8EICEk+rHZHOW0xToZOL5gLO5mKUOxhjt0DQjeROfvy/0R0C4nufjnjUkMtBBqseal9O+IJaenu3WKDkqe03QKNxhTZUGfLFlRZxI0v028OwpGA5CcnTk6cPcbrWfm/KZF4bAAsPCgxgFXXzqOFVyGgS0ISVewt6Cr5T+g1uTlPGWOv4d+tJw9M5kcT4OCe0OVQwNLZFF+b8f9Hw9cDmFqHqvWLuzn5Gpwp5h98kK1hCHhJh17EERE9G8w0C+NMIPSnFQcPAko1u4SUtAoUfiaFXj2du1DEYmvQoS1LWIiIUYAm1YLsH9DyUccWr+Ne8PVgqybpwM+k8k0+V/lmOu5SLb5ewpGf6aESDhpysu3uvbXJnR5FUowbeCoC0TjBm8nFJEIu5JiFFR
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
 mm/oom_kill.c              | 107 +++++++++++++++++++++++++++++++++++++
 3 files changed, 128 insertions(+)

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
index 94601dedc7b2..b935e7b3aae9 100644
--- a/mm/bpf_oom.c
+++ b/mm/bpf_oom.c
@@ -127,6 +127,7 @@ static bool bpf_oom_ops_is_valid_access(int off, int size,
  */
 BTF_SET_START(bpf_oom_sleepable_kfuncs)
 BTF_ID(func, bpf_mem_cgroup_flush_stats)
+BTF_ID(func, bpf_oom_kill_process)
 BTF_SET_END(bpf_oom_sleepable_kfuncs)
 
 static bool bpf_oom_is_kfunc_allowed(const struct bpf_prog *prog,
diff --git a/mm/oom_kill.c b/mm/oom_kill.c
index fa9088c965b6..3d1d11a690b1 100644
--- a/mm/oom_kill.c
+++ b/mm/oom_kill.c
@@ -1258,3 +1258,110 @@ SYSCALL_DEFINE2(process_mrelease, int, pidfd, unsigned int, flags)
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
+	if (oc->memcg && !mem_cgroup_task_in_hierarchy(task, oc->memcg))
+		return -EINVAL;
+
+	p = find_lock_task_mm(task);
+	if (!p)
+		return -ESRCH;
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
2.56.1.987.g2ec0ab4260-goog


