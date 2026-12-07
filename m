Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 03D72606A334
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 11:41:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gnyKdldC
Received: by kanga.kvack.org (Postfix)
	id 34D016B05B7; Mon,  7 Dec 2026 06:40:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 325F46B05B8; Mon,  7 Dec 2026 06:40:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 261C76B05B9; Mon,  7 Dec 2026 06:40:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id F3C996B05B7
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 06:40:50 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 8452B8032C
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 11:40:50 +0000 (UTC)
X-FDA: 85516995060.13.13AEE9C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id D36A210000B
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 11:40:48 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gnyKdldC;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796643649;
	b=DVnh+IwuufQb+STZsWMOJsK/9Ugq4rP0Eb9yCpPuEeceRMfZnnqdbRJI8DAzzh5V3g5y1n
	hJydNwklv0oSmF2m3yM6zwBpWBDod/FdLVwAbUVGKEI1X/rFlo+AnblxtM2NyZFy759luN
	GARQXLUG2fTU0ReTXafrhQ5zGrXOJVs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796643649;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1qfD97GqZPePnOOhzzW+MVaxkQS3I4hQOzBxi+TMIh4=;
	b=u4F0e1qecDLi/epqIbQ4F5V+AGITu7C5MSwkZsBN7cnPLHQwDqFz/oWPXv+ogx+BDyz8jn
	DS5d6+VASzoRKzdC6R5h/PTnV07qGwqkb79LYBHOYNGMptYPs1F//5MNKu+gsOyx/qE4fm
	yqCWlQiPMXbTjHTO7np833/L4foT/Iw=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gnyKdldC;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 32BA7452C0;
	Mon,  7 Dec 2026 11:40:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62FC31F00A11;
	Mon,  7 Dec 2026 11:40:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796643648;
	bh=1qfD97GqZPePnOOhzzW+MVaxkQS3I4hQOzBxi+TMIh4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gnyKdldCVXzTXKzuigMqLvvEQ+/nMeYHmstsKu3kBIgDldg3ymH9UIKiGXTatslxZ
	 gfMDDlS9Fj2XQL7cJl6+hmwDDcL/2Jv/Pl9rod1+m4GblfFsYxDKo5Q5rEAYWTTclW
	 sPpxmlm9ewQAAL5xQ8vApUGeGCWZrTENrixdXpXzDJH0INeAT+P0BUKt1FFWMtZboO
	 +m1GEEkrqSh9R8gpCxiLsnIvbeb70MZMd70JwOSeGHITztdgCiJZW5TYK/jP7WyWf+
	 8wkOuNif1cI4dbAbPSU/aFePwenXbndC3wTTbBOOo7AGuq7Mu8Ge6rD3ktPkeltyAH
	 V9Zou8kEY6j0Q==
Message-ID: <sashiko-outbox-253926@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/8] sched/numa: Keep tasks near memory that cannot
 follow them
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
In-Reply-To: <20261206-feat-numab-series-v1-6-2af21ad24718@linux.dev>
References: <20261206-feat-numab-series-v1-0-2af21ad24718@linux.dev>
 <20261206-feat-numab-series-v1-6-2af21ad24718@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 11:40:47 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: xqdb7b5y3rxi5zympa53ik3c7ffsceek
X-Rspamd-Queue-Id: D36A210000B
X-HE-Tag: 1796643648-42325
X-HE-Meta: U2FsdGVkX1/bkJR4JxeAkTa9zi/PynLlGQGVvQ7eQTrxdrzssl5cnjwgDvJKP/tuUKV/KVyBiw8geLqEPeboNfEXtDGq1oIwdYgVCLPvjcc3b0rlBPL74YyLXwYmTOpVKuBTclmsxcMShhFSzJLSuFk4lbVmyo7j2xHUyPHmjaTA/jlkducgwDyFr2cQ1hlM5n/qnw8GE/U5cM/grGe+irkz4nsRPJtdVwyJarFxyB7GmSeNci2faCBmMmwfW6EAlpmMXDc6ttElgQFLZQ9ELKFIyRQhj9Cen3mIWb6p373S5ihy5cC2v2AfNGqWBg61Kc5oUgGdwYSt6S4lflT3107+PgvNo+x3g8jT+ZHQWJPla/buOzROf9R0LY2eLG8bQ57UKjJtuG8W9zXy7FANta5mVtaqX7VKWE/VALD+XK6zRHTCbp5R+skq+s4Q58We0vvg+WD0kfsFV2lyfc+N8WImeWyWnXS9hjPXfJeE9LNfi0wwO5XLNG5nhwQgUpj8F5TykC/FySJa8HwdLUGWS1HFM+6kpE3AjsQpL4uCWzBNhkCt2P/foJ+4b9NahzSGXerw9TL6hrQQ63kKAAFIc0qER1IhHSkdTBMTMYKgHkAuNr2xgoaq6+rgLBzVJiarl8TfEQzFoxad2ZNnR//4P6yoNrRPnn8QCifWCHg00H8jfzWzkwhEtBJkmwZsr863AlBE5Zi8KLPUZbIOcwOKDfLgCk9q7f6KVxbhIZqzHMnf9QcFTwlLgobKgu4bZolzZtmDynAaXgifw5FqEW7oHnU4rXhmJcDf5UWuNwOTp2Y4mNfiLT7wvRRoIzu61Fp5L1Dhr3ntYP2z9g/gvrB4HjAR8bCtWk2Fxmdr5UHfRAfWgN/q4eVcXxOLLmMXjvQ/8rpu33TMJ1PPjeCPvs/ZP/owwd7NDHnkwK7cERTMlyhPHx3FL6sM6+0xVOTjrTY55OXodEt2QQIS/29+7RT
 WH2f041E
 YovumrEKOw4qw1sdgBZKVlC3cNj38nGzLEGbVD8eG5dg7o84vCe2q7bmr7Y8ABrEL0xiBofW/iwtUXD9nIYfmuPuqElCu7dBoGULt9/XmV7Nxc1IegpiIjlmab8Ke4RXMwj0nXczkKzBaZiNwL/ve/YBegA02cU/5unl+eX7LB2bJP+wX2OD0LcsQrDm+r9nGyNh3VyicylDF19MxAdhcsNogHwpHuuZDe2DNTvUFqs5KOT6tw2Yic/J64no8UneBEg2Rxq79vcfiJFySnqz0OrWTMALpeAZ0OspzilCmX1g4eOyHenGatppWgMGjYAMNPZPe6G/lukVINbEhfWLLJLoD9L3Z4yUUF4oaJkKNXbzKt3ETkJVMWgelwR5eXDqm3rgXUvkw41B1v0+Ode2DhDsYC6Z1+HvItF3gI9a5tl/yWznZt4p4SZKyiheryIwcBHrSNsrCghhc1CoKfn17bl3KZXjhojKBLQzLMvUZ/piUWpoKigRL5iy2E7/jhajFpj2zeUK75bCkS9QBtK73vypyCdBXMjFAKVNyY4IW33s3UiI7tJ68zQGkfbLdmgZjPV7AsKevmiAcWWd2OfHzm/ZMkGflKEVO4jDsS3ElzzVFTQHVxC1v5f88zg32sYSHQiH06TKrm31cpEuVRokCKC189lpsFYx4/mcbSmf2GDynfPwHUYFL6pVr02acEPNIMqHuDOz8/cAwzhhWhcZzVVX99Z8U6CpX8JE+HnH7WZHgOpACL4twDP9ZE9ocFAvCg0Oi4433EOwCPqFKbQ6e1DPEIA6FEzSHxFxe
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
- [Medium] sched/numa: numa_node_nearby() fails on 2-level NUMA and
  multi-hop packages
- [Medium] sched/numa: numa_node_nearby() breaks when first node CPU is
  isolated
- [Medium] sched/numa: task_numa_compare() blocks swaps of
  already-remote stuck tasks
- [Medium] sched/numa: task_numa_compare() skips maymove when cur has
  stuck memory
- [Medium] sched/numa: task_numa_migrate() blocks multi-package
  numa_group placement
- [Medium] sched/numa: task_numa_migrate() pins stuck numa_group task to
  wrong package
- [Medium] sched/numa: stale numa_mem_stuck state persists across
  execve()
- [Medium] sched/numa: unlocked plain reads of cur numa fields in
  task_numa_compare()
- [Low] sched/numa: numa_node_nearby() detaches task_numa_compare()
  comment
--

commit d54c0150715b8694b52ba2b1cc0debcff4238101
Author: Qiliang Yuan <qiliang.yuan@linux.dev>

sched/numa: Keep tasks near memory that cannot follow them

This patch adds numa_node_nearby() based on per_cpu(sd_numa, cpu) and uses
it in task_numa_compare() and task_numa_migrate() to avoid swapping or
migrating tasks with numa_mem_stuck set outside the lowest NUMA domain
around their preferred node.

> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index ea483c8dabcf9..7fc5845324f4f 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -3197,6 +3197,26 @@ static bool load_too_imbalanced(long src_load, lon=
g dst_load,
>   * into account that it might be best if task running on the dst_cpu sho=
uld
>   * be exchanged with the source task
>   */
> +/*
> + * Return true if @nid lies inside the lowest NUMA domain around @pref_n=
id, the
> + * one task_numa_migrate() balances in. It covers the nodes at the first=
 remote
> + * distance of sched_domains_numa_distance[], which is the package when =
the
> + * SLIT puts the nodes of a package at that distance.
> + */
> +static bool numa_node_nearby(int pref_nid, int nid)
> +{
> +	int cpu =3D cpumask_first(cpumask_of_node(pref_nid));
> +	struct sched_domain *sd;
> +
> +	if (cpu >=3D nr_cpu_ids)
> +		return true;
> +
> +	guard(rcu)();
> +	sd =3D rcu_dereference_all(per_cpu(sd_numa, cpu));
> +	return !sd || cpumask_intersects(sched_domain_span(sd),
> +					 cpumask_of_node(nid));
> +}
> +
>  static bool task_numa_compare(struct task_numa_env *env,
>  			      long taskimp, long groupimp, bool maymove)
>  {

[Severity: Medium]
Does querying per_cpu(sd_numa, cpu) work as a package boundary on 2-level
NUMA systems or multi-hop packages?

In sched_init_numa(), the lowest SD_NUMA level spans all nodes at the first
remote distance.  On standard 2-socket or 4-socket servers with one node per
package, that distance is cross-package, so sd_numa spans the entire machine
and numa_node_nearby() always returns true.

Conversely, on multi-die packages with more than one intra-package SLIT
distance (such as SNC-3 with distances 10, 15, 17, 24), sd_numa around
node 0 covers only distance 15 and excludes same-package nodes at distance
17, blocking intra-package spreading and swaps.

[Severity: Medium]
Can picking only the first CPU of pref_nid break numa_node_nearby() when
that CPU is isolated or in a cpuset partition?

cpumask_of_node(pref_nid) includes domain-isolated and partitioned CPUs
whose per_cpu(sd_numa, cpu) is NULL or reflects an unrelated cpuset.  When
sd is NULL, numa_node_nearby() returns true for every node and silently
disables the locality guard for all tasks with stuck memory on pref_nid.

If that first CPU instead belongs to a cpuset spanning a remote package,
sched_domain_span(sd) accepts remote nodes and rejects same-package
siblings.  Using sched_numa_hop_mask() would avoid depending on a single
CPU's sched_domain hierarchy.

[Severity: Low]
Inserting numa_node_nearby() here detaches the preceding header comment
from task_numa_compare().  Moving numa_node_nearby() above that comment
keeps both comments with their functions.

[ ... ]

> @@ -3239,6 +3259,11 @@ static bool task_numa_compare(struct task_numa_env=
 *env,
>  	if (!cpumask_test_cpu(env->src_cpu, cur->cpus_ptr))
>  		goto unlock;
> =20
> +	/* Nor if the swap would take it away from memory that cannot follow */
> +	if (cur->numa_mem_stuck && cur->numa_preferred_nid !=3D NUMA_NO_NODE &&
> +	    !numa_node_nearby(cur->numa_preferred_nid, env->src_nid))
> +		goto unlock;

[Severity: Medium]
Are the unlocked plain reads of cur->numa_mem_stuck and
cur->numa_preferred_nid safe against concurrent updates?

task_numa_compare() inspects cur (dst_rq->curr) under rcu_read_lock()
without holding task_rq_lock(cur), while cur can concurrently update both
fields without WRITE_ONCE():

CPU0                              CPU1
task_numa_compare()               task_numa_placement()
  /* hoisted load */
  pref =3D cur->numa_preferred_nid  /* reads NUMA_NO_NODE (-1) */
                                    sched_setnuma(cur, max_nid)
                                      cur->numa_preferred_nid =3D max_nid
                                    update_task_scan_period()
                                      cur->numa_mem_stuck =3D true
  if (cur->numa_mem_stuck &&
      cur->numa_preferred_nid !=3D NUMA_NO_NODE)
    numa_node_nearby(pref, ...)   <-- out-of-bounds read

This causes KCSAN data races on every concurrent execution, and under C and
LKMM rules the double plain read of cur->numa_preferred_nid permits the
compiler to pass NUMA_NO_NODE (-1) to cpumask_of_node(), indexing
node_to_cpumask_map[-1] out of bounds on x86.

Reading cur->numa_preferred_nid once into a local variable with READ_ONCE()
(and using READ_ONCE()/WRITE_ONCE() for both fields across sched_setnuma(),
update_task_scan_period(), and task_numa_fault()) would close the race.

[Severity: Medium]
Should this check also verify that cur is currently near its preferred node
before rejecting the swap?

As written, a stuck task already running on a remote package (env->dst_nid)
cannot swap with env->p on another node of that remote package
(env->src_nid), even though the swap does not move cur farther from its
memory.  On multi-hop topologies it can even block swaps moving cur closer.

[Severity: Medium]
Does jumping directly to unlock here unintentionally skip the maymove
one-way migration path?

When task_numa_find_cpu() sets maymove, task_numa_compare() later evaluates
a non-swapping move (setting cur =3D NULL so migrate_task_to() leaves cur
untouched).  If every CPU on env->dst_nid runs a stuck-memory task, this
early goto unlock blocks one-way moves onto env->dst_nid as well.

[ ... ]

> @@ -3514,6 +3539,11 @@ static int task_numa_migrate(struct task_struct *p)
>  			if (nid =3D=3D env.src_nid || nid =3D=3D p->numa_preferred_nid)
>  				continue;
> =20
> +			/* Keep a task whose memory cannot move near that memory */
> +			if (p->numa_mem_stuck &&
> +			    !numa_node_nearby(p->numa_preferred_nid, nid))
> +				continue;

[Severity: Medium]
Does skipping nodes outside p->numa_preferred_nid's domain break placement
for multi-package numa_group workloads?

For a numa_group, task_numa_placement() sets p->numa_preferred_nid to the
group's single highest-fault node and relies on this loop (when
ng->active_nodes > 1) to place threads on other active nodes.  Skipping
remote packages blocks threads whose own stuck memory is on another package.

[Severity: Medium]
Can this interact badly with the numa_group preferred-node reassignment at
the end of task_numa_migrate()?

When a stuck numa_group task runs on a remote package (env.src_nid) and
finds no room on its preferred package, env.best_cpu stays -1 and
sched_setnuma(p, env.src_nid) overwrites p->numa_preferred_nid to the
remote package, causing task_numa_compare() to block swaps back to its memo=
ry.

[Severity: Medium]
Does stale numa_mem_stuck state persist across execve() now that
task_numa_compare() and task_numa_migrate() act on it?

On execve(), bprm_execve() calls task_numa_free(current, false), which
zeroes p->numa_faults[] in place while leaving p->numa_faults non-NULL.  It
does not clear numa_mem_stuck, numa_stuck_avg, numa_total_avg, or
numa_faults_stuck.

Because task_numa_fault() only initializes those fields when !p->numa_fault=
s,
a newly exec'd program with normal movable memory inherits
numa_mem_stuck =3D=3D true and stays constrained to the old image's NUMA
neighborhood until the old averages decay.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-feat-numab=
-series-v1-0-2af21ad24718@linux.dev?part=3D6

