Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8A010606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 07:39:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bDIYhToQ
Received: by kanga.kvack.org (Postfix)
	id 27F486B05B8; Thu, 17 Dec 2026 02:39:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1BC536B05B9; Thu, 17 Dec 2026 02:39:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 035786B05BA; Thu, 17 Dec 2026 02:39:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id BDC176B05B8
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 02:39:02 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 5420240222
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:39:01 +0000 (UTC)
X-FDA: 85552673682.25.68B41C9
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf20.hostedemail.com (Postfix) with ESMTP id 9E4331C000A
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:38:59 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bDIYhToQ;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797493139;
	b=Q/M90A6sLYXJTcrz7nqksme0g5YMP8jkwS7YZZc66GTniBnncSDpMV34+MZIWVYCUKUJBs
	OiguVLB+HrW6ANyIWe1XmsG91yXqwZXKW4o6vV9dM9q3LSbfZYHFHRUqUuUcSjgcb9G0s5
	naUNA13oHr88INgFJS5+qK7OVZ/4Fmg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797493139;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kMD8m7ST1fKpN6TAGeq41anZrV8n5gOYzltfGKrkFQo=;
	b=steq+oXmJN5wzIsfD50rthSIHILKaVaOSYckdPPKOx+62b1aucMKtk/0NC7Zw2gT4+8xUW
	5noDgjfXqVecLpy68t/VSal9TqGBY2R2wqKdnWP8+xNYBFnbvzWEnwFI1UPb8czMDNpAyI
	rT54EUjb2r6PKihjCd10NwAWmvsgG3Y=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bDIYhToQ;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E13F443473;
	Thu, 17 Dec 2026 07:38:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45DF71F01564;
	Thu, 17 Dec 2026 07:38:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797493138;
	bh=kMD8m7ST1fKpN6TAGeq41anZrV8n5gOYzltfGKrkFQo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bDIYhToQnK08V0ZVLAeYMvZG7AhOmdY8biC0vCGc0C41eiJLcD0U/xushFWmtiawA
	 7zN5hCUP7KC3wwCyJMCshRHwJ5cHBQpxj8bLSRvHLCF5pe9IhJ7IWk4dzlyxaSQF0O
	 OkVnxuFv5dpYfYWo4+WzCOpirxVRHiHMfhn+aJyDC6kPLQMoVgpwT1r8PzFhPFXjdd
	 9pOT93hOh8E34W4/pXMKdyAVChzctxOlmWA1gzdPzgmiVZvtYoipTEs+/1cnaX5GyG
	 iBeJ5XJVhwK25xKkMyqfgTqmVLv1CHky+erIVu5yNFFw/MdMZFhXiyAgfc3m7jDlhv
	 pVIP05zJi6A5Q==
Message-ID: <sashiko-outbox-274701@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 09/28] mm/ksm: don't merge a migrated KSM folio into
 another KSM folio
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?RGF2aWQgSGlsZGVuYnJhbmQgKEFybSk=?= <david@kernel.org>, "Zi Yan" <ziy@nvidia.com>, "Matthew
 Brost" <matthew.brost@intel.com>, "Joshua Hahn" <joshua.hahnjy@gmail.com>, "Byungchul
 Park" <byungchul@sk.com>, "Gregory Price" <gourry@gourry.net>, "Ying Huang" <ying.huang@linux.alibaba.com>, "Alistair
 Popple" <apopple@nvidia.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Balbir
 Singh" <balbirs@nvidia.com>, "Yang Yang" <yang.yang29@zte.com.cn>, "Xu Xin" <xu.xin@linux.dev>, "Xiaokai
 Ran" <ran.xiaokai@zte.com.cn>, "Oscar Salvador" <osalvador@suse.de>, "Dan
 Williams" <djbw@kernel.org>, "Andrey Ryabinin" <ryabinin.a.a@gmail.com>, "Mike
 Rapoport" <rppt@kernel.org>, "Peter Xu" <peterx@redhat.com>, "Suren
 Baghdasaryan" <surenb@google.com>, "Chengming Zhou" <chengming.zhou@linux.dev>, "Hugh
 Dickins" <hughd@google.com>, "Jason Gunthorpe" <jgg@ziepe.ca>, "John
 Hubbard" <jhubbard@nvidia.com>, "Saurabh Sengar" <ssengar@linux.microsoft.com>, "Wei
 Liu" <wei.liu@kernel.org>, "Naman Jain" <namjain@linux.microsoft.com>, "Michael
 Kelley" <mhklinux@outlook.com>, "Roman Kisel" <romank@linux.microsoft.com>, "Dave
 Airlie" <airlied@redhat.com>, "Gerd Hoffmann" <kraxel@redhat.com>, "Baolin
 Wang" <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, "Nico
 Pache" <nico.pache@linux.dev>, "Ryan Roberts" <ryan.roberts@arm.com>, "Dev
 Jain" <dev.jain@arm.com>, "Barry Song" <baohua@kernel.org>, "Lance Yang" <lance.yang@linux.dev>, "Usama
 Arif" <usama.arif@linux.dev>, "Kiryl Shutsemau" <kas@kernel.org>, "Anshuman
 Khandual" <anshuman.khandual@arm.com>, "Vlastimil Babka" <vbabka@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, "Jens Axboe" <axboe@kernel.dk>, "David Howells" <dhowells@redhat.com>,
 =?utf-8?b?TWF0dGhldyBXaWxjb3ggKE9yYWNsZSk=?= <willy@infradead.org>, "Jan
 Kara" <jack@suse.cz>, "Muchun Song" <muchun.song@linux.dev>, "Dave Jiang" <dave.jiang@intel.com>, "Steven
 Price" <steven.price@arm.com>, "Rakie Kim" <rakie.kim@sk.com>, "Mel Gorman" <mgorman@suse.de>, "David
 Rientjes" <rientjes@google.com>, "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, "Kemeng
 Shi" <shikemeng@huaweicloud.com>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org, "Vivek Kasireddy" <vivek.kasireddy@intel.com>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Wei Yang" <richard.weiyang@gmail.com>
In-Reply-To: <20261216-fixes_core_4-v1-9-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-9-294d43c772ab@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 07:38:55 +0000
X-Stat-Signature: oj761r4noacx5ymnw9shtaa5ze9dn5da
X-Rspam-User:
X-Rspamd-Queue-Id: 9E4331C000A
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797493139-710292
X-HE-Meta: U2FsdGVkX1/dmVjvbBtaaqdksE6Pa2XY9kpLz7+agtL6Vy8H9iH1FZCOVFmEzuuHci0ig2qA+lKFOsNRD2GT2ZRijFfb8Jrz6xAMCttsqrttk/Vtv1PpEqlLIuAUh9Re3yZVe0s8LgqjzvXPbXFlbtOdjMNU4fPqOyj2pCSvQxDTBsUIDCPZmf8hypDijPSGgi5P2LHlH856QpKyYgXQ/lNeDmYTzKQcY06l3xX1TunS4YBZheNnBBnPOrdepd+cAjD9P7tH88N/mx0jsqJ/SxEQklt0a947gDbIa53zm6P76szleq0OosJjRMKzDwnTRDzvswgEHisU8oDLgpA/WvncmwbDXbcB2mKizKQHqhKPu2hDUoRv/60jfKsvdv7Oma4qeztpUXmWdO/Ds61GYIVcql+zoFovQxbN5iBaI+zG3rTr6/6P0xg2Kh+ci26ug1N9VrVTp4pfbNRIPkRX63Kl9R31ppiVTT2q5+byJjk+YmhmRcAOgRaU78JnTIgvJQPxtuIBQ1hv1PCzCQvb9ZbOrxnyx5piSjkWIPE9XaIp1OL2NkDC8WGfIZoqBTD7iQUHldbVx76eZr6/rq6CIjuZbio8ZPp7WXGpDEt+tX8P+JQlzz6XpUz6qpggtjlOytEykurs9zCxnIFBX4+LTORamDhnf3LagDKZ6rVW6bm4xWuRTJosNBwJKDdnr2owhA4MHT4zYjs6aYezTE8DDnUGYh2RwDzWeEoDU0LTNgETR/w6/eqyRW7UYbJxIhmnf/rfQbYJ0JhjpJHBqCcKdPVr/NgOi1Qv3jrvSjGoWhXlmH0362zcsHmrEhaVieaHun91wSELuHOGGU4mjsglHlB6ULn5lTQlEvnKaH3ZGib2HLAIWTOJNzfidk3XuoMjvw+jM7MFbNtVWYAEujOrT6k01DHmHYWNkhc8blz5EOgEyv4lhck8jlWL/miZG0riabIlN7WHzw6HrwNLGHq
 NCZUJafL
 tacdw/gBo0pAJOfmTCP6oKW+2xNkIijQQxTa01XHjA+yqFgjPVKs0lWjldRl6miN/hItwYj1fDvVv/UjzTE2cZfGzaWTZeUWgyT5aTtoAke02bAmWQKTvEd6qs6guAsH3eCN06J6CGGGEhmr/WKgGladryVM964Pb2e5mUUgsLbcWYwLT/HCr/AeC1aLFtvXAwRdjbp33H+yZNbGd7vOwuocMCBUXjGaYX3qWNZAx+iG49qbE9Xrj44pPACI1vJMRq114ODnL4X3t6pMwX6CcLG2jM17wVCuLzpqUVoUYne0BoQ6jbVyySQh9FCAI+iW+XEYx83CRjQ7nCfxd5XvPUvIO3QMthcz3zlhRzh6Ay5OCmmvW5M4sCsrZ/YCXzUV7H9ZurrFzKlTjJ383dIj9qj8g53SATwsliig8StLKjXWmKIl70CWeJdzP0CvCo7WAyltD5gO7uDUr/L4LZT+MEQj+XA9cPvxrrdiVT2Cw0KauN0HhWoGfMIe29566cDzpKH9CfyiyrWMfRGZUrYwoIOMnOY2o3XJ7L6VeZG9vw1mA+XNYIw2i4euNXjD+Qb0J03MjHRQUpI127YVy7doxV0FgYhrbYJhsVVwIc+ALPKuzofD18R8/mXTKS4paBBnGIkbGK+g1wT6KceHVyXFFoGvExuk8nylZUGzKuX9m6dp+SiaEjCk6cQZDNU8l0qifW4hi2ERzaZUrqAzkh0Ys1/EQqPTaAf6aR7OHL9Kw0n0vxmvP9PlQqE1lDjDgOLEYdOssCzFWRTMfaoICyUd6De1pMVRcPil4WbEtqQuPtJz61WnRh21YrdW6ObyGtNZrqhPJSp5W8pD1uGtBkMW52z9JZnNNrAVNylNmoMCBfqzDw+FStM++R5H6gNYXlV3YPPhK
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm/ksm: unreachable page_node branches in stable_tree_search()
  replace
--

commit 5518a448e4ce30a121850f94d6eb32325a92fca3
Author: David Hildenbrand (Arm) <david@kernel.org>

mm/ksm: don't merge a migrated KSM folio into another KSM folio

This commit changes stable_tree_search() to always add the stable node of a
migrated KSM folio to the chain on a match, instead of falling through to
merge it when its mapcount is at most 1.

> diff --git a/mm/ksm.c b/mm/ksm.c
> index 251aa801483d2..58490a1a0e5e3 100644
> --- a/mm/ksm.c
> +++ b/mm/ksm.c
> @@ -1975,18 +1975,13 @@ static struct folio *stable_tree_search(struct pa=
ge *page)
>  			new =3D &parent->rb_right;
>  		else {
>  			if (page_node) {
> -				VM_BUG_ON(page_node->head !=3D &migrate_nodes);
> +				VM_WARN_ON_ONCE(page_node->head !=3D &migrate_nodes);
>  				/*
> -				 * If the mapcount of our migrated KSM folio is
> -				 * at most 1, we can merge it with another
> -				 * KSM folio where we know that we have space
> -				 * for one more mapping without exceeding the
> -				 * ksm_max_page_sharing limit: see
> -				 * chain_prune(). This way, we can avoid adding
> -				 * this stable node to the chain.
> +				 * We cannot merge a migrated KSM folio into
> +				 * another KSM folio, so add its stable node to
> +				 * the chain.
>  				 */
> -				if (folio_mapcount(folio) > 1)
> -					goto chain_append;
> +				goto chain_append;
>  			}
>
>  			if (!is_page_sharing_candidate(stable_node_dup)) {

[Severity: Low]
Does unconditionally jumping to chain_append when page_node is non-NULL
leave dead code under the replace label in stable_tree_search()?

The only goto replace is later in the same else branch, so page_node is now
always NULL when replace is reached.  Both if (page_node) blocks under
replace are unreachable and can be dropped, simplifying replace to always
return NULL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-fixes_core=
_4-v1-0-294d43c772ab@kernel.org?part=3D9

