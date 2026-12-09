Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2254A606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 06:38:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L+NYeTPM
Received: by kanga.kvack.org (Postfix)
	id 9EDEE6B05B6; Wed,  9 Dec 2026 01:38:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 99F546B05B7; Wed,  9 Dec 2026 01:38:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8DC4A6B05B8; Wed,  9 Dec 2026 01:38:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 5E8DD6B05B6
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:38:40 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 2FA62A030E
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 06:38:39 +0000 (UTC)
X-FDA: 85523491158.19.B4781D8
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf19.hostedemail.com (Postfix) with ESMTP id 918041A000B
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 06:38:37 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=L+NYeTPM;
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796798317;
	b=XqpzHAKYkx+QGDknu0I/4pcKmumitokzTxCxZoXSiEtmMoAdmoQ3hyYiQn0GwAbWnOkaza
	O35HOPW/eBbRiFri7Nx4sdXwZKrRTwT6UYS7rwmr/PNIP37NuARGMZsRjok9fFLMj3+r+j
	BMIxlhljpzwK0PMce9SjO6ZpK7x50yU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796798317;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2D2WZcPEoSMWW+gb82nIVw/F4jPjWEn138vyrTJoM5M=;
	b=P98dhXPsel6PBEVJ7eSSqNTvZYFAs299cw9lkNQ6LqGKoX5v9MMYBqET7n6bzFNZckIH7q
	a0Oj85Q4kU/v7F2lmdAJuEx4mkfQV+fl68sE5oRTWJ53rYHLWb8dazwnckBVkIRV/3LFax
	R3wOXSYZq0heiPj76y+Cw/zKC4P4EEI=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=L+NYeTPM;
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2C5D961B59;
	Wed,  9 Dec 2026 06:38:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F81A1F00936;
	Wed,  9 Dec 2026 06:38:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796798316;
	bh=2D2WZcPEoSMWW+gb82nIVw/F4jPjWEn138vyrTJoM5M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=L+NYeTPMCfPlO9cHh7p66+lFZsHjJmKyp8FpSE0uWSMzXjabYx0ZkZy0/AegvLLpy
	 bYjjO6ROTM2/nonfSZtVPCOasJ0MOVCBsfBGKvqS1a6rgslaWyAE0q6mTRSOFQdNdM
	 ZItA518ffeGaGDVodS6F92NIkIl5Pmj5mmk+XHrm70gwrBLcSmETJYu9gPccgnJc4e
	 RG6FbD+hmJUnPxsnixl+BQsXpfAy7KgoD1hVsN0LTGNPUIMOicXZakOet7NJdy0axC
	 9rg/3d0DkWYcZgnoakxoMia+ALhYVY2vOaxABp//Zsu7GMxYw3p0LVUhUdcWWgVyKT
	 AsSmzReHZiQpg==
Message-ID: <sashiko-outbox-258144@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 7/8] mm: zswap: Refactor and optimize
 zswap_store_pages() batch operations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>, hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, davem@davemloft.net, linux-crypto@vger.kernel.org
Cc: rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org
In-Reply-To: <20261208063714.20814-8-kanchanapsridhar2026@gmail.com>
References: <20261208063714.20814-1-kanchanapsridhar2026@gmail.com>
 <20261208063714.20814-8-kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 06:38:35 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: 918041A000B
X-Rspamd-Server: rspam03
X-Stat-Signature: s7fq99jrydhhp7qb78tn1sruy1smnrmd
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796798317-761744
X-HE-Meta: U2FsdGVkX1/NJP0082U0cF1DGGxXjR5oQ7v1H3RKOT+X0+enq16EnmuxCjEYIRJcdhoV54UlJL6SXtz0Zvsbs4/dRqesDh4JKpYIeh/xDO8/JqObBdgENeADXV3YcBkjAxT9JySX4P5E+4DiOe9CNBZXXjQaIu/ArRZEzO780GCVP0HpJB+A94M3f1OAZxSqO/PQYHXNDyEq6jo/6BnKGs8JxymvMiBhCNNqhw7GUW6KvSQoJ7uHjttL3OfLBoKJdhnbK+LzKQmp6AatV7ZLUkx+j1gXThKow/vnhLiEp6PxHti3QXhwpcXkD5pD9GJEnoe/WMQcJPCBamo1J6J2WWqdYScafE/Y4jHKTxfpl0wjb/bcjVhqn4zuRFfvt3pWHp2wK7YtFrnwOs/hR1xGEoB4VK+SAk8jOq2DZtMwId5zSr+wzfx3zDd56JcSxyLBJlBXY9VIpK4DmFdA/5fSaeFL13p0Vt4UmokG3zWBLuw7CRqHrfYOXoUoE7Y/JZsc3nkw+1QFR/bxsMtSfLzDCZDSQ+X9vefdWWF67fRAbGK5vpVB4MvjtMwQiP31SYbvMoSAbhPWip9WdY3AqhglE4wDLabywOnjrDVcWxPnlPoGIjrlsqq531vPmcnTE/+tsZKGnqkhDCFn44Bm5jKzmwPy9B5GPB2pNiW7qFjd6MJJPAhgymevholLUQ5HI8ggrkhvgJfJJLGhhgcFBIlH9qXzAMdBVz7MKdb1eX5uAbyhon4gjSf+nGfb1Pi75u6P2wy7FytvvKmi1rx9RYoVsYgF9d1V6ZXbjYQqL7iFhC2ypKe11tmzpp0lMoZyPC9e4I8nm2ad8IfyQFLfYFZ8PUmy93+/w3fmXBM7Pj97Fh+NIX9AQlWAUn6V16d2vGUwUHmJOQf0LnlzXomKpxjJJMxdRdP2H+MKCrMcBryaWauKb51G1tnNQe+RnD0ZNhGy1hclMuNSIshDp79tz9y
 uBxVNLPo
 1lzVncKaYzRTtykDv7sGeBeC2wKLB2QdrmBVrbcy8gyqqjFPtnmjdmc6B4scJCMvS8LoGMbphwCISDQY6GU3F+eAeRrILzKLwVwgdyvagTz8D7QTZrVq2uLZoOWzFWg9wBC8RKWe+PU1QWYpnjk8EGTTnJrB668lgpeVeXEyCzOD8H5yLULqnedhbkhcgnnxV0iQyhhlzZV0ZmI9hdVXrAPn1rT6Jlp71Mn5Asq+Xsh6ssbacJs2GAfAMmINJVFmDqrHKAwX/iF1FfNLz8tTXNcNwOpWr5Dn1B8NrvOfFAqTU3OUXxT2PO2uCoz/bmYM8xePNtzLzvxIFTmV2uKkZadbjDsI4j68yM1UcF+tejaMw3c4Y9SlsHakx7UAl3HtDN6qI+vO0KggYDy0wdwI123vyCr5BIOT6XwLEA0lJ26CNgsaucNDMaEt8n1399U3l26bnVcfXM6oOht8xSqHi4dFciR8QZhmOHx1PMSbMhelsDo/9DFb3WGv/aO7jHcu9b0ac4YDReTKg0b7qkBLGL4UpTfzdtm2/WUV7UAADmQQ3F8M0hrbfx9IrvoCcCWlVtU0/doQaBXmm4OPIzUr7dM63hIWG3arB7fembIqitI40QyMB02QCyFIo3lkjY5aHVa5DYGQOwuWVVRhWMqOg9FeIS9gGEFNi029H+UXx5u0aU32YCjeuNr9EiZjYkb1i2aFzya854uAiEXR4lre1ZYLUh2KkvQaN4dsc8DCl4PHcd1dYRdOUgZ7vGc+Pj6OgYTg3DsW+2RLZQYYn4WXfhZpzESAySTw+sKfwK8+9QltqUvodVCy1MaMQLA2zNrDaeahqg0c22mwIpihT7viO8nglDA6y3qEcDqeghrpCjHyz8+A=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: zswap: split ref/charge batching and drop
  zswap_store_pages() refactor
--

commit 21438796d31b31c51835dbd1f93c323fc490a31f
Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>

mm: zswap: Refactor and optimize zswap_store_pages() batch operations

This commit splits zswap_store_pages() into zswap_init_entries() and
zswap_tree_stores(), and batches pool and objcg reference acquisition,
objcg zswap charging via obj_cgroup_charge_zswap_many(), and zswap atomic
counter updates across a page batch.

> diff --git a/mm/zswap.c b/mm/zswap.c
> index 175fa5b016b16..e6af4c483f3ec 100644
> --- a/mm/zswap.c
> +++ b/mm/zswap.c

[ ... ]

> @@ -1603,55 +1603,58 @@ static void shrink_worker(struct work_struct *w)
>  * main API
>  **********************************/
> =20
> +/* Functions called by zswap_store(), that operate on batches of pages. =
*/
> +
>  /*
> - * Store multiple pages in @zc->folio, starting from the page at index @=
start up
> - * to the page at index @end-1.
> + * zswap_init_entries() co-locates most of the zswap entry fields' setup=
 under
> + * the assumption that all phases of store processing will succeed.
>   */
> -static bool zswap_store_pages(struct zswap_store_context *zc,
> -			      unsigned long start,
> -			      unsigned long end,
> -			      struct zswap_pool *pool,
> -			      struct obj_cgroup *objcg)
> +static inline void zswap_init_entries(struct zswap_store_context *zc,
> +				      struct zswap_pool *pool,
> +				      struct obj_cgroup *objcg)

[ ... ]

> +static bool zswap_tree_stores(struct zswap_store_context *zc,
> +			      struct zswap_pool *pool,
> +			      struct obj_cgroup *objcg)
> +{
> +	u8 i, store_fail_idx =3D 0, nr_incomp =3D 0;
> +	size_t total_batch_comp_length =3D 0;
> +	struct zswap_entry *old, *entry;
> =20
>  	for (i =3D 0; i < zc->nr_pages; ++i) {
> -		struct zswap_entry *old, *entry =3D zc->entries[i];
> +		entry =3D zc->entries[i];
> =20
>  		old =3D xa_store(swap_zswap_tree(entry->swpentry),
>  			       swp_offset(entry->swpentry),

[ ... ]

> +	zswap_pool_get_many(pool, zc->nr_pages);
> +	if (objcg) {
> +		obj_cgroup_get_many(objcg, zc->nr_pages);
> +		obj_cgroup_charge_zswap_many(objcg, total_batch_comp_length,
> +					     zc->nr_pages, nr_incomp);
> +	}
> +	atomic_long_add(zc->nr_pages, &zswap_stored_pages);
> +	if (unlikely(nr_incomp))
> +		atomic_long_add(nr_incomp, &zswap_stored_incompressible_pages);

[Severity: Low]
As reported by Yosry Ahmed on v5 [1], should the objcg charging/referencing
and pool reference batching be split into separate patches with incremental
benchmark numbers, and the rest of the zswap_store_pages() refactoring
dropped?

zswap_tree_stores() still calls xa_store() per entry rather than holding the
xarray lock once for the batch.  Bundling zswap_init_entries() and
zswap_tree_stores() with pool/objcg reference and charge batching also leav=
es
those optimizations without incremental benchmark numbers.

[1] https://lore.kernel.org/r/axcHGVsHU-iawF6f@google.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208063714.2081=
4-1-kanchanapsridhar2026@gmail.com?part=3D7

