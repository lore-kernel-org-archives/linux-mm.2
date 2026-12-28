Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0B04D606A31F
	for <linux-mm@archiver.kernel.org>; Mon, 28 Dec 2026 11:23:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lptJ/ipW
Received: by kanga.kvack.org (Postfix)
	id 1EC396B05B3; Mon, 28 Dec 2026 06:23:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1C47D6B05B4; Mon, 28 Dec 2026 06:23:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 064376B05B5; Mon, 28 Dec 2026 06:23:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id CBF8D6B05B3
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 06:23:43 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 3EB3D40600
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 11:23:43 +0000 (UTC)
X-FDA: 85593156726.13.F851E1A
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf13.hostedemail.com (Postfix) with ESMTP id 9A25B2000F
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 11:23:41 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="lptJ/ipW";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798457021;
	b=GuaVw2HsBVC7S70j5E3lDzfIfnU+5CBS1fSPkOcmZXwMKojIIPMY5iXcBrWspI6Xj2DiAo
	hJz0z939ROWEj0VZIu4KwY576KEJWBdZGjbUbKIP+BvTqz3B3apR7Nu6W1BFOnbl6YcIQc
	Rh02pw5hwVS4UZ+fHmo3QCXMrlUGLf0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798457021;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3UI7zSPbA2vGBSvIzv31Ah2n1iToQvjVoK2CTrsJyN0=;
	b=8BhbiLJf6O2k+P4zMGQwoYToeMXgNfG2UeAEyXWkxnJgLbZVyuELGvQ2fRZmHOoSGcEkK7
	7d4oXKOoj8yeJzBhnhe/R8A4b7u+7Ju4gdMBAH+sCifEqDJlVJIo+uGWvoacThCGHbKoeC
	KhZ/gHvIWm+1ZHpEbSyNzuYSM+u24JE=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="lptJ/ipW";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 40D6160E64;
	Mon, 28 Dec 2026 11:23:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 576A51F000DA;
	Mon, 28 Dec 2026 11:23:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798457021;
	bh=3UI7zSPbA2vGBSvIzv31Ah2n1iToQvjVoK2CTrsJyN0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lptJ/ipWMDtX5KXaOpU2jNNpXN9dCApItJat1dAp8yesl89ldYjhob7bKl6TkzxvG
	 IYJ3bClyB9rXFrKlM4fZWpf14Hsaf0mGisO8Ap0EjHCcE9ty+g0/Zf6IoDWo5CFCIJ
	 BbyO02U3CYkK72+comq672MUFsRUAq/kLZQ8XQF6CybGTiqUzRvHJWDVlKVZLQMh2L
	 r58xjQkQn8rkqJEbOpcr1N6ttj9lfPnatcOr5CeytnPPYbovskSkVqxSGzLObLl5Vn
	 WdtebjgIHWTSFEmaPA162I8Sr/FedfbYZJALD5lJBKsMCEEBBW3ar2OvbJUa2ikwVN
	 KvsrHhxA0XHtQ==
Message-ID: <sashiko-outbox-290304@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 10/10] mm: zswap: Batched zswap_compress() for
 storing large folios in batches
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>, hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, davem@davemloft.net, linux-crypto@vger.kernel.org
Cc: rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org, baohua@kernel.org
In-Reply-To: <20261227112225.32140-11-kanchanapsridhar2026@gmail.com>
References: <20261227112225.32140-1-kanchanapsridhar2026@gmail.com>
 <20261227112225.32140-11-kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 11:23:39 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: kt3ysdjn1j8stx9sywewcjx3og37zqzu
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 9A25B2000F
X-HE-Tag: 1798457021-667322
X-HE-Meta: U2FsdGVkX18MI7CCUIoJ6ipweDHA7sVINKvE8m4wWOwWBvDBeyPC+Wv5ZKLzoDI9XknXTX0gpPE4jqygmy9NbChZFjCglZVG4jGo8Kr3Vl7fXaNXgf+5EAN0uKO9K+tLvWBK2WwW8LPbIcDpZj6P9xOFrQKI3FhHgeb+HZu3sWkw+pecdO4/kfbzyFzQ92EysSIynrUdv3LjGq3rdQMvoqIL0pU3uG+XQOpuRdfynmsH/JbLbbEKbIQIzphyY8jEJ42ZwpCAicSuN6QahkBqbVv6u/FfzETxJjLitq0xr+f+y/YpZLx+qH4eEZkQ6Me6M4MgKFOJFzrYoFQx/BEeUJ2sa1x4whDoc0xhTZvldHNKzlXDABi2w1etsxlfrFvWuA2JGG0cIll2kXgnPT4dBxDRUTAbBmIRBqQC7aGmQkhqVc2y78/azWMc7lVZ8+vWYhE714JGP6MFA7pB+0NYDYGWGpGiEJpqBBmepnNjZ8cvn0auH624Vg+AmuP7VDsmY9HDC/iVxfuuE38X1dAwbg9YDPt6jqRUtn9Sujaj2tn8/44tfk/4xIH1cfD/oBkGb5AZkiFu8AWEeMK1px6wPp5R/wE5ypJOpcfHeL1iHjkAYQ2mj7Oi9evQtviHPrLjAeN2PpuZ4hbZPsua6alVXjoyoNxp+Df8Ad+0PS93+4x0nVxFjMndjvSTfsRjxO+KcQXxcqzF/I+2JTEq0ldjFaJw6laUKkjG/v73pqjsy38B7dP2nH/bsbo6oLlGSeAQnuGHpLpCnVe/j91UAq6ET/t9GpnE1lfBUAE7CZR0tTnWaQe/pO9aLR2Mu0aOj6qIH0u23XPZggVJ2kZjD8F95zwAs+UnrKip036+avwWK3hmzpBwFOsbuNp5yqmdo0+3aIxbGswz+gaWRPMAkJRjqEbvdkvK4FRrqmql2/1wqDFxIsLHjaBsTQC0fZrOMQEEyAJzRWPEs1WJBfEF64u
 ex+XwR3b
 751BmSmCEClLC+ItsnEr8OuLLkewEOc/PI8QtCLunNl/HWid8gdZnMJFX2BrjazZiDTFxJ1vHqxqP/Z88FKIR6HBsqtHKBmQ2hJNJNhYcNTgHjJTv2p9mzEcXb61lj/fITPbGnjiyZMCJ5kkdmy7qa6f6bDvDpfqe8wPIVpC1S+RZBzcYEvHxtrcedYssG39T8jhXsT2JcEAxbeXY9yiwnvTgkbwsQEQ5bIRGjij4VMZBovwruhhDyVwrOyPwQrRgDCjQqG/akT9mbQgzV3w157lpJahI5Rstpa0+uywVTaTDmbZUbpP+XrZqmZV144CvN09tVPUITIKov957EnXd0oSO1TPM4uF9fZbrWb+cRBHGgYeKvv9QhmdjARrAB/XEL+M1JFlugeYFEl+df2973GWBptPePHp0AmbgD+Ds2R/LaKtJb46zPSTZvvWoQbV7Cd7raYjeXfqnO7U9RT7jRVQb9Zud0To3GsPra3LaU3MiocuQDbL9QV0cruLVgrL+Vg2ZQczu5w6xnfEtS27TGK6Gs/hJKGgqMBIhPRYRMLl8fLZf27q3CMaIztebO01EEsZ9Ft4MZ/jlhQqr6ug1m/zc6MU4oVNdK20kneMSFahAPnGYFiIoe7tUNiUhZu8j7q3EllGG2cpaNfj+ed8PPrn09o3d2olbfKxPMBGN3F1BKdHT0vS9LG2tFIqBoAO4jH+YG3NNI/8iVLRPckpqPG17Xnkhegi1bE7rlhZSWyXMgoNXcH6G8HUFdvhxrqUns15GsDvd/0iOandbyw+FYWVG79w8tdBViZbaY4FkCCZlp10CgwfUqfwKXhux1Y0e567Cf0h8gVTqlc+YBM3rZO5i8g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] mm: zswap: zswap_store_pages() holds comp_ctx mutex across
  4-page batch
- [Medium] mm: zswap: unconditional 4x buffer alloc and deferred
  zs_store() for batch 1
- [Medium] mm: zswap: unresolved maintainer Nacked-by on batched
  zswap_compress()
--

commit 073cffb089d3206959fb814e2929e91bb6aa8466
Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>

mm: zswap: Batched zswap_compress() for storing large folios in batches

This commit replaces per-page zswap_compress() calls in zswap_store_pages()
with a two-phase batched compression path using statically mapped per-CPU
scatterlists and destination buffers, followed by zswap_update_entries() to
store the compressed pages in zsmalloc.

> diff --git a/mm/zswap.c b/mm/zswap.c
> index 430fb201c46bd..4afcab48bd280 100644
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

The patch still adds the same two-phase batched compression design with
ZSWAP_MAX_BATCH_SIZE per-CPU scatterlists and buffers for all compressors,
even though no in-tree crypto compressor sets CRYPTO_ALG_REQ_SEG or
batch_size > 1, and still acknowledges a slight latency regression on
order-0 folio stores.  Nothing in the commit trailers or discussion
indicates that the Nacked-by has been withdrawn.

[ ... ]

> @@ -894,10 +914,47 @@ static int zswap_cpu_comp_prepare(unsigned int cpu,=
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
>  	ret =3D zswap_acomp_req_init(&acomp_ctx->comp.areq, acomp_ctx->acomp, t=
rue);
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
Should zswap_cpu_comp_prepare() allocate compr_batch_size destination
buffers instead of unconditionally allocating ZSWAP_MAX_BATCH_SIZE?

No in-tree compressor supports batching, so compr_batch_size is always 1,
yet every online CPU per live pool now permanently holds 4 PAGE_SIZE
buffers (+12 KiB/CPU on 4 KiB pages, +192 KiB/CPU on 64 KiB pages) because
CPUHP_MM_ZSWP_POOL_PREPARE registers no offline teardown callback.

Deferring zswap_update_entries() until all nr_pages are compressed is the
only reason sequential compressors need 4 simultaneous buffers, and it also
wastes compression work on trailing pages when zs_store() fails with
GFP_NOWAIT | __GFP_NORETRY on an earlier page.  Storing each
compr_batch_size chunk inside the batch loop would keep per-CPU buffers at
1 page for sequential compressors while preserving batching when
compr_batch_size > 1.

[ ... ]

> @@ -1732,12 +1967,25 @@ static bool zswap_store_pages(struct folio *folio,
> =20
>  	zswap_init_entries(folio, start, entries, nr_pages, nid, pool, objcg);
> =20
> -	for (i =3D 0; i < nr_pages; ++i) {
> -		if (!zswap_compress(folio, start + i, entries[i], pool))
> -			goto store_pages_failed;
> -	}
> +	/*
> +	 * Locking the comp_ctx mutex once per store batch results in better
> +	 * performance as compared to locking per compress batch.
> +	 */
> +	comp_ctx =3D &raw_cpu_ptr(pool->acomp_ctx)->comp;
> +	mutex_lock(&comp_ctx->areq.mutex);
> +
> +	ret =3D zswap_compress(folio, start, nr_pages, wb_enabled, comp_ctx);
> +
> +	if (likely(ret))
> +		ret =3D zswap_update_entries(folio, start, entries, nr_pages,
> +					   comp_ctx, pool->zs_pool);
> +
> +	mutex_unlock(&comp_ctx->areq.mutex);

[Severity: Medium]
Can holding comp_ctx->areq.mutex across the full 4-page batch increase
reclaim tail latency under contention?

With compr_batch_size =3D=3D 1 for all in-tree compressors, one continuous
mutex hold now spans up to 4 sequential crypto_acomp_compress() calls
(each re-enabling preemption in crypto_acomp_unlock_stream_bh()) followed
by 4 zs_store() calls.

As noted in commit eb2cb0491cb0 ("mm: zswap: use separate compression and
decompression requests"), stores serialize on comp.areq.mutex, so a
high-priority task in direct reclaim or MADV_PAGEOUT can stall longer
behind a running or preempted store on that CPU.  Sampling raw_cpu_ptr()
once per batch also keeps a task that sleeps and migrates pinned to a
remote CPU and NUMA node's comp_ctx for the remaining pages in the batch.

[1] https://lore.kernel.org/r/CAO9r8zMbdO7_U_dBYCtYzP7W=3D+46cQEtT_31MKco5V=
qD=3DYSTDw@mail.gmail.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227112225.3214=
0-1-kanchanapsridhar2026@gmail.com?part=3D10

