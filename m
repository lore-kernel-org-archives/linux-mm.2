Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 32D31606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 02:14:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l6RlGokQ
Received: by kanga.kvack.org (Postfix)
	id BDCCD6B05B3; Tue,  8 Dec 2026 21:14:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BB4C76B05B4; Tue,  8 Dec 2026 21:14:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AF0E66B05B9; Tue,  8 Dec 2026 21:14:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 78D6B6B05B3
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:14:24 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id B4ADF1C335F
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:14:23 +0000 (UTC)
X-FDA: 85522825206.03.0680A73
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf06.hostedemail.com (Postfix) with ESMTP id 15013180009
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:14:21 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=l6RlGokQ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796782462;
	b=tFjAUHGzuqQKMzHxUEiVID+ONBPHoPU/7II+Sgho+h8kv5UCNRHB4l/EuQQmqz+iDrY8b7
	qSi13X84p6UQ8PFinCiR61n4t06TQk269SN1NdhrDULM90n4Nf94DYccJ0xx8ExEWwWoe6
	uXSKA+rG0B3lKL2mb7ozbxm9bu+KnLA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796782462;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=s800ez49R90SPXPCN69P2NFuGDQv9AOOsYSsL3kAMiw=;
	b=v9uLFJ5PoezVejrRwI5NWs+YfENHR/1jXM+KkwwzIQI6+QjE5zd6Mj8WmSESzb2neKXnEJ
	mAb45G7c0V8B5380P+suFBVG08oXT5nWFeU989OonVUGRbnpeIbOm4vpDvAHghO3ETRrHF
	NgnmNwRpXAIp5XKRye8hUb66PZLVt9w=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=l6RlGokQ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A2FA9601F1;
	Wed,  9 Dec 2026 02:14:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0BE91F0092B;
	Wed,  9 Dec 2026 02:14:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796782461;
	bh=s800ez49R90SPXPCN69P2NFuGDQv9AOOsYSsL3kAMiw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=l6RlGokQL18ONlSWTH6AmZ+509JjPyQWFWmTYWL9JqdFrCSyrybAHTa0lHvKxBYs3
	 NZs3U8HdUQUady0CJIlFkMJnFPFrp7B/ST0MTGkhqSgFKUU12U16ZPG1k0b3CV9yu4
	 +uJn/I5PDp8pnQ/2vZDp+94Z6xaho682tYE6Qz/bQqta5/wqDtlktebJR2LRMZhoPL
	 D6J90wKzOcRc+rmBpN+zmnMuYE3Xb6uI0CJ5htG006tiej5+aQK5NDhwAGW58jG/zF
	 yeL4Ywst936LvPexDWa3tFzaRweBb3BaQl3LOJ35vRQzgFV/25ppgOqiP18ksHKxF7
	 cEhZ3VDua1zVQ==
Message-ID: <sashiko-outbox-257840@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/4] memcg: cache whole pages in the per-CPU objcg
 stock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Down" <chris@chrisdown.name>, "Johannes Weiner" <hannes@cmpxchg.org>, "Michal
 Hocko" <mhocko@kernel.org>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "Tejun Heo" <tj@kernel.org>, =?utf-8?b?TWljaGFsIEtvdXRuw70=?= <mkoutny@suse.com>, "Muchun
 Song" <muchun.song@linux.dev>, "Harry Yoo" <harry@kernel.org>, "Shuah Khan" <shuah@kernel.org>, "Shuah
 Khan" <skhan@linuxfoundation.org>, linux-mm@kvack.org, "Joshua Hahn" <joshua.hahnjy@gmail.com>, "Vlastimil
 Babka" <vbabka@kernel.org>, kernel-team@meta.com
In-Reply-To: <070c84d893a085c73515f258fc8db1bad04be3b7.1796765404.git.chris@chrisdown.name>
References: <cover.1796765403.git.chris@chrisdown.name>
 <070c84d893a085c73515f258fc8db1bad04be3b7.1796765404.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 02:14:20 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 7fgfuikbfgbs6qyomd6g88kfp8e6e5dh
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 15013180009
X-HE-Tag: 1796782461-131661
X-HE-Meta: U2FsdGVkX19uiExmjj59CDIyB7ASTEdxLk+UuyEW3zFzwkLnvQpl1WQjMAYtCuKiy9XetGOrBpLsMvE5EYDmDhC9V6vr5DW0fJuRSg/rCqGG9Tf2ss9YszNTMuUy6sJovNKvyjF/u9sS3ivALBVkmuVDvGDPf4VumSmB74F1A8tm3sxOU/WDIWB4U5Dv8+B2ZgM6pYrqA8voSahvXpE1tnIkOULO4r+s9vIM7G78CpJzZ00u7OzH5SuXlF/u1jL5Z+U8OIVodc5iPoLsv0RW5LA1nSC5YcM3cqkwQ1cIx7ipj8Q762uAWpWzCyh8vhdqtgDUTnRcX7lhReoAt7U6Y0YpCUvmDBS8Zi+fUQ3ekgPYKk2Gd2SIooHo/bCsiMW1gV83FVUqWNLfx/ItXy2r/l21E46UwVsU/cK6DHX97/OBSOgPtwQ93dtp0A4kaj6UBFUvps+j2chplQSQ3m/XQGAP8BesAb6y6LbOjS2IG0DBrvmBTqvciae+RDljbe3MvrBbPD8gBCIGe3VUUjLJHZtZRhWf3NDetU7GYQfMp+keESVuzMRICZyPEwR0dnuTPwr4PEAiUR9nb28+tlzgHAJvYYkuWSW9MN8kYr/sZMo5DRuYoLw7DEe+3ZU0fpbQ9VJ8eOYiesbKExRZ98yP58rFGpNcsV3LKTqKEy8dbgEF3N0AxxMQAvLGMTJnyLIWKdPrCE8SCEEkmU6AbyjPW72xRttPdq6Xwzo5YT/1unU951M1495rt/b1+HqaT5NDy+9zYf0C/9cN6Qu+SKdZLRLuZlolR6/0KALHj4OyE+gZb4T6Y4G3sJREPn123imT6G3hf82XitR0zbUZJRCwuwo7mUbF3wYD75jL9Bo8azWpB3Zgjrwnn+AL8LYZyU0/BQn7Y/P2CDksp/K8GeuFLzKuVeCjBY7FsB31mbfQ3+N0tfhXr2pkXQkIICx+LzFpaNVt6uAQGPAyPyNuP4L
 fxaEQDP4
 8P1dqaFOWBSHl7JPxuTBXDRNMsx0FmUPeYgdtlvBt4/mh3qvRotxGYLcsi5OodM2JZ0LDTYxt0+bwvCcQG0InXR5Cc2C54iQ3uAVHffwueR0pu1d/aLtCz5BkOCdiO+0+mVbkJPiUJfXj/KbBgzcA8gIIFCl4vlDrcrno/Tf7Ac9HMucy4dhakPeqLWysEKCQVh3YrfKjqICaIzyyNDVxh4jNGmJU7j7Tgw71CBvQ5n5Ctgivllp+BY12tY0ZILdJOSODAHQSKwteA7fNSZG29s1dj8zmdMlVAjM4DCiMocEjOLu+umTDdqdFYq0hVHrakJ8RdhlUxa8UujvGhCTwgxkl+EExONkFyvFIK5EkpyN2TtyldkauIuQKP3sPrYArKGxwq54dcY1inhW7Sh68QJK49SuDYldq/kCxdmuYJzEvoqIOYRqMXWc722ZJKtd8gqFXJ5Ylb0ddk0T16AWNfaHzHBmC8OgI7jtDSn5wC8y3lCoj/I0YStCzg/ab7rjJwoeTNLbetu3lrkMIim+9b7tSEe3vbyN1XuJdmNOBaTom/FslVLRq0RIrx0T8ti/2Qn4B+zONTnqJ7yc94Mo/ttgLVBP8qTEtkkEQWNIBPoUh3MzvYzx1EOz/RYWVRj7PdjLDMThFXyBtAX9bXXh2lBssIWoWuNG/qrZoBy+1ZGZBtPiPne/IhEzpSGqSQNpCAeEigJ45mDLwRd786ws3vXouW3sJH9vZEJjGNKWK1We6+XXd+UDGJOsNb6dexOukgtKceaLAPctxV8at/lJmwGDVvTggpH2vsqZ9D2lzXQqN4sjX9mUwZU47Tifclz8W6kYq
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm: __refill_obj_stock() slot eviction bypasses memcg_stock
  to page counters
- [Low] mm: unsynchronized percpu_ref_is_dying() calls on objcg->refcnt
--

commit f1eb0a2abc1a252719109066e2c7ff8a59482fc7
Author: Chris Down <chris@chrisdown.name>

memcg: cache whole pages in the per-CPU objcg stock

This commit adds a per-slot nr_pages[] array to struct obj_stock_pcp so
the per-CPU objcg stock can retain up to 32 whole pages per slot instead
of uncharging them immediately on free, and checks percpu_ref_is_dying()
so offlined objcgs do not retain cached whole pages.

> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index b2bbc1c0fef8c..770153e99a480 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c

[ ... ]

> @@ -3525,20 +3539,18 @@ static void drain_obj_stock_slot(struct obj_stock=
_pcp *stock, int i)
>  	if (!old)
>  		return;
> =20
> -	if (stock->nr_bytes[i]) {
> -		unsigned int nr_pages =3D stock->nr_bytes[i] >> PAGE_SHIFT;
> -		unsigned int nr_bytes =3D stock->nr_bytes[i] & (PAGE_SIZE - 1);
> -
> -		if (nr_pages) {
> -			struct mem_cgroup *memcg;
> +	if (stock->nr_pages[i]) {
> +		struct mem_cgroup *memcg;
> =20
> -			memcg =3D get_mem_cgroup_from_objcg(old);
> +		memcg =3D get_mem_cgroup_from_objcg(old);
> =20
> -			memcg_uncharge_kmem(memcg, nr_pages);
> +		memcg_uncharge_kmem(memcg, stock->nr_pages[i]);
> =20
> -			css_put(&memcg->css);
> -		}
> +		css_put(&memcg->css);
> +		WRITE_ONCE(stock->nr_pages[i], 0);
> +	}

[Severity: Medium]
When __refill_obj_stock() evicts a slot via drain_obj_stock_slot(),
should those cached whole pages be demoted to memcg_stock via
obj_cgroup_uncharge_pages() instead of uncharged directly through
memcg_uncharge_kmem()?

Previously, freeing paths pushed whole pages into per-CPU memcg_stock
via obj_cgroup_uncharge_pages() -> refill_stock(), so evicted obj_stock
slots rarely held whole pages.  Now slots retain up to 32 whole pages,
so evictions routinely hit memcg_uncharge_kmem() under obj_stock.lock.

When a CPU touches more than NR_OBJ_STOCK (5) active objcgs (for example
6-7 cgroups, or 1-2 cgroups spanning several NUMA nodes), each eviction
causes cross-CPU atomic RMW contention on ancestor page counters and
leaves memcg_stock empty so later allocations also miss consume_stock().

Full-drain callers of drain_obj_stock() still need memcg_uncharge_kmem()
because drain_all_stock() drains memcg_stock first, whereas hot-path
eviction in __refill_obj_stock() can call obj_cgroup_uncharge_pages()
under obj_stock.lock just as it already does when trimming above 32.

[ ... ]

> @@ -3582,6 +3594,15 @@ static bool obj_stock_flush_required(struct obj_st=
ock_pcp *stock,
>  		objcg =3D READ_ONCE(stock->cached[i]);
>  		if (!objcg)
>  			continue;
> +		/*
> +		 * Offlining reparents objcgs before draining, so the memcg
> +		 * check below cannot find pages cached for a dying one.
> +		 */
> +		if (READ_ONCE(stock->nr_pages[i]) &&
> +		    percpu_ref_is_dying(&objcg->refcnt)) {
> +			flush =3D true;
> +			break;
> +		}

[Severity: Low]
Can percpu_ref_is_dying() here and in __refill_obj_stock() race with
percpu_ref teardown and trigger KCSAN data-race reports?

percpu_ref_is_dying() does an unmarked read of ref->percpu_count_ptr and
requires caller synchronization between init and exit.  Because
obj_stock_flush_required() holds only rcu_read_lock() with no objcg
reference, the owning CPU can run percpu_ref_exit() concurrently:

CPU0                              CPU1
obj_stock_flush_required()
  rcu_read_lock()
  objcg =3D READ_ONCE(cached[i])
                                  drain_obj_stock_slot()
                                    obj_cgroup_put(old)
                                      obj_cgroup_release()
                                        percpu_ref_exit(ref)
                                        kfree_rcu(objcg, rcu)
  percpu_ref_is_dying(&objcg->refcnt)  <-- post-exit / data race

Both sites also call percpu_ref_is_dying() concurrently with
percpu_ref_kill() in memcg_reparent_objcgs() and __percpu_ref_exit() in
percpu_ref_call_confirm_rcu(), whose plain write of
__PERCPU_REF_ATOMIC_DEAD triggers KCSAN even with CONFIG_KCSAN_PERMISSIVE=
=3Dy.

Tracking the dying state via a READ_ONCE()/WRITE_ONCE() flag on struct
obj_cgroup, or deferring percpu_ref_exit() to an RCU callback with
marked accesses, would avoid both the KCSAN reports and the post-exit
call.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796765403.gi=
t.chris@chrisdown.name?part=3D3

