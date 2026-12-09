Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 31936606A333
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 03:22:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=aPalPcuU
Received: by kanga.kvack.org (Postfix)
	id B178F6B00EF; Tue,  8 Dec 2026 22:22:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AC83F6B05B0; Tue,  8 Dec 2026 22:22:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9DE416B05B1; Tue,  8 Dec 2026 22:22:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 719D16B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 22:22:01 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 23121A7A65
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 03:22:00 +0000 (UTC)
X-FDA: 85522995600.14.3A0C3C7
Received: from mta0.migadu.com (out-140.mta0.migadu.com [91.218.175.140])
	by imf29.hostedemail.com (Postfix) with ESMTP id D9383120005
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 03:21:57 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=aPalPcuU;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf29.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.140 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796786518;
	b=dcrlVREEZTClR1X2AT1CRsCSxehannKxRQLAlu1dmdq5i2Z8TjMBIYRgQuvWoRPaNi3Gc/
	0YKKYA8SEOft2zmSMZrBYxOpCT8AhABHVyODLgQLzZzn8MZUORQNyx7aRO73nnk3oPk7Yo
	TIXp/d4qgI1GPsZs39xcivHh+leT8L4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796786518;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sJ7+4VLXTbxpld3QPSB2r2WChgcu/U0Vg6tG57Mrc4U=;
	b=X+pBEwBgVz27KaKcVHBRN2Fypi/hsVf8ZZBpWjdLjeqoSSbPX7/zniXoTiWOyabt4kU5zh
	VXYSKtSfDWUDc5XsQIvmb8oqxEt42J3ZJBbvO6oYtibrWjq94OHbMnntySjHTBSQyhd2F6
	B0xPhT0SDqmfQblfMYpSwcCDVKmLSHY=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=aPalPcuU;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf29.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.140 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=jJaisfy8PKQyCOeaOYJQ9gmn1rUaBWilWiO98B4eafQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796786516; v=1; x=1797391316;
 b=aPalPcuUxBERA8ioeLXcTjoUbB9oTGqZSzfnZQy/D1tQxCfGTeun6d+UaFq5cOqu+0dpuO7p
 BglrwU5mnWngx+bvkjABKTzCFt8ih60cgMTYi3v6Tgr0zsdn9hikdbr874Vk1eeglCEmjpp/Gob
 HObn5v1DpZ3A6nLqZLnX+47s=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 4345ba2ea294fc33;
	Wed, 09 Dec 2026 03:21:56 +0000
X-Mizu-Trace-ID: 4345ba2ea294fc33
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH 1/3] mm/hugetlb_vmemmap: add arch hooks for live kernel
 page table replacements
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261208133219.1559914-2-hca@linux.ibm.com>
Date: Wed, 9 Dec 2026 11:21:40 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 Oscar Salvador <osalvador@suse.de>,
 David Hildenbrand <david@kernel.org>,
 Vasily Gorbik <gor@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
 Luiz Capitulino <luizcap@redhat.com>,
 "Liam R . Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>,
 linux-mm@kvack.org,
 linux-s390@vger.kernel.org,
 linux-kernel@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <5BFD3E8B-C3E9-4FBF-B114-628F0CF26FA7@linux.dev>
References: <20261208133219.1559914-1-hca@linux.ibm.com>
 <20261208133219.1559914-2-hca@linux.ibm.com>
To: Heiko Carstens <hca@linux.ibm.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 1q37zapo4trdczu695sm1bz48f6tk6yt
X-Rspamd-Queue-Id: D9383120005
X-HE-Tag: 1796786517-350521
X-HE-Meta: U2FsdGVkX1+ccUA4YUwacD23gKCezWuohUxjsjm3CikBf/UXwuzxmaMgk7Auw8blXDsZrYCJCcjSYDaBLc5uAVQpZYXWZzi4CfPH2S64D3M3MPZdmYIN8T2j4PYxpZf8XxptSOFQuKzoh7wfGAd6axFCwcRXeS5xWFPrz2tu9PvYpoLG3ChrJaKhl8Hd7SeAzaEiu/iHPRiKNkjHKgPDQWDcUtXX/vkJzRlt64XfD4qFMXZa+bgZ6Fo/yCPVL4pWXRtqwA4ShEaU+doE5LI54TiP6zQ544u7NWKpkzoI0HySfxmqPYSh61IvIoL4r560QEKuGL26B16XgA0b5oMVoVvqrAwSvZCuWIxk2KN0xb/d+vijxbi6CZSvxhx/jDZ/kzlxt6DFSwMhJOSbCdBvptefHNAeQJbG3jwXqL1bmemEc3+OFG1pPwM7uxGaLtKaefwIX4NTDy6kXxU1CReWcPc30aRyqtiCGRpyxV2lFK5wGuH64of+RHSXdXD9WsooE8J42baZT7UVts1fzhe0RdnAdAYuYNwWxQ1gmpNQoKPA7pRunuNwJ8qErr7w11wOhOcY2/7X2SDC/Xs/HZfg8eOMpU+Mv+HRB03d4mb53/ig3yIqAWRKincWgAUfaeV+ptXkSnMKCnZ+SmgKNM7xD83Z5xEOkUtmz4YSsScZI6+JZ6YRF6s+1G/6bnaDz+bdzrmy08BJWwWRNhh9eX0H4yLyrBQl5lwqgFx47YrezkKRQOja58vL5jbPZm8M9z4DKyMhIRSaBC3X09aR+QTZsau/zP45M/U10SXL3UzoaM0XAGvwtfQED77vROfMVh7OGxFpidvmBuJtRTKfJ//MWMZP1bqT+k9fIqFW18eD54Of/60p8+bTc7+T941JwHWLdILRpffMEDnvyjha6Dto9vdFs+A01loKCMjdgDE2GoMB8vdKly6eGrpkdPdYV5IokmBdN8NcHzqjtE/xTsu
 WGGdsM6d
 7WpoBLL2J5Dj80wtjdCgJohQMYfGFcqQ5ajDdxZ+vg9j888ncioWej+45zXvm0Jtz6A98eL2LoWM4sEGn4oq9YJDWugPezAkKKqaZwEkoZ8ogIbvty4Pd2mdJhr/IOkuXKlJzfP6EEqMOxkU5nJobx2OAx26xj9qjsxH6Fl3YkWtWhP8QE9T4pn+ea3FkKUMUYwpE/iApPlTodOoko63Evj6BHE55gxyTrXPuaW/n8EILYK7Ax1PRbgq8TSBFVdl4ih3G02hNL02m0Ag/xKvXH+G5W8quJZvCFtcPIjL/84KoTLrzLsYpCzNhuPkUutakIhd7rbT63FEx3VQEcw2EPzBS70JW4BTcJYHQIe54L7o1qhoqTCyK+hqA/RpV+gvtj1j+JTcHVQf7Pvbz//XUh6LMv5EJr6+zVMzsFewiemqyf2ZIDlX193PDu4ddOYChmdIKt9rCC9qL08LatuZDmP8Trv5qR227WK4HHZiD/t1ekVTOME04n16zf65Z5kYDbNkMap6YBi98dgSXrAc63CMO5RcK6zLICOLhBPv5fEYSlMU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 8, 2026, at 21:32, Heiko Carstens <hca@linux.ibm.com> wrote:
>=20
> The HVO code replaces live kernel (init_mm) page table entries when
> splitting huge PMDs or remapping/restoring vmemmap PTEs.
>=20
> Currently this is done via pmd_populate_kernel() and set_pte_at().
> However, architectures that do not permit direct valid-to-valid page =
table
> entry transitions need to perform the replacements differently, e.g. =
by
> using special instructions.
>=20
> Introduce overridable arch_vmemmap_replace_pmd() and
> arch_vmemmap_replace_pte() macros for this purpose.
> The default implementations preserve existing behaviour.
>=20
> Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
> ---
> include/linux/pgtable.h | 16 ++++++++++++++++
> mm/hugetlb_vmemmap.c    |  6 +++---
> 2 files changed, 19 insertions(+), 3 deletions(-)
>=20
> diff --git a/include/linux/pgtable.h b/include/linux/pgtable.h
> index 66d369870a74..654486210ad6 100644
> --- a/include/linux/pgtable.h
> +++ b/include/linux/pgtable.h
> @@ -458,6 +458,22 @@ static inline void set_ptes(struct mm_struct *mm, =
unsigned long addr,
> #endif
> #define set_pte_at(mm, addr, ptep, pte) set_ptes(mm, addr, ptep, pte, =
1)
>=20
> +/*
> + * arch_vmemmap_replace_pte() and arch_vmemmap_replace_pmd() are =
called by
> + * HugeTLB Vmemmap Optimization (HVO) to replace live kernel page =
table entries.
> + *
> + * Architectures that do not permit direct valid-to-valid page table =
entry
> + * transitions (e.g. s390) must override these macros to perform the
> + * replacement correctly.
> + */

I'd like to rewrite those comments to:

  /*
   * Replace a live vmemmap PTE with another valid entry. The entry may =
be in
   * use on other CPUs, so an override must not leave an invalid entry =
in
   * between. Architectures that cannot replace a valid entry with a =
plain
   * store must override it.
   */

> +#ifndef arch_vmemmap_replace_pte

I'd like to use the word "update" and drop the "arch" prefix. Like: =
vmemmap_update_pmd/pte.

> +#define arch_vmemmap_replace_pte(mm, addr, ptep, pte) set_pte_at(mm, =
addr, ptep, pte)

Generally, we usually use an inline helper. How about:

#ifndef vmemmap_update_pte
static inline void vmemmap_update_pte(unsigned long addr, pte_t *ptep, =
pte_t pte)
{
	set_pte_at(&init_mm, addr, ptep, pte);
}
#endif

> +#endif
> +

Add a comment for PMD here.

  /*
   * Replace a leaf vmemmap PMD with a page table mapping the same =
range. The
   * PMD may be in use on other CPUs, so an override must not leave an =
invalid
   * entry in between. Architectures that cannot replace a valid entry =
with a
   * plain store must override it.
   */

> +#ifndef arch_vmemmap_replace_pmd
> +#define arch_vmemmap_replace_pmd(mm, addr, pmdp, ptep) =
pmd_populate_kernel(mm, pmdp, ptep)
> +#endif

Can we move both definitions to hugetlb_vmemmap.c since there is no =
users outside of
this file?


> +
> #ifndef __HAVE_ARCH_PTEP_SET_ACCESS_FLAGS
> extern int ptep_set_access_flags(struct vm_area_struct *vma,
> 				 unsigned long address, pte_t *ptep,
> diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
> index 9aa8af5c8856..8e2b7744f3e9 100644
> --- a/mm/hugetlb_vmemmap.c
> +++ b/mm/hugetlb_vmemmap.c
> @@ -84,7 +84,7 @@ static int vmemmap_split_pmd(pmd_t *pmd, struct page =
*head, unsigned long start,
>=20
> 		/* Make pte visible before pmd. See comment in =
pmd_install(). */
> 		smp_wmb();
> -		pmd_populate_kernel(&init_mm, pmd, pgtable);
> +		arch_vmemmap_replace_pmd(&init_mm, start, pmd, pgtable);
> 		if (!(walk->flags & VMEMMAP_SPLIT_NO_TLB_FLUSH))
> 			flush_tlb_kernel_range(start, start + PMD_SIZE);
> 	} else {
> @@ -231,7 +231,7 @@ static void vmemmap_remap_pte(pte_t *pte, unsigned =
long addr,
> 	}
>=20
> 	list_add(&page->lru, walk->vmemmap_pages);
> -	set_pte_at(&init_mm, addr, pte, entry);
> +	arch_vmemmap_replace_pte(&init_mm, addr, pte, entry);

There is a comment in vmemmap_dup_page_from_list() which need update as =
well.

/* Ensure updates to @dst page are visible before set_pte_at(). */

Thanks.

> }
>=20
> static void vmemmap_restore_pte(pte_t *pte, unsigned long addr,
> @@ -258,7 +258,7 @@ static void vmemmap_restore_pte(pte_t *pte, =
unsigned long addr,
> 	 * before the set_pte_at() write.
> 	 */
> 	smp_wmb();
> -	set_pte_at(&init_mm, addr, pte, mk_pte(dst, PAGE_KERNEL));
> +	arch_vmemmap_replace_pte(&init_mm, addr, pte, mk_pte(dst, =
PAGE_KERNEL));
> }
>=20
> /**
> --=20
> 2.53.0
>=20


