Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 94D18606A68B
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 21:00:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ev2pdbhd
Received: by kanga.kvack.org (Postfix)
	id 052666B05D1; Mon,  7 Dec 2026 15:59:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 002316B05D2; Mon,  7 Dec 2026 15:59:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E337D6B05D3; Mon,  7 Dec 2026 15:59:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 912FB6B05D1
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:59:49 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id B9124160988
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:59:43 +0000 (UTC)
X-FDA: 85518403446.05.063D703
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id EB697140003
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:59:41 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ev2pdbhd;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796677182;
	b=UdxkFbmd52FMeC2Bzr1I8imzS0hFSiz3Jik7yzOfruJv6ZjJg9t00L1g/9io+4mFhIgMAf
	CTh5dwoNL9vz7peQ0gPcBG/sZoPobJ12zfxVOkbYMIYGy4352g0lNW/DHKkflnO+FnNcaD
	jCdD5MiUzHi8tGmfEjycudU8EOfQhYo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796677182;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KM+MwALKu07SXh36troP57i2FziZond5PxN/gCFTzkk=;
	b=4vSYxZIG5hGRJ4T/nDXsCsOi9c3Xwjaq6DfGEuIEqh36uye/98UPaDe9NUoWQov6+E2T67
	SUR+P9gq1PI6Nqfzqt4ngtJXQbL22DZyGz3n0PzsLlIG9cpSUYK32++a/8egdLoU7GrbeP
	oBV68m4N53P5c1aJPlmnu3gmaIEvY24=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ev2pdbhd;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 20B4C4526E;
	Mon,  7 Dec 2026 20:59:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E3B81F00A04;
	Mon,  7 Dec 2026 20:59:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677181;
	bh=KM+MwALKu07SXh36troP57i2FziZond5PxN/gCFTzkk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Ev2pdbhdM/YYLJZM/TrRBBuzWz/l/gcaWASC6s4OFf3S3mpovMmdMdWfn2Yu7YJqY
	 eV+HP1kJ7i9VFJpl6dj1nT5WvaYK3p6ar5Apq1DvClxq57pnGN6/ux0CJNVOP8EzPP
	 CLkyMRm5g/r2Yjfh/yweWainu3gJ4EXtx+qh9eLPrgEvUmPTdoUG2Q/2Q5Xoi/LM7y
	 HLAxgev9TwXsaJxVIhKH8lLmfy9j+AbkxZUF5cgP420RJjiEYlTxdm//y64VVJxOc1
	 v55EGmw+su6fNE9vXE2DFQcrnhDwj2F7lQTHjTyTT9ejvSn++h7KYAKrz9oPl38tn5
	 E6JUdD0OoR3jA==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 07 Dec 2026 21:57:26 +0100
Subject: [PATCH RFC v2 21/21] selftests/exec: test when a vfork() parent is
 woken up
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-work-exec-update_lock-v2-21-74de97910ece@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=12229; i=brauner@kernel.org;
 h=from:subject:message-id; bh=hKHNfpn2geDLf4ROJ3OZAKv4I5DzT+NQbSyIKs+6leA=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFx3dGt8SqrnjHYOXntmvznt5cK6RIjWlVsMA3
 BMB06eT7OmJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxcd3QAKCRCOsFbVPuyx
 Lf0bEACheAyisGDdm0rQ9RXRPVuq89vBRPgZWiDxMqpq6xX3Ug8MTj2UdM9oCGC2Y9RQ3bZoc60
 FL+KoyRhNBrhiHlcxVP2CA883lI+dv6XM48UpAZng/fRqsPn16h/TszwXeDmkwXG3PLTNQY67Xp
 mG7hWn51pIoqlG4ma1xrEwFjf0CgFcEOtZ+1HLB3L+JitF9m76JsismQZ1YuyAaFr8GiQ2CV1mR
 xX+7jrYNlex76oBtE1KSpDk9so7aqtd6l/pxc4AkdfmxO+BO0n1wNtGiP2ASY8DIdKGTqgUuS68
 kWHl2dVadYChQlDBY2s8ZEFjkT3gebWXtaoEsV6XLAeqTGe3e/l03BeTnEp25dLzpyt5C2XdjAe
 iMRFmLi98cjunh2BIJ6nNEIEFJU6Dgd7cObHewMg8hAq7QNUm6E4gFdUmwnEf6Brep154Gb5fvi
 pf+8K0Gk3U6Lh9QCVicqS+TcAlnB6qQA+qmk7/Gs/82YrNJlkJoqwmHTpQFGZhDGXBmfuPlhwC9
 +lEkNgFy4MbO06GL5yMfN2VpH1fCMDZjSqkd16JVFNSW9Fd+zHGW6ItHqvvgDDtszBKU1FBYI/G
 SJHhVgOXqjXozcrd5EomODCoHzdza0KNqyuBmnDUj3wBm26wloQ0LlQ92c6+N/JTtF8iBXJoJ3N
 +6u8IhLxHTQv5dA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 6z4m8biqudtp5wiwrh9ae386rps65u6d
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: EB697140003
X-HE-Tag: 1796677181-889437
X-HE-Meta: U2FsdGVkX19oU0GdxGa3b+2TyNs/zr5XTHT46uSgd7DMliQu2+rIybS2Db5wlv99PX88vz5wNfJt9pfVt+fIEMN8jCu1wnOGQptLtP/MKIvtlM5WN7e3Ce4s60768TifFglm3W/PP+soVIVRoCdsNm7hOb0mNny3hoUbSWJYz412rnKaA+Kyv2WqsDqyNsfWd3KxwWfH59crY5EJkLy82NCkGtXPvgC56ffWcbRV2bc6alJuwqHom/j6i1BZ0+O9A8vpRNcyoN+GEH/KXpHzqlWcuwEsEqvLZUL+gFzugIP5VtdcBuDPFlT7JnebUwjj2RsUfGlN92qGDvEaOPgoVxL7wxsjYl9SYKaBPKl2w+zHO58PmtR0WSrqz9ZXhOcMHe+qjqBLoLsnGM6gfcXWDXVKKZD6YXt6PYeDLD/L+iysdk4KlebL2HjnpPX629ig2ATodTaZOx3NUkMXFKzvrAhWLW5s1q1nZt0sZGbq4GndseU8XGvjypXEfIzSra+yOsAmDRhhCCMysH08rSu8NeB8tYGEP0acHTyjaw0l4IUGpL5sFEBcMwsTjrLlqxEU8pFVcnA7Pmwb9NBDIHXHrUZt5TvpSRDxPDoUgkrVURI3tBB7enwhQd+C87FipkFXMZxWQovUsxZ0UWNbyVnLCsMgPVAYCHdS1zpnKizIa/rkf45nacP0zebrmC7nsmcXsquz5ZP2gihpPLefW62d9rf4yOACXXRT14tWmAezTwU/C1Dj6YmVX7+fEWlfvY3bhJFjRq3uJCp9vMd9ZMQ1OwOlt5Wg9JpT3q491g6MtpVoiaAO4BxFbx9/hlHBNv6kesyL+aLMZ8Ae9xrEIY9vB3tPY0t/aQWQMMlBLablPSFtJp0ljjq3YiMr4gshb6sR3DcO8d//3GxCoVYd5QEyt1husu1o1hCgwXRACjFX+40TJJT5fsKfn1hNk8DECUiB7Z6v0lOZLgE8UPuWjuM
 Tp0wSovJ
 JcHuqT/W5pv8zFpiPjNZASK2GCoJbqXv3fyKhcEQaHuFqtcsLmAgj3WyKZ3K4ejVs40by1v8mkkw8UZ9aojKYtMyyXa5QpjhnYrLvQiJATRa3/u1hO0ha+lzRO0U+V+hXwmotj48uWQIFiZ98Q3L1XhQ6nz/iZLbnO9AzlLFrZaSCPHzXEHlZXpPAr9VRxkbfkPvUzfvtgH4kogZg87NGO2tLz+TB1XsLibRHdq/lJB9VE4RLe1aHZRhdC4rRVJ0k8DZoVWFz9kF4inXPlGW5qqTY1g/sEo0SDsVcilotQ6PF9z6wHzCOuiiPkgxT1DchlPvA+Xl2IiqnQNyjVH19mjWWRQF3oMcWw0Ea1orjRj/eFmBH0PI1oT6vF+Hh0mnoCQd1tI9Qxm9CACcYRur1wry5RSmX+3SuXcYLYwV5AEVrFhjGOUb580xePqAeFMMtz2tSpTYryzF+Z6+veskcaUtoq9oJKj4x4hmXKuhISUGzMvXlRXX94YxVHA==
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
 tools/testing/selftests/exec/vfork-mm.c | 363 ++++++++++++++++++++++++++++++++
 3 files changed, 365 insertions(+)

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
index 000000000000..43cdae8e1e7b
--- /dev/null
+++ b/tools/testing/selftests/exec/vfork-mm.c
@@ -0,0 +1,363 @@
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
+		kill(pid, SIGKILL);
+		ASSERT_EQ(waitpid(pid, &status, 0), pid);
+		kill(helper, SIGKILL);
+		ASSERT_EQ(waitpid(helper, NULL, 0), helper);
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


