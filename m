Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 84C1B606A32D
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 21:05:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OPzTDAh9
Received: by kanga.kvack.org (Postfix)
	id 2A8636B05BD; Wed,  2 Dec 2026 16:04:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 20B796B05BE; Wed,  2 Dec 2026 16:04:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0AEEE6B05BF; Wed,  2 Dec 2026 16:04:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 9C2E96B05BD
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:04:39 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 9923B160431
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:04:38 +0000 (UTC)
X-FDA: 85500271836.17.8B81CEF
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	by imf30.hostedemail.com (Postfix) with ESMTP id BC15C80007
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:04:36 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=OPzTDAh9;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf30.hostedemail.com: domain of 344cQawcKCJQz4yF1CB4CC492.0CA96BIL-AA8Jy08.CF4@flex--bgardon.bounces.google.com designates 209.85.167.200 as permitted sender) smtp.mailfrom=344cQawcKCJQz4yF1CB4CC492.0CA96BIL-AA8Jy08.CF4@flex--bgardon.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796245476;
	b=Xnwy/qMSOhrA/Tjm27tVqlZ78+SH16jaPmvn4RARLVzoprJMZqfGGPPqaUY8KhpCO5kzHr
	dDCpkzh0QitE9sWDunvGvHjTRil3KuaPQLiHDx0snNx9vceNlw/Y+eOwEIEtO+T/LZI2V2
	rmydOILoPngwdkHbK41yv/otyF6HvAU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796245476;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ClrY9waFb2VvGq4AWhec5Gc0rp8E1Sue5c8Mo2vYSCo=;
	b=tHw46g1JOeLubpFrv1PHRvUtBWGxlSpS+lFzDijFOT12WosKGBUa4XkgzHDlzbE287m3dQ
	Si9Atoj1kgndUfIhxkFjaDLiLI1nuwJeZnYeOUsaqOO/FMXrxkNjXdzLRxf3yZPpFBwypG
	LG+foT4dmEUzzFfz5do003jpiUORE9s=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=OPzTDAh9;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf30.hostedemail.com: domain of 344cQawcKCJQz4yF1CB4CC492.0CA96BIL-AA8Jy08.CF4@flex--bgardon.bounces.google.com designates 209.85.167.200 as permitted sender) smtp.mailfrom=344cQawcKCJQz4yF1CB4CC492.0CA96BIL-AA8Jy08.CF4@flex--bgardon.bounces.google.com
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4f8281066c4so16300909b6e.2
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 13:04:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796245476; x=1796850276; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ClrY9waFb2VvGq4AWhec5Gc0rp8E1Sue5c8Mo2vYSCo=;
        b=OPzTDAh9+0KEsJ3evqySm0YuW9XoeqxMyJpNlnn8wIQLJpoyVjK3U7VNN4swcYaD+P
         PPtXD615GQe6IgbKvOv8ixTXn6BP2QT7yPs/QnM/KTd3Ea1DNX+alPR6XkmQ8PhFSdgx
         SjKe+MCEw/rM7HJjdPTS9+0HAgd3nRZrPBMyJwTu44uQJU/KJ5nYh4jteBJN4Qc2jNgy
         hJTvBCfchbzBWnla9cwR4bvgiCi6GA21iRgHSuuRA4dQyx0H3pobKrSw5TIgildnlQ74
         UBN2UaCqaIUVsebnK9uECTTZ4UExQdGlO0mgmRatLtUQtrlZRgGQhwtbFaqIgvO4BEy5
         IObQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245476; x=1796850276;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ClrY9waFb2VvGq4AWhec5Gc0rp8E1Sue5c8Mo2vYSCo=;
        b=Ck7RbtSr02oSJet6hfwvd0DUPXt9f6CUwLY2bZ0Y2+QBEzlP9QCl1v2AxNhevRxhFM
         UBK6dUTmHnvu9vNS3f2yYiAPFoYO6nm0r5sGeZqkgj0wAMTldoSu2a033VTzg6U/ZLsf
         jX/dyY4pIw6gVKEcODAiEFSxWXElsx5/F9eLoeFC6GhcZ7HW310cyQ5RY/EXhjZneevM
         KBJU/QQbOhvtD7OjopYbGI/xAzeLLTiJp18gDTRpWt+X2ZIjmO5NRrow7MrXKU2TYm+B
         uNp2aPwOBaLnlqNMa5eLUeu59GQF7EAjbOZxTiTsnewqVRUOKYFvyb/1wbe7t+DKKEIG
         tK6Q==
X-Forwarded-Encrypted: i=1; AL+hErFifqFM+/LAA/5fLZMtPYppGkdshtGN7brXr7ohrlRjJ1Y2royYUJKCcyFejWjfNwIrpV/xk5aDjw==@kvack.org
X-Gm-Message-State: APuU4Z8tzPZ3AxHfPgsaDCizm3GVSPCMIGkwLCqz4E/2U73p1W+8XZz5
	danI2qND1JK4fXEBR4ExzzRJUrE6Qwvsw+fTzaFeKKxdVFjvT0PmN8HgSl6PWV89R3GdTxvbvwf
	UhmZ4Um4H8w==
X-Received: from ioyg3.prod.google.com ([2002:a05:6602:403:b0:9e9:e318:2af9])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:1a1f:b0:4d6:93c3:3e8e
 with SMTP id 5614622812f47-57a0d2e7173mr39099977b6e.65.1796245475472; Wed, 02
 Dec 2026 13:04:35 -0800 (PST)
Date: Wed,  2 Dec 2026 13:04:00 -0800
In-Reply-To: <20261202210415.517651-1-bgardon@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261202210415.517651-1-bgardon@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202210415.517651-11-bgardon@google.com>
Subject: [PATCH bpf-next v4 10/17] selftests/bpf: Add PSI tracepoint OOM test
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
X-Stat-Signature: 1x9yr7rg86rw7a1dmmw7fmahxxr9c49o
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: BC15C80007
X-Rspam-User:
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796245476-717515
X-HE-Meta: U2FsdGVkX1+DyAYMPyNassTJI9J67g85fCRXnh/Q9lnWoC85K2h18EBe5XPNh+v25jKV+D1pZgwLiFfSlDgbWJdEY3zTkOZvK/eN6PySdPfWugU0PJyWI1JpjoIu92REU3JB7CBNBwcjJhu6ny9irzK2rBnpn6Qf9ouDFPNI9bZkcZNrbUfX9UO6Ls44ghd7WBBUU2jC9quFhORsTE3dWaJtb4hnmo7+Jefl9XP5LltQBQ38/H0uCb5O9ZeTQGMkavJEE8Mec8wzuprYOVv4AyuNDkEgexspNA2kjD411GCAC4OabwwIaqAY8DwBUIRHUEtTr5FXWKZTPjo7oMYhIA1Z4cUmYm2LEZ5j8XoLkyRE/1+391QH5jnskyRhwfADiqLxbtFigu6LEEP+cx79ffZHuR8pDNkt8DdjUqVEqF9Xzjr/EwX4pPT2fVIoK0ET+08A8zuLA5hV3D5WqyFRxwq3K0gk/bUO3o5X4Ndo3qr5iV9yuscSDr8GJzkZnCpNdjz9/zxQq+QeRQKMfybua5Fm/+u5aSshgnyNUyFeChJcP10hnvXwVvO5s3Ed77CriWRK4PDrKbK/3AbYWIdXO/cNVG367S6GTytF+ctgLYISbSxLjHSNG8xfkMYvJlhW9G2mYO5mj5pOkskl699dKhLLPK7dchs2zvItzvQ+UX46ZGCnKlu9JggknmiT156UaIUeQUt+yr0oLNFF+gzt5caccoZByuhkvSWTET9MmDMyHcuwrP2HfwdaG7dosSNEGR4QzwgQ7Q/g2nG0ymjxGtlIkDrb3X6IsmwxjQy7L6Tfez7PAgcmsTVL0FcESOi/4yNc+4A48qbcKgqXStfAN8mw/DDeXc3YBTP/PaUaf3prynfrUXpzn0Ql6jDzf0aepO8fssQMrhr41XGOZNcTsMhUirtEc6lufEGO5USoDPw/jVwiU4zh7/35UYEq0yZ8okpGQdWRoptzzoU0MuD
 nmYehP58
 7FoQR9MjdFdxbhgm9iSetYaxgyLoUxu03iTpbKgUF5GPJWfWgnRLXlexQl+hygqqTK8z16Yg0o4VAqRkcrKGvxOKnkYk6SxXmUl1XUX1m8TWXpz8PH5uvlcbzFqlM5yg63MAldTas/Ep2sDcJQGkJ4l/9kOamZVqRvsrKsKFOiCh6x4wQKUr/EzNNjHxMQw+PIOoBeXCshiUfVNsgaXg+PxoEdtiVvYnMMO6K6Edkm12NxnKqVszb0gT1qLm0XqNmYGClivsakPHjlEB7Tl4NDOWr0HzsLYASYQBiLA5WTKKblETmFdknRK1B9BpN4RxksitvC6aiOF8iSQkYq7JKYbsOoKl2Ls/ZhfQ2Q5ryDxcDNxMMwimDMfOUQas6yLb2nBxFIOSuN0MlXgey0YycFh51VwDP8hjnl1VfWYGch14HPxeldJufu8M2ybCYsnHa//bW4WRNE3ENJbFMLiqQBYRkUvFJEjYPv81Xtj7DL+FTYqQm0bDwa9EQqUPKDkKpEybFm/YmtSfhNQveq4CuC/wRuayV0Xt/Z+bJtH2WHhm4geJajYC2x9wlyhZzc4e6gZr11d0kjgc9LvK7Z5Jm2bHnvgZxX7Rr4jSlQ6Jv9rcwYl8r8eEOG0YWF02UoCr7nFgg5ZxRU/ZIc9+f5vYvGqRvY+9o3Evtg/tAcymdOLC1N8Nhru67zen1zSkSe49X7+/lst+Xev4dzK/80oAjSfw6XPqLwkcLCbNvbXiq4U8GjtVGdWp2YbILw1JBnVmPOKB/BRnAkfRccp/idv1qSMFnQF6eGq3g5Z8JsUoTWnuhYiVCn9VbgZvcfUBk3xSEK4E4DXIJSzPyw3HO+pAXaZWvEaVF3lLbAucWl82sdBRXdPVTC1AohHqwTA==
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

 .../selftests/bpf/prog_tests/test_psi.c       | 107 ++++++++++++++++++
 tools/testing/selftests/bpf/progs/test_psi.c  |  88 ++++++++++++++
 2 files changed, 195 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/test_psi.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_psi.c

diff --git a/tools/testing/selftests/bpf/prog_tests/test_psi.c b/tools/testing/selftests/bpf/prog_tests/test_psi.c
new file mode 100644
index 000000000000..9f3fdf2d6c5b
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/test_psi.c
@@ -0,0 +1,107 @@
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
+		test__skip();
+		return;
+	}
+
+	err = setup_cgroup_environment();
+	if (!ASSERT_OK(err, "setup_cgroup_environment"))
+		return;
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
+		ASSERT_OK_PTR(strstr(buf, "oom_kill 1"), "oom_kill count check");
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
index 000000000000..927c1b8323d0
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/test_psi.c
@@ -0,0 +1,88 @@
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
+	u64 current_total;
+	u64 growth;
+
+	/* Monitor only a single target cgroup */
+	if (group->cgroup_id != high_pressure_cgroup_id)
+		return 0;
+
+	/*
+	 * Check for memory pressure. BTF flattens the 2D array
+	 * total[NR_PSI_AGGREGATORS][NR_PSI_STATES - 1] in vmlinux.h.
+	 */
+	current_total = BPF_CORE_READ(group,
+				      total[PSI_AVGS * (NR_PSI_STATES - 1) +
+					    PSI_MEM_FULL]);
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
2.56.1.911.g883d8bcb20-goog


