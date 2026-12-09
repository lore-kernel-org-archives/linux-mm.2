Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6F57A60A2602
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 19:27:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bD0aWtJn
Received: by kanga.kvack.org (Postfix)
	id 602196B05B4; Wed,  9 Dec 2026 14:26:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5B2296B05B5; Wed,  9 Dec 2026 14:26:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4A1CD6B05B6; Wed,  9 Dec 2026 14:26:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id CB4C06B05B4
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:26:55 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 4D4B7C053D
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:26:55 +0000 (UTC)
X-FDA: 85525427190.23.810489E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf20.hostedemail.com (Postfix) with ESMTP id A0D761C000F
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:26:53 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bD0aWtJn;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796844413;
	b=OJ1+KbJZj+owu7MjzobCGGoq7XY16HpUUgeiwMYbsnteos0dAM97K/mwG8Vnh93Nc7VZNw
	gawqktP9trForQID/1W5mwS96ybJkMd6pORQ7g318aU7EI7HZCzBUbvJA3o3WohL4r/1Ge
	WiwpjUjqug/jxb+me3QQ02iEwWFJPyw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796844413;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0eKapwHI09q9Vq2YvAzW0KtnJGifopee+pc3FNUYRyQ=;
	b=nC3r8zricabB3FiOHnhvat4Nw+O/tQQy50C0sP4EVNqRi14bjXVnhfyqbuP5LY/nthA/B8
	atrWDXJSJfdEq15iu0Lii0KLaA7okKetzHV2t+czoJ/e80+Ko5LVoUSDS8+5Y2BTBMPcwK
	QnYY6oVamj/eT7qZdFtPGCgwOGkxVJ4=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bD0aWtJn;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4A5E662703;
	Wed,  9 Dec 2026 19:26:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C70471F0092B;
	Wed,  9 Dec 2026 19:26:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796844413;
	bh=0eKapwHI09q9Vq2YvAzW0KtnJGifopee+pc3FNUYRyQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bD0aWtJnOAmNBiAs8JSoSna1hn76KYroCfvxHjZAa8Ng24u95Q9s1zwTSqypRa3O4
	 f/UtH/bcC3F5tel4UiVwSG6snbyEAbrN00ytwMhb6z6gunTlmn3v+VasI9276ROmnU
	 hvKViyg58uq52ZeEKjvg4xIMrhS105SlvLGEpDnVqCNkbgscu23W1LQn0PBWTkEh3n
	 PslxxbpSWoQAj21o1VzzPIcf4n8W7carP9GPQzKc4ykkpBztQvhOwR8s1RI2NkVHxp
	 I9ha8zaiFC62AX5eIPhaSR+di2CdFrwSt2LSARYNKad8D+s/Xpw5/NHECNBXDv2gDF
	 ppkkEDw1noXdw==
Message-ID: <sashiko-outbox-259462@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 4/9] mm/swap: replace the per-cluster memcg id table
 with objcg_map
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
In-Reply-To: <20261209-b4-objcg-map-v1-4-a896dc7ca970@tencent.com>
References: <20261209-b4-objcg-map-v1-0-a896dc7ca970@tencent.com>
 <20261209-b4-objcg-map-v1-4-a896dc7ca970@tencent.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 19:26:51 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 8ro73zzubdbsxhz837tran8zbyjoki5r
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: A0D761C000F
X-HE-Tag: 1796844413-949376
X-HE-Meta: U2FsdGVkX1+gsvOAx0Wx5PFl/dUNnExvUAPnCgslu+luTQlOknt7Gi++qPTOeeu2qQgsK2YDoU+uhDpaM2Gawkn37Zq5dPw6exQawnWbQmqUk9JJ1atKNvSmjcDdyIhKxigJ3InBsLaRil/QI2Kf1ivC7va4VtdMeU04FJ6PiTsNADIh0vQ68Hn2PI9vZKKSegY5WGETu0X46Vddr4FP5tTeUA9PZuhYGaNW/9XwoRPh5Q2nqjflgJoCgvQuKwEFWhelh0KnEIp0CWrycDmnxwIS59T/wbG5gozufKPOzmGl1JzqwgGRCMraJbZg2MWglPu39smDP6Y4PDBlNIUam7z/Eh0vC5ZQQFW1qVWuRzFDgQWK+3ETvqzQBEp388XsI/+noHs98SJHUHxO5ASXLuOi/YGCwD8MbbtZln0RMLUFclCLQktasBtNTc+vL4NDsGJ3JYFW/2QTBhU0LOWvWPp6+Vw6r/ZZto3sMdAXbwDKAflxl2/Z4VAJ2mq0IweIWdmlIkyvL370mRz0E+N262zBo/U7knsg3jsSBwQgW7kbCRzvr1Ti2byHUs3BaPvG9wN6iU6Nhs39IPivKx959tn7aFRwMO4bULKh2fl5q4D9dQozXVXs0pPTlzjPmYZfv4jZ+t1GhNoqPEgrBmAnpv5F7KMUHG0yF9OxXg4SQP7Z7o07f96/bHghj7x/PubEiHnMD2ZuVidRFOCmBvJjSLiLCGDwt6RDCf8NFp1EZJQVYqxylyzWjyAsVLBaTqt+/5vt5OYluX08uZ1B7/ksu9dzrbkmOqENc8vRRsmovYEVJFNmiFYrsKgn+llFNXA9iAZeIV+LreXuLeQH1yQeqazS1lPDwJ9HMiJ/YMHEI9pV+3q7lYV4k69uwV95TOvSoPqdXOBhZzZoQYYnNyjmHkbACaqz5qKRd7nAD7G0i7QuKETbQU+TKweb7FNeePwRTlJo1u0431QsT9yUE1D
 uF/DEn4U
 BWOuBbx35FJgJhKgdaiteA0fJxhDeKSMp6HIFlRggxb23+zyKK6vidxRXhakDk2B4SLT8BqJhrhmYKvNmUvmzhVr2LMiEh7CrAPkBidqVtxgE98OznBtRG4FBuY0wqYxia7hiDiosSJ6cmIFo7Gyo36M1qL22gmy+0rbS2plPqfJnR8BungVUidXGxEbSDvkaXXVslooFaG1pAuKZwhEljdXvf3Lksok8RkHWL1/8Gm2txhdEhJX+hhkCetGG1fhxC5Gbpc8yGhUNMb/SRnxoYUKRinABxtp5qAFlA8Bap0a82Bfi/z/KXUpcAnLXzQOfvD7ufKMb+NXOkIHjossjBoLpr1kdKTjQX5vSi4zW3JGJ98VtruTvca8Dbegn1HR7nbJ/u+wibrhjod91JmU/hkRMuOhvBknYttCtccwTyLLR1JVePHguHjQpw8DrYb7lxyi4MKXVkVZb1rW5wRDQ7JVAJBjS3gYyuBJtHq3gafvFoZYEsSP+T6J/UBer3aLECDCgqRn2nDkbrP7CX20fOKWGLokOu/PPJ84fwOaaBbT7wPubXcGp+zLJUP/+FG1y12oSnoj7XgLcaU8wCMrnmjJzliLqY7bxWccVuzh1CnD8QzV+L0MEi+urcflEaC2xxuilJ/NSKTBR0V67O/5Sp1DAy+cUbimwWCUbCHWw7NNHAMyN1Q1vfWaJ9kr39t+6MtKD8XdH+l1rcDEaasUkZO8OMChIXSSu+uboE0BgeeE9h3KT3pe0c6hGW1nM6rkfS5gKVH8RAOzCIUO/KIRnQR0AlOTSpU1F8i7YY+9bjNrJYqmMHiYKWd2Alpk9+stExwjp
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] mm/swap: per-node objcg mismatch demotes large-folio swap-in
- [Medium] mm/swap: order-1 slab bloat and O(N) fallback in
  __swap_cgroup_set()
- [Medium] mm/swap: unbatched per-slot owner_map clear in
  __swap_cluster_free_entries()
--

commit 505ece9809b42db2c2201d04737fbb896e456480
Author: Kairui Song <kasong@tencent.com>

mm/swap: replace the per-cluster memcg id table with objcg_map

This commit replaces the per-cluster swap_memcg_table array of private
memcg IDs with an embedded struct objcg_map in swap_cluster_info, storing
obj_cgroup pointers directly for swap slot accounting.

[ ... ]

> diff --git a/mm/swap_state.c b/mm/swap_state.c
> index da65d75ceead1..2175edf6873f9 100644
> --- a/mm/swap_state.c
> +++ b/mm/swap_state.c
> @@ -200,11 +201,11 @@ static int __swap_cache_add_check(struct swap_clust=
er_info *ci,
>  		return -ENOENT;
>  	if (shadowp)
>  		*shadowp =3D swp_tb_to_shadow(old_tb);
> -	if (memcg_id)
> -		*memcg_id =3D __swap_cgroup_get(ci, ci_off);
> +	if (objcgp)
> +		objcg =3D objcg_map_get(&ci->owner_map, ci_off);
> =20
>  	if (nr =3D=3D 1)
> -		return 0;
> +		goto out;
> =20
>  	is_zero =3D __swap_table_test_zero(ci, ci_off);
>  	ci_off =3D round_down(ci_off, nr);
> @@ -214,10 +215,13 @@ static int __swap_cache_add_check(struct swap_clust=
er_info *ci,
>  		if (unlikely(!swp_tb_is_shadow(old_tb) ||
>  			     !__swp_tb_get_count(old_tb) ||
>  			     is_zero !=3D __swap_table_test_zero(ci, ci_off) ||
> -			     (memcg_id && *memcg_id !=3D __swap_cgroup_get(ci, ci_off))))
> +			     (objcgp && objcg !=3D objcg_map_get(&ci->owner_map, ci_off))))
>  			return -EBUSY;
>  	} while (++ci_off < ci_end);
> =20
> +out:
> +	if (objcgp)
> +		*objcgp =3D objcg;
>  	return 0;
>  }

[Severity: Medium]
Can comparing raw objcg pointers here silently demote large-folio swap-in
for a single memcg?

charge_memcg() assigns a per-NUMA-node obj_cgroup to each folio, and
reparented offlined children also keep distinct obj_cgroup pointers.
Contiguous swap slots from one mem_cgroup (e.g. under MPOL_INTERLEAVE)
can therefore carry different objcg pointers where private_id matched.

Because __swap_cache_alloc() passes objcgp =3D NULL on its pre-allocation
check, the mismatch is only caught after allocating the large folio,
causing a wasted folio allocation and free at every attempted mTHP order
down to order-0.

Even when all slots share the same objcg, calling out-of-line
objcg_map_get() per slot performs nr + 1 O(K) chain walks under ci->lock
instead of an inline load or a single bitmap-range check.

[ ... ]

> diff --git a/mm/swap_table.h b/mm/swap_table.h
> index 072625d60d540..76fd7f30d1f5a 100644
> --- a/mm/swap_table.h
> +++ b/mm/swap_table.h
> @@ -322,62 +317,20 @@ static inline void __swap_table_clear_zero(struct s=
wap_cluster_info *ci,
>  #endif
>  }
> =20
> -#ifdef CONFIG_MEMCG
> -static inline void __swap_cgroup_set(struct swap_cluster_info *ci,
> -		unsigned int ci_off, unsigned long nr, unsigned short id)
> +static inline int __swap_cgroup_set(struct swap_cluster_info *ci,
> +		unsigned int ci_off, unsigned long nr, struct obj_cgroup *objcg)
>  {
>  	lockdep_assert_held(&ci->lock);
> -	VM_WARN_ON_ONCE(ci_off >=3D SWAPFILE_CLUSTER);
> -	if (WARN_ON_ONCE(!ci->memcg_table))
> -		return;
> -	do {
> -		ci->memcg_table->id[ci_off++] =3D id;
> -	} while (--nr);
> +	return objcg_map_set(&ci->owner_map, ci_off, nr, objcg,
> +			     SWAPFILE_CLUSTER, GFP_ATOMIC);
>  }

[Severity: Medium]
Does promoting ci->owner_map inside __swap_cgroup_set() round up to an
order-1 slab and risk unbounded chain growth under ci->lock?

On 64-bit CONFIG_THP_SWAP kernels, SWAPFILE_CLUSTER * sizeof(struct
obj_cgroup *) is already PAGE_SIZE, so the 32-byte objcg_map_array header
pushes struct_size() to PAGE_SIZE + 32.  SLUB rounds that up to a
2 * PAGE_SIZE slab (8x the previous 1 KiB swap_memcg_table).

Shared clusters on multi-cgroup or multi-NUMA hosts readily cross the
promotion threshold.  Under reclaim, the order-1 GFP_NOWAIT |
__GFP_NORETRY | __GFP_NOMEMALLOC allocation fails, letting the chain grow
unboundedly to O(N) walks while retrying promotion on every new owner.

In __memcg1_swapout() this runs with IRQs disabled, and a GFP_ATOMIC
chain-node failure in __mem_cgroup_try_charge_swap() returns -ENOMEM,
causing folio_alloc_swap() to return -E2BIG and split THPs unnecessarily.

[ ... ]

> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index bad1e45878cc6..456a7111c536f 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c
> @@ -2022,20 +2004,21 @@ void __swap_cluster_free_entries(struct swap_info=
_struct *si,
>  			__swap_table_clear_zero(ci, ci_off);
> =20
>  		/*
> -		 * Uncharge swap slots by memcg in batches. Consecutive
> -		 * slots with the same cgroup id are uncharged together.
> +		 * Uncharge swap slots by memcg in batches. Consecutive slots
> +		 * with the same cgroup are uncharged together.
>  		 */
> -		id_cur =3D __swap_cgroup_clear(ci, ci_off, 1);
> -		if (batch_id !=3D id_cur) {
> -			if (batch_id)
> -				mem_cgroup_uncharge_swap(batch_id, ci_off - batch_off);
> -			batch_id =3D id_cur;
> +		objcg_cur =3D __swap_cgroup_clear(ci, ci_off, 1);
> +		if (batch_objcg !=3D objcg_cur) {
> +			if (batch_objcg)
> +				mem_cgroup_uncharge_swap(batch_objcg, ci_off - batch_off);
> +			batch_objcg =3D objcg_cur;
>  			batch_off =3D ci_off;
>  		}
>  	} while (++ci_off < ci_end);

[Severity: Medium]
Is calling __swap_cgroup_clear() with nr =3D 1 inside this loop adding
unbatched O(nr_pages * K) walks and bitmap scans under ci->lock?

In chain mode, each single-slot __objcg_map_clear() walks from map->head
and calls bitmap_empty() across the full SWAPFILE_CLUSTER bitmap whenever
a 64-bit word becomes zero.  Freeing a single-cgroup 2 MiB THP performs
512 out-of-line calls and 8 full-bitmap scans under ci->lock.

In array mode, passing nr =3D 1 calls obj_cgroup_put_many(objcg, 1) per
slot, issuing a locked atomic decrement per slot for offlined cgroups
instead of batching.  Comparing batch_objcg !=3D objcg_cur also splits
mem_cgroup_uncharge_swap() batches across NUMA nodes of the same memcg.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-b4-objcg-m=
ap-v1-0-a896dc7ca970@tencent.com?part=3D4

