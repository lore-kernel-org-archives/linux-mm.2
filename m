Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C9B25606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 21:05:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=m4PeCuYQ
Received: by kanga.kvack.org (Postfix)
	id D238C6B05B1; Wed,  9 Dec 2026 16:05:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CAE0D6B05B2; Wed,  9 Dec 2026 16:05:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B736F6B05B4; Wed,  9 Dec 2026 16:05:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 85FF46B05B1
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:05:26 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 83C92A0589
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:05:25 +0000 (UTC)
X-FDA: 85525675410.24.9462218
Received: from mta1.migadu.com (out-55.mta1.migadu.com [95.215.58.55])
	by imf18.hostedemail.com (Postfix) with ESMTP id 0AA361C0009
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:05:22 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=m4PeCuYQ;
	spf=pass (imf18.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.55 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796850323;
	b=Q4uBkp/OvWgbOgcKmWp1U/dBUadpbxOD3VLIpOj4tmAL5lCUtvdOlfn4/ohUG5RCdMfwWf
	4hw0ChQ5yhDm5vHtWOFujOqxGjNI0s+9hcTwpNeT5I+vepRwA0QKJN/TLzxqro7hMdgWZg
	OpkDUv5gnejmXSaCMnkmvNsN+O178Lw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796850323;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+tv0SLeslTUIPFqsfpJwMpe/ki89JGzSAg4WnWKbuRM=;
	b=1HFqz53tnk1TbIYWe5WQ5hcBR/hmWRSF00uHhNwFpUgKdOqurZSXjDNQ9KoSiJRdT3aL0v
	DkDU88DSbpo/Nf44XsgTOVpro+qIeK9+bBN137tElUILADjXQdRXj47M0s3qG82ErdC/It
	5PcjZLwKqYJ4drIFOhTizTvPlLbWLxY=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=m4PeCuYQ;
	spf=pass (imf18.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.55 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=FLgk3sTp5eu3UBFXPJqzvx8KjCxt4QYUb5T9KELYu/Q=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796850321; v=1; x=1797455121;
 b=m4PeCuYQceN21R9xc2ziNamNcAyU1KBp+z6ccNt6RhxBHUB4zakCZ+Lhv4FRMic76OQxp8T5
 a24UR8K2fFXk5W0kX6IoNY+T1nMgOmGcEB97tfgDQehUvWmaBRIHQb8Qzy4OUAlLtiwjBK5f2Ig
 Mac/csDn/FIRsQqPAcgWc790=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 0a455a39489ad112;
	Wed, 09 Dec 2026 21:05:19 +0000
X-Mizu-Trace-ID: 0a455a39489ad112
X-Migadu-Flow: FLOW_OUT
Date: Wed, 9 Dec 2026 13:05:14 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: sashiko-reviews@lists.linux.dev
Cc: Chris Down <chris@chrisdown.name>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	Tejun Heo <tj@kernel.org>, Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>, 
	Muchun Song <muchun.song@linux.dev>, Harry Yoo <harry@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, linux-mm@kvack.org, Joshua Hahn <joshua.hahnjy@gmail.com>, 
	Vlastimil Babka <vbabka@kernel.org>, kernel-team@meta.com
Subject: Re: [PATCH v2 3/4] memcg: cache whole pages in the per-CPU objcg
 stock
Message-ID: <axnB4hWDxDTRhhU2@linux.dev>
References: <cover.1796765403.git.chris@chrisdown.name>
 <070c84d893a085c73515f258fc8db1bad04be3b7.1796765404.git.chris@chrisdown.name>
 <sashiko-outbox-257840@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-257840@kernel.org>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 0AA361C0009
X-Stat-Signature: tqrbxpgfm4h4kh7zpkw4geknr84j774g
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796850322-981221
X-HE-Meta: U2FsdGVkX19BTL5ojO2fxvHZb05YcQcvjWrjkIkOkEkChsAftLMLyCGRXCGvAjic/m4iFdyKaBue+pZ6CWU7aRzopsiZOL2JRtaI6zUcX5/pzzBI5sEjrCg9VwhDnWPpcF2npWCh5gUtdgf6XkG9oStcOl0sk0tU8CSgrHqM+CvartduJrVEru8J1E+TtTc6qeI4kXr93z4WygWC3GQHD2hoBV1hALw1IOvJHpl8+i5ObbugpfZQeEDyfLjM0F5uidN2YOoU3Shxe0X++4ctMvwOq6d8+KZbxFdqaixbaaDEqWyVAa+XfEouLYvGMnWgVspmjzIL6LP2M5/2Dj403QUweGB+DHO7DEvSDV+EyrDqSs/P5JrpY+EV3uahbuBJHaKmpRK4dSBrsHJXp6O4l0H0lGAozbMbGyyfyllRLRaIofxEkXPaOz1Fd3T1CSqFIxftBkfx6Mk7FGkEz/u3yi35+0tmYyXKyKy2huZBkEt9tcBZPadM8rR1cUl7O3SXg0f18NP+kQRDulZRQLZB7rPr/t2zWPeJmfYGoDzNmJPV54nAWpo2z3ZfabqxD7O9vu0ErjoCAPlSaRMvLz9/J0PCzgjQLl9esf4R6/xCrn/Ap/CbhRrvd0aK4MSyJ16FPTsTOErlD5cSYa1VFuhylgdatkiycnso2yFvwbXLuJqkxMvClBdiwlolyTO4RYIEKtFv72KhC4ZZjuJW/Fk2tJLboHZt7/eZ1T4ndNvMDlpgVAhLVly2Zwe+/i7k1n8wkEpHlAibbrfFKkcy8NinmOl8gNG5AQCdaQd8kHKmDACPQaEwUqYD1qbu23B1eJ6dpJk6rVk441hpoqKAvOHNoKdiNkBIV68prwJ6LBmx+5Tdy2cJVoJpJRCb+ggZ91pb+uiQQ31WEVpZH9c4VM6LZMA+pY2pNM21UHuoHQ39VOaZjPkD7PJUYQALZzX33dBsYpIx4o/W3Zh+3OHaqUk
 MnLYhX2I
 xhIo0bucVItFmShJHo2CLtac6Y7GhzpKNicpfvC4ZuHHr8MVMS6fANkc9SUrUnRRmPzribmBC9Rj8XU+k7pW+pXeSjnbxPlwA0mVQWe2t3cVI8nzsS0RzEma80RRdGykXwY9514jY7ELg4/g0/u1fQO+QsC4B0Kc6C9H5zoodPUVnqu0JrYWHJS+0dfJZcXriOSFq+hJgP4PQY6Fewl6WSFD71Ss4aYft0xI+Xlq8rDNoA7rRYFydbQnhSQfxERhNgyYFlrH/NGrQJdF4q/cmYX+m7U2sGI/vdckR7hqBj1ixu1sAK0DwHNyp/DGeM5goQZIPo0sLTbIBMPqJaXs8BqdKCTcd+r8zHbNmH30JabAJpMUv/kR9u9BGlqikLzEp9fu5sry2QLJatXquhEBTqbCdRjMu6bG45NkK625siuajBKBjcR+j6DIA1IKbY3jDn0FBOnr+biQHstlJ0J0/rotOKI3xXteOQlCLLhNRSeFxud1Ep53FMtjmW1ZFgr/AkHj9knn1yMLcwTTlVfcayGNSmdyJYJcwwVvUbFvHQ2uFjuniB+ORsKbRMj8loFPfJRnq/MeqpzU9jyR/jv1xbvGl+WT785DrjLhxa1QqEX1kCtPoxyxwYhJGkKtBLv1noxv9Gitw2hBJez1dD7tY1uCMyPluGQzlRIKm
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 02:14:20AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] mm: __refill_obj_stock() slot eviction bypasses memcg_stock
>   to page counters
> - [Low] mm: unsynchronized percpu_ref_is_dying() calls on objcg->refcnt
> --
> 
> commit f1eb0a2abc1a252719109066e2c7ff8a59482fc7
> Author: Chris Down <chris@chrisdown.name>
> 
> memcg: cache whole pages in the per-CPU objcg stock
> 
> This commit adds a per-slot nr_pages[] array to struct obj_stock_pcp so
> the per-CPU objcg stock can retain up to 32 whole pages per slot instead
> of uncharging them immediately on free, and checks percpu_ref_is_dying()
> so offlined objcgs do not retain cached whole pages.
> 
> > diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> > index b2bbc1c0fef8c..770153e99a480 100644
> > --- a/mm/memcontrol.c
> > +++ b/mm/memcontrol.c
> 
> [ ... ]
> 
> > @@ -3525,20 +3539,18 @@ static void drain_obj_stock_slot(struct obj_stock_pcp *stock, int i)
> >  	if (!old)
> >  		return;
> >  
> > -	if (stock->nr_bytes[i]) {
> > -		unsigned int nr_pages = stock->nr_bytes[i] >> PAGE_SHIFT;
> > -		unsigned int nr_bytes = stock->nr_bytes[i] & (PAGE_SIZE - 1);
> > -
> > -		if (nr_pages) {
> > -			struct mem_cgroup *memcg;
> > +	if (stock->nr_pages[i]) {
> > +		struct mem_cgroup *memcg;
> >  
> > -			memcg = get_mem_cgroup_from_objcg(old);
> > +		memcg = get_mem_cgroup_from_objcg(old);
> >  
> > -			memcg_uncharge_kmem(memcg, nr_pages);
> > +		memcg_uncharge_kmem(memcg, stock->nr_pages[i]);
> >  
> > -			css_put(&memcg->css);
> > -		}
> > +		css_put(&memcg->css);
> > +		WRITE_ONCE(stock->nr_pages[i], 0);
> > +	}
> 
> [Severity: Medium]
> When __refill_obj_stock() evicts a slot via drain_obj_stock_slot(),
> should those cached whole pages be demoted to memcg_stock via
> obj_cgroup_uncharge_pages() instead of uncharged directly through
> memcg_uncharge_kmem()?
> 
> Previously, freeing paths pushed whole pages into per-CPU memcg_stock
> via obj_cgroup_uncharge_pages() -> refill_stock(), so evicted obj_stock
> slots rarely held whole pages.  Now slots retain up to 32 whole pages,
> so evictions routinely hit memcg_uncharge_kmem() under obj_stock.lock.

Draining should be rare, so I don't see this much an issue.

> 
> When a CPU touches more than NR_OBJ_STOCK (5) active objcgs (for example
> 6-7 cgroups, or 1-2 cgroups spanning several NUMA nodes), each eviction
> causes cross-CPU atomic RMW contention on ancestor page counters and
> leaves memcg_stock empty so later allocations also miss consume_stock().
> 
> Full-drain callers of drain_obj_stock() still need memcg_uncharge_kmem()
> because drain_all_stock() drains memcg_stock first, whereas hot-path
> eviction in __refill_obj_stock() can call obj_cgroup_uncharge_pages()
> under obj_stock.lock just as it already does when trimming above 32.
> 
> [ ... ]
> 
> > @@ -3582,6 +3594,15 @@ static bool obj_stock_flush_required(struct obj_stock_pcp *stock,
> >  		objcg = READ_ONCE(stock->cached[i]);
> >  		if (!objcg)
> >  			continue;
> > +		/*
> > +		 * Offlining reparents objcgs before draining, so the memcg
> > +		 * check below cannot find pages cached for a dying one.
> > +		 */
> > +		if (READ_ONCE(stock->nr_pages[i]) &&
> > +		    percpu_ref_is_dying(&objcg->refcnt)) {
> > +			flush = true;
> > +			break;
> > +		}
> 
> [Severity: Low]
> Can percpu_ref_is_dying() here and in __refill_obj_stock() race with
> percpu_ref teardown and trigger KCSAN data-race reports?
> 
> percpu_ref_is_dying() does an unmarked read of ref->percpu_count_ptr and
> requires caller synchronization between init and exit.  Because
> obj_stock_flush_required() holds only rcu_read_lock() with no objcg
> reference, the owning CPU can run percpu_ref_exit() concurrently:
> 
> CPU0                              CPU1
> obj_stock_flush_required()
>   rcu_read_lock()
>   objcg = READ_ONCE(cached[i])
>                                   drain_obj_stock_slot()
>                                     obj_cgroup_put(old)
>                                       obj_cgroup_release()
>                                         percpu_ref_exit(ref)
>                                         kfree_rcu(objcg, rcu)
>   percpu_ref_is_dying(&objcg->refcnt)  <-- post-exit / data race
> 
> Both sites also call percpu_ref_is_dying() concurrently with
> percpu_ref_kill() in memcg_reparent_objcgs() and __percpu_ref_exit() in
> percpu_ref_call_confirm_rcu(), whose plain write of
> __PERCPU_REF_ATOMIC_DEAD triggers KCSAN even with CONFIG_KCSAN_PERMISSIVE=y.
> 
> Tracking the dying state via a READ_ONCE()/WRITE_ONCE() flag on struct
> obj_cgroup, or deferring percpu_ref_exit() to an RCU callback with
> marked accesses, would avoid both the KCSAN reports and the post-exit
> call.

If AI can reproduce this using KCSAN then sure, we can add
READ_ONCE()/WRITE_ONCE() but I don't see this as a blocking point.

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/cover.1796765403.git.chris@chrisdown.name?part=3
> 

