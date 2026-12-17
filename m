Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E1EF7606A323
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 23:34:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UemEWxJ7
Received: by kanga.kvack.org (Postfix)
	id 5AF1F6B0623; Thu, 17 Dec 2026 18:32:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 539A16B0624; Thu, 17 Dec 2026 18:32:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3B2356B0625; Thu, 17 Dec 2026 18:32:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id E5DAD6B0624
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:32:55 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 0ECB112048B
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:32:52 +0000 (UTC)
X-FDA: 85555077384.07.18D7C98
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	by imf26.hostedemail.com (Postfix) with ESMTP id 4F60114000C
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:32:50 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=UemEWxJ7;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf26.hostedemail.com: domain of 3IHEkawcKCPMWbVmYjibjjbgZ.Xjhgdips-hhfqVXf.jmb@flex--bgardon.bounces.google.com designates 209.85.167.197 as permitted sender) smtp.mailfrom=3IHEkawcKCPMWbVmYjibjjbgZ.Xjhgdips-hhfqVXf.jmb@flex--bgardon.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797550370;
	b=ccW9/92WeRS8iZHzm0FW6GbPmRMGQtt1H3L8BebFaSD2cxHtpD6emPcK0Jz4468H558bhb
	4fIVW1tgaRxOZI5tkrcu6z9zBMGgzxSe7zQWdSwXEie+9y0dGMItSGyDKKyBAjLagqninV
	9u7L7prQcGN4N1bqCTJQJfjzLg597no=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797550370;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4hoswmvrn4Cg2r/BuapSOUUdrWqQ9ozViz1Hx2vcPGk=;
	b=JbqoEbR1TT6Y2F4XhIx9HckllBjFpo/eDtS/Qmo3ZjVzGqf52eUd1Axx1i/2hZ3Ex0Mcw/
	kl5STftHOzhV0bvU5NVzOup0GQhzjcrTtr9TXMfD/LuhrCXUXXcU2c1IVY1kemyRDObrO2
	yEitCCsuWY4UVzH17S9/dL1OGPmqs5E=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=UemEWxJ7;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf26.hostedemail.com: domain of 3IHEkawcKCPMWbVmYjibjjbgZ.Xjhgdips-hhfqVXf.jmb@flex--bgardon.bounces.google.com designates 209.85.167.197 as permitted sender) smtp.mailfrom=3IHEkawcKCPMWbVmYjibjjbgZ.Xjhgdips-hhfqVXf.jmb@flex--bgardon.bounces.google.com
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4cbf700ddccso1309406b6e.0
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:32:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797550369; x=1798155169; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4hoswmvrn4Cg2r/BuapSOUUdrWqQ9ozViz1Hx2vcPGk=;
        b=UemEWxJ74xfAK/iDEuq8xpfd7J3d05DOpxcm+4h1i5yBippM581VhsaYYl52kBLkZK
         YC2Gpx5pBQtXWB8BbR2kdqxx4/+C7VSra8rp17Nhusro+es3+4O6oS1h8IqaHzmX9BGt
         xLvdT5MJcbw84ZzAj0608wbql+qswJUryt1VYUwca6E8ABQ3KK7Nv4w7wqV9lJS3t/+j
         6moCXBVDt9aafDQjf3GJXgPYcAHi+seezIwia3cDxQ2lWE/VmLSZv90rY93RuPt5qYRZ
         XVe97x/KVMySSDWTEL6eUfLI8vkU5MlEHcivyLmLmR590f0vXEYq9VnA/sBzJwSFRq7L
         5VAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550369; x=1798155169;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4hoswmvrn4Cg2r/BuapSOUUdrWqQ9ozViz1Hx2vcPGk=;
        b=JG85XaEa2pz92bCYkTuOJo02aIab/Vs/RaMjDoKTiJOCCCNmHjn8m3tQhKHGLefT4q
         +0aOd5Dk6tSIsKiOvVpMKV/aW6K+9YGa/COk2fr1KZ9ZPeHZUQXgXuylM6Am1e8gEGyq
         5+ADRQwYDgIXG/J6/oEWXjeY5ecdaZpsGB+RLkSO+P2lOKrXwzp5bXHNk6AbMPVJp8X3
         D3WkPlnATvjzH8HvgU9kjZ9U+Aa4OdythZrGi9qKgqZZfwuPl7RSiTfp/q0TmfP9W+7C
         mzdwlpRjHn+bJRSZfJdxSwEY5EQtKp7UuMnhS5Z7kOzAFoZIx/Do+lXjObY4kHAfXIsV
         P8lg==
X-Forwarded-Encrypted: i=1; AL+hErE7jSjeY2zjVnD0NeJ4Od4zY1oxXyCqdNgvDNZW09k3TDJkiOGzuh1fraHqNmICdXFmJKdoVAI6ig==@kvack.org
X-Gm-Message-State: AB4q+uGX1NuTpvNRsSJGUltcVBsmcAMmPe4SUODvayS5Q66G/3r6xmVD
	iIWxj1uM1ubgbadIEWmqzfFA3ltVEP7thDRJlStgSBBew553yDfcnbW/+PmYIMrCKpUvjUg8MSR
	Epz4Vm9iyNQ==
X-Received: from jajv18-n2.prod.google.com ([2002:a05:6639:412:20b0:624:aad3:78d4])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:151f:b0:580:4e95:e939
 with SMTP id 5614622812f47-58271a1bcaemr2610781b6e.26.1797550368843; Thu, 17
 Dec 2026 15:32:48 -0800 (PST)
Date: Thu, 17 Dec 2026 15:31:51 -0800
In-Reply-To: <cover.1797549893.git.bgardon@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <cover.1797549893.git.bgardon@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <669265cec6ef1c346e2ba018d7bbdc2d1becd594.1797549893.git.bgardon@google.com>
Subject: [PATCH bpf-next v6 22/36] bpf, preload, oomd: account for clean file
 cache in threshold policy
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
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: 1bf6hsgmqyuj86zyj7365pqx8e3yry6r
X-Rspamd-Queue-Id: 4F60114000C
X-HE-Tag: 1797550370-180952
X-HE-Meta: U2FsdGVkX19PF/bfvJPUilnZzh3ZC8Sc1+SN74HS8cvwQpwQd4OnYOPgYTIztrWzfv/x1dWgKhJnmdEz2ENDmrpeot52mK/8FGcXO2zL0CHFTPV2Cbk1D+Je675Y+ujf0oVTiZNpbP/h+PX4t7GuNm7Tl7qmd6s73OO54Qqe9LAVWMlb0iC8ihIlFx8VuuQFaVTVX317wAn0xEl2FDc4dpzuQ+PgxwYfBhR0UDCxA4JDt8xVxTSvMewXsZEOAfKL0iQcHxpNhLW5CBh+xNVNQ+2kie8olKmrvw7fPDfZtFKLGD8u3wFwFAnOH7YuUCpV/+GjR0ZpjeugwZFzgNjlOcXMPW+HzpxqEaFLh2qdzXKJmZWQoI9wXXN7LTp4oz6dlNc/9g9ARBVbjsO5LuvttmlfGOAVY/Em1hFogdMshV/QgWlofwJ6dLBhcvNKEUJkYPNRMuw3mqb2JVtKiV6fBu0ETf9cA6Pb7S+3yzeDe8ZGZCXeBWyO8SISZyG3C9Q6Cx8hXPHzZgzXgLj699GxMoUm0VuG0GNtgrVRpomhJZEmJnnqaO1Cwq4/1rfPGj2VEoKyZ7cTVtOa+Cc6l1uDYONfqyNEHjIcJzRnBBAZMMSfnZrZWC6Hw1FQnx/yV2RIstrR+sZtxNK7bJC8IVAfxnS63n3VEAY9NWMqnHGxDMdB7Rr5jE3xkPAGS0k8b5ivk93lW/xpmOP6a17sN45t7/ljGiO9y5xhzzc3jGUz4fanN8pXM7M46SzrbHFu5zlzXYVIqiShRydsp8t+WA+xS+xGYb8Nt1O2guEEDwM3iligdjaaNxVqWpPEjcrl0YtTaXsujrt0Ppk8wwZ+XSl3qp+QzLWSP0klbLY+CmQp5F747M0BxnZmWmw8ryR7hi/AveRfIEWrklqOkKvdHSzxLERoM9lXqh9aiC8ojQs4hj1WO3lpP6sPRqJ/RKxOliZnd2iNtotP970oPoROnXk
 dXawEBp8
 newGY58I4nQ0PAaAXB5f8S6bK5JXvkQ5uXfxMrGV470tKfbZdz/x9j76FCKSifuuRGgtQ2o4x3J905w46Vz9RLOY/rMdsawJ48jA52jxiRBR4pjUgiTPBKZKXj6EJA1A1NHHrWk1VupuWIMQ3CFA7LHmfNCHP5ZZu9LK323xSgx17WB0PCIr37WW3apgCVM53fZBIgw3uMvhInOhdK34b1z8hLKAI2xfqSXMcsQ4rKLCiOhhXuDDBGMEwo4u619qMoqnQ5e6NhdHanKBygSBYduZ+lowybcEdhJL0bgSNA6Hv2Lg79qL8vNepMgIgmqS5HiUMOxReDkjvaTzHgyzNeD3VdcnopPU/qqq/fl6RgqTVU9kvW17/8VcJ7bmBzYNv0GKnmTSahdkQlYGbdAEEzCBszGA6dGps5vQ8/toa+LaxcVwqZ1aLOmSrn+XM3zEWAyDZ0BLtRADtbvVyOvZMQOEbfJ5sHSePlIqhX/5sWCGwqMx0uFggI7udYt/XRg/7uhdsLn7bvDSZNF9jTETwElEbgY39Dj6fsdgHYDv/DiaoSGpz5lLJP12Ihmyy4hcskDZyqGA85NRBq3dnYMCrOegfDVptti+LvpsZJfPyzAYTH5KkMFxnd2R4CH7/3UAXSGM77Dw5rHir3C2do3ptxvCnNyp+JrdlarsCvxqrocCZWc9lwqCztLGS6rgq2HGxdQwbHC3+3vnWIjuztM/piUJw2uQ3Y0/O9N/fAggVpbYyDGfb+x+SigFmRKeO5AVoNuT6ANmiy9uEipTPgxPpB9rcc3RuefVCRJoVFL9cgEriV5fhmHIVy9hLUQwPwzHyjbGeLXS+cB5zKe5YOvFnUpm+aAk7IrIJL2ZQ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Measuring available memory from NR_FREE_PAGES (global) or raw
memory.max - memory.current (memcg) alone underestimates headroom on
cache-warm hosts and triggers unnecessary proactive OOM kills under
normal file I/O.

Credit clean evictable filesystem page cache in base_free_bytes():
- Global mode (base_cgid == 0 or no capped ancestor):
  NR_FREE_PAGES + max(0, NR_INACTIVE_FILE + NR_ACTIVE_FILE -
                         NR_FILE_DIRTY - NR_WRITEBACK)
  read from vm_zone_stat and vm_node_stat (32/64-bit safe).
- Scoped memcg mode (finite memory.max on self or ancestor):
  min across capped ancestors of
  max(0, limit - max(0, usage - memcg_clean_file_bytes(m)))
  using bpf_mem_cgroup_page_state(), flushing memcg rstat via
  bpf_mem_cgroup_flush_stats() in sleepable reclaim_wq_cb() before
  re-checking headroom.

Summing both active and inactive file LRUs handles MGLRU 2-generation
collapse while excluding tmpfs/shmem (anon LRUs), dirty/writeback
pages, and unevictable pages. Add the clean_file_cache_credited
subtest to test_oomd_threshold.c.

Signed-off-by: Ben Gardon <bgardon@google.com>
---
v5 -> v6:
- New patch crediting clean evictable file page cache in oomd_threshold.
---
 kernel/bpf/preload/oomd/oomd_threshold.bpf.c  | 164 ++++++++++++++--
 .../bpf/prog_tests/test_oomd_threshold.c      | 175 ++++++++++++++++++
 2 files changed, 319 insertions(+), 20 deletions(-)

diff --git a/kernel/bpf/preload/oomd/oomd_threshold.bpf.c b/kernel/bpf/preload/oomd/oomd_threshold.bpf.c
index ca9ceddaffe8..8e2c3289a6cd 100644
--- a/kernel/bpf/preload/oomd/oomd_threshold.bpf.c
+++ b/kernel/bpf/preload/oomd/oomd_threshold.bpf.c
@@ -2,12 +2,13 @@
 /*
  * BPF OOMd proactive free memory threshold trigger policy.
  *
- * Polls free memory every 1 second in a non-sleepable bpf_timer callback.
- * When free memory drops below free_mem_target (in bytes), schedules a
- * sleepable bpf_wq callback to declare a proactive OOM via
- * bpf_out_of_memory() on the policy's base memcg (or globally when base_cgid
- * is 0). Victim selection and termination are delegated to the attached
- * bpf_oom_ops policy (such as oomd_reactive).
+ * Polls available memory (free memory plus clean evictable file page cache)
+ * every 1 second in a non-sleepable bpf_timer callback. When available memory
+ * drops below free_mem_target (in bytes), schedules a sleepable bpf_wq
+ * callback to flush memcg stats, re-check headroom, and declare a proactive
+ * OOM via bpf_out_of_memory() on the policy's base memcg (or globally when
+ * base_cgid is 0). Victim selection and termination are delegated to the
+ * attached bpf_oom_ops policy (such as oomd_reactive).
  */
 #include <stdint.h>
 #include "oomd_common.bpf.h"
@@ -21,7 +22,18 @@ enum zone_stat_item {
 	NR_FREE_PAGES,
 };
 
+enum node_stat_item {
+	NR_INACTIVE_FILE,
+	NR_ACTIVE_FILE,
+	NR_FILE_DIRTY,
+	NR_WRITEBACK,
+};
+
 extern const char vm_zone_stat __ksym __weak;
+extern const char vm_node_stat __ksym __weak;
+
+unsigned long bpf_mem_cgroup_page_state(struct mem_cgroup *memcg, int idx) __ksym;
+void bpf_mem_cgroup_flush_stats(struct mem_cgroup *memcg) __ksym;
 
 /*
  * Atomic trigger configuration: target free memory in bytes (0 disables
@@ -127,6 +139,116 @@ static __always_inline int oomd_read_memcg_max(struct mem_cgroup *memcg,
 	return err;
 }
 
+static __always_inline int read_vm_stat_pages(const char *arr, __u32 index,
+					      __u32 long_sz, __s64 *out_pages)
+{
+	int err;
+
+	if (long_sz == 4) {
+		__s32 pages32 = 0;
+
+		err = bpf_probe_read_kernel(&pages32, sizeof(pages32),
+					    arr + index * sizeof(pages32));
+		if (!err)
+			*out_pages = pages32;
+	} else {
+		__s64 pages64 = 0;
+
+		err = bpf_probe_read_kernel(&pages64, sizeof(pages64),
+					    arr + index * sizeof(pages64));
+		if (!err)
+			*out_pages = pages64;
+	}
+	return err;
+}
+
+static __always_inline __u64 host_node_stat_bytes(__u32 index, __u64 page_size,
+						  __u32 long_sz)
+{
+	__s64 pages = 0;
+
+	if (read_vm_stat_pages(&vm_node_stat, index, long_sz, &pages) ||
+	    pages <= 0)
+		return 0;
+	return (__u64)pages * page_size;
+}
+
+/*
+ * Host-wide clean evictable file page cache in bytes:
+ *   max(0, NR_INACTIVE_FILE + NR_ACTIVE_FILE - NR_FILE_DIRTY - NR_WRITEBACK)
+ * Summing both active and inactive file LRUs handles MGLRU 2-generation
+ * collapse while excluding tmpfs/shmem (anon LRUs) and unevictable pages.
+ */
+static __always_inline __u64 host_clean_file_bytes(__u64 page_size,
+						   __u32 long_sz)
+{
+	__u64 file_lru = 0, dirty_wb = 0;
+
+	if (!bpf_ksym_exists(&vm_node_stat))
+		return 0;
+
+	if (bpf_core_enum_value_exists(enum node_stat_item, NR_INACTIVE_FILE))
+		file_lru += host_node_stat_bytes(
+			bpf_core_enum_value(enum node_stat_item,
+					    NR_INACTIVE_FILE),
+			page_size, long_sz);
+	if (bpf_core_enum_value_exists(enum node_stat_item, NR_ACTIVE_FILE))
+		file_lru += host_node_stat_bytes(
+			bpf_core_enum_value(enum node_stat_item,
+					    NR_ACTIVE_FILE),
+			page_size, long_sz);
+	if (bpf_core_enum_value_exists(enum node_stat_item, NR_FILE_DIRTY))
+		dirty_wb += host_node_stat_bytes(
+			bpf_core_enum_value(enum node_stat_item, NR_FILE_DIRTY),
+			page_size, long_sz);
+	if (bpf_core_enum_value_exists(enum node_stat_item, NR_WRITEBACK))
+		dirty_wb += host_node_stat_bytes(
+			bpf_core_enum_value(enum node_stat_item, NR_WRITEBACK),
+			page_size, long_sz);
+
+	return file_lru > dirty_wb ? file_lru - dirty_wb : 0;
+}
+
+static __always_inline __u64 memcg_stat_bytes(struct mem_cgroup *memcg,
+					      __u32 index, __u32 long_sz)
+{
+	__u64 err_sentinel = long_sz == 4 ? (__u64)UINT32_MAX : ~0ULL;
+	__u64 bytes = bpf_mem_cgroup_page_state(memcg, (int)index);
+
+	return bytes == err_sentinel ? 0 : bytes;
+}
+
+static __always_inline __u64 memcg_clean_file_bytes(struct mem_cgroup *memcg,
+						    __u32 long_sz)
+{
+	__u64 file_lru = 0, dirty_wb = 0;
+
+	if (bpf_core_enum_value_exists(enum node_stat_item, NR_INACTIVE_FILE))
+		file_lru += memcg_stat_bytes(
+			memcg,
+			bpf_core_enum_value(enum node_stat_item,
+					    NR_INACTIVE_FILE),
+			long_sz);
+	if (bpf_core_enum_value_exists(enum node_stat_item, NR_ACTIVE_FILE))
+		file_lru += memcg_stat_bytes(
+			memcg,
+			bpf_core_enum_value(enum node_stat_item,
+					    NR_ACTIVE_FILE),
+			long_sz);
+	if (bpf_core_enum_value_exists(enum node_stat_item, NR_FILE_DIRTY))
+		dirty_wb += memcg_stat_bytes(
+			memcg,
+			bpf_core_enum_value(enum node_stat_item, NR_FILE_DIRTY),
+			long_sz);
+	if (bpf_core_enum_value_exists(enum node_stat_item, NR_WRITEBACK))
+		dirty_wb += memcg_stat_bytes(
+			memcg,
+			bpf_core_enum_value(enum node_stat_item, NR_WRITEBACK),
+			long_sz);
+
+	return file_lru > dirty_wb ? file_lru - dirty_wb : 0;
+}
+
 static __always_inline int base_free_bytes(struct mem_cgroup *memcg,
 					   __u64 *out_free)
 {
@@ -157,8 +279,12 @@ static __always_inline int base_free_bytes(struct mem_cgroup *memcg,
 			if (!oomd_read_memcg_max(m, long_sz, &max) &&
 			    max < pc_max) {
 				__u64 usage = bpf_mem_cgroup_usage(m);
+				__u64 clean = memcg_clean_file_bytes(m, long_sz);
+				__u64 non_reclaimable = usage > clean ?
+							usage - clean : 0;
 				__u64 limit = max * page_size;
-				__u64 avail = limit > usage ? limit - usage : 0;
+				__u64 avail = limit > non_reclaimable ?
+					      limit - non_reclaimable : 0;
 
 				if (!has_limit || avail < min_free) {
 					min_free = avail;
@@ -179,22 +305,12 @@ static __always_inline int base_free_bytes(struct mem_cgroup *memcg,
 		return -ENOENT;
 
 	index = bpf_core_enum_value(enum zone_stat_item, NR_FREE_PAGES);
-	if (long_sz == 4) {
-		__s32 pages32 = 0;
-
-		err = bpf_probe_read_kernel(&pages32, sizeof(pages32),
-					    &vm_zone_stat +
-					    index * sizeof(pages32));
-		pages = pages32;
-	} else {
-		err = bpf_probe_read_kernel(&pages, sizeof(pages),
-					    &vm_zone_stat +
-					    index * sizeof(pages));
-	}
+	err = read_vm_stat_pages(&vm_zone_stat, index, long_sz, &pages);
 	if (err)
 		return err;
 
-	*out_free = pages > 0 ? (__u64)pages * page_size : 0;
+	*out_free = (pages > 0 ? (__u64)pages * page_size : 0) +
+		    host_clean_file_bytes(page_size, long_sz);
 	return 0;
 }
 
@@ -216,6 +332,14 @@ static int reclaim_wq_cb(void *map, int *key, void *value)
 	base = resolve_base_memcg(base_id);
 	if (base_id && !base)
 		goto rearm;
+	if (base) {
+		struct mem_cgroup *root = bpf_get_root_mem_cgroup();
+
+		if (root) {
+			bpf_mem_cgroup_flush_stats(root);
+			bpf_put_mem_cgroup(root);
+		}
+	}
 	if (base_free_bytes(base, &free_bytes) || free_bytes >= target) {
 		if (base)
 			bpf_put_mem_cgroup(base);
diff --git a/tools/testing/selftests/bpf/prog_tests/test_oomd_threshold.c b/tools/testing/selftests/bpf/prog_tests/test_oomd_threshold.c
index af88394cb0ad..b2f8e3457d1e 100644
--- a/tools/testing/selftests/bpf/prog_tests/test_oomd_threshold.c
+++ b/tools/testing/selftests/bpf/prog_tests/test_oomd_threshold.c
@@ -77,6 +77,37 @@ static unsigned long long read_cg_usage(const char *rel_path)
 	return strtoull(buf, NULL, 10);
 }
 
+static unsigned long long read_cg_stat(const char *rel_path, const char *name)
+{
+	char stat_buf[8192] = {};
+	char needle[64];
+	char *p;
+
+	if (read_cgroup_file(rel_path, "memory.stat", stat_buf,
+			     sizeof(stat_buf) - 1))
+		return 0;
+
+	snprintf(needle, sizeof(needle), "\n%s ", name);
+	p = strstr(stat_buf, needle);
+	if (p)
+		return strtoull(p + strlen(needle), NULL, 10);
+
+	snprintf(needle, sizeof(needle), "%s ", name);
+	if (!strncmp(stat_buf, needle, strlen(needle)))
+		return strtoull(stat_buf + strlen(needle), NULL, 10);
+	return 0;
+}
+
+static unsigned long long read_cg_clean_file(const char *rel_path)
+{
+	unsigned long long file_lru = read_cg_stat(rel_path, "inactive_file") +
+				      read_cg_stat(rel_path, "active_file");
+	unsigned long long dirty_wb = read_cg_stat(rel_path, "file_dirty") +
+				      read_cg_stat(rel_path, "file_writeback");
+
+	return file_lru > dirty_wb ? file_lru - dirty_wb : 0;
+}
+
 static unsigned long long base_free_bytes(void)
 {
 	unsigned long long usage = read_cg_usage(TEST_BASE_CG);
@@ -627,6 +658,148 @@ static void test_oom_group_and_reactive_allocation_oom(void)
 	ctx_cleanup(&ctx);
 }
 
+static void test_clean_file_cache_credited(void)
+{
+	struct threshold_ctx ctx;
+	struct holder anon_h;
+	char cache_path[128], pbuf[32], c;
+	int cache_fd = -1, stats_fd, cfg_fd;
+	int start_pipe[2] = { -1, -1 };
+	int ready_pipe[2] = { -1, -1 };
+	pid_t parent_pid = getpid();
+	pid_t cache_pid = -1;
+	unsigned long long raw_free, clean_file, target;
+	__u64 base_ticks;
+
+	if (ctx_setup(&ctx, false))
+		return;
+	holder_init(&anon_h);
+	stats_fd = bpf_map__fd(ctx.skel->maps.stats);
+	cfg_fd = bpf_map__fd(ctx.skel->maps.config);
+
+	if (spawn_holder(&anon_h, "anon_cg", 32 * MB, 0))
+		goto out;
+
+	snprintf(cache_path, sizeof(cache_path), "%s/cache_cg", TEST_BASE_CG);
+	cache_fd = create_and_get_cgroup(cache_path);
+	if (!ASSERT_GE(cache_fd, 0, "create_cache_cg"))
+		goto out;
+
+	if (!ASSERT_OK(pipe(start_pipe), "start_pipe") ||
+	    !ASSERT_OK(pipe(ready_pipe), "ready_pipe"))
+		goto out;
+
+	cache_pid = fork();
+	if (!ASSERT_GE(cache_pid, 0, "fork_cache_holder"))
+		goto out;
+	if (cache_pid == 0) {
+		struct stat st;
+		size_t page_sz = (size_t)getpagesize();
+		size_t len, off;
+		void *map = MAP_FAILED;
+		int fd;
+
+		if (prctl(PR_SET_PDEATHSIG, SIGKILL) < 0 ||
+		    getppid() != parent_pid)
+			_exit(1);
+		close(start_pipe[1]);
+		close(ready_pipe[0]);
+		if (read(start_pipe[0], &c, 1) != 1)
+			_exit(1);
+
+		fd = open("/proc/self/exe", O_RDONLY);
+		if (fd >= 0 && !fstat(fd, &st) && st.st_size > 0) {
+			len = (size_t)st.st_size;
+			if (len > 16UL * MB)
+				len = 16UL * MB;
+			len &= ~(page_sz - 1);
+			if (len > 0) {
+				posix_fadvise(fd, 0, len, POSIX_FADV_DONTNEED);
+				map = mmap(NULL, len, PROT_READ, MAP_PRIVATE,
+					   fd, 0);
+				if (map != MAP_FAILED) {
+					volatile unsigned char *p = map;
+					unsigned char sum = 0;
+
+					for (off = 0; off < len; off += page_sz)
+						sum += p[off];
+					asm volatile("" : : "r"(sum) : "memory");
+				}
+			}
+		}
+		if (write(ready_pipe[1], "r", 1) != 1)
+			_exit(1);
+		for (;;)
+			sleep(1000);
+	}
+
+	close(start_pipe[0]);
+	start_pipe[0] = -1;
+	close(ready_pipe[1]);
+	ready_pipe[1] = -1;
+
+	snprintf(pbuf, sizeof(pbuf), "%d", cache_pid);
+	if (!ASSERT_OK(write_cgroup_file(cache_path, "cgroup.procs", pbuf),
+		       "place_cache_holder") ||
+	    !ASSERT_EQ(write(start_pipe[1], "g", 1), 1, "release_cache_holder") ||
+	    !ASSERT_EQ(read(ready_pipe[0], &c, 1), 1, "wait_cache_holder"))
+		goto out;
+
+	clean_file = read_cg_clean_file(TEST_BASE_CG);
+	if (clean_file < 4 * MB) {
+		printf("%s:SKIP: clean file cache unavailable (%llu bytes)\n",
+		       __func__, clean_file);
+		test__skip();
+		goto out;
+	}
+
+	/*
+	 * Place target strictly between raw (limit - usage) and clean-file
+	 * credited headroom so raw accounting would trigger an OOM while
+	 * clean file cache accounting stays above target.
+	 */
+	raw_free = base_free_bytes();
+	target = raw_free + clean_file / 2;
+	if (!ASSERT_OK(set_threshold_config(cfg_fd, target, ctx.test_base_id),
+		       "set_clean_cache_target"))
+		goto out;
+
+	base_ticks = read_stat_fd(stats_fd, OOM_THRESHOLD_STAT_TIMER_TICKS);
+	ASSERT_TRUE(wait_stat_above(stats_fd, OOM_THRESHOLD_STAT_TIMER_TICKS,
+				    base_ticks + 1),
+		    "clean_cache_ticks");
+	ASSERT_EQ(read_stat_fd(stats_fd, OOM_THRESHOLD_STAT_BELOW_THRESHOLD_EVENTS),
+		  0, "clean_cache_no_below_events");
+	ASSERT_EQ(read_stat_fd(stats_fd, OOM_THRESHOLD_STAT_RECLAIM_RUNS),
+		  0, "clean_cache_no_reclaim_runs");
+	assert_survived(&anon_h, "anon_survived_with_clean_cache");
+out:
+	if (cache_pid > 0) {
+		kill(cache_pid, SIGKILL);
+		waitpid(cache_pid, NULL, 0);
+	}
+	if (start_pipe[0] >= 0)
+		close(start_pipe[0]);
+	if (start_pipe[1] >= 0)
+		close(start_pipe[1]);
+	if (ready_pipe[0] >= 0)
+		close(ready_pipe[0]);
+	if (ready_pipe[1] >= 0)
+		close(ready_pipe[1]);
+	if (cache_fd >= 0)
+		close(cache_fd);
+	{
+		int fd = open("/proc/self/exe", O_RDONLY);
+
+		if (fd >= 0) {
+			posix_fadvise(fd, 0, 0, POSIX_FADV_DONTNEED);
+			close(fd);
+		}
+	}
+	holder_cleanup(&anon_h);
+	ctx_cleanup(&ctx);
+}
+
 void serial_test_oomd_threshold(void)
 {
 	if (test__start_subtest("no_reclaim_above_target"))
@@ -639,4 +812,6 @@ void serial_test_oomd_threshold(void)
 		test_pgscan_delta_ranking();
 	if (test__start_subtest("oom_group_and_reactive_allocation_oom"))
 		test_oom_group_and_reactive_allocation_oom();
+	if (test__start_subtest("clean_file_cache_credited"))
+		test_clean_file_cache_credited();
 }
-- 
2.98.0.rc1.299.g237ac43ce3-goog


