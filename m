Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CEE9C606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 06:43:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q/AoETDV
Received: by kanga.kvack.org (Postfix)
	id B4A496B05B2; Tue, 22 Dec 2026 01:43:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B22076B05B3; Tue, 22 Dec 2026 01:43:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A10E46B05B4; Tue, 22 Dec 2026 01:43:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6AC0F6B05B2
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 01:43:29 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 9D0F6A99E3
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 06:43:28 +0000 (UTC)
X-FDA: 85570677696.24.1D32EEB
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf31.hostedemail.com (Postfix) with ESMTP id F06172000B
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 06:43:26 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Q/AoETDV";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797921807;
	b=Wg1sM1FXANYW0+KimKVTzGQofLSOnJSbT8kk4o1ZkgrLMsuvPEKPwiURNobVYfFXY63Onn
	9S4wo3DUfx2ow2KlS3jU5/Qjb8z8zB5R7V78VOZ25DTrtpVCZpRt8Q2Jl1DseHMi35P+0u
	o5mDyXXz5tHAZeQTjMHLvHS+WvqkRZc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797921807;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WJVB5VhmtfmK4mWyPU6R0UnQgzfD/6phFj6Z3jqKYMg=;
	b=Ejf9n3T0OyXJiCkCoBB+/WzCsSLn2GgFsccZB6OT2xOZ+GDnOFiaYHPeIwbfvsdEvubPsf
	pG2IR0Eig6Lzn+O1XnThOcHXN9/9u9m2oyCkhpHMBijgfkKSKuX3pZnAgcUyZTWzdlkEgw
	PImTxoqWCIvNeTzpfOnBPzN3M5L9W0s=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Q/AoETDV";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 99C0360E8C;
	Tue, 22 Dec 2026 06:43:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1ADC1F000DB;
	Tue, 22 Dec 2026 06:43:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797921806;
	bh=WJVB5VhmtfmK4mWyPU6R0UnQgzfD/6phFj6Z3jqKYMg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Q/AoETDVaTp6rziy7H8sltUA8jcKHdI6Aw8HlZtKvrmuvjZs7I/xNzMsKruQOPpee
	 lilIm+nnI1pI5JUVAbW8N/vOZQMRusCMc8PZfkmmatBI3B+gQ1/dSJeLS0wyf+PLNH
	 J2eyeAZWUZyqieqP/vG+bAqI5+RgZsZfbnVwzTh84XYNyY+4cge/CoVOiRKnlNyjUG
	 kt+UMLfqFp/YQjF/iBe2BzP1efO6yavsJm0Mmt9qctj/I1mZoFGe3wHNPJI5XXXUlQ
	 UYPP91QVKpbuykiAbehmmEVzIsD7cORwiO4PLrIrkCVbAOdkNLp7s6dUvFBCFrLKwD
	 MgWEh1inMzCgQ==
Message-ID: <sashiko-outbox-283880@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 08/10] crypto: acomp - Add trivial segmentation
 wrapper
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>, hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, davem@davemloft.net, linux-crypto@vger.kernel.org
Cc: rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org, baohua@kernel.org
In-Reply-To: <20261221064238.7333-9-kanchanapsridhar2026@gmail.com>
References: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com>
 <20261221064238.7333-9-kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 06:43:25 +0000
X-Stat-Signature: 3yde8c9ppfb1ksnxx856z1u5xg7qgf1h
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: F06172000B
X-Rspamd-Server: rspam07
X-HE-Tag: 1797921806-934915
X-HE-Meta: U2FsdGVkX19JXLub87ZXAkN1ImdtrAihR9B/bKIT9ypPf0JJ98TXZJq9ny4jwUHSN3GPQ9XGPOR51dG+yP6TiYFKRC1KCCbIzMIniarkN6glqtp2MInXxlMfaXcHCUtf/q7n0HOV0zTDieJ+GfljKZto9Ray/MtzvrlSc3E6WvvzMRCpc9epbSxEXNmZbNzmIAxXedmdrfTHOImpv58+Qm06dQC62TvIBSqietQJ8YUuDdsntIBv03XhElEnGBywdgOmntgCN9ariaADFVyAzSSwPZCyJaS1MTx7TTjjVwB3ueiWYoUKh4IFE8U904Xbsz6edNkXnGyqqRCEb+M3AQly8ASTiZQ/6Bwy7ggKv1vI9SyVs0PhgoJguSP/vQUXrbevWbEHtMdWApQWfSBjdCszlUa4kFRti89g+8Zl5w+KX2pebL2cJqjWzMC/Zgzt+RZyyvV28Bp2X76+LaJo+SSFhlfqZ4bGEd+jp7Aq2hzVWpLfkx0SewudNTdVkQOIkdrO9Gmd9URl/JGpDfQJIMR/xhmuDKtu3OtWf2l65hnnP4q9ef8pR3hhQRP367n3/0SoGVkZ1V8iBJ2WHG0Rq6cJbOUsPhDZ5najFpnP4f6mdq4pdC4oQmFzBmhzmDRXKITJL40ZCCx2TiagOEgYfzX5uw5ZpZRePUwY9aySL/fhIerQIxMHPqYvaxRy31PuBh2kLwZ3xIMzlD7+wWeNCarJWYvTIT0n67nGMDaW1a2GCphDxsTKR3A+sJ1B5dxoVf6N1XG28OxUzGfnJT/H5D1kW0ZnV+M1hhtiIF3GIhexHNsLwPcNljCYYdXoyiROtjX5NoNDw9bDslQCHLosFZrCQXJKqMzYqf/jep19iPLJ43+/NBXCUuxsyHSvuJpibflLgmbu98/TiUL60veW0eq4pBy8zLTNFej3wYzvZ6kVzrJIU488RgvuleiBPNMCK0IpcNumVO8pbZtk8Ri
 zLexOyEW
 wRwfnTq/r+j0hTs5aOaBac2jjKZNlC9Fgyxjg9QtfWoEB1lBHdrSSG+Ur4gnDf9gJirT2C1DTFvWeKixKO0tWApV+VHksYoIhKJq2PqQM0tuHJ+xHpbpVJH60BLtJlR4b499VW/nUysfKPo8QPPWRKZ0ss5iJl6FaHgCNevxEcSnRLi0sBKBQcQuFhhfzUZhzquxG9bes/jnWItKNjRfxWrnTV5eZdjPwyeWnAEBzXrYdHH93pTna+jthPSwrqaJcsPQDyrJ3OZUjJMX0p/3sYaKYjvSOeaPYTfIh5WdgDUpwx8jlI1zJJZyR0nySt6OCysAOuab1sHvrm4r5bP7X/FBXzteF1QNjYoQbEkmIepLPYiIicw+kspIbpHWIFDMTjvOMJYrmE+3Ybhc4dGrwKMUZ1D69lEPgwS3B2IS+k6+PwrRg90gkM5IUqFP2Jkl/ctaNM6ItdegiABu9+OGL/kZlYaQVLjlGieP8KKD5prfo1OOT7gsQ1WG/fPxz51PxMffSpg2cbKvcwL/tavIlGp6ZSy271OI1Kh1HKq9TvVucXBi8nzFNG+p54QrMJ/Fw7Io4/TXanGngfUxvnRH6z3LYXhCX1aTnWEDOPKOVuD2DlCF39DFvSXf+TDhmYkcgsmwB2SSHuRFpM11jyZJHI03g/h5smGfwDsUTqUMRjTWmEnBhFyqp5o83UwFy67V8gGMNAZH655SVrDpkwTly3kNH7y2L1nDfAllah4gu8b27JC4448K3uSM3vOtbNC9X3ALNhIWAOCePkPI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] crypto: acomp: crypto_acomp_decompress() bypasses unit_size
  -ENOSYS check
- [Low] crypto: acomp: unreachable unit_size check in
  crypto_acomp_compress()
- [Low] crypto: acomp: missing header docs for unit_size dst sg->length
  contract
--

commit 390048f460d23ec1d6fa681163e19fabad09e563
Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>

crypto: acomp - Add trivial segmentation wrapper

This commit adds a single-segment wrapper in crypto_acomp_compress() so
existing compression algorithms without native segmentation support can
accept a single-unit req->unit_size request and report the output length
or errno via req->dst->length.  It also marks the fast-path helpers
__always_inline and adds a unit_size check in crypto_acomp_decompress().

> diff --git a/crypto/acompress.c b/crypto/acompress.c
> index c8b4b8589769e..738e7fcdc955e 100644
> --- a/crypto/acompress.c
> +++ b/crypto/acompress.c

[ ... ]

> @@ -269,20 +277,68 @@ static int acomp_do_req_chain(struct acomp_req *req=
, bool comp)

[ ... ]

> +static inline int crypto_acomp_init_dst_lengths(struct acomp_req *req)
> +{
> +	struct scatterlist *sg =3D req->dst;
> +	unsigned int rem =3D req->slen;
> +
> +	while (sg && rem) {
> +		sg->length =3D req->unit_size;
> +		rem -=3D min(rem, req->unit_size);
> +		sg =3D sg_next(sg);
> +	}
> +
> +	return unlikely(rem) ? -EINVAL : 0;
> +}
> +
>  int crypto_acomp_compress(struct acomp_req *req)
>  {
>  	struct crypto_acomp *tfm =3D crypto_acomp_reqtfm(req);
> =20
> +	if (likely(req->unit_size && (req->unit_size =3D=3D req->slen) &&
> +		   acomp_request_issg(req) && req->dst &&
> +		   !crypto_acomp_req_seg(tfm) && !acomp_is_async(tfm))) {
> +		int err;
> +
> +		req->dst->length =3D req->unit_size;
> +		err =3D tfm->compress(req);
> +		req->dst->length =3D unlikely(err) ? err : req->dlen;
> +		return err;
> +	}

[Severity: Low]
Should the req->unit_size contract for req->dst be documented in the
kernel-doc for acomp_request_set_unit_size() and crypto_acomp_compress()
in include/crypto/acompress.h?

Unlike normal scatterlist APIs where sg->length is caller-owned,
crypto_acomp_compress() overwrites each destination sg->length with
req->unit_size on entry, writes req->dlen or a negative errno back on
completion, and rejects virtual or NULL destinations with -EINVAL.

The commit message notes these requirements, but callers reading only
include/crypto/acompress.h could pass undersized destination buffers or
misinterpret req->dst->length.

> +	if (unlikely(req->unit_size && (acomp_request_isvirt(req) || !req->dst)=
))
> +		return -EINVAL;
> +
>  	if (acomp_req_on_stack(req) && acomp_is_async(tfm))
>  		return -EAGAIN;
> +
> +	if (req->unit_size && acomp_request_issg(req)) {
> +		int err =3D crypto_acomp_init_dst_lengths(req);
> +
> +		if (unlikely(err))
> +			return err;
> +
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

[Severity: Low]
Is the second req->unit_size check here unreachable?

The earlier check returns -EINVAL when req->unit_size is non-zero and
acomp_request_isvirt(req) is true, which is the exact negation of
acomp_request_issg(req).  That makes && acomp_request_issg(req) redundant,
and every path in that block returns, so req->unit_size is always zero here.

[ ... ]

> @@ -293,8 +349,13 @@ int crypto_acomp_decompress(struct acomp_req *req)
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
Does the early return for crypto_acomp_req_virt(tfm) ||
acomp_request_issg(req) bypass the req->unit_size check below?

Segmented batch decompression uses scatterlists, so acomp_request_issg()
is true and multi-segment requests with req->dlen > req->unit_size on
algorithms without CRYPTO_ALG_REQ_SEG go straight to tfm->decompress() as
a single unsegmented stream instead of returning -ENOSYS.

Virtual-address requests with non-zero req->unit_size also behave
inconsistently, running on CRYPTO_ALG_REQ_VIRT algorithms while returning
-ENOSYS on others instead of -EINVAL.

Note that zswap_acomp_req_init() sets req->unit_size =3D PAGE_SIZE for async
decompression, so moving an unconditional check above the early return
would break zswap; either leave decomp.req->unit_size at 0 in zswap or
validate virtual buffers, crypto_acomp_req_seg(tfm), and req->dlen first.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221064238.7333=
-1-kanchanapsridhar2026@gmail.com?part=3D8

