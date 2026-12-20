Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 450C7606A332
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 02:02:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=sd+foM9j
Received: by kanga.kvack.org (Postfix)
	id 2E43E6B05B0; Sat, 19 Dec 2026 21:02:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 295FE6B05B2; Sat, 19 Dec 2026 21:02:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1AB406B05B4; Sat, 19 Dec 2026 21:02:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9D4CB6B05B0
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 21:02:54 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id F0B5780F9F
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 02:02:53 +0000 (UTC)
X-FDA: 85562713026.02.98C3931
Received: from mta1.migadu.com (out-179.mta1.migadu.com [95.215.58.179])
	by imf28.hostedemail.com (Postfix) with ESMTP id CC5B1C0002
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 02:02:51 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=sd+foM9j;
	spf=pass (imf28.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.179 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797732172;
	b=q0OBBdckvSy25yiGzy505Y8auFvmiOm45ZCzMb+F0uMYhXaMXwZz7EncRMQUnahtTv/Xzx
	49I2Qk1ED+JgLpyxf6fsqZIKG6/Lse0nFmcOunVxCcY+xU1j/FhsPr/p3yfQVnfRiWmuLB
	1vPF9YwfP9oVq49r/9OxJbt1TlP0nnc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797732172;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=bK7gBgsoA+NEcuwCDFE/m1HKnv1x7g/rQXVWsL7vti0=;
	b=mCPY/4/7+XMsOz6dsyGKx+WeHHqcBtk6LRTJu4AjBO2/kDwhsFi2YRPPjs5wn6Cg2dE2L3
	NhG7DdVt9ZcumNKW5UxiRmCUEouTUezNOtNo3ODGTi7oLw65OU4dJMPh3PLqI+pcpHw3AC
	/vZLwSsjFjp7fV2SNhZ+P8POMf8UKtU=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=sd+foM9j;
	spf=pass (imf28.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.179 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=QU3raBm8KJ+KUq1SB3fv2XjHm5uiM39uYaVPRq/IKkk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797732170; v=1; x=1798336970;
 b=sd+foM9jCWiW4n4h5M6FyJBOjUsEpShlJAzEyizdzO40rP5V6BS97nwJX5RnBFFDortME0X3
 N6dyyAbfYJrTTR2MQfrBiVmFVUoAFgfsLD761Fzb8ECiHfm6oV+tMduMjGq1TE0H9NBLqEVKOli
 71T0PZz4FjLhzYt/afLYLdYo=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 0957e0059e66ab12;
	Sun, 20 Dec 2026 02:02:49 +0000
X-Mizu-Trace-ID: 0957e0059e66ab12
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
Subject: [PATCH v5 0/8] cgroup: don't hold cgroup_mutex for cgroup.kill and cgroup.freeze
Date: Sat, 19 Dec 2026 18:02:32 -0800
Message-ID: <20261220020240.1706607-1-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: CC5B1C0002
X-Rspam-User:
X-Stat-Signature: 5pjuhrq755schbcfruxiqmbmc94ajif6
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797732171-594285
X-HE-Meta: U2FsdGVkX18O32IsW1+GyuU6Dn/CMM0Pj+ntnHkSAupxzh322q0vLrXHjaStMSZiD4wcIL0dFM+gjeswFDHNXE43Er+frIJ5ljkHXV2RDc9dRHRBffGWtNczAdH9/U8Bqg7F3QAqaH/YYJ3Cq8rMtlrKqVxsGnUa0vb5uM+lfDnrmp/h+j+kA5zIqVYFam6rQq2poUfL2FP62qYlcmdMHlJix17O8+py8kNzSApDJNDGUqTDP6xv3X480eeNCV+jpPdxHvTsSCsaHqUlrD7m95eBek2SgxXoPM6gJTShMMdArNgj4nbTYTkBthk2TWQkZ5/I0MqlHr0qt2wInyqXuf3Tcu/bjt6bi8bFyFltb/REISh8SBKPWb6o8rrtgyB/4SER1WzJNvGs8IsAsoI4ZuBsvbZYMDc90k2nM1/IlzgGJDjX/LmhUaArBwjUb+og7TjllJxdbCOUAfhGKodxeY6HAZrq2GJ3pI06wJTOOKtr1ASzJMjCZblFpWZbPiiwZ6tzFGtErzvbYFbkNMzn0JUljHVwM+aYzNjHP1619VLYgad5NS7CdBOfAHKRCSQDNngdDoKiY0JEaJd43zqPsaH1i0tA+lLSOeyQUg09NIJt9PPhGKQkl5VY3hsGaaHSeehgLe1RkWdJEYxaY3c1zOzRplwcEehtPebDFDij+M77fgsskHRvPCsDXZIBek+LT6K7/zpRnsMzl8pScbQl3x9zUcWXaiqu++ePQO6KstB67u2vh/AOO6+yHDq+cAYoWNLh7QeVPRzlZmdSKXpeukXWroCdDkl2IPchS3m0yLNbVc2bdariaptzfFTO7iBGs+9GU6Rn218P7UrsWsklkL8AK3Mw6B4r5t9RphuZ/D2f75TpJgv1NancCMfh4Ay3sWBRCETaUW/2SEAAyMP1CMNVUqDN/2JifYMM+mzqXKKPsAlQso98Xjun0H3W7glYhQKTeT4P6cOJpQA8VOo
 gz+3MEP5
 GRSqXbXHFXzbQOeX5NOMQIVSUXbrU3A5kMmkJxrr2Lr/raZVbK7DVmYu2k0rynkR8EUS5V0FA6N0G6GsHmgGYreE1FRHPjByyt4blA6dKagW5rsIKcr5qzGhsyY/gh2MkSYqqGEHh8eqJKD8EFPq7PYti6VDIPSUelJzbBrFsdQlzhjzyO5oMdaEPi6unIWeHfOUIxmk5s5CdBzGgOIdbPyvBrhWFRlwRuwZbZW2eTvD82FjhYWZfQfPyQ1nYlGibVMAKFy8A6fdk2sHKy8wYTEoE8ETV4ns431pvcRG8tDQ62SeATxCAi9/p+FTILx5dwqWhImoUPPxlpKuWJKopNyA+7oA8b8WOPqO2nTdbG3oIrqi2PKRmaSKuvAkBlptPcOpn9SqrAIMxymNlmXj7DGq7fRs2uqsV3zp/DLFPnNTuE9yQGmz18oh2tM1ohHuuPD3OAwURhfE9iDez285LG7vL6VHxxScMhLKrCjFK6lWopOK4FbyI9GbvyC/uLwaQoe8B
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
or move inside the subtree while the kill runs. This series keeps that
guarantee without cgroup_mutex, and moves cgroup.freeze off cgroup_mutex
as well. After it, these writes don't wait for other cgroup operations,
only for other kills walking the same cgroup, and other cgroup operations
don't wait for a kill or freeze walk.

Patches 1-3 fix bugs found while auditing these paths and in the reviews
of earlier versions. They are tagged for stable. Three more fixes from
v3 are in cgroup/for-7.4-fixes, and two selftests in cgroup/for-7.5.

 1. A child forked while cgroup.kill walks its parent's cgroup can
    survive the kill.
 2. cgroup.kill of an invalid domain below a threaded cgroup can kill
    processes that live outside of it.
 3. rmdir of a cgroup whose last task is still exiting breaks the
    ancestors' frozen counts, so they can stop reporting frozen=1.

Patch 4 tests cgroup.kill in threaded cgroups, which must keep working,
and in invalid domains (bug 2). Patch 5 splits the kernfs active
reference handling out of cgroup_kn_lock_live(). Patch 6 moves
cgroup.kill off cgroup_mutex, patch 7 does the same for cgroup.freeze,
and patch 8 keeps the freezer state in one field under css_set_lock.

Without cgroup_mutex, cgroup.kill (patch 6) works like this:

 - Forks: a per-cgroup mutex keeps one kill at a time walking a
   cgroup's tasks, so the kill_seq seqcount from patch 1 still works. A
   child is killed if its parent's cgroup was walked while the child was
   being forked.
 - Moves inside the tree: a migration, or a CLONE_INTO_CGROUP fork, bumps
   a counter in every cgroup whose subtree holds both its source and its
   destination. The kill walks again if its cgroup's counter changed
   during a walk, until the writer has a fatal signal pending.
 - A task that moves into or out of the tree while it is being killed
   may or may not be killed, and so may a thread that joins after a
   switch to threaded. Patch 6 documents this.
 - SIGKILL is sent as before: by the writer during the walk, and by the
   parent for a child killed at fork.

cgroup.freeze (patch 7) doesn't serialize its writers. New cgroups
inherit the freeze state under css_set_lock. For each cgroup, the walk
sets the freeze state from the cgroup's own cgroup.freeze and its
parent's current state, and updates the frozen state, in one css_set_lock
section, then sets each of its tasks to the state of the cgroup the task
is in at that moment, and wakes the task up after dropping css_set_lock.
Walks that run at the same time end in the state that the final
cgroup.freeze values call for. A task that moves to a
cgroup the walk hasn't reached keeps that cgroup's old state until the
walk gets there.

Testing, in an 8 CPU VM with lockdep:

 - reproducers for bugs 1-3: 2 and 3 need no kernel changes, 1 needs a
   sleep added by a debug patch. The selftest in patch 4 fails without
   patch 2;
 - race tests that widen each window with sleeps from the same debug
   patch: tasks that fork, move inside the tree, move out of it, are
   cloned out of it, or fail to move while the tree is being killed, pid
   namespace inits that move or create threads in cgroups the walk has
   passed, cgroups created during a freeze, and tasks that move or are
   cloned into a cgroup while it is being thawed. Each passes, and fails
   with its protection turned off;
 - a cgroup.kill writer that keeps walking because killed tasks stuck in
   D state keep moving inside the tree dies on SIGKILL, and a writer
   inside the tree stops after its first walk;
 - several cgroup.freeze writers at once on overlapping subtrees, with
   tasks moving and forking and cgroups being created and removed, leave
   every cgroup and task in the state that the final values call for;
 - a random stress test (freeze, kill, migrations that succeed and fail,
   fork, clone3, pid namespace inits, mkdir and rmdir), followed by
   checks that the tree freezes and empties;
 - the test_freezer, test_kill and test_core selftests;
 - KCSAN in strict mode. The one report in this code is a read of
   freeze_start_nsec for cgroup.stat.local, which freeze_seq covers;
   ktime_get_ns() in the middle of the read section ends KCSAN's view of
   that section. Mainline reads it the same way.

Without lock debugging, in a VM booted with mitigations=off, a freeze or
thaw write to a cgroup with 1,024 empty children takes a median of 74 us,
against 79 us before the series. Twenty moves of a process with 4,001
threads took 44 to 73 ms while 512 kill writers ran on another cgroup, and
23 to 26 ms without them. Before the series the kills held cgroup_mutex,
and the same moves took 0.5 to 1.9 s. While a cgroup of 10,000 processes
was frozen and thawed in a loop, forks in another cgroup took 0.12 ms at
the 99th percentile, as before the series.

Changes since v4, from the reviews by Tejun Heo, Sashiko and the kernel
test robot:
 - Rebased on cgroup/for-next c7b0cdea4a96.
 - Patch 1: kill_seq_changed renamed to kill_raced.
 - Patch 6: stop walking again once the writer has a fatal signal
   pending. Skip removed cgroups without the lock and reschedule, as the
   freeze walk does. Use guard() and scoped_guard(). Move
   cgroup_subtree_migrated() above the kernel-doc comment of
   cgroup_migrate_execute().
 - Patch 7: drop cgroup_freeze_mutex, test cgroup_has_tasks(), and wake
   tasks after dropping css_set_lock. Waking them under it made forks
   elsewhere ten times slower at p99 while a big cgroup was frozen and
   thawed.
 - Patch 8: mark the lockless read of the freezer flags in
   cgroup.stat.local.
 - One space between sentences in comments.

Earlier changes are in the v4 and v3 cover letters.

v4: https://lore.kernel.org/r/20261209165525.3433580-1-shakeel.butt@linux.dev
v3: https://lore.kernel.org/r/20261204184041.1489976-1-shakeel.butt@linux.dev
v2: https://lore.kernel.org/r/20261130173425.4117363-1-shakeel.butt@linux.dev
v1: https://lore.kernel.org/r/20261129183524.1052436-1-shakeel.butt@linux.dev

Shakeel Butt (8):
  cgroup: kill a child forked while cgroup.kill runs
  cgroup: refuse cgroup.kill in invalid domain cgroups
  cgroup/freezer: don't update the frozen state of removed cgroups
  selftests/cgroup: test cgroup.kill in and below a threaded cgroup
  cgroup: factor out cgroup_kn_break_active() and
    cgroup_kn_unbreak_active()
  cgroup: don't hold cgroup_mutex for cgroup.kill
  cgroup/freezer: don't hold cgroup_mutex for cgroup.freeze
  cgroup/freezer: keep the freezer state in cgroup->freezer.flags

 Documentation/admin-guide/cgroup-v2.rst    |  11 +-
 include/linux/cgroup-defs.h                |  51 ++-
 include/linux/cgroup.h                     |  13 +-
 kernel/cgroup/cgroup.c                     | 363 +++++++++++++++------
 kernel/cgroup/freezer.c                    | 295 ++++++++++++-----
 kernel/cgroup/legacy_freezer.c             |  22 +-
 tools/testing/selftests/cgroup/test_kill.c | 142 ++++++++
 7 files changed, 703 insertions(+), 194 deletions(-)


base-commit: c7b0cdea4a9603ab15e096a16bb15e75fab692b1
-- 
2.53.1-Meta


