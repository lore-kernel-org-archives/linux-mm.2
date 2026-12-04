Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E2B38606A337
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 18:41:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KOsdFq+Z
Received: by kanga.kvack.org (Postfix)
	id CA8C66B05BB; Fri,  4 Dec 2026 13:41:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C58E86B05BC; Fri,  4 Dec 2026 13:41:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B6E766B05BD; Fri,  4 Dec 2026 13:41:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3E5B16B05BB
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 13:41:16 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id BDCBBA8058
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 18:41:15 +0000 (UTC)
X-FDA: 85507168110.08.A335820
Received: from mta1.migadu.com (out-222.mta1.migadu.com [95.215.58.222])
	by imf31.hostedemail.com (Postfix) with ESMTP id E063B20006
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 18:41:13 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=KOsdFq+Z;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf31.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.222 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796409674;
	b=ffzsR+rBja69ByWKvKKEbFkTo5veRg3nPOK5Ey6AW/3/8LGDzosCNq6BqL7I1gox5Mta+q
	qNVHvhKFzxQAQVjYZb3FRMLjS2Z24tfNmjxEnvM8Tr9qz4KzBxfeO30aOj0ZWeBGXdCWV2
	KAG4wO0c4Ylti2YO+uN52qnoXvai3u0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796409674;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eBpym1dflzj1Z1PJnHiZy7WCVntWLr9d92mrgcfeuYE=;
	b=rHy99Kq5TDRrTCUhiHw1CmfPo1ee4dIkSRZYX2ypciFJgsZcQ9sNNa3NnmGLClxHTREDPj
	7BOdCfng2CfYsOlZWH63M144Dq0JLtzcgGLdGuVYnNgrP2iBM6Kc1zTUVSAOF7VjtmVPwC
	aOds9nnbWWKOb5cHVWKj1fTxZ6HgNy4=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=KOsdFq+Z;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf31.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.222 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=AaIPRpLKMR+HU7xX47wdhLn8wh5CRlYfweZj+TWELWw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796409672; v=1; x=1797014472;
 b=KOsdFq+Z+V/LUgZsLFjyd+Un7ejUMvjcoYncTht73vae0GnC4RYRcLzq3LqkQD3PPuCEru5k
 BfeO99lRhhmMI5NC+dOSyUya8LZGHzD4deIH722hDGXX1uieF2TqvfbxZzeWXCL5V/ugecsvy5E
 Tm5vBraYwvkUVrD/h1d+lJA8=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 02eb5ba2cf163966;
	Fri, 04 Dec 2026 18:41:12 +0000
X-Mizu-Trace-ID: 02eb5ba2cf163966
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
Subject: [PATCH v3 08/12] selftests/cgroup: test the frozen state of a cgroup with tasks and children
Date: Fri,  4 Dec 2026 10:40:37 -0800
Message-ID: <20261204184041.1489976-9-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261204184041.1489976-1-shakeel.butt@linux.dev>
References: <20261204184041.1489976-1-shakeel.butt@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: mq7wyo5naaucm8rbyamxwhydc4jjm59h
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: E063B20006
X-HE-Tag: 1796409673-999867
X-HE-Meta: U2FsdGVkX191D0fk7uPQkWFJA/uvaM/I74DZzTbnuucXqIFyiPvfvBXAqTzlt81pn0AD6bmcx02XmQajwXmGJ/FvxqliirsoSPk4O1lvgcHlsBqzdfm3wXiorVc23Dym66sbCCKzklwNrIBlZbKvJQIqPjfIAsMt6kmC6vnhmWFGyw6IiJ1zPczLwpNnb05reQv/7Fdx5iA62kdHDanHq4gGWcwYtatoZAruMWOsKvRFeEZMdIrVoAc1pz96vpUDHCupg6xQbeSRQxxabLOzgP9eGhyih/Zr0JEtND7pcMWeJfh4r9Eld/9xvM59htrv1rV0Pge4eRanS9P+De8biW0gv3+gzg/P7W4N8jqfGN0oWGQ2WCh3wOFQePyoNwCUFxH9NFvebnadCjkvQksPP5iyH4I0Rd11XJs9sf1AZF66v9uGocpH7hRlM1/OAXAPZOKdC9jvUfn6MoZ+f6py1FR/Hg2VtSH7CPnMLXcsqRReAB+X1cR1KT833VXAFq1ht6A6wwVJb74cB8P5p9tee2UhI736wo4XdDPMT9YLV2tbU6hkBgrO0OJbVukjDlRQkujqgcrxeiBX0riK4lJY/KVbIS7F3N2eyB0zX7hlyZYdI8VO0UiEWzUGms03AbapgIDml/93ndo5gRTGqjSacbJwX4E7cH30Pina+DN4/gOiI20IXonBGtBk6Ce3GKRuIyBbU48d7X/NuxGDVA9yn/0DKJUFMvXXbe1DTP/rrUY+2OrIFWeh56aAA+kwN+CklTjJeI1+QnamYnIxGtIJexswakMzCr0LuhL/9HMtBwgZ2eMtUOAEYUHWHDLW/hxxCe+G09DsK/NVYblakesay6CVoWwo1LyXM6rpMz6++wHjrsZJgv5+NaStvjxDNeL/fox1F7YT4zJPvhtqa/u3TBbRqPyv+nMEf8m8qwc4rV1mbt9JTMaK/F2Grw8TwnoQ+mu70uUCsSKhOmrDVTi
 v8wY/2zN
 mljWh1omQDLnZ9AN6J7nceQF1LnyMsU2f7GmwT8TB+vDysVFiSgaCAm+Gu+nMgcxaE4h2J8wLWIMvgMxFW9Nk9+3cA4e1qf/Oz53ya7cxnY0vJm4IW4DhRpxQX8f5Nmpo5LbISUMNEWKWUAVhLQ1Rva3uSIOeOT9dcoCWM/3WN5Mbxz0bVhNVY81C9WEkM4RCQdnsXjI5y9gGS7jk/bSusB7u9HFSfFrnJotWsYqY1ZAbF4npyPL2pgCbV0cPZhAW58PsaAn5luIUFYvFXySalsdNPed1DIZTpwhJT6XzB5/q7b0Li4kq5dRv1MuiOMjvlZAubQIHNDebKMcZnq2LbGFYOaXnxLud9NUrjhu6IYGQ63MHRh5ZPEKq5N3LjEG1y/nv9DHzVqfd9TP27jjXy+hdQEBHfvQyQDySEKzJxeTQvviEU4akOv4oWmfD/GdXvVx82+eCURQ9JJ8UNKBDALsZpQ==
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
 tools/testing/selftests/cgroup/test_freezer.c | 108 ++++++++++++++++++
 1 file changed, 108 insertions(+)

diff --git a/tools/testing/selftests/cgroup/test_freezer.c b/tools/testing/selftests/cgroup/test_freezer.c
index 266b1a0f889f..92dd743ca7bb 100644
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
@@ -804,6 +805,112 @@ static int test_cgfreezer_vfork(const char *root)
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
+	if (!parent)
+		goto cleanup;
+
+	child = cg_name(parent, "child");
+	staging = cg_name(root, "cg_test_nonleaf_staging");
+	v1cg = cg_name(v1root, "cg_test_nonleaf");
+	if (!child || !staging || !v1cg)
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
@@ -1479,6 +1586,7 @@ struct cgfreezer_test {
 	T(test_cgfreezer_stopped),
 	T(test_cgfreezer_ptraced),
 	T(test_cgfreezer_vfork),
+	T(test_cgfreezer_nonleaf),
 	T(test_cgfreezer_time_empty),
 	T(test_cgfreezer_time_simple),
 	T(test_cgfreezer_time_populate),
-- 
2.53.1-Meta


