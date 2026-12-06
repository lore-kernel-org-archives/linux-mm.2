Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 16160606A692
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 11:39:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=i/uqiAA1
Received: by kanga.kvack.org (Postfix)
	id 294CF6B05BC; Sun,  6 Dec 2026 06:39:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 26C2C6B05BD; Sun,  6 Dec 2026 06:39:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 181C66B05BE; Sun,  6 Dec 2026 06:39:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E25BC6B05BC
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 06:39:44 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 30EBD1C4172
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 11:39:44 +0000 (UTC)
X-FDA: 85513363488.08.5383CEB
Received: from mta1.migadu.com (out-117.mta1.migadu.com [95.215.58.117])
	by imf02.hostedemail.com (Postfix) with ESMTP id 3122F80007
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 11:39:41 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="i/uqiAA1";
	spf=pass (imf02.hostedemail.com: domain of qiliang.yuan@linux.dev designates 95.215.58.117 as permitted sender) smtp.mailfrom=qiliang.yuan@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796557182;
	b=uI4MSLmbzWpdP0hZj7K7/a+KqrIDB9rmxkJlAfi8RuhbZ3E8LdwwDIt14Ei8m26ddoi76k
	CaW5SFMJ4eXrRIvDN2hPHUbpOXZlRai2CJIod+lEAoIMMu6iZKJLwPABUSz0jXfqin4PCw
	9d3nLMCmjj+tZyRo1/eNyzJUIpW57FM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796557182;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hBD2VlH0vFjv3asU3WBJ3tsX9c6HPT/bQJD7B48TGPE=;
	b=QF1yQn2C0azscpd4rC3XGAcJbaN3CdTSGuna1+SAFFwL+629Vw8Yfyl+Ua4VmRR69H4hqp
	JRksuX5qZD+C3uI0AZLE2FheHGObhGOOmcHkCqJ/ySkhAyXIsH3n01++mqUHw2RtNVsEoQ
	BJW1DbGRpLOCKpdMDB9eWcZIzJeM9Wc=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="i/uqiAA1";
	spf=pass (imf02.hostedemail.com: domain of qiliang.yuan@linux.dev designates 95.215.58.117 as permitted sender) smtp.mailfrom=qiliang.yuan@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=VIOvRJXVdfObyzBHwmT35YcrdujSf1D/ZiS81Qcq9Ns=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796557180; v=1; x=1797161980;
 b=i/uqiAA12bFEUxtzxVIgyUKXLLbhwYlncu2v3/Y6x8qRJoIY9N0xJgz3KD45sq3e/NdK3ArX
 GwQVsnXZUI84trg6C5rHyJ684r8515XxiFeX0U2V1AV5GTyf+ml1sm9KE/CMDPHbNebrec2G6z4
 VKxLMT1nwHhPjWDLqXhioMv4=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 7932e063c097981d;
	Sun, 06 Dec 2026 11:39:40 +0000
X-Mizu-Trace-ID: 7932e063c097981d
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Sun, 06 Dec 2026 06:38:42 -0500
Subject: [PATCH 5/8] sched/numa: Track whether the memory of a task can
 follow it
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-feat-numab-series-v1-5-2af21ad24718@linux.dev>
References: <20261206-feat-numab-series-v1-0-2af21ad24718@linux.dev>
In-Reply-To: <20261206-feat-numab-series-v1-0-2af21ad24718@linux.dev>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, Mel Gorman <mgorman@suse.de>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, 
 David Hildenbrand <david@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>
Cc: Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Valentin Schneider <vschneid@redhat.com>, Zi Yan <ziy@nvidia.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Kefeng Wang <wangkefeng.wang@huawei.com>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, Qiliang Yuan <qiliang.yuan@linux.dev>
X-Mailer: b4 0.13.0
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 3122F80007
X-Rspam-User:
X-Stat-Signature: 8nb36fdgi5c4e89c77mcuqyjgw15jwew
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796557181-342964
X-HE-Meta: U2FsdGVkX1/sAQvFybygb5cEVI9dfXmTzwGfKSc9pK/q3IYghQU7gmEDjA6I7eYjex5L6deiHAvqsoxtYTFVxnMcmVcqgZ3MgjmvktZoWx01luVNcR7s3cgHOmVkCCCTGcnwgNSfWPZtrNXfnb3qDvzczgj/97xcsdQJADwtHE0q3fIqUVpRSaFoQcYMFs7z9ohWMwN7ZnhoAc8SYy2e4s9lCbQQ2jUEjAZGcEJE0psO7rPIVpjVxNNdRfPZU2XPvGJRYy8wm9B0Uqxjo+M4QkJmCVUskzcgE9HdMkYSFieH7FknMJ+O09iL0B6cdj+wFbwadIvBHeOUKtxWgkfShZMU8Iq+2TPQQ3rFZnIMjuLkOXvMfvmC6pzBlJsTPKp7cdSgR5ZBAArI4B7zStJr/irdgBrQh6o4VdOpw7wRB4XWgOmJ89KCc+kajGOg+tDqZ8T/etAa6TVaVA39Ai5sgSfYL303Q0HAmLVODIIfXiwHJT0g6qfA/fJEeowPukgn3xnd/SAaJR7UpOPxiFvhpM0r5jNHw/12fjdLdJJ9/2FbKjETgcjFVvs6Er+qEhwIvVs4RAVrfDfUJnb9Jkmkd5QbiJeq1yVgcV+kL2N5LLAhLVDD9AYgjYy/1n7SFii9H25lUSCwf3h6jW24YedLjWAJeciuDzwNJfM/mDeUqUO1PeNRFv7bDDa0vi7T7ozAh7z9zwhgo+jfxrORTNXgTCn2MMUpMlzybNpR4gFHhhqop7sTi/1B4O0PAtvXoXieo4g1F22FuVK4ggtf4sDuV8mhS/Kxe+XPdJmoe4ZdTONDUv+IWqz0Nx+ypWo6Aigd/MZ1J5qncI4lri0IIRb/5nNJbpOZzrVIeAcK91aj6i7b241srsQB+Wo9HQZjU7Zlk0HDkS5jMinjvzKThFjI09unXRD7nwIvK8HV0ob76m0Q2Ajgm4u/w3CwFghm16i/tDncPuKPyVWWo6PfwJ+
 Lgk+9Pk9
 CAu5n3Z6ouL2D3UAgpn8X+bfTo6UHwBJau+RkmBLDwL8GF4o4i+2JNXRv6rzjU3kzjZBwt3PTh5NgcNLnQUZVRlN0RDEvdJwX0ji2nCqz0JONnORBwM64ArJyFo65rbZ5aNLXWYrUegVMLER7D5kyBFBrs/0SLmF79slFKs+WHZZWKZENRppoC5PwC3btg8gP6rWOQcoPwPUbi3RvRizpOt/5Oi3wiLAYK3BTIu9Gh0MDYwp2VykEuLYOR9GqnKJ76Ax4+KRwFPCKnoer2fS3wABS82DnbToeCyKHGPHUEhPtsg+hqbu4r2RXjNnbPNO4qEHyIBnu43cB0uoUpU+MvtUqdfz0RMDD4sSmsrqTaLaFRF2YVQDI21+BkJeMczSah9E++8FYPtcp/AtFosS70lD+2jEs9rmtLNO5ug6RPIVqalVr+LPPbh1w0lVOzPaz6iq9
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Placement and load balancing for NUMA assume that memory follows a task:
moving a task off its preferred node costs locality only until hinting
faults migrate its pages over.

Memory that is pinned, hugetlb or DAX backed, and memory whose migration
failed, stays where it is, so moving its user away keeps every access
remote. Nothing tells placement and load balancing which tasks are in
that situation.

Record that: sampled accesses are now accounted with a new
TNF_UNMOVABLE flag, and faults with TNF_UNMOVABLE or TNF_MIGRATE_FAIL
add to numa_faults_stuck. At the end of each scan period, when
update_task_scan_period() resets the fault locality counters, fold the
period into sums of such faults and of all faults that are halved every
period like numa_faults, and set numa_mem_stuck while the former are the
majority. The counters of one period are not enough: they are reset
right before placement reads them, and samples arrive with the scans,
so some periods see none and would flip the verdict. Nothing uses
numa_mem_stuck yet.

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
 include/linux/sched.h                |  7 +++++++
 include/linux/sched/numa_balancing.h |  1 +
 kernel/sched/fair.c                  | 17 +++++++++++++++--
 3 files changed, 23 insertions(+), 2 deletions(-)

diff --git a/include/linux/sched.h b/include/linux/sched.h
index e4f6323d78555..6b10159dc34de 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -1434,6 +1434,13 @@ struct task_struct {
 	 * weights depending on whether they were shared or private faults
 	 */
 	unsigned long			numa_faults_locality[3];
+	/* Faults on memory that cannot migrate, reset with numa_faults_locality */
+	unsigned long			numa_faults_stuck;
+	/* Decayed counts of unmovable and of all faults over scan periods */
+	unsigned long			numa_stuck_avg;
+	unsigned long			numa_total_avg;
+	/* Most faults of the last scan period hit memory that cannot move */
+	bool				numa_mem_stuck;
 
 	unsigned long			numa_pages_migrated;
 #endif /* CONFIG_NUMA_BALANCING */
diff --git a/include/linux/sched/numa_balancing.h b/include/linux/sched/numa_balancing.h
index 52b22c5c396db..35cdb3db98276 100644
--- a/include/linux/sched/numa_balancing.h
+++ b/include/linux/sched/numa_balancing.h
@@ -14,6 +14,7 @@
 #define TNF_SHARED	0x04
 #define TNF_FAULT_LOCAL	0x08
 #define TNF_MIGRATE_FAIL 0x10
+#define TNF_UNMOVABLE	0x20
 
 enum numa_vmaskip_reason {
 	NUMAB_SKIP_UNSUITABLE,
diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 520728ada00fb..ea483c8dabcf9 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -3710,8 +3710,15 @@ static void update_task_scan_period(struct task_struct *p,
 			task_scan_min(p), task_scan_max(p));
 
 out:
+	/* Decay like numa_faults so that one quiet period cannot flip it */
+	p->numa_stuck_avg = p->numa_stuck_avg / 2 + p->numa_faults_stuck;
+	p->numa_total_avg = p->numa_total_avg / 2 +
+			    p->numa_faults_locality[0] +
+			    p->numa_faults_locality[1];
+	p->numa_mem_stuck = p->numa_stuck_avg * 2 > p->numa_total_avg;
 	memset(p->numa_faults_locality, 0,
 	       sizeof(p->numa_faults_locality));
+	p->numa_faults_stuck = 0;
 }
 
 /*
@@ -4175,6 +4182,10 @@ void task_numa_fault(int last_cpupid, int mem_node, int pages, int flags)
 
 		p->total_numa_faults = 0;
 		memset(p->numa_faults_locality, 0, sizeof(p->numa_faults_locality));
+		p->numa_faults_stuck = 0;
+		p->numa_stuck_avg = 0;
+		p->numa_total_avg = 0;
+		p->numa_mem_stuck = false;
 	}
 
 	/*
@@ -4214,6 +4225,8 @@ void task_numa_fault(int last_cpupid, int mem_node, int pages, int flags)
 		p->numa_pages_migrated += pages;
 	if (flags & TNF_MIGRATE_FAIL)
 		p->numa_faults_locality[2] += pages;
+	if (flags & (TNF_MIGRATE_FAIL | TNF_UNMOVABLE))
+		p->numa_faults_stuck += pages;
 
 	p->numa_faults[task_faults_idx(NUMA_MEMBUF, mem_node, priv)] += pages;
 	p->numa_faults[task_faults_idx(NUMA_CPUBUF, cpu_node, priv)] += pages;
@@ -4553,8 +4566,8 @@ static void task_numa_work(struct callback_head *work)
 			if (!node_pages[nid])
 				continue;
 			task_numa_fault(-1 & LAST_CPUPID_MASK, nid,
-					node_pages[nid],
-					nid == task_node(p) ? TNF_FAULT_LOCAL : 0);
+					node_pages[nid], TNF_UNMOVABLE |
+					(nid == task_node(p) ? TNF_FAULT_LOCAL : 0));
 		}
 		kfree(node_pages);
 	}

-- 
2.43.0


