Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EDDCA606A33F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 11:39:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KHQnF307
Received: by kanga.kvack.org (Postfix)
	id A36CF6B05BE; Sun,  6 Dec 2026 06:39:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A0D8F6B05BF; Sun,  6 Dec 2026 06:39:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 923D06B05C0; Sun,  6 Dec 2026 06:39:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B95216B05BE
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 06:39:54 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id BDA3316077F
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 11:39:53 +0000 (UTC)
X-FDA: 85513363866.19.6C5AE0D
Received: from mta1.migadu.com (out-121.mta1.migadu.com [95.215.58.121])
	by imf23.hostedemail.com (Postfix) with ESMTP id C5C4C140002
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 11:39:51 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=KHQnF307;
	spf=pass (imf23.hostedemail.com: domain of qiliang.yuan@linux.dev designates 95.215.58.121 as permitted sender) smtp.mailfrom=qiliang.yuan@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796557192;
	b=4Af1sUP39U2blapig4E8eYAblYU3XVDcownQGBfJBvhGy4gXzHqHknMp4nTTBPiTGXLZwZ
	J0kL4ZyHqNJ2vCw9ShIFVT9gWg9gIt01YkGumR+DyOAd9Z/DG9ltAVNV5r+Oe/gGpifT61
	4Le5emGOFQybru75viaE+8xRov58dV4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796557192;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rgtKa2tB6/6SWP71CbPqeTfjm5fLrht3B9dNGQBKzn8=;
	b=HzMIL5ugB5HeCnNjbhrHnusSLtlCwMwvqyFt7ru+yD/RxoP+fm9XMZ4NDWgtWOlv+ioo5g
	HV2niDfwbS2bMLX2HeuFCCh/SF6P6TLVGmTHV6fmbkyHTd4ezB52rEOFa4i5nVFlUcpBgy
	0Zycimqlo6ggWLODP2tcP7Xx4FQBMbU=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=KHQnF307;
	spf=pass (imf23.hostedemail.com: domain of qiliang.yuan@linux.dev designates 95.215.58.121 as permitted sender) smtp.mailfrom=qiliang.yuan@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=Zu9LlD3nF9VWnpjpYYM8cQ8PbZPo0sF/UWWbze7BpfI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796557190; v=1; x=1797161990;
 b=KHQnF307zKvbKw3noMItOSzBGHN+igzq7/hchJPyD4VUCuCpEA8Lk7NuYrm6DaWqkZbQA7NA
 iZHmDZRw8I4El125zZitlLtUt7eLmX78308/FOkdXmg8MnLsEJl7JTisbHnqr5ndhuemu5W8iiV
 1DtikJmdZemLVBGQ/A18kjng=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id a685f3cd0459019d;
	Sun, 06 Dec 2026 11:39:50 +0000
X-Mizu-Trace-ID: a685f3cd0459019d
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Sun, 06 Dec 2026 06:38:43 -0500
Subject: [PATCH 6/8] sched/numa: Keep tasks near memory that cannot follow
 them
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-feat-numab-series-v1-6-2af21ad24718@linux.dev>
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
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: C5C4C140002
X-Stat-Signature: ccrmzprttcjjcpwas7jcjq9mi9uteopp
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796557191-247087
X-HE-Meta: U2FsdGVkX1+X4do3oaz5e9z+BAYcu1tYHn1xWtQGZmxyaRjqyNylpgD8ET8vJj3K0AWmtd90XcbzXAL9a2v+Bhel1kyeASnmMI978x18sGugBRbCUV5TSuFiE8nxsL63m6/jX4KWbdIhm1GKSZ29YFo5C0shm/cZzJqE5fHpSIgSNuMK9zLTA+3KCds6wGkwdlMyO0CvrdK1vObmdeVxpxOD96VnSsBSseJGL2HW3dXdalzAlc3nCE25s0LWsWMWAn2xlh8bgLUTrBqXbm/ZZYLuQzitYOYvIydS851Au6M57XiukLc9hyED1G8RMbX5SX5a/Oc1ji6yI8C26X94mqoEAfav7EsJ9yMq7MFyMgop9IX8NBgv/Vl2xWZOlf7piD87tJabL6ohZHHxS5/2BhQ2Xr7M4Xd/iSbwLryo6gILUiSI4NiI10MqgmciqNntM9+VJO0+e4tBhah59YBgEDCBwN0Mi23rb8pksDTVb32Y+j1vVY9hvXcZuxCKSJU7QNabFaTcTtWCx2vwQJtb8O72SwpsOG85y2jACYw5ldAVTUSYGUlkNubwQJVl3WzrSeHxrrt5q4KK9hLQ1OaH5ED5/3DgodqMVW9o2bXRPjthQjl3fzv2ZLfqrZVGZDufb70C1u4hp3An/Y+UQnHW2PPVaE+aocLxmDIb18MkP1NGEPK6bzIPDbNQxvGMoG0ukFSssoIkNN+VPj5hiIj8oLEVuUa2ElyCPD983SD5R4yIRETF6v9sWrn+EuZKJvcIBuABMHkw4M8qCTWbhZYf+KYg5WI52QD7Pb/2qmM6APngX5Q0+bn1YkzkzQIp8hhqnOci9peIFcge1V1sdkqsyXrcS/cyJgRRHrEnnrQOQUl5TvHUvRn6u64NKObN0eQDzUl1fQS7Snv4fC09ft9D5RFgsfYhtX8jVZpbHBzCVBMNxVAThq1HuS2UiEvbRBHPllOWf7fu0PYkD4A1jSq
 9WoebjH6
 2786u0IuLX/yOrDDNI/6U1Tr6hnwPSW3Hl9jyS30B6Ik3fej8155SnI2oC/ltsVHtQCADVClp1OauB0zFz1AClpMwE1hFoSExzXbUPzleLb60aSeO64HANZ6hERdexxyXjvnoL9VWBlYgCLiDaunOltDl2yeFtD7cgcm5Dt0y+cEgKkovLfgr7flYOYV9Ymmv2g1Z5eNv9MuWLSiJspBHLtE+oyfFTMxrAMfKAnnwGtLnN9I+/nZ0HHm+PmtypzOiC9kw9Ne3cf+TBG4HAy2JKB84i1D6MSM64pRm6uJ9sn0a7XoiZ+Hmmbm/kfYJSmz9CTBMDFv8+ZXfQORPjNNZNeAVMe65fxoHV5mYVxW5oeocah6QsJjZve4xh6RA+ec96INfh0TkpN4U7O/Q+jp9MIqPRsggP+1P9T0QgDOT19cXQXf90+6K1JNbhJrzsfTy/CLv
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When task_numa_migrate() finds no room on the preferred node of a task,
it tries the other nodes in turn and may pick one on another package.
For a task whose memory follows it that only delays the convergence.

Memory that cannot migrate stays behind, though, and every access from
the other package then crosses the link between the packages.

Skip candidate nodes outside the lowest NUMA domain around the preferred
node for tasks whose memory was found to be stuck, and do not swap such
a task out of that domain to make room for another one.
task_numa_migrate() already takes its imbalance settings from that
domain, sd_numa; with the distances firmware reports for multi-die
packages it spans the package of the memory. Nodes inside it are still
used to spread such tasks, so they do not all crowd onto the node of
their memory.

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
 kernel/sched/fair.c | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index ea483c8dabcf9..7fc5845324f4f 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -3197,6 +3197,26 @@ static bool load_too_imbalanced(long src_load, long dst_load,
  * into account that it might be best if task running on the dst_cpu should
  * be exchanged with the source task
  */
+/*
+ * Return true if @nid lies inside the lowest NUMA domain around @pref_nid, the
+ * one task_numa_migrate() balances in. It covers the nodes at the first remote
+ * distance of sched_domains_numa_distance[], which is the package when the
+ * SLIT puts the nodes of a package at that distance.
+ */
+static bool numa_node_nearby(int pref_nid, int nid)
+{
+	int cpu = cpumask_first(cpumask_of_node(pref_nid));
+	struct sched_domain *sd;
+
+	if (cpu >= nr_cpu_ids)
+		return true;
+
+	guard(rcu)();
+	sd = rcu_dereference_all(per_cpu(sd_numa, cpu));
+	return !sd || cpumask_intersects(sched_domain_span(sd),
+					 cpumask_of_node(nid));
+}
+
 static bool task_numa_compare(struct task_numa_env *env,
 			      long taskimp, long groupimp, bool maymove)
 {
@@ -3239,6 +3259,11 @@ static bool task_numa_compare(struct task_numa_env *env,
 	if (!cpumask_test_cpu(env->src_cpu, cur->cpus_ptr))
 		goto unlock;
 
+	/* Nor if the swap would take it away from memory that cannot follow */
+	if (cur->numa_mem_stuck && cur->numa_preferred_nid != NUMA_NO_NODE &&
+	    !numa_node_nearby(cur->numa_preferred_nid, env->src_nid))
+		goto unlock;
+
 	/*
 	 * Skip this swap candidate if it is not moving to its preferred
 	 * node and the best task is.
@@ -3514,6 +3539,11 @@ static int task_numa_migrate(struct task_struct *p)
 			if (nid == env.src_nid || nid == p->numa_preferred_nid)
 				continue;
 
+			/* Keep a task whose memory cannot move near that memory */
+			if (p->numa_mem_stuck &&
+			    !numa_node_nearby(p->numa_preferred_nid, nid))
+				continue;
+
 			dist = node_distance(env.src_nid, env.dst_nid);
 			if (sched_numa_topology_type == NUMA_BACKPLANE &&
 						dist != env.dist) {

-- 
2.43.0


