Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 99B86606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 13:13:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I5udSjC6
Received: by kanga.kvack.org (Postfix)
	id B65926B05CA; Wed, 30 Dec 2026 08:13:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B3CF66B05CB; Wed, 30 Dec 2026 08:13:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A52AA6B05CC; Wed, 30 Dec 2026 08:13:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3E66B6B05CA
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 08:13:18 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id A56A980BBD
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 13:13:17 +0000 (UTC)
X-FDA: 85600690434.13.AEEA838
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id E9ED1A000C
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 13:13:15 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=I5udSjC6;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798636396;
	b=q9d7oLQ//G4kfX8a+8E1qXKa/v1Po5rzerAXzTTC+IOx9NjvLXdBCIKAxMBHcVa30L/Kpu
	rvOOg7UhHlm1pFmgcFUesLBE1Zd2z/YfKqgnfyL8yGiLK6761t1SaxqIttjaMRfAhPR0aT
	3kM9umiDjNyNUfs/TIec1o1fP3Xac2U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798636396;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oXHqeB5dyA2pMc2iit9wihVSZ++9+pOC5HaI/3VF6Q4=;
	b=l3JpRqojDIGenafh2zJEdemJl0nI7m4ovdRVrAA/mK6Kcuc6DQLkIQy6GOFmdYnuC9a36g
	c0UiY4e9Xd7QZD8bLi/uyQIJ8VXu8D7+YGIeDyJIVvKKhsAEA5q3m2IL8HCGJZJ1UUdiBy
	jYCAK0iBcvTkVNC9L+B02d23Q9nfNbc=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=I5udSjC6;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4D7DB41F32;
	Wed, 30 Dec 2026 13:13:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B94981F000DA;
	Wed, 30 Dec 2026 13:13:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798636394;
	bh=oXHqeB5dyA2pMc2iit9wihVSZ++9+pOC5HaI/3VF6Q4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=I5udSjC6iOItWrbhwWYNOaBGTaPtYYEhu8/44NC22V9Ydic2fDvLkWij5MsocQ1Ut
	 IGNFmI0osE1+19wQ106LL+Mp8hcfkijCyKxjhzDDseGd/nNFzlnk/woV6p0o6IutzM
	 W0JnGUUXTW95d1nzFmpcvJOrcLEHHAYQHUaqqAQ4H+qJPZaO2b64FW10psm8aj5cjo
	 Or8Zfm4BsGi8TZFjc0qeDWNpKHv4Xm3YDUshDL+WZgICOZpFANLLeqfH/NI12yTcfu
	 AekrrMrKHTaowfN/57hEjQUdcJBooPApXeX1P1o9ZhHz1IRpP15hnrwoxoZF2BIrEo
	 qJk39PYiUFK2g==
Date: Wed, 30 Dec 2026 13:13:12 +0000
From: Harry Yoo <harry@kernel.org>
To: Mohamed Bekheira <moha.bekh.pro@gmail.com>
Cc: Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Michal Hocko <mhocko@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, Muchun Song <muchun.song@linux.dev>, 
	Vlastimil Babka <vbabka@kernel.org>, Hao Li <hao.li@linux.dev>, Alexei Starovoitov <ast@kernel.org>, 
	cgroups@vger.kernel.org, linux-mm@kvack.org, bpf@vger.kernel.org, 
	sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] cgroup: queue css release work from irq_work
Message-ID: <azT8-6jaTkoRqTIr@kernel.org>
References: <20261229154955.141199-1-moha.bekh.pro@gmail.com>
 <20261229214205.389094-1-moha.bekh.pro@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261229214205.389094-1-moha.bekh.pro@gmail.com>
X-Stat-Signature: uyzy6is6a1i118rckyxo5pft6uhktg3h
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: E9ED1A000C
X-HE-Tag: 1798636395-975480
X-HE-Meta: U2FsdGVkX1+iFgIMJ5ZfKYp7trrvmviqVkY6bHgo8KExZQ9IoJWA849sUorYpp+FTbWcOW2MvJ1Ysi+TcLuefuE34Y4Oyw+6QhrBGuKQjN5j2fTv2QiNM76p3fTkC2ZZ5Dx3pBx1W0EIo2Qv42Q9E9A/NbU7dEZl3JMx+Cc67mUm92+Zw9jZ8crsdWQ1glAZlKU77VMU6L6KwafTXKp9mXDDr86lZqHaaAK62ScrY0WXCvWnZkD4CUi+bS9SnDbXm22Gl0MPbleAM1b8Qb/dySs1KEboz+9b2CTxfTlmSvMD5qNJdcFdGQrVtv3A/aL7N5IGzkJ9TVZY792Ehmgfl2op5aNVP6akD6tZnsCYEVNtoMtLP+CZqdyQf7T75GjY5LBa/629I/jWIUpsH3fMvTInH0YzB/YDQX7nHIKGaXfUJo8M/5FtlwqJ+Glq1BDUs98XVNeFT6lXDbnUk/xJeONmVZpOnjrDX368j/RVsU7djwfw2v78MYHWxpc31XsjoyBX8lzchFa348msu8rokjrrHykrtFfrweiDMMoUsdTD6XhSihAXuPunsoPtDbgjJUrGEj9NwVGtKKTgKYv9X/iTIT5ASEk9SqHWSL7Oxl6kLhZP7crT6X9JlBrDJfyEWTcGGQrBVtmSo/GopYowQG9BrWRN1wRlMz74tW/KtJYL3UVOFExhDQeUmpYQBS4wXOzsG+tsJNa6S9HXe5jcyaGmXORnmIFwm7ryi+0CgT9oZqKF3OvsBx9o1nSIvgZ39FlNQaQRFMsMZjWifyXNTZp16lrYFZJ3kP1tyv71MMe5+ttsPADcncnZFlvSuUQJnavsT1bxSG4PAYB94+TbzgMWsjsHx5FM4+XlgRggSwWjtdPOcLBljP42gl6qWeyeukSp4kmM0K10V2XCIxcaIV46k8gAnBHRRY00yOZtH32+Re/6ibmF8bgOKuzx2vn9bfJmmLtpMf0gyTxpWjh
 1wUHuMIf
 J7qiqhU6vTKZUP4oONpWOqKl2diopJirRxtZojCWSL6h9lx4SQMSsNqh0CXXF9Bs/XLU95PY3DQVn7TWyr2oGdme6GJq+4ainrwp/qnNw5vJ7DpCibymgOIqwzoCEZyoMWncr7rV6UJtHVDyijmKeiQYQl6/PioHlSMK1P/1YVF88c54I+FrQAe9QLNB8arWa7gu1JYZXdTBfGnZRN+jXvLIwoXIEN+1mFG+ziXXYAdrGfsb4gDw9tH/ywXoqJGr5pVXE/elTWjrWDAAKzEgi0ZdUUJZrBztnD9IdNi3QzJc6GPbYRxwHe1G1JgFA0SKPQJmJVF1nMF0KetzjCCrZ9NxmKvmErtMrSdFHsfNYuUIsibowj0AowtwJ4lgEHpfnAyySIEy3Yw9xnn3bvdmwcRINcd9cd1ub4K8doBabVqw6INlWvedolGTE5ErfkP76+PcIxaGWjmvSxibeGWhAForQiIjRZmXfTeNbmImzVySX2oSDsIMKxILLbnZUCRX4ymGHvNw93RWypGmy3hYB/KQsEtcRVmzlSM/mj3U7ZogRFVq1Cp/LmoIdZztlqzmn+6jw9gibOJY0mzGQeKxhcveWouera7xVzLrFfPXCqQSnTfCTrkU9QcjyNJO9nAfpwp5TV4GPeSGevL83D6AGyb975Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 29, 2026 at 10:42:05PM +0100, Mohamed Bekheira wrote:
> kmalloc_nolock() is meant to be callable from any context, including
> with a raw spinlock held. BPF uses it for local storage, so it runs from
> sched_ext callbacks and from tracepoints with a runqueue lock held, and
> charges the map's memory cgroup through __memcg_slab_post_alloc_hook().
> 
> That charge can drop the last css reference of an offline memcg: when
> the per-CPU memcg stock has no free slot, refill_stock() evicts another
> memcg with drain_stock(), which does css_put(). A memcg that went
> offline while it still had live sockets (a container that exits) can be
> pinned only by that stock slot. css_release() then queues
> css->destroy_work, which takes the workqueue pool lock and wakes up a
> worker: try_to_wake_up() takes the runqueue lock of another CPU while
> this CPU holds its own.
>
> This deadlocked a 24-CPU host running a sched_ext scheduler whose
> ops.running() creates task local storage, with Docker containers being
> started and stopped. CPU 16 holds its rq lock:
> 
>   raw_spin_rq_lock_nested+0x27/0xb0
>   try_to_wake_up+0x261/0x860
>   __queue_work+0x191/0x5c0
>   queue_work_on+0x91/0xb0
>   drain_stock+0xaa/0xb0
>   refill_stock+0xb3/0x1d0
>   obj_cgroup_uncharge_pages+0x47/0xe0
>   __memcg_slab_post_alloc_hook+0x405/0x540
>   __kmalloc_nolock_noprof+0x473/0x4c0
>   _kmalloc_nolock_noprof+0x4b/0x70
>   bpf_map_kmalloc_nolock+0x46/0x80
>   bpf_selem_alloc+0x6e/0x250
>   bpf_local_storage_update+0x3d0/0x6a0
>   bpf_task_storage_get+0xb8/0xd0
>   bpf_prog_a8bff38abf6f14c2_aegis_running+0x1e9/0x13a8
>   bpf__sched_ext_ops_running+0x4c/0xac
>   scx_start_task_running+0x10a/0x130
>   set_next_task_scx+0x189/0x230
>   __pick_next_task+0x1b1/0x230
>   __schedule+0x155/0x17c0
> 
> while CPU 15, holding its own rq lock, waits for CPU 16's in
> ops.dispatch() -> scx_bpf_dsq_move_to_local() -> switch_rq_lock(), and
> other CPUs pile up behind both.
>
> The same path can be hit without sched_ext: a tp_btf/sched_switch
> program that creates task storage, with offline memcgs pinned by
> sockets in the memcg stock of its CPU. In a 4-CPU lockdep VM, this gives
> on the first trigger:
> 
>   WARNING: possible circular locking dependency detected
>   memcg_nolock/114 is trying to acquire lock:
>    (&pool->lock){-.-.}-{2:2}, at: __queue_work+0x110/0x780
>   but task is already holding lock:
>    (&rq->__lock){-.-.}-{2:2}, at: raw_spin_rq_lock_nested+0x28/0xc0
>   [...]
>    __queue_work+0x110/0x780
>    queue_work_on+0x61/0xc0
>    drain_stock+0x179/0x180
>    refill_stock+0x1f0/0x360
>    __refill_obj_stock+0xcf/0x340
>    __memcg_slab_post_alloc_hook+0x4bc/0x720
>    __kmalloc_nolock_noprof+0x5bc/0x650
>    [...]
>    bpf_task_storage_get+0xaf/0xc0
>    bpf_prog_2d1adad092bd89be_mnl_switch+0x8f/0xb7
>    bpf_trace_run4+0x1ce/0x480
>    __schedule+0x952/0x1d10
> 
> and the CPU then hangs in try_to_wake_up() (RCU stall).
> 
> Any css_put() from such a context can hit this, not only the memcg
> stocks. Do what obj_cgroup_release() already does for objcgs: have
> css_release() add the css to a lockless list and queue an irq_work,
> which queues css->destroy_work on cgroup_release_wq as before.
> llist_add() and irq_work_queue() are safe in any context, including NMI.
> The release work runs one interrupt later; nothing else changes.
>
> The deadlock was found while developing a sched_ext scheduler

This is useful, but

> and the
> analysis, the reproducer and this patch were prepared with the help of
> Claude (Anthropic's AI coding assistant). I reviewed the change and the
> test results myself.

I think this part should not be part of the changelog (better to put
it under --- line).

> Suggested-by: Roman Gushchin <roman.gushchin@linux.dev>
> Fixes: af92793e52c3 ("slab: Introduce kmalloc_nolock() and kfree_nolock().")
> Signed-off-by: Mohamed Bekheira <moha.bekh.pro@gmail.com>
> ---

Personally I don't really enjoy reading AI written changelog
as it tends to be unnecessarily verbose and less readable.

But this is not too bad.

FWIW, the approach and code looks correct to me, so feel free to add:
Acked-by: Harry Yoo (Meta) <harry@kernel.org>

Sashiko's comment on v2 (to avoid making the struct larger)
seems worth addressing, though.

-- 
Cheers,
Harry / Hyeonggon

