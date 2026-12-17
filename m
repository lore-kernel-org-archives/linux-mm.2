Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 57106606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 23:34:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kljfGE+U
Received: by kanga.kvack.org (Postfix)
	id F25946B0610; Thu, 17 Dec 2026 18:32:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EAD566B0612; Thu, 17 Dec 2026 18:32:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D4DBE6B0615; Thu, 17 Dec 2026 18:32:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 7E3886B0610
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:32:47 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id C09111C3CBB
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:32:46 +0000 (UTC)
X-FDA: 85555077132.04.36F4D5D
Received: from mail-oa1-f70.google.com (mail-oa1-f70.google.com [209.85.160.70])
	by imf23.hostedemail.com (Postfix) with ESMTP id 00EA7140013
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:32:44 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=kljfGE+U;
	spf=pass (imf23.hostedemail.com: domain of 3G3EkawcKCO4RWQhTedWeeWbU.SecbYdkn-ccalQSa.ehW@flex--bgardon.bounces.google.com designates 209.85.160.70 as permitted sender) smtp.mailfrom=3G3EkawcKCO4RWQhTedWeeWbU.SecbYdkn-ccalQSa.ehW@flex--bgardon.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797550365;
	b=62RDiYaxw3Sg6rJB9D4fV2vLvSVWKIW2prEEjgjngPcVEA1i9oNrzMdcSor0FFi8yYOuA7
	0DQQD9NKkRTKON8RLIEwhEh2iDltmqUlYGHEflXivA9IFp9pCFlRa00/N4P5NSSQUwZORs
	VLIrI4GRE5sQU6uz6xUWbqSKw+era+8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797550365;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1smEq4ADMIkwTjRbUBaHFJUoinbG62Y974xKu3LjjFU=;
	b=zPu8TYNI4SFIkacUHq/ukXzjpaz1LTeU606+qNW1mD5rnnUhHKwa7sD4B6U3DXeyn6S7ec
	6CcGWWEMonowglOm8s+ha/I9YD436obAvC1qiOzc6RO1oc80NM/sjWtKINsAPdIEtOW2gZ
	0FbAS/8BV98jGPATMtqQahfLT8pzgBc=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=kljfGE+U;
	spf=pass (imf23.hostedemail.com: domain of 3G3EkawcKCO4RWQhTedWeeWbU.SecbYdkn-ccalQSa.ehW@flex--bgardon.bounces.google.com designates 209.85.160.70 as permitted sender) smtp.mailfrom=3G3EkawcKCO4RWQhTedWeeWbU.SecbYdkn-ccalQSa.ehW@flex--bgardon.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-oa1-f70.google.com with SMTP id 586e51a60fabf-45e6091d8a1so1197165fac.1
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:32:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797550364; x=1798155164; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1smEq4ADMIkwTjRbUBaHFJUoinbG62Y974xKu3LjjFU=;
        b=kljfGE+UWBTncmRR/385mSM7/62Od5b42FIXvMoQQtb5Dx2yaAn/XAfgLmjAtVjFoq
         L0AFGt5vs0ZvsbIfmGH27p0vpV1DYLzmIqzn7EldEN2/2ipG4RbuuVBhYIF/YaU05v12
         eHW1FvF8iURcXjutAybEEw6RbO2teIoSOc7nEyfrrC0/6yMlYxylQDxbaEHZEzyN8xrW
         pUhWdAjnArAOqiN79oFNf+UHzDpMhBxZk5VH2XLc9UsUnD4Qf2GDGQV17QSY2beh8LMX
         Xxj6a15YwlienILrGaPkhpa5CzkaIa9IsgnY0C6ya0D+CoMshUsuIH2iVFzQo3RyyiFC
         6l8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550364; x=1798155164;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1smEq4ADMIkwTjRbUBaHFJUoinbG62Y974xKu3LjjFU=;
        b=OLmdt5GZoV/02O//e1a9+KTKnztngrLav5ZyV6xPOLn8a6vnZI0dhnTAQ8NjlBMboR
         cKJrBIYz4C7e3TxMQCw4QX8yux4VPCv0pQGvv6O2/vaYD1kcK4MaSu5d6q4Ks5DMZ09P
         qPmC4N4VxwKbO5hvm34sYSNUKy70hH4vUvmmsfnRr376B0a3czB0oZUGBVSbVmdvLjwG
         OD7OtZMjAwTDwFnlTGWC6zWZCSMbtYFEUbdO9juLER3IqfwfS7hnNJLB1taEBb+s1llf
         oLAiPUtYbA4uJy0iqQp2nhD2tylzLVqbnXtYURiOlS+vRuK1DIhCCIORzPCPDVcCfLlh
         RQ3A==
X-Forwarded-Encrypted: i=1; AL+hErESG1HHAYTWSZNVs0dwupnZnUqNAAW2hOYCvUpnpkcfp0KvrWDS74jquZlSJlsI8dlXfS5Met7D4g==@kvack.org
X-Gm-Message-State: AB4q+uGPcfljGAGb9fVSFUoH5bfV+mKiKflEzlY3Mpzhc9pprjA/UCYW
	A0V0NG4RS+G4OsqMT8lJU70ZvMPNiILOjHui7cARzOQu5ThHRH3TyHqVH4syLTCA/EJPICgQEG8
	COm8ZknCxcA==
X-Received: from ioej25.prod.google.com ([2002:a5d:85b9:0:b0:9eb:cda4:61ab])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:6ecc:b0:4d6:90d4:6bb
 with SMTP id 5614622812f47-582736dcc30mr3085372b6e.45.1797550363816; Thu, 17
 Dec 2026 15:32:43 -0800 (PST)
Date: Thu, 17 Dec 2026 15:31:47 -0800
In-Reply-To: <cover.1797549893.git.bgardon@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <cover.1797549893.git.bgardon@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <dcf3fedd1f6b0e24506b5f69b29e2489abd9bed3.1797549893.git.bgardon@google.com>
Subject: [PATCH bpf-next v6 18/36] selftests/bpf: Test userspace-initiated OOM termination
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
X-Rspamd-Queue-Id: 00EA7140013
X-Rspam-User:
X-Stat-Signature: pohk5adgtwd1oz6zykm5s5ogb7jwqjqg
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797550364-650053
X-HE-Meta: U2FsdGVkX1/6Ze6aw8C0x+5XfSMa/hKSOdGMam90j4OLkrM3cuWoGroaos1REmLk5LEHdij0tA1Hr15jtftyCXGYpdH1AG6aX7c5NxeLJTvDFSRSBYOYJeURU0Sz41y7yI46vnwshRzBJ9NOf/D63Df0eCA+Mcxqo0ytJuGvp8uN1nmKdEaQz4Bb4YKBv5V3rfZ0x5quuajMT6+sTr+a7oeqI6XnlPcacUoXy+r+Asfk1OdhScqPGEuIzyeEa/oyiibxZetwiv2Ryl7o6RMnT6HENR5iua2s5+reCX90PR1wBUpQ3bP6HhYFOzZQwyz9ojJrCisj3FzwtNOvEt36EPq0wGRXLoItyOELOW+/lS80/M0AK88Dpoc1op/BLzYC35VmdCL0TXcST80Kjlm2ncLq14TAL+dXQr9uTVRYTlkuddJbw6fOuGLGe62qCTAp7Whv3793A9L7/B1bOETYpNG4SPkjESfSCTW6jYjtOPkWfwKnHF9qaImuetTvQPObezJrxfpo885zLGG8SGYaelAWOB1SY2K0FC1Qm0Uw8hsbu2y20jaovXo5ODHDs4GaY9qvBy3MEQYhq5JLzLcDGjWcHqpQ71naMSE3nqE4lNNRbe9tPbsqh4Hc0Gzhc4m7YO1sft1mKmkrpGDGiXCKomTqLCC45U0QC5SrXJVRd32HrWyEp9TgaS95q1+1bffEGfbioHj6fGVHqtLff6FBzVDKW6SeWLYumNLsG9plnBCrYfxkSPGhn6MhYQ9WS2EUPU2CDyga4HejubOFq2I6e+NZa/BBTiuMOub2XvgzEGWCZTMNJ4m4JkqFNstv8Ys8xvoOXdN2vCcsWf4e/zm3UzltVRW2BL2O39LlkyMH3abPjfqwS70rpUKHqjkdT2vF/OdAApRj8XdcfFS1UimtztHHEum78nOqyyzJcca91U4n20w14DTqHS1Lou7S0jCrIwBbnC/x0XQsczlyxnM
 J4Fri/Gl
 0ViaTduu598mJVQAl3U4Q2PyImwVtjx/oR5TpOV8wT9fhto6VuAkwXo+RDOepYlNZY3OXQo2QCw57HYO88+RxtIMOYiZ7alwiqRya1i8lBdkp2m5w1RpUvzgEdZke4Po1N0gJ2KAExmm8XY+fD6k3kBfbPqZYhAflmzXmbynmbiefAq6Cbxv9tcBCLvjwFBlTTtsizcrCxCegoGmZEQLVAEMQSDzVcopRY7orsaryTFd+dzee6J1QvwYB1GA420ebrprKeLIJjtp+ZkNuFm1iNRpIyeIgoOhPMxXB7ngZm2d98LYS6mmzDxAcYLefxMF8HZsPv0kdihlFEYHWsCIIfBUEhrgw4E+Z+EFBw9l0xQsR4jOEiR9EeyScY9Iw01YspMy1ctlcKIbX3JRoRklAW/zZDgQpD+bI4D1AqRZ2yhOAWo6ZCYBM3fZgRP+OAy21wFXNifiNZTPrRCW3o+cszY1GoZRU1yRtaTcJ122aPwv4eh+OPRcbtveMAOWhY9OTa9AMW0zd4KkHjDagxMhQ392saxIy6nNZZOVmMBIpCz+B8GxWGcR8Ip/EEex6xyinYfkrszsGVkDJsWQ0olb26c71qUIxbz/5e7nGhfjAE4EutFYSqtZDqoaZj6f0lmYixR2DnS2yZ0+SCvJxSUkmJTsmcPzdr56w9k+tvc6svBpdHxITK0hW+lqQz6vJF9r21mL3ZXF3998Wqpy1eA19xssF+mw7pH9OTq3M3Fh6B8ruMh8VflM2riRf1dHBZE0Bx36Q7ezaEKNzmVfd2OnTIj91XGxFhcvOBXgzWbldQvfHaUzzPghKgyE5rpr7U/hEWpVxC74d32hXVmLDTClQTcVanIEQPtNhn9Mazx1UcEGwmqHmhbjGADaQMzzFWgL3Dg7OETEU9KSvBDooaA67BWyubw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Test a syscall-triggered proactive OOM termination, which links the
trigger program with a reactive OOM handler via a BPF map to convey the
target PID.

When a proactive caller queues a target PID and invokes
bpf_out_of_memory(), the handler pops the PID, resolves it with
bpf_task_from_vpid(), and terminates it via bpf_oom_kill_process().

When the map is empty or the OOM was not declared via BPF
(!oc->bpf_declared), the handler returns 0 and has no effect.

Add independent selftest subtests verifying empty-map pass-through,
OOM_SCORE_ADJ_MIN rejection, memcg hierarchy containment, init (PID 1)
and invalid flags rejection, memcg and global proactive termination with
memory.events oom_kill accounting, and verifier rejection of calling
bpf_out_of_memory() from inside a bpf_oom_ops callback.

Signed-off-by: Ben Gardon <bgardon@google.com>
---
v5 -> v6:
- Re-merged from proactive follow-up series.
---
 .../bpf/prog_tests/test_oom_proactive_kill.c  | 359 ++++++++++++++++++
 .../bpf/progs/test_oom_fail_ops_oom.c         |  21 +
 .../bpf/progs/test_oom_proactive_kill.c       | 123 ++++++
 .../bpf/progs/test_oom_proactive_kill.h       |  12 +
 4 files changed, 515 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/test_oom_proactive_kill.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oom_fail_ops_oom.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oom_proactive_kill.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oom_proactive_kill.h

diff --git a/tools/testing/selftests/bpf/prog_tests/test_oom_proactive_kill.c b/tools/testing/selftests/bpf/prog_tests/test_oom_proactive_kill.c
new file mode 100644
index 000000000000..9f8f7b27cefa
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/test_oom_proactive_kill.c
@@ -0,0 +1,359 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include <errno.h>
+#include <fcntl.h>
+#include <sys/wait.h>
+#include <test_progs.h>
+#include <bpf/bpf.h>
+
+#include "cgroup_helpers.h"
+#include "memory_holder.h"
+#include "progs/test_oom_proactive_kill.h"
+#include "test_oom_proactive_kill.skel.h"
+#include "test_oom_fail_ops_oom.skel.h"
+
+#define CG_A "/oom_proactive_a"
+#define CG_B "/oom_proactive_b"
+
+struct test_ctx {
+	struct test_oom_proactive_kill *skel;
+	struct bpf_link *link;
+	int root_fd;
+	int cg_a_fd;
+	int cg_b_fd;
+	unsigned long long id_a;
+	unsigned long long id_b;
+	int prog_fd;
+};
+
+static int test_setup(struct test_ctx *ctx)
+{
+	LIBBPF_OPTS(bpf_cgroup_opts, copts,
+		.flags = BPF_F_PREORDER,
+	);
+
+	memset(ctx, 0, sizeof(*ctx));
+	ctx->root_fd = -1;
+	ctx->cg_a_fd = -1;
+	ctx->cg_b_fd = -1;
+
+	if (!ASSERT_OK(setup_cgroup_environment(), "setup_cgroup_env"))
+		return -1;
+
+	ctx->root_fd = get_root_cgroup();
+	ctx->cg_a_fd = create_and_get_cgroup(CG_A);
+	ctx->cg_b_fd = create_and_get_cgroup(CG_B);
+	if (!ASSERT_GE(ctx->root_fd, 0, "get_root_fd") ||
+	    !ASSERT_GE(ctx->cg_a_fd, 0, "create_cg_a") ||
+	    !ASSERT_GE(ctx->cg_b_fd, 0, "create_cg_b"))
+		return -1;
+
+	ctx->id_a = get_cgroup_id(CG_A);
+	ctx->id_b = get_cgroup_id(CG_B);
+	if (!ASSERT_GT(ctx->id_a, 0, "get_cgroup_id_a") ||
+	    !ASSERT_GT(ctx->id_b, 0, "get_cgroup_id_b"))
+		return -1;
+
+	ctx->skel = test_oom_proactive_kill__open_and_load();
+	if (!ASSERT_OK_PTR(ctx->skel, "open_and_load"))
+		return -1;
+
+	ctx->link = bpf_map__attach_cgroup_opts(ctx->skel->maps.proactive_kill_oom_ops,
+						ctx->root_fd, &copts);
+	if (!ASSERT_OK_PTR(ctx->link, "attach_oom_ops"))
+		return -1;
+
+	ctx->prog_fd = bpf_program__fd(ctx->skel->progs.proactive_kill_prog);
+	return 0;
+}
+
+static void test_teardown(struct test_ctx *ctx)
+{
+	bpf_link__destroy(ctx->link);
+	if (ctx->cg_a_fd >= 0)
+		close(ctx->cg_a_fd);
+	if (ctx->cg_b_fd >= 0)
+		close(ctx->cg_b_fd);
+	if (ctx->root_fd >= 0)
+		close(ctx->root_fd);
+	test_oom_proactive_kill__destroy(ctx->skel);
+	cleanup_cgroup_environment();
+}
+
+static bool is_init_cgroup_root(int root_fd)
+{
+	struct {
+		struct file_handle fh;
+		__u64 cgid;
+	} handle = { .fh.handle_bytes = sizeof(__u64) };
+	int mount_id;
+
+	if (name_to_handle_at(root_fd, "", &handle.fh, &mount_id,
+			      AT_EMPTY_PATH) < 0)
+		return false;
+	return handle.cgid == 1;
+}
+
+static int spawn_in_cgroup(struct memory_holder *h, const char *cg,
+			   int oom_score_adj)
+{
+	char pbuf[16];
+
+	if (!ASSERT_OK(memory_holder_spawn(h, 0, 0, oom_score_adj, false),
+		       "spawn_holder"))
+		return -1;
+
+	snprintf(pbuf, sizeof(pbuf), "%d", h->pid);
+	if (!ASSERT_OK(write_cgroup_file(cg, "cgroup.procs", pbuf),
+		       "place_holder") ||
+	    !ASSERT_OK(memory_holder_start(h), "start_holder") ||
+	    !ASSERT_OK(memory_holder_wait_ready(h), "wait_holder"))
+		return -1;
+
+	return 0;
+}
+
+static int run_proactive_prog(int prog_fd, struct proactive_kill_args *args,
+			      int *retval)
+{
+	LIBBPF_OPTS(bpf_test_run_opts, topts,
+		.ctx_in = args,
+		.ctx_size_in = sizeof(*args),
+	);
+	int err;
+
+	err = bpf_prog_test_run_opts(prog_fd, &topts);
+	if (!err && retval)
+		*retval = (int)topts.retval;
+	return err;
+}
+
+static void test_empty_map_passthrough(void)
+{
+	struct test_ctx ctx;
+	struct proactive_kill_args args = {};
+	int retval = -1;
+
+	if (test_setup(&ctx))
+		goto cleanup;
+
+	args.cgroup_id = ctx.id_b;
+	args.pid = 0;
+	args.wait_on_oom_lock = 1;
+	if (ASSERT_OK(run_proactive_prog(ctx.prog_fd, &args, &retval),
+		      "run_empty_map")) {
+		ASSERT_EQ(retval, 0, "empty_map_retval");
+		ASSERT_EQ(ctx.skel->bss->handler_misses, 1, "empty_map_misses");
+	}
+
+cleanup:
+	test_teardown(&ctx);
+}
+
+static void test_reject_oom_score_adj_min(void)
+{
+	struct test_ctx ctx;
+	struct memory_holder w_protected;
+	struct proactive_kill_args args = {};
+	int retval = 0;
+
+	memory_holder_init(&w_protected);
+	if (test_setup(&ctx))
+		goto cleanup;
+	if (spawn_in_cgroup(&w_protected, CG_A, -1000))
+		goto cleanup;
+
+	args.cgroup_id = ctx.id_a;
+	args.pid = w_protected.pid;
+	args.wait_on_oom_lock = 1;
+	if (ASSERT_OK(run_proactive_prog(ctx.prog_fd, &args, &retval),
+		      "run_protected"))
+		ASSERT_EQ(retval, -EINVAL, "reject_oom_score_adj_min");
+
+cleanup:
+	memory_holder_cleanup(&w_protected);
+	test_teardown(&ctx);
+}
+
+static void test_reject_wrong_hierarchy(void)
+{
+	struct test_ctx ctx;
+	struct memory_holder w_target;
+	struct proactive_kill_args args = {};
+	int retval = 0;
+
+	memory_holder_init(&w_target);
+	if (test_setup(&ctx))
+		goto cleanup;
+	if (spawn_in_cgroup(&w_target, CG_A, 0))
+		goto cleanup;
+
+	args.cgroup_id = ctx.id_b;
+	args.pid = w_target.pid;
+	args.wait_on_oom_lock = 1;
+	if (ASSERT_OK(run_proactive_prog(ctx.prog_fd, &args, &retval),
+		      "run_wrong_cg"))
+		ASSERT_EQ(retval, -EINVAL, "reject_wrong_hierarchy");
+
+cleanup:
+	memory_holder_cleanup(&w_target);
+	test_teardown(&ctx);
+}
+
+static void test_memcg_termination(void)
+{
+	struct test_ctx ctx;
+	struct memory_holder w_target;
+	struct proactive_kill_args args = {};
+	int retval = -1, status = 0;
+	char buf[4096] = {};
+
+	memory_holder_init(&w_target);
+	if (test_setup(&ctx))
+		goto cleanup;
+	if (spawn_in_cgroup(&w_target, CG_A, 0))
+		goto cleanup;
+
+	args.cgroup_id = ctx.id_a;
+	args.pid = w_target.pid;
+	args.wait_on_oom_lock = 1;
+	if (!ASSERT_OK(run_proactive_prog(ctx.prog_fd, &args, &retval),
+		       "run_terminate") ||
+	    !ASSERT_OK(retval, "proactive_terminate_retval"))
+		goto cleanup;
+
+	if (ASSERT_EQ(waitpid(w_target.pid, &status, 0), w_target.pid,
+		      "waitpid_target")) {
+		w_target.pid = -1;
+		ASSERT_TRUE(WIFSIGNALED(status) && WTERMSIG(status) == SIGKILL,
+			    "target_sigkill");
+	}
+
+	if (ASSERT_OK(read_cgroup_file(CG_A, "memory.events", buf, sizeof(buf)),
+		      "read_memory_events"))
+		ASSERT_TRUE(strstr(buf, "oom_kill 1") != NULL,
+			    "oom_kill_incremented");
+
+cleanup:
+	memory_holder_cleanup(&w_target);
+	test_teardown(&ctx);
+}
+
+static void test_reject_init(void)
+{
+	struct test_ctx ctx;
+	struct proactive_kill_args args = {};
+	int retval = 0;
+
+	if (test_setup(&ctx))
+		goto cleanup;
+	if (!is_init_cgroup_root(ctx.root_fd)) {
+		printf("%s:SKIP: not in initial cgroup namespace\n", __func__);
+		test__skip();
+		goto cleanup;
+	}
+
+	/* Init (pid 1) must be rejected with -EPERM via oom_unkillable_task() */
+	args.cgroup_id = 0;
+	args.pid = 1;
+	args.wait_on_oom_lock = 1;
+	if (ASSERT_OK(run_proactive_prog(ctx.prog_fd, &args, &retval), "run_init"))
+		ASSERT_EQ(retval, -EPERM, "reject_init");
+
+cleanup:
+	test_teardown(&ctx);
+}
+
+static void test_reject_bad_flags(void)
+{
+	struct test_ctx ctx;
+	struct memory_holder worker;
+	struct proactive_kill_args args = {};
+	int retval = 0;
+
+	memory_holder_init(&worker);
+	if (test_setup(&ctx))
+		goto cleanup;
+	if (spawn_in_cgroup(&worker, CG_A, 0))
+		goto cleanup;
+
+	args.cgroup_id = 0;
+	args.pid = worker.pid;
+	args.flags = ~0ULL;
+	args.wait_on_oom_lock = 0;
+	if (ASSERT_OK(run_proactive_prog(ctx.prog_fd, &args, &retval),
+		      "run_bad_flags"))
+		ASSERT_EQ(retval, -EINVAL, "reject_bad_flags");
+
+cleanup:
+	memory_holder_cleanup(&worker);
+	test_teardown(&ctx);
+}
+
+static void test_global_termination(void)
+{
+	struct test_ctx ctx;
+	struct memory_holder worker;
+	struct proactive_kill_args args = {};
+	int retval = -1, status = 0;
+
+	memory_holder_init(&worker);
+	if (test_setup(&ctx))
+		goto cleanup;
+	if (!is_init_cgroup_root(ctx.root_fd)) {
+		printf("%s:SKIP: not in initial cgroup namespace\n", __func__);
+		test__skip();
+		goto cleanup;
+	}
+	/*
+	 * Place the worker in an isolated cgroup under the test root so a
+	 * global termination (origin == NULL) cannot trigger memory.oom.group
+	 * on test_progs' own cgroup.
+	 */
+	if (spawn_in_cgroup(&worker, CG_A, 0))
+		goto cleanup;
+
+	args.cgroup_id = 0;
+	args.pid = worker.pid;
+	args.flags = 0;
+	args.wait_on_oom_lock = 1;
+	if (!ASSERT_OK(run_proactive_prog(ctx.prog_fd, &args, &retval),
+		       "run_global") ||
+	    !ASSERT_OK(retval, "global_retval"))
+		goto cleanup;
+
+	if (ASSERT_EQ(waitpid(worker.pid, &status, 0), worker.pid, "waitpid_global")) {
+		worker.pid = -1;
+		ASSERT_TRUE(WIFSIGNALED(status) && WTERMSIG(status) == SIGKILL,
+			    "global_sigkill");
+	}
+
+cleanup:
+	memory_holder_cleanup(&worker);
+	test_teardown(&ctx);
+}
+
+/*
+ * Serialized because bpf_out_of_memory() acquires the global oom_lock and
+ * terminates processes via the OOM path, which would collide with other OOM
+ * tests running in parallel under test_progs -j.
+ */
+void serial_test_oom_proactive_kill(void)
+{
+	if (test__start_subtest("empty_map_passthrough"))
+		test_empty_map_passthrough();
+	if (test__start_subtest("reject_oom_score_adj_min"))
+		test_reject_oom_score_adj_min();
+	if (test__start_subtest("reject_wrong_hierarchy"))
+		test_reject_wrong_hierarchy();
+	if (test__start_subtest("memcg_termination"))
+		test_memcg_termination();
+	if (test__start_subtest("reject_init"))
+		test_reject_init();
+	if (test__start_subtest("reject_bad_flags"))
+		test_reject_bad_flags();
+	if (test__start_subtest("global_termination"))
+		test_global_termination();
+
+	/* Verifier rejection check for bpf_out_of_memory() inside bpf_oom_ops */
+	RUN_TESTS(test_oom_fail_ops_oom);
+}
diff --git a/tools/testing/selftests/bpf/progs/test_oom_fail_ops_oom.c b/tools/testing/selftests/bpf/progs/test_oom_fail_ops_oom.c
new file mode 100644
index 000000000000..ba6b15c6e407
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/test_oom_fail_ops_oom.c
@@ -0,0 +1,21 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include "vmlinux.h"
+#include <bpf/bpf_helpers.h>
+#include <bpf/bpf_tracing.h>
+#include "bpf_misc.h"
+
+char _license[] SEC("license") = "GPL";
+
+SEC("struct_ops.s/handle_out_of_memory")
+__failure __msg("calling kernel function bpf_out_of_memory is not allowed")
+int BPF_PROG(ops_call_out_of_memory, struct oom_control *oc,
+	     struct cgroup *cgrp)
+{
+	return bpf_out_of_memory(oc->memcg, 0, 0);
+}
+
+SEC(".struct_ops.link")
+struct bpf_oom_ops fail_oom_ops = {
+	.name = "fail_ops_oom",
+	.handle_out_of_memory = (void *)ops_call_out_of_memory,
+};
diff --git a/tools/testing/selftests/bpf/progs/test_oom_proactive_kill.c b/tools/testing/selftests/bpf/progs/test_oom_proactive_kill.c
new file mode 100644
index 000000000000..cd79031992a4
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/test_oom_proactive_kill.c
@@ -0,0 +1,123 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include "vmlinux.h"
+#include <errno.h>
+#include <bpf/bpf_helpers.h>
+#include <bpf/bpf_tracing.h>
+#include <bpf/bpf_core_read.h>
+#include "test_oom_proactive_kill.h"
+
+char _license[] SEC("license") = "GPL";
+
+/*
+ * Maps target memcg cgroup ID (0 for global OOM) -> target vpid.
+ * When empty (or no entry matches the OOM domain), the handler returns 0
+ * and has no effect on OOM handling.
+ */
+struct {
+	__uint(type, BPF_MAP_TYPE_HASH);
+	__uint(max_entries, 64);
+	__type(key, u64);
+	__type(value, s32);
+} target_pids SEC(".maps");
+
+int last_kill_ret;
+int handler_calls;
+int handler_skipped;
+int handler_misses;
+
+SEC("syscall")
+int proactive_kill_prog(struct proactive_kill_args *args)
+{
+	struct mem_cgroup *memcg = NULL;
+	u64 flags = args->flags;
+	u64 key = args->cgroup_id;
+	struct cgroup *cgrp;
+	s32 pid = args->pid;
+	int ret;
+
+	if (args->wait_on_oom_lock)
+		flags |= BPF_OOM_FLAGS_WAIT_ON_OOM_LOCK;
+
+	if (args->cgroup_id) {
+		cgrp = bpf_cgroup_from_id(args->cgroup_id);
+		if (!cgrp)
+			return -ENOENT;
+		memcg = bpf_get_mem_cgroup(&cgrp->self);
+		bpf_cgroup_release(cgrp);
+		if (!memcg)
+			return -ENODEV;
+	}
+
+	last_kill_ret = -ENOENT;
+	if (pid) {
+		ret = bpf_map_update_elem(&target_pids, &key, &pid, BPF_ANY);
+		if (ret) {
+			if (memcg)
+				bpf_put_mem_cgroup(memcg);
+			return ret;
+		}
+	}
+
+	/* Trigger an OOM in the cgroup so that the handler below is invoked. */
+	ret = bpf_out_of_memory(memcg, 0, flags);
+
+	if (pid)
+		bpf_map_delete_elem(&target_pids, &key);
+	if (memcg)
+		bpf_put_mem_cgroup(memcg);
+
+	if (ret < 0)
+		return ret;
+	return pid ? last_kill_ret : ret;
+}
+
+/*
+ * Serialized by oom_lock (held across all handle_out_of_memory() invocations),
+ * so updates to the global counters and last_kill_ret cannot race with another
+ * handler run.
+ */
+SEC("struct_ops.s/handle_out_of_memory")
+int BPF_PROG(proactive_kill_oom_handler, struct oom_control *oc,
+	     struct cgroup *cgrp)
+{
+	struct mem_cgroup *memcg = oc->memcg;
+	struct task_struct *task;
+	u64 key = 0;
+	s32 *pid_p, pid;
+
+	handler_calls++;
+
+	if (!oc->bpf_declared) {
+		handler_skipped++;
+		return 0;
+	}
+
+	if (memcg)
+		key = BPF_CORE_READ(memcg, css.cgroup, kn, id);
+
+	pid_p = bpf_map_lookup_elem(&target_pids, &key);
+	if (!pid_p) {
+		handler_misses++;
+		return 0;
+	}
+
+	pid = *pid_p;
+	bpf_map_delete_elem(&target_pids, &key);
+
+	task = (pid == 1) ? bpf_task_from_pid(1) : bpf_task_from_vpid(pid);
+	if (!task) {
+		last_kill_ret = -ESRCH;
+		return 1;
+	}
+
+	last_kill_ret = bpf_oom_kill_process(oc, task,
+					     "bpf proactive oom test");
+	bpf_task_release(task);
+	return 1;
+}
+
+SEC(".struct_ops.link")
+struct bpf_oom_ops proactive_kill_oom_ops = {
+	.name = "proactive_kill_handler",
+	.handle_out_of_memory = (void *)proactive_kill_oom_handler,
+};
diff --git a/tools/testing/selftests/bpf/progs/test_oom_proactive_kill.h b/tools/testing/selftests/bpf/progs/test_oom_proactive_kill.h
new file mode 100644
index 000000000000..d3bf7596de21
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/test_oom_proactive_kill.h
@@ -0,0 +1,12 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef __TEST_OOM_PROACTIVE_KILL_H
+#define __TEST_OOM_PROACTIVE_KILL_H
+
+struct proactive_kill_args {
+	__u64 cgroup_id;
+	__u64 flags;
+	__s32 pid;
+	__u32 wait_on_oom_lock;
+};
+
+#endif /* __TEST_OOM_PROACTIVE_KILL_H */
-- 
2.98.0.rc1.299.g237ac43ce3-goog


