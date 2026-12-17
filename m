Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A7AAD606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 23:36:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BK4Fkqtz
Received: by kanga.kvack.org (Postfix)
	id 931816B0633; Thu, 17 Dec 2026 18:33:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8BAF66B0634; Thu, 17 Dec 2026 18:33:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 75D076B0635; Thu, 17 Dec 2026 18:33:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3B4906B0633
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:33:08 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 9ED2B14050F
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:33:07 +0000 (UTC)
X-FDA: 85555078014.30.27C8105
Received: from mail-oa1-f69.google.com (mail-oa1-f69.google.com [209.85.160.69])
	by imf27.hostedemail.com (Postfix) with ESMTP id C4FF54000C
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:33:05 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=BK4Fkqtz;
	spf=pass (imf27.hostedemail.com: domain of 3MHEkawcKCAUglfwitslttlqj.htrqnsz2-rrp0fhp.twl@flex--bgardon.bounces.google.com designates 209.85.160.69 as permitted sender) smtp.mailfrom=3MHEkawcKCAUglfwitslttlqj.htrqnsz2-rrp0fhp.twl@flex--bgardon.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797550385;
	b=41hA/UhglW8yzQ7PB/Ti0brLzQZaQ7JJUeBZRuVbTWrTIswLFjrYAnXPRsOQscQ6L74KFB
	j1DB8KlVOOmkmb7yZw7iL0y+aRLz6KMD7pkn6zs6JSfCRSSdsp8ThDyHQtR4M43ggxBLvu
	IzNo6Rxko9ZYAgEL69jofWkARC8Uozg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797550385;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NsYK+yM6UeZkeikL95l5E10UebWbGng9mYcJMj19gPw=;
	b=bUU12uj5//I+cirAzw5VHz0SazXyy4uQQx4jAXP9YC1KH5owO+RA9Fo4xHJKWK3DUXQpcH
	fts5g8gafHVo1Vg3znC+jh1wN4I1TtR+BI4npS0Il+eVBaJrFTbW+8S9EOk9PSNb4G5+4g
	15VkWYCUGOQbjABfIvwdQa5kAB+nKgE=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=BK4Fkqtz;
	spf=pass (imf27.hostedemail.com: domain of 3MHEkawcKCAUglfwitslttlqj.htrqnsz2-rrp0fhp.twl@flex--bgardon.bounces.google.com designates 209.85.160.69 as permitted sender) smtp.mailfrom=3MHEkawcKCAUglfwitslttlqj.htrqnsz2-rrp0fhp.twl@flex--bgardon.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-oa1-f69.google.com with SMTP id 586e51a60fabf-45a07949855so1837138fac.2
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:33:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797550385; x=1798155185; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NsYK+yM6UeZkeikL95l5E10UebWbGng9mYcJMj19gPw=;
        b=BK4FkqtznsY1fnWyaNk++cUhgH/GObTy369A4iJIAyqH/adwLJdf4t1rStwZHhU+HR
         mDQK1jJQ5x40OBpktEuyYSUiUS/EOg82OmiMiNwA6oYlxuxPKOx9WQMIID8bytPthOwB
         1QZcRpNzukSA5QFSoRL4OuY25GWVg/qwH+jYhSudHAWdKpr8FwvxcNnVRkPOsJf8Y0jB
         UXe9mPXl8pSFdxOUZJvz2VGADF/50RQmvGgR2ioh7A7f3I2HiwSf45q2FyVpkBm7rmbM
         SPP1w7HUiJ7D6hFvyniTxf/MW/YZrnuCxRi/dfGzHzmZble925I1pUCw9SqXEnFKbicE
         O0qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550385; x=1798155185;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NsYK+yM6UeZkeikL95l5E10UebWbGng9mYcJMj19gPw=;
        b=B4c3XGzEaznCX5ulweo6zIMXjyTmMeV1Drq/X5WmlinJKCguakouaDPXvAjqCFlHpG
         GWOuMqZafyw2FTXpGoKNQAxEVSDuxg+Gw64ZpK6uGXhAZkyJGSrcLL7fw06g65gxs2ty
         WWdVo6FzoNnBLZ7uEbxqtR08uZLoQvV55JcFMpVLgn9wUTEy2j1CUUSC2JwCD2DtHorP
         Rr5QliizGxVZjHfW5jy7jDRGShjyaxsBlzmR+u8md35xXM24kGn03cHICgmpAQhUUF1M
         paw8kFVsyUNHb8GJSshg3yUh4CP2Xlc9SqfdmsDSph/jJKdN2dcsozhitAGtn6i5aqAy
         k1GQ==
X-Forwarded-Encrypted: i=1; AL+hErEUdppRJ0O73JMGT8rPbhk2vxpfXN+uq6NF0rbFEPw9reY9vZryaMq+o4hrsEsIHijXXvbH63FLZA==@kvack.org
X-Gm-Message-State: AB4q+uFh65kQpVSGZ5c4Pj64RrvwdHkcNRB1eTwfLUqwin8/j0z023Eh
	47pd04ezUTmT4gSpf6q03llrhBbJmJRAN3BLKT0mMTp3C6j4OJvgu7Q3crWrQLPzgF+cqNbF4Pq
	mClLtfAzsfQ==
X-Received: from ilben20-n1.prod.google.com ([2002:a05:6e02:5114:10b0:550:20ce:9237])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:c23c:b0:572:ab7c:3928
 with SMTP id 5614622812f47-582730c9349mr3304423b6e.38.1797550384333; Thu, 17
 Dec 2026 15:33:04 -0800 (PST)
Date: Thu, 17 Dec 2026 15:32:03 -0800
In-Reply-To: <cover.1797549893.git.bgardon@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <cover.1797549893.git.bgardon@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <9ff7c40599e09f72accac9c797120bb53ea5d54b.1797549893.git.bgardon@google.com>
Subject: [PATCH bpf-next v6 34/36] mm, bpf: introduce bpf_mem_cgroup_raise_max()
 kfunc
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
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: C4FF54000C
X-Stat-Signature: qbaapacxn1xtyemtx8dtnaub3smycsiy
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797550385-690941
X-HE-Meta: U2FsdGVkX19rdaECWWyk1Lxpci/4bsuUjjh4w8z1yA9KFzAGJ9dgt/ojZh6F1f5Txs4pvtrTtT2YI8AL7JlEDHZqGCjv9MVuF2bqylGUSjZyEqKmfuw9iRn8+gdj07DDHZfm0tBFslWHpVcJNNsHVnSEdmo9n2bcVZ097sKVyKnuPBGBB3XORjyhxn+OBMtrAN+eSPQPT1HZFPLH3NPg86OHrTyjDsNUYCbghJoV4ZO8sSP7hAnb3Gcb/r8KgLAuGXi/VrQfZH4qj1occqswSmWD3mO86Pkt7w/p3Cgzv26eC4VziuEhgWZQJVe9Nl4Iv2/hft9Vx8u/0t5l1uxVnQTxdlRNGos8yedaoV9utG/O2z6vlLTQQvCRrggHHsLVv0nE7DYdB6YmxKJixR2skc4iZUPzMco8wlvtQnxwsP7PEJaPDvzHs9anOa6Ba6T2xm2pAhatjdxYQCCS9q9AVcyjnIrUq0CIj4ZAZvRZFw/+wjcN/Z4uc3T3Mku8p6AIgIs4mw6T3i43JEaucOfV5VT8NWHdzsva4zmcCXq1yYkGbwK1As8ierUBgLtcKFWv4OKpj9zCqIGB2Bmcg1e5n2W66h1ZGC0xlwzUZP7uPgnB6EVJKXVHwxkyZsFxtWhebpiGw3FFgnsboWGezFBL11Wh/b7Z0+z+5s82FcNypYd2VNazhVygadL+O+OvBpydaLj0DBfcV8hhynPLKoiumsi8b/VbFksnvUSUIGF50kIeUXdsUgQnM8QDS1vZW3s6YS1TYotXg8YqdcypqDcCwjeYlWM4IHUiDm9Gyy7AgGcmipOOv2bUrulnF4lBwJKcrlYDDgHD2H2ujXX/IEWgoNQNKPpueTW6APWJ2DL32IyxMw1RTYmRQqHhjau/wbFhtjeMRR7uWutc5pqsZVBdZvoY/EFmmJCDRkg42Hk0W8kOK647/oGDgWZGVhotT5rxkFj1RcnI9jzRKQdkbPX
 u2nXxY9/
 9Xs23jISAE8lUPlaap3rnO5JErTyXR7TSHVmrvv2zsyJofp2ggxxqAiJFZaZL30Po01B5DdFgWw3w6uEDt2KRMZOs6l+qe9k+EeeO+dNc5VtxeBykpv2M014aelvitVDnytouB+I09QHB/NqH1qDr4PoKVcLg4t8cg3QKBFy9KjQQMQ/64vwaFEhLhq5DPoCHWVWouIYPpM9PZNqZwmGbfVsb3ECbzgrfpuY24UUtnafAgFLwCbNE260nRwu4kvJaC5rpS15uSm/zqccoiQ7auN9+Go/sYlT3YaNNmry34c+4UyriFN8a5CgOrZvE6huAQraaBwDXKaI5Po9CT7f1imt3gRtAVaZMr30ku8a54p46kuNtAwAahew7UDuiePAT8eZ0E2eTrVsa42FgUSaXWGxroFHUbWoEWctTOodCkzxWPif16W3K8l0p5vAibY3PDPgQPPaobUZIic8fw4BeW+Ggg30Cwj4OTpQbi5EY3lsKoTFdynZx2p90+iqrkRgPx4GaVo32Wuxvde5m4T8L51o8wQ13PFz3SLCfPWm4j5YeOyjBFz9Nve07Ft5p/Yk4ME+x5EDkWfuqceog0M0EiCVg0dExs3Yt4yTLRaBjIwa0sHr9+eUFPET8ikEF1UgkgXqHDmgWEHatfO8a70VCzGWtz6pDWtW50dUNTvzvftbiiH86egvAGivuHbXm/9f/dU2ABBkT7Bl9qaYJnhgtnaDCaK/XkJiamLH1G9vzmjFeZO8i/ILkYgqf8f+DP/utqEgG/B6d2w2zmUTsMwfRBUhrBKwKCviiYZHJJlhaj5Q8uIrEIGvFzdISkZU+ftq5amMC6lBfnUk+3tT+EflUjBYNrmStwAZLCLVypgPWwqPvIfsXUOJWJ7J+6jIWJ8fFkrPcU7ubp1EC4M9a4c3WGuUT78Z34sm4TmJMqZDd9zYuBW+LGoNXQpA68FGV0vBXEJsDZLviFhe3xUk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Allow bpf_oom_ops handlers and proactive SYSCALL/PSI programs to resolve
memory cgroup pressure by increasing a non-root cgroup's memory.max
limit via bpf_mem_cgroup_raise_max(memcg, max_bytes).

This kfunc is kept in the series (per Michal Hocko's v3 suggestion) as a
building block for custom BPF OOM policies, though it is not yet
integrated into any of the built-in BPF OOMd policies.

Only strictly higher limits are permitted so updating memory.max never
triggers synchronous reclaim or recursive OOMs while oom_lock is held.
On cgroup v2 the update uses try_cmpxchg(); on cgroup v1,
memcg1_raise_max() uses mutex_trylock(&memcg_max_mutex) (returning
-EBUSY on contention to avoid inverting with cpu_hotplug_lock under
oom_lock), enforces memory.max <= memsw.max, and wakes waiters via
memcg1_oom_recover().

The kfunc is registered with KF_SLEEPABLE (avoiding softirq deadlocks
on cgwb_domain.lock, interrupt-context mutex_trylock() on cgroup v1,
and PREEMPT_RT sleeping spinlocks) and allowlisted in
bpf_oom_sleepable_kfuncs for BPF_PROG_TYPE_SYSCALL, bpf_oom_ops
(BPF_PROG_TYPE_STRUCT_OPS), and tp_btf/psi_avgs_work_tp
(BPF_PROG_TYPE_TRACING, via sleepable bpf_wq/bpf_task_work callbacks),
each gated by a filter requiring CAP_SYS_ADMIN.

When invoked from handle_out_of_memory() returning > 0,
try_charge_memcg() immediately retries against the expanded limit and
succeeds without terminating any task.

Suggested-by: Michal Hocko <mhocko@suse.com>
Signed-off-by: Ben Gardon <bgardon@google.com>
---
v5 -> v6:
- Moved after the PSI policy patches and noted the kfunc is not yet
  integrated into any built-in BPF OOMd policy.
- Pulled the tp_btf/psi_avgs_work_tp registration hunk verbatim from
  "mm, bpf: allow calling bpf_out_of_memory() from a PSI tracepoint" so
  reordering preserves bisectability.
- Marked bpf_mem_cgroup_raise_max KF_SLEEPABLE and allowlisted it in
  bpf_oom_sleepable_kfuncs.

v4 -> v5:
- Restricted bpf_mem_cgroup_raise_max to BPF_PROG_TYPE_SYSCALL,
  bpf_oom_ops, and tp_btf/psi_avgs_work_tp with CAP_SYS_ADMIN filters
  (instead of BPF_PROG_TYPE_UNSPEC).
- Use mutex_trylock(&memcg_max_mutex) in memcg1_raise_max() (returning
  -EBUSY on contention) to avoid a lock ordering inversion with
  cpu_hotplug_lock under oom_lock.
---
 include/linux/memcontrol.h |   7 ++
 mm/bpf_memcontrol.c        | 128 ++++++++++++++++++++++++++++++++++++-
 mm/bpf_oom.c               |   1 +
 mm/memcontrol-v1.c         |  17 +++++
 mm/memcontrol-v1.h         |   6 ++
 mm/memcontrol.c            |  38 +++++++++++
 6 files changed, 196 insertions(+), 1 deletion(-)

diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
index 234da9b472fd..8e6fa4e5bec3 100644
--- a/include/linux/memcontrol.h
+++ b/include/linux/memcontrol.h
@@ -1012,6 +1012,7 @@ void mod_memcg_lruvec_state(struct lruvec *lruvec,
 			    enum node_stat_item idx, int val);
 
 void mem_cgroup_flush_stats(struct mem_cgroup *memcg);
+int mem_cgroup_raise_max(struct mem_cgroup *memcg, unsigned long max_pages);
 void mem_cgroup_flush_stats_ratelimited(struct mem_cgroup *memcg);
 
 void mod_lruvec_kmem_state(void *p, enum node_stat_item idx, int val);
@@ -1549,6 +1550,12 @@ static inline bool mem_cgroup_task_in_hierarchy(struct task_struct *task,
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
index d8f579c28560..4e3f13cbf0a2 100644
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
@@ -225,6 +248,10 @@ BTF_KFUNCS_START(bpf_memcontrol_reclaim_kfuncs)
 BTF_ID_FLAGS(func, bpf_proactive_reclaim, KF_SLEEPABLE)
 BTF_KFUNCS_END(bpf_memcontrol_reclaim_kfuncs)
 
+BTF_KFUNCS_START(bpf_memcontrol_raise_max_kfuncs)
+BTF_ID_FLAGS(func, bpf_mem_cgroup_raise_max, KF_SLEEPABLE)
+BTF_KFUNCS_END(bpf_memcontrol_raise_max_kfuncs)
+
 static const struct btf_kfunc_id_set bpf_memcontrol_kfunc_set = {
 	.owner          = THIS_MODULE,
 	.set            = &bpf_memcontrol_kfuncs,
@@ -235,6 +262,80 @@ static const struct btf_kfunc_id_set bpf_memcontrol_reclaim_kfunc_set = {
 	.set            = &bpf_memcontrol_reclaim_kfuncs,
 };
 
+static int bpf_memcg_raise_max_syscall_filter(const struct bpf_prog *prog,
+					      u32 kfunc_id)
+{
+	if (!btf_id_set8_contains(&bpf_memcontrol_raise_max_kfuncs, kfunc_id))
+		return 0;
+
+	if (!capable(CAP_SYS_ADMIN))
+		return -EPERM;
+
+	return 0;
+}
+
+static const struct btf_kfunc_id_set bpf_memcontrol_raise_max_syscall_set = {
+	.owner          = THIS_MODULE,
+	.set            = &bpf_memcontrol_raise_max_kfuncs,
+	.filter         = bpf_memcg_raise_max_syscall_filter,
+};
+
+#ifdef CONFIG_CGROUP_BPF
+BTF_ID_LIST_SINGLE(bpf_memcg_oom_ops_ids, struct, bpf_oom_ops)
+
+static int bpf_memcg_raise_max_ops_filter(const struct bpf_prog *prog,
+					  u32 kfunc_id)
+{
+	if (!btf_id_set8_contains(&bpf_memcontrol_raise_max_kfuncs, kfunc_id))
+		return 0;
+
+	if (!capable(CAP_SYS_ADMIN))
+		return -EPERM;
+
+	if (prog->type == BPF_PROG_TYPE_STRUCT_OPS &&
+	    bpf_memcg_oom_ops_ids[0] &&
+	    prog->aux->attach_btf_id == bpf_memcg_oom_ops_ids[0])
+		return 0;
+
+	return -EACCES;
+}
+
+static const struct btf_kfunc_id_set bpf_memcontrol_raise_max_ops_set = {
+	.owner          = THIS_MODULE,
+	.set            = &bpf_memcontrol_raise_max_kfuncs,
+	.filter         = bpf_memcg_raise_max_ops_filter,
+};
+#endif /* CONFIG_CGROUP_BPF */
+
+#if defined(CONFIG_PSI) && defined(CONFIG_BPF_EVENTS)
+BTF_ID_LIST_SINGLE(bpf_memcg_psi_tp_ids, typedef, btf_trace_psi_avgs_work_tp)
+
+static int bpf_memcg_raise_max_tp_filter(const struct bpf_prog *prog,
+					 u32 kfunc_id)
+{
+	if (!btf_id_set8_contains(&bpf_memcontrol_raise_max_kfuncs, kfunc_id))
+		return 0;
+
+	if (!capable(CAP_SYS_ADMIN))
+		return -EPERM;
+
+	if (prog->type == BPF_PROG_TYPE_TRACING &&
+	    prog->expected_attach_type == BPF_TRACE_RAW_TP &&
+	    !prog->aux->dst_prog &&
+	    bpf_memcg_psi_tp_ids[0] &&
+	    prog->aux->attach_btf_id == bpf_memcg_psi_tp_ids[0])
+		return 0;
+
+	return -EACCES;
+}
+
+static const struct btf_kfunc_id_set bpf_memcontrol_raise_max_tp_set = {
+	.owner          = THIS_MODULE,
+	.set            = &bpf_memcontrol_raise_max_kfuncs,
+	.filter         = bpf_memcg_raise_max_tp_filter,
+};
+#endif /* CONFIG_PSI && CONFIG_BPF_EVENTS */
+
 static int __init bpf_memcontrol_init(void)
 {
 	int err;
@@ -248,8 +349,33 @@ static int __init bpf_memcontrol_init(void)
 
 	err = register_btf_kfunc_id_set(BPF_PROG_TYPE_SYSCALL,
 					&bpf_memcontrol_reclaim_kfunc_set);
-	if (err)
+	if (err) {
 		pr_warn("error registering bpf reclaim kfuncs: %d\n", err);
+		return err;
+	}
+
+	err = register_btf_kfunc_id_set(BPF_PROG_TYPE_SYSCALL,
+					&bpf_memcontrol_raise_max_syscall_set);
+	if (err) {
+		pr_warn("error registering bpf raise_max syscall kfuncs: %d\n", err);
+		return err;
+	}
+
+#ifdef CONFIG_CGROUP_BPF
+	err = register_btf_kfunc_id_set(BPF_PROG_TYPE_STRUCT_OPS,
+					&bpf_memcontrol_raise_max_ops_set);
+	if (err) {
+		pr_warn("error registering bpf raise_max struct_ops kfuncs: %d\n", err);
+		return err;
+	}
+#endif
+
+#if defined(CONFIG_PSI) && defined(CONFIG_BPF_EVENTS)
+	err = register_btf_kfunc_id_set(BPF_PROG_TYPE_TRACING,
+					&bpf_memcontrol_raise_max_tp_set);
+	if (err)
+		pr_warn("error registering bpf raise_max tracing kfuncs: %d\n", err);
+#endif
 
 	return err;
 }
diff --git a/mm/bpf_oom.c b/mm/bpf_oom.c
index 5ae6c10caef8..8c8b5cc3b19b 100644
--- a/mm/bpf_oom.c
+++ b/mm/bpf_oom.c
@@ -129,6 +129,7 @@ static bool bpf_oom_ops_is_valid_access(int off, int size,
 BTF_SET_START(bpf_oom_sleepable_kfuncs)
 BTF_ID(func, bpf_mem_cgroup_flush_stats)
 BTF_ID(func, bpf_oom_kill_process)
+BTF_ID(func, bpf_mem_cgroup_raise_max)
 BTF_SET_END(bpf_oom_sleepable_kfuncs)
 
 static bool bpf_oom_is_kfunc_allowed(const struct bpf_prog *prog,
diff --git a/mm/memcontrol-v1.c b/mm/memcontrol-v1.c
index b7f286888507..f56542e47c57 100644
--- a/mm/memcontrol-v1.c
+++ b/mm/memcontrol-v1.c
@@ -1418,6 +1418,23 @@ void vmpressure_unregister_event(struct mem_cgroup *memcg,
 
 static DEFINE_MUTEX(memcg_max_mutex);
 
+int memcg1_raise_max(struct mem_cgroup *memcg, unsigned long max_pages)
+{
+	int ret = 0;
+
+	if (!mutex_trylock(&memcg_max_mutex))
+		return -EBUSY;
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
index ec5acc3f8303..ecbf5368ea93 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -5032,6 +5032,44 @@ static int memory_max_show(struct seq_file *m, void *v)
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
2.98.0.rc1.299.g237ac43ce3-goog


