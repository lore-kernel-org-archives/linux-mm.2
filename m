Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8AAC9606A696
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 19:27:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uj3JGILL
Received: by kanga.kvack.org (Postfix)
	id 42D546B05B5; Wed,  9 Dec 2026 14:26:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 404F66B05B7; Wed,  9 Dec 2026 14:26:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 341B36B05B8; Wed,  9 Dec 2026 14:26:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A49486B05B5
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:26:57 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 378401C3D0D
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:26:57 +0000 (UTC)
X-FDA: 85525427274.07.BDB20C4
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id 839B7180006
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:26:55 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Uj3JGILL;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796844415;
	b=7EuS9FISYiP17xm6yD6jVIlGEcebGwvVIeSY61xUiyNYel4P4YoazhdOM9bqidM/sQLxV2
	W1bTDCElh6vkOqvMWzI9uCRs60khi/hRlQrfaFZCIDfWemCMicCm8IwGuGJQxT2POWGHCd
	TAMHYVgSoVTD7a0aDoHmPQkOtjl+9So=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796844415;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fgiRo2boMNHLAv5Odwu2q5DX9YPZkajC1UIigYjhSRE=;
	b=nh4QE4tUpWnY6YVe3WC9YRzX19gGxtF1cXjIiBQQnH5NqgUV/e41Huilpd5gKv7URuj/ec
	6GWj+8a6Bqo1HrWCkEi61ADTCuFZ277EQ7PH+tuJ9hwkc5b7aRxD67sbxz0gHpyP/0jqX5
	S5EToNxTI037qZXi6vUNYsYctNE64p4=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Uj3JGILL;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C5AAB4237C;
	Wed,  9 Dec 2026 19:26:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79CDE1F0092B;
	Wed,  9 Dec 2026 19:26:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796844414;
	bh=fgiRo2boMNHLAv5Odwu2q5DX9YPZkajC1UIigYjhSRE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Uj3JGILL2pXubUfRFPuM3GP1RXFJMzWAEkhHbsm8g5mlOpN5tLIxPIGXX32jYugrW
	 MZp/5JzKQT+ik072qGd1yEJyvf5zk3D7T4LPmbKZRNls5lFLSTsbfGolgCQlGsLGyP
	 Px0m76OyMba0e4aF+Et2bv0nYQ0Qw4nNhHR/0BN7TaWI2T8nQjVbaSZKbrI8fyZJ1c
	 324uzVtRNwTBVwXlpYxIiTdtk/cfhSvIH5zBdovoEX7rLnyauDBeB66cgQyHSD78vP
	 /uS0A4WzhLuKj3EH0UBZSPF1+JTLZeZui1kzJ+Kwxfq769rmX6w61OFJMAn3COc5JN
	 uLSu1GZS6GvtQ==
Message-ID: <sashiko-outbox-259463@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 5/9] mm/workingset: hand the eviction objcg to the
 shadow container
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
In-Reply-To: <20261209-b4-objcg-map-v1-5-a896dc7ca970@tencent.com>
References: <20261209-b4-objcg-map-v1-0-a896dc7ca970@tencent.com>
 <20261209-b4-objcg-map-v1-5-a896dc7ca970@tencent.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 19:26:53 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 839B7180006
X-Rspam-User:
X-Stat-Signature: ezg3uacz5ibqi7jtfiu9kxr4cszut5y9
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796844415-631371
X-HE-Meta: U2FsdGVkX1/E6hICRJ+6IWqCwdaHop710r9EMEblQyy9lHLZfZmVv3amC/mF8imQ+FJAWiaYw8bEUSBTM7DtCLXolMBGSSd/F1oTQxAx1bXSkMZLIllEicRm4iXak6RooGK8Zdw7SDTqgWezWf3K8PdqKrxJd8BxWCCgFvpexImdnx+tKqw9D62DMYlg4Wt6lLpWYKNtNl77EPt/BmcisaNNG+n3yFPAtgI90BJhq9KqDplV5d4ep/OklCMnPDJ2TuTHMOhO1yQfWodryEOtRNtUnnaa23peGtoWQfwV7/v/sHPwdJXej89zyZmslgamS1+exVU6tiE2omSDxUX9rlbOIkgZS3gKlZRz/V3Mbb4HiNqCQhkEqHaOSPi0f+uWXgqJXbs2nl0hSDYM2iYLtD+g8FW/RZz/QeLnUD5KoTaumM+j5rcLkDL90kYQVyKGp+PdTOL9to1AgrTqVA6++8TymOz7Lrvg9fcvsh/Rnd8e9LdtJlGcx2Bd3Z0NW92qLS7iaTOa6AVGxUDZLus4or+GJIi3lCo2OKaOx/AD6QgesiObyu53eDpspZLzqEbtc4PZ4Hc+IuMQk21QCAqdQvQHg2+RsgWxCjdiY0Jhb+c5t3cJF0RPNIqDhBQv1l3hN0L5IQZ9kwWMTImNiBUPaZrDJFz+UXy0oD+Lj0h3mY3xMPfQ4b1TtUGdjuem+Bf5Ag2lymUd2vo4OteFq/jxTLTNXlcp7sI0xCaMcH69dC3XgzjBIxSmJkUZnJV29w3YhULWQTn1Jss5xnRHIy9gqtF/Ghn+5ehyp8MOWCkj5q7Z5fgczSSYM1AMSxLXKka9dUqJndPWMqZk93Rch8CS0qldK4TbHhUDt0tF3WUsskZR6BaARS57+G/m9SJsTRyIQNuneKeq2hEjhQ0wjUl2PCjjfzDGbOAoe31YU51kV6NrnCQPzWiaprMB+XTHiaZFuTJ4bKtGddLuqC3x2em
 JRKqmbQQ
 nz2BqjtsAFNYuMtpIuHOHp26+N79PDDKN0lzC3ngtVowp+SmZZ2ZkwacDqokHQQyOuY1Gzjb5fpDl96JMyEtI1neZRnWzB3218FGQ8Zd5YCtsa6uRQfx5jmpNTSwdiqDccg/kyWH2f+AVLCqrR8hhMgYtC6mgroDarpW2TcPLs4hNIAUDWlOkgewZ6+I7H/tPmHYBAz933ZAu+6fvM0weCV+U5cRnSmScLW2TUKqvcyMiCBdsATKOXTmD9nA493xYVR2NiNHOeNrnAiO83K/GLTJngfZxAzAMi4P9tb9h3UaeMQ5kp2DZWBldURcbe3u912L2ZaWryQlRUzyDTST3VMa3P7KUFG3fQ8MATlAqNDeD5gEj2RYjOHT0I2aCTsqmGvafUbEqUzhoQro0c4apPR++fdBUx8xqb+VSQemgUjhc4bNakwnoRQ8iXB7R1pBTgw8ik56ONp9RFomx5kZwB2vpXRg5fgVq9e3m1fZfx/EdvSytgecEAkZT8q8F89jRSw/1aROPlEtRhFXHOjNE2wcVjuWMhtbgFT66go0If96F8wBpOSUwEMgOAd6FuOIa0i4CKBf0DPkdLlMkz1YdKbRy9qK8bKM80iDnuM87QpT9EAyqeNtEJOmew7bAWh+3dznqubu+DRy/aBTzNXq0phugN1p5n9M1okfFIgDu1WpFkCWfhoaT0i3gdVD1+79s2EOaPBWPB8JNsY7MUZFciBoVRh2ANQOj63u+ItVwO52xc8huISCQIGksVGhcqvYep2qu1n/bUEaIMU5va/CLtKwNpw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] mm: workingset_update_node() reads cold objcg_map cacheline
  on clean updates
- [Medium] mm: page_cache_delete() omits __GFP_NOMEMALLOC in
  xas_set_objcg()
- [Low] mm: workingset_eviction() skips nonresident aging for dying
  target_memcg
--

commit 94b415d2cdff654b79a8fc77a072a21a7a7c3703
Author: Kairui Song <kasong@tencent.com>

mm/workingset: hand the eviction objcg to the shadow container

This commit wraps workingset shadow values and their eviction obj_cgroup in
struct workingset_shadow, pins the eviction objcg in workingset_eviction(),
records it via xas_set_objcg() in page_cache_delete(), and clears the node's
objcg map in workingset_update_node() when no shadow values remain.

> diff --git a/mm/filemap.c b/mm/filemap.c
> index b529d7511cbd1..1112b505fe973 100644
> --- a/mm/filemap.c
> +++ b/mm/filemap.c
> @@ -128,22 +128,25 @@
>   */
> =20
>  static void page_cache_delete(struct address_space *mapping,
> -				   struct folio *folio, void *shadow)
> +				   struct folio *folio,
> +				   const struct workingset_shadow *shadow)
>  {
>  	XA_STATE(xas, &mapping->i_pages, folio->index);
> -	long nr =3D 1;
> +	void *shadow_val =3D workingset_shadow_val(shadow);
> +	struct obj_cgroup *objcg =3D workingset_shadow_objcg(shadow);
> +	long nr =3D folio_nr_pages(folio);
> =20
>  	mapping_set_update(&xas, mapping);
> -
>  	xas_set_order(&xas, folio->index, folio_order(folio));
> -	nr =3D folio_nr_pages(folio);
> -
>  	VM_BUG_ON_FOLIO(!folio_test_locked(folio), folio);
> =20
> -	xas_store(&xas, shadow);
> -	/* If xas_store() didn't clear marks, do it now */
> -	if (shadow)
> +	xas_store(&xas, shadow_val);
> +	if (shadow_val) {
> +		/* If xas_store() didn't clear marks, do it now */
>  		xas_init_marks(&xas);
> +		if (objcg && xas_set_objcg(&xas, objcg, GFP_NOWAIT))
> +			xas_store(&xas, NULL);
> +	}

[Severity: Medium]
Can this xas_set_objcg() call dip into PF_MEMALLOC emergency reserves during
reclaim?

The only caller passing a non-NULL shadow is __remove_mapping() during
reclaim, where PF_MEMALLOC is set and xa_lock_irq() leaves !in_interrupt()
true.  When the xa_node already holds shadows for another objcg,
xas_set_objcg() -> objcg_map_prepend_node() calls kzalloc() with GFP_NOWAIT.

Without __GFP_NOMEMALLOC, __gfp_pfmemalloc_flags() grants ALLOC_NO_WATERMAR=
KS
and clears ac->nodemask, letting this disposable metadata consume emergency
reserves even though page_cache_delete() already drops the shadow on -ENOME=
M.

Passing GFP_NOWAIT | __GFP_NOMEMALLOC here, matching objcg_map_to_array(),
would avoid tapping emergency reserves.

[ ... ]

> diff --git a/mm/workingset.c b/mm/workingset.c
> index 79cfaefad772f..c6f62c1b13415 100644
> --- a/mm/workingset.c
> +++ b/mm/workingset.c

[ ... ]

> @@ -411,17 +416,23 @@ void *workingset_eviction(struct folio *folio, stru=
ct mem_cgroup *target_memcg)
>  	VM_BUG_ON_FOLIO(folio_ref_count(folio), folio);
>  	VM_BUG_ON_FOLIO(!folio_test_locked(folio), folio);
> =20
> -	if (lru_gen_enabled())
> -		return lru_gen_eviction(folio);
> +	if (lru_gen_enabled()) {
> +		lru_gen_eviction(folio, shadow);
> +		return;
> +	}
> =20
>  	lruvec =3D mem_cgroup_lruvec(target_memcg, pgdat);
> +	objcg =3D lruvec_tryget_objcg(lruvec);
> +	if (!mem_cgroup_disabled() && !objcg)
> +		return;
>  	/* XXX: target_memcg can be NULL, go through lruvec */
>  	memcgid =3D mem_cgroup_private_id(lruvec_memcg(lruvec));
>  	eviction =3D atomic_long_read(&lruvec->nonresident_age);
>  	eviction >>=3D bucket_order[file];
>  	workingset_age_nonresident(lruvec, folio_nr_pages(folio));
> -	return pack_shadow(memcgid, pgdat, eviction,
> -			   folio_test_workingset(folio), file);
> +	shadow->val =3D pack_shadow(memcgid, pgdat, eviction,
> +				  folio_test_workingset(folio), file);
> +	shadow->objcg =3D objcg;
>  }

[Severity: Low]
Does returning early when lruvec_tryget_objcg() fails skip nonresident aging
on live ancestor lruvecs?

If target_memcg is offlined while classic-LRU reclaim evicts already-isolat=
ed
folios, __memcg_reparent_objcgs() clears pn->objcg so lruvec_tryget_objcg()
returns NULL.  Returning before workingset_age_nonresident() skips its
parent_lruvec() walk, omitting nonresident_age updates on live ancestors.

Calling workingset_age_nonresident() before the early return would preserve
ancestor aging while still leaving the shadow empty.

[ ... ]

> @@ -644,6 +655,13 @@ void workingset_update_node(struct xa_node *node)
>  	 */
>  	lockdep_assert_held(&node->array->xa_lock);
> =20
> +	/*
> +	 * A node-wide default owner covers unset slots and is not dropped by
> +	 * per-slot clears, so tear down the map once no shadows remain.
> +	 */
> +	if (!node->nr_values)
> +		xa_node_clear_objcg(node);
> +

[Severity: Medium]
Does calling xa_node_clear_objcg() unconditionally when !node->nr_values pu=
ll
in a cold cacheline on every clean page-cache update?

__filemap_add_folio() and page_cache_delete() invoke workingset_update_node=
()
on every folio added to or removed from a shadow-free xa_node.  Even when
nr_values was already zero, xa_node_clear_objcg() -> objcg_map_empty() loads
node->objcg_map.head at the tail of struct xa_node.

Because radix_tree_node_cachep is created without SLAB_HWCACHE_ALIGN and wi=
th
a constructor, its 592-byte stride on 64-bit puts objcg_map in the same
64-byte cacheline as the adjacent xa_node's hot header for 3 of every 4 nod=
es,
causing false sharing on concurrent multi-core page-cache workloads.

Only tearing down objcg_map when nr_values transitions from non-zero to zero
would avoid touching that cacheline on clean updates.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-b4-objcg-m=
ap-v1-0-a896dc7ca970@tencent.com?part=3D5

