Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3A93660A2600
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 21:04:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oUs6TSdc
Received: by kanga.kvack.org (Postfix)
	id E1A7A6B05B3; Wed,  2 Dec 2026 16:04:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DCABD6B05B4; Wed,  2 Dec 2026 16:04:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CB9036B05B5; Wed,  2 Dec 2026 16:04:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 979226B05B3
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:04:27 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 1D964A04FA
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:04:27 +0000 (UTC)
X-FDA: 85500271374.25.D4B5C42
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	by imf17.hostedemail.com (Postfix) with ESMTP id 683C640005
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:04:25 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=oUs6TSdc;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf17.hostedemail.com: domain of 32IcQawcKCIkotn4q10t11tyr.p1zyv07A-zzx8npx.14t@flex--bgardon.bounces.google.com designates 209.85.167.198 as permitted sender) smtp.mailfrom=32IcQawcKCIkotn4q10t11tyr.p1zyv07A-zzx8npx.14t@flex--bgardon.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796245465;
	b=1fO7rXMt/mFesvjk2pQ0SQ08Yl/m55ZA+0dKCXgG9YxnnesBfZQpt1Iiwo3klbLTHXgnAg
	wJzCAy5+yHEgE3X+KLmcNQfrTaGxmQsczo2WdgVQadANuiXBFnRPleKeKgaizMgvBbMA0l
	MIopzFAVubNTUt9+Fkdc5xB5DIworbQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796245465;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=A5Ka8U2+iPWQWdEMIMOVfTjyUwJZkvae3xhEi5vaKBw=;
	b=txMXGEwetcuTpUrB8gGsXv2z7ku07GVmZL++/OarnD1RMe/8SVcQtTooOQD8CvkrB7leV5
	wrfY2rjIOEqap58t8y7qQN09m/ndx7Eg/uRni9pUXYGKIx1zeLHW48A4IuJ/orn6MV+BS4
	C1daFbhqcUx8tVhBCiay+XflJ+Nn5YI=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=oUs6TSdc;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf17.hostedemail.com: domain of 32IcQawcKCIkotn4q10t11tyr.p1zyv07A-zzx8npx.14t@flex--bgardon.bounces.google.com designates 209.85.167.198 as permitted sender) smtp.mailfrom=32IcQawcKCIkotn4q10t11tyr.p1zyv07A-zzx8npx.14t@flex--bgardon.bounces.google.com
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4fb73e868aaso14867186b6e.0
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 13:04:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796245464; x=1796850264; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A5Ka8U2+iPWQWdEMIMOVfTjyUwJZkvae3xhEi5vaKBw=;
        b=oUs6TSdcoEh0m/7jaC/sk4pwIx8u4Sdu+UsggAqhst7rDOOduV7FBU5wR5r+8gb2a6
         rafPArqRKhyzpodvDJai1osC4a6VnuIWmtXxLYVi206/E+ZS9B3YSGOYGslq47fdDJ5f
         RFpCK9ZiSxOGWs0PHMThT/iNKJkazH7Do4ysrQBhFB0N6NGK+s4NvEc+G7fri68AEET2
         iL0b8fIWPnBCXitVOaCiFeX2BHWkoQcrclFvM9r+/WLePMMfB8LiRg0/F9QUal+8Bc6A
         skHa/MSRhqY+fuA2YWB7yLHTAKfr0Yqq5knGGgLkj6s2bSFpbL4I9mzdfg/oWF9YZh3R
         PrMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245464; x=1796850264;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A5Ka8U2+iPWQWdEMIMOVfTjyUwJZkvae3xhEi5vaKBw=;
        b=Iw3amRrpInXHL4AvpjG4IIEa7It9uCYUi4D0cyJkZQHBqku3G9MnYjPrlFP6sF8Wnn
         ky0CEzKBZWNSphFyNWdVkFa509Wb1MyOaC9xDgTVV43BZzICWsSo68uUqEBmJaKCec2Z
         zbPAQBsQ84FMlOeoKr5q87tE744Opo0Bil9R+1qjy7rw3U8KkOVK5Ygzl0aiZCKmMOe5
         rvqL9iSqL2FmBjDiwCh1Wb4/VEfXPM3q751riwLJjmy+Olpw+jjIwn4uwlkQ0hoHI9uu
         Ry9f8522KkpLvpowmHuS4VoHO3HIWumhUIJTQvwrUn0C0+KFzVbdqjyDOp7lCgoLVXSi
         b+9A==
X-Forwarded-Encrypted: i=1; AL+hErFfxoraAgemzPIEXFL101vInCksWx804/tK74hbWEKW1ecBsG18xV6neif4iccl9OrosNBbBeWfRw==@kvack.org
X-Gm-Message-State: APuU4Z/TZmzwPEUbteq37wLpNI0gVIFOtfr3LO/9ZPTZN4rgw7q1K/xQ
	dTgFqlydhw35dJZ/VchfeB8bBgmAZMTYJa5CUTtjkY5xfObIp+/hvNhAp2JGb9/DyuCb2UsCC+u
	5gUxJ8soRLg==
X-Received: from ilbel20-n1.prod.google.com ([2002:a05:6e02:5014:10b0:54e:ab26:adde])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:1481:b0:4d6:9113:25ad
 with SMTP id 5614622812f47-57a0b143838mr41522655b6e.48.1796245464274; Wed, 02
 Dec 2026 13:04:24 -0800 (PST)
Date: Wed,  2 Dec 2026 13:03:53 -0800
In-Reply-To: <20261202210415.517651-1-bgardon@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261202210415.517651-1-bgardon@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202210415.517651-4-bgardon@google.com>
Subject: [PATCH bpf-next v4 03/17] mm, bpf: introduce bpf_oom_kill_process()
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
	Yafang Shao <laoar.shao@gmail.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, 
	linux-mm@kvack.org, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ben Gardon <bgardon@google.com>, Muchun Song <muchun.song@linux.dev>
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: k73d1aq4use5kg9pbu96sgczz81ekutz
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 683C640005
X-Rspam-User:
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796245465-671565
X-HE-Meta: U2FsdGVkX19FUE22WEgrIFdeOsh4yf67N340HYpDFKy4znKS85g4OwBfd+nBkiePf8usXY3MhzGdkdqv69d4Tmka2QbJC+KRT7eNZXEcXmCuRP75e5XexzEke6b8RKMv63a7PiO/TVA63qdXL8S0SqicqHyd8cUhA+2GTIb4RCuddFT4bQDPRQnc3jZZKnjFuYrobM258MyRGv1ndjisvUwvuZJxXe0DoY+EZJ84iAU+N+J+eInYoZO9mjovfMAMoze5ceLlxy96549JoM16Xo3ZHwb+gsTELimGtyd77QS2Wy372gdM99atdKWqVADnJ4HQ7KofhYyi3bIl1DLCcfO6f91UV57ujpm+AAhzlacy44NqzfN1Mztu1qjFQP9pMVDIxWO7fACfxI+eXaMX/RqaYyjbLuN5mF3w9RoTffmfaOaTmY8KExMnmzm8FXT/eIVKUgxVc6RNTO2klTPwoR4VvXJqmjRqHYKgNA8agGGkoomSx2k/xWOa0Xg6brkr8vMh7Scd2pmeqG8JByqQhsPCQbXNaZuFn87sy0YAk5u9kHCwoHQ0D9aVY0yYtSqK7zo3eL3AscY6MB9YVZGNGhGPoJz1pqAAotGsbksdFfUgdIdvJjpoNyIE6y4iN6P+Qd0qz/O6T6Loai4WoIeMRrvPwegPqJubxSEGmoHsDqwZY+uJTOzeqQ3i0Xg5O2r9k3/JlmR6tXi8iGXXi1BxEW0m1QpigT7KxZ7kIJApTzXXOaQSSNQPnIsAR00+8JtLeWRoAsdSKrj77yEQNmv2hXHRmbU/LRBQ0OjaOjmyqHbunQybogeQ1GQ3b+bltSyBXXFRuVM2l+smXJXkX49AJJzye+0b840DI2+m5chd9bz2YW2wcO51NniQPMazOuF+QclhcOQaPmf+OQ/M6n5Dx4oyOVTlf3sz5TGkIzDT/opfGMTDoHBaUtQEw/38tpMaGDLwScdoynJOb2r+LXT
 QjEWkZ5P
 VSVN8hOloxFuj4CsM5lbgSQKhs/O2y4fEKi0k0f609bbVknNFJimTxVmM7oHnLfRm44ht5y/3jIk67DNwH6gUxn3SaNuHhok8J4bY94jDk3Op1TEKTQSYEzfSvM7ZhcfJDdRfKFDhilBwDTqbGIjjyLvQc4dBJrxATaKB38jdetLAWEE1McXsKqTje0cVwiFoFI8XOHjL/gUX4sXJAruT14fGMV5R0B/JGqw8gkZ8g9PJV/YG5286qDTdgUBZ6xK41GYIfsSjPngnBPgL3OS/jmFo3h2kFCZQk+nWo/vAsGhfvRPJ+yijdZisbCQ2HeXVvhE/PTYZXLvJSmR9E3rG1ZWkdEK+0uS6/bUITtJYoNSIjYlbrWiNb/MjF4YofxdXLSEaLgpoxxA3Vqc1OKQsoufzECYA2Z6saf9Qqa4H4/QJFWayzqRd8ce9Yrw8hmxUxsbmpaFQHjOWDNOH1G/Yh5VIStlLUi2YujFLeoSvJoqpew+rKLq9CHlyekKDQPfXupg1i1Lp47pO+j+5/Nnb6xzEKILrB0WJ6vKwfiEqXOzgaj3UbMNqr1TW50/GZ+6OxuNWC6W06WRES6zvvg4b4CR0aVmVwTWrw3ftDJ/WKWhBadGq2J6p4pKdaJuzltluXU98DoHub5AZxHYj9RYzUdAsdXH9QHrEzCTrYkkS0sNkIY05l4DkQaOz/l0MKZlTvPBuyfxMc92bgvuiPsg+O+B+afnwtcSJJuW+oTrtZweqeZyVhqZkil6T4muY8aO66WdXGarWJKwCkwlweTpOjMLZBC4/IYpRIDkJy0xXW/8o20qU2vTaDVUM7zix7LFwNEOUfXN8la4fhWz3X+OdvcE/+n4Df62e4vpDvvtfFiys1wSBC72Lewf8ROSDbcHbuYUFvwzORzVBajwxy8C5GfGxqOPYyiEpW08g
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

 include/linux/memcontrol.h |  20 ++++++++
 mm/oom_kill.c              | 102 +++++++++++++++++++++++++++++++++++++
 2 files changed, 122 insertions(+)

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
 
diff --git a/mm/oom_kill.c b/mm/oom_kill.c
index fa9088c965b6..85da2a39e18a 100644
--- a/mm/oom_kill.c
+++ b/mm/oom_kill.c
@@ -1258,3 +1258,105 @@ SYSCALL_DEFINE2(process_mrelease, int, pidfd, unsigned int, flags)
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
2.56.1.911.g883d8bcb20-goog


