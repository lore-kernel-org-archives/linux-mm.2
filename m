Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BFB70606A325
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 18:36:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=t6irD41m
Received: by kanga.kvack.org (Postfix)
	id 66EDB6B05E1; Sun, 29 Nov 2026 13:36:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5A9D26B05E2; Sun, 29 Nov 2026 13:36:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 44AFD6B05E3; Sun, 29 Nov 2026 13:36:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 19F166B05E1
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 13:36:05 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id B23601A068E
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 18:36:04 +0000 (UTC)
X-FDA: 85489011048.23.29B7F5C
Received: from mta1.migadu.com (out-181.mta1.migadu.com [95.215.58.181])
	by imf14.hostedemail.com (Postfix) with ESMTP id C736910000F
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 18:36:02 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=t6irD41m;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf14.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.181 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795977363;
	b=2NBJ7vRlqOweWOwKQ23EX4DKM21sn5oJxhUVNX0ZtDUjtzB5Kl0ygsBX70chXNTTqVmN3k
	KOTHXA+3xWkcIZAPG1qjszWBXwjyeeioutC1/U2f9YmV3Dx6M6mAK/F6g0WfTD4RcmfQni
	tjcW4shwQBN2qzHhfwFL5pHtM/kl45k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795977363;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+O2GBqH4AtNpEhLN/wm8G+mH0oiuOxFtMBw4u3xFap4=;
	b=s9bPvoyo6H7meyiUiSJt2L3a6RNYJ6mFxsnREL6pnV2v7oUtibOxkWySfoVq9TokyeIZzq
	AJjwdjrd7cDdqgG6U9ctGM6BAuc0reHhyHk2gEfcH2xArDjiDsjENfBdNzTBHq6BhR0v/m
	QwEKb6bFmxUJNtGa/SHulL6/wg2zCzY=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=t6irD41m;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf14.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.181 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=ncOOK6JyypZCAnH3ny/bc7aTVkOBIfxVMsunmowZ658=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795977361; v=1; x=1796582161;
 b=t6irD41m/yQ3ANAZWD/N+vBzYFalv8MS2W85xyzqngqJg3ALPRIt5Pda/gw8eDmeWxXKCYxN
 1wQ5eMTsoYSJAWY2MRFZDSYlpWTsKr3WV545qsdg8KngaOHOmOtn2W77ePpL3tRtRwaqDiQ3VEo
 ZH1Q1nP3R/KTIg20k9BLkmdA=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id b9f44feb3edf7841;
	Sun, 29 Nov 2026 18:36:01 +0000
X-Mizu-Trace-ID: b9f44feb3edf7841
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
Subject: [PATCH 6/9] selftests/cgroup: test cgroup.kill in a threaded cgroup
Date: Sun, 29 Nov 2026 10:35:21 -0800
Message-ID: <20261129183524.1052436-7-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261129183524.1052436-1-shakeel.butt@linux.dev>
References: <20261129183524.1052436-1-shakeel.butt@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: C736910000F
X-Stat-Signature: ywkhqqm9u1uxpm17osda3sx9rybdor69
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam04
X-HE-Tag: 1795977362-26146
X-HE-Meta: U2FsdGVkX1/gEwzHQc0tu4Pa9Qo5ZvA6R1XD04/zwbP/FM1OszI6OvtsLWx7aAJ8TcjK2mqixC7fr9sUb8XzTIZqG8tPo6T0UrLWuUOpZ48CC94UkYrSfnmDM92QeK2kbKE+c4t31XV69ZTutdd7lVLhwCC6U6BNSUXY9+36HiVu+gIrHp5lejOyWXsYeGS2RaVOA3/oQtoezdTw2jCY4EaGLGGG/d2se9t28DjTaSoeNpFYJveCdP1ZQGnP3Gdzrx4jlf2GM1GWxBJjnsaIIgnFR+PBpnxOltgzIrK8YC4VGAU15Cwt/F0kbvJmQYRVOGNZ+RieffeP/V4u89woOfj5vfzIvntTgRxS7IhyWx1OIuzlb04ONydZ5Db3iylWTdJ1BFmRLje7dvvSKOumu1KCJu3+0DD0SEMUZmgET/CGhgXcbs0WxxF1/TppsdYCKRQUVKQgpFETnyzLfYBk0xbrVGP90EJ5YhU6JrOaHMoIQ5H7cEzqUACUqIDL046yHixXuEtRyMGgstBV7L8tovVvmpE4DgbtnKEPYcGZXjrZ5oK/3QSeBXY8ZOtkUlAVzJZ4qjfwZdHdyckwHnIH4DHImiEN0ZRGHmH+4Q3Zs4lMOFwKVdoWE/0qFfOMnSnEg3k2rcAMoPvXYwo36KyMycVySubqSgRcSK+7VOkZlPvwslTEnNj+ItxCg/rPWQu7GhSEYiFqo6aAMyMlcjPvC/eIGAzuv1LNlnljcjBskDAWZLGxJIdXq3sLdSOE5cil8SfFdddz26JZIQL6ersPa5M/GxorVYfjf2l5rL+aVTNA1qiQZUUE+j/ahkDDYHJy6WGxpdQBw9um420eG37yqV77Gcryq5Eis4XH2TwjDUT262WsOlzIzjetnXWe7H0xXfC2kstS6dSh3w7hAZNsFxdJslJeRVM5NYRjiWsfLoh1a1rmD0xk7QTuOgFkkODXwgE9ZePEzY30ObWOLgz
 tuuPyvoJ
 yhiwylVMFjpffxthTztqpMGtQ5j9tVImpeRnVT9eGs0LtH3YMtJ2GjRSzP+iGC2Fwf/9HOX1rKBW2PEzhkq8fpzfpb5eewLwCQgD7urBIPFDiyLq3yV/rCVm/YGckDwAteKCJXESXJmwzgYDheC7IG/rveJLSqMtBRRXiWJMJWfCUGcuRqJCbYoV/BKAD++VrE3CwsA/+qRtYSr+vlTxZXXrDReIk+KNLr+3PuIU+hnq2lYcPDazD29UOyJByodoMSvxU0709U8ONJfYQKokvcojVPQsoHxPHahWR/f8M/PLAF/q4ZvmvPq6R4e7/zQBMF+z560hZ7SmQeLLTabOvePdX5qGEcMuX9Jd3R6oME+ODyF0P+9647Ve8d+NUrCSrAvqyyNIE9+C9dOGzm+T74gifeQwZpaiFcQJY+/rtxUl5yUlOj+iCxWfpCJyc5X7gS7G7
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Check that writing cgroup.kill in a threaded cgroup fails with EOPNOTSUPP
and kills nothing, and that the thread root can still kill a process whose
thread was moved into the threaded cgroup.

This is existing behavior. The next patches change how cgroup.kill checks
for threaded cgroups, and this test shows that the behavior stays the
same.

Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
---
 tools/testing/selftests/cgroup/test_kill.c | 68 ++++++++++++++++++++++
 1 file changed, 68 insertions(+)

diff --git a/tools/testing/selftests/cgroup/test_kill.c b/tools/testing/selftests/cgroup/test_kill.c
index 756bc7193d4b..d3fab2ba732b 100644
--- a/tools/testing/selftests/cgroup/test_kill.c
+++ b/tools/testing/selftests/cgroup/test_kill.c
@@ -471,6 +471,73 @@ static int test_cgkill_exited_leader_migrated(const char *root)
 	return ret;
 }
 
+/*
+ * cgroup.kill is refused in a threaded cgroup, as killing is directed at
+ * whole processes.  The thread root can still kill a process whose thread
+ * was moved into the threaded cgroup.
+ */
+static int test_cgkill_threaded(const char *root)
+{
+	char *parent = NULL, *threaded = NULL;
+	int ret = KSFT_FAIL;
+	pid_t pid = -ESRCH;
+
+	parent = cg_name(root, "cg_test_kill_thread_root");
+	if (!parent)
+		goto cleanup;
+
+	threaded = cg_name(parent, "threaded");
+	if (!threaded)
+		goto cleanup;
+
+	if (cg_create(parent) || cg_create(threaded))
+		goto cleanup;
+
+	if (cg_write(threaded, "cgroup.type", "threaded"))
+		goto cleanup;
+
+	pid = cg_run_nowait(parent, child_fn, NULL);
+	if (pid < 0 || cg_wait_for_proc_count(parent, 1))
+		goto cleanup;
+
+	if (cg_write_numeric(threaded, "cgroup.threads", pid))
+		goto cleanup;
+
+	if (cg_write(threaded, "cgroup.kill", "1") != -EOPNOTSUPP)
+		goto cleanup;
+
+	/*
+	 * The refused write must not kill the child.  A SIGKILL from it would
+	 * end the child well within this delay.
+	 */
+	usleep(100000);
+	if (waitpid(pid, NULL, WNOHANG)) {
+		pid = -ESRCH;
+		goto cleanup;
+	}
+
+	if (cg_kill_wait(parent))
+		goto cleanup;
+
+	if (cg_read_strcmp_wait(parent, "cgroup.events", "populated 0\n"))
+		goto cleanup;
+
+	ret = KSFT_PASS;
+
+cleanup:
+	if (pid > 0) {
+		kill(pid, SIGKILL);
+		wait_for_pid(pid);
+	}
+	if (threaded)
+		cg_destroy(threaded);
+	if (parent)
+		cg_destroy(parent);
+	free(threaded);
+	free(parent);
+	return ret;
+}
+
 #define T(x) { x, #x }
 struct cgkill_test {
 	int (*fn)(const char *root);
@@ -482,6 +549,7 @@ struct cgkill_test {
 	T(test_cgkill_clone_into_killed),
 	T(test_cgkill_exited_leader),
 	T(test_cgkill_exited_leader_migrated),
+	T(test_cgkill_threaded),
 };
 #undef T
 
-- 
2.53.1-Meta


