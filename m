Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8CDAE606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 04:30:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UevKSpeo
Received: by kanga.kvack.org (Postfix)
	id 71F9E6B05B5; Tue,  8 Dec 2026 23:30:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6D0116B05B6; Tue,  8 Dec 2026 23:30:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5EB486B05B7; Tue,  8 Dec 2026 23:30:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 264CD6B05B5
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 23:30:48 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id D3D801A02D3
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:30:46 +0000 (UTC)
X-FDA: 85523168892.27.7787953
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf07.hostedemail.com (Postfix) with ESMTP id 3568F4000E
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:30:45 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UevKSpeo;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796790645;
	b=Xcqyki+Ej111uXsEd6ul6HQjvIjvEcbEopsT1sBSXQWrfJn9LuQA67i1qSAyx4uYSs0MuK
	DnlorGjMQNMCQCaUR+KxBq4NCEfZEKWb9DGSfcCb/TE3316Fy17YSlAFPOPc4NjolC0b6p
	vvdPGI/QrcSdJgwuxK2TMCpcjkfGLbo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796790645;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Ehn5y7iHbaCIp47EDxdLxXUvwO+YqeqoDxI6Cld+PYk=;
	b=RDx0bnDnLSu4kYThKC24F0BCC/PnRcdz4k5jHeCfaFlP3REds0ETypcouMEdApTA/Qky7x
	3QSSMrnWw4hTUBMPfVqQVvtHNU07E396l0sbXten1Eky6YBBzRJqf5Q1MGOuuuHfUZTzCm
	A/PL+ebEEzC/rfKAJVwZKkH9zcQ+vgg=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UevKSpeo;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B04C360A5E;
	Wed,  9 Dec 2026 04:30:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FCA21F0092B;
	Wed,  9 Dec 2026 04:30:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796790644;
	bh=Ehn5y7iHbaCIp47EDxdLxXUvwO+YqeqoDxI6Cld+PYk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UevKSpeouUNLIxDq4OPu48RYPx2ErlwE/e8NSAl6wzrQ+xtIHgBxiEg/bq+HYr+Dr
	 yabrxyXpmE1clxI6X/jscOwlFsVYv1G2v4wDQSehOTg3vL6Zz6Ip3EwsF3D1RvOMDk
	 4/eBW6l4uOYvSfenIWogDjHMhQYmCLe1h7RwyUuYAJp2QqACTeQoQ9W6b75gBaisIS
	 uviN0kUrjfcmX0k1iw625t447FFWPZBeOg4dAG7l3wxVvJ3Sr/PEoSIwUSP1CKQm9q
	 z4nWMwKlSazbVJwo1ksGaaH7RxxLs+k2gZPG0m2X/XjUG3bCSjcsAOwDcEzW2oa6wj
	 G41F2WWeL7y2w==
Message-ID: <sashiko-outbox-258040@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm: page_alloc: support __GFP_ACCOUNT in the bulk
 allocator
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Down" <chris@chrisdown.name>, "Johannes Weiner" <hannes@cmpxchg.org>, "Michal
 Hocko" <mhocko@kernel.org>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Andrew Morton" <akpm@linux-foundation.org>, "Vlastimil
 Babka" <vbabka@kernel.org>
Cc: "Muchun Song" <muchun.song@linux.dev>, "Harry Yoo" <harry@kernel.org>, "Suren
 Baghdasaryan" <surenb@google.com>, "Michal Hocko" <mhocko@suse.com>, "Brendan
 Jackman" <brendan.jackman@linux.dev>, "Zi Yan" <ziy@nvidia.com>, linux-mm@kvack.org, axboe@kernel.dk, urezki@gmail.com, willy@infradead.org, kernel-team@meta.com, tj@kernel.org, mkoutny@suse.com
In-Reply-To: <6343f6e1254d75be39b27e612af5845b4a951ad5.1796704193.git.chris@chrisdown.name>
References: <6343f6e1254d75be39b27e612af5845b4a951ad5.1796704193.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 04:30:43 +0000
X-Stat-Signature: p57nrgk5u1fxnwsgwedz65hheg4tpfs5
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 3568F4000E
X-Rspamd-Server: rspam01
X-HE-Tag: 1796790645-708667
X-HE-Meta: U2FsdGVkX18qoNotiAQq+AdANVablWAne0iZOx4NRyjKgGZUh76rySJf20GbKTwYca9oDPqW0+079wT8+sQJC3/Pzulxae86enOe28cOZ3kO6oi/4kzy/OlvP8FLt5WF5O0MfdGCbS7UzlcsqOZUwJNG0MgxdXkMBIqimDNYGv+U+LtO5u9ZzV+o0Wb3+Skr0TVY3o+eO+26DTdxGnkkW3L9LJHC2JCB3m2turbd2VkBiTTOtLzCEf7LQSeSuF5CjVj0Ptr5NdLU79qC6Ztee99QBRn7YqYrnlUD5gyXGs51QexziEhU+vbz7hcee7LUzxiIRwFTCwE2D9Zt69T3wR6dPxEz/PI5Fnnwv24+LvZmNhRUVfF1dOPNgm9BAS769afmj0ZXfgSITVyO9g5OxhgBDJAo5tcd1hhAP0gMv/mCXGEsQ5I6IoJJXkQmNMmDtRnJfnzz0FNl0f1urxaKfo007B4zLYwFMNR5ToupYqx+pHcFVR/0a+NcauraccJXqIHHO5nux4pwDDNSDgomIVEHDlMlU5rvnkAyZ6hMuWv2mObVIYWMdhvxPvRyuM6rLaKLekPNlJA4BcQD7tCGN+hR9Eu/IMQdkwbsih1hwK/Kd55+h6NCkSFbNY/ZLdD7wv/6eN1kMg4MWuju3oMu23L8CUDACCNqx245E2IqKDOEvPD5e7YT/mlvRCp4o7ShakaWrPluebDMStXHAbsYiHK1K06PyR8enchlzLlct97WYsolSEnDUZAD9HuQ5WPVUxspKiqPOR6w71MS0JmnfUapPUDUxkGaXrUet/ehKcGEwWtB1C+u2zen3MOfj3Hxi5QcKGMkRGDGSA2KcZYOapp1AS8UXV1JMgq4dOQTXQsQvJ8Fy/0BmQsxyF0q9O6vexHGd5u6bSulc0QE5OAsltycytT/b3memMUS9orvGk3T1dqvRQnc74yrXaqAj/kTm5Kgrfc8egUtGQ5EGcW
 MRhcjV1Z
 5l5qznCYsDnzj6QVv+vKkX21ZN8eD6iL3Svhxyx+ql1vFqOZ7xY22U/cxXf7yqCQ/YONRkqmXUyT6FD9MZu3u+h33fqTysyyyiySPvG7g0uXmw7s/CwiAXZq0c3ADeXtvvMFC3k2RJAdTrH07MAuULdRpKf6K6fUqppw1Yj6aGofyAJJTA+pQU7eVrKLFDxGQ5v4yNbBSPbxrmCv5vXT0vfRFCQOUexgRt8oPL36gmKvhn7HYjaDThNSuDKn2aXKa1tvG1dsCjalG0GFioiOQKA8UM735k057lGjZzWEmzplDFrLK91yatX6okcYA33iijJ5KcWZNuO9KLNIbSki3kD8XJuNDKfMD8IItL8Z8bgmRqSt5pfgXStG+1CfpIn79ZS6/8y8kdZkTj7iOtzJNRKv639kDol0wkxWKltOBc7WYFJ4QDapCyna8/2r9Px3dJZdOKbdHKrSUI9rABRYE+dyeuR43/ldWf6NpxSDhizMHUHaWzdWAmyqb9Sz4ZWpqA1vS8oRjah7wpIVbWPte0xz/HGA+RpniRtHjWBo9YgKGYYkYM2EHRsSvJfN7oxE3yzYinTRhgtUy/hehH5ldAC4sWEPRGzq76f3okv3G3oLPGcPi6p1N+aQZBqhJT9LzPzFgtD5++j7Zgj4MIOh/mOUtUuNzMgYc60tJVATecCz3r3Xjo1iwB/I6LGsbDZ3TnKG3e1Jtwye9dOarwsh9Ng0rLt1Ki4j5D6Eg/pYvw+lds5bsVi9QcOZGKJUD4Fq8nS33ITJcUMwfAb32GH/JsnRfn1aBTdthf4CZ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] mm: memcg: use-after-free on borrowed objcg in
  __memcg_kmem_charge_bulk()
- [Medium] mm: memcg: bulk charge bypasses per-CPU stocks for batches of
  50+ pages
- [Medium] mm: memcg: failed bulk charge retries reclaim and
  drain_all_stock()
- [Medium] mm: BULK_ACCOUNT_MAX_PAGES in alloc_pages_bulk_noprof()
  ignores PAGE_SIZE
- [Medium] mm: alloc_pages_bulk_noprof() holds pcp lock while zeroing up
  to 512 pages
--

commit 307a98f9b5ea3871c090ccf3835f0b0c399e159d
Author: Chris Down <chris@chrisdown.name>

mm: page_alloc: support __GFP_ACCOUNT in the bulk allocator

This commit adds __GFP_ACCOUNT support to alloc_pages_bulk_noprof() by
allocating up to 512 order-0 pages and charging them afterwards via a new
__memcg_kmem_charge_bulk() helper.

> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index d47c1d98282ec..de6be3856a28a 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c
> @@ -3375,6 +3375,47 @@ void __memcg_kmem_uncharge_page(struct page *page,=
 int order)
>  	obj_cgroup_put(objcg);
>  }
> =20
> +/**
> + * __memcg_kmem_charge_bulk: charge an array of order-0 kmem pages
> + * @pages: pages to charge
> + * @nr_pages: number of pages in @pages
> + * @gfp: reclaim mode
> + *
> + * Returns the number of pages that were charged, counted from the start=
 of
> + * @pages. The caller has to free the rest.
> + */
> +unsigned int __memcg_kmem_charge_bulk(struct page **pages,
> +				      unsigned int nr_pages, gfp_t gfp)
> +{
> +	gfp_t batch_gfp =3D (gfp & ~(__GFP_NOFAIL | __GFP_HIGH)) | __GFP_NORETR=
Y;

[Severity: Medium]
Does adding __GFP_NORETRY to batch_gfp actually prevent the batch charge
from retrying?

In try_charge_memcg(), the stock drain and retry path runs before the
__GFP_NORETRY check:

mm/memcontrol.c:try_charge_memcg() {
	...
	if (!drained) {
		drain_all_stock(mem_over_limit);
		drained =3D true;
		goto retry;
	}

	if (gfp_mask & __GFP_NORETRY)
		goto nomem;
	...
}

When a cgroup is at memory.max with fewer than nr_pages reclaimable, the
failed batch charge runs two full direct reclaim scans, a cross-CPU
drain_all_stock(), and logs two MEMCG_MAX events before returning -ENOMEM.
The single-page fallback loop then repeats direct reclaim,
drain_all_stock(), and MEMCG_MAX events while holding up to 512 uncharged
pages, amplifying latency and contradicting the commit message's claim that
the batch charge does not retry and preserves existing reclaim behaviour.

> +	struct obj_cgroup *objcg;
> +	unsigned int i;
> +
> +	objcg =3D current_obj_cgroup();
> +	if (!objcg || obj_cgroup_is_root(objcg))
> +		return nr_pages;
> +
> +	/* The objcg stock takes the number of bytes as an unsigned int */
> +	if (nr_pages <=3D UINT_MAX >> PAGE_SHIFT &&
> +	    !obj_cgroup_charge(objcg, batch_gfp, nr_pages << PAGE_SHIFT)) {

[Severity: Medium]
Does charging the entire batch in one obj_cgroup_charge() call bypass both
per-CPU charge stocks for batches of 50 or more pages?

__consume_obj_stock() rejects requests without partial consumption when
nr_pages exceeds OBJ_STOCK_PAGES_HIGH (32).  In consume_stock(), batches
larger than MEMCG_CHARGE_BATCH (64), such as vmalloc's 100-page requests,
are rejected unconditionally.  For 50 to 64 pages, freeing pages one by one
flushes 17-page chunks from obj_stock into refill_stock(), which overflows
MEMCG_STOCK_HIGH (64) and resets memcg_stock to MEMCG_STOCK_LOW (32),
leaving it at 32 or 49 in steady state so consume_stock() also misses every
time.

Compared to the previous single-page charging path, repeated alloc/free
cycles of 50+ pages now execute global page_counter_try_charge() and
page_counter_uncharge() atomics up the cgroup hierarchy on every cycle,
causing cacheline contention across CPUs.

> +		obj_cgroup_get_many(objcg, nr_pages);
> +		for (i =3D 0; i < nr_pages; i++)
> +			page_set_objcg(pages[i], objcg);
> +		return nr_pages;
> +	}

[Severity: High]
Can objcg be freed while obj_cgroup_charge() blocks, leading to a
use-after-free or NULL pointer dereference in obj_cgroup_get_many()?

current_obj_cgroup() returns a borrowed pointer kept alive only by
current->objcg in task context.  When obj_cgroup_charge() blocks in direct
reclaim or synchronous memory.high throttling (memcg_enforce_high()),
another CPU can migrate the task and remove the old cgroup, and a nested
accounted allocation during reclaim can drop the last reference:

CPU0                                    CPU1
__memcg_kmem_charge_bulk()
  objcg =3D current_obj_cgroup()
  obj_cgroup_charge(objcg, ...)
    ... (blocks in reclaim / high)
                                        mem_cgroup_kmem_attach()
                                          set CURRENT_OBJCG_UPDATE_FLAG
                                        rmdir old cgroup -> offline & free
    nested __GFP_ACCOUNT alloc
      current_obj_cgroup()
        current_objcg_update()
          xchg(&current->objcg, NULL)
          obj_cgroup_put(old)
            obj_cgroup_release()
              percpu_ref_exit(&refcnt)
              kfree_rcu(objcg, rcu)
  obj_cgroup_get_many(objcg, nr_pages)  <-- NULL deref / use-after-free

percpu_ref_exit() frees and zeroes ref->data, so percpu_ref_get_many()
dereferences ref->data->count on NULL (or accesses freed objcg after an RCU
grace period), and page_set_objcg() then installs the dangling pointer into
pages[i]->memcg_data.  Pinning objcg with obj_cgroup_get() before calling
obj_cgroup_charge() and releasing it on failure would prevent this.

[ ... ]

> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index aa1ed599c7c6b..51108e1ce179a 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c
> @@ -5187,6 +5187,12 @@ static inline bool prepare_alloc_pages(gfp_t gfp_m=
ask, unsigned int order,
>  	return true;
>  }
> =20
> +/*
> + * A __GFP_ACCOUNT batch is allocated under the pcp lock and only charge=
d once
> + * it is complete, so it can't be arbitrarily large.
> + */
> +#define BULK_ACCOUNT_MAX_PAGES	512

[Severity: Medium]
Should BULK_ACCOUNT_MAX_PAGES scale with PAGE_SIZE rather than being fixed
at 512 pages?

On 64 KiB page kernels (arm64, ppc64), 512 pages is 32 MiB (and 128 MiB on
256 KiB kernels) of uncharged, non-reclaimable memory pinned in
page_array[] for the entire duration of direct reclaim and OOM handling in
__memcg_kmem_charge_bulk().  Callers such as io_region_allocate_pages() and
virtiovf_add_migration_pages() can reach the full 512-page cap per thread,
allowing concurrent threads to transiently hold N * 32 MiB outside
memory.max.  Using a byte-based cap such as max(1UL, SZ_2M >> PAGE_SHIFT)
would keep the pre-charge bound consistent across page sizes.

[ ... ]

> @@ -5238,10 +5245,6 @@ unsigned long alloc_pages_bulk_noprof(gfp_t gfp, i=
nt preferred_nid,
>  	if (unlikely(nr_pages - nr_populated =3D=3D 0))
>  		goto out;
> =20
> -	/* Bulk allocator does not support memcg accounting. */
> -	if (memcg_kmem_online() && (gfp & __GFP_ACCOUNT))
> -		goto failed;
> -
>  	/* Use the single page allocator for one page. */
>  	if (nr_pages - nr_populated =3D=3D 1)
>  		goto failed;
> @@ -5261,6 +5264,10 @@ unsigned long alloc_pages_bulk_noprof(gfp_t gfp, i=
nt preferred_nid,
>  	/* May set ALLOC_NOFRAGMENT, fragmentation will return 1 page. */
>  	gfp &=3D gfp_allowed_mask;
>  	gfp =3D current_gfp_context(gfp);
> +	charge =3D memcg_kmem_online() && (gfp & __GFP_ACCOUNT);
> +	if (charge)
> +		nr_pages =3D nr_populated + min(nr_pages - nr_populated,
> +					      BULK_ACCOUNT_MAX_PAGES);

[Severity: Medium]
Does routing __GFP_ACCOUNT callers into the pcp_spin_trylock() loop cause
long preemption-off stalls when pages are zeroed inside prep_new_page()?

Previously, __GFP_ACCOUNT bypassed the bulk loop to __alloc_pages_noprof(),
which releases pcp before prep_new_page() zeroes the page.  Now, callers
such as io_region_allocate_pages() (which passes __GFP_ZERO) or VFIO
migration under init_on_alloc=3D1 run prep_new_page() ->
clear_highpages_kasan_tagged() for up to 512 pages (2 MiB on 4 KiB kernels,
32 MiB on 64 KiB kernels) while holding pcp->lock with preemption disabled.

This introduces multi-millisecond scheduling latency spikes on 64 KiB
kernels (hundreds of microseconds on 4 KiB) and forces concurrent IRQ or
softirq allocations on the same CPU to fail pcp_spin_trylock() and contend
on zone->lock.  By comparison, vm_area_alloc_pages() caps bulk requests to
100 pages to avoid long preemption-off stalls; preparing the pages after
pcp_spin_unlock() or using a smaller limit would avoid this regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/6343f6e1254d75be39b=
27e612af5845b4a951ad5.1796704193.git.chris@chrisdown.name?part=3D1

