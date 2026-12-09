Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 99DD060A3824
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 14:53:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l0wn1iJC
Received: by kanga.kvack.org (Postfix)
	id 3C3F76B05C3; Wed,  9 Dec 2026 09:53:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 374A86B05C4; Wed,  9 Dec 2026 09:53:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 23C0C6B05C5; Wed,  9 Dec 2026 09:53:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id F18AD6B05C3
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:53:27 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 80DA0A7D9B
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:53:27 +0000 (UTC)
X-FDA: 85524738054.24.A1FC41F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id A361B1C0008
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:53:25 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=l0wn1iJC;
	spf=pass (imf21.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796828005;
	b=BIdOOUeTAURZTbBOIbAWzgXk7MbCL8hLZdcK7QZ6vE0JANTtzN1vpiX4P99LlyyBjD0Nhr
	H0pZqcGH5d7wKRYvLph2Nx6UhZFQXOyHnamXchEhfI3+PtCW5sd422u4dWsf6qU+/3kj3A
	dtwpDX/CulhJs6PkEbNOr2ZQj31ACWQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796828005;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SN81avfi8GwfYjdMO3+XL2QdKbzi0Dl+WdemyKbvUwA=;
	b=tveAVKFY9F+71D+pM8UITnc0oTiOtPv6csh7+BWb7tQEk+X4B++0tZyXtv4nysLzOKAKHk
	NMXhfarGdcOCKHvSnG/n0QxKM26ZOJhkCq0HhFq2G5Ikd4vMmTxXdqiPYnEIEUQpAA5/JW
	c1FuNOJCTfwp93dFY2SiGORI8O3aHpk=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=l0wn1iJC;
	spf=pass (imf21.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F166F43B53;
	Wed,  9 Dec 2026 14:53:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1030D1F00A04;
	Wed,  9 Dec 2026 14:53:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796828004;
	bh=SN81avfi8GwfYjdMO3+XL2QdKbzi0Dl+WdemyKbvUwA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=l0wn1iJCwRIofE3G07663BVh9FQ8zV0eev0YeydrIvZKV7H9IxeTKFlhg7jB9Yvf1
	 LmciVGcvSmL2bU+q1Ox0yVPm+wJm0CRdK2fN+4nnFHlocKACsPQKramdG6tGgrJtgr
	 OndIISyOqnDDtOUnTfmUblVe20Q9grWI7psQ0yskl0J0grg7sH04LMf/uvyhiBBIr/
	 HV7/U/nDwhUfsRmIl5dutyL2fhtRyGH4NdI7LS05ffTAKAplDJxmfT4zWsDcn4W8ZV
	 +PIalxq0AsfWMPH+UX3ZAiKHtG1sAv3IzWRNBAhddklBhyTlvgRyp2D32tOpXd0c0P
	 E3N4B9uu1xSVg==
From: Christian Brauner <brauner@kernel.org>
Date: Wed, 09 Dec 2026 15:51:52 +0100
Subject: [PATCH RFC v3 09/26] selftests/exec: test exec with a shared
 signal table
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-work-exec-update_lock-v3-9-c581732d7247@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=10068; i=brauner@kernel.org;
 h=from:subject:message-id; bh=xBVRcsP/ANQslIK+dUz1w3IkRs7SeR+UZljsJo83a+c=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGWshn7wh4Yg5DojRT+DfipK2JFnflV57NpAOa
 CKL2O1fZPiJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxlrIQAKCRCOsFbVPuyx
 LVS1EADn8XP5YI3M510oEDeAYb+jeEXFNvjmGBE0Ze4MslrrwKAsmQPWmpECdCThBCfbZvpdcy4
 kriZ78t/+Ti9PzU8wiwnDsLwulJo80TbWYbeJldZ6QuGt0A8u+rz+NloQN5nbvgZ7u9OBkzJur1
 WeFS28tEPh0txthBBY7erpFBAXfWbWNUc2M3NXoWzwQdFIJ/c/yWuAxG3TJ7cVZpFGJcZe1U8UA
 kpAnujuPJCnHOYKMxl/8opyydRSJmUX+VD7p8rFh1r/1W/H+42/zFTbKgZvB0P8SPq6Dwdob4wz
 3TEiHVh9EqaSIXdHqgV5XDAknXo4EmrUwEHXtPfZ40UTObuhdSmrgggP/xIkMrekkn2t7F4HKk9
 CbiIvIm+8bq3qiMQkgiZ3XXmZqeI4Om6rwlcUzBGsrqOIlGvUeSIy14D27GKc8RYQdLNuPVIjuQ
 3C+4AXEmv17KZInMZOA6EAoFzBzuBBYysLrWAK3qjT9eWTr6X/mZQhYjm3vkRFVvkJpxExFRTuR
 YOCRR0yvllROATfG6ni61KpR4Zt2WoUPkripWKJgsQpS2awcVNWQoqgIvyBiX29fMwo4lkhyqkO
 X4Az1qQuZRTBddYZZYCNwpgdtT4+80sQ9mt/mnW146kaUYAkx2Oc/Q/Pxnqqcbp39dCiEkC9h63
 2BrPzBFf5AzzSVw==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspam-User:
X-Rspamd-Queue-Id: A361B1C0008
X-Rspamd-Server: rspam03
X-Stat-Signature: mhuyyiy4u5cugzo4e1u3spxqekpnbebm
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796828005-385827
X-HE-Meta: U2FsdGVkX18dqHflGg3TwEx55eT8k7FtTn8Y9WYKli6sTw+q5NTXBL2eWktPjeZlcxxL9TeSbSAQJb5M6tTH3F2T8KGxCMMThmJB4Yx1eEm2pYL+vZsV+V7dTR7Qd4xVJmiOTcOnhzSQpeRLjIThIbZGvDhIxzJL5Z/724i7k1F8+hAqUc0WhcL21z03w5ImwWoQBjJEZCcwOqJvO5A2GFOfNl/nqGmYR7zMcovyASLInZ3JCine77e1qKMa+yStCSttjTy9kQXRxOq0ueRJVrAN2ZWiTX3fufzDq9CLSD79dbvfpz3kOLtIPbfeCFco/qoblAwA/PtrGILL3p5gesY4Hl5tCf94yBfc2hJf4SRkVSVX94fZHAtseJtkxPn2Q3RtqzahQgUa5JtssoZJhMgI8zbgrss7RauVrdCryIHuD1Mg+P2ZX/ppymKfQmAzUZWG1CQfrMLMIpNyQR5DQTut1aowQA8+DszzAeQe2Q4TsGW7NJRJeGHRiY9h1HFKmFqrFMpoFPkmoSSWWBmjwbR/TglJ07KTcrjINZYdbHwYHGUHCjfSa47W7ymA5hwwu02VhEh6iDRB9V5Kp8wQLL+2FuyNiXjPdJSpKjjkzVHGz2hMDpiK63VdqTpyZczny9cAfDpiwaKwERHQ6WULnLN6VOpXRlDqXf7stJYP4AaZ+gHWT2/PF9DgcR+aBWpp+4Em5BwJD5dCpDi/cPw9hBl/dv05xCqNwOjvhnVhIJiMXiM6y5/gUPwE39K3UOafznEhc2kVlIuNDAtDvQYCmvXc63VueeYr2OJwprYRg1fEc868p4WgzNvANRgj4DA6VcKcEeb9uk0twTDkdZcx3D6iyGSe3Kn3xobmYR2FXA7FbH9ba4S2Nwlan1zuTwANK6QoLQJbRNRiLwXdsPO+B3skvue6bC2TU/ZoYpnw0V0uJcxXAbFceJUjfbG/lMpJjgCHjP9/oHqlbGngeZd
 UL4Z7rLc
 mgfG1w6u+7gIBxbsnvVfKLATCYfzhkO0pwSeTSgMVm5iOmHdrYIHGGm4UAABAsAXxBwBqkpvJvCg0s9CylJEeUBwC6LtBvPLaSo58hPMUo1snxnuhsMgujHw7QUa0322eu+Sd8on6VtPb2aNEoYxVCf4KDIIbw6bqiq9KAfQJy4fUnsQjks1Z41NJ0b4abHdIFiF0ANs+M53RYVSuxaKKzg18lWOCjw8ewM015lksxP90JKwogwylQcDvGwGy3H2FrvKjxuCjXEuZOmrWgYhu5qTeDZkZYJHewOr42g37VV0su6GATxGVX2zUk/VpXNkTzD6lQLPDytUhzzO/ZIHyyGc3IkuE1QWgItetp0Ch90Cczfl3AnwvmPfP1wYzdqlwp3pmSOZ79ZuW3hyCKJp7z9OIyvqfbfV/aKYg5GdEjkVi/ZaJvQfwJJns9nIX4r9gxstBJHHmRtnGfGkoRKL+QeoxGT/dPX3VZR2r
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
 tools/testing/selftests/exec/unshare-sighand.c | 240 +++++++++++++++++++++++++
 3 files changed, 243 insertions(+)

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
index 000000000000..26a943459e3d
--- /dev/null
+++ b/tools/testing/selftests/exec/unshare-sighand.c
@@ -0,0 +1,240 @@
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
+#include <linux/mman.h>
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
+	cpu_set_t cpus;
+	char *stack;
+	int status;
+	pid_t pid;
+	int cpu;
+	int i;
+
+	stack = mmap(NULL, STACK_SIZE, PROT_READ | PROT_WRITE,
+		     MAP_PRIVATE | MAP_ANONYMOUS | MAP_STACK, -1, 0);
+	ASSERT_NE(stack, MAP_FAILED);
+
+	/* One page table entry per page, all of them the zero page. */
+	writer.map = mmap(NULL, WRITER_SIZE, PROT_READ,
+			  MAP_PRIVATE | MAP_ANONYMOUS | MAP_NORESERVE, -1, 0);
+	if (writer.map == MAP_FAILED)
+		SKIP(return, "Can't map %lu bytes", WRITER_SIZE);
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
+	cpu = sched_getcpu();
+	CPU_ZERO(&cpus);
+	CPU_SET(cpu, &cpus);
+	if (!sched_setaffinity(0, sizeof(cpus), &cpus))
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


