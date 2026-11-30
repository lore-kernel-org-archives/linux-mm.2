Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4AF90606A685
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 17:35:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JpSadZvd
Received: by kanga.kvack.org (Postfix)
	id 40D3B6B05B1; Mon, 30 Nov 2026 12:35:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3E4926B05C0; Mon, 30 Nov 2026 12:35:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 322616B05C1; Mon, 30 Nov 2026 12:35:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id F0EFD6B05B1
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:35:01 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 62C92A0B9E
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:35:01 +0000 (UTC)
X-FDA: 85492486002.03.1A21682
Received: from mta0.migadu.com (out-250.mta0.migadu.com [91.218.175.250])
	by imf01.hostedemail.com (Postfix) with ESMTP id 414D540006
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:34:59 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=JpSadZvd;
	spf=pass (imf01.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.250 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796060099;
	b=B6Ixni9lzhss2rai2vXNcnF2qUYpsH9TLYzE1B6cRBMYAWw8+/hdUVyuEHdNAfWLNDqGxg
	5eGEYpFnCwM/+u+6zmJqGY1w/LZUxVwGe8HkMw7/GNnWOQbQXBQyN+wFwXvXZXleAgdBWa
	06VBA2KyrPqYXNurh3NkL27kM+lrz/Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796060099;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=lI0QGTSr+RgUMbKpcZjL6LDIC4cS/RxZWPWbqa/IPlg=;
	b=SPEsZ3bSM9tU/BUEiw92ntD2/H3+Wsrq1Wx+9ZSvNO1jHftWSZu7FGMiAIpNnW+P3ldIh2
	QHoryL25Y1aPGv9AlCQRI0VlLx3Ty/o0EaFoRwVQGBspTnqa4rxz38FNERyR4hDLqMBAZa
	GoXZ9/TNZeIjFaZ7oNBceiYUTumdWyI=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=JpSadZvd;
	spf=pass (imf01.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.250 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=QBrwHqF1TrFr4hydea0SF4Inw38h7cYRXtom+4neeks=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796060097; v=1; x=1796664897;
 b=JpSadZvdbtxqgEGTIjwL7WBk3pzbq2YPxfFmu3b3jS6WXo/fE6YTfIM+XmFdT4fD51BijW3r
 +S09l4aEA2a8TysjH5930P3qCE1b3fHmm9qI6bOH4TPuZBx3ZBiiNVg3UKEyXwUpr1IrZDeHG09
 S8jPQc+3f7Z1FmsWJ4C57WAo=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 8a19095307bb73e1;
	Mon, 30 Nov 2026 17:34:57 +0000
X-Mizu-Trace-ID: 8a19095307bb73e1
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
Subject: [PATCH v2 00/11] cgroup: don't hold cgroup_mutex for cgroup.kill and cgroup.freeze
Date: Mon, 30 Nov 2026 09:34:14 -0800
Message-ID: <20261130173425.4117363-1-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 414D540006
X-Stat-Signature: r8tw3gcre4u9iyncarao6azu1cwskkme
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796060099-517952
X-HE-Meta: U2FsdGVkX18EZr5EnLN1wFJylDPNUMy1rgR2QJbsJ1QNwlpa6rmw0DUkshmhx/XO64SDpP//jAkaZr6e7YNKmhAmJP067bphrIJ42+Kn4XLjsQzOO0kTIUKdLsRchqI5yw/H5tqT2AO349EFSzgvXgU3CG0z33o3x7uKjgz29xNfzpz1ssHlOfJ+XhdemZkIAjfs9lmXVePNWTYJKWooVXkoEup+CCoPXr9Yhl1LfD/2wZio10ZBr/1o3g1epGZHUNTjMMGdLW8mkoAG1uJLwkBQQtdcZuQgk+vJnMAvQBxjgNQe6RacJcGszpqKNooXJacv/Qmn+wHRr2wGFenpyR1xvure7LyJKLK2CkK4DDMGmpPa9bWol9DrnbEwTYbZ+S1R/md4zDxJgz8SZGKv2u+n0t6JyAf0VCbmd05b6ogTk1yl5rv7/Svgx2Vkh1ORZEic7b1P82wKAkfOomzv6f04EZSy96qIMWQzfWG9ES9DyiHr3dkTuZ1APG5qrE1e0rQm+WHrA5L2hO6FtkIlJ8HQleWxFLFYSDWRmeLVTVWnnMPrD3dmPNH6QWVOr2N36RISJ60TWM9oAOfCORp6Vhs3rUPHnZs3gIpWTEzLFqn9wI44TIK5tkuHsFEgy2nYaXE3xqWjETIMZ5V6+oXNv9TyEewC3XQcInwBgzziF1DCdOMbp+Nfc/15lGmxdkZ0HyIROHw/JgVFlPjkCK1kODDw3rSS2VZzG65zKbTcfUz+/oBOpOv9gZ+A39fDaDLZL3VhWrrooUKu2/sN1Crmz2cM3e0IJlOzmx2VZFpBljj5FILO6rJhCO7BFHpX17ck0PjNsVwKcK0145v8qxcqWOD4iQXACn+MACQP97rGlamaSctJv/DIjTgIQsVbJsGVzNsWKlFsl9R6qyi9RqHoJRU7ocqlMFOBf1uvGgKhNOO92RAFcRKcroWD4DxGgfKCznvpFveWeHg/FKaJzIq
 nVD8YVP4
 mcAinVmwr8xOiHZFUAnVobY/62Snsa6PJQaZ+TBwa3AJJYQERgkN+oNPQTSBVOnf8IHyy9KZmDso3XyraGkHNt3A5LPb6qcWspaAZ46CfDOslGLODjdV3IzvHmmSjZNzEZP44JuWpn7Tc7Lyb1x/VH67KbCIcj+fyp9gINjuMtO0O+BU4P63YvqQxJvk2KUU/wgLKlPr8iFiEDr/fb9CCpAYNxJaAo6HKCmJiaCmXSdxe1cBLXdQZ0L98ibvJhZhlSZ9yUdJZrc3oubn+xnBIXdrZMRjf95ukU8WxzRfHGeq1I5ClVvOUXLz3GxS3+Aw3f9ZobS8BTfNYeg1JNiqQuqzanxmtpGaczh/npl8DJSflEzYwODU3FEEVxdrVAmDmAYUFwHpBSyHoiaA089qQR7PizMu3qaP0DzCx0PSt6eVW7wDAzdsjUZ42IpzzV+7WLixFcxBHvAGH7Px8dcnnQ+1YWxTnodf4fXZS7tdfU1rbsgoA+1deePvenBoWlnhKmS+B
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

cgroup.kill and cgroup.freeze take cgroup_mutex and hold it while they
walk every task of the subtree. cgroup.kill is how userspace OOM
killers, service managers and container runtimes stop a workload, often
when the system is already under pressure. Waiting for cgroup_mutex
makes the kill as slow as the slowest cgroup operation on the machine.

In the Meta fleet:

 - Over the last ten days we recorded several hung-task reports of
   tasks blocked for more than 120 seconds in cgroup_kill_write(),
   waiting for cgroup_mutex. The writers were systemd, two userspace OOM
   killers (oomd and systemd-oomd), buck2 (a build system) and our
   container agent.

 - In the reports that named the mutex owner, the owner was a
   mkdir or rmdir that was itself waiting for kernfs_rwsem to add or
   remove cgroup files. Two more were a mkdir reclaiming memory while it
   allocated memcg state.

 - Over four weeks, a D-state sampler saw cgroup.kill writers waiting
   for cgroup_mutex for up to 61 minutes.

There is work to shorten the kernfs_rwsem waits, but cgroup.kill doesn't
need cgroup_mutex in the first place. It needs every task that is in the
subtree when the kill starts to get SIGKILL, including tasks that fork
or move while the kill runs. This series keeps that guarantee without
cgroup_mutex, and moves cgroup.freeze off cgroup_mutex as well. After
it, these writes don't wait for other cgroup operations (a freeze write
only waits for other freeze writes), and other cgroup operations don't
wait for a kill or freeze walk.

Patches 1-5 fix bugs found while auditing these paths and in the review
of v1. They don't depend on the rest and can be taken first. Patches 1-4
are tagged for stable; patch 4 needs patch 3.

 1. A failed migration can make a task walk miss a task that never left
    the cgroup, for example a cgroup.procs reader.
 2. A child forked while cgroup.kill walks its parent's cgroup can
    survive the kill.
 3. A cgroup with its own tasks and child cgroups reports frozen=1 while
    part of its subtree still runs, and can stay frozen=1 after a thaw.
 4. rmdir of a cgroup whose last task is still exiting breaks the
    ancestors' frozen counts, so they can stop reporting frozen=1.
 5. cgroup_leave_frozen() tests the freeze trap bit without siglock.

Patches 6 and 7 add selftests for bugs 1 and 3, and patch 8 a selftest
for cgroup.kill in threaded cgroups, which must keep working. Patch 9
splits the kernfs active reference handling out of
cgroup_kn_lock_live(). Patch 10 moves cgroup.kill off cgroup_mutex and
patch 11 does the same for cgroup.freeze. Both walks rely on patch 1.

Without cgroup_mutex, cgroup.kill (patch 10) keeps its guarantees this
way:

 - Fork: a child forked while a walk runs is killed, as in patch 2, with
   counters so that several walks can overlap.
 - Migration: a task that leaves a cgroup in a subtree being killed is
   killed when the move commits, so moves out of the tree and inside it
   can't escape. It is killed the way the walk would kill it: a pid
   namespace init is spared only if the cgroup.kill writer is inside its
   pid namespace. A task that moves in from outside may or may not be
   killed; it arrived after the kill started.
 - CLONE_INTO_CGROUP: a child placed outside the subtree by a parent
   inside it is killed.
 - Threaded cgroups: a cgroup can't switch to threaded while it is being
   killed. Otherwise a thread from outside could join it, and killing
   that thread would kill its whole process. A cgroup must be empty to
   switch, and cgroup.kill returns right away for an empty tree.

Three behaviours change, and patch 10 documents them:

 - A process moved out of a tree while the tree is being killed now gets
   SIGKILL during the move. Before, the move waited until the kill was
   done.
 - A process in the tree that creates a child outside it with
   CLONE_INTO_CGROUP gets a child that is killed right away. Before, the
   fork waited until the kill was done, and then failed.
 - Writing "threaded" to cgroup.type fails with EBUSY while the cgroup
   is being killed. Before, it waited until the kill was done. The
   cgroup has to be empty to switch, so this needs a kill and a switch
   that run at the same time.

cgroup.freeze (patch 11) gets a mutex of its own for writers. New
cgroups inherit the freeze state under css_set_lock. The walk sets the
new state of every cgroup in the tree before it walks the tasks, and
each task is set to the state of the cgroup it is in at that moment.

Testing, in an 8 CPU VM with lockdep:

 - reproducers for bugs 1-4: 1, 3 and 4 need no kernel changes, 2 needs
   a sleep added by a debug patch. Bug 5 was found by reading the code.
   The selftests in patches 6 and 7 fail without patches 1 and 3;
 - Tejun's reproducers from the review of v1 pass;
 - race tests that widen each new window with sleeps from the same debug
   patch, including migrations that fail and pid namespace inits that
   move. Each passes, and fails with its protection turned off;
 - a random stress test (freeze, kill, migrations that succeed and fail,
   fork, clone3, pid namespace inits, mkdir and rmdir), followed by
   checks that the tree freezes and empties;
 - the test_freezer, test_kill and test_core selftests;
 - KCSAN in strict mode, with no reports in the changed code.

Changes since v1, all from Tejun's review:
 - New patch 1: a failed migration could make the kill and freeze walks
   skip a task. The bug is in css_task_iter and mainline has it since
   5ee01f1a7343, so it is a separate fix for stable, with a selftest
   (patch 6).
 - Patch 10: a task that leaves a tree being killed is killed the way
   the walk would kill it, so the cgroup.kill writer's pid namespace
   decides whether a pid namespace init dies.
 - Patch 10: cgroup.kill returns 0 right away for an empty tree, and
   CGRP_THREADED is set only when a switch to threaded succeeds, so a
   switch that fails can't make cgroup.kill fail with EOPNOTSUPP.
 - Patch 10: document the CLONE_INTO_CGROUP case.
 - Patch 11: set the state of the whole tree before walking the tasks,
   so a frozen task moved ahead of the walk doesn't run again.
 - Patch 4: the stable tag names patch 3.
 - Rebased on cgroup/for-next 7da6eb0e0177.

v1: https://lore.kernel.org/r/20261129183524.1052436-1-shakeel.butt@linux.dev

Shakeel Butt (11):
  cgroup: don't lose a task in css_task_iter when a migration fails
  cgroup: kill a child forked while cgroup.kill runs
  cgroup/freezer: check own tasks and descendants for the frozen state
  cgroup/freezer: don't update the frozen state of removed cgroups
  cgroup/freezer: test the freeze trap bit under siglock
  selftests/cgroup: test cgroup.procs reads across a failed migration
  selftests/cgroup: test the frozen state of a cgroup with tasks and
    children
  selftests/cgroup: test cgroup.kill in a threaded cgroup
  cgroup: factor out cgroup_kn_break_active() and
    cgroup_kn_unbreak_active()
  cgroup: don't hold cgroup_mutex for cgroup.kill
  cgroup/freezer: don't hold cgroup_mutex for cgroup.freeze

 Documentation/admin-guide/cgroup-v2.rst       |  10 +-
 include/linux/cgroup-defs.h                   |  24 +-
 include/linux/cgroup.h                        |   4 +-
 include/linux/sched/task.h                    |   1 +
 kernel/cgroup/cgroup.c                        | 425 ++++++++++++++----
 kernel/cgroup/freezer.c                       | 232 ++++++----
 tools/testing/selftests/cgroup/test_core.c    | 154 +++++++
 tools/testing/selftests/cgroup/test_freezer.c | 105 +++++
 tools/testing/selftests/cgroup/test_kill.c    |  68 +++
 9 files changed, 857 insertions(+), 166 deletions(-)


base-commit: 7da6eb0e0177edff74d288f94511fa55155d8477
-- 
2.53.1-Meta


