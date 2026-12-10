Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6D795606A325
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 14:50:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=IGnS84wg
Received: by kanga.kvack.org (Postfix)
	id 9640B6B0877; Thu, 10 Dec 2026 09:50:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 93B8B6B0879; Thu, 10 Dec 2026 09:50:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8515E6B087A; Thu, 10 Dec 2026 09:50:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5C35D6B0877
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:50:52 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id E8BC5A8388
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 14:50:51 +0000 (UTC)
X-FDA: 85528360302.06.AC43AE2
Received: from mail2-smtp-roc.national.inria.fr (mail2-smtp-roc.national.inria.fr [192.134.164.81])
	by imf24.hostedemail.com (Postfix) with ESMTP id 9907F18000D
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 14:50:46 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=inria.fr header.s=dc header.b=IGnS84wg;
	dmarc=pass (policy=none) header.from=inria.fr;
	spf=pass (imf24.hostedemail.com: domain of keisuke.nishimura@inria.fr designates 192.134.164.81 as permitted sender) smtp.mailfrom=keisuke.nishimura@inria.fr
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796914250;
	b=zv06nxRed0ay+8WXCSZ6U33sr7j2dsgHAP2iSAX5LSVOJLrZVt5BDis3NMDYrjkRgb/dzm
	mJoSRlJgmmz+SX+pWZN3E2WoaFGKgRLh+EKcmeba7dWJ8XZCzWvKR6IiaPXXvZdUq0ZjmT
	RK+wwhPS2TK4mp1a95uVUUQJvVII/lc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796914250;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=jLn4nwj/EEOg4BVm2WcAQrulJis4UJZspBjodl3hGIA=;
	b=gxoWFv4ej4HtPAH3c41UdfD9F/ZszQmWI5fYxbNgVEV16RXvnsqNDbJPnljvsX/JbQDpJX
	5CkOtu0gFQX4zB9nLbWDfQwB5XfwHcLmuPW24UdbplsHKd8dwUlzDpwp4j8TjTceHVBp2D
	u85Kgtte47GyjEoQSGpJzNSkDJij2Is=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=inria.fr header.s=dc header.b=IGnS84wg;
	dmarc=pass (policy=none) header.from=inria.fr;
	spf=pass (imf24.hostedemail.com: domain of keisuke.nishimura@inria.fr designates 192.134.164.81 as permitted sender) smtp.mailfrom=keisuke.nishimura@inria.fr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=jLn4nwj/EEOg4BVm2WcAQrulJis4UJZspBjodl3hGIA=;
  b=IGnS84wgvUzepGyIi5GhVwu5cSys/2XgI6OCwp/Xq+MnR1ytWPaKJ8j8
   1wGyEmhop7IMRp+xbKApDON+2qmdOIXUJhKJTuXeH5ZsHz/Fw4ku2QZ1x
   AEiheFN0BFVMJEmBdBSlOQtpvhLMCJ4vZpmb22PCH1TWo7jE8/hxfTHwY
   A=;
X-CSE-ConnectionGUID: SSBMNOz4Rl2UjN5L0reu6Q==
X-CSE-MsgGUID: De/0LZz4RcWijpMSakCzpQ==
X-IronPort-AV: E=Sophos;i="6.29,90,1794870000"; 
   d="scan'208";a="309906376"
Received: from nr-lil-536.grid5000.fr (HELO gros-12.nancy.grid5000.fr) ([194.254.60.35])
  by mail2-relais-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 15:50:44 +0100
From: Keisuke Nishimura <keisuke.nishimura@inria.fr>
To: David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Kees Cook <kees@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Wanpeng Li <wanpeng.li@hotmail.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Rik van Riel <riel@redhat.com>,
	Frederic Weisbecker <fweisbec@gmail.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Cc: Frederic Weisbecker <frederic@kernel.org>,
	Keisuke Nishimura <keisuke.nishimura@inria.fr>
Subject: [PATCH] sched/cputime: Fix leaked and duplicated vtime at switch and fork
Date: Thu, 10 Dec 2026 15:49:49 +0100
Message-Id: <20261210144948.361872-1-keisuke.nishimura@inria.fr>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: npxqfk88tfisrs6f87iawfk7uoadha9j
X-Rspamd-Queue-Id: 9907F18000D
X-HE-Tag: 1796914246-115137
X-HE-Meta: U2FsdGVkX1/A9Lg9i3czMakDtJhhyOSAl0RueeYcZxgJv3iJe6FQEkLF9dLaEGbKbh1d00EudTOb176FEYRafMSBHoPD8SMzLRC1GpEp1OI4yK5DT+JCaDzRcCDzeN9gQknSMs51hPMHB1D8stmFsRf/WMjNVwU4PRaQjgOiFVAIaF2a52ZlQiHzGw3prgGgrHSGJ4JPSeZ6G0FvxcPjv50zRv6ZXAmHSdkiJOjn0JsHuv0xOPzVhrQ3d/xgfJ4asJA8x0CUoT0Fn15Prjta3ujmVI2WiewNtcWJYTrpglw4Zmlul1JusNSqyZusxMyUPlVP25SEC0QvPUTdUWhDdK2JiK9oMRZyNx26TuAa0xtNU2B06uTnfMmp29WrN9iJMpaFtOM6Z//ylTClDZE70hM2rJBO2UhadAfvgKNdVnq/IoYrykuXlA2n1WtJ3xK7sIcNW0rM4ZGC+sKQXZkRDi1PHsLU2c+BiCbdpQvPaJCpclyEPteYk33vxj12abDuByp8f1UTWoHMC2fxA/Lr/VE0fFg8bNPaqpJH7dc7YjQp6fnMyfzrE9dHkI4q7Dn99HDSI/C1Lkq9ev6TMd6qA8DkrRTwcKczsaPQ43XQfpwVxs4PrVEvm51kva+WuFV6QvU73Ll2I28KAokaXwhTzNGtZnkz0Ug1Td///Klc4UaYfohfZ3DcutLYYKK8ZirckDA8SgPRBZxqgg8d1zQEMb/aE5RyFLUac7I0HSd7MPeQ0Sb2za3Btq8lH834i5aWcxyMltSt8HiPh6Z8D4+FIwHB9P/CgUCmy6FBdPU5J4Sgy8KbQVczFpuMPEsHLoEVaMzabr838ayIrDVxbVNkGBsPSgvaYg9+tiy9xU3FYTEdVcW/ffdQMAlT7d/Z40nMmPfOBZlywY7Inl0aMFb9DrrP9VY6GIaORi+psuB/irPrJ0FZ+qyTPbbOLgk6Q+VaDhnGw+LA9ptsxkDq7ji
 zf8dYqR3
 Unn63x8qVH6A+Zex6/6swjUGKC+Tb4oiHwsdN+jvcvYhtaRTSJ4N6Zr0/OYgGua+mf/XcVnvOz0QPMFuFnx2arjFp9QKWZuWYHRBTjVM4XeL4X8EnI2KzY87jNOiyCr72PMZ7BceCnDOGT+uvBepOaXwUwe3Oz1Sg3EIAxKlOwfECtpdoPgmHuKg67hVOOBxWwIGKXPEkRNniiE8FbmaawTmcJ+2o2MSFG4QH469vYfGdrnYtceHYCkYkDKtCHHe7lwAKoG0do/cMMFnopUPhKBtQE0JWKwmLBPujcIiD1x3oq28LvlKGMiTcMBwWQfMlSj3YWdpVjjFvEuYx2UgIl/nRMSR2rKnk4VDGryoPCe4E0YHe0gx/SC/1IDdTTsjFQXax
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With generic vtime, CPU time below TICK_NSEC stays pending in
task_struct->vtime. A forked child inherits the parent's pending vtime,
which is then accounted twice. As pointed out in a previous discussion
[1], prev's pending vtime is not accounted to the CPU's kcpustat at
context switch, and it is discarded at exit. The duplication at fork and
the loss at exit have opposite effects and can partly cancel out.

If the accounted system time is zero (e.g., the pending vtime was
discarded), cputime_adjust() counts all runtime as user time. With many
short-lived children, this biases the children's times towards user
time.

Flush pending vtime when switching a task out. All CPU time accumulated
during its execution is accounted before it becomes inactive. Also,
clear the pending vtime of a new task.

To measure the effect, I ran UnixBench (spawn and shell1) and the GNU
coreutils 9.5 test suite ("make -j1 check-TESTS") on tmpfs in a QEMU/KVM
guest. The workloads ran on a nohz_full vCPU in an isolated cgroup v2
cpuset partition. UnixBench throughput is in loops per second (lps) for
spawn and loops per minute (lpm) for shell1. For coreutils, the last
column is the wall time of the test suite. The table shows the mean of
five runs.

                    GNU time        cgroup v2 cpu.stat
Workload  Kernel    user      sys      user    system   Throughput/Wall
spawn     Before  21.30s    8.69s     6.91s    23.09s         12701 lps
          Patch    6.85s   23.14s     6.84s    23.16s         12391 lps
shell1    Before  46.84s   13.15s    30.06s    29.94s         13166 lpm
          Patch   29.93s   30.06s    29.93s    30.07s         13248 lpm
coreutils Before  36.48s   16.72s    24.55s    29.64s            88.22s
          Patch   24.27s   28.67s    24.66s    29.26s            87.99s

In GNU time, user+sys is about the same on both kernels. Before the
patch, much of the system time is counted as user time. With the patch,
GNU time matches cgroup v2.

This bug was found with the help of verification and random testing. I
used coding agents to help write this patch.

Fixes: 2a42eb9594a1 ("sched/cputime: Accumulate vtime on top of nsec clocksource")
Link: https://lore.kernel.org/all/YzQB8afi2rCPvuC1@hirez.programming.kicks-ass.net/ [1]
Signed-off-by: Keisuke Nishimura <keisuke.nishimura@inria.fr>
---
 kernel/fork.c          |  1 +
 kernel/sched/cputime.c | 12 ++++++++++++
 2 files changed, 13 insertions(+)

diff --git a/kernel/fork.c b/kernel/fork.c
index 5efceb8d58a7..ebf5efa58423 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -2229,6 +2229,7 @@ __latent_entropy struct task_struct *copy_process(
 	seqcount_init(&p->vtime.seqcount);
 	p->vtime.starttime = 0;
 	p->vtime.state = VTIME_INACTIVE;
+	p->vtime.utime = p->vtime.stime = p->vtime.gtime = 0;
 #endif
 
 #ifdef CONFIG_IO_URING
diff --git a/kernel/sched/cputime.c b/kernel/sched/cputime.c
index 17f3cbd5d403..035b483d44f7 100644
--- a/kernel/sched/cputime.c
+++ b/kernel/sched/cputime.c
@@ -1001,6 +1001,18 @@ void vtime_task_switch_generic(struct task_struct *prev)
 		__vtime_account_idle(vtime);
 	else
 		__vtime_account_kernel(prev, vtime);
+	if (vtime->utime) {
+		account_user_time(prev, vtime->utime);
+		vtime->utime = 0;
+	}
+	if (vtime->stime) {
+		account_system_index_time(prev, vtime->stime, CPUTIME_SYSTEM);
+		vtime->stime = 0;
+	}
+	if (vtime->gtime) {
+		account_guest_time(prev, vtime->gtime);
+		vtime->gtime = 0;
+	}
 	vtime->state = VTIME_INACTIVE;
 	vtime->cpu = -1;
 	write_seqcount_end(&vtime->seqcount);
-- 
2.34.1


