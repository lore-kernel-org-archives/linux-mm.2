Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AC354606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 11:01:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=It9ZAKIc
Received: by kanga.kvack.org (Postfix)
	id A188A6B05B2; Sun, 13 Dec 2026 06:01:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9A1906B05B3; Sun, 13 Dec 2026 06:01:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 868C86B05B4; Sun, 13 Dec 2026 06:01:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 03C036B05B2
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 06:01:53 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 7EF2B1A0CFC
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 11:01:53 +0000 (UTC)
X-FDA: 85538669706.28.0A91B8E
Received: from mta0.migadu.com (out-48.mta0.migadu.com [91.218.175.48])
	by imf15.hostedemail.com (Postfix) with ESMTP id F3108A0019
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 11:01:49 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=It9ZAKIc;
	spf=pass (imf15.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.48 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797159710;
	b=5PxVLeqPA69PlvNgSvZVvczPUteHtbZEFzgOECb50PMOYGUFeseFpAh1Xp50No/vWz0DPg
	iJEnPu01VlRxBvspFaoIjIWO0oX1IuexvBXEazR6bQ8yYA8wMACGGSWmzg/f1IEOCyTENM
	5Ijban94IQNWOWuPwoGYsx0U+w5+Twg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797159710;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KPudmkiCYEVswdiQsrzXv59S5GinkfGRlXT44MXSbUs=;
	b=cIePHO+9giQFcPjrNY4NWaOa9XoiN4sIURu5jtaV0tUi7Twd0VeXJgnn7RoDKDWN/HqeUf
	BF8Ea1U6kup3sJMgWO/mp0cYGq6TxrDceydd4BfwJMgci9qqnQWr/6FWlwLljhX4THbv9s
	Sxv0J/JdnCLXVehmTiMcEH+qdXbaHgQ=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=It9ZAKIc;
	spf=pass (imf15.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.48 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=lZK4MUv95FLQ5qpIdamA4Y1IoTqdVBlhfPdmarC6P04=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797159708; v=1; x=1797764508;
 b=It9ZAKIcQpw6BmzSdrM6gHLdH+3imooijjBzrlCT3Ko7h0PnNaA7RIeVeJgYUqcHzBPMhIhv
 NWLEifar7kWpLYDllHnJtWaHPZxgtFqex+uM4hteen8tsKPNP2ZfS1lskH52b52fqfEkX5p3NZs
 NwxXsGExYSF8EdnQTgiH4HoM=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 0de7f98d22ebcf8c;
	Sun, 13 Dec 2026 11:01:48 +0000
X-Mizu-Trace-ID: 0de7f98d22ebcf8c
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2 0/7] mm: Generalize HVO vmemmap population
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <pkv5twp6.ritesh.list@gmail.com>
Date: Sun, 13 Dec 2026 19:01:28 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 Muchun Song <songmuchun@bytedance.com>,
 Mike Rapoport <rppt@kernel.org>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 David Hildenbrand <david@kernel.org>,
 Michael Ellerman <mpe@ellerman.id.au>,
 "Aneesh Kumar K . V" <aneesh.kumar@linux.ibm.com>,
 Pavithra Prakash <pavrampu@linux.ibm.com>,
 Lance Yang <lance.yang@linux.dev>,
 Qi Zheng <qi.zheng@linux.dev>,
 linux-mm@kvack.org,
 linuxppc-dev@lists.ozlabs.org,
 Chris Down <chris@chrisdown.name>,
 Alison Schofield <alison.schofield@intel.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <7F416D95-2BA9-4150-85DF-21FA3DD5C256@linux.dev>
References: <20261205032627.4745-1-songmuchun@bytedance.com>
 <20261209215512.dab363645ef8b957c52b845f@linux-foundation.org>
 <5wx1v9aj.ritesh.list@gmail.com>
 <1E705344-0E1D-41C5-8A95-6D7A658C1959@linux.dev>
 <qzfluc4f.ritesh.list@gmail.com> <pkv5twp6.ritesh.list@gmail.com>
To: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspam-User:
X-Rspamd-Queue-Id: F3108A0019
X-Rspamd-Server: rspam03
X-Stat-Signature: bpswhqokgqugqtoeyjgtjw3wzqr4tynh
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797159709-995042
X-HE-Meta: U2FsdGVkX18C7mctLzZHWCMJpwrIF4jfuckeJMc7XCTBdcQJyK5Cu5C51qipZH5r67dh+f5cfQusuaGEwQbRgQEB/xCX6tx4QpBjZDHye2GHE3nZeAO+Fdo09Nw79So1ZXpJGVqkTA4XCAtW/d0YjVxHndp9wu2iaI9UUCMXu1MQek7hX33Py/aXzMOIOMwikCOQ1GFUHng3R1mF0rvGJLiH7qzCfq89P1iqbJWxi+UxmW9a3/3/LRJpDb5eSqV6v2ask4n9LcVhJ9ngeIM3Hqow1M8LP+986iRNAd4qj3KZLD4zZ7NgtYxdxwJUy7CX33dJKyHU+2BpkgqoOHmL8BWcoaxktottQ9kKrhH89sCDi03FvDHXWnBOGJ4c9hE8h/B02sa2TRKOzEnSIrXZxWeJeB+6Hh5CPEgtmi50LQb5oVqCiMbUJKEUyGzLCwFHMqe8zhj0vSZKs7s731VGBhcvNSgAodlwwhFwD5ofB7Pe0JI+22WwI7whHeyX0oCuarwJfKif0NQlGbuyCGYJOGFu5CkIWucoK29VtUtBda/3QRoMfKcOBQ/5gWpYLvu9RL/tbRDzFWjd6a0scqbcKpWvy36TiYy1suVWZC3hMJAQ8XZ3mpwSuPAKetERIPhin1MCu2+puQhsOAWpkhvPuiWiFkq8MwvAlAoTeBsZZOg7P0GWl36sRFndWrr04gJCyfWV2cMZoPHOgp1Q7K5ctkymDS/2/0WDpDWm1E5GwzlGnZvG4bgmDjOkkNQaJ1gIxj9KF2yg8K+t5A/8VC7F6js0GgiIAx4wsN9RopIGTzwz6zESRxjoW0nzn4b/fyChV2Nr4zO6d3l/OT8qpLx/qlhH9cJe7NKWdUMMs+jV133Ds//xvOUd0QLWwloSL31NyXmfHFU2WaTBtoiyzy5Pd+v5mkfGdhlYADkfpMc2kcYq5KBEFydp7Kk2hc/vlv3MW6CuiCjr18ZUcnNPk8b
 eCtKgtSH
 AhAnDcJv6qzrh21kjeD/RoZrpJBhhjkrf95aC/s1OZDHid9RqLcI9WCC5C83NQ5NSbH5U58ZCjp443b1IEhw5ZGrcLWdpxDXNFtCBbBYEZHFTOmeD3ZIK2aHWHow89254X502QMv4HWqxrwy57ZLZgF1Cb94AAnlH/WDZ6FX64yf2rhxwLMEkp5/yM2O58hIaih5quZQO9yskOfHQ8mQ5ZxAE76zBPmoGGwTSR7wITlNeXPjR/dkz5vu3FJmwRLfPjfAJKFSxlipeIIR4cFJPq+vlKzmlG4Pa+8PVVmbuORhX+9XemIiIJVW53j6yeFMJ3MT01x5EqfbhVT6VrvmsXBdN0kQM1HeY5mLE/BzJLhoTXvA9hXNcMLUkmx6p1of9inMzsjgIJ7T9XXoXtmt/FVXgV9htElQSONnHvoU1XtE6NOhj5OXJNV2xId+E/0ikky3d+7GPN4UBZpa2fMtTjTeSwYY8QifC+GzDelWdSsUoQmkfaughKBrFHEiZRKOaC7XP0jHC/GrdC3lbgM90qUjfAu88X9hO2rqsTwDlpsj5a1xCM+JhVtLQ13gr5+den9n/fTKkTX6ZbMkECOmmuM8VTL/JCZ7A6U6IWKiuGnKrkx0h3cRfuEbWHQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 13, 2026, at 16:24, Ritesh Harjani (IBM) =
<ritesh.list@gmail.com> wrote:
>=20
> Ritesh Harjani (IBM) <ritesh.list@gmail.com> writes:
>=20
>>=20
>> BTW, the only remaining part as I see of this series on powerpc is, =
to
>> find an appropriate backport fix for patch-6 for <=3D7.3 kernels.
>>=20
>> I am working on that backportable fix as we discussed.
>=20
> Hi Muchun,

Hi,

>=20
> If this looks to you - I will share an official patch for the same for
> only stable kernels to pick this up. Could you please take a look?
>=20

Go ahead.

>=20
>=20
> [PATCH 7.3] powerpc/64s/radix: don't optimise vmemmap that is already =
mapped by a PMD leaf
>=20
> This is a stable-only fix. The same problem is fixed in upstream by
>=20
>  commit e8845fa4230f ("powerpc/mm: fix uninitialized ZONE_DEVICE =
struct pages with PMDs")
>=20
> which cannot be backported because it clears the per-section compound
> order and that only exists since the section based vmemmap =
optimisation
> rework in 7.4. This patch gets the same result without that state.
>=20
> On radix one vmemmap PMD leaf holds the struct pages for 2G of memory
> with 64K base pagesize i.e.
>=20
> vmemmap entry  vmemmap size  struct pages  memory described  sections
> -------------  ------------  ------------  ----------------  --------
> 1 PTE          64 KiB        1024          64 MiB            4
> 1 PMD leaf     2 MiB         32768         2 GiB             128
>=20
> This means say for a RAM of size 0-3G, a pmd leaf would cover memory
> range for 2G-4G, even though there is nothing yet in the region from
> 3G-4G. So, when when a 1G aligned device DAX namespace is added in =
such

s/when when/when/g

> a range, the populate step and the later struct page initialisation =
step
> both assume its vmemmap is optimised, because that decision only looks
> at the altmap and the compound page size. Populate finds the leaf, =
skips
> it and reports success, so the head/tail layout is never built. The
> initialisation step then sets up only the first few struct pages of =
each
> compound page and leaves the rest of the tail struct pages untouched.
>=20
> With CONFIG_DEBUG_VM those struct pages still hold the poison pattern
> and the namespace probe crashes in the pageblock initialisation. For
> e.g. this is reproducible even on v7.3 kernels with -m 3G:
>=20
> [   14.180930][    T1] radix-mmu: Mapped =
0x00000000c0000000-0x00000001c0000000 with 2.00 MiB pages
> [   14.203965][    T1] BUG: Kernel NULL pointer dereference on read at =
0x00001580
> [   14.204530][    T1] Faulting instruction address: =
0xc00000000069266c
> cpu 0x3: Vector: 300 (Data Access) at [c0000000077b6ae0]
>    pc: c00000000069266c: =
__set_pfnblock_flags_mask.constprop.0+0x34/0x180
>    lr: c00000000060f44c: =
pageblock_migratetype_init_range.constprop.0+0xc8/0x128
>    sp: c0000000077b6d80
>   msr: 8000000002009033
>   dar: 1580
> dsisr: 80000
>  current =3D 0xc00000000777cc00
>  paca    =3D 0xc0000000bfffcb00   irqmask: 0x03   irq_happened: 0x09
>    pid   =3D 1, comm =3D swapper/0
> Linux version 7.3.0 (powerpc64le-linux-gnu-gcc (Debian 12.2.0-14) =
12.2.0, GNU ld (GNU Binutils for Debian) 2.40) #144 SMP PREEMPT Sun Dec =
13 11:41:12 IST 2026
> enter ? for help
> pageblock_migratetype_init_range.constprop.0+0xc8/0x128
> pageblock_migratetype_init_range.constprop.0+0xec/0x128 (unreliable)
> memmap_init_zone_device+0x220/0x31c
> memremap_pages+0x434/0x9f4
> devm_memremap_pages+0x3c/0xa4
> dev_dax_probe+0x264/0x3d0
> dax_bus_probe+0xcc/0x13c
> <...>
>=20
> Upstream fixes this by clearing a per-section compound order when a =
leaf
> is reused and the initialization step read this later. Older kernels
> have no such per-section state, so the upstream fix cannot be =
backported
> as is.
>=20
> Since both steps (populate and page initialization) already ask the =
same
> "can this be optimised?" question by calling vmemmap_can_optimize(), =
so

s/so//g

> make that helper take the pfn range and let powerpc answer it from the
> page table i.e. if a PMD leaf already maps the vmemmap of the compound
> pages in the range, do not optimise.
> With that, both steps get the same answer for the same range. Under
> a leaf, populate takes the ordinary path and reuses the leaf as for =
any
> other section and for page initialisation, seeing the range as not
> optimised, it also initialises every struct page of the compound page.
>=20
> Fixes: f2b79c0d7968 ("powerpc/book3s64/radix: add support for vmemmap =
optimization for radix")
> Cc: stable@vger.kernel.org # 6.6+
> Reported-by: Pavithra <pavrampu@linux.ibm.com>
> Closes: =
https://lore.kernel.org/r/97f85592bb78a273be8519e6897e7f9b9bd31469.1793070=
429.git.ritesh.list@gmail.com
> Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>

This is the exact solution I was expecting. LGTM.

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

>=20
> diff --git a/arch/powerpc/include/asm/book3s/64/radix.h =
b/arch/powerpc/include/asm/book3s/64/radix.h
> index da954e779744..669e88bc4f67 100644
> --- a/arch/powerpc/include/asm/book3s/64/radix.h
> +++ b/arch/powerpc/include/asm/book3s/64/radix.h
> @@ -354,7 +354,8 @@ int radix__remove_section_mapping(unsigned long =
start, unsigned long end);
>=20
> #ifdef CONFIG_ARCH_WANT_OPTIMIZE_DAX_VMEMMAP
> #define vmemmap_can_optimize vmemmap_can_optimize
> -bool vmemmap_can_optimize(struct vmem_altmap *altmap, struct =
dev_pagemap *pgmap);
> +bool vmemmap_can_optimize(struct vmem_altmap *altmap, struct =
dev_pagemap *pgmap,
> +  unsigned long pfn, unsigned long nr_pages);
> #endif
>=20
> #define vmemmap_populate_compound_pages =
vmemmap_populate_compound_pages
> diff --git a/arch/powerpc/mm/book3s64/radix_pgtable.c =
b/arch/powerpc/mm/book3s64/radix_pgtable.c
> index bea62546a8c7..84d99825cd2d 100644
> --- a/arch/powerpc/mm/book3s64/radix_pgtable.c
> +++ b/arch/powerpc/mm/book3s64/radix_pgtable.c
> @@ -978,13 +978,51 @@ int __meminit =
radix__vmemmap_create_mapping(unsigned long start,
> }
>=20
> #ifdef CONFIG_ARCH_WANT_OPTIMIZE_DAX_VMEMMAP
> -bool vmemmap_can_optimize(struct vmem_altmap *altmap, struct =
dev_pagemap *pgmap)
> +/*
> + * Without an altmap, radix__vmemmap_populate() backs the vmemmap =
with PMD
> + * leaves. A leaf holds the struct pages of many sections and stays =
until the
> + * last of them is removed. Return true if one maps any part of =
[start, end).
> + */
> +static bool vmemmap_has_pmd_leaf(unsigned long start, unsigned long =
end)
> {
> - 	if (radix_enabled())
> - 		return __vmemmap_can_optimize(altmap, pgmap);
> + 	unsigned long addr, next;
> + 	p4d_t *p4d;
> + 	pud_t *pud;
>=20
> + 	for (addr =3D start; addr < end; addr =3D next) {
> + 		next =3D pmd_addr_end(addr, end);
> +
> + 		p4d =3D p4d_offset(pgd_offset_k(addr), addr);
> + 		if (p4d_none(READ_ONCE(*p4d)))
> + 			continue;
> + 		pud =3D pud_offset(p4d, addr);
> + 		if (pud_none(READ_ONCE(*pud)))
> + 			continue;
> + 		if (pmd_leaf(READ_ONCE(*pmd_offset(pud, addr))))
> + 			return true;
> + 	}
> 	return false;
> }
> +
> +bool vmemmap_can_optimize(struct vmem_altmap *altmap, struct =
dev_pagemap *pgmap,
> +			   unsigned long pfn, unsigned long nr_pages)
> +{
> + 	unsigned long nr, start, end;
> +
> + 	if (!radix_enabled() || !__vmemmap_can_optimize(altmap, pgmap))
> + 		return false;
> +
> + 	/*
> +	 * check whole compoung pages so that populate

s/compoung/compound/g

> +	 * (__populate_section_memmap) and memmap init =
(compound_nr_pages())
> +	 * agrees.

s/agrees/agree/g


