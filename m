Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F38E3606A320
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 17:35:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kqz1/T1+
Received: by kanga.kvack.org (Postfix)
	id 323F96B05CE; Mon, 30 Nov 2026 12:35:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2D3FF6B05D0; Mon, 30 Nov 2026 12:35:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 14DC26B05D1; Mon, 30 Nov 2026 12:35:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id DC6466B05CE
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:35:39 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 5703B1C31FB
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:35:34 +0000 (UTC)
X-FDA: 85492487388.04.413BADB
Received: from mta0.migadu.com (out-42.mta0.migadu.com [91.218.175.42])
	by imf03.hostedemail.com (Postfix) with ESMTP id 3CDAF20004
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:35:31 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="kqz1/T1+";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf03.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.42 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796060132;
	b=ZoZFSK9zEQpGQwH7Xdd5/BBjTtoTbm4tsGOqdURPbU5RpNMNdVbGTzxabXHQK7hogjbF3r
	96fYsYwF5hcl4tqgsD6lZrvFTBVpGsgN1sFt1Sf7KZR7+lzDL092dbpde8UiC0aPmqvMQO
	ZRPPaDY7pa9kUXdyc2sbBoYxSJGTKb8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796060132;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+O2GBqH4AtNpEhLN/wm8G+mH0oiuOxFtMBw4u3xFap4=;
	b=JXG1BmgW50+n755nZejlRrHpXFfY0MsYrc9vv4OhDpMLVVik6JQcORiJQpmQJDSci1EyqP
	ocvmAa0SgIcD3RHaab1h4xz5ZIdhK3CtrnmInSmJE9Gxh4bzthx8aR7HlAYhmvM4I5TeSL
	DG6X1j6+92fcREEryLlFC0ga7t2fPwk=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="kqz1/T1+";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf03.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.42 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=ncOOK6JyypZCAnH3ny/bc7aTVkOBIfxVMsunmowZ658=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796060130; v=1; x=1796664930;
 b=kqz1/T1+ShrliVwxOSx5GLFRXg1ZgTIkh8jdhoACDbGaN2U8B6QPNMV/jJALD6HnXeIv6+Xo
 ehUFsgPO5DqBcQRmvBPlcIFGQNK2PfrAZ0XO52IbRL6dY0aN/eMszcAu8loDE8ugXHWjuByT679
 jVlKa+0HA5kPvU2k0do4AFtk=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 36d75fc5791683ed;
	Mon, 30 Nov 2026 17:35:28 +0000
X-Mizu-Trace-ID: 36d75fc5791683ed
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
Subject: [PATCH v2 08/11] selftests/cgroup: test cgroup.kill in a threaded cgroup
Date: Mon, 30 Nov 2026 09:34:22 -0800
Message-ID: <20261130173425.4117363-9-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261130173425.4117363-1-shakeel.butt@linux.dev>
References: <20261130173425.4117363-1-shakeel.butt@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: 3CDAF20004
X-Stat-Signature: xxi8ddnk4xisdefsjkduk5uhix3my17g
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796060131-133310
X-HE-Meta: U2FsdGVkX19J2Hm/MgNnXT+TB/M/XzBQ+FLOW6eKloO62MceN8kFoERcoRXA6k5hQQNDUf0z+jSLQq+erzzjJRFY+1rpgyC2tMtudcFQOmAef83qKO889ndxRfWTA1WluTHl62d3GH94TdtwJTqaPY/oSumGXHD+wcpSlHRzOR8RWRzHw4DUTX2tAx14aMLXcSHMxQoEPndtvkij+D1O3kmKId5lyP+seQ6B8ZtBoTPH7U6Mq14ANu6kgQ62Ham489ChFfMTsqBj7A2WVlW23ualI81kktO453CeiAlL5wJz0w3OFQo3h0LxPfdB+nAoX6+/DwcqwfiFBpch81yzlLFyM4vmAPX9J9Twe6WxP+f/a5ll9u8rxqNcQD6M1OK0Ax9P9Lod6TlO9kNpDVzHxAukDUNtnxRk1QzG/i5cWFp6NDgdf49e+c52rka00tyiHkDjWBfDtbWaNz91bGsU2CHrtpdTrrGyUciD/vR99xTt09Q+D7L5HniEGppqNEuErqObjsdSHjj1FfzGu94TV5XKPjZHCC4Rt5nL9DxgMibF6a6v3sEgy7vrgaXy0Cd/VnUvMcS8Hv8sToadX8bZvhcALHe9AKmPNcOGkl8LafH+Naz6UtbCQGI4GYmCOhEVf3lodOXxWnRfvt+UPPyLXWh7eq2Ov2w0iGyVjLFFJveHV2toNhkQw/dpgbQHBLxLTTd4szQQLS8gPdL3Am2q4aKfgbO8qsF2zTqf/rdL0v9/zxm7kszxb0CqJHE83n8u8F142ss4Xn4V6hpKuIdqa19vf2UdhEeU+SIqywqyckO4B07IRvNv3Rdv4POkU3crh+qBkTF9hSt6d1njsTEjXu1HcHZF7qxIDRuL6UqV5A8UqKiCTfoNAmOVCq7jJo3TAnP7MQNtDQFA9q9I3IpzgdL/wtGqqV9qc9qjdweeDGv1RAp9rEZBsdV33KMYzaNHVk/hrv5DZAfc7WpAGZ2
 70JRCInY
 zT5BR0DYkxk91pmAQJLSHroifc/XgCMJdDXTRaHhmwNBzOCgjN3zo1zzncltsSLYRpC+KUZkPXwCZ8LewJGcloITq13bXIKthsE9wEjVjeRAmEttfpjk9c3FUl0zel9NTe21sZUga5q9+xgtaSub7v0BF2DC8e4ilxFsDQfTe5JEN1Kko7+YcCx575egj3M6ocK17CnyryX4cZMAjtCBByka5qu0zUbBMgiq1BpySAySKKR+64pp4NxRxlzX8I+0AardPbzCHxrZMsxh7yBhfu4INcfeF8xMO2Tu3GtF6K3jX5vDzyFnvTQ1AYrH5C1Rar60qU1qu5xPtAzhNKUcLfIqR7FbzVO8NbauvHsT8U8yMzi+kn508HbJhGBFf8RvnrUG+isZYxbY4a7Plli6CA7gWAFx7Brv1B+9uhwqjr/ZWQqwm/SB6gJjrKvqufW9jWnRI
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


