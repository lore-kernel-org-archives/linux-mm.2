Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4849E606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 17:28:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hTF91e8V
Received: by kanga.kvack.org (Postfix)
	id E1EFF6B05B0; Fri, 11 Dec 2026 12:28:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DF7166B05B1; Fri, 11 Dec 2026 12:28:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D33F36B05B3; Fri, 11 Dec 2026 12:28:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 946D76B05B0
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 12:28:18 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id E3DB640AE6
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 17:28:17 +0000 (UTC)
X-FDA: 85532385834.08.C5514E7
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf02.hostedemail.com (Postfix) with ESMTP id 3EA7D8000C
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 17:28:16 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hTF91e8V;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797010096;
	b=BO6aXuEhQIQL+90i/emlXszDrr7Ev+q1I2M3gv5SFYoOVpY9GItcwLDX6xIozVD6l44OOl
	g57b5PP4r9A2t6NvZ6kaMiti2UBLxXP1Y/ClsKlsbOa1UjWAV8AXepAhReU52NvPdM5GFM
	ecK5jCKQhH4ifPywwxB1hrEE78rm2+s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797010096;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=szoGmUIaBu+9cb0/XiXsEMtixN0kk+hiIKRtmZFYeoU=;
	b=0w1LILVBs+/0Bh8fq9UFRs+g3f0z5RaoUPMknCgFJ91nfiBETcER2zmyFuAGZiqzrHh3Fe
	3PtdQzyqs6PmXYlxOx6yLZThYC7cxEH0nsZjAs0moS0NcIGVTaeCD6gsYq2Ux+lGQ6/nRZ
	Eau5BlACraTtS2VOzBR24h25/oN5Itg=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hTF91e8V;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A9D1F63737;
	Fri, 11 Dec 2026 17:28:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CED731F01564;
	Fri, 11 Dec 2026 17:28:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797010095;
	bh=szoGmUIaBu+9cb0/XiXsEMtixN0kk+hiIKRtmZFYeoU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hTF91e8Voe6jKiQ8A1824P8FfZv7KkMPfmTvk7IrTeyzYFk7KRqSnibC4UxLDJUUy
	 kDpTu2bOpi48Xe2a7AsT2bd++ECNBB/PjZQLuYY5Kp/URPlaJiLUppIX32iilXJAMY
	 OCe5/5WYX8vFGhuwW5aDZRNqoSuWyeSxuTRh5Vpap/B4odnjRQdlL0XdiHhbr9o+kL
	 p1NccRWILZVh06wqBIrA7ZYjG/fqdXhKsZK8dT/shYI75nsF0cb022lmjHvzyEQOwm
	 VL8M3TVqJN5gRaKJ/d5dTvDjZ3yymlGkIcSf2eG2/vdQToZ2uZijv/coPkgZeYXq4r
	 6M9TL1eDICBDw==
Message-ID: <sashiko-outbox-264122@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] mm/slub: copy only the requested size in kvrealloc()
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?SGFycnkgWW9vIChNZXRhKQ==?= <harry@kernel.org>, kernel-team@meta.com
Cc: "Sang-Heon Jeon" <ekffu200098@gmail.com>, "Vlastimil Babka" <vbabka@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Hao Li" <hao.li@linux.dev>, "Christoph
 Lameter" <cl@gentwo.org>, "David Rientjes" <rientjes@google.com>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Michal Hocko" <mhocko@suse.com>, "Danilo
 Krummrich" <dakr@kernel.org>, linux-mm@kvack.org
In-Reply-To: <20261211-krealloc-fix-v2-1-5529228a262c@kernel.org>
References: <20261211-krealloc-fix-v2-1-5529228a262c@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 17:28:14 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: 6cohi4cfp3fcymp57amk45jgha5e5hmo
X-Rspamd-Queue-Id: 3EA7D8000C
X-HE-Tag: 1797010096-311119
X-HE-Meta: U2FsdGVkX1/nk/uj8+yd3yMmGAFHsGw6l/IqSYtBKoCIhl//KvvVAArfnF4hUXKkSEANjw+MZ4zIYRpVFS0yQ5lt94bNAYKqb63+qDDqo12wKr2OyuK2CpZeiwl40WfC6W9UmxNRjO1Op2txKdKKyI0UNvO3sGph3WM2bxbulbgKmZGDMqWbETpZfdzMTQm92LH9iYNbCSiB/JyXFZ+129BZK84eQ9w2wLz3Ji4dy7FmiWMvvbh7PbXnv8U6JSCdTU8pxuTjcS4OOA6UivUh9R1zTFGaW5jvDNUpVytKuRmkh9zr5+QrZ4NOvSh1cD5NdhOnfB97LQAkopt95CE2nIa3YlhDILw/nT0yXRxHBWbdxDAs/mVbQUDxcT4BJTr/hfBni9BE2xKp6Kuym2EyqAjzcGiDP1Zfpvp9B9aU+VP0KqpY98xuFNBJ71+FL+oulFKcCEWzXPi5MelHt4B5Y/WZn7pnUfyFxueY4URC31TSPbr442mnbLX1AoyYojbBgvmDdNOEOeq9nZKUfpD4OAtgdi1VIRzJAcw7wdipXW8SlozJ1fnDmxxpU7ZTfJ6T7nkuYhARZcmRe2ltZu64TkKD34x+AMBYEpkL2p/4ydM9MtB2tDu7tx2dSAylMUYN7xo8JPyFiYrRqC77XGsnl4acSZvZ1U+9a3beMXONfcRNst7J9egi1q2lTBptC8iFrP8+YP60NxbnMQBzK0Yc+1+sckdMDMRXGddeiQ/m73NyyQhbSYJX7CHHdmSbTbsBPZJcG8U/odAyGpQf1eDp/2WZtsce70o/0ZEMkbksL7OyQDO2AZ/kHC556ILrqqUdPG1OX9BshNlE3EWH+oRB7xLgLWobHcUUBAmDL4DwMWWtBiV4+jIfOTacYast4eRPDARwlpHLd55/vJA4hM1bJHeB6OOhluzxKxpD7lcSBXXP5x/cn1jIHJ4mXUAdBwk5iYabrtTsJ19//PjV+cc
 VboLIN9x
 tBeIrg8QVTdiJaKneU6X/hFDeoNfOCXS2con1kJqbgCt89GErXEjmN/9QCMiryxo7MQgxLyMch8QkDeSDe4bmojC2rk1fB7jNGtbKSZ/Bb6o+HdUrrhiQQrV6UGPLiChE00WbChBffnsrl4kc9pXfn8foiaaMAjNkaeU5jP9/TRiVwSD3eZZMVxIaX73vvHxkrFLu1jFbBLvpMlusVvjqgJ/oljBGz9r9u+jsl9nYs7NzRvvwrxL3U2DoPfOjSbnPH/jybw86NXPV0/3HEEorrcR0bbbsbqIPNdHlGS8qInJQdUzzbYCOwnh0Ihf7Z3xGlwEaXXxcGgBZFEE9U7TPNPusBaupNKYJQDcuHzFBjmjZ9hBu1hHPSbV7Wx/HhK4JG/ilUfjUS/QX/zQUgse2NXO4liCtHkdPsEeelRnIAOi3B3ZZ1EYIJwQJOK0HnSpcXLgmXWZ2dWVPBKCegtgGyTHeIakeXIgQidUjlwtUXsCgyZwrm0WBNDQY4w6t7rUhaIt6+7jtu/XgZIJGdQDkNrRhgTJk1oQN3b+y+veknuBQJ5c65teWzcP6FVIP5CZ+gVGuS88eXTpptGVx5jglDavfa5+yQsrGgl+ezjDeLtpz3q7DCSx0DvGGHYUU0HFFT3g+flHokTazXr2Vfe168uFnKin/1xDTH2bb0Jysi4HKC8rTMC3MA1BZ+6zIjwKXoENARQ8KkJTGeoH9Ch6RukXgszz69JbYowknRTyPIWf2bRmLIDsCHTQQpZS3C6p9Ez04YYpawrNxwEQkIBhceQ6u2t647pNAzEfQq8HnyjwsVyK0pSVw8d7QEjUwGan8FAtRSm0vDqYvWzY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: kvrealloc_node_align_noprof() drops kasan_check_byte() on
  fallback path
--

commit 2a320e25555f1a5a94d9c8f6e4c6ad16b610d9a8
Author: Sang-Heon Jeon <ekffu200098@gmail.com>

mm/slub: copy only the requested size in kvrealloc()

This commit changes kvrealloc_node_align_noprof() to determine the old
allocation size with page_size() or get_orig_size() instead of ksize()
when falling back to __kvmalloc_node_noprof(), so only the originally
requested bytes are copied.

> diff --git a/mm/slub.c b/mm/slub.c
> index d4a5985e8356d..e27a3f00a2951 100644
> --- a/mm/slub.c
> +++ b/mm/slub.c
> @@ -7249,10 +7249,19 @@ void *kvrealloc_node_align_noprof(const void *p, =
DECL_TOKEN_PARAMS(size, token),
>  		if (!n)
>  			return NULL;
> =20
> -		if (p) {
> +		if (!ZERO_OR_NULL_PTR(p)) {
> +			struct page *page =3D virt_to_page(p);
> +			struct slab *slab =3D virt_to_slab(p);
> +			size_t old_size;
> +
> +			if (!slab)
> +				old_size =3D page_size(page);
> +			else
> +				old_size =3D get_orig_size(slab->slab_cache, (void *)p);
> +
>  			/* We already know that `p` is not a vmalloc address. */
>  			kasan_disable_current();
> -			memcpy(n, kasan_reset_tag(p), min(size, ksize(p)));
> +			memcpy(n, kasan_reset_tag(p), min(size, old_size));
>  			kasan_enable_current();
> =20
>  			kfree(p);

[Severity: Low]
Does replacing ksize(p) here drop the kasan_check_byte(p) guard on the
fallback path?

When CONFIG_KASAN is enabled and a freed or invalid pointer p is passed to
kvrealloc(), __do_krealloc() fails kasan_check_byte(p) and returns NULL.
kvrealloc_node_align_noprof() treats that NULL as an allocation failure
and falls through to __kvmalloc_node_noprof().

Previously, ksize(p) checked kasan_check_byte(p) before reading page or
slab metadata and returned 0, so memcpy() copied nothing.  Without it,
this path reads stale metadata and, under kasan_disable_current() and
kasan_reset_tag(p), copies freed or reallocated memory into n.

Checking kasan_check_byte(p) and returning NULL before falling back to
__kvmalloc_node_noprof() when !ZERO_OR_NULL_PTR(p) and size is non-zero
would keep KASAN use-after-free containment aligned with krealloc().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-krealloc-f=
ix-v2-1-5529228a262c@kernel.org?part=3D1

