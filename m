Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 80301606A696
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 20:59:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EH9DuBKd
Received: by kanga.kvack.org (Postfix)
	id 3FBB06B05BD; Mon,  7 Dec 2026 15:58:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2BFF86B05BE; Mon,  7 Dec 2026 15:58:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 13A6B6B05BF; Mon,  7 Dec 2026 15:58:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id BAA7C6B05BD
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:58:52 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 365431602C3
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:58:52 +0000 (UTC)
X-FDA: 85518401304.03.BD74A2E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id 575C720011
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:58:50 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EH9DuBKd;
	spf=pass (imf03.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796677130;
	b=UWMel4gRgTfyizLv2CbPk05xXhIAwOP932Bcz7qAgnrCTU/DPo0rkP+t1QJEpyXn9f9g2v
	1d/fNCpcMy5mgNoBStMno2Z7ePbmbqTKh+1tFIvTQTBXsfPlh+dk4da8zefJRRkBC8ZrhY
	UMnsPzyp71B57CMbe5MdViNf/F8/fsk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796677130;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NZn/sht9lF3VXNTE/zcUfIgpX2oJaljsnmZEWmhusfs=;
	b=dWb9tRP6jCvWybwonNNvW9QfcuH4nlqyUkTLyvpaTC2RsAXR4i5Mvj/NVNVs/5RIEFGGS3
	Lt8HTLlx0bahAY8NJGErhx+8M7PDGfSGEOrtc7pNRro+yqIaYUuzoP/4q1iLmbA7FXUA6X
	wWETzdy6hzIuwEhrlAvx41qXo3T+irU=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EH9DuBKd;
	spf=pass (imf03.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 940BF418AD;
	Mon,  7 Dec 2026 20:58:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29E581F00A07;
	Mon,  7 Dec 2026 20:58:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677129;
	bh=NZn/sht9lF3VXNTE/zcUfIgpX2oJaljsnmZEWmhusfs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=EH9DuBKdwEAaSqH8eP5vQn7xReiLGC0juFKpLyNiHvNdBdasBXyz2q7UDFeiIyq+5
	 1721nElJhcGy8ufpFrmd72/aDqQFW9snT+Pr7dK7q7toOnMoaFo6bSgHpBMnGBjJ/5
	 LWeq7hVj4vVbgnzEYi5SPhuGPXe4f43xXtgdL+aMF6ZZgG0rgJCdiiY+Yp4urc3sNu
	 v5mn8xXrOmt4vHpiJPo/2xZY8ChubxYQi4EzVUat1TWSfs+UqIDrlLYoxK61K+gXOM
	 tPf997n5nNXcrVHC1ssxqg2y8L47a7zFI24IHvTw27UO/s/ShplJMueNAf3rcvrGLt
	 b8rba9cX7YVNg==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 07 Dec 2026 21:57:13 +0100
Subject: [PATCH RFC v2 08/21] selftests/exec: test exec with a task
 sleeping in a page fault
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-work-exec-update_lock-v2-8-74de97910ece@kernel.org>
References: <20261207-work-exec-update_lock-v2-0-74de97910ece@kernel.org>
In-Reply-To: <20261207-work-exec-update_lock-v2-0-74de97910ece@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Jann Horn <jannh@google.com>, 
 Linus Torvalds <torvalds@linux-foundation.org>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, 
 selinux@vger.kernel.org, Kees Cook <kees@kernel.org>, linux-mm@kvack.org, 
 linux-security-module@vger.kernel.org, apparmor@lists.ubuntu.com, 
 David Hildenbrand <david@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=18536; i=brauner@kernel.org;
 h=from:subject:message-id; bh=JU1opiPTPYTb86LjIPA7kl5ECeeLJikGBJU+HyhIoV8=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFx3HbMCbb0jNmBXjgjtHqAF/ZTl935XoguN6x
 TSwi81obfGJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxcdxwAKCRCOsFbVPuyx
 LWakEADnmj5+4kLOXS4hgY0ESR5cSEMyjmgNFfs27Gw4BIBtyyd8SORusH889Jc1KktQLgx9uQz
 IRpGHCscrn9tACTBW1Jtk4nx+wl0k5NlKOTEiBteVELmOL7HE0Nj5KgJcCrXmFoARE4+o3JDUQB
 Qb0zIPxMvYY+P3457uxGOCWiaDUUoP+LtLca8s9+z4deYStt6XYJdJKkkoiCA4tJKOSR7Kv8ZcG
 6G9cFsBmOojQzmpfYGiCN053zNrShRTVL+bKCrOTOWNy9v2wa19/MZPCeKJaD+R29r1kJ84cRRj
 7jQqEX5IGdpFpaO/62rSQXSSnU8PuJ+ma0nLhK5slIAVOiDOlHUmu4BBVU5/j1Kz1OZmtwsnqvN
 DCUDoMGmahwfhadC9eyw9CfYQLIDTquXwvb1Vk/U1jOH5LlPz8WpZwvuN6rvYQN1CkipS0WFmb2
 j8KgFMM1GoWtmcYq/jcQTz0+L4v0ZjGpUF4ZVEsF5Jip1b7qGXjcjkCtOgLic5yngfiJOL4PC0E
 R6KKoBc79qb/iAxDjMjN67XF+G14fAWoXG4q96TlQI/hs7pXp34uFZMZOWs11/mfAkumxqqZbpE
 4WRKMoc8HzVcVML56ezYkZiirmOI+aWRyuMSO/4MoHBBKm9d5V0ANijbZbzt+IFZslBBfadkUZ1
 Io1oSaty/TYD24Q==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 575C720011
X-Rspam-User:
X-Stat-Signature: g6ot5ndyj8zj9nyuucryrfr3838ee8xf
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796677130-366267
X-HE-Meta: U2FsdGVkX1+8x+xUdypE4qEEPhYnRjaMMoSq0Z605qg0J4PUOLUYDG+s1mvBpFRZrhQf5PjGzNTXG7Hd0wgQHQLkAo+SSl1yj2B3WThxN9dfQQULZsckKr99d9edoWrHlxk4P7wpqnR6t5sITendtUAKwWJ3v8IdEAymx3Sv49uvVhPa8A9CXooACd7U0Ahe/fBEKgg9jkNTN7hYg7PZcTRk33RzPs342Dj0K3OmmZUojsL/VB6iJ0WIXGbuWOCR66fgJQ0DKwZ8njVw1jmhEZzxOxR5nut/1+PQ50uwcjr9Q8ZnkKRglbNZWhRAVY31ijDHXt/Bk2t46/UA9B5uIK8UrMrEQImOTJ1ezFw/5/RNyO5RpOD3h9S+ix8pPS/e4ydeuTcjzgu9mA3FaVjbh5m+7hc48xUa50e011VS9G4x10PcS2pZLeReBaqoeDtPwEsfx98pfqR9XQgoINaPonFdoPRYO8jSeqYrX/1pnv0K3Gd++Z+dsvMkKv8SKBQYfArVyV1KMynXJtcFEne9gZw1UJymfVxpwDugtWyLlINPC2tSvrncoUdCPPFuzW6gyTI9yOKj3KJxg4l58Ux7dCXr63sda154XaDEWgxHn4Hu1bxlWdS9tVe/EEd+W35rlAviMFDsH6fRafovOr5xyNDCysLVVRS7PgedJuTeiHwlJX8C+he+nA1vUs5gv2M/QEuzrnqT2imNCdJvkoiIJpCS9OlbIrgJgyCsG9UAOgvJuDm7oAeRmBMp0x+MFc4rlIs/Cd3diDWHojtBI8bnAe8l4r1zpaaHC9SXM2QaqhwUmzXLMwdvMOctjAE9YxCJEAWe0qIWwAC7kA8/GL+F80gyrxXhLmkam8h0MGZzJjl6tdVu2osAmTDF5bAXeAlS9Fxig4BZU+i3Vg7lwyoAlBoCWMoVu1O39g4gHQKPgJeZUDmeewEjgwtShHETAJFKEj5zZEMWWKkxn3kqXPA
 4yHVBuNu
 MIlw5KBsERR5WkTqkFa4RJAecDmaDMXTRVpc5c/eh6AmlW4gRlbDAQ3B5XgEbFARin0rwx9+W1G5CggZiLXdUN48yn/srcJdwElxn7y9nmE4tIWrOq02KjxHhXLU8cYZN9R3r25znrXORKBdh9h5EroX2YLI5OLGiKWzsGghuuun3tDkIRnr4fZyxpdpk24jOr94k7+gAMpQGXqTjYi3vN5s4bHuMK0m3hjB5MQKosfE2XYOrwKVQopWO1T7Hmaz/A2paP6c578KHiw136U2ht4BIbprNhxzOPW5KDPNH1qiUrD36etoBmElCpQzhefiugBlSy8fS+GcFzBgAfcOdV30cwz73mOA9T1lhUo+yPBMR8w7fhfN4HqKwXH2c47Mu3FkjYc66WerG0e4ifpkP6p7mwBaT99fMhmDnCSG3lBfoGPu0IC++++i/4TtIpQEAAmXf6qKvemda5+iG85rFI4b+KiGKyO9TbN4dCPrUvwvipLCCKMi/GpPaPRSjrGyC3XPqPxhQpn1SQOJYUpv+MoP7bM3SOJdQQZ7bjFnjJkni90s+ISdbbExnzXV8hvmidouwedfT1h7p1XY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Test that a task which sleeps in a page fault while it looks at another
task doesn't block an exec of that task:

- readlink() on /proc/<pid>/ns/mnt with a buffer that faults

- kcmp() with KCMP_EPOLL_TFD and a slot that faults

- kcmp() with KCMP_EPOLL_TFD while another thread faults in epoll_wait()
  on the same epoll file

- read() on a perf event of the task with a buffer that faults

- ioctl() on a perf event of the task with an argument that faults, for
  each command that copies to or from userspace

The buffer is registered with userfaultfd so the fault only completes
after the exec had its chance.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 tools/testing/selftests/exec/.gitignore          |   1 +
 tools/testing/selftests/exec/Makefile            |   3 +
 tools/testing/selftests/exec/config              |   3 +
 tools/testing/selftests/exec/update-lock-fault.c | 547 +++++++++++++++++++++++
 4 files changed, 554 insertions(+)

diff --git a/tools/testing/selftests/exec/.gitignore b/tools/testing/selftests/exec/.gitignore
index e42ecd4c908d..4613c6853739 100644
--- a/tools/testing/selftests/exec/.gitignore
+++ b/tools/testing/selftests/exec/.gitignore
@@ -16,6 +16,7 @@ null-argv
 !load_address.c
 /recursion-depth
 /set-exec
+/update-lock-fault
 xxxxxxxx*
 pipe
 S_I*.test
diff --git a/tools/testing/selftests/exec/Makefile b/tools/testing/selftests/exec/Makefile
index 91decfa8ff2c..3756a250f959 100644
--- a/tools/testing/selftests/exec/Makefile
+++ b/tools/testing/selftests/exec/Makefile
@@ -20,6 +20,7 @@ TEST_FILES := Makefile
 TEST_GEN_PROGS += recursion-depth
 TEST_GEN_PROGS += null-argv
 TEST_GEN_PROGS += check-exec
+TEST_GEN_PROGS += update-lock-fault
 
 # binfmt_misc must not be reachable as an exec source or as a stacking layer,
 # or an 'F' entry can pin the instance that owns it. Unprivileged, no bpf.
@@ -115,6 +116,8 @@ $(OUTPUT)/binfmt_misc_selfpin: ../filesystems/utils.c
 $(OUTPUT)/binfmt_misc_interplimit: CFLAGS += $(TOOLS_INCLUDES)
 $(OUTPUT)/binfmt_misc_interplimit: ../filesystems/utils.c
 
+$(OUTPUT)/update-lock-fault: LDLIBS += -lpthread
+
 # --- binfmt_misc bpf ('B') handler test ---------------------------------
 # The struct_ops bpf objects are compiled against the running kernel's BTF.
 # CLANG/BPFTOOL/VMLINUX_BTF are set above next to the toolchain check;
diff --git a/tools/testing/selftests/exec/config b/tools/testing/selftests/exec/config
index ea359a929ae8..2b7563a23411 100644
--- a/tools/testing/selftests/exec/config
+++ b/tools/testing/selftests/exec/config
@@ -4,9 +4,12 @@ CONFIG_BINFMT_MISC=y
 CONFIG_BINFMT_MISC_BPF=y
 CONFIG_BPF_JIT=y
 CONFIG_BPF_SYSCALL=y
+CONFIG_CHECKPOINT_RESTORE=y
 CONFIG_DEBUG_INFO=y
 CONFIG_DEBUG_INFO_BTF=y
 CONFIG_DEBUG_INFO_DWARF4=y
 CONFIG_OVERLAY_FS=y
+CONFIG_PERF_EVENTS=y
 CONFIG_TMPFS=y
+CONFIG_USERFAULTFD=y
 CONFIG_USER_NS=y
diff --git a/tools/testing/selftests/exec/update-lock-fault.c b/tools/testing/selftests/exec/update-lock-fault.c
new file mode 100644
index 000000000000..d57a6703f56c
--- /dev/null
+++ b/tools/testing/selftests/exec/update-lock-fault.c
@@ -0,0 +1,547 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Test that a task which sleeps in a page fault while it looks at another
+ * task doesn't hold a lock that an exec in that task needs: the
+ * exec_update_lock of the task or the mutex of its perf context. Otherwise
+ * the exec hangs until the fault is resolved.
+ *
+ * The buffer handed to the kernel is registered with userfaultfd so the
+ * fault only completes once the test says so.
+ */
+#define _GNU_SOURCE
+#include <errno.h>
+#include <fcntl.h>
+#include <poll.h>
+#include <pthread.h>
+#include <sched.h>
+#include <signal.h>
+#include <stdbool.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/epoll.h>
+#include <sys/ioctl.h>
+#include <sys/mman.h>
+#include <sys/syscall.h>
+#include <sys/wait.h>
+#include <unistd.h>
+#include <linux/kcmp.h>
+#include <linux/perf_event.h>
+#include <linux/userfaultfd.h>
+
+#include "kselftest_harness.h"
+
+/* Makes the exec'd image exit right away. */
+#define EXECED_ARG	"execed"
+
+/* How long the exec'd image gets to exit before the exec counts as stuck. */
+#define EXEC_TIMEOUT_MS	5000
+
+/* A page that faults until fault_resolve() is called. */
+struct fault {
+	int uffd;
+	void *buf;
+	size_t size;
+};
+
+static bool fault_setup(struct __test_metadata *_metadata, struct fault *fault)
+{
+	struct uffdio_api api = { .api = UFFD_API };
+	struct uffdio_register reg = {};
+
+	/*
+	 * Faults from kernel mode need CAP_SYS_PTRACE or
+	 * vm.unprivileged_userfaultfd=1. poll() only works on a nonblocking
+	 * userfaultfd.
+	 */
+	fault->uffd = syscall(SYS_userfaultfd, O_CLOEXEC | O_NONBLOCK);
+	if (fault->uffd < 0)
+		SKIP(return false, "userfaultfd: %s", strerror(errno));
+	ASSERT_EQ(ioctl(fault->uffd, UFFDIO_API, &api), 0);
+
+	fault->size = sysconf(_SC_PAGESIZE);
+	fault->buf = mmap(NULL, fault->size, PROT_READ | PROT_WRITE,
+			  MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
+	ASSERT_NE(fault->buf, MAP_FAILED);
+	reg.range.start = (unsigned long)fault->buf;
+	reg.range.len = fault->size;
+	reg.mode = UFFDIO_REGISTER_MODE_MISSING;
+	ASSERT_EQ(ioctl(fault->uffd, UFFDIO_REGISTER, &reg), 0);
+	return true;
+}
+
+/* Someone sleeps in a fault on the page now. */
+static void fault_read(struct __test_metadata *_metadata, struct fault *fault)
+{
+	struct uffd_msg msg;
+
+	ASSERT_EQ(read(fault->uffd, &msg, sizeof(msg)), (ssize_t)sizeof(msg));
+	ASSERT_EQ(msg.event, UFFD_EVENT_PAGEFAULT);
+}
+
+static void fault_resolve(struct __test_metadata *_metadata,
+			  struct fault *fault)
+{
+	struct uffdio_zeropage zeropage = {};
+
+	zeropage.range.start = (unsigned long)fault->buf;
+	zeropage.range.len = fault->size;
+	ASSERT_EQ(ioctl(fault->uffd, UFFDIO_ZEROPAGE, &zeropage), 0);
+}
+
+static void fault_cleanup(struct __test_metadata *_metadata,
+			  struct fault *fault)
+{
+	EXPECT_EQ(munmap(fault->buf, fault->size), 0);
+	EXPECT_EQ(close(fault->uffd), 0);
+}
+
+/* A child that execs when it is told to. */
+struct child {
+	pid_t pid;
+	int pidfd;
+	int exec_fd;
+};
+
+static void child_start(struct __test_metadata *_metadata, struct child *child)
+{
+	int exec_pipe[2];
+	char c;
+
+	ASSERT_EQ(pipe2(exec_pipe, O_CLOEXEC), 0);
+	child->pid = fork();
+	ASSERT_GE(child->pid, 0);
+	if (child->pid == 0) {
+		close(exec_pipe[1]);
+		if (read(exec_pipe[0], &c, 1) == 1)
+			execl("/proc/self/exe", "update-lock-fault", EXECED_ARG,
+			      (char *)NULL);
+		_exit(EXIT_FAILURE);
+	}
+	ASSERT_EQ(close(exec_pipe[0]), 0);
+	child->exec_fd = exec_pipe[1];
+	child->pidfd = syscall(SYS_pidfd_open, child->pid, 0);
+	ASSERT_GE(child->pidfd, 0);
+}
+
+/* Whether the exec'd image ran and exited in time. */
+static bool child_exec(struct __test_metadata *_metadata, struct child *child)
+{
+	struct pollfd pfd = { .fd = child->pidfd, .events = POLLIN };
+	int ret;
+
+	ASSERT_EQ(write(child->exec_fd, "", 1), 1);
+	ret = poll(&pfd, 1, EXEC_TIMEOUT_MS);
+	ASSERT_GE(ret, 0);
+	return ret > 0;
+}
+
+static void child_reap(struct __test_metadata *_metadata, struct child *child,
+		       bool kill_it)
+{
+	int status;
+
+	if (kill_it)
+		ASSERT_EQ(kill(child->pid, SIGKILL), 0);
+	ASSERT_EQ(waitpid(child->pid, &status, 0), child->pid);
+	if (!kill_it) {
+		ASSERT_TRUE(WIFEXITED(status));
+		ASSERT_EQ(WEXITSTATUS(status), EXIT_SUCCESS);
+	}
+	EXPECT_EQ(close(child->pidfd), 0);
+	EXPECT_EQ(close(child->exec_fd), 0);
+}
+
+/* A thread that makes one system call. */
+struct caller {
+	long (*fn)(struct caller *caller);
+	pid_t pid;
+	void *buf;
+	unsigned long cmd;
+	int epfd;
+	int tfd;
+	pthread_t thread;
+	int pipe[2];
+	pid_t tid;
+	long ret;
+	int err;
+	bool skip;
+};
+
+/* The kernel copies the name of the namespace to the buffer. */
+static long do_ns_readlink(struct caller *caller)
+{
+	char path[64];
+
+	snprintf(path, sizeof(path), "/proc/%d/ns/mnt", caller->pid);
+	return readlink(path, caller->buf, 64);
+}
+
+/* The kernel copies a struct kcmp_epoll_slot from the buffer. */
+static long do_kcmp_epoll_tfd(struct caller *caller)
+{
+	return syscall(SYS_kcmp, getpid(), caller->pid, KCMP_EPOLL_TFD, 0,
+		       caller->buf);
+}
+
+/* The kernel copies an event to the buffer with the epoll mutex held. */
+static long do_epoll_wait(struct caller *caller)
+{
+	return epoll_wait(caller->epfd, caller->buf, 1, -1);
+}
+
+/* The kernel takes the epoll mutex to look up the target file. */
+static long do_kcmp_epoll_mutex(struct caller *caller)
+{
+	struct kcmp_epoll_slot slot = {
+		.efd = caller->epfd,
+		.tfd = caller->tfd,
+	};
+
+	return syscall(SYS_kcmp, getpid(), caller->pid, KCMP_EPOLL_TFD,
+		       caller->tfd, &slot);
+}
+
+static int tracepoint_id(void)
+{
+	static const char * const paths[] = {
+		"/sys/kernel/tracing/events/sched/sched_switch/id",
+		"/sys/kernel/debug/tracing/events/sched/sched_switch/id",
+	};
+	char buf[16];
+	ssize_t len;
+	size_t i;
+	int fd;
+
+	for (i = 0; i < ARRAY_SIZE(paths); i++) {
+		fd = open(paths[i], O_RDONLY | O_CLOEXEC);
+		if (fd < 0)
+			continue;
+		len = read(fd, buf, sizeof(buf) - 1);
+		close(fd);
+		if (len <= 0)
+			break;
+		buf[len] = '\0';
+		return atoi(buf);
+	}
+	return -1;
+}
+
+/*
+ * read() or an ioctl() on a perf event that counts for the other task. The
+ * kernel copies to or from the buffer.
+ */
+static long do_perf(struct caller *caller)
+{
+	struct perf_event_attr attr = {
+		.type		= PERF_TYPE_SOFTWARE,
+		.size		= sizeof(attr),
+		.config		= PERF_COUNT_SW_TASK_CLOCK,
+		.exclude_kernel	= 1,
+	};
+	int fd, err, id;
+	long ret;
+
+	/* Only a tracepoint can be asked for its bpf programs. */
+	if (caller->cmd == PERF_EVENT_IOC_QUERY_BPF) {
+		id = tracepoint_id();
+		if (id < 0) {
+			caller->skip = true;
+			return -1;
+		}
+		attr.type = PERF_TYPE_TRACEPOINT;
+		attr.config = id;
+		attr.exclude_kernel = 0;
+	}
+
+	fd = syscall(SYS_perf_event_open, &attr, caller->pid, -1, -1,
+		     PERF_FLAG_FD_CLOEXEC);
+	if (fd < 0) {
+		caller->skip = true;
+		return -1;
+	}
+
+	if (caller->cmd)
+		ret = ioctl(fd, caller->cmd, caller->buf);
+	else
+		ret = read(fd, caller->buf, sizeof(__u64));
+	err = errno;
+	close(fd);
+	/* The bpf programs can only be queried with CAP_PERFMON. */
+	if (caller->cmd == PERF_EVENT_IOC_QUERY_BPF && ret < 0 &&
+	    (err == EPERM || err == EACCES))
+		caller->skip = true;
+	errno = err;
+	return ret;
+}
+
+static void *caller_thread(void *arg)
+{
+	struct caller *caller = arg;
+
+	caller->tid = syscall(SYS_gettid);
+	if (write(caller->pipe[1], "", 1) != 1)
+		return NULL;
+	caller->ret = caller->fn(caller);
+	caller->err = caller->ret < 0 ? errno : 0;
+	if (write(caller->pipe[1], "", 1) != 1)
+		caller->err = EIO;
+	return NULL;
+}
+
+/* The pipe is readable again once the system call is back. */
+static void caller_start(struct __test_metadata *_metadata,
+			 struct caller *caller)
+{
+	char c;
+
+	ASSERT_EQ(pipe2(caller->pipe, O_CLOEXEC), 0);
+	ASSERT_EQ(pthread_create(&caller->thread, NULL, caller_thread, caller),
+		  0);
+	ASSERT_EQ(read(caller->pipe[0], &c, 1), 1);
+}
+
+static void caller_join(struct __test_metadata *_metadata,
+			struct caller *caller)
+{
+	ASSERT_EQ(pthread_join(caller->thread, NULL), 0);
+	EXPECT_EQ(close(caller->pipe[0]), 0);
+	EXPECT_EQ(close(caller->pipe[1]), 0);
+}
+
+/*
+ * Whether a thread of this process sleeps in system call @nr.
+ * /proc/<pid>/syscall only has the number for a task that isn't running.
+ * Returns -1 if that file can't be read.
+ */
+static int thread_sleeps_in(pid_t tid, long nr)
+{
+	char path[64], buf[64];
+	ssize_t len;
+	int fd;
+
+	snprintf(path, sizeof(path), "/proc/self/task/%d/syscall", tid);
+	fd = open(path, O_RDONLY | O_CLOEXEC);
+	if (fd < 0)
+		return -1;
+	len = read(fd, buf, sizeof(buf) - 1);
+	close(fd);
+	if (len <= 0)
+		return -1;
+	buf[len] = '\0';
+	/* "running" if it doesn't sleep, -1 if it sleeps outside of a syscall */
+	return strtol(buf, NULL, 10) == nr;
+}
+
+/*
+ * Wait until the thread sleeps in system call @nr. Returns 1 if it does, 0
+ * if the call is back already and -1 if there's no way to tell.
+ */
+static int caller_wait_sleeping(struct __test_metadata *_metadata,
+				struct caller *caller, long nr)
+{
+	struct pollfd pfd = { .fd = caller->pipe[0], .events = POLLIN };
+	int ret;
+
+	for (;;) {
+		ret = poll(&pfd, 1, 0);
+		ASSERT_GE(ret, 0);
+		if (ret > 0)
+			return 0;
+		ret = thread_sleeps_in(caller->tid, nr);
+		if (ret)
+			return ret;
+		sched_yield();
+	}
+}
+
+static bool not_supported(const struct caller *caller)
+{
+	return caller->skip || caller->err == ENOSYS ||
+	       caller->err == EOPNOTSUPP;
+}
+
+static void exec_with_reader_in_fault(struct __test_metadata *_metadata,
+				      long (*fn)(struct caller *caller),
+				      unsigned long cmd)
+{
+	struct caller reader = { .fn = fn, .cmd = cmd };
+	struct pollfd pfds[2];
+	struct fault fault;
+	struct child child;
+	bool exec_done;
+
+	if (!fault_setup(_metadata, &fault))
+		return;
+	child_start(_metadata, &child);
+
+	reader.pid = child.pid;
+	reader.buf = fault.buf;
+	caller_start(_metadata, &reader);
+
+	pfds[0].fd = fault.uffd;
+	pfds[0].events = POLLIN;
+	pfds[1].fd = reader.pipe[0];
+	pfds[1].events = POLLIN;
+	ASSERT_GT(poll(pfds, 2, -1), 0);
+	if (!(pfds[0].revents & POLLIN)) {
+		/* The reader came back without touching the buffer. */
+		caller_join(_metadata, &reader);
+		child_reap(_metadata, &child, true);
+		if (not_supported(&reader))
+			SKIP(return, "not supported: %s", strerror(reader.err));
+		ASSERT_TRUE(false) {
+			TH_LOG("reader returned %ld without a fault: %s",
+			       reader.ret, strerror(reader.err));
+		}
+	}
+	fault_read(_metadata, &fault);
+
+	/* The reader sleeps in the fault now. The exec must not wait for it. */
+	exec_done = child_exec(_metadata, &child);
+
+	/* Let the reader finish and with it an exec that waits for it. */
+	fault_resolve(_metadata, &fault);
+	caller_join(_metadata, &reader);
+	if (fn == do_ns_readlink)
+		EXPECT_GT(reader.ret, 0);
+	child_reap(_metadata, &child, false);
+
+	EXPECT_TRUE(exec_done) {
+		TH_LOG("exec waited for a task sleeping in a page fault");
+	}
+
+	fault_cleanup(_metadata, &fault);
+}
+
+/* readlink() on /proc/<pid>/ns/<name> */
+TEST(ns_readlink)
+{
+	exec_with_reader_in_fault(_metadata, do_ns_readlink, 0);
+}
+
+/* kcmp(KCMP_EPOLL_TFD) */
+TEST(kcmp_epoll_tfd)
+{
+	exec_with_reader_in_fault(_metadata, do_kcmp_epoll_tfd, 0);
+}
+
+/*
+ * kcmp(KCMP_EPOLL_TFD) with the mutex of the epoll file held by a thread
+ * that sleeps in a page fault in epoll_wait().
+ */
+TEST(kcmp_epoll_mutex)
+{
+	struct epoll_event ev = { .events = EPOLLIN };
+	struct caller waiter = { .fn = do_epoll_wait };
+	struct caller comparer = { .fn = do_kcmp_epoll_mutex };
+	struct pollfd pfd = { .events = POLLIN };
+	int epfd, ready[2], sleeping;
+	struct fault fault;
+	struct child child;
+	bool exec_done;
+
+	if (!fault_setup(_metadata, &fault))
+		return;
+
+	/* An epoll file with an event that is ready right away. */
+	epfd = epoll_create1(EPOLL_CLOEXEC);
+	if (epfd < 0 && errno == ENOSYS)
+		SKIP(return, "epoll: %s", strerror(errno));
+	ASSERT_GE(epfd, 0);
+	ASSERT_EQ(pipe2(ready, O_CLOEXEC), 0);
+	ASSERT_EQ(write(ready[1], "", 1), 1);
+	ASSERT_EQ(epoll_ctl(epfd, EPOLL_CTL_ADD, ready[0], &ev), 0);
+
+	/* The child inherits the epoll file. kcmp() looks it up there. */
+	child_start(_metadata, &child);
+
+	waiter.epfd = epfd;
+	waiter.buf = fault.buf;
+	caller_start(_metadata, &waiter);
+	pfd.fd = fault.uffd;
+	ASSERT_EQ(poll(&pfd, 1, -1), 1);
+	fault_read(_metadata, &fault);
+
+	/* epoll_wait() sleeps in the fault now. kcmp() waits for the mutex. */
+	comparer.pid = child.pid;
+	comparer.epfd = epfd;
+	comparer.tfd = ready[0];
+	caller_start(_metadata, &comparer);
+	sleeping = caller_wait_sleeping(_metadata, &comparer, SYS_kcmp);
+	if (sleeping < 0 || (!sleeping && comparer.err)) {
+		/* It can't be watched or it failed before it got anywhere. */
+		fault_resolve(_metadata, &fault);
+		caller_join(_metadata, &waiter);
+		caller_join(_metadata, &comparer);
+		child_reap(_metadata, &child, true);
+		if (sleeping < 0)
+			SKIP(return, "can't read /proc/<pid>/syscall");
+		if (not_supported(&comparer))
+			SKIP(return, "not supported: %s", strerror(comparer.err));
+		ASSERT_EQ(comparer.err, 0) {
+			TH_LOG("kcmp() failed: %s", strerror(comparer.err));
+		}
+	}
+
+	/* The exec must not wait for either of them. */
+	exec_done = child_exec(_metadata, &child);
+
+	/* Let epoll_wait() finish and with it kcmp() and the exec. */
+	fault_resolve(_metadata, &fault);
+	caller_join(_metadata, &waiter);
+	caller_join(_metadata, &comparer);
+	EXPECT_EQ(waiter.ret, 1);
+	child_reap(_metadata, &child, false);
+
+	EXPECT_TRUE(exec_done) {
+		TH_LOG("exec waited for a task sleeping on the epoll mutex");
+	}
+
+	EXPECT_EQ(close(ready[0]), 0);
+	EXPECT_EQ(close(ready[1]), 0);
+	EXPECT_EQ(close(epfd), 0);
+	fault_cleanup(_metadata, &fault);
+}
+
+/* read() on a perf event */
+TEST(perf_read)
+{
+	exec_with_reader_in_fault(_metadata, do_perf, 0);
+}
+
+/* The ioctls of a perf event that copy to or from userspace. */
+TEST(perf_ioctl_id)
+{
+	exec_with_reader_in_fault(_metadata, do_perf, PERF_EVENT_IOC_ID);
+}
+
+TEST(perf_ioctl_period)
+{
+	exec_with_reader_in_fault(_metadata, do_perf, PERF_EVENT_IOC_PERIOD);
+}
+
+TEST(perf_ioctl_set_filter)
+{
+	exec_with_reader_in_fault(_metadata, do_perf,
+				  PERF_EVENT_IOC_SET_FILTER);
+}
+
+TEST(perf_ioctl_modify_attributes)
+{
+	exec_with_reader_in_fault(_metadata, do_perf,
+				  PERF_EVENT_IOC_MODIFY_ATTRIBUTES);
+}
+
+/* Needs CAP_PERFMON and tracefs. */
+TEST(perf_ioctl_query_bpf)
+{
+	exec_with_reader_in_fault(_metadata, do_perf, PERF_EVENT_IOC_QUERY_BPF);
+}
+
+int main(int argc, char **argv)
+{
+	if (argc == 2 && !strcmp(argv[1], EXECED_ARG))
+		return EXIT_SUCCESS;
+	return test_harness_run(argc, argv);
+}

-- 
2.53.0


