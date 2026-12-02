Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B37C9606A32D
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 21:05:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OYKUVKhb
Received: by kanga.kvack.org (Postfix)
	id BD03B6B05BE; Wed,  2 Dec 2026 16:04:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B5A266B05BF; Wed,  2 Dec 2026 16:04:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9FB126B05C0; Wed,  2 Dec 2026 16:04:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 5417E6B05BE
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:04:41 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id A19A9C04F7
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:04:40 +0000 (UTC)
X-FDA: 85500271920.14.217D562
Received: from mail-oa1-f70.google.com (mail-oa1-f70.google.com [209.85.160.70])
	by imf13.hostedemail.com (Postfix) with ESMTP id CF90C20009
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:04:38 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=OYKUVKhb;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf13.hostedemail.com: domain of 35YcQawcKCJY160H3ED6EE6B4.2ECB8DKN-CCAL02A.EH6@flex--bgardon.bounces.google.com designates 209.85.160.70 as permitted sender) smtp.mailfrom=35YcQawcKCJY160H3ED6EE6B4.2ECB8DKN-CCAL02A.EH6@flex--bgardon.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796245478;
	b=PunHJ6yCKBm52C+p479cqOQToosj8N1fbO5dwUTQSxWt3oxRFnlhlJk3weaLn1TioEnj2D
	1lQEPxey05Jr/NNVWq4EUqHMW88OU6G08jAbV9+qBdXTj2busPV12jly8F0k9IeJCE0/mL
	KtGaK/Q+gIiomwZ/yZF9+TsW6CVrTIs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796245478;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0Y2+c0yNyURTRTMBEk/WEYxBXHPnkqGArTd7ZD4urQg=;
	b=GU6c+GPgPEymFuwcXyV3TE4rEwwye5lOPvkQwYhxNr9tnpcLeMy+4c73BL7B9NoaDW1Iai
	WOXcYX3xGpUhA3SU7K74APegL29w0DrTJg/MnzgCZ9uMN2bzue7VOEr64bcuj6dSW5P7bv
	8sRXMDyHWc+j2pdG2RLug1w7iTrH+Ww=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=OYKUVKhb;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf13.hostedemail.com: domain of 35YcQawcKCJY160H3ED6EE6B4.2ECB8DKN-CCAL02A.EH6@flex--bgardon.bounces.google.com designates 209.85.160.70 as permitted sender) smtp.mailfrom=35YcQawcKCJY160H3ED6EE6B4.2ECB8DKN-CCAL02A.EH6@flex--bgardon.bounces.google.com
Received: by mail-oa1-f70.google.com with SMTP id 586e51a60fabf-47d75bcf3ebso10466335fac.0
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 13:04:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796245478; x=1796850278; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0Y2+c0yNyURTRTMBEk/WEYxBXHPnkqGArTd7ZD4urQg=;
        b=OYKUVKhbX5wjFuPy1LIpTt5s+QpMuNjsErY5W97E8vPABvQk+zqow6dfW8DaEMXZK4
         fj4bqNvYlyi7h0HnbJXvgDtzGsx5h2kXH1QKu6sX5YihZiL2+iTzq73La9Mrs/fvhw6d
         Pio0gSl/AjCVwKiTvntkQZOlvXsd0SISg20EaD6zgRgKly4l+3BR9NqkPg4QgiGqibt6
         PXB1nxPQR/3nAGg3avTJg912AMBZ/8BV7OD0PE4dC4kLlX2iqZEdZiqDSG4JI4Y44Fxq
         n8rinz00fqdrKWLFocrTaOJAq4MlbEbLUMVZwudb9GiiNsf2C1/4cnmyR3bhfloUeEdJ
         FH4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245478; x=1796850278;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Y2+c0yNyURTRTMBEk/WEYxBXHPnkqGArTd7ZD4urQg=;
        b=myHBUrk0616INcxGvtN259J8zQdxTK3Hs6m5kDMXTa0Kbi5Xp3IAMSfteiCZtVZBBR
         j6p9hlBqswpINfmxbFF6g1sxbnd7nasivNx7Bx20zPVgDB3PWb1jVlCc5COi3FlULE/f
         4Afd7c1wvw9T7MsVN/FY0ySZNMyhDCuJVfdyR4CcyNMe0MNWXCoxgLxNxPqbn54a/HvH
         TiTC1mwdUqTLxYwru0AqJxVEF0H8O2LVyRrGVpby6gXW6ATLNxRn0L6PweGkXwU5OXYK
         QG5dwTu7fKbaqGYrSztixI1328b1iT3pAkfijlV4zHdibl3ZIc8kI3WcotCoyE45YzrM
         aYDQ==
X-Forwarded-Encrypted: i=1; AL+hErHWSSEUbPrDbNnUNgM17p2TAHJ8Drd9/BqTNLQC416/f9et8aPQJcHABNQIr0A4yRdmJKrp7QG+PA==@kvack.org
X-Gm-Message-State: APuU4Z+9c3BYhcJOAwJYMaxfcDhRnHiP2eyZhSACiSbPfZ6+gplW6s2/
	89kSX5nT/9WKl2PUzQGFNRsflAp5Q1sx0WXlYKxfmtav1yu6kV7D2GEjU1pn89x5ERGv5Bhk3co
	Rz4hMPzxEqg==
X-Received: from ilef2-n2.prod.google.com ([2002:a05:6e02:6182:20b0:547:8b66:16bf])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6809:18a:10b0:57e:8bd6:d617
 with SMTP id 5614622812f47-57e8bd6d7damr14759798b6e.30.1796245477433; Wed, 02
 Dec 2026 13:04:37 -0800 (PST)
Date: Wed,  2 Dec 2026 13:04:01 -0800
In-Reply-To: <20261202210415.517651-1-bgardon@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261202210415.517651-1-bgardon@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202210415.517651-12-bgardon@google.com>
Subject: [PATCH bpf-next v4 11/17] selftests/bpf: Add systemd-oomd style OOM
 policy test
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
X-Stat-Signature: uubquaqu3wtaa7exewtrukuxdjhn1z7q
X-Rspamd-Queue-Id: CF90C20009
X-Rspam-User:
X-Rspamd-Server: rspam04
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796245478-547377
X-HE-Meta: U2FsdGVkX1+jIdCQs1nAueI0zG94/PpEInosB6VqXqqRB1KIimiKcPtZ7WRKseTDUlatm3c2AldxGldw6M8O/CYzVjU4k4/HDvmtyC4HTlF0wzNYd3XpmYWjg0EvDaaGmaSTxLSJIwbcwtrceOIyjc/rg+IqA4WBfHnAof8GcZbN5BEOcbOIpQ8vC8tN9+HxcOx4JGoqufXK/TXLEud1izo4y1+BZ44Re9cAyE9J3F5FFV/lrX/GtK1M1pcqK7JOZy95SiMET1cJ3ZQmKkGUSOLJXc+rvE9vtOcjSSpyqrzYRFiw81Jd7dmaNsBULcofu7C57OBh/MYmBHmddD/gUX6FYf8pIeyDXwJtHTcB3Nsvy75mGFEEI3pwEKrqdIWbqBN0oDws4v36/3dqk0fzqL7g7ta3NYGSXU5xtyLBO8r/eBEvaDHoCy4rgXN/EtA3a7/WkBty5frerHvgPGY8nb2JHi5brrXI19xQ/cWmOGEvCJZ1xxNrwkZgnjZyfoA9SAH5vNvY6wkPbAL3iREaStFqpyFhgSGia0Pm15PN9hb07KX+rTn5IV+ChnTQTw5+OltKsO5BnjI9QRfTpzy+YMQt8PBsNWCQvZEwLAbOQS1cLe7ZSi7Giuj8K7Pl49Soz0xwe+uvY9y8ncOMzR7v3u75HHSHtRFVTOvFMFgtFTs3KyS0qVQl8qSU20sef/XQcQibprzu8CMZ4oWo/Ia0qZztxt5rtD8auaVrBxI7fI3rllN+7ZD2/Y/KlhMdhXOXMYEkenVdsJaK8FnnEnqGvypp/RietvJLSjxZXzQhFiE38fW1U9BRK0xpCiWBs4T2k/r8xJmZzPTThICMogtkdSAxLtCnP8b8ROs7wqETIXPPj7qV32fkM9txyTyduhQU7K9Hfl19tPdB5sqODhHQPHImzF/inyRxgX6TFCrT/IZKhnLE68xQu2y2RRaQJukRlZ7QWqUYOl41mVDN9oG
 UY/DBNq9
 LqDJpD0mucz5rzFDsXuM6GXILy6hKqkTptw8SrmpGNjmS+rPSBOHDzFpuKBgn5SbyzzxykEtTFmASG/pLGoLhAVyDlEDy9Ir7giga/zKb7X1NeV+aiwu57NSD6k+bMoZVWantp3+KV4VTnPQ2JwL1dEr8oOEzFtjn6Bunxffz6HCI7vVrS4cMtglF9rRpI443XQsgzCD5sy2ODoQlNzhjKdwrgCJrXAAl5L0V9abzKYF+aLog8/0c63S9UHXOAG2fOQSNZ4WS2iNuAHBgIAwH6bbKuHCVu7Jb3CVZFUq6JFdtYZpm1Bt5pkaUJNKpiiwaEDBlRbUl28V1TToBBFyoRpDVivfPIBnjFt5rx7eyK3+6jOF7d0CUb86pxlZiP69cIXDmTKxgIqjL3sY0xO0m9IQ0j0JiM+9JWPgBdYWEGRTpg+aMgvHbvjB1FiVFidbQjZ6rBPFhc+LP/W5LGm+8ahRElRZuNCHTRe9TZ8kMOK4b/NFyv27R3T4bG1+2reVX9UV0fb8kBheVfOzW4hDklHhcyRQAmvYaS3eB5aT/kRqLqNry3re8PXhEPCUIXbCnv8VP6fRVj/pUbjIn6KJfbLICZNNLOWmm3MX4VMkucIuyy+SJ948yaTldyJcb/gHGM4OE0bfMFDQow6u27c+sew08JazQMr7FXuiDWm74F9U8OvQtyE8HriRt4hosKFrT9EXPifU4fNrh7lwxanwKW+c71WnAsYpYYIY0vtWS96HEMjdnhjet6Yk1xirJsHXK4ZZC4+ilbvK7oOqzFtkRFPpV2pKJskAI9bXTS2MyU6A0ZQAdUXOaWCaaklyG1ZYwcuWJ/xVTKsrLRtLPzwhXl4XNDGS1UsTAtlovoN3/T1aWbKDLj+oLMbp2iNMSt4Q03oaLlSKe9M7BfuovPaab/8dHUw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Roman Gushchin <roman.gushchin@linux.dev>

Add a BPF OOM policy example that mirrors the core candidate selection
rules used by systemd-oomd.

The policy treats leaf cgroups and memory.oom.group cgroups as candidates.
User-space ManagedOOMPreference-style inputs, are supplied through a cgroup-id
keyed map. The policy excludes "omit" candidates, demotes "avoid" candidates,
and ranks the rest by memory.stat pgscan delta with memory.current as the tie
breaker.

The selftest:
1. builds a small systemd-like hierarchy with various types of memory holders:
  a. omitted
  b. avoided
  c. normal
  d. oom_score_adj=-1000
2. attaches the policy through cgroup struct_ops
3. forces a memcg OOM
4. verifies that the selected cgroup, selected task, skipped-candidate
   accounting, and BPF OOM status match expectations.

Signed-off-by: Roman Gushchin <roman.gushchin@linux.dev>
Signed-off-by: Ben Gardon <bgardon@google.com>
---
 .../selftests/bpf/prog_tests/test_oomd.c      | 274 ++++++++++++++
 tools/testing/selftests/bpf/progs/test_oomd.c | 346 ++++++++++++++++++
 tools/testing/selftests/bpf/progs/test_oomd.h |  33 ++
 3 files changed, 653 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/test_oomd.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oomd.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oomd.h

diff --git a/tools/testing/selftests/bpf/prog_tests/test_oomd.c b/tools/testing/selftests/bpf/prog_tests/test_oomd.c
new file mode 100644
index 000000000000..001b2262a2ae
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/test_oomd.c
@@ -0,0 +1,274 @@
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
+#include "progs/test_oomd.h"
+#include "test_oomd.skel.h"
+
+struct oomd_cgroup_desc {
+	const char *path;
+	int fd;
+	unsigned long long id;
+	struct memory_holder worker;
+	size_t target;
+	size_t max;
+	int oom_score_adj;
+	enum oomd_preference preference;
+	bool expect_terminated;
+};
+
+/*
+ * Baseline workers total 110 MB (critical 30 + batch-a 35 + batch-c 15 +
+ * exempt 30), under the 135 MB memory.max. Once they are idle, batch-b
+ * allocates 35 MB and crosses 135 MB at ~25 MB, triggering a single
+ * deterministic OOM where critical (OMIT), batch-a (AVOID), and exempt
+ * (OOM_SCORE_ADJ_MIN) are all larger than batch-b, and batch-b (~25 MB) is
+ * larger than batch-c (15 MB).
+ */
+static struct oomd_cgroup_desc cgroups[] = {
+	{ .path = "/oomd_test", .max = 135 * MB },
+	{ .path = "/oomd_test/system.slice" },
+	{ .path = "/oomd_test/system.slice/critical.service",
+	  .target = 30 * MB, .preference = OOMD_PREFERENCE_OMIT },
+	{ .path = "/oomd_test/workload.slice" },
+	{ .path = "/oomd_test/workload.slice/batch-a.service",
+	  .target = 35 * MB, .preference = OOMD_PREFERENCE_AVOID },
+	{ .path = "/oomd_test/workload.slice/batch-b.service",
+	  .target = 35 * MB, .expect_terminated = true },
+	{ .path = "/oomd_test/workload.slice/batch-c.service",
+	  .target = 15 * MB },
+	{ .path = "/oomd_test/workload.slice/exempt.service",
+	  .target = 30 * MB, .oom_score_adj = OOM_SCORE_ADJ_MIN },
+};
+
+static void reset_cgroups(void)
+{
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(cgroups); i++) {
+		cgroups[i].fd = -1;
+		cgroups[i].id = 0;
+		memory_holder_init(&cgroups[i].worker);
+	}
+}
+
+static void cleanup_cgroups(void)
+{
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(cgroups); i++) {
+		memory_holder_cleanup(&cgroups[i].worker);
+		if (cgroups[i].fd >= 0) {
+			close(cgroups[i].fd);
+			cgroups[i].fd = -1;
+		}
+	}
+}
+
+static int setup_environment(void)
+{
+	int i, err;
+
+	reset_cgroups();
+
+	err = setup_cgroup_environment();
+	if (!ASSERT_OK(err, "setup_cgroup_environment"))
+		return -1;
+
+	for (i = 0; i < ARRAY_SIZE(cgroups); i++) {
+		char buf[64];
+
+		cgroups[i].fd = create_and_get_cgroup(cgroups[i].path);
+		if (!ASSERT_GE(cgroups[i].fd, 0, "create_and_get_cgroup"))
+			return -1;
+
+		cgroups[i].id = get_cgroup_id(cgroups[i].path);
+		if (!ASSERT_GT(cgroups[i].id, 0, "get_cgroup_id"))
+			return -1;
+
+		if (cgroups[i].target == 0) {
+			err = write_cgroup_file(cgroups[i].path,
+						"cgroup.subtree_control",
+						"+memory");
+			if (!ASSERT_OK(err, "enable memory controller"))
+				return -1;
+		}
+
+		if (cgroups[i].max) {
+			snprintf(buf, sizeof(buf), "%zu", cgroups[i].max);
+			err = write_cgroup_file(cgroups[i].path, "memory.max",
+						buf);
+			if (!ASSERT_OK(err, "set memory.max"))
+				return -1;
+			write_cgroup_file(cgroups[i].path, "memory.swap.max",
+					  "0");
+		}
+
+		if (cgroups[i].target) {
+			err = memory_holder_spawn(&cgroups[i].worker,
+					       cgroups[i].target, 0,
+					       cgroups[i].oom_score_adj,
+					       cgroups[i].expect_terminated);
+			if (!ASSERT_OK(err, "spawn task"))
+				return -1;
+
+			snprintf(buf, sizeof(buf), "%d", cgroups[i].worker.pid);
+			err = write_cgroup_file(cgroups[i].path, "cgroup.procs",
+						buf);
+			if (!ASSERT_OK(err, "put child into cgroup"))
+				return -1;
+		}
+	}
+
+	/* Pre-allocate all baseline workers under memory.max */
+	for (i = 0; i < ARRAY_SIZE(cgroups); i++) {
+		if (!cgroups[i].target || cgroups[i].expect_terminated)
+			continue;
+
+		if (!ASSERT_OK(memory_holder_start(&cgroups[i].worker),
+			       "start baseline task"))
+			return -1;
+		if (!ASSERT_OK(memory_holder_wait_ready(&cgroups[i].worker),
+			       "wait baseline task"))
+			return -1;
+	}
+
+	return 0;
+}
+
+static int configure_policies(struct test_oomd *skel)
+{
+	int map_fd = bpf_map__fd(skel->maps.oomd_policies);
+	int i, err;
+
+	for (i = 0; i < ARRAY_SIZE(cgroups); i++) {
+		struct oomd_policy policy = {
+			.preference = cgroups[i].preference,
+		};
+		__u64 cgid = cgroups[i].id;
+
+		err = bpf_map_update_elem(map_fd, &cgid, &policy, BPF_ANY);
+		if (!ASSERT_OK(err, "configure oomd policy"))
+			return -1;
+	}
+
+	return 0;
+}
+
+static int run_and_wait_for_oom(struct test_oomd *skel)
+{
+	int map_fd = bpf_map__fd(skel->maps.oomd_decisions);
+	struct oomd_decision decision = {};
+	struct oomd_cgroup_desc *target = NULL;
+	__u32 key = 0;
+	pid_t target_pid;
+	int status = 0;
+	int i, err;
+
+	for (i = 0; i < ARRAY_SIZE(cgroups); i++) {
+		if (cgroups[i].expect_terminated) {
+			target = &cgroups[i];
+			break;
+		}
+	}
+	if (!ASSERT_OK_PTR(target, "find target cgroup"))
+		return -1;
+
+	target_pid = target->worker.pid;
+
+	/* Release the trigger worker to cross memory.max */
+	if (!ASSERT_OK(memory_holder_start(&target->worker),
+		       "start trigger task"))
+		return -1;
+
+	if (!ASSERT_EQ(waitpid(target_pid, &status, 0), target_pid,
+		       "waitpid trigger"))
+		return -1;
+	target->worker.pid = -1;
+
+	if (!ASSERT_TRUE(WIFSIGNALED(status) && WTERMSIG(status) == SIGKILL,
+			 "expected process was terminated"))
+		return -1;
+
+	for (i = 0; i < ARRAY_SIZE(cgroups); i++) {
+		if (cgroups[i].worker.pid > 0) {
+			if (!ASSERT_EQ(waitpid(cgroups[i].worker.pid, &status,
+					       WNOHANG),
+				       0, "non-target task survived"))
+				return -1;
+		}
+	}
+
+	err = bpf_map_lookup_elem(map_fd, &key, &decision);
+	if (!ASSERT_OK(err, "lookup oomd decision"))
+		return -1;
+
+	if (!ASSERT_EQ(decision.victim_cgid, target->id, "selected cgroup"))
+		return -1;
+	if (!ASSERT_EQ(decision.killed_pid, target_pid, "selected task"))
+		return -1;
+	if (!ASSERT_GE(decision.scanned_candidates, 3, "scanned candidates"))
+		return -1;
+	if (!ASSERT_GE(decision.skipped_omit, 1, "skipped omitted cgroup"))
+		return -1;
+	if (!ASSERT_GE(decision.skipped_unkillable, 1, "skipped exempt cgroup"))
+		return -1;
+	if (!ASSERT_OK(decision.kill_ret, "bpf oom kill"))
+		return -1;
+
+	return 0;
+}
+
+/*
+ * Serialized because this test attaches a BPF OOM policy to the root cgroup
+ * and triggers real memcg OOMs, which would collide with other OOM tests
+ * running in parallel under test_progs -j.
+ */
+void serial_test_oomd(void)
+{
+	LIBBPF_OPTS(bpf_cgroup_opts, opts);
+	struct bpf_link *cgroup_link = NULL, *root_link = NULL;
+	struct test_oomd *skel = NULL;
+	int root_cg_fd = -1;
+
+	if (setup_environment())
+		goto cleanup;
+
+	skel = test_oomd__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "open_and_load"))
+		goto cleanup;
+
+	if (configure_policies(skel))
+		goto cleanup;
+
+	cgroup_link = bpf_map__attach_cgroup_opts(skel->maps.test_bpf_oomd,
+						  cgroups[0].fd, &opts);
+	if (!ASSERT_OK_PTR(cgroup_link, "attach_oomd_cgroup"))
+		goto cleanup;
+
+	root_cg_fd = get_root_cgroup();
+	if (!ASSERT_GE(root_cg_fd, 0, "get_root_cgroup"))
+		goto cleanup;
+
+	root_link = bpf_map__attach_cgroup_opts(skel->maps.test_bpf_oomd,
+						root_cg_fd, &opts);
+	if (!ASSERT_OK_PTR(root_link, "attach_oomd_root"))
+		goto cleanup;
+
+	ASSERT_OK(run_and_wait_for_oom(skel), "run_and_wait_for_oom");
+
+cleanup:
+	bpf_link__destroy(root_link);
+	bpf_link__destroy(cgroup_link);
+	if (root_cg_fd >= 0)
+		close(root_cg_fd);
+	cleanup_cgroups();
+	cleanup_cgroup_environment();
+	test_oomd__destroy(skel);
+}
diff --git a/tools/testing/selftests/bpf/progs/test_oomd.c b/tools/testing/selftests/bpf/progs/test_oomd.c
new file mode 100644
index 000000000000..c307fa276c43
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/test_oomd.c
@@ -0,0 +1,346 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include "vmlinux.h"
+#include <bpf/bpf_core_read.h>
+#include <bpf/bpf_helpers.h>
+#include <bpf/bpf_tracing.h>
+#include "test_oomd.h"
+
+char _license[] SEC("license") = "GPL";
+
+struct {
+	__uint(type, BPF_MAP_TYPE_HASH);
+	__uint(max_entries, 128);
+	__type(key, __u64);
+	__type(value, struct oomd_policy);
+} oomd_policies SEC(".maps");
+
+struct {
+	__uint(type, BPF_MAP_TYPE_ARRAY);
+	__uint(max_entries, 1);
+	__type(key, __u32);
+	__type(value, struct oomd_decision);
+} oomd_decisions SEC(".maps");
+
+static __u64 cgroup_id(struct cgroup *cgrp)
+{
+	return BPF_CORE_READ(cgrp, kn, id);
+}
+
+/* Caller must hold bpf_rcu_read_lock() */
+static bool mem_cgroup_has_oom_victim(struct mem_cgroup *root_memcg)
+{
+	struct cgroup_subsys_state *pos;
+	struct task_struct *task;
+	bool found = false;
+
+	bpf_for_each(css, pos, &root_memcg->css,
+		     BPF_CGROUP_ITER_DESCENDANTS_PRE) {
+		struct mem_cgroup *m = bpf_get_mem_cgroup(pos);
+
+		if (!m)
+			continue;
+		bpf_for_each(css_task, task, &m->css, CSS_TASK_ITER_PROCS) {
+			if (BPF_CORE_READ(task, signal, oom_mm)) {
+				found = true;
+				break;
+			}
+		}
+		bpf_put_mem_cgroup(m);
+		if (found)
+			return true;
+	}
+
+	return false;
+}
+
+/* Caller must hold bpf_rcu_read_lock() */
+static bool mem_cgroup_killable(struct mem_cgroup *memcg)
+{
+	struct cgroup_subsys_state *pos;
+	struct task_struct *task;
+	bool killable = true;
+
+	bpf_for_each(css, pos, &memcg->css, BPF_CGROUP_ITER_DESCENDANTS_PRE) {
+		struct mem_cgroup *m = bpf_get_mem_cgroup(pos);
+
+		if (!m)
+			continue;
+		bpf_for_each(css_task, task, &m->css, CSS_TASK_ITER_PROCS) {
+			if (task->signal->oom_score_adj == OOM_SCORE_ADJ_MIN) {
+				killable = false;
+				break;
+			}
+		}
+		bpf_put_mem_cgroup(m);
+		if (!killable)
+			return false;
+	}
+
+	return true;
+}
+
+static __u64 memcg_pgscan(struct mem_cgroup *memcg)
+{
+	int kswapd = bpf_core_enum_value(enum node_stat_item, PGSCAN_KSWAPD);
+	int direct = bpf_core_enum_value(enum node_stat_item, PGSCAN_DIRECT);
+	int khugepaged = bpf_core_enum_value(enum node_stat_item,
+					     PGSCAN_KHUGEPAGED);
+	int proactive = bpf_core_enum_value(enum node_stat_item,
+					    PGSCAN_PROACTIVE);
+
+	return bpf_mem_cgroup_page_state(memcg, kswapd) +
+	       bpf_mem_cgroup_page_state(memcg, direct) +
+	       bpf_mem_cgroup_page_state(memcg, khugepaged) +
+	       bpf_mem_cgroup_page_state(memcg, proactive);
+}
+
+static __u64 oomd_pgscan_delta(struct oomd_policy *policy, __u64 pgscan)
+{
+	__u64 last_pgscan = 0;
+
+	if (policy) {
+		last_pgscan = policy->last_pgscan;
+		policy->last_pgscan = pgscan;
+	}
+
+	if (last_pgscan > pgscan)
+		return 0;
+
+	return pgscan - last_pgscan;
+}
+
+static bool oomd_better_candidate(__u8 pref, __u64 delta, __u64 usage,
+				  __u8 best_pref, __u64 best_delta,
+				  __u64 best_usage, bool have_best)
+{
+	if (!have_best)
+		return true;
+
+	/* Prefer normal candidates over "avoid" candidates */
+	if (pref != best_pref)
+		return pref < best_pref;
+
+	/* Primary score: pgscan delta; tie breaker: memory.current */
+	if (delta != best_delta)
+		return delta > best_delta;
+
+	return usage > best_usage;
+}
+
+static int oomd_kill_task(struct oom_control *oc, struct task_struct *task,
+			  struct oomd_decision *decision)
+{
+	struct task_struct *t;
+	int ret;
+
+	t = bpf_task_acquire(task);
+	if (!t)
+		return 0;
+
+	if (BPF_CORE_READ(t, signal, oom_mm)) {
+		if (decision)
+			decision->killed_pid = t->pid;
+		bpf_task_release(t);
+		return 1;
+	}
+
+	ret = bpf_oom_kill_process(oc, t, "bpf systemd-oomd policy");
+	if (decision) {
+		decision->kill_ret = ret;
+		if (!ret)
+			decision->killed_pid = t->pid;
+	}
+
+	bpf_task_release(t);
+	return ret ? 0 : 1;
+}
+
+static int oomd_kill_memcg(struct oom_control *oc, struct mem_cgroup *chosen,
+			   struct oomd_decision *decision)
+{
+	struct cgroup_subsys_state *pos;
+	struct task_struct *task, *victim = NULL;
+
+	/*
+	 * Walk descendants as well as chosen itself so non-leaf
+	 * memory.oom.group candidates (which hold no direct tasks in cgroup v2)
+	 * still yield a task for bpf_oom_kill_process() to group-kill.
+	 */
+	bpf_rcu_read_lock();
+	bpf_for_each(css, pos, &chosen->css, BPF_CGROUP_ITER_DESCENDANTS_PRE) {
+		struct mem_cgroup *m = bpf_get_mem_cgroup(pos);
+
+		if (!m)
+			continue;
+		bpf_for_each(css_task, task, &m->css, CSS_TASK_ITER_PROCS) {
+			victim = bpf_task_acquire(task);
+			if (victim)
+				break;
+		}
+		bpf_put_mem_cgroup(m);
+		if (victim)
+			break;
+	}
+	bpf_rcu_read_unlock();
+
+	if (!victim)
+		return 0;
+
+	{
+		int ret = oomd_kill_task(oc, victim, decision);
+
+		bpf_task_release(victim);
+		return ret;
+	}
+}
+
+/*
+ * A systemd-oomd-style OOM policy:
+ *
+ * - candidates are leaf cgroups, or cgroups marked with memory.oom.group;
+ * - user-space-only systemd inputs such as ManagedOOMPreference/xattrs are
+ *   supplied through oomd_policies, keyed by cgroup id;
+ * - "omit" cgroups are ignored and "avoid" cgroups are ranked last;
+ * - the primary score is memory.stat pgscan delta, with memory.current as the
+ *   tie breaker;
+ * - when memory.oom.group is set, bpf_oom_kill_process() delegates recursive
+ *   group behavior to the kernel OOM handler for the selected task;
+ * - at hard OOM we still allow the memory.current tie breaker to select a
+ *   cgroup when all pgscan deltas are zero, so the kernel can make progress.
+ */
+SEC("struct_ops.s/handle_out_of_memory")
+int BPF_PROG(test_oomd_out_of_memory, struct oom_control *oc,
+	     struct cgroup *attached_cgrp)
+{
+	struct mem_cgroup *root_memcg = oc->memcg;
+	struct mem_cgroup *memcg, *chosen = NULL;
+	struct cgroup_subsys_state *css_pos, *css;
+	struct oomd_decision *decision;
+	__u8 preference, best_preference = OOMD_PREFERENCE_NONE;
+	__u64 usage, pgscan, delta, swap_usage, cgid;
+	__u64 best_usage = 0, best_delta = 0;
+	struct oomd_policy *policy;
+	bool have_best = false;
+	__u32 zero = 0;
+	int swap_item;
+	int ret = 0;
+
+	if (root_memcg)
+		root_memcg = bpf_get_mem_cgroup(&root_memcg->css);
+	else
+		root_memcg = bpf_get_root_mem_cgroup();
+
+	if (!root_memcg)
+		return 0;
+
+	css = &root_memcg->css;
+	if (css && css->cgroup == attached_cgrp)
+		goto out_put_root;
+
+	/* Back off without overwriting decision while a prior victim exits */
+	bpf_rcu_read_lock();
+	if (mem_cgroup_has_oom_victim(root_memcg)) {
+		bpf_rcu_read_unlock();
+		ret = 1;
+		goto out_put_root;
+	}
+	bpf_rcu_read_unlock();
+
+	decision = bpf_map_lookup_elem(&oomd_decisions, &zero);
+	if (decision) {
+		__builtin_memset(decision, 0, sizeof(*decision));
+		decision->root_cgid = cgroup_id(css->cgroup);
+	}
+
+	bpf_mem_cgroup_flush_stats(root_memcg);
+	swap_item = bpf_core_enum_value(enum memcg_stat_item, MEMCG_SWAP);
+
+	bpf_rcu_read_lock();
+	bpf_for_each(css, css_pos, &root_memcg->css,
+		     BPF_CGROUP_ITER_DESCENDANTS_POST) {
+		struct cgroup *cgrp = css_pos->cgroup;
+		bool is_leaf, is_oom_group;
+
+		is_leaf = !(cgrp->nr_descendants + cgrp->nr_dying_descendants);
+
+		memcg = bpf_get_mem_cgroup(css_pos);
+		if (!memcg)
+			continue;
+
+		is_oom_group = BPF_CORE_READ(memcg, oom_group);
+		if (!is_leaf && !is_oom_group) {
+			bpf_put_mem_cgroup(memcg);
+			continue;
+		}
+
+		cgid = cgroup_id(cgrp);
+		policy = bpf_map_lookup_elem(&oomd_policies, &cgid);
+		preference = policy ? policy->preference : OOMD_PREFERENCE_NONE;
+
+		if (preference == OOMD_PREFERENCE_OMIT) {
+			if (decision)
+				decision->skipped_omit++;
+			bpf_put_mem_cgroup(memcg);
+			continue;
+		}
+
+		if (!mem_cgroup_killable(memcg)) {
+			if (decision)
+				decision->skipped_unkillable++;
+			bpf_put_mem_cgroup(memcg);
+			continue;
+		}
+
+		usage = bpf_mem_cgroup_usage(memcg);
+		pgscan = memcg_pgscan(memcg);
+		delta = oomd_pgscan_delta(policy, pgscan);
+		swap_usage = bpf_mem_cgroup_page_state(memcg, swap_item);
+
+		if (decision)
+			decision->scanned_candidates++;
+
+		if (pgscan == 0 && usage == 0) {
+			bpf_put_mem_cgroup(memcg);
+			continue;
+		}
+
+		if (oomd_better_candidate(preference, delta, usage,
+					  best_preference, best_delta,
+					  best_usage, have_best)) {
+			best_preference = preference;
+			best_delta = delta;
+			best_usage = usage;
+			have_best = true;
+
+			if (chosen)
+				bpf_put_mem_cgroup(chosen);
+			chosen = bpf_get_mem_cgroup(&memcg->css);
+
+			if (decision) {
+				decision->victim_cgid = cgid;
+				decision->victim_usage = usage;
+				decision->victim_pgscan = pgscan;
+				decision->victim_pgscan_delta = delta;
+				decision->victim_swap_usage = swap_usage;
+			}
+		}
+
+		bpf_put_mem_cgroup(memcg);
+	}
+	bpf_rcu_read_unlock();
+
+	if (chosen) {
+		ret = oomd_kill_memcg(oc, chosen, decision);
+		bpf_put_mem_cgroup(chosen);
+	}
+
+out_put_root:
+	bpf_put_mem_cgroup(root_memcg);
+	return ret;
+}
+
+SEC(".struct_ops.link")
+struct bpf_oom_ops test_bpf_oomd = {
+	.name = "bpf_systemd_oomd_policy",
+	.handle_out_of_memory = (void *)test_oomd_out_of_memory,
+};
diff --git a/tools/testing/selftests/bpf/progs/test_oomd.h b/tools/testing/selftests/bpf/progs/test_oomd.h
new file mode 100644
index 000000000000..cbd0d9a9e928
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/test_oomd.h
@@ -0,0 +1,33 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef __TEST_OOMD_H
+#define __TEST_OOMD_H
+
+#define OOM_SCORE_ADJ_MIN	(-1000)
+
+enum oomd_preference {
+	OOMD_PREFERENCE_NONE,
+	OOMD_PREFERENCE_AVOID,
+	OOMD_PREFERENCE_OMIT,
+};
+
+struct oomd_policy {
+	__u8 preference;
+	__u8 _pad[7];
+	__u64 last_pgscan;
+};
+
+struct oomd_decision {
+	__u64 root_cgid;
+	__u64 victim_cgid;
+	__u64 victim_usage;
+	__u64 victim_pgscan;
+	__u64 victim_pgscan_delta;
+	__u64 victim_swap_usage;
+	__u64 killed_pid;
+	__u64 scanned_candidates;
+	__u64 skipped_omit;
+	__u64 skipped_unkillable;
+	__s32 kill_ret;
+};
+
+#endif /* __TEST_OOMD_H */
-- 
2.56.1.911.g883d8bcb20-goog


