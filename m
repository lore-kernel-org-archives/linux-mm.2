Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ACE35606A6A7
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 11:41:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WfyBaHI5
Received: by kanga.kvack.org (Postfix)
	id E4A2D6B05BA; Mon,  7 Dec 2026 06:40:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DAC9F6B05BB; Mon,  7 Dec 2026 06:40:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CE9286B05BC; Mon,  7 Dec 2026 06:40:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 9DDAF6B05BA
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 06:40:57 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id C86FC1208F6
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 11:40:51 +0000 (UTC)
X-FDA: 85516995102.17.71FF8B2
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id 212F320007
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 11:40:49 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WfyBaHI5;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796643650;
	b=QKNLryrw0GCS3ovdouxL/I2If9TW3lQoT9aiWTdGyRZcT/kfCOunP4BYAP+w+/4jjugA8y
	Qo0572ECaN31P/y5jUg/PzrTcq1LQGjk9Ccs7fExGvVWCtPYfslLKkddmDJbqC5hGkoZpW
	ZC/UCuFQtawttVF2jOjGwy3f+eaWaIE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796643650;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ARak9Z1R45pwlgF3GYSlRQEY4uJ4f4k59dHqOQG9DaI=;
	b=xm8LigGATvyXvAALfRMsVfS351VxaREUwUxLCYjaj65KNLJnmD1Dya28xedVm7h4N/fN49
	v9jru3cLJGUjpOj553IXYLI3rLNmzZn1BBxVhNWfHHefnlL55q3tDoMrSmGP9bruo6DTwk
	H98g/SKJRX/YMUOyUjZMsUcbkmgmE9U=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WfyBaHI5;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7440643A69;
	Mon,  7 Dec 2026 11:40:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FE401F00936;
	Mon,  7 Dec 2026 11:40:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796643649;
	bh=ARak9Z1R45pwlgF3GYSlRQEY4uJ4f4k59dHqOQG9DaI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WfyBaHI5kOczOabYxKSNbUOfrhlUhgpyu8UZJjLn26NLPLKMk/3JH9vOiL7j2sPRt
	 Us3RtrBc6NqXgwSYBnIvmzMYI6p6ba5A3FILTKQfEhfBl2jLbspM1DDJ9UE4SyfTal
	 nuu+v/Wk7lL6LeZXdDJyXm78SOA9KCwQ1dJhggSzaT3N2emTftk/spYRZkG6/WNt5a
	 IhqVllifpUu6RSgxGIcSLFZNoQyYXYZLTjGDOH1JGjQ7Jj7BL6KTq5nBX0oDAsaqnq
	 8cGy3aXR7GHr2+qgO45Vy2qwk9qZYOGyVZsaDKElc6I/iW+6Z9NP/lFDH/mNNyQbVv
	 lIswdXAvVCkMw==
Message-ID: <sashiko-outbox-253927@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 7/8] sched/fair: Avoid pulling tasks away from memory
 that cannot follow them
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qiliang Yuan" <qiliang.yuan@linux.dev>, "Peter Zijlstra" <peterz@infradead.org>, "Ingo
 Molnar" <mingo@redhat.com>, "Juri Lelli" <juri.lelli@redhat.com>, "Vincent
 Guittot" <vincent.guittot@linaro.org>, "Mel Gorman" <mgorman@suse.de>, "K
 Prateek Nayak" <kprateek.nayak@amd.com>, "David Hildenbrand" <david@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: "Dietmar Eggemann" <dietmar.eggemann@arm.com>, "Steven Rostedt" <rostedt@goodmis.org>, "Ben
 Segall" <bsegall@google.com>, "Valentin Schneider" <vschneid@redhat.com>, "Zi
 Yan" <ziy@nvidia.com>, "Gregory Price" <gourry@gourry.net>, "Ying Huang" <ying.huang@linux.alibaba.com>, "Kefeng
 Wang" <wangkefeng.wang@huawei.com>, linux-mm@kvack.org
In-Reply-To: <20261206-feat-numab-series-v1-7-2af21ad24718@linux.dev>
References: <20261206-feat-numab-series-v1-0-2af21ad24718@linux.dev>
 <20261206-feat-numab-series-v1-7-2af21ad24718@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 11:40:48 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 212F320007
X-Rspam-User:
X-Stat-Signature: 3da5pnzypj45w18ebdikbtxtwgckihi7
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796643649-388684
X-HE-Meta: U2FsdGVkX19fbIogCp/+Ly1uirq38dyMqFbFSsOORAsmGzsT5GkrMs04F5hx2LuskIeOequlIAH8G24BP4UYpp4bzwXafPYifcY3YFhJ8sm1mCz84+zxmcFhFKnN6ZenWE/VOK5FDYX7HZhQORspDOuFfDAqrSK+t5Eb3IoPKf1ZOjv4WhmWLakrHfcKXEbodRM/k5Srf9c9emgJeW/k0LAJDU/bzdudz/iKcp4bD+wrP5cMMiSnWx8Nq8zGl6clk1S97xsDek5yYdyLomzEJLxbytMXLtjUslF5r9lf6jO21uPwKh5fCBHezihPvCevuC/w14Lkd8o3hQ8n8VofEk1syxfjCIHKVfK50ynC43rj0paJSw8iJ5S8FIZ0vT8DmAYaaNQQJr2LIts28sdaz2Nv5zdm27mabWUq73pP/7F8tSDDgkDQgMbot6l/tFcAELUGBlnb7GyKWTEkl9kFd40k9fNBgRBny+FTjLmCtODTbf9zwL5dmm8OP9tmusG1Zh5XaYnpPZMF3hidJluzrHEsF0us67ClpdhY8APSNlm3+pJaSSvTV8XIQ+KGHfZolMqjDoNwHUuXiphOKL6rTkI+zGb/2G+t+hWNqEKd35GNRclS8AdwJcYvAWKd4OMOX3/JP6EsvhoS1waxcGlc12yrFYH6aub/edqyJKphxNZBM1LXVIAO6BtUNJwLGqTRemTasfuIqAxUOE1NNfj4cky4AmlQGCTMxAjpzXYyK2lQ/h+7UOXEtSbq2Bg02YrbkTb7+CrLAGpl50oigyOP6Htd6j7/kJjsjNflWfto1g3q8npFzRdw9sUAUJdBlLzvdJlJsjZsoTnS8rypmaACUbKqw15QrZqbxxTsoW1VSJznHmbTFd5c1m4Helfwge04/Rf51caaustsBmP/Y7W4+zrHFxzGMB/+Y9Z4Ez06iZ6AdzT49kK0VHjMD0veCJoWoFUN7h3FACv1Ra+iEuD
 Twbpki0y
 QFFMQ8n28ONhk/iKsWX4dGLil9chAf2GocSv09ixGmKUU2DGtaPfRocMnqp4GH9ykS10E9hSZCQKJg2LSI/1iV37nkMP8H81XYLfjBAsL0YySe426bNEi8iGVv/km+3TZBOKMxsL8jQBG3N+aEDJt4jz8vzfHyUIisKlv1S1LMOaUWC8TylApBzZh7F2+jOdq5B9SzzjmUqRJ/JSUaQg1/G5npCYX1uPi+labAHA4i8iwJTUpGT8SegMhg1TN5gSAhyrXjyc4/rSvMeQRXxKqKKrWkBY6/98OIcU+4tvMd+wTiyTKcD0KfP4U0i9BGREPxDj+0rohAIiNun5+XEcbebThryGPcWzMe/1aM0XARE2BHLQTS2VceUIUkbqR2OH20iO5+trY5NFanw7B6w1M2gYLo4xlwrrWbAmYHIjqL6LCLgOBktjOfzmvumLUTgrUD+/r+fSTMLY7f6eMDh93hIvDniIUpgmWusD9u4JoJQptKGQSeBL/tAKZ4gWgwajud2ftj+9trdRdJNeI3y6smwEQu5BNZR9MBA6H8yX1E0zJ2EsiU+w7+OOPpDsVE2hR3vDCwJ8a5EIwBh754KwmqiUNKk12a+BbtHYI20DjQ4DLNOzsrQCrYIVEFj4ydDvVSMG2wNvit9MtagK1hcWukVOlq7EpYbORe2rgEt3AL7kj+UogzSdyjDD6r9ZHZ+m/Ob22WnQ4h0NHXrcMEqRLByG8onlJS72SP5VFOS4f9tWatq+2wgZXKUlJNtRx2FUbE5NpRJURvPFI8iU5CdpiX+R5/eykPmop/F8z
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [Medium] sched/fair: numa_nearby_cpu_idle() checks src_cpu sd_numa
  instead of pref
- [Medium] sched/fair: can_migrate_task() breaks LBF_ALL_PINNED on
  stuck-memory refusal
- [Medium] sched/fair: migrate_strands_memory() ignores non-CFS runnable
  task contention
- [Medium] sched/fair: numa_nearby_cpu_idle() counts non-preferred or
  inactive CPUs
- [Medium] sched/fair: numa_node_nearby() breaks when first CPU of
  pref_nid is isolated
- [Medium] sched/fair: stale numa_mem_stuck persists across execve() and
  CLONE_VM
- [Medium] sched/fair: O(nr_cpus) remote rq scan per task under busiest
  rq lock
- [Low] sched/fair: sched_balance_rq() checks mutated env.dst_cpu
  instead of this_cpu
- [Low] sched/fair: unmarked data race on p->numa_mem_stuck in
  sched_balance_rq()
--

commit 170499575ecf0462ec2e73ab37fdd65554e28380
Author: Qiliang Yuan <qiliang.yuan@linux.dev>

sched/fair: Avoid pulling tasks away from memory that cannot follow them

This commit adds migrate_strands_memory() to refuse regular and active
load balancing that would pull a task with stuck memory out of its
preferred NUMA neighbourhood unless its CPU is contended and no nearby
CPU is idle.

> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index 7fc5845324f4f..515775a8db6ee 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -10823,7 +10823,53 @@ static long migrate_degrades_locality(struct tas=
k_struct *p, struct lb_env *env)
>  	return src_weight - dst_weight;
>  }
> =20
> +/* Return true if @p could run on an idle CPU in the lowest NUMA domain =
of @cpu */
> +static bool numa_nearby_cpu_idle(struct task_struct *p, int cpu)
> +{
> +	struct sched_domain *sd;
> +	int i;
> +
> +	sd =3D rcu_dereference_all(per_cpu(sd_numa, cpu));
> +	if (!sd)
> +		return false;
> +
> +	for_each_cpu_and(i, sched_domain_span(sd), p->cpus_ptr) {
> +		if (idle_cpu(i))
> +			return true;
> +	}
> +	return false;
> +}

[Severity: Medium]
Should this check cpu_preferred(i) before treating an idle CPU as able to
take the task?

Under CONFIG_PREFERRED_CPU, parked non-preferred CPUs remain online in
sched_domain_span(sd) with idle_cpu(i) true, even though sched_balance_rq()
and sched_balance_newidle() exclude them via cpu_preferred_mask.

Outgoing hotplug CPUs are similarly cleared in sched_cpu_deactivate()
before domains are rebuilt.  Any such idle CPU in sd_numa blocks contended
stuck-memory tasks from spilling over to idle preferred CPUs elsewhere.

[Severity: Medium]
Is it safe for lock hold time to scan every CPU in sd_numa and call
idle_cpu(i) while holding env->src_rq->__lock with IRQs disabled?

migrate_strands_memory() runs per task in detach_tasks() and in the
unbounded detach_one_task() walk under busiest->__lock.  When all CPUs in
sd_numa are busy, every stuck task repeats the full O(nr_cpus) loop of
remote struct rq reads, stalling ticks and wakeups on busiest.

Caching the nearby idle check per balance pass (or computing it locklessly
before taking busiest->__lock) would avoid repeating the scan per task.

[ ... ]

> +static bool migrate_strands_memory(struct task_struct *p, struct lb_env =
*env)
> +{
> +	int pref =3D p->numa_preferred_nid;
> +
> +	if (!static_branch_likely(&sched_numa_balancing) ||
> +	    !(env->sd->flags & SD_NUMA) || !p->numa_mem_stuck ||
> +	    pref =3D=3D NUMA_NO_NODE)
> +		return false;

[Severity: Medium]
Can a stale p->numa_mem_stuck persist across execve() and CLONE_VM?

The stuck-memory fields (numa_mem_stuck, numa_faults_stuck, numa_stuck_avg,
and numa_total_avg) are only initialized in task_numa_fault() when
p->numa_faults is NULL.  On execve(), task_numa_free(current, false) keeps
p->numa_faults allocated, and init_numa_balancing() leaves them copied.

A newly exec'd program (or a CLONE_VM child calling execve()) can therefore
inherit numa_mem_stuck =3D=3D true from the old address space and be refused
cross-package load balancing.

[Severity: Low]
Is this plain read of p->numa_mem_stuck a data race when called on
busiest->curr from sched_balance_rq()?

CPU0 (load balance)               CPU1 (busiest->curr)
sched_balance_rq()
  raw_spin_rq_lock_irqsave(busiest)
  migrate_strands_memory(curr, ...)
    !p->numa_mem_stuck            task_numa_work()
      <-- data race                 update_task_scan_period()
                                      p->numa_mem_stuck =3D ...;

Holding busiest->__lock does not serialize against current writing
p->numa_mem_stuck in update_task_scan_period() or task_numa_fault(),
triggering KCSAN warnings.  Pairing READ_ONCE() here (and in
task_numa_compare()) with WRITE_ONCE() at the writers would mark the race.

> +
> +	if (!numa_node_nearby(pref, cpu_to_node(env->src_cpu)) ||
> +	    numa_node_nearby(pref, cpu_to_node(env->dst_cpu)))
> +		return false;

[Severity: Medium]
Does numa_node_nearby() break when the lowest-numbered online CPU of
pref_nid is isolated?

numa_node_nearby() only checks per_cpu(sd_numa, cpu) for
cpumask_first(cpumask_of_node(pref_nid)) and returns true when !sd.  If
that CPU is isolated via isolcpus=3Ddomain or a cpuset with
sched_load_balance=3D0, detach_destroy_domains() sets its sd_numa to NULL.

Sibling CPUs on pref_nid still participate in NUMA balancing, but
numa_node_nearby(pref, dst_nid) returns true for every destination node
and disables migrate_strands_memory() for all tasks preferring pref_nid.

> +
> +	return env->src_rq->cfs.h_nr_runnable <=3D 1 ||
> +	       numa_nearby_cpu_idle(p, env->src_cpu);
> +}

[Severity: Medium]
Does checking env->src_rq->cfs.h_nr_runnable <=3D 1 miss contention from
runnable RT, DL, or sched_ext tasks on src_rq?

When a single stuck-memory CFS task shares src_cpu with a CPU-bound RT or
DL task, cfs.h_nr_runnable is 1 while src_rq->nr_running >=3D 2.  This trea=
ts
src_cpu as uncontended and blocks detach_tasks() and need_active_balance()
from migrating the CFS task even when its preferred NUMA domain is busy.

Checking total runnable tasks across classes (as in wake_affine_idle(),
accounting for the stopper under LBF_ACTIVE_LB) would detect non-CFS
contention.

[Severity: Medium]
Should numa_nearby_cpu_idle() scan the sd_numa domain of pref instead of
env->src_cpu?

migrate_strands_memory() defines the memory neighbourhood using
numa_node_nearby(pref, ...), which anchors sd_numa at pref, whereas
numa_nearby_cpu_idle(p, env->src_cpu) scans per_cpu(sd_numa, env->src_cpu).

On overlapping NUMA topologies (such as a 4-node ring where node 0's
sd_numa is {0, 1, 3} and node 1's is {0, 1, 2}), a contended task with
pref =3D 0 on node 1 sees an idle dst_cpu on node 2 inside node 1's sd_numa
and refuses spillover, while missing an idle CPU on node 3.

[ ... ]

> @@ -11298,6 +11344,9 @@ int can_migrate_task(struct task_struct *p, struc=
t lb_env *env)
>  	 * 3) task is cache cold, or
>  	 * 4) too many balance attempts have failed.
>  	 */
> +	if (migrate_strands_memory(p, env))
> +		return 0;
> +
>  	if (env->flags & LBF_ACTIVE_LB)
>  		return !migrate_llc_task_wrong_dst(p, env);

[Severity: Medium]
Does returning 0 here after clearing LBF_ALL_PINNED break the retry loop
and let sd->nr_balance_failed grow unboundedly?

can_migrate_task() clears LBF_ALL_PINNED above this check, and unlike
LBF_LLC_PINNED, migrate_strands_memory() sets no flag to suppress
sd->nr_balance_failed++.  When every candidate task on busiest is refused
here, sched_balance_rq() skips the LBF_ALL_PINNED retry loop.

As a result, it fails to try other busy CPUs in the same group, lets
sd->nr_balance_failed grow without resetting on out_one_pinned, and
disables cache-hot and locality dampening for unrelated non-stuck tasks on
that SD_NUMA domain while repeatedly waking active balance checks.

[ ... ]

> @@ -14033,6 +14082,10 @@ static int sched_balance_rq(int this_cpu, struct=
 rq *this_rq,
>  		if (!cpumask_test_cpu(this_cpu, busiest->curr->cpus_ptr))
>  			goto out_one_pinned;
> =20
> +		/* Nor if can_migrate_task() would refuse to strand its memory */
> +		if (migrate_strands_memory(busiest->curr, &env))
> +			goto out_one_pinned;
> +
>  		/* Record that we found at least one task that could run on this_cpu */
>  		env.flags &=3D ~LBF_ALL_PINNED;

[Severity: Low]
Can env.dst_cpu differ from this_cpu here after an LBF_DST_PINNED retry?

The LBF_DST_PINNED path in sched_balance_rq() overwrites env.dst_cpu with
env.new_dst_cpu without restoring it, whereas active balance always targets
this_cpu.  When the two CPUs disagree on numa_node_nearby(pref, ...), this
either suppresses a valid active balance or wastes a stopper wakeup.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-feat-numab=
-series-v1-0-2af21ad24718@linux.dev?part=3D7

