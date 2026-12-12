Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2B6F0606A31D
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 19:39:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bJeRSqTB
Received: by kanga.kvack.org (Postfix)
	id 001DA6B00EF; Sat, 12 Dec 2026 14:39:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EF55B6B05B1; Sat, 12 Dec 2026 14:39:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DE3F26B05B2; Sat, 12 Dec 2026 14:39:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 64ABF6B00EF
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 14:39:09 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id D14EFC0565
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 19:39:03 +0000 (UTC)
X-FDA: 85536344166.19.0F48F83
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf16.hostedemail.com (Postfix) with ESMTP id 35E90180003
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 19:39:02 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bJeRSqTB;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797104342;
	b=ivG4HOMt8zq754htMzns0ISZu2K9PX9hBFYl+bPP2c9lqpe8DVaJmcSbo92sW8ClY3gOgI
	nJiAcRlkPN2oi7Krns3IjnULaxQegL20Otn2VFw+mYHYJNqnUTyWZOtfIzsVR7z9ITyQOf
	NFL5BbJR6a/PYz0ZCg0UP0aQxXXQAME=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797104342;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mf4Q2dRr1Ct74Fzw1BMx9ZmZYXq1348iWi+obPqcHwk=;
	b=o775OM6bCQ0X/l5XhUYqAebRiJNcJZ3pE0OTsm6CMSl0g/HbhuCbtI/d1MUb4Ism20M0vW
	NiOrqeuIOpBEO1uAOr34g1pUzTNVArrRaCZCK/BAZjiWecli3GOJC7kFxl6NM+9xUGH6Ii
	CIA0pvGmsq/rOSr8KQpGlZoB8sqrNco=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bJeRSqTB;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9C83160093;
	Sat, 12 Dec 2026 19:39:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 548F61F00936;
	Sat, 12 Dec 2026 19:39:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797104341;
	bh=mf4Q2dRr1Ct74Fzw1BMx9ZmZYXq1348iWi+obPqcHwk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bJeRSqTB+TupXRwCUN8MDmg1jLbVKlZzUoCcIau8lqGaQ5+D8aC23ObLs69ye7WR8
	 49yhgd2ZWVnYG43HedLorYpD7d0qigH5vrQoV0qrAp5YhRicfMYBLONctPKaAc8eyN
	 zcg4cCS0XwmUc1mGb7nFhkwMbwFVzd35f/hEAGbFLxjSbqozMuZG3S/5+jm9l+/f+K
	 OZlE3EL0mr13NVYyIiaypFA9tt58Z4mH+ZB2sbB8Gcv2+K12fIyfpHSXrfJqoY0pIo
	 lHoANWD3m+IEQ05eed5f3SDnz+7LovpjTQFT2ffcqRdho9YTP20pgkjkuWuT7Rtbyw
	 55GK5bAnzeP5A==
Message-ID: <sashiko-outbox-265965@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] mm: Skip zeroing user folios under init_on_free=1
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?UGllcnJlLUNsw6ltZW50IFRvc2k=?= <ptosi@google.com>, "David
 Hildenbrand" <david@kernel.org>, "Zi Yan" <ziy@nvidia.com>
Cc: "Ryan Roberts" <ryan.roberts@arm.com>, "Dev Jain" <dev.jain@arm.com>, "Catalin
 Marinas" <catalin.marinas@arm.com>, "Alexander Potapenko" <glider@google.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Barry
 Song" <baohua@kernel.org>, "Geert Uytterhoeven" <geert+renesas@glider.be>, "Hugh
 Dickins" <hughd@google.com>, "Kees Cook" <kees@kernel.org>, "Kiryl
 Shutsemau" <kas@kernel.org>, "Lance Yang" <lance.yang@linux.dev>, "Liam R.
 Howlett" <liam@infradead.org>, "Lorenzo Stoakes" <ljs@kernel.org>, "Matthew
 Wilcox" <willy@infradead.org>, "Michael S. Tsirkin" <mst@redhat.com>, "Michal
 Hocko" <mhocko@suse.com>, "Mike Rapoport" <rppt@kernel.org>, Samridh <samridh@modal.com>, "Usama
 Arif" <usama.arif@linux.dev>, "Vlastimil Babka" <vbabka@kernel.org>, linux-mm@kvack.org
In-Reply-To: <20261211-mm-dedupe-init-on-free-v1-2-5cbb12ae5325@google.com>
References: <20261211-mm-dedupe-init-on-free-v1-0-5cbb12ae5325@google.com>
 <20261211-mm-dedupe-init-on-free-v1-2-5cbb12ae5325@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 19:38:59 +0000
X-Rspamd-Queue-Id: 35E90180003
X-Stat-Signature: ue1ogwn31aufonn78adoshe9ey7bz54w
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797104342-733300
X-HE-Meta: U2FsdGVkX1/QijN6Q2et46KLl+w6fvweJs9qmBiql9dBRKOskarcDNFbyhHC66YqdNHkKX/kUWnIZfXchmHKP/kbCOJiMwLlcyAffLIkxvrqYCX9xZDMQGs7ZZ7HTdNX5lo+lZUs8lKtmoDDa+U1TvvlVv+WlleAnTiwT2CF+gWH+h4fAghhCenpUeOgKCaj4X65FrhBWwx4tEyI8lUKPnwZ805lc0N2eKA01PzL/kEwK5Ty7osWSbwy9pgWZmUpoL8E93KnCjf4gzFX1cPGbQQxhIGem0Hs02u0H8YxBo5lrzeRwhKjaaqEPiP79NHPE6MD8yMAyfbCQIAr8MApIvAVwTCkDEWfMVIz7lQdVN+OiN5qc1lGHOrC1T6zq3a7qwaPk3TP4HFZHQ2BwU3VGl0q646oiTKTG9B3xDzCDCO2qO+/XRgAPo1EwzVq7/rgfDheHOgg2EJNbgGuXRm0bHsIG6Q1QbPv60G5i1jq9H8bwK1kJRfDaEmUeqt5TdNByOnNzqdngASj6/BQab6EilvfTiraJHY+RUQtiwM9zeHCKgEw74dG/k1vD3mzoXsm1+UIM6SLjfHmFupJNNqDXpqoK2bBeFqHnZ0xC5IeFNUfoinA8z0tWNb3/DX72e9wuYxPMmxcIhe3wVz3J0QQ7M7CABvEsvMwaFvFUNlWc2tT6CgyPFnID7J5pGTdN9VdA37v74OBkxE92WSSEWPXVxQVhU8nX//sNUTL/dIT/EBUYLaBptbG6uNcVLaMSlgW4MuON+7cNwTKmomNXO7klGZ94Ar7sH3DFRWK0FYXKxEZUwjBw6/pixq1pwTrgCSO84QctpL2ub3g9jdJ7L/Zji9HX96QShESXiVdEkAYH6ThI+wyFckUcwMxVeNiVT32KEDcb1SUwfWiz6FOGWKe4iK36wSLLh1tY4vNC0fFeOzfrHVkVdnX5aWanwsht/kac95nsdw0vdkkmsJzb/s
 MMokbcE+
 fS5WV41puYv1E5kssZ+OyaCAadmESw7NajExx2OoZ42WVz/JvWsASeUj7JyrgSao3c5LO18of3XrKG57NkuVj59bsnA+i3gkpRykP9sfLNQi2zOXu6PSg8tteUi0tnH79bULjKQpXaXu8WCb6cXCVH4N/3FgVLxzRd7E2ejUt+SI99aVOB7MNGDK5yT5A2Utd/rMbjZLHnTqIVhsFB4roiSQEjqdq0Tm3n9tRdOkBkn0v/9bztCkFb07G0GJGaBwn1DDRCpBP2BuOYmZnDN1KLT1iHNJ0PFK2+XWqYdyXJQks2WJyNDNZzlMzcEeQJYbupZRw/rzyR/iLLNHgUqIgsnPdULlHxCd6DVMO6LTqds3nc/68rdwtKJwTnu1UyBTqmpeA+e41TqTYGtmERyydXegqbLLyyZK5rv0wnyWhRiQkQBdlhoLh6mmDc6itgtheSf5ixHwDuueyW0oxL7r8rSCbQA2CcS86/H+AHZL8trxfoFo3HWQozy4RlX72hc3E1JVgtaJ/y8zvOsEJDuqNeR3fOEbOIp+OnHjdtGdpdjSiASpmTq01f/pmAzqq6JS/R098U5fE21JOSjDfKYHn+mIHai6yh/2i3oG5Oi3rFyroxicclmyOhg1QyvsXFZHFz4YUKxwNTW5eNYcZfkbPd72eG+0pJDTeYKARM43ad/iXBjETy7wHWdM7Cno2/vGRYgBTlg1M0rkIRgw49H1rUlsIufE3xAhUWEYQ66DczsUpRB4riwuAGhgNcySiD8vUZ5SX1h+Z7dj3FZQqELflhiqs4uD1zYuduyKZrtWd44D8a08set8S8l9uxXlTNpawsDUcXeEQtKXirHf+Rfv/VWjcaKEBYP+nNuVDL26KmcgIQUs8aMtGZ6ApDh7DwsTs96lMrhtGW+38njJFvJqVlWghHy1iFvgW60G+TGD09ozquQ0ixkTzOfiPbQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] mm: shmem_get_folio_gfp() skips flush_dcache_folio() under
  init_on_free=3D1
--

commit 762e198d4961ff1f919d787bc11ce896fa8c3f78
Author: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>

mm: Skip zeroing user folios under init_on_free=3D1

This commit extends user_alloc_needs_zeroing() to also return false when
want_init_on_free() is true on architectures without aliasing caches, so
callers avoid re-zeroing user folios that were already zeroed on free.

> diff --git a/include/linux/mm.h b/include/linux/mm.h
> index f098b81f1d558..5ed148df78c53 100644
> --- a/include/linux/mm.h
> +++ b/include/linux/mm.h
> @@ -5677,7 +5677,7 @@ static inline bool user_alloc_needs_zeroing(void)
>  	if (cpu_dcache_is_aliasing() || cpu_icache_is_aliasing())
>  		return true;
> =20
> -	return !want_init_on_alloc(0);
> +	return !want_init_on_alloc(0) && !want_init_on_free();
>  }

[Severity: High]
Does returning false here under init_on_free=3D1 cause shmem_get_folio_gfp()
to skip flush_dcache_folio() for newly allocated folios?

mm/shmem.c:shmem_get_folio_gfp() {
	...
		if (!alloced || user_alloc_needs_zeroing()) {
			for (i =3D 0; i < n; i++)
				clear_highpage(folio_page(folio, i));
			flush_dcache_folio(folio);
		}
	...
}

Under init_on_free=3D1, __free_pages_prepare() zeroes freed pages through t=
he
kernel data cache and clears PG_arch_1 without flushing the dcache.  On
non-aliasing architectures, skipping flush_dcache_folio() leaves those
zeroing stores unflushed in the data cache.

On non-aliasing MIPS CPUs with non-coherent icaches (!cpu_has_dc_aliases &&
!cpu_has_ic_fills_f_dc), flush_dcache_folio() sets PG_dcache_dirty
(PG_arch_1), so skipping it causes __update_cache() to omit
flush_data_cache_page() even on executable mappings.

Write-back MicroBlaze systems hit the same issue because
flush_dcache_folio() is their only writeback path and
update_mmu_cache_range() is a no-op.

When an unprivileged user maps a memfd_create() file with
PROT_READ | PROT_EXEC and faults it in, the icache can fetch stale pre-free
memory instead of zeros, breaking icache/dcache coherency and isolation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-mm-dedupe-=
init-on-free-v1-0-5cbb12ae5325@google.com?part=3D2

