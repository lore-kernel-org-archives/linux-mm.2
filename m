Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 83F4B606ABA6
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 14:53:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X9veBeAf
Received: by kanga.kvack.org (Postfix)
	id EE7E86B05C2; Wed,  9 Dec 2026 09:53:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E714D6B05C3; Wed,  9 Dec 2026 09:53:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CEA886B05C4; Wed,  9 Dec 2026 09:53:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 9F2066B05C2
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:53:24 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 275541A041D
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:53:24 +0000 (UTC)
X-FDA: 85524737928.25.3FF547F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf10.hostedemail.com (Postfix) with ESMTP id 545B5C0017
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:53:22 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=X9veBeAf;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796828002;
	b=iOD4KK7J0oqOOU4ia9MP9EvumLpzulIAW7Vvk5cPhxKuc9uJThfwH+k4xv5LKBHQ2f2YE3
	3FpauKEWyVIlO6TMyhJAPn6aua0hpcVXR5cSiI7WIEp1AulephTnIwxDOGSVtxGKSlg0lQ
	I2km3VL+A+TaGLEY+VmFQCKWvhaalq8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796828002;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=X5McmjB3WvDjZcTWwOcErVQ6AkvsIRlEDGVY2xHmlUo=;
	b=Cy1dhXBZQ5l60wBAcRdCJnTvzM4RZKXgL/zHZoqOvc5zB2/A/Mnymi8d6romUd6EquHZbE
	PQ2f5h6KkOPkbbOcB4saB30D2syUzenQXj0VThvyqZ2gDuMOO1zj5/UsyNiV9FYi+paodn
	Gb3c6dxSOcGJ6a+knJf7UB2OBfdoPgg=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=X9veBeAf;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D2E8A624EE;
	Wed,  9 Dec 2026 14:53:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5A111F00A17;
	Wed,  9 Dec 2026 14:53:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796828001;
	bh=X5McmjB3WvDjZcTWwOcErVQ6AkvsIRlEDGVY2xHmlUo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=X9veBeAflObbIdn1QfqGZL/0NYJBqCcoHQKkcG4jaMcOjxH+d/09nHCeDZOAvp7xG
	 M1LgtP+1FTwuAvo7v0UQyBPI4FbVwp/QNOqxqQLhW+z4HfhehCsp+ZzaCX7JTPyk6j
	 5YmrXNRnMu10LbPVwG+KNIZlaJczePlF3TONfqicvpnlMh4CtmZREh5ysydztI9Sru
	 Tgbos4/SfIUNYorP/jkhR82wUkl/1SUnYHfecLg7Z5eUpF+tJXMKOiZvXdx447XmNK
	 ymIYwUNU3CinpYKsDFmxbylQoqU+m3cwDNvnfvYcbVlH7Fln2r9uiIveOvmq7782Xl
	 8oFnmJVB9XvNw==
From: Christian Brauner <brauner@kernel.org>
Date: Wed, 09 Dec 2026 15:51:51 +0100
Subject: [PATCH RFC v3 08/26] selftests/exec: test exec with a task
 sleeping in a page fault
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-work-exec-update_lock-v3-8-c581732d7247@kernel.org>
References: <20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org>
In-Reply-To: <20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=18707; i=brauner@kernel.org;
 h=from:subject:message-id; bh=4GtIWq2doraTXiYIjXOHxUfQQdl/uSTgtJuLa9TID5Q=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGWsf503nZ3I+PaD3uHS2+H1wvdBFfVhk4w8qd
 lyAdKaW28WJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxlrHwAKCRCOsFbVPuyx
 LUW8D/wKb/m9fJNgr4ckZAwrhwBfrzGu8QFUzdQNfxMyo1QXZ3jdLTLeU+6jBLlp0vxTqQy4KAQ
 fPmTCblJ5BRIjrMfVICNb1dOP4in1HC6soxSZKikko2hOBCrCPuPUsGPDy/kCqAnI4WeZmMLnLM
 h5fGY91sUpmVUHdhL+4wp0v0ICiIVwFJHOypjtJMZa3WbOVPTPb78mUq1MeExfD8ZyhXLk3EPkN
 GA2qlJZCq5Ncum3L8wKywFj0gv+mS4ODkpoUFypJq1vVjW+HCtiS4bQ4y2toYenAazphlnFAGrB
 9BIHLTvLJ1U+rdWdQM5paUfgt7xhNk59PG5SnOapbThI/2tOpi7ZYvmWxbfY6qgH6Dq1ei13UGx
 7/+ha+SYTgQ7zcN2jeQQhVnv6RAepS3paYPvYyPJXcV0IoaM4oxWXo8Xl2rRNtM0RhfxYdUSytp
 GfxK9yiOeEnlchKV5g/KR4P+aIq2HUPopNJzD9xxIf7BUB6XSQkb25EQEqG3SjcwzKhh1xSEXwY
 KVvQz0mnjuBN9dIT8n9Sk3DX19Y0I5JnaDVz1fx2BK5mmn1dchzdlyBXPdTt066WCN5bOcKnnog
 qJpPqRmAWfH3Th+eL1yyGeUIeKbe8gM9VqM1pMlM/p7bRWCHe3boCEQ+O6fn8jiGiFgT3xSVpMm
 hOHTkGmqiNePA8A==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 58ro4ou85jdkfu3hpt8zra97t6fef6gq
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 545B5C0017
X-HE-Tag: 1796828002-973959
X-HE-Meta: U2FsdGVkX1+W6kagefiPqe4QMTm+nHk4+LUuF4N1kSIwUP5T+wxbXiMvos2nsHPUp9T0BItEAQt0ugoZ8CcxCyxIOGs8nDV2GkzhBRgXUZl5WbDN3jk/uc6d0v3bvVwKx7mdT4moLBPtPkZAiJrRh60mGfggeVOiwdykNb+e6aTR40splbiuSeKhykPGMjLzc6D/vzlyr9D3yREMTqutqMvkoutAlQ3C3aHfTWDjK+j0dwqXr6YHKd9wLvoj782fdL31XEg9biYdVVFrwpIQ4LyxVED1JwizXmKdmj0x/maFmtWu9GMd8Dj0wXhNovLd2gV0t89rm5pVZXwhVP5Attmk0FbPUQUYvlz8WgD3KWSYyj2MSxhntA+c7blQoawJq8sL0QTD9pQdR5o0SDERS4YAz29q1NUSwuM2C6k2Y65LE5+SqrOsjfWmVd/tEgVvmGA3NNuq7PPXZmaf+JaVMPXA5kTPrwC9CdsBLARhktJ7sXjqWwYwo6et9Xb+3ThlSv9A84HV971zCkyyjmhRWyxWuN1Yq6Cof8EU8SJoZrf2Wr5RAYN3xxuYw9WE3bCrfJ+aPfxp7t2D/wjqEbk8l7fsap+wI8fBD/Me4uHPC6FmTWs7oyZDjqhiSczsVS52N6vZeAy2970ct3OB7b0EbP/ExPhYNOgpTqmUrrFz8cFZp8ohOo4pKfDkQRoY11Ne4tO87dQXt2go9ClSEd2Z8GcO5rMY78l4MgDc4UP6a12uzatcTiy+rXkgjaqYWnA5ZGsWYo9YfJecgwUZM08bJqf2zfdIj4uE2YqI9CJm+j8g8nt1seNxFBblQYefsIStLH5jGalvFlaxlwSs/mazGEdgkoHSAynfDuybEpUAQlkya1QzHNtJlkDg1EwmEhoiFEAn1RTZet3EaZ4iJ3AVFrkuXR2YLp2+QH0CYAk0pEr5IzVbS6Z8YTNWqk3gsbnGw7rkzOrZ5n60vJOA4cI
 ColdZVle
 Iq0j4svGjuJimerMe816U+K9dRQNxVpgCZRreQKQjJ72nA+jknWnsacig9b2/GNQCv0Itg7Wfl3s0s0JV6be2L+ZqL93L3WyfcmxMFws/hJcb5VSlXHU7eUVzuaG9yBnbsYLnJQQJpUzXN55+OLfrtqc4jHFDWQnYmsbFz8q5j1Ix5DXc97XsW7FYjAnL83qXCzhlZ68ZHQqwAOjWAFAYrXxNKwCllPY+5lYBb6gFT34v8mYley7MYhApN5fgoB3Hk3nCNn6URlLYdQ8H/jsU1uTo0TjCGE+x+EcH/5zdufffLlPFz2wEaIx7twL8i3D/65PSrE8fpU1lLfhWXzNs6Yk/Dl3EV3DEMEFTrghPfYIJcDMYzKVxeHmpWzT53vso+KQq/bCK8GlXoK+hQAs7OtUTBlIEFVqqgRsIjEvO2ZfBNTKcR+NB0vklbBTwg+WhtNJyAX4om1rFAjvlGOykrRMh4wnG/wozXaYpeOXnRn4cn2H1bG7GTKlGv59XZ4D9OFUOBFr8hpUiWP0lLz70w+IqdirUfi21WwZDjjB3UF1Bluh8NNq8VDeH7sveyXLiKuygWm0ZOWWXk3Q=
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
 tools/testing/selftests/exec/update-lock-fault.c | 553 +++++++++++++++++++++++
 4 files changed, 560 insertions(+)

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
index 000000000000..2d79d61c91ad
--- /dev/null
+++ b/tools/testing/selftests/exec/update-lock-fault.c
@@ -0,0 +1,553 @@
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
+		if (ret < 0) {
+			/* The thread is gone if the call came back meanwhile. */
+			ret = poll(&pfd, 1, 0);
+			ASSERT_GE(ret, 0);
+			return ret > 0 ? 0 : -1;
+		}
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


