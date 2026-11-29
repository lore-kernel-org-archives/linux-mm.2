Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 19E7B606A335
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 18:35:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jdW9ZBjX
Received: by kanga.kvack.org (Postfix)
	id 2EC796B05DA; Sun, 29 Nov 2026 13:35:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 29D276B05DB; Sun, 29 Nov 2026 13:35:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1B2F46B05DC; Sun, 29 Nov 2026 13:35:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E6D246B05DA
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 13:35:53 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id E80381A079D
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 18:35:52 +0000 (UTC)
X-FDA: 85489010544.03.D29F5BE
Received: from mta0.migadu.com (out-202.mta0.migadu.com [91.218.175.202])
	by imf15.hostedemail.com (Postfix) with ESMTP id DCC31A0006
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 18:35:50 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=jdW9ZBjX;
	spf=pass (imf15.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.202 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795977351;
	b=nBteND2VYeYRQ0gpTjKAxkcz65MJuDeczag5xfom6NFr5liuCiFDlXk5403kKrh5/2H9eD
	yESJjm/9wOSGew+af/Glti6wblgsfj8VgkenM/9/bAit+yNeGMwlnBtE9DzoFE8AuaGjQg
	OZ9bQmbhClIsFJbAZwavdkab6Y1QH1k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795977351;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bbF7HY+5QxQaUlNq8jlWeI2XkA+0bWhktzPDp7tSTYA=;
	b=2wfEIQ2FtjNvs3pVcsS02wPTYacIRmH/8naIXzh5+Pj3AAc4++x7ClVbLNB1p/7Pd3ThHi
	mpXtxRep9pnBe9EB1XAsaetRjPUFZzojLvB4We1IE/fZsQUi5O49Dkq2xI60XyX7xxa0XT
	9IzF3rk0cJWT6Jbrw3R0rQjP1sxymUM=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=jdW9ZBjX;
	spf=pass (imf15.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.202 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=KBMgTb7cHo8yNzJi3/fSAcjxM71Q9XxisgVnBSUiWgw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795977349; v=1; x=1796582149;
 b=jdW9ZBjXWbaIwau9T1EqgVdWsBSTsjaLiTAvhsBo3grRVhbzk3IP3gBxR2ty6u6TPOmj8gHv
 IWWT4CrIrMRfMmRSccmputpWipJj6eencq5VcJj8x0fkb2eroQLUh7soWi8FH4XX7Q4R61yrUC3
 R+ymd9SK6Hvc2pdRPu9wtMBs=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 4cc90064aed20ee1;
	Sun, 29 Nov 2026 18:35:49 +0000
X-Mizu-Trace-ID: 4cc90064aed20ee1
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
	stable@vger.kernel.org
Subject: [PATCH 1/9] cgroup: kill a child forked while cgroup.kill runs
Date: Sun, 29 Nov 2026 10:35:16 -0800
Message-ID: <20261129183524.1052436-2-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261129183524.1052436-1-shakeel.butt@linux.dev>
References: <20261129183524.1052436-1-shakeel.butt@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: DCC31A0006
X-Stat-Signature: h8gebdqdazoq4u7csnf4oo15ix3e4kcz
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795977350-993517
X-HE-Meta: U2FsdGVkX1+P9H6oyB8ZU9+zjyRNAmH8Hy1VW+q7B2DVTsUJ/9HwY9Ye3wIIblkGFHyKNgCbdT6+doDHszmXKHXCjuyZUpdCJPszCv/ZPRYekNr5MMnMSqrCrPj9b6TmfsCdAjerrZUj6mhie8LKhznx7vrqRQ7I3Gpt28qwRWyKKwsiqY235KopS/SRadqbZz5pDViEijtHGkIKW6ogGjdNEyLmy62LbS6vg5PuhvXrJgvQtFh3C0vUOPsm7iyj9aQTOwwS8zWPuxAZCrgfxEenb5zWPAfgp5CH+rUIzHHjQuPZa/0z+R+hBFXoLvKdAj7zijUkf8BkTJwLBcvtNeTseDFgH1Lx04WhpGzp/DH9reJKhmbD7McU64TNO0F73/WGGj5WQ5Ctgm7wNVATkE8ulHHdWT/ZKPb2eIajj+tqNBAja5UmXUx7APzrRjOhKNffSNGnUS8QlHGc53xzlz6qIegGe5d3VWJ5nNcOw6nVSgNyGOf7QAU9eXvVJ1LI2F68wL7UkUt9GwHXkmhNpntC9gW3rgefbw5GiikqQzYkGx2j7jETCsaCLb+t1kQvbU0L5/g/0Q4TL6kNRmEOrTPPt8t2AiSRfgxQe/Ovi8Zft+7jBHdEKD26lXf1L4X38YmdAVb6Qi6XcMcvlX/KU4hAOzVGtMieXi0ZB7ch9PYjRFnAmdgrB9s+EqUsZt5TQ3KMppugsJI3uUGsqShR7th1NUI9iu4npkNUtcZRj2YBWfe0fOXwriHsV9aKuAcXVWP4a4MP5orMqtRuodD/EiS5PodXVWZqrBDxQWb9/m5clhnMwYPsFozEypOCO1uDWpFSSAuE5sbjBb/MO0rspJT2OW8yFt0508X3+wwQWPWT2UoeYDik3nBjvH0CErXzRHLUKZY+glZFGEX6/zJYY/TuL4oFsMxZPeWlfX4PmdrI+5DCavbY3MFBZoBCNvN2hTpH2zEde9htzQ0sfnf
 E4mDCriH
 Hk96hZaw4mqvq7oVTNZcJbp4n8jDewWOeNPbe3yaUIx5q7AGt7+6hQW9rtRIRq2L0pXyDSX9VAGlSkD5fPHBaIobzPunKh4QadvFxOc29mplBINEfME6aNVtwDGw56CawpU4YrBnHbuC+XexeQMXmF7tOQfiLxbd/Xt31nIw4jHm3AY76eLp2hMrHiG3YFDFVwXd54+EOpDlJiypFnm7huYTWxngVg/A+bDbmC3OL73QtLKyTgrjmxaD1ZSMYjgp61iPm3KYT6lAr6wAXq97QKv8ExAq8f/uzd9juDxvpnjQT4HPdJ/snhLvMeOs21VsLT4y/FTqhtfzhmMIJSdNwE/TsADcPswN9xGCsfmXWMsf08SkCLXL0XOJ0OW7Tqluayk5BzwNMjpAFtaifnaTWpSu9TQv4ob28fqYbw/4G0yy0AJRCJ9vTtDfe0DUGu5ATOQpGBMP071s3KvB3xSFiMSu4gg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A process forked while cgroup.kill is walking its parent's cgroup can
survive the kill:

  kill                               fork
  ----                               ----
  kill_seq++
                                     cgroup_can_fork() reads kill_seq
  iterator returns the parent
  and moves on
                                     copy_process() sees no SIGKILL yet
                                     and commits to the fork
  send SIGKILL to the parent
                                     cgroup_post_fork() links the child
                                     behind the iterator; kill_seq is
                                     unchanged, so the child lives

The fork read kill_seq after the kill started, so the check from commit
b69bb476dee9 ("cgroup: fix race between fork and cgroup.kill") misses it.
The window is the gap between the iterator step and send_sig(), and
preemption can stretch it.

Make kill_seq odd while __cgroup_kill() walks the tasks. Kill the child if
kill_seq was odd when the fork read it, or if it changed since. A walk that
ended before the read has already sent SIGKILL to the parent, so the fork
fails. A walk that starts after the child is linked finds the child.
CLONE_INTO_CGROUP forks hold cgroup_mutex across both reads, so they always
see an even, unchanged kill_seq.

Reproduced in a VM with a sleep between the iterator and send_sig(): the
child survived in 5 of 5 runs, and in 0 of 5 with this patch.

Fixes: b69bb476dee9 ("cgroup: fix race between fork and cgroup.kill")
Cc: stable@vger.kernel.org # v5.14+
Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
---
 include/linux/cgroup-defs.h |  5 +++--
 kernel/cgroup/cgroup.c      | 15 ++++++++++++++-
 2 files changed, 17 insertions(+), 3 deletions(-)

diff --git a/include/linux/cgroup-defs.h b/include/linux/cgroup-defs.h
index cbfe8937647c..0dae54b033e9 100644
--- a/include/linux/cgroup-defs.h
+++ b/include/linux/cgroup-defs.h
@@ -528,8 +528,9 @@ struct cgroup {
 	int nr_threaded_children;	/* # of live threaded child cgroups */
 
 	/*
-	 * Sequence number for cgroup.kill. Incremented with both cgroup_mutex
-	 * and css_set_lock held. Readers hold either one.
+	 * Sequence number for cgroup.kill, odd while a kill is walking the
+	 * cgroup's tasks. Incremented with both cgroup_mutex and css_set_lock
+	 * held. Readers hold either one.
 	 */
 	unsigned int kill_seq;
 
diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
index f6df19241772..3d56f7417fb6 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -4300,6 +4300,14 @@ static void __cgroup_kill(struct cgroup *cgrp)
 
 	lockdep_assert_held(&cgroup_mutex);
 
+	/*
+	 * kill_seq is odd while this walk is in progress.  The walk can signal
+	 * a forking parent after copy_process() passed its
+	 * fatal_signal_pending() check, and can pass the parent before the
+	 * child is linked.  cgroup_post_fork() therefore kills the child if
+	 * kill_seq was odd when cgroup_css_set_fork() sampled it, or if it
+	 * changed since.
+	 */
 	spin_lock_irq(&css_set_lock);
 	cgrp->kill_seq++;
 	spin_unlock_irq(&css_set_lock);
@@ -4317,6 +4325,10 @@ static void __cgroup_kill(struct cgroup *cgrp)
 		send_sig(SIGKILL, task, 0);
 	}
 	css_task_iter_end(&it);
+
+	spin_lock_irq(&css_set_lock);
+	cgrp->kill_seq++;
+	spin_unlock_irq(&css_set_lock);
 }
 
 static void cgroup_kill(struct cgroup *cgrp)
@@ -7179,7 +7191,8 @@ void cgroup_post_fork(struct task_struct *child,
 		 * child down right after we finished preparing it for
 		 * userspace.
 		 */
-		kill = kargs->kill_seq != cgrp_kill_seq;
+		kill = kargs->kill_seq != cgrp_kill_seq ||
+		       (kargs->kill_seq & 1);
 	}
 
 	spin_unlock_irq(&css_set_lock);
-- 
2.53.1-Meta


