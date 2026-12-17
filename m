Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 421E5606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 23:35:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WEvs4CFl
Received: by kanga.kvack.org (Postfix)
	id BA9B56B062F; Thu, 17 Dec 2026 18:33:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B050C6B0630; Thu, 17 Dec 2026 18:33:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9CC746B0631; Thu, 17 Dec 2026 18:33:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 5E7F56B062F
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:33:03 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id CC925A04C2
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:33:01 +0000 (UTC)
X-FDA: 85555077762.26.6D33563
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	by imf02.hostedemail.com (Postfix) with ESMTP id 1446A8000F
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:32:59 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=WEvs4CFl;
	spf=pass (imf02.hostedemail.com: domain of 3KnEkawcKCP0glfwitslttlqj.htrqnsz2-rrp0fhp.twl@flex--bgardon.bounces.google.com designates 209.85.210.71 as permitted sender) smtp.mailfrom=3KnEkawcKCP0glfwitslttlqj.htrqnsz2-rrp0fhp.twl@flex--bgardon.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797550380;
	b=obn4upIndCSGt04E5iy6H36mCUoDEAVFMG7n/ebEMK4ImQW/mkbVRhx1Jh4aWh1qnHplAf
	+XcBJ6/S28//LU4O25az/OxeDzhoMzVc7ptiSXF2D6Dr6OJtuzOdHe8zEu6uNrzl1CX8JE
	yQsn1Ms5OW1ek5+e8KajPFp4DzpZ4zQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797550380;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ogGMUFXiEd5k/CZo8D2mNJfCT8CEpzO/5Iz3Vvn6H8k=;
	b=eGll8LvzHM0NcSjgl6hgWpalfhV9ZOVD9AQ58riYAtaUG5R324mNVHchl9Ks77WzQKsOsu
	WrEv/yslE+xhqctJktl1w6zOsLaLDVPPrk2Pr+BA5mH2I1BYXblGlsgmojia5XeXMOFpLl
	h02Z5w5pzaFecCrbxouSwKH6wfSvOIs=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=WEvs4CFl;
	spf=pass (imf02.hostedemail.com: domain of 3KnEkawcKCP0glfwitslttlqj.htrqnsz2-rrp0fhp.twl@flex--bgardon.bounces.google.com designates 209.85.210.71 as permitted sender) smtp.mailfrom=3KnEkawcKCP0glfwitslttlqj.htrqnsz2-rrp0fhp.twl@flex--bgardon.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-865fc59f032so1537218a34.1
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:32:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797550379; x=1798155179; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ogGMUFXiEd5k/CZo8D2mNJfCT8CEpzO/5Iz3Vvn6H8k=;
        b=WEvs4CFlon6dYY8cFdSyjKoeg1DpIJ1qEnJd7Tlhl9UT/gusG4zhTofyYg9QjiQxwM
         7rOjVRu2P4Lr8xSSi3OiweT1kP5RlTEvCmfY9Qkdqm2Ym+2+LzCoDBaLM7KfQw9mMxvh
         G8HBgPcxEAyGv/Au1sRho3/H86ReQ0uhaYi/5GEyH23cLfl6JcOmOothz/Vh2NG/vYVE
         9juIm4QSbTzYQdrXxUjx1EVccLG5wYkT3oe3SMLtlxl5nm0k9aL4V0q0Tl7VdkyiQ8Dz
         rnb1vqiXEtjL1L4ZzTBXP5nJh8hCuYf3j2V/1xOg4VgYKf7YeyxsHX1LT5ZsL9JGM5wg
         9I9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550379; x=1798155179;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ogGMUFXiEd5k/CZo8D2mNJfCT8CEpzO/5Iz3Vvn6H8k=;
        b=BP1j1gAcv+iYrjqeYtITPzndM5Gu+b3PBsUlJ6xrgujrupny4KlXeOxyazNXwf6QfY
         Kqj/ZxOULyFDdEcic4IEWKTDt2B7u8f1AZtWmqZYuaU80DkF2i2hcGbr3T40K5kAvlSs
         pw5oP4Lm70amCHUAB5S+xMhGfu7XmflvhiUNrVBeb6ZX+FaAHFCGy3Oiy58Fp+AfA00h
         sGlxbih18cZcF5FyDobGa3LhVQQB1UOAh/5Pp7iu3o32fLloesHFxHWeUtB/EFF8bWZ5
         YPgNXYJvtykAUjG0YwC9lMKKfpKcFFxtUusI/BdGsQVcRmq/ICErhK87dpb5uCsmVM5Q
         YZEQ==
X-Forwarded-Encrypted: i=1; AL+hErEhH3fnzudTg6vAjiar6loh8rMo1aPFzcvnHzawagZtRLVdKyaVbfyIFcURuzviL9Z9Fymuz99KzQ==@kvack.org
X-Gm-Message-State: AB4q+uG5S3YSo+Z1TJR3RQTphyqfilbXPPJwaAjPuvidSCo9VXSXzB64
	COCU8MgfntfzRfH9GYjAlwAEhUbl4lUnT8t0X5l16dXhu0Jr0NmgQHJWmMD1APrq6N2Z55I4ViL
	0MibQOYM+GQ==
X-Received: from ilbek12-n2.prod.google.com ([2002:a05:6e02:4f0c:20b0:551:b571:a9b4])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:6616:b0:580:4908:b979
 with SMTP id 5614622812f47-58270fb78e4mr2748789b6e.12.1797550378924; Thu, 17
 Dec 2026 15:32:58 -0800 (PST)
Date: Thu, 17 Dec 2026 15:31:59 -0800
In-Reply-To: <cover.1797549893.git.bgardon@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <cover.1797549893.git.bgardon@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <38fabdadfe4637afb93f423086d5655a50575fed.1797549893.git.bgardon@google.com>
Subject: [PATCH bpf-next v6 30/36] bpf, preload, oomd: add PSI policy source
 and tests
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
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 1446A8000F
X-Rspam-User:
X-Stat-Signature: w1zurbxjsscf5jdm1e4sj1xhrunfgwk7
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797550379-453781
X-HE-Meta: U2FsdGVkX19CNmATm1LtJv3G3t6oZW+k9R0HWDkH8yCLV5OmP3aEu+Sw0hy+L+EO/AdosvtbbZgqQnRoSktR/8LOyVGWP36X9j+NLbVXFZf1eUQikEuDuRPahQGKOBd4+f++wxmhdwj4lkY44hYvNR49Ls+omULTokVTjUtGoRYyx9WpVog6FREx3ImTW4YL99D9MabNgTUKO/KbK0Ub1+P7O6NiesU2eAXizOfUZVW0DRp3FpF/4w/U15CMOYZMdXOXrSyQYkLQAIqGPufPPzzeLxd0SsUyIdKcQ7LHc359HuE67iCQGsDQRsfbvwxg9PoWUDc9XGVScjRCaQKmHiz3lkb6yafRNoyLD9cU2G1juB5GwXDbc3MdjTbNriyHxhTfyK4Bf6qgbpltWWmj4t73M7UqY2jLBPjAIaUbJTWfM6lVkBL2OUndfWGpNE5fBT6prsAzPPnYi3Z2Ncg1JTCEjS8hFJo8KC7WTNNUp55aVnrp8SGD6CpNs6HQJByV0URvfPW1fv6ZC+HX8H92UyN/w9K8INZINj6Kw2LERQo7mW4sh3/Pv+4+zoKogT9Cy9+IIeD/RGlfyQX1kK/MvzmBsgbi3pTkm04RcHAjnPIERdjsfF190X4utUVPYPvn2jyGsMBQJx2pKPZGW4tn/utJoFdA6KcJDj96ZcgvUjLy2mXJZhXJb/zeLs24CdgE7jyHsfM05rpAibr3aqMKeyuFYyW9gQVB0XMpQ5QWDtpd0lhSIwxfvjNGFJW8VEGOUMAgId1wWuxFinjOe8biUlx82HTnH0GbTzZJHmQf0yTpIW8w1TIKtOcI/YlMmCZPjPTCIkIOje7A9mcAmdtSYFf8LVfFog3M2aO6PSf5P6pbl1j3qeht8gVyznXK6EeZ6mJFrDr/Wk00K9rQXU15SL+Hc7VhKxKH27OnWfYNwJk/aPHWXkYXSAJsEY4tQMOVxmAk1GeCyThFAU45RaW
 uUsEfgYL
 b+dQl7AQ6efsRJY52RVrtXaUbBR3A4VtZnkkz/i1rO7bA97UJPkQs9YFHJPI90zNq20PQgDDxgPiaJy2tyGxMF+LxoOQ3YXHIAntr06f08koiNJU0bFfne0BlWNQSWm/hhE2I1j3nDz5g4dNnNjCMuxGXoagCGo1Q7osMbrpkqBME5x9EdBeEBpM8sdUS7lKGgjizKw919bk1Mx+w+BNqI9LaCOUAFPXRt9TLyoFtsJ0rxSjskks3QDQiwHwcX+6lVSQRi/vp1sno+2a+QuTbcQEs576+Q16xO5P8ivraQ7zuyHuJN8mUxrfTCNyD38SUTG1PxNhTHpkNtXK0tzypG288vUMM6qdxiTcJQilyV0YSUYDeuqOdRTCiv98SQXEDg7D4GwOs2TPTbZizp84ROhRoKycQdU/RtqIUW9dR3Qg5xYKOeNav39PtYa/4CCwh8bK85N18V+25cniQ7XeaQ6FmWZxy5FjtKFVbc9UHnZGYsa4MfH1zta2PdAKqyrNJdzDGwpEcrXRzNeEq11zl8lyX3mjrkQZBwfj/H/Kac+H5rG0zO9FzRxkV5DSxLcxnZ3rsH8+duJl5N9LWQsYh3YlmSDu6rX1lbqO26nR3+X81HPeOxjSXAYFceG05bC8OjM0iHVvju6swEUISH131wsEgEXuUKMiYutrtpcdvC7BqvOwKy6TzsTo2bKEYAHfeF0R0pjOXngtYMTAoNADN8SwV1iyRiwnYgQ+xysJQbjGOKWPlVDzoNED8O4FfZ3Tpp80ISgD3soKGUpC2U9s7DVJx0vpMdX8PsAIkVBkUXSe5LR0W8OShKYU1i1bcBL1QTJqJO9eSitRHnU4eBsntf3s/UC78YmyXSTCwi2+1ThYHzz01+/Aazt3qOGQISVs1TzWzDxTyHVbmqrpCalVqVT7+wA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a lightweight proactive PSI trigger policy under
kernel/bpf/preload/oomd/oomd_psi.bpf.c that attaches to
tp_btf/psi_avgs_work_tp and declares a proactive OOM via
bpf_out_of_memory() (rate-limited per cgroup by cooldown_ms) when a
cgroup's 10-second full memory pressure average (avg10) reaches
pressure_threshold_pct (0 disables).

Candidate selection, proactive_min_priority filtering, pgscan ranking,
and whole-cgroup termination are delegated to the attached bpf_oom_ops
policy (such as oomd_reactive).

Add the test_oomd_psi selftest verifying proactive PSI-triggered
selection across a slice under memory.high paired with oomd_reactive.

Signed-off-by: Ben Gardon <bgardon@google.com>
---
v5 -> v6:
- New patch adding the lightweight PSI trigger policy delegating victim
  selection and termination to oomd_reactive (or any attached
  bpf_oom_ops policy).
---
 kernel/bpf/preload/oomd/Makefile              |   2 +-
 kernel/bpf/preload/oomd/oomd_psi.bpf.c        | 290 ++++++++++++++++++
 kernel/bpf/preload/oomd/oomd_psi.h            |  16 +
 tools/testing/selftests/bpf/Makefile.skel     |   4 +
 .../selftests/bpf/prog_tests/test_oomd_psi.c  | 281 +++++++++++++++++
 .../selftests/bpf/progs/test_oomd_psi.c       |   2 +
 6 files changed, 594 insertions(+), 1 deletion(-)
 create mode 100644 kernel/bpf/preload/oomd/oomd_psi.bpf.c
 create mode 100644 kernel/bpf/preload/oomd/oomd_psi.h
 create mode 100644 tools/testing/selftests/bpf/prog_tests/test_oomd_psi.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oomd_psi.c

diff --git a/kernel/bpf/preload/oomd/Makefile b/kernel/bpf/preload/oomd/Makefile
index df8e82b2fff2..d0987e6f003c 100644
--- a/kernel/bpf/preload/oomd/Makefile
+++ b/kernel/bpf/preload/oomd/Makefile
@@ -21,7 +21,7 @@ BPFOBJ := $(LIBBPF_OUTPUT)/libbpf.a
 INCLUDES := -I$(OUTPUT) -I$(LIBBPF_INCLUDE) -I$(TOOLS_PATH)/include/uapi
 CFLAGS := -g -Wall
 
-POLICIES := oomd_reactive oomd_threshold
+POLICIES := oomd_reactive oomd_threshold oomd_psi
 
 ifeq ($(V),1)
 Q =
diff --git a/kernel/bpf/preload/oomd/oomd_psi.bpf.c b/kernel/bpf/preload/oomd/oomd_psi.bpf.c
new file mode 100644
index 000000000000..e38548201691
--- /dev/null
+++ b/kernel/bpf/preload/oomd/oomd_psi.bpf.c
@@ -0,0 +1,290 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * BPF OOMd proactive PSI trigger policy.
+ *
+ * Triggers from tp_btf/psi_avgs_work_tp when a cgroup's 10-second full
+ * memory pressure average (avg10) reaches pressure_threshold_pct (0
+ * disables, safe default at boot), then schedules a sleepable bpf_wq
+ * callback (rate-limited per cgroup by cooldown_ms) to declare a proactive
+ * OOM via bpf_out_of_memory() on the pressured cgroup (or globally for
+ * root). Victim selection and termination are delegated to the attached
+ * bpf_oom_ops policy (such as oomd_reactive).
+ */
+#include "oomd_common.bpf.h"
+#include "oomd_psi.h"
+
+char _license[] SEC("license") = "GPL";
+
+#define PSI_FSHIFT	11
+
+enum psi_states {
+	PSI_MEM_FULL = 3,
+};
+
+/*
+ * Pahole flattens C multi-dimensional arrays into a 1D BTF array on older
+ * builds and preserves nested 2D arrays on newer ones. Model both flavors so
+ * CO-RE matches across pahole versions and CONFIG_IRQ_TIME_ACCOUNTING builds.
+ */
+struct psi_group {
+	__u64 cgroup_id;
+	unsigned long avg[1];
+} __attribute__((preserve_access_index));
+
+struct psi_group___2d {
+	unsigned long avg[1][3];
+} __attribute__((preserve_access_index));
+
+/*
+ * 10-second full memory pressure threshold in integer percent [1..100]
+ * (0 disables proactive PSI triggering).
+ */
+struct {
+	__uint(type, BPF_MAP_TYPE_ARRAY);
+	__uint(max_entries, 1);
+	__type(key, __u32);
+	__type(value, __u64);
+} pressure_threshold_pct SEC(".maps");
+
+/* Optional cgroup ID to scope monitoring (0 monitors all cgroups). */
+struct {
+	__uint(type, BPF_MAP_TYPE_ARRAY);
+	__uint(max_entries, 1);
+	__type(key, __u32);
+	__type(value, __u64);
+} monitored_cgid SEC(".maps");
+
+/* Optional per-cgroup cooldown in ms (0 uses OOMD_PSI_DEFAULT_COOLDOWN_MS). */
+struct {
+	__uint(type, BPF_MAP_TYPE_ARRAY);
+	__uint(max_entries, 1);
+	__type(key, __u32);
+	__type(value, __u64);
+} cooldown_ms SEC(".maps");
+
+struct {
+	__uint(type, BPF_MAP_TYPE_ARRAY);
+	__uint(max_entries, OOMD_PSI_STAT_COUNT);
+	__type(key, __u32);
+	__type(value, __u64);
+} stats SEC(".maps");
+
+/* Per-pressured-cgroup last trigger timestamp to prevent cross-cgroup starvation. */
+struct {
+	__uint(type, BPF_MAP_TYPE_LRU_HASH);
+	__uint(max_entries, 4096);
+	__type(key, __u64);
+	__type(value, __u64);
+} cooldown_state SEC(".maps");
+
+struct psi_wq_elem {
+	struct bpf_wq wq;
+	__u64 pending_cgid;
+	__u64 pending;
+	__u8 pending_is_root;
+};
+
+struct {
+	__uint(type, BPF_MAP_TYPE_ARRAY);
+	__uint(max_entries, 1);
+	__type(key, __u32);
+	__type(value, struct psi_wq_elem);
+} wq_map SEC(".maps");
+
+static __always_inline void bump_stat(__u32 index)
+{
+	__u64 *counter = bpf_map_lookup_elem(&stats, &index);
+
+	if (counter)
+		__sync_fetch_and_add(counter, 1);
+}
+
+static __always_inline void set_stat(__u32 index, __u64 val)
+{
+	__u64 *slot = bpf_map_lookup_elem(&stats, &index);
+
+	if (slot)
+		*slot = val;
+}
+
+static __always_inline __u64 configured_threshold_pct(void)
+{
+	__u32 key = 0;
+	__u64 *val = bpf_map_lookup_elem(&pressure_threshold_pct, &key);
+
+	return val ? *val : 0;
+}
+
+static __always_inline __u64 configured_monitored_cgid(void)
+{
+	__u32 key = 0;
+	__u64 *val = bpf_map_lookup_elem(&monitored_cgid, &key);
+
+	return val ? *val : 0;
+}
+
+static __always_inline __u64 configured_cooldown_ns(void)
+{
+	__u32 key = 0;
+	__u64 *ms = bpf_map_lookup_elem(&cooldown_ms, &key);
+	__u64 interval = (ms && *ms) ? *ms : OOMD_PSI_DEFAULT_COOLDOWN_MS;
+
+	if (interval > 60000)
+		interval = 60000;
+	return interval * OOMD_NSEC_PER_MSEC;
+}
+
+static __always_inline bool in_cooldown(__u64 cgid)
+{
+	__u64 *last_ns = bpf_map_lookup_elem(&cooldown_state, &cgid);
+	__u64 last_ts, now;
+
+	if (!last_ns)
+		return false;
+
+	last_ts = *(volatile __u64 *)last_ns;
+	if (!last_ts)
+		return false;
+
+	now = bpf_ktime_get_ns();
+	return now < last_ts || now - last_ts < configured_cooldown_ns();
+}
+
+static __always_inline void arm_cooldown(__u64 cgid)
+{
+	__u64 now_ns = bpf_ktime_get_ns();
+	__u64 *last_ns = bpf_map_lookup_elem(&cooldown_state, &cgid);
+
+	if (last_ns)
+		*(volatile __u64 *)last_ns = now_ns;
+	else
+		bpf_map_update_elem(&cooldown_state, &cgid, &now_ns, BPF_ANY);
+}
+
+static int psi_oom_wq_cb(void *map, int *key, void *value)
+{
+	struct psi_wq_elem *elem = value;
+	struct mem_cgroup *base_memcg = NULL;
+	__u64 pressured_cgid;
+	bool is_root;
+	int ret;
+
+	if (!configured_threshold_pct())
+		goto out_clear;
+
+	pressured_cgid = elem->pending_cgid;
+	is_root = elem->pending_is_root;
+
+	if (in_cooldown(pressured_cgid))
+		goto out_clear;
+
+	if (!is_root) {
+		base_memcg = oomd_memcg_from_id(pressured_cgid);
+		if (!base_memcg) {
+			arm_cooldown(pressured_cgid);
+			goto out_clear;
+		}
+	}
+
+	bump_stat(OOMD_PSI_STAT_RECLAIM_RUNS);
+	ret = bpf_out_of_memory(base_memcg, 0, 0);
+	if (base_memcg)
+		bpf_put_mem_cgroup(base_memcg);
+	if (ret != -EBUSY)
+		arm_cooldown(pressured_cgid);
+
+	if (ret > 0) {
+		set_stat(OOMD_PSI_STAT_LAST_PRESSURED_CGROUP, pressured_cgid);
+		bump_stat(OOMD_PSI_STAT_OOM_DECLARED);
+	}
+
+out_clear:
+	__sync_lock_test_and_set(&elem->pending, 0);
+	return 0;
+}
+
+SEC("tp_btf/psi_avgs_work_tp")
+int BPF_PROG(oomd_psi_avgs, struct psi_group *group)
+{
+	struct page_counter *pc = NULL;
+	__u64 threshold = configured_threshold_pct();
+	__u32 long_sz = bpf_core_field_size(pc->max);
+	__u64 scope, cgid, avg10 = 0;
+	__u32 state, avg_off, key = 0;
+	bool is_root = false;
+	struct psi_wq_elem *elem;
+	int err;
+
+	if (!threshold || (long_sz != 4 && long_sz != 8))
+		return 0;
+
+	if (bpf_core_field_exists(((struct psi_group___2d *)group)->avg))
+		avg_off = bpf_core_field_offset(((struct psi_group___2d *)group)->avg);
+	else if (bpf_core_field_exists(group->avg))
+		avg_off = bpf_core_field_offset(group->avg);
+	else
+		return 0;
+
+	cgid = BPF_CORE_READ(group, cgroup_id);
+	if (!cgid) {
+		struct mem_cgroup *root = bpf_get_root_mem_cgroup();
+
+		if (!root)
+			return 0;
+		cgid = oomd_cgroup_id(BPF_CORE_READ(root, css.cgroup));
+		bpf_put_mem_cgroup(root);
+		if (!cgid)
+			return 0;
+		is_root = true;
+	}
+	scope = configured_monitored_cgid();
+	if (scope && cgid != scope)
+		return 0;
+
+	state = bpf_core_enum_value(enum psi_states, PSI_MEM_FULL);
+	if (long_sz == 4) {
+		__u32 avg32 = 0;
+
+		if (bpf_probe_read_kernel(&avg32, sizeof(avg32),
+					  (const char *)group + avg_off +
+					  (state * 3) * sizeof(avg32)))
+			return 0;
+		avg10 = avg32;
+	} else {
+		if (bpf_probe_read_kernel(&avg10, sizeof(avg10),
+					  (const char *)group + avg_off +
+					  (state * 3) * sizeof(avg10)))
+			return 0;
+	}
+	if ((avg10 >> PSI_FSHIFT) < threshold)
+		return 0;
+
+	bump_stat(OOMD_PSI_STAT_PRESSURE_EVENTS);
+
+	elem = bpf_map_lookup_elem(&wq_map, &key);
+	if (!elem)
+		return 0;
+
+	if (in_cooldown(cgid))
+		return 0;
+
+	if (!__sync_bool_compare_and_swap(&elem->pending, 0, 1))
+		return 0;
+
+	elem->pending_cgid = cgid;
+	elem->pending_is_root = is_root;
+	err = bpf_wq_init(&elem->wq, &wq_map, 0);
+	if (err && err != -EBUSY) {
+		__sync_lock_test_and_set(&elem->pending, 0);
+		return 0;
+	}
+	err = bpf_wq_set_callback(&elem->wq, psi_oom_wq_cb, 0);
+	if (err) {
+		__sync_lock_test_and_set(&elem->pending, 0);
+		return 0;
+	}
+	if (bpf_wq_start(&elem->wq, 0))
+		__sync_lock_test_and_set(&elem->pending, 0);
+
+	return 0;
+}
diff --git a/kernel/bpf/preload/oomd/oomd_psi.h b/kernel/bpf/preload/oomd/oomd_psi.h
new file mode 100644
index 000000000000..e0937868ee79
--- /dev/null
+++ b/kernel/bpf/preload/oomd/oomd_psi.h
@@ -0,0 +1,16 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef __BPF_PRELOAD_OOMD_PSI_H
+#define __BPF_PRELOAD_OOMD_PSI_H
+
+#define OOMD_PSI_DEFAULT_COOLDOWN_MS	5000
+
+/* Counters exported for tests and observability. */
+enum oomd_psi_stat {
+	OOMD_PSI_STAT_PRESSURE_EVENTS,
+	OOMD_PSI_STAT_RECLAIM_RUNS,
+	OOMD_PSI_STAT_OOM_DECLARED,
+	OOMD_PSI_STAT_LAST_PRESSURED_CGROUP,
+	OOMD_PSI_STAT_COUNT,
+};
+
+#endif /* __BPF_PRELOAD_OOMD_PSI_H */
diff --git a/tools/testing/selftests/bpf/Makefile.skel b/tools/testing/selftests/bpf/Makefile.skel
index e7da61dd5245..77155cd403a4 100644
--- a/tools/testing/selftests/bpf/Makefile.skel
+++ b/tools/testing/selftests/bpf/Makefile.skel
@@ -107,6 +107,10 @@ $(RDIR)/test_oomd_threshold.bpf.o: ../../../../kernel/bpf/preload/oomd/oomd_thre
 				   ../../../../kernel/bpf/preload/oomd/oomd_threshold.h \
 				   ../../../../kernel/bpf/preload/oomd/oomd_common.bpf.h \
 				   ../../../../kernel/bpf/preload/oomd/oomd_priority.h
+$(RDIR)/test_oomd_psi.bpf.o: ../../../../kernel/bpf/preload/oomd/oomd_psi.bpf.c \
+			     ../../../../kernel/bpf/preload/oomd/oomd_psi.h \
+			     ../../../../kernel/bpf/preload/oomd/oomd_common.bpf.h \
+			     ../../../../kernel/bpf/preload/oomd/oomd_priority.h
 
 GEN_SKEL := ./gen_bpf_skel.sh
 
diff --git a/tools/testing/selftests/bpf/prog_tests/test_oomd_psi.c b/tools/testing/selftests/bpf/prog_tests/test_oomd_psi.c
new file mode 100644
index 000000000000..b8db4f54e9ed
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/test_oomd_psi.c
@@ -0,0 +1,281 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include <errno.h>
+#include <stdio.h>
+#include <string.h>
+#include <sys/wait.h>
+#include <sys/xattr.h>
+#include <unistd.h>
+#include <test_progs.h>
+#include <bpf/bpf.h>
+
+#include "cgroup_helpers.h"
+#include "memory_holder.h"
+#include "../../../../kernel/bpf/preload/oomd/oomd_psi.h"
+#include "../../../../kernel/bpf/preload/oomd/oomd_reactive.h"
+#include "test_oomd_psi.skel.h"
+#include "test_oomd_reactive.skel.h"
+
+#define MB			(1024UL * 1024UL)
+#define TEST_PSI_SLICE		"/oomd_psi_test"
+
+static int set_u64_map(int fd, __u64 val)
+{
+	__u32 key = 0;
+
+	return bpf_map_update_elem(fd, &key, &val, BPF_ANY);
+}
+
+static __u64 read_stat_fd(int stats_fd, __u32 idx)
+{
+	__u64 val = 0;
+
+	bpf_map_lookup_elem(stats_fd, &idx, &val);
+	return val;
+}
+
+static bool wait_stat_above(int stats_fd, __u32 idx, __u64 baseline)
+{
+	int i;
+
+	for (i = 0; i < 300; i++) {
+		if (read_stat_fd(stats_fd, idx) > baseline)
+			return true;
+		usleep(20000);
+	}
+	return false;
+}
+
+static int read_decision(int decisions_fd, struct oomd_decision *out)
+{
+	__u32 key = 0;
+
+	memset(out, 0, sizeof(*out));
+	return bpf_map_lookup_elem(decisions_fd, &key, out);
+}
+
+static int wait_pid_sigkill(struct memory_holder *h)
+{
+	int status = 0, i;
+
+	if (h->pid <= 0)
+		return -EINVAL;
+
+	for (i = 0; i < 400; i++) {
+		pid_t w = waitpid(h->pid, &status, WNOHANG);
+
+		if (w == h->pid) {
+			h->pid = -1;
+			return (WIFSIGNALED(status) &&
+				WTERMSIG(status) == SIGKILL) ? 0 : -1;
+		}
+		if (w < 0)
+			return -errno;
+		usleep(25000);
+	}
+	return -ETIMEDOUT;
+}
+
+static void assert_survived(struct memory_holder *h, const char *label)
+{
+	int status = 0;
+	pid_t w;
+
+	if (!ASSERT_GT(h->pid, 0, label))
+		return;
+	w = waitpid(h->pid, &status, WNOHANG);
+	if (w == h->pid)
+		h->pid = -1;
+	ASSERT_EQ(w, 0, label);
+}
+
+static void run_user_oomd_psi_slice_test(void)
+{
+	/*
+	 * Create a slice with memory.high = 48 MB (no memory.max, so no
+	 * reactive OOM can fire). Place vip_omit (20 MB, user.oomd_omit=1)
+	 * and batch_avoid (20 MB, user.oomd_avoid=1) inside it, then start
+	 * pressure_victim (unmarked, priority 0) allocating 500 MB in 1 MB
+	 * chunks. Crossing memory.high drives slice full avg10 PSI above 5%,
+	 * triggering oomd_psi to declare a proactive OOM handled by
+	 * oomd_reactive, terminating pressure_victim while sparing vip_omit
+	 * and batch_avoid.
+	 */
+	LIBBPF_OPTS(bpf_cgroup_opts, copts, .flags = BPF_F_BEFORE);
+	const char *vip_path = TEST_PSI_SLICE "/vip_omit";
+	const char *avoid_path = TEST_PSI_SLICE "/batch_avoid";
+	const char *victim_path = TEST_PSI_SLICE "/pressure_victim";
+	struct test_oomd_psi *skel = NULL;
+	struct test_oomd_reactive *react_skel = NULL;
+	struct bpf_link *tp_link = NULL, *ops_link = NULL;
+	struct memory_holder vip, avoid, victim;
+	struct oomd_decision dec;
+	int root_cg_fd = -1, slice_fd = -1;
+	int vip_fd = -1, avoid_fd = -1, victim_fd = -1;
+	unsigned long long slice_id, victim_id;
+	__u64 base_oom;
+	int stats_fd, thresh_fd;
+	char buf[64];
+
+	memory_holder_init(&vip);
+	memory_holder_init(&avoid);
+	memory_holder_init(&victim);
+
+	if (access("/proc/pressure/memory", R_OK) != 0) {
+		printf("%s:SKIP: /proc/pressure/memory is not available\n",
+		       __func__);
+		test__skip();
+		return;
+	}
+
+	if (!ASSERT_OK(setup_cgroup_environment(), "setup_cgroup_env"))
+		goto cleanup;
+
+	root_cg_fd = get_root_cgroup();
+	slice_fd = create_and_get_cgroup(TEST_PSI_SLICE);
+	if (!ASSERT_GE(root_cg_fd, 0, "root_cg_fd") ||
+	    !ASSERT_GE(slice_fd, 0, "create_slice"))
+		goto cleanup;
+
+	if (read_cgroup_file(TEST_PSI_SLICE, "memory.pressure",
+			     buf, sizeof(buf))) {
+		printf("%s:SKIP: cgroup memory.pressure is not available\n",
+		       __func__);
+		test__skip();
+		goto cleanup;
+	}
+
+	snprintf(buf, sizeof(buf), "%lu", 48 * MB);
+	if (!ASSERT_OK(write_cgroup_file(TEST_PSI_SLICE, "cgroup.subtree_control",
+					 "+memory"), "enable_memory") ||
+	    !ASSERT_OK(write_cgroup_file(TEST_PSI_SLICE, "memory.high", buf),
+		       "set_slice_high"))
+		goto cleanup;
+	write_cgroup_file(TEST_PSI_SLICE, "memory.swap.max", "0");
+	slice_id = get_cgroup_id(TEST_PSI_SLICE);
+	if (!ASSERT_GT(slice_id, 0, "slice_id"))
+		goto cleanup;
+
+	vip_fd = create_and_get_cgroup(vip_path);
+	avoid_fd = create_and_get_cgroup(avoid_path);
+	victim_fd = create_and_get_cgroup(victim_path);
+	if (!ASSERT_GE(vip_fd, 0, "create_vip") ||
+	    !ASSERT_GE(avoid_fd, 0, "create_avoid") ||
+	    !ASSERT_GE(victim_fd, 0, "create_victim"))
+		goto cleanup;
+	victim_id = get_cgroup_id(victim_path);
+	if (!ASSERT_GT(victim_id, 0, "victim_id"))
+		goto cleanup;
+
+	if (!ASSERT_OK(fsetxattr(vip_fd, "user.oomd_omit", "1", 1, 0),
+		       "omit_vip") ||
+	    !ASSERT_OK(fsetxattr(avoid_fd, "user.oomd_avoid", "1", 1, 0),
+		       "avoid_batch"))
+		goto cleanup;
+
+	if (!ASSERT_OK(memory_holder_spawn(&vip, 20 * MB, 0, 0, false),
+		       "spawn_vip") ||
+	    !ASSERT_OK(memory_holder_spawn(&avoid, 20 * MB, 0, 0, false),
+		       "spawn_avoid") ||
+	    !ASSERT_OK(memory_holder_spawn(&victim, 500 * MB, MB, 0, false),
+		       "spawn_victim"))
+		goto cleanup;
+
+	snprintf(buf, sizeof(buf), "%d", vip.pid);
+	if (!ASSERT_OK(write_cgroup_file(vip_path, "cgroup.procs", buf),
+		       "place_vip") ||
+	    !ASSERT_OK(memory_holder_start(&vip), "start_vip") ||
+	    !ASSERT_OK(memory_holder_wait_ready(&vip), "wait_vip"))
+		goto cleanup;
+
+	snprintf(buf, sizeof(buf), "%d", avoid.pid);
+	if (!ASSERT_OK(write_cgroup_file(avoid_path, "cgroup.procs", buf),
+		       "place_avoid") ||
+	    !ASSERT_OK(memory_holder_start(&avoid), "start_avoid") ||
+	    !ASSERT_OK(memory_holder_wait_ready(&avoid), "wait_avoid"))
+		goto cleanup;
+
+	snprintf(buf, sizeof(buf), "%d", victim.pid);
+	if (!ASSERT_OK(write_cgroup_file(victim_path, "cgroup.procs", buf),
+		       "place_victim"))
+		goto cleanup;
+
+	react_skel = test_oomd_reactive__open_and_load();
+	if (!ASSERT_OK_PTR(react_skel, "react_open_and_load"))
+		goto cleanup;
+
+	ops_link = bpf_map__attach_cgroup_opts(react_skel->maps.oomd_react_ops,
+					       root_cg_fd, &copts);
+	if (!ASSERT_OK_PTR(ops_link, "attach_react_ops"))
+		goto cleanup;
+
+	skel = test_oomd_psi__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "open_and_load"))
+		goto cleanup;
+
+	stats_fd = bpf_map__fd(skel->maps.stats);
+	thresh_fd = bpf_map__fd(skel->maps.pressure_threshold_pct);
+	base_oom = read_stat_fd(stats_fd, OOMD_PSI_STAT_OOM_DECLARED);
+
+	if (!ASSERT_OK(set_u64_map(bpf_map__fd(skel->maps.monitored_cgid),
+				   slice_id), "set_monitored_cgid") ||
+	    !ASSERT_OK(set_u64_map(bpf_map__fd(skel->maps.cooldown_ms), 500),
+		       "set_cooldown_ms") ||
+	    !ASSERT_OK(set_u64_map(thresh_fd, 5), "set_threshold_pct"))
+		goto cleanup;
+
+	tp_link = bpf_program__attach(skel->progs.oomd_psi_avgs);
+	if (!ASSERT_OK_PTR(tp_link, "attach_psi_tp"))
+		goto cleanup;
+
+	if (!ASSERT_OK(memory_holder_start(&victim), "start_victim"))
+		goto cleanup;
+
+	if (!ASSERT_OK(wait_pid_sigkill(&victim), "victim_terminated"))
+		goto cleanup;
+
+	/* Disarm before checking stats/decisions so a second tick cannot overwrite them. */
+	set_u64_map(thresh_fd, 0);
+	ASSERT_TRUE(wait_stat_above(stats_fd, OOMD_PSI_STAT_OOM_DECLARED,
+				    base_oom),
+		    "psi_oom_declared");
+	assert_survived(&vip, "vip_survived");
+	assert_survived(&avoid, "avoid_survived");
+	ASSERT_EQ(read_stat_fd(stats_fd,
+			       OOMD_PSI_STAT_LAST_PRESSURED_CGROUP),
+		  slice_id, "last_pressured_slice");
+	if (ASSERT_OK(read_decision(bpf_map__fd(react_skel->maps.oomd_decisions),
+				    &dec), "read_decision"))
+		ASSERT_EQ(dec.target_cgid, victim_id, "last_reclaimed_victim");
+
+cleanup:
+	if (skel && bpf_map__fd(skel->maps.pressure_threshold_pct) >= 0)
+		set_u64_map(bpf_map__fd(skel->maps.pressure_threshold_pct), 0);
+	bpf_link__destroy(tp_link);
+	test_oomd_psi__destroy(skel);
+	bpf_link__destroy(ops_link);
+	test_oomd_reactive__destroy(react_skel);
+	memory_holder_cleanup(&victim);
+	memory_holder_cleanup(&avoid);
+	memory_holder_cleanup(&vip);
+	if (victim_fd >= 0)
+		close(victim_fd);
+	if (avoid_fd >= 0)
+		close(avoid_fd);
+	if (vip_fd >= 0)
+		close(vip_fd);
+	if (slice_fd >= 0)
+		close(slice_fd);
+	if (root_cg_fd >= 0)
+		close(root_cg_fd);
+	cleanup_cgroup_environment();
+}
+
+/*
+ * Serialized because this test attaches to the global psi_avgs_work_tp
+ * tracepoint and drives real memory pressure under memory.high.
+ */
+void serial_test_oomd_psi(void)
+{
+	if (test__start_subtest("user_oomd_psi_slice_selection"))
+		run_user_oomd_psi_slice_test();
+}
diff --git a/tools/testing/selftests/bpf/progs/test_oomd_psi.c b/tools/testing/selftests/bpf/progs/test_oomd_psi.c
new file mode 100644
index 000000000000..8e069d44fdd0
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/test_oomd_psi.c
@@ -0,0 +1,2 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include "../../../../kernel/bpf/preload/oomd/oomd_psi.bpf.c"
-- 
2.98.0.rc1.299.g237ac43ce3-goog


