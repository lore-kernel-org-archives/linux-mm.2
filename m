Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E4A0F606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 22:10:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jLxquP7E
Received: by kanga.kvack.org (Postfix)
	id 1CFCA6B05C5; Fri,  4 Dec 2026 17:09:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1A7E46B05C6; Fri,  4 Dec 2026 17:09:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0489C6B05C7; Fri,  4 Dec 2026 17:09:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id D4E676B05C5
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 17:09:36 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 70665A05B4
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:09:36 +0000 (UTC)
X-FDA: 85507693152.17.0F231B3
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id A82241C0010
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:09:34 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jLxquP7E;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796422174;
	b=4heiVlCYJb3nJ75IewZlwU2gcOJ9NwLO5kSGxBpGbrIM3vl9IKGfffXLq7GX1YjJ2OXbAY
	EFXckQWGPqpVYdUn4x/aMoC5PI18QEPhj7QB9Mp4iXKA49mQYU1lBi0V/0T1GDrRW7ldqh
	jVTpYwPAVW4ao2CqjtYgzrRfokA0t7M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796422174;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9q5dHDJNnOkCNE76TkIFFj+FfeqxbyhIcx/aY2qpz48=;
	b=tVD4edxmTUeBcNHOtbHscMCVCfx5KWr9+eAsBaTW9+4BYcSr2o05lNmR9jH5e1gb886bid
	E/l5xZlfFjq4lDTSlVLJ3tJ7CGqjcCM1ojRXBzQkWiUr5aHkmD6q2qLQrh38nlxXbV+e8n
	KYEBHg7Sa/1y8LL82ItfAbhn4NENuRE=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jLxquP7E;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E9BFF418B1;
	Fri,  4 Dec 2026 22:09:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CF8A1F00936;
	Fri,  4 Dec 2026 22:09:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796422173;
	bh=9q5dHDJNnOkCNE76TkIFFj+FfeqxbyhIcx/aY2qpz48=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jLxquP7ElEq1felV6pKsrTmoPdo7Ee2tJ6Kyb/VVenkTvhYGKEAQV6St0LMbiA0KB
	 O0ODeqCweE0nh3L9zCvA+7mUoOrpoMrGMCL8DSiAKIDybstGgp9OlQhzn+w1kf6TgG
	 cXhxVkaBtS4SDIwNlm/yiN6Z2tsh37da83u6BkQcyBdBFqC/yb5pgiXT0GK8ECgDcr
	 z7Ugq2jMqrvuezraS9grVeRKirgtNDAhub3ahJ3ZWLj4Qeg4MjZnjd0aSZmQg7m505
	 06+rP6HdhKNIdGDSD9cE2EQuBaV+prAaMcQFL4sL9J4tkGOKnclde34+cc4OcctyKe
	 OGFTndx7D36yQ==
Message-ID: <sashiko-outbox-250733@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 15/20] mm, swap: add vmstat and memcg counters for
 vswap
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nhat Pham" <nphamcs@gmail.com>, linux-mm@kvack.org
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Chris Li" <chrisl@kernel.org>, "Kairui
 Song" <kasong@tencent.com>, "Kemeng Shi" <shikemeng@huaweicloud.com>, "Baoquan
 He" <baoquan.he@linux.dev>, "Barry Song" <baohua@kernel.org>, "Youngjun
 Park" <youngjun.park@lge.com>, "Johannes Weiner" <hannes@cmpxchg.org>, "Yosry
 Ahmed" <yosry@kernel.org>, "Chengming Zhou" <chengming.zhou@linux.dev>, "Qi
 Zheng" <qi.zheng@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Axel
 Rasmussen" <axelrasmussen@google.com>, "Yuanchu Xie" <yuanchu@google.com>, "Wei
 Xu" <weixugc@google.com>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Michal
 Hocko" <mhocko@kernel.org>, "David Hildenbrand" <david@kernel.org>, "Liam
 R. Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Hugh Dickins" <hughd@google.com>, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Muchun
 Song" <muchun.song@linux.dev>, "Arnd Bergmann" <arnd@arndb.de>, "Karl
 Mehltretter" <kmehltretter@gmail.com>, "Dapeng Mi" <dapeng1.mi@linux.intel.com>, "Marco
 Elver" <elver@google.com>, "Ethan Nelson-Moore" <enelsonmoore@gmail.com>,
 =?utf-8?b?Qm9yaXNsYXYgUGV0a292IChBTUQp?= <bp@alien8.de>, "Jeff Layton" <jlayton@kernel.org>, "Tejun
 Heo" <tj@kernel.org>, =?utf-8?b?TWljaGFsIEtvdXRuw70=?= <mkoutny@suse.com>
In-Reply-To: <20261203220010.1302207-16-nphamcs@gmail.com>
References: <20261203220010.1302207-1-nphamcs@gmail.com>
 <20261203220010.1302207-16-nphamcs@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 22:09:32 +0000
X-Stat-Signature: hs14b9d16uihp39tryjpo51kkntwrz7n
X-Rspam-User:
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: A82241C0010
X-Rspamd-Server: rspam01
X-HE-Tag: 1796422174-158578
X-HE-Meta: U2FsdGVkX1/G15WEITZkbtUDjsw1e2CXIZtqZ6t65Y+ZJFUGWl6HlzsblexBR/pEBfTDqibzq9VokAL7ZBqAtR65Ov8z0R3hAl9MAuH51SorpCvi4fpDY8nTXbMGTCsO0vGj9WebifzOY7iJOPBU48pjf71X3RNz6gBWadFp88zPU16b3ZfneuMFugZ4EblA4pM5sIrQiJbQiYehO7ItzEajluVI1wqzgauHAN2sEvK3GNEYVznyrmcsTgtsUAu/eiHhH+Aj/Cy68WCXATt4FciaH7t5rXaAVs7wUAXKNXJXuqzAXtSRtBIpg36yoamAeREgpTCL8IHsmcIIvUonhnYVqEd4Rz0GJYIuhPHabXCsS3c+jVXhgfiOKIstD5r7xwL6YLRX2y9HgAws2jaY3MdeQ12jed76kU0QTjm2hMUbSCOxE/cpPfIX5FWFDZvZX2TN8jRYIyQEkZ6kTqm2HWbEJ+te3n/7lazmuLTQVxXyMyqijlQjErazt1tsLUnS3rndsJQDLCRspU3H8NQxLZaUc2hsb3PZO50Zv9SBXNfeMyLWoqSYgWgbrrpLcKBRT50HcJR3h3yQgUnwt5hYnWmTpXQzUkVPp1pwr99GmRz+Nywwizht9JXovpR9GzNDXgopoZBCDdxSZMJLjnidVZwRfRvMq3aSyhnSZ6j1sKqnXfNUeSuRuI0g4mr0vkA4ISHkV01jQGbW1FeXpB2DKL2vZ32wFo4o2Z0VRD1QrPxDy2bxRD04ENRIOBeIow9YHZoowD29ZBzdfFqUvJXYs4xja9/W2xasGBo5pxVsYDSJ2YxOcDyviEw9yzbFZjrHGs5zFaLiBCLIH2w1aToipKfwt48c7Kr0PyScGwIbS2nIoILB12MFxSz/Bx+6mX8NIE0hBjTjKFxJZuBA1Z9DlOrOfyjRq7WuaUsvlYFp4nemdVwHDBGrxBTqH7hGO5HGrS+ubRRL8ga1pewWYlm
 YDAc6oWv
 OQX9zOB9OFsKz9tviXvaA2lVJKjLSouARILxf6lbNP2Vun5doO5ImNNBLi4lFH4PWQcSjUAFQB8BPv016Te9x+lFuMqGs/N8ueao9MycuOv6Z7TTTxIflKOqTy608UjFpnVegY6sxRmqUNppMuBd953A5QDd277nikC2BDJXfBShFcZUcz8MV/EQDZ9YTjUjug3nW3m9j7/RIY5smM2fA6VbdvYuh64qcsqh2D10QA6AQEnblO/usP/dAf+dOOpvBiAKfFb3YaXKDu+2T2aioTtpu5tVD3ZAtyfKmvzN8qkRZkxylKpSq8nPzMu2kgTnlAB/udr17J4D7qk2tZ87eOW0DGOssoaH0I6yGBnmYn1ZEzXUucfM50YyIYm+ozSMeEN1XEuZb30DUocOKxCdizNz3wnDoh3XpoYA5SR1uwUlh/FtAYvIU7QyuJNQ352JmS4t8nsuYKylUeboDrNx43YxUhOfAIg6ZVRJ4Jv5AygK24vxaIduCsP8n+Cvx4KE8Xg4MTfKsNb3Sil3tO7SnvTqmIXkgF+xaTIQ9A1uLRQZcyPstUYcAqpYiALhgpMAFMLfhanZ7riw9OB0rqklFlhEdxkg+2v3b8jF4vYU3Z9Y1HSIrKRuapdJ70k6gz5jeUetxGyF6NHlk2ZdfEtOqnYJWKyDhRvz/RRptUqEupPFZCx1i4HDJWRWzV8tmerfPjmZaTHY0bDDYgdI9TGShIOJGhGOAxtKeU4qgyhsXMA/BhbKGQtYly9Omg9g4IxaIVUs7nNL2rsRfX/KbLmr/CSk/gKpo6nVkh2R2dkXreuMttKa4EdeD1t+zb4yeJ73FXidY
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] mm: missing cgroup v1 swap-in rollback in
  swap_cache_del_folio() callers
- [Low] mm: redundant mem_cgroup_private_ids XArray lookup in
  __mem_cgroup_swap_put()
- [Low] mm: unnecessary mem_cgroup_private_ids XArray lookup in
  __mem_cgroup_swap_get()
--

commit d0f68463326459f383de74db00757c571c68f75f
Author: Nhat Pham <nphamcs@gmail.com>

mm, swap: add vmstat and memcg counters for vswap

This commit adds nr_vswap to /proc/vmstat and vswap to cgroup v1 and v2
memory.stat to report virtual swap usage.  It tracks MEMCG_VSWAP while
virtual swap slots hold a cgroup owner ID and restores it in
memcg1_swapin_abort().

> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index 571f375b2e7f7..5811ad3889dff 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c

[ ... ]

> @@ -6088,6 +6092,8 @@ void memcg1_swapin_abort(struct folio *folio, struc=
t swap_cluster_info *ci)
>  		page_counter_charge(&memcg->memsw, nr);
>  	if (nr_swapfile)
>  		mod_memcg_state(memcg, MEMCG_SWAP, nr_swapfile);
> +	if (is_vswap_entry(folio->swap))
> +		mod_memcg_state(memcg, MEMCG_VSWAP, nr);
> =20
>  	for (i =3D start; i < end; i++)
>  		if (__swp_tb_get_count(__swap_table_get(ci, i)))

[Severity: High]
Does memcg1_swapin_abort() miss the other paths that discard a clean
swapcache folio via swap_cache_del_folio()?

memcg1_swapin_abort() only runs from swap_cache_del_folio_rollback(), whose
sole caller is zswap_writeback_entry().  When do_swap_page() drops a freshly
swapped-in large folio after swap_cache_folio_mappable() fails (for example,
racing with MADV_DONTNEED), it calls swap_cache_del_folio() instead.

Because memcg1_swapin() already cleared the owner IDs and uncharged memsw,
MEMCG_SWAP, and MEMCG_VSWAP for the whole folio, skipping rollback leaves
remaining referenced slots with owner ID 0 and permanently drops their
cgroup v1 accounting while they stay counted in nr_vswap.

Repeating this lets an unprivileged cgroup v1 workload bypass
memory.memsw.limit_in_bytes and consume unbounded global swap or vswap
space.  unuse_pte(), shmem_swapin_folio(), and me_swapcache_clean() have the
same issue and should also use swap_cache_del_folio_rollback().

[ ... ]

> @@ -6126,7 +6133,12 @@ unsigned short __mem_cgroup_swap_get(struct folio =
*folio)
>  		return 0;
>  	}
> =20
> -	return mem_cgroup_private_id_get(memcg, nr_pages);
> +	id =3D mem_cgroup_private_id_get(memcg, nr_pages);
> +	if (is_vswap_entry(folio->swap)) {
> +		memcg =3D obj_cgroup_memcg(obj_cgroup_from_private_id(id));
> +		mod_memcg_state(memcg, MEMCG_VSWAP, nr_pages);
> +	}
> +	return id;
>  }

[Severity: Low]
Is the obj_cgroup_from_private_id() lookup needed here?

__mem_cgroup_swap_get() already has memcg, and mod_memcg_state() walks past
dying cgroups via get_non_dying_memcg_start() to the same non-dying
ancestor.  Calling mod_memcg_state(memcg, MEMCG_VSWAP, nr_pages) directly
avoids a global XArray lookup on every vswap allocation during reclaim.

[ ... ]

> @@ -6266,10 +6278,18 @@ void __mem_cgroup_swap_uncharge(unsigned short id=
, unsigned int nr_pages,
>   * __mem_cgroup_swap_put - drop the private ID refs taken for swap slots
>   * @id: the pinned private ID
>   * @nr_pages: number of refs to drop
> + * @is_vswap: release virtual-swap accounting along with the refs
>   */
> -void __mem_cgroup_swap_put(unsigned short id, unsigned int nr_pages)
> +void __mem_cgroup_swap_put(unsigned short id, unsigned int nr_pages,
> +			   bool is_vswap)
>  {
> +	struct mem_cgroup *memcg;
> +
>  	guard(rcu)();
> +	if (is_vswap) {
> +		memcg =3D obj_cgroup_memcg(obj_cgroup_from_private_id(id));
> +		mod_memcg_state(memcg, MEMCG_VSWAP, -nr_pages);
> +	}
>  	mem_cgroup_private_id_put(id, nr_pages);
>  }

[Severity: Low]
Can this avoid looking up id in mem_cgroup_private_ids twice when is_vswap
is true?

mem_cgroup_private_id_put() repeats obj_cgroup_from_private_id(id) under
ci->lock on every vswap free batch via memcg_swap_free().  Saving objcg and
calling __mem_cgroup_private_id_put(objcg, id, nr_pages) directly, as
__mem_cgroup_dir_phys_swap_free() does, avoids the second XArray lookup.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203220010.1302=
207-1-nphamcs@gmail.com?part=3D15

