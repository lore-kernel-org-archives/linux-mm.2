Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3B990606A31C
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 20:59:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iln/+cPi
Received: by kanga.kvack.org (Postfix)
	id E0C996B05BE; Mon,  7 Dec 2026 15:58:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DBC9D6B05BF; Mon,  7 Dec 2026 15:58:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C363F6B05C0; Mon,  7 Dec 2026 15:58:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 811846B05BE
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:58:56 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id F031F1A04A0
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:58:55 +0000 (UTC)
X-FDA: 85518401430.20.E97CE0C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id 1EC14C000D
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:58:53 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Iln/+cPi";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796677134;
	b=oY2kSSFxNFhrZneqU4xeWh9rHQ5rsSQlYkrLWzzZCFy2jF6znymRUy1iyE8xf1dYtYQ4FD
	NJYvbV2KApxx6uadwNE+eF5ZkLTeaprQgNWNUO+3TACmqn/fx3b/hc+YQ3+cIazyhYZfOS
	t/tZnAVydcyPFafsjbgxpqKTZu/ABjE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796677134;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bx5rW7RNVltl3eLjEwLoXK8zTMJ6s63ltLtgvk02a6Y=;
	b=Mw2ffhFOiNhrUvt/iwZBhtDwTgd+AHALVBHoJspbUr66xk8NSBg36PNA8Ox0nDzLMnRnKt
	NbFzbB+atW632PXiNKeZBesdxXcCWTqssxcUtn33Y5VyXgXJzPUEhaVaAtYxFgtoQLDnpY
	zKnruSb8Heo28pL3rrq1EOu8ABZPFPg=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Iln/+cPi";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 629DF40355;
	Mon,  7 Dec 2026 20:58:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11F4C1F00A07;
	Mon,  7 Dec 2026 20:58:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677133;
	bh=bx5rW7RNVltl3eLjEwLoXK8zTMJ6s63ltLtgvk02a6Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Iln/+cPijGMamB2RsZi/BMk2VK3KihbMVgBUq5pAYjt+5GBRAHy4+/J4ol307AI2b
	 sefZMuZKJOWhhJZDqGOVXoXKujg3/g4/HxXh2xpFm6l+QmISkkKJIZDm5KB/T2lSeb
	 aZDgPKTaZeMvIUrYOzCCFNEO+a056Etb7NIrBfuNF3g5wjdsgkUEhPN4qltgOHRMcL
	 VHhOxg00hmkdgh6tLQ7ec+uWE5pRTU6Z1/hti+usHZVsenZnRuHFPhJPNybhG3vOKe
	 UYHafUqAxUa02lkZmv87GxARYl0DnZTsz9TKDtv4LUL9LIbgpIQBjD/2QFpCbJ7QN8
	 SgjEkCNQyiwaQ==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 07 Dec 2026 21:57:14 +0100
Subject: [PATCH RFC v2 09/21] selftests/exec: test exec with a shared
 signal table
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-work-exec-update_lock-v2-9-74de97910ece@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=9962; i=brauner@kernel.org;
 h=from:subject:message-id; bh=lL4oz3LYXstADu95u0afFkzy1weliyiPvG1cT+0Jmp4=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFx3JZhvo0fRH1JeOnfm8f9MbWq4HqrNHHJ96k
 t0I52A+82qJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxcdyQAKCRCOsFbVPuyx
 LTEhEACTw0QPB7Yod5nydGoK4gWSa4oq00csk2qbs6o9VLfaV4UuascRfdrDkTyAcS9UbJKgBds
 Sdq4ohMeEHf1qeaccVMY1U1f7uc+NESQqFiY4ZXT9IBBUnhXkDFcDOnjl9TLyqfPdv/PJb+qSAm
 mQt2CuCy2O814Xexef0B4ybmQBlMJ4qfmGmfXrerNuIx+irRONl1IJdb4ElXcGg5FSEnWf3HYaT
 tzfQTNcckutfZooD8XXpn+aXBIp5FkgYe2QBrErkH2Y+Givm+5xHNtzFliE/YbGCYF64IxUO9vg
 bJg+DOncSPCltQQWw7rg3mSumjropkkHcCU/MyNBiDIEgoRrR+eL17j5gtWFfhocvSFB76ql7WU
 wFQsVFGFzhCFbkg7V335zKnguTsqzNW9mqkRyYQy86BIWBRH4Rj1kC0yGxBskD4ku8Hlbe0dZMJ
 4jpy3txDirTBKQcAyU5zwsmSvn5cB1tcvUM9HImUHp81iEt7iBO5msWY42OcJygPYLysh9s4Jhz
 LpuE4HlNqnOmCHaYM/34q2eUIxMwXOD3g5HFm351WCnjQcJNtsST01h4F665OxFZbg6wzflMXJk
 A206wGZ0JwTKgV8xRKJDjiu9Qa8S4dA9yXBD5DK/WIwxUIaQuLXWsrqWGKbhX1l+Ief6FwS4xMK
 DHoawa5wjQz5ejQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Stat-Signature: f53dyx648ydah8zdnhymrje4mjk1f5db
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 1EC14C000D
X-HE-Tag: 1796677133-585917
X-HE-Meta: U2FsdGVkX1+K8fAzzgxXKNkha55SRITQZDALrqw6obCQ9bx+dwvT1tfndsT2LYVtwfIG4MjcvThZH4MYE9BOPXt3pgqJht4vn57HkHRovO6aI+pEl1lasx5S4C3LXBbioBDWyT62Ea9nEXLVgs4URjNzQ1hbxbp0HDRMDeCJKa/uc6W8ZmPw7J//Ewb41Sx1NzIp6t1jWWO1DDkjbfq9GMSFVs4Ndv6tERSoPhd0VrNrrbBEpsSceXI8DR+rleV92GyHWneL6CNF0Qq2vbH2J8/8t8YhfjNGQPt5xbjqAH5T2/S6Cz5KoTZ1y3cmov7UE+fqJ3zwef0KODs1YSEKV7geQKBS3Luw6WHuPbvKPhjVWt8NCJKOcJiWPKHObSA4h1t55U6EdPFadM2LI4NEhOLWjAzV+fO1oXHUUVdhiwOpnTQaUK24IIbh5zFhZwRAzFHmGC0SDkEmIYNtFqOmoIPukqwLRklWtUVdmNv7fVkFoWJmIHU1KzNhPKSYx378sEulNTMxpwA9QdTz9RE9PrAOpUnRnM5PRoR0wnDwS77iFdr6zORmblnKyqS4XKOJ+xPridkQ0cNJYhXEmgnt6kWtfqmb8u5j9T4+1Kif9/ZSo5GUDBjr48/yhl2id9208r/ZGZZH2wF0E8u/TOprqCgGUfxzi8VDgk6bVeCkeZ+zq1QbqloE67GXIxLuWseRzMLIXpoiJeXq/NjgiWuq1ddqM1gKFsPjWUyobxejOFhV+4o3vOJ0jC8JN0NPlzQcdzfJAAelzXRZP9fO7S8n/uKpjeWW7+FVBicRqIz67HmkwpW8/4KbMv8hgAT/PjaESLr+ZFvgmnASAM6ZzH1a46TQFVY2QgcmEh3WxDMWavtc+8wzRRKstNz7YowcZJJ4awHZwTJdmbfmaJumwa0JPkiGdsE1DgCuqsFR+8c3jCRYu8oU4QrvH0e/dXEuFs+MG1TQimh0Cq/TtwMsn6Q
 UljhPxkT
 eWd5tL1Ms9c2Y4+fpiKwOWf7CzeimXNOz1HWCG+OjreBzhoiIN7QY6f6ZepVmpyfW3sOtakxzeAEv/i5AZGsaJY4zStoglCgI5PS3SecryS9FuqJ8InTz78CT+4gFrk+mNAgjDKUZar/NQjg2oDBZ4swmRtsdmqRmpaEwzCD/d51B6JiUymX/GEKqxAJ7roCFWbuDI91HKSjva+Ik3eEGctP7GUXWB+ha9M7B6X09nur2lvOhvgnDebsRPr9j2Au/4ZgaG+ZDgEagGOCkzcNT1XG3raEJS5qbZOGT7KIo94K3wGEkp7rR53rMQGbF027x9D0CMu9CermZJTXI/x1vukNYf7hr5babV4EsAaXe98fwqAdGuqLPdOW+OvSSuTG32PP5zjO+aL5nGkXc/ZhACZBW5+kgwzoH+KjI2pnojuAD1rb6Ae/iRhGlNJsE6l/Cb/pRWrDRsBaQVnn7NM3pKsPxfNZOi4lsJxnI
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Test that exec gives a task that shares its signal table with another
process a private one:

- handlers the processes shared are reset in the new image

- an ignored signal stays ignored in the new image

- the other process keeps all of its handlers

- a signal the other process ignores right after vfork() returned isn't
  ignored in the new image

The task is created with CLONE_SIGHAND but without CLONE_THREAD so it
isn't taken care of by de_thread(). For the last one the parent runs in
a realtime scheduling class on the cpu of the task so that it gets to
ignore the signal as soon as it's woken up.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 tools/testing/selftests/exec/.gitignore        |   1 +
 tools/testing/selftests/exec/Makefile          |   2 +
 tools/testing/selftests/exec/unshare-sighand.c | 236 +++++++++++++++++++++++++
 3 files changed, 239 insertions(+)

diff --git a/tools/testing/selftests/exec/.gitignore b/tools/testing/selftests/exec/.gitignore
index 4613c6853739..b27f4db42f87 100644
--- a/tools/testing/selftests/exec/.gitignore
+++ b/tools/testing/selftests/exec/.gitignore
@@ -16,6 +16,7 @@ null-argv
 !load_address.c
 /recursion-depth
 /set-exec
+/unshare-sighand
 /update-lock-fault
 xxxxxxxx*
 pipe
diff --git a/tools/testing/selftests/exec/Makefile b/tools/testing/selftests/exec/Makefile
index 3756a250f959..70f090a5f764 100644
--- a/tools/testing/selftests/exec/Makefile
+++ b/tools/testing/selftests/exec/Makefile
@@ -21,6 +21,7 @@ TEST_GEN_PROGS += recursion-depth
 TEST_GEN_PROGS += null-argv
 TEST_GEN_PROGS += check-exec
 TEST_GEN_PROGS += update-lock-fault
+TEST_GEN_PROGS += unshare-sighand
 
 # binfmt_misc must not be reachable as an exec source or as a stacking layer,
 # or an 'F' entry can pin the instance that owns it. Unprivileged, no bpf.
@@ -117,6 +118,7 @@ $(OUTPUT)/binfmt_misc_interplimit: CFLAGS += $(TOOLS_INCLUDES)
 $(OUTPUT)/binfmt_misc_interplimit: ../filesystems/utils.c
 
 $(OUTPUT)/update-lock-fault: LDLIBS += -lpthread
+$(OUTPUT)/unshare-sighand: LDLIBS += -lpthread
 
 # --- binfmt_misc bpf ('B') handler test ---------------------------------
 # The struct_ops bpf objects are compiled against the running kernel's BTF.
diff --git a/tools/testing/selftests/exec/unshare-sighand.c b/tools/testing/selftests/exec/unshare-sighand.c
new file mode 100644
index 000000000000..425b46d4d5c9
--- /dev/null
+++ b/tools/testing/selftests/exec/unshare-sighand.c
@@ -0,0 +1,236 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Test exec in a task that shares its signal table with another process
+ * without being one of its threads, i.e. CLONE_SIGHAND without CLONE_THREAD.
+ * The exec has to give the task a private table before it resets the
+ * handlers so the other process keeps the table they shared. If the other
+ * process waits for the task in vfork() the task has to have its private
+ * table before that process runs again.
+ */
+#define _GNU_SOURCE
+#include <pthread.h>
+#include <sched.h>
+#include <signal.h>
+#include <stdbool.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/mman.h>
+#include <sys/wait.h>
+#include <unistd.h>
+
+#include "kselftest_harness.h"
+
+#define STACK_SIZE	(64 * 1024)
+
+/* Makes the exec'd image check its dispositions. */
+#define EXECED_ARG	"execed"
+/* Makes the exec'd image check the signal its vfork() parent ignored. */
+#define EXECED_VFORK_ARG	"execed-vfork"
+
+/* Exit status of a sharer that never made it into the exec'd image. */
+#define EXIT_NO_EXEC	127
+
+/* Handled before the clone. */
+static const int handled_signals[] = { SIGUSR1, SIGUSR2 };
+/* Handled by the sharer right before its exec. */
+#define SHARER_SIGNAL	SIGTERM
+/* Ignored before the clone. */
+#define IGNORED_SIGNAL	SIGHUP
+/* Ignored by a vfork() parent as soon as it runs again. */
+#define VFORK_SIGNAL	SIGINT
+
+/* How often a vfork() parent races with the exec of its child. */
+#define VFORK_ROUNDS	16
+
+/* How much the thread that holds the mmap lock has to work on. */
+#define WRITER_SIZE	(1UL << 30)
+
+static void handler(int sig)
+{
+}
+
+static int set_disposition(int sig, sighandler_t disposition)
+{
+	const struct sigaction sa = { .sa_handler = disposition };
+
+	return sigaction(sig, &sa, NULL);
+}
+
+static const char *disposition_name(sighandler_t disposition)
+{
+	if (disposition == SIG_DFL)
+		return "default";
+	if (disposition == SIG_IGN)
+		return "ignored";
+	return "handled";
+}
+
+static bool has_disposition(const char *who, int sig, sighandler_t disposition)
+{
+	struct sigaction sa;
+
+	if (sigaction(sig, NULL, &sa))
+		return false;
+	ksft_print_msg("%s: signal %d (%s) is %s\n", who, sig, strsignal(sig),
+		       disposition_name(sa.sa_handler));
+	return sa.sa_handler == disposition;
+}
+
+/* The signals with a handler must have @handled, the ignored one SIG_IGN. */
+static bool check_dispositions(const char *who, sighandler_t handled)
+{
+	bool ret = true;
+	unsigned int i;
+
+	for (i = 0; i < ARRAY_SIZE(handled_signals); i++)
+		ret &= has_disposition(who, handled_signals[i], handled);
+	ret &= has_disposition(who, SHARER_SIGNAL, handled);
+	ret &= has_disposition(who, IGNORED_SIGNAL, SIG_IGN);
+	return ret;
+}
+
+static int setup_dispositions(void)
+{
+	unsigned int i;
+
+	for (i = 0; i < ARRAY_SIZE(handled_signals); i++) {
+		if (set_disposition(handled_signals[i], handler))
+			return -1;
+	}
+	return set_disposition(IGNORED_SIGNAL, SIG_IGN);
+}
+
+static int sharer(void *arg)
+{
+	/* The parent only gets to see this if the table really is shared. */
+	if (!set_disposition(SHARER_SIGNAL, handler))
+		execl("/proc/self/exe", "unshare-sighand", EXECED_ARG,
+		      (char *)NULL);
+	_exit(EXIT_NO_EXEC);
+}
+
+TEST(exec_unshares_sighand)
+{
+	char *stack;
+	int status;
+	pid_t pid;
+
+	ASSERT_EQ(setup_dispositions(), 0);
+
+	stack = mmap(NULL, STACK_SIZE, PROT_READ | PROT_WRITE,
+		     MAP_PRIVATE | MAP_ANONYMOUS | MAP_STACK, -1, 0);
+	ASSERT_NE(stack, MAP_FAILED);
+
+	pid = clone(sharer, stack + STACK_SIZE,
+		    CLONE_VM | CLONE_SIGHAND | SIGCHLD, NULL);
+	ASSERT_GT(pid, 0);
+	ASSERT_EQ(waitpid(pid, &status, 0), pid);
+	ASSERT_TRUE(WIFEXITED(status));
+	/* The exec'd image has the handlers reset and SIG_IGN inherited. */
+	EXPECT_EQ(WEXITSTATUS(status), EXIT_SUCCESS);
+
+	/* The table was shared up to the exec and the exec left it alone. */
+	EXPECT_TRUE(check_dispositions("parent", handler));
+
+	EXPECT_EQ(munmap(stack, STACK_SIZE), 0);
+}
+
+struct mmap_writer {
+	pthread_t thread;
+	char *map;
+	bool stop;
+};
+
+/*
+ * Hold the mmap lock for writing most of the time. An exec that waits for
+ * the mmap lock of the old mm after it has woken up a vfork() parent gives
+ * that parent all the time it needs.
+ */
+static void *mmap_writer(void *arg)
+{
+	struct mmap_writer *writer = arg;
+
+	while (!__atomic_load_n(&writer->stop, __ATOMIC_RELAXED)) {
+		mprotect(writer->map, WRITER_SIZE, PROT_NONE);
+		mprotect(writer->map, WRITER_SIZE, PROT_READ);
+	}
+	return NULL;
+}
+
+static int vfork_sharer(void *arg)
+{
+	execl("/proc/self/exe", "unshare-sighand", EXECED_VFORK_ARG,
+	      (char *)NULL);
+	_exit(EXIT_NO_EXEC);
+}
+
+TEST(exec_unshares_sighand_before_vfork_returns)
+{
+	struct sched_param param = { .sched_priority = 1 };
+	struct mmap_writer writer = {};
+	cpu_set_t cpu;
+	char *stack;
+	int status;
+	pid_t pid;
+	int i;
+
+	stack = mmap(NULL, STACK_SIZE, PROT_READ | PROT_WRITE,
+		     MAP_PRIVATE | MAP_ANONYMOUS | MAP_STACK, -1, 0);
+	ASSERT_NE(stack, MAP_FAILED);
+
+	/* One page table entry per page, all of them the zero page. */
+	writer.map = mmap(NULL, WRITER_SIZE, PROT_READ,
+			  MAP_PRIVATE | MAP_ANONYMOUS | MAP_NORESERVE, -1, 0);
+	ASSERT_NE(writer.map, MAP_FAILED);
+	madvise(writer.map, WRITER_SIZE, MADV_NOHUGEPAGE);
+	madvise(writer.map, WRITER_SIZE, MADV_POPULATE_READ);
+	ASSERT_EQ(pthread_create(&writer.thread, NULL, mmap_writer, &writer), 0);
+
+	/*
+	 * The task that is cloned below runs on our cpu and, as the policy
+	 * isn't inherited, not in a realtime scheduling class. On a kernel
+	 * with preemption we run as soon as it wakes us up and it doesn't get
+	 * any further meanwhile. Without the privilege for that only an exec
+	 * that sleeps after it has woken us up is caught.
+	 */
+	CPU_ZERO(&cpu);
+	CPU_SET(sched_getcpu(), &cpu);
+	if (!sched_setaffinity(0, sizeof(cpu), &cpu))
+		sched_setscheduler(0, SCHED_FIFO | SCHED_RESET_ON_FORK, &param);
+
+	for (i = 0; i < VFORK_ROUNDS; i++) {
+		ASSERT_EQ(set_disposition(VFORK_SIGNAL, SIG_DFL), 0);
+
+		pid = clone(vfork_sharer, stack + STACK_SIZE,
+			    CLONE_VM | CLONE_VFORK | CLONE_SIGHAND | SIGCHLD,
+			    NULL);
+		/* The task has its own table. This is none of its business. */
+		set_disposition(VFORK_SIGNAL, SIG_IGN);
+		ASSERT_GT(pid, 0);
+		ASSERT_EQ(waitpid(pid, &status, 0), pid);
+		ASSERT_TRUE(WIFEXITED(status));
+		ASSERT_EQ(WEXITSTATUS(status), EXIT_SUCCESS) {
+			TH_LOG("round %d: ignored after vfork(), ignored in the exec'd image", i);
+		}
+	}
+
+	__atomic_store_n(&writer.stop, true, __ATOMIC_RELAXED);
+	ASSERT_EQ(pthread_join(writer.thread, NULL), 0);
+	EXPECT_EQ(munmap(writer.map, WRITER_SIZE), 0);
+	EXPECT_EQ(munmap(stack, STACK_SIZE), 0);
+}
+
+int main(int argc, char **argv)
+{
+	struct sigaction sa;
+
+	if (argc == 2 && !strcmp(argv[1], EXECED_ARG))
+		return check_dispositions("exec'd image", SIG_DFL) ?
+		       EXIT_SUCCESS : EXIT_FAILURE;
+	if (argc == 2 && !strcmp(argv[1], EXECED_VFORK_ARG)) {
+		if (sigaction(VFORK_SIGNAL, NULL, &sa))
+			return EXIT_FAILURE;
+		return sa.sa_handler == SIG_DFL ? EXIT_SUCCESS : EXIT_FAILURE;
+	}
+	return test_harness_run(argc, argv);
+}

-- 
2.53.0


