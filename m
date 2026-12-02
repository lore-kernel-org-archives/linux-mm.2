Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 291E1606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 00:28:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=qxiqQj/9
Received: by kanga.kvack.org (Postfix)
	id 6C4BC6B0612; Tue,  1 Dec 2026 19:28:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 69CEB6B0613; Tue,  1 Dec 2026 19:28:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4EE556B0619; Tue,  1 Dec 2026 19:28:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 15FF36B0613
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:28:11 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 5D15CA015D
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 00:28:11 +0000 (UTC)
X-FDA: 85497155982.01.AAA722C
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	by imf15.hostedemail.com (Postfix) with ESMTP id D5ACAA0011
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 00:28:09 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=efficios.com header.s=smtpout1 header.b="qxiqQj/9";
	dmarc=pass (policy=none) header.from=efficios.com;
	spf=pass (imf15.hostedemail.com: domain of mathieu.desnoyers@efficios.com designates 158.69.130.18 as permitted sender) smtp.mailfrom=mathieu.desnoyers@efficios.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796171290;
	b=1UD8tFD3YYkWELIxnFZCWFm1uX94j0XNvMd5sIJGzP3k0jFbnwjgzeWyWjDgeYg95FPjdf
	5ylZMtRV96eF8vAZwR396OGRu0fcD4dtrakcRsBk1hbXNPtRYgWukuOGZJ7W82cfgCS6bY
	PbAYS2m/6jeuso809572C3aMTq+tKao=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796171290;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6DY/Vint/vVt5JKvu1lopTdaVgw7RkEmliQfwm5Rf5U=;
	b=yAQ/x+GZgbdxnUzKaTP2JyCYIue8klmihQitN3ylYPMhJDFwV5Af20AdrkgpcOg7G+idEG
	+TWQfJH0OQGbW6bx6chDf51euuI6cnurLp01FpI67+hZczm5m0g0fyd+qrkD3GCyR3ktTy
	boSkIMylxNJMOeT65WJ6A4fQogKpMFc=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=efficios.com header.s=smtpout1 header.b="qxiqQj/9";
	dmarc=pass (policy=none) header.from=efficios.com;
	spf=pass (imf15.hostedemail.com: domain of mathieu.desnoyers@efficios.com designates 158.69.130.18 as permitted sender) smtp.mailfrom=mathieu.desnoyers@efficios.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1796171289;
	bh=6DY/Vint/vVt5JKvu1lopTdaVgw7RkEmliQfwm5Rf5U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=qxiqQj/9dhcYodj1KII+7+ADJ1KtSuxvbntSrmhGI1zzOlAswkISdrEyIh56mob1y
	 VjKANmyFNkzn//WeF6IDjRYWykMSXgzZzXAc7X4/Wefzu25ox56R2tmiog6jQk7BXj
	 ZO7E4Sl7I7EE59ZjpLBLbbdRRTygTW5vocDy2My/Wp3510zz5zIyuJVK5t+65nOmmM
	 WWrEAB8ShhpyBAd8EQHXLNSXC/k8hqnh8uQBJRIu/T6IU/GkhjAfKyQTdKK5iLKDp9
	 d3ku0GCY5c+tNMMvVrxcJdttdrwxrSPLEEVTlyVZEZR79dL0TJoBYShpimnY+7aCsz
	 l9FjqcxLBPtwg==
Received: from thinkos.internal.efficios.com (unknown [IPv6:2606:6d00:100:4000:cacb:9855:de1f:ded2])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jfJWY13lCzYkM;
	Tue, 01 Dec 2026 19:28:09 -0500 (EST)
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
Subject: [PATCH v2 11/13] selftests/rseq: Test the last user after an affinity change during execve
Date: Tue,  1 Dec 2026 19:27:59 -0500
Message-ID: <5a475e60a2f8e3d94f91d2d8f3ed27bab66cb6cc.1796169827.git.mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796169827.git.mathieu.desnoyers@efficios.com>
References: <cover.1796169827.git.mathieu.desnoyers@efficios.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: x1amcjiqjo9hysnkodke91d375ss4gd5
X-Rspamd-Queue-Id: D5ACAA0011
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796171289-254381
X-HE-Meta: U2FsdGVkX194tBos/nslkfCyhzRwnzn8sV4IXqbvJXCQbcgQZcowfCxnQjhiTV+eOYf04GGZQrpp+EKapXT9y/HxV/+GARq++atlL2knm5ILUi3BefZkT+yeMLtJSBla+Amuf9o45A+cuLSgATamBrN+xU6RDmQSOGRu5sBm573fdEKmIrE68ona3/EWwjRmlEcWRdiH/vmEgkdw44zANcecKw1hb5WJWrIvDpTjc9M1zbCCAmxT/b4Yb49nLs6BlsUG+vQ64zGILhgr2/p5CTURbL+GKU1jm6pMwXJZRjO1f8+FzXQFnzOtUVW538fw6JwG9zu3VoZToLke1NUpqLafVIclBEXa4P23RCeHyckMSphaQ9k/SnJdPDNhrPspa5aqiPiV7xqBhOCzW4sc6S8WFKnuWY8FE6qj5PajAUV/A+b7OR/k+AmNJIi6T7L35CsdX2qxKeHnuBzeOuHqyCHLUaFxq9nU5yaVnIZ4a38ADTO1WlDkSgRDKZH2GgGAPGMg4qeuFHHXRwE+2LAL9uoJU0KENkb7jxze8StA7zoCKGdQ5Nfs+L/ypDN0nxRz/lKujsJJ058KdETMyf/jQ1tlREAsqrTbibRI08gme0SkxbgE8Mh2x2rERceNymbn/RTBot8R8az83EsPSqsre4TO3Ix/EoMGH/ukJubWev5AtfAEWlp8rwO7DPWw8b+81kk1SPdkj12QPo1r8/hOO81Nzc9+0lN12Pg4kyt5OcevWxGcA9N9EiJsdS5HjAFyIfWNEqTmduLQsYYAbjTO08x2pmvh2uCHrO+nLXUzUQkgheSO5K4tqF89v8W5sFHJuSQGj4D/OXOIRM/LV5hXHSFvfjZC5bKjpbMwsFomkZ0h9cAfTtMJNM4780c6E3ctvSjqL0aYMkDAxvI/zfDP/atRYh/VhoTrmI9xZ6Gff6MoeEge7f23fyk8D0pz84t507I98KIVsGVEJ9sGwNW
 Uspkdf5j
 IQroE+LQmuEL0wLvKvfQWDQ9RYz+1nQoKhiTT86O4LKzQpdGVF1zt9fDXnxxN+NiEvwDWu60PMtmOItVOMcXivx9+Roog/wiRg0bKj+QEUaMvwojUrREf1rvUsEqovOAmluyzXDE2P6C/wjLdcYBZ9BU9Dv7lToT5LWG6ZVdmOPNXNhnowtkNjhX1stVcizxM7UK7v+24Zw6mGT/gTzPOvNXAfdl1TYagrMhc2QymGwe0eBjQQEfxhXh6o4BigGdzc+NI00jRD8sFLgwB0uaD+EhT7HQmWrNl9XUl8qyFZix1AjErGMc2sw2CM5MiOwgVa9yX3GmCJfH0Z6emi5SqE9gA3AA9/ZPJrbTKWS7wB7/2GW5h2zjunWAbdWIB+/ew01w2smtWQp+06s47Or3oeA2kqMiDUkjO4JaaNI5lOiknay9Q/HVh66rFqTzTP8bCk7aP2RoW4PO8P/AFN3FG2f3pDyvmPtpI26IyqqCpyUpJniGumYKEShltgGQuUhwAKBE72Aiwt0SPQtligNEXeLSJCrCfymoTnZZnL8eGLtmsG2tdPZw1aQoTwC2WlUqdU1hmp/teL/Yz93atQgZhS6swY/bIjI5khIh+sZn7XtxIJsQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On tip sched/urgent, a failed execve() makes the task leave the mm and
join it again. If the task leaves as the last user in per CPU mode, the
other CPUs keep their CIDs. The rejoin then leaks a CID.

Per CPU mode lasts down to one thread only when mm_cid_calc_pcpu_thrs()
returns 1. It does with two or three possible CPUs, or when
mm->mm_cid.nr_cpus_allowed is 1. With one allowed CPU, no other CPU
should own a CID.

Another CPU can own one when the mm misses an affinity change, on a
machine of any size. mm_update_cpus_allowed() ignores a change while the
mm has no user. A single-threaded process has no user inside a failed
execve().

Add a case to mm_cid_execve_test which leaks a CID this way. A helper
process changes the affinity of the process under test during its failed
execve() calls. The comment above run_child_widened() has the sequence
as a diagram. The process must read mm_cid 0 on both CPUs at the end.
Each affinity change must land inside an execve(). So the case runs up
to 100 times, each time with another delay. An attempt that cannot set
up the sequence skips, and the next one runs. The case skips only when
every attempt skips.

On tip sched/urgent, the case ran three times on 12 guests with 2 to 64
CPUs. It failed on 7, 10 and 9 guests:

  single thread, mm_cid 1 on CPU 0 after a move from CPU 1 to CPU 0
  not ok 2 mm_cid of a single thread after its affinity was widened during execve

It passes on every guest after "sched/mmcid: Move the execve() hooks
into exec_mmap()". A failed execve() then no longer leaves the mm, so
the affinity changes reach it.

Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
---
 .../selftests/rseq/mm_cid_execve_test.c       | 361 ++++++++++++++++--
 1 file changed, 330 insertions(+), 31 deletions(-)

diff --git a/tools/testing/selftests/rseq/mm_cid_execve_test.c b/tools/testing/selftests/rseq/mm_cid_execve_test.c
index 1a27494297bc..74b7ecdacd9a 100644
--- a/tools/testing/selftests/rseq/mm_cid_execve_test.c
+++ b/tools/testing/selftests/rseq/mm_cid_execve_test.c
@@ -13,6 +13,13 @@
  * failure. In per CPU mode, it then returned to user space with no CID, and
  * read 0x80000000.
  *
+ * A second case covers the last user of the mm. The kernel keeps per CPU
+ * mode down to one thread when the mm counts one allowed CPU. The case
+ * makes such a thread run on a second CPU, which the mm does not count.
+ * Before "sched/mmcid: Move the execve() hooks into exec_mmap()", this
+ * leaked a CID. The comment above run_child_widened() has the sequence as
+ * a diagram.
+ *
  * Per CPU mode needs more threads than the mm has CIDs. The number of CIDs
  * follows the union of the allowed CPUs of the threads, which only grows.
  * The affinity is therefore narrowed before the fork(2) that creates the
@@ -24,12 +31,15 @@
 #include <limits.h>
 #include <pthread.h>
 #include <sched.h>
+#include <signal.h>
 #include <stdbool.h>
 #include <stdio.h>
 #include <stdlib.h>
 #include <string.h>
+#include <sys/mman.h>
 #include <sys/stat.h>
 #include <sys/wait.h>
+#include <time.h>
 #include <unistd.h>
 
 #include "rseq.h"
@@ -38,6 +48,8 @@
 #define NARROW_CPUS	2
 #define THREADS		4
 #define ROUNDS		100
+#define ATTEMPTS	50
+#define MOVE_EXECS	300
 
 /* Exit status of the process under test. */
 #define CHILD_PASS	0
@@ -217,6 +229,245 @@ static int run_child(void)
 	return ret;
 }
 
+/* Run on @cpu and return the mm_cid read there. */
+static unsigned int cid_on_cpu(int cpu)
+{
+	cpu_set_t one;
+
+	CPU_ZERO(&one);
+	CPU_SET(cpu, &one);
+	if (sched_setaffinity(0, sizeof(one), &one))
+		return UINT_MAX;
+	return rseq_current_mm_cid();
+}
+
+/* What the process under test and its helper share in run_child_widened(). */
+struct widen_shared {
+	int phase;
+	int widened;
+};
+
+static int widen_cpu[NARROW_CPUS];
+
+static uint64_t now_ms(void)
+{
+	struct timespec ts;
+
+	clock_gettime(CLOCK_MONOTONIC, &ts);
+	return (uint64_t)ts.tv_sec * 1000 + ts.tv_nsec / 1000000;
+}
+
+/* Spin until @sh->phase reaches @phase. Return false after two seconds. */
+static bool widen_wait(struct widen_shared *sh, int phase)
+{
+	uint64_t end = now_ms() + 2000;
+
+	while (RSEQ_READ_ONCE(sh->phase) < phase) {
+		if (now_ms() > end)
+			return false;
+	}
+	return true;
+}
+
+/*
+ * The helper of run_child_widened(). @pid is the process under test, which
+ * starts on the CPU @a.
+ * - Phase 1: widen the affinity of @pid to @a and @b, @delay_us after the
+ *   start of its first execve(2) loop.
+ * - Phase 2: keep the CPU @a busy, so that the scheduler moves @pid to @b.
+ * - Phase 3: move @pid back to @a, @delay_us after the start of its second
+ *   execve(2) loop.
+ * Return the exit status of the helper.
+ */
+static int widen_helper(struct widen_shared *sh, pid_t pid, int a, int b, int delay_us)
+{
+	cpu_set_t set;
+
+	/* Run beside the process under test, not on its CPU. */
+	CPU_ZERO(&set);
+	CPU_SET(b, &set);
+	if (sched_setaffinity(0, sizeof(set), &set) || !widen_wait(sh, 1))
+		return 1;
+	usleep(delay_us);
+	CPU_SET(a, &set);
+	if (sched_setaffinity(pid, sizeof(set), &set))
+		return 1;
+	RSEQ_WRITE_ONCE(sh->widened, 1);
+
+	if (!widen_wait(sh, 2))
+		return 1;
+	CPU_ZERO(&set);
+	CPU_SET(a, &set);
+	if (sched_setaffinity(0, sizeof(set), &set) || !widen_wait(sh, 3))
+		return 1;
+	usleep(delay_us);
+	return !!sched_setaffinity(pid, sizeof(set), &set);
+}
+
+/*
+ * Fail execve(2) on @path MOVE_EXECS times. Return 0, or -1 after reporting
+ * an error other than ENOEXEC.
+ */
+static int fail_execs(char *path)
+{
+	int i;
+
+	for (i = 0; i < MOVE_EXECS; i++) {
+		char *const av[] = { path, NULL };
+
+		if (execve(path, av, NULL) == -1 && errno != ENOEXEC) {
+			fprintf(stderr, "execve(%s): %s, expected ENOEXEC\n",
+				path, strerror(errno));
+			return -1;
+		}
+	}
+	return 0;
+}
+
+/*
+ * The second process under test, P. The test forks it with one allowed
+ * CPU, A, so its mm counts one allowed CPU. B is a second CPU. P forks a
+ * helper process, H, to make the affinity changes. A change made by P
+ * itself would reach the mm. T is a thread of P. T can run on A or on B,
+ * with the same outcome.
+ *
+ * Before "sched/mmcid: Move the execve() hooks into exec_mmap()", a failed
+ * execve(2) left the mm and rejoined it. P then leaked a CID:
+ *
+ *   CPU A                                CPU B
+ *
+ *                                        H: sched_setaffinity(H, {B})
+ *   P: execve(), fails with ENOEXEC
+ *        sched_mm_cid_before_execve()
+ *          mm_cid.users = 0
+ *                                        H: sched_setaffinity(P, {A, B})
+ *                                             mm_update_cpus_allowed()
+ *                                               mm_cid.users is 0: return
+ *                                               nr_cpus_allowed stays 1
+ *                                        H: spins
+ *        sched_mm_cid_after_execve()
+ *          mm_cid.users = 1, P gets CID 0
+ *   P: pthread_create(T)
+ *        sched_mm_cid_fork(T)
+ *          users 2 > max_cids 1: per CPU mode
+ *          A owns CID 0
+ *   T: exits
+ *        sched_mm_cid_exit(T)
+ *          users 1, not below pcpu_thrs 1:
+ *          still per CPU mode
+ *                                        H: sched_setaffinity(H, {A})
+ *   H: spins
+ *                                        P: moved to B by the scheduler
+ *                                             mm_cid_schedin(): B owns CID 1
+ *                                        P: execve(), fails with ENOEXEC
+ *                                             sched_mm_cid_before_execve()
+ *                                               mm_cid.users = 0
+ *                                               CID 1 freed, A keeps CID 0
+ *   H: sched_setaffinity(P, {A})
+ *   P: moved to A
+ *        sched_mm_cid_after_execve()
+ *          mm_get_cid(): CID 0 taken, so CID 1
+ *          A now owns CID 1: CID 0 leaks
+ *   P: reads mm_cid 1 on A
+ *
+ * Since that change, a failed execve(2) stays in the mm. Both changes of
+ * H then reach it.
+ *
+ * P must read 0 on both CPUs at the end. Each change of H has to land
+ * while P is inside an execve(2). So the case runs many times, each time
+ * with another delay.
+ *
+ * Return a CHILD_* status.
+ */
+static int run_child_widened(int delay_us)
+{
+	int a = widen_cpu[0], b = widen_cpu[1], i, status, ret = CHILD_PASS;
+	struct widen_shared *sh;
+	pid_t helper, self = getpid();
+	char path[PATH_MAX];
+	pthread_t thread;
+	uint64_t end;
+
+	sh = mmap(NULL, sizeof(*sh), PROT_READ | PROT_WRITE,
+		  MAP_SHARED | MAP_ANONYMOUS, -1, 0);
+	if (sh == MAP_FAILED)
+		return CHILD_ERROR;
+	if (make_unknown_format_file(path, sizeof(path))) {
+		fprintf(stderr, "no directory to run an unknown format file from\n");
+		return CHILD_SKIP;
+	}
+	helper = fork();
+	if (helper < 0) {
+		remove_file(path);
+		return CHILD_ERROR;
+	}
+	if (!helper)
+		_exit(widen_helper(sh, self, a, b, delay_us));
+
+	RSEQ_WRITE_ONCE(sh->phase, 1);
+	if (fail_execs(path)) {
+		ret = CHILD_ERROR;
+		goto out;
+	}
+	end = now_ms() + 2000;
+	while (!RSEQ_READ_ONCE(sh->widened) && now_ms() < end)
+		;
+	if (!RSEQ_READ_ONCE(sh->widened)) {
+		ret = CHILD_ERROR;
+		goto out;
+	}
+
+	if (pthread_create(&thread, NULL, waiter, NULL)) {
+		ret = CHILD_ERROR;
+		goto out;
+	}
+	RSEQ_WRITE_ONCE(stop, 1);
+	if (join_thread(thread)) {
+		ret = CHILD_ERROR;
+		goto out;
+	}
+
+	/* No affinity change by this process: it would reach the mm. */
+	RSEQ_WRITE_ONCE(sh->phase, 2);
+	end = now_ms() + 2000;
+	while (sched_getcpu() != b && now_ms() < end)
+		;
+	if (sched_getcpu() != b) {
+		fprintf(stderr, "the scheduler did not move the process to CPU %d\n", b);
+		ret = CHILD_SKIP;
+		goto out;
+	}
+
+	RSEQ_WRITE_ONCE(sh->phase, 3);
+	if (fail_execs(path)) {
+		ret = CHILD_ERROR;
+		goto out;
+	}
+out:
+	if (ret != CHILD_PASS)
+		kill(helper, SIGKILL);
+	if (waitpid(helper, &status, 0) != helper ||
+	    (ret == CHILD_PASS && (!WIFEXITED(status) || WEXITSTATUS(status))))
+		ret = CHILD_ERROR;
+	if (remove_file(path) && ret == CHILD_PASS)
+		ret = CHILD_ERROR;
+
+	/* The first visit lets the kernel settle, the second one is judged. */
+	for (i = 0; i < 2 * NARROW_CPUS && ret == CHILD_PASS; i++) {
+		unsigned int cid = cid_on_cpu(widen_cpu[i % NARROW_CPUS]);
+
+		if (cid == UINT_MAX) {
+			ret = CHILD_ERROR;
+		} else if (i >= NARROW_CPUS && cid) {
+			fprintf(stderr,
+				"single thread, mm_cid %u on CPU %d after a move from CPU %d to CPU %d\n",
+				cid, widen_cpu[i % NARROW_CPUS], b, a);
+			ret = CHILD_FAIL;
+		}
+	}
+	return ret;
+}
+
 static int read_nr_possible(void)
 {
 	int first, last, total = 0;
@@ -259,61 +510,109 @@ static int narrow_cpus(cpu_set_t *dst, const cpu_set_t *src, int nr)
 	return taken;
 }
 
-int main(void)
+/*
+ * Run @fn(@arg) in a new process and return its exit status. The affinity
+ * is @narrow when its mm is created. The union of allowed CPUs of an mm
+ * starts there and only grows.
+ */
+static int run_under_test(int (*fn)(int), int arg, const cpu_set_t *narrow,
+			  const cpu_set_t *allowed)
 {
-	cpu_set_t allowed, narrow;
 	int status = 0;
 	pid_t child;
 
-	ksft_print_header();
-	ksft_set_plan(1);
-
-	if (!rseq_available())
-		ksft_exit_skip("rseq is unavailable\n");
-	/* glibc before 2.35 registers no rseq area. */
-	if (rseq_register_current_thread())
-		ksft_exit_fail_msg("rseq_register_current_thread: %s\n", strerror(errno));
-	if (!rseq_mm_cid_available())
-		ksft_exit_skip("the rseq mm_cid field is unavailable\n");
-	if (sched_getaffinity(0, sizeof(allowed), &allowed))
-		ksft_exit_fail_msg("sched_getaffinity: %s\n", strerror(errno));
-	nr_possible = read_nr_possible();
-	if (nr_possible <= 0)
-		ksft_exit_skip("cannot read the possible CPUs\n");
-	if (!narrow_cpus(&narrow, &allowed, NARROW_CPUS))
-		ksft_exit_skip("no CPU to run on\n");
-
-	/*
-	 * Narrow before the fork(2). The mm of the child starts with these
-	 * allowed CPUs, and a later narrowing does not shrink them.
-	 */
-	if (sched_setaffinity(0, sizeof(narrow), &narrow))
+	if (sched_setaffinity(0, sizeof(*narrow), narrow))
 		ksft_exit_skip("sched_setaffinity: %s\n", strerror(errno));
 	child = fork();
 	if (!child)
-		_exit(run_child());
+		_exit(fn(arg));
 	if (child < 0)
 		ksft_exit_fail_msg("fork: %s\n", strerror(errno));
-	if (sched_setaffinity(0, sizeof(allowed), &allowed))
+	if (sched_setaffinity(0, sizeof(*allowed), allowed))
 		ksft_exit_fail_msg("sched_setaffinity: %s\n", strerror(errno));
 	if (waitpid(child, &status, 0) != child)
 		ksft_exit_fail_msg("waitpid: %s\n", strerror(errno));
 	if (!WIFEXITED(status))
 		ksft_exit_fail_msg("the process under test was killed by signal %d\n",
 				   WTERMSIG(status));
+	return WEXITSTATUS(status);
+}
 
-	switch (WEXITSTATUS(status)) {
+static void report(int status, const char *name)
+{
+	switch (status) {
 	case CHILD_PASS:
-		ksft_test_result_pass("mm_cid after a failed execve\n");
+		ksft_test_result_pass("%s\n", name);
 		break;
 	case CHILD_SKIP:
-		ksft_test_result_skip("mm_cid after a failed execve\n");
+		ksft_test_result_skip("%s\n", name);
 		break;
 	case CHILD_FAIL:
-		ksft_test_result_fail("mm_cid after a failed execve\n");
+		ksft_test_result_fail("%s\n", name);
 		break;
 	default:
 		ksft_exit_fail_msg("the process under test failed to run\n");
 	}
+}
+
+static int run_child_threads(int unused)
+{
+	return run_child();
+}
+
+int main(void)
+{
+	static const char widened[] =
+		"mm_cid of a single thread after its affinity was widened during execve";
+	cpu_set_t allowed, narrow, one;
+	int status, i, cpu, nr = 0, passed = 0;
+
+	ksft_print_header();
+	ksft_set_plan(2);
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
+	status = run_under_test(run_child_threads, 0, &narrow, &allowed);
+	report(status, "mm_cid after a failed execve");
+
+	for (cpu = 0; cpu < CPU_SETSIZE && nr < NARROW_CPUS; cpu++) {
+		if (CPU_ISSET(cpu, &narrow))
+			widen_cpu[nr++] = cpu;
+	}
+	if (nr < NARROW_CPUS) {
+		ksft_test_result_skip("%s: fewer than %d CPUs\n", widened, NARROW_CPUS);
+		ksft_finished();
+	}
+	narrow_cpus(&one, &allowed, 1);
+	/*
+	 * Both changes of the helper have to land inside an execve. An attempt
+	 * that skips does not end the case. The case skips only when every
+	 * attempt skips.
+	 */
+	for (i = 0; i < 2 * ATTEMPTS; i++) {
+		status = run_under_test(run_child_widened, (i * 37) % 1000, &one, &allowed);
+		if (status == CHILD_PASS)
+			passed++;
+		else if (status != CHILD_SKIP)
+			break;
+	}
+	if (i == 2 * ATTEMPTS && passed < i)
+		ksft_print_msg("%d of %d attempts skipped\n", i - passed, i);
+	if (status == CHILD_SKIP && passed)
+		status = CHILD_PASS;
+	report(status, widened);
 	ksft_finished();
 }
-- 
2.47.3


