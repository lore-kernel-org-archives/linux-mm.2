Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 21A7E606A334
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 17:35:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LQNsRlHJ
Received: by kanga.kvack.org (Postfix)
	id BD4E26B05B3; Mon, 30 Nov 2026 12:35:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BAD0F6B05C2; Mon, 30 Nov 2026 12:35:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A9B7F6B05C4; Mon, 30 Nov 2026 12:35:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7C1D56B05B3
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:35:07 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id EE4FD140B5F
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:35:06 +0000 (UTC)
X-FDA: 85492486212.11.0D514DF
Received: from mta0.migadu.com (out-7.mta0.migadu.com [91.218.175.7])
	by imf18.hostedemail.com (Postfix) with ESMTP id CB5831C000E
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:35:04 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=LQNsRlHJ;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf18.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.7 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796060105;
	b=aj4WewTxKlHHZazX9II7uR1/zxnW+VhMfegyDfkpKlpdh5OYhR1CB4mPSxQFCqviZvPJoi
	1DPRupXaNOSTY8bD+3Z7QqADwvbDvbIpMyMhPTBpQCsU6Za8/cHuUJc4hCGmRViwjp4GGg
	47k7WcRx7QP8KXIBAKUCvSWGpn6gQvU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796060105;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IjHamXUboZwDKftzxIS2pZp9J/noWX2TVerpuxqN8X4=;
	b=oYPY40Sirt8H+pZIIufUrtsME7nrCQK6PiTYX5fgIP/rFkoQWQW+kA35QS3Kt0gV7eRiQp
	9v5HqUf/tRrauJkjiIQHIrJYNIcdw/BD+oqV0zjwkuerpIE4341l6BozoNgpZBya7R4qFB
	7O/UUYhfH8ctFdMH/UIvqETqdAlihC4=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=LQNsRlHJ;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf18.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.7 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=VLuinDXpBBj99zDJp/SXXhm65yECQlMeElq1t5OeGb0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796060103; v=1; x=1796664903;
 b=LQNsRlHJxCDjWbblcnSeK9zhC/ZyU7fjdnLS/wm/6nVNxz2L+G6RGStNlxQXdaB68V3EFdDa
 4MM9G1OMSXkEfkfw7ubPJiuJ0BMwQvayYDYVlhvW8vvfxKqg+Vt/OLaG/jt/gLm9uv2yj1aLSOQ
 7VlL9g/MMIccUG4rQPnpFvIo=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id fdf6257cfc0e6658;
	Mon, 30 Nov 2026 17:35:02 +0000
X-Mizu-Trace-ID: fdf6257cfc0e6658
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
Subject: [PATCH v2 02/11] cgroup: kill a child forked while cgroup.kill runs
Date: Mon, 30 Nov 2026 09:34:16 -0800
Message-ID: <20261130173425.4117363-3-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261130173425.4117363-1-shakeel.butt@linux.dev>
References: <20261130173425.4117363-1-shakeel.butt@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: CB5831C000E
X-Stat-Signature: jpwzka1cqsyfssdj9964wz4wfh64e7n4
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam04
X-HE-Tag: 1796060104-539271
X-HE-Meta: U2FsdGVkX19iNUhlNjwmuteMv2AtYZ7O6ObRmolGYuJlGjCeog9Ihkp1CXmfxBZWvEpFR1rvA1xJ1ouc4fKy8sk8vg/93yNLlUsTfetv/CLS9q58btB8KZotpTEfevcBSnrwRFQKuAUbkm40fMxOpM1zZgmllQrU6RZu5FKobi3C8gfJVDlbtph26CCzQSaIbGgd6zMx6JFoEhdObSzrNNqJGkhvvfJ5NBzE94ZgiEcR5fyxZwuzvmY1Cayxj+c+uJ5hWVA7/0a5Dc7w7pHo5Wy5X1AmfGLQjzygj8x6EjOWsPcYRTs+VKnVxK1wtzaA634JjajqtAfXV6tN/O9yhsqfoVwyyHhmOy8bkdTclqy6qu7CgsT8yaUBChfs+CDM7/FFD2+7cULIVVFqcv6td3MFFJjcvjy9BZCtZYACmyhifmKaCradxgwcfKtJa5lC2iD7YnssvSPFVkcW4RiHodevA9oJ+XhEM9ktfNBvQSBQYz/qt8gLcAUuJmPfn8o7UdZQJG+TUx9HnZdeqo+YeRwNRZFqMe1+dxxEYlZxzQ/A1DFcNarmgbAsJ8+3p4ROW8SvCZ+eZtP2jPxGlfFnqbBDzn5yeZSKCCp2AmJxyc9LJpQL+VN9J1AJ+P9kO3UGUCqQuqT3qxqnd3Qj/WTYeQrjUDp07QuhsP7V/ZX2e3oMCJC/LhZbAI3wY/9WN5nPXI0AFmQUPwqtru/RzDIJyh5VrtxYRUlEr12N4AUoXwLkM60VVEaFDvy3SHO0UBEkOL6TFMyh4NTAlTCJTRTEJFsm5OG7AFCZTbt5Txw5gKivdsd37nO9PRlEYef+irQXtvschYiAx7DyoGmbJ3OsIv6n8G/bBrEwByVj3i9YcYqYV5wcG3mjN3HK9NK7SRAqSd1UNc0WPKTs8lLGSrvE675idgp4KLwi1CDyWMEm8qlVetr3dD1XKVqKqONbL9s/MYK4eQyjYdIJJUgCN7k
 CdMOET59
 2ABB4pAagKIlGVwXjw4zwPs3vOxnScHTLXK//RvND9KdD04YwETuhrwUv6sxAzMGgOIdGdAPVglm8iND5/scYm1wqyPhV9YEOBmwLwksq2Gh03dAHlrXjNyKjDcAlDzhmG6mo2yEvAduZwt+4YCxK2AhotaI7sXWAFy6gLk3C3xS+R53QjqWtiZd+wUUJ8st39amzSHx5hDSfSkqrUqY3WQwL1b3UusnHP3JKP7TPGzkKAz8g4KZCGZz6LFINnimXL8ignn7/FTQKZsKMhB3NIqGafTmZvbiDMAfRZHlW+3OeP+CG1Xs3osgd1noLugLokeHh8J9vfEJMrBZV/V+1kyL+Y4A1MhafyAZSmioiICLG9pu/Oq0z0cKyb5sUHp0H4iKS66m5YIfS1C9ZXJxV7X5drvy8wHEaRj07bEDbr7OGhS+qRPvBGrtoQeVd8xNlKZwAZ64Eqm0GTZ3QlDzjJlz/Pw==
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
index a5a7395dc5b8..0fcd2c1b0da9 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -4329,6 +4329,14 @@ static void __cgroup_kill(struct cgroup *cgrp)
 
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
@@ -4346,6 +4354,10 @@ static void __cgroup_kill(struct cgroup *cgrp)
 		send_sig(SIGKILL, task, 0);
 	}
 	css_task_iter_end(&it);
+
+	spin_lock_irq(&css_set_lock);
+	cgrp->kill_seq++;
+	spin_unlock_irq(&css_set_lock);
 }
 
 static void cgroup_kill(struct cgroup *cgrp)
@@ -7208,7 +7220,8 @@ void cgroup_post_fork(struct task_struct *child,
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


