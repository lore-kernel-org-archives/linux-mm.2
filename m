Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 30A33606A33A
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 12:18:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WL+17hPT
Received: by kanga.kvack.org (Postfix)
	id 14A136B060D; Fri, 18 Dec 2026 07:18:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0F9996B060F; Fri, 18 Dec 2026 07:18:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F2A6C6B0610; Fri, 18 Dec 2026 07:18:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id CA2886B060D
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 07:18:45 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 4F43AA061E
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 12:18:45 +0000 (UTC)
X-FDA: 85557007410.20.9402637
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id 8A77214000B
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 12:18:43 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WL+17hPT;
	spf=pass (imf23.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797596323;
	b=bXvEsRvJmoefMRT0/bDWPJiFD5vSW+/2aIh3TvkRwy40uCDB4TNPv35gtRQ5n4hY3aUfgq
	srUAWc8meR+PL6K7dcfWyyO/AAhW5xlc3UkpdHlIp+h6dMojpuMuvuvpCCaxYLkiTfWiIr
	p7+AWZ5wSavitQKHAjMhO8axUptV7Ho=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797596323;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZEDi+qn5P8st2Wxj89F8+++oo0Vf5kHvZOhGj1KAuO8=;
	b=NzDOSOLEnrgDX/LnygKfiWb2Ibe3X+r48FjGt4NowQBasIsVHMQAwcOGusyVQU03C+SGeB
	dKuek6wUryx9zNAHq7+Mbzc4yjQjznktUqE4+PuXCxjCmGLJdwUXyKo5/S7HrLJ2QWEq8K
	aSZ8ZoFyNOniGqPa2pDbrmOUIAm4l40=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WL+17hPT;
	spf=pass (imf23.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id ECEBA40598;
	Fri, 18 Dec 2026 12:18:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A5861F000D9;
	Fri, 18 Dec 2026 12:18:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797596321;
	bh=ZEDi+qn5P8st2Wxj89F8+++oo0Vf5kHvZOhGj1KAuO8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WL+17hPTqccV2pICIGMqH1pB8/F6+5qWxkCveFxvJG3526oSB0emmHmWrqJKUa8yb
	 GHtgw15tLmsAvx+IVzCqu62BznAkek+20/KKz0Kg74Rwi9aAnAH58YnCZAAXruenWA
	 0a6qWoj8fPjG6RGJuQDtlQ86x8ChtXAFuvFNUx37hlgLS3WEU+6BY/+YhLKhQ9NFwX
	 BW+5VE6Yt4/Lh5ANmawD3pf4AXpX/4uittx9DrzeoKKWKRZkYBsIjIwbhf0tZFcw3X
	 HNQbsYZJF12K/nxNQvr+Mg6VRq6a8AnKXOtiUX0Oj42xTreQTiqPq0wGOIdZUTOWUd
	 U/aFXxQO+dQRA==
Message-ID: <sashiko-outbox-277577@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 1/5] mm: thp: add PARTIAL_THP base operation and
 configuration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Olice Zou" <zoucaox@gmail.com>, "Thomas Gleixner" <tglx@kernel.org>, "Ingo
 Molnar" <mingo@redhat.com>, "Borislav Petkov" <bp@alien8.de>, "Dave Hansen" <dave.hansen@linux.intel.com>, x86@kernel.org, "H.
 Peter Anvin" <hpa@zytor.com>, "David Hildenbrand" <david@kernel.org>, "Zi
 Yan" <ziy@nvidia.com>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Liam
 R. Howlett" <liam@infradead.org>, "Nico Pache" <nico.pache@linux.dev>, "Ryan
 Roberts" <ryan.roberts@arm.com>, "Dev Jain" <dev.jain@arm.com>, "Barry Song" <baohua@kernel.org>, "Lance
 Yang" <lance.yang@linux.dev>, "Usama Arif" <usama.arif@linux.dev>, "Kiryl
 Shutsemau" <kas@kernel.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Michal Hocko" <mhocko@suse.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Chris Li" <chrisl@kernel.org>, "Kairui
 Song" <kasong@tencent.com>, "Kemeng Shi" <shikemeng@huaweicloud.com>, "Nhat
 Pham" <nphamcs@gmail.com>, "Baoquan He" <baoquan.he@linux.dev>, "Youngjun
 Park" <youngjun.park@lge.com>, "Steven Rostedt" <rostedt@goodmis.org>, "Masami
 Hiramatsu" <mhiramat@kernel.org>, "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Rik van Riel" <riel@surriel.com>, "Harry Yoo" <harry@kernel.org>, "Jann
 Horn" <jannh@google.com>, "Suren Baghdasaryan" <surenb@google.com>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Pedro Falcato" <pfalcato@suse.de>
Cc: linux-mm@kvack.org, linux-trace-kernel@vger.kernel.org, "Olice Zou" <olicezou@tencent.com>
In-Reply-To: <20261217-partial-huge-v1-1-9a3fbb223444@tencent.com>
References: <20261217-partial-huge-v1-0-9a3fbb223444@tencent.com>
 <20261217-partial-huge-v1-1-9a3fbb223444@tencent.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 12:18:39 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 8A77214000B
X-Rspam-User:
X-Stat-Signature: 1dj1ftqw98abcj3b788sspwf4yj784hx
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797596323-349862
X-HE-Meta: U2FsdGVkX18Qy2MCScJ94so/9/Nx2Dto4qcTAgNlgFJnr5JDQ1MzOgWFghq3nr/LPNtotvuTDE8dAqAcJjEqMEvCvhg7+zTf0gI6VsuM1p/EhndDlDR5DxGLzD0TNPL0eYg2znXXB8yWGbuGZEjBDn+hrdvvzZIlTJ4d9E5RHBfSoJU3FVsTD5Ej8kCGQ40lgrPjt8OK9JLCmpaTLTeEPxW7jB3IVUYOILHgP+LBKFtoJYHTaUXvGcdhNQSMWMZdUdm7wtj8hae2lj83Dm5jqL+lUhiryMFepR5xKYRyvm7i1lG3OlPEmiznzPcoouN8jgdT14omd51mdeJBCgVypfqH5gf5gQ0TWo22JK15/eDqgWPmpjWEqAQ9oGw5uK4xp21+2Q8I5kVLGOKthUlCNiTJOXJFpcknLiZcP3TpsJVlYv/KPHGNKlH9BNBGY+2nuff0wCCPK0BGUMik/iNb6ZDYNZWZcy6AHOSQl8jhFTTyMTTpAKyl932ECCqiaN/aPTKDhaGPGVudAoBQlePz60LZohX0qiUDktMhF6nRKcmLqWu0dXIwtNYs9b6QKtLat+gsd83sU4gI7EnZa2aOyGvl+gpEFC7vkyh2mDFkIhymnp0rOdiQURu+rDmR6+hNcgcuyGYnMd9svjiivwMx8SsHJGRGLcFGgb9j+TOub2JDFe025nh2Od/m0vcWgJ3+1UqdJG/l3L6Y6929BugcCVj2lp/LMfCk59Zu94nsfNNCiXUGoEKzIQWpveh9DImWC1enPgrpyReKKgF2AQIXuPmihywr45MriJMjq5SNR2UfKbZ2LZqJ/JY3Y3Gz28ViyRuuSOcSsdkAeoQJ/3sd30EkwBngP4F7F76Go9or/Yj5Psr49z3wCh/axOkzIIeMBbG+r1z6FAa9MD+ccNHHp4F2hh0SeJg+ySf88GvU8W6JbZuuJJikMqUEGJClv3KoLHhke9Kga7T8JYjqfaV
 e7weQTGC
 W5b1GPvD8wXrQzL1FwsAxPy71JQCdh/lUe/2e5eh9tNrca3L7BUiHwq3Rfymcx6e+zUv2FVBlXdHxZkd1VzEYrMKZpBdz9vQaxbTu10g9dWoQngi1lHfpQiFtcVgez06whGfXwoOD/+s4rWjclMT7pH5+zHPsI3T6L3TEBcM2E6yKpvZQ/zMhCm8HA8jppXeSuhHEAlQc/FVXnSzK5Z+hIUH2ercMgbwMIRlFNYu6BbsuJ/4K9kJlDgZuVOfYvxMTK24T/AYh2eGnPiz5MtTNq+QHLoUR7T8RdFRbqdaeBgsMoBiR+Y0OtZHsL0BbZMu20mUD5A1pY3JYJViYOAj5Frb5ExRTZ6knJk7t+1PF2uUdtHogzi4TurQD2R6hwzs10qaA1hF3ESNxpcbH1bpba8U4IDOcKiGfpAOTsSE5N4HIy0024vwbKJVOFdwFwUbg7VOhvcf6AE4N59vF/gB9Gdcr8jowRxDcrVLJUEmpXnibG6KFoOgDOrnPIXZ6ZzZBd9/MCV+lEXl1wNmbw5M92RRXlY6AhLPNIO4xuNLseiHB82XWURLerqd631yUZvhCZu+dim0Sy6a6yE9/RGIHuza9A882L2qNfDZkpVnMZ8rIPjQZMzutYrGruq1l/bJlM/ZV1bsrSw2yd9UA7NTIdQv3kgz+BkSKhN5ga7Ney1RrfpXn2N9T1hXyrJeKPIoY5dPjN0wE0/7YajUqGj7fpy3JJjWl0z0C4AMSJHoN54WHUxXxN8YxodlDytVmb5zKiwYUQRjNp/Ac4U1ULA1Nr5DJAC0i1KhQeW7OEX75rxF+8dYB3U8sYaZ0S1a4HbheagW0SCt6/k/yQE9bhdxfrivGMQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [High] mm: swap: SWP_THP_PARTIAL_NUM hidden in CONFIG_DEVICE_PRIVATE
  #else
- [High] mm: missing SWP_THP_PARTIAL_FLAG handling in softleaf_type()
- [Medium] x86/mm: _PAGE_PARTIAL_THP 32-bit shift overflow and missing
  Kconfig arch dep
- [Medium] x86/mm: pmd_partial_thp() truncates bit 57 to 0 on 32-bit PAE
- [Medium] mm: PG_partial_thp grows struct page or shrinks
  LRU_REFS_WIDTH on 64-bit
- [Medium] mm: thp: PARTIAL_THP misplaced in default choice without arch
  deps
- [Medium] mm: thp: transparent_hugepage_flags omits CONFIG_PARTIAL_THP
  init
- [Medium] mm: thp: setup_transparent_hugepage() fails to clear partial
  flag
- [Medium] mm: transparent_hugepage_flags missing partial default and
  cmdline clear
- [Low] x86/mm: malformed kernel-doc comment on
  pmd_populate_partialthp()
- [Low] mm: thp: huge_anon_orders_partial definition lacks
  CONFIG_PARTIAL_THP guard
--

commit 9804c207ca588f954624ea46822255d97a9e9eb8
Author: Olice Zou <zoucaox@gmail.com>

mm: thp: add PARTIAL_THP base operation and configuration

This commit adds the CONFIG_PARTIAL_THP Kconfig option, x86 PMD and swap
PTE flag helpers, a PG_partial_thp page flag, and "partial" mode wiring
in mm/huge_memory.c.

> diff --git a/arch/x86/include/asm/pgalloc.h b/arch/x86/include/asm/pgallo=
c.h
> index c88691b15f3c6..01bcd04b2882c 100644
> --- a/arch/x86/include/asm/pgalloc.h
> +++ b/arch/x86/include/asm/pgalloc.h
> @@ -82,6 +82,24 @@ static inline void pmd_populate(struct mm_struct *mm, =
pmd_t *pmd,
>  	set_pmd(pmd, __pmd(((pteval_t)pfn << PAGE_SHIFT) | _PAGE_TABLE));
>  }
> =20
> +#ifdef CONFIG_PARTIAL_THP
> +/**
> + * pmd_populate_partialthp - Install PTE table with _PAGE_PARTIAL_THP in
> + * single store, Like pmd_populate(), but sets _PAGE_PARTIAL_THP along
> + * with _PAGE_TABLE in a single set_pmd() store.  This ensures lockless
> + * page table walkers never see a non-none PMD without _PAGE_PARTIAL_THP.
> + */
> +static inline void pmd_populate_partialthp(struct mm_struct *mm, pmd_t *=
pmd,
> +					struct page *pte)

[Severity: Low]
This comment uses kernel-doc /** syntax without documenting @mm, @pmd, or
@pte, and runs the body text into the summary line.  W=3D1 builds will emit
scripts/kernel-doc warnings; either add the parameter descriptions or use
a plain /* comment.

[ ... ]

> diff --git a/arch/x86/include/asm/pgtable.h b/arch/x86/include/asm/pgtabl=
e.h
> index 000fc6c1ca37c..9fb07cfd174cb 100644
> --- a/arch/x86/include/asm/pgtable.h
> +++ b/arch/x86/include/asm/pgtable.h
> @@ -588,6 +588,23 @@ static inline pmd_t pmd_mkwrite_novma(pmd_t pmd)
>  pmd_t pmd_mkwrite(pmd_t pmd, struct vm_area_struct *vma);
>  #define pmd_mkwrite pmd_mkwrite
> =20
> +#ifdef CONFIG_PARTIAL_THP
> +static inline unsigned long pmd_partial_thp(pmd_t pmd)
> +{
> +	return pmd_flags(pmd) & _PAGE_PARTIAL_THP;
> +}

[Severity: Medium]
Does pmd_partial_thp() always return 0 on 32-bit x86 PAE?

With CONFIG_X86_PAE, pmdval_t is 64-bit u64 and _PAGE_PARTIAL_THP is bit
57, while unsigned long is 32 bits.  Narrowing the return value discards
bit 57, so callers will never recognize partial-THP PMDs on 32-bit PAE.
Returning bool avoids the truncation.

[ ... ]

> diff --git a/arch/x86/include/asm/pgtable_types.h b/arch/x86/include/asm/=
pgtable_types.h
> index b1a669e775f4c..d37c2770eb3ad 100644
> --- a/arch/x86/include/asm/pgtable_types.h
> +++ b/arch/x86/include/asm/pgtable_types.h
> @@ -126,6 +126,11 @@
>  #define _PAGE_SOFTW4	(_AT(pteval_t, 0))
>  #endif
> =20
> +#ifdef CONFIG_PARTIAL_THP
> +#define _PAGE_PARTIAL_THP	(_AT(pteval_t, 1) << _PAGE_BIT_SOFTW4)
> +#else
> +#define _PAGE_PARTIAL_THP	(_AT(pteval_t, 0))
> +#endif

[Severity: Medium]
Does _PAGE_PARTIAL_THP overflow a 32-bit pteval_t on 32-bit non-PAE x86?

arch/x86/Kconfig selects HAVE_ARCH_TRANSPARENT_HUGEPAGE unconditionally,
so CONFIG_PARTIAL_THP can be enabled without X86_64 or X86_PAE, where
pteval_t is 32-bit unsigned long and shifting left by _PAGE_BIT_SOFTW4
(57) is undefined behavior.  This breaks -Werror builds and corrupts
pmd_bad() when expanded.  Reusing _PAGE_SOFTW4 or restricting
CONFIG_PARTIAL_THP to X86_64 avoids this.

[ ... ]

> diff --git a/include/linux/page-flags.h b/include/linux/page-flags.h
> index b0ddc652e76cc..a1580df86e005 100644
> --- a/include/linux/page-flags.h
> +++ b/include/linux/page-flags.h
> @@ -122,6 +122,9 @@ enum pageflags {
>  #endif
>  #ifdef CONFIG_ARCH_USES_PG_ARCH_3
>  	PG_arch_3,
> +#endif
> +#ifdef CONFIG_PARTIAL_THP
> +	PG_partial_thp,
>  #endif
>  	__NR_PAGEFLAGS,

[Severity: Medium]
Does adding PG_partial_thp to enum pageflags push 64-bit kernels over the
page->flags bit budget?

Incrementing NR_PAGEFLAGS reduces BITS_PER_LONG - NR_PAGEFLAGS by 1 for
every struct page.  On arm64 with CONFIG_ARM64_MTE, NODES_SHIFT=3D8,
KASAN_HW_TAGS, and NR_CPUS=3D4096, this triggers LAST_CPUPID_NOT_IN_PAGE_FL=
AGS
and grows struct page beyond 64 bytes; without KASAN at NODES_SHIFT=3D10 it
shrinks MGLRU LRU_REFS_WIDTH from 2 to 1.

Since partial THP only marks PMD-order folios, can this use a
FOLIO_SECOND_PAGE flag bit in folio->_flags_1 instead?

> diff --git a/include/linux/swap.h b/include/linux/swap.h
> index a3a98dc474c33..65d57ea9417b2 100644
> --- a/include/linux/swap.h
> +++ b/include/linux/swap.h
> @@ -48,7 +48,7 @@
>   */
>  #define SWP_PTE_MARKER_NUM 1
>  #define SWP_PTE_MARKER     (MAX_SWAPFILES + SWP_HWPOISON_NUM + \
> -			    SWP_MIGRATION_NUM + SWP_DEVICE_NUM)
> +			    SWP_MIGRATION_NUM + SWP_DEVICE_NUM + SWP_THP_PARTIAL_NUM)
> =20
>  /*
>   * Unaddressable device memory support. See include/linux/hmm.h and
> @@ -69,6 +69,12 @@
>  #define SWP_DEVICE_EXCLUSIVE (MAX_SWAPFILES+SWP_HWPOISON_NUM+SWP_MIGRATI=
ON_NUM+2)
>  #else
>  #define SWP_DEVICE_NUM 0
> +#ifdef CONFIG_PARTIAL_THP
> +#define SWP_THP_PARTIAL_NUM 1
> +#define SWP_THP_PARTIAL_FLAG (MAX_SWAPFILES+SWP_HWPOISON_NUM+SWP_MIGRATI=
ON_NUM)
> +#else
> +#define SWP_THP_PARTIAL_NUM 0
> +#endif
>  #endif
> =20
>  /*
> @@ -102,7 +108,7 @@
>  #define MAX_SWAPFILES \
>  	((1 << MAX_SWAPFILES_SHIFT) - SWP_DEVICE_NUM - \
>  	SWP_MIGRATION_NUM - SWP_HWPOISON_NUM - \
> -	SWP_PTE_MARKER_NUM)
> +	SWP_THP_PARTIAL_NUM - SWP_PTE_MARKER_NUM)

[Severity: High]
Does nesting SWP_THP_PARTIAL_NUM inside the #else branch of
CONFIG_DEVICE_PRIVATE break all builds with CONFIG_DEVICE_PRIVATE=3Dy?

Both MAX_SWAPFILES and SWP_PTE_MARKER expand SWP_THP_PARTIAL_NUM
unconditionally, so it is undefined whenever CONFIG_DEVICE_PRIVATE is
enabled, even when CONFIG_PARTIAL_THP is disabled.

Also, SWP_THP_PARTIAL_FLAG omits SWP_DEVICE_NUM, so once moved outside the
#ifdef CONFIG_DEVICE_PRIVATE block it will collide with SWP_DEVICE_WRITE
when both options are enabled.

> diff --git a/include/linux/swapops.h b/include/linux/swapops.h
> index 603f9e3f909cd..8b301dad21d33 100644
> --- a/include/linux/swapops.h
> +++ b/include/linux/swapops.h

[ ... ]

> @@ -250,6 +257,19 @@ static inline swp_entry_t make_migration_entry_dirty=
(swp_entry_t entry)
> =20
>  #endif	/* CONFIG_MIGRATION */
> =20
> +#ifdef CONFIG_PARTIAL_THP
> +/**
> + * softleaf_is_thp_partial() - Is this leaf entry a partial THP placehol=
der?
> + * @entry: Leaf entry.
> + *
> + * Returns: true if the leaf entry is a partial THP entry, otherwise fal=
se.
> + */
> +static inline bool softleaf_is_thp_partial(swp_entry_t entry)
> +{
> +	return swp_type(entry) =3D=3D SWP_THP_PARTIAL_FLAG;
> +}
> +#endif

[Severity: High]
Should SWP_THP_PARTIAL_FLAG also be handled in softleaf_type() in
include/linux/leafops.h?

SWP_THP_PARTIAL_FLAG is >=3D MAX_SWAPFILES, and softleaf_type() hits
VM_WARN_ON_ONCE(1) and returns SOFTLEAF_NONE for any special swap type not
listed in its switch statement.  Any page-table walker calling
softleaf_is_swap(), softleaf_is_marker(), or other softleaf_is_*() helpers
on a partial-THP PTE will warn and misclassify the entry.

In addition, softleaf_is_thp_partial() takes swp_entry_t and has no
!CONFIG_PARTIAL_THP stub, unlike the softleaf_t predicates in
include/linux/leafops.h.

[ ... ]

> diff --git a/mm/Kconfig b/mm/Kconfig
> index afff1b25b5438..05500b95a43c0 100644
> --- a/mm/Kconfig
> +++ b/mm/Kconfig
> @@ -867,11 +867,27 @@ choice
>  	  memory footprint of applications without a guaranteed
>  	  benefit.
> =20
> +	config PARTIAL_THP
> +		bool "partial"
> +	help
> +	  When enabled, on the first anonymous page fault in a PMD range
> +	  where the VMA is 2M-aligned, the kernel will allocate a single
> +	  PMD-sized (2M) compound page, split it into 512 individual 4K
> +	  pages, wait for all 512 pages to be mapped, then transfer them
> +	  into a huge pmd; pages can also be reclaimed by deferred shrink.
> +
> +	  This improves physical memory contiguity for anonymous mappings
> +	  while retaining normal 4K PTE granularity, which is compatible
> +	  with swap, migration, mprotect, and other per-page operations.
> +
> +	  If unsure, say N.

[Severity: Medium]
Should CONFIG_PARTIAL_THP be a separate option with an architecture
dependency rather than inside the THP default-mode choice?

Putting it in the default-mode choice makes it impossible to compile
partial THP support for runtime selection via sysfs or the kernel command
line while keeping always, madvise, or never as the boot default.  It also
lacks an X86_64 (or HAVE_ARCH_PARTIAL_THP) dependency, so non-x86
architectures that select HAVE_ARCH_TRANSPARENT_HUGEPAGE can enable it and
fail to build because the PMD helpers only exist under arch/x86/.

> diff --git a/mm/huge_memory.c b/mm/huge_memory.c
> index d065b26a94dfa..bac80f0efdccc 100644
> --- a/mm/huge_memory.c
> +++ b/mm/huge_memory.c
> @@ -90,6 +90,7 @@ static struct shrinker *huge_zero_folio_shrinker;
>  unsigned long huge_anon_orders_always __read_mostly;
>  unsigned long huge_anon_orders_madvise __read_mostly;
>  unsigned long huge_anon_orders_inherit __read_mostly;
> +unsigned long huge_anon_orders_partial __read_mostly;
>  static bool anon_orders_configured __initdata;

[Severity: Low]
Should huge_anon_orders_partial be guarded by #ifdef CONFIG_PARTIAL_THP
here to match its extern declaration in include/linux/huge_mm.h?  When
CONFIG_PARTIAL_THP is disabled, defining it unconditionally causes sparse
and W=3D1 missing-declaration warnings and allocates an unused global.

[ ... ]

> @@ -421,12 +422,29 @@ static ssize_t enabled_show(struct kobject *kobj,
>  	const char *output;
> =20
>  	if (test_bit(TRANSPARENT_HUGEPAGE_FLAG, &transparent_hugepage_flags))
> +#ifdef CONFIG_PARTIAL_THP
> +		output =3D "partial [always] madvise never";
> +#else
>  		output =3D "[always] madvise never";
> +#endif
>  	else if (test_bit(TRANSPARENT_HUGEPAGE_REQ_MADV_FLAG,
>  			  &transparent_hugepage_flags))
> +#ifdef CONFIG_PARTIAL_THP
> +		output =3D "partial always [madvise] never";
> +#else
>  		output =3D "always [madvise] never";
> +#endif
> +#ifdef CONFIG_PARTIAL_THP
> +	else if (test_bit(TRANSPARENT_HUGEPAGE_PARTIAL_MAPPED_FLAG,
> +			  &transparent_hugepage_flags))
> +		output =3D "[partial] always madvise never";
> +#endif
>  	else
> +#ifdef CONFIG_PARTIAL_THP
> +		output =3D "partial always madvise [never]";
> +#else
>  		output =3D "always madvise [never]";
> +#endif

[Severity: Medium]
Does a kernel built with CONFIG_PARTIAL_THP=3Dy boot in "never" mode instead
of "partial" mode?

The static initializer for transparent_hugepage_flags in mm/huge_memory.c
only handles CONFIG_TRANSPARENT_HUGEPAGE_ALWAYS and
CONFIG_TRANSPARENT_HUGEPAGE_MADVISE.  With CONFIG_PARTIAL_THP=3Dy, none of
the mode bits are set at boot, so enabled_show() falls through to [never].

[ ... ]

> @@ -1155,11 +1185,24 @@ static int __init setup_transparent_hugepage(char=
 *str)
>  		set_bit(TRANSPARENT_HUGEPAGE_REQ_MADV_FLAG,
>  			&transparent_hugepage_flags);
>  		ret =3D 1;
> +#ifdef CONFIG_PARTIAL_THP
> +	} else if (!strcmp(str, "partial")) {
> +		clear_bit(TRANSPARENT_HUGEPAGE_FLAG,
> +			  &transparent_hugepage_flags);
> +		clear_bit(TRANSPARENT_HUGEPAGE_REQ_MADV_FLAG,
> +			&transparent_hugepage_flags);
> +		set_bit(TRANSPARENT_HUGEPAGE_PARTIAL_MAPPED_FLAG, &transparent_hugepag=
e_flags);
> +		ret =3D 1;
> +#endif
>  	} else if (!strcmp(str, "never")) {
>  		clear_bit(TRANSPARENT_HUGEPAGE_FLAG,
>  			  &transparent_hugepage_flags);
>  		clear_bit(TRANSPARENT_HUGEPAGE_REQ_MADV_FLAG,
>  			  &transparent_hugepage_flags);
> +#ifdef CONFIG_PARTIAL_THP
> +		clear_bit(TRANSPARENT_HUGEPAGE_PARTIAL_MAPPED_FLAG,
> +			&transparent_hugepage_flags);
> +#endif
>  		ret =3D 1;
>  	}

[Severity: Medium]
Should the "always" and "madvise" branches in setup_transparent_hugepage()
also clear TRANSPARENT_HUGEPAGE_PARTIAL_MAPPED_FLAG?

If transparent_hugepage=3Dalways or transparent_hugepage=3Dmadvise overrides
transparent_hugepage=3Dpartial (or a CONFIG_PARTIAL_THP boot default), two
mutually exclusive mode bits remain set in transparent_hugepage_flags.

[Severity: Medium]
When TRANSPARENT_HUGEPAGE_PARTIAL_MAPPED_FLAG is left set alongside
TRANSPARENT_HUGEPAGE_FLAG or TRANSPARENT_HUGEPAGE_REQ_MADV_FLAG by
setup_transparent_hugepage(), does enabled_show() diverge from actual
fault behavior?

enabled_show() reports [always] or [madvise] because it checks those flags
first, whereas __handle_mm_fault() in commit "mm: thp: partial: add
partial large folio fault and huge pmd transfer" still matches
thp_partial_vma_allowable() on fallthrough and allocates partial THPs on
VMAs excluded from always or madvise (such as non-MADV_HUGEPAGE VMAs in
madvise mode).  Fixing both the transparent_hugepage_flags boot default
and the "always"/"madvise" branches in setup_transparent_hugepage() keeps
sysfs reporting and fault behavior consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-partial-hu=
ge-v1-0-9a3fbb223444@tencent.com?part=3D1

