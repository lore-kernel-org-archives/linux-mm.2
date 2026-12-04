Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 16229606A32F
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 18:41:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=o55QYsJS
Received: by kanga.kvack.org (Postfix)
	id 2E4EE6B05BC; Fri,  4 Dec 2026 13:41:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 295AF6B05BD; Fri,  4 Dec 2026 13:41:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1AC7A6B05BE; Fri,  4 Dec 2026 13:41:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id E7F6E6B05BC
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 13:41:17 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 776D4120549
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 18:41:17 +0000 (UTC)
X-FDA: 85507168194.23.C45065A
Received: from mta0.migadu.com (out-49.mta0.migadu.com [91.218.175.49])
	by imf22.hostedemail.com (Postfix) with ESMTP id 91648C000E
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 18:41:15 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=o55QYsJS;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf22.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.49 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796409675;
	b=uaA3SIFKfDbCVXArOvgexwm49ZF0EpfLBUnlQz+1jOpabqtluI0GHFT1S4r0a2J00wgq/Z
	qkh7xojLyfD+omW2YBc4W5rPLaN+aINAWz+GSt1KxcVxyujiyHWUju2GyZQOrWIQWaboex
	MqZd42/1YZ4sfy/3uPbjG022x1NtkaY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796409675;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tVT9n/76+1tFnMULs333qQmBWkuagSc52r6ZsYQ9ChQ=;
	b=0Y7qzxGRifVDXIoz0MxNBlZ8b9xkZiD20aQz4T0eJPBnYWKC4CXPZgletGEBt+6AcvvMQI
	QcnEhHfB4LlxOvWx+7nFvQ9zFeVpURvw4WrP7D/5abuRLdVOy54IJ9LAFFkRmFmc2NdCph
	FyH75mdEs6/R2cA2uSSuHPdXSE25Mcg=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=o55QYsJS;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf22.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.49 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=awcqoPLlfmWIwFOPx6uxjWOj2EzD3MTzf9zyayuAOkU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796409674; v=1; x=1797014474;
 b=o55QYsJS5pzwXlPymBt0dqWkawl6XwLgxzizmFtJI4g+Rx2LQa0NONkT50DNyICylunuGID0
 Jn+HFEJPNEnqiXBZKCvKcHDYNsb+pn+JmH6wruCNZ8DUFbqmQcz8oLzVGkbrEGAVzg2YuLaCo+Z
 1tLMs8p7hWayFNK4GUWNeYUk=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 0d7069832dfe2c42;
	Fri, 04 Dec 2026 18:41:14 +0000
X-Mizu-Trace-ID: 0d7069832dfe2c42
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
Subject: [PATCH v3 09/12] selftests/cgroup: test cgroup.kill in and below a threaded cgroup
Date: Fri,  4 Dec 2026 10:40:38 -0800
Message-ID: <20261204184041.1489976-10-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261204184041.1489976-1-shakeel.butt@linux.dev>
References: <20261204184041.1489976-1-shakeel.butt@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: cpcqhif75dcxjjr1ob6x7eansuisbskd
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 91648C000E
X-HE-Tag: 1796409675-403535
X-HE-Meta: U2FsdGVkX18lQIFLNPjPzIqgnTpb8lwU7j+Z5oLoXDDUfhOHiMZ0rtsbsvLsS0lVfYynjzjlF0WfcmAY5RYHuvgYV3gTLdLP2od4Poj7TsnnYeCFVCIlG8AwTlQuN8F/sbawMG3Aw9ZrPvwyjtD0Rtlxy5AHBboxU7CPau/5toTYrinWIJIXvkhUtfx33XDb3kuRNaU/R6/vR1+uOizARpwCFL3Mzm/f4cbgUoFOmyBYCrb2czP/jnx4uLoC+n/XE/G76iJ611drc++0REjxre0Maw1eoeNVSgV1gFe+mniOMi4k7WSSBEUbWNuOo0eiL97Cd9rMkhCwMjOGnpv1lyh4H3vp4JxCEplpfy29OGW0Lvz/AJTNzGOxj/DlN+VlWoEZNnszeIFhP8DCrvhbb9p22m8hJqEvu4UbKJwxJxfw8kqdBhv45/Awp/PyJvYHsWRmnFq+ukW5LO8bUlYf/+w3k3awevYG5/1b8zrSR5vgEfcciuHL++dXY9pOwXJTpTZxBDn0bIosx1j+EmgZkd+mZiH+1UUWfAYkLsWl7E8jUvAJED6QFJUqbZ9K0TlQp6y5o1y7N4qVVYbDzH0pQaLbdM6s1EXWsYngdOyJyMMi3u0Z+XCVz+Y/iK987dVgDYAArnBosqO+Zf+zmF7csRopAol4LVwkra7IKdnWXnViT0spyyShnIKV3/RyCCPLVxOBQwsgp206DaqBrHIqEApjH7cVehlqy1Ob0jQWzyg8uWwl82LEGpUTgKY6F4naZlgnFxu+fpFjOoAg+xR9/UxhRW4nJWdM1SD6Jmuu/PRxPFn64xcD29eLNZHAc0vO3P8AWSAKgQ5LKW1JJvbBg5FjlwoOQpvrcN0LrzVqx+bS1tyx2NngpPpDjDQxNGig/Yx6iPA8qloYfXYoR6eBOBC4b4G8/P+m8IMRuHV3ksxFAsAhYz3Eu5caH71i1aYlj9BbYrH+G6Twa6S36TU
 18A9p5II
 4dsBB0UjGBUj7vscLolmnEkip2VOlh5WtU9J3JP5xK2r+7ha5elzUofx9eAEPDxfnglDR1felNBrfcum+bUCAFDSHW3HSjVNTFYjsa05qw5NaJIq/IPGJUgLh6IhSD4uhkp+mihXxbKFhYvHIbjd2Kf0/gtuly+JNKGiTRE7MHRGS6u7b2CLuuvhuLWedrNl0VMZsUFornOPprQsUDdSPIEsgfLkEkQzxDkOcqyNCjrz+DZnHUyM5Q6D+sgsWltdtGzeXk7D+9OyvCFLP0Qohl3RGGFI+nBnjWdnF2zBk/Iq+k+VjcGBGx7k3Zs7314/apVL0B/BTfzvSvJ46gD8Sy/8761b0hO7RWX7TTjw3ZHbDXR76V4SEnWm4cxAaFP11A2aAdy/16Xuxv0FJIVistbQU1++DJ/VczcxuoQBfXWtjFOQtB/lyqBZspa7R+hB+Y2HX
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

Also check that cgroup.kill fails with EOPNOTSUPP below a threaded
cgroup: a thread root that became an invalid domain when its parent
turned threaded, with a thread from outside in its threaded child. This
test fails without "cgroup: refuse cgroup.kill below a threaded cgroup".

Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
---
 tools/testing/selftests/cgroup/test_kill.c | 127 +++++++++++++++++++++
 1 file changed, 127 insertions(+)

diff --git a/tools/testing/selftests/cgroup/test_kill.c b/tools/testing/selftests/cgroup/test_kill.c
index 756bc7193d4b..e8db5b3356a4 100644
--- a/tools/testing/selftests/cgroup/test_kill.c
+++ b/tools/testing/selftests/cgroup/test_kill.c
@@ -471,6 +471,131 @@ static int test_cgkill_exited_leader_migrated(const char *root)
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
+/*
+ * cgroup.kill also fails below a threaded cgroup.  Once a turns threaded, its
+ * child b, a thread root, becomes an invalid domain, and b's threaded child c
+ * joins the domain of a's parent.  A thread of a process outside of a can then
+ * join c, and killing b would kill that whole process.
+ */
+static int test_cgkill_below_threaded(const char *root)
+{
+	char *a = NULL, *b = NULL, *c = NULL;
+	int ret = KSFT_FAIL;
+	pid_t pid = -ESRCH;
+
+	a = cg_name(root, "cg_test_kill_below_threaded");
+	b = cg_name(root, "cg_test_kill_below_threaded/b");
+	c = cg_name(root, "cg_test_kill_below_threaded/b/c");
+	if (!a || !b || !c)
+		goto cleanup;
+
+	if (cg_create(a) || cg_create(b) || cg_create(c))
+		goto cleanup;
+
+	if (cg_write(c, "cgroup.type", "threaded") ||
+	    cg_write(a, "cgroup.type", "threaded"))
+		goto cleanup;
+
+	pid = cg_run_nowait(root, child_fn, NULL);
+	if (pid < 0)
+		goto cleanup;
+
+	if (cg_write_numeric(c, "cgroup.threads", pid))
+		goto cleanup;
+
+	if (cg_write(b, "cgroup.kill", "1") != -EOPNOTSUPP)
+		goto cleanup;
+
+	/* As in test_cgkill_threaded(), the refused write must not kill. */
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
+	cg_destroy(c);
+	cg_destroy(b);
+	cg_destroy(a);
+	free(c);
+	free(b);
+	free(a);
+	return ret;
+}
+
 #define T(x) { x, #x }
 struct cgkill_test {
 	int (*fn)(const char *root);
@@ -482,6 +607,8 @@ struct cgkill_test {
 	T(test_cgkill_clone_into_killed),
 	T(test_cgkill_exited_leader),
 	T(test_cgkill_exited_leader_migrated),
+	T(test_cgkill_threaded),
+	T(test_cgkill_below_threaded),
 };
 #undef T
 
-- 
2.53.1-Meta


