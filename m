Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9F574606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 17:02:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F+XqEfAL
Received: by kanga.kvack.org (Postfix)
	id 6E0DE6B05B3; Wed,  9 Dec 2026 12:02:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 66AF56B05B7; Wed,  9 Dec 2026 12:02:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 55A666B05C2; Wed,  9 Dec 2026 12:02:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id DA8366B05B3
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 12:02:32 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 64E88404AC
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 17:02:32 +0000 (UTC)
X-FDA: 85525063344.06.6719499
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id A7F8520011
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 17:02:30 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=F+XqEfAL;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796835750;
	b=wZOtHlLqUBymlKHiWnWGivJzGGdBn/wkEINGqu2WmmH3OObvTWG5IFS8NpVveX3re40flS
	CKTybW9PQawaTAlaCTSP9UWkuoGCVC9b8pQ28PVn0UaxvXk3F5CRfLxDIQz589sAinNBvH
	YKI9rWIR9MJvXvDfwJ0pOEkkKnhcS/Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796835750;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cL6BVHC4kZ4Z5/r+xRwQyvu0lGktmGnaeMArjAiQyTM=;
	b=y1+cJdMbB1ff3B2kq5huz8ETeP8/LSA2+uorLzKYU6QkKzBk2WsvTf4UIOZUt/hNlRYyIb
	O8yJJmpOw2XirKsMuNtXvHhqwi9jo2Fg1QTkxQS+GFOKGOj7foDaVj/GEFS4UuX7AKiM5s
	CLO4OeAhTZ9g1cUiLHi9V2WCIUanUPQ=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=F+XqEfAL;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DE88740452;
	Wed,  9 Dec 2026 17:02:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C1711F0092B;
	Wed,  9 Dec 2026 17:02:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796835749;
	bh=cL6BVHC4kZ4Z5/r+xRwQyvu0lGktmGnaeMArjAiQyTM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F+XqEfALCwvMw82eEJjjiJ1bIRti7VPg/pTfddZ4gaSQFD5gnKo5WaPxWdZfGUSjS
	 yXSxHZHA+Zwm5f7LSUx+LAevFm8gdSp0e6GLIJFFyxmLGUILjkP2+fUw8wUmn+anvL
	 A3eProakOO003XzQitv5Pz+AejT2mRma/FuSIwYi66Nij/50o8byrNmY8PuvEcwdeo
	 FC9Mz9jFwZDIXNJ4s61wNVoBgvCaVa4ZCh/aRh4RZiaRnCMtEdw55KiJ4FlqZfzL4T
	 cu2agSyPuXlDKaWbONgMbUBv0UxgzMNRc4RGPAM8irD+yf+cKJHRw6aWMzQkWftGIi
	 j3JDrPes+DEfw==
Message-ID: <sashiko-outbox-259224@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND v2 3/4] mm/slub: copy only the requested size in
 kvrealloc()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sang-Heon Jeon" <ekffu200098@gmail.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Harry
 Yoo" <harry@kernel.org>, "Vlastimil Babka" <vbabka@kernel.org>
Cc: "Christoph Lameter" <cl@gentwo.org>, "Danilo Krummrich" <dakr@kernel.org>, "David
 Rientjes" <rientjes@google.com>, "Hao Li" <hao.li@linux.dev>, "Jose A.
 Perez de Azpillaga" <azpijr@gmail.com>, linux-mm@kvack.org, "Michal Hocko" <mhocko@suse.com>, "Roman
 Gushchin" <roman.gushchin@linux.dev>
In-Reply-To: <20261209-slub-calculate-sizes-dead-return-v2-3-cb6b2be5e5db@gmail.com>
References: <20261209-slub-calculate-sizes-dead-return-v2-0-cb6b2be5e5db@gmail.com>
 <20261209-slub-calculate-sizes-dead-return-v2-3-cb6b2be5e5db@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 17:02:28 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: A7F8520011
X-Rspamd-Server: rspam03
X-Stat-Signature: yacfktx83zrcqdhp6ah5c8dkenk4c4jg
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796835750-551547
X-HE-Meta: U2FsdGVkX183ZP06tL/M87gxwdASw6n/twgh+9FPgSQGNZOBBLEcL94c6q6+qhWoVNplpl1Htw7Hfqrwv8HqmtVI/50UNkqiu1pRbmNQKA3MxjY9eZP/1ItoQ3W1V9eZKlSgBb+u62kS7h3bsUBl7OgZme/SB98c3poukMTxgftDjOcilKRFsUvQQo9MMhjxt8BM4Sq5gVn8BLrDAGkMSrDN6dREP0pifnwZaIn/sGXoa58mEuP1JVCkb7wus8pEPrSE+K4zBoDpfAEtBqeJ32tdNP+Zvhmh08wbm3TNPXxFQhtljk0EiGovnkCKnwNwlLCbAbeF5DnrnDQ17pnB2AAZ+gK/PxMIvX8fqhM3qXwhlqtyL3IZLdoHyhYuXv5vUEofNfarwzDAaeTfCfIWuOowl03bv7eiUWoLMSkXEnC4U0qiIHH2jm0KX1CkcM2hH6SqZROBIx8I601aj8ziF+Ljwwy+WLobzWqg40h/CUc8g+AgAfCx+ibN3x3YmS3Ida/oHezVpFS0j0XXJJdZ8ntSyYyiSif92ksI+oqMtlD+rGICfWM+U4dogUepxxjI0uy5AV89lhBPUWXk/+ZtpEhuj80ykFhm3BXs0ajLigFFZ2MZqudylFcieCYVpcf419xtk3pVC5S3Tb7GruvPeF8Nbk7TBO0DnvWKa3goYNQpHdtXRlvWse/2AfdnZjisSLbRyn3SbETtJpNw7flRvGfRcwYPDpwVXPU2Y0AVk+WbG3QzeZx6GVEjwgYKfypxRxe8eOVWiRIQbUFGh1pJWhZkE44kBB7PE2gEruJSOt17bkW+sQRHSpDxlm2RpYALcemfRH4LnSuZng89/oGku4LZ8qrIrYA7itHyByH62AAsP8gN8++tfdlw1hlbsfsHJmdJhuS0SsSkiVkqMQbM8T3EKbU6lfNQWykAst8LfcNn9XbJO2P/iBZkzxKo80Vf1gSoB/wLIx79cZ0abPK
 8u3iRgoR
 pOMuDQMgXeXRDK2bEzqiTKCGGw/uPOtkwsevZZs9vqwspxPaqL0tWHJzVs/XaTOCCT+Xc6m3OhWX4jB+WzgyYn1I5v4cwNjiMIEodJg4G75eUqChj7QZcGzJ80HdrF5+W/lvoY1jBQ/TyhU/kHlyk+oIrj/DvK+wjrbOPI1Bcyyj+6Ul9azg2QopJchHPYiZH+Db465oxKzxm0jQJ26QT+RqG7suxbFGJLFgKLYnEsksbr3yhuD8aFLSVewVVtGHj+Kkpn5T5gp32/3RMTVuLA8GXem1Zt8qkf6AGZKpCYZuY0mu9icWlubmeDpRsge53bYEhhs+k0UeYqOavkcjHAjvsWIyPySI+oLAHONa2bXkQKn06ATFWucNEybGe/q+aE1nMbHq/UXSzIYPQPUXFZ8lGMo8jpRmF/OWPHTy9PDags+Q3v4lt3z2fiESk+d8xa7Q9QK53T3UnIkd/LA81MnnlCOzGm1IKqCkJCNO182X0dPd4zFKthDTcnRX10zOfS5v5EF9m6XLaxvOH54VhOy/zFGtyELFRv3BhO09yp5I5B4w1/wJrlYuxHUwaI6ATiIePJkzWIsLuQ0UIR2rqnyxroDRBKVtCM+7tIURhzYf6iIbkhfrl6PyFsftMraijrcJgCiGWx/e17Fjt3rW86nCIvsmxqRi5TIJo9oez7Av69IoTMnq6T2nPyE7MXtgjkrz7VPrLEOBI56frVxaQmT+YXyBiaJ1hpjFTC6Xf1ZaIGaETgJ302mHZeS31T4LLo+tQq/Fvx5Vxl77UzvoTzVt0Ow==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm/slub: kvrealloc_node_align_noprof() drops
  kasan_check_byte() guard
--

commit 5f50febd27e53311ec4acf4542f11bb33db7b899
Author: Sang-Heon Jeon <ekffu200098@gmail.com>

mm/slub: copy only the requested size in kvrealloc()

This commit factors out realloc_orig_size() from __do_krealloc() and
uses it in kvrealloc_node_align_noprof() so the fallback path copies
only the requested size rather than ksize(p).

> diff --git a/mm/slub.c b/mm/slub.c
> index 8e6e900fc39ba..187d43372d0c8 100644
> --- a/mm/slub.c
> +++ b/mm/slub.c

[ ... ]

> @@ -7272,10 +7284,10 @@ void *kvrealloc_node_align_noprof(const void *p, =
DECL_TOKEN_PARAMS(size, token),
>  		if (!n)
>  			return NULL;
> =20
> -		if (p) {
> +		if (!ZERO_OR_NULL_PTR(p)) {
>  			/* We already know that `p` is not a vmalloc address. */
>  			kasan_disable_current();
> -			memcpy(n, kasan_reset_tag(p), min(size, ksize(p)));
> +			memcpy(n, kasan_reset_tag(p), min(size, realloc_orig_size(p, NULL)));
>  			kasan_enable_current();
> =20
>  			kfree(p);

[Severity: Medium]
Does replacing ksize(p) with realloc_orig_size(p, NULL) drop the
kasan_check_byte(p) guard on this fallback path?

When a caller passes a freed or invalid non-vmalloc pointer,
__do_krealloc() rejects it via !kasan_check_byte(p) and returns NULL.
kvrealloc_node_align_noprof() treats that as an allocation failure and
falls back to __kvmalloc_node_noprof(), which can reach this memcpy().

Previously, ksize(p) checked !kasan_check_byte(p) and returned 0 even
under kasan_disable_current().  realloc_orig_size() omits that check,
so it now reads page and slab metadata and lets memcpy() copy freed or
out-of-bounds memory into n while KASAN checks are suppressed.

Checking !ZERO_OR_NULL_PTR(p) && !kasan_check_byte(p) before falling
back to __kvmalloc_node_noprof() would avoid both the unguarded copy
and the fallback allocation and kfree(p).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-slub-calcu=
late-sizes-dead-return-v2-0-cb6b2be5e5db@gmail.com?part=3D3

