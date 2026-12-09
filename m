Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 463EA606A334
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 16:56:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UrbYcT8g
Received: by kanga.kvack.org (Postfix)
	id E9C3F6B05B7; Wed,  9 Dec 2026 11:55:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E72886B05B8; Wed,  9 Dec 2026 11:55:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D89F86B05B9; Wed,  9 Dec 2026 11:55:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 9B8F76B05B7
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 11:55:54 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 0984AA047F
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:55:54 +0000 (UTC)
X-FDA: 85525046628.11.806580E
Received: from mta1.migadu.com (out-108.mta1.migadu.com [95.215.58.108])
	by imf21.hostedemail.com (Postfix) with ESMTP id 0FBEB1C000C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:55:51 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=UrbYcT8g;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf21.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.108 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796835352;
	b=nTjgWL30dRm0q2vq9WMcj8GXgjBwbMBucbGLcLqtBLMMvR+1diiJcMTEIq6/mUsrwZl3vo
	u2T9ss7WMUu7WHXFLKQL2CvLbyC8WmEOve6W5idj7Y1MxF8+ci7HBMdOP6vdxzO7Keuz0t
	ncTXFRiINjsoDrKBN342HtvMUQ4jCa0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796835352;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hoel9U259/fYFJZcGf7sUQxvkfoIVpeIt9P+uZb2Ytk=;
	b=jIo0ZZBO0f9TWdPgtnwFHyWX6IoZIez7BzBVrDVje4zWbDzMkSWDk/xr09QrRIhO3Pq/ux
	U/aXYlNV9C45eYko2KtMbyvnMRHNcAArHnFRwCxwQqJtocJZyrZMn3MpucpMS0HZnIE/3w
	SXYhzvEMs+Qc47njALuer5vsGDL5Fd8=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=UrbYcT8g;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf21.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.108 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=vhSAnb2OdefSAadE2fhkhpGLDf1kezhcEJ+yaHdzG7w=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796835350; v=1; x=1797440150;
 b=UrbYcT8gathoHXMl+zsb5o0yxTiPtLEA8FFUdeUtG+xbRy/fhb2VXY6w06sGDXJMX/Ynphfv
 rAOW5C5nJq00pMQtFCXwIJxDWTKKazRuWvV4Sb+/SxLw/94jfDKebc0wtYmnqJTvATaPxTDVJ6b
 78YoYOcEM4imRxZ49cw+Srys=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id dbab82e4a6355da4;
	Wed, 09 Dec 2026 16:55:50 +0000
X-Mizu-Trace-ID: dbab82e4a6355da4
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
Subject: [PATCH v4 4/8] selftests/cgroup: test cgroup.kill in and below a threaded cgroup
Date: Wed,  9 Dec 2026 08:55:21 -0800
Message-ID: <20261209165525.3433580-5-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261209165525.3433580-1-shakeel.butt@linux.dev>
References: <20261209165525.3433580-1-shakeel.butt@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 0FBEB1C000C
X-Stat-Signature: 7uaqr5jowcks1r1rjxo5ggpzr1xhytez
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796835351-262319
X-HE-Meta: U2FsdGVkX1+miSCjjeRW7LvuZ48/xu2IBmex+owFCpGpGnViP6XZKX8wtDDbE/tKWLxwt90dqpziUYmbWaSmpSyzn9d3fa0f7P/TmXykEiGH62R/6EbKROu3LGdO6EGEeL/EOEcuJcPc/I322lFMnyK7ycOuJz2GzVzSjLyhLDzB0IQoaxlDx5cA7BhOBA9dtU6pYqCz1vaM+oNQHhYofSMbkwQnn8akujs2GUVQ88dF+nGYIzLEXjwJYmcXE0huX20nWhi7k6AvSIhMUqFxucJ6FAy7BEbS43cZ82whvq4ZPf6T3+qJOq+XJ8mCRCv3QRW/DIhPU/LxROXKvm0O4NN3XkuQz+0uESyetK2k/E22lzRfQWPzaplFJApLnnl+vpvSi58R/QIB1p6eS46n3MiVa584WJQLtLL27XSSwyCVvnG2wZWzetgUQXv5axYjRokeSvY8MsbqVGIoUmkboX3MOmcP5J4zjkBXLpJh7I92twNnVFHt4/cwfVEbBQQN0SGvftIb09uXk4MgnkBVuglZbyLRkIHUsNTYzPhRsFKjFLMbDcOIikeyCs+M9OBJg4x6S4iH5UIqiY7bJOoPGx3GSWNe8QB3ja8VSrmE51Qz6SyLMmBUeK+OsJD+S5stpkdMlJ7VHC+fA+2vTtFsO7QKbM8vNaRL4l7/v6dNG8u1OYotDOinipCftK1wDItoJALeqCpMtOvdyQfFQ291LfK/0RF9ExTcFPs+5IzYNnmvnSomsMHFPD+eN6gs6ckw789OzXoqfk85Z2DYm7wXJ1kN/QojpYjK53k8jWqPh7VHXGu7qtQ5SBNnlBwAcy4Tnehl6CRj/+UI61Z+qZWNHhiYjwDv5eQzQfUIokh2GdCdptofa137hTtT/u5KFPy/x8uCEPoJQcmYduMHMApfMagnF1pbD4KyH/KiXijiM5HUhA0mv1b33vqVX8nCxmVl/mOlwwjpCKp6qVKLfas
 6KRDJqnn
 lQXs6l1l07XNJmQq0yN7yENagFR1XI+gOYt3+ReTDUWobq8CmRA4TRG70lbVpTMs+08qcTk6PspPRdCfyjp3eyjvsIF8ixK8UDCeQv2Vq1fGSInYlSHnydw/rWd0sf/rzocZiVhafYpoHzFGN7fgakqxETUxNjj8Z64TpK6fYmIM2jbCvzT5nWtqOMADnM5EbVyZH4GXMYVv/Ow1Mu53K9JG/OzREGsSzZBljIWj9+aZQ3cEuuXO/sBUUEYbVJjoNnkwuA9435EAubBeIb6zNafw03QzOMrMZaXMhuZXBIeVFwrhDeDLQEoCo/rj5IBALSc0tQNZ/tMHyW2AIzyUSD8D6rCYVTxxDourSavVgVjU39Srgcz8DCgqmA2ZUWAcO9M5E/e7ashWhMHOfralsmxVXepAnG7CuD8XTmc7h09uHLPA6Vy09UWXvjag8iYRpUhUf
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

Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
---
 tools/testing/selftests/cgroup/test_kill.c | 142 +++++++++++++++++++++
 1 file changed, 142 insertions(+)

diff --git a/tools/testing/selftests/cgroup/test_kill.c b/tools/testing/selftests/cgroup/test_kill.c
index 756bc7193d4b..ed4d1dd557fa 100644
--- a/tools/testing/selftests/cgroup/test_kill.c
+++ b/tools/testing/selftests/cgroup/test_kill.c
@@ -471,6 +471,146 @@ static int test_cgkill_exited_leader_migrated(const char *root)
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
+ * cgroup.kill also fails in an invalid domain.  Once a turns threaded, its
+ * child b, a thread root, becomes an invalid domain, and b's threaded child c
+ * joins the domain of a's parent.  A thread of a process outside of a can then
+ * join c, and killing b would kill that whole process.  A domain below a thread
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


