Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B037960A383E
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 19:27:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QoZO0lJj
Received: by kanga.kvack.org (Postfix)
	id D0A646B05B7; Wed,  9 Dec 2026 14:26:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C42406B05B8; Wed,  9 Dec 2026 14:26:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B57B86B05B9; Wed,  9 Dec 2026 14:26:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 896AE6B05B7
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:26:59 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id D5D8BC052E
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:26:58 +0000 (UTC)
X-FDA: 85525427316.16.562437F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id 19932C0013
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:26:56 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QoZO0lJj;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796844417;
	b=HKFsv/IJ73ZZSUnoA5CvvAVJluhZsGnFkWiakUIzx7rnSxyip+DQkHCJdRIBD+h+GUgd3Y
	ISrYGRPQxfptvoqsQMVI+d6vggGBYCGIwwiCnyopeiOtKRyPhoRpQinKCcgZfnWT3agyBW
	wrq+u30PKi96rhDPgywF4k2gHwTgo5s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796844417;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WCQz0aMpsQ9ZljvE4eUBZEQe9AoTrggLcSLwcs0BkY8=;
	b=VDPGanBfCqGz7nS+G1XYiXNpKqtrUDFVzL2g2wecAwnClWeR1H9DxrvEO2Sh5v6JqHvjBS
	4eChfDNpY4/q01vuwzdXFOcdcIhpaUfZpW40A4X9NQJWZyINIRuNT8793MFF5wMh2G7GLL
	3RT+03z2f23I0ld5goZmHACnrYybBeA=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QoZO0lJj;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 688C1456F3;
	Wed,  9 Dec 2026 19:26:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2527F1F0092B;
	Wed,  9 Dec 2026 19:26:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796844416;
	bh=WCQz0aMpsQ9ZljvE4eUBZEQe9AoTrggLcSLwcs0BkY8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QoZO0lJjuSKOpf3piCdR8H2XuEteBZGhhbMDv5bGDWdXgVqyligVdd6sl+6lBgmMC
	 XcT69fFL57wBA3NzmGKtdy+lFj3JxAfG+49h5IaH7MEPfMpmdbt3ybCtMSVPt4ex4f
	 KX6iotn6PPsXIFp5XSPHVuL0dXFQZDk4sLQxd268FFAtzHQp/9dozx3pfzRcuDkEns
	 qnm5i8itYNYJ7c8nbK5wwzRO6iKqcwZEqen+z6fAWEUdcu9K2EGVckF1zVjXuXN2lY
	 TGxIFTPR5+kkNZwzh4DpMgJJAzQzI4yakCKy7y05XZ4fggQ11FBIZb/8RIdCmi127f
	 OcCfYqq1BItoQ==
Message-ID: <sashiko-outbox-259464@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 6/9] mm/swap: keep an exception objcg_map for shadow
 eviction cgroups
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kairui Song" <kasong@tencent.com>, "Johannes Weiner" <hannes@cmpxchg.org>, "Michal
 Hocko" <mhocko@kernel.org>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Muchun Song" <muchun.song@linux.dev>, "Harry
 Yoo" <harry@kernel.org>, "Andrew Morton" <akpm@linux-foundation.org>, "Matthew
 Wilcox" <willy@infradead.org>, "Chris Li" <chrisl@kernel.org>, "Kemeng Shi" <shikemeng@huaweicloud.com>, "Nhat
 Pham" <nphamcs@gmail.com>, "Baoquan He" <baoquan.he@linux.dev>, "Barry Song" <baohua@kernel.org>, "Youngjun
 Park" <youngjun.park@lge.com>, "Jan Kara" <jack@suse.cz>, "David
 Hildenbrand" <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Qi Zheng" <qi.zheng@linux.dev>, "Axel
 Rasmussen" <axelrasmussen@google.com>, "Yuanchu Xie" <yuanchu@google.com>, "Wei
 Xu" <weixugc@google.com>, "Baolin Wang" <baolin.wang@linux.alibaba.com>
Cc: linux-mm@kvack.org, "Michal Hocko" <mhocko@suse.com>, tj@kernel.org, mkoutny@suse.com
In-Reply-To: <20261209-b4-objcg-map-v1-6-a896dc7ca970@tencent.com>
References: <20261209-b4-objcg-map-v1-0-a896dc7ca970@tencent.com>
 <20261209-b4-objcg-map-v1-6-a896dc7ca970@tencent.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 19:26:54 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 19932C0013
X-Stat-Signature: 6haaxok6qr7zkuurue7z9im9ddi4ebrz
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796844416-520210
X-HE-Meta: U2FsdGVkX1/S4RXgw6X56GH3t6wokcQ/V0y9sMd5wi6ebZULmCkKOV3m1wwedaIs53FgUQ94pxJaO76p8/lXsnZx4Yxi48WKxuiI3oLgMrwAFc0oOBW5js75c7ge+xHJ52I6uzJ7mif/l/DE1ZGQidtqn2HnChgmlLThMRw22uPLopQ+YYjtxxCoQ+Wa7XfgrNrzQfWfRn6oyiGY17csEFKT1VP7V+OfcQVA7BDu++qjxGJI3FbcME/oklLUue5fMvn6orU8eiP6elPVnDp+rBH9C9HeP9zy3sFSaKTJeQ3tbU8mAlVZ48Lcs8Ruqp+FWnCeLFcYiGNZPAsTbIaya4flUpxLIgpig1AZmCU5z/5iXxaAihwetqCniAeJfHClLd4EeStnILvK5a+YCZiJ5/na+qGbgtljG3cbnHT9r14VHz9HWQmSSCDLUmAmk1fuCxHaIK2VqMR49oIIdrlBmA/4wdE/MuQLu+CPuHdOGNurTdteOEH6TJpp6V8S54vY4YQiqZfw1IDg42lW29lwD0RzT+RLY7COrq/9Xcr6F1NzRjmDDTybi3gIaEH5KhWoXrz3GDX3yDYJednBdKKxrYqr/YmtvGVV9HP/xuNxH2kT7svkoz4MujIwzECSyJIh+zt3ZorMF6yFqBFmLk4kpxSNbkg+4ryYPbR4Do6mcpUHSIyG0Jw6UXjznYLkfrHDX5Oy7MJrwyrjwZBqerpAHjAZmQuGUPgKwZkPpv50HxpHSNCRaTEeJW3Yr1B6jU7TBZ7DFMnSVKgK4EK8pXMYkrdR9diHx/QsE5wXSqnQtZOoTF216Zncgwdo8mxOmmCSwy4phISvIuZZW3yL00+T7FZ1lwVg5Owp3ZkajcT9Lmyp0hOU/vQTXXc1ED/JqpEuVR3shlX/HHmH4DOn8w4x0gU9bmrccE+G6HluZQ2dfHr0pi+NmJ/BhCNmFI7O0WlZ0+N8Nsv8oJvY1Z4XxGW
 VeOKvx1z
 68/7Eq4RDlrVlIHX/JqLxo77wHh3v/6w7zSfaaIxE/PJTG3lSYXlpybw8F4AB2apeM5RSQiI9pazeWDFSGCAiaF4gNYeE/T5ttz21i8F9YUHnHmK3sOvUjzYv2JtBOlN8UlKSF6eLYO9LmaGfMXwHc7Qg7AVlY4nTP/dL/iuzz4lMpz4BO0hhNx8toy7o17d9X9HUc9oZKcP9qxCVkXC/npefSBag09nhYP4gIlQhf7czmwkmMyZ6i1aMB4mK40ae1MbpWyvh2nyg1jHrdN5DT+61StbGx1AauL1xQayAcUQQwOyYubqzRQPBnvPL9VQHDU5kprCd22WdB2rB6j4UXG/lUfvdmthByb0dDZj6Z5v217uIpblry/qpOe7zaZTpnl7MLlJ5nYDg1yFPAsBaMJWTI/g8CVeBkTtre9bwk3b4Ivx/muP4IwwsejkY/SA1eVbTj+oUyBSHxhx4CS8al4BSPPaJ0BJi5HJO37Symt873lJOVXN3ZbmGRYJmdDYYqK0KRwu6i/4VqECxeeReMmZrI8PxQymqjzuG6g5AXoFqGjswgE3yno+NeLQmsGnIdvQ/YPkQA65+5Iade4AklIMyh8wrqTI2qy8el7hBARCiREVlExniAmL2cPwOOe2jtMjE566xzqLDgyBiY3htgEo6BSu5vsnfKronJuCyV1rwZfW9V81byZ23Maf1QL4m3F4TN03cULHVwUJ6AjswFxuu/GUdNRMQ7CDP4r99fefQT+V8fUyLdyrJXRnC+umPx8F8QT0y4Z52a0M1giU5d1NF/Vtqz2cynH/4LtwIl9pAV+SGaZrJgCppb3ZYlRbca75a
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] mm/swap: TOCTOU torn read in swap_cache_get_shadow()
- [Medium] mm/swap: missing memory barriers publishing shadow_map
- [Medium] mm/swap: __swap_cache_do_del_folio() uses GFP_ATOMIC for
  optional shadow_map
- [Medium] mm: unbatched per-slot shadow_map clearing under ci->lock in
  swap paths
- [Low] mm/objcg_map: data race between objcg_map_get() and
  bitmap_set/clear
--

commit 13ae1086c596119db7b324e75fb5622163145bc5
Author: Kairui Song <kasong@tencent.com>

mm/swap: keep an exception objcg_map for shadow eviction cgroups

This commit adds a per-cluster ci->shadow_map to swap_cluster_info to
record shadow eviction objcg overrides that differ from ci->owner_map,
and updates the swap cache add, delete, and lookup paths to maintain it.

[ ... ]

> diff --git a/mm/swap_state.c b/mm/swap_state.c
> index 2175edf6873f9..50a4412fe2fd4 100644
> --- a/mm/swap_state.c
> +++ b/mm/swap_state.c
> @@ -137,20 +137,31 @@ bool swap_cache_has_folio(swp_entry_t entry)

[ ... ]

> -void *swap_cache_get_shadow(swp_entry_t entry)
> +bool swap_cache_get_shadow(swp_entry_t entry, struct workingset_shadow *=
shadow)
>  {
> +	struct swap_cluster_info *ci =3D __swap_entry_to_cluster(entry);
> +	unsigned int ci_off =3D swp_cluster_offset(entry);
>  	unsigned long swp_tb;
> -
> -	swp_tb =3D swap_table_get(__swap_entry_to_cluster(entry),
> -				swp_cluster_offset(entry));
> -	if (swp_tb_is_shadow(swp_tb))
> -		return swp_tb_to_shadow(swp_tb);
> -	return NULL;
> +	void *shadow_val;
> +
> +	RCU_LOCKDEP_WARN(!rcu_read_lock_held(), "swap shadow owner read outside=
 RCU");
> +	swp_tb =3D swap_table_get(ci, ci_off);
> +	if (!swp_tb_is_shadow(swp_tb))
> +		return false;
> +	shadow_val =3D swp_tb_to_shadow(swp_tb);
> +	if (!shadow_val)
> +		return false;
> +	shadow->val =3D shadow_val;
> +	shadow->objcg =3D objcg_map_get(&ci->shadow_map, ci_off) ?:
> +			objcg_map_get(&ci->owner_map, ci_off);
> +	return true;
>  }

[Severity: Medium]
Can swap_cache_get_shadow() return a torn (shadow->val, shadow->objcg) pair
when racing with swap-in or slot freeing?

swap_cache_get_shadow() reads ci->table[ci_off], ci->shadow_map, and
ci->owner_map locklessly under rcu_read_lock() without re-checking that
ci->table[ci_off] still holds swp_tb:

CPU0 (cachestat)                    CPU1 (swap-in)
swap_cache_get_shadow()
  swp_tb =3D swap_table_get(...)
                                    __swap_cache_do_add_folio()
                                      __swap_table_set(..., pfn)
                                      objcg_map_clear(&ci->shadow_map, ...)
  objcg_map_get(&ci->shadow_map, ...)
    -> NULL
  objcg_map_get(&ci->owner_map, ...)  <-- wrong cgroup

When filemap_cachestat() passes the returned shadow to
workingset_test_recent(), the eviction timestamp is compared against the
wrong lruvec clock, skewing nr_recently_evicted.  Racing with
__swap_cluster_free_entries() (or memcg1_swapin() on cgroup v1) can also
return true with shadow->objcg =3D=3D NULL when memcg is enabled, or pair t=
he
old shadow with a newly reallocated cgroup.

Re-validating swap_table_get(ci, ci_off) =3D=3D swp_tb (with memory orderin=
g)
and rejecting a NULL shadow->objcg when !mem_cgroup_disabled() would close
these torn-read windows.

[Severity: Low]
Is there a data race on objcg_map_node->bitmap between lockless
objcg_map_get() here and concurrent writers?

swap_cache_get_shadow() is the first lockless RCU caller of objcg_map_get().
In bitmap-chain mode, __objcg_map_get() calls test_bit(bit, node->bitmap)
while __objcg_map_set() and __objcg_map_clear() update the same unsigned
long word via bitmap_set() and bitmap_clear(), which perform plain
non-WRITE_ONCE read-modify-write stores in __bitmap_set()/__bitmap_clear().

Under KCSAN this reports a data race whenever a writer modifies any slot in
the same 64-slot bitmap word, and compiler store tearing on that word can
misread an unrelated slot's bit in cachestat().

[ ... ]

> @@ -242,6 +268,7 @@ static void __swap_cache_do_add_folio(struct swap_clu=
ster_info *ci,
>  		old_tb =3D __swap_table_get(ci, ci_off);
>  		VM_WARN_ON_ONCE(swp_tb_is_folio(old_tb));
>  		__swap_table_set(ci, ci_off, pfn_to_swp_tb(pfn, __swp_tb_get_flags(old=
_tb)));
> +		objcg_map_clear(&ci->shadow_map, ci_off, 1, SWAPFILE_CLUSTER);
>  	} while (++ci_off < ci_end);

[Severity: Medium]
Does calling objcg_map_clear() one slot at a time here cause unnecessary
work under ci->lock?

On swapout (__swap_cluster_alloc_entries() -> __swap_cache_add_folio()),
old_tb is SWP_TB_NULL, so shadow_map has no entry for these slots.  Whenever
another slot in the cluster has a shadow_map entry, every swapout page walks
the entire shadow_map chain under ci->lock just to miss, even though old_tb
is already loaded and could gate the clear on swp_tb_is_shadow(old_tb).

On large-folio swap-in (up to SWAPFILE_CLUSTER pages), clearing with nr =3D=
 1
per iteration performs up to nr_pages * K chain traversals (or up to 512
individual obj_cgroup_put_many(objcg, 1) calls in array mode) under
ci->lock.  __swap_cluster_free_entries() in mm/swapfile.c has the same
per-slot clearing loop.  Gating the clear on swp_tb_is_shadow(old_tb) and
adding a range-clear helper for shadow_map would avoid the swapout misses
and collapse the teardown to a single pass.

[ ... ]

> @@ -291,6 +319,14 @@ static void __swap_cache_do_del_folio(struct swap_cl=
uster_info *ci,
>  	si =3D __swap_entry_to_info(entry);
>  	ci_start =3D swp_cluster_offset(entry);
>  	ci_end =3D ci_start + nr_pages;
> +
> +	/* Record eviction override only when it differs from owner_map. */
> +	VM_WARN_ON_ONCE(shadow_val && !objcg && !mem_cgroup_disabled());
> +	if (shadow_val && objcg && objcg !=3D objcg_map_get(&ci->owner_map, ci_=
start) &&
> +	    objcg_map_set(&ci->shadow_map, ci_start, nr_pages, objcg,
> +			  SWAPFILE_CLUSTER, GFP_ATOMIC))
> +		shadow_val =3D NULL;
> +

[Severity: Medium]
Should objcg_map_set() use GFP_NOWAIT instead of GFP_ATOMIC for
ci->shadow_map?

__swap_cache_do_del_folio() runs under IRQ-off ci->lock during page reclaim
(__remove_mapping()) and -ENOMEM rollback (__swap_cache_alloc()).  On
classic LRU systems during global reclaim (target_memcg =3D=3D NULL),
workingset_eviction() resolves root_mem_cgroup's objcg, which differs from
every non-root cgroup's ci->owner_map entry, so this allocation runs
routinely under memory pressure.

GFP_ATOMIC sets __GFP_HIGH and taps emergency atomic reserves for optional
shadow metadata that already falls back cleanly to shadow_val =3D NULL on
failure; the sibling file-cache path in page_cache_delete() uses GFP_NOWAIT.

>  	ci_off =3D ci_start;
>  	do {
>  		old_tb =3D __swap_table_get(ci, ci_off);
> @@ -300,8 +336,8 @@ static void __swap_cache_do_del_folio(struct swap_clu=
ster_info *ci,
>  			folio_swapped =3D true;
>  		else
>  			need_free =3D true;
> -		/* If shadow is NULL, we set an empty shadow. */
> -		__swap_table_set(ci, ci_off, shadow_to_swp_tb(shadow,
> +		/* If shadow_val is NULL, we set an empty shadow. */
> +		__swap_table_set(ci, ci_off, shadow_to_swp_tb(shadow_val,
>  				 __swp_tb_get_flags(old_tb)));
>  	} while (++ci_off < ci_end);

[Severity: Medium]
Are memory barriers missing between updating ci->shadow_map and publishing
shadow_val in ci->table?

objcg_map_set() updates an existing bitmap node via bitmap_set() or a flat
array via WRITE_ONCE(), and __swap_table_set() stores the shadow with
relaxed atomic_long_set().  On the reader side, swap_cache_get_shadow()
loads ci->table[ci_off] via relaxed atomic_long_read() and reads
ci->shadow_map and ci->owner_map with no intervening barrier and no
address or data dependency:

CPU0 (__swap_cache_do_del_folio)    CPU1 (swap_cache_get_shadow)
objcg_map_set(&ci->shadow_map, ...)
/* no smp_wmb() */
__swap_table_set(ci, ci_off, ...)
                                    swp_tb =3D swap_table_get(...)
                                    /* no smp_rmb() */
                                    objcg_map_get(&ci->shadow_map, ...)
                                      -> NULL (stale)
                                    objcg_map_get(&ci->owner_map, ...)
                                      <-- wrong cgroup

On weakly-ordered architectures (ARM64, PowerPC, RISC-V),
swap_cache_get_shadow() can observe the new shadow_val before the
shadow_map override (or cgroup v1 owner_map update from __memcg1_swapout())
is visible, pairing shadow->val with the wrong cgroup or NULL and skewing
cachestat() counts.  Pairing smp_wmb() (or release semantics) before
__swap_table_set() with smp_rmb() (or acquire semantics) in
swap_cache_get_shadow() would enforce the ordering.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-b4-objcg-m=
ap-v1-0-a896dc7ca970@tencent.com?part=3D6

