Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E1A15606A339
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 17:09:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JYBXS0RJ
Received: by kanga.kvack.org (Postfix)
	id 1FAC86B05BC; Fri, 18 Dec 2026 12:09:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 184A46B05BD; Fri, 18 Dec 2026 12:09:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 04B366B05BE; Fri, 18 Dec 2026 12:09:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id C1D786B05BC
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 12:09:08 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 34F52120869
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 17:09:08 +0000 (UTC)
X-FDA: 85557739176.28.5E9F0DD
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id 7AFD5A000C
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 17:09:06 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JYBXS0RJ;
	spf=pass (imf15.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797613746;
	b=JWNNNdNt0WN/eAwhTynal7zz5WvL3ISbo0+Ad0EzHJn2LdY8JEYmzdcPW3CXvK69GTXcOR
	lwkUcVsdNky8eL7J8ixnYnIxCWP+AJYF6x8ZBTM+kzTIAjpgzgV0rbh1JFePPHny/7cxQe
	NSWUkuk76vBYTPQ9LqORV99HiJjvJwg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797613746;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VdC+0e8TfjP8arf1XRQZ+Xj0IYuMInfL1T1vMDVnht4=;
	b=BjAP7h/TWyN4NIVxvDuK5gW7Jik6zJ0UzpVQU5sRXf/veYPYKIHL0ZtUAcJOY9yMu3ZnCa
	rMbue+cX+hNXRW37jR6wT0obRCvjSwJplJeYKOWdeBSBbQsyuunXZG1RA+jJK4dApoAp+4
	djq3Q7tYybhwESVlX9YUz0jSduyG08E=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JYBXS0RJ;
	spf=pass (imf15.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B556C45D8B;
	Fri, 18 Dec 2026 17:09:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D777D1F000DB;
	Fri, 18 Dec 2026 17:09:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797613745;
	bh=VdC+0e8TfjP8arf1XRQZ+Xj0IYuMInfL1T1vMDVnht4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JYBXS0RJTIyr3dU5Vt3TIqx/lIPp9eGd3M0U5lKX8+cL7zpeYYTQhW/IEjccz+8Wb
	 3d22jtx5yROSgg1of6iF7qtVp/CPKrh5dulendbHUKvJc/iVSMQfGA2wwGzZuKR/WL
	 bXeSStR8ELX2DCczyUkoGDyvYf/dBLiXf6GPVk6GGw9v7wAM7SXv5r8+MdAKELYZx4
	 /SLwpdchjVHmAl7LTqcv7vS4KI9DkQpQeiOmtAAuAjfNWqFIXwkfvP8JMUBt4dAbv0
	 Qp5hTnLt/CSrwOL5fcfCinX3Qiu6IyF1AKK4KBbmaJz28hpgzsE7oH39f9lBy1PWB+
	 JAqFIk0xA7T4Q==
Message-ID: <sashiko-outbox-278269@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v3 5/6] sched/fair: Boost rwsem holders with
 contended high-priority waiters
Reply-To: sashiko-reviews@lists.linux.dev
To: "Peng Huang" <penghuang@google.com>, "Peter Zijlstra" <peterz@infradead.org>, "Ingo
 Molnar" <mingo@redhat.com>, "Will Deacon" <will@kernel.org>, "Boqun Feng" <boqun@kernel.org>, "Juri
 Lelli" <juri.lelli@redhat.com>, "Vincent Guittot" <vincent.guittot@linaro.org>
Cc: "Waiman Long" <longman@redhat.com>, "Dietmar Eggemann" <dietmar.eggemann@arm.com>, "Steven
 Rostedt" <rostedt@goodmis.org>, "Ben Segall" <bsegall@google.com>, "Mel
 Gorman" <mgorman@suse.de>, "Valentin Schneider" <vschneid@redhat.com>, "K
 Prateek Nayak" <kprateek.nayak@amd.com>, "John Stultz" <jstultz@google.com>, "Suren
 Baghdasaryan" <surenb@google.com>, "Christoph Hellwig" <hch@infradead.org>, linux-mm@kvack.org, dsterba@suse.cz
In-Reply-To: <20261217170850.3003141-6-penghuang@google.com>
References: <20261217170850.3003141-1-penghuang@google.com>
 <20261217170850.3003141-6-penghuang@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 17:09:04 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: 7AFD5A000C
X-Rspamd-Server: rspam03
X-Stat-Signature: x4tfgkgjcab3bbra1k9p1b5x1hiyzjri
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797613746-91371
X-HE-Meta: U2FsdGVkX18ih4nnHTSIGC3xuhwcS389uQgjo8OoxoskJTFOLT24HlpSUPIKETbqjvePdDqvZErqSc8ipZDo7blmF+NUGD/Bma2ucGGCMqqDf/7N6Tyo+Mu3Ow9qnfAMX81qcnNeRKRl9ylF3aMwer0rbmM+vgYu3u9O71ITyvyPSfDRhxuDngZH5olG6NEjhr/GbjMEpNKafbg2S8+Tt4kwkXl/XmB+F1vZkHmDhKZUyJMJKq9fZHA/Tvcc0v9IQOm4avMFFt9cGdggIMnD1wmpLIY/4kcoIvfHSQfsQSYWPBlFt9sCBZIZluWLqP0yDXsxbPoYphJKw6BuEaAD01duF88BN44K+SUoqkgsU8ER7d4AkS2/c5af6GG1Lh3RYtokLhV1OJTfNCdvIr26bE/7MdZG/VYcVky+i1LYIzxrS9/Y7kMQetWMMAMn29YnyFpxg8MQqg4XfMThIJg1v8Y2GoKDcOVQs5cfwvhZADWPvtvwblD6WI4JeaY3rAbqEXvof5ZocBXOtQXcDTh5Dvxc9oXfYT3SKcBuHyVz7dDsftZfzE3wtOmOpq64PtMKP7nY2I73mgHzLELWUV0aVexpszk7bbqlSn4PxCzCFm/Zxef65dlAPz8Vl+eDbwd8kxkjOhD9MuTgqs3GSAeOWZuTZjgzh2WVRknteJirjtHLZBpZKR7IOIeHPi111tgdtEkAAN3EXO7qKpK/Nh1J1bxps6sRcTLtatLR5DEUIoSkq+6wEqtsrDcdLOJ6pjl3swX/R2IhZUobfx5zFSTfKjYXoOc2b13WWSLU02Wz/j4ZVp7Dq65dX96ZCa4dg8Rxuf7bj3RRwFnVLIvw9KuyAuXADaDXK0MIgUE3Vr6w9ah0d5wo+nregm+YowmNiiXxe3fI2+nx9oU0UfO5R8lZSsWv+aPtU7mcZUhAnxcJCk0d5yjMEXx6aorY++mJGx84GEjlsOKufAaMT2bZpiV
 7MQYYNXr
 qzN4v+c15ralo/bYnihaHyMNXkyGuLnMITRerTWq02ZkvjQ5RZQnqjp8oP+pCeaRovaefCQXPYmmL8FeEhzm6rWZ2sTgOvYoAwi1AU1dAwgWxSt18+84CqbV9/xSU8/G64VzgADPFjzYyFm5DKnl5DQgYXTOA/O2VySJlmFetbCTr6YyK9g7vW6ItreTWsE76q/0RvgRT/NZG7gnhn3mbLS1ta9y7DNmdtj4YW4pSVp7mEQvUDFIj1h61mREiYve99OeEkFN05eOsZh/p2OSaoTwGMH5F66rifwBWHdUHChSyoAv9nAQeLHeikUFCem5ovloyMxVBeyecu05BXPcEG97RHoc4LvNWI59nKAynSDYDb4LJCeaXACsPNh7/LyFJcKj2BhoblRE6QQNFGtl0zBQ9jxSQjAcp2LYnx5RyC6NOHZOVyb7FSPC+bZjqS50NCrLTc5yc649s7zDbfh/LpnMwVMvL4wPX31efNeFJvygZIABHb56SQLtp64C63Xzp86KOzqUMPUraWniAP+Ybdy3P5UI2VH1KNN6+TNgmOIusf6LPkAzk245b4eZoqq7smG0bUWPtqBvYtdZzSw56cxAm///OOz0/mkdKcU1nIlfeALc/yE5h1/5Na1BvEol2gUkrRbMITFfwDLXzEIUpptaRqllXnvT5YUWcdvuk0tLJQ9JMOhOMDzimCJwl/jpBAjf7jW6yHo/FCvU3ppuYJBrg77nq1R4Z1uZKI+XmmncrlzHO2h/PjdA1qJ3LI6LhWHzXpHn08IGc2GK+UM1ISHZA4Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] sched/fair: unconditional isolated rwsem_boost cacheline
  loads on hot paths
- [Medium] sched/fair: duplicate cgroup walk and rbtree round-trip in
  enqueue_task_fair()
--

commit 8ee921822f1de1c29d07d7ac855bbd7350abb6a1
Author: Peng Huang <penghuang@google.com>

sched/fair: Boost rwsem holders with contended high-priority waiters

This commit tracks queued fair rwsem holders on a per-rq list and refreshes
their boosted load weight on enqueue, preemption, and scheduler ticks,
rescheduling current if a newly boosted holder outranks it.

> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index 1ef33739679fb..500d7d1230e04 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c

[ ... ]

> +static inline void rwsem_boost_put_prev_fair(struct rq *rq,
> +					     struct task_struct *prev)
> +{
> +	if (!static_branch_likely(&rwsem_boost_used_key))
> +		return;
> +	rwsem_boost_put_proxy_fair(rq, prev);
> +
> +	if (!rwsem_boost_holding_or_active(prev))
> +		return;
> +	/*
> +	 * A PROXY_EXEC mutex-blocked task stays on_rq: link it without
> +	 * reweighting, so the tick sees it after an in-place wakeup.
> +	 */
> +	if (task_is_blocked(prev)) {
> +		rwsem_boost_link_fair(rq, prev);
> +		return;
> +	}
> +	if (rwsem_boost_can_inspect_fair(rq, prev))
> +		rwsem_boost_update_fair(rq, prev);
> +}
> +
> +#define RWSEM_BOOST_TICK_BUDGET		16
> +
> +/* Refresh boost for running @curr and queued rwsem holders on tick. */
> +static void rwsem_boost_tick_fair(struct rq *rq, struct task_struct *cur=
r)
> +{
> +	int budget =3D RWSEM_BOOST_TICK_BUDGET;
> +	struct task_struct *p, *next;
> +	bool resched =3D false;
> +
> +	if (!static_branch_likely(&rwsem_boost_used_key))
> +		return;
> +
> +	/*
> +	 * Refresh running @curr without linking it: preemption links
> +	 * it if it is preempted while still holding an rwsem.
> +	 */
> +	if (rwsem_boost_holding_or_active(curr) &&
> +	    rwsem_boost_can_inspect_fair(rq, curr))
> +		resched =3D rwsem_boost_refresh_curr_fair(rq, curr);

[Severity: Medium]
Can these checks avoid pulling the isolated rwsem_boost cacheline under
rq->lock when the task is not eligible for inspection?

struct rwsem_sched_boost is ____cacheline_aligned on its own cacheline, and
rwsem_boost_used_key defaults to true.  rwsem_boost_put_prev_fair() loads
prev->rwsem_boost before checking prev->se.on_rq or prev->se.sched_delayed,
even though it is a no-op for prev on every voluntary sleep.

In rwsem_boost_tick_fair(), calling rwsem_boost_holding_or_active(curr)
before rwsem_boost_can_inspect_fair(rq, curr) makes remote nohz_full ticks
from sched_tick_remote() pull curr->rwsem_boost across CPUs from the
isolated CPU only to bail out on task_on_cpu().

rwsem_boost_enqueue_fair() also loads p->rwsem_boost on every wakeup, fork,
and migration, and the list_empty(&rq->cfs.rwsem_holders) guard in
rwsem_boost_rq_del() is defeated for unrelated tasks as soon as any single
queued task holds an uncontended rwsem.

Checking se.on_rq and se.sched_delayed first in rwsem_boost_put_prev_fair()
and flipping the condition order in rwsem_boost_tick_fair() would avoid the
extra cacheline misses on those paths.

[ ... ]

> @@ -8432,6 +8679,7 @@ enqueue_task_fair(struct rq *rq, struct task_struct=
 *p, int flags)
>  	assert_list_leaf_cfs_rq(rq);
> =20
>  	hrtick_update(rq);
> +	rwsem_boost_enqueue_fair(rq, p, flags);
>  }

[Severity: Medium]
Does calling rwsem_boost_enqueue_fair() at the end of enqueue_task_fair()
repeat the cgroup hierarchy walk and rbtree insertion under rq->lock?

When a waking task holds an rwsem whose boost priority changed while off-rq
(for example, a reader woken by rwsem_mark_wake()), enqueue_task_fair() has
already run enqueue_hierarchy() and __enqueue_entity().

rwsem_boost_enqueue_fair() -> rwsem_boost_reweight_fair() then sees
se->on_rq set, walks the cgroup hierarchy again via for_each_sched_entity(),
and calls reweight_eevdf(&rq->cfs, se, weight, true), removing and
re-inserting se on rq->cfs.tasks_timeline.

put_prev_task_fair() already calls rwsem_boost_put_prev_fair() before
__enqueue_entity() to skip that rbtree round-trip; updating the boost weight
before enqueue_hierarchy() (or at least before __enqueue_entity()) would
avoid this duplicate work under rq->lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217170850.3003=
141-1-penghuang@google.com?part=3D5

