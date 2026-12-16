Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 47BFF606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 08:44:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HU+/JIay
Received: by kanga.kvack.org (Postfix)
	id B9B546B05B5; Wed, 16 Dec 2026 03:43:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B24B96B05B9; Wed, 16 Dec 2026 03:43:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 99B0D6B05B7; Wed, 16 Dec 2026 03:43:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 686416B05B6
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 03:43:43 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 54EB1140938
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 08:43:41 +0000 (UTC)
X-FDA: 85549207842.10.783EA0C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf10.hostedemail.com (Postfix) with ESMTP id 94F82C0010
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 08:43:39 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="HU+/JIay";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797410619;
	b=5oVqXJWh6kEmMAvtZUDTD4htSfdD9MF9kjQSXUrfqeYbCuObApr+Ym98Lj2r9k5az3XOyb
	o2KUU48CgIp82VSl54aD4zWdkhpkziS1AvAsw0lpdm6F/A1I/3iLidHx43dHzvcmoUVgX3
	Wfl76G64uZ8zTdKoUdZgxmfwzQdRDCw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797410619;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=n9KQQoXBv6kleE8MCpYDkcF2SN7ngLxa6VFDChZhVUo=;
	b=VkEWZ9HZrnf3WdMK66WjmIAkY7W6KXw5VZF1cUgagHBU62zFHvSti6rf0KK3BsXvAM+NIs
	PMU0s8A3XO/DkYM+Q54Hmxdejk9qHpRDa92XL0MIBgWAW2x2uqacCdpe06/YyfAVw1giJN
	pNQw3izbFmrNbDr52G8FUfHF8wLreus=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="HU+/JIay";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 38E7261805;
	Wed, 16 Dec 2026 08:43:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57A0E1F01562;
	Wed, 16 Dec 2026 08:43:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797410618;
	bh=n9KQQoXBv6kleE8MCpYDkcF2SN7ngLxa6VFDChZhVUo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HU+/JIayugRJIXCcQm5kI10AeqfOV+55ZQp5djzAx3HErGB2DUZfGyqeuSSJppfnP
	 NwYMcJaKZh6brG7dFSlJgOn3rh9ZuQH417U1OGkyUGpDWJi3MZlyh9SvFCS+gO410A
	 VT2udNX0dE/vtYKEP1AohBOU/IWulYGmltOpqgEcwC+K94aYgTluWQ/TmM4uzB0y5j
	 lxC6LF9G/jQJbwgkzUX/LoDMYOCvg2Be3NSflEio176T+N5sNaiinSNL2F8sNF+NyR
	 HO3OtrUdlCCYOPQRBvedKVaQgCOULQRBhpsKXVi5HGEDXMqZgeeTJML3IboE7riI3O
	 Xvg+kACRc4VRA==
Message-ID: <sashiko-outbox-272553@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 08/10] crypto: acomp - Add trivial segmentation
 wrapper
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>, hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, davem@davemloft.net, linux-crypto@vger.kernel.org
Cc: rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org
In-Reply-To: <20261215084216.426-9-kanchanapsridhar2026@gmail.com>
References: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
 <20261215084216.426-9-kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 08:43:37 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 71pf8cmmchz161d1rzyzp78kcgu8cwe1
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 94F82C0010
X-HE-Tag: 1797410619-52706
X-HE-Meta: U2FsdGVkX1+5KB8NFZng3PJNlxz0fbhb78YBkr/UnEYiO3ZuZGY6npqjR8+WjVXw6LL4642LWZt/0OLtSNmXWYcz7Fq8gQAhTvKIet4UlQMXh05FcW6NJmk/mb3KGcWx/hhrYaCBDzNqRtQ0m7tJDKodDV5r8MeQNy3Twolq8TEPEtmZJcnA7JG22Xh/VzouKHjX/90iB/HpG802eskvJjJ5uVouihx9MH7YpMjWqIP2hlL7/SJ2/g3AsMdWB+00fsKfAU4L40NGhbeDjqmkE6wjmKxStH8bpryUA+ISmkG6zJaZ49FU9083Wl7ZBtvq6+iFM0H7QuvUF3YiQEdM0kBvaca0y/kxjZUI3hU2nXhEpomQleCWvm0N1xpJR8Vxtoxtt1k0QdsDbABW+x1T4Edc+E+03Z/aD9xAK4iCKGhaR5v1Finae/qfkg18oCncaMEsly4RYEE+qTKArAtkXASw41p6BHEj09JiaJvPCO/+o8t7SiqueD7ES5rvnTcMTQ74Sn4hlGcmnmWkfD4ob5kBI+7wNkEzl+WecxmrMDqvQDgA4Nxg/d5+XDS49LdoQM+JhNT8xh2MonLDbXxoUIh3/+zkldV7cmMZqHCYIY+TRxhr6O1CxAxYs4rzE0M91VL2t9sLajUelM7FfAq6VYlFKHgSOL8kjYOXaOzdvw01EWxqohfbuWg2nsp/rJekyOeml+fhYOm20FQbjYOdBzR5fPqjWILsJdPw5A7AjxDqcLEnuqOj8MRpwLjlYwBiSCVDByb/M2po+LVER4C7xc79C4juxxjH1MEoatvHNJUHLqdE2LHGWO+9NM1lFb9lgp/UWkgXvzISYE+Nx9qj6twGYxB55VTgqMJk5UcOeLthIl1bMH3ERISpKcQ2tC2Fu10xNyncd7j8ssQ1JilW8pcK6zpyQoGd+RcOmghYH8q0t0w7lMie7Jj6zfixm1u4JM6gi2ZY8uMMwkN8FK4
 N2KrFGIh
 maiTdNIaFosJPuCkbz02dqyJXMtG8F5k5JcPEy5OQfJ7cGUSaPAQu8Jl0yspwT9ITyihwQEWi9dZOns/k70XKYCiA1XEFZ9mNwmH1rJcDVYJbLT7ZJKdB/ubZ42WDV7r+XBmFNJfIlPy4nfDNsoLLcw1wCLJ64yO1mTLGui3EOyeWh6bgERK5tmVG3JgbHF91/t7twruJOX3eu6rxipl928IKMyTj7FmM+v5KwIskW/zU+oOiMFR53M+WJz3klz7oLeGB+q7jGaSBemocHuEc9PSGjzYwx6P76i8kK0e5U+HC6avXm3TjFhnQuULAWs2Rcr1jHcdUeDof6FtbFz+t9YtvgRPvntS8f6pZvOgFr1yxW+brKaUm3VYaBha6qJpaJd4UKQ4PBCNVWCA1Y4m9Z8M2GlZFRbbYDJRi4m8ynhoZthX/XFZtRoJFhvgLFuxyiKnV5w+pRUxvFzKB26WncHVpsMRt64tFylzvl4ojjPhwYck7AM7e+xhBD+IVI80r2qIKsNtLuAFt0l6D5qM/PnDWw3TvCY2ig2bjfUN8jRl/Vng20uecIoqlHBU9U2TzWjY6C0uc7j/zww75MayFfkJWwgYqhzL3g0oZtWLZoaXTY20mAt/RE7GrnuTadjCcSVrShUcNVwXX4Ksgb6xi1Q+LUdebDY1nzKKQts7vX93V5hjZ/uYcDD42AL5uKhQj0+cjJ31YITJvoL8eQhC4KLVAP1d4U9puBKZp2Lgs5IFRIG5W/2UbEQMTY9Glk/LImt2RINF8qjUOpfk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] crypto: acomp: crypto_acomp_decompress() bypasses unit_size
  -ENOSYS check
- [Low] crypto: acomp: unreachable unit_size check in
  crypto_acomp_compress()
--

commit 2b30fa9a0bdf87b494e6352d867b6ffb81e41e06
Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>

crypto: acomp - Add trivial segmentation wrapper

This commit adds a single-segment compression wrapper to crypto_acomp so
existing algorithms can handle unit_size requests and return the compressed
length or error via req->dst->length, and marks the hot-path helpers
__always_inline.

> diff --git a/crypto/acompress.c b/crypto/acompress.c
> index c8b4b8589769e..48826c4f7e182 100644
> --- a/crypto/acompress.c
> +++ b/crypto/acompress.c

[ ... ]

> @@ -279,10 +287,37 @@ int crypto_acomp_compress(struct acomp_req *req)

[ ... ]

> +	if (unlikely(req->unit_size && acomp_request_isvirt(req)))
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

[Severity: Low]
Can the second req->slen > req->unit_size check ever be reached?

acomp_request_issg() is the boolean complement of acomp_request_isvirt(), so
after the -EINVAL check passes, any non-zero req->unit_size always enters
the preceding block and returns.  That makes the acomp_request_issg() check
there redundant and the following -ENOSYS check dead code.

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

[Severity: Medium]
Does the early return for crypto_acomp_req_virt() and acomp_request_issg()
bypass the req->unit_size check?

Segmented decompression uses scatterlists, so a multi-segment request
(req->dlen > req->unit_size) on an algorithm without CRYPTO_ALG_REQ_SEG
silently runs through tfm->decompress() as a single unsegmented stream
instead of returning -ENOSYS.

Virtual-buffer requests with non-zero req->unit_size also silently execute
on CRYPTO_ALG_REQ_VIRT algorithms instead of returning -EINVAL as
crypto_acomp_compress() does.

Note that zswap_acomp_req_init() sets req->unit_size =3D PAGE_SIZE on async
decompression requests, so hoisting an unconditional -ENOSYS check would
break async zswap; validate crypto_acomp_req_seg(), virtual buffers, and
req->dlen > req->unit_size here, or leave decomp.req->unit_size at 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215084216.426-=
1-kanchanapsridhar2026@gmail.com?part=3D8

