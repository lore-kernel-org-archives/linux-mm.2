Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0F0F1606A6B4
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 23:33:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=c6E6JCKe
Received: by kanga.kvack.org (Postfix)
	id 2CF086B0603; Thu, 17 Dec 2026 18:32:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 251B76B0604; Thu, 17 Dec 2026 18:32:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 118CD6B0605; Thu, 17 Dec 2026 18:32:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D6E6D6B0603
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:32:34 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 5FCD51C3CB6
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:32:34 +0000 (UTC)
X-FDA: 85555076628.07.71B122F
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	by imf10.hostedemail.com (Postfix) with ESMTP id 8A8A3C001C
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:32:32 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=c6E6JCKe;
	spf=pass (imf10.hostedemail.com: domain of 3D3EkawcKCOIFKEVHSRKSSKPI.GSQPMRYb-QQOZEGO.SVK@flex--bgardon.bounces.google.com designates 209.85.210.71 as permitted sender) smtp.mailfrom=3D3EkawcKCOIFKEVHSRKSSKPI.GSQPMRYb-QQOZEGO.SVK@flex--bgardon.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797550352;
	b=H6FiDrmHSy1Mfqx3udM+qt2ScEmE/KV3T/OmHvinvRb9bcLFXpUlz/2kASliAwLpMTxZaf
	3K+me+JN2SnN8ScNUQo62H9hhD7/Zd1bT8t6ZD1l4vVLcD+dRtk8JA9D5hUOtPd7OwNkVJ
	DJjVXA3mtyNnOgGeBws0vPJnoi4RjEE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797550352;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XxzsmjdaABrz8+h4K9AhNmLF5FW9iGgIo7BUnJiPGQY=;
	b=eEGvPEYzgctKG0dpTFEDT5mSdOr7HVTkl6qG41tgr8ZDUGL61/flx0km6nwgDpnc7KDjAy
	HQDM0gkQv5AIbPQWjgjiCv0l/1bMxvyNdjoQnIEeXkPO1aeZ5cqbutZpFlgAirzfWj5aFe
	uCuN7+9UMRyISS4uvPTEMJlfZE6qRgE=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=c6E6JCKe;
	spf=pass (imf10.hostedemail.com: domain of 3D3EkawcKCOIFKEVHSRKSSKPI.GSQPMRYb-QQOZEGO.SVK@flex--bgardon.bounces.google.com designates 209.85.210.71 as permitted sender) smtp.mailfrom=3D3EkawcKCOIFKEVHSRKSSKPI.GSQPMRYb-QQOZEGO.SVK@flex--bgardon.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-8632a144987so1193781a34.2
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:32:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797550352; x=1798155152; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XxzsmjdaABrz8+h4K9AhNmLF5FW9iGgIo7BUnJiPGQY=;
        b=c6E6JCKedzVA2vZpd9q0oYzEkC7s+niuL7SwajAJB1Zpr3JEaBL3wBC23Z/W4i+JVq
         j6GjqxjWJz3HNQpkXBeOZr+hz9Ho4eHVS3YVoow2+MbavusVuFFV2Px3HuqyiMOADYx3
         KEO2YMaRsCV+DUWhkGBfkuhDrcC/LmYBED3U5+1vjgz2l4xYTwjeE7Tsrsmzql66b772
         ndzYdIVMUr3VxajM/UT+fMuX0Yu+nZYwNOpAeC96rmURcCs2nKZ3KrTEV2PK2g+z1ldl
         1gVTFzWU3YA44t9gCUnJYxHIAWm8Z3BSAugrpaf1iCGlnFiPBXrNoBRRkYbim20qRgOr
         3gcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550352; x=1798155152;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XxzsmjdaABrz8+h4K9AhNmLF5FW9iGgIo7BUnJiPGQY=;
        b=yjhD6Gy3ed7m5QomGCnUamyRbGESN9GrNZEdh8hLS3UeRi0tGTmrwJwoppMLmENW/0
         WJWibBazKKO678EoIe3bSLLrdn4dqBRjhw4rt2J9ajnCKBEj03zl2D6EXB7kLoS1YlXu
         B8Yt4ohy5Y6BvpOWTFytsjaj4yiAUf38PpuAfyJvmOphDyG7nTFbQXBOneBlrecnLPCF
         RxCfE7JZeYDCT2Aua84dAR6KCYVkf1mcrAEquIgzmWe9PfKok/MjzSKsDRqvw+54Nm9k
         uvfOEsCsDZOfGLwDqymaQI6AZc0GHMp9UbKzZK3f38T8xxsXvIBYRmDTlo7w740DWNps
         bxbw==
X-Forwarded-Encrypted: i=1; AL+hErHwCsLk/mWDWGvPr+/N5F9ct5Sj0Wcz3MlzRYQAp99JF2P38vp6q5i8BA5KtE3zLPchqlIhErRDSQ==@kvack.org
X-Gm-Message-State: AB4q+uFJOdpuClgGuBhTUW1v/ZaFmQY+N+BigR7Y7uYBXLH7UxngTb3G
	/mL9ww/NMY0avPAqmbGG05ywxI5m1QAPQ98YhVp/eDlKHSAxMbsu+gyH0gZjfq21/orlAG5rEEN
	OxlApkq5EIw==
X-Received: from iocrd2-n2.prod.google.com ([2002:a05:6602:a682:20b0:9c3:eac2:1bcf])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:5147:b0:55c:6ea:3e3f
 with SMTP id 5614622812f47-58272ba5555mr2953556b6e.28.1797550351468; Thu, 17
 Dec 2026 15:32:31 -0800 (PST)
Date: Thu, 17 Dec 2026 15:31:37 -0800
In-Reply-To: <cover.1797549893.git.bgardon@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <cover.1797549893.git.bgardon@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <79a103dd95cdd12a44f1eb0ff16e9f4eab2c5606.1797549893.git.bgardon@google.com>
Subject: [PATCH bpf-next v6 08/36] selftests/bpf: Add verifier negative tests
 for BPF OOM ops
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
X-Rspamd-Queue-Id: 8A8A3C001C
X-Rspamd-Server: rspam03
X-Stat-Signature: yi8egurcocmzpwuqkgfkury9omf1rja7
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797550352-723600
X-HE-Meta: U2FsdGVkX1+dUxuTGVcJjl3f4hvHA+WgPeQaOgVu92H7NAaiCZ69QJgqQ+rkUKuA+wotkAFHcOwTrWWusjZk0NBAafQV8jFEX7s5x00563o2u69oNcIlGxfu3wAGGwktZRC4jN3151DZ2PXlCUgIcK94DqvIE4xrXvmAWm3z5SMJxbhz+fdx27/Avm/utF5+9uIvdrkQo2QH4kK4augJrS9fx9lQ/2zorEhxkmwy3vn7bIFpqdV6edaEpOOc5qG8j3uV0/rMd8J5tIOA6irqlWKjExctc9/yCBc2EJ+UVp/lK5u2UC+CpWzcpcifS3cQ0vqSz+gMvHGpCU9a5AVvFr8JuHTIfBMD+npYUfktHMuU175R6cn0cUd6sKAQrnQL3fXgPZDY6f7jqzqmle5Sph52Xm7o8Qot10Tv2S2cYe7cnixAaoaMrMFeqiZMuJ7ItwSmhoz/ftRShu83HRN0evl+D+5ZFJcnjdKi5wRkki3HQKrp9IiK9N++ziEUBoiwzeCzOrx75sS2fiSmVbgBcY9SveI/WTOTwlz8/jp1TdVsrf1WQ1OUORIlJ5yP64PiwAM6S10qkHFR/gbts5Fr3XDQXHvtpx17GI8ZlUHQfBWuBZPm63fflTS9kvk70CxRBLbX0rGCXFxSyl+Y35LM3S1n5CfndAfA75yZf5g0JG4d5ucRGDsdIZQ8a9DMCdxppSEeBkNW54IaDsz9YEleiRUHD98GLpzcmFMNHe4coY78tWaEQ4r/m4tcVSo0OXl9o7NzxBxKii+RX/vSDv7BsQuV1dMuAyB8RUZJ0Z+k+rbexAwzNV2V+y+nPW2INAmNa+/8ZA1uEd6Dy6wYWJGFqXqt6vTi/PfiwtQYTWj8M+3pCaFpY5JRetd71blWYm986I79t9EqIQhfoo6UH0aTGckzKUkn32884b32sLxFwpt4kC+1cACfnPz7APN6s1dFVly9HRByna9+gVEdC+1
 WhlJP268
 dYiLz71w7qZbsqw3QI/k/ydTUt2CLnwV0u5FjfIcsGDVGrMOHSjBFqB33JxF5MPUukbu0VkvsB9VjQfO8350N5BfvJEUDgyvSvfOVNBllo9MfB2A1+4rVWyPr+Q25ndOD7y83X3Wb+HwO4YTT3ur4wL5Qc33U700P8lwd3qZ7sru1Y67DKVih3aiT6wuYxqSwdhWNZw2DJyAw6wra15wgIKwR48Pw8YBCxGsZfCgOHaflQ4dtJTSPaXVWRig/Vp63gp+JPyRnqXdU2epDpjA38EBC6jvQV+E4B2isx49KqTmThB8M47FMgV1Zuk8nUpXFApe5w/IXv9HxiZzl41eABGzyYzipN2PoHQKpOSkCYTRre/UYHmGmmC/p5wTndq1UWq7h5xJNUBhhgn9nilFRxSkIfGMQlJ5c3P5jZOwNpA9t2s5mTKSWVPJHQrIdrnoJAJnfQ6g7hh3zCBFlxqNweF1HPA8+7OSDLJG7Jm5gBEzDTxY1qLrv886BkSo85eBvS+lBTo4wety/e9ZpgJkES/6g1wpuiZ/Sx6/vn1QQu7o4M19weSNh1cp/M3ckYo7CVFMLpP019CenEKis70IO0rnwYNh8QUgP3uKiooGRIvWz7t7hdLD3N8LEoxKhiEuQdsCJBdWFMrkE9r9Uh9eYJ9zEvNgQ5M30vpwGHYSEF//TKzjJMsIBawBvfUKzXZno447gWivzjop/q3Afv9jk2DF3oQldAhYLctIxbNXHpjiYbb6oRMd1FXwQhgHmDDd/A49M7lxbAgpJKXzE0Vg3Yz4xiLlB/QbRygMBvEdyeVxcFYxQFanmzepOqH6fyPcu+T2O2IqM62f4blqz43jjSyU4xtnOhPkN31KxJe4rLTZnl5EE/ktw3jDxUZ+M9uYELjRm
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add verifier negative tests verifying BPF OOM safety boundaries:
- bpf_oom_kill_process() is rejected from SEC("syscall"),
- non-allowlisted sleepable kfuncs (bpf_copy_from_user_task_str()) and
  dual-mode sleepable kfuncs (bpf_dynptr_from_file()) are rejected from
  bpf_oom_ops handle_out_of_memory callbacks.

Signed-off-by: Ben Gardon <bgardon@google.com>
---
v4 -> v5:
- New patch adding verifier negative tests for bpf_oom_kill_process(),
  non-allowlisted sleepable kfuncs, and dual-mode sleepable kfuncs.
---
 .../selftests/bpf/prog_tests/test_oom_neg.c   | 14 +++++++++++
 .../bpf/progs/test_oom_fail_dummy_ops.c       | 19 +++++++++++++++
 .../bpf/progs/test_oom_fail_ops_dual_mode.c   | 23 ++++++++++++++++++
 .../bpf/progs/test_oom_fail_ops_sleepable.c   | 24 +++++++++++++++++++
 .../bpf/progs/test_oom_fail_syscall.c         | 15 ++++++++++++
 5 files changed, 95 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/test_oom_neg.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oom_fail_dummy_ops.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oom_fail_ops_dual_mode.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oom_fail_ops_sleepable.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oom_fail_syscall.c

diff --git a/tools/testing/selftests/bpf/prog_tests/test_oom_neg.c b/tools/testing/selftests/bpf/prog_tests/test_oom_neg.c
new file mode 100644
index 000000000000..51390d08d17d
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/test_oom_neg.c
@@ -0,0 +1,14 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <test_progs.h>
+#include "test_oom_fail_syscall.skel.h"
+#include "test_oom_fail_dummy_ops.skel.h"
+#include "test_oom_fail_ops_sleepable.skel.h"
+#include "test_oom_fail_ops_dual_mode.skel.h"
+
+void test_oom_neg(void)
+{
+	RUN_TESTS(test_oom_fail_syscall);
+	RUN_TESTS(test_oom_fail_dummy_ops);
+	RUN_TESTS(test_oom_fail_ops_sleepable);
+	RUN_TESTS(test_oom_fail_ops_dual_mode);
+}
diff --git a/tools/testing/selftests/bpf/progs/test_oom_fail_dummy_ops.c b/tools/testing/selftests/bpf/progs/test_oom_fail_dummy_ops.c
new file mode 100644
index 000000000000..31db1afee905
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/test_oom_fail_dummy_ops.c
@@ -0,0 +1,19 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include "vmlinux.h"
+#include <bpf/bpf_helpers.h>
+#include <bpf/bpf_tracing.h>
+#include "bpf_misc.h"
+
+char _license[] SEC("license") = "GPL";
+
+SEC("struct_ops.s/test_sleepable")
+__failure __msg("calling kernel function bpf_oom_kill_process is not allowed")
+int BPF_PROG(dummy_ops_call_oom_kill_process, struct bpf_dummy_ops_state *cb)
+{
+	return bpf_oom_kill_process(NULL, NULL, "disallowed");
+}
+
+SEC(".struct_ops")
+struct bpf_dummy_ops fail_dummy_ops = {
+	.test_sleepable = (void *)dummy_ops_call_oom_kill_process,
+};
diff --git a/tools/testing/selftests/bpf/progs/test_oom_fail_ops_dual_mode.c b/tools/testing/selftests/bpf/progs/test_oom_fail_ops_dual_mode.c
new file mode 100644
index 000000000000..8b927595f428
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/test_oom_fail_ops_dual_mode.c
@@ -0,0 +1,23 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include "vmlinux.h"
+#include <bpf/bpf_helpers.h>
+#include <bpf/bpf_tracing.h>
+#include "bpf_misc.h"
+
+char _license[] SEC("license") = "GPL";
+
+SEC("struct_ops.s/handle_out_of_memory")
+__failure __msg("calling kernel function bpf_dynptr_from_file is not allowed")
+int BPF_PROG(ops_call_dynptr_from_file, struct oom_control *oc,
+	     struct cgroup *cgrp)
+{
+	struct bpf_dynptr ptr;
+
+	return bpf_dynptr_from_file(NULL, 0, &ptr);
+}
+
+SEC(".struct_ops.link")
+struct bpf_oom_ops fail_oom_ops_dual_mode = {
+	.name = "fail_ops_dual_mode",
+	.handle_out_of_memory = (void *)ops_call_dynptr_from_file,
+};
diff --git a/tools/testing/selftests/bpf/progs/test_oom_fail_ops_sleepable.c b/tools/testing/selftests/bpf/progs/test_oom_fail_ops_sleepable.c
new file mode 100644
index 000000000000..e7bde123e01b
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/test_oom_fail_ops_sleepable.c
@@ -0,0 +1,24 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include "vmlinux.h"
+#include <bpf/bpf_helpers.h>
+#include <bpf/bpf_tracing.h>
+#include "bpf_misc.h"
+
+char _license[] SEC("license") = "GPL";
+
+SEC("struct_ops.s/handle_out_of_memory")
+__failure __msg("calling kernel function bpf_copy_from_user_task_str is not allowed")
+int BPF_PROG(ops_call_copy_from_user_task_str, struct oom_control *oc,
+	     struct cgroup *cgrp)
+{
+	struct task_struct *task = bpf_get_current_task_btf();
+	char buf[16];
+
+	return bpf_copy_from_user_task_str(buf, sizeof(buf), NULL, task, 0);
+}
+
+SEC(".struct_ops.link")
+struct bpf_oom_ops fail_oom_ops = {
+	.name = "fail_ops_sleepable",
+	.handle_out_of_memory = (void *)ops_call_copy_from_user_task_str,
+};
diff --git a/tools/testing/selftests/bpf/progs/test_oom_fail_syscall.c b/tools/testing/selftests/bpf/progs/test_oom_fail_syscall.c
new file mode 100644
index 000000000000..e6aa7017f500
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/test_oom_fail_syscall.c
@@ -0,0 +1,15 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include "vmlinux.h"
+#include <bpf/bpf_helpers.h>
+#include "bpf_misc.h"
+
+char _license[] SEC("license") = "GPL";
+
+SEC("syscall")
+__failure __msg("calling kernel function bpf_oom_kill_process is not allowed")
+int syscall_call_oom_kill_process(void *ctx)
+{
+	struct task_struct *task = bpf_get_current_task_btf();
+
+	return bpf_oom_kill_process(NULL, task, "disallowed");
+}
-- 
2.98.0.rc1.299.g237ac43ce3-goog


