Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 26C55606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 19:06:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ieF8Wh4H
Received: by kanga.kvack.org (Postfix)
	id 361926B05B5; Wed, 30 Dec 2026 14:06:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 339F36B05B6; Wed, 30 Dec 2026 14:06:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 24F036B05B7; Wed, 30 Dec 2026 14:06:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 084D46B05B5
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 14:06:46 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 7DE86A849C
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:06:45 +0000 (UTC)
X-FDA: 85601581170.14.8FDBA18
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id BDDD52001B
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:06:43 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ieF8Wh4H;
	spf=pass (imf03.hostedemail.com: domain of roman@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=roman@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798657603;
	b=yL+mNF5HnZfuuVOciTyyyhqnhIgYPxnL/e+/9N8foTDKWomDYuk+WaOP+Ri4ceyEYp6/G5
	zW+x801qxb5ZSOMwjF31hdQaTRoF7hhS488/04/H0fFMbALGi35p514ltwqT0so3PDiAj2
	V2iKVYHIeuc+nPcyI4+wHiadYBQwBlQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798657603;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pdPNMlHDVC0sUgPVG9Foxt9j9kxuzm4G2F4XD964FXk=;
	b=Hlglowc3ofopItdY33xscd2VQULh2+mo/ICCLjlQ951Y6QHIWP60YT5ZoqhdXBDqyAtXbX
	6MRLetmekaVvzhHmLbQsUelIVxZfh0NfqEp/oeOXNIFPuoHhdHNue3W/vAUz0/c8xnkyqw
	opgI8I7/+oO60TDD6yGTaewhwrDMS6Q=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ieF8Wh4H;
	spf=pass (imf03.hostedemail.com: domain of roman@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=roman@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DAA524472C;
	Wed, 30 Dec 2026 19:06:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 891A01F000DE;
	Wed, 30 Dec 2026 19:06:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798657602;
	bh=pdPNMlHDVC0sUgPVG9Foxt9j9kxuzm4G2F4XD964FXk=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=ieF8Wh4HDvskaTkroyctZXNVY3EEtcU1PWJgfdegisVXOUyaIG6TPNMZ3gh19e9Zb
	 z5aLAJ3k8vYBHByABAPhh8EM6amA6f8fto8Ay/cHmQqsfD0yg6hlObHIMchcxfASy7
	 6wSJgGIv/qFa9WteURCEsO9eL9GOsHvA4AvM87c8XiUYNBNZJsE/J1i+KgeIpoF0oH
	 aNj3pYtqEYL8q/aIcZcX915YIK6NpkCGBAz0PYbz+zRImEy/v58Fh3cXvViMsXa7Id
	 xOTd3DoN1QGktzsHgMH60ArB0Cc/jyweEnNLc7OMWGajeGZc5YpLvsmHeNvq8Iaafp
	 tawCVLeThuHRA==
From: Roman Gushchin <roman@kernel.org>
To: Mohamed Bekheira <moha.bekh.pro@gmail.com>
Cc: Tejun Heo <tj@kernel.org>,  Johannes Weiner <hannes@cmpxchg.org>,
  Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>,  Roman Gushchin
 <roman.gushchin@linux.dev>,  Michal Hocko <mhocko@kernel.org>,  Shakeel
 Butt <shakeel.butt@linux.dev>,  Andrew Morton <akpm@linux-foundation.org>,
  Muchun Song <muchun.song@linux.dev>,  Vlastimil Babka
 <vbabka@kernel.org>,  Harry Yoo <harry@kernel.org>,  Hao Li
 <hao.li@linux.dev>,  Alexei Starovoitov <ast@kernel.org>,
  cgroups@vger.kernel.org,  linux-mm@kvack.org,  bpf@vger.kernel.org,
  sched-ext@lists.linux.dev,  linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] cgroup: queue css release work from irq_work
In-Reply-To: <20261230135934.77825-1-moha.bekh.pro@gmail.com> (Mohamed
	Bekheira's message of "Wed, 30 Dec 2026 14:59:34 +0100")
References: <20261229214205.389094-1-moha.bekh.pro@gmail.com>
	<20261230135934.77825-1-moha.bekh.pro@gmail.com>
User-Agent: mu4e 1.14.2; emacs 30.2
Date: Wed, 30 Dec 2026 19:06:42 +0000
Message-ID: <7ia48q1637wd.fsf@castle.c.googlers.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: BDDD52001B
X-Rspam-User:
X-Stat-Signature: b7pt3kdud1qjwih37ccdnfx63kh6s9gx
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798657603-992993
X-HE-Meta: U2FsdGVkX18GSa1dbiNkEN/PpPZ+BDECZzTWS/TyKfDOEE/sHD3UWqYn24dchW8fengxnQrodg6cf/I6weAFT3AKQn77NynIeA+1QPXh496WwRzUtVnYjhliXxKFCIjC+2tje+fUIsqjVPNPh2xVoU1g5E2C1N2799hZqJINWQeUPIDG3qQ7kL7w1H9RdTTY4kQTbD1tBBimpkJnTI54Y4LDTXSwpq4akloPwU5VYJH7EhC8jMfR+4uRKmRlmcM+HC3ZelI/PItzBq4Q5cAjrHJgjhinnn4xrGYgjmLBpDx5y3VdIjOQwrjjh475JC5V58+4ZY7S0tB0oA69PmFtQeoN1GSMrfOCJP/b1S4aNQ5eKZLjPAA7AvT9o6YZthg7N4V9KJk+pzFhqXi5W7Rw64cx6pfZ+C8EajK1hiDormTvqRo+3zWjismFvdqnENt+a9agUsWl5HBHUWpM28pMWeqMUq0HJugV2M08n75hrp5m0OFRD98QLY2AmOAU/cNC3ywnLrUvjOlF9qoYaFOGtP2jZoUSwqZumXWyYrt73p4qBC6x4nZ7tKQJ7e1o6gH/SGayk86MOWcCDw1SbM9LZvbiuSzaZCdEQ8Wv4eCkPnDyGfy/6h/IjG/xeQyuW6tOl7h5EIGLR/47zGzKPUsxTu0LA3DMFTls9QF0+80WqvBmLN6QzS7GhfyeXC1MejvRsic2hDEFwGu8jB+0bzs1YqsIOF8biPNbAPx7sRk6sGjV67GSmUBLWxbBX64GE1KbYlQaT+Fdzs1IHGv2ZTyAMCGJO7h2ajpH0HYJqCf6j62UMt1sXhQXGJrQgxEQfoopQ2GaVN7HHpswnc0CA2CGlhjMLP4CO73FDmHaUAXk2kSH2jjL9QK/2qbOjRzxl6SH+OX1ikEJawx/kO8Dc2tLoTarAoqslJMKW57xI2PLNaxEvr5qdCSDlKJwFK0ZhQ3kGwTzAqhOvIh8V0rGWJ+
 lBEHVXx/
 Zior6RTf+gR/PQhpiE/Rl5fxrhsW0CGjPBb9ejpAU2GP9sZ7o0IkW6gImuVioIWF2PXVnbKLxZl25e8eHbk4CC+HVWXn4Etp3CwdiBAC9VJKM+6/B+TFaZWVP34nX0VR0HaYutUTmPGpCDWPUWoaTCnpqNZijNs1RW5hzeubDiB0kU2RO17cLhlaM64OCa8N5ZT6hYXGDcEnSDNiWMz2WGHRlZ8pSHTavkv81LcoVhajkOLxSxVKbeWl0xbUNFQG+JQF9tNChhPnDOshUGMDS9roq4TKlxtJI5gmbTirmA8JDQYBZvp/aZYdsaOGr7EaKhSV5fN/XNQs4ZSw+aHhL4Iu3SuWpeIzg/XkXHWaDkQPecB+p8OyxKZLrCFq6H0PaxBt8NXoUIGDhFavMwhFghmi+N+r8rmiGqKhd+zz2B2f/8HUe9fijAfugQSX7unqCsqkf72Vp9wSyUq/cKTMo1ihVM2MUzhAm4DzAyleaV7fBYs6KmFGLr0/sz7/S6QGoE3Gq5hiaK2MEmK5cMcrivpbjJ5tvZKm4izT92plAQzvtnOUEjXHGz4BF3VXkYJLGQyE9
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Mohamed Bekheira <moha.bekh.pro@gmail.com> writes:

> kmalloc_nolock() can be called with a raw spinlock held. BPF local
> storage uses it, so it runs from sched_ext callbacks and tracepoints
> with a runqueue lock held, and charges the map's memcg there.
>
> That charge can drop the last reference of an offline memcg: when the
> per-CPU memcg stock is full, refill_stock() evicts another memcg with
> drain_stock(), which calls css_put(). An offline memcg can be pinned
> only by that stock, for example after a container exits with live
> sockets. css_release() then queues css->destroy_work, and waking the
> worker takes another CPU's runqueue lock while this CPU holds its own.
>
> This deadlocked a 24-CPU host running a sched_ext scheduler that creates
> task local storage in ops.running(), while Docker containers were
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
>   [...]
>   bpf_task_storage_get+0xb8/0xd0
>   bpf_prog_a8bff38abf6f14c2_aegis_running+0x1e9/0x13a8
>   [...]
>   __schedule+0x155/0x17c0
>
> and CPU 15, holding its own rq lock, waits for CPU 16's in
> ops.dispatch().
>
> sched_ext is not needed: a tp_btf/sched_switch program that creates
> task storage gives, in a 4-CPU lockdep VM, on the first trigger:
>
>   WARNING: possible circular locking dependency detected
>   memcg_nolock/114 is trying to acquire lock:
>    (&pool->lock){-.-.}-{2:2}, at: __queue_work+0x110/0x780
>   but task is already holding lock:
>    (&rq->__lock){-.-.}-{2:2}, at: raw_spin_rq_lock_nested+0x28/0xc0
>
> followed by an RCU stall in try_to_wake_up().
>
> Any css_put() from such a context can hit this, not only the memcg
> stocks. Do what obj_cgroup_release() does: css_release() adds the css to
> a lockless list and queues an irq_work, which queues css->destroy_work
> on cgroup_release_wq as before. llist_add() and irq_work_queue() are
> safe in any context. release_node shares storage with destroy_work,
> which is only set up after the css has been taken off the list.
>
> Suggested-by: Roman Gushchin <roman.gushchin@linux.dev>
> Fixes: af92793e52c3 ("slab: Introduce kmalloc_nolock() and kfree_nolock().")
> Acked-by: Harry Yoo (Meta) <harry@kernel.org>
> Signed-off-by: Mohamed Bekheira <moha.bekh.pro@gmail.com>

Acked-by: Roman Gushchin <roman@kernel.org>

Thanks!

