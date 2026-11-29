Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 252E6606A323
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 18:36:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mVLiz2Rn
Received: by kanga.kvack.org (Postfix)
	id 1DB2F6B05DF; Sun, 29 Nov 2026 13:36:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 13D606B05E0; Sun, 29 Nov 2026 13:36:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 004DE6B05E1; Sun, 29 Nov 2026 13:36:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BEFCB6B05DF
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 13:36:03 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id E5A5F808CD
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 18:36:02 +0000 (UTC)
X-FDA: 85489010964.04.D6FC826
Received: from mta1.migadu.com (out-176.mta1.migadu.com [95.215.58.176])
	by imf22.hostedemail.com (Postfix) with ESMTP id ED20AC0007
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 18:36:00 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=mVLiz2Rn;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf22.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.176 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795977361;
	b=Hco1D+tIahSDYajt+Xjn3sSkv2OcxrtXrD5QeMNlZEN2SgqU/25b/1oc1+JRGSd7MgEPny
	c3fAqr61ayTePB9vfgh/b4bu91vkLQ7O6QWjdlnKYRSA6nDj7NnTQm7bJDT4aInKiTDb1a
	0hIufx9o+EklqHhD2SYhnKyrFyGsNAo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795977361;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wYrb0Ql4FSDcjWoz2aMRA9BsELhhAOHvIT9aduOkyqE=;
	b=Ccu9d6QocX4sdlC08F/KjnTNPBS/cH9n9uGZwZsM5QH/useKKQLlFRO/Bd9DVRVGhR35kp
	wxuBXDAlfpxvVqN2JAR064wRUzMLVoHQ5kSOE820+M8UFPBnKSIcRfG8MgT6YmKWKdTz24
	RElzFC2H7vgQTa0zKqEP8Vjl/sbTR/E=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=mVLiz2Rn;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf22.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.176 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=H3Tg5ENR46HuWmcCmfiUT8CKn0nwTynWeJjpplsbDd8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795977359; v=1; x=1796582159;
 b=mVLiz2RnPBTzFC8sHYFTN/efYzNFMw1XbzG9LJbNuHYsGa7y6PzCh2j1Zjgefe05eoiMcYr7
 BnncH43DPYpDbj+VIilvy3GvbKvDGTMpbDJDvg1n4gC7J3UtEAbSXv8k0IMApkGoq9mlFj/jcHw
 HGdYnfSnq/xyDdXwiGqgpDW0=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 1d82cfbf6a1f69be;
	Sun, 29 Nov 2026 18:35:59 +0000
X-Mizu-Trace-ID: 1d82cfbf6a1f69be
X-Migadu-Flow: FLOW_OUT
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Tejun Heo <tj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Koutny <mkoutny@suse.com>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Christian Brauner <brauner@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Suren Baghdasaryan <surenb@google.com>,
	"T . J . Mercier" <tjmercier@google.com>,
	Usama Arif <usama.arif@linux.dev>,
	Meta kernel team <kernel-team@meta.com>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 5/9] selftests/cgroup: test the frozen state of a cgroup with tasks and children
Date: Sun, 29 Nov 2026 10:35:20 -0800
Message-ID: <20261129183524.1052436-6-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261129183524.1052436-1-shakeel.butt@linux.dev>
References: <20261129183524.1052436-1-shakeel.butt@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspamd-Queue-Id: ED20AC0007
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: kdncxes6oz3x3sugyzhog6q8zzfmbofa
X-HE-Tag: 1795977360-307640
X-HE-Meta: U2FsdGVkX18a3F3Fuz3OR0lUeOLc40y9Z+rETpSMrNkgC3l1eJbCDIt4ZSi4q7FtwEW6wZzKx4tutWXLsZQKfIuRjdTla8XQ2yJReciGt+LzSbF/6qD7y4E8g0TB1i1WgOft+dRFua9hCabMPoyNgQIg6OatxKwtzhBEP+CPXVu6AyJykaXcy8jgbmeKftoixPqPILu4HqRZJd8+N5yJO1jLZzPkIyPoMOekys+cc1dpJPUyyb5UdkAbaxWAodpa5PvjHwvK9w2pTRUOoCFN59E8EZw1ZR6+BZOD7xMbqaM7JGj97Ai744ecftiDwvm5ZoCLWxjSJA/w5n3hL6DLO8NNgNUxDx0LhUfDoj+o6BarPOHKFr9z3lB+0WrxaCX+UgRdSIcUM7SCuky3F2En3YbGIgGWKI/KvLSVq/x8JmGejKREh1HbZFFaZ/Rh9k4gjGqoTIQ5hgNOpmInNv40jrj4vvKWnW7cgHavd0pCGGxWJmOoVU/0Q6DhcFhNjychboYPOZyJscD+tQmbVxhVHmSxKyjnBB9PrPpK+3DqH9TzmLVr+1kSa03v2OH14lbyQyYlTTTa/euqLXuI5NW+hrDXa2aYbHdhYCnScVJ2PFu7W6D6dGUd54Yoq3tAJRv8X71EhTWEb+QF/FO1sQbtjd2dQGvKc5yEDOOqDWNIgEgWR2RJHCrfz/LCyg1Zmwi6ekqhZbLI1p264DLzm9uH/e8KZvtYI7m+2GKKzt6ur/rxiT9sSna/rspoItC+wGUndAa68PYhDTCnZdQw5gJCXYH9wpM1zMS5tj8hygjsdiNTO02lOLnetAik5CVVesI2VVn5YjMnGHEWu5MEuoxqOiD8mwO7ijjK8le81bi0uzl/ZblqkS0QbK9VjF10fAN1bv3aorURlrEBqQQ7N1czFN7rk7OIXX8pB+sdUHAaa3TrSPSxMHJ5oRQeqzNc+YOpHDe4K9QbsXT3zXaRyi0
 YKZjcKg0
 hzArLaWIQ4Fk96uN943q2JgcPclpD2FRiQ4oVM4IxsaCoi6ABUOI/C6NgOtarQ0IzU9OnJLB1bqyqOqO0YiahKBlwcOW79Bx/BTR4DikBlqjWs1Rgw+kDNMTVMTsT9ZqHVBmf7RJGAni5Gza0+X9jJeyGqU42Pn009lOfhROAv1cgtxRvBkB1FE0Jtbjx+gLguNhbcvfpjYGvJYD1gJhtvUvfeJeJw5LG3CXUrWlMrLedDi+DVSMg9F/2rWdp0I0PgIpANnQ4ApNPLrGGb7zkatbporX+agugT42HIR5aDIlZ5V9UG1mxKgzN+ku3i9ut/u5kAPp0GkiURn4qyGVdhu2U4mO6QsSaHOsPIpBhrm10H1dqvNJdgSFhPzUHpR32GaCKLwVuKHhx7Cl0TFtdGL/FRVjL1CA5EoVWBo7pSsEqiiqK0BmVkiu46sqVQIAbSbfbNP34pSxuSDR2FymEMIxDNg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a test for a cgroup that has tasks of its own and a child cgroup. It
must report frozen only when its own tasks and the child are all frozen,
and it must not stay frozen after a thaw.

To get a task that the cgroup2 freezer can't stop, freeze it in a cgroup
v1 freezer hierarchy. It then sleeps in the refrigerator, where the
cgroup2 freezer can't trap it. A stopped task counts as frozen, and a
thaw doesn't wake it. The test is skipped if the v1 freezer can't be
mounted.

Without "cgroup/freezer: check own tasks and descendants for the frozen
state", the parent reports frozen=1 while its child is not frozen.

Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
---
 tools/testing/selftests/cgroup/test_freezer.c | 105 ++++++++++++++++++
 1 file changed, 105 insertions(+)

diff --git a/tools/testing/selftests/cgroup/test_freezer.c b/tools/testing/selftests/cgroup/test_freezer.c
index 266b1a0f889f..e24e97742492 100644
--- a/tools/testing/selftests/cgroup/test_freezer.c
+++ b/tools/testing/selftests/cgroup/test_freezer.c
@@ -4,6 +4,7 @@
 #include <sys/ptrace.h>
 #include <sys/types.h>
 #include <sys/mman.h>
+#include <sys/mount.h>
 #include <unistd.h>
 #include <stdio.h>
 #include <errno.h>
@@ -804,6 +805,109 @@ static int test_cgfreezer_vfork(const char *root)
 	return ret;
 }
 
+/*
+ * A cgroup with tasks of its own and child cgroups is frozen only once its
+ * tasks and all its descendants are frozen.
+ *
+ * A task frozen in a cgroup v1 freezer hierarchy sleeps in the refrigerator,
+ * where the cgroup v2 freezer can't trap it, so its v2 cgroup can't freeze
+ * until it is thawed.  A stopped task counts as frozen and isn't woken by a
+ * thaw.
+ */
+static int test_cgfreezer_nonleaf(const char *root)
+{
+	char *parent = NULL, *child = NULL, *staging = NULL, *v1cg = NULL;
+	char v1root[] = "/tmp/cg_test_freezer_v1_XXXXXX";
+	int ret = KSFT_FAIL, frozen_pid, stopped_pid, i;
+	bool mounted = false;
+
+	if (!mkdtemp(v1root))
+		return KSFT_FAIL;
+
+	if (mount("none", v1root, "cgroup", 0, "freezer")) {
+		debug("Can't mount the cgroup v1 freezer\n");
+		ret = KSFT_SKIP;
+		goto cleanup;
+	}
+	mounted = true;
+
+	parent = cg_name(root, "cg_test_nonleaf");
+	child = cg_name(parent, "child");
+	staging = cg_name(root, "cg_test_nonleaf_staging");
+	v1cg = cg_name(v1root, "cg_test_nonleaf");
+	if (!parent || !child || !staging || !v1cg)
+		goto cleanup;
+
+	if (cg_create(parent) || cg_create(child) || cg_create(staging) ||
+	    cg_create(v1cg))
+		goto cleanup;
+
+	frozen_pid = cg_run_nowait(child, child_fn, NULL);
+	stopped_pid = cg_run_nowait(staging, child_fn, NULL);
+	if (frozen_pid < 0 || stopped_pid < 0 ||
+	    cg_wait_for_proc_count(child, 1) ||
+	    cg_wait_for_proc_count(staging, 1))
+		goto cleanup;
+
+	/* Freeze one task in the v1 hierarchy and stop the other. */
+	if (cg_enter(v1cg, frozen_pid) ||
+	    cg_write(v1cg, "freezer.state", "FROZEN") ||
+	    cg_read_strcmp_wait(v1cg, "freezer.state", "FROZEN\n"))
+		goto cleanup;
+
+	if (kill(stopped_pid, SIGSTOP) ||
+	    waitpid(stopped_pid, NULL, WUNTRACED) != stopped_pid)
+		goto cleanup;
+
+	/*
+	 * Freeze the parent and move the stopped task in.  All of the
+	 * parent's own tasks are frozen now, but its child isn't.
+	 */
+	if (cg_freeze_nowait(parent, true) || cg_enter(parent, stopped_pid))
+		goto cleanup;
+
+	for (i = 0; i < 50; i++) {
+		if (cg_check_frozen(parent, false) ||
+		    cg_check_frozen(child, false))
+			goto cleanup;
+		usleep(10000);
+	}
+
+	/* The thaw doesn't wake the stopped task, the parent stays thawed. */
+	if (cg_freeze_nowait(parent, false) || cg_check_frozen(parent, false))
+		goto cleanup;
+
+	/* Once the task is thawed in v1, the whole subtree can freeze. */
+	if (cg_write(v1cg, "freezer.state", "THAWED"))
+		goto cleanup;
+
+	if (cg_freeze_wait(parent, true) || cg_check_frozen(child, true))
+		goto cleanup;
+
+	if (cg_freeze_wait(parent, false))
+		goto cleanup;
+
+	ret = KSFT_PASS;
+
+cleanup:
+	/* SIGKILL doesn't wake up a task in the refrigerator. */
+	if (mounted && v1cg)
+		cg_write(v1cg, "freezer.state", "THAWED");
+	cg_destroy(child);
+	cg_destroy(parent);
+	cg_destroy(staging);
+	if (mounted) {
+		cg_destroy(v1cg);
+		umount(v1root);
+	}
+	rmdir(v1root);
+	free(v1cg);
+	free(staging);
+	free(child);
+	free(parent);
+	return ret;
+}
+
 /*
  * Get the current frozen_usec for the cgroup.
  */
@@ -1479,6 +1583,7 @@ struct cgfreezer_test {
 	T(test_cgfreezer_stopped),
 	T(test_cgfreezer_ptraced),
 	T(test_cgfreezer_vfork),
+	T(test_cgfreezer_nonleaf),
 	T(test_cgfreezer_time_empty),
 	T(test_cgfreezer_time_simple),
 	T(test_cgfreezer_time_populate),
-- 
2.53.1-Meta


