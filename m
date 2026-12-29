Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CF8BB606A682
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 23:48:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xxj0M81v
Received: by kanga.kvack.org (Postfix)
	id BA1B96B00EF; Tue, 29 Dec 2026 18:48:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B524F6B05B0; Tue, 29 Dec 2026 18:48:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A40B76B05B1; Tue, 29 Dec 2026 18:48:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 784DA6B00EF
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 18:48:35 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id DBF0740A3D
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 23:48:34 +0000 (UTC)
X-FDA: 85598662548.29.ADBEC6C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id 351A540007
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 23:48:33 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Xxj0M81v;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798588113;
	b=rrlzO2trfYWFKBUXuUiiUzZcJoAg1gWObFhBKfVIzqNiqi0Ar+9E3WYA4PcJXSqSjZDrLh
	6BH+d5M1BvW5soFWe4zsfkhb5btQze+fP1pGrJoFHGydJg3z8quPCaADovKREPmKYW/kQ3
	nXUPpCDNdkN0FtYrXlh2AFBs3DUXDiA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798588113;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=G8S7Oznklk+6Doq4gbhywxnWDF2mD5+pghWmqc8xYlE=;
	b=odq0uXQutSgGqa4OoIggY6mWIuA7o3zCWUuulRvU2jHV9gYDUU4x9bAofQIzT41XAPWAvz
	vtP6U3UPH+eUMgPrMNteYYmFrTT3wQVrHv+t1rxA9CqDxaSQe8GcBF3zyf2JaH2vSbG8NL
	I66PRIojaJBg3IwFBZODRmMrgUlUL4I=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Xxj0M81v;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7830942F4D;
	Tue, 29 Dec 2026 23:48:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE8EF1F000DA;
	Tue, 29 Dec 2026 23:48:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798588112;
	bh=G8S7Oznklk+6Doq4gbhywxnWDF2mD5+pghWmqc8xYlE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Xxj0M81vP6qHiIQxbhVLw/CW4utR3oDRL5gVZPzUrSLJdC8LCsR7vBy+YpATGPF4N
	 5OIIwbKtNdYEbJ5sB9ib6tXoVKXu9igpaz3MWOgvco4VtGFjY0ETbXAfs10xDs35g7
	 oETiUR4xuattQQ+3t4niBH0HkBx6k4lY9fBIwMwSCfE3F4N8dQCAEMTEdtZ5jGbHX2
	 RtIXn6AIgqjJ85/6z6JlpWtEQg9ltxaWjBlS+kVKALGmjUsBysnwqigMVnZikMe3PW
	 baEPZ2BhyALantKW+/ixNVtKZee7R9/Cy2WmEMq4yT7MmIMCP0akO9KynvUbbWNXag
	 YV9VVcp79mnVg==
Date: Tue, 29 Dec 2026 23:48:30 +0000
From: Harry Yoo <harry@kernel.org>
To: Roman Gushchin <roman@kernel.org>
Cc: Mohamed Bekheira <moha.bekh.pro@gmail.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, Muchun Song <muchun.song@linux.dev>, 
	Vlastimil Babka <vbabka@kernel.org>, Hao Li <hao.li@linux.dev>, Alexei Starovoitov <ast@kernel.org>, 
	Tejun Heo <tj@kernel.org>, cgroups@vger.kernel.org, linux-mm@kvack.org, bpf@vger.kernel.org, 
	sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/1] mm: memcg: do not drop stock references from
 kmalloc_nolock()
Message-ID: <azRFy6hiKdhv5LKI@kernel.org>
References: <20261229154955.141199-1-moha.bekh.pro@gmail.com>
 <20261229154955.141199-2-moha.bekh.pro@gmail.com>
 <7ia48q17stqa.fsf@castle.c.googlers.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <7ia48q17stqa.fsf@castle.c.googlers.com>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: bfw1f6uwrbzhgnkpgdpgt6eqfmg117iw
X-Rspamd-Queue-Id: 351A540007
X-HE-Tag: 1798588113-830752
X-HE-Meta: U2FsdGVkX18mChHjzC6caaKkS73RGo2+3EBDDlUdi1tUL0KDH55Cr7H5TjuQIietfJdCuzug5cwhRa2fKw/clWHUazZ9P9zfF6QlKlF5pUyuEjUApgED4OzZ3xygiu68JNa3KOWcc5bNSgP5+YRJyHC3du7Lzq3mvFDurcqaVHue5BqmybHqKI1FqN878Z5omcLmhAVKIylaxVV25Itrht4aQOJaJo0mk/jsQ1SyAvB6qSce/srXXo7UyJcBuWQUlFHn0slsYWQ5okeW/c32PeSQZ0AL9YLWPT0oIozGWkWxQHgenXqvHSJrJxeWQpRyv5AOUbdUHJLWTA+lAQMNVr6VNsQg4ijt66rbRfIgZNh/hok7Rj7ov6KaC55ZRdSfFVuoaIFoYkINJZfx8vHOFuTbaIl8efMqNBbsX0yuemcVmUuq3draGfePk3ntJBUY+G731NuAO8fmVLMhdxgEzI9f9+Xkl5bZubJN83dDesFnli1lLp7E6mGIh4ojhdj0r4eStfjvDWw/C1UezL2AB2RHrq/IOphrhW7J8weOMlAVVCxbXz/3oJyJuVR3XJFE2tw8gnTsVSLVaReS0z1c8xS7YT7XNuw9Jrilxd/UHoxS0xpbbfAGRftHAAN4tzoqsYmz8wfEIT+evz5kYgA7Bj4fJykpXJH11wEMKgpG/pXaDYchcajQpgIEDcmGkXijKhvpGyeMuTqQh9DIgMwJ6h1FOBkYKdNaafgCJsrWwXjgDOdBCFlQcVeUnRhvWto1PfJePmYyuHpEIBoQEzvhyLipjnsZ4+UiMx2EBlmly3BbOEgBZ2qkvAC5NhDw88ptKHx+epT9IH8KTwTSLDa1EC8qL2KtC3PyI8maLZCnUb43aWJXmHGPX/ll+CHeHoVfaugYjsFpJ4nygIrL16i6iY81PiRPH4VMjOwZV3wWw0XLBo1br0VZ+x4rpOlT8Cex36csPtbYA50qOpvMq6U
 oGxTOPDk
 lArVSNHCg00p7qRUURHmZGZdf1lmKo88U2+pkXSaCMPiih3om4t9PLaK1xNoeWTyiXvLiVgBU/aoQ/VHe43+y9srZrXO5ZYnX4TKgfB7jwytt4JfRlA0w3ObfuMR0Se+61sTdDKRmTXcsuW08YgpBLbSEpeHu3z/Wls3sms8OsYpdfchSRXjXTodk5qvO908pRCTUlXWaTGR0aTjGobQWHXXu/Fhm6QoMQ7iooIfcTIs1NcVhX57UNDDsE9lyfQ1E4xhfWB+JekA+Wted0UzvrEMK6D/H9axRXFseEYrRHHuiYg57DrN367zInrDr9/KaCM6hlVViI2u6YghVy9r6q6kNU98mn1vsKhSo1Shucbq3+api00TzatnW4IPsL31RaiSua6xuyQQcSlOhNqiOOCS+eJainsQPYwTHdE+pBhOiVUvO2I3rTY91WMVwVpSSFAKaHx3WoVllVxeawBZya0BHES0ct4kuhZSvxpw37wbrPw8b8QX8M1hg3R5p2r8e66OEpJMd0MjuifmHW/2nhd1u/5LZP2eXvOP82EB8KpQD44n6B21PT2HP/qQupNHb4ZHv05p1z/YWnMeJ6r4zCSPH0jzcfSFHeFI28kwmtxAQZdrbo3fy5p8x6w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 29, 2026 at 08:43:41PM +0000, Roman Gushchin wrote:
> Mohamed Bekheira <moha.bekh.pro@gmail.com> writes:
> 
> > kmalloc_nolock() is meant to be callable from any context, including
> > with a raw spinlock held. BPF uses it for local storage, so it runs from
> > sched_ext callbacks and from tracepoints with a runqueue lock held, and
> > charges the map's memory cgroup through __memcg_slab_post_alloc_hook().
> >
> > That charge can end up dropping a css reference that is the last one of
> > an offline memcg. When the per-CPU objcg stock gets a new slot,
> > __refill_obj_stock() may uncharge whole pages, and
> > obj_cgroup_uncharge_pages() hands them to refill_stock(). If the memcg
> > is not cached in the per-CPU memcg stock and there is no free slot,
> > refill_stock() evicts another memcg from its slot and drops the stock's
> > css reference to it. A memcg that went offline while it still had live
> > sockets (a container that exits) can be pinned only by that stock slot,
> > since its socket memory is charged and uncharged through the stock after
> > rmdir. The css_put() then releases it, and css_release() queues
> > css->destroy_work, which wakes up a worker: try_to_wake_up() takes the
> > runqueue lock of another CPU while this CPU holds its own.
> >
> > This deadlocked a 24-CPU host (v7.3.7, where the eviction goes through
> > drain_stock()) running a sched_ext scheduler whose ops.running() creates
> > task local storage, with Docker containers being started and stopped.
> > CPU 16 holds its rq lock:
> >
> >   raw_spin_rq_lock_nested+0x27/0xb0
> >   try_to_wake_up+0x261/0x860
> >   __queue_work+0x191/0x5c0
> >   queue_work_on+0x91/0xb0
> >   drain_stock+0xaa/0xb0
> >   refill_stock+0xb3/0x1d0
> >   obj_cgroup_uncharge_pages+0x47/0xe0
> >   __memcg_slab_post_alloc_hook+0x405/0x540
> >   __kmalloc_nolock_noprof+0x473/0x4c0
> >   _kmalloc_nolock_noprof+0x4b/0x70
> >   bpf_map_kmalloc_nolock+0x46/0x80
> >   bpf_selem_alloc+0x6e/0x250
> >   bpf_local_storage_update+0x3d0/0x6a0
> >   bpf_task_storage_get+0xb8/0xd0
> >   bpf_prog_a8bff38abf6f14c2_aegis_running+0x1e9/0x13a8
> >   bpf__sched_ext_ops_running+0x4c/0xac
> >   scx_start_task_running+0x10a/0x130
> >   set_next_task_scx+0x189/0x230
> >   __pick_next_task+0x1b1/0x230
> >   __schedule+0x155/0x17c0
> >
> > while CPU 15, holding its own rq lock, waits for CPU 16's in
> > ops.dispatch() -> scx_bpf_dsq_move_to_local() -> switch_rq_lock(), and
> > other CPUs pile up behind both.
> >
> > The same path can be hit without sched_ext: a tp_btf/sched_switch
> > program that creates task storage, with offline memcgs pinned by
> > sockets in the memcg stock of its CPU. In a 4-CPU lockdep VM running
> > mainline, this gives on the first trigger:
> >
> >   WARNING: possible circular locking dependency detected
> >   memcg_nolock/119 is trying to acquire lock:
> >    (&pool->lock){-.-.}-{2:2}, at: __queue_work+0x10e/0x800
> >   but task is already holding lock:
> >    (&rq->__lock){-.-.}-{2:2}, at: raw_spin_rq_lock_nested+0x28/0xc0
> >   [...]
> >    __queue_work+0x10e/0x800
> >    queue_work_on+0x61/0xc0
> >    css_put+0x11d/0x130
> >    __refill_obj_stock+0xec/0x3e0
> >    __memcg_slab_post_alloc_hook+0x4a8/0x6f0
> >    __kmalloc_nolock_noprof+0x5bc/0x660
> >    [...]
> >    bpf_task_storage_get+0xaf/0xc0
> >    bpf_prog_2d1adad092bd89be_mnl_switch+0x81/0xa8
> >    bpf_trace_run4+0x205/0x4d0
> >    __schedule+0x921/0x1d60
> >
> > (refill_stock() is inlined into __refill_obj_stock() and tail-calls
> > css_put() on the evicted memcg), and the CPU then hangs in
> > try_to_wake_up() (RCU stall).
> >
> > try_charge_memcg() already avoids refilling the memcg stock when
> > spinning is not allowed. Do the same on the uncharge side:
> >
> > - obj_cgroup_uncharge_pages() gets an allow_spinning argument. When
> >   spinning is not allowed, it does not touch the memcg stock and
> >   uncharges the page counters directly, and it looks up the memcg under
> >   RCU instead of taking and dropping a css reference.
> >
> > - __refill_obj_stock() does not evict another objcg from the objcg stock
> >   when spinning is not allowed, because drain_obj_stock_slot() drops an
> >   objcg reference and a css reference of its own. It falls back to
> >   objcg->nr_charged_bytes, as when the stock lock cannot be taken.
> >
> > - The flag comes from the slab allocation flags in
> >   __memcg_slab_post_alloc_hook() and from kfree_nolock() through
> >   memcg_slab_free_hook().
> >
> > The deadlock was found while developing a sched_ext scheduler, and the
> > analysis, the reproducer and this patch were prepared with the help of
> > Claude (Anthropic's AI coding assistant). I reviewed the change and the
> > test results myself.
> >
> > Fixes: af92793e52c3 ("slab: Introduce kmalloc_nolock() and kfree_nolock().")
> > Signed-off-by: Mohamed Bekheira <moha.bekh.pro@gmail.com>
> 
> Thank you for the report and reproducer!
> 
> Good catch! But I believe a better fix would be something like
> what ac6615d926a5 ("mm/memcontrol: defer obj_cgroup_release() to
> irq_work") does applied to css_release().

Agreed, teaching the code 'is it okay to drop reference' complicates
things a bit too much and that was why I switched the approach from
the RFC.

> Thanks!

-- 
Cheers,
Harry / Hyeonggon

