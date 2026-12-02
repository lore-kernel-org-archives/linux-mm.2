Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E1983606A32D
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 00:28:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=sXFgYCWa
Received: by kanga.kvack.org (Postfix)
	id 230A36B060B; Tue,  1 Dec 2026 19:28:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1BC7C6B060E; Tue,  1 Dec 2026 19:28:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 034626B0611; Tue,  1 Dec 2026 19:28:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 8FB9F6B060B
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:28:10 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 052001A013B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 00:28:10 +0000 (UTC)
X-FDA: 85497155940.23.63793EB
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	by imf26.hostedemail.com (Postfix) with ESMTP id 75F3E140003
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 00:28:08 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=efficios.com header.s=smtpout1 header.b=sXFgYCWa;
	dmarc=pass (policy=none) header.from=efficios.com;
	spf=pass (imf26.hostedemail.com: domain of mathieu.desnoyers@efficios.com designates 158.69.130.18 as permitted sender) smtp.mailfrom=mathieu.desnoyers@efficios.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796171288;
	b=v5/qIs1u1xsoraIYH86EnG2NdN/dughbVtQjIpzSgOA4PeKsy0gRW5R6/pnwgRbsXTAJSb
	mognL94jjljUGp0HQQdIkXhfXpSe92psndqNOXzmOsapP7ErR61uQ8rOxgwqs0aEsVLl8X
	7HjxBzxlJuMKZqojMo0NMsMKBUo/KWw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796171288;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sSkFJZ2/tZUylqfuNfwfhE4TQIHz01EwfuOfnUqB2jo=;
	b=CprWTrcKIiA0b2x2TjPnM8QKH/2wVuzjtV8vEgl4kUlal9hmE2Bk2kDt0iMct6OF4t+nmv
	Sp92S+D/HMJjzyrJzvwLj6DNaDdgSDAPqtNASu2Vr6I2w9dXKtztNB/PN1S0NbA57m0Dyi
	5I7MiAkmXM4L+mv7h36sGgg8pcJ+3M0=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=efficios.com header.s=smtpout1 header.b=sXFgYCWa;
	dmarc=pass (policy=none) header.from=efficios.com;
	spf=pass (imf26.hostedemail.com: domain of mathieu.desnoyers@efficios.com designates 158.69.130.18 as permitted sender) smtp.mailfrom=mathieu.desnoyers@efficios.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1796171287;
	bh=sSkFJZ2/tZUylqfuNfwfhE4TQIHz01EwfuOfnUqB2jo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=sXFgYCWabJzHcwBhoy2FJMM61tDIoz9DibVC91Yu9YNmRUgWRVsfefBRRyrgYFhP3
	 8bHvxnp9uKNKMI58IwJjQRxWrjPXRxTitLamg+PUoEwD1+C4EKKqvmi6pnSGa/u1Hi
	 JCTFVgBxHCMQATjxu9fX6MNj/3D77LxSyByyRHbaQFVPTKTQg+jrEjBIXFO+ZLXbza
	 ai2Fk6D87cjV9Xph18HCpy5o1dbqRD3gpRT/IX2oLV40k79eowA5PUydhPz0yP5evd
	 j9sFK6Qsy3k2986am4p/Kf1AZHIe4pf9oLbQsa22jG+tx1WgnUIsZOWWKjsLIYZg5G
	 TLqqN45G7PjQA==
Received: from thinkos.internal.efficios.com (unknown [IPv6:2606:6d00:100:4000:cacb:9855:de1f:ded2])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jfJWW18L0zYym;
	Tue, 01 Dec 2026 19:28:07 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: tglx@kernel.org,
	peterz@infradead.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	mingo@redhat.com,
	juri.lelli@redhat.com,
	vincent.guittot@linaro.org,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	paulmck@kernel.org,
	boqun@kernel.org,
	shuah@kernel.org,
	kees@kernel.org,
	viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	oleg@redhat.com,
	bestswngs@gmail.com,
	xmei5@asu.edu,
	xujiakai24@mails.ucas.ac.cn,
	linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	kmehltretter@gmail.com
Subject: [PATCH v2 05/13] selftests/rseq: Test the concurrency ID after a failed execve
Date: Tue,  1 Dec 2026 19:27:53 -0500
Message-ID: <3b7636559d5a0bd76d360bc635a7d9c6af8c084a.1796169827.git.mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796169827.git.mathieu.desnoyers@efficios.com>
References: <cover.1796169827.git.mathieu.desnoyers@efficios.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: dpn3xiiwyminpcxa9m67u6ckcy7fxgkf
X-Rspamd-Queue-Id: 75F3E140003
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796171288-667989
X-HE-Meta: U2FsdGVkX1/FTY36pQpsid0cln/o8OtwczyKPWz19JhPgGAjKG7EKLliYzfB8Vv9GEsDEHJiFneceIPXSbXGRMpMI5EHyIHX8Bk32hwYjGurtyX6QnEo9uoc1CXHzH4gmppmlETQJcTFkx0VZsE07sTmZg7Lxqj8U/6pjFFgT1drFIxQVj8SgtixCD4CoZrxiGJut0SOzgTHABk8aM49Lwe+guspy/irJ2vG6U41ZVb5/EUtDQLsiqF2sQcLv5vPPVdI31s96F6Pe5BZD15/e3F3YGH7Z55mrhSbVkLjXSsDGcmX0u+s+1xvaEsDyd+YixHhIYIqetMSnMl0AmP1i6SNbLTLIE7+JlQHgiVlPBdVsfmjR8fxeE7gYBcUtmatv627XbynbimWkS1kGO92ODWMApRvNiqzViqhw9vzEOyse9A+a/CeuGD9iGgxsqsPxwM1fB0Va+f72+vA24IqMV/5uuuGcaeX59GuInMEbPbSU4rOXj9tG5u4rOsoY8mmPmGAMKl14XYE8sFwXfFwewJYUk030dyuZh8xyCnFGyU/FQL8eGFwXmd00xqBO+nfrJktJ0zk89GV5Gc82yWxExnF98tTaW0sg5r5ixhESCdgCA0gp7APDOUOEXYXglws11ePpv7fnjaURYtSohYn1j6Hy3NCKasV/ZqVNUdTi+x/dLp3xz7NB3VHSEtn9xa1sYlPS2zNkj0eocuueYmfGwnGGGcH8ucsTSeBl5iJ4XF4O0uzN9ltQbEDXckBwwvcbouOcSceaYa3WajEOMUinOJ/6tGec4uLQ7JNaMOFypKQHradz8gIwUxbispTfSlITdOsxMg3kdrB1DS+6DyqVARngRlF7RZhz/RvBxfkapJtynnVxTZHWk0wngmLbV5LWtfcLK0nnBO54V7qf8KGRFxsv9ePQvun68lMVMRRPA4tRjkNfZVDzYzezDTafp0dIP2ujj0JW5TUl6Pa0c1
 74MRETwz
 Yj1vwTf8+ZzbFzLnDAkmSh/5SoDwW54O/y4xsqSDoK5mH+RsbiEk5dvHAfe3CVNiQ7Q7I7LLvlxRHjkYeFA5Sba0kQ+X0QBxmOOfwkgApaHDJwAqizY4QdAhbjAbadqnVL8AsX/GLd1rlkUqneOruxZmD6A7tp/pPwO2KaB0NvdWZUlmKk5VBXuUOjyE1KTPiRVOHpJeUw3aA8ZgDa8Kpq0d15dkw02KTbU5oMRtVEMnKBzujNwws7xgOTOS0qkDRGK/JjPCxUxIJaaKuYsrLMoz/dLxi+xwa2IA866daBwXggbqsBHJR/MlmhwyzZEix4tHX54ym3605gOrA/+Z7qjDFhi5bqFn3+i+RLdyUn/w3ZaY8keYRxegKm3397w9Vs4XKBglxVXhXu5pXXrRhZ/CO3/btfUbTMyT3UGOh9IHJZbFUKJ5eETHd19qY5fa0G+kSVNq7Joyk1KpNKJr1aHYdp7rJyQzU/3pX345vvh+zTWJCTjd9dqQ1LThRtqXooAhI
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A failed execve() returns to user space in the same mm. The mm_cid that
the task reads there must be a valid ID. No test checks this.

In per CPU mode, the CPUs own the CIDs of the mm, not the tasks. A task
that joins the CID management of the mm then gets no CID. It takes the
CID of its CPU when it is scheduled in. On tip sched/urgent, a failed
execve() makes the task leave the CID management of its mm and join it
again. The task then returns to user space before it is scheduled in
again, and reads an mm_cid of 0x80000000.

Add mm_cid_execve_test. Its main thread calls execve() on a file that no
binfmt handler recognises, while four other threads run. The call fails
with ENOEXEC before de_thread() kills the other threads. The main thread
reads its mm_cid after each call. The value must stay below the number
of possible CPUs, the only bound. The kernel also aims at a value below
the number of allowed CPUs. That is a target: the test prints a note
when it misses it, and does not fail.

Per CPU mode needs more threads than the mm has CIDs. The allowed CPUs
of an mm only grow. So the test narrows its affinity to two CPUs before
it forks the process under test. Five threads are then enough on any
machine.

On tip sched/urgent, the test fails on guests with 2 to 64 CPUs:

  mm_cid 2147483648 (0x80000000) after a failed execve, round 0 of 100
  not ok 1 mm_cid after a failed execve

It passes after "sched/mmcid: Move the execve() hooks into exec_mmap()".

Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
---
 tools/testing/selftests/rseq/.gitignore       |   1 +
 tools/testing/selftests/rseq/Makefile         |   3 +-
 .../selftests/rseq/mm_cid_execve_test.c       | 319 ++++++++++++++++++
 3 files changed, 322 insertions(+), 1 deletion(-)
 create mode 100644 tools/testing/selftests/rseq/mm_cid_execve_test.c

diff --git a/tools/testing/selftests/rseq/.gitignore b/tools/testing/selftests/rseq/.gitignore
index 9b6eb6c3922f..1d94aaf15f4e 100644
--- a/tools/testing/selftests/rseq/.gitignore
+++ b/tools/testing/selftests/rseq/.gitignore
@@ -9,6 +9,7 @@ param_test_compare_twice
 param_test_mm_cid
 param_test_mm_cid_benchmark
 param_test_mm_cid_compare_twice
+mm_cid_execve_test
 syscall_errors_test
 slice_test
 legacy_check
diff --git a/tools/testing/selftests/rseq/Makefile b/tools/testing/selftests/rseq/Makefile
index aba6317f6cb8..ee40f80c079c 100644
--- a/tools/testing/selftests/rseq/Makefile
+++ b/tools/testing/selftests/rseq/Makefile
@@ -19,7 +19,8 @@ LDLIBS += -lpthread -ldl
 OVERRIDE_TARGETS = 1
 
 TEST_GEN_PROGS = basic_test basic_percpu_ops_test basic_percpu_ops_mm_cid_test \
-		 param_test_benchmark param_test_mm_cid_benchmark
+		 param_test_benchmark param_test_mm_cid_benchmark \
+		 mm_cid_execve_test
 
 TEST_GEN_PROGS_EXTENDED = librseq.so \
 	param_test \
diff --git a/tools/testing/selftests/rseq/mm_cid_execve_test.c b/tools/testing/selftests/rseq/mm_cid_execve_test.c
new file mode 100644
index 000000000000..1a27494297bc
--- /dev/null
+++ b/tools/testing/selftests/rseq/mm_cid_execve_test.c
@@ -0,0 +1,319 @@
+// SPDX-License-Identifier: LGPL-2.1
+/*
+ * Check the concurrency ID that a thread reads after a failed execve(2).
+ *
+ * A failed execve(2) returns to user space in the same mm. The other
+ * threads still use CIDs of that mm. The mm_cid that the task reads must
+ * be a valid ID: below the number of possible CPUs. The kernel also aims
+ * at an ID below the number of allowed CPUs. That is a target: the test
+ * prints a note when it is missed.
+ *
+ * Before "sched/mmcid: Move the execve() hooks into exec_mmap()", the task
+ * left the CID management of the mm in execve(2) and joined it again on
+ * failure. In per CPU mode, it then returned to user space with no CID, and
+ * read 0x80000000.
+ *
+ * Per CPU mode needs more threads than the mm has CIDs. The number of CIDs
+ * follows the union of the allowed CPUs of the threads, which only grows.
+ * The affinity is therefore narrowed before the fork(2) that creates the
+ * process under test. A few threads are then enough on any machine.
+ */
+
+#define _GNU_SOURCE
+#include <errno.h>
+#include <limits.h>
+#include <pthread.h>
+#include <sched.h>
+#include <stdbool.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/stat.h>
+#include <sys/wait.h>
+#include <unistd.h>
+
+#include "rseq.h"
+#include "kselftest.h"
+
+#define NARROW_CPUS	2
+#define THREADS		4
+#define ROUNDS		100
+
+/* Exit status of the process under test. */
+#define CHILD_PASS	0
+#define CHILD_FAIL	1
+#define CHILD_SKIP	2
+#define CHILD_ERROR	3
+
+static int stop;
+static int nr_possible;
+
+/*
+ * Stay alive as a user of the CIDs of the mm until stop is set. A thread
+ * needs no rseq area for that.
+ */
+static void *waiter(void *arg)
+{
+	while (!RSEQ_READ_ONCE(stop))
+		(void)sched_yield();
+	return NULL;
+}
+
+/* Join @t. Return 0, or the error number after reporting it. */
+static int join_thread(pthread_t t)
+{
+	int err = pthread_join(t, NULL);
+
+	if (err)
+		fprintf(stderr, "pthread_join: %s\n", strerror(err));
+	return err;
+}
+
+/* Remove @path. Return 0, or -1 after reporting the error. */
+static int remove_file(const char *path)
+{
+	if (unlink(path)) {
+		fprintf(stderr, "unlink %s: %s\n", path, strerror(errno));
+		return -1;
+	}
+	return 0;
+}
+
+/*
+ * Return the directory of the test's executable, stored in @buf. Return "."
+ * if it cannot be read.
+ */
+static const char *test_dir(char *buf, size_t len)
+{
+	ssize_t n = readlink("/proc/self/exe", buf, len - 1);
+	char *slash;
+
+	if (n <= 0)
+		return ".";
+	buf[n] = '\0';
+	slash = strrchr(buf, '/');
+	if (!slash)
+		return ".";
+	*slash = '\0';
+	return slash == buf ? "/" : buf;
+}
+
+/*
+ * Create a file that no binfmt handler recognises, and leave its path in
+ * @path. execve(2) on it fails with ENOEXEC in bprm_execve(), before
+ * begin_new_exec() kills the other threads. A path that does not exist
+ * would fail before bprm_execve(). Before "sched/mmcid: Move the execve()
+ * hooks into exec_mmap()", bprm_execve() called the CID hooks.
+ *
+ * The directory must allow execution, so try the directory of the test
+ * first, then /tmp. Run execve(2) once to check for ENOEXEC. Return 0 on
+ * success, or -1.
+ */
+static int make_unknown_format_file(char *path, size_t len)
+{
+	char self[PATH_MAX];
+	const char *const dirs[] = { test_dir(self, sizeof(self)), "/tmp" };
+	static const char junk[] = "not a binary of any known format\n";
+	unsigned int i;
+
+	for (i = 0; i < ARRAY_SIZE(dirs); i++) {
+		char *const av[] = { path, NULL };
+		bool written;
+		int fd;
+
+		snprintf(path, len, "%s/mm_cid_execve_test.XXXXXX", dirs[i]);
+		fd = mkstemp(path);
+		if (fd < 0)
+			continue;
+		written = write(fd, junk, sizeof(junk) - 1) == (ssize_t)sizeof(junk) - 1 &&
+			  !fchmod(fd, 0755);
+		/* An open file would make execve(2) fail with ETXTBSY. */
+		if (close(fd) || !written) {
+			remove_file(path);
+			continue;
+		}
+		if (execve(path, av, NULL) == -1 && errno == ENOEXEC)
+			return 0;
+		remove_file(path);
+	}
+	return -1;
+}
+
+/*
+ * The process under test. Start THREADS threads on a narrow set of CPUs.
+ * Then fail execve(2) in a loop and read the mm_cid after each call.
+ * Return a CHILD_* status.
+ */
+static int run_child(void)
+{
+	pthread_t thread[THREADS];
+	char path[PATH_MAX];
+	unsigned int nr_allowed, worst = 0;
+	cpu_set_t mask;
+	int i, err = 0, started = 0, ret = CHILD_PASS;
+
+	/* The kernel aims at IDs below the allowed CPUs: a target. */
+	if (sched_getaffinity(0, sizeof(mask), &mask)) {
+		fprintf(stderr, "sched_getaffinity: %s\n", strerror(errno));
+		return CHILD_ERROR;
+	}
+	nr_allowed = CPU_COUNT(&mask);
+
+	if (make_unknown_format_file(path, sizeof(path))) {
+		fprintf(stderr, "no directory to run an unknown format file from: %s\n",
+			strerror(errno));
+		return CHILD_SKIP;
+	}
+
+	for (i = 0; i < THREADS; i++) {
+		err = pthread_create(&thread[i], NULL, waiter, NULL);
+		if (err)
+			break;
+		started++;
+	}
+	if (started < THREADS) {
+		fprintf(stderr, "pthread_create: %s\n", strerror(err));
+		ret = CHILD_ERROR;
+		goto out;
+	}
+
+	for (i = 0; i < ROUNDS; i++) {
+		char *const av[] = { path, NULL };
+		unsigned int cid;
+
+		if (!execve(path, av, NULL)) {
+			fprintf(stderr, "execve(%s) succeeded, expected ENOEXEC\n", path);
+			ret = CHILD_ERROR;
+			goto out;
+		}
+		if (errno != ENOEXEC) {
+			fprintf(stderr, "execve(%s): %s, expected ENOEXEC\n",
+				path, strerror(errno));
+			ret = CHILD_ERROR;
+			goto out;
+		}
+		cid = rseq_current_mm_cid();
+		if (cid > worst)
+			worst = cid;
+		/* The number of possible CPUs is the only bound. */
+		if (cid >= (unsigned int)nr_possible) {
+			fprintf(stderr, "mm_cid %u (0x%x) after a failed execve, round %d of %d\n",
+				cid, cid, i, ROUNDS);
+			ret = CHILD_FAIL;
+			goto out;
+		}
+	}
+	fprintf(stderr, "%d threads, %d failed execve, largest mm_cid %u, %d possible CPUs%s\n",
+		started + 1, ROUNDS, worst, nr_possible,
+		worst >= nr_allowed ? ", reaches the number of allowed CPUs" : "");
+out:
+	RSEQ_WRITE_ONCE(stop, 1);
+	for (i = 0; i < started; i++) {
+		if (join_thread(thread[i]) && ret == CHILD_PASS)
+			ret = CHILD_ERROR;
+	}
+	if (remove_file(path) && ret == CHILD_PASS)
+		ret = CHILD_ERROR;
+	return ret;
+}
+
+static int read_nr_possible(void)
+{
+	int first, last, total = 0;
+	char sep;
+	FILE *f;
+
+	f = fopen("/sys/devices/system/cpu/possible", "r");
+	if (!f)
+		return -1;
+	/* A list of ranges: "0-63" or "0,2-5". */
+	while (fscanf(f, "%d", &first) == 1) {
+		last = first;
+		sep = '\n';
+		if (fscanf(f, "%c", &sep) == 1 && sep == '-') {
+			if (fscanf(f, "%d", &last) != 1)
+				break;
+			if (fscanf(f, "%c", &sep) != 1)
+				sep = '\n';
+		}
+		total += last - first + 1;
+		if (sep != ',')
+			break;
+	}
+	fclose(f);
+	return total;
+}
+
+/* Keep the first @nr CPUs of @src in @dst. */
+static int narrow_cpus(cpu_set_t *dst, const cpu_set_t *src, int nr)
+{
+	int cpu, taken = 0;
+
+	CPU_ZERO(dst);
+	for (cpu = 0; cpu < CPU_SETSIZE && taken < nr; cpu++) {
+		if (!CPU_ISSET(cpu, src))
+			continue;
+		CPU_SET(cpu, dst);
+		taken++;
+	}
+	return taken;
+}
+
+int main(void)
+{
+	cpu_set_t allowed, narrow;
+	int status = 0;
+	pid_t child;
+
+	ksft_print_header();
+	ksft_set_plan(1);
+
+	if (!rseq_available())
+		ksft_exit_skip("rseq is unavailable\n");
+	/* glibc before 2.35 registers no rseq area. */
+	if (rseq_register_current_thread())
+		ksft_exit_fail_msg("rseq_register_current_thread: %s\n", strerror(errno));
+	if (!rseq_mm_cid_available())
+		ksft_exit_skip("the rseq mm_cid field is unavailable\n");
+	if (sched_getaffinity(0, sizeof(allowed), &allowed))
+		ksft_exit_fail_msg("sched_getaffinity: %s\n", strerror(errno));
+	nr_possible = read_nr_possible();
+	if (nr_possible <= 0)
+		ksft_exit_skip("cannot read the possible CPUs\n");
+	if (!narrow_cpus(&narrow, &allowed, NARROW_CPUS))
+		ksft_exit_skip("no CPU to run on\n");
+
+	/*
+	 * Narrow before the fork(2). The mm of the child starts with these
+	 * allowed CPUs, and a later narrowing does not shrink them.
+	 */
+	if (sched_setaffinity(0, sizeof(narrow), &narrow))
+		ksft_exit_skip("sched_setaffinity: %s\n", strerror(errno));
+	child = fork();
+	if (!child)
+		_exit(run_child());
+	if (child < 0)
+		ksft_exit_fail_msg("fork: %s\n", strerror(errno));
+	if (sched_setaffinity(0, sizeof(allowed), &allowed))
+		ksft_exit_fail_msg("sched_setaffinity: %s\n", strerror(errno));
+	if (waitpid(child, &status, 0) != child)
+		ksft_exit_fail_msg("waitpid: %s\n", strerror(errno));
+	if (!WIFEXITED(status))
+		ksft_exit_fail_msg("the process under test was killed by signal %d\n",
+				   WTERMSIG(status));
+
+	switch (WEXITSTATUS(status)) {
+	case CHILD_PASS:
+		ksft_test_result_pass("mm_cid after a failed execve\n");
+		break;
+	case CHILD_SKIP:
+		ksft_test_result_skip("mm_cid after a failed execve\n");
+		break;
+	case CHILD_FAIL:
+		ksft_test_result_fail("mm_cid after a failed execve\n");
+		break;
+	default:
+		ksft_exit_fail_msg("the process under test failed to run\n");
+	}
+	ksft_finished();
+}
-- 
2.47.3


