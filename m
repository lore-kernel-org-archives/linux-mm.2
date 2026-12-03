Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E9F42606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 14:43:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ka1ITRyS
Received: by kanga.kvack.org (Postfix)
	id C4CE36B05B4; Thu,  3 Dec 2026 09:43:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BFD1F6B05BA; Thu,  3 Dec 2026 09:43:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AC5806B05D1; Thu,  3 Dec 2026 09:43:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 817D46B05B4
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:43:01 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id F1032140747
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:43:00 +0000 (UTC)
X-FDA: 85502938920.08.55D07CA
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id 4B9CDC0009
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:42:59 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ka1ITRyS;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796308979;
	b=hadJQTAuXouN3mKXnS3K2bMu+rcXe3+b28sL6vC15mktiod+IEw/RoMPabE6m4zkUDsnUT
	ByDeybuqTQt4nDj8sZtOkBZ8PbRhpnWQ/aWmVTSgbj8Vvq0lm64y/SCmUr+M3MkwEGJhQg
	h9Le0oEjtktlIPbzDtWhIRsDK/E+3vE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796308979;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/HAziZvMbj9RM2VJNFU6AX3+vtFbTVPjy+WT4g3hfRs=;
	b=6D9Ns5POcc/G9cHPPXiFLbau/nfCtrtDP37Zphq4BVwDTlQtp/3AHHsLqaeWlgwdNguCSr
	UZdpZ3xEolpM8KJ+QyjLG9HPuDFLx6Tp5rmCGYwpA56hVrKMKgvUWLkYZZrHJ9RKnbVZ8C
	PSrsPBmuu0abnNOPVLFLYacpmnA6blo=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ka1ITRyS;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 74F30431F6;
	Thu,  3 Dec 2026 14:42:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CB6D1F000C1;
	Thu,  3 Dec 2026 14:42:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796308978;
	bh=/HAziZvMbj9RM2VJNFU6AX3+vtFbTVPjy+WT4g3hfRs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ka1ITRyS1uLzEzOFet+Zm6lpDqwWRy7HVQtiTmG7mDG6meBwIp8HOE1tXIEV03SJv
	 7SYsxtKQNzDIPoi4Tk/rtPfDa9TyCluMygkbXgmTUUIR7XWJV94yCyC2N/FX626yJt
	 o/UdLv3Xoz5GNmXsR7bwnli5wewsWVSWde2UHxUtENaYlQRoWPn7zG92ueOvvFwS3K
	 w1dP5vootCAAhmUFADPsyVR965AZe+JRQBqwR7cPMvItHOQy4vL/gajkVmRO26SyIj
	 r1yA/FF1q4seiJN61j95d6DAZp2YSsIeer+bQNHQc209il0fp6TiybKvxGi4joOTWj
	 8ayUUMUDPltDQ==
Message-ID: <sashiko-outbox-247997@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] mm/slab: add own entry points for
 kmem_buckets_alloc() family
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?Vmxhc3RpbWlsIEJhYmthIChTVVNFKQ==?= <vbabka@kernel.org>, "Harry
 Yoo" <harry@kernel.org>
Cc: "Chris Down" <chris@chrisdown.name>, "Kees Cook" <kees@kernel.org>, "Hao
 Li" <hao.li@linux.dev>, "Christoph Lameter" <cl@gentwo.org>, "David
 Rientjes" <rientjes@google.com>, "Roman Gushchin" <roman.gushchin@linux.dev>, linux-mm@kvack.org
In-Reply-To: <20261203-kmalloc-entry-rework-v2-2-d718dc4fd906@kernel.org>
References: <20261203-kmalloc-entry-rework-v2-0-d718dc4fd906@kernel.org>
 <20261203-kmalloc-entry-rework-v2-2-d718dc4fd906@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 14:42:57 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: 4B9CDC0009
X-Rspamd-Server: rspam12
X-Stat-Signature: fc8fmsuutoykxcgjo94ddxkppzf81udg
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796308979-94762
X-HE-Meta: U2FsdGVkX19iT7mxfTEXyBb++4IsxVlkDjwv+yFoEtB9ISQaJcLlPMy9iW3LUFiDjzNm0g5as+VWL8eJ9EB0lbKzkAZqeKi3ntoscKPUJIqdqa5OqcPrHK0Y5z9u3kSRMQkLO4MvWIDf77uD2qFr6TNZt6//tTpFTMwH3Yax7BAQ0rZG2LFqYtxkDrjqk5FZ1ers6s7elMMwWLT5zf7qG9wMXwfgIxBya5KzsmcYBU6ndGfNtBso5q8NCNDDB1P6KxKJf6ZVG9kGKmC41OxupMrg2/HoJx9xq3wxgYiBl/OZuTgjBiAcaKUyeFlOkhtez1GSL/vIAuXel0H6bNDJcliKkhNsx+wQoFCR0afyq593HkvzwY2G2RxlATxneMM0sWwBoo7vrpyF1ftKC7cQhQJpTwn8zYhEyBcgiSgz0U32/Z2H5zlhvXzWQ/9BMGBgPkSrJOmM7pFTgLYYD3rMXulXQoFbnobCIzBFatN8xIw3QVw+D9X2jOdKWENzDw8LY6GB5eDyXjkn4sJmrBflvhl0eM0HUPZvliNBxvzEhqhoiOkIAMktK5gKGFDHS93QO+xB9ZuaO13ksQireQpHab7lhieWL47VRkyDOxVAVVQw/k4ah00WaMwYhEFjmRZiH9ejAOuZIrnSERFVd4kB0qJGUJHzR5SFFqBt2oTNp/m8SOSW3EbSDqhSLw1jZtgLLERm4lfOZxWIDoGBUs/7bKB5lbaIEwdOyrZvR3T9rY1IIW9jU+xCDXCXf6cQQtDwi/KR+SOuYBac8lCOcakb3KOBxMRLcj7kh5ehCbvFvP30uDtzOLylSAvvLxtbuOpq+eRfMjxCaIjZJCVw3666k0A7wBkqIlLr/mEsbPSF54dUaAA42AywoBnLpFkXB0FRrmCsf8RrFRyjn+G8Zqr+8R6PgCzOtraXYrfsqn4zq8iFtVH4qSKY4ETfjiZPmINYU3hcb7Hx4WodSJjlWk3
 /mLiXNnV
 vy0lVIutGfcyMTCZxTIYiIWKhth5NVCwzxi120j56tqourzxWXkjdWiV0uQ9y2kZc7bw2ptnqV34/NoxryHPLTipIUwbaZIQn2yfmgbb2ZJYGRUU+pucCGkcc9bJAVrKiRpXlkk98ebg530CZIkZNIc/5+dMaJFI+2St7NjuoW/3L3pLRdrLd3bz5ygi7I11whM/sdrjYL3mezFHAE8Yy8AWF7YWCVQKVcRlwtQ++hANvhck95A4DwlyVETLIJxXiWIRCWFMKgVwabBHi2vSLse6N45E33x1jNuidCqEzwVXR+ERpJ1vzU6kmk4wuHt4fkkkavUqVJVVp2Tg58W1wvMe3RbjjPINty5wr6aEh1zT8GXle+iBIYV8efOlCf0cxgsjTX6bdmbRTVZpfZmIvCoeoNg4JLb2gJ2RcJqh8AbrDcmOA4XpL4Y2mWVak/vvfxLRiEONgmvAqUdAoGy0w1/ZI0xKpRloOOhfKOGuePupv/37qm9JbxGMT6WD2mP7svh8b//q3+cKKkm0kUSwoEAgbOOnPhWXs63z36DFqTEzHMLb14IF92n0W0eO37yA9qGsl3kiEizgzWv8KPWvLVTbcoH1s1AzIrZLHOi1pThiSxSdjIfpxnLloaOT+XH/7atT/y9h6M4RE/+Nx1HVFA7TDv9cwPBM6+Vwvn6hY/Ex3mtFuYEqWkooPPeEjMLLG1FHTcBH+rxB03T6u40beBun/GIEJa7ThHrOsH5PbdKPdQfa9uHHSpvQm273ZchD96VEgJojkxw+Zo3w4jB2yWgz+xfm84JEe3CwYwBzBN5C8oIEJelfnnZESaWs2Ib56+xv9z231YiZ8yy5tpdconjIysyYlUJptkWYS0qvPWj3WL1IqfTv9kUlYEQ7Z6G/UHMOBpojQgKjrVUS8YcqepXdhjA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm: missing EXPORT_SYMBOL for new kmem_buckets allocation
  entry points
- [Medium] mm: __assume_kmalloc_alignment on kmem_buckets allocators
  exceeds cache align
--

commit 090eb1fb34ca44eca95fa86e7bfc2e6da9eb1e43
Author: Vlastimil Babka (SUSE) <vbabka@kernel.org>

mm/slab: add own entry points for kmem_buckets_alloc() family

This commit adds dedicated __kmem_buckets_alloc_noprof(),
__kmem_buckets_alloc_node_track_caller_noprof(), and
__kmem_buckets_valloc_noprof() entry points for the kmem_buckets
allocation macros instead of routing them through the kmalloc entry
points.  It also factors out __kvmalloc_fallback() to share the vmalloc
fallback path with __kvmalloc_node_noprof().

> diff --git a/include/linux/slab.h b/include/linux/slab.h
> index cda126def67af..d9592e700d03f 100644
> --- a/include/linux/slab.h
> +++ b/include/linux/slab.h
> @@ -1175,11 +1175,22 @@ void *kmalloc_nolock(size_t size, gfp_t gfp_flags=
, int node);
>  #define kvzalloc_flex(P, FAM, COUNT, ...) \
>  	__alloc_flex(kvzalloc, default_gfp(__VA_ARGS__), typeof(P), FAM, COUNT)
> =20
> -#define kmem_buckets_alloc(_b, _size, _flags)	\
> -	alloc_hooks(__kmalloc_node_noprof(PASS_KMALLOC_PARAMS(_size, _b, __kmal=
loc_token(_size)), _flags, NUMA_NO_NODE))
> +void *__kmem_buckets_alloc_noprof(kmem_buckets *b,
> +		DECL_TOKEN_PARAMS(size,	token), gfp_t flags)
> +		__assume_kmalloc_alignment __alloc_size(2);
> =20
> -#define kmem_buckets_alloc_node_track_caller(_b, _size, _flags, _node)	\
> -	alloc_hooks(__kmalloc_node_track_caller_noprof(PASS_KMALLOC_PARAMS(_siz=
e, _b, __kmalloc_token(_size)), _flags, _node, _RET_IP_))
> +void *__kmem_buckets_alloc_node_track_caller_noprof(kmem_buckets *b,
> +		DECL_TOKEN_PARAMS(size, token), gfp_t flags, int node, unsigned long c=
aller)
> +		__assume_kmalloc_alignment __alloc_size(2);

[Severity: Medium]
Do caches created by kmem_buckets_create() actually guarantee
__assume_kmalloc_alignment?

kmem_buckets_create() passes align =3D 0 to kmem_cache_create_usercopy(),
so calculate_alignment() only clamps s->align to arch_slab_minalign().

When ARCH_KMALLOC_MINALIGN exceeds ARCH_SLAB_MINALIGN (e.g., ARM or
PowerPC), calculate_sizes() aligns s->red_left_pad and the object stride
only to s->align, so returned pointers can violate ARCH_KMALLOC_MINALIGN
under slab debug, KASAN, or a ctor.

Previously __kmalloc_node_track_caller_noprof() lacked this attribute, so
this adds the false assumption to the track_caller path, risking
miscompilation or alignment faults.

Should these prototypes use __assume_slab_alignment instead, or should
kmem_buckets_create() enforce ARCH_KMALLOC_MINALIGN?

[ ... ]

> diff --git a/mm/slub.c b/mm/slub.c
> index ff69988204c13..17199fef1a2d1 100644
> --- a/mm/slub.c
> +++ b/mm/slub.c

[ ... ]

>  EXPORT_SYMBOL(__kvmalloc_node_noprof);
> =20
> +void *__kmem_buckets_valloc_noprof(kmem_buckets *b, DECL_TOKEN_PARAMS(si=
ze, token),
> +		unsigned long align, gfp_t flags, int node)
> +{
> +	void *ret;
> +	const struct slab_alloc_context ac =3D {
> +		.caller_addr =3D _RET_IP_,
> +		.orig_size =3D size,
> +		.alloc_flags =3D SLAB_ALLOC_DEFAULT,
> +	};
> +
> +	if (!IS_ENABLED(CONFIG_SLAB_BUCKETS))
> +		b =3D NULL;
> +
> +	/*
> +	 * It doesn't really make sense to fallback to vmalloc for sub page
> +	 * requests
> +	 */
> +	ret =3D __do_kmalloc_node(b, kmalloc_gfp_adjust(flags, size),
> +				node, PASS_TOKEN_PARAM(token), &ac);
> +	if (ret || size <=3D PAGE_SIZE)
> +		return ret;
> +
> +	return __kvmalloc_fallback(size, align, flags, node,
> +				__builtin_return_address(0));
> +}

[Severity: Medium]
As reported by Hao Li on v1 [1], should __kmem_buckets_alloc_noprof(),
__kmem_buckets_alloc_node_track_caller_noprof(), and
__kmem_buckets_valloc_noprof() be exported with EXPORT_SYMBOL()?

kmem_buckets_create() is exported via EXPORT_SYMBOL(), and these macros
previously expanded to exported kmalloc/kvmalloc symbols.  Without
exporting the new entry points (or unexporting kmem_buckets_create()),
modules can create buckets but will fail to link when allocating from them.

[1] https://lore.kernel.org/r/aw1ciiXYI06gegvd@fedora

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-kmalloc-en=
try-rework-v2-0-d718dc4fd906@kernel.org?part=3D2

