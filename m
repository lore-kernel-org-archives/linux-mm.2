Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 96FD3606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 23:35:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MC7LImZR
Received: by kanga.kvack.org (Postfix)
	id 783956B0628; Thu, 17 Dec 2026 18:33:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7355E6B0630; Thu, 17 Dec 2026 18:33:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4C47E6B0628; Thu, 17 Dec 2026 18:33:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 8F3CE6B062F
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:33:01 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id CDB2BA04C3
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:33:00 +0000 (UTC)
X-FDA: 85555077720.25.FF6F4BA
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	by imf21.hostedemail.com (Postfix) with ESMTP id 00D4F1C0014
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:32:58 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=MC7LImZR;
	spf=pass (imf21.hostedemail.com: domain of 3KXEkawcKCPwfkevhsrksskpi.gsqpmry1-qqozego.svk@flex--bgardon.bounces.google.com designates 209.85.167.200 as permitted sender) smtp.mailfrom=3KXEkawcKCPwfkevhsrksskpi.gsqpmry1-qqozego.svk@flex--bgardon.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797550379;
	b=ZIPZ/mRopQjRjJRIE/YZWzLjvItzYI0uaUQyJlQQZxkGvM1qUmjun18teStGa6kBp+Rz0e
	l6g+cM/2tvS5TTemYYb0xqGhc1AaZ1VRSHA+yLKI9FOiZkzrOqrBOQ3IxIQNHiPuUZ+cnG
	951tOC0fgSLSm0Dl7L1Tl5+RBBINB2c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797550379;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DaVBWlnhlUKuiElGu9fbUs9W/SZMUPm3iIZf+Wp0Dk0=;
	b=QjpFDUxpU3Ez8orJDReUIXIpF59B3EGLZ/FdVtoGQNXjplGoiqH9HqEb55hsSOAt7d+Qwa
	cAowrqnYClqY4VP5iu1HKFwsLwSFdl49OGUjQVWU4L7U8pMs4rhwKCMeTOZ5fO8aNQlC9X
	0KgN4+XJjVuaic5gEK5+uPZsvt9EHzk=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=MC7LImZR;
	spf=pass (imf21.hostedemail.com: domain of 3KXEkawcKCPwfkevhsrksskpi.gsqpmry1-qqozego.svk@flex--bgardon.bounces.google.com designates 209.85.167.200 as permitted sender) smtp.mailfrom=3KXEkawcKCPwfkevhsrksskpi.gsqpmry1-qqozego.svk@flex--bgardon.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-574f8578e48so1993875b6e.2
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:32:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797550378; x=1798155178; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DaVBWlnhlUKuiElGu9fbUs9W/SZMUPm3iIZf+Wp0Dk0=;
        b=MC7LImZRh7YNvitkYJXl0gNsU0cWOg/3Eup7ifqd2g0UI5Fp8yEaLgGbqSYecnER09
         So2hKvL6o8I6a02WACnswOEFacMehPNkiO04ahG2gCSUdZ0OYc8S/gUle2bv2cIH8exz
         ftxEtV8gCMTa4V5OkenzBQdoAF8bFM2VoDWQSn7x3r4aHN3Z6ayO5nxun1YngbrYMZoX
         wCCzaxudh3pqQEEyM6Bj2OorjBOSIPaGtbTFFKIjREkPm1MC73TdeGFN6srrjPtdq/Nu
         R5IBmhgamcHJbLZFqNKO9Ig2jJJ1xRVuGNOqR8I6umEfJwncsINNe4eRsreRtU5dSnME
         F/Pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550378; x=1798155178;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DaVBWlnhlUKuiElGu9fbUs9W/SZMUPm3iIZf+Wp0Dk0=;
        b=CrIcjdxmiBburM9UHKXe/9fFwXsfpmuw7SvRAgbsU3Yrdx5GrN8kse5R7RmCm0sVjY
         0axBZN1KvfjuN3c1BWPqh9WTQB57Mrdu7fAjDoJyHioQDagL4Py/bVf2H+/VtQ7+alLb
         Whk0yKiROUohC07G8jF1OTjkjBz5MnlrqhwY514Yuy0/xNIOkAvujvg4trvsiHTWyThF
         c2YO2KRUipUR3OhtZvRo8gV5hy5tGOfBdpP6gN9l+kzosKMcSGKqg+48zVvqFuSfFB87
         mFwnkReVe8v1i2zvXZ718bsY9LeF2fPCCAR/rMsipJR/xmYJkR5srXm0uvA2yVpVwfhS
         +Kqg==
X-Forwarded-Encrypted: i=1; AL+hErEIeqmpx0cPGOqujhmjQgphXQRSz5a6HLPZt7TXF1CZg4zV9XDxWXf7vazLKCsyWFKtbcuyaI6xPg==@kvack.org
X-Gm-Message-State: AB4q+uE38DfTlfiEUV7mwnpFG4xEC3bklINxG10+fW9c54saHxuzCGoi
	yzvWNoTE3eJW+42szmhqRVRlrA20ASk7Fp1/dSDplV4CMahYzaTm2VdxwL9mS1/9soOPe4LhJjw
	qODturMzc7Q==
X-Received: from ilbdv7-n2.prod.google.com ([2002:a05:6e02:4007:20b0:53d:20f2:6884])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:1985:b0:573:b907:d551
 with SMTP id 5614622812f47-5826e787c83mr2881769b6e.6.1797550377827; Thu, 17
 Dec 2026 15:32:57 -0800 (PST)
Date: Thu, 17 Dec 2026 15:31:58 -0800
In-Reply-To: <cover.1797549893.git.bgardon@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <cover.1797549893.git.bgardon@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <77597fabaa0ced35c7e669b6fda443b4279c6e3d.1797549893.git.bgardon@google.com>
Subject: [PATCH bpf-next v6 29/36] selftests/bpf: Add PSI tracepoint OOM test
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
X-Rspamd-Queue-Id: 00D4F1C0014
X-Rspamd-Server: rspam03
X-Stat-Signature: ezct66r74dm9wtba8ea6fjephzitewfj
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797550378-87289
X-HE-Meta: U2FsdGVkX1/lHHq97L7vNdSjt3jiNg/VZDOlZSuYFt1Jw80BReFWWyF79ADnXHpceJAHWfOV1oAFTnTmilVQrNywIuRyP4dGav5ox2T3IUjzKn+sUTPAsrwYCyrcXNGlS7Ib3SgCjqK/B3GP6Zv8ZUH/shhojm2OySgnJ/2tN9abheS923tkJRNLEzqofps+xaGhqzazaSbnbSiKabkgA+TfNNkfnbZ/EijwHMCYy2rP/nGw9riMLgWY7MOFCQYonNN1pkGamVXsG6AhhdL2qfle9FcPaGOmvY0ZYLOwX3DAhfmJ2B0kD95IeSznqUqf6IFCIsbAIU8Yi4tlxCCYVFrYJLkr6caZykmrow/hsw4/+nvORZ6ob3re+IsGMLddrffi5YHYKlQ4ZoTiy+mnYL1N4F/g2v/QxiOJ+1UmcQfyiIZGZCtG56pGSMQL1LpElYyu6Kms7k7Jq+EctavFyXml8fzdhC1L7G/9orUq3g8+IBQqF2Eclf69I9LxMLotXe+XqledHYCIJgY6aDfF7WCo3UZ8xB0qjOsg/TWFGDtVsSdVcMdCMoTDW/WGAlSVgTFNHcjqacvrW3Y3E+J6i/+9JsZQlKM7zRdY6+m7Ly81cmi2Ve/eHx30UDfRsvso+FyMbNpdYq4c7ql+b7+Cx1W4Yq2AEU+AdxCc3n/j54wMGLITIzhfuF1LjIzppCtRQk+Zeao9kgom9dvlI5UhyJuXId/QhHecj+jWv7QrHIDqNbM6HCGd+ZRb3uRhxYljTCoSItSty5zYXrwxSi2yRrDZkA0zUCCR65bjCxHxo33RQyq54fctQc0GSMy/nVOVDUPIryJbqME2KqonzIXJgfW6LsaUcjkzM4QlSpHw4jMMgahk/QmnCD/uel0tyfm723vg8SBI7xXQK5/ylq2FiyLcrMqWxGVuITHZSFi21BY+gIMl5s/aU2LmBUgIuzpIQAR2KXBtdhud4i8pCPR
 m3HY93/Y
 8MMLgye1ydDu4msWoPgPB/CVUf6LPlF/H+5MM6fH7La8aXPvtQIaZayrGy73oagAYu39E5ZTi5HtfHqE/S1izLuvtdWXaYB2lNHKAeh0I4FFz6IGM7tVAKftxCtxnU437WIeS/rehEHlRXhjiMSVO3+2pJ5PJJ01FikO9REnylRmkxE+EyhikTPdQcoOPBhKfMkIfKPQScSWG4nB4j7HLeedkixrvR7VZWEVRSKaXHYDk08wRIRDm+7r1ay26eP35bfZgkkCMxEfqVyfh4RMFCmIPLtL1Orj5FiXIajtFuBle7RHnLgODRFaItLzQ21u463OweBIMn5vlm1Z0RKbHeb7UTu9v7Jg187DLNUfYImqOWU4ZXRp62dv5H+CHeHkpphednCoISXQPjOoD4/TLAdotkPnEq0Y98yrM+sICRSxCLmzvhiMdBRNWlOTCjyx/bDiLF7TSa6Uj8ebDciRSj5J2sis7ZX/PqtKXbMy6BKHQ/JWd0jCAap/YAo0d8/LOpRbTlY2zQtOrKBrNls9y3lPZL4pa9Qfz+eB9SBRwIMVLkf43Pojuf/CFw+I30oacWxbf1uOMSiTh6C6NOLwj7m3t19qEb4y4BAuZpoUie3Sm8AuKkOl2j9Fu1wuZ/Tb/qWxRmLQL1+4FE6cU5T2hdB5c37r1RMt/AzPdfogt/E/e1Z5LoGtcSc6oDK7D9ebDPc4DTaGiRfP5137q66ajQxtkjLpZwhso+EzgKwHYqAj/Hr7GP/BIeIAgbtSbOOMVwsV/MVx1Ka60PIzBdQvFPN/BUF+Wu9f3VJI1p/MaAklW8sxBs6+7fRgV6fgcN4aHbYrBaJ8+xlcacIiffkB2qANgeqw63AUFYMpX6BiuGEA2tNBxHeoJ1g7Pvw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Roman Gushchin <roman.gushchin@linux.dev>

Add a BPF selftest attaching to the psi_avgs_work_tp tracepoint to
monitor memory pressure in a cgroup throttled by memory.high.

When full memory stall growth exceeds 50 ms within an update interval,
the tracepoint schedules a sleepable bpf_task_work callback that invokes
bpf_out_of_memory() for the pressured cgroup, verifying that the
allocating task is terminated with SIGKILL and memory.events records
oom_kill 1.

Signed-off-by: Roman Gushchin <roman.gushchin@linux.dev>
Co-developed-by: Ben Gardon <bgardon@google.com>
Signed-off-by: Ben Gardon <bgardon@google.com>
---
v5 -> v6:
- Re-merged from proactive follow-up series and switched strstr() check
  to ASSERT_HAS_SUBSTR().

v4 -> v5:
- Read group->total via BPF_CORE_READ_INTO() so progs/test_psi.c
  compiles regardless of whether pahole/bpftool emits total as a 1D or
  2D array in vmlinux.h.

v3 -> v4:
- Updated subject/body from stale "PSI struct ops test" to reflect the
  psi_avgs_work_tp tracepoint design.
- Indexed the BTF-flattened group->total array explicitly as
  total[PSI_AVGS * (NR_PSI_STATES - 1) + PSI_MEM_FULL], added missing
  SPDX header, removed redundant extern __ksym declarations, and
  dropped the first-interval skip.
- Replaced cgroup freezing and racy fork/migration with a sync pipe,
  removed dead struct_ops remnants and FD/child leaks, added runtime PSI
  skip check, verified SIGKILL, and renamed to serial_test_psi().

v3: https://lore.kernel.org/all/20260127024421.494929-18-roman.gushchin@linux.dev/
---
 .../selftests/bpf/prog_tests/test_psi.c       | 116 ++++++++++++++++++
 tools/testing/selftests/bpf/progs/test_psi.c  |  89 ++++++++++++++
 2 files changed, 205 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/test_psi.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_psi.c

diff --git a/tools/testing/selftests/bpf/prog_tests/test_psi.c b/tools/testing/selftests/bpf/prog_tests/test_psi.c
new file mode 100644
index 000000000000..f859a8cd6348
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/test_psi.c
@@ -0,0 +1,116 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include <sys/wait.h>
+#include <test_progs.h>
+#include <bpf/bpf.h>
+#include <bpf/btf.h>
+
+#include "cgroup_helpers.h"
+#include "memory_holder.h"
+
+#define MB (1024UL * 1024UL)
+#include "test_psi.skel.h"
+
+/*
+ * Serialized because this test attaches to the global psi_avgs_work_tp
+ * tracepoint and drives real memory pressure / OOM under memory.high, which
+ * can interfere with other OOM tests running concurrently under test_progs -j.
+ */
+void serial_test_psi(void)
+{
+	const char *parent_cg = "/psi_test";
+	const char *target_cg = "/psi_test/cg";
+	struct test_psi *skel = NULL;
+	struct memory_holder worker;
+	int parent_fd = -1, target_fd = -1;
+	int status = 0, err;
+	unsigned long long cg_id;
+	char buf[4096] = {};
+
+	memory_holder_init(&worker);
+
+	if (access("/proc/pressure/memory", R_OK) != 0) {
+		printf("%s:SKIP:/proc/pressure/memory is not available\n",
+		       __func__);
+		test__skip();
+		return;
+	}
+
+	err = setup_cgroup_environment();
+	if (!ASSERT_OK(err, "setup_cgroup_environment"))
+		goto cleanup;
+
+	parent_fd = create_and_get_cgroup(parent_cg);
+	if (!ASSERT_GE(parent_fd, 0, "create parent cgroup"))
+		goto cleanup;
+
+	err = write_cgroup_file(parent_cg, "cgroup.subtree_control", "+memory");
+	if (!ASSERT_OK(err, "enable memory controller"))
+		goto cleanup;
+
+	target_fd = create_and_get_cgroup(target_cg);
+	if (!ASSERT_GE(target_fd, 0, "create target cgroup"))
+		goto cleanup;
+
+	if (read_cgroup_file(target_cg, "memory.pressure", buf, sizeof(buf))) {
+		printf("%s:SKIP:cgroup memory.pressure is not available\n",
+		       __func__);
+		test__skip();
+		goto cleanup;
+	}
+
+	cg_id = get_cgroup_id(target_cg);
+	if (!ASSERT_GT(cg_id, 0, "get_cgroup_id"))
+		goto cleanup;
+
+	snprintf(buf, sizeof(buf), "%lu", 40 * MB);
+	err = write_cgroup_file(target_cg, "memory.high", buf);
+	if (!ASSERT_OK(err, "set memory.high"))
+		goto cleanup;
+	write_cgroup_file(target_cg, "memory.swap.max", "0");
+
+	err = memory_holder_spawn(&worker, 500 * MB, MB, 0, true);
+	if (!ASSERT_OK(err, "spawn worker"))
+		goto cleanup;
+
+	snprintf(buf, sizeof(buf), "%d", worker.pid);
+	err = write_cgroup_file(target_cg, "cgroup.procs", buf);
+	if (!ASSERT_OK(err, "put child into cgroup"))
+		goto cleanup;
+
+	skel = test_psi__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "open_and_load"))
+		goto cleanup;
+
+	skel->bss->high_pressure_cgroup_id = cg_id;
+	skel->bss->my_pid = getpid();
+
+	err = test_psi__attach(skel);
+	if (!ASSERT_OK(err, "attach"))
+		goto cleanup;
+
+	/* Release worker now that it is inside target_cg and PSI BPF is attached */
+	if (!ASSERT_OK(memory_holder_start(&worker), "release worker"))
+		goto cleanup;
+
+	if (!ASSERT_EQ(waitpid(worker.pid, &status, 0), worker.pid,
+		       "waitpid worker"))
+		goto cleanup;
+	worker.pid = -1;
+
+	ASSERT_TRUE(WIFSIGNALED(status) && WTERMSIG(status) == SIGKILL,
+		    "worker terminated by SIGKILL");
+
+	if (ASSERT_OK(read_cgroup_file(target_cg, "memory.events",
+				       buf, sizeof(buf)),
+		      "read memory.events"))
+		ASSERT_HAS_SUBSTR(buf, "oom_kill 1", "oom_kill count check");
+
+cleanup:
+	memory_holder_cleanup(&worker);
+	if (target_fd >= 0)
+		close(target_fd);
+	if (parent_fd >= 0)
+		close(parent_fd);
+	test_psi__destroy(skel);
+	cleanup_cgroup_environment();
+}
diff --git a/tools/testing/selftests/bpf/progs/test_psi.c b/tools/testing/selftests/bpf/progs/test_psi.c
new file mode 100644
index 000000000000..8c1ede2ca998
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/test_psi.c
@@ -0,0 +1,89 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include "vmlinux.h"
+#include "bpf_experimental.h"
+#include <bpf/bpf_helpers.h>
+#include <bpf/bpf_tracing.h>
+#include <bpf/bpf_core_read.h>
+
+char _license[] SEC("license") = "GPL";
+
+/* cgroup which will experience the high memory pressure */
+u64 high_pressure_cgroup_id;
+u32 my_pid = 0;
+
+/* last total full memory pressure value */
+u64 last_mem_full_total = 0;
+
+struct elem {
+	struct bpf_task_work tw;
+};
+
+struct {
+	__uint(type, BPF_MAP_TYPE_ARRAY);
+	__uint(max_entries, 1);
+	__type(key, int);
+	__type(value, struct elem);
+} tw_map SEC(".maps");
+
+static int psi_oom_work(struct bpf_map *map, void *key, void *value)
+{
+	struct cgroup *cgrp;
+	struct mem_cgroup *memcg;
+
+	cgrp = bpf_cgroup_from_id(high_pressure_cgroup_id);
+	if (!cgrp)
+		return 0;
+
+	memcg = bpf_get_mem_cgroup(&cgrp->self);
+	if (memcg) {
+		bpf_out_of_memory(memcg, 0, BPF_OOM_FLAGS_WAIT_ON_OOM_LOCK);
+		bpf_put_mem_cgroup(memcg);
+	}
+
+	bpf_cgroup_release(cgrp);
+	return 0;
+}
+
+static void schedule_oom_work(void)
+{
+	struct task_struct *task;
+	struct elem *val;
+	int key = 0;
+
+	task = bpf_task_from_pid(my_pid);
+	if (task) {
+		val = bpf_map_lookup_elem(&tw_map, &key);
+		if (val)
+			bpf_task_work_schedule_signal(task, &val->tw,
+						      &tw_map, psi_oom_work);
+		bpf_task_release(task);
+	}
+}
+
+SEC("tp_btf/psi_avgs_work_tp")
+int BPF_PROG(psi_avgs, struct psi_group *group)
+{
+	u64 totals[NR_PSI_AGGREGATORS * (NR_PSI_STATES - 1)];
+	u64 current_total;
+	u64 growth;
+
+	/* Monitor only a single target cgroup */
+	if (group->cgroup_id != high_pressure_cgroup_id)
+		return 0;
+
+	/*
+	 * Check for memory pressure. Read the full total array via
+	 * BPF_CORE_READ_INTO() so this compiles regardless of whether
+	 * pahole/bpftool emits total as a 1D or 2D array in vmlinux.h.
+	 */
+	BPF_CORE_READ_INTO(&totals, group, total);
+	current_total = totals[PSI_AVGS * (NR_PSI_STATES - 1) + PSI_MEM_FULL];
+	growth = current_total - last_mem_full_total;
+	last_mem_full_total = current_total;
+
+	/* Declare an OOM if growth > 50ms within the update period */
+	if (growth > 50000000)
+		schedule_oom_work();
+
+	return 0;
+}
-- 
2.98.0.rc1.299.g237ac43ce3-goog


