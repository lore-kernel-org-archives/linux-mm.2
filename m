Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 754C4606A687
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 13:20:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=HHM6crR+
Received: by kanga.kvack.org (Postfix)
	id 4A4E86B05B6; Wed, 23 Dec 2026 08:19:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 455AA6B05B7; Wed, 23 Dec 2026 08:19:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 36B356B05B8; Wed, 23 Dec 2026 08:19:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 108CF6B05B6
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 08:19:59 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 8448A80302
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 13:19:58 +0000 (UTC)
X-FDA: 85575305676.26.79285C8
Received: from mail2-smtp-roc.national.inria.fr (mail2-smtp-roc.national.inria.fr [192.134.164.81])
	by imf19.hostedemail.com (Postfix) with ESMTP id 64F741A0006
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 13:19:56 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=inria.fr header.s=dc header.b=HHM6crR+;
	dmarc=pass (policy=none) header.from=inria.fr;
	spf=pass (imf19.hostedemail.com: domain of keisuke.nishimura@inria.fr designates 192.134.164.81 as permitted sender) smtp.mailfrom=keisuke.nishimura@inria.fr
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798031996;
	b=PTs0GnFlzaYkRZzk9WqF30upgj3KYhlZbHgFSSAQwoBcD8s2rqSGuJXaaaILN/0CPp3rwG
	ytm5+qxGUfCZRUGKo20+/ktmNq05xTJv88UReEe6h+g0OQ0rPJvcF/nd36Vg9coBbLZ9BO
	wAFupltQETl91HOCE1Xw5vwmcpY+Nms=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798031996;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oaJB8ROss/6hcMD2FZ/wQgql6KzpZvVx5awYidxS5iM=;
	b=GB/XocdnwKq5wX0NBeieRL6LBqeVV07Y/72jV/EtWUTpTshCITtosWqq9K8J3A9Xhr1e1G
	VYpql/XCztT0MZdKrGnsXvCWFMPvmTP+uBZRgs+RBru/woV0k230PFGE2BpKjSG+Nveoiy
	gy6jP8dovkDIy90HdmkANQdIfMg+U60=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=inria.fr header.s=dc header.b=HHM6crR+;
	dmarc=pass (policy=none) header.from=inria.fr;
	spf=pass (imf19.hostedemail.com: domain of keisuke.nishimura@inria.fr designates 192.134.164.81 as permitted sender) smtp.mailfrom=keisuke.nishimura@inria.fr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=oaJB8ROss/6hcMD2FZ/wQgql6KzpZvVx5awYidxS5iM=;
  b=HHM6crR+87D7i8BvF6ZCbIdpdTgma0OD8OjcVtPU3Nk/cDbdtkUXM31w
   /nMBi5Hh/blaP8+VF06T4KTEUtnAzakBX1ywBU8dINQ9C3amfjTnEIl2M
   KoLHNAy37Arw0a8VZD5iUXyM8JH86iK/SD1bREO8QnACRNOcnf+WCPafh
   Y=;
X-CSE-ConnectionGUID: X7118pBVTuG6en5dQVsqSA==
X-CSE-MsgGUID: aub2jhapRZ6mUZ/mnk8fDQ==
X-IronPort-AV: E=Sophos;i="6.29,122,1794870000"; 
   d="scan'208";a="311753795"
Received: from nr-lil-536.grid5000.fr (HELO gros-76.nancy.grid5000.fr) ([194.254.60.35])
  by mail2-relais-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 14:19:55 +0100
From: Keisuke Nishimura <keisuke.nishimura@inria.fr>
To: Frederic Weisbecker <frederic@kernel.org>,
	Kees Cook <kees@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	David Hildenbrand <david@kernel.org>,
	Rik van Riel <riel@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Frederic Weisbecker <fweisbec@gmail.com>,
	Wanpeng Li <wanpeng.li@hotmail.com>
Cc: Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Ingo Molnar <mingo@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	Keisuke Nishimura <keisuke.nishimura@inria.fr>
Subject: [PATCH v2 4/4] sched/cputime: Include all pending vtime in the kcpustat readers
Date: Wed, 23 Dec 2026 14:18:34 +0100
Message-Id: <20261223131830.478701-4-keisuke.nishimura@inria.fr>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223131830.478701-1-keisuke.nishimura@inria.fr>
References: <20261223131830.478701-1-keisuke.nishimura@inria.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 461iqn8otmt6ut174s9uw39sn41mq8sd
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 64F741A0006
X-HE-Tag: 1798031996-309068
X-HE-Meta: U2FsdGVkX1/7McIHYevTRff9GFaeIhzSwX1k8Tdybs+7y4+3ykuDlB2hYMHFHF2NF8iWCkZzqe5BQKNU8+BxFlLncf8DAR8s+Qpqj+FqUkIJwPYrh0jXnokBA5HzkTRaoxkyUT31bdD2+r2pOBI2a2xNAojQOPB+gmdurEzTO9rvp6uCEvkPr8OLUPLpkge+3mEeTIgfdPcrB3i4cYhC0luEA6RRPAmPMEKHTtLcA+MzCj3ZyD2Kaue2hZronxrY7O9YisEFxy8+lHsI52KhQnYGMF/rW1PJVzBE6Ep5JKRRslJnKyvcO2bwKVRngd5IppFgFSMDDqmNgIy9oWCKiQcCOYyyTc881Ru/okT48ZdgwQgUb8L1xeIkXfip19TADnyJ6wjyXun9ligFnmShhd/l3x6XtCLxO6K9c4a+TpK1fXDtNP7+W9rSjVq7Sd1KhMkEB84xUP4k2L9meezPGeAqOCh1Xnj71Ea0ilEF3uD+NIKRKThDOnLAFsR0KeF1LCTwywBupSzF1PVUlrjPXcTnsDc3xEbZyiRqt7WQitMGQbgC0Q8O2+w/2/fOurmUHK5OqC3idh/A1gJpRRBDXnGUE9fJVaTFagz/YdIBKtKylxb8VYVbDFMxNXozDP01nWPEucB+WPVnKXMgDip/DpvS0zr7ZVDox5Pi2ilSbPJnLY6sA9RIvM6q5WgghJ3XLs838Z0Au0SAAd9wE4wv0b/8T6AfcopZc0KBP3ush9KyJTSh12lGg6jyi5sfpCQcJng/rvEP3VwvTfzdXllqXUZPx7D5LTu5Urk9LtnjhqDPUojHnAGN3+69uMGy/E3bmHB8mnGj6olm8Ln4PDplyjfZRp+5Mb19RYCOolmXLzgHxXEYOsdqyqyFLp6C+ww4JZSMI5p5l0EoLmLdorVr9kqw9/L9qUQJcZtEn3B6WXWEnhrvULWcJMsMMxmqYNxFrpvtIOXtZKP+zMNAiX2
 I185Zquy
 kQObrKPIIud49Owt8ma6atoDoI3lL9SkVa5kcFpfKUdBESiD/zS85cGUO/jVPbZTojfdzB+TVfpByRVjdZjtuZzV3I2vpkSyYy3BiEAqZYrnyJ+Z2KcpyFIszh+sWUxs5I1Apoah7BTTw793/1aRBLsPv0F0qxVt7aFbe0mH46c19u8EyUw/eDxSkKiKqMXifEf0pgMJCUBfw7g7bdkg4rmY9lP9cTKVWKaLHIvR5DhJxycASpP8Jrysi4bwD0GWZNNLLLul3VPgoPt7d0p+SBbrTch/Lox55ZmCb1hM0yZkHrtHcxU77bxPJvluyVqryCvr25dUxVBessPk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The kcpustat readers only include pending time for the current vtime
state. For example, pending user time disappears from kcpustat when the
task enters the kernel, so the reported values can go backwards.

Add all pending user, system, and guest time of the task running on the
CPU.

This does not address the pending time of tasks that have been switched
out, which is not visible in kcpustat until they run again.

This is based on the kcpustat part of Frederic's earlier proposal [1].

This bug was found with the help of verification and testing. I used
coding agents to help write this patch.

Fixes: 64eea63c19a2 ("sched/kcpustat: Introduce vtime-aware kcpustat accessor for CPUTIME_SYSTEM")
Fixes: 74722bb223d0 ("sched/vtime: Bring up complete kcpustat accessor")
Link: https://lore.kernel.org/all/20220928121134.GA233658@lothringen/ [1]
Signed-off-by: Keisuke Nishimura <keisuke.nishimura@inria.fr>
---
v2:
- New patch. While looking into this, I found Frederic's read-side fix
  proposed in 2022, which was never merged. This patch uses its kcpustat
  part as a reference:
  https://lore.kernel.org/all/20220928121134.GA233658@lothringen/

Differences from Frederic's version:
- task_cputime() and task_gtime() are not changed. With pending time
  included in task_cputime(), thread_group_cputime() would count it when
  a POSIX CPU timer is started, and the later flush would count it again.
- Read task_nice() once in kcpustat_cpu_fetch_vtime().
- Adapt kcpustat_cpu_fetch_vtime() to handle VTIME_IDLE.

Frederic, please feel free to add any credit tags you see fit.
---
 kernel/sched/cputime.c | 65 +++++++++++++++++++++++++++++-------------
 1 file changed, 45 insertions(+), 20 deletions(-)

diff --git a/kernel/sched/cputime.c b/kernel/sched/cputime.c
index 8241fb37df0d..591dd1672d05 100644
--- a/kernel/sched/cputime.c
+++ b/kernel/sched/cputime.c
@@ -1167,11 +1167,22 @@ static int vtime_state_fetch(struct vtime *vtime, int cpu)
 
 static u64 kcpustat_user_vtime(struct vtime *vtime)
 {
-	if (vtime->state == VTIME_USER)
-		return vtime->utime + vtime_delta(vtime);
-	else if (vtime->state == VTIME_GUEST)
-		return vtime->gtime + vtime_delta(vtime);
-	return 0;
+	u64 utime = vtime->utime + vtime->gtime;
+
+	if (vtime->state == VTIME_USER || vtime->state == VTIME_GUEST)
+		utime += vtime_delta(vtime);
+
+	return utime;
+}
+
+static u64 kcpustat_guest_vtime(struct vtime *vtime)
+{
+	u64 gtime = vtime->gtime;
+
+	if (vtime->state == VTIME_GUEST)
+		gtime += vtime_delta(vtime);
+
+	return gtime;
 }
 
 static int kcpustat_field_vtime(u64 *cpustat,
@@ -1202,8 +1213,9 @@ static int kcpustat_field_vtime(u64 *cpustat,
 		 */
 		switch (usage) {
 		case CPUTIME_SYSTEM:
+			*val += vtime->stime;
 			if (state == VTIME_SYS)
-				*val += vtime->stime + vtime_delta(vtime);
+				*val += vtime_delta(vtime);
 			break;
 		case CPUTIME_USER:
 			if (task_nice(tsk) <= 0)
@@ -1214,12 +1226,12 @@ static int kcpustat_field_vtime(u64 *cpustat,
 				*val += kcpustat_user_vtime(vtime);
 			break;
 		case CPUTIME_GUEST:
-			if (state == VTIME_GUEST && task_nice(tsk) <= 0)
-				*val += vtime->gtime + vtime_delta(vtime);
+			if (task_nice(tsk) <= 0)
+				*val += kcpustat_guest_vtime(vtime);
 			break;
 		case CPUTIME_GUEST_NICE:
-			if (state == VTIME_GUEST && task_nice(tsk) > 0)
-				*val += vtime->gtime + vtime_delta(vtime);
+			if (task_nice(tsk) > 0)
+				*val += kcpustat_guest_vtime(vtime);
 			break;
 		case CPUTIME_IDLE:
 			if (state == VTIME_IDLE && !cpu_has_iowait(cpu))
@@ -1281,6 +1293,7 @@ static int kcpustat_cpu_fetch_vtime(struct kernel_cpustat *dst,
 		u64 *cpustat;
 		u64 delta;
 		int state;
+		bool nice;
 
 		seq = read_seqcount_begin(&vtime->seqcount);
 
@@ -1295,29 +1308,41 @@ static int kcpustat_cpu_fetch_vtime(struct kernel_cpustat *dst,
 		if (state < VTIME_IDLE)
 			continue;
 
+		nice = task_nice(tsk) > 0;
+
+		/* Add the pending time of all states, not only the current one */
+		cpustat[CPUTIME_SYSTEM] += vtime->stime;
+		if (nice) {
+			cpustat[CPUTIME_NICE] += vtime->utime + vtime->gtime;
+			cpustat[CPUTIME_GUEST_NICE] += vtime->gtime;
+		} else {
+			cpustat[CPUTIME_USER] += vtime->utime + vtime->gtime;
+			cpustat[CPUTIME_GUEST] += vtime->gtime;
+		}
+
 		delta = vtime_delta(vtime);
 
 		/*
 		 * Task runs either in user (including guest) or kernel space,
-		 * add pending nohz time to the right place.
+		 * add the time since the last vtime update to the right place.
 		 */
 		switch (state) {
 		case VTIME_SYS:
-			cpustat[CPUTIME_SYSTEM] += vtime->stime + delta;
+			cpustat[CPUTIME_SYSTEM] += delta;
 			break;
 		case VTIME_USER:
-			if (task_nice(tsk) > 0)
-				cpustat[CPUTIME_NICE] += vtime->utime + delta;
+			if (nice)
+				cpustat[CPUTIME_NICE] += delta;
 			else
-				cpustat[CPUTIME_USER] += vtime->utime + delta;
+				cpustat[CPUTIME_USER] += delta;
 			break;
 		case VTIME_GUEST:
-			if (task_nice(tsk) > 0) {
-				cpustat[CPUTIME_GUEST_NICE] += vtime->gtime + delta;
-				cpustat[CPUTIME_NICE] += vtime->gtime + delta;
+			if (nice) {
+				cpustat[CPUTIME_GUEST_NICE] += delta;
+				cpustat[CPUTIME_NICE] += delta;
 			} else {
-				cpustat[CPUTIME_GUEST] += vtime->gtime + delta;
-				cpustat[CPUTIME_USER] += vtime->gtime + delta;
+				cpustat[CPUTIME_GUEST] += delta;
+				cpustat[CPUTIME_USER] += delta;
 			}
 			break;
 		case VTIME_IDLE:
-- 
2.34.1


