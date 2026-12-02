Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9DC55606A32C
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 21:05:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RYoWH/Gd
Received: by kanga.kvack.org (Postfix)
	id D7E496B05C3; Wed,  2 Dec 2026 16:04:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D2E7B6B05C4; Wed,  2 Dec 2026 16:04:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BAA456B05C5; Wed,  2 Dec 2026 16:04:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 82FE36B05C3
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:04:47 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 11715A801D
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:04:47 +0000 (UTC)
X-FDA: 85500272214.18.9650D10
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	by imf04.hostedemail.com (Postfix) with ESMTP id 4AFA540011
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:04:45 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="RYoWH/Gd";
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf04.hostedemail.com: domain of 37IcQawcKCJ08D7OALKDLLDIB.9LJIFKRU-JJHS79H.LOD@flex--bgardon.bounces.google.com designates 209.85.167.199 as permitted sender) smtp.mailfrom=37IcQawcKCJ08D7OALKDLLDIB.9LJIFKRU-JJHS79H.LOD@flex--bgardon.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796245485;
	b=0HCGU89pfhIbAx/FpLhaiVU8h1RLE8f67VeKZp718PfXfw92NQYq08SbTzMW5B8YFL6gvt
	gpj59QdHjkbPzororgO80qcasDekkOPbrHsgSf1Eabkqrb0xRRMI4+gH42Nbo/CHJxqCtZ
	Pqjwx7Bcjs0CLLH9DjfDMMAgGAuYzKI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796245485;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Wf1VdF2H/6GdWOxzJuZOVo5JJXzYR7Q6hicHTwsfuZk=;
	b=KZVq5lg5VZdkrtwtifEWPtDHRT5GtR10q0qNjY+Uj9wlN8td2i2QkjuBhOUB8jpz+NImeM
	DDC6Aemm88j8Ars0/HQY1ZUjYAJBJuTStVtXuzhoVReowmXQHrdmNuRSM9aR+0URF5NuK0
	Qayrhql32RaRuNaYc7XPWmaHmBUNSYU=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="RYoWH/Gd";
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf04.hostedemail.com: domain of 37IcQawcKCJ08D7OALKDLLDIB.9LJIFKRU-JJHS79H.LOD@flex--bgardon.bounces.google.com designates 209.85.167.199 as permitted sender) smtp.mailfrom=37IcQawcKCJ08D7OALKDLLDIB.9LJIFKRU-JJHS79H.LOD@flex--bgardon.bounces.google.com
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4dc57e2a3f2so16998082b6e.0
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 13:04:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796245484; x=1796850284; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wf1VdF2H/6GdWOxzJuZOVo5JJXzYR7Q6hicHTwsfuZk=;
        b=RYoWH/GdzMVm7e/E9H0xG9j+elGOUHA24vRDr1ibnH3l0AVib9FZjmwx28Pyy76BXg
         h23HDslXuSdNps+stre690dFby460HT12xFeR7CUihjKq/te0vX7ARpvcTztTpnenLE7
         EX0gAotU/vQL+Do1OzoTgBm/Fv6Qv0AH7iatKASzCYWunNL+iDdV4oimF1POHyBo59+B
         pbiA4Onp+KZ0rCiGB3zEVMD8xQ5kDJZXgAxaj7uRbrbK5/cZ8keDs8iZh5apwUucaXdJ
         H5TuWlYMfBi5uNYfOJTOydE2GTPqK56P52OF2cMZmwbcb+Iw7BG28OSxoYK3WB1Z+CJz
         4v7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245484; x=1796850284;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wf1VdF2H/6GdWOxzJuZOVo5JJXzYR7Q6hicHTwsfuZk=;
        b=fquNJW9nNsNcBvp0cQpc82Pl7+wzRx4IA0aBGLDUWMEfWLaTnkRbSMWz3jYGzshc1z
         aLB5qcBoD04N9J2RKVF+A9JP53CU4lrMVeSrb+k4aRQNvd0TqRgVihvsJ0l2yRtAglXO
         rUJlI6rznhFE2/ST/SIMsQWPFouc7wp32H3kMsrHqUEgdEUgWmhwaLFk9yC1Fpf5T1AC
         CiA+yXlDZo5UwFZDkPd2R+v9YqVgbOuhsFfZjfXdTEZAVXd7Pm/rbNbdSK3r8QpnrR20
         JUoECkFee12+/XuWHebLCdNw5A6Q1oUVRHAb55qg5QbPlvl06nw7wjQ49oeHbyH+DelD
         I6Uw==
X-Forwarded-Encrypted: i=1; AL+hErFLDIzhTh5JMKuxs6CSvZq6nX+t/z6ha6Fd5HwP3RJlxkVhSbZgeY33OnB2GYtGKgt+f3ve3Mn9kA==@kvack.org
X-Gm-Message-State: APuU4Z/1OcRzeKJuAghRrkSW1fdBgBrDYQA99DuhlAo6YyzhlcFkRLVJ
	uMaVqhD9MhGuZvQQFLHepgyRxVd+v1wWmeFd0U/nQdHOThpLY9JXpxwEl2CDr/s6XwY/+TPlRqX
	M94FoT+6e3w==
X-Received: from ilbej15-n1.prod.google.com ([2002:a05:6e02:4e0f:10b0:54e:93f1:313b])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:6884:b0:57e:e1fd:f9e0
 with SMTP id 5614622812f47-57ee1fe1642mr6158876b6e.41.1796245484146; Wed, 02
 Dec 2026 13:04:44 -0800 (PST)
Date: Wed,  2 Dec 2026 13:04:05 -0800
In-Reply-To: <20261202210415.517651-1-bgardon@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261202210415.517651-1-bgardon@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202210415.517651-16-bgardon@google.com>
Subject: [PATCH bpf-next v4 15/17] mm, bpf: introduce bpf_mem_cgroup_raise_max()
 kfunc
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
X-Stat-Signature: ybduedd8sii1g4fsgetcyte8pm65nfwz
X-Rspamd-Queue-Id: 4AFA540011
X-Rspam-User:
X-Rspamd-Server: rspam04
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796245485-59833
X-HE-Meta: U2FsdGVkX19km2C0guZ4L8nj0C2yhosJjNCivbARBRcNKdLnTgQ6qSRhznuiAw6Rxa42s0ZPi/NB0pY2poZ7NkvRmd1Djt708jxLcti7zNzpS44VEs/x6KK6o2JnFnofIE58mArmiF0OwyLGRoy7ZJelBY2EUdeEtROOwpLZL9loQZ0ZU/OUkbu9ymgp3G/XAG7jUJnoK0aSZE+McwmyweYPUzOtjQMpOvviwx/c6NqSjO+BXBAVlH69p2aJYWZuUjrb13wAuMUcKhQXafHYwGsWNcjUK4Ep0w4B5HpKwP+ZWm744569D6mANeXjag9f5JOhzjjJjOIbODeSDQXl2dQ3Q4I2OXM+IbzT8EXtANrbJ4DfPF2reR8MPiSrFp3HpMOyyyzI/0q+C5qk2NtjUroN40Kc/EGBmCbZf/OeoYiCAWvY3FVwY+PlsAnEiizPX15133QyVZpA6jIer1FKeplihoi3F3d5D4EuP2JgFTNcSMIdLcu+WgKnt52M5W5jIO0pXHOXy832ZzzI40hjp1ISyiFAQ5ozRXPC3LdSPjEXtmW/OxDV2eMOqd2C9VjaNrhxogAcrKE5pWZdLHxw+a1nZZEUGnPSaa8/8ThGBIZFE0E2KTY26laCRqbc3uc7EgohI5+PdbhdKbonlJV5VS86vGV34RcbPBePCZv+Km3Z7bgHSAwTFTaCrrnQcqXs8ii77RKkQJFyaZYLRkCMVGsNYTSzNA0DPL6KktX7PsED1ICL4qrQLFQ5mJLJEEhGzN7YzupenWfRDW26LmtsiwMX5hEFgDDUX0AToq1bRoH94uCLNjFm1tN6txhN71qOaxFVgLC2FONgDfCPi+4h3NGogrvVQGm93erZXbi3pkSACW6o7rB5KgHWnH0yfg3oxlU8LA3vCQ8rzHjFBGtnHXpl2mtRNRtsFMOI5/MMmTebxL2zfVfPCmGjEdqo5QBwmAF+ZCat+pZ7Ysle0Qt
 a+KKRdl8
 gRWCXlAn2tszRcIRStB6GI+MApWIRDJjzfZTxe6zyqK+7PVfiXI1b4mtabPsF+9yRu2PGafEotgVdWphH/EDmM+pb45WrN1HUY3AiWYw6ncJsVdHjwf1Gnzx9q37QqXjCKVYjkZmnHv05ApvuVnFhILIjfOAap7P+7vJOVUglKR7J+YQ0Rrimjops7wSAPSP4wxPRorCabEuxB4MX/iY39hs1PP4RSKUbSEg7rqKVBSl3seLSsIBlXdn2h9mkrBUsZPHFM7QfIhDE4J+3+HvoOGh5B+UaGKtBR4HNvu9ZJXUmb1Iv0UIjCnZCr0yO3pWZyk8mfgtyMB3k0k1YHcVEI3bMveBCqTxvKPjegk5QW0GX3pKIBMcjc6FBAoeIp51M5nGmZQ5Mu9kuGj+1B+4G6aKDOiVZ3B3YrIfMaDAYcQEV+qSEf87uNaMNuC+1lTcG0q6lcWTMV5XGUJOGKu/fQ6IZ0YZjTubOnE0CqPUzXt5E506kpOUPAtZUxWrRZ+7nsUyEtcUGcUpmUnSR6yoeEhJE9tJvwoAaL4c9Ty8PrkSG+M44VkxYH708SFbxVE3GMdLfO+wXRiX3mR9q9R6nLzO2Zngm0a9idarlXki1s8V5Sl0kY0mMCQku6ed3w6uEqCfKiWtsAu/GStZJVV9yYcSpy3PHsFmmnxDwj/TOyNjfex7THDS73+DwmeTIT486foFdqHfhBgHzUCVvTm9QWkwKzzCZ5HocmLeYcuSm0MVAkVUq0SC2vMFIGMXbnPiaJBi7g2jyNST1wcKTPooBAmW97JmPZMS2z2Ozl9eiEXoU+OPPfwUhvN1b2YeysnUjTun0cwrK9A9xWq4080y7JzIfIqe5qlSAmVCQ/Zqgc9hpj7oSCZXs1kDLLubK89FK2BQb0286MGCWI4HfbrLytj9BZoVBXmyhhkyR3rP5qFZOwtU3vYbLDvFMqzfzGB8bAc8SBTk/i1JbSLY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Allow bpf_oom_ops handlers and proactive SYSCALL/PSI programs to resolve
memory cgroup pressure by increasing a non-root cgroup's memory.max limit via
bpf_mem_cgroup_raise_max(memcg, max_bytes).

Only strictly higher limits are permitted so updating memory.max never
triggers synchronous reclaim or recursive OOMs while oom_lock is held.

On cgroup v1, memcg1_raise_max() enforces the memory.max <= memsw.max
invariant under memcg_max_mutex and wakes waiters via memcg1_oom_recover().

The kfunc is marked KF_SLEEPABLE because memcg_wb_domain_size_changed()
acquires a spinlock and cgroup v1 acquires memcg_max_mutex.

When invoked from handle_out_of_memory() returning > 0, try_charge_memcg()
immediately retries against the expanded limit and succeeds without
terminating any task.

Suggested-by: Michal Hocko <mhocko@suse.com>
Signed-off-by: Ben Gardon <bgardon@google.com>
---
 include/linux/memcontrol.h |  7 +++++++
 mm/bpf_memcontrol.c        | 24 ++++++++++++++++++++++++
 mm/memcontrol-v1.c         | 16 ++++++++++++++++
 mm/memcontrol-v1.h         |  6 ++++++
 mm/memcontrol.c            | 38 ++++++++++++++++++++++++++++++++++++++
 5 files changed, 91 insertions(+)

diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
index bc30d7baecd7..1dc5176e2682 100644
--- a/include/linux/memcontrol.h
+++ b/include/linux/memcontrol.h
@@ -1002,6 +1002,7 @@ void mod_memcg_lruvec_state(struct lruvec *lruvec,
 			    enum node_stat_item idx, int val);
 
 void mem_cgroup_flush_stats(struct mem_cgroup *memcg);
+int mem_cgroup_raise_max(struct mem_cgroup *memcg, unsigned long max_pages);
 void mem_cgroup_flush_stats_ratelimited(struct mem_cgroup *memcg);
 
 void mod_lruvec_kmem_state(void *p, enum node_stat_item idx, int val);
@@ -1533,6 +1534,12 @@ static inline bool mem_cgroup_task_in_hierarchy(struct task_struct *task,
 	return true;
 }
 
+static inline int mem_cgroup_raise_max(struct mem_cgroup *memcg,
+				       unsigned long max_pages)
+{
+	return -EOPNOTSUPP;
+}
+
 static inline int mem_cgroup_init(void) { return 0; }
 #endif /* CONFIG_MEMCG */
 
diff --git a/mm/bpf_memcontrol.c b/mm/bpf_memcontrol.c
index d8f579c28560..8c00d98b5826 100644
--- a/mm/bpf_memcontrol.c
+++ b/mm/bpf_memcontrol.c
@@ -206,6 +206,29 @@ __bpf_kfunc long bpf_proactive_reclaim(struct mem_cgroup *memcg,
 	return nr_reclaimed * PAGE_SIZE;
 }
 
+/**
+ * bpf_mem_cgroup_raise_max() - Increase a memory cgroup's memory.max limit
+ * @memcg: target non-root memory cgroup
+ * @max_bytes: new limit in bytes (truncated to PAGE_SIZE; clamped to
+ *             PAGE_COUNTER_MAX, which represents unlimited/"max" -- callers
+ *             may pass U64_MAX)
+ *
+ * Allows a BPF OOM policy (or proactive program) to resolve a memcg OOM
+ * non-destructively by raising memory.max instead of terminating a task.
+ * Only strictly higher limits are accepted so no reclaim is needed while
+ * holding oom_lock. On cgroup v1, enforces memory.max <= memsw.max.
+ *
+ * Return: 0 on success, or a negative errno on failure.
+ */
+__bpf_kfunc int bpf_mem_cgroup_raise_max(struct mem_cgroup *memcg,
+					 u64 max_bytes)
+{
+	unsigned long max_pages = min_t(u64, max_bytes >> PAGE_SHIFT,
+					PAGE_COUNTER_MAX);
+
+	return mem_cgroup_raise_max(memcg, max_pages);
+}
+
 __bpf_kfunc_end_defs();
 
 BTF_KFUNCS_START(bpf_memcontrol_kfuncs)
@@ -218,6 +241,7 @@ BTF_ID_FLAGS(func, bpf_mem_cgroup_memory_events)
 BTF_ID_FLAGS(func, bpf_mem_cgroup_usage)
 BTF_ID_FLAGS(func, bpf_mem_cgroup_page_state)
 BTF_ID_FLAGS(func, bpf_mem_cgroup_flush_stats, KF_SLEEPABLE)
+BTF_ID_FLAGS(func, bpf_mem_cgroup_raise_max, KF_SLEEPABLE)
 
 BTF_KFUNCS_END(bpf_memcontrol_kfuncs)
 
diff --git a/mm/memcontrol-v1.c b/mm/memcontrol-v1.c
index b7f286888507..d50fe775f1f3 100644
--- a/mm/memcontrol-v1.c
+++ b/mm/memcontrol-v1.c
@@ -1418,6 +1418,22 @@ void vmpressure_unregister_event(struct mem_cgroup *memcg,
 
 static DEFINE_MUTEX(memcg_max_mutex);
 
+int memcg1_raise_max(struct mem_cgroup *memcg, unsigned long max_pages)
+{
+	int ret = 0;
+
+	mutex_lock(&memcg_max_mutex);
+	if (max_pages <= memcg->memory.max || max_pages > memcg->memsw.max)
+		ret = -EINVAL;
+	else
+		WRITE_ONCE(memcg->memory.max, max_pages);
+	mutex_unlock(&memcg_max_mutex);
+
+	if (!ret)
+		memcg1_oom_recover(memcg);
+	return ret;
+}
+
 static int mem_cgroup_resize_max(struct mem_cgroup *memcg,
 				 unsigned long max, bool memsw)
 {
diff --git a/mm/memcontrol-v1.h b/mm/memcontrol-v1.h
index 820139657184..3c22f124a5dc 100644
--- a/mm/memcontrol-v1.h
+++ b/mm/memcontrol-v1.h
@@ -63,6 +63,7 @@ enum res_type {
 bool memcg1_oom_prepare(struct mem_cgroup *memcg, bool *locked);
 void memcg1_oom_finish(struct mem_cgroup *memcg, bool locked);
 void memcg1_oom_recover(struct mem_cgroup *memcg);
+int memcg1_raise_max(struct mem_cgroup *memcg, unsigned long max_pages);
 
 void memcg1_commit_charge(struct folio *folio, struct mem_cgroup *memcg);
 void memcg1_uncharge_batch(struct mem_cgroup *memcg, unsigned long pgpgout,
@@ -106,6 +107,11 @@ static inline bool memcg1_oom_prepare(struct mem_cgroup *memcg, bool *locked)
 }
 static inline void memcg1_oom_finish(struct mem_cgroup *memcg, bool locked) {}
 static inline void memcg1_oom_recover(struct mem_cgroup *memcg) {}
+static inline int memcg1_raise_max(struct mem_cgroup *memcg,
+				   unsigned long max_pages)
+{
+	return -EOPNOTSUPP;
+}
 
 static inline void memcg1_commit_charge(struct folio *folio,
 					struct mem_cgroup *memcg) {}
diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index afbb638e7e1c..8440cca757b9 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -5025,6 +5025,44 @@ static int memory_max_show(struct seq_file *m, void *v)
 		READ_ONCE(mem_cgroup_from_seq(m)->memory.max));
 }
 
+/**
+ * mem_cgroup_raise_max() - Increase a memory cgroup's hard limit
+ * @memcg: target non-root memory cgroup
+ * @max_pages: new limit in pages (must exceed current memory.max)
+ *
+ * Safe to call from OOM handler context while oom_lock is held: only
+ * increases are permitted, so no stock draining or reclaim is required.
+ * On cgroup v1, enforces the memory.max <= memsw.max invariant under
+ * memcg_max_mutex.
+ *
+ * Return: 0 on success, or -EINVAL if @memcg is root/dying or @max_pages
+ * does not satisfy limit bounds.
+ */
+int mem_cgroup_raise_max(struct mem_cgroup *memcg, unsigned long max_pages)
+{
+	unsigned long old;
+
+	if (!memcg || mem_cgroup_is_root(memcg) || memcg_is_dying(memcg))
+		return -EINVAL;
+
+	max_pages = min_t(unsigned long, max_pages, PAGE_COUNTER_MAX);
+	if (!cgroup_subsys_on_dfl(memory_cgrp_subsys)) {
+		int ret = memcg1_raise_max(memcg, max_pages);
+
+		if (ret)
+			return ret;
+	} else {
+		old = READ_ONCE(memcg->memory.max);
+		do {
+			if (max_pages <= old)
+				return -EINVAL;
+		} while (!try_cmpxchg(&memcg->memory.max, &old, max_pages));
+	}
+
+	memcg_wb_domain_size_changed(memcg);
+	return 0;
+}
+
 static ssize_t memory_max_write(struct kernfs_open_file *of,
 				char *buf, size_t nbytes, loff_t off)
 {
-- 
2.56.1.911.g883d8bcb20-goog


