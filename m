Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 53537606A329
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 17:35:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=sTzkarm/
Received: by kanga.kvack.org (Postfix)
	id 1006F6B05CC; Mon, 30 Nov 2026 12:35:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0B2206B05CD; Mon, 30 Nov 2026 12:35:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EE2306B05CE; Mon, 30 Nov 2026 12:35:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B94A26B05CC
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:35:30 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 2E314160B7B
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:35:30 +0000 (UTC)
X-FDA: 85492487220.13.A7C90AC
Received: from mta1.migadu.com (out-168.mta1.migadu.com [95.215.58.168])
	by imf10.hostedemail.com (Postfix) with ESMTP id 39DE8C0012
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:35:27 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="sTzkarm/";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf10.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.168 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796060128;
	b=M+k3TL6uGxzaRP4A8l2vJo3FaqODlSkNih230adJho4g+1eUKcqEyL1cwVyR3FrUqKj7wR
	+vzdZAIajDQVkRzf/L5TrP2r3e3+OJ/yMdGLftc+468lvpC0vku/+LDuQZq8q10rxrut8f
	H+7LIcMmjOh6tl25gV+3TD53CLBD4H4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796060128;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wYrb0Ql4FSDcjWoz2aMRA9BsELhhAOHvIT9aduOkyqE=;
	b=aAB9w4GSvpKmL3jFZzVNDeTmFK1mGTjOT82pOdpC9Uy/WWNHjJsWJgCvI4Cj7cRmKTBUQt
	LXH90y+qdf1nXkdUqebq6N4zcteDS9St+8GzPVKpY+YuFc+2FQD+ICTJFQChNhegMarvhd
	VHuN4ZS693jj2xjKr3Tvbqr7LPZF9nQ=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="sTzkarm/";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf10.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.168 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=H3Tg5ENR46HuWmcCmfiUT8CKn0nwTynWeJjpplsbDd8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796060126; v=1; x=1796664926;
 b=sTzkarm/Gfy9jmnuLa6LhOZ0+roST4cLKimfL7j4pcyQ6hkUNLTroVhUZ39HeOkdgFO87egm
 JdO5bmKhMMcgzDRlVhg2cCQ42gGdcIVBWN1g0jW44Xl0v0IBoxgtBHK+4JqkyEtERVMmhIe0SGh
 cvROhA1kxS3kjQscKQZ6cl0M=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id db8e1cc085a67b76;
	Mon, 30 Nov 2026 17:35:24 +0000
X-Mizu-Trace-ID: db8e1cc085a67b76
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
Subject: [PATCH v2 07/11] selftests/cgroup: test the frozen state of a cgroup with tasks and children
Date: Mon, 30 Nov 2026 09:34:21 -0800
Message-ID: <20261130173425.4117363-8-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261130173425.4117363-1-shakeel.butt@linux.dev>
References: <20261130173425.4117363-1-shakeel.butt@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 39DE8C0012
X-Stat-Signature: miorbrifdn4p6z6t7fnqey6krkppkm3n
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam07
X-HE-Tag: 1796060127-445819
X-HE-Meta: U2FsdGVkX1/4Y5+d90Agro/iYOCKJJp5HBL1sYszqEYirC+uaZz9Tj+sebAqec1Fs7SA9kvT9926GmlDaqmtoqaWh/WoTzCfBQZ8F6qNb6QE43lgecuIZnkt6dIvgtP1Fr+UOkNmBBST43EHDnCGiz6v2EOHQV1u+mGXYO9k6sVTme1OgSWyXVHY76SlshHhJ+pjrhhBYXpj9LCV4kLzkM2IxgXd6oBKS9JGcuj8srlDEUsjjuFKqmNwag0yTnA/7uHad/Ed1ni69mdQqBwgi/0NyNSwwa/ev6cxT+UwtOmJCSPqPlomiATsSPrKITcwNU+jXyFBsIF9mvDfM9j84JG26RhdRXucF+SOnXTustDOQCu4NGt2dRtAqa6a6+wAAH41clRWP7bm6emPIYHePpoAWUnn1+O8gJi1xF71LriI+aQxqjBNZG6mqYkRcvnE/axaNjLco1uJGmRIDblgmRTYpRGPLA+z5wqWGXi0dkVeUpktC64SfV1lwKeSS45mLQKeZVmoWmhQBmNwZwlUpqRLGV629XxOqYmKY3EJfxJtrZECJ8dLQ5xysp1IKP+e/1fiDK090EGbbvC/8f7qUoPDaKoVfAvuNahHrYy5saEzJqxCZ7kryECaY6VmWb8mUFzK4hoWyCNbxzqaUdqb8RGiL3ZVIWD/nSka9GmTkzpSJ3QmFNOYlNK7vS4IPEksk0SEqITaWMbnp7XaxJ+74I8/PW1KRPo3ttyo69Gucwc0P5HlxyVme5w8VPd381edhn9Zq2AEG1LHgdR3T9+wwxbNOWZded3Q2aM5UbRfQ/Dul3xd6bdsW0HfJv9cWFdvWN4ZA/GdV1M1HRECBYMSqzc4DyoABM8b7OK/WwgsX+JQf7KTbM9if0hqNapZVyitOCcZJYtRFPh3DE+AMNv+0E5bS/QbdHdhyonyEupz0srqc7s18BFux3HbdQyIiUJHn5Jsu+vvikQZ7Lh0CjW
 Trdqu+FW
 568eB2BoOpSK08JHi9FLNOZmjgCOvJSGWexi5ebGFkZr3lHPOp8ZH0k7o3EkqOKya++UchNjqUUwuBeSHdgWrEZiV2HeyTnSHJK/rxcKn7sHBi1KSc2MAVxoUEifZPuFPJ0B5W8FEXecGwZvMvLiB+qG+RFpBFzcJAcdMegW5evuCuPqhg5Fy9otVaMFR0/eHIglryal+9mDUaV+YvlgxNeHhMm5rQ43py7W9Zb4BCWkOFmxpxdR8qcB2j7NG/cNHhe+9aItoa/3xvqXYkhrsnnLZGa4WhIKViKfhsGj/wYnEjFw1ooOiMMTYCioTFg1QNmoql65lMUickYW2dvCB1gr41ddfdLFK0km0PNiphiPBm1OU2a71MdcBEGOsYBIQGcTYJY4JW6Gyxg+eQjLWsLz3v/pENjBX08kMXwO2GwDOWF2k0aXMbTUkBJZW7nxyTfJrGReSQzqxnikZFnbDa3ypmyxM6eB5+RYy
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


