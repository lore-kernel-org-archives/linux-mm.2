Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 54B75606A32D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 06:38:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YkYCpSUq
Received: by kanga.kvack.org (Postfix)
	id 273EF6B05B3; Wed,  9 Dec 2026 01:38:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 224F06B05B4; Wed,  9 Dec 2026 01:38:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 13B666B05B5; Wed,  9 Dec 2026 01:38:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id DCD7A6B05B3
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:38:36 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 792DA140313
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 06:38:36 +0000 (UTC)
X-FDA: 85523491032.30.E9EB9AF
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf01.hostedemail.com (Postfix) with ESMTP id B59CD40005
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 06:38:34 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YkYCpSUq;
	spf=pass (imf01.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796798314;
	b=HZcRDjI6Bu9O6lhnHod18QBynbkWSAVs0hekpefElfjX3wwgjsLYoscOI1QfxF6a+5r1bG
	gzMhNRyVsxCL8lR0+xYsTe5ZsDQsOFQeVhZNbnQGRI+HevDOelGPnS+av6BJ9Dd4p0WZqX
	g6IVSzmzztNb8XUM2WdrU9Gtl4m0GfA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796798314;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7dQcfHaqxdDhfRDlv5Xw5AQcBZuCHbjOAaIk2HUvKY8=;
	b=MexfmGrl1jhEp8YPcokhQcgAHESD7HNJ8/rxgfT//TRtxjXudV2sZ5eN84Qs8uv81ewVpC
	2yR6S/uJpWCACUVSAZKueNc151SDyhAHacXUHCtqZ5GXzTjtfYeao7JebAkfizDfZG7hlF
	izxKVYQ7TyUxL93taZcaOLE07fD8JA0=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YkYCpSUq;
	spf=pass (imf01.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DEE52449B7;
	Wed,  9 Dec 2026 06:38:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 456801F00936;
	Wed,  9 Dec 2026 06:38:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796798313;
	bh=7dQcfHaqxdDhfRDlv5Xw5AQcBZuCHbjOAaIk2HUvKY8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YkYCpSUqt6cDzQ4qDdMW9g/mRNpFSrggKiCCMJzTIQDYWqO7c637Tb2Dof8N+fph6
	 9TmUTvKVeITvm3CEGntVahZP9I8DfRCZh2m1XVw+go5FOkwe5iM4jwoYeR1ns7EXb4
	 2M8rNPefk0zOE8PmHxVYX+Kb2gt20zIKVshYDW5rdCdgEfEb5mD+IXX9uSB125d/eW
	 Xo88A/SGs73TVqXSOk12mOHBIMSpap/0TpP5rA3GuKO0gJTy5FgO/cinubS18HKBkH
	 nfwBkSVx4y0KlC266RP9+C+r42WVr0dal6AppHoYO8rGDBg4/fgb7uE+SXSER4SyVu
	 +PTlZgBxkXlUQ==
Message-ID: <sashiko-outbox-258140@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 3/8] crypto: acomp - Add trivial segmentation wrapper
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>, hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, davem@davemloft.net, linux-crypto@vger.kernel.org
Cc: rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org
In-Reply-To: <20261208063714.20814-4-kanchanapsridhar2026@gmail.com>
References: <20261208063714.20814-1-kanchanapsridhar2026@gmail.com>
 <20261208063714.20814-4-kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 06:38:32 +0000
X-Stat-Signature: qez4f9fn5hfibafsxroxq1s7fgftn9my
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: B59CD40005
X-Rspamd-Server: rspam01
X-HE-Tag: 1796798314-22676
X-HE-Meta: U2FsdGVkX189ETsobIwtf7YfKnQURBQnkadLolCGNd5U0E7yEZb4kYPVbUQmmO2NKbdw2ZVM0iiV10d8xjszQcCF9/TEEEzhPHYn0/MLa4Ivkp2tHlqWgm0z8k843x/mm/roKsCTWyJeG3ys2YnRBLOunuxmCXi4LZTBZJpxcAGZLlnlIlsTkuM1/jPRfFy26eyKYrnU9WkgluEnLFwOnOYbww2iOE5run2/O4dGwDA4Sj8Q7WhUNvo4xByIxVAfGt/aw12cyaH2+IJToTzoXsL5wz3C+XJabzc/oZGeIjvmYbvYr9kUnr6lAeC5cgRpSdKEMUqhCa3MEe8SuEldE2nGV23DPmTOak8NC0YB+bnl8TO2DTjxr1BngPpFNnoP+ZzH7Lv8ll9mImLMfNA0wm3Okwp4wRZdp2mUWioag1GRTampIR9Tpyuou34eKOcn7JXn8gpG9XK0iDfV45MwhfxfgcJacRASUqp2AdH06ZFAyKzXLj6bIeyKsLKykhB+JzftRl3uQzzGMdcjT5P0WxAJbMPTgGeoLnzcJs3ZTIfbZ4PDieUqi89YUk35dmem3dsvqTYnp152S8Zj3NMiMXJwjlKUuYpk1L+1xDbm6TWVU+LNw4xwjB1M6C6kPpaoOxDUb5BCGMgMj4mUXp3lW5P9uG0E0ItSLowfwnr2Kfz5gv9HxyZZHNR1gmPBLGk79eicEH1WtfM8vc8UeZBxyXLDjCdtPj6SNA64Y7kgn7xw0lzI5grFRzHUQQHrUTPiXiRToBrMz8inFvxGBjhkhuikYI9Ryu1C8t7CxcvkOCEJd/AxkHKxBlrOrHxbp7vpVUb5rAc7aOvnRw2ieI8Vgjg7d837zX3yzLZ+3EXy1n3g+xNQYzvro7jI23HNpq0RCUHZWifYANkCw3E62rc4AM63UrT/nbIkJxyZyV64R6wFFLbGwBWww65TvsdNudvMF2KFdBCm2ztF1tv8Jzm
 2y357piB
 Yail/3xf5zOddFeL0XPiziBix7cWihCymZtpEumhzI1r72tDxnlYd0MwEZ+tIMGECgVPN49wu0VIuamykyQeQ6Cagv1k3uNKk0XYjfCldIKZ70bHhRVPksebLZj4IJgk4BXqnGt2VrLPL6geedK7xGM1UDArHBbYYdgioUhB9pv1TVh2VB+AvjisRznASJPW4Ao1mKibXEY+gv6ZW5eat5l3rT3Qd3LtPx5qIUvM6quqfNBV8nO2icz1cTe1BDj+oxd9cv/SMMGVmZNMxrsUSVC0hqSrspM3b2ZmLNx21MFX+ojavXfIDPclTMs6KBcz8TY/fl9wXDVpc7eyFOEn7/I1dlZkFt49LkN3abu7YJyA6x9pK7EoEKTI850b4ughcr2ejYHVz+t8VyzLeEkyyqFfeAqW1OkyFR9EZrvOTZScXkvm1zvvO5d0KE7FZ9cYlWbV1dntwl24Yb/RbwpiHBOe7+8Mu6pVzExyZhd6zVf9O5FhYS6c/WVig2kk6BL2BCoVWsmyN27/UGdmKDFmudlv1p51SUyNGNqmzsmjLXIx2DNUBzKA5PweUz3P+PWoUbRZmegNye9QgwGzTY8VWLEsMuyo8TVc4c4GxF96DBY3PTO9u1NTwL4xwgT/VqBN3i+UmwWlpAQDZQDB0TZRGOiAACZaLN9F8Cp2AYskNMy5A4+85xpjJn0ufS/EDIJyTy26HVteIBN50kR3wRykA7VgHuSvUlZjOahOtQ1M2clpsQcZ3eeQGQiFQrwiieQqW9hGjiMthK/y/L/tN00v3Amf+Xg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] crypto: acomp: crypto_acomp_compress() skips dst->length
  update for virt src
- [Medium] crypto: acomp: crypto_acomp_decompress() bypasses unit_size
  -ENOSYS check
--

commit 0d2cdba6462ec07ae9bdb6955f2dac522f1ea20c
Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>

crypto: acomp - Add trivial segmentation wrapper

This commit adds a single-segment compression wrapper in
crypto_acomp_compress() that reports the compressed length or error via
req->dst->length, along with __always_inline annotations on its fast-path
helpers.

> diff --git a/crypto/acompress.c b/crypto/acompress.c
> index c8b4b8589769e..3a2bc42b42841 100644
> --- a/crypto/acompress.c
> +++ b/crypto/acompress.c

[ ... ]

> @@ -279,10 +287,37 @@ int crypto_acomp_compress(struct acomp_req *req)
>  {
>  	struct crypto_acomp *tfm =3D crypto_acomp_reqtfm(req);
> =20
> +	if (likely(req->unit_size && (req->unit_size =3D=3D req->slen) &&
> +		   acomp_request_issg(req) &&
> +		   !crypto_acomp_req_seg(tfm) && !acomp_is_async(tfm))) {
> +		int err =3D tfm->compress(req);
> +
> +		req->dst->length =3D unlikely(err) ? err : req->dlen;
> +		return err;
> +	}
> +
> +	if (unlikely(req->unit_size && acomp_request_dst_isvirt(req)))
> +		return -EINVAL;
> +
>  	if (acomp_req_on_stack(req) && acomp_is_async(tfm))
>  		return -EAGAIN;
> +
> +	if (req->unit_size && acomp_request_issg(req)) {
> +		if (crypto_acomp_req_seg(tfm))
> +			return tfm->compress(req);
> +
> +		if (unlikely(req->slen > req->unit_size))
> +			return -ENOSYS;
> +
> +		return acomp_do_req_chain(req, true);
> +	}
> +
> +	if (unlikely(req->unit_size && (req->slen > req->unit_size)))
> +		return -ENOSYS;
> +
>  	if (crypto_acomp_req_virt(tfm) || acomp_request_issg(req))
> -		return crypto_acomp_reqtfm(req)->compress(req);
> +		return tfm->compress(req);
> +
>  	return acomp_do_req_chain(req, true);
>  }

[Severity: Medium]
Does this skip updating req->dst->length for a segmented request with a
virtual source and scatterlist destination?

Because only acomp_request_dst_isvirt(req) is rejected, a request with
CRYPTO_ACOMP_REQ_SRC_VIRT and req->unit_size !=3D 0 falls through to the
crypto_acomp_req_virt(tfm) return.  Software compressors only update
req->dlen, leaving req->dst->length stale and hiding compression errors.

The req->slen > req->unit_size check above also returns -ENOSYS without
checking crypto_acomp_req_seg(tfm).  Synchronous CRYPTO_ALG_REQ_VIRT
transforms leave tfm->fb NULL in crypto_acomp_init_tfm(), so non-DMA
virtual sources cannot simply be routed into acomp_do_req_chain().

Rejecting acomp_request_isvirt(req) when req->unit_size is set, or
updating req->dst->length on the crypto_acomp_req_virt(tfm) path, would
avoid this.

[ ... ]

> @@ -293,8 +328,13 @@ int crypto_acomp_decompress(struct acomp_req *req)
> =20
>  	if (acomp_req_on_stack(req) && acomp_is_async(tfm))
>  		return -EAGAIN;
> +
>  	if (crypto_acomp_req_virt(tfm) || acomp_request_issg(req))
> -		return crypto_acomp_reqtfm(req)->decompress(req);
> +		return tfm->decompress(req);
> +
> +	if (unlikely(req->unit_size))
> +		return -ENOSYS;
> +
>  	return acomp_do_req_chain(req, false);
>  }

[Severity: Medium]
Is the req->unit_size check here bypassed for all scatterlist requests
and all CRYPTO_ALG_REQ_VIRT algorithms?

Because crypto_acomp_req_virt(tfm) || acomp_request_issg(req) returns
first, a multi-segment SG decompression request (req->dlen >
req->unit_size) on a non-CRYPTO_ALG_REQ_SEG transform runs as a single
stream instead of returning -ENOSYS, corrupting the output.

Note that zswap_cpu_comp_prepare() sets unit_size =3D PAGE_SIZE on async
decomp requests via zswap_acomp_req_init(), so moving this check above
the early return would break async zswap decompression unless it also
checks !crypto_acomp_req_seg(tfm) and req->dlen > req->unit_size.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208063714.2081=
4-1-kanchanapsridhar2026@gmail.com?part=3D3

