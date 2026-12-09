Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BFA19606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 18:34:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WNagYiMO
Received: by kanga.kvack.org (Postfix)
	id 44E6F6B05C2; Wed,  9 Dec 2026 13:33:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3FF5F6B05C3; Wed,  9 Dec 2026 13:33:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 251B86B05C4; Wed,  9 Dec 2026 13:33:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id EC2F56B05C2
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 13:33:14 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 77DB31C3CFC
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:33:09 +0000 (UTC)
X-FDA: 85525291698.19.6E81B83
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	by imf16.hostedemail.com (Postfix) with ESMTP id B32CF180003
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:33:07 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=WNagYiMO;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf16.hostedemail.com: domain of 34p4ZawcKCOUINHYKVUNVVNSL.JVTSPUbe-TTRcHJR.VYN@flex--bgardon.bounces.google.com designates 209.85.210.69 as permitted sender) smtp.mailfrom=34p4ZawcKCOUINHYKVUNVVNSL.JVTSPUbe-TTRcHJR.VYN@flex--bgardon.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796841187;
	b=3A6gqwu2vkP6bhI0WAsIHi79O/dn1Szf2VcWxM7PDL11UyGKqvk/EEjhlUl4oc/k3wvGz5
	wMwDexXpiMeR/+E39jlatfgRZ5YaC+5ZWTY5riK5Tl8rnRi5H0VvQ3cCrfgM4pLSvhXn4P
	xS1GWza0sc6tNmsUvbOTxJHaPAkJlcI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796841187;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qj0sjPxyPZ8uPryvM/Du6L0Uxg1KdQszSsK5PqNutNE=;
	b=pusFMFxYeJfzKtbWkYvr06NC75AqTsj1WWMpf1kJoCp3P11edstn+CVvubD7OtbZfvjoJc
	zrrvtcRVtSymrY/I8qNjdVW5bnGIVeuULEX5tzYgG5lPiJahzq7ifYkiC7H8o2UNqqblfT
	2dKtwwUwDyUYRCU91K+cC45GnZclbzY=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=WNagYiMO;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf16.hostedemail.com: domain of 34p4ZawcKCOUINHYKVUNVVNSL.JVTSPUbe-TTRcHJR.VYN@flex--bgardon.bounces.google.com designates 209.85.210.69 as permitted sender) smtp.mailfrom=34p4ZawcKCOUINHYKVUNVVNSL.JVTSPUbe-TTRcHJR.VYN@flex--bgardon.bounces.google.com
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-8643c5315b3so1945390a34.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 10:33:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796841187; x=1797445987; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qj0sjPxyPZ8uPryvM/Du6L0Uxg1KdQszSsK5PqNutNE=;
        b=WNagYiMO7xQKSHTiwy4nescKuQAEhbTqdGm80i+/O/CSzPshJBFSrxgZG89sdsW4HO
         n6BBBizHlJQvFsEP/j8eaA9STh9xu4Xb+dyC3tJDDt2yYPH3NicFu23PBi/EqwVjGgXP
         9P0M7NR9xhB08e7ndmQvc3PRTINANXxo4GTXmDVR/DKaEPngXV+yUwQMiFR0jpruPXb9
         swOr3UmNqa6f7WKdqJSJQv2gszipBdwXLIcD6/vAF5fmw9SI05dp9jRRZBwbRV9NVvWR
         7rSGD+vU/F2Ja66cfiUyQWCwWn8Vghzl65yBhzKfErLbrJNAKf6YSMvmv9H1nPGsHX4a
         uLrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841187; x=1797445987;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qj0sjPxyPZ8uPryvM/Du6L0Uxg1KdQszSsK5PqNutNE=;
        b=IJKxIrRU6M2PljNrrfV5DWMk/JSswpf6k5D4l1a0spTLGTn/3I73Ja4qWwPyWkzXpu
         X2csvSFupMEa6bFPcd8W6OWk7j/72pdkpTA55H5FpwgpAMTiwmcJI5uHir2AevfE5PMB
         PlbfXC4DEWOrORLDeXkwy+HR3uFmjQuT2QF1NJYxV6hOsSU3i7QAzaxbgqCqDa0aah8Y
         gvwdykaQ5HGmr76woMz2Zsf/4bZykfkQ9Hb/BdmJPpPb+OOfoiov73sCx9S5KtmjPM4E
         aB+WEfWJGa3Qt1xnlnhfHssGrhU9VlK6NqthmICUUZLcFKncjDyeM89TvYDEfBrIrYQD
         cOIg==
X-Forwarded-Encrypted: i=1; AL+hErFhUNYVRzEPRfka42yH22RwonnNoAbOHKbN1Zdut2I3tK3snIE6768xEeYnMTTQvyB7cNH3FSjjYw==@kvack.org
X-Gm-Message-State: APuU4Z9xl0LkeWHqBiqKwsIvU1+e/oxQCLYzKbvrOZrAC8e3Vo0RpodZ
	2uzXzfU0eSlWgbmqV9HxWqdlq8KRhgSjS0DzkaqMStjkzb/nOKGZDKdUqgM1pGiYQJHUxL19Iom
	jUEFpUfNl+w==
X-Received: from ila3-n1.prod.google.com ([2002:a05:6e02:5203:10b0:527:6c83:1a6d])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:1a1b:b0:532:4867:8916
 with SMTP id 5614622812f47-57f93b48d71mr2990669b6e.4.1796841186597; Wed, 09
 Dec 2026 10:33:06 -0800 (PST)
Date: Wed,  9 Dec 2026 10:32:25 -0800
In-Reply-To: <20261209183232.2129429-1-bgardon@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261209183232.2129429-1-bgardon@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209183232.2129429-7-bgardon@google.com>
Subject: [PATCH bpf-next v5 06/13] selftests/bpf: Add BPF OOM struct ops test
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
	Yafang Shao <laoar.shao@gmail.com>, Lian Wang <lianux.mm@gmail.com>, benbwgardon@gmail.com, 
	bpf@vger.kernel.org, linux-mm@kvack.org, cgroups@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ben Gardon <bgardon@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: r3iyi1ruxmokrz5xs8kxniuee9homfa8
X-Rspamd-Queue-Id: B32CF180003
X-HE-Tag: 1796841187-873287
X-HE-Meta: U2FsdGVkX1/edYA2v+sSsqan7Gzu4YdcJ2VnaOaO2cODYS2WFMz+mR1O7l+N3LQ6Lg04ro0HdmQqOIdZ08CG9QJlmJ64iVKYsgZnzq7Qbh0iD9NTi/baLzgDy9EVDooi4XgDkI2z8mJkkpmN5K7bf+zLEqLCPiIAYzKzxVqYb4o3Yb4IJLu5yW+Z3fOu06smiDj0DBra6Qj6dm2njYav4+vcZrr9X18JkltAFo8nUDhF0kh7MJa47mRwRk+Xb5wzxKbg01kPDbhkh6yBCzoX1HLJr6wXFqFEe2Fvj5QKlMUWL3se+hbgNLpxKyNFaQnAF/Ezu/iipe/6ilmjenT1HS654qaRCA9fEZlJmfdX+ZqhRbeGWmc60JbuKkr/4aRe5U5blAusNLcAM/hcOFx9XIR1ewcx9Tg7+YxVv3sm9T+ZD+/ckto4eJfpx00/YQej1UROv6ycRsd4M5JcJ/ngBNvcp1SntrZ5dzVFRZ3YHNsnC1CWzDpIX0/gI18ps8uMFNOgns7aKfu8lTCUHKnJoQzpubLvs5l/OLqtkBaWMA5gRyuywTlBz255qnyWLU66lsSBf9TORdOIkrI/ZkRi013UQywdXKncLWdMXRA+CFPNbKeVIKsV0B7ETSrRoVfGhZBSshVl6hpQQO9DpTRiZ0dt43iHfnf3WgfLwtoKZXYGHCVl3DdWG52j6T2M5SxNqYfitCK8i8ie1ARd1oSy58W9ckYtRHGVqv2IeF4aWlzZgzS93+by357ekRBi4b85XLBl18w56xRSHNZzfjCzKk+Oes7/0uA5TL0i6YqBWUI8t+WhzW8/TKwNVqc83TYmJOo+Uxu5QYS038FXrjoGe7FiGAVBNz18o4TzlKRnZXXkopavHuzur6VSKQ+7yNwVB4ZhrPTwB4+XPLPmDwCUtOQzbH/eeddEgAbYNbtcu1bt5p3vRyGdSZyFbKS2gGE1/4QsLy3swf0fyNSHsj2
 UjlLddSc
 FhL7eOckPYFXpwGAYlEhnZWwuIsvJHKz7avoQ1hsQZkLMG5lq06xpSf8OXWy5cgop55+dlc6dydXDjCgiXMN6LMcgLMwabDtAu3As7xMkdrQQ/bA9f0v9F6yQNKKIkot95d5Hj1BFmhMUwfP+jbog6fMx8ALjluVOqXd/t7LkIezRCOOikQAjXjWnBr/rRoqM4kcLmI5WNa9emEd4A5An3CBV/LnvW+A19j9bdEiOAfhHwOerE0SZ7hws+iMUJhIzluRDcjw4E4hTw3bB5CAbbL5ad0gNpGkIbZi6r5xFw2/eR58TL6mHZMIScNqc6MKIk5bFtL9r9mU89L2iCTWzRL3iH2tUM5FofOc5nnhuquuoLprCxgx4CoVLxB3TTiNrkHM6cEVFHP18vbSFkA5Is6xbyAH3xAYa0iPZE5MMPbfZu6fKFtCxSVf16i93fbHPnH1KQato463V7d1AEh8JBagZP0nqeeSFD7Avz//CDQ0MnKIQV32yo4+9y1eLQes2QXQAdkQtUgpCIfZAOyonXU+yM8SJPfkoWoFlBoccgCQv1tRTF5Ycm3mS33kvOussnG5Ux3azVoaEgKcErl2V48vfUYvYS97VlvjClWpKFo5RHzTENEFyWMiPFCHW9uYvVcw2DR8tNfTuOflgC8wOtV4qizLsugHkcH3gGD7/ixRd2x0bTbbYIipYEJazS8OG/Xh7tRh7gOf4rjAQ3HtHmpIvIQU8Ak6//0y2jt7h510hDmnngf/8NltxTvipMgNtZebYLUSQ2MuBM0FMsyyYp7VJLbDxhEdnsOBCPk7bfdgD8gRMAyijiQuKBa8ojMtktwjZ9PJZVneplcxuRBFzez2lVAWyuh3mz/9dzzi7zqCDgrfMc0Frz1B3gNlUrz8YRoC7Dsm3iSQc86degJmr23jDqJz3GuFXy2l0/p9pS5LyzbA=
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
 .../selftests/bpf/prog_tests/memory_holder.h  | 158 +++++++++++++
 .../selftests/bpf/prog_tests/test_oom.c       | 222 ++++++++++++++++++
 tools/testing/selftests/bpf/progs/test_oom.c  | 132 +++++++++++
 3 files changed, 512 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/memory_holder.h
 create mode 100644 tools/testing/selftests/bpf/prog_tests/test_oom.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oom.c

diff --git a/tools/testing/selftests/bpf/prog_tests/memory_holder.h b/tools/testing/selftests/bpf/prog_tests/memory_holder.h
new file mode 100644
index 000000000000..34b408da3958
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/memory_holder.h
@@ -0,0 +1,158 @@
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
+	int ret = 0;
+	pid_t pid;
+	char c;
+
+	memory_holder_init(w);
+
+	if (pipe(start_pipe) < 0)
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
+	close(start_pipe[1]);
+	close(done_pipe[0]);
+
+	{
+		char buf[8];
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
+	return write(w->start_fd, "g", 1) == 1 ? 0 : -EIO;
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
index 000000000000..6b44ba4a234d
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/test_oom.c
@@ -0,0 +1,222 @@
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
+#include "test_oom.skel.h"
+
+#define OOM_SCORE_ADJ_MIN	(-1000)
+#define OOM_SCORE_ADJ_MAX	1000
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
+	 * the OOM) to exercise hierarchical delegation.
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
+						root_cg_fd, &opts);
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
+		if (!ASSERT_OK_PTR(strstr(buf, "oom_kill 1"),
+				   "oom_kill count check"))
+			goto cleanup;
+	}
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
index 000000000000..a752d332f8b7
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/test_oom.c
@@ -0,0 +1,132 @@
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
+#include <bpf/bpf_core_read.h>
+#include <bpf/bpf_helpers.h>
+#include <bpf/bpf_tracing.h>
+
+char _license[] SEC("license") = "GPL";
+
+#define OOM_SCORE_ADJ_MIN	(-1000)
+
+static bool mem_cgroup_has_oom_victim(struct mem_cgroup *memcg)
+{
+	struct task_struct *task;
+
+	bpf_for_each(css_task, task, &memcg->css, CSS_TASK_ITER_PROCS)
+		if (BPF_CORE_READ(task, signal, oom_mm))
+			return true;
+
+	return false;
+}
+
+static bool mem_cgroup_killable(struct mem_cgroup *memcg)
+{
+	struct task_struct *task;
+
+	bpf_for_each(css_task, task, &memcg->css, CSS_TASK_ITER_PROCS)
+		if (task->signal->oom_score_adj == OOM_SCORE_ADJ_MIN)
+			return false;
+
+	return true;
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
+	if (css && css->cgroup == cgrp)
+		goto exit;
+
+	bpf_rcu_read_lock();
+	bpf_for_each(css, css_pos, &root_memcg->css, BPF_CGROUP_ITER_DESCENDANTS_POST) {
+		if (css_pos->cgroup->nr_descendants + css_pos->cgroup->nr_dying_descendants)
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
+			if (!bpf_oom_kill_process(oc, t, "bpf oom test"))
+				ret = 1;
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
2.56.1.987.g2ec0ab4260-goog


