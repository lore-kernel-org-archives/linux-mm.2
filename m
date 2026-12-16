Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 48E3A606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 08:43:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H1IdtaZG
Received: by kanga.kvack.org (Postfix)
	id A60766B05B6; Wed, 16 Dec 2026 03:43:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A11056B05B5; Wed, 16 Dec 2026 03:43:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8D92C6B05B8; Wed, 16 Dec 2026 03:43:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 0AB196B05B5
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 03:43:43 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 738771C1D9C
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 08:43:42 +0000 (UTC)
X-FDA: 85549207884.01.6ADAFA9
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf19.hostedemail.com (Postfix) with ESMTP id B59DF1A0017
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 08:43:40 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=H1IdtaZG;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797410620;
	b=oyCNoZeXPBcYQfnABw9ySyn44eZA4/R+i+lSVqyKrflXrAth1WShcNsvmDZrrlS88fgPtw
	8ZNwbkaEGiiBsKiatllkYnofNtsrNwsuvvPd7pAV85sBw/fEl6IEBjvTX7zB7YcbkGmZ6b
	nEHrPu94IUOABn0UbwUe2bI9DAJVRnM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797410620;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VcjksHXBU8LTOMNtxc8nedSHXrp7wey6SHJi3kEoFIE=;
	b=r+FTpIz+JjUF6FFwedbDO4do19GOX2cxsFvRbGiINMPw12Rf+ojxNe/nteXNqAm1ifC7AQ
	S1yaECjLh4Ll3wzhXsrq1YYP34OvMEPXBXM1ax+o3JunQiy6MHM4dViiXIq2e7gAe4DMxo
	LVY9IbZY5SvNO7aSBpT57JIMLJxi9XM=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=H1IdtaZG;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0FB53405E6;
	Wed, 16 Dec 2026 08:43:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6710D1F00936;
	Wed, 16 Dec 2026 08:43:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797410619;
	bh=VcjksHXBU8LTOMNtxc8nedSHXrp7wey6SHJi3kEoFIE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H1IdtaZG/B/Eh9dBbmWjsmjhWdjzpPj2dmaFU1tcZQ+h1tCR/0VJ2f0Qw32Avdku8
	 0Gli5SDdbsHksPqbHBxRyCWy9/R8nJ34lN7HwIzdPEECimgksTPNmc9XYfYEdEvlXB
	 M4hWOUVpv9jLJmy9+Aasnd7ytguUrr6lPqhlVy0xUXxqMJgIbVjqm0tPScOrVTvkf5
	 Zg5tqfWIPkve1E3fEFjHcf3o1KioaABSmXV/FBf7CAygDvkZd4sxxHCwbSBYyB9+WO
	 VwkGKGrCvBgMhRv78y7WcYciqnt+UUk1wWZ5F0/wzdxv+IYi+Gp9a8j0ZrpIhWut7d
	 Hjhvgmwz5cb7A==
Message-ID: <sashiko-outbox-272555@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 10/10] mm: zswap: Batched zswap_compress() for
 storing large folios in batches
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>, hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, davem@davemloft.net, linux-crypto@vger.kernel.org
Cc: rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org
In-Reply-To: <20261215084216.426-11-kanchanapsridhar2026@gmail.com>
References: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
 <20261215084216.426-11-kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 08:43:39 +0000
X-Stat-Signature: rmb3u9a9t9yf9dhh76n7tq6wao716p8d
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: B59DF1A0017
X-HE-Tag: 1797410620-240474
X-HE-Meta: U2FsdGVkX1/v4v43PEi52c7mKMCAaFZPu/vngmUbWJnZ4ApDBjFmuP4rqnhB0suG88ClYROpKTC2HsADT96GNJkj91y7OXl0Z/rQC5W5kgxguOtIvuIwbV4ekU5Q094o9VE2Xet1w2cZJ2TTU7wv5oJ57gtqGvoUYofw8qBdxwf/+cWYScT1gbjlKhARHOhvzl91S5Yig/znp7mdu3fbtkMfPRHGgmD/wVrp4q5+d+IGw/BHpkEW1bDonNFbRCcEaI92TRdjS3dD1VQNgPYwzAXg4Bb+2lls+oNT8TEmfJ19yM17DT8pIDRUMJSMr7Uyj8UfW43OSfaWmPM2iyeUtXxTlUSzo1dOc8VABnOmDIX6o2UZDpbv3nQj8UT11X4N8euJPLgGxsLpc0TCXt3kSkCrBhEhji40Q2spwHrrX4dIFVrO1VU0HmvI3kzBVJfyLuge4Rjlr0KHMDHq9ruLgtSm+UcHYUFBp+Rn67ah9FX0WpTC3TWQksAz4/L1QqeujY/23tflgn+xTUFNhWaq+tQ0Q1FIp0/qerxbAxlLm8xwKr28YtFC0HTm0NPJbb2xzWD19K+gAbAA99sGP7qQlw3wCD2NwLx10dLxEUajTIwWD7Q6y3VatIAwjKVQT4cLBDLclagXSoxTG5MRqae57EVDEypKZVryHF1ENDtig4lBBveabHvp5cJ80vxYXJvg2ELw1rNTOAwSN2z5YfT1rl+e6FQi7auxr4yvLJlbEysmklnxTKtDR77J2+lo9LA1QG5oOBdYAH6I4PV+OL2LWQ6MXk9ece3/RruhNntxwvCdo/nhj3WNCDNLcG5+q0i0mER47UIU8JLVYzS0qKsiGE3tgQY0CPiVBBhhjJ/FrCVOeT0Aw6tSOfoHI6gwgSDUJaVeL0FL1Jvo61Cdt4uPUQoFHCNKUSelxJDMmLicspsx8b3xm0yA3z2iDWRJCbHDqSFLapjHzVX1Ym8+pBW
 Qv22X+kp
 AUjN5Dmh/bEe1FTUR6VC1j1tipn+piTrJsneYeHzYzcTKihHA12VqqnCb5tCRIa2wlGcGiUa3a3flGIq9nw2btAlI4Q7KhKjJX+qci8nF7rXwCD+BxKWSxUWP5j7vcHn2il4TM2quWuWL5x9QzZfdGgljPb4llTNKcidVxaIcqFJ9bEBlf2TuD9Lztvedv5OQAyutjpWCj3BBbyCJB69myvs2K6SNaWy9rooFptj0fkztmRtL3qUSjBhjGVLKh2n7Z7Dcz6kN3cdQeYt4o2FEbYOLOP7sc1OntS/JSPojfjGPtVHznfO+xgKol1zl3+ev7V7FemBynAS9Y/odhM7O/1jwREGYY2qAfR/2w4pUpC4lvl/lw+Acqp6ifxmwp04FJ/c68v/6/Ff3l+fWcWUwXgxIjqlBz3XMNJlXJNN8o/vnsC1SHRvArxxzOlTANrNfMqyhVa0mcxI/L9eTxu8gHS4lMvCrmJ4CZzYFf8W9UDkda2JE/uh0E4Gpaov0NzKhN0XU8kQx4KtBpxo5BhkjuFyxkjfLYxZf00ocEqGASxoy4de5L7EFoQCBI9/z2FWg/4ZTKvXz0CpmoXIijfkid5sBE43nKCD4GS+6CesWUn7AwcrinuWptw+8Wwjp8q3PkKpqIUCr/uy0pMOId4fF2GTJuCyPuTYQQoF8TrzKfmjO1qMHIZyjBOJBMEcyNSngM+Ie3Y/swXySAk1v7wQECMD8A7xR/oqwR7UNwpo3b393dObP9uyFOwkiOUDsrA0w3vK9o7DIBV8LIxdzrDcWZE41KoXGXe0ocFRQNq4CLyirmDf9/vwp/aEYwR1xJNFGtfA8s+fRhBkl4aJqX/wZ/2lhug==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] mm: zswap: unconditional 4x per-CPU buffer alloc in
  zswap_cpu_comp_prepare()
- [Medium] mm: zswap: holding comp_ctx mutex across 4-page batch in
  zswap_store_pages()
- [Medium] mm: zswap: unresolved maintainer Nacked-by on batched
  zswap_compress()
- [Low] mm: zswap: commit message contradicts struct zswap_comp_ctx and
  prior commits
--

commit 00e8ad75811c7554f6a00feab8113f3824291c73
Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>

mm: zswap: Batched zswap_compress() for storing large folios in batches

This commit replaces per-page compression in zswap_store_pages() with a
two-phase batched zswap_compress() that compresses pages into per-CPU
scatterlists and destination buffers before storing them into zsmalloc via
zswap_update_entries().

> As noted in previous commits in this series, ZSWAP_MAX_BATCH_SIZE
> per-CPU compression buffers are available for sequential and batching
> compression algorithms.

[ ... ]

> When the first phase finishes, the compressed buffers and compressed
> lengths for the batch are available in the acomp_ctx->comp.sg_table->sgl
> scatterlists.
>
> In the second phase of zswap_compress(), a new zswap_update_entries()
> iterates through the (up to) ZSWAP_MAX_BATCH_SIZE SG lists in
> acomp_ctx->comp.sg_table->sgl, allocates zsmalloc memory and copies all
> compressed buffers to the compressed pool.

[Severity: Low]
Do these commit message descriptions match the code and earlier patches in
the series?

struct zswap_comp_ctx has no sg_table field; it embeds
sgl[ZSWAP_MAX_BATCH_SIZE] and buffers[ZSWAP_MAX_BATCH_SIZE] directly, and
zswap_update_entries() indexes comp_ctx->sgl and comp_ctx->buffers.

Also, no earlier patch in this series allocated multiple per-CPU buffers;
this commit replaces u8 *buffer with u8 *buffers[ZSWAP_MAX_BATCH_SIZE], and
commit "crypto: acomp - Add API to get a compression algorithm's batch-size"
states that zswap uses the minimum of zswap limits and the compressor's max
batch_size to allocate batching resources.

> diff --git a/mm/zswap.c b/mm/zswap.c
> index b456ff12cecf4..c0073a3569c0f 100644
> --- a/mm/zswap.c
> +++ b/mm/zswap.c

[ ... ]

> @@ -898,10 +918,37 @@ static int zswap_cpu_comp_prepare(unsigned int cpu,=
 struct hlist_node *node)
>  		goto fail;
>  	}
> =20
> +	/*
> +	 * Constrain the crypto algorithm's batch size by ZSWAP_MAX_BATCH_SIZE,
> +	 * store this in the per-CPU zswap_comp_ctx's @compr_batch_size.
> +	 */
> +	acomp_ctx->comp.compr_batch_size =3D min(ZSWAP_MAX_BATCH_SIZE,
> +					       crypto_acomp_batch_size(acomp_ctx->acomp));
> +
>  	ret =3D zswap_acomp_req_init(&acomp_ctx->comp.areq, acomp_ctx->acomp);
>  	if (ret)
>  		goto req_fail;
> =20
> +	/*
> +	 * Allocate ZSWAP_MAX_BATCH_SIZE dst buffers for all compressors.
> +	 */
> +	for (i =3D 0; i < ZSWAP_MAX_BATCH_SIZE; ++i) {
> +		acomp_ctx->comp.buffers[i] =3D kmalloc_node(PAGE_SIZE, GFP_KERNEL, nid=
);
> +		if (!acomp_ctx->comp.buffers[i]) {
> +			ret =3D -ENOMEM;
> +			goto fail;
> +		}
> +	}

[Severity: Medium]
Should zswap_cpu_comp_prepare() allocate destination buffers according to
compr_batch_size rather than unconditionally allocating ZSWAP_MAX_BATCH_SIZE
buffers for every compressor?

No in-tree crypto compressor currently sets alg->batch_size > 1, so
crypto_acomp_batch_size() returns 1 for all in-tree configurations.
Allocating four PAGE_SIZE buffers per online CPU per pool quadruples
permanent per-CPU buffer memory (+12 KiB/CPU on 4K pages, +192 KiB/CPU on
64K pages, kept for the lifetime of the pool) and expands
struct crypto_acomp_ctx per possible CPU.

For order-0 folios, the two-phase loop and per-call
sg_mark_end()/sg_unmark_end() also add overhead without batching benefit,
regressing 4K zswap_store() latency across all percentiles in the benchmark
above (29.203 to 29.345 us average).

[ ... ]

> @@ -918,88 +965,228 @@ static int zswap_cpu_comp_prepare(unsigned int cpu=
, struct hlist_node *node)

[ ... ]

> +static bool zswap_compress(struct zswap_store_context *zc)
> +{
> +	u8 nr_batch_pages, batch_start, comp_batch_iter;
> +	struct scatterlist *sg, *dst_sg;
> +	bool dlen_err, last_sg;
> +	unsigned int slen;
> +	int err, dlen;

[Severity: Medium]
As reported by Yosry Ahmed on v6 [1], there is an unresolved Nacked-by from
a zswap maintainer on this batched zswap_compress() architecture.

This version keeps the same two-phase batched compression path and
unconditional per-CPU buffer allocation even though no in-tree compressor
sets alg->batch_size > 1, while the ZSTD sys time and throughput deltas
remain within the reported CoV alongside a 4K folio latency regression.  Has
this objection been resolved before proceeding?

[ ... ]

> @@ -1728,11 +1915,19 @@ static bool zswap_store_pages(struct zswap_store_=
context *zc,
> =20
>  	zswap_init_entries(zc, pool, objcg);
> =20
> -	for (i =3D 0; i < zc->nr_pages; ++i) {
> -		if (!zswap_compress(zc->folio, zc->folio_start + i,
> -				    zc->entries[i], pool))
> -			goto store_pages_failed;
> -	}
> +	/*
> +	 * Locking the comp_ctx mutex once per store batch results in better
> +	 * performance as compared to locking per compress batch.
> +	 */
> +	zc->comp_ctx =3D &raw_cpu_ptr(pool->acomp_ctx)->comp;
> +	mutex_lock(&zc->comp_ctx->areq.mutex);
> +
> +	ret =3D zswap_compress(zc);
> +
> +	mutex_unlock(&zc->comp_ctx->areq.mutex);

[Severity: Medium]
Does holding comp_ctx->areq.mutex across the entire store batch regress
contention and reclaim tail latency for large folios?

Previously, each page re-sampled raw_cpu_ptr(pool->acomp_ctx) and held the
mutex for a single compression and zs_store().  Now, for sequential
compressors (compr_batch_size =3D=3D 1), one mutex hold spans up to four
crypto_acomp_compress() calls plus four zs_store() calls in
zswap_update_entries().

As noted in commit eb2cb0491cb0 ("mm: zswap: use separate compression and
decompression requests"), stores serialize on this mutex, so high-priority
reclaiming tasks (direct reclaim or MADV_PAGEOUT) can stall up to 4x longer
behind a running or preempted store, and a task that sleeps and migrates
stays pinned to the remote CPU's comp_ctx for the rest of the batch.

[1] https://lore.kernel.org/r/CAO9r8zMbdO7_U_dBYCtYzP7W=3D+46cQEtT_31MKco5V=
qD=3DYSTDw@mail.gmail.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215084216.426-=
1-kanchanapsridhar2026@gmail.com?part=3D10

