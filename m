Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 16A86606A682
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 21:04:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ab+4vPRf
Received: by kanga.kvack.org (Postfix)
	id 3E0926B05B4; Wed,  2 Dec 2026 16:04:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 36A336B05B6; Wed,  2 Dec 2026 16:04:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 25EAB6B05B4; Wed,  2 Dec 2026 16:04:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id E89B06B05B4
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:04:29 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 45ADFC02B0
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:04:29 +0000 (UTC)
X-FDA: 85500271458.26.820E442
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	by imf13.hostedemail.com (Postfix) with ESMTP id 8DFF620008
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:04:27 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Ab+4vPRf;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf13.hostedemail.com: domain of 32YcQawcKCIopuo5r21u22uzs.q20zw18B-00y9oqy.25u@flex--bgardon.bounces.google.com designates 209.85.210.72 as permitted sender) smtp.mailfrom=32YcQawcKCIopuo5r21u22uzs.q20zw18B-00y9oqy.25u@flex--bgardon.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796245467;
	b=ZTEpC3cDBl+kzWWzvQKWlmCZcmg3qINfsTFmxFdtok3/ISC6G0ep+mgDpY6I8Cky/1m/hT
	JpzohCZaKAQTvJjmKES2SDSYypthMMxGkM/tn2B4ZlImo0Bp8KS97a/ct2bwXUnPoaCwK5
	/NejbdeppsaJQZnjSNv3g2rjiFBz+ic=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796245467;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=306Q7EXN5zrYsiMvCelk4ZKi8DWseGBUsJCcSgxw69k=;
	b=Til3nUXKIJU3PGw7mAZ0K+4nczHaJ1eb2u51zb60kPJ9OhMVobH0aSDMdwyfUnLDlVJvYo
	HwwxtAodVGo/K+933DEFxr+NZVmq/wIye5E2QLuy4EsfLyaPjdHc2F73wDJEDza+lwdky+
	kjwrUviizoI7vuS6l7eSBQ1Pt02OBAg=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Ab+4vPRf;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf13.hostedemail.com: domain of 32YcQawcKCIopuo5r21u22uzs.q20zw18B-00y9oqy.25u@flex--bgardon.bounces.google.com designates 209.85.210.72 as permitted sender) smtp.mailfrom=32YcQawcKCIopuo5r21u22uzs.q20zw18B-00y9oqy.25u@flex--bgardon.bounces.google.com
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-86285932977so13732998a34.0
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 13:04:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796245466; x=1796850266; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=306Q7EXN5zrYsiMvCelk4ZKi8DWseGBUsJCcSgxw69k=;
        b=Ab+4vPRf6YfA06EmqYlbWSo/66Gbcx65hDEH4pwaInlY+xhhS/myWYTMcMjJQvr+Wg
         x2n1EuWat118p7y6u00aKAoCKP+f635U/hvw9+I0fKX5uoLUq2lnRbPaOfzb9yibw7u6
         SHqCy5rDsmZmTMOYtsjlfYvq50b7YWqZs43T/bQKB9O487/cHeQApR+iqkRCv3jd3T+S
         /yHR2EpmvoikPJClhwSUWvOK+Lsbriud7eiT3k+/X9MwMYj3/ah4qkKU4Q2dFV2buKSi
         9iSidYGqs/LVzZb5cRa5Cj0kjv6XPDpFv0h+dM7SKHqOJ8Cbq7YSlV/751SXcC23QDXn
         OFLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245466; x=1796850266;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=306Q7EXN5zrYsiMvCelk4ZKi8DWseGBUsJCcSgxw69k=;
        b=DaQ0tynOWy1nFQN8dUE4n+Hkc6H5JDQq84sfPOELprbkPss0P/qfsGLM1dssc2b9rp
         fbr/MHMhUh18V6TSj4NCdKAtMMD1KxxR3Z9Fb99M6id9qxcCGaegKsWlAuC8/TZkVXM/
         lSI5t0V9l1pd2iQkKKGY6IDlAVo9ZOPnxKtiCT+eRpT66BZH2BkjLFOWsCeWCWeTFFdN
         9whswHA+0V3AIUv7QZ2TzFwWTny8CbdMydpaHJYU+FK5HvmiGxi0Om+LMB+1m8k9iXTy
         fIEoT8Ej4LEH0FHOe6sEf9Mxwil1BeHeETg3vH+INztLpUPBtsGHOyhhx3SZaMOzQPpI
         KoFA==
X-Forwarded-Encrypted: i=1; AL+hErFU1BEvoTbKotrmw8xTge6b2ov38mMWLf9b3WD9gFGHCBVY6hMPCArHfUlz0gJLo0kd+RqALsSznA==@kvack.org
X-Gm-Message-State: APuU4Z9v1ptYgloVs8TWqIdnqDQp1+FgdjOrVWbK0bqlmjcILVgzsrvT
	Quni9AApo/SOeByRmBu7L/fH2xLUc22S8O5WLuBwsRB3GQK4g9UbpFCgL/FV15F1SYJkFCfwKt8
	T5j3/Sqsd4Q==
X-Received: from iogp15-n2.prod.google.com ([2002:a05:6602:c3cf:20b0:9d0:5c4f:1583])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:6707:b0:56a:dc07:f222
 with SMTP id 5614622812f47-57a056cd698mr41530552b6e.4.1796245465793; Wed, 02
 Dec 2026 13:04:25 -0800 (PST)
Date: Wed,  2 Dec 2026 13:03:54 -0800
In-Reply-To: <20261202210415.517651-1-bgardon@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261202210415.517651-1-bgardon@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202210415.517651-5-bgardon@google.com>
Subject: [PATCH bpf-next v4 04/17] mm, bpf: introduce bpf_out_of_memory() BPF kfunc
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
	Ben Gardon <bgardon@google.com>, Michal Hocko <mhocko@suse.com>
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 8DFF620008
X-Rspam-User:
X-Stat-Signature: z6rcjex6jsnb1wrgoxw5tatfkmei1nbm
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796245467-302246
X-HE-Meta: U2FsdGVkX18Y+EPSK/iTx/16YVH0JBS9HXy/0qGgiNTscr/a8sPVZwlleNE04jOBGSoboRRYLsYMf7gnM0VSECZGgh9FcsraSqIWta6IiE8buf0xPXaPTlIbfGyAFk3vfv9JiuDQD71ev9x8xED+KyFU/cucAUxJ4XOTURV3zYMYJutk/NzHctW6olFmdO62Wujecm9annQ/11ZAoS6DalY1IoZjCAVhCqwb0KDiphf47cSEj7jVaLsWoZm2PoLGcgS0YPB1LoQ3cLYoMcnB4OSMNlyQ5Ta66P853DkCUpHJyj98C/tp4spp2Hudmv1dGFNACaWvT/pZ4YpO2DvnccFvu2bsuw5/Po9npI9Gtmzl4xRXOoCQOX0Q9qlEXZd2kmBkicEUJ0A03QVLqCWdi1S91zq3LChJAxkJKySRnZuRPMuFqrIpHBokrmezHu+c5T1asIJIXRo6VPmv5TtUa2qiCP/zLFBebPD/K4hemPTLCpFMqdDVk+GZ2fcUXv2F2b99AtxxjPMPdtTdJpuSFoFNMgTdDPo0+iO7S0k05tG9r/zBE/ORIOYqUWeciUAdgVVmYdwZile4+tWpCS0TmCw1TerNDQ+MHKSYDZVUpEGHgOPpkob0Rtz8zxjZwPVz0p4Tu+fIXL85/YUBnFseNx6RpuX/YV9kUD37Y/e86toC2MWKsXNkSqynpwDsL3xmrAOJ2UdOikHZS1duGupI73Low/GFdmTgvzA0GkGwzqVtgEZNOP7tCOIwaUM2AR1yMy2h6Ogc5iCsqGV98TZUinqK2mecoJRf6BR+h+S9E7JAcTNHsPzhreXppSCU6WDT64DwEhbl9k1Qn3KK0eAH29PHWVDT6oEiiSfTwKRvk01kgHqG3/ZwPpyD0T6WWYT6W3RhM5tSC5Y1+XY8HiYqxP78Sw9jPLpfEZY6SPX8bMpb/nW+B+/AfGZ/CBin2PfDRREOqHP3iYCQ39V9zAA
 4oCbjwOt
 HZVJJJnOD1gRmKwR4z76EngXmP/AK0MQw2iWUz3Tv1ThinhKGwmylrm5/BnWE2O+nG95FUfeo5K2P4luDMy49jwJxQ0MDsGN8Fae9JWPDxXkvDEuu8phIQGYHb+I04u3QN/5ikxKz132H3qeveAgC6t9xJIJvbo/XwrFEtwiV7doZjcUu7Am6g/GPOWrnflrgH/hpRKshfrNf3KGzOJas8oLlfgf2IMOEYRXYaPy8wBuCYPtPJ/b3aU+QvdnyC+XjQFbksu0MdkKtNT2Zt/UJJb8+B7eAsfcaeDKlbqAhMjoOLGgv7tyWaiAmacnAj9RJlnrtNLQZitezkalYHTO3YeJLqQFM6R8B89HBqF2yQwWadhz+JXcZOJ0MYVMWQVROWHiO322447nXUd+zBYrgVh5ACalM8SuyVzEKNcuhvKvSs/lAhM2Kw3WI+PjnsAYbEskFYk4R61Teueaq2QVfLIF+64afWTMzTfGvoRuiaowtNHKX58izP0jipCcgkGaS8muzzEXZMyOPFhXiNH3FnsVyYku/mz/XjuQbyzPZ7AfHXSc54W/NgJA+YJXwVfULLY8uiyNR8gB+ZUqTAaoznI/6E5KICqLrpmEgeQqfMNxSH0ilIh4qN7jPCgeL3Rj3iBgbymepsoZo5aACMOsESFPt6jlbpESKwAUCioJS01QL6GOGKOdx+avhlauyDLKzzPv2F0kBX3LCUgGCqGOH4rdNFVp/vPb4xQaanO3fUBqCRoRVJIRQkO70pCOltVwG02CcKxaB30HDHvZdkglG90vtVtzsteJBEmglMYGC41SON2rWpw5inQ4HF6RAlLr9TStaZUvadnsmzl+7tCLqKk+XFlL0hIkXBmPxZX6GAvoCsYIPTxEEfRm7Lqo2dewm9N9SIm5Ff4Gjb6iUPydppM2Yz5wjB2JCyou8+kMMhHOgrfY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Roman Gushchin <roman.gushchin@linux.dev>

Introduce bpf_out_of_memory() to allow BPF programs to declare an
OOM proactively.

BPF-declared OOMs are marked via oc->bpf_declared so they do not panic the
kernel when no killable tasks remain or panic_on_oom is set. They do not
terminate the calling task via sysctl_oom_kill_allocating_task either.

Registered directly on BPF_PROG_TYPE_SYSCALL (extended to PSI tracepoints
later in the series) so bpf_oom_ops and arbitrary tracing/LSM hooks cannot
deadlock on oom_lock.

Signed-off-by: Roman Gushchin <roman.gushchin@linux.dev>
Co-developed-by: Ben Gardon <bgardon@google.com>
Signed-off-by: Ben Gardon <bgardon@google.com>
---
v3 -> v4:
- Registered directly on BPF_PROG_TYPE_SYSCALL instead of
  BPF_PROG_TYPE_UNSPEC.
- Moved BPF_OOM_FLAGS_ALL outside BTF-exported enum bpf_oom_flags.
- Added oc->bpf_declared guard against panic() and
  sysctl_oom_kill_allocating_task, clamped oc->totalpages in
  constrained_alloc(), normalized root_mem_cgroup to NULL, rejected
  dying memcgs, and accounted MEMCG_OOM.

v3: https://lore.kernel.org/all/20260127024421.494929-10-roman.gushchin@linux.dev/

 include/linux/oom.h |  19 +++++++++
 mm/oom_kill.c       | 101 ++++++++++++++++++++++++++++++++++++++++----
 2 files changed, 111 insertions(+), 9 deletions(-)

diff --git a/include/linux/oom.h b/include/linux/oom.h
index ca3192c42533..168b64dfb6ad 100644
--- a/include/linux/oom.h
+++ b/include/linux/oom.h
@@ -14,6 +14,12 @@ struct notifier_block;
 struct mem_cgroup;
 struct task_struct;
 
+enum bpf_oom_flags {
+	BPF_OOM_FLAGS_WAIT_ON_OOM_LOCK = BIT(0),
+};
+
+#define BPF_OOM_FLAGS_ALL	BPF_OOM_FLAGS_WAIT_ON_OOM_LOCK
+
 enum oom_constraint {
 	CONSTRAINT_NONE,
 	CONSTRAINT_CPUSET,
@@ -55,6 +61,9 @@ struct oom_control {
 #if defined(CONFIG_CGROUP_BPF) && defined(CONFIG_MEMCG)
 	/* Active BPF OOM handler name */
 	const char *bpf_handler_name;
+
+	/* Declared via BPF outside an allocation failure */
+	bool bpf_declared;
 #endif
 };
 
@@ -63,11 +72,21 @@ static inline const char *oom_handler_name(const struct oom_control *oc)
 {
 	return oc->bpf_handler_name;
 }
+
+static inline bool is_bpf_declared_oom(const struct oom_control *oc)
+{
+	return oc->bpf_declared;
+}
 #else
 static inline const char *oom_handler_name(const struct oom_control *oc)
 {
 	return NULL;
 }
+
+static inline bool is_bpf_declared_oom(const struct oom_control *oc)
+{
+	return false;
+}
 #endif
 
 extern struct mutex oom_lock;
diff --git a/mm/oom_kill.c b/mm/oom_kill.c
index 85da2a39e18a..9b5df00f98ab 100644
--- a/mm/oom_kill.c
+++ b/mm/oom_kill.c
@@ -256,7 +256,9 @@ static enum oom_constraint constrained_alloc(struct oom_control *oc)
 	int nid;
 
 	if (is_memcg_oom(oc)) {
-		oc->totalpages = mem_cgroup_get_max(oc->memcg) ?: 1;
+		unsigned long max = mem_cgroup_get_max(oc->memcg);
+
+		oc->totalpages = min(max, totalram_pages() + total_swap_pages) ?: 1;
 		return CONSTRAINT_MEMCG;
 	}
 
@@ -1024,7 +1026,8 @@ static void oom_kill_process(struct oom_control *oc, const char *message)
 	task_unlock(victim);
 
 	if (__ratelimit(&oom_rs)) {
-		dump_header(oc);
+		if (!is_bpf_declared_oom(oc))
+			dump_header(oc);
 		dump_oom_victim(oc, victim);
 	}
 
@@ -1065,8 +1068,8 @@ static void check_panic_on_oom(struct oom_control *oc)
 		if (oc->constraint != CONSTRAINT_NONE)
 			return;
 	}
-	/* Do not panic for oom kills triggered by sysrq */
-	if (is_sysrq_oom(oc))
+	/* Do not panic for oom kills triggered by sysrq or BPF */
+	if (is_sysrq_oom(oc) || is_bpf_declared_oom(oc))
 		return;
 	dump_header(oc);
 	panic("Out of memory: %s panic_on_oom is enabled\n",
@@ -1138,7 +1141,8 @@ bool out_of_memory(struct oom_control *oc)
 		oc->nodemask = NULL;
 	check_panic_on_oom(oc);
 
-	if (!is_memcg_oom(oc) && sysctl_oom_kill_allocating_task &&
+	if (!is_memcg_oom(oc) && !is_bpf_declared_oom(oc) &&
+	    sysctl_oom_kill_allocating_task &&
 	    current->mm && !oom_unkillable_task(current) &&
 	    oom_cpuset_eligible(current, oc) &&
 	    current->signal->oom_score_adj != OOM_SCORE_ADJ_MIN) {
@@ -1165,7 +1169,8 @@ bool out_of_memory(struct oom_control *oc)
 		 * system level, we cannot survive this and will enter
 		 * an endless loop in the allocator. Bail out now.
 		 */
-		if (!is_sysrq_oom(oc) && !is_memcg_oom(oc))
+		if (!is_sysrq_oom(oc) && !is_memcg_oom(oc) &&
+		    !is_bpf_declared_oom(oc))
 			panic("System is deadlocked on memory\n");
 	}
 	if (oc->chosen && oc->chosen != (void *)-1UL)
@@ -1319,6 +1324,66 @@ __bpf_kfunc int bpf_oom_kill_process(struct oom_control *oc,
 	return 0;
 }
 
+/**
+ * bpf_out_of_memory() - Declare an OOM condition and invoke OOM handling
+ * @memcg__nullable: target memory cgroup, or NULL for system-wide OOM
+ * @order: allocation page order (0..MAX_PAGE_ORDER), passed through to
+ *         bpf_oom_ops handlers as a memory-reclaim size hint
+ * @flags: bitmask of &enum bpf_oom_flags
+ *
+ * Synchronizes on oom_lock: waits (interruptible by fatal signals) when
+ * BPF_OOM_FLAGS_WAIT_ON_OOM_LOCK is set, or returns -EBUSY immediately if
+ * oom_lock is contended. Root @memcg__nullable is normalized to NULL
+ * (system-wide OOM); dying memory cgroups are rejected with -EINVAL.
+ *
+ * Return: 1 if forward progress was made, 0 if no process was terminated, or a
+ * negative errno on failure.
+ */
+__bpf_kfunc int bpf_out_of_memory(struct mem_cgroup *memcg__nullable,
+				  int order, u64 flags)
+{
+	struct oom_control oc = {
+		.gfp_mask = GFP_KERNEL,
+		.order = order,
+		.bpf_declared = true,
+	};
+	int ret;
+
+	if (flags & ~BPF_OOM_FLAGS_ALL)
+		return -EINVAL;
+
+	/*
+	 * Keep order so callers can signal a higher-order memory need to
+	 * reactive bpf_oom_ops handlers (or exercise high-order OOM policies).
+	 */
+	if (oc.order < 0 || oc.order > MAX_PAGE_ORDER)
+		return -EINVAL;
+
+	if (memcg__nullable && mem_cgroup_is_root(memcg__nullable))
+		memcg__nullable = NULL;
+
+	if (memcg__nullable && memcg_is_dying(memcg__nullable))
+		return -EINVAL;
+
+	oc.memcg = memcg__nullable;
+
+	if (flags & BPF_OOM_FLAGS_WAIT_ON_OOM_LOCK) {
+		ret = mutex_lock_killable(&oom_lock);
+		if (ret)
+			return ret;
+	} else if (!mutex_trylock(&oom_lock)) {
+		return -EBUSY;
+	}
+
+	if (oc.memcg)
+		memcg_memory_event(oc.memcg, MEMCG_OOM);
+
+	ret = out_of_memory(&oc);
+
+	mutex_unlock(&oom_lock);
+	return ret;
+}
+
 __bpf_kfunc_end_defs();
 
 BTF_KFUNCS_START(bpf_oom_kfuncs)
@@ -1346,16 +1411,34 @@ static const struct btf_kfunc_id_set bpf_oom_kfunc_set = {
 	.filter		= bpf_oom_kfunc_filter,
 };
 
+BTF_KFUNCS_START(bpf_declare_oom_kfuncs)
+BTF_ID_FLAGS(func, bpf_out_of_memory, KF_SLEEPABLE)
+BTF_KFUNCS_END(bpf_declare_oom_kfuncs)
+
+static const struct btf_kfunc_id_set bpf_declare_oom_syscall_kfunc_set = {
+	.owner		= THIS_MODULE,
+	.set		= &bpf_declare_oom_kfuncs,
+};
+
 static int __init bpf_oom_init(void)
 {
 	int err;
 
 	err = register_btf_kfunc_id_set(BPF_PROG_TYPE_STRUCT_OPS,
 					&bpf_oom_kfunc_set);
-	if (err)
-		pr_warn("error while registering bpf oom kfuncs: %d\n", err);
+	if (err) {
+		pr_warn("error while registering struct_ops bpf oom kfuncs: %d\n", err);
+		return err;
+	}
+
+	err = register_btf_kfunc_id_set(BPF_PROG_TYPE_SYSCALL,
+					&bpf_declare_oom_syscall_kfunc_set);
+	if (err) {
+		pr_warn("error while registering syscall bpf oom kfuncs: %d\n", err);
+		return err;
+	}
 
-	return err;
+	return 0;
 }
 late_initcall(bpf_oom_init);
 
-- 
2.56.1.911.g883d8bcb20-goog


