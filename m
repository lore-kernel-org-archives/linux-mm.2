Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1FBAC606A68E
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 11:40:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AsLa0zYX
Received: by kanga.kvack.org (Postfix)
	id 26E8A6B05C0; Sun,  6 Dec 2026 06:40:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 246586B05C1; Sun,  6 Dec 2026 06:40:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 182B96B05C2; Sun,  6 Dec 2026 06:40:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id E7CE06B05C0
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 06:40:08 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 6AB65C047D
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 11:40:08 +0000 (UTC)
X-FDA: 85513364496.07.2A83D82
Received: from mta1.migadu.com (out-126.mta1.migadu.com [95.215.58.126])
	by imf19.hostedemail.com (Postfix) with ESMTP id 75B761A000C
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 11:40:06 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=AsLa0zYX;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf19.hostedemail.com: domain of qiliang.yuan@linux.dev designates 95.215.58.126 as permitted sender) smtp.mailfrom=qiliang.yuan@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796557206;
	b=wYjWUf4hUSy3RCv1gtEP7982qizUqdLPp8kyApE6dh6ZkBsgv7gMFLFrmb0h84o26zrs5u
	RD4UnW3ORibFes/IdMb23kSg/4HBXH+VzSb61Ko+Hgex1qSji3Qngj7gmOzZS1kq1jkm80
	E15LaaNHL1pUdh0JManMfx8JiZpSyGo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796557206;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Yc14jGYhP4dVZI5Gwc5fKStcisXQODbyjhXnYeSyI48=;
	b=4vV3DyYpua/aHOTTyBLvGXngNbm0y/AVkLMRkrMJEax1xiPARTC8cfrybQyO4rFwmU2Mdb
	pAIn/a/AUqFbakbVsM4GTbPH3YU4AY7iyJEYHT/5luCyFyYEuCQ6y0l4X+mjugJhkPd8ez
	692QeRYg49HebnAZmF+LEhSDLsmxfeY=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=AsLa0zYX;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf19.hostedemail.com: domain of qiliang.yuan@linux.dev designates 95.215.58.126 as permitted sender) smtp.mailfrom=qiliang.yuan@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=2PuPc6y8RLIpTdApaDEyb6fSEk22RxNDPHQQ2WsUVTs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796557205; v=1; x=1797162005;
 b=AsLa0zYXgSCMGl6mnY+HDTjeaWM3RLynWwBZfmcgX54+KxclEvejD5xkKUzrTuKHbn0PwWiL
 lF4j3oVI56zfT9vJwWY87uie5ZlIfMTRMSf9lV6knTue8E0uXayH380swH0HgrSnzybfERQJ9Cj
 ycEqmS5onZROkefsiZrPvihA=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 999ea5a0ee3235fc;
	Sun, 06 Dec 2026 11:40:02 +0000
X-Mizu-Trace-ID: 999ea5a0ee3235fc
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Sun, 06 Dec 2026 06:38:44 -0500
Subject: [PATCH 7/8] sched/fair: Avoid pulling tasks away from memory that
 cannot follow them
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-feat-numab-series-v1-7-2af21ad24718@linux.dev>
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
X-Stat-Signature: kmdggu5ctb1e61mft98wtupqncceuriy
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 75B761A000C
X-Rspamd-Server: rspam07
X-HE-Tag: 1796557206-267067
X-HE-Meta: U2FsdGVkX1//CArJB6/suqp68E7uhjiuzQibRAGusiyZFC00YKI5BQod3BDfRx0IO8hT0ASYVmYTAm8upAAlRfsouOZ+PJuPS6CvaMQtum1YLSRXzmWxacUJAJhi8iI9edMWC3TQokeF/0ZE/aJhV8jHJ0l7arC6xDhqC0mLgEOE7KBP/c3o2hYlCuD8N90gPn63cCjjgE4WcSZFDTbiQyNU0o+1KZTiW3n108wRtetTQHUN7SkcDGhUxh3DBHJsR+3RbJSSoooHTdDt42jiQ8BeyMM63LKcf+r1hkljT7JyYSwvlPFCTNnGhw+zGdoWSMCvw6gxVpa51acNavGvrM6XE7E4CbglHK/D5SLC9GBcwKgHCAzODP7G5GYAsVeZWHCyrznynxc04vZNgmK3Ei1Gs3aWvjGvxXilUl1oXz3a7x5e6VRwPD96aVpMYHch4GMWKHdi7+baJH/CMXd8nuFWsb0YpaG2aQxgTobAS27ZAai+Sr0x5oAFFHIGqNp7B2g0a3VoeBJZSgy3R7SIFybubMfVRt8EUeZvaz7/p0M5jMVnAryKWRl3FlH/GgqGd6MjoF1MQax/sjh6Dfv0siAI9emLM33XO+t8Uudgh36vX/DeY4CqEjcm20da/V8PAahC6dlsS96PqFqzF33LlqGvYAG92K0+zAGSYNCpCwK/StS37SBefGEjYXywYoGUI07W7jwG5DA6u75uc70M3cGM0Rrd8ZbVZ1g2EfR5hkyXyK9+2riDv7zi8/gnkpqoyb4uw1+Snw2S2uikT9PFaxhfGPcNuuoVgF4wl8dn2QsueNYHXe2fzGkAMKO4wOQe3KR4hFenc9N5cRRf/sAQiawDntKREqnS8XofCz/of1QCFfkZxzwUQ8PHQZNsH7SSZuFMjX0voXfosBSFQkzM08aLZIM2/s/oqSgTn+Yz2fS9NtB4Hh6euTUUbdV4k5IyOp/iXAHvvCESRSFjuoy
 of8tBLkP
 7fSrdvyQht848j2yGMuVbeADHL0FG9RKE/aATTd7uzwHhXBoO4CBxbKcMUnKN1249UfaAxP0CKQyqOl66414Ep5oxLBb5V5jmQx7IwhplCMY0jXbI8v+VCvbmx4BBlmzXdijDgxwboz4L8vpq4es/HQa1aBRrMpLkmeTkJBMKRPtMZAg59PUap3/lP57KxLqG1gP2C46tG1dsvqfQOwwRKelUZfS98HddzfaCpX4aXqj9Ra1tGjQxdcIq5nbZDk1Yz5ZccgA6UxtQPUNs1iyymQ02MFKUBIIHleBV+JTTcm4FZqbvWDDGfT0JRdDcxYR+nU2tft+iZj6dNHePfCQWc5F+15Zx7I5d38CwUuOrKQpS4aCVteDMBBjL4JRBSwFx1tD5Fl34SjSUs6La9ngDAbCVMZ5aJMsW1+K/EEMh0f3V/kdH3xsvN27c/iX47gJRthi4
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The load balancer evens out busy CPUs across NUMA nodes and only
reluctantly moves a task away from its preferred node:
migrate_degrades_locality() makes such a task cache hot, but once a
domain has failed to balance more often than cache_nice_tries the move
happens anyway, and active balancing does not ask at all.

For a task whose memory cannot follow it, a move to another package is
not undone by migration, so the task keeps paying for remote accesses or
is pulled back by NUMA placement only to be pushed out again.

Refuse to pull a task whose memory was found stuck out of the lowest
NUMA domain around its preferred node. A task that shares its CPU may
still leave, but only when no CPU of that domain is idle to take it
instead. Moves within the domain are left to the usual rules. The check
comes before the active balance shortcut in can_migrate_task(), so both
regular and active balancing honour it, consistent with the placement
side, and sched_balance_rq() does not wake the stopper for an active
balance that would be refused.

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
 kernel/sched/fair.c | 53 +++++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 7fc5845324f4f..515775a8db6ee 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -10823,7 +10823,53 @@ static long migrate_degrades_locality(struct task_struct *p, struct lb_env *env)
 	return src_weight - dst_weight;
 }
 
+/* Return true if @p could run on an idle CPU in the lowest NUMA domain of @cpu */
+static bool numa_nearby_cpu_idle(struct task_struct *p, int cpu)
+{
+	struct sched_domain *sd;
+	int i;
+
+	sd = rcu_dereference_all(per_cpu(sd_numa, cpu));
+	if (!sd)
+		return false;
+
+	for_each_cpu_and(i, sched_domain_span(sd), p->cpus_ptr) {
+		if (idle_cpu(i))
+			return true;
+	}
+	return false;
+}
+
+/*
+ * Pulling a task whose memory cannot follow it out of the NUMA neighbourhood of
+ * that memory puts every access on a remote link. Keep it there unless its CPU
+ * is contended and no CPU in the neighbourhood is idle to take it instead;
+ * moves within the neighbourhood are left to the usual rules.
+ */
+static bool migrate_strands_memory(struct task_struct *p, struct lb_env *env)
+{
+	int pref = p->numa_preferred_nid;
+
+	if (!static_branch_likely(&sched_numa_balancing) ||
+	    !(env->sd->flags & SD_NUMA) || !p->numa_mem_stuck ||
+	    pref == NUMA_NO_NODE)
+		return false;
+
+	if (!numa_node_nearby(pref, cpu_to_node(env->src_cpu)) ||
+	    numa_node_nearby(pref, cpu_to_node(env->dst_cpu)))
+		return false;
+
+	return env->src_rq->cfs.h_nr_runnable <= 1 ||
+	       numa_nearby_cpu_idle(p, env->src_cpu);
+}
+
 #else /* !CONFIG_NUMA_BALANCING: */
+static inline bool migrate_strands_memory(struct task_struct *p,
+					  struct lb_env *env)
+{
+	return false;
+}
+
 static inline long migrate_degrades_locality(struct task_struct *p,
 					     struct lb_env *env)
 {
@@ -11298,6 +11344,9 @@ int can_migrate_task(struct task_struct *p, struct lb_env *env)
 	 * 3) task is cache cold, or
 	 * 4) too many balance attempts have failed.
 	 */
+	if (migrate_strands_memory(p, env))
+		return 0;
+
 	if (env->flags & LBF_ACTIVE_LB)
 		return !migrate_llc_task_wrong_dst(p, env);
 
@@ -14033,6 +14082,10 @@ static int sched_balance_rq(int this_cpu, struct rq *this_rq,
 		if (!cpumask_test_cpu(this_cpu, busiest->curr->cpus_ptr))
 			goto out_one_pinned;
 
+		/* Nor if can_migrate_task() would refuse to strand its memory */
+		if (migrate_strands_memory(busiest->curr, &env))
+			goto out_one_pinned;
+
 		/* Record that we found at least one task that could run on this_cpu */
 		env.flags &= ~LBF_ALL_PINNED;
 

-- 
2.43.0


