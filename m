Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8959A606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 21:05:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bUmWG97q
Received: by kanga.kvack.org (Postfix)
	id 1703C6B05C2; Wed,  2 Dec 2026 16:04:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0D2D96B05C3; Wed,  2 Dec 2026 16:04:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EB5B26B05C4; Wed,  2 Dec 2026 16:04:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 699DC6B05C2
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:04:44 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id AA40B1404D6
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:04:43 +0000 (UTC)
X-FDA: 85500272046.25.D6DA848
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	by imf07.hostedemail.com (Postfix) with ESMTP id E2D2F4000E
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:04:41 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=bUmWG97q;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf07.hostedemail.com: domain of 36IcQawcKCJk493K6HG9HH9E7.5HFEBGNQ-FFDO35D.HK9@flex--bgardon.bounces.google.com designates 209.85.210.69 as permitted sender) smtp.mailfrom=36IcQawcKCJk493K6HG9HH9E7.5HFEBGNQ-FFDO35D.HK9@flex--bgardon.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796245482;
	b=0nsN5coT8LQSjcsgb/tuK2B3Ll/ixyxOnTgdV8j5Jk+th1hp1ay36lUjuzpQMOqsNkaxbk
	7zg2t+6yJOgyssahxJcdXjnESMF7MXyzPvwYBgQuA1jLkwK/VPc5tRo3+FPcsXxK5ELQNn
	6Zes8gx4Jby3l6As2lh/obnnRKghKdY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796245482;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5m2Mkbb+gHqZk8OvA1hzS/iDhyaBlmFeGKD30nbDRRY=;
	b=Hg19OaDbo/HIvcvxYSYFMr2aHWYlqA0WM0n5Pa+R3FFRvAzSkCnnDH9yHm2i1v+V+stf9C
	JJHfSXMe7E9K7Mkqr5dSx96I4QYKLw4t6XJO3r+aOXR40DaN52e6+AlbvUVtGzgN736mDU
	v8eOkzxZ0wkuPzNX5WzyQKTeG04/mGI=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=bUmWG97q;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf07.hostedemail.com: domain of 36IcQawcKCJk493K6HG9HH9E7.5HFEBGNQ-FFDO35D.HK9@flex--bgardon.bounces.google.com designates 209.85.210.69 as permitted sender) smtp.mailfrom=36IcQawcKCJk493K6HG9HH9E7.5HFEBGNQ-FFDO35D.HK9@flex--bgardon.bounces.google.com
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-862b952fb06so9312572a34.0
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 13:04:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796245481; x=1796850281; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5m2Mkbb+gHqZk8OvA1hzS/iDhyaBlmFeGKD30nbDRRY=;
        b=bUmWG97qz1yCmBLR6wZ1CVdZbJpbkIzNVIixyqo4xDK1KInICYZWAq8jeBPBk3RY6l
         B9UKfnA27V4H2zWybGgpaQHH9/bdAsSmYvnu08Bfiqq6htEbUzry6ruS2iS0aEyVEWaP
         Om0cBeR7LZY6oLTCTZxp4DhSnbuzci2dERi8xleSf0h6csApkrrB/Eqx+qGYQROGSddy
         1/fyj3iD6iAS+q0IH4PB7/3GYGwx63T0IIt+fQoJb6TWXQLl0RpXQKIv2dzWdJgfNFOH
         6NgsPlEHpWV8r81A2JapnLtb2W6TOcL8HtbGB2gyV1x4BrXRau/7K1Qvbt0s3ya0fp0l
         g0rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245481; x=1796850281;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5m2Mkbb+gHqZk8OvA1hzS/iDhyaBlmFeGKD30nbDRRY=;
        b=fLbAFrJGmmQAigZItl/VFJ4K4CHs4KVIyPT+rfdgdZ0GkWL6RNimas40FscjN9YwiD
         wXRLfsZp9ALH5ma/BqidUV1mNFNJI5lP0i0rmFhKOfBDEwHQq0KNlbXpFXktSmEwop1V
         EV6h6BzPe80KJvZI7b99l6Q79MjebMzVr4qLWUJ5Y1uq9QkvhEzW2sK/aqOTCo5qQwMl
         PZmti84FOwJSWHOcbYnEbXLTZdiOW3/WO7yZWfY+5bgU7WCQU9sdtYy09Q4HDNKPtfVP
         3VbKtjOK5TIGvirHB/tc1gUeJvQ6oNyY1D0SxQPVX3QqERmUv4kY165T998aFDbhmMnF
         B6Bg==
X-Forwarded-Encrypted: i=1; AL+hErHW41bhfGs0cSy7NN9FlGjbL46xuitlP3GdU0WrBe5Xe1mGExN7ZzIfj1wOkr6Og48OEJMqdxs0Xg==@kvack.org
X-Gm-Message-State: APuU4Z8l7o+JCgd+r7BgIWrFUUlaoetv1sIsD/SbSZ8U4181adDbGysV
	Zdtzs6QgMm8qQDckTnC4zFurr9f1yEgWH2oNBaQPv4+J7F4I65r6R2jnsZwUKxnvh+kDWus33sw
	BUtiqCHCLrg==
X-Received: from iouw26.prod.google.com ([2002:a05:6602:35a:b0:9c7:75ad:5e83])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:4f4b:b0:573:2541:180e
 with SMTP id 5614622812f47-57a0a11188fmr47568059b6e.10.1796245480553; Wed, 02
 Dec 2026 13:04:40 -0800 (PST)
Date: Wed,  2 Dec 2026 13:04:03 -0800
In-Reply-To: <20261202210415.517651-1-bgardon@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261202210415.517651-1-bgardon@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202210415.517651-14-bgardon@google.com>
Subject: [PATCH bpf-next v4 13/17] selftests/bpf: Add bpf_oom_proactive_kill()
 proactive OOM test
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
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: E2D2F4000E
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: yb77ozchpdaf3ybxeamk6cettqk3fy64
X-Rspam-User:
X-HE-Tag: 1796245481-400584
X-HE-Meta: U2FsdGVkX1+0EmJCZJePFAlU8/2A0JxUUNEYKEd42CFh39w/eXz4PQl9tLEELKSEIIETfHeFLn3y8C2IzPwxWrDubrzF6RmcF9yYabSlsjGkybEb38kPXO0HH7XQk3CmBrtsxhQy5MreDetIDjEvicKhEi0NCO4yS4PG9IHLSHiBnUhOZFCHJdITVePxFvJH2LPyVrY6irQThgJLhOVwLPZt36aPexHJ9sUZ6wEJ0e4e7hPt2HkM4AVYaS1U+uDKDCqJEABauA/KXEDXEpq5QcIxO44wEb2Zw2S7jpT7YVAqJWkGTYayC/Si7pb7r+maqOWtxNF4gz7IjT+NRxb78aJ/ae5Cu7rareHdWjp4KwoNzhNFX38h0kkgUqE+CYeDdCd//XG1k/sMrWw0o0nPzJHKP5hqyFOh6HJZXGgppQXdDt3t4mt/Ncz7B4+3c/GFMtQtXkgzAxGV+Sae3LZRXdEj/Y23WFr6HpVKHDnVLdTeQ77nbHEK1xrJDKhZkaQeWnkLzrqudQv51OUh0YriEaWOQkYXjJ+pUmxZdkeokKu3TDneJ5tSHPQ7y/GYHg5HvUATEix2M28bkUC/L0mHCDfiHaPI7evY+k1bWulfqkNmj+8cVUDYono3GGnuvgNddN3ppkxdgu0UlKjKPu4Z1+9PpztksEu1bxpnXbhDbQkw1JOQQnOsOwBpAvnJoO37p++mwVL+9cdYnqBVU9EYL/qlUl3d4ys/c4cYqH0XXUMGOw3yCU/vTVQgkmPR78E+zaVq7BiRXR4NyxcRB6FbWqdgEP7lQkOhnJg0y1Zvr8X1VT8lTtIM7ROdGFQnVUFCQY3u4UxSE/zv1JMJVnIl1zciRJBRaPEd3k92qK0jsaBqCXbDm8l5imaBFW31yah7aBabk79KSUyRaxG1umHgs1/e0AomcjsLrBnAeONPb5gKWD9sT8Q22pDNhiRoW9aHoISoeiyiWuO/U6/Legx
 5w5DmWmn
 soGyNJ/LVH08YHdkSoKepnDSZ2PO8SuR/WvqhexiGv4x086OytzqzPCgaSUfXpIo9FfUP2cF1mMafIxd+yV+6qQLbpYExdMGEW9sbM2KLNx9KWHl8zC1qe9fmVBQSh4nmtQCsFClmUGynETnCyljrgEs6n/ODY/SWDuU5q1/8PsdiAs8AqOM02ni+9OAT9vnB6X60sh3k0l/36Us2yZRyhK3VgmekI+QGXs2jaQWA55XhZ7cu7S5KSLtYvpgEYzL+nwhoYxmhdk/lAiMy28XKzpr4HRdrEaI2c/SzfjUrirfJpfEEMjSwo1bCRh5fR0IMXsOs5pZk/Ym/X30Q1D9uUyyGVz7CmRLuHTbA9vmNi3+SKYODJl54DMZWXDotBibbfARB9BHqjt4g9oEl2IJcLXc9xAcB1TP0L6vevalycEii3QO2Zc9UrVbXpBKwJVlyCmpxlFq7263nLp3OG2plVPL3xOGswoacNPqwR6XU+BUYY/LkzJ/Py4V/pAjw74LfaSbMGmMTXfS1D6kfJJFzDSvERQ9STYGgykGvlLL1/1kijMxCUraS4oyglWFOQq/BYfiVWITGfgRYhUQevb9xo4ToMiXHTUSFRIJSnfGv14yS7IztMQbQC1yuzpoWvAz5uryQjVZh0fvxuROtIt8L6oBvugybZaeQAxVq0Ms9Tv4PhcRjUZPCemywP4lLdZDE/hFiX2ErsQnK+C5ffeyEASNQjouRLjXAfJFXsBTPKXe5xsJWvnvhYG9ZbE5kDf6KYX9F2XVjPC7dgkTM54UfEp+xnp7JZIcyVvOEepnXTNK3S5Cnmlt7cQ4kuL1rMo8B3GUdt21ReawR5pdGKaFBJLqdvHvOHO77o5lIV2fJv+OsfI6EEFg8vYLcPnsCAnGAMqE393vAM01GNuQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a BPF selftest exercising bpf_oom_proactive_kill() from a
BPF_PROG_TYPE_SYSCALL program.

Verify that OOM_SCORE_ADJ_MIN (-1000) tasks and out-of-hierarchy memcg
attributions return -EINVAL while an eligible task is terminated with
SIGKILL and increments memory.events oom_kill.

Signed-off-by: Ben Gardon <bgardon@google.com>
---
 .../bpf/prog_tests/test_oom_proactive_kill.c  | 119 ++++++++++++++++++
 .../bpf/progs/test_oom_proactive_kill.c       |  46 +++++++
 .../bpf/progs/test_oom_proactive_kill.h       |  12 ++
 3 files changed, 177 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/test_oom_proactive_kill.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oom_proactive_kill.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oom_proactive_kill.h

diff --git a/tools/testing/selftests/bpf/prog_tests/test_oom_proactive_kill.c b/tools/testing/selftests/bpf/prog_tests/test_oom_proactive_kill.c
new file mode 100644
index 000000000000..ca2165f03278
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/test_oom_proactive_kill.c
@@ -0,0 +1,119 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include <errno.h>
+#include <sys/wait.h>
+#include <test_progs.h>
+#include <bpf/bpf.h>
+
+#include "cgroup_helpers.h"
+#include "memory_holder.h"
+#include "progs/test_oom_proactive_kill.h"
+#include "test_oom_proactive_kill.skel.h"
+
+/*
+ * Serialized because bpf_oom_proactive_kill() acquires the global oom_lock
+ * and kills processes via the OOM path, which would collide with other OOM
+ * tests running in parallel under test_progs -j.
+ */
+void serial_test_oom_proactive_kill(void)
+{
+	const char *cg_a = "/oom_proactive_a";
+	const char *cg_b = "/oom_proactive_b";
+	struct test_oom_proactive_kill *skel = NULL;
+	struct memory_holder w_protected, w_target;
+	struct proactive_kill_args args = {};
+	int cg_a_fd = -1, cg_b_fd = -1;
+	unsigned long long id_a, id_b;
+	int prog_fd, status = 0;
+	char buf[4096] = {};
+	char pbuf[32];
+	LIBBPF_OPTS(bpf_test_run_opts, topts,
+		.ctx_in = &args,
+		.ctx_size_in = sizeof(args),
+	);
+
+	memory_holder_init(&w_protected);
+	memory_holder_init(&w_target);
+
+	if (!ASSERT_OK(setup_cgroup_environment(), "setup_cgroup_env"))
+		return;
+
+	cg_a_fd = create_and_get_cgroup(cg_a);
+	cg_b_fd = create_and_get_cgroup(cg_b);
+	if (!ASSERT_GE(cg_a_fd, 0, "create cg_a") ||
+	    !ASSERT_GE(cg_b_fd, 0, "create cg_b"))
+		goto cleanup;
+
+	id_a = get_cgroup_id(cg_a);
+	id_b = get_cgroup_id(cg_b);
+	if (!ASSERT_GT(id_a, 0, "get_cgroup_id cg_a") ||
+	    !ASSERT_GT(id_b, 0, "get_cgroup_id cg_b"))
+		goto cleanup;
+
+	skel = test_oom_proactive_kill__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "open_and_load"))
+		goto cleanup;
+
+	prog_fd = bpf_program__fd(skel->progs.proactive_kill_prog);
+
+	if (!ASSERT_OK(memory_holder_spawn(&w_protected, 0, 0, -1000, false),
+		       "spawn_protected") ||
+	    !ASSERT_OK(memory_holder_spawn(&w_target, 0, 0, 0, false),
+		       "spawn_target"))
+		goto cleanup;
+
+	snprintf(pbuf, sizeof(pbuf), "%d", w_protected.pid);
+	if (!ASSERT_OK(write_cgroup_file(cg_a, "cgroup.procs", pbuf),
+		       "place_protected"))
+		goto cleanup;
+	snprintf(pbuf, sizeof(pbuf), "%d", w_target.pid);
+	if (!ASSERT_OK(write_cgroup_file(cg_a, "cgroup.procs", pbuf),
+		       "place_target"))
+		goto cleanup;
+
+	if (!ASSERT_OK(memory_holder_start(&w_protected), "start_protected") ||
+	    !ASSERT_OK(memory_holder_wait_ready(&w_protected), "wait_protected") ||
+	    !ASSERT_OK(memory_holder_start(&w_target), "start_target") ||
+	    !ASSERT_OK(memory_holder_wait_ready(&w_target), "wait_target"))
+		goto cleanup;
+
+	/* OOM_SCORE_ADJ_MIN (-1000) task must be rejected with -EINVAL */
+	args.cgroup_id = id_a;
+	args.pid = w_protected.pid;
+	args.wait_on_oom_lock = 1;
+	if (ASSERT_OK(bpf_prog_test_run_opts(prog_fd, &topts), "run_protected"))
+		ASSERT_EQ((int)topts.retval, -EINVAL, "reject_oom_score_adj_min");
+
+	/* Task outside origin memcg hierarchy must be rejected with -EINVAL */
+	args.cgroup_id = id_b;
+	args.pid = w_target.pid;
+	args.wait_on_oom_lock = 1;
+	if (ASSERT_OK(bpf_prog_test_run_opts(prog_fd, &topts), "run_wrong_cg"))
+		ASSERT_EQ((int)topts.retval, -EINVAL, "reject_wrong_hierarchy");
+
+	/* Eligible task inside origin memcg must be terminated via OOM */
+	args.cgroup_id = id_a;
+	args.pid = w_target.pid;
+	args.wait_on_oom_lock = 1;
+	if (!ASSERT_OK(bpf_prog_test_run_opts(prog_fd, &topts), "run_kill") ||
+	    !ASSERT_OK((int)topts.retval, "proactive_kill_retval"))
+		goto cleanup;
+
+	ASSERT_EQ(waitpid(w_target.pid, &status, 0), w_target.pid, "waitpid_target");
+	w_target.pid = -1;
+	ASSERT_TRUE(WIFSIGNALED(status) && WTERMSIG(status) == SIGKILL,
+		    "target_sigkill");
+
+	if (ASSERT_OK(read_cgroup_file(cg_a, "memory.events", buf, sizeof(buf)),
+		      "read memory.events"))
+		ASSERT_OK_PTR(strstr(buf, "oom_kill 1"), "oom_kill incremented");
+
+cleanup:
+	memory_holder_cleanup(&w_protected);
+	memory_holder_cleanup(&w_target);
+	if (cg_a_fd >= 0)
+		close(cg_a_fd);
+	if (cg_b_fd >= 0)
+		close(cg_b_fd);
+	test_oom_proactive_kill__destroy(skel);
+	cleanup_cgroup_environment();
+}
diff --git a/tools/testing/selftests/bpf/progs/test_oom_proactive_kill.c b/tools/testing/selftests/bpf/progs/test_oom_proactive_kill.c
new file mode 100644
index 000000000000..591a2e0b284d
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/test_oom_proactive_kill.c
@@ -0,0 +1,46 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include "vmlinux.h"
+#include <errno.h>
+#include <bpf/bpf_helpers.h>
+#include "test_oom_proactive_kill.h"
+
+char _license[] SEC("license") = "GPL";
+
+SEC("syscall")
+int proactive_kill_prog(struct proactive_kill_args *args)
+{
+	struct mem_cgroup *memcg = NULL;
+	struct task_struct *task;
+	u64 flags = args->flags;
+	struct cgroup *cgrp;
+	int ret;
+
+	if (args->wait_on_oom_lock)
+		flags |= BPF_OOM_FLAGS_WAIT_ON_OOM_LOCK;
+
+	task = bpf_task_from_pid(args->pid);
+	if (!task)
+		return -ESRCH;
+
+	if (args->cgroup_id) {
+		cgrp = bpf_cgroup_from_id(args->cgroup_id);
+		if (!cgrp) {
+			bpf_task_release(task);
+			return -ENOENT;
+		}
+		memcg = bpf_get_mem_cgroup(&cgrp->self);
+		bpf_cgroup_release(cgrp);
+		if (!memcg) {
+			bpf_task_release(task);
+			return -ENODEV;
+		}
+	}
+
+	ret = bpf_oom_proactive_kill(memcg, task, "bpf proactive oom test",
+				     flags);
+
+	if (memcg)
+		bpf_put_mem_cgroup(memcg);
+	bpf_task_release(task);
+	return ret;
+}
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
2.56.1.911.g883d8bcb20-goog


