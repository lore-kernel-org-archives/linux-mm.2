Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6DE46606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 09:33:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V2szxvDJ
Received: by kanga.kvack.org (Postfix)
	id 734856B05B6; Wed, 30 Dec 2026 04:33:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6BE966B05B7; Wed, 30 Dec 2026 04:33:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5887B6B05B9; Wed, 30 Dec 2026 04:33:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BFC096B05B6
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 04:33:47 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 18C35140AF9
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 09:33:47 +0000 (UTC)
X-FDA: 85600137294.12.6CD955C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id 5C63518000D
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 09:33:45 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=V2szxvDJ;
	spf=pass (imf16.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798623225;
	b=KFAisUGcOC1sXmIkH6l7gPDypUULLTMfo1Fl5Y0rZGAJdMdZZHWxzDn/5FRZQeuwRHa0ga
	jXJyiqAmPPbbDtf5jXRdu2ky4oDD+IfQggqcmkP2TeoLhq9W9E8iVzbwAGwpiL2i5wKtJM
	TzPir0qYWpQtH+aMcaiJs+JHIN1Q//4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798623225;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JbGbwzLjI02qsYX/jEwGcz+C6sc0K+IKHnXXplzmB2g=;
	b=Ftzynu08TJ8l6fp5MHNokyizlyWKSJgDl7jk79a7lO1wek6tiKdt75lOy2SpD8haAfoTB1
	DcdjocjN274LRN3kZohZS4R/G9JEXM3GZsWmwrpWUloCiFU06ENLpdBe4YmsrTq2Rj8Ad0
	gzwRg2AmkO3iyIHK2/F9HrhH6W+EiPs=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=V2szxvDJ;
	spf=pass (imf16.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 389C14179F;
	Wed, 30 Dec 2026 09:33:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 911821F000DB;
	Wed, 30 Dec 2026 09:33:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798623224;
	bh=JbGbwzLjI02qsYX/jEwGcz+C6sc0K+IKHnXXplzmB2g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=V2szxvDJ74zwJ5KKgLzJdfX+T/WAfYlJkm8T3Hyz9Wcs1GwKucTZ4v9Brh1IktbQ/
	 AJka55QxXm5sT9CPd4s2GYZrcttcHUmJcQ7M7vE0c/5lSEaFNramC5lgTfcS5K4y7B
	 mVDWAZnF83jlnAGfrAqs1aIThbL7+P0iqsqAshsBE2B4lwECKDeiqJBrxUkJXixZ/Y
	 OTTimryl/me0tRFmYHSv/Gqd8tQPqPtSwHAZnzbbM7/jlGRvwZo80P2XCzrGDJk+fg
	 8LG2Kg9h/pU6tgpQWu9o9CHSyoltT926apgk2A0UX8zYTo0s+mIgkPz8mfjv2uC+XQ
	 3PfKIy6weRJZQ==
Message-ID: <sashiko-outbox-292615@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 2/3] riscv: mm: Mark shared linear map table
 pointers global
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?RmFuZ3l1IFl1IChYdWFuVGllKQ==?= <fangyu.yu@linux.alibaba.com>, pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, anup@brainfault.org
Cc: david@kernel.org, muchun.song@linux.dev, jszhang@kernel.org, akpm@linux-foundation.org, rppt@kernel.org, guoren@kernel.org, linux-mm@kvack.org
In-Reply-To: <20261229093249.78801-3-fangyu.yu@linux.alibaba.com>
References: <20261229093249.78801-1-fangyu.yu@linux.alibaba.com>
 <20261229093249.78801-3-fangyu.yu@linux.alibaba.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 09:33:43 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 5C63518000D
X-Rspam-User:
X-Stat-Signature: jgcgxfp9f1aa8ndqh65tgehc9cbtzcat
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798623225-89578
X-HE-Meta: U2FsdGVkX19uRPYQ/9RiwuFkS1/Pm7In+0UTxpm5dcOPK8krpRpiirNjViD3lXnyjtazVHl15pyGQkPtWoRB9cSxPmICzvNGB0hfRYr8yiB9uHY05Nwwxij4hTnnZ8sSRwAK5SIggVe37VMd7ZjWk6lT/1tSetuqp380aiYUYAuS+Sp2XgjpalasV90RWUlNURHuRjf5vsMmaJ3mNQxKw24sGp7lKr5SyXCndumegINx0UcYc97IzmQsO3Bh96HgacmrPc7/6mj4nSO8Lnzzl+1s9bpUYh6Q7LaSBCEuxw6ItQhSUMbSStgQTRpSOUrkvz3SV0BqKFMxcv+7zv3zhKnMxtRZwB/HoKfvQiRbM60zu6E9XtyytyfH6vd35KaLLAYDiThDUse/uT4XgnyieCjXDPnqVGJP4x6PmL3Gjme/V9dPzAe0jie/wMJhQjlpWY3BV8mFLRog7RyxCzb2yrjmavU+e5WWa5H9LIAGuGo/Zrsr2X6cScXFtWo9+5EfvXraPajY5B/6zTz3xnBF6oQ1wQSGOhCtbNThVABVNylC+w0RtS26kLPKIz1ZLv1miHKNk2IRwBMyGGy9NBXC/DdozGYDdOd3z8qlG6AljU+pHbZhrarTn1V3R21PQvcrY5RuX5B0hKPFs+vKgV1F487O1Ly37yWl+kr52vGOUjdv5VemAFsTfWaIlKhYrKlwyxrFSA+Hxsx0oEMtTHaSiXB90YtnrdR2n4nZdx6F6bfhof0UTP9MFCcwjXwjAEqJWjq+8XnbLuxRBxMY97hudSes06a/h6p8jrQwjtW+nYyfxn1uTKfQiHdQXAAEdixOhvVP1vMaBY3PsPahP2+j7HfY5JyuizeCK+onHX4oC9AtykepXNKVnbPEGXcLSDeBj+ArjhueqhTqRNwMG+xZ4BhbkwF3f78wlCv/Mpd+uaqmf7YdHvODmZk7lvv0aXvpfGxGTVD5/xXJXRgY+8W
 jUcc67+3
 lai3vNcf4myQ/4wz8yFDaangiztxWAaIyDmFPbpBP9SpToiup02/87/D7LgQl0lWDWsCYETm4d7fBAHr9rnzH6VapoZhEB5IM1EvzvO+ILNj+chs9x78esy7kloZBFKN4mt2OD5xO11GT62KglXWyQYLrAinKJTs/udzYx72ySoXzLDT3POCnFMWRl81lck49BpSCt52NWoxmKL7wiAnCpCkVoQaBabFk7gUbh5G1PV62YW2TliqsSn+/lWRhdJJ4ejQLhweB6x0CgbpoyhwZTFjrONtJCQVzvxfzdcdqedV1X+8LngwChCAee7hnW5NKsVT8LfSNPBngdeQJujBLiBhund90/zc3X9kND7lgyE9SPP43mA/vsPe7fa2cMABZ9ecV6LFtdLG2Pf+AdAifKtROo4lMSLNcFJFgSAg8ZqUCv2jGrWzfYhcdGNv0Ub74OYD64xqfPTAaKijhpY1/yQEtnmanW7JGS4YlMW/CZbwD9emTEjL09+GIxIXvnue0hRfsudarRl2XvEp0a7bv3TDrwXk9DYaMR8IGSTgjTKweGMLEj2tPqH3sJDLW4lj+gLVuGUUwpe3pWNLEUMMZjikVDyy/oiDgM96zABxBWkLu0NiaPL69+vyUcA9VLalQwqUg2vRwhhPxA6DRSjaJdI/SmoqnlcYZ5bx0+ko21IztrZnmrTwF3Sqa/xgkPBEU5mBg6UyVGZUUbRgWl+2rmcS0muqpcAw3xvmC0x/J+P+86KvlBhxq4hPhNa9hxdqB2j1a3whfS70CvPLeKGWC+Uqfno3+/VhpTJsgxJgYelYBGDIbB2IMNNCnBQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] riscv: mm: preallocated hotplug direct-map PGDs lack
  _PAGE_GLOBAL
- [Low] riscv: mm: __split_linear_mapping_p4d() omits
  kernel_table_prot()
--

commit 12f83c12ff3e6c905fe77db13aac0ddbcd9140d8
Author: Fangyu Yu (XuanTie) <fangyu.yu@linux.alibaba.com>

riscv: mm: Mark shared linear map table pointers global

This commit sets _PAGE_GLOBAL on newly created linear-map non-leaf table
pointers under CONFIG_RISCV_NONLEAF_G, and applies the same rule when
splitting global PUD or PMD leaves in the linear map.

> diff --git a/arch/riscv/mm/init.c b/arch/riscv/mm/init.c
> index 3d4b5ebd89aa2..836c49d31252d 100644
> --- a/arch/riscv/mm/init.c
> +++ b/arch/riscv/mm/init.c

[ ... ]

> @@ -699,8 +700,10 @@ void __meminit create_pgd_mapping(pgd_t *pgdp, uintp=
tr_t va, phys_addr_t pa, phy
>  	}
> =20
>  	if (pgd_val(pgdp[pgd_idx]) =3D=3D 0) {
> +		pgprot_t table_prot =3D kernel_table_prot(type, va, PGDIR_SIZE, prot);
> +
>  		next_phys =3D alloc_pgd_next(va);
> -		pgdp[pgd_idx] =3D pfn_pgd(PFN_DOWN(next_phys), PAGE_TABLE);
> +		pgdp[pgd_idx] =3D pfn_pgd(PFN_DOWN(next_phys), table_prot);
>  		nextp =3D get_pgd_next_virt(next_phys);
>  		memset(nextp, 0, PAGE_SIZE);
>  	} else {

[Severity: Medium]
Should preallocated direct-map PGD entries also get _PAGE_GLOBAL when
CONFIG_MEMORY_HOTPLUG is enabled?

During boot, pgtable_cache_init() calls preallocate_pgd_pages_range() for
[PAGE_OFFSET, PAGE_END), which populates unmapped direct-map PGD slots via
p4d_alloc(), pud_alloc(), or pmd_alloc().  Those populate helpers
unconditionally install plain _PAGE_TABLE without _PAGE_GLOBAL.

When memory is later hotplugged via arch_add_memory() ->
create_linear_mapping_range() -> __create_pgd_mapping(), pgdp[pgd_idx] is
already non-zero, so kernel_table_prot() is skipped.  For hotplugged memory
mapped with the largest active leaf size (2 MiB PMD on Sv39, 1 GiB PUD on
Sv48, 512 GiB P4D on Sv57), the PGD entry is the only non-leaf pointer above
the leaf, so no non-leaf G sharing occurs across ASIDs.

[ ... ]

> diff --git a/arch/riscv/mm/pageattr.c b/arch/riscv/mm/pageattr.c
> index 5b3cf326455db..a4e6f91c33fad 100644
> --- a/arch/riscv/mm/pageattr.c
> +++ b/arch/riscv/mm/pageattr.c

[ ... ]

> @@ -152,9 +156,11 @@ static int __split_linear_mapping_pud(p4d_t *p4dp,
>  			struct page *pmd_page;
>  			unsigned long pfn =3D _pud_pfn(pudp_get(pudp));
>  			pgprot_t prot =3D __pgprot(pud_val(pudp_get(pudp)) & ~_PAGE_PFN_MASK);
> +			pgprot_t table_prot;
>  			pmd_t *pmdp_new;
>  			int i;
> =20
> +			table_prot =3D kernel_table_prot(KERNEL_MAP_LINEAR, vaddr, PUD_SIZE, =
prot);
>  			pmd_page =3D alloc_page(GFP_KERNEL);
>  			if (!pmd_page)
>  				return -ENOMEM;
> @@ -166,7 +172,7 @@ static int __split_linear_mapping_pud(p4d_t *p4dp,
> =20
>  			smp_wmb();
> =20
> -			set_pud(pudp, pfn_pud(page_to_pfn(pmd_page), PAGE_TABLE));
> +			set_pud(pudp, pfn_pud(page_to_pfn(pmd_page), table_prot));
>  		}
> =20
>  		ret =3D __split_linear_mapping_pmd(pudp, vaddr, next);

[Severity: Low]
Should __split_linear_mapping_p4d() also use kernel_table_prot() instead of
hardcoding PAGE_TABLE?

create_p4d_mapping() marks Sv57 linear-map P4D table pointers global, but
__split_linear_mapping_p4d() still passes PAGE_TABLE to set_p4d().
Splitting a global 512 GiB P4D leaf on Sv57 would drop _PAGE_GLOBAL on the
new P4D pointer, defeating P4D page-walk-cache sharing across ASIDs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229093249.7880=
1-1-fangyu.yu@linux.alibaba.com?part=3D2

