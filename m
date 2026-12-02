Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B769E606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 21:05:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=i5wUZgY9
Received: by kanga.kvack.org (Postfix)
	id 1498D6B05C4; Wed,  2 Dec 2026 16:04:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0FA916B05C6; Wed,  2 Dec 2026 16:04:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EB5CB6B05C7; Wed,  2 Dec 2026 16:04:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id AA1446B05C4
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:04:49 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id EA2AC1C3C24
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:04:48 +0000 (UTC)
X-FDA: 85500272256.28.0EBC0A1
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	by imf14.hostedemail.com (Postfix) with ESMTP id 2B891100010
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:04:46 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=i5wUZgY9;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf14.hostedemail.com: domain of 37YcQawcKCJ49E8PBMLEMMEJC.AMKJGLSV-KKIT8AI.MPE@flex--bgardon.bounces.google.com designates 209.85.167.200 as permitted sender) smtp.mailfrom=37YcQawcKCJ49E8PBMLEMMEJC.AMKJGLSV-KKIT8AI.MPE@flex--bgardon.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796245487;
	b=0xk0Iu5Lw8hMIGs6xjH0geybLEN+h+9iVkuqjzq5C27avMBT/219h20pIhLg7EfAh+L9ZW
	HVPpOKyo5DtWxLpDwGjRvv9lzdQ6lHgdV/hJKNLevAYtZFDukEq8M8AgOrsuv6QEgKyqtg
	l1HjGu/XXEhlAhNyiFMFio6lwkYDzTI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796245487;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WiNavR5XmUTtt5AMOneV7oam97eBiRfEQWh6vcDS5Rk=;
	b=mtk/yE5xLB5q7CZvc26PjIsniXdIQSI9oi1qPBKJdRv17qwQqbktFicaWUrRtNctkcDG3E
	Qbbyl5juw9qVEURZltksx8cMM+5QxedO8xPZ8wu9FfpUe+B0Z3+HhhMiLdkYptsXy4J+yH
	OlCsX83cuuoLqa+L2s+65+h2Wo674+M=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=i5wUZgY9;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf14.hostedemail.com: domain of 37YcQawcKCJ49E8PBMLEMMEJC.AMKJGLSV-KKIT8AI.MPE@flex--bgardon.bounces.google.com designates 209.85.167.200 as permitted sender) smtp.mailfrom=37YcQawcKCJ49E8PBMLEMMEJC.AMKJGLSV-KKIT8AI.MPE@flex--bgardon.bounces.google.com
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-57289376805so12284262b6e.1
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 13:04:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796245486; x=1796850286; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WiNavR5XmUTtt5AMOneV7oam97eBiRfEQWh6vcDS5Rk=;
        b=i5wUZgY9chNgVEc+Z5DD9GBP3EAO0w+hxdHDU2Ty5/qwTT/7ylVdNSxZbVC76dF5q0
         2wl62EV1+DpMdcKH1T8eqdlcZZ0ECGuQ8/TsR8jmiT7nWpQz82Kpx4dzcJexv/2ZElRx
         flSstcwXQ485DECemrzGDLkZ0AFTtL6PxXGPlWbOUq7Pg5fK+ekmYpuEzTYYpAz/ERiV
         6tWWpUSC+Yz4ETy8asdEwCm7Z7atyQeyB/lCY41++RhyknonvRd0o8U33MEcEkNWhdg2
         KOhLLDP9ZUWyHYFt9oRFjTL7d5+EuiugCTJT1gkuIfPyN3LXKs8Kd6kS01bWf8rW5Cqy
         0OkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245486; x=1796850286;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WiNavR5XmUTtt5AMOneV7oam97eBiRfEQWh6vcDS5Rk=;
        b=WuTlrU0UFT3f/Z6xYQs85uiNsBx75iyqFzh3j2o/3zG3jqFzkYmoC9nvMfDI7uxBNN
         Z5GsooodQVsX/A86LnOLwm2xFKJ9YfW1W234Ocr3NAKoVb6DXlVwP2hHIaCmfoyG0+G5
         MgRlz/SyM6dkRWvHLiA6ljQueEUcbPD+v+qAzAAdxfyS7BSMKxQBj2daouUxMBX2MxmL
         Y8LpFMGWo8Pah/hMuoW5+UVPuCV/ZEN0Wneuojf1r7jdP5SzG7euekL9BvVBrrmR6BAR
         bATpTifbLlSGyyzCS3+RJ7FsOE1qh5Dm0Z6muDe15stdc4wyEfcVU2IthqxgRD8L9ezx
         BaDw==
X-Forwarded-Encrypted: i=1; AL+hErHuSSnT4LvAJ1GQtlmek6iZ5K4urTE2Gbt7hnTA2io2HwN9yF84tgf1PTab15v8KiEvpN57GQQFRQ==@kvack.org
X-Gm-Message-State: APuU4Z9blsdlkcpsIg9xw2KlbKYPlxPz7kWL5oULoIVZtP04vNGtB/Wz
	RgX6lgbhKPFedxTF2kn5bH/e0zb+hSNIb8CWYDXz1miC1yZL8PKsZjnJLrZFi8Gp8b0/PGKGDck
	NgOZyJTTCPg==
X-Received: from iodw13.prod.google.com ([2002:a5d:816d:0:b0:9c7:5b22:eaaa])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:4fcc:b0:4f7:d324:bc3a
 with SMTP id 5614622812f47-57a0a9343d5mr49433119b6e.18.1796245485845; Wed, 02
 Dec 2026 13:04:45 -0800 (PST)
Date: Wed,  2 Dec 2026 13:04:06 -0800
In-Reply-To: <20261202210415.517651-1-bgardon@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261202210415.517651-1-bgardon@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202210415.517651-17-bgardon@google.com>
Subject: [PATCH bpf-next v4 16/17] selftests/bpf: Add bpf_mem_cgroup_raise_max()
 OOM test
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
X-Stat-Signature: 9cddb46ibfqccrup85nsn8jfngoigqjr
X-Rspamd-Queue-Id: 2B891100010
X-Rspam-User:
X-Rspamd-Server: rspam04
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796245486-513494
X-HE-Meta: U2FsdGVkX1/g1pt3flK8IlDztNscZ7e804MSOt6yy6j/q7pc++gRk2X4u5F6bBlwMQvIy0Hkrx5AZY17P9k3mTC/VnkjQHi4UlNM7iQ59MlfbvcU0/g7cd4tGR6YY8klEp/ZYy/Bbk2cO/aL+h8VwcaJGSXtyh6AKrgOZz0PIQDP00jkZ/sMqvEzSBXmErBaS3DC4arsQmYMil4spYlURG4pzkKwvOohHHaSm7Ri1CNU+UQa3tHspAtwrc3HuShZlqBGOgryebA72VpRX2Pq4ChklAPRGYEzd1pAoHRBaK6DbOTesx3B3jx4cTk93zLrdNXPO1EZXdyn3TpHc61RIQGOufL06OKixLUMOmuEUf7Utn+49hSLRZ/rsoG5hIM7IsSGJwGzsWZKJeUqjjZM09e/oW2uRY2mFUyVit3nul8/xh/j8lAQ9snv8w7gRai7YZ+sL47cRJGtraP1JpHGYestN4rprASLv2DCojgQNUYqQKqb01x7vImkIw7/9NM0pcvh1zswttTIC1Xd6flhqM3gjCo8aoAEhNi9emYNDgQpkQumbGCO/4UYTKu2P1b+6irBGrvS7IUcf+fDqJJem7xImPWzIjlYxuRkJGxefuFVrEAG/FKRKxiHCwm5sOnn+LSUHtTvTLnOE1YeCEwtYxS2mUGdM3jCPl8vh7ylJMITFK+iU8M6MH63bs6uCtPAGv4kPrHa244DesQCbM+r5ytEpNdgUTAHGPAdRrlyp7gt37gQygsNzMs9P9w28u65MELT9nk5r9xcYNQa6jmlzv5EAjVD9wJra6w6/whE3Z9SiGbkHkm6L7vWQbCO4nKo2w69jst3UyF15NbmYsAa3hG9WUYLuL6VKnft2iBvuag2neVOutA9+iwuV/Ut6K3bmUAu4Kojx529OC3DH84ElkfGolnzuNlAKb6+S1I/7B6PHsxp++OcyuZKIttRE7yty1YNnFPlw13QEpNPPz8
 pP0cyOmV
 ghcakKK3HiBptfq9Lv+kiTnEdgJk8HeG/RETvC4WfZXPe79lBINzlxXA6FHtM80sQLxde361VKxa+v2AEDj1eBkCF7a0es/w4vcfg0TaEWhzeAEdfKL9Hw4NngVNrBEZ246tXUOvMbRwS39YsdPL0a4pThpaETVqAHSKFwA1XdXgXhz1ulC+7VAx6mv4eDG59/u1sJ4itXezrfGiX14/UCj+u8ysacKfiZ2FkXYuF5vqpR22CIjHGbBD2iiOc3sdrwa06FjSuR41mgUs1TDuTsUZOxptwBRL8tlbZldYTtZs2yRyzDWWQu4KOZw/Gtv8Nbe7senLExE/xcO80vVMJzsltcnnR7J+WiChD38lYhUSdSx0jD0uUDNQGtV7GTs7Qz9x3LYMWA5Fz55f9ovs+feXZse6fP6Ce/TU24oM2vcsq3OsClJ6DuhoDuzqmeIVrUR7QgjflqOBLPW3jWGeEdGem3RD9CV3smS4Hn7NCsNxz8ZcpXUV9K1v1hldTlDBz5KpbIxs1PZHJzjLSna/ITU+exVDBewksgBaHQMr+qO21NITkx0dWMP5hDNg6w+Jxs0E+ID471UaBFq2rgPYh4KOAEpgzoTmOxOHW2oLVLFbqCSwGR60bZluCF1WSbk/8DSjH2ym4ya1XSMYM1cY/r2BMdnHsoqw4DiIAQuLTGncIZCMbKpyUvwdPsw0y6E3JJV27YH++P6VM9Crgb3SL2e0EdVucpRMAkdMbzJTbsrNUpLggncBv3il0E+Z7u3fX/PEd4zC91o3wgKmEPFcULxA7GTmBTbyAA4W7jfviZbJHtUTEsVaiDhgEZ3uPwHl0oFVwxRCuC1V/F9YKd+2X5cNLnniHFF9s5tmXDlsYoiwEDGqs/Q6XZAWiRuRALp0cdLydsfysBmTFh0Y=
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
 .../bpf/prog_tests/test_oom_raise_max.c       | 135 ++++++++++++++++++
 .../selftests/bpf/progs/test_oom_raise_max.c  |  55 +++++++
 .../selftests/bpf/progs/test_oom_raise_max.h  |  10 ++
 3 files changed, 200 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/test_oom_raise_max.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oom_raise_max.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oom_raise_max.h

diff --git a/tools/testing/selftests/bpf/prog_tests/test_oom_raise_max.c b/tools/testing/selftests/bpf/prog_tests/test_oom_raise_max.c
new file mode 100644
index 000000000000..6b803d4560e9
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/test_oom_raise_max.c
@@ -0,0 +1,135 @@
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
+		return;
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
+	ASSERT_EQ(waitpid(worker.pid, &status, 0), worker.pid, "waitpid");
+	worker.pid = -1;
+	ASSERT_TRUE(WIFEXITED(status) && WEXITSTATUS(status) == 0,
+		    "child_survived");
+
+	if (ASSERT_OK(read_cgroup_file(cg_path, "memory.max", buf, sizeof(buf)),
+		      "read memory.max")) {
+		char expected[64];
+
+		snprintf(expected, sizeof(expected), "%lu", 64 * MB);
+		ASSERT_OK_PTR(strstr(buf, expected), "memory.max raised");
+	}
+
+	if (ASSERT_OK(read_cgroup_file(cg_path, "memory.events", buf,
+				       sizeof(buf)), "read memory.events")) {
+		ASSERT_OK_PTR(strstr(buf, "oom 1"), "oom event recorded");
+		ASSERT_OK_PTR(strstr(buf, "oom_kill 0"), "no task killed");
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
+		ASSERT_OK_PTR(strstr(buf, "max"), "memory.max unlimited");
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
2.56.1.911.g883d8bcb20-goog


