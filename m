Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A64B960A380E
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 20:53:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ieHIwqXi
Received: by kanga.kvack.org (Postfix)
	id 68BAE6B05B3; Tue, 15 Dec 2026 15:53:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6625E6B05B4; Tue, 15 Dec 2026 15:53:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 551736B05B5; Tue, 15 Dec 2026 15:53:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E45B16B05B3
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 15:53:47 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id C9B321C3D86
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 20:53:45 +0000 (UTC)
X-FDA: 85547418810.25.FDBEF76
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id 4373214000E
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 20:53:44 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ieHIwqXi;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of tj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797368024;
	b=QvzkwDZ6i92yHHPol9+BpIUWdNFdnIo4pGs08GG4/z1P5I4df44Lbqh+ctlBHmk1x6HbjF
	zwtH1ND3z+V7v57ZnWFyRlF+/Mg5Ge85e2jDZWp7ekxctI/ihAnEj7bco8KHJy8XmgiSKN
	4JcZV6hvWkT6LoEKrASTJijO9sLIUr4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797368024;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=5Th10ev/g0+tZgeEaozSkD98T3sU2jnHy8/A3gDiYQI=;
	b=py34FcwaCzviu3DgPuiyxk/8td8MX/6VMCzAvpDyQyPAk1C2G+hsXXv07YCAIiVaHxicSn
	2YCRwj6y7bCnyUvby7Lyj6K71X+3Mrd41w0h3OEuGPmpr+GUuBIIs74gaJBtvmwMoL81aj
	+Mtx/q5WgM7naJ5AkFTVYYBO/tht8ZA=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ieHIwqXi;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of tj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 70E20413FF;
	Tue, 15 Dec 2026 20:53:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2781F1F00936;
	Tue, 15 Dec 2026 20:53:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797368023;
	bh=5Th10ev/g0+tZgeEaozSkD98T3sU2jnHy8/A3gDiYQI=;
	h=From:To:Cc:Subject:Date;
	b=ieHIwqXiU/0OFGj9RsqQlCG3L4XuFumlrhNPmH7dqsLg1IJILulOf+iWGzWrxVBPk
	 jPZWbdqBurpscVGnOzouqfvcVmfU5aM7s6nXL4EJvQqIAytfgbuMscZvx0VnBDo/pt
	 5pBvZrS6flhVbxA0+NHC3j3Qu1DQMXyYuTbglZMZfmoy43VIivxJMBzS8vnadlotBE
	 OiTm+A8fAAaEN1kK0/v1JgLUOBZ0ftCT3zqi8prdE1JQH3W5dt5BLg0FY0gcRp/s4F
	 oKDf0ffmU33pnBRhwYOQqjfZXXZZAGbcH2EZwPu9ywd+NzpxwjJbYyBoy6Khr6wf2L
	 Ze9q+qt0oafVQ==
From: Tejun Heo <tj@kernel.org>
To: Johannes Weiner <hannes@cmpxchg.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>
Cc: cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	bpf@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	Oleg Nesterov <oleg@redhat.com>,
	Zhan Xusheng <zhanxusheng@xiaomi.com>,
	Zhan Xusheng <zhanxusheng1024@gmail.com>,
	Tejun Heo <tj@kernel.org>
Subject: [PATCHSET v2 cgroup/for-7.5] cgroup: Give processes their own cgroup membership
Date: Tue, 15 Dec 2026 10:53:29 -1000
Message-ID: <20261215205342.1042564-1-tj@kernel.org>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 4erhz3mpcu6g4h4fwsqka3qcnh89wxet
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 4373214000E
X-HE-Tag: 1797368024-814508
X-HE-Meta: U2FsdGVkX18zs7qFus7brzWJgH3HnAG8CPrTjBnP2j+xKOaNwPDpkMPyt7Ma4TwT/mce5/JEEUYrMHqqAVeS1ZO5Fbo+0RCoGsxYejXGssR30ok+sVK+ENs2j3nQ5hsurA8m4N6SonNBz+uYqAEJGjo2DIiP5XN2OwmIQ4qe55f7ksSCITZNNlS3lm7mh9xdb24euqlKQYjMtqPWsVdONOcZ8fKzNOZOeZ6MSbKvi5+v+H/CFW+Nie9DPyU9ZQOrFewiCYwFezBefXLH+XkxffIJW7QUsNbIKmEgcaFMwuhXABY6kO/agm6ZW9bTUeA+1mdZBpq36o7keeCE8jR5btl9Gt7QI+OnP2w7NWdu/QSbtKmVUZdpLr2TvPvgyZxPkqhR03pHnZUS8cL2Wy/iZ4v2S3O2tV8IHr3rB/Kwx79Rkn7mKo4XlhrNg/NcO2xPZVYtvKUyhcovcl3vzlPvLRiqUenMGkLW0IwdqEVCQ0qedFaN9A/tlk9nBHMfF9VLS470Ma2t25w5Y0nWxUHIkQN0yl7vg7fjWMtaxUbbsIsQ9a2zmW8kUs+HTkqjiChIXR8XHVOWbwCPvTmvefiiLOCRug+syu2pNkt7L0ytH3emIcBBQyySvBZMcuqu/PZohLCgEUTmVM1zLGenF1SIqajqob/wRqLD+R+taA8MSomXv8IawjXM221Y5gtDyWSKpvTU5jcJjgF9w/fDGFz3jfVx4s1IR1OQxYgX1idSWFzMv9POtoF7E1PJP+2niZH0/z9CLaMWuP3SIy62vEaDSevIEu4iqxTA7j4xm2AXvbin6qej/1jzPyDGuyvgzFjYeq5xH1cn8fDkYxnECQWZ97KU76itxKjYqRwJeiMVeqqAjAloswlBBNjHs8F6CRcljd0qHgtZa8DWTHJ2bnC3YiLNaSW8sJtBkKkuxTLEtVSE+BrlRsKHUynCVkovtVBNNVZjISvAH7szRQi9oLh
 24wcvEgA
 MPpwrPR7VGRK3UXEKHpXC344GFMGsNU2N4GOK4VMmBkFyO4l5k805Eieqw4FSiOq+bj+Z81b4UAQgnkRZaasUFi9mUZlAwQB9eZyS/jEDCZZu4S+5kpqGVHZS/ImIN6GPv5ERUiAwhXNiMyjBvfTUSHQhk0TlfI6vu/HbcDxE0dMFnyOiftLHSyh5g9O/zT2pyghnWr/Hjo/FJIDVOl5rVV7Y8bbbhA6ZiJDA8fHlWsDZgU7mLAUaqBVMiYz8UdH7n7lVNnxpyWPDHQxOIm1KyEKrvGx1r+7KAGj2ji5ESLcMTpPSVqxOMcxSwe12lkVlL4PQjwYpt1MpQ7yHxbQJfWSpoFV0UlYY3ZalMrFhoQrlSbBYHlb2F0gEwsNax/3eIPOLXC6tG+LcudAkAzQLS5T48k2YIsUSSs4X7vmfNzqnvkAB0TYuO0YBquB4JE4cwqO8k4v2moqbssMcUSVTPbFsRZEa1dTilSHUs5d75H7iElc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

v2 (review fixes, prerequisite applied):
- Use get_pid_task() in signal_get_leader() (#1, Oleg).
- Initialize ->cgroup_threadgroup_rwsem in cgroup_signal_fork() (#2, Oleg).
- Keep showing the cgroups of the thread in /proc/TID/cgroup of a thread
  which isn't the leader (#10).
- Mark the css_task flags precise in the verifier so that state pruning
  can't skip the check (#12).
- "cgroup: Don't miss migrated tasks in task walks" and its follow-up
  patches are applied, so the patchset is based on cgroup/for-7.5 alone.

v1: https://lore.kernel.org/r/20261212013028.2105011-1-tj@kernel.org

cgroup tracks membership per task, and that is what controllers work with
as resources are consumed by threads. What users see is processes:
cgroup.procs lists and moves them, /proc/PID/cgroup reports where one is
and the memcg OOM killer picks one to kill. cgroup has nothing which stands
for a process, so it uses the thread group leader in its place. A process
is in the cgroup which its leader is in, and a walk over the processes of a
cgroup is a walk over the leaders.

This breaks down when the leader exits while other threads live on. An
exiting task is not migrated, so a cgroup.procs write or a
cgroup.subtree_control change moves the live threads and leaves the leader
behind. From then on, the process is reported where its leader was left and
not where it runs. cgroup.procs of the cgroup it runs in doesn't list it,
and a memcg OOM there can't find it while one in the cgroup it left can
pick it. Zhan Xusheng reported this and posted a series which made the
leader walk visit such a process through one of its live threads [1].

This patchset gives the process a membership of its own instead. A
task_struct can't stand for a process, as the leader can exit early and is
replaced on exec from another thread. signal_struct can. All threads of a
process share one and it lasts as long as the thread group does. It is
linked to a css_set, the domain css_set of the process's live tasks, and
follows them when they are migrated. Tasks keep their own css_sets and
nothing changes for controllers. The process membership is a layer in
cgroup core which matches what users see to what controllers work with.

css_proc_iter walks the processes of a css through that membership, and
everything which walked leaders is converted to it:

- cgroup.procs lists a process in the cgroup it belongs to, and a write to
  it checks permission against that cgroup.

- /proc/PID/cgroup shows the cgroups of the process.
  /proc/PID/task/TID/cgroup keeps showing those of the task.

- The memcg OOM killer scans the processes which belong to the memcg.

- BPF programs get the css_proc iterator. The css_task iterator stops
  taking CSS_TASK_ITER_PROCS and a program which passes it is rejected by
  the verifier with a message which points to css_proc.

With the leader walks gone, CSS_TASK_ITER_PROCS and css_set->dying_tasks,
which only existed to keep a dead leader visible to them, are removed.

Nothing changes for a process with a live leader outside of threaded
subtrees. In a threaded subtree, a process belongs to the thread root no
matter where its leader is, and the files above now say so.

Based on cgroup/for-7.5 (ccc2e4547ca5).

This patchset contains the following 13 patches.

 0001 sched/signal: Add helpers for using signal_struct to refer to a process
 0002 cgroup: Use signal_struct to track which css_set a process belongs to
 0003 cgroup: Resolve the position of css_task_iter when it is consumed
 0004 cgroup: Add css_task_iter_clear_cur_cset()
 0005 cgroup: Move the css_set iteration state of css_task_iter into its own struct
 0006 cgroup: Factor css_set iteration out of css_task_iter
 0007 cgroup: Rename the task walking seq_file handlers to cgroup_threads_*()
 0008 cgroup: Add css_proc_iter and list cgroup.procs through it
 0009 cgroup: Check cgroup.procs write permission against the process's cgroup
 0010 cgroup: Show the cgroups of the process in /proc/PID/cgroup
 0011 mm/memcontrol: Walk processes with css_proc_iter in OOM scans
 0012 bpf: Add the css_proc iterator and drop CSS_TASK_ITER_PROCS from css_task
 0013 cgroup: Remove CSS_TASK_ITER_PROCS and css_set->dying_tasks

The patches are organized as follows:

- 0001-0002 add the process membership.

- 0003-0007 prepare css_task_iter so that the walk over css_sets can be
  shared with a second iterator.

- 0008 adds css_proc_iter and converts cgroup.procs.

- 0009-0012 convert the other users.

- 0013 removes the leader walk.

The patchset is also available in the following git branch:

 git://git.kernel.org/pub/scm/linux/kernel/git/tj/cgroup.git cgroup-process-membership-v2

diffstat follows. Thanks.

 Documentation/admin-guide/cgroup-v2.rst                |   9 +
 fs/proc/base.c                                         |   2 +-
 include/linux/cgroup-defs.h                            |  11 +-
 include/linux/cgroup.h                                 | 113 +++++-
 include/linux/sched/signal.h                           |  28 ++
 init/init_task.c                                       |   3 -
 kernel/bpf/helpers.c                                   |  22 ++
 kernel/bpf/task_iter.c                                 |  58 ++-
 kernel/bpf/verifier.c                                  |  48 ++-
 kernel/cgroup/cgroup-internal.h                        |   5 +-
 kernel/cgroup/cgroup.c                                 | 703 +++++++++++++++++++++++-------------
 kernel/cgroup/debug.c                                  |  14 +-
 kernel/fork.c                                          |   7 +-
 mm/memcontrol.c                                        |  32 +-
 tools/testing/selftests/bpf/bpf_experimental.h         |   7 +
 tools/testing/selftests/bpf/progs/iters_css_task.c     |  41 ++-
 tools/testing/selftests/bpf/progs/iters_task_failure.c |  22 +-
 17 files changed, 799 insertions(+), 326 deletions(-)

--
tejun

[1] https://lore.kernel.org/all/20261124033547.2373352-1-zhanxusheng1024@gmail.com/

