Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B0BDD606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 21:05:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YMLcQyXv
Received: by kanga.kvack.org (Postfix)
	id 457ED6B05C5; Wed,  2 Dec 2026 16:04:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 407C76B05C6; Wed,  2 Dec 2026 16:04:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 282E66B05C7; Wed,  2 Dec 2026 16:04:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id D8D4A6B05C5
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:04:49 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 8C5381204BB
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:04:45 +0000 (UTC)
X-FDA: 85500272130.26.DD64D13
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	by imf22.hostedemail.com (Postfix) with ESMTP id B9072C0010
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:04:43 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=YMLcQyXv;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf22.hostedemail.com: domain of 36ocQawcKCJs6B5M8JIBJJBG9.7JHGDIPS-HHFQ57F.JMB@flex--bgardon.bounces.google.com designates 209.85.167.198 as permitted sender) smtp.mailfrom=36ocQawcKCJs6B5M8JIBJJBG9.7JHGDIPS-HHFQ57F.JMB@flex--bgardon.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796245483;
	b=UzarG5YgctJ9zOkC4jfYaGKEPMi9mwJ8mhjvAcmZd/acQPU7+gtN/KSZtLVXJEGbHkcjBj
	f27PTRYb/3MPfhPhZjCNaeobKBsFtqn+mtw4Lvhj0M9D24MiZ4PKc3aGZwVxFVozNG541F
	Wp0ZPsLUXmKptqOO3BLp5W3tIemJTuU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796245483;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NWeGMx8JwRICZbLhCDvD/uhWGMjI8IONuafq0FP66IY=;
	b=CbB8XmjpmbmWbv3c8IsDtcsK21J3m8Zv+da1V1HJ4RoQegA56TfmzkVrbtm9UAdmK0yJG0
	QqLPtvYzDkgXWI9YOY6cjJxJxLMe5dyoecdVaPyeIlCViU/Z1UAu2l8RJu+1dwfKcQiLqS
	yqgKKEGm5ZMqeN+3SFIzxFZpERQek9Y=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=YMLcQyXv;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf22.hostedemail.com: domain of 36ocQawcKCJs6B5M8JIBJJBG9.7JHGDIPS-HHFQ57F.JMB@flex--bgardon.bounces.google.com designates 209.85.167.198 as permitted sender) smtp.mailfrom=36ocQawcKCJs6B5M8JIBJJBG9.7JHGDIPS-HHFQ57F.JMB@flex--bgardon.bounces.google.com
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4ea2c058e67so14549561b6e.1
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 13:04:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796245483; x=1796850283; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NWeGMx8JwRICZbLhCDvD/uhWGMjI8IONuafq0FP66IY=;
        b=YMLcQyXvdlY0yfOWZoGaF5Nk/YwZCUKRwoV1KvjMxKn62fq9IntQrW1RM5c9U1itHU
         WXyJpN9VBx/KGdH7+3Z16yydhzwppQSHofFiQq8QVcnJghrIVjkR6285uaHGb5QH97ha
         3siP2xOdruS9xV5rACZW+NFzaj/fJ1adAFYeHN0YRGle22LtL5Pds5SzaHMRU3MUqHAx
         /p9KqQ2n1kyXFPiu1kstl+q6uO3wo6VNfASmvIrdNJhwRrcw+1iSWNTqOgrnwhPv/gKf
         Nn6QFKPzNl2IeHtW+Ku1YRDO3JGJ2fR/8jtHpkPwMhQGsaPdCETGbfaPstSU0m8Eu7b6
         ECFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245483; x=1796850283;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NWeGMx8JwRICZbLhCDvD/uhWGMjI8IONuafq0FP66IY=;
        b=YiI94ZD30ecyzsn1FrTjNe/MALewPuxTdMqwDCD/wv8YghdqxoZb3fknHwZ0bn/T+B
         EKco+RU3BJInDE27wi9deLUocn64K//nboiy510BnRDscybg2jNhq6FpoPfcIb0OOzJy
         wTOMJ1ZEjTFmVnncsM0Et0CyAJZi127EaU6gRxGSMH3eNyBCoDqHjQG0SdnrZ6ArBpaS
         SKtjari9w4TmE3ThpB1fLvGNMceiqunkvPi5dOnRrGhRv1RRFknHyWOZJjHWFApyX1Pk
         dqZLNYCmVR0aGFcDiDXrjFbsk3RWJdlW/yvvVBAHqEjj+HK4j4tDn39z8bo0xNo205KK
         l/Ag==
X-Forwarded-Encrypted: i=1; AL+hErEmgquhszWM8O1ucPWRg6sK04qlSk0WEF5p3M7apNZ1bUsj1B83hj68E5sS1tzg+X8fAeevIz36pA==@kvack.org
X-Gm-Message-State: APuU4Z/hQISZOg/8vLpNJJGKaCaebjCFtzvZe2jDDWFzo2/b+CEjZJ47
	rrVOiRpyj4XFKhVysiUtXjt82WqSvCdPM17gowELzk55lcgrRASPwfjsudNTE/eDZpRQqz3ODs/
	UucdA8eAATw==
X-Received: from jagp27-n2.prod.google.com ([2002:a05:6638:9b:20b0:61c:b6b7:f372])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:16a1:b0:572:d0fb:ae64
 with SMTP id 5614622812f47-57a0bb6f16fmr40889340b6e.54.1796245482398; Wed, 02
 Dec 2026 13:04:42 -0800 (PST)
Date: Wed,  2 Dec 2026 13:04:04 -0800
In-Reply-To: <20261202210415.517651-1-bgardon@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261202210415.517651-1-bgardon@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202210415.517651-15-bgardon@google.com>
Subject: [PATCH bpf-next v4 14/17] selftests/bpf: Add negative and verifier
 tests for BPF OOM kfuncs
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
	Ben Gardon <bgardon@google.com>, Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: uynsr45aob77wkmzkw7rxpixw4jxxhxz
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: B9072C0010
X-Rspam-User:
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796245483-245637
X-HE-Meta: U2FsdGVkX19W2fGYI2HuIIhQLWSK6SIsVZBh+eblbzRwVWemK+r6qsB4bCgmc37CwZWar5ubJ612ARc8FZVgVmgk+7zX+sxP8uSNLWqFSiSZ/sRm/VIm1Lx8sYcAM+N49mq3mWv8su/9CMLylYCiaLGYoujjhyN/KyS0Ypk+k7zQwilGapeoEq/9bXX1Nms660DMAZvOZYhp2mG9GUc7c1TwnwaEmweKgysgu3I/P1u4aqfv39cMHshseqhonTHkexrbu18X0/YeFMPm2KVgdiaEmDuLkE+BJNW6cm+2RN1e+fTIg2buzYy9+qmIeILzPVNU+nwwkgSbyUlJWrDih1SqgJqazpa5+QhLpmr0Tz/jXfVDNdeRIJlFQCfZZd6Dxfy1wefr2XNch/aGlIRdoswzRZYZdacLvc3nyWfKIHjTdRmpNdKfwVw+UXJs0YdCmuXfuiwazRiV+AYxUPV9gNcfB272AdDc9T9H46PZBzt7b+t+qVONBxVzQCRhDgeYvBNu0ns4nelDcq0tJojBV0JJi4W1AqH4rijPJc3NMwCaSZR6DSg97Lh5y+TPfKz0oKRuL0711+HIjURFihgmQGcSxexhfqDTZ/FQN2YmE4XKTeHaCp52X1lpddgow7MU9scD/KSDLMIMuBqlR4FwxHDdSzmw1QHIGV4v8hNF9dor2JdQ40z7JPFXQ2f5n8KrUwBxXiXyKwsPm7LgN3aeLkSwlx511hO6kxVU695Nqdv5UPvs4Ie7UIl5Z+1y1zV054DOoyoLO9WoXCINse/iML52Jjncc0jkeu/lbHc4YyQmb1jXrplkPoDXHgSQM9kPfdND812/Ox4YH3IQwAPPB6OMrPiFM4JMyItJN94qob8Ves3xOMW5BtZxjrh4wXIXj5jk2NmGHMkYXdxJcCYw17sx5S57LaZJhTR4hhDFnmAU/F/cVrILpa78LwiyDSBA60wxnzi5PhUO4q59HOV
 uaCqWClO
 EEDRDbVMpIZQaVXJn7hbuWWMxNaLJQ1WARWWVHqX2hKj4myx9lcZuWGrWP0E7kT+iVkbr95hOiQPuFyT8jtdL0Mq3RUlbbke7IEW2YjYiEord8NhVDraarv2eJ7vGvjh1YuGVKJfLGtHDCLaHlnXNFq61wyg7GfKI3WvlFLfyNgjpH+WCf9/+DzRNVISkoxSPxW/dlmPmY2h2jqlsHC/DDVET4w2w3hcOL3SUvDnIpXuoDu5QIjSTsWxsH1tBKBzBxKDJHAbp2yJfB0zacncmAHMLCRD7A4QS4nBJXOuph5IQ5Eiz3eYwb0Z7yDS0Xq/Ix4HXdQYxr39EjTleFFabfL1p5nbuZUnIn/v0Ds9waY66si5iyo3V2qjKtqgO0aJPvO0moWJeXnQdE6pTMmSufhvoD+oyMFG7MtanQGTH8i4q/b93fJhqJb+Rk316z7NbTM2eL4Hq2G//3hNz/LukPEOyutiLU1/m7/5prODwTs9nhjzEitMgsTmHxlw0J5jWme2ccegYE+ytKL9GiYPKryDVVo0KZHpzHVYgNGZFKJMt3cNCU1o6N832W9ZW3vWptt/jLpeEFq+n3QWbc7DUuSBuoLfP0w3zF0H+y4gmQ+KQKk2CDPtuXwEgiDK3HnejPMKztbmyVhHwo0EAmZYBC5RcUwUyPp6hH7EUduTQ7ZZzzOTlg1xr3g8Dfn9oKP39EUHF2saQPtkHtwk9X0bAbpXtVp8Di4BSXeic4c3oIlmNelIZqcqzZ+Q38SvGZ1cWK8H6P6ADS0HumNL1SWXzsgjizi69E+Vn6WJIkwuHx++qyklM+Ydf53xWhxnkkCwpn8BauPrN6NABdK9B9A3wmCWz9+SksWKMNCHDLeJJuaqPUjwARQ44HhjArmfggvX9tmw3
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add selftest coverage for BPF OOM kfunc safety boundaries:
- Verifier rejection of bpf_oom_kill_process() from SEC("syscall"), and
  rejection of bpf_out_of_memory() / bpf_oom_proactive_kill() from
  bpf_oom_ops struct_ops callbacks (oom_lock deadlock guard).
- Runtime rejection of init (pid 1, -EPERM) and unknown flags (-EINVAL)
  in bpf_oom_proactive_kill().
- Global (origin__nullable == NULL) proactive termination.

Signed-off-by: Ben Gardon <bgardon@google.com>
---
 .../bpf/prog_tests/test_oom_kfunc_neg.c       | 79 +++++++++++++++++++
 .../bpf/progs/test_oom_fail_ops_oom.c         | 21 +++++
 .../bpf/progs/test_oom_fail_ops_proactive.c   | 23 ++++++
 .../bpf/progs/test_oom_fail_syscall.c         | 15 ++++
 4 files changed, 138 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/test_oom_kfunc_neg.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oom_fail_ops_oom.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oom_fail_ops_proactive.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oom_fail_syscall.c

diff --git a/tools/testing/selftests/bpf/prog_tests/test_oom_kfunc_neg.c b/tools/testing/selftests/bpf/prog_tests/test_oom_kfunc_neg.c
new file mode 100644
index 000000000000..8cfe9e3e85bb
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/test_oom_kfunc_neg.c
@@ -0,0 +1,79 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include <errno.h>
+#include <sys/wait.h>
+#include <test_progs.h>
+#include <bpf/bpf.h>
+
+#include "memory_holder.h"
+#include "progs/test_oom_proactive_kill.h"
+#include "test_oom_proactive_kill.skel.h"
+#include "test_oom_fail_syscall.skel.h"
+#include "test_oom_fail_ops_oom.skel.h"
+#include "test_oom_fail_ops_proactive.skel.h"
+
+/*
+ * Serialized because the global proactive kill subtest acquires oom_lock and
+ * invokes the OOM killer, which can collide with other OOM tests under -j.
+ */
+void serial_test_oom_kfunc_neg(void)
+{
+	struct test_oom_proactive_kill *skel = NULL;
+	struct proactive_kill_args args = {};
+	struct memory_holder worker;
+	int prog_fd, status = 0;
+	LIBBPF_OPTS(bpf_test_run_opts, topts,
+		.ctx_in = &args,
+		.ctx_size_in = sizeof(args),
+	);
+
+	memory_holder_init(&worker);
+
+	/* Verifier rejection checks for kfunc context restrictions */
+	RUN_TESTS(test_oom_fail_syscall);
+	RUN_TESTS(test_oom_fail_ops_oom);
+	RUN_TESTS(test_oom_fail_ops_proactive);
+
+	skel = test_oom_proactive_kill__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "open_and_load"))
+		return;
+
+	prog_fd = bpf_program__fd(skel->progs.proactive_kill_prog);
+
+	/* Init (pid 1) must be rejected with -EPERM via oom_unkillable_task() */
+	args.cgroup_id = 0;
+	args.pid = 1;
+	args.wait_on_oom_lock = 1;
+	if (ASSERT_OK(bpf_prog_test_run_opts(prog_fd, &topts), "run_init"))
+		ASSERT_EQ((int)topts.retval, -EPERM, "reject_init");
+
+	/* Invalid flags must be rejected with -EINVAL */
+	if (!ASSERT_OK(memory_holder_spawn(&worker, 0, 0, 0, false), "spawn_child") ||
+	    !ASSERT_OK(memory_holder_start(&worker), "start_child") ||
+	    !ASSERT_OK(memory_holder_wait_ready(&worker), "wait_child"))
+		goto cleanup;
+
+	args.cgroup_id = 0;
+	args.pid = worker.pid;
+	args.flags = ~0ULL;
+	args.wait_on_oom_lock = 0;
+	if (ASSERT_OK(bpf_prog_test_run_opts(prog_fd, &topts), "run_bad_flags"))
+		ASSERT_EQ((int)topts.retval, -EINVAL, "reject_bad_flags");
+
+	/* Global proactive kill (origin__nullable == NULL) must succeed */
+	args.cgroup_id = 0;
+	args.pid = worker.pid;
+	args.flags = 0;
+	args.wait_on_oom_lock = 1;
+	if (!ASSERT_OK(bpf_prog_test_run_opts(prog_fd, &topts), "run_global") ||
+	    !ASSERT_OK((int)topts.retval, "global_retval"))
+		goto cleanup;
+
+	ASSERT_EQ(waitpid(worker.pid, &status, 0), worker.pid, "waitpid_global");
+	worker.pid = -1;
+	ASSERT_TRUE(WIFSIGNALED(status) && WTERMSIG(status) == SIGKILL,
+		    "global_sigkill");
+
+cleanup:
+	memory_holder_cleanup(&worker);
+	test_oom_proactive_kill__destroy(skel);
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
diff --git a/tools/testing/selftests/bpf/progs/test_oom_fail_ops_proactive.c b/tools/testing/selftests/bpf/progs/test_oom_fail_ops_proactive.c
new file mode 100644
index 000000000000..24ba2bac1d85
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/test_oom_fail_ops_proactive.c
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
+__failure __msg("calling kernel function bpf_oom_proactive_kill is not allowed")
+int BPF_PROG(ops_call_proactive_kill, struct oom_control *oc,
+	     struct cgroup *cgrp)
+{
+	struct task_struct *task = bpf_get_current_task_btf();
+
+	return bpf_oom_proactive_kill(oc->memcg, task, "disallowed", 0);
+}
+
+SEC(".struct_ops.link")
+struct bpf_oom_ops fail_proactive_ops = {
+	.name = "fail_ops_proactive",
+	.handle_out_of_memory = (void *)ops_call_proactive_kill,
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
2.56.1.911.g883d8bcb20-goog


