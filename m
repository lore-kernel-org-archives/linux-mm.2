Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6D95F606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 17:03:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FLfmic29
Received: by kanga.kvack.org (Postfix)
	id 2F9756B05B6; Wed, 23 Dec 2026 12:03:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 283B36B05B7; Wed, 23 Dec 2026 12:03:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 14AD46B05B8; Wed, 23 Dec 2026 12:03:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 9F42E6B05B6
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 12:03:15 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 1FC5640762
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 17:03:15 +0000 (UTC)
X-FDA: 85575868350.19.322A494
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id 51686A0014
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 17:03:13 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FLfmic29;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798045393;
	b=VVEGRoJGQ0EWKh62hA/k6SkN2LiX1VIKtWIn6KxZcB/Un8gy72dd/9QKqLzUKoUYXFs/sI
	4Y6LVvs1WALtetCMY1BiUWtKugO07tWpk7eEDd/F35BFOiL8JSXHG9ULdto4NMtMqVwVRo
	oLlT7isfLp47c6fOLqTu8QbSB1uoQG8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798045393;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ITn4YLuGwYchq02++JZvJWW/8yw9hdybUKfadOoqUMM=;
	b=6hKFYMY9T9IZk249wOrO0yoerQnSqomx5uotgdvNr548TwulfQyyWyjmUHwZxN3oZY30DH
	vs9ma0qyDT2EYZ0WZ6juOpMc+1wqA5b/r8SHczMHNFGlW+RkKZ4cQ6Nhrz3Ji/f1LPSuMu
	28MzkvsoAGBNsDQuoNzS868BBpaRzmI=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FLfmic29;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6C0D54032F;
	Wed, 23 Dec 2026 17:03:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58D6C1F000D9;
	Wed, 23 Dec 2026 17:03:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798045392;
	bh=ITn4YLuGwYchq02++JZvJWW/8yw9hdybUKfadOoqUMM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FLfmic29Lckvjt0msKA4rjTpBW/G+MmGLl6aDgYp5jetP5Tn/WpLTIcfmr3upG0vK
	 GqN5yeWGHORQffMfzzWw6oSJpB102Wg3Y5FTJ7CYG7MbzIPcdvxtfGLKEgK+K/Ee1G
	 U9R/6ii49Jm3SnWYHR890LICD8Z57Eyak6aPjFBFZqBL0hEILEafMl0DjH3K8ddxA2
	 7vqDLj7H3YXPNZ/2eb8yEPi5q53BgHBvU2Zp6GPSRjhn8K2CDihy2Xnh8RdAOQN4U8
	 9k5lGb1taN1ziXspgSltW11d5oXs4Drj9qzvK4+NRSf3b9xoWMxfJx7T98YF8tPt17
	 9lNBpHTES/rug==
Message-ID: <sashiko-outbox-286447@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/1] mm/vmstat: decay pcp->high of isolated CPUs from
 vmstat_shepherd
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?SW9udXQgTmVjaGl0YSAoV2luZCBSaXZlcik=?= <ionut.nechita@windriver.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, linux-mm@kvack.org
Cc: "Vlastimil Babka" <vbabka@kernel.org>, "Michal Hocko" <mhocko@suse.com>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Suren Baghdasaryan" <surenb@google.com>, "Brendan
 Jackman" <brendan.jackman@linux.dev>, "Zi Yan" <ziy@nvidia.com>, "Harry Yoo" <harry@kernel.org>, "David
 Hildenbrand" <david@kernel.org>, "Liam R . Howlett" <liam@infradead.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Huang Ying" <ying.huang@linux.alibaba.com>, "Marcelo
 Tosatti" <mtosatti@redhat.com>, "Frederic Weisbecker" <frederic@kernel.org>, "Sebastian
 Andrzej Siewior" <bigeasy@linutronix.de>, "Clark Williams" <clrkwllms@kernel.org>, "Steven
 Rostedt" <rostedt@goodmis.org>, linux-rt-devel@lists.linux.dev, ionut_n2001@yahoo.com, sunlightlinux@gmail.com, linux-kernel@vger.kernel.org
In-Reply-To: <20261222170112.32786-2-ionut.nechita@windriver.com>
References: <20261222170112.32786-1-ionut.nechita@windriver.com>
 <20261222170112.32786-2-ionut.nechita@windriver.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 17:03:10 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: nc6747bs98cmpxqp1jidy7sydp6qq7se
X-Rspamd-Queue-Id: 51686A0014
X-HE-Tag: 1798045393-606252
X-HE-Meta: U2FsdGVkX1/jC4z/J6LvE+dyrXVfFxNY2gWfUfh9RIxmXZXXOwP4B8cz6Q+6KyGKJdiFcZdP8+H5/umCoXdn/m7J4SeirtaONZ062bkdQ/xvyGfvmFqPKxN6wBeubtYGFlPJlSMIl1x7OPUvQodtHapvqiKrZXPhcMbfBhD68wDPJfxcFgPn6wcBJQu1zmhacb37O1JykkoGcCaDfro61ufR7L2cINqX009dHIcB2fVMLT16z99eixqzO3e66Y8+4Af1zB/t0WwiCfHKa/oVBZIHyvrtO8Msj0Wf3zaTJxMilWDAiWUqDD6+A2WC0ZmN2IO+HFeiDT/e9zYAcLqpGYZagpbAXvBBffbvaAYKcQ9wwVRDrTc6QxvVq3da16cXRaQ7I8F5R98pNOEmLH33/L8N+CkN/sqfJbEcHR6me7vBG+LqyPLUIGVa9xHvbGc3JMa0d3UJ8wd7Jt4oqAyKDs+8eO7hCiVshrWtcZJTWD8YriWF2czzqsMlo9rwYVJlsZtEcM3zbTkclqjxdsTYSuFHB5vjU0kTSC58rhrRXsaXJfPAcv7deK1pd5ciF9+1+HzXpA1RND4xaqd1BAWixqFFPsB/hPwNBNRMK1uhmouiV1y4n1SyzPO5tVe8mi9ejtnq+rqx1Yv83XevzR8MpQvFOsqRw/6R9hFmsddAefng8Pro4F5wXYZtc0G3Mv6UvQxnQ1HOghJQTBjMjOl/RP3N78JMbWJEEiCkOv+e7coM8c3YqvX0dBztB49Gd0PkMDj4UXnbVJEt90muStd0pGwzBtmwUksnO1qf2xTpoSh7om33dClXbeCIg5DOit51x9hQO40s8+6DaXZtReZWtGrr7XaKfF03HX+5BUL4w5uEvD54bGWaWdJo19hb1vu9h8BkppzhZfGRTzbk80zglHd9/UCWdRJk/qdGSG8I+JUDLI+DnXz6rQ2rnf+fEhM272Xbwn2rkusRqgT7AzT
 sMKuShne
 Q8xHU3emG6KnaGPBKXpjc5o/mk77CixFkGVB3b8V9sphwt0jecGEjZSJ1zOAmRx5FG/IYvM8YN6ZJjiZrYYNn5096Hkoy6fVCaXfIDl75Ztr2ofYNOrIkS6xtuT+9TT8ROEUsg5vIwb7WYj65raQZXNRSk4Gr+4zL/dw8DqSJ+EsuN6P3+Qly6SdKO+i+BVWL+cNJF3OrSFr7C+jUJSceFcTorX49nucmABGQ7hUfxIiyAX3RaCW6ZUCV+VddO8VEAhDoh+uKqafTnJyrGtl0y01A5mKlRMxjxIMxcnuOTjJEleCJJgQRAWXF69UZNh/VWOM76QzVX0dqOi9StjAZmga5I3amQEnsGvYZDh6jpaulUdhxnflfxAomFtfGDABSU9hux4JUu1JjVc3+ssA7K8njmlk0bz13uk+HM0QTNq4m+iDLwYur16ALCAIkwQZcbuFTyCyfh3j3oSX/YM/swRIuJHrwLYrVDQxkBtTzxdw72O2c7byJxYHAe2SlL15gX1qtSsbCGi8IBzwaT1lg4icepMRlcqpiVaJwKDWWa4IA61mh2r+dD7BzPXpfeyyACOWHcBcnuX9KP6rVBBrdsUEOK1/8qEQ60y897AZNZLSnDes+9mxcM/TnXkguUcPz8SbhRjlM2tLPpK+GHcPnGodhmnZhXKvaUhrTaeX7B3kN3ztTn0xlXZqICsUnP1DbrKjXGR63s2wWUGqGKznQ4Q3pGyzo91LF/jQiztePzz0CSktMWVxc7gOsFX7ecI5DFL/4hVpXeyd43hkZLiozOAV/qDJtHrIt7DHgjjZ+sEHIaLuw2/xralBciEiL8wfrLg9sDLO4MK9MaF/NWrGs4KrDWQtUHPwcunRT31rFXgEKytt9t3cA9f+k6+rENudMeTYq7tXKdNnRDpk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] mm: unbounded drain loop in decay_pcp_high() allows remote
  livelock
- [Medium] mm: decay_pcp_high() stalls below 8 and defeats remote
  lockless skip
- [Medium] mm: remote decay_pcp_high_cpu() causes zone->lock contention
  on isolated CPUs
- [Medium] mm/vmstat: vmstat_shepherd() drains isolated PCPs under
  cpus_read_lock()
- [Low] mm: decay_pcp_high() unconditionally locks pcp->lock on local
  vmstat updates
--

commit cd455720acb40aed1852361c8fd58adc071e280c
Author: Ionut Nechita <ionut.nechita@windriver.com>

mm/vmstat: decay pcp->high of isolated CPUs from vmstat_shepherd

This commit makes vmstat_shepherd() remotely decay pcp->high and drain
excess per-CPU pages for isolated CPUs via a new decay_pcp_high_cpu()
helper, and updates decay_pcp_high() to take pcp->lock around the
pcp->high adjustment and batch draining.

> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index eb64be8f8848e..833533de742f3 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c
> @@ -2604,11 +2604,18 @@ static int rmqueue_bulk(struct zone *zone, unsign=
ed int order,
>   */
>  bool decay_pcp_high(struct zone *zone, struct per_cpu_pages *pcp)
>  {
> -	int high_min, to_drain, to_drain_batched, batch;
> +	int high_min, to_drain, batch;
>  	bool todo =3D false;
> =20
> +	/* pageset_update() changes these without taking pcp->lock */
>  	high_min =3D READ_ONCE(pcp->high_min);
>  	batch =3D READ_ONCE(pcp->batch);
> +
> +	/*
> +	 * pcp->lock is taken because the pageset may belong to a remote CPU,
> +	 * see decay_pcp_high_cpu().
> +	 */
> +	pcp_spin_lock_nopin(pcp);

[Severity: Low]
Should the lockless early-return check from decay_pcp_high_cpu() live in
decay_pcp_high() instead?

refresh_cpu_vm_stats() calls decay_pcp_high() for every populated zone on
local vmstat updates without that check, so this now takes pcp->lock even
on idle zones where nothing needs decaying or draining.  Because
pcp_spin_lock_nopin() leaves interrupts enabled, that also lets local IRQ
or softirq allocations fail pcp_spin_trylock() and fall back to
zone->lock.

[ ... ]

> +	while ((to_drain =3D pcp->count - pcp->high) > 0) {
> +		free_pcppages_bulk(zone, min(to_drain, batch), pcp, 0);
>  		todo =3D true;
> -
> -		to_drain -=3D to_drain_batched;
> +		if (pcp->count <=3D pcp->high)
> +			break;
> +		pcp_spin_unlock_nopin(pcp);
> +		pcp_spin_lock_nopin(pcp);
>  	}
> +	pcp_spin_unlock_nopin(pcp);

[Severity: High]
Can this loop livelock when called remotely on an active isolated CPU?

Because to_drain is recomputed from pcp->count - pcp->high on every
iteration with no upper bound and no cond_resched(), the isolated CPU can
win pcp_spin_trylock() between unlock and relock and replenish pcp->count
faster than one batch is drained.  For example, refilling an empty THP
list in __rmqueue_pcplist() -> nr_pcp_alloc() allocates 2 order-9 pages
(a net +512 pages) while each iteration here drains at most batch (<=3D 63)
pages.

Since vmstat_shepherd() calls decay_pcp_high_cpu() under cpus_read_lock(),
a livelock here stalls vmstat_shepherd(), can trigger soft lockups on
non-preemptible kernels, and blocks CPU hotplug and other
cpus_write_lock() callers.  Keeping a monotonic remaining-page budget
(draining min3(remaining, to_drain, batch)) and calling cond_resched()
between batches would bound the loop without draining below pcp->high.

[ ... ]

> +void decay_pcp_high_cpu(unsigned int cpu)
> +{
> +	struct zone *zone;
> +
> +	for_each_populated_zone(zone) {
> +		struct per_cpu_pages *pcp =3D per_cpu_ptr(zone->per_cpu_pageset, cpu);
> +
> +		/*
> +		 * Lockless peek to avoid taking the remote pcp->lock when
> +		 * there is nothing to decay; a stale value only delays the
> +		 * decay until the next vmstat_shepherd() run.
> +		 */
> +		if (data_race(pcp->high <=3D pcp->high_min &&
> +			      pcp->count <=3D pcp->high))
> +			continue;

[Severity: Medium]
Does this lockless skip stop working on small populated zones such as
x86_64 ZONE_DMA?

When zone_batchsize() returns 1, zone_highsize() floors high_min at 4.
Once auto-tuning raises pcp->high above 4, decay_pcp_high() reduces it by
pcp->high >> 3, which truncates to 0 below 8 and leaves pcp->high stuck
at 5..7.

The check here then stays false and vmstat_shepherd() acquires the remote
pcp->lock on every interval forever even with pcp->count =3D=3D 0.
Subtracting max(pcp->high >> 3, 1) in decay_pcp_high() avoids the stall.

> +		decay_pcp_high(zone, pcp);
> +		cond_resched();
> +	}
> +}

[Severity: Medium]
Can remote decay_pcp_high() still cause the isolated CPU to contend on
zone->lock and see periodic cacheline bouncing?

The commit message notes that an isolated CPU racing with decay does not
spin on pcp->lock because pcp_spin_trylock() falls back to zone->lock.
However, free_pcppages_bulk() holds zone->lock for almost the entire time
decay_pcp_high() holds pcp->lock, so the isolated CPU's fallback in
rmqueue_buddy() or free_one_page() spins with IRQs disabled (or blocks on
PREEMPT_RT) on that same zone->lock, and alloc_pages_bulk_noprof() falls
back to a single-page allocation.

Even when nothing needs draining, the lockless peek reads fields in the
same cacheline as pcp->lock and lists[], downgrading the isolated CPU's
hot per_cpu_pages cacheline on every vmstat_shepherd() run.

> diff --git a/mm/vmstat.c b/mm/vmstat.c
> index c6beac6be2bc7..e3257d8eaad90 100644
> --- a/mm/vmstat.c
> +++ b/mm/vmstat.c

[ ... ]

> @@ -2161,13 +2162,18 @@ static void vmstat_shepherd(struct work_struct *w)
>  		 * for all isolated CPUs to avoid interference with the isolated workl=
oad.
>  		 */
>  		scoped_guard(rcu) {
> -			if (cpu_is_isolated(cpu))
> -				continue;
> -
> -			if (!work_busy(&dw->work) && need_update(cpu))
> +			isolated =3D cpu_is_isolated(cpu);
> +			if (!isolated && !work_busy(&dw->work) && need_update(cpu))
>  				queue_delayed_work_on(cpu, mm_percpu_wq, dw, 0);
>  		}
> =20
> +		/*
> +		 * Isolated CPUs never run vmstat_update(), so the pcp->high
> +		 * decay it performs has to be done remotely from here.
> +		 */
> +		if (isolated)
> +			decay_pcp_high_cpu(cpu);
> +
>  		cond_resched();
>  	}
>  	cpus_read_unlock();

[Severity: Medium]
Can running decay_pcp_high_cpu() synchronously under cpus_read_lock()
stall CPU hotplug and delay vmstat updates for other CPUs?

Previously vmstat_shepherd() only did lockless need_update() checks and
queued work under cpus_read_lock().  On large multi-node systems with many
isolated CPUs, this now serially drains pages across all isolated CPUs and
populated zones on one worker, holding cpus_read_lock() across cross-NUMA
free_pcppages_bulk() calls and cond_resched() points.

That stalls concurrent cpus_write_lock() callers (CPU hotplug, suspend)
and readers queued behind them, and delays vmstat_work queuing for
higher-numbered housekeeping CPUs.  Since zone->per_cpu_pageset persists
for all possible CPUs, the isolated CPUs could be drained after
cpus_read_unlock().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222170112.3278=
6-1-ionut.nechita@windriver.com?part=3D1

