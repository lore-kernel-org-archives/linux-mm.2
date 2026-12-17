Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C1B1A606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 23:36:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f9NVZxX7
Received: by kanga.kvack.org (Postfix)
	id 3D9E16B0634; Thu, 17 Dec 2026 18:33:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 363D66B0635; Thu, 17 Dec 2026 18:33:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 22BCD6B0636; Thu, 17 Dec 2026 18:33:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D87886B0634
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:33:08 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 61AA040485
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:33:08 +0000 (UTC)
X-FDA: 85555078056.04.589F6C4
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	by imf22.hostedemail.com (Postfix) with ESMTP id 9FEA8C0006
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:33:06 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=f9NVZxX7;
	spf=pass (imf22.hostedemail.com: domain of 3MXEkawcKCAYhmgxjutmuumrk.iusrot03-ssq1giq.uxm@flex--bgardon.bounces.google.com designates 209.85.167.197 as permitted sender) smtp.mailfrom=3MXEkawcKCAYhmgxjutmuumrk.iusrot03-ssq1giq.uxm@flex--bgardon.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797550386;
	b=qxr60kABsC42cMeXKbIKrWbwpsSeHpv1tay3281zzajpNhR0Q7cSipDTSMCSmpS1+T2st4
	uz5WvCW7P+xwhqHaOEdwDX0exbab1bDIamdxCkE/O5cT8LN6qt3TysN9GY3PqnXadTOaur
	fRw2FjyTI/ZZL6JMtIbif0bIhLKLmag=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797550386;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JIcdg8d5Bhcr24SJBAIBVzVJYU7Hm7d2BGnEA4oZadY=;
	b=b37Q6zCLN04uOA6q8UjmNMAPZIkskfYK4xcmc+lIxBIlFErAN8k2bskLw+Byt9ymYgnUlD
	8KSMHTPjOsSFBIDwxty/7f1VKlWvZqSIAhkGw/nVwmtQGGUpFQjW5D7E4zZAHs25G3Lqg+
	YwraDvi1a/VzdrJTjPoTo06IxmTtvlk=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=f9NVZxX7;
	spf=pass (imf22.hostedemail.com: domain of 3MXEkawcKCAYhmgxjutmuumrk.iusrot03-ssq1giq.uxm@flex--bgardon.bounces.google.com designates 209.85.167.197 as permitted sender) smtp.mailfrom=3MXEkawcKCAYhmgxjutmuumrk.iusrot03-ssq1giq.uxm@flex--bgardon.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4ab4f652f9bso1315842b6e.0
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:33:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797550386; x=1798155186; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JIcdg8d5Bhcr24SJBAIBVzVJYU7Hm7d2BGnEA4oZadY=;
        b=f9NVZxX7EfD7AhMmtYmUmG7FUgFBA9PC0WAs5VKeyPjjjo3JPh20c81WLYrsRTFnwl
         DOZcrVgOcrVQsVvXcb9D44rBtaocWXh8HFO+YquOrhKE1tO6gl0E5+BpuUJTWphNNId5
         4F0jOXxDEilu/ve1W6WZnszlNGJs2OOrly/URYf12WEJCB3t5JdFN3DTxj27dkdfjr7u
         8lwIIrk/P9ThK+0IbG/anpK8fFaTeHJbrz59ourZBSFpTgaHzmLZasud/hfKqJMB3nwu
         BL7VpmvI133eJQB93pSQohxRrtRc3Ha3yuOn5PSh95Sys6OGo2woiMPW5NEAmCxzXmoA
         z/Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550386; x=1798155186;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JIcdg8d5Bhcr24SJBAIBVzVJYU7Hm7d2BGnEA4oZadY=;
        b=tiJ0SBUVlf907R2MhXIZrG4hcbqEaZo7J9TYWyLAJUpNUVUn29NRQmqFB5AehzVEf/
         ELJaPY2p6OGIbb2qfTWMX7bmjMNB15OttBrgCN46hTBqj2y3MWlgi4POfHhaVesIGtHz
         khn6cl2V0Wi5KyL0+X3Rr09AVHvzsxrsmQVDAAxN3QhFo7ztUVEqrFsp5Hw8sMH9QyC0
         RmiMcki31f7u7ml6B0baJdwNKuQ0NUoE2sDsAI3EfKkfWOOqI00mteYNt/hz2Lfr6deD
         kq9T0BkPhIgUjztEy2mBXHcDANQg+3HqAmDfhwgDZ8D/jOjBLXoKHwnd9/7ic0Zbp/QN
         GeBg==
X-Forwarded-Encrypted: i=1; AL+hErEk/Jm9JAyePboUvqThDtyrHI2c4ECZD51zInF4Cjt82iJF87mQ6rmnYffxDLIR4GHIRWwrw6zrEg==@kvack.org
X-Gm-Message-State: AB4q+uGBEGVR9WNQCTA8ivPkVH8vWHcv8YZpvfvi4fmI2hvR+4a+FMAS
	OM6I75MVmZZEu6YSjf6oHycBel2um6LJdsIxJeAm53qlSoDPYd8aYYPvBByXA4KU8Ayx3ICkcFc
	J5uWxFM8mcA==
X-Received: from jabel8.prod.google.com ([2002:a05:6638:4d88:b0:624:4d26:425a])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:1a02:b0:567:cbf5:bb95
 with SMTP id 5614622812f47-5826e98c9bemr2762116b6e.7.1797550385506; Thu, 17
 Dec 2026 15:33:05 -0800 (PST)
Date: Thu, 17 Dec 2026 15:32:04 -0800
In-Reply-To: <cover.1797549893.git.bgardon@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <cover.1797549893.git.bgardon@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <3343c15d5c60cad508261b2042ee6f235f743046.1797549893.git.bgardon@google.com>
Subject: [PATCH bpf-next v6 35/36] selftests/bpf: Add bpf_mem_cgroup_raise_max()
 OOM test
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
X-Stat-Signature: 1g14otgr15djmtge4qakhtps4yq1qocu
X-Rspam-User:
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 9FEA8C0006
X-Rspamd-Server: rspam01
X-HE-Tag: 1797550386-529441
X-HE-Meta: U2FsdGVkX1+T+WVgBA4xkyRlqlOT8XfVvl+xVRTm/q8erduMVcosL5yssJaxQkMbtht3GQMNb1h5YsQuc+Lqbh8Sc+f3gq01Rrkj3+MhJCk81pGd8RAo96F2NgfFOo0jinMDx+KQZpGn1jlUZmEAEUWtg94nOipkWq+Eeg2jI7UIPWqmcH205kU2PPr1n7T/rqfXyHEKSTtQnBexp/RdKObw+S0PNRN3VyOtRMFWy+Sx+5OgyWvQ4+8Mh6aqH4U0fNfClj3R/VfAaNh8x+RVXVQmVq6l+FQbWJ1YeEFg5MkUMU0RwFS6gen5ZHP4+nNonIdz0GlZVXzojHPE+p9+CyCa6jIWwQnGbUnJNlPdodzvuqycwSH2Y3PpnaFo560yob0CNVrpNr+G6mbMk7POJ+G2XG5OPsqtPqsQHsfHRFxTUJ2diIBJh2oK/hDROmXHS3CzJf5bJEv9qFvdW9yh/roZV9Wn0/CcsktB4zKwFX80w6puA8Sem33wCxI7fGT9B9Hy1TE9+qSDNDdEPEyutRUQ0W1DeaKP7hM07PkijbpqE7RNmgokFid9z1HtOzADCzX11u8nrNGqHZD5YnBhmJiVnaq6dX5gkEX+oV3n+pMmnLInQGwKif8ve91KNQ3qK75TRZPqTW+xY+aQLYT67Qtz8fz+zNbbNDImue0HiCl54wfDQm4Au4VxLQNmxJ+mRCpTvME7YNZ8fscmLadncLhJulWSRMdYAawmqEn0HmNeAUI2Iqj6r6cwmigY1y/o5oRVs/FaQPNWUqSwvFM63ziXm8PnPcNNpo8UOQ6VMv27cgbIqzkTEwqy5oimBcWwtNGWmo9FllyVlolrn770l45SThn9G8KGmgU/Xwz7rBZrpHVWkYzWVpls0T4V/ld1FJoqmhTu37wzj7HMgPF1MrMmmO6/JIcXWs1KVYtiYUWv3V5PsXKoS9KZrrv+kVsaNqGVaA/9B9RKhIU9FVQ
 vurATpUY
 WsA6TOYPfg8vxvj5n/g2tW7MrJEknU3EDzN1BYdz6PWxuEhHn4xZ3Esv3O4NZ0H8D6gUn6mBPhHW8PErL6E9/CnzR2BvuC5iHKHfDm5njz7nz44L7NTxv8C18NF2/3zdDD8TirzAF+nnjeUp3llkDvckVBTU+UT050nvRKuBaPom8gfc21LjtBlXzYBoz0DhxACur0EKlOqVnUTuO5OG28JIMW2ebmVM1AdwJ23PSDRcQryqyguSOO3S2+JUTMWov/NEf3h6KGQz3l01eSrESSuvmosiaAF1swx9C0ZxtIl0CaGKbE0y78uy/n3ktlh/L3pR+kYvZT7DLkbKFRoeez7XD/i2alebk3ETztp2xFOE7Cbyo1UZc1BDEsgkDISLA2SM/6rTqJu0EaszOyLPObOu7UFpqD8K4EmknAVrSYErbM2YBvyqGsEJdnmRVdPeIuUJicBvIxKo/Qa2r+oGZbKN9dzY64FJOZ2IhRAf5c3wg7UjqA6A52sTUjl/uWIi0SoSR78+/+dn6ZYGc1yRFqcOOvjwR2Zwja2rRmSx5xIhblHbqFjwrsm9ObP2JDHo/99pg/r+phIBElJj8qD2KiFF/gg2JzX+NR9MKhEk8/5HsewP68rXLydfDxiFoqA0M2auJnUOb/MMpepKabJGCoiKQc1/NQnzgER3R0pwo9DysZF9h3hXcChI+MwqxJJs7zTc/Hlv4nVMQ6ylwzC3cNE4x1LRe2W0kpxIJj5B8u+dTuLftnxdyQi2p+azHSCh1z136qt9Qv4ycLaN0TvxsDKMb+h0rfDJBlkNlT881EumSOKmkijhJKxoN7q2CPkOqpUt6UtnM9G7T2AhGL/yotD72JbolFtpQolAFDwu7jInllXVrrpaAzjM21aT4SdGviXwoNwApElouZYo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a BPF selftest attaching a BPF OOM handler to a small memory
cgroup, which calls bpf_mem_cgroup_raise_max() to expand memory.max
on OOM. This allows a 24 MB allocation to succeed without terminating the
allocating task.

Also verify BPF_PROG_TYPE_SYSCALL negative and boundary cases: equal or
lower limits and root memcg return -EINVAL, while UINT64_MAX clamps
cleanly to "max".

Signed-off-by: Ben Gardon <bgardon@google.com>
---
v5 -> v6:
- Re-merged from proactive follow-up series and switched strstr() checks
  to ASSERT_HAS_SUBSTR().
---
 .../bpf/prog_tests/test_oom_raise_max.c       | 136 ++++++++++++++++++
 .../selftests/bpf/progs/test_oom_raise_max.c  |  55 +++++++
 .../selftests/bpf/progs/test_oom_raise_max.h  |  10 ++
 3 files changed, 201 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/test_oom_raise_max.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oom_raise_max.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oom_raise_max.h

diff --git a/tools/testing/selftests/bpf/prog_tests/test_oom_raise_max.c b/tools/testing/selftests/bpf/prog_tests/test_oom_raise_max.c
new file mode 100644
index 000000000000..b5f37b1357f3
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/test_oom_raise_max.c
@@ -0,0 +1,136 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include <errno.h>
+#include <stdint.h>
+#include <sys/wait.h>
+#include <test_progs.h>
+#include <bpf/bpf.h>
+
+#include "cgroup_helpers.h"
+#include "memory_holder.h"
+
+#define MB (1024UL * 1024UL)
+#include "progs/test_oom_raise_max.h"
+#include "test_oom_raise_max.skel.h"
+
+/*
+ * Serialized because this test attaches a bpf_oom_ops handler and triggers a
+ * real memcg OOM, which can collide with other OOM tests under test_progs -j.
+ */
+void serial_test_oom_raise_max(void)
+{
+	LIBBPF_OPTS(bpf_cgroup_opts, opts);
+	const char *cg_path = "/oom_raise_test";
+	struct test_oom_raise_max *skel = NULL;
+	struct bpf_link *link = NULL;
+	struct raise_max_args args = {};
+	struct memory_holder worker;
+	int cg_fd = -1, prog_fd, status = 0;
+	unsigned long long cg_id;
+	char buf[256] = {};
+	char pbuf[32];
+	LIBBPF_OPTS(bpf_test_run_opts, topts,
+		.ctx_in = &args,
+		.ctx_size_in = sizeof(args),
+	);
+
+	memory_holder_init(&worker);
+
+	if (!ASSERT_OK(setup_cgroup_environment(), "setup_cgroup_env"))
+		goto cleanup;
+
+	cg_fd = create_and_get_cgroup(cg_path);
+	if (!ASSERT_GE(cg_fd, 0, "create_cgroup"))
+		goto cleanup;
+
+	cg_id = get_cgroup_id(cg_path);
+	if (!ASSERT_GT(cg_id, 0, "get_cgroup_id"))
+		goto cleanup;
+
+	snprintf(buf, sizeof(buf), "%lu", 16 * MB);
+	if (!ASSERT_OK(write_cgroup_file(cg_path, "memory.max", buf),
+		       "set memory.max"))
+		goto cleanup;
+	write_cgroup_file(cg_path, "memory.swap.max", "0");
+
+	skel = test_oom_raise_max__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "open_and_load"))
+		goto cleanup;
+
+	skel->bss->new_max_bytes = 64 * MB;
+
+	link = bpf_map__attach_cgroup_opts(skel->maps.test_bpf_oom_raise,
+					   cg_fd, &opts);
+	if (!ASSERT_OK_PTR(link, "attach_cgroup")) {
+		link = NULL;
+		goto cleanup;
+	}
+
+	if (!ASSERT_OK(memory_holder_spawn(&worker, 24 * MB, 0, 0, true),
+		       "spawn_worker"))
+		goto cleanup;
+
+	snprintf(pbuf, sizeof(pbuf), "%d", worker.pid);
+	if (!ASSERT_OK(write_cgroup_file(cg_path, "cgroup.procs", pbuf),
+		       "place_worker") ||
+	    !ASSERT_OK(memory_holder_start(&worker), "start_worker"))
+		goto cleanup;
+
+	if (ASSERT_EQ(waitpid(worker.pid, &status, 0), worker.pid, "waitpid")) {
+		worker.pid = -1;
+		ASSERT_TRUE(WIFEXITED(status) && WEXITSTATUS(status) == 0,
+			    "child_survived");
+	}
+
+	if (ASSERT_OK(read_cgroup_file(cg_path, "memory.max", buf, sizeof(buf)),
+		      "read memory.max")) {
+		char expected[64];
+
+		snprintf(expected, sizeof(expected), "%lu\n", 64 * MB);
+		ASSERT_STREQ(buf, expected, "memory.max raised");
+	}
+
+	if (ASSERT_OK(read_cgroup_file(cg_path, "memory.events", buf,
+				       sizeof(buf)), "read memory.events")) {
+		ASSERT_HAS_SUBSTR(buf, "\noom 1\n", "oom event recorded");
+		ASSERT_HAS_SUBSTR(buf, "\noom_kill 0\n", "no task killed");
+	}
+
+	/* Verify SYSCALL boundary and negative checks */
+	prog_fd = bpf_program__fd(skel->progs.test_raise_max_syscall);
+
+	/* Equal limit must return -EINVAL */
+	args.cgroup_id = cg_id;
+	args.max_bytes = 64 * MB;
+	if (ASSERT_OK(bpf_prog_test_run_opts(prog_fd, &topts), "run_equal"))
+		ASSERT_EQ((int)topts.retval, -EINVAL, "reject_equal");
+
+	/* Lower limit must return -EINVAL */
+	args.cgroup_id = cg_id;
+	args.max_bytes = 32 * MB;
+	if (ASSERT_OK(bpf_prog_test_run_opts(prog_fd, &topts), "run_lower"))
+		ASSERT_EQ((int)topts.retval, -EINVAL, "reject_lower");
+
+	/* Root memcg must return -EINVAL */
+	args.cgroup_id = 0;
+	args.max_bytes = UINT64_MAX;
+	if (ASSERT_OK(bpf_prog_test_run_opts(prog_fd, &topts), "run_root"))
+		ASSERT_EQ((int)topts.retval, -EINVAL, "reject_root");
+
+	/* UINT64_MAX must clamp cleanly to "max" */
+	args.cgroup_id = cg_id;
+	args.max_bytes = UINT64_MAX;
+	if (ASSERT_OK(bpf_prog_test_run_opts(prog_fd, &topts), "run_max"))
+		ASSERT_OK((int)topts.retval, "raise_to_max");
+
+	if (ASSERT_OK(read_cgroup_file(cg_path, "memory.max", buf, sizeof(buf)),
+		      "read memory.max after UINT64_MAX"))
+		ASSERT_STREQ(buf, "max\n", "memory.max unlimited");
+
+cleanup:
+	memory_holder_cleanup(&worker);
+	bpf_link__destroy(link);
+	if (cg_fd >= 0)
+		close(cg_fd);
+	test_oom_raise_max__destroy(skel);
+	cleanup_cgroup_environment();
+}
diff --git a/tools/testing/selftests/bpf/progs/test_oom_raise_max.c b/tools/testing/selftests/bpf/progs/test_oom_raise_max.c
new file mode 100644
index 000000000000..e58e382791aa
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/test_oom_raise_max.c
@@ -0,0 +1,55 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include "vmlinux.h"
+#include <errno.h>
+#include <bpf/bpf_helpers.h>
+#include <bpf/bpf_tracing.h>
+#include "test_oom_raise_max.h"
+
+char _license[] SEC("license") = "GPL";
+
+__u64 new_max_bytes;
+
+SEC("struct_ops.s/handle_out_of_memory")
+int BPF_PROG(test_raise_max_oom, struct oom_control *oc, struct cgroup *cgrp)
+{
+	struct mem_cgroup *memcg = oc->memcg;
+
+	if (!memcg)
+		return 0;
+
+	if (bpf_mem_cgroup_raise_max(memcg, new_max_bytes))
+		return 0;
+
+	return 1;
+}
+
+SEC("syscall")
+int test_raise_max_syscall(struct raise_max_args *args)
+{
+	struct mem_cgroup *memcg;
+	int ret;
+
+	if (args->cgroup_id) {
+		struct cgroup *cgrp = bpf_cgroup_from_id(args->cgroup_id);
+
+		if (!cgrp)
+			return -ENOENT;
+		memcg = bpf_get_mem_cgroup(&cgrp->self);
+		bpf_cgroup_release(cgrp);
+	} else {
+		memcg = bpf_get_root_mem_cgroup();
+	}
+
+	if (!memcg)
+		return -ENODEV;
+
+	ret = bpf_mem_cgroup_raise_max(memcg, args->max_bytes);
+	bpf_put_mem_cgroup(memcg);
+	return ret;
+}
+
+SEC(".struct_ops.link")
+struct bpf_oom_ops test_bpf_oom_raise = {
+	.name = "bpf_oom_raise_max",
+	.handle_out_of_memory = (void *)test_raise_max_oom,
+};
diff --git a/tools/testing/selftests/bpf/progs/test_oom_raise_max.h b/tools/testing/selftests/bpf/progs/test_oom_raise_max.h
new file mode 100644
index 000000000000..f25bde9a295a
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/test_oom_raise_max.h
@@ -0,0 +1,10 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef __TEST_OOM_RAISE_MAX_H
+#define __TEST_OOM_RAISE_MAX_H
+
+struct raise_max_args {
+	__u64 cgroup_id;
+	__u64 max_bytes;
+};
+
+#endif /* __TEST_OOM_RAISE_MAX_H */
-- 
2.98.0.rc1.299.g237ac43ce3-goog


