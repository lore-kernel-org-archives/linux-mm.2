Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 92168606A682
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 20:43:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nLAQxT7/
Received: by kanga.kvack.org (Postfix)
	id EC6266B05B0; Tue, 29 Dec 2026 15:43:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E76FC6B05B2; Tue, 29 Dec 2026 15:43:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D65A46B05B3; Tue, 29 Dec 2026 15:43:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id ABF8A6B05B0
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 15:43:45 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 021AB80A5B
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 20:43:44 +0000 (UTC)
X-FDA: 85598196810.23.999A20E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id 3421540011
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 20:43:43 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="nLAQxT7/";
	spf=pass (imf12.hostedemail.com: domain of roman@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=roman@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798577023;
	b=tzDCM7s+qzyIR0Buh3E2r1Mo9BhPxkyhhUk5/cIthZulnLMJaNkchrwT2eXpNJjlGIbaXL
	/231JeHGw/dYX+St0T/bIhquCmxO1cCtFc/slBBW4EPFlKdoErk1yzBYL+xJQeHGLz3E0f
	O0f0wCMU9KKyHdXwYKJWiIwcrHez/Ws=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798577023;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Nj9wk7DtCYqXaeYGe6ZB0ghrqjjHJe2We0HywaafVmc=;
	b=zG1PykD+pa3fq+Dt7exCugIXmMRu9UcUOaYSx7Q3zPUxrffFZZTVNd++0d6+N3g3FKSIOw
	hCOW9uR/wDRFLODrWJz+xj6pPH86nfIgoKldERjzo+aIZjpXwFthcAt08HatT++x9a7rKp
	YtcN6iJc3NjcnDgGT9Wf5cSm5MYnJv0=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="nLAQxT7/";
	spf=pass (imf12.hostedemail.com: domain of roman@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=roman@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 643D244129;
	Tue, 29 Dec 2026 20:43:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10DE21F000DA;
	Tue, 29 Dec 2026 20:43:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798577022;
	bh=Nj9wk7DtCYqXaeYGe6ZB0ghrqjjHJe2We0HywaafVmc=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=nLAQxT7/VAUBKkJJrsdGqwNqM+x2mvYbQ2b0etbjEBBQ8N2B7koQcNrU9BTksTtI5
	 4cs2ratqlwor3JptaEXxbza5J2VNIisOFw32LKHqwU7BtcBFBNm9Dm5EkDHxbFtlur
	 gdFyxbjYffE2yJIAgPw2HotsvnVuLIr5XovOThezgUsodNE4jUnHQycGqQ5fV48zPL
	 CuVuklteqQhmTsXIjKCwyJv4NNT8gmDL/PbAH5lM5A7S9CigwRBI5NFj0ZJx3kPBx+
	 CCrjG0AznHutHTyOiGbq7XNUms6w7v4fz9sFYLmVLdBovlMQ8bSMfCU8TCABUXcU7Q
	 tCQJBX2bu4iPg==
From: Roman Gushchin <roman@kernel.org>
To: Mohamed Bekheira <moha.bekh.pro@gmail.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>,  Michal Hocko <mhocko@kernel.org>,
  Roman Gushchin <roman.gushchin@linux.dev>,  Shakeel Butt
 <shakeel.butt@linux.dev>,  Andrew Morton <akpm@linux-foundation.org>,
  Muchun Song <muchun.song@linux.dev>,  Vlastimil Babka
 <vbabka@kernel.org>,  Harry Yoo <harry@kernel.org>,  Hao Li
 <hao.li@linux.dev>,  Alexei Starovoitov <ast@kernel.org>,  Tejun Heo
 <tj@kernel.org>,  cgroups@vger.kernel.org,  linux-mm@kvack.org,
  bpf@vger.kernel.org,  sched-ext@lists.linux.dev,
  linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/1] mm: memcg: do not drop stock references from
 kmalloc_nolock()
In-Reply-To: <20261229154955.141199-2-moha.bekh.pro@gmail.com> (Mohamed
	Bekheira's message of "Tue, 29 Dec 2026 16:49:55 +0100")
References: <20261229154955.141199-1-moha.bekh.pro@gmail.com>
	<20261229154955.141199-2-moha.bekh.pro@gmail.com>
User-Agent: mu4e 1.14.2; emacs 30.2
Date: Tue, 29 Dec 2026 20:43:41 +0000
Message-ID: <7ia48q17stqa.fsf@castle.c.googlers.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Stat-Signature: gn3mzypamgsudhwby4itgnbzf8j39njy
X-Rspam-User:
X-Rspamd-Queue-Id: 3421540011
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798577023-556177
X-HE-Meta: U2FsdGVkX1+bUCVKAHZ5J6+F43drLSGb5MgPy9TpKVZq5jIQ+yVqDBmce00J4QYPh025TGcMToi/3CvMq/E2RQs1ZkYt6d47T++HCS4viBl2a/i2i1kTc/NAiD11bcKJjZtPny0pcvKio0jIlnvgOa65Uf9MLrzNSqRu2dbAmBSwfZLYrKsNCLyt/IITuZIAyUrjl1I9gqYfWVeApJGzHiZg/IxwNpwEI+aG6BF+3FbKJ4ivfNISkwsZ22f6YS/fnao2AJTrXkrn7CTPYNAWvHnE92vxri9A8TutDZqj1rXiFRE0SqyKtC3mG/Vk4Jp9RrSY71P5H9w+rMWnptPEAnMIfEZZjvwbteGoH8Ni9KikugDItjbKyuLHCRcgH+oRvtSxHB6o76ymN/1hJ++1vjlJLJzzsH2E87xpg7fBszsJMfd6spUs839tI9a/cJdxdo1ZHpLHB2AkJ0+/9mGtrnq/iv+eLyD1XGxUxg50qwylwBBgUyK70KdyTY/8X7eO43/cbV+ql/BYMgFwraWnnuINcPnaxocpNs0RkzhJo8/R+vGY6Lpv35izT4rd7HlTVfhG3L1P4NxHAKZ1chLYUJLDOxC2TMSN6G+e/Yb/suQNW6mf6cMPUdit3HblRPBV/gAX/SCWApliJUhWufU25dZhVkVCMN6piyYoPHEsPRWDZC93vdYcTiIXb1jxZRG6HZVFS5xrnrSWtGA91nz0GBAxsuchCr7Dsm1foIclawkWHjH8G1zTZHCaOmX5lF1c74XvH1BO6hVxEy8pR5Iva6u5AnzgWolyb0ct4S5rIsAclyLMl7H2yGHUeuOR659AHJEquqRsLJkvguK23hskAhzeTJG8RdOdx6c0Etf8xKsUOxQU8gsNXSsqr6/8i14xeKwoFVsV45RTPitC/Xsv8rGEOc3OnlZriiwJ5rLGKkLdCq+34U8vhgNffJ91ymMWa7JbZUchiKNsQrfL6wN
 CWarAPxB
 3I3oVr/zws9B+xUCc4PMqijXR+rb2j30t2H0oesbjWU6YC8k51C5PmL+zs5fIAX01DiXF9Fxezd5mjJJKmUCzuWJ5EMnBUVphzQXuT3LVxWB5NLVEpX0GWWIcOGfhNo0zFU1+9+k/DLnYFzEZLYlq3I8pEDsokOkrXVdzvhfjanl4Iu0lspGoYPfoOTX+3lW4159+ptY0S2z6S5iHIbp9I94aryWTM1KAqGRMbsGSXCsp+6II8NcKeTQ8lI7B7WcFkKhOXeMVfokjToCtmX9/ECro0espq8QIQZvwlrZb9ybfDScoLfygc6VrL/kkbPUq2tTWPVXcWRSpNee2TF/6z2iL//Foo+iLpnyxVIPBEA76+JGv81zNq8ANhCSQUvlSfhR1hqaRzGxx1OTUN2YG9g1o5s2sxki0atliBxD8nBOnwgCoI5gQhOuZhHoDfvjtS3LkhU1LQTle79m1/Alf7kSUyuvrGBn/qLsKvnNvjhfRfqfHYftPZx5BuYiQ7mvPNTFV5LAzYv3XWpbAYWfCw7nZYyj6YcTrospFqxM+WcW94QA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Mohamed Bekheira <moha.bekh.pro@gmail.com> writes:

> kmalloc_nolock() is meant to be callable from any context, including
> with a raw spinlock held. BPF uses it for local storage, so it runs from
> sched_ext callbacks and from tracepoints with a runqueue lock held, and
> charges the map's memory cgroup through __memcg_slab_post_alloc_hook().
>
> That charge can end up dropping a css reference that is the last one of
> an offline memcg. When the per-CPU objcg stock gets a new slot,
> __refill_obj_stock() may uncharge whole pages, and
> obj_cgroup_uncharge_pages() hands them to refill_stock(). If the memcg
> is not cached in the per-CPU memcg stock and there is no free slot,
> refill_stock() evicts another memcg from its slot and drops the stock's
> css reference to it. A memcg that went offline while it still had live
> sockets (a container that exits) can be pinned only by that stock slot,
> since its socket memory is charged and uncharged through the stock after
> rmdir. The css_put() then releases it, and css_release() queues
> css->destroy_work, which wakes up a worker: try_to_wake_up() takes the
> runqueue lock of another CPU while this CPU holds its own.
>
> This deadlocked a 24-CPU host (v7.3.7, where the eviction goes through
> drain_stock()) running a sched_ext scheduler whose ops.running() creates
> task local storage, with Docker containers being started and stopped.
> CPU 16 holds its rq lock:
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
> sockets in the memcg stock of its CPU. In a 4-CPU lockdep VM running
> mainline, this gives on the first trigger:
>
>   WARNING: possible circular locking dependency detected
>   memcg_nolock/119 is trying to acquire lock:
>    (&pool->lock){-.-.}-{2:2}, at: __queue_work+0x10e/0x800
>   but task is already holding lock:
>    (&rq->__lock){-.-.}-{2:2}, at: raw_spin_rq_lock_nested+0x28/0xc0
>   [...]
>    __queue_work+0x10e/0x800
>    queue_work_on+0x61/0xc0
>    css_put+0x11d/0x130
>    __refill_obj_stock+0xec/0x3e0
>    __memcg_slab_post_alloc_hook+0x4a8/0x6f0
>    __kmalloc_nolock_noprof+0x5bc/0x660
>    [...]
>    bpf_task_storage_get+0xaf/0xc0
>    bpf_prog_2d1adad092bd89be_mnl_switch+0x81/0xa8
>    bpf_trace_run4+0x205/0x4d0
>    __schedule+0x921/0x1d60
>
> (refill_stock() is inlined into __refill_obj_stock() and tail-calls
> css_put() on the evicted memcg), and the CPU then hangs in
> try_to_wake_up() (RCU stall).
>
> try_charge_memcg() already avoids refilling the memcg stock when
> spinning is not allowed. Do the same on the uncharge side:
>
> - obj_cgroup_uncharge_pages() gets an allow_spinning argument. When
>   spinning is not allowed, it does not touch the memcg stock and
>   uncharges the page counters directly, and it looks up the memcg under
>   RCU instead of taking and dropping a css reference.
>
> - __refill_obj_stock() does not evict another objcg from the objcg stock
>   when spinning is not allowed, because drain_obj_stock_slot() drops an
>   objcg reference and a css reference of its own. It falls back to
>   objcg->nr_charged_bytes, as when the stock lock cannot be taken.
>
> - The flag comes from the slab allocation flags in
>   __memcg_slab_post_alloc_hook() and from kfree_nolock() through
>   memcg_slab_free_hook().
>
> The deadlock was found while developing a sched_ext scheduler, and the
> analysis, the reproducer and this patch were prepared with the help of
> Claude (Anthropic's AI coding assistant). I reviewed the change and the
> test results myself.
>
> Fixes: af92793e52c3 ("slab: Introduce kmalloc_nolock() and kfree_nolock().")
> Signed-off-by: Mohamed Bekheira <moha.bekh.pro@gmail.com>

Thank you for the report and reproducer!

Good catch! But I believe a better fix would be something like
what ac6615d926a5 ("mm/memcontrol: defer obj_cgroup_release() to
irq_work") does applied to css_release().

Thanks!

