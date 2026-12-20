Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7123A606A683
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 02:03:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=c8ByO+vZ
Received: by kanga.kvack.org (Postfix)
	id 3D04F6B05B9; Sat, 19 Dec 2026 21:03:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3A7606B05BA; Sat, 19 Dec 2026 21:03:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2BC4A6B05BB; Sat, 19 Dec 2026 21:03:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id BDBC36B05B9
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 21:03:16 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 3305E120F53
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 02:03:16 +0000 (UTC)
X-FDA: 85562713992.22.7E038E5
Received: from mta1.migadu.com (out-204.mta1.migadu.com [95.215.58.204])
	by imf13.hostedemail.com (Postfix) with ESMTP id D7C062000E
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 02:03:13 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=c8ByO+vZ;
	spf=pass (imf13.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.204 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797732194;
	b=bgdVvItEMjP98IWhchya0uo37hYKOH2LwHi+iYWxzISr3Y6Cx6756UndzC4ZkcKxUrfv80
	7aG9hwQEu4N9PWXvAX+vCsnOF80OHq8dwYkA5IyjwdDtYy0JOSp5YoZX+EAayrIeDFcrqh
	oV2RLP/HdTl1VT9mANaoOewlP87xogo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797732194;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=QsLOSfSON8izL+YEb17DPtpMXcLmRY5TNqKvJfMepsk=;
	b=xng9+lOvrbbfpXnrHCBzqaXyB4Tgl7WziO/nBtVTqwbQh/3t3neIUz0lC1IESPKc9thm9S
	1SARnoySXC/gq3+0ixDfhehty0JCfb57m8jcI6fChqbs+E4WZ1wJZGFGqtIBi1pTciro0g
	RE9O/tQ1GnaB6UWg+23mVRWRAyLp1QY=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=c8ByO+vZ;
	spf=pass (imf13.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.204 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=xdJ7dPFSMAnEooEhw1ePEYgI24JvCZITGK6D4zfZA48=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797732190; v=1; x=1798336990;
 b=c8ByO+vZxrjAkC5BRlbqHWezAMbQhmwNoPDHnYty/8DM9CAkvktSnF/ma/lS9ryOEGUW7w9l
 zjUTUo2U4VbjLKonfvbjzpGdsbExzBrm1zddgaLrYReE0iUMBVPRgCmzdMx/FvF2WyOzrzXm39K
 UwvcEJY03vuvda7NJ7P+31ds=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id c8935f1279685523;
	Sun, 20 Dec 2026 02:03:10 +0000
X-Mizu-Trace-ID: c8935f1279685523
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
	linux-kernel@vger.kernel.org,
	Chris Down <chris@chrisdown.name>
Subject: [PATCH v5 4/8] selftests/cgroup: test cgroup.kill in and below a threaded cgroup
Date: Sat, 19 Dec 2026 18:02:36 -0800
Message-ID: <20261220020240.1706607-5-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261220020240.1706607-1-shakeel.butt@linux.dev>
References: <20261220020240.1706607-1-shakeel.butt@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: D7C062000E
X-Rspam-User:
X-Stat-Signature: y1sx7c15o9gofgyhfyjkk5odsb154oex
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797732193-196215
X-HE-Meta: U2FsdGVkX18fKJ1/mktfifVpnCmciNOuZhRGtcAfK/IKEuoUFx/ecN6UrZCW78+6htoxaLTf9gDuOjXddnDjlwhkobjry+F/3YnzFA15U93P8kcjOr8mYo5yzMEp1J/AWKEUNWd3nZJ+FWdh3JpDMoZjw+detM32GgzEXQ/FiVumOObFLqsEg9XhM4c0KQ7ELRpDCI0ws4TN7XHjXd7UGiTPJ9LjWVz57LQMjP0mTzyaD7Szx8n+cDyXyIpDD48y9+be7SPazMoR3tGIOWf+g2jcDD4QZkjNfTCHirO3pZh1s+ekWXKhAa44GXWKNLyzKW2PmOdt5GyJg0uh4fuIM4juJdlJUjzyMCtRY236mfqT0D1zCCtccx82yvm7TnqgiX4H+LpRAwbSX3qio+p26WI5BDSYi46ZJQnazw7kGVwFaSpB8yC6SvXRV0zLxeIR7Fql0bQqLzQRKhDfOfr5t13jdgUnUm/2dUSO93fS4Lq6Yw8t9LmHU9mmCEOQndrSOd9/eK3Qao4SpCsWpUV5vUk5b8zzdBvJUCybd46YOKF3xJYStR1d6IBNs0Qa3Yhz/ROA3uaHGH5iS9wTp7w6BsQ4lexJuDJL9vrADDemWGwvsd9G2Roi1c1iKJ7TueNVM30w89xkvd25a7LJo61Yyhw9SCgoFWiRYwTW3opPSjqREQqpLbeBhLpa9urJmYBKE1iJGLIPORPnPSqJOcHE9dYL4e5xn19iTJhXDpKzDg8emYQ3IfVGwxQ5DQpInNNakyYkWJ3ljDorqwM2c0ze5S23OK/jadtJp2/CQYrScpJciF+igia8PQ060aC6pfYB/ZdUUIrXT8QNJO+tg1hGkY8ztDqH8DiqF6OHWoiGPmxw8f8iJnZ3/JP6pTQsciEaE9RqWis6YHHobgslejiB/jTO6Qs6oWHYKu9Lm0Kl1ukCwhx7HvEKxn+aUFBpMDzH5d35QLGd7iuvhalUbX/
 mQ6MfcSc
 0aqMB7SRv2ChkOg2Abe4av62qj5ohZQ4ELX0z4182CxpbkZ5dT1ig6C40UMMEbKqctXT6t/yIl5/TctSx9+nAiF1c8jMG3/c/B4nN5XFR6+vuSkLobIHgUnErfhkcf6De/tcLi8+lFq+TKvbfKgX3JSgmFrvmZtLtM08oqhcJDM1KlwLvoxRyOw64BKvpdKZV+ZGPMWsF/tr7QZvYG9bzcYIWxc4eFjLzNYjwNgG/AOJEW0CCR8GIuUAgJKtIbBtsQXJSPkycgWjkpbKxl6uY3ymadFvGMA7EDxEAf/6if5h8ajsi1Djs4eWjoy8r5otmAZKqGRWDCtdWYwmpbpMNg6tHmSUMGeikdofF6w/evlgjJpTy0bt26BjkG42+a4++ziGrs54HqA4rpKRtH/VNQuL6zNaHk2MrjZr2KJy385X00/7BGTjzQmpNm90sFAD6T9HV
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

Also check that cgroup.kill fails with EOPNOTSUPP in invalid domains: a
thread root that became an invalid domain when its parent turned
threaded, with a thread from outside in its threaded child, and an empty
domain below a thread root. This test fails without "cgroup: refuse
cgroup.kill in invalid domain cgroups".

Both tests build their cgroups under a parent cgroup of their own and
wait for the child process to show up in it. So they also work when the
cgroup2 root isn't the real root, for example in a cgroup namespace, and
when cg_run_nowait() falls back to fork().

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
---
 tools/testing/selftests/cgroup/test_kill.c | 142 +++++++++++++++++++++
 1 file changed, 142 insertions(+)

diff --git a/tools/testing/selftests/cgroup/test_kill.c b/tools/testing/selftests/cgroup/test_kill.c
index 756bc7193d4b..87b50dbeb4ec 100644
--- a/tools/testing/selftests/cgroup/test_kill.c
+++ b/tools/testing/selftests/cgroup/test_kill.c
@@ -471,6 +471,146 @@ static int test_cgkill_exited_leader_migrated(const char *root)
 	return ret;
 }
 
+/*
+ * cgroup.kill is refused in a threaded cgroup, as killing is directed at
+ * whole processes. The thread root can still kill a process whose thread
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
+	 * The refused write must not kill the child. A SIGKILL from it would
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
+/*
+ * cgroup.kill also fails in an invalid domain. Once a turns threaded, its
+ * child b, a thread root, becomes an invalid domain, and b's threaded child c
+ * joins the domain of a's parent. A thread of a process outside of a can then
+ * join c, and killing b would kill that whole process. A domain below a thread
+ * root, such as x, is an invalid domain too.
+ */
+static int test_cgkill_below_threaded(const char *root)
+{
+	char *parent = NULL, *a = NULL, *b = NULL, *c = NULL, *x = NULL;
+	int ret = KSFT_FAIL;
+	pid_t pid = -ESRCH;
+
+	parent = cg_name(root, "cg_test_kill_below_threaded");
+	if (!parent)
+		goto cleanup;
+
+	a = cg_name(parent, "a");
+	b = cg_name(parent, "a/b");
+	c = cg_name(parent, "a/b/c");
+	x = cg_name(parent, "x");
+	if (!a || !b || !c || !x)
+		goto cleanup;
+
+	if (cg_create(parent) || cg_create(a) || cg_create(b) ||
+	    cg_create(c) || cg_create(x))
+		goto cleanup;
+
+	if (cg_write(c, "cgroup.type", "threaded") ||
+	    cg_write(a, "cgroup.type", "threaded"))
+		goto cleanup;
+
+	pid = cg_run_nowait(parent, child_fn, NULL);
+	if (pid < 0 || cg_wait_for_proc_count(parent, 1))
+		goto cleanup;
+
+	if (cg_write_numeric(c, "cgroup.threads", pid))
+		goto cleanup;
+
+	if (cg_write(b, "cgroup.kill", "1") != -EOPNOTSUPP)
+		goto cleanup;
+
+	if (cg_read_strcmp(x, "cgroup.type", "domain invalid\n") ||
+	    cg_write(x, "cgroup.kill", "1") != -EOPNOTSUPP)
+		goto cleanup;
+
+	/* As in test_cgkill_threaded(), the refused writes must not kill. */
+	usleep(100000);
+	if (waitpid(pid, NULL, WNOHANG)) {
+		pid = -ESRCH;
+		goto cleanup;
+	}
+
+	ret = KSFT_PASS;
+
+cleanup:
+	if (pid > 0) {
+		kill(pid, SIGKILL);
+		wait_for_pid(pid);
+	}
+	cg_destroy(x);
+	cg_destroy(c);
+	cg_destroy(b);
+	cg_destroy(a);
+	cg_destroy(parent);
+	free(x);
+	free(c);
+	free(b);
+	free(a);
+	free(parent);
+	return ret;
+}
+
 #define T(x) { x, #x }
 struct cgkill_test {
 	int (*fn)(const char *root);
@@ -482,6 +622,8 @@ struct cgkill_test {
 	T(test_cgkill_clone_into_killed),
 	T(test_cgkill_exited_leader),
 	T(test_cgkill_exited_leader_migrated),
+	T(test_cgkill_threaded),
+	T(test_cgkill_below_threaded),
 };
 #undef T
 
-- 
2.53.1-Meta


