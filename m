Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ED19D606ABA0
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 14:55:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N9u+WFvr
Received: by kanga.kvack.org (Postfix)
	id 0921A6B05DC; Wed,  9 Dec 2026 09:54:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 043366B05DD; Wed,  9 Dec 2026 09:54:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E24D46B05DE; Wed,  9 Dec 2026 09:54:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id A4FDA6B05DC
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:54:26 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 5C9F6C043C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:54:24 +0000 (UTC)
X-FDA: 85524740448.12.9FA556B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf26.hostedemail.com (Postfix) with ESMTP id 9D530140006
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:54:22 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=N9u+WFvr;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796828062;
	b=6vgPOkiE7+zaFJKUmwdcdjIzxX2RNzSUgvFVg0zADQfNUur5Pr/qMwsnWvtv42hPFVfoA4
	UdK+0VNG9+vGazAirWCrKtXH0vXeVncHjlI41o+/KGmlNXkl+aNnC0oPertqFuwapIPrXz
	DF+SLAR5TDG312XP54ioZesa5lOKvbM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796828062;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1Z79aYV02QOI+SnoAA/nOoIlvkMnoiLh/34q9RFbQ4M=;
	b=cB9Wz8hTLaVdJLvoz59DbyAB3aY9x8TgTI/HTMVWIybIxANWFwUbjs2vE00wPcxQpHCpK4
	6PbOTSAhgJT50Hcbf1M76w3V2KahqrHx6lFi6wS3QzRZVGcoWp7DZrxQtrm7FWvPc2lDtC
	HNIoyGy2LkTOmQ++pVors6S4aspYhNA=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=N9u+WFvr;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2D5B76255E;
	Wed,  9 Dec 2026 14:54:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 145B31F00936;
	Wed,  9 Dec 2026 14:54:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796828061;
	bh=1Z79aYV02QOI+SnoAA/nOoIlvkMnoiLh/34q9RFbQ4M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=N9u+WFvr3VY9vdF78tuZhGXGr0Ww47khfQvTzT12Frjjf9CErN9UTLxWCPPKTqjz3
	 WsFuNr0rz8L4/OAto6eAuu8GImv4q4qfxhtOsYLeib74PO8v6EBSzBOXGuOv9YyEQ+
	 cpD8dJ8bA0d72ksvOAB4KF5OG36JOYFHVpaFKQwMZjyZQTMgx3leVY4hivnOThpZdF
	 77sxhqYUKx38gX1mE8PmUVx8L3pIW2bxvH4qEtFU2pF15VLP/cSpONm20hD+XTIPUi
	 mk/DUC3Zp0d7+4lSDq3r01pJNPAwPwRsGq70NQtYzcJCXFfJ+G2SvVBzF6iTIRzyPg
	 sXkO3L7sSz2kw==
From: Christian Brauner <brauner@kernel.org>
Date: Wed, 09 Dec 2026 15:52:09 +0100
Subject: [PATCH RFC v3 26/26] selftests/exec: test when a vfork() parent is
 woken up
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-work-exec-update_lock-v3-26-c581732d7247@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=12462; i=brauner@kernel.org;
 h=from:subject:message-id; bh=bcF4TOYYZGqixKSKNg476pFvAwJPrX3uvSzBNe9Cp6A=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGWs9Fsg2TXWyjVEQYI+03EQTahMwEZWBxMTcu
 hg7AlfYgP2JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxlrPQAKCRCOsFbVPuyx
 LRbfD/9xDIFm6iPKgunr/m96CnfpOEZwA9/SIcq8nP7q6Rg21O5NtdgH97Uzv8Z/bm9sue+Izfs
 ibnLDa4wC+xrwBPOt/R/Io3y3Agfhrblg80/9DDp2+1U2l1HV9e/wJcAYgalJqL4VGwqglZb1Iy
 jHDzEN4A3sw/4e/caOb3K3lBadh+oFFkRpEq/QsF3ZAdLOGWKy9qEfCqEQ3NrHwZDlGx0hdPjz6
 4g5gyNrZfzRH6+M81EKFnLpX+3NwXcuWnzJNr4MXoUzv9wfyM1rYSHvbLVoBEe8BRMsHYL6tT97
 moJziTbTo8nz0Y/PZ1zHLwP8EWUEPGeR2PMSjwvN4brs+mcuv9Myx/XV/xd8+8LXabgNR1Nz9+i
 1r3KoLiaV2HesWxNj28rvgxEldrEuxrW4LSJm2xiWNa8JLBwTCK1h7f8EV/myDtgXwf6JAKRlF0
 g1LP8JtCOoIR7uv1IINDpmC7/lsFSNgl/qUxci9mRxUHxdK5Iq4djqkdaMpV6RJ43MCyIC+gGFA
 PQC8L9lEvK7t/TFQqthqp8XgtZWhzHl/Xe7bLxRvpNxpNPo3K36SuIvJueArunCjMzsDaNIMmbm
 b60UR9ME4NfMF1XL4dM9c7XyLrAC2fo4iaBCS6oZn1J5Ow4W/syqBg4KNcGdEQHECPwvg5y2gwX
 501vj6RSBWXcZNA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspamd-Queue-Id: 9D530140006
X-Stat-Signature: gd39ngen58gs85c1hwe8baob3ng7z5rd
X-Rspam-User:
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796828062-156906
X-HE-Meta: U2FsdGVkX18eTdfgDWq1x8N0O0vcG6aFQWqDaLlwVxrfQTggRhTC47b6jeA6Vg2ifGqvFo+6bQRkcKgMrW9KRXAkAlfXDk4hQXDKErvU97NWO+MZieeGeao5ca1Pk2TbTlPPNRnbKDDHCngfkk4mEpME203/PwPVKxlP7/a5rGWbInKP6N2a2lT4pHYGKVyoNyCwFlTsGN9z/0tH6OLPBWLosP7e2vSoHLLegx5K+/MfM9LqgR30ytuIc9uoZGrBa0w+Zp9vZN6Z0mtndWVzA+Q9VZtFi/Ug5ztQ2uJ0zh9oua5pC4fpk0liVF2qpwvR2kh6p97NsA67SkZGnElbdmQAolGIimZ2JJ6Dp+2hO8A/CBrlCnwR7bz5xi4rOS2kb0K/eRVwSgxno4QkY56QwV6HHJJEop3Zca3OdiTdj4d+KgwgDMuJCZlPcAIiDiF3zT8gCCdSGBL2cInzKVjU2zNFvsUrLMRz+6/6W1ckOBKZFmY5G4d2dl6g6jzKXMzCpbnL6yX6knjWrvyLnWIESGWlPKxHjn2DSywGZa6MROtWepir0l+Wwxp7++DxlOHLOj6liuZysAxDZifxvZxPk8yRhS4jEZeHa9BxOMIqyo2BWko/ZSDdCRlCwgkZjl1fKT/FvQP5pQSj4O0RKYsr0fRW+yuqZ1K8swvOhdR6tYStstdGz4FTTMg4hy7o2YdJPZ0ih5QhipmueR/FJu/mm09HCyhm74R0wAP5EkrFSFdm2RRvkdBjcGhGp37R1HnEuFuaKrL0K20Lqy8RnkZ6V1ENhPfKpZL+eRa+INGIb6mwdugGEm2FmWdA39TbTO/SRDvIL3FLcRlXtDoWF3qrQ7sLHWeLyci0g3eAW5Xz2tiDu4n7EP2a2SQulhgbC7lo9L85Frz/oSpV+AXTcEwiaYFKGA0T+f1q1odbFnUiyHSvcf3u1+6sveBahUKF/nfeHGPJfsCrSi0SAYDniQw
 L9T9gOmI
 VHlHA4z/xhpU6geEi5P11LvCq269Ir5PsdQKpFqw2pahKQi+m73B5Kq7RXROF/v7CiuEKoYVZgH5XhtEdiiE1pm8VhFr5vVtzVqF0/Wmt7FFjvxBlBgg97iBeFU7EK7w2GyCHLFqwqk2h3uOxTgwpLhvNGXj5z3zm5oupoI0/l8k9FBR7UXe0TxKQhWFbgCzTqBhMrobT9kwBc6umI6Strjr375SWxeRP1i7accHySGfGqh2H/uwzCvRW/jsPmTRksB1mtf2zfXamH7sN6KbxpzzvLVOc/YyuB6lsiaGwLHALfmyc7ovOYCni8E4MbZQlU6r1egEx486Y3ogz/lt54ymJW3Mi/11C98c0O8d+2YxaMLmqeuN9gM/GS9mvXqcdrhbk3yqOjF+r74KeKc5r1cfnEdxG+/c7nBE+aFvXqVly7pAL9ohFW9C7TY2JK8+2GjHoNkXHhjGdO/LO8xoCKvEoB7VmPhTtUZLM2qXinLXmJrNWOhSomusjMw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Test that a task which called vfork() only runs again once the child has
left the mm:

- when the child execs

- when the child is killed in the middle of the exec

- when the child exits

A parent that is woken up too early only has a few instructions to catch
the child on the mm. So the parent runs in a realtime scheduling class
on the cpu of the child and preempts it as soon as it's woken up. That
takes a kernel with preemption. The tests are skipped without it and
without the right to use a realtime class.

To kill the child between the release of the old mm and the switch to
the new one it has to wait for exec_update_lock there. So there are more
readers of its /proc/<pid>/stat than the cpu they share can run and some
of them are preempted with the lock held.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 tools/testing/selftests/exec/.gitignore |   1 +
 tools/testing/selftests/exec/Makefile   |   1 +
 tools/testing/selftests/exec/vfork-mm.c | 368 ++++++++++++++++++++++++++++++++
 3 files changed, 370 insertions(+)

diff --git a/tools/testing/selftests/exec/.gitignore b/tools/testing/selftests/exec/.gitignore
index b27f4db42f87..24f8f80543df 100644
--- a/tools/testing/selftests/exec/.gitignore
+++ b/tools/testing/selftests/exec/.gitignore
@@ -18,6 +18,7 @@ null-argv
 /set-exec
 /unshare-sighand
 /update-lock-fault
+/vfork-mm
 xxxxxxxx*
 pipe
 S_I*.test
diff --git a/tools/testing/selftests/exec/Makefile b/tools/testing/selftests/exec/Makefile
index 70f090a5f764..7d61203d6547 100644
--- a/tools/testing/selftests/exec/Makefile
+++ b/tools/testing/selftests/exec/Makefile
@@ -22,6 +22,7 @@ TEST_GEN_PROGS += null-argv
 TEST_GEN_PROGS += check-exec
 TEST_GEN_PROGS += update-lock-fault
 TEST_GEN_PROGS += unshare-sighand
+TEST_GEN_PROGS += vfork-mm
 
 # binfmt_misc must not be reachable as an exec source or as a stacking layer,
 # or an 'F' entry can pin the instance that owns it. Unprivileged, no bpf.
diff --git a/tools/testing/selftests/exec/vfork-mm.c b/tools/testing/selftests/exec/vfork-mm.c
new file mode 100644
index 000000000000..2dc1c25fb540
--- /dev/null
+++ b/tools/testing/selftests/exec/vfork-mm.c
@@ -0,0 +1,368 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Test that a task which called vfork() only runs again once the child has
+ * left the mm, i.e. once it has switched to its new mm in exec or has dropped
+ * the mm in exit, also when it is killed in the middle of an exec.
+ *
+ * The first field of /proc/<pid>/statm is the size of the mm a task is on.
+ * The parent has a mapping that is larger than anything the child ends up
+ * with: an exec'd image of this program is a lot smaller and a task that has
+ * dropped its mm shows 0.
+ *
+ * A parent that is woken up too early only has a few instructions to look
+ * before the child is gone. So it runs in a realtime scheduling class and the
+ * child, which is on the same cpu, doesn't. On a kernel with preemption the
+ * parent runs as soon as it's woken up and the child doesn't get any further
+ * meanwhile. Without preemption the child gets too far for the parent to see
+ * anything so the tests are skipped there.
+ */
+#define _GNU_SOURCE
+#include <fcntl.h>
+#include <linux/futex.h>
+#include <sched.h>
+#include <signal.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/mman.h>
+#include <sys/prctl.h>
+#include <sys/syscall.h>
+#include <sys/utsname.h>
+#include <sys/wait.h>
+#include <unistd.h>
+
+#include "kselftest_harness.h"
+
+/* 32 bit architectures that only have the time64 system calls. */
+#if !defined(SYS_futex) && defined(SYS_futex_time64)
+#define SYS_futex SYS_futex_time64
+#endif
+
+/* Makes the exec'd image wait to be killed. */
+#define EXECED_ARG	"execed"
+
+/* Exit status of a child that never made it into the exec'd image. */
+#define EXIT_NO_EXEC	127
+
+/* How often the parent looks at a child. */
+#define ROUNDS		16
+
+/* What only the mm of the parent has. */
+#define MAPPING_SIZE	(1UL << 30)
+
+/* How many readers of /proc/<pid>/stat share one cpu. */
+#define READERS		8
+
+/* Size in pages of the mm @pid is on, 0 if it has none. */
+static long mm_size(pid_t pid)
+{
+	char path[64], buf[128];
+	ssize_t len;
+	int fd;
+
+	snprintf(path, sizeof(path), "/proc/%d/statm", pid);
+	fd = open(path, O_RDONLY | O_CLOEXEC);
+	if (fd < 0)
+		return -1;
+	len = read(fd, buf, sizeof(buf) - 1);
+	close(fd);
+	if (len <= 0)
+		return -1;
+	buf[len] = '\0';
+	return strtol(buf, NULL, 10);
+}
+
+/* A kernel that preempts kernel code says so in its version string. */
+static bool kernel_preempts(void)
+{
+	struct utsname u;
+
+	return !uname(&u) && strstr(u.version, "PREEMPT");
+}
+
+/* The child only gets to call exec and _exit(). */
+static pid_t vfork_exec(void)
+{
+	pid_t pid = vfork();
+
+	if (pid == 0) {
+		execl("/proc/self/exe", "vfork-mm", EXECED_ARG, (char *)NULL);
+		_exit(EXIT_NO_EXEC);
+	}
+	return pid;
+}
+
+/*
+ * Same, but the child tells whoever reads from @tell who it is and waits to
+ * be told on @go. The kernel clears *@tid when the child releases the mm.
+ */
+static pid_t vfork_exec_tid(int tell, int go, int *tid)
+{
+	pid_t pid = vfork();
+
+	if (pid == 0) {
+		pid_t self = getpid();
+		char c;
+
+		*tid = self;
+		syscall(SYS_set_tid_address, tid);
+		if (write(tell, &self, sizeof(self)) == sizeof(self) &&
+		    read(go, &c, 1) == 1)
+			execl("/proc/self/exe", "vfork-mm", EXECED_ARG,
+			      (char *)NULL);
+		_exit(EXIT_NO_EXEC);
+	}
+	return pid;
+}
+
+static pid_t vfork_exit(void)
+{
+	pid_t pid = vfork();
+
+	if (pid == 0)
+		_exit(EXIT_SUCCESS);
+	return pid;
+}
+
+FIXTURE(vfork_mm)
+{
+	char *map;
+	long pages;
+	/* The clear_child_tid word of a child, shared with the helper. */
+	int *tid;
+	/* The cpu the parent and its children are on. */
+	int cpu;
+	/* The cpus the test was started on. */
+	cpu_set_t allowed;
+};
+
+FIXTURE_SETUP(vfork_mm)
+{
+	struct sched_param param = { .sched_priority = 1 };
+	cpu_set_t cpus;
+	long size;
+
+	if (!kernel_preempts())
+		SKIP(return, "Needs a kernel with preemption");
+
+	self->pages = MAPPING_SIZE / sysconf(_SC_PAGESIZE);
+	self->map = mmap(NULL, MAPPING_SIZE, PROT_NONE,
+			 MAP_PRIVATE | MAP_ANONYMOUS | MAP_NORESERVE, -1, 0);
+	if (self->map == MAP_FAILED)
+		SKIP(return, "Can't map %lu bytes", MAPPING_SIZE);
+	size = mm_size(getpid());
+	if (size < 0)
+		SKIP(return, "Can't read /proc/self/statm");
+	ASSERT_GE(size, self->pages);
+
+	self->tid = mmap(NULL, sizeof(*self->tid), PROT_READ | PROT_WRITE,
+			 MAP_SHARED | MAP_ANONYMOUS, -1, 0);
+	ASSERT_NE(self->tid, MAP_FAILED);
+
+	/* Too many cpus for the mask: the helper takes any cpu it can get. */
+	if (sched_getaffinity(0, sizeof(self->allowed), &self->allowed))
+		memset(&self->allowed, 0xff, sizeof(self->allowed));
+
+	/* The policy isn't inherited, the cpu is. */
+	self->cpu = sched_getcpu();
+	CPU_ZERO(&cpus);
+	CPU_SET(self->cpu, &cpus);
+	if (sched_setaffinity(0, sizeof(cpus), &cpus) ||
+	    sched_setscheduler(0, SCHED_FIFO | SCHED_RESET_ON_FORK, &param))
+		SKIP(return, "Can't make the parent preempt the child");
+}
+
+FIXTURE_TEARDOWN(vfork_mm)
+{
+	munmap(self->map, MAPPING_SIZE);
+	munmap(self->tid, sizeof(*self->tid));
+}
+
+TEST_F(vfork_mm, exec)
+{
+	int status;
+	pid_t pid;
+	long size;
+	int i;
+
+	for (i = 0; i < ROUNDS; i++) {
+		pid = vfork_exec();
+		/* Look before anything else. */
+		size = mm_size(pid);
+		ASSERT_GT(pid, 0);
+		kill(pid, SIGKILL);
+		ASSERT_EQ(waitpid(pid, &status, 0), pid);
+		/* It didn't exit on its own so the exec didn't fail. */
+		ASSERT_TRUE(WIFSIGNALED(status));
+		ASSERT_GE(size, 0);
+		ASSERT_LT(size, self->pages) {
+			TH_LOG("round %d: vfork() returned with the child still on the mm", i);
+		}
+	}
+}
+
+/* Take exec_update_lock of @pid for reading until it's gone. */
+static void stat_reader(pid_t pid, int ready)
+{
+	char path[64], buf[1024];
+	int fd;
+
+	snprintf(path, sizeof(path), "/proc/%d/stat", pid);
+	fd = open(path, O_RDONLY | O_CLOEXEC);
+	if (fd < 0 || pread(fd, buf, sizeof(buf), 0) <= 0 ||
+	    write(ready, "", 1) != 1)
+		_exit(EXIT_FAILURE);
+	/* Only readers that aren't ready yet keep the write end open. */
+	close(ready);
+	while (pread(fd, buf, sizeof(buf), 0) > 0)
+		;
+	_exit(EXIT_SUCCESS);
+}
+
+/*
+ * Kill whoever shows up on @tell right when it has released its mm in exec.
+ * It only stops there if it has to wait for exec_update_lock. So there are
+ * more readers of its /proc/<pid>/stat than the one cpu they share can run:
+ * most of them are preempted at any time, some of them with the lock held.
+ */
+static void killer(FIXTURE_DATA(vfork_mm) *self, pid_t parent, int tell,
+		   int go)
+{
+	struct sched_param param = { .sched_priority = 1 };
+	pid_t helper = getpid();
+	cpu_set_t cpus;
+	int ready[2];
+	int cpu, tid;
+	pid_t pid;
+	char c;
+	int i;
+
+	prctl(PR_SET_PDEATHSIG, SIGKILL);
+	if (getppid() != parent)
+		_exit(EXIT_FAILURE);
+
+	/* Any cpu the test may use but the one of the child. */
+	for (cpu = 0; cpu < CPU_SETSIZE; cpu++) {
+		if (cpu == self->cpu || !CPU_ISSET(cpu, &self->allowed))
+			continue;
+		CPU_ZERO(&cpus);
+		CPU_SET(cpu, &cpus);
+		if (!sched_setaffinity(0, sizeof(cpus), &cpus))
+			break;
+	}
+
+	if (read(tell, &pid, sizeof(pid)) != sizeof(pid) ||
+	    pipe2(ready, O_CLOEXEC))
+		_exit(EXIT_FAILURE);
+
+	for (i = 0; i < READERS; i++) {
+		pid_t reader = fork();
+
+		if (reader < 0)
+			_exit(EXIT_FAILURE);
+		if (reader == 0) {
+			prctl(PR_SET_PDEATHSIG, SIGKILL);
+			if (getppid() != helper)
+				_exit(EXIT_FAILURE);
+			stat_reader(pid, ready[1]);
+		}
+	}
+	/* A reader that dies before it's ready shows up as EOF. */
+	close(ready[1]);
+	for (i = 0; i < READERS; i++) {
+		if (read(ready[0], &c, 1) != 1)
+			_exit(EXIT_FAILURE);
+	}
+
+	/* The kernel wakes us up when it has cleared the word. */
+	if (sched_setscheduler(0, SCHED_FIFO, &param) || write(go, "", 1) != 1)
+		_exit(EXIT_FAILURE);
+	while ((tid = __atomic_load_n(self->tid, __ATOMIC_RELAXED)))
+		syscall(SYS_futex, self->tid, FUTEX_WAIT, tid, NULL, NULL, 0);
+	kill(pid, SIGKILL);
+
+	/* The readers go when we do. */
+	for (;;)
+		pause();
+}
+
+/*
+ * A child that is killed in exec after it has released the mm doesn't get to
+ * switch to a new one. It leaves the mm when it exits.
+ */
+TEST_F(vfork_mm, exec_killed)
+{
+	pid_t parent = getpid();
+	int tell[2], go[2];
+	pid_t pid, helper;
+	int nomm = 0;
+	int status;
+	long size;
+	int i;
+
+	for (i = 0; i < ROUNDS; i++) {
+		ASSERT_EQ(pipe2(tell, O_CLOEXEC), 0);
+		ASSERT_EQ(pipe2(go, O_CLOEXEC), 0);
+		*self->tid = 1;
+
+		helper = fork();
+		ASSERT_GE(helper, 0);
+		if (helper == 0) {
+			close(tell[1]);
+			close(go[0]);
+			killer(self, parent, tell[0], go[1]);
+		}
+		close(tell[0]);
+		close(go[1]);
+
+		pid = vfork_exec_tid(tell[1], go[0], self->tid);
+		/* Look before anything else. */
+		size = mm_size(pid);
+		ASSERT_GT(pid, 0);
+		/* The helper may still kill the child so it goes first. */
+		kill(helper, SIGKILL);
+		ASSERT_EQ(waitpid(helper, NULL, 0), helper);
+		kill(pid, SIGKILL);
+		ASSERT_EQ(waitpid(pid, &status, 0), pid);
+		close(tell[1]);
+		close(go[0]);
+		ASSERT_TRUE(WIFSIGNALED(status));
+		ASSERT_GE(size, 0);
+		ASSERT_LT(size, self->pages) {
+			TH_LOG("round %d: vfork() returned with the child still on the mm", i);
+		}
+		if (!size)
+			nomm++;
+	}
+	if (!nomm)
+		SKIP(return, "The child was never killed before it got to the new mm");
+}
+
+TEST_F(vfork_mm, exit)
+{
+	int status;
+	pid_t pid;
+	long size;
+	int i;
+
+	for (i = 0; i < ROUNDS; i++) {
+		pid = vfork_exit();
+		/* Look before anything else. */
+		size = mm_size(pid);
+		ASSERT_GT(pid, 0);
+		ASSERT_EQ(waitpid(pid, &status, 0), pid);
+		ASSERT_TRUE(WIFEXITED(status));
+		ASSERT_EQ(size, 0) {
+			TH_LOG("round %d: vfork() returned with the child still on the mm", i);
+		}
+	}
+}
+
+int main(int argc, char **argv)
+{
+	if (argc == 2 && !strcmp(argv[1], EXECED_ARG)) {
+		for (;;)
+			pause();
+	}
+	return test_harness_run(argc, argv);
+}

-- 
2.53.0


