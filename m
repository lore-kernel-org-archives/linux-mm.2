Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9C5F060768BD
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 23:33:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QbnFLSyq
Received: by kanga.kvack.org (Postfix)
	id 6E60A6B0602; Thu, 17 Dec 2026 18:32:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 677666B0603; Thu, 17 Dec 2026 18:32:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 49B6F6B0604; Thu, 17 Dec 2026 18:32:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 92CDB6B0602
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:32:33 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 181ADA04B8
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:32:33 +0000 (UTC)
X-FDA: 85555076586.28.8E69668
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	by imf29.hostedemail.com (Postfix) with ESMTP id 4DD77120006
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:32:31 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=QbnFLSyq;
	spf=pass (imf29.hostedemail.com: domain of 3DXEkawcKCOADICTFQPIQQING.EQONKPWZ-OOMXCEM.QTI@flex--bgardon.bounces.google.com designates 209.85.160.71 as permitted sender) smtp.mailfrom=3DXEkawcKCOADICTFQPIQQING.EQONKPWZ-OOMXCEM.QTI@flex--bgardon.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797550351;
	b=HKUMs0gGqrKSfIVADdEp3rALknvC5VL+RkAyuyVnfqkjk7eDDcmKFkAJ6gnTDnDoDtYynK
	5edFtnMDKVBKbTjWWvxevHXf5sDVZDpvoW+flgmkXrIQTRL/nlJCq184uygNy7WlI7tqZd
	JnWwo5iqZJre61+eSOzMzTwBDjzs5Ps=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797550351;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4o37rU/Tf+2NM3GPYhWYGPxgVF6prke0VNReIXeM2T0=;
	b=j+uRzwJ3xr7Ych6R4wTB/rFZ3oWpSg/jbz5RMkGEw7VXu/dh6Czr4crZImOQhCmAS+ak3A
	o+4YC5k2MvabFz4ATMAihc+CLcZpdN8Dia+1ROUOOjD0Vj2OehUg+xUFY1dsv0FFSSxUW6
	RL4ymyi3fBM+K0MbqXh0mMAwNE4MIEA=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=QbnFLSyq;
	spf=pass (imf29.hostedemail.com: domain of 3DXEkawcKCOADICTFQPIQQING.EQONKPWZ-OOMXCEM.QTI@flex--bgardon.bounces.google.com designates 209.85.160.71 as permitted sender) smtp.mailfrom=3DXEkawcKCOADICTFQPIQQING.EQONKPWZ-OOMXCEM.QTI@flex--bgardon.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-4ad5e0ddc90so1582122fac.2
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:32:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797550350; x=1798155150; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4o37rU/Tf+2NM3GPYhWYGPxgVF6prke0VNReIXeM2T0=;
        b=QbnFLSyqR2i9ruTqZxqwpDCG3f/I4vzkL1twLiHwA9KmXbsM6FHAGM9bPKBNla9rCr
         iOv2Rl4JccxuBO/Fu5oi6rpgQI4ywf/qyxl6isrf6FP9RD/77RSmwOQ2LjbTu2fchCVI
         Y1knQa59iGVrzu9UE4ibbniU9vBViUHa+KzBsVHZqkcq/JaANSHLGbITmq2R/ha5BCpb
         w6xyb+84Yab7ywbZWrK7SiRkc5rbiDLd13RjfEMJFYlZIv/h73B3oFGXoDFyaHKzysaC
         wuHyf5IsEmHPCu7uZ+MomonSQjLwjn2PEjdjBiOJ90DZRiGkAPdzr/qBvS06kZvxvsqB
         jKgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550350; x=1798155150;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4o37rU/Tf+2NM3GPYhWYGPxgVF6prke0VNReIXeM2T0=;
        b=FeSxwe2dw7DP+zPUmEzLwEeRH4DQE5Kg/WZaF0rBPHibn3kLlJZauIEU0wsOqzpFfh
         vwbxLtCCBCLTlrNJeUAIdPNM5UMLTpmcNAv2efDSjrVd0Xuy0YjRNEccVOCdOWBP2ICE
         QH8lcB370Wr4Ry2DNV97uwzbgu19V6DTkXW6ZJu7ThkkWNH3EDGzDDmUfnOG52dVGtUJ
         wlcu/dnD071Ep5bZJNjKinNYehMQsk3rw131T0yAhAkqDTqDgI/mAYfLQIFIjgQD7HK9
         fC+xH/NyLJJURNIP6vrjpC01dkzW8Baa0sn3VE8/Aq8jqrwHCX5cVZrRqln/+mZXpeEh
         eH4Q==
X-Forwarded-Encrypted: i=1; AL+hErGL9VEKCPuettQ+JAwJXhxLzJDMl0CWWh5JHPiKVhSMRsIQ+Kd3mWa2bA0fF49MQrgY7CcBmwbBpg==@kvack.org
X-Gm-Message-State: AB4q+uGeIxZXH6MX1OvWzIizbdlf6xUOeDKi0uQ/0y8pkt6y9R3zBuWA
	bgxh3qSOUjnBJ5JGpyOEa3LDIORe3LZG0kpEDw/q9K9oGFOKDtOKkG8SseaL9MJfTMxFAEpgMb1
	Q7pr9iJx2ZA==
X-Received: from ilbep28-n2.prod.google.com ([2002:a05:6e02:2a1c:20b0:555:2fc2:1bb9])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:1b0f:b0:572:1c6:60fe
 with SMTP id 5614622812f47-582716db080mr2903949b6e.30.1797550349971; Thu, 17
 Dec 2026 15:32:29 -0800 (PST)
Date: Thu, 17 Dec 2026 15:31:36 -0800
In-Reply-To: <cover.1797549893.git.bgardon@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <cover.1797549893.git.bgardon@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <a5e3cd784860777a082b185a11493a2e196f27d4.1797549893.git.bgardon@google.com>
Subject: [PATCH bpf-next v6 07/36] selftests/bpf: Add BPF OOM struct ops test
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
X-Rspamd-Queue-Id: 4DD77120006
X-Rspamd-Server: rspam03
X-Stat-Signature: 8pqwxapj35yz58ypg9n43wmkbrdtqekc
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797550351-347248
X-HE-Meta: U2FsdGVkX1836BR4PimsG9SLsnr3jLnp4h35at3XRI21tG62H+RBCp2RF8rNWfoKOJLj0nWzfHNjIFnHWCLX+GI2hzUnJSPK0rFste3cPLuKXw+j6X2JQ9RmUWQLG7PcRAVxFklJJiEGN6EnfuIJ2Ggz9rgQHiAsL0xrvGN2IMaVjANRvWGUSUCUrlLabtIoCnrUw2KkVZ/Su5E584exR1EdbS/6tVdt/fUFzLQrFddCKiDXlvBVDSq9ipQuKE1H4QG2yhzjuffIJ0IWTY5ZtrwjZBA8exg2XbO+vX/em970T+Uy38J1MVY2nEGTdCI7uzXQnWx2PjsxyZWGais6nrVRpX9pbkhudPNwLKszoHMu1caXK+4IQ4MIKSb4EqjRm4kwszW5Pbx6zotFQszazoPYV+heIxqvsfQHYRLzqtUD48ZpVpeGsTCqEnj7NaGpwlvpsCayj4OIKJFdjaBcOVRKxNquATDNjWrxH9BLuPal8ICDYot9VkFyDGByx6Dv2GYQ5r814C9YZ/gjxPKlmjTlOkP/yuTxIs+aYrmu7iCYmxl9FDzjwxKCXXJ2W601ixMXYipD5ZsCzF5IJab6dLU9IkyhZewOe2KiG004ctAg8+8MOg0n5QXmhvxda2cF+eJInJddemlGegkfXd9bh0DHgUAPPAHUunWaRgWlN+T0xORNlvFS64FUJdJidsty+GxmWKUJdZT+myAzJg8OcXYgCWmyjdp2mTZpt0ph3uvFWrcuEzA39Fsn8ohy3CgfiR+4mtneTw/LmTga83mOy5lVa+D52Hm0B+DT9jqNZIjMVwFn53VKm9oVGVqpRdXnSG/ksBSSV5cLupmwVJRNN12jo0Q4BiLl+BPKPO62mkyMCbUunBKpKvUNY/OJYXIpfiEyFlNuBDw00M5SzITxfHlJ+B8HOgV8d5DlaOisE/M3TEWBECRJQKPoXPVam8mRlCTPcXTS6/57S2ZG9+g
 8lX4Qskc
 k3dRJNnfK40deb00Ta5UGtZph2fAHZ7MvA2eQrD1xlGro1pbPgdFtV4gF2JKRW58/H4xBWDpmQ4yJE1tkQJbPvucjGSPYEGdg/j6Yd1G2zakp6nFC923Yk7JVMfFrZq85MbU0jGw3RS6aDSdzUhGf25oRQ2YJT7mXJBQTefnHWsx60eDAgMk2w8am9wl2bfsA3ZicSAnG3AwzmtsXkWfd3eecXS1uUt138DauT/P+snIWhpUcLp8eAUi0Wy7C73ySZDlBFFcUdKm5BBItxbTQK5pkTABmCo3tI5EZAtWxYzpj5ntv4p1accfsNYCdwz5XGizgHwVeWpPDEyN1ThjapOs2TGVSuW8Q7US0gehhpigdUBf1RDR2kveBtjbOTVPZCelAge+KEUc/GNalS4ThQ26VTemzDiHAoXrGseqF2KStpH8YcpAzN8Ejt1H3LdgWiMxH51En7q55ao3KOfxSo64VnjMPk7Nq7JqSpS0od8HR7/tVrlHyB9ybE+96h9NvK5fLtR9IBx2RYCrYu/66esnIVKDTUYgCqbFZv7D7E41JE7WuYLnv74hnRKNEJYKwIqpztVmC+QYzMSGvptJ55kMvtjReBgNBwbYyLnaZiHDTZ+bJo/BfnipE/QUwbhbm/Pj3nb6ntB4wHZzCxDGoZysbS5foNZAW9F9OrOsL11dMrmwofL2soulno2my8qNI8hG0to/G9RgzzDj5SJBFl/qD92RqLiWUtfRZXVTcqpYez9o0C9tSIljD1qF1N1dNzMrp7bW1wf9/y8cJ3YQoXILiJu5TmSbO1+qM95FrhRrYQZf1/5yFvs4vuyMi+zqLZgk27BhFj9f8fW4Mo2wfOd2dlpJsNH5yUOMW1il3nVM6ppIhSRk4lhMs2ghO2j41V+M9bIHdg63abB+6+HCcnN8u44K9oHwDbdbn38jPdO57gQ0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Roman Gushchin <roman.gushchin@linux.dev>

Implement a kselftest for the OOM handling functionality.

This BPF OOM policy terminates all tasks belonging to the largest leaf
cgroup (excluding page cache) that contains no exempt tasks
(oom_score_adj set to -1000).

The test:
1. builds a hierarchy of memory cgroups
2. pre-allocates baseline memory, below memory.max
3. triggers an OOM from the largest eligible leaf
4. verifies that the expected process is selected and terminated with SIGKILL
5. checks the chosen memcg's memory.events oom_kill counter to validate

Attaching the same policy to both the subtree root (where it returns 0)
and the root cgroup verifies hierarchical delegation.

Signed-off-by: Roman Gushchin <roman.gushchin@linux.dev>
Co-developed-by: Ben Gardon <bgardon@google.com>
Signed-off-by: Ben Gardon <bgardon@google.com>
---
v5 -> v6:
- Include UAPI <linux/oom.h> directly instead of redefining
  OOM_SCORE_ADJ_MIN.
- Expand oom_score_adj buffer in memory_holder.h to 16 bytes for
  -Werror=format-truncation.

v3 -> v4:
- Adopted bpf_map__attach_cgroup_opts() and CO-RE task->signal->oom_mm.
- Replaced cgroup freezing with pipes to synchronize with workers so
  multi-CPU runs cannot flake.
- Renamed to serial_test_oom() to avoid root-cgroup collisions under
  test_progs -j.
- Scanned the full subtree for in-flight oom_mm, passed acquired task
  reference to bpf_oom_kill_process(), and checked its return value.

v3: https://lore.kernel.org/all/20260127024421.494929-13-roman.gushchin@linux.dev/
---
 .../selftests/bpf/prog_tests/memory_holder.h  | 164 +++++++++++++
 .../selftests/bpf/prog_tests/test_oom.c       | 226 ++++++++++++++++++
 tools/testing/selftests/bpf/progs/test_oom.c  | 154 ++++++++++++
 3 files changed, 544 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/memory_holder.h
 create mode 100644 tools/testing/selftests/bpf/prog_tests/test_oom.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oom.c

diff --git a/tools/testing/selftests/bpf/prog_tests/memory_holder.h b/tools/testing/selftests/bpf/prog_tests/memory_holder.h
new file mode 100644
index 000000000000..795d0d26be08
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/memory_holder.h
@@ -0,0 +1,164 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef __MEMORY_HOLDER_H
+#define __MEMORY_HOLDER_H
+
+#include <errno.h>
+#include <fcntl.h>
+#include <signal.h>
+#include <stdbool.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/prctl.h>
+#include <sys/socket.h>
+#include <sys/wait.h>
+#include <unistd.h>
+
+
+struct memory_holder {
+	pid_t pid;
+	int start_fd;
+	int done_fd;
+};
+
+static inline void memory_holder_init(struct memory_holder *w)
+{
+	w->pid = -1;
+	w->start_fd = -1;
+	w->done_fd = -1;
+}
+
+static inline void memory_holder_cleanup(struct memory_holder *w)
+{
+	if (w->start_fd >= 0) {
+		close(w->start_fd);
+		w->start_fd = -1;
+	}
+	if (w->done_fd >= 0) {
+		close(w->done_fd);
+		w->done_fd = -1;
+	}
+	if (w->pid > 0) {
+		kill(w->pid, SIGKILL);
+		waitpid(w->pid, NULL, 0);
+		w->pid = -1;
+	}
+}
+
+/*
+ * Fork a child that sets /proc/self/oom_score_adj, waits for a byte on
+ * start_fd (after the parent places it into a cgroup), faults in @target
+ * bytes of anonymous memory (in @chunk-byte chunks if @chunk > 0), writes a
+ * byte to done_fd, and either exits (if @exit_after_alloc is true) or sleeps
+ * until killed.
+ */
+static inline int memory_holder_spawn(struct memory_holder *w, size_t target,
+				   size_t chunk, int oom_score_adj,
+				   bool exit_after_alloc)
+{
+	int start_pipe[2] = { -1, -1 };
+	int done_pipe[2] = { -1, -1 };
+	pid_t parent_pid = getpid();
+	int ret = 0;
+	pid_t pid;
+	char c;
+
+	memory_holder_init(w);
+
+	if (socketpair(AF_UNIX, SOCK_STREAM, 0, start_pipe) < 0)
+		return -errno;
+	if (pipe(done_pipe) < 0) {
+		ret = -errno;
+		goto err_pipes;
+	}
+
+	pid = fork();
+	if (pid < 0) {
+		ret = -errno;
+		goto err_pipes;
+	}
+
+	if (pid > 0) {
+		w->pid = pid;
+		w->start_fd = start_pipe[1];
+		w->done_fd = done_pipe[0];
+		close(start_pipe[0]);
+		close(done_pipe[1]);
+		return 0;
+	}
+
+	if (prctl(PR_SET_PDEATHSIG, SIGKILL) < 0 || getppid() != parent_pid)
+		_exit(1);
+
+	close(start_pipe[1]);
+	close(done_pipe[0]);
+
+	{
+		char buf[16];
+		int fd = open("/proc/self/oom_score_adj", O_WRONLY);
+
+		if (fd < 0)
+			_exit(1);
+		snprintf(buf, sizeof(buf), "%d", oom_score_adj);
+		if (write(fd, buf, strlen(buf)) < 0)
+			_exit(1);
+		close(fd);
+	}
+
+	/* Wait for parent to place us in the target cgroup and release us */
+	if (read(start_pipe[0], &c, 1) != 1)
+		_exit(1);
+	close(start_pipe[0]);
+
+	if (target) {
+		size_t step = chunk ?: target;
+		size_t done = 0;
+
+		while (done < target) {
+			size_t sz = target - done < step ? target - done : step;
+			char *ptr = malloc(sz);
+
+			if (!ptr)
+				_exit(ENOMEM);
+			memset(ptr, 'a', sz);
+			/* Prevent -O2 dead-store elimination before _exit() */
+			asm volatile("" : : "r"(ptr) : "memory");
+			done += sz;
+		}
+	}
+
+	if (write(done_pipe[1], "d", 1) != 1)
+		_exit(1);
+	close(done_pipe[1]);
+
+	if (exit_after_alloc)
+		_exit(0);
+
+	for (;;)
+		sleep(1000);
+
+err_pipes:
+	if (start_pipe[0] >= 0)
+		close(start_pipe[0]);
+	if (start_pipe[1] >= 0)
+		close(start_pipe[1]);
+	if (done_pipe[0] >= 0)
+		close(done_pipe[0]);
+	if (done_pipe[1] >= 0)
+		close(done_pipe[1]);
+	return ret;
+}
+
+static inline int memory_holder_start(struct memory_holder *w)
+{
+	return send(w->start_fd, "g", 1, MSG_NOSIGNAL) == 1 ? 0 : -EIO;
+}
+
+static inline int memory_holder_wait_ready(struct memory_holder *w)
+{
+	char c;
+
+	return read(w->done_fd, &c, 1) == 1 ? 0 : -EIO;
+}
+
+#endif /* __MEMORY_HOLDER_H */
diff --git a/tools/testing/selftests/bpf/prog_tests/test_oom.c b/tools/testing/selftests/bpf/prog_tests/test_oom.c
new file mode 100644
index 000000000000..477b8c9abd86
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/test_oom.c
@@ -0,0 +1,226 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include <linux/oom.h>
+#include <sys/wait.h>
+#include <test_progs.h>
+#include <bpf/bpf.h>
+#include <bpf/btf.h>
+
+#include "cgroup_helpers.h"
+#include "memory_holder.h"
+
+#define MB (1024UL * 1024UL)
+#include "test_oom.skel.h"
+
+struct cgroup_desc {
+	const char *path;
+	int fd;
+	struct memory_holder worker;
+	size_t target;
+	size_t max;
+	int oom_score_adj;
+	bool expect_terminated;
+};
+
+/*
+ * Baseline workers (cg1 10 MB + cg2 35 MB + cg5 10 MB = 55 MB) allocate first
+ * and wait under the 80 MB limit. Then cg4 (35 MB) allocates and crosses 80 MB
+ * at ~25 MB, triggering a single deterministic OOM where cg2 (35 MB) is exempt
+ * via OOM_SCORE_ADJ_MIN and cg4 (~25 MB) is the largest eligible leaf.
+ */
+static struct cgroup_desc cgroups[] = {
+	{ .path = "/oom_test", .max = 80 * MB },
+	{ .path = "/oom_test/cg1", .target = 10 * MB,
+	  .oom_score_adj = OOM_SCORE_ADJ_MAX },
+	{ .path = "/oom_test/cg2", .target = 35 * MB,
+	  .oom_score_adj = OOM_SCORE_ADJ_MIN },
+	{ .path = "/oom_test/cg3" },
+	{ .path = "/oom_test/cg3/cg4", .target = 35 * MB,
+	  .expect_terminated = true },
+	{ .path = "/oom_test/cg3/cg5", .target = 10 * MB },
+};
+
+static void reset_cgroups(void)
+{
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(cgroups); i++) {
+		cgroups[i].fd = -1;
+		memory_holder_init(&cgroups[i].worker);
+	}
+}
+
+static void cleanup_workers(void)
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
+			if (!ASSERT_OK(err, "spawn worker"))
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
+	/* Pre-allocate all non-trigger baseline workers under memory.max */
+	for (i = 0; i < ARRAY_SIZE(cgroups); i++) {
+		if (!cgroups[i].target || cgroups[i].expect_terminated)
+			continue;
+
+		if (!ASSERT_OK(memory_holder_start(&cgroups[i].worker),
+			       "start baseline worker"))
+			return -1;
+		if (!ASSERT_OK(memory_holder_wait_ready(&cgroups[i].worker),
+			       "wait baseline worker"))
+			return -1;
+	}
+
+	return 0;
+}
+
+/*
+ * Serialized because this test attaches a BPF OOM policy to the root cgroup
+ * and triggers real memcg OOMs, which would collide with other OOM tests
+ * running in parallel under test_progs -j.
+ */
+void serial_test_oom(void)
+{
+	LIBBPF_OPTS(bpf_cgroup_opts, opts);
+	LIBBPF_OPTS(bpf_cgroup_opts, root_opts, .flags = BPF_F_BEFORE);
+	struct bpf_link *cgroup_link = NULL, *root_link = NULL;
+	struct test_oom *skel = NULL;
+	int root_cg_fd = -1, status = 0, i;
+	char buf[4096] = {};
+
+	if (setup_environment())
+		goto cleanup;
+
+	skel = test_oom__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "open_and_load"))
+		goto cleanup;
+
+	/*
+	 * Attach to both /oom_test (which returns 0) and root (which handles
+	 * the OOM) to exercise hierarchical delegation. Use BPF_F_BEFORE on
+	 * root so the test runs ahead of any boot-attached root policy.
+	 */
+	cgroup_link = bpf_map__attach_cgroup_opts(skel->maps.test_bpf_oom,
+						  cgroups[0].fd, &opts);
+	if (!ASSERT_OK_PTR(cgroup_link, "attach_oom_cgroup"))
+		goto cleanup;
+
+	root_cg_fd = get_root_cgroup();
+	if (!ASSERT_GE(root_cg_fd, 0, "get_root_cgroup"))
+		goto cleanup;
+
+	root_link = bpf_map__attach_cgroup_opts(skel->maps.test_bpf_oom,
+						root_cg_fd, &root_opts);
+	if (!ASSERT_OK_PTR(root_link, "attach_oom_root"))
+		goto cleanup;
+
+	/* Release the trigger worker (cg4) to cross memory.max */
+	for (i = 0; i < ARRAY_SIZE(cgroups); i++) {
+		if (!cgroups[i].expect_terminated)
+			continue;
+
+		if (!ASSERT_OK(memory_holder_start(&cgroups[i].worker),
+			       "start trigger worker"))
+			goto cleanup;
+
+		if (!ASSERT_EQ(waitpid(cgroups[i].worker.pid, &status, 0),
+			       cgroups[i].worker.pid, "waitpid trigger"))
+			goto cleanup;
+		cgroups[i].worker.pid = -1;
+
+		if (!ASSERT_TRUE(WIFSIGNALED(status) &&
+				 WTERMSIG(status) == SIGKILL,
+				 "expected process was terminated"))
+			goto cleanup;
+
+		if (!ASSERT_OK(read_cgroup_file(cgroups[i].path,
+						"memory.events",
+						buf, sizeof(buf)),
+			       "read memory.events"))
+			goto cleanup;
+
+		if (!ASSERT_TRUE(strstr(buf, "oom_kill 1") != NULL,
+				 "oom_kill count check"))
+			goto cleanup;
+	}
+
+	/* Verify hierarchical delegation: /oom_test delegated to root */
+	ASSERT_GE(skel->bss->delegated_calls, 1, "delegated_calls");
+	ASSERT_GE(skel->bss->handled_calls, 1, "handled_calls");
+
+	/* Verify all other baseline workers survived */
+	for (i = 0; i < ARRAY_SIZE(cgroups); i++) {
+		if (cgroups[i].worker.pid > 0) {
+			pid_t w = waitpid(cgroups[i].worker.pid, &status,
+					  WNOHANG);
+
+			if (w == cgroups[i].worker.pid)
+				cgroups[i].worker.pid = -1;
+			ASSERT_EQ(w, 0, "non-target worker survived");
+		}
+	}
+
+cleanup:
+	bpf_link__destroy(root_link);
+	bpf_link__destroy(cgroup_link);
+	if (root_cg_fd >= 0)
+		close(root_cg_fd);
+	cleanup_workers();
+	cleanup_cgroup_environment();
+	test_oom__destroy(skel);
+}
diff --git a/tools/testing/selftests/bpf/progs/test_oom.c b/tools/testing/selftests/bpf/progs/test_oom.c
new file mode 100644
index 000000000000..5c61251a6114
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/test_oom.c
@@ -0,0 +1,154 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Example BPF OOM policy for selftests (not intended for production use).
+ *
+ * Exercises bpf_oom_ops attachment, hierarchical delegation (returning 0 on
+ * the subtree root and handling on root), and bpf_oom_kill_process() by
+ * terminating all tasks in the largest eligible leaf cgroup (similar to
+ * memory.oom.group semantics).
+ */
+#include "vmlinux.h"
+#include <linux/oom.h>
+#include <bpf/bpf_core_read.h>
+#include <bpf/bpf_helpers.h>
+#include <bpf/bpf_tracing.h>
+
+char _license[] SEC("license") = "GPL";
+
+#ifndef MMF_OOM_SKIP
+#define MMF_OOM_SKIP 21
+#endif
+
+int delegated_calls;
+int handled_calls;
+
+static bool mem_cgroup_has_oom_victim(struct mem_cgroup *memcg)
+{
+	struct task_struct *task;
+
+	bpf_for_each(css_task, task, &memcg->css,
+		     CSS_TASK_ITER_PROCS | CSS_TASK_ITER_WITH_DEAD) {
+		struct mm_struct *oom_mm = BPF_CORE_READ(task, signal, oom_mm);
+		unsigned long flags = 0;
+
+		if (!oom_mm)
+			continue;
+		if (BPF_CORE_READ_INTO(&flags, oom_mm, flags.__mm_flags[0]) < 0)
+			continue;
+		if (!(flags & (1UL << MMF_OOM_SKIP)))
+			return true;
+	}
+
+	return false;
+}
+
+static bool mem_cgroup_killable(struct mem_cgroup *memcg)
+{
+	struct task_struct *task;
+	bool has_task = false;
+
+	bpf_for_each(css_task, task, &memcg->css, CSS_TASK_ITER_PROCS) {
+		has_task = true;
+		if (task->signal->oom_score_adj == OOM_SCORE_ADJ_MIN)
+			return false;
+	}
+
+	return has_task;
+}
+
+/*
+ * Find the largest leaf cgroup (ignoring page cache) without exempt tasks
+ * and terminate all belonging tasks.
+ */
+SEC("struct_ops.s/handle_out_of_memory")
+int BPF_PROG(test_out_of_memory, struct oom_control *oc, struct cgroup *cgrp)
+{
+	struct task_struct *task;
+	struct mem_cgroup *root_memcg = oc->memcg;
+	struct mem_cgroup *memcg, *chosen = NULL;
+	struct cgroup_subsys_state *css_pos, *css;
+	unsigned long usage, max_usage = 0;
+	unsigned long pagecache = 0;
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
+	if (css && css->cgroup == cgrp) {
+		delegated_calls++;
+		goto exit;
+	}
+
+	bpf_rcu_read_lock();
+	bpf_for_each(css, css_pos, &root_memcg->css, BPF_CGROUP_ITER_DESCENDANTS_POST) {
+		if (css_pos->nr_descendants)
+			continue;
+
+		memcg = bpf_get_mem_cgroup(css_pos);
+		if (!memcg)
+			continue;
+
+		/*
+		 * If any task in the subtree is already exiting due to OOM,
+		 * back off and let it release memory.
+		 */
+		if (mem_cgroup_has_oom_victim(memcg)) {
+			bpf_put_mem_cgroup(memcg);
+			ret = 1;
+			break;
+		}
+
+		usage = bpf_mem_cgroup_usage(memcg);
+		pagecache = bpf_mem_cgroup_page_state(memcg, NR_FILE_PAGES);
+
+		if (usage > pagecache)
+			usage -= pagecache;
+		else
+			usage = 0;
+
+		if (usage > max_usage && mem_cgroup_killable(memcg)) {
+			max_usage = usage;
+			if (chosen)
+				bpf_put_mem_cgroup(chosen);
+			chosen = bpf_get_mem_cgroup(&memcg->css);
+		}
+
+		bpf_put_mem_cgroup(memcg);
+	}
+	bpf_rcu_read_unlock();
+
+	if (ret || !chosen)
+		goto put_chosen;
+
+	bpf_for_each(css_task, task, &chosen->css, CSS_TASK_ITER_PROCS) {
+		struct task_struct *t = bpf_task_acquire(task);
+
+		if (t) {
+			if (!bpf_oom_kill_process(oc, t, "bpf oom test")) {
+				ret = 1;
+				handled_calls++;
+			}
+			bpf_task_release(t);
+		}
+	}
+
+put_chosen:
+	if (chosen)
+		bpf_put_mem_cgroup(chosen);
+exit:
+	bpf_put_mem_cgroup(root_memcg);
+
+	return ret;
+}
+
+SEC(".struct_ops.link")
+struct bpf_oom_ops test_bpf_oom = {
+	.name = "bpf_test_policy",
+	.handle_out_of_memory = (void *)test_out_of_memory,
+};
-- 
2.98.0.rc1.299.g237ac43ce3-goog


