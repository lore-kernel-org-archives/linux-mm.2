Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 90482606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 06:28:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hKQY9o2m
Received: by kanga.kvack.org (Postfix)
	id 8FE046B0618; Wed,  2 Dec 2026 01:28:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8AEAB6B061D; Wed,  2 Dec 2026 01:28:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7C4B76B061E; Wed,  2 Dec 2026 01:28:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5B0196B0618
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 01:28:11 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id D5CB1A75DD
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 06:28:10 +0000 (UTC)
X-FDA: 85498063140.03.74D436B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id 23395140003
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 06:28:09 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hKQY9o2m;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796192889;
	b=hm4kthKrTx+OxSgt7fZRMmy7Lo+W3VgCmoKdRvsJulQjMlMK30y6+KPUlm6/8gQbKRriey
	bk1eFS+3yOhZhLTPWc716NDm/OU4HOEf19wb8axRg+ucmgMwPN3kLczeOYktpCOAlLx3xF
	N/SgfePZIf/cqVxvGbWp9lYaY2y/1qA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796192889;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ljzdASgfd/Ylv4kjnMUnlwUnJVCkrJSym1gCOeWc0VI=;
	b=UOQagdeZqwImjItnWa//QXURdPOTTRTCo9gVHz/Tk3e25NrSeCNLEcxeHq5vhgQSSXPTDk
	U/fVcidUSemIjzfNinQ0WbT4umMHxZOyFMjEM9gKGHTGQAPbTeP2kqR8CxpxxmA6CA+rVt
	n4XhlNZOfg0m39gQt3pMLmkBpAVHHvc=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hKQY9o2m;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 34C594166D;
	Wed,  2 Dec 2026 06:28:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDBF81F00924;
	Wed,  2 Dec 2026 06:28:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796192887;
	bh=ljzdASgfd/Ylv4kjnMUnlwUnJVCkrJSym1gCOeWc0VI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hKQY9o2mwbCjyLQiyqG0AKuxAH6OnEm2fTl/qqvMNgVPjlpXgq9uNmbGx0TABvdSv
	 gaRmnHShJc9ijuN2OSyoloE8BGnrszlAP6UVEqd/q5wPvE9mf7si9hrBK8fGLdhUUb
	 /UTvvgAUROaVNNXAdqiqJkKuhTnJqz4MS9O+saaYj4ejU8TCjHW6O1yUAVut6nYKFw
	 1ZLTxlTTac+AefGCMvLHTbmET3qczpvX6cGbeJRhEbRGSdFcN5MuASIi9QwoqiR1FB
	 NODoM37j0kM8LyKJ1v/ZYrN5HeT28LMXvQm5gbgPN0c2axOUAsqcwpZCUVLKpqnhIa
	 ZUsnYUUsdFP9A==
Message-ID: <sashiko-outbox-244970@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 4/6] sched: Apply rwsem holder boost to the fair
 load weight
Reply-To: sashiko-reviews@lists.linux.dev
To: "Peng Huang" <penghuang@google.com>, "Peter Zijlstra" <peterz@infradead.org>, "Ingo
 Molnar" <mingo@redhat.com>, "Will Deacon" <will@kernel.org>, "Boqun Feng" <boqun@kernel.org>, "Juri
 Lelli" <juri.lelli@redhat.com>, "Vincent Guittot" <vincent.guittot@linaro.org>
Cc: "Waiman Long" <longman@redhat.com>, "Dietmar Eggemann" <dietmar.eggemann@arm.com>, "Steven
 Rostedt" <rostedt@goodmis.org>, "Ben Segall" <bsegall@google.com>, "Mel
 Gorman" <mgorman@suse.de>, "Valentin Schneider" <vschneid@redhat.com>, "K
 Prateek Nayak" <kprateek.nayak@amd.com>, "John Stultz" <jstultz@google.com>, "Suren
 Baghdasaryan" <surenb@google.com>, linux-mm@kvack.org
In-Reply-To: <20261201062738.1047159-5-penghuang@google.com>
References: <20261201062738.1047159-1-penghuang@google.com>
 <20261201062738.1047159-5-penghuang@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 06:28:05 +0000
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 23395140003
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: moreo5k6foa9e8k3u517zfua981fxabh
X-HE-Tag: 1796192889-356637
X-HE-Meta: U2FsdGVkX1/er/DQ3hVnS0RCML3EjbjuHuYJLySg3kSP6pcdDAmfl+5oqS9TYF2HReKt+620eRFDIDSUrSAGsBEf0CTetwzyKKfTsp3J1EO7cdQ+ss9TqDNeZRce0Mk2wz54K1VSIa1f6PjZYbOuNEloHQH0Yzn9ofGv4JkIPgXide7n3VJp/c3B4i31amh1xfT/rqjbVB3/COjpHspCTM403oaD8Y5Qe7C9q4CGCb6GRbmWwm27Vel1Ccq6qtQzDfu+gsNJUWRAtvBI7cUv6bdQt3lOLzD9isA9HocNqb65F1VyMvd6TyFVyvTywtmxa/SVMZqM7RjXPsG6qdl9Slh/xR8l93YzX1j7R+al3TNWlhlf1XHhG9ZWYd8d5FxVGvZwqeHIbMxcQyyVhvuC1uHVz1vOYF4snEVuC5RL8CnrbXJRJUaQHnnlTmy7sFTEA57bPjVZVH6uArufax2z1uC5Ryj3+PdqDfsCFHXIcKGn1+c1hwraOnB/4+4ABsUg2EsGeSD61vZNUrh7nDYjA5Mt9F47sJYfLhhbfuT5AacvQy9j+pJuC6wBaWaClJV3HdF59/f3rSL2qfA6lidkRjYEGYGxmFnMwYGV6ONGg0xoWgh6HnLHF/liv6zNd1aiSJ8+ZiSl+gB7NZWXl+l/LWANkE/mlrfrRgmPiOLUWCCXv2yz5HqOA4gz8OcegaKUyWMCcd8+Zr5ECrEvcvy/6JdnMzyKYBz899h+q5QDcsKPbM7wWyCE6N6UQvji3ILwOlwDy7nxLG+pvI1c/dNXtak2LRL/vJivMqPq2VRDCErHxUgw7AxeDIStHZo/VVcyMOKHcvKyiyGvidcwS/gxpgb+BV0ZOCP8Fv6VBI+ekvGoTk6yvUwZh5BykzMbNXKOyD6pMpsT+Xo+WD0pNxWeS2fyrnw1pp5dMLDNlB0Wi1C2fZCSwBN8cwpPgtOOSFw9tLHxXmcaCUVcoxyHJfX
 RAge+kra
 OmxHxA2UVSevQ0UZzlFezOMn3PWXUa3RLYzCPEtxzFTDFVlbySu/BF+81mADVxgfHQNug6f8lLIjvUHZt34RnKU484a8vuRDn6lN0YeIELlx6vRJeCw3l20LHRsnhbTYk1NVaTi9SdfH11u2/S4hHKGE8ifhOG5M5LjsdqZxBR6PSTrqXidlW85to+G28YcCUXBUXOS+9oHNXsYhLrBtF7zBN9rexZE6NtZ9SyICUzH87kvrBe8LhqqC1nZbl3JcghMSW/9rAQ6d7KqOzbFruAJ4l3zzbxyIHJHhXbVD19SMKecaZptB0xqkGHEWyLdhl9SGfvbJ+EUVh624ptTBQzc69WYcKMVgGW5jskPMsnP99lCmqc29HwnXiKJGmyRe+pcK7rmG54u1Jqh1p/zjnw97xmKn0qSpWf372pd/uIgsQ2gzklOmhc4T7RHo0uTHPKwZeqJUXpRaHlLc0emm7XnMB2UGyKRIlZRZPYtcn5JgHYnodtx+QI1vYREJ0p+X3fOf/Aa/CRlLclQVhfM8zNCgO/mcO17f1Q+ReGQuR+IKkf/gKC7LOD6OZd3AUeAL0NgppDGnK/6nRIAT/7+VzjoE2tJdHKu2ibvfI9GvjTBdiSv0MF2VpwdTCALoohRzMKJ14j+00paHmwJr0nvRMtDdhTKyNFH3gM0iDCCB45mlEzIpsaxJAwRb79mnNOz4bc6+BgYxsFEVLRl88QVrkPtsokgEY6PtO9GLvsuHGEeeLeI4rzywADl8Y4K0Kv2BUL7MPlkf048T5bIUkoekdd5rDGeAZiQbpfn8j13kIir9Q3afzJ9eOvMyk8mwA7oOnXVHz
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] sched/fair: unrescaled PELT load_avg in
  rwsem_boost_clear_fair()
--

commit 76872673ec3d9e5160e5c3b26fe2c8d22b817c8c
Author: Peng Huang <penghuang@google.com>

sched: Apply rwsem holder boost to the fair load weight

This commit adds per-task rwsem boost priority tracking and applies it to
the fair load weight of rwsem holders when higher-priority waiters are
queued.

> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index 2d9d3d6862619..f755ee810ce26 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -8199,6 +8199,102 @@ static inline void update_curr_eevdf(struct cfs_r=
q *cfs_rq)
>  	update_curr(cfs_rq_of(cfs_rq->curr));
>  }
> =20
> +#ifdef CONFIG_RWSEM_SCHED_BOOST
[ ... ]
> +/*
> + * Clear @p's rwsem boost when it leaves fair_sched_class, so unlocking
> + * outside CFS never leaves a stale weight behind.  This runs before
> + * detach_task_cfs_rq(), so handle PELT like detach_entity_cfs_rq().
> + */
> +static void rwsem_boost_clear_fair(struct rq *rq, struct task_struct *p)
> +{
> +	struct sched_entity *se =3D &p->se;
> +
> +	lockdep_assert_rq_held(rq);
> +
> +	if (!rwsem_boost_active(p))
> +		return;
> +
> +	/* Wakeup still pending: no cfs_rq holds this load yet. */
> +	if (!se->avg.last_update_time) {
> +		WRITE_ONCE(p->rwsem_boost.prio, MAX_PRIO);
> +		set_load_weight(p, false);
> +		return;
> +	}

[Severity: Medium]
Does calling set_load_weight(p, false) when !se->avg.last_update_time
leave se->avg.load_avg scaled to the boosted weight while p->se.load is
lowered back to the unboosted weight?

When a boosted sleeping or waking task migrates, migrate_task_rq_fair()
calls remove_entity_load_avg(se) and sets se->avg.last_update_time =3D 0
while se->avg.load_avg remains scaled to the boosted weight.  If the task
then leaves fair_sched_class (for example via rt_mutex_setprio()),
set_load_weight(p, false) skips reweight_entity() and does not rescale
se->avg.load_avg from se->avg.load_sum.

When the task later returns to fair_sched_class, switched_to_fair() ->
attach_entity_load_avg() adds the stale boosted se->avg.load_avg to
cfs_rq->avg and divides by the now-unboosted se_weight(se), inflating
se->avg.load_sum past LOAD_AVG_MAX:

kernel/sched/fair.c:attach_entity_load_avg() {
	...
	se->avg.load_sum =3D se->avg.load_avg * divider;
	if (se_weight(se) < se->avg.load_sum)
		se->avg.load_sum =3D div_u64(se->avg.load_sum, se_weight(se));
	else
		se->avg.load_sum =3D 1;

	enqueue_load_avg(cfs_rq, se);
	...
}

Rescaling se->avg.load_avg from se_weight(se) * se->avg.load_sum /
get_pelt_divider(&se->avg) in this branch (or letting reweight_entity()
handle the !se->avg.last_update_time case without touching cfs_rq->avg)
would keep se->avg.load_avg consistent with the restored weight.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201062738.1047=
159-1-penghuang@google.com?part=3D4

