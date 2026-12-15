Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 97D67606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 03:00:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l2LQk7S8
Received: by kanga.kvack.org (Postfix)
	id 647B96B05CC; Mon, 14 Dec 2026 22:00:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 621A96B05CD; Mon, 14 Dec 2026 22:00:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 55C6B6B05CE; Mon, 14 Dec 2026 22:00:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 2254F6B05CC
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 22:00:33 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id A843CA062D
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:00:32 +0000 (UTC)
X-FDA: 85544714304.02.335AC38
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf18.hostedemail.com (Postfix) with ESMTP id 0B5C61C000F
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:00:30 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=l2LQk7S8;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797303631;
	b=jhT1MyMFh/vhFIkYoZrCXx82ghBnqDlH43CW7Z2uFrRY2z8jRsR8PfgiFSIvSOXfb9I7Tt
	xgp00DgcDKhn8vpz8nymkUt4ZbRiowXYY4Tn8pmj+ValV9aEmGQzuL+tXFJ3bq64vOtYmT
	6NNni/x7rqmcsXPiatP6vEKG3t/s0J8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797303631;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Eju/0PkQif3kVMxyWaw8ywr8iz8gWsme+kj+ytJXG5Q=;
	b=cBuInGrwEF4U5skzBjbf+ywF2QkA48E9M7WLtl264hcsxSOm6tucTr/VFVuWqcwa+Z9NNM
	Z3Kq//6x1wXL5F+dyhKsbRonvlxpLcaWZmrlGc5vBrZvAgNgDEvkD1zRszGLw2FZvuCish
	2zuT0w4ye7srRDkRZ6VKwvv5ORyuWnY=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=l2LQk7S8;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7B31761152;
	Tue, 15 Dec 2026 03:00:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEDEA1F01564;
	Tue, 15 Dec 2026 03:00:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797303630;
	bh=Eju/0PkQif3kVMxyWaw8ywr8iz8gWsme+kj+ytJXG5Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=l2LQk7S8tmqEjj668FqwlR5YeduY9ULGDbnKej5jXegTDCt2FoH484bUUXD03Q1UJ
	 ki4b//HCvw+rniyJYRMyA14Kcp3xxjvrUwpSqDho3gKVwf+Xe07xORP/9ZU2VXEI8Z
	 GPLcuWd63A3Ipi+j3AK0w6JW502Ksl9s9cAP/Q+CLmP5XpZZFdu1gADTXpry/UOWCl
	 aGRrKB+MsOioxPiPRon9150e4yLido2zY8BP4q7dsuGmylQVqiOXypaIS8/1GI7ZRy
	 6Ocd1tyoD0i8K7YecqPqBLBf30KN2fYEL8H3xPJz4S9LrljOeHp86Fn7udhM66W9ES
	 GkH+G/9bNFjdw==
Message-ID: <sashiko-outbox-269875@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 1/2] mm: swap: skip swap devices above the memcg max
 swap priority
Reply-To: sashiko-reviews@lists.linux.dev
To: "Youngjun Park" <youngjun.park@lge.com>, "Andrew Morton" <akpm@linux-foundation.org>, linux-mm@kvack.org
Cc: "Johannes Weiner" <hannes@cmpxchg.org>, "Chris Li" <chrisl@kernel.org>, "Kairui
 Song" <kasong@tencent.com>, "Nhat Pham" <nphamcs@gmail.com>, "Baoquan He" <baoquan.he@linux.dev>, "Barry
 Song" <baohua@kernel.org>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Yosry
 Ahmed" <yosry.ahmed@linux.dev>, "Lian Wang" <lianux.mm@gmail.com>
In-Reply-To: <20261214025956.3098618-2-youngjun.park@lge.com>
References: <20261214025956.3098618-1-youngjun.park@lge.com>
 <20261214025956.3098618-2-youngjun.park@lge.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 03:00:29 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 7wun9bsqanaudqtb59zozqow471woo6u
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 0B5C61C000F
X-HE-Tag: 1797303630-302252
X-HE-Meta: U2FsdGVkX18kgF2V7HfbLGyu1i1arGI0rlmMlQN1jvGX7n7m3SVeMTSzKuI6wqf3fvz2BIlE2MWWBf/I9e989QqP5VnAkFf1/IT02VK/nzkWmRDcgsx7MVZhn4/7Rx2y895Vod+GzmdqjNqnVSR3fwfSVU4oHfUi2zUFwsrnIaXsYSXfDXEG8vcqvSAfF5NJhI3fcDnmuoUbt80CD1QKbWHMaTE9/1MAg5qy7wjfPyonIFLc5MClUoTd8LrSoXF99GT0jL/YD4ocv7qL+xkCbvviSLU0SWHlSCFEWDNnGpr0Wc35ZOOuU4CsFTLsMwaxivWktXst2mPz2sI0yOmMp+DjrXDLEMGfwFBFe6F0REUi/As4FO+lHCsL1KKsrpEVw01EC1l62zyua7Lt/K0EKsLpZZ5EnHfCW7JYmBMaohGqPQ43c1gOmzm7HQ659iPlCyzYI1xBRP6DCLnhGRXihrViZQTGrrUzhxu6VMvJbdshRhFUi/06JRhEDQe+GHdrddS9j458RQptdjIC6ZHlnXdg7keOv9Jmiq6vjG7yi6AHO5dDygl492uJZ2a9Y9mrnf6wMp8sRxCROjG/NPNy2M66ELSTf6aAkUGMET9Nf/a92pvqq+b3IJIDL1c9lI7EckhtVINi5v3hBi1lUj+TmTnUs4Xjk78PfJ2Nh5N1GQp9rkPFoNLfuz30a9DQzkivhTh4HcL1D7cbBY7y9WI8rXgnz4RLlDA9iocsyP4u5w09ecqwijIiBeeu9la0ongvH1yaXI38cyQexk4s6E1c4cc6Y0G9kiL/GOZDY4cQcnEOOL1AJwRkCuuMFgMSf/Xy5IVY1s3A8JF+xQWxRolb4NLC4xHoTtlyD+u3r4fdXdYQNT4VzLfpZxZRYaiuzj0+PjO7LJ2U64yMmi5hE1ScucKds0+aGt1vV8xnurIonFBq/j2fFy8YNFbot0JuYXb/1L84K4/DNTqurYj3jHW
 udvXMsC/
 +NoziRlHEY/IP6R7Y3m0pq6PRKscZOUvtdF8wO2XN4McBN+WYAos80a0gjTeq9UVg5nNkxLjhbuAItbtFVkaCyhnjfroKXxzBeQW59/ei7zshSsGvlxKK/+LYmp+Ly+OYkUgahcd53NR3VrBAp76Mb4FxvqV0+C0uNT7UqhhViOP7lzZmoqhcBwW2xX9AHeKdbsNZ4KTbrhcvwFWDryuH9x3FkDxi9w8euvwqQJ8iVqeFk/6FBpq9t6y4kE5itZYKeAxpwTwQfog2AXBNjoKoGGa+R9088P84WM8HrFeuGNxrL7MJeS5dmQTTFNzXY8qe9pXUGxvdyOG23z63Bmjak77o3UtQQo9gVOQACJqvCm1eKovvRyVUdnPXN8hUgEsNkBSNnCS/Dp0dt987ChWPW7KmxpwYcmyNiQzWroWXzvCyGApn6Mq/k79T8fwADWOcypqE70JVQ44IgYoXb/mk/L17C7VURqckUYkOB6FOVtXlHIR24HjpK3JbwB7muhXPKfqpivlpO10LTeN7DWor5NtzlY7jB17GoGrQjuELW7ha+BpWzWqOzBKw3vq3QH8TwvoEJJs9iKbD1fhyXPrrs1OFnxIww7I8zz3FFoHwZx7Zkd5dPXbYwwc/4DfuUiWfocaJsaRT965ABaODn/OeuAIESeYX7AYvVEI9yWSIB0it5jTlyclfM0JAd09zdUS7XGRzO/KYpi4fsSTRCCmJA5kPr+chVhTwy9egFp0ZEdB0S6BCzlCYyGZ82EDqoclau2Aw2GhVg7WM84t/PRY4CIX2AHFwdkKDErVGkP1uJj41Z4Ssvh+G7oVTxkFLpUNkoQYVeE3iCWi1R7cQfg7Un7xj3g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] mm: swap: swap_alloc_fast() shared cluster causes priority
  inversion
- [Medium] mm: swap: global vm_swap_full() gating starves
  priority-limited memcgs
- [Medium] mm: swap: __folio_throttle_swaprate() ignores
  folio_max_swap_prio()
- [Medium] mm: swap: swap_alloc_fast() reads si->prio before
  get_swap_device_info()
- [Low] mm: swap: swap_sync_discard() TOCTOU drops swap_lock before
  pinning si
- [Low] mm: redundant swap_avail_lock in folio_alloc_swap() large-folio
  failure path
--

commit 85a57bc912228e97a3f8c9a492e50627e5133620
Author: Youngjun Park <youngjun.park@lge.com>

mm: swap: skip swap devices above the memcg max swap priority

This patch adds a per-folio maximum swap priority limit to the swap
allocation and synchronous discard paths, skipping swap devices whose
priority exceeds the limit.  When no device within the limit has space,
large folio allocations return -ENOMEM instead of -E2BIG.

> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index bad1e45878cc6..2f5674324b685 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c
> @@ -1427,11 +1427,19 @@ static bool get_swap_device_info(struct swap_info=
_struct *si)
>  	return true;
>  }
> =20
> +/* SWAP_PRIO_MAX, the highest swap priority, means no limit. */
> +#define SWAP_PRIO_MAX	SHRT_MAX
> +
> +static inline short folio_max_swap_prio(struct folio *folio)
> +{
> +	return SWAP_PRIO_MAX;
> +}

[Severity: Medium]
Should __folio_throttle_swaprate() also skip swap devices with si->prio
greater than folio_max_swap_prio(folio)?

In mm/swapfile.c, __folio_throttle_swaprate() walks swap_avail_head
(ordered highest priority first) and calls blkcg_schedule_throttle() on
the first block-backed device it finds.  A priority-limited memcg will
therefore be throttled against a higher-priority swap device it cannot
allocate from instead of the lower-priority device it actually writes to.

[ ... ]

> @@ -1441,10 +1449,11 @@ static bool swap_alloc_fast(struct folio *folio)
>  	/*
>  	 * Once allocated, swap_info_struct will never be completely freed,
>  	 * so checking it's liveness by get_swap_device_info is enough.
> +	 * The cluster is shared by all memcgs, so check the limit as well.
>  	 */
>  	si =3D this_cpu_read(percpu_swap_cluster.si[order]);
>  	offset =3D this_cpu_read(percpu_swap_cluster.offset[order]);
> -	if (!si || !offset || !get_swap_device_info(si))
> +	if (!si || !offset || si->prio > max_prio || !get_swap_device_info(si))
>  		return false;

[Severity: Medium]
Can the shared percpu_swap_cluster cause priority inversion for
unrestricted memcgs?

When a priority-limited memcg misses swap_alloc_fast() and allocates from
a lower-priority solid-state device in swap_alloc_slow(),
alloc_swap_scan_cluster() overwrites percpu_swap_cluster with that
lower-priority device.  The next unrestricted memcg on the same CPU then
passes the si->prio > max_prio check in swap_alloc_fast() and allocates
from the lower-priority device for the rest of the cluster, bypassing
higher-priority swap devices with free space.

[Severity: Medium]
Is it safe to read si->prio before get_swap_device_info(si) pins
si->users and executes smp_rmb()?

flush_percpu_swap_cluster() clears cached pointers locklessly without a
trailing synchronize_rcu(), so swap_alloc_fast() can still hold a stale si
pointer across swapoff() and swapon() slot reuse:

CPU0 (swap_alloc_fast)            CPU1 (swapoff -> swapon)
si =3D this_cpu_read(...)
                                  swapoff():
                                    synchronize_rcu()
                                    flush_percpu_swap_cluster(si)
                                  swapon():
                                    /* reuses si with high_prio */
if (si->prio > max_prio)            si->prio =3D high_prio;  <-- data race
  /* passes with old prio */
                                    enable_swap_info(si)
                                      percpu_ref_resurrect(&si->users)
get_swap_device_info(si)
  /* pins recycled si */          <-- allocates above max_prio

Calling get_swap_device_info(si) first and checking si->prio > max_prio
afterward (with put_swap_device(si) on mismatch) closes both the data
race and the priority-limit bypass.

[ ... ]

> @@ -1461,13 +1470,15 @@ static bool swap_alloc_fast(struct folio *folio)
>  }
> =20
>  /* Rotate the device and switch to a new cluster */
> -static void swap_alloc_slow(struct folio *folio)
> +static void swap_alloc_slow(struct folio *folio, short max_prio)
>  {
>  	struct swap_info_struct *si, *next;
> =20
>  	spin_lock(&swap_avail_lock);
>  start_over:
>  	plist_for_each_entry_safe(si, next, &swap_avail_head, avail_list) {
> +		if (si->prio > max_prio)
> +			continue;

[Severity: Medium]
Will global vm_swap_full() gating starve priority-limited memcgs when
skipped higher-priority devices hold at least half of total_swap_pages?

When higher-priority devices stay mostly free, vm_swap_full() remains
false even as a permitted lower-priority device reaches 100% usage.
cluster_scan_range() and cluster_alloc_swap_entry() then skip reclaiming
count-0 swapcache entries on that device, and swap_range_alloc() does not
schedule si->reclaim_work when the device leaves swap_avail_head.

Once the lower-priority device fills with clean count-0 swapcache slots,
folio_alloc_swap() will persistently fail for the restricted memcg
despite reclaimable swapcache space on its permitted device.

[ ... ]

> @@ -1509,7 +1537,7 @@ static bool swap_sync_discard(void)
>  	spin_lock(&swap_lock);
>  start_over:
>  	plist_for_each_entry_safe(si, next, &swap_active_head, list) {
> -		if (!(si->flags & SWP_PAGE_DISCARD))
> +		if (!(si->flags & SWP_PAGE_DISCARD) || si->prio > max_prio)
>  			continue;
>  		spin_unlock(&swap_lock);
>  		if (get_swap_device_info(si)) {

[Severity: Low]
Could swap_sync_discard() discard clusters on a recycled higher-priority
device because swap_lock is dropped before get_swap_device_info(si)?

folio_alloc_swap() calls swap_sync_discard() in preemptible context after
local_unlock(&percpu_swap_cluster.lock):

CPU0 (swap_sync_discard)          CPU1 (swapoff -> swapon)
spin_lock(&swap_lock)
if (si->prio > max_prio) /* no */
spin_unlock(&swap_lock)
  /* preempted */
                                  swapoff(si)
                                  swapon() /* reuses si, prio > max_prio */
get_swap_device_info(si)
swap_do_scheduled_discard(si)     <-- discards higher-prio device

This can stall the task on an unrelated device's discard I/O and trigger
a futile retry in folio_alloc_swap().  Calling get_swap_device_info(si)
before releasing swap_lock avoids the window.

[ ... ]

> @@ -1856,6 +1885,9 @@ int folio_alloc_swap(struct folio *folio)
>  		return -ENOSPC;
>  	if (mem_cgroup_get_folio_swap_margin(folio) <=3D 0)
>  		return -ENOMEM;
> +	/* Splitting does not help if no device within the limit has space */
> +	if (order && max_prio !=3D SWAP_PRIO_MAX && !swap_avail_within(max_prio=
))
> +		return -ENOMEM;
> =20
>  	return order ? -E2BIG : -ENOMEM;
>  }

[Severity: Low]
Does this acquire the global swap_avail_lock a second time unnecessarily
on the large-folio failure path?

When CONFIG_THP_SWAP is enabled, swap_alloc_slow() has just acquired
swap_avail_lock and walked swap_avail_head filtering by si->prio >
max_prio, so it already knows whether an eligible device was available.
Returning that status from swap_alloc_slow() would avoid doubling global
swap_avail_lock acquisitions per failing large folio under reclaim,
leaving swap_avail_within() only for the early goto failed paths.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214025956.3098=
618-1-youngjun.park@lge.com?part=3D1

