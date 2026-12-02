Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 25A54606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 00:28:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=h/4o6eq3
Received: by kanga.kvack.org (Postfix)
	id BF4876B0611; Tue,  1 Dec 2026 19:28:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BCBEA6B0612; Tue,  1 Dec 2026 19:28:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A93776B0613; Tue,  1 Dec 2026 19:28:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 643996B0612
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:28:11 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id D1C13140145
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 00:28:10 +0000 (UTC)
X-FDA: 85497155940.26.874FDAF
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	by imf11.hostedemail.com (Postfix) with ESMTP id 46D9140009
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 00:28:09 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=efficios.com header.s=smtpout1 header.b="h/4o6eq3";
	spf=pass (imf11.hostedemail.com: domain of mathieu.desnoyers@efficios.com designates 158.69.130.18 as permitted sender) smtp.mailfrom=mathieu.desnoyers@efficios.com;
	dmarc=pass (policy=none) header.from=efficios.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796171289;
	b=043uEKHiZyQha7PExMufBt+FgBnWjnoLMo/4P6B8HPEBqhe1KdmWram/IUaey1saZgqv3N
	RwuFwCVT3TEJVL9VKXBTQo2e38nKut5xVlrWClRYbBTtZ3ma8E2NyQ2cRppv0R+24cJJ9i
	MEClvJ2bhcyke3fczx1Gx7NWr4heiN0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796171289;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=iUhg7hRPaM2T7lAm0166hHB+fQfCnI6vD9v2KZ0I5so=;
	b=8MFbtD28gwx/UcbXuUMJExpOmCvtneJ08y+ict/ydEGwMq0T1LCoK3RNkcz4DqKpIs51yN
	Q8ZQQ4Pnd+2m9qSNILAx3KfbAayE5tNuoEPF4T/tKtpWzGxlX4RW6Uu03pC1JdoGbh4KDb
	HaNugz1+U8eNuWwKEPyWnPXBoR7KYQc=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=efficios.com header.s=smtpout1 header.b="h/4o6eq3";
	spf=pass (imf11.hostedemail.com: domain of mathieu.desnoyers@efficios.com designates 158.69.130.18 as permitted sender) smtp.mailfrom=mathieu.desnoyers@efficios.com;
	dmarc=pass (policy=none) header.from=efficios.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1796171288;
	bh=iUhg7hRPaM2T7lAm0166hHB+fQfCnI6vD9v2KZ0I5so=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=h/4o6eq3bO/ODIlFKT2f0Suan4HEXfqTiFE9J++KtcMUjdFCPHC7sdDMKQeS3zcyW
	 REh/bq6/8QfdCuelqrirs7GVwyhR3482D5Cq0/V8nSt3TW2mpHS8rAOHID8RZ+PiB+
	 PEyU31iqf20n6j+FBW6B7BKRpqlxTIPoNBg6bapJpuMQxfC/VomN5N4Om2sNEhGZmf
	 QFyet52NKeqaadcSUjXV5gJySntO7E5B0zW4IRUjSMvJboq8gfXiE3C8UkZqUw0klU
	 Aqif0bEYQQ2DMc050EXV2v3dT+/XCGryLu5U/d6rwGp1JfBl+93kLTYPegDtaDWY4j
	 Fssw32yJEfdrQ==
Received: from thinkos.internal.efficios.com (unknown [IPv6:2606:6d00:100:4000:cacb:9855:de1f:ded2])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jfJWX3QfQzYyq;
	Tue, 01 Dec 2026 19:28:08 -0500 (EST)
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
Subject: [PATCH v2 09/13] selftests/rseq: Test the concurrency IDs after the affinity is widened
Date: Tue,  1 Dec 2026 19:27:57 -0500
Message-ID: <9f23cffbe62fe3281bc1bfe44891dccf58d26185.1796169827.git.mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796169827.git.mathieu.desnoyers@efficios.com>
References: <cover.1796169827.git.mathieu.desnoyers@efficios.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 46D9140009
X-Stat-Signature: 6mxbcrdtgqyu3afxgnfiqs66snfre7o5
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796171289-959303
X-HE-Meta: U2FsdGVkX1+Fr5+trTt4NYa6hYwSbIimu+N2B05xpZhYtS3uQzJXbhhQ7T7hjKKWUikUHWxJ361pYm4WxRh5Cpj2BrY+9XpJ7qLms5ta8VehmP5vY74O9ehEJWs0cOYoyNDP77whTyf+sVYTr/voPsqnIMWLgJAzjCMJjL9ErTIA9dNcqNNlwTT5pVIzaLsaq/KtFHYOuLdal2cGWv+V5A7GS1McX2MgdlCctiqd0lEWZ5SZex8vNV8ELp7oAwQ5oltSBlsWGdQB8XHxKu/4AT+GbRemRs2r2bC+skFDomZlQAdRyMbP0s+oPUrgvws7ROKbljSYu3iqDvqP6msJ31Qul5MF2fYp7LISoz2/01eoRTDCM0a4w0s41pz2I0aGAaYelbOkrhE3QZVq9E89uCEM3hTBh1WLlrBw+urjuMOt6q9WCgdiGxvZMok1ymhog2NE4c3WLY2C8u+Nn9UqGCqkIQrY3/M3ticCLZRzdwlQQQF1uSgruwTtzQuj4lGWmlTqfFhWINmoIqhx5BGckowUkNV2Rf+zvCK3/zfiLCSxjIJWJIcT8NYssD9nIMeWaLtrLg3SYN6zAE9G7WL1L2slXEUE/DZJicpoNyJ9v33tQlroiKAdgWWm+FNrEJVvPvfwdUdXTms8umVVd5ijvY+Zqz8pg8yguwlmojcJnz2gTctFTX+wW08mKiHQWg5aOEJmMvW3QihzJ+rMp0dXzgQ8xswbXothwh2Ra3yQfy4nuYjJ6hrpOZwqlV6fd7m0xnh0dEzUW3Ylycu1gXuln298o7gsuzpwR8vGcp4JhYr/IeMgv9rrhfwRj/JenmxYKRC96n5tgYpE8Dkocf9MPRhYJO37YMToAqDg+Mfg7xQ4cgwrtCwpFBRHTpvBcfa5IaNXf2aGXaXkq2aoA/zkJDik2y0nm/UzOugnMNL+/l12Ugm1fwqYkHmhoNkE9pgaJEmMeOAIS8tgo1epE5X
 eYPZhhQD
 ckflOgtvOT52AULE8FMZ3YXDPlt4TJrRhHtqgfilsHnWW19QZkopBxgObyrV10St0iAiYiTCZX6mIu4g0Axt8e5bmX059uUco8R7tXHMvFRu6+iq9x9H2JBHJvxPieVjVVDCUpTRMm9hwsxlD2L+ua+B3ZM8hRqhEsDpY5ziQ6WtEQNwdcbnmjxZCUY9JVz1OkJRRx/aWCFZQRfcroOheVCnxUQHccHlmanfu421pCdQc4h3nmk5L5UH2qGYm1rvZui+sVgln7pkx2/GaYG2FIHcoO3jiB+ML6/IF/uS+kwaM4OxFYAxmGlUzN+6SERFuTUoWdVE33EUpVddaLCBf23sv3xN6zd7tp/7YHtIbzNqrp1Q+hMt5D2aUMYyR7XAtMiLxhrtotckBfB7VaEEHYlhu07VLEu9snt5fM7jJwXOWihm8n0p3tag4wprRaNIwm9r5LLjGBYVpF+Vh2jiAoIQl/yE79qhblQw71KCnc0RbriA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Either the tasks or the CPUs own the concurrency IDs of an mm. When an
affinity change widens the allowed CPUs of the mm, the IDs go back to
the tasks if the thread count is below pcpu_thrs.

Commit 7dbc307b6c72 ("sched/mmcid: Fix affinity-triggered switch back
to per-task mode") fixed how pcpu_thrs is computed. Before it,
pcpu_thrs was never above the thread count, so the CPUs kept the IDs.
mm_cid_transition_test widens the affinity, but it only checks the
bound. No test checks that the IDs go back to the tasks.

Add a case to mm_cid_bound_test. Three threads start on two CPUs, so
the CPUs own the IDs. Each thread then widens its own affinity to all
CPUs. It visits each CPU and reads its mm_cid there. Once the tasks own
the IDs, the kernel aims at an mm_cid below 3. That is a target, not a
bound. The case prints when the target is missed. It fails only when an
mm_cid reaches the number of possible CPUs.

The case needs 8 possible CPUs, all allowed. With fewer possible CPUs,
pcpu_thrs is at most 3 and the CPUs keep the IDs.

This case is the first to change the allowed CPUs while the workers
run. So the workers now read the epoch with acquire semantics: the
epoch publishes the new allowed CPUs.

The target is met on guests with 8 to 64 CPUs, on tip sched/urgent and
after each kernel patch of this series:

  #    3 threads widened to 64 CPUs: largest mm_cid 2 on CPU 63

A v7.1.8 kernel does not have the commit above. There, the target is
missed on a machine with 384 CPUs. The case still passes there:

  3 threads widened to 384 CPUs: largest mm_cid 383 on CPU 383, above the thread count target

Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
---
 .../selftests/rseq/mm_cid_bound_test.c        | 94 ++++++++++++++++++-
 1 file changed, 91 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/rseq/mm_cid_bound_test.c b/tools/testing/selftests/rseq/mm_cid_bound_test.c
index 4cb011b490f8..9795cc030e7f 100644
--- a/tools/testing/selftests/rseq/mm_cid_bound_test.c
+++ b/tools/testing/selftests/rseq/mm_cid_bound_test.c
@@ -28,6 +28,11 @@
  * The number of IDs follows the union of the allowed CPUs of the threads,
  * which only grows. The affinity is therefore narrowed before the fork(2)
  * that creates the process under test.
+ *
+ * The widening case starts three threads on two CPUs, so the CPUs own the
+ * IDs. The threads are then allowed on all CPUs. The kernel aims at giving
+ * the IDs back to the tasks, so that three threads read an mm_cid below 3.
+ * That is a target too: the case prints when it is missed.
  */
 
 #define _GNU_SOURCE
@@ -46,6 +51,9 @@
 
 #define MAX_THREADS	1024
 #define MAX_STEPS	64
+#define WIDEN_THREADS	3
+#define WIDEN_MIN_CPUS	8
+#define WIDEN_SETTLE_US	20000
 
 /*
  * Exit status of the process under test: a mask of the bound and of the
@@ -67,6 +75,7 @@ struct worker {
 static struct worker workers[MAX_THREADS];
 static unsigned int epoch;
 static cpu_set_t allowed;
+static cpu_set_t all_cpus;
 static int nr_allowed;
 static int nr_possible;
 
@@ -107,7 +116,8 @@ static void *worker_fn(void *arg)
 	if (rseq_register_current_thread())
 		abort();
 	while (!RSEQ_READ_ONCE(w->stop)) {
-		unsigned int e = RSEQ_READ_ONCE(epoch);
+		/* Read allowed after the epoch that publishes it. */
+		unsigned int e = rseq_smp_load_acquire(&epoch);
 
 		if (e == seen) {
 			usleep(200);
@@ -130,7 +140,8 @@ static unsigned int measure(int nr_workers, int *cpu)
 	struct worker self;
 	int i;
 
-	RSEQ_WRITE_ONCE(epoch, e);
+	/* Publish allowed to the workers with the new epoch. */
+	rseq_smp_store_release(&epoch, e);
 	tour(&self);
 	max_cid = self.max_cid;
 	*cpu = self.max_cpu;
@@ -228,6 +239,49 @@ static int run_child(const int *steps, int nr_steps)
 	return ret;
 }
 
+/*
+ * The process under test of the widening case. It starts on two CPUs.
+ * Return a mask of the OVER_* values.
+ */
+static int run_child_widen(void)
+{
+	int nr_workers = 0, ret = 0, cpu, err;
+	unsigned int cid;
+
+	if (sched_getaffinity(0, sizeof(allowed), &allowed))
+		return CHILD_ERROR;
+	nr_allowed = CPU_COUNT(&allowed);
+
+	err = set_workers(&nr_workers, WIDEN_THREADS - 1);
+	if (err)
+		return CHILD_ERROR;
+	measure(nr_workers, &cpu);
+	cid = measure(nr_workers, &cpu);
+	ksft_print_msg("%4d threads on %d CPUs: largest mm_cid %u on CPU %d\n",
+		       WIDEN_THREADS, nr_allowed, cid, cpu);
+
+	/* Each thread widens its own affinity at the end of its next tour. */
+	allowed = all_cpus;
+	nr_allowed = CPU_COUNT(&allowed);
+	if (sched_setaffinity(0, sizeof(allowed), &allowed))
+		ret |= CHILD_ERROR;
+	measure(nr_workers, &cpu);
+	/* The kernel changes the owners of the IDs from a work item. */
+	usleep(WIDEN_SETTLE_US);
+	measure(nr_workers, &cpu);
+	cid = measure(nr_workers, &cpu);
+	if (cid >= (unsigned int)nr_possible)
+		ret |= OVER_POSSIBLE;
+	if (cid >= WIDEN_THREADS)
+		ret |= OVER_STRICT;
+	ksft_print_msg("%4d threads widened to %d CPUs: largest mm_cid %u on CPU %d%s\n",
+		       WIDEN_THREADS, nr_allowed, cid, cpu,
+		       ret & OVER_STRICT ? ", above the thread count target" : "");
+	if (set_workers(&nr_workers, 0))
+		ret |= CHILD_ERROR;
+	return ret;
+}
+
 /* Keep the first @nr CPUs of @src in @dst. */
 static int narrow_cpus(cpu_set_t *dst, const cpu_set_t *src, int nr)
 {
@@ -326,13 +380,46 @@ static void test_ramp(const cpu_set_t *all, int cpus, const char *name)
 			 "%s: below the possible CPUs\n", name);
 }
 
+static void test_widen(const cpu_set_t *all)
+{
+	const char *name = "widened from 2 CPUs: below the possible CPUs";
+	cpu_set_t narrow;
+	int status = 0;
+	pid_t child;
+
+	/* With fewer CPUs the kernel keeps the CPUs as owners of the IDs. */
+	if (CPU_COUNT(all) < WIDEN_MIN_CPUS || nr_possible < WIDEN_MIN_CPUS) {
+		ksft_test_result_skip("%s: fewer than %d CPUs\n", name, WIDEN_MIN_CPUS);
+		return;
+	}
+	narrow_cpus(&narrow, all, 2);
+	all_cpus = *all;
+	if (sched_setaffinity(0, sizeof(narrow), &narrow))
+		ksft_exit_fail_msg("sched_setaffinity: %s\n", strerror(errno));
+	child = fork();
+	if (!child)
+		_exit(run_child_widen());
+	if (child < 0)
+		ksft_exit_fail_msg("fork: %s\n", strerror(errno));
+	if (sched_setaffinity(0, sizeof(*all), all))
+		ksft_exit_fail_msg("sched_setaffinity: %s\n", strerror(errno));
+	if (waitpid(child, &status, 0) != child)
+		ksft_exit_fail_msg("waitpid: %s\n", strerror(errno));
+	if (!WIFEXITED(status) || (WEXITSTATUS(status) & CHILD_ERROR))
+		ksft_exit_fail_msg("the process under test failed to run\n");
+	/* The thread count is a target. Only the bound decides the result. */
+	if (WEXITSTATUS(status) & OVER_STRICT)
+		ksft_print_msg("widened from 2 CPUs: above the thread count target\n");
+	ksft_test_result(!(WEXITSTATUS(status) & OVER_POSSIBLE), "%s\n", name);
+}
+
 int main(void)
 {
 	cpu_set_t all;
 	int nr_all;
 
 	ksft_print_header();
-	ksft_set_plan(3);
+	ksft_set_plan(4);
 
 	if (!rseq_available())
 		ksft_exit_skip("rseq is unavailable\n");
@@ -351,5 +438,6 @@ int main(void)
 	test_ramp(&all, 2, "2 CPUs");
 	test_ramp(&all, 4, "4 CPUs");
 	test_ramp(&all, nr_all, "all CPUs");
+	test_widen(&all);
 	ksft_finished();
 }
-- 
2.47.3


