Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4743660A261A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 00:28:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=AxWzZu3R
Received: by kanga.kvack.org (Postfix)
	id 345C66B0608; Tue,  1 Dec 2026 19:28:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2CD016B0604; Tue,  1 Dec 2026 19:28:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 16C7D6B0607; Tue,  1 Dec 2026 19:28:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 895576B05F0
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:28:08 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 12CEA1A0144
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 00:28:08 +0000 (UTC)
X-FDA: 85497155856.19.6E5B57F
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	by imf18.hostedemail.com (Postfix) with ESMTP id 678DD1C0009
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 00:28:06 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=efficios.com header.s=smtpout1 header.b=AxWzZu3R;
	dmarc=pass (policy=none) header.from=efficios.com;
	spf=pass (imf18.hostedemail.com: domain of mathieu.desnoyers@efficios.com designates 158.69.130.18 as permitted sender) smtp.mailfrom=mathieu.desnoyers@efficios.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796171286;
	b=Hbb3am++xf8FIo4YCgUJvfxmG0bbq01SuDEzox/pg/zI/CrZakJwI5Hdp6475EpdV03t21
	ea537kB2h0F3JXqeGOjcPKoqqjjtQl8fDyjCmfzlgZ/n686cj4iJao8M7Eg+7xJdeMtjmw
	ra8DAXeB/Gf0+k+WnznxkI6S6KMoyfA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796171286;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=oshO+eAnYibWiaLJaqErK1guw/8zhCCXsqUitvXyMug=;
	b=OwNUqN4ftiKcHwfM75XRPts/I3ugQ/cS/oVuN9uk8V3f8xrt0EL+6JHWoB8tr6cBG6k2g/
	lX6HUs+YhLfmgko8drvW/17Rc8f9H8d//Sr4YPM9KcttOL7Q3yIZW3XHq03qWGCummCVAv
	h1W8/fGu07ksh/q4rAC5Oob7kcJgV7c=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=efficios.com header.s=smtpout1 header.b=AxWzZu3R;
	dmarc=pass (policy=none) header.from=efficios.com;
	spf=pass (imf18.hostedemail.com: domain of mathieu.desnoyers@efficios.com designates 158.69.130.18 as permitted sender) smtp.mailfrom=mathieu.desnoyers@efficios.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1796171285;
	bh=oshO+eAnYibWiaLJaqErK1guw/8zhCCXsqUitvXyMug=;
	h=From:To:Cc:Subject:Date:From;
	b=AxWzZu3RG+Zr1RqfO+1CbkfNmPVEjcfhiVCF9DVCySMBW7flMF/XCMvsrf+KlyQGd
	 rJdSFOz84y7aDxK5ftkrOWg1zzRPVEaZSLymgFhhmOEtyRUb2Lq7RhctaSBqesNOZV
	 FIhBLjRJXVOOHjX2/cCY4f5boVnilZgDRVGgoIWeuOf4+kS5l9S2ASA5OIXu4AYlUB
	 Qn86mCxVtI1ws39BZCl1LsAq3cKkHZTC5xGZLjZT1i+okTHIjldHi0vEScrD4LNwW/
	 KxzsLyY0qrMpEyRT5HXUzE9S37QfEeawanLsb7TunVZWvDOpXXTQk8pisVbLTVCqCj
	 /sGSuHmUdQANA==
Received: from thinkos.internal.efficios.com (unknown [IPv6:2606:6d00:100:4000:cacb:9855:de1f:ded2])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jfJWT240MzZ5r;
	Tue, 01 Dec 2026 19:28:05 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: tglx@kernel.org,
	peterz@infradead.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	mingo@redhat.com,
	juri.lelli@redhat.com,
	vincent.guittot@linaro.org,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	paulmck@kernel.org,
	boqun@kernel.org,
	shuah@kernel.org,
	kees@kernel.org,
	viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	oleg@redhat.com,
	bestswngs@gmail.com,
	xmei5@asu.edu,
	xujiakai24@mails.ucas.ac.cn,
	linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	kmehltretter@gmail.com
Subject: [PATCH v2 00/13] sched/mmcid: fixes for execve, mode switches and affinity
Date: Tue,  1 Dec 2026 19:27:48 -0500
Message-ID: <cover.1796169827.git.mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 678DD1C0009
X-Stat-Signature: scj4g6pb155gbr54zz7xs7q64bqr8tdn
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796171286-934782
X-HE-Meta: U2FsdGVkX19iNWWagj+hNbR9ClhNf8QcagnOGmTikZLoKOD6GNoxjFWJlWLA73wjYF/whuWO2TZB7gliEqlvuyPDVrPf1ihO7yJ7ODQGilAMrO0OLXr/LNyKlyuBhb6kil9M6JJe8D9+VKC8aZXAsBy0DLXjYIteps6ggbzaOjEsQ/2qV3MLRm+1USUsAg+NgSRYPM4emoigHldfYI1XdySZHiAWU/Z3jHIUJVf6q0z6pb8mCwezxE58Ooms3Lwirs9r8gyrMCGLM1ZZdM/X9hk0gK9BmFjMOWO3KIpMkDiWz9rRho4YKfDvEdDVgPcylf27NnKwk38uQJwuqWWDn8Jk6SDyDlS3P5DGM/Pd5mGj1vM/AH/mRkZZiz10/VUVEDYaq7v7qKEnqeHLXUwhYgFyngWtJH/5mdsnhGt1Obnnag4XdSJZK+4L1G4GEQldpY6jYQguMa4F+y5LD04RvzSosOvy9X6omI0IsdYoU6zO7tm3SZxUyJkmQC1+BwzIKF+aUe/Ijc8NgE5+epcRgl9i+rNjJRTHEoJouFw2RCg/AchuWlRhpKkFnJF3KZB6fLcrcG1xymL9bLdvBwUBUTMmWTw0dJsX21eNfTe/vd7nGovf03Cx+1jiqPUzsZzP3XVnLWX7VCAARhTpWHvQwvwdSQV1qWAagx466p1znZ1PkZWaYZUVmBRxxrabqzxC7pj5IUrzYbYII+AA4I+0n92URifAAY1cRa2XMcbId67XnuViUPC/TzFLEn/vh3Cx5fWnXqi4AYExZsaElPkjf2qrej41l+NQVja7Jz+g1JJaQPxxehPYNRvmCjnkgKlRQEVtbgOwMYv6WkDIIUCGiwqYNm2X69yXrN01w+A4TKowaNOelCfh/takoIIofW9eC2ynycwSIyRFj5zPMk/IZUK70giPw8pTmnqteSOlJ8nEHTcJWN3cZSfnHKF5ZR+4PdNzu5xtKNY6RIHxUjT
 ZneMDxeB
 u5YKe5iqkG3USbzFOSzXEMvQ5+4L7A04A7uCkuOIB92tlY4y2Oia+W2Xkn0XnlLEMhoulwwb9dO7yqUoLF12LoWRIpqcsevzvfVSIpElBiOYPfK2wqc6vgxe/bMJXT54uGwDkNLMFeGYFqoyS1cUY7XDiXQPxFqKcCgCEYzfOwD6VqGK/3UeBX/SYn3CQcVvIliJ3A3O/NdBMIsrpw9fg8y5kFlPpg8Yz6+Rr5y7Dl+FM8+yzTKyRy12CS2bRV5fvro03nGUwswALBDj5/aUOP5YwxzOf91f23CnbvPnzxQjoNuArxMSq6FGAqREIJR5lGr9RWnupWkx/DVcK6ozfHwRWkxkBCxjJg0qSdjTopoVT+ce05VJqpnSwAgyiOX/9kS3QsdO0npxwjqS9dQDDOL1N3EuCKle/+2cr/CV+dDGjDCyPdQ9JErvVZs8eFIbfCuIpRaPdDPs4s2tZpCeezWCHBQriwkTUmnGBmk/aMeAwvpD01nXqwdP3Ga9XfFQTg2n2UO6DXOjlo6Mkb4Ts6ayc0A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Thomas, Peter,

This series fixes bugs of the rseq concurrency IDs (mm_cid) in
execve(), in mode switches and in affinity changes. Either the tasks
own the CIDs of an mm (per task mode), or its CPUs do (per CPU mode).
The kernel switches between these modes as the number of users
changes. The series also adds selftests for mm_cid.

Four kernel patches come first. Patches 1 to 3 are fixes, marked for
stable. Patch 4 is an optimization. The kernel patches:

  1  Move the execve() hooks into exec_mmap(). A task whose execve()
     fails then no longer leaves and rejoins the CID management of its
     mm. So it no longer returns to user space with an mm_cid of
     0x80000000, leaks a CID, or loops in mm_get_cid().
  2  Start a new mm with no allowed CPUs. Each task adds its own when
     it joins. An affinity change made during execve() or fork() is
     then no longer lost, except in a short race which patch 3 closes.
  3  Take pi_lock in sched_mm_cid_fork() and sched_mm_cid_exit().
     mm_update_cpus_allowed() then uses p->mm only while the task is
     an active user of it. This fixes the use after free reported by
     Weiming Shi, and the same window in kthreads that switch borrowed
     mms.
  4  Give no CID to io_uring and vhost workers. An SQPOLL thread then
     no longer adds its CPUs to the mm, so a process in a cpuset keeps
     compact IDs.

Patch 1 is Thomas's exec_mmap() patch from the v1 thread. Patches 2
and 3 are his affinity patch, split in two as he asked. Karl
Mehltretter proposed the placement of patch 1. Thomas agreed that I
carry the patches with small fixes folded in, and with a Suggested-by:
tag. "Changes since v1" lists these fixes.

The selftests are all in tools/testing/selftests/rseq. Each mm_cid must
stay below the number of possible CPUs. That number is the only bound:
user space sizes its per-CID data by it. The kernel also aims at
smaller IDs: below max_cids, the thread count or the CPU count of the
process. It does not promise them. A missed target makes the per-CID
data less compact, and breaks nothing. So most cases only print a note
when they miss a target. Two cases fail on one, because the bug they
check shows only that way:
- case 2 of mm_cid_execve_test: a leaked CID;
- case 2 of mm_cid_exec_affinity_test: a lost affinity change.

The selftest patches:

   5  mm_cid_execve_test: the mm_cid after a failed execve(). Fails on
      tip, passes from patch 1 on.
   6  mm_cid_transition_test: each thread increments a counter indexed
      by its mm_cid, while the number of threads crosses the mode
      thresholds. Cases 1 and 2 fail on tip, pass from patch 1 on.
   7  mm_cid_bound_test: the largest mm_cid stays below the number of
      possible CPUs while the thread count rises and falls.
   8  mm_cid_exec_affinity_test: an affinity change during execve().
      Case 2 fails on tip, passes from patch 2 on.
   9  A case of mm_cid_bound_test: the IDs after the affinity is
      widened.
  10  mm_cid_window_test: two cases, each aimed at a narrow window of a
      mode switch. Case 1 fails on tip, passes from patch 1 on.
  11  A case of mm_cid_execve_test: a single thread must not leak a CID
      after an affinity change during a failed execve(). Fails on tip,
      passes from patch 1 on.
  12  A case of mm_cid_bound_test: an io_uring SQPOLL thread in a
      cpuset. Its target is met from patch 4 on.
  13  A case of mm_cid_bound_test: clone3() into a wider cpuset. It
      covers the recompute of pcpu_thrs in the join (patch 2).

Changes since v1
================

- Thomas's two patches replace the v1 patches 1 and 3 to 5. These
  small fixes are folded in:
  - patch 1: the comment on the last user in sched_mm_cid_exit() loses
    its last sentence. It said that sched_mm_cid_after_execve() handles
    a stale transit after a failed execve(). With the hooks in
    exec_mmap(), a failed execve() no longer rejoins the mm.
  - patch 2: when a join widens the mm in per CPU mode, it also
    recomputes pcpu_thrs. A Spin model found a race which needs it.
  - patch 2: the comment above __mm_update_cpus_allowed() is reworded.
    It names its caller sched_mm_cid_add_user() and its return value.
    Patch 3 adds the active bit to it.
  - patch 3: the !CONFIG_SCHED_MM_CID stub of mm_update_cpus_allowed()
    gets its missing braces.
  - patch 3: comments on the new pi_lock rule, in the "Serialization
    rules" block and in mm_update_cpus_allowed().
- v1 patch 6, from Weiming Shi, is dropped: patch 3 fixes the same
  use after free. Patch 3 credits him with Reported-by: and a Closes:
  link. It also keeps the other Reported-by: of his v3 patch.
- v1 patch 2 is now patch 4, with no Fixes: and no Cc: stable. In my
  reply to the Sashiko review, I planned to also skip user workers in
  set_cpus_allowed_common(). This is no longer needed. With patch 4, a
  worker never joins, so it is never active. With patch 3,
  mm_update_cpus_allowed() ignores a task which is not active.
- v1 patches 7, 9, 10, 12, 14 and 15 are now patches 5 to 10.
- Case 2 of mm_cid_execve_test (v1 patch 8) is dropped. It tested a
  detail of the v1 implementation. With patch 1, a failed execve() no
  longer leaves the CID management of the mm. Case 2 is now the case
  of v1 patch 17 (patch 11).
- v1 patch 11 (a transition case with affinity changes by another
  process) found no bug, and is dropped.
- v1 patch 16 (mm_cid_teardown_test) is dropped. It aimed at the use
  after free which patch 3 fixes. A test cannot see that bug without
  KASAN, and this one did not reproduce it with KASAN.
- v1 patch 13 is dropped. Its two transition cases aimed at two past
  fixes. With each fix undone, its case did not fail. The fixes:
  - commit b2e48c429ec5 ("sched/mmcid: Prevent CID stalls due to
    concurrent forks");
  - commit 4327fb13fa47 ("sched/mmcid: Prevent live lock on task to CPU
    mode transition").
- Case 1 of mm_cid_execve_test and case 1 of mm_cid_window_test now
  fail only on an mm_cid at or above the number of possible CPUs. In
  v1 they failed at the number of allowed CPUs. That value now only
  gets a note.
- New: the io_uring SQPOLL case (patch 12). The Sashiko review of v1
  led to it.
- New: the clone3() case (patch 13).
- The selftest changelogs now name the patch that makes each failing
  case pass.

Testing
=======

The five tests have 15 cases. They ran on twelve x86-64 QEMU guests
with lockdep and 2 to 64 CPUs. Some cases skip on the small guests.
They ran three times on tip, and three times after each kernel patch.
No guest reported a kernel warning. The table shows the results of the
list above as counts. It gives each failing case, with the number of
guests where it failed in each of the three runs. "execve 1" is case 1
of mm_cid_execve_test.

  kernel             failing cases
  tip                execve 1 (12, 12, 12), execve 2 (7, 10, 9),
                     transition 1 (12, 12, 12),
                     transition 2 (10, 10, 10),
                     exec_affinity 2 (8, 8, 8: all the guests that
                     run it), window 1 (12, 12, 12)
  + patch 1          exec_affinity 2 (1, 1, 1: a guest with 16 CPUs)
  + patches 1-2      none
  + patches 1-3      none
  + patches 1-4      none

Some changelogs describe more checks:
- patch 1: a reproducer of the loop in mm_get_cid();
- patch 2: a clone3() test on tip, which is not in the series;
- patches 10 and 13: runs on kernels with a fix undone.

A Spin model checked the CID management with patches 1 to 3. It
models the mm_cid code of kernel/sched/core.c and kernel/sched/sched.h,
and its hooks in fork, exit and exec_mmap(). Each lock section is one
step. In the model:
- tasks fork, exit and call execve();
- the CPUs switch tasks at any time;
- another task changes the affinity of any task.

The model is small. 2 or 3 CPUs run 2 to 4 tasks. The number of
possible CPUs, 2 to 8, sets the size of the CID space and of the CPU
masks. 35 searches visited every state. They cover:
- 2 CPUs and 3 tasks, with one affinity change, or two without
  execve();
- 2 CPUs and 4 tasks, without affinity changes;
- 3 CPUs and 2 tasks;
- 3 CPUs and 3 tasks, without execve() and without affinity changes.

No state they reach violates these properties:

  - The CIDs are unique and below the number of possible CPUs.
  - mm_get_cid() never loops.
  - No affinity change is lost.
  - The affinity update never reads a freed mm.

Larger searches ran out of memory, among them 3 CPUs with 3 tasks
and execve(), and two affinity changes with execve(). They found
no violation in the states they visited. With one of patches 1 to 3
removed, the model reaches the bugs which that patch fixes.

The Spin model does not cover memory ordering. Five herd7 tests
checked the active check of patch 3 under the kernel memory model.
The two which model the code pass. Each of the other three changes
one thing, and fails:
- two drop pi_lock from the join or the leave;
- one sets the task active before exec_mmap() stores the new p->mm.

Neither the model nor the herd7 tests are part of the series.

How this was developed
======================

An LLM coding assistant worked under my direction. It wrote the
changelogs, the tests, the code of patch 4 and the small fixes folded
into patches 1 to 3. It also wrote the Spin model and the herd7
tests. I reviewed all of it. The rest of the code of patches 1 to 3 is
Thomas's.

Based on tip sched/urgent, edf8ee401674.

Links:
- v1: https://lore.kernel.org/all/cover.1794932121.git.mathieu.desnoyers@efficios.com/
- Thomas's exec_mmap() patch:
  https://lore.kernel.org/all/87ecc2qs9i.ffs@fw13/
- Thomas's affinity patch:
  https://lore.kernel.org/all/87v75fqnsi.ffs@fw13/
- Karl's proposal to move the hooks into exec_mmap():
  https://lore.kernel.org/all/awyrCYBrJS-CuBE8@gmail.com/
- Weiming Shi, "[PATCH v3] sched/mmcid: Synchronize MM teardown with
  affinity updates":
  https://lore.kernel.org/all/20261110183809.3308868-1-bestswngs@gmail.com/

Mathieu Desnoyers (13):
  sched/mmcid: Move the execve() hooks into exec_mmap()
  sched/mmcid: Add the allowed CPUs of each joining task to the mm
  sched/mmcid: Serialize joins and exits with affinity changes by
    pi_lock
  sched/mmcid: Give no concurrency ID to user workers
  selftests/rseq: Test the concurrency ID after a failed execve
  selftests/rseq: Test the concurrency IDs across ownership mode
    switches
  selftests/rseq: Test the upper bound of the concurrency IDs
  selftests/rseq: Test an affinity change by another process during
    execve
  selftests/rseq: Test the concurrency IDs after the affinity is widened
  selftests/rseq: Test two race windows of the concurrency ID mode
    switches
  selftests/rseq: Test the last user after an affinity change during
    execve
  selftests/rseq: Test the concurrency IDs with an io_uring SQPOLL
    thread
  selftests/rseq: Test the concurrency IDs after clone3() into a wider
    cpuset

 fs/exec.c                                     |  14 +-
 include/linux/mm_types.h                      |   5 +-
 kernel/sched/core.c                           | 106 +-
 tools/testing/selftests/rseq/.gitignore       |   5 +
 tools/testing/selftests/rseq/Makefile         |   5 +-
 .../selftests/rseq/mm_cid_bound_test.c        | 932 ++++++++++++++++++
 .../rseq/mm_cid_exec_affinity_test.c          | 288 ++++++
 .../selftests/rseq/mm_cid_execve_test.c       | 618 ++++++++++++
 .../selftests/rseq/mm_cid_transition_test.c   | 388 ++++++++
 .../selftests/rseq/mm_cid_window_test.c       | 525 ++++++++++
 10 files changed, 2853 insertions(+), 33 deletions(-)
 create mode 100644 tools/testing/selftests/rseq/mm_cid_bound_test.c
 create mode 100644 tools/testing/selftests/rseq/mm_cid_exec_affinity_test.c
 create mode 100644 tools/testing/selftests/rseq/mm_cid_execve_test.c
 create mode 100644 tools/testing/selftests/rseq/mm_cid_transition_test.c
 create mode 100644 tools/testing/selftests/rseq/mm_cid_window_test.c


base-commit: edf8ee40167473828c1ae20ab9c6442f2e66dded
-- 
2.47.3


