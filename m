Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 13C67606A333
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 06:43:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SLrfsQ26
Received: by kanga.kvack.org (Postfix)
	id A3A476B05B5; Tue, 22 Dec 2026 01:43:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9C37E6B05B7; Tue, 22 Dec 2026 01:43:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 88A0E6B05B8; Tue, 22 Dec 2026 01:43:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 515F16B05B5
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 01:43:35 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id AA9A7120CDE
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 06:43:29 +0000 (UTC)
X-FDA: 85570677738.25.6232021
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf28.hostedemail.com (Postfix) with ESMTP id 0A771C0019
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 06:43:27 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SLrfsQ26;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797921808;
	b=EUHrRTTO0TQJSxdZ5hAMjGHp0EuWngbRXiNxebq9shfsOQ8AcuzD8RyNZGNiONNejK63A9
	0F7YDnTWCl9uxUTUI8ZsRzkJAfLnbH//VObaEiSPdWIX4ZwEz0veptX4mY8Duc41jcCkNA
	J22Zn60bLrt67hwqYiAYJfIwsf5Sf8Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797921808;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XFqvR0tllRLiSzedASYT69HUWj1oCYsZBIJtw51Iv0M=;
	b=RSj4+m0nj2hW2FT2vk1HBOnhleZYnmLo5T42D3LfEdw1d1NKG2PdTAFCPWgUpjDCYmUkAP
	xQWPkune38sUSmz/wojnbN3Xvg4tNFhTaT67306pqY2TW7DC2P2FekKXiwNsROh2RO9znS
	o4ie1r4JB/8JF0dI0UIbKMuJMmtcZqo=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SLrfsQ26;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9E40161159;
	Tue, 22 Dec 2026 06:43:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C18B01F000D9;
	Tue, 22 Dec 2026 06:43:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797921807;
	bh=XFqvR0tllRLiSzedASYT69HUWj1oCYsZBIJtw51Iv0M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SLrfsQ26HlftSBsmG2BgRbjJcMqBFNeiaDYAMFgFQB8MZ9pxEyYPr6V1iPQSUbhWt
	 wfmm7oRwamRcMM1ZFKc1o1vZMgu1ktFpdJNez2s4Fy8t5ENKzyoynF0VzQ8KUlHDbp
	 0U/7x3YOkwKGyMokEExE943plm6RZzegJtHZi0U+NRLAHmWfqF85Tek+wyYV1NLi+3
	 jCHGVdJeA/ajS5TCHGtXXT8DsiA079IzGDtxQkduu+QT1N514GlR1xIcHLblDdHpZc
	 1zdlfnHr9H/grQQTY5O+gYmOTvyZqTOBJJSObxPStThkPGn+8dkx5KwMowxE54JxH8
	 55UW/x3QOwsGg==
Message-ID: <sashiko-outbox-283882@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 10/10] mm: zswap: Batched zswap_compress() for
 storing large folios in batches
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>, hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, davem@davemloft.net, linux-crypto@vger.kernel.org
Cc: rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org, baohua@kernel.org
In-Reply-To: <20261221064238.7333-11-kanchanapsridhar2026@gmail.com>
References: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com>
 <20261221064238.7333-11-kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 06:43:26 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 0A771C0019
X-Stat-Signature: aqcqq8i8g1wrsktbg6r5munj9qqn6bu4
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797921807-297082
X-HE-Meta: U2FsdGVkX19CPCdMw8SImEv7/J//rglhvyFBffmQRCwn9aSjr/P52FtZvSyUYpvsv/7TuFsR6D6h5Vd+xnCoW3vELBBmL+9a8l9RJmxjzaxhd3DCoaXKvIdXchkRH/ayh/yMw5LXSYnXZ5SHhf5h+73NOT9QeFkdDG5MYTLZAMuJBt9XmiO61nrBRHVJl7psGKBBVa8XqJEBgvPlXjFdD8pVeq/CR2Kz7VUBV0+8ZFBD6XjA3GcG/Tlb/irRC5Atl3c/B5fOYFF24xu4Ir+glTCfAE1wONX0Pc1iix6O7kkQZMi9vuL+Ns0xhxS405VfH+21SbcNioqLkb3EX7J3VwbMX9Sun39gDgPQWy8911JyK/lpUfpQ3pOjSko63uSjhxGOfPjXHbCt+o6Ooef2eLi2PtPaXJzrut8Ncy/wzzWkgUI5WmbjZs1twg9DJUods5nOEVCECpg0xj9QQP/MngzG1byZ23rzhmXsYJqSTnOHQkstkYIWhcPBRZx9zdNjyqKNHgcEaaRUUEB2LXPV24N60GkMul1u6BOaGHw9R8cOrfITij5WcZijcVqkXIEhzHU2rL1GtdqnJmsbNFTtglnD0K3YuyBuHcvzx8R5oX0tE02gE8RE31U6l4WoRRR+OAn6Us7rGW3ai+PSlTS6QyfMzA/4IoASs6gA2Bcy+kQGfsU1SC6p00304HGI4AIOnxE0ijPG+PrKAsw225FFATGJ497K2i6ngJDJiVvLkduRty9lMAJ5BP3792X1tYrxljjsO9dFSwLtGlJ8PuzxXdy4xtqaV2nj9GV2yCiXD00D3mKsJiRW/8y0BFnbg0I/TlGeXZ5/uh3YPVV1+sW8mV9BPsJGXMURQthw6Bk7LU6t8ztXc8eccaQ1/eTpwH8IeZWcwlj0e6bUZAPfeVsVbInaGsjGVNItCScOZhBAmFvnIigOlPECOIaKAM69GJJ9QUDsEJ8np+jsjTrLsTm
 JVXvfAGC
 dyjnf3dmxHdRN8itSTOLunPTWS57P+3PpdnfC1HDUDiSMtZnTLtSohYBOGDm0sIgWJwqNF+09rJlmfi+Dz9sKZuMYdwb/hzS3123K8VZgSO6NpvQ/V7g0OA8hjvhgerT4Yup4tzw8UhCZDdmL70XhRNQZYhDt9F6AyhP0uWwf7KhYiTWfx63JEQKgCbx0iQM22mvtexQwggpliIkHpGLMOr8O27LiQc8SJq9msMUwYTH8nVBZ1WC0qv9CnWqmg9VJhe9HWq9TMWZKXKETO/BapWMOU33xeDOFqaAGIXuoQ0i+xhb3Ly7NCN6IEsZ7IUtClAVyWRzCUEl47vU1VXnq+WvEFZjIAZW+m6J73ve2uFfsXufsV+vlv9AT0y/z7yE19VeWWnDnwTNC45BAubDeGx58xXznEJXeyEOQhL4XnXG9BbY8GP2CB8/lN+Bp7TOzbRrmBO+9sHKr+Xxgi5wynRVcUS/ZIMIxHZBU+/p8d7EVekoZuUtnFAJ23my8YfRp9irGxCMFRtXg9BbRi0WYXym62BzH9E8Uieyydwf0raKQj2BdeIrXZiYCml1jnrRZAULOFN9zhFFhuNJAo3Hq54tamsArL1mJED5icg2PwW/aNHPt/EDYwBgrgbR1TTmDzwXFL53j0HBVspS4cyRh7fbdZpempSS+vKWlmKBN5+eXF/drlFBymmvN7qy6gqifua8Zax+IukrpLjyk5MpPn12pBwSInnjc7swI/ddvFrKuUcXlzPQ1vbUfDjOzFOuTemUR5G3pbWR3Jy7QWaQnmLIaz2zqC5YcsMQO0Fhx1HdZ9WM/i4X/uDbS/NulkBCj/HhabX9EwwXxHX0OLS5/ViVJ4g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] mm: zswap: missing SG_END and stale sg->length on partial
  compress batches
- [Medium] mm: zswap: zswap_acomp_req_init() sets unit_size on async
  decompress req
- [Medium] mm: zswap: holding comp_ctx mutex across 4-page batch in
  zswap_store_pages()
- [Medium] mm: zswap: unconditional 4x buffer alloc and deferred
  zs_store() for batch 1
- [Medium] mm: zswap: unresolved maintainer Nacked-by on batched
  zswap_compress()
--

commit b6e414165320a6731088dc0d923d0100c67adb10
Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>

mm: zswap: Batched zswap_compress() for storing large folios in batches

This commit replaces per-page compression in zswap_store_pages() with a
batched zswap_compress() that allocates ZSWAP_MAX_BATCH_SIZE per-CPU
destination buffers and scatterlists, compresses pages in chunks of the
compressor's batch size, and stores the compressed results in zsmalloc
via zswap_update_entries().

> diff --git a/mm/zswap.c b/mm/zswap.c
> index e84ef2739502a..f67a371c051e4 100644
> --- a/mm/zswap.c
> +++ b/mm/zswap.c

[ ... ]

> @@ -149,10 +151,22 @@ struct zswap_acomp_req {
>  	struct mutex mutex;
>  };
> =20
> -/* The compression mutex also protects the output buffer. */
> +/*
> + * The compression mutex also protects the output buffer(s).
> + *
> + * @compr_batch_size: The max batch size of the compression algorithm,
> + *                    bounded by ZSWAP_MAX_BATCH_SIZE.
> + *
> + * @sgl: Array of ZSWAP_MAX_BATCH_SIZE scatterlists for batch compressio=
n.
> + *       As part of the zswap_pool's per-CPU "struct crypto_acomp_ctx", =
each
> + *       scatterlist in @sgl is statically mapped to the dst @buffers at=
 pool
> + *       creation time for fast per-CPU processing of batch compressed d=
ata.
> + */
>  struct zswap_comp_ctx {
>  	struct zswap_acomp_req areq;
> -	u8 *buffer;
> +	u8 compr_batch_size;
> +	struct scatterlist sgl[ZSWAP_MAX_BATCH_SIZE];
> +	u8 *buffers[ZSWAP_MAX_BATCH_SIZE];
>  };

[Severity: Medium]
As reported by Yosry Ahmed on v6 [1], is the Nacked-by from a zswap
maintainer on this batched zswap_compress() architecture still unresolved?

v8 keeps the same two-phase batched design, per-CPU scatterlists, and
unconditional ZSWAP_MAX_BATCH_SIZE buffer allocations even though no
in-tree compressor advertises batch_size > 1, while still acknowledging a
slight order-0 folio zswap_store() latency impact.

[ ... ]

> @@ -898,10 +921,47 @@ static int zswap_cpu_comp_prepare(unsigned int cpu,=
 struct hlist_node *node)
>  		goto fail;
>  	}
> =20
> +	/*
> +	 * Constrain the crypto algorithm's batch size by ZSWAP_MAX_BATCH_SIZE,
> +	 * store this in the per-CPU zswap_comp_ctx's @compr_batch_size.
> +	 */
> +	batch_size =3D min(ZSWAP_MAX_BATCH_SIZE,
> +			 crypto_acomp_batch_size(acomp_ctx->acomp));
> +
> +	/*
> +	 * Only support power-of-2 compression batch sizes. Fall back to the
> +	 * nearest smaller power-of-2 if the crypto algorithm's batch size does
> +	 * not meet this criterion.
> +	 */
> +	batch_size =3D batch_size ? rounddown_pow_of_two(batch_size) : 1;
> +	acomp_ctx->comp.compr_batch_size =3D batch_size;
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
Should zswap_cpu_comp_prepare() allocate compr_batch_size buffers instead
of ZSWAP_MAX_BATCH_SIZE?

For all current in-tree compressors, crypto_acomp_batch_size() returns 1,
so this quadruples permanent non-reclaimable per-CPU buffer memory per
pool (+12 KiB per online CPU with 4 KiB pages, +192 KiB with 64 KiB
pages) since CPUHP_MM_ZSWP_POOL_PREPARE registers no teardown callback.

Deferring zswap_update_entries() until all pages in the store batch are
compressed also wastes compression of later pages if zs_store() fails on
an earlier page under memory pressure, and evicts earlier buffers from
L1d before they are copied to zsmalloc.  Storing each compr_batch_size
chunk inside the compression loop would need only compr_batch_size
buffers per CPU while preserving batching when compr_batch_size > 1.

> +	/* Set up scatterlist END markers for batch compression. */
> +	for (i =3D 0; i < ZSWAP_MAX_BATCH_SIZE; i +=3D batch_size)
> +		sg_init_table(acomp_ctx->comp.sgl + i, batch_size);
> +
> +	/*
> +	 * Statically map the per-CPU destination buffers to the per-CPU
> +	 * SG lists; crucial for performance.
> +	 */
> +	for (i =3D 0; i < ZSWAP_MAX_BATCH_SIZE; ++i)
> +		sg_set_buf(&acomp_ctx->comp.sgl[i], acomp_ctx->comp.buffers[i], PAGE_S=
IZE);
> +
>  	/* Skip the per-CPU request when decompression can use the stack. */
>  	if (acomp_is_async(acomp_ctx->acomp)) {
>  		ret =3D zswap_acomp_req_init(&acomp_ctx->decomp, acomp_ctx->acomp);

[Severity: Medium]
Should acomp_ctx->decomp leave req->unit_size at 0 instead of PAGE_SIZE?

zswap_acomp_req_init() unconditionally calls acomp_request_set_unit_size()
with PAGE_SIZE, whereas sync on-stack decompression leaves unit_size at
0.

__zswap_decompress() passes a 1-to-2-entry zsmalloc input scatterlist for
a single compressed page to crypto_acomp_decompress().  An async
CRYPTO_ALG_REQ_SEG driver that treats non-zero unit_size as independent
per-SG segments can fail decompression on two-segment objects.

Setting unit_size only on acomp_ctx->comp.areq.req avoids this until
batch decompression is implemented.

[ ... ]

> +		dst_sg =3D &zc->comp_ctx->sgl[batch_start];
> +
> +		/*
> +		 * The per-CPU @zc->comp_ctx->sgl scatterlists are statically
> +		 * mapped to the per-CPU dst @buffers at pool creation time.
> +		 * There are ZSWAP_MAX_BATCH_SIZE per-CPU SG lists and dst
> +		 * buffers allocated for all compressors.
> +		 */
> +		acomp_request_set_dst_sg(zc->comp_ctx->areq.req, dst_sg, slen);

[Severity: High]
Can a partial compress batch expose trailing scatterlist entries with
stale negative-errno lengths to a batching compressor?

zswap_cpu_comp_prepare() places SG_END markers only at compr_batch_size
boundaries.  When nr_batch_pages < compr_batch_size (such as any order-0
folio with compr_batch_size >=3D 2), dst_sg[nr_batch_pages - 1] is not
marked SG_END.

If an earlier batch on the same CPU fails via compress_error, negative
errnos such as (unsigned int)-ENOSPC (0xffffffe4) remain in
comp_ctx->sgl[].length.  On the next partial batch,
crypto_acomp_init_dst_lengths() only resets the entries covered by
req->slen:

crypto/acompress.c:crypto_acomp_init_dst_lengths() {
	struct scatterlist *sg =3D req->dst;
	unsigned int rem =3D req->slen;

	while (sg && rem) {
		sg->length =3D req->unit_size;
		rem -=3D min(rem, req->unit_size);
		sg =3D sg_next(sg);
	}
...
}

The trailing entries remain chained onto req->dst with ~4 GiB lengths
backed only by PAGE_SIZE kmalloc buffers.  A batching DMA driver that
walks sg_nents(req->dst) will attempt out-of-bounds DMA mappings, causing
IOMMU faults or memory corruption, and sg_last(req->dst, nr_batch_pages)
will hit BUG_ON(!sg_is_last(ret)).

Marking SG_END on dst_sg[nr_batch_pages - 1] for partial batches and
unmarking it after completion, or resetting stale lengths on error exit,
would keep req->dst terminated at nr_batch_pages.

[ ... ]

> @@ -1730,11 +1931,19 @@ static bool zswap_store_pages(struct zswap_store_=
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
Does holding comp_ctx->areq.mutex across the entire 4-page batch hurt
reclaim tail latency under CPU oversubscription?

For all current in-tree compressors (compr_batch_size =3D=3D 1), this single
mutex hold now spans up to four sequential crypto_acomp_compress() calls
and four zs_store() calls in zswap_update_entries(), quadrupling the lock
hold time compared to locking per page.

Because zswap stores serialize on comp.areq.mutex, as noted in commit
eb2cb0491cb0 ("mm: zswap: use separate compression and decompression
requests"), higher-priority direct reclaim or MADV_PAGEOUT can wait up
to four times longer behind a running or preempted store.

If the task sleeps on mutex_lock() or crypto_wait_req() and migrates, it
also stays pinned to the remote CPU's comp_ctx for the rest of the batch.

[1] https://lore.kernel.org/r/CAO9r8zMbdO7_U_dBYCtYzP7W=3D+46cQEtT_31MKco5V=
qD=3DYSTDw@mail.gmail.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221064238.7333=
-1-kanchanapsridhar2026@gmail.com?part=3D10

