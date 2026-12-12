Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 97EAF606A6AF
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 01:30:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JeUAbC8z
Received: by kanga.kvack.org (Postfix)
	id 784AB6B05B2; Fri, 11 Dec 2026 20:30:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 70EC76B05B3; Fri, 11 Dec 2026 20:30:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5D7406B05B4; Fri, 11 Dec 2026 20:30:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E74C96B05B2
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 20:30:32 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 7FA611A0B80
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 01:30:32 +0000 (UTC)
X-FDA: 85533601104.04.328C619
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id CEAA78000C
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 01:30:30 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JeUAbC8z;
	spf=pass (imf30.hostedemail.com: domain of tj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797039031;
	b=Bf5EDgzrs1rwyEWmPWgL95i6DE4vovDJ0z3wxw3zAo6HqIr0ePPBXoxQ2Cc3vTjQzcmbdT
	8MAHlDIdDmLZiHvH7KbKBCsGsbJ18jUT0MQBNH7kQvsMGaZUBF8UH+bgZ+qFWluRY/7EhF
	JzNey6UFxXjoSjGAidDvWOKh1c2/RfE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797039031;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=/0MlSY8AitEN0INi7mF9BVXJ7U2cgKTJRradDsBRklY=;
	b=whJj30DEgi0IZCLLKpk2SKgtHQ5nHBmO+osWcx7tM8OEzcl/OhRYpibi26SgJ2U1WxbnYl
	z2fM5ZxevdKlD5E3nvk2Or2YvNRo2B7yXtjiYwaUtAmVWW1ojDvhADjZt2mQYfH1QX6Hv6
	qjgxAZfNFwE564FUHPSJseHahrb+E+0=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JeUAbC8z;
	spf=pass (imf30.hostedemail.com: domain of tj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C475B450B6;
	Sat, 12 Dec 2026 01:30:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C5F41F01562;
	Sat, 12 Dec 2026 01:30:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797039029;
	bh=/0MlSY8AitEN0INi7mF9BVXJ7U2cgKTJRradDsBRklY=;
	h=From:To:Cc:Subject:Date;
	b=JeUAbC8zK4HAc2DVUFo8ubPOnem79tOpsU6UvzPKQeffhnulgDkEbBhmtBP4zBJDB
	 QxwYJeFaHfTdSK92d7SoX1z812xF67Td1GTpF4NKMnbYnzQ4OH6mVvZyLlDaNi+9Xw
	 W5A+WXlZZunDIGOlekBbFB6eoPvGBIwg0l+mpTHhLgfQHudSUrU+yDxCWWGq4gSy+o
	 3wUQAkJfDmhYlI4NqfC5gw5s6CvAcsYJLj0QV/2MJUAuqsgyh+4xWixkE7KeEewJ39
	 0bVtxzWySpdMfqJtn0ck/+VS4lwIjvZPQXZ8fjkL9g2prPaMf+c3Q+LHTjdc0HALx1
	 p1Yp0IfeWBPEg==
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
	Tejun Heo <tj@kernel.org>
Subject: [PATCHSET cgroup/for-7.5] cgroup: Give processes their own cgroup membership
Date: Fri, 11 Dec 2026 15:30:15 -1000
Message-ID: <20261212013028.2105011-1-tj@kernel.org>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: CEAA78000C
X-Rspamd-Server: rspam03
X-Stat-Signature: g3wt645k3epr5zr645i5mqjp15wt5xhp
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797039030-14431
X-HE-Meta: U2FsdGVkX18Z0c0I+38O/LxEmRpn0ygvSk8Ed/86REFdQ6rjm/AHLCW0WO154l26UUl8eAcsus8tvL/CIzvxuDx6JtP7UZg9u0hrO0VoJ5zUnvqxbPocqiYzq9k+Ml9LnjFRiLKWfs6+Ma25Vyvq/idt09ErRK2Y+ddfuC1LOi4J92b76TBX/QKpg5I8gZhlWUiyp8257WHXm5SIKOfce+LX9wcHmPmiHOfGr4swa8Ag0CIe8KKkgGIwDy442eO8e6I54MH/cbeRGB/j9LTX/y1Wu0JnLX895IE9qI/v2OiOZnkcDD87kJbV/pGBRngSNrdvRpQP9RWwbTuy/Zuh8HGOn/ioBWTrju9OpfwvDkJlmzoHX/jtkkaB9fPpGT+GZIPaZ1jegkixbh9HfCLmXHWxYMP4ydJobNJP/cmfPvlwSzbGu8nC0aMqWgdz/pA/xg8yyi9Zj+VenKJfHidk7HvXQDbeXX50Oe16FGKt2j6OOlpC4DK1akUBOxk7nGxW63CEKgPSiKDYSDWuwtIG7IRSwAiaOuthRE7XtR4EgdppM5D9T88sSYhK0aB/Sb6g7i3QD+UuJbZtL+HXzcQon7Y1h7sspDuzw0FunJySyzrBA3RPitE566ZxyuAYuhrPKq5kwnKlA/GR/AXWFMC1KlMmLv8g+GmmDX8V3QaG+iuo/MHHP4rkSqdyv6Si8SYz+kHPYd8C9fS4c/4wH0MUXLQpnpGIF8mhRHl+wtwbPfZzqJDVIO7JvQe/zBIuOS0RcT4vusq2T0eJF2mfsmKpJLFgHQAWy+vMJdDKJSf3K/QjFM+zDSvelc6EA6wYLzcGp1vFhJVbDvtxZYc33UzjxDCwAsvnGc7AA62kxlH/yzzxJdty5HHMh88Jpjw0z7WRDGgKBxU7jIMQ9Y/s8RkfyjqPzJ/TDevZmK1KpSFEOpOde4UX0gSVvNboUYypNweeJjOw1yVUNlJGBpvJZFV
 3bus5Er/
 m3WDHAnaIzKKlHQ6vfOCkcboYf/8oWt5uVp73YSze4CtVDM9EGUExIonKnnQTl99IniJz9TAj23ZS7Dwz/MfU6b5JwNC9LdcIaKENWsrwuJBuB/kzD2aV+DM8o2rwWfaUXdU7zI+dd7lUIVfYsvgtdWh2U1dAtXgLMJiadqpN+xjvzfCH/MA4bUXHf8Ub6x1IV+8dsv11jDiaOtdEjzK7V4kAVIBG7Onv8NPaK5TRWjQ9yJgs+2STWt+riF+CBxTxO3UZ0/4kb7BSXr+3buJ8cPdwUkMWkobVI/Tdmr4J0IExCuu0PLBsP9eohJ8VyXmI6KuzDX8gTnIpeE8NomIEWLI8ERIavPrz1M8A2Bv8v3CST+9SYrRy7F1K6z79HjGF1Kwa2tXR6SF/J28+nQ9NNpQN8P6tcP+ddtf6JGzQ9hV1TL7i9jfywBLqp55IkfbSl/jgQpNI1Ep1s+pvG7rYhW3ts9N6gbuvk+mZQInl9EZ8R1g=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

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

Based on cgroup/for-7.5 (c7a6a40f0714) and "cgroup: Don't miss migrated
tasks in task walks" [2] with its two follow-up patches.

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

 git://git.kernel.org/pub/scm/linux/kernel/git/tj/cgroup.git cgroup-process-membership

diffstat follows. Thanks.

 Documentation/admin-guide/cgroup-v2.rst                |   9 +
 fs/proc/base.c                                         |   2 +-
 include/linux/cgroup-defs.h                            |  11 +-
 include/linux/cgroup.h                                 | 112 +++++-
 include/linux/sched/signal.h                           |  34 ++
 kernel/bpf/helpers.c                                   |  22 ++
 kernel/bpf/task_iter.c                                 |  58 ++-
 kernel/bpf/verifier.c                                  |  35 +-
 kernel/cgroup/cgroup-internal.h                        |   5 +-
 kernel/cgroup/cgroup.c                                 | 700 +++++++++++++++++++++++--------------
 kernel/cgroup/debug.c                                  |  14 +-
 kernel/fork.c                                          |   4 +-
 mm/memcontrol.c                                        |  32 +-
 tools/testing/selftests/bpf/bpf_experimental.h         |   7 +
 tools/testing/selftests/bpf/progs/iters_css_task.c     |  41 ++-
 tools/testing/selftests/bpf/progs/iters_task_failure.c |  22 +-
 16 files changed, 790 insertions(+), 318 deletions(-)

--
tejun

[1] https://lore.kernel.org/all/20261124033547.2373352-1-zhanxusheng1024@gmail.com/
[2] https://lore.kernel.org/r/20261209221939.1602535-1-tj@kernel.org

