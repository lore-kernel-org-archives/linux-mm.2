Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D2BCC606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 23:12:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dQ87LcwJ
Received: by kanga.kvack.org (Postfix)
	id E683B6B00EF; Sun, 13 Dec 2026 18:12:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E403D6B05BB; Sun, 13 Dec 2026 18:12:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D84336B05BC; Sun, 13 Dec 2026 18:12:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B7EAE6B00EF
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 18:12:44 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 495661C3D5E
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 23:12:43 +0000 (UTC)
X-FDA: 85540511406.16.98928A5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id 917F1C000D
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 23:12:41 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dQ87LcwJ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797203561;
	b=JImAOvoosnqVyLUf0h7qR1X++R5+gP109W28/tcB0WLv1NS8eLiycvtXt0EKKDEY5W3lo4
	vKzxIOYHKpp488Jdom94kizGVwgonuu8HaSbl2C2/Syk0Lb+CPQQeQGLvF3odCBQ7t1JNE
	q1Z/IuZduQIvP0ZFO0KkW7oPczH73pY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797203561;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=70HGDkc5E8CKqU0np9wU3hLvi+q39nmNBGDdXA35YyQ=;
	b=EFEhsEDRdsl5WckT9gaBUPDZy3ebeEGF6UdvqlxSuQN0JFLzR6Sjo7Kq0yACHcwy0Dwlyi
	pTaigu8aTHv/5Gx3h0tmh2VT/EovyDdQYJZzNUfAoAwxCf+CsOOVXtTYFO5fkYeWsmxK2U
	HaGrThgJ1He03VT85NqCI2Ro0ezQGy0=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dQ87LcwJ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BE99D4384C;
	Sun, 13 Dec 2026 23:12:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C6641F00936;
	Sun, 13 Dec 2026 23:12:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797203560;
	bh=70HGDkc5E8CKqU0np9wU3hLvi+q39nmNBGDdXA35YyQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dQ87LcwJu3kuzg7TZjtPCunGTuLh7TDU0eHToBhpmQH8CTC5I2mW/1qT2JU+RnvRf
	 uP67vF0mk7w2hIuh7HHAW21nYLLKDL/5OkTs9mHxDkK448jgqJ9GEXs7Nvpx+jyjsd
	 YMIjuvAQDJY4cxKBFjKjjhZPvvgGU1NRQwfnpHIWWOn0GPSieoq1LneJNrdLelpY6k
	 WP0K+gAg1S4Y6Xjm1aOd7GlgFxi6Scu1tA13D8MnyS4bZ7sRnb3Ij7f4sDWoVQeNo8
	 iY2c8/ehE6hl6LgZc9kfpTF0bFOke3hXyQ6pegKftjc4FK1PN92pzbGFjaVlIdKKgC
	 MBTsC0dooOWHg==
Message-ID: <sashiko-outbox-267415@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/4] mm/vmalloc: use shared shadow for sparse areas
Reply-To: sashiko-reviews@lists.linux.dev
To: "Enzo Venturi" <rx@enzoventuri.com>, "Andrey Ryabinin" <ryabinin.a.a@gmail.com>, "Alexander
 Potapenko" <glider@google.com>, "Andrey Konovalov" <andreyknvl@gmail.com>, "Dmitry
 Vyukov" <dvyukov@google.com>, "Vincenzo Frascino" <vincenzo.frascino@arm.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Jonathan Corbet" <corbet@lwn.net>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Uladzislau Rezki" <urezki@gmail.com>, "Alexei
 Starovoitov" <ast@kernel.org>, "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii
 Nakryiko" <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Song
 Liu" <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Jiri
 Olsa" <jolsa@kernel.org>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "Shuah Khan" <shuah@kernel.org>
Cc: kasan-dev@googlegroups.com, linux-mm@kvack.org, bpf@vger.kernel.org
In-Reply-To: <20261213-kasan-sparse-shadow-v1-2-9d0de5194925@enzoventuri.com>
References: <20261213-kasan-sparse-shadow-v1-0-9d0de5194925@enzoventuri.com>
 <20261213-kasan-sparse-shadow-v1-2-9d0de5194925@enzoventuri.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 23:12:39 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: ejhd1gn515uawajranjkgk6mowfjqd9k
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 917F1C000D
X-HE-Tag: 1797203561-753442
X-HE-Meta: U2FsdGVkX1+cCgEZAy8ybEV1tBa0RT08wvR6bejX4JW0R3tiORZBe2Nkip9TpmRFme10IohPYeeZCddsFbEYr1k7SpC1vLOfiPszWnKOt+xH7kf6bz8ybpJFPObsmJRHbENEW7P6ZEVNq1nmPSjPcnIjTBkMDwji164iYRju1mM7TApbZRSiGUZZU2JX6fPmTGR7yWTzKx2px4ljqyKsNx+8fc7v2IoBxkboBIT3ca+Hv9s2LBRF1rrsgm6EXOPnsIi+TGJsHG5vQ09spKWYHgrQDzQpdtY9DnWOxpq3NIZsL7TtW9HtfFN3s4iQhFGYOz5l262bA+DlpzsxmxFg3kEUTlpSTaWSP9LihN6dcBRPUI+u6HeVjjtLgklhpNh5pUkFpDjbEv6TJjiNjVtXACjm+3wV1jzbsk+cWJy8vjETTOfwyBJElZxnXhlmTvFBbnPWEujClM6HpV2vKf6KV+z5rxPn1CJwgY3ffLkV3ubfkFukTCkNZkaMIRXzpV4OwWV+6Z8xaS7s/6LXOmYa/Zk5xSmgj6EvKG05i7LHeWTalacutPRxi+GqOCzuBlD/EheLDP5S4npFOPIooJM6P+l7+BRG9+g09jv+X1RaKIHZwruXzijg+Fi8WS01e8dcluAyxTS8DubHHHbnZ1RFrp3QRydsXCmugjX3LCw4ITzz3hzSQXbKraJfkDw1MQImwzhD3LcLfTy7sXAGUe3c33qGM0m33TmiP82RF1jStQx3GbwgfJwh0aTTltdhY3YNwPlzmZW9+YIYrfnC0tK1c9JRc3ty/9nqRRk51IWtz5AgK/NjcPz/DDYDNj9G7pfEw65IO31SJ2zpQHac1akHCO74abzILoGzWf/RdlwG8/NycxCXmkcLKBGKspVBZye2u5+bog4UAOofKhD13KjAvJrjXtaP1hTYnUcV8cb5MeUT4shs6C/P1XHSUW0iQQtmX9nfi7aDPFuxtCqNJXa
 J8LDfKbl
 K3WSR5aXSZZssirG3P1Oi1+7gfMwM5dvk1XDfSdc1Mg/Is2hpP11AGNK4U7TGH/Fh0UKw26+9wfWUGVXqWauTPui5svQXQY3JZ5ow0wvezD+BxMeqhbB5L6s8yCoiwD8hJnZtSCus8Sc+6IJCprDRjdzcz3Qtnf+Nyww82uNq9010BSpzPA+Sjf2A5JXl35lxuPD/dJbvFY1Ij2nsAFESM/wlJvto5EhcG92C5YRXwctjElV1L7J4pvk9uU8j3aGIzs5pAHSySJIdyjQnuQMDpSWUOQuI5Pu9D6aAGswuEWvg9TNMxAVvBgFeovzS50Jy1P4ZLllCVWaIY39GKkx8zVz3zSiS4aIc5Jeib1yoNUXpRrJkJOzYlJhc9l148Ogka5mkTmdEe+iRBjwYCFRoWtHgFl0Gi1p0tTiMwK6j4xQmMHgzNbRAUfKTClwMZ3zHEKW8oqdBNO4seeQVIkQi6hiw+rCNOXVJnWpbOOnsjBIQyv+LhTkRRM3CACRt4hkDM0u7+b2faBx5Z68IPFIfi9yymh+vgYn5osHQnhgBFbuQVfXqj/VKf7HdrPeK5EiFm1ytGb2rnVgF3UYpH7gyRUC9efbEbiCJyn1KAAs4W/BstaQhbdY6Eh+kXDXkouxgvEoXMv7HroiDDwO0MY53kXsNQdBVD55heFylutMRjJBUGIwnrVpq7YL9U2n0Nvx6optGWpA0aajZqZpvqibzuVb9GmvS77Wp+jtbpiXSYPEUg+FOP1Aa9p2cc8Qz4qHXOWtFKlSiKsX2X98MUjE345k5hTGLkxf55vkhSJQz49rCKnMCBE1PGBfxQ7+NRM5ARZwFoO18UsTqXflWDVS5oRG168lphLxGXsEQzoxsGFX5G1468+AAW/weAVjdyQxjeBp6
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm/kasan: over-broad full-TLB flush in
  kasan_reap_stale_vmalloc_shadow()
--

commit 2191febfeb8be73041a033186d7dbd9f560087d3
Author: Enzo Venturi <rx@enzoventuri.com>

mm/vmalloc: use shared shadow for sparse areas

This commit wires eligible VM_SPARSE reservations into the shared KASAN
shadow path across allocation, unpoisoning, poisoning, and lazy purge,
tracking the shared state and backing page in struct vmap_area.

> diff --git a/mm/vmalloc.c b/mm/vmalloc.c
> index a4c22c569b1de..aef9cc9923144 100644
> --- a/mm/vmalloc.c
> +++ b/mm/vmalloc.c

[ ... ]

> @@ -2148,7 +2167,20 @@ static struct vmap_area *alloc_vmap_area(unsigned =
long size,
>  	BUG_ON(va->va_start < vstart);
>  	BUG_ON(va->va_end > vend);
> =20
> -	ret =3D kasan_populate_vmalloc(addr, size, gfp_mask);
> +	if (vm_eligible_kasan_shared(vm)) {
> +		bool shared =3D false;
> +
> +		ret =3D kasan_populate_vmalloc_shared(addr, size,
> +						    vm->requested_size,
> +						    gfp_mask, &shared);

[Severity: Low]
Can kasan_populate_vmalloc_shared() trigger a full-TLB shootdown across
all CPUs even when only a single stale shadow page is reaped?

When a 4 GiB BPF arena allocated via arena_map_alloc() overlaps even one
leftover boundary shadow page from a previously purged vmalloc area,
kasan_reap_stale_vmalloc_shadow() flushes the entire ~512 MiB interior
shadow range:

mm/kasan/shadow.c:kasan_reap_stale_vmalloc_shadow() {
    ...
	if (!reap.cleared)
		return;

	flush_tlb_kernel_range(shadow_start, shadow_end);
    ...
}

On x86-64, flushing 512 MiB exceeds tlb_single_page_flush_ceiling and
escalates in init_flush_tlb_info() to TLB_FLUSH_ALL, causing a
synchronous full-TLB wipe on all online CPUs during allocation.  Tracking
the cleared address bounds in struct vmalloc_reap_data would allow
flushing only the reaped shadow range.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-kasan-spar=
se-shadow-v1-0-9d0de5194925@enzoventuri.com?part=3D2

