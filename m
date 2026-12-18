Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 38CEB606A32E
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 12:18:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bjlsVzG2
Received: by kanga.kvack.org (Postfix)
	id C93086B060F; Fri, 18 Dec 2026 07:18:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C44296B0610; Fri, 18 Dec 2026 07:18:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B0C036B0611; Fri, 18 Dec 2026 07:18:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 658756B060F
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 07:18:48 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 985EE1606A2
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 12:18:47 +0000 (UTC)
X-FDA: 85557007494.14.2657A87
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf20.hostedemail.com (Postfix) with ESMTP id E085C1C000A
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 12:18:45 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bjlsVzG2;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797596326;
	b=ZU2DiJvwqNn3AlokT217rkJcA9e/9iM+dw+3v8esyEvDvmGd67fxQbAYnNslfgCAoklesR
	6Z72BjWd6kySFxxNivm6b9MZmY7YbWJ9ZUds5iBHdB2JxIPT/coX332xtbLe52LLn/7rbX
	y0a1cxJt5a/SYy68o1swt93EW9rLPEY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797596326;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IiW2P2UbjwnWgkNaqj7bXJgwNtDS3D0RyAfRO0sb6Do=;
	b=P+BCF2GPUl9jo5Uboe+PJEVp/7PZp41q0UbooYxNvx4hfLVsKw/hLPxRuqpA5Fx5KYq7Td
	0e8LIt3DYuuNZMgD26D8G5U6hz0SAVzjkbDtRvdxKrlFuPGICacN9ZEw1fjxv9edVFxIDV
	zLyXpP0dBHjO+ymYN7sc9NNTbeY8d+c=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bjlsVzG2;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 34488611B1;
	Fri, 18 Dec 2026 12:18:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BA6E1F000DA;
	Fri, 18 Dec 2026 12:18:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797596324;
	bh=IiW2P2UbjwnWgkNaqj7bXJgwNtDS3D0RyAfRO0sb6Do=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bjlsVzG2ekEn+Rn/ZdFbky1e7HMJTyb+HtIr2YciWl6c8/T2tZe1AjuNMQ8BJupWs
	 rLFCVu9/DxdsCyzUvyMNZcU/Jg1Zc7ODiFm131+ozw3ipYTbncpLgwFWzQsgio4j6t
	 VJJNdn+zFs+rvPtN0K0REiPXVtp74HU5p7ATPSxOFWTgid4vu08x9HqLKu9LwNd81M
	 H68XX/hWOeAZ/Imc+CPI/bNh9UYjdqwKajRnPxriOOqkiGScDnzccRnJuuoVu1RzEG
	 r2aY9hgbOdSzozrY3o4iU54KoR6K3vBsaBraByTVDgPZAVl9A5h+9jMIr3PpaLI48/
	 Up0ckQ+D9xorA==
Message-ID: <sashiko-outbox-277578@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 2/5] mm: thp: partial: add partial large folio fault
 and huge pmd transfer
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
In-Reply-To: <20261217-partial-huge-v1-2-9a3fbb223444@tencent.com>
References: <20261217-partial-huge-v1-0-9a3fbb223444@tencent.com>
 <20261217-partial-huge-v1-2-9a3fbb223444@tencent.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 12:18:41 +0000
X-Stat-Signature: c76hbk5xj7u6uiqbr6gemfnp81pbhyuo
X-Rspam-User:
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: E085C1C000A
X-Rspamd-Server: rspam01
X-HE-Tag: 1797596325-828826
X-HE-Meta: U2FsdGVkX18i/wbL1tvYjsXzKHkIoB7agspw8kqkPlfz0JPmv9ydtIKjvouwy0jjUiNFiRozYMj0mUk9gPcH9syQpU1FVmihMcGQt8L3vlmyU9UrWjernGVI4weDn3l2jl2MtBJ3/AJnDpXTKoYE85aH+T71tdMAo+mdt+nRTEUKTF6mW+r2YKmZxcduR9/TAQfb7AAztflVJAFlv0mQxAbb8MWODx1T0VtsnmJq0lrK8hOz0XZvZvfgBAMvN9tOrOgzjp0oi78rdyRt3n0pWj1o2cXTfCymx/fhPL2Jt5jODzxm+hkjSea6NKxhPk12pOrMhA/sJlPYxKG7DmZ6yofm2gFnmKZuNAJ4ZtEQiJUe8GeZvbOQLQfbPhBovSZTzygTtBh4nOy/wrVc4OVq/cqqAlRoqLfUvfyyYlL4Ew+3qapxLUulb1O/EwhZLPIGKgkeNu9vjyVijTpWOl6WsbbMm4ZPK/pxTeI2b1hiIzrZ6o6GMCAtFboMFeEQ81/rE7lmiFWqC3iJeGH9iSjAuNpZajYbzoiV5Xb0Ccb0cFJa2b3sdNc3co1TzAsdj9wOkwPgf8sHnN3xq+iL52xJC1Iud6rM2ylQqyi7Ibfn2mE61SensXk6anR8u/jl3QhDzzfldW/y109P+PqalwyhZe3IiXzOZ86WZ+8F77IpTxYCuG/5BOaJ0VPBJ0S1FF3UFcpRUENTyVHU3Lbi/qo8rJ/HfC7rspgCf4135Lm5HzdQughuQWX74epM/+aPwS5dwrfHdPCpOqdbQBQR3pqOsxN/CPNU71IvRGj+bxQIZmkaseifSqIZIqm97l5Eag3zsP1tgrwauAAP5KZbvGQurUNmFQB1RjhZpS4BANONQcsgqXxmjvSYdbmUvT5VCw5hzvam0ZIO0sJzjNP7ilxgfvu11MWKHGZkz6Xq3CRLsF11vbVdEl09HfGlzTPXYwGQZ/XOX2pqw2MhfuAlE4a
 as/m8zQE
 /PcMZXgGjU06yE5A96ZwxzKI8JeaUuFSQjTGkXtkGuqFvE0KmRm8nr3AxOnh6K8IIBJW5dWvgzjc3kMgey5Fh1VMLD/OHAyvkq0fojsCUOH0ceEP2pAowVzRNCf+Ssgb9U0tdXRk+vlR67gRtNOf0wjzeGCuIsKA6e/giMwmeQ23AnLUgI9W+VtYZkdSsb54NYq5rmQiF4et6hLplm9vM5pszgcZa0Rgd/dnol+NoZB9MuhUwEg62Ge8LmfbsIxppAgrAMCkgMNAmBO/TN+NntQStE/8B6vNTHLY2KbOkU/e+adMMSHy7vMZwovwHXvlXB+S2b/YWf5T4zjHr2pei/bklhPuxfXgx9rs1CxBA+l6wYLDbuyW7P5dH7j5n1BkZWUzULv8OMkQ1AHrJ2AD7buaYUHYwUSUM8oTbOSl1fAhT0LAh0savOxGq9GVkWyPt0zcw8G7mVvQ/tDuSG5pEIZPrNZ73VBYLbU9ccegtpzIZyPN4fphq8GTt98lsvbiaAZYm4koOqDHCQfgrm5M/01oanpTVv2lGfg1CRKs2+jeMyvh8yDePsgBnvU7CVZLh0FiqyvS+ONMrSGPspk6NbKd9+98uczFhuSsL2ZTmEGc4W/WmqKoy1ZXSnW6pKcIl5dZuzfjzM5c7Kz/dPa1p/BCsfdZ7M1OIioYsNFiRrFuhYHaYq1aCjAU76RwJOhHI7oEfJ94ZOsQgJPdRa7ojMfYu0Tzfg9waUjuhANVNqdjPYyMwOFXHW1lwXpwtGz3bTjX7O2XDZoBIHrfzIokXA/WcBa6Xz12ObxUgFLGf/nKBj5GYBEHGc/DxqSF8EQIWM9m+l1hkL3/iCAtht43jlwdGU4j5vHIUB92R
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 32 potential
issues to consider:
- [Critical] mm: partial_meta_fault() overwrites non-present PTEs
  without pte_none() check
- [Critical] mm: UAF write via uncounted pte_page->__folio_index in
  clear_partial_huge_pmd_lock()
- [Critical] mm: unlocked PMD RMW in madvise_free_pte_range() causes UAF
  and PMD corruption
- [Critical] mm: pmd_partial_thp() collides with x86_64 PMD migration
  entries
- [High] mm: partial THP fault paths bypass VMA, userfaultfd, and
  OOM-reaper checks
- [High] mm: SWP_THP_PARTIAL_NUM undefined when CONFIG_DEVICE_PRIVATE is
  enabled
- [High] mm: CONFIG_PARTIAL_THP lacks arch deps and breaks 32-bit x86
  builds and PAE
- [High] mm: CONFIG_PARTIAL_THP functions nested inside
  CONFIG_ARCH_HAS_PMD_SOFTLEAVES
- [High] mm: partial_meta_fault() races on *vmf->pmd and calls rmap add
  without folio_lock
- [High] mm: create_partial_huge_pmd() returns 0 unmapped and skips
  uffd/oom checks
- [High] mm: split_partial_thp_pmd() ignores split errors and mishandles
  split VMAs/PTEs
- [High] mm: reusing tail page ->private leaks 2MB folios and corrupts
  split subpages
- [High] mm: do_numa_page() unconditionally disables AutoNUMA for all
  2MB PTE folios
- [High] mm: partial MADV_FREE strands pte0 and breaks
  split/reclaim/migration
- [High] mm: partial_meta_fault() overwrites non-present PTEs at index
  !=3D 0
- [High] mm: mremap() relocation of SWP_THP_PARTIAL_FLAG causes infinite
  fault loop
- [High] mm: page_vma_mapped_walk() ignores SWP_THP_PARTIAL_FLAG,
  pinning partial THPs
- [Medium] mm: SWP_THP_PARTIAL_FLAG missing from softleaf_type() and
  softleaf_has_pfn()
- [Medium] mm: create_partial_huge_pmd() misuses __folio_index with
  int-conversion error
- [Medium] mm: CONFIG_PARTIAL_THP Kconfig default fails to enable
  partial mode at boot
- [Medium] mm: -Werror build failures in partial THP helpers and rmap
  init
- [Medium] mm: partial_alloc_folio() omits folio_memcg_alloc_deferred()
  after charging
- [Medium] mm: create_partial_huge_pmd() mlocks unmapped 2MB folio,
  leaking NR_MLOCK
- [Medium] mm: partial_alloc_folio() uses __GFP_ZERO instead of
  folio_zero_user()
- [Medium] mm: spurious WARN_ON_ONCE in do_swap_page() and incomplete
  softleaf support
- [Medium] mm: copy_pmd_range() splits every partial THP on fork(),
  hurting latency
- [Medium] mm: lockless *pmd reads of pmd_partial_thp() cause data races
  and PAE tearing
- [Medium] mm: PG_partial_thp leaks past __split_folio_to_order() and
  misses free check
- [Medium] mm: folio_add_new_anon_rmap_pte_partial() breaks
  NO_PAGE_MAPCOUNT and DROPPABLE
- [Low] mm: unused variable/macro, dead helpers, and missing prototypes
  in partial THP
- [Low] mm: zap_partial_thp_pmd() and clear_partial_huge_pmd_lock()
  truncate addr to int
- [Low] mm: partial THP uses page_address() on user PTE tables, unsafe
  under HIGHPTE
--

commit 3de55b89c89ae692be831523c1f64e6771986170
Author: Olice Zou <zoucaox@gmail.com>

mm: thp: partial: add partial large folio fault and huge pmd transfer

This commit adds partial THP page fault handling that preallocates a 2MB
compound folio on the first write fault, marks the PMD with _PAGE_PARTIAL_T=
HP
and a pte0 placeholder swap entry, and maps individual subpages via PTEs on
subsequent faults.  It also hooks partial THP handling into fork, zap,
madvise(MADV_FREE), swap fault, and NUMA fault paths.

> diff --git a/include/linux/huge_mm.h b/include/linux/huge_mm.h
> index f24a8bf8ceb38..eac7e1f7ee255 100644
> --- a/include/linux/huge_mm.h
> +++ b/include/linux/huge_mm.h
> @@ -348,6 +348,27 @@ unsigned long thp_vma_allowable_orders(struct vm_are=
a_struct *vma,
>  	return __thp_vma_allowable_orders(vma, vm_flags, type, orders);
>  }
> =20
> +#ifdef CONFIG_PARTIAL_THP
> +extern int zap_partial_thp_pmd(struct mm_struct *mm, struct vm_area_stru=
ct *vma,
> +			pmd_t *pmd, unsigned long addr);
> +extern vm_fault_t create_partial_huge_pmd(struct vm_fault *vmf);
> +extern vm_fault_t partial_meta_fault(struct vm_fault *vmf, bool is_swap);
> +extern void split_partial_thp_pmd(struct mm_struct *mm, struct vm_area_s=
truct *vma,
> +			   pmd_t *pmd, unsigned long addr);
> +extern int clear_partial_huge_pmd_lock(struct mm_struct *mm, struct vm_a=
rea_struct *vma,
> +		 pmd_t *pmd, unsigned long addr, bool locked);
> +static inline bool thp_partial_vma_allowable(struct vm_area_struct *vma,
> +				       vm_flags_t vm_flags,
> +				       unsigned long tva_flags,
> +				       unsigned long orders)
> +{
> +	if (!vma_is_anonymous(vma))
> +		return 0;
> +
> +	return test_bit(TRANSPARENT_HUGEPAGE_PARTIAL_MAPPED_FLAG, &transparent_=
hugepage_flags);
> +}
> +#endif

[Severity: High]
Does thp_partial_vma_allowable() bypass the standard VMA, userfaultfd, and
OOM-reaper checks?

Unlike __thp_vma_allowable_orders(), thp_partial_vma_allowable() ignores
vm_flags and never checks vma_thp_disabled(), thp_disabled_by_hw(),
!vma->vm_mm, or vma_is_temporary_stack(), so MADV_NOHUGEPAGE and
prctl(PR_SET_THP_DISABLE) are ignored.  Because vma_is_anonymous() only tes=
ts
!vma->vm_ops, a VM_SHARED VMA without vm_ops also passes and receives an
anonymous 2MB folio instead of VM_FAULT_SIGBUS.

In addition, neither create_partial_huge_pmd() nor partial_meta_fault() che=
cks
check_stable_address_space() or userfaultfd_missing()/userfaultfd_wp(), whi=
ch
breaks userfaultfd delivery and lets OOM-reaped processes keep mapping 2MB
folios.

> diff --git a/include/linux/page-flags.h b/include/linux/page-flags.h
> index a1580df86e005..04ab1f56800b0 100644
> --- a/include/linux/page-flags.h
> +++ b/include/linux/page-flags.h

[ ... ]

> @@ -1172,6 +1180,11 @@ static __always_inline void __ClearPageAnonExclusi=
ve(struct page *page)
>  #define __PG_MLOCKED		0
>  #endif
> =20
> +#ifdef CONFIG_PARTIAL_THP
> +#define __PG_PARTIAL_THP	(1UL << PG_partial_thp)
> +#else
> +#define __PG_PARTIAL_THP 0
> +#endif
>  /*
>   * Flags checked when a page is freed.  Pages being freed should not have
>   * these flags set.  If they are, there is a problem.

[Severity: Medium]
Can PG_partial_thp leak past __split_folio_to_order() and miss
PAGE_FLAGS_CHECK_AT_FREE?

Once pte0 is faulted present, try_to_unmap() can move a partial THP folio i=
nto
swapcache without clearing PG_partial_thp.  If __folio_freeze_split_anon()
then splits that unmapped folio, __split_folio_to_order() preserves all head
flags on the first order-0 folio, leaving PG_partial_thp set.  Because
__PG_PARTIAL_THP is not included in PAGE_FLAGS_CHECK_AT_FREE, freeing that
folio goes undetected until PAGE_FLAGS_CHECK_AT_PREP hits bad_page() on reu=
se.

[Severity: Low]
__PG_PARTIAL_THP is defined here but never added to PAGE_FLAGS_CHECK_AT_FREE
or referenced anywhere else in the series.  Similarly,
partial_thp_set_pgtable() and partial_thp_get_pgtable() in mm/huge_memory.c
are unused dead helpers, partial_thp_faulted_sub() returns a void expressio=
n,
partial_thp_dec_faulted()/partial_thp_faulted_count()/partial_thp_faulted_s=
ub()
lack header prototypes in this patch (added later in commit "mm: thp: parti=
al:
support transfer to huge pmd"), and folio_add_new_anon_rmap_pte_partial() in
mm/rmap.c sets an unused variable nr and takes an unused page_address
parameter.

> diff --git a/mm/huge_memory.c b/mm/huge_memory.c
> index bac80f0efdccc..dcc5c5df69cfa 100644
> --- a/mm/huge_memory.c
> +++ b/mm/huge_memory.c
> @@ -5394,4 +5394,540 @@ void remove_migration_pmd(struct page_vma_mapped_=
walk *pvmw, struct folio *folio
>  	update_mmu_cache_pmd(vma, address, pvmw->pmd);
>  	trace_remove_migration_pmd(address, pmd_val(pmde));
>  }
> +#ifdef CONFIG_PARTIAL_THP

[Severity: High]
Is this #ifdef CONFIG_PARTIAL_THP block accidentally nested inside
#ifdef CONFIG_ARCH_HAS_PMD_SOFTLEAVES?

The enclosing #ifdef CONFIG_ARCH_HAS_PMD_SOFTLEAVES does not end until the
closing #endif at the bottom of mm/huge_memory.c, whereas callers in
mm/memory.c and mm/madvise.c are guarded only by CONFIG_PARTIAL_THP.  Whene=
ver
CONFIG_PARTIAL_THP=3Dy and CONFIG_ARCH_HAS_PMD_SOFTLEAVES=3Dn (including x8=
6-32
PAE with THP), the kernel fails to link with undefined references to
zap_partial_thp_pmd(), create_partial_huge_pmd(), partial_meta_fault(),
split_partial_thp_pmd(), and clear_partial_huge_pmd_lock().

[Severity: High]
Does CONFIG_PARTIAL_THP break non-x86 builds and 32-bit x86 builds/PAE?

config PARTIAL_THP in mm/Kconfig has no architecture or 64-bit dependency, =
yet
pmd_partial_thp(), pmd_clear_partial(), and pmd_populate_partialthp() are
implemented only under arch/x86.  On x86-32 non-PAE, _PAGE_PARTIAL_THP shif=
ts
a 32-bit pteval_t by _PAGE_BIT_SOFTW4 (57), and on x86-32 PAE,
pmd_partial_thp() returns 32-bit unsigned long, silently truncating bit 57 =
to
0 and breaking all partial THP detection.

[Severity: Medium]
Does selecting CONFIG_PARTIAL_THP in mm/Kconfig fail to enable partial mode=
 at
boot?

config PARTIAL_THP is placed inside the "Transparent Hugepage Support sysfs
defaults" choice in mm/Kconfig, so kernels defaulting to always, madvise, or
never cannot compile in partial THP support.  At the same time,
transparent_hugepage_flags in mm/huge_memory.c never sets
TRANSPARENT_HUGEPAGE_PARTIAL_MAPPED_FLAG under #ifdef CONFIG_PARTIAL_THP, so
a kernel built with CONFIG_PARTIAL_THP=3Dy boots in "never" mode.

Also, partial_thp_set_pgtable() and partial_thp_get_pgtable() have no calle=
rs,
and this commit's subject claims huge PMD transfer even though transfer log=
ic
is only added later in commit "mm: thp: partial: support transfer to huge p=
md".

> +#define PARTIAL_THP_PGTABLE_PAGE_IDX	5
> +
> +static inline void partial_thp_set_pgtable(struct folio *folio, pgtable_=
t pgtable)
> +{
> +	folio_page(folio, PARTIAL_THP_PGTABLE_PAGE_IDX)->private =3D (unsigned =
long)pgtable;
> +}
> +
> +static inline pgtable_t partial_thp_get_pgtable(struct folio *folio)
> +{
> +	return (pgtable_t)(folio_page(folio, PARTIAL_THP_PGTABLE_PAGE_IDX)->pri=
vate);
> +}
> +
> +/*
> + * PTE-fault counter for partial THP folios.
> + *
> + * We store the count of PTE-faulted pages in folio_page(folio, 4)->priv=
ate.
> + * This tail page field is initialized to 0 by prep_compound_tail() and =
not
> + * checked on free, making it safe for reuse as metadata.
> + */
> +#define PARTIAL_THP_META_PAGE_IDX	4
> +
> +static inline atomic_long_t *partial_thp_faulted_ptr(struct folio *folio)
> +{
> +	return (atomic_long_t *)&folio_page(folio, PARTIAL_THP_META_PAGE_IDX)->=
private;
> +}

[Severity: High]
Does storing partial THP metadata in tail pages 4 and 5 ->private leak 2MB
folios on free and corrupt split subpages?

Contrary to the comment, __free_pages_prepare() in mm/page_alloc.c checks
tail_page->private when check_pages_enabled is active:

mm/page_alloc.c:__free_pages_prepare() {
    ...
			if (tail_page->private) {
				bad_page(tail_page, "nonzero private");
				bad++;
				continue;
			}
    ...
}

A non-zero tail_page->private causes __free_pages_prepare() to reject and
permanently leak the entire 2MB folio.  During folio split,
__split_folio_to_order() also warns via
VM_WARN_ON_ONCE_PAGE(new_folio->private, new_head) and leaves a stale
non-zero private/swap value on order-0 subpage 4; none of the promotion,
split, or teardown paths clear it once commit "mm: thp: partial: support
transfer to huge pmd" starts incrementing the counter.

[ ... ]

> +void partial_thp_dec_faulted(struct folio *folio)
> +{
> +	atomic_long_dec(partial_thp_faulted_ptr(folio));
> +}
> +
> +long partial_thp_faulted_count(struct folio *folio)
> +{
> +	return atomic_long_read(partial_thp_faulted_ptr(folio));
> +}
> +
> +void partial_thp_faulted_sub(long val, struct folio *folio)
> +{
> +	return atomic_long_sub(val, partial_thp_faulted_ptr(folio));
> +}

[Severity: Medium]
Do these helpers and folio_add_new_anon_rmap_pte_partial() break
CONFIG_WERROR=3Dy builds?

partial_thp_dec_faulted(), partial_thp_faulted_count(), and
partial_thp_faulted_sub() have external linkage with no header prototypes in
this patch (-Wmissing-prototypes; prototypes are added later in commit "mm:
thp: partial: support transfer to huge pmd"), partial_thp_faulted_sub()
returns a void expression, and folio_add_new_anon_rmap_pte_partial() in
mm/rmap.c assigns nr =3D folio_nr_pages(folio) without reading it
(-Wunused-but-set-variable).

[ ... ]

> +void split_partial_thp_pmd(struct mm_struct *mm, struct vm_area_struct *=
vma,
> +			   pmd_t *pmd, unsigned long addr)
> +{
> +	unsigned long pmd_start =3D addr & HPAGE_PMD_MASK;

[ ... ]

> +			folio_remove_rmap_pte(folio, page, vma);
> +			pte_clear(mm, pmd_start, pte_base);
> +			/* Drop the alloc ref held by the swap entry */
> +			folio_put(folio);
> +		}
> +	}
> +
> +	/* If pte0 was already present, find folio from it */
> +	if (!folio && pte_present(pte0_val)) {
> +		folio =3D page_folio(pfn_to_page(pte_pfn(pte0_val)));
> +		folio_get(folio);
> +	}
> +
> +	/* Try to find folio from any present PTE if still not found */
> +	if (!folio) {
> +		int i;
> +
> +		for (i =3D 1; i < HPAGE_PMD_NR; i++) {
> +			pte_t val =3D ptep_get(pte_base + i);
> +
> +			if (pte_present(val)) {
> +				folio =3D page_folio(pfn_to_page(pte_pfn(val)));
> +				folio_get(folio);
> +				break;
> +			}
> +		}
> +	}

[ ... ]

> +	folio_lock(folio);
> +	if (folio_test_large(folio))
> +		split_huge_page_to_list_to_order(&folio->page, NULL, 0);
> +	folio_unlock(folio);
> +	folio_put(folio);
> +}

[Severity: High]
Can split_partial_thp_pmd() corrupt a split VMA's pte0, miss the 2MB folio,
or silently fail to split it?

Because mprotect() splits a 2MB VMA without clearing _PAGE_PARTIAL_THP,
copy_pmd_range() can call split_partial_thp_pmd() on the upper VMA with
vma->vm_start > pmd_start; clearing pte0 at pmd_start then corrupts the low=
er
VMA and passes the wrong vma to folio_remove_rmap_pte().

In addition, the lookup uses pfn_to_page(pte_pfn()) without vm_normal_page()
(unsafe on special PTEs such as ZERO_PAGE) and breaks on the first present
PTE, so an order-0 folio at an earlier index causes !folio_test_large(folio)
to return early without splitting the 2MB partial THP folio.  Finally, the
error return of split_huge_page_to_list_to_order() is ignored, leaving pinn=
ed
folios unsplit.

[ ... ]

> +int zap_partial_thp_pmd(struct mm_struct *mm, struct vm_area_struct *vma,
> +			pmd_t *pmd, unsigned long addr)

[Severity: Low]
Both zap_partial_thp_pmd() and clear_partial_huge_pmd_lock() are declared to
return int while returning unsigned long addr, truncating 64-bit virtual
addresses to 32-bit int.  Since all callers ignore the return value, should
they return void instead?

[ ... ]

> +	/* Walk the detached PTE table and unmap everything */
> +	pte_base =3D (pte_t *)page_address(pgtable);
> +
> +	for (i =3D 0; i < HPAGE_PMD_NR; i++) {
> +		pte_t pte_val =3D pte_base[i];

[Severity: Low]
Is calling page_address() directly on user PTE page tables here and in
create_partial_huge_pmd() safe under CONFIG_HIGHPTE?

Highmem PTE pages have no permanent linear mapping, so page_address() retur=
ns
NULL under CONFIG_HIGHPTE; generic mm code must use kmap_local_page() and
kunmap_local() or restrict CONFIG_PARTIAL_THP to !HIGHPTE / X86_64.

[ ... ]

> +	if (pmd_partial_thp(*pmd)) {
> +		struct folio *folio;
> +		struct page *pte_page =3D pmd_page(*pmd);
> +		pmd_t entry =3D pmd_clear_partial(*pmd);
> +
> +		folio =3D (struct folio *)(pte_page->__folio_index);
> +		folio_clear_partial_thp(folio);
> +		set_pmd_at(mm, pmd_start, pmd, entry);
> +	}

[Severity: Critical]
Can clear_partial_huge_pmd_lock() perform a use-after-free atomic write to
folio->flags via pte_page->__folio_index?

create_partial_huge_pmd() stores a raw, uncounted folio pointer in
new_pte->__folio_index.  Once page 0 is faulted present, reclaim
(MADV_PAGEOUT), migration, split, or zap can unmap and free the 2MB folio
without clearing _PAGE_PARTIAL_THP on *pmd or clearing
pte_page->__folio_index.  partial_meta_fault() even calls
clear_partial_huge_pmd_lock() right after observing pte_none(pte0), where
folio_clear_partial_thp(folio) executes an atomic clear_bit on freed or
reallocated struct page flags without holding pte_lock or a folio reference.

[ ... ]

> +	if (!pmd_partial_thp(*vmf->pmd)) {
> +		if (is_swap) {
> +			swp_entry_t entry;
> +			pte_t old_pte =3D ptep_get(pte_base);
> +
> +			if (!pte_same(old_pte, vmf->orig_pte))
> +				goto swap_clear;

[Severity: High]
Can mremap() relocating a SWP_THP_PARTIAL_FLAG entry cause an infinite page
fault loop?

If a process creates a partial THP (SWP_THP_PARTIAL_FLAG at base), calls
madvise(base + PAGE_SIZE, PAGE_SIZE, MADV_FREE) (clearing _PAGE_PARTIAL_THP
without clearing pte0), and then calls mremap() to move base to a
non-2MB-aligned address, move_ptes() copies the SWP_THP_PARTIAL_FLAG entry =
to
a non-zero PTE index.  Faulting that address enters
partial_meta_fault(vmf, true) with !pmd_partial_thp(*vmf->pmd), which reads
ptep_get(pte_base) instead of pte_base + index, fails pte_same(), and retur=
ns
0 without clearing the swap entry, livelocking in an infinite fault loop.

In this patch alone (before commit "mm: thp: partial: fix some pte leaks of
partial folio" adds split_partial_thp_pmd() in move_page_tables()),
move_normal_pmd() also strips _PAGE_PARTIAL_THP while leaving PG_partial_thp
and pte0 intact, and moving a 4KB sub-range out of an active partial PMD le=
ts
a subsequent MAP_FIXED VMA fault into partial_meta_fault() with a NULL
vma->anon_vma.

[Severity: High]
Does partial_meta_fault() race on *vmf->pmd and violate folio_lock()
requirements for folio_add_anon_rmap_pte()?

partial_meta_fault() checks !pmd_partial_thp(*vmf->pmd) under pte_lock with=
out
holding pmd_lock, racing against clear_partial_huge_pmd_lock().  It also ca=
lls
folio_add_anon_rmap_pte(folio, page, vma, vmf->address, RMAP_EXCLUSIVE)
without holding folio_lock(folio), racing with reclaim, migration, or split:

CPU0 (reclaim / migration / split)    CPU1 (partial_meta_fault)
folio_lock(folio)
  pte_offset_map_lock()
  replace pte[i] with migration/swap
  pte_unmap_unlock()
                                      pte_offset_map_lock()
                                      folio =3D page_folio(pte0)
                                      folio_get(folio)
                                      folio_add_anon_rmap_pte() <-- unlocked
                                      set_pte_at()              <-- live PTE
  copy / free / split folio           userspace writes concurrently

This can corrupt rmap/refcounts and allow concurrent userspace writes while=
 a
folio is being migrated, swapped out, or split.

> +	/* Target PTE already present =E2=80=94 nothing to do */
> +	if (pte_present(ptep_get(pte_base + index))) {
> +		pte_unmap_unlock(pte_base, ptl);
> +		return 0;
> +	}

[ ... ]

> +	/*
> +	 * For index =3D=3D 0: pte0 swap entry =E2=86=92 present PTE (reuse all=
oc ref).
> +	 * For index !=3D 0: target PTE already verified none above.
> +	 */
> +	if (index =3D=3D 0)
> +		goto map_page;
> +
> +	/* Take a mapping ref for the new PTE */
> +	folio_get(folio);
> +
> +map_page:
> +	page =3D folio_page(folio, index);
> +	index_pte =3D pte_base + index;
> +	entry =3D mk_pte(page, vma->vm_page_prot);
> +	entry =3D pte_sw_mkyoung(entry);
> +	if (vma->vm_flags & VM_WRITE)
> +		entry =3D pte_mkwrite(pte_mkdirty(entry), vma);
> +
> +	/*
> +	 * For index =3D=3D 0: rmap was already added in create_partial_huge_pmd
> +	 * via folio_add_new_anon_rmap_pte_partial(). Skip to avoid double rmap.
> +	 */
> +	if (index !=3D 0)
> +		folio_add_anon_rmap_pte(folio, page, vma, vmf->address,
> +					RMAP_EXCLUSIVE);
> +	set_pte_at(vma->vm_mm, vmf->address, index_pte, entry);

[Severity: Critical]
Does partial_meta_fault() overwrite non-present PTEs at index !=3D 0 becaus=
e it
never checks pte_none()?

Despite the comment saying the target PTE was verified none, only
pte_present() is checked.  If pte_base[index] holds an active migration ent=
ry,
a PTE_MARKER_GUARD entry (guard_install_pmd_entry() only checks
pmd_trans_huge()), a swap entry, a hwpoison entry, or a uffd-wp marker,
partial_meta_fault() unconditionally overwrites it with a writable present
PTE.  Overwriting a migration entry maps a migrating or freed folio without
waiting (use-after-free / data corruption), and overwriting PTE_MARKER_GUARD
turns a guard page into writable memory instead of delivering SIGSEGV.

Note that the separate present-PTE infinite fault loop in this patch (when
returning 0 on a read-only or protnone PTE) is fixed later in commit "mm: t=
hp:
partial: fix some pte leaks of partial folio", but the missing pte_none()
check for index !=3D 0 remains.

[ ... ]

> +static struct folio *partial_alloc_folio(struct vm_area_struct *vma,
> +					unsigned long address)
> +{
> +	gfp_t gfp;
> +	struct folio *folio;
> +
> +	gfp =3D vma_thp_gfp_mask(vma) | __GFP_NORETRY | __GFP_NOWARN \
> +				| __GFP_ZERO;
> +	folio =3D vma_alloc_folio(gfp, HPAGE_PMD_ORDER, vma,
> +				address & HPAGE_PMD_MASK);
> +	if (!folio)
> +		return NULL;
> +
> +	if (mem_cgroup_charge(folio, vma->vm_mm, gfp)) {
> +		folio_put(folio);
> +		return NULL;
> +	}
> +
> +	__folio_mark_uptodate(folio);

[Severity: Medium]
Should partial_alloc_folio() zero the folio via user_alloc_needs_zeroing() =
and
folio_zero_user(folio, address) instead of passing __GFP_ZERO?

Passing __GFP_ZERO bypasses clear_user_highpage() on cache-aliasing
architectures, zeroes all 2MB sequentially from subpage 0 (evicting the
faulting subpage from L1/L2 cache unlike vma_alloc_anon_folio_pmd()), and
zeroes even under init_on_alloc.  The kernel-doc above partial_alloc_folio()
also inaccurately describes allocating a per-folio partial_meta bitmap that
does not exist.

[Severity: Medium]
Does partial_alloc_folio() need folio_memcg_alloc_deferred(folio) after
mem_cgroup_charge()?

Without allocating the per-memcg deferred-split list_lru slot here,
deferred_split_folio() (called on subpage unmap, and unconditionally on eve=
ry
partial THP creation once commit "mm: thp: partial: support deferred split =
of
partial huge" is applied) hits VM_WARN_ON(!css_is_dying(&(*memcg)->css)) in
lock_list_lru_of_memcg() and reparents the folio to parent_mem_cgroup.

[ ... ]

> +	folio_add_new_anon_rmap_pte_partial(folio, page, vma,
> +						pmd_start, pmd_start);
> +	folio_add_lru_vma(folio, vma);
> +
> +
> +	swp_entry =3D make_thp_partial_private_entry(page_to_pfn(page));

[Severity: Medium]
Can folio_add_lru_vma() here leak 512 pages of NR_MLOCK on VM_LOCKED VMAs?

When VM_LOCKED is set, folio_add_lru_vma() calls mlock_new_folio() and marks
the 2MB folio PG_mlocked while zero present PTEs exist.  If munlock() runs
before any PTE is faulted present, mlock_pte_range() skips non-present pte0
and clears VMA_LOCKED_MASK without munlocking the folio, leaving PG_mlocked
set and leaking 512 pages in NR_MLOCK even after the VMA is unmapped.

[Severity: High]
Does enabling CONFIG_DEVICE_PRIVATE break compilation of
make_thp_partial_private_entry() and all users of MAX_SWAPFILES?

In include/linux/swap.h (from commit "mm: thp: add PARTIAL_THP base operati=
on
and configuration"), SWP_THP_PARTIAL_NUM and SWP_THP_PARTIAL_FLAG are nested
inside the #else branch of #ifdef CONFIG_DEVICE_PRIVATE, while MAX_SWAPFILES
and SWP_PTE_MARKER expand SWP_THP_PARTIAL_NUM unconditionally.  Moving the
#ifdef CONFIG_PARTIAL_THP block outside #ifdef CONFIG_DEVICE_PRIVATE and
adding SWP_DEVICE_NUM to SWP_THP_PARTIAL_FLAG avoids both the build failure
and a swap-type collision with SWP_DEVICE_*.

[ ... ]

> +	new_pte->__folio_index =3D (void *)folio;
> +	mm_inc_nr_ptes(mm);
> +	smp_wmb(); /* make pte0 write visible before PMD */
> +	pmd_populate_partialthp(mm, vmf->pmd, new_pte);
> +
> +	spin_unlock(vmf->ptl);
> +
> +	return 0;

[Severity: Medium]
Does assigning (void *)folio to new_pte->__folio_index fail to compile under
-Werror=3Dint-conversion and violate struct ptdesc field ownership?

struct page::__folio_index has integer type pgoff_t, so this breaks
compilation of this patch and git bisect (the cast is changed later in comm=
it
"mm: thp: partial: support transfer to huge pmd").  More fundamentally, new=
_pte
is a page-table page where __folio_index aliases struct ptdesc's
pt_index/pt_mm/pt_frag_refcount/pt_share_count union, assumes pgtable_t is
struct page *, and is never cleared before pte_free().

[Severity: High]
Does returning 0 from create_partial_huge_pmd() without mapping vmf->address
break the handle_mm_fault() contract?

__handle_mm_fault() returns this 0 directly while vmf->address is still
unmapped.  Callers like fixup_user_fault() -> fault_in_safe_writeable() ass=
ume
a 0 return mapped the page and advance past the unmapped address, and normal
userspace writes always take a second hardware page fault just to map the
first 4KB page.  create_partial_huge_pmd() and partial_meta_fault() also om=
it
check_stable_address_space() and userfaultfd_missing().

> diff --git a/mm/madvise.c b/mm/madvise.c
> index ebb4ce7daf6cb..622b77df2690a 100644
> --- a/mm/madvise.c
> +++ b/mm/madvise.c
> @@ -713,6 +713,11 @@ static int madvise_free_pte_range(pmd_t *pmd, unsign=
ed long addr,
>  		if (madvise_free_huge_pmd(tlb, vma, pmd, addr, next))
>  			return 0;
> =20
> +#ifdef CONFIG_PARTIAL_THP
> +	if (pmd_partial_thp(*pmd))
> +		clear_partial_huge_pmd_lock(mm, vma, pmd, addr, true);
> +#endif

[Severity: Critical]
Does passing locked=3Dtrue to clear_partial_huge_pmd_lock() here cause a
use-after-free and PMD corruption?

madvise_free_pte_range() runs under VMA/mmap read lock without holding
pmd_lock, so locked=3Dtrue skips pmd_lock() and races with concurrent
MADV_DONTNEED:

CPU0 (MADV_FREE)                      CPU1 (MADV_DONTNEED)
madvise_free_pte_range()
  clear_partial_huge_pmd_lock(..., true)
    read *pmd, load pte_page, folio
                                      zap_partial_thp_pmd()
                                        pmd_lock()
                                        pmd_clear(pmd)
                                        spin_unlock(ptl)
                                        unmap & free folio
                                        pte_free(mm, pgtable)
    folio_clear_partial_thp(folio)    <-- use-after-free write
    set_pmd_at(mm, ..., entry)        <-- installs freed pgtable PFN

After commit "mm: thp: partial: support transfer to huge pmd", this unlocked
write also races with partial_meta_transfer_huge(), overwriting a newly
promoted huge PMD with a deposited cleared PTE table.

[Severity: Critical]
Does pmd_partial_thp(*pmd) falsely match x86_64 PMD migration entries here
and in handle_pte_fault()?

On x86_64, _PAGE_PARTIAL_THP is bit 57, and pmd_partial_thp() does not check
pmd_present(pmd).  Non-present x86_64 PMD migration and device-private entr=
ies
store the bitwise-inverted PFN in bits 9..58, so bit 57 is 1 for every
physical address below 1 EB.  Because pmd_trans_huge(*pmd) is false for PMD
migration entries, madvise_free_pte_range() calls
clear_partial_huge_pmd_lock() even when partial THP mode is disabled, where
pmd_page(*pmd) decodes the inverted PFN into an out-of-bounds vmemmap read,=
 a
wild atomic bit-clear in folio_clear_partial_thp(), and a corrupted migrati=
on
entry PFN.

[Severity: High]
Does partial-range MADV_FREE strand pte0 and make the 2MB folio permanently
unsplitable and unreclaimable?

When MADV_FREE targets [addr, end) with addr > pmd_start,
clear_partial_huge_pmd_lock() clears _PAGE_PARTIAL_THP and PG_partial_thp,
while the PTE loop starts at addr and never clears pte0's SWP_THP_PARTIAL_F=
LAG
entry.  Because map_pte() and check_pte() in mm/page_vma_mapped.c do not
recognize softleaf_is_thp_partial(), split_folio() in this loop fails with
-EAGAIN, and try_to_unmap()/try_to_migrate() cannot unmap pte0 (and clearing
PG_partial_thp also prevents commit "mm: thp: partial: support deferred spl=
it
of partial huge"'s unmap_folio() check from setting TTU_SPLIT_PARTIAL_PMD).

> diff --git a/mm/memory.c b/mm/memory.c
> index 7d09749c26761..2237462f2c9bc 100644
> --- a/mm/memory.c
> +++ b/mm/memory.c

[ ... ]

> @@ -1465,6 +1483,12 @@ copy_pmd_range(struct vm_area_struct *dst_vma, str=
uct vm_area_struct *src_vma,
>  				continue;
>  			/* fall through */
>  		}
> +
> +#ifdef CONFIG_PARTIAL_THP
> +		if (pmd_partial_thp(*src_pmd))
> +			split_partial_thp_pmd(src_mm, src_vma, src_pmd, addr);
> +#endif

[Severity: Medium]
Will unconditionally splitting every partial THP in copy_pmd_range() cause
severe fork() latency regressions?

Each partial THP PMD synchronously runs split_huge_page_to_list_to_order(),
taking anon_vma_lock_write(), flushing TLBs per PMD, taking IRQ-disabled
lruvec_lock to splice 511 order-0 folios onto the LRU, defeating large-folio
PTE batching in copy_present_ptes(), and permanently destroying 2MB folio
contiguity in the parent even for fork() + execve().

[ ... ]

> @@ -1901,6 +1925,24 @@ static inline int zap_nonpresent_ptes(struct mmu_g=
ather *tlb,
>  		   softleaf_is_poison_marker(entry)) {
>  		if (!should_zap_cows(details))
>  			return 1;
> +#ifdef CONFIG_PARTIAL_THP
> +	} else if (softleaf_is_thp_partial(entry)) {
> +		/*
> +		 * pte0 placeholder of a partial THP. The PMD partial flag
> +		 * was already cleared by clear_partial_huge_pmd_lock() in
> +		 * zap_pmd_range(), so the swap entry now reaches the generic
> +		 * zap path. Drop the rmap and the allocation reference that
> +		 * create_partial_huge_pmd() took for page 0. No rss update:
> +		 * pte0 is never accounted in MM_ANONPAGES.
> +		 */
> +		struct page *page =3D softleaf_to_page(entry);
> +		struct folio *folio =3D page_folio(page);
> +
> +		if (!should_zap_folio(details, folio))
> +			return 1;
> +		folio_remove_rmap_pte(folio, page, vma);
> +		folio_put(folio);
> +#endif

[Severity: Medium]
Does passing SWP_THP_PARTIAL_FLAG entries to softleaf_is_*() and
softleaf_to_page() trigger VM_WARN_ON_ONCE under CONFIG_DEBUG_VM?

include/linux/leafops.h was not updated for SWP_THP_PARTIAL_FLAG:
softleaf_type() has no case for it (firing VM_WARN_ON_ONCE(1) and returning
SOFTLEAF_NONE on every softleaf_is_*() check), and softleaf_has_pfn() retur=
ns
false (firing VM_WARN_ON_ONCE(!softleaf_has_pfn(entry)) in softleaf_to_page=
()
here and in partial_meta_fault()).

[ ... ]

> @@ -5070,6 +5120,14 @@ vm_fault_t do_swap_page(struct vm_fault *vmf)
>  			}
>  		} else if (softleaf_is_hwpoison(entry)) {
>  			ret =3D VM_FAULT_HWPOISON;
> +#ifdef CONFIG_PARTIAL_THP
> +		} else if (softleaf_is_thp_partial(entry)) {
> +			ret =3D partial_meta_fault(vmf, true);
> +			if (ret) {
> +				WARN_ON_ONCE(ret);
> +				ret =3D 0;
> +			}
> +#endif

[Severity: Medium]
Can benign concurrent races trigger WARN_ON_ONCE(ret) here in do_swap_page(=
)?

When a concurrent thread clears pte0, replaces pte0 with another swap entry,
or splits the folio, partial_meta_fault(vmf, true) returns VM_FAULT_FALLBACK
without checking is_swap, firing WARN_ON_ONCE(ret).  In addition,
softleaf_is_swap() before this branch calls softleaf_type() which lacks
SWP_THP_PARTIAL_FLAG and fires VM_WARN_ON_ONCE(1).

[ ... ]

> @@ -6459,6 +6528,10 @@ static vm_fault_t do_numa_page(struct vm_fault *vm=
f)
>  	if (!folio || folio_is_zone_device(folio))
>  		goto out_map;
> =20
> +	/* Do not migrate pages belonging to a partial THP folio */
> +	if (folio_nr_pages(folio) =3D=3D HPAGE_PMD_NR)
> +		goto out_map;
> +
>  	nid =3D folio_nid(folio);
>  	nr_pages =3D folio_nr_pages(folio);

[Severity: High]
Does this unconditionally disable AutoNUMA migration and task_numa_fault()
accounting for all PTE-mapped 2MB folios, even when CONFIG_PARTIAL_THP is
disabled?

Because this check is not guarded by CONFIG_PARTIAL_THP or
folio_test_partial_thp(folio), every PTE-mapped 2MB anonymous THP, shmem, or
page-cache folio jumps to out_map before nid =3D folio_nid(folio), skipping=
 both
migration and task_numa_fault() scheduler locality accounting.

[ ... ]

> @@ -6658,6 +6731,11 @@ static vm_fault_t handle_pte_fault(struct vm_fault=
 *vmf)
>  		 */
>  		vmf->pte =3D NULL;
>  		vmf->flags &=3D ~FAULT_FLAG_ORIG_PTE_VALID;
> +#ifdef CONFIG_PARTIAL_THP
> +	} else if (pmd_partial_thp(*vmf->pmd)) {
> +		if (!partial_meta_fault(vmf, false))
> +			return 0;
> +#endif

[Severity: High]
Does routing all faults on a partial THP PMD to partial_meta_fault() before
normal non-present PTE handling clobber swap, hwpoison, uffd-wp, and guard
entries?

Inside partial_meta_fault(), non-present entries at index !=3D 0 are never
filtered by pte_none(), so faulting a swapped, migrating, hwpoisoned,
uffd-wp, or MADV_GUARD_INSTALL subpage overwrites the PTE with a writable
present mapping, leaking swap slots and bypassing guard/hwpoison protection=
s.
Commit "mm: thp: partial: fix some pte leaks of partial folio" later fixes =
the
present-PTE fault loop here, but leaves the missing pte_none() check for
non-present entries unfixed.

[Severity: Medium]
Do lockless reads of *pmd via pmd_partial_thp(*vmf->pmd) here (and in
zap_pmd_range(), do_anonymous_page(), partial_meta_fault(), and
madvise_free_pte_range()) cause data races and PAE tearing?

*pmd is concurrently modified under pmd_lock by create_partial_huge_pmd(),
clear_partial_huge_pmd_lock(), and zap_partial_thp_pmd().  Plain dereferenc=
es
without pmdp_get_lockless() trigger KCSAN data races on 64-bit and can read=
 a
torn 32-bit low/high pair on CONFIG_X86_PAE.

> diff --git a/mm/rmap.c b/mm/rmap.c
> index 038435994b99a..79ba99efb2c8a 100644
> --- a/mm/rmap.c
> +++ b/mm/rmap.c
> @@ -3202,3 +3202,57 @@ void hugetlb_add_new_anon_rmap(struct folio *folio,
>  	SetPageAnonExclusive(&folio->page);
>  }
>  #endif /* CONFIG_HUGETLB_PAGE */
> +
> +#ifdef CONFIG_PARTIAL_THP
> +void folio_add_new_anon_rmap_pte_partial(struct folio *folio,
> +		struct page *page, struct vm_area_struct *vma,
> +		unsigned long address, unsigned long page_address)
> +{
> +	int nr;
> +
> +	VM_WARN_ON_FOLIO(folio_test_hugetlb(folio), folio);
> +	VM_WARN_ON_FOLIO(!folio_test_large(folio), folio);
> +
> +	if (!folio_test_swapbacked(folio))
> +		__folio_set_swapbacked(folio);
> +	__folio_set_anon(folio, vma, address, true);
> +
> +	/*
> +	 * Initialize like a non-pmd-mappable large folio with PTE-level
> +	 * tracking, but only set mapcount for the one page being mapped.
> +	 * _entire_mapcount stays at -1 (unmapped at PMD level).
> +	 */
> +	nr =3D folio_nr_pages(folio);
> +
> +	/* Set the one page being mapped: increment from -1 to 0 */
> +	atomic_set(&page->_mapcount, 0);
> +	/* nr_pages_mapped =3D 1 (one PTE-mapped page) */
> +	atomic_set(&folio->_nr_pages_mapped, 1);
> +
> +	folio_set_large_mapcount(folio, 1, vma);
> +	SetPageAnonExclusive(page);
> +
> +	/* Account only the 1 page being mapped, not the whole folio */
> +	__folio_mod_stat(folio, 1, 0);
> +	mod_mthp_stat(folio_order(folio), MTHP_STAT_NR_ANON, 1);
> +}

[Severity: High]
Does adding rmap for page 0 while installing SWP_THP_PARTIAL_FLAG in pte0
permanently pin partial THP folios against reclaim and migration?

map_pte() and check_pte() in mm/page_vma_mapped.c only recognize present,
device-private, and device-exclusive PTEs, ignoring SWP_THP_PARTIAL_FLAG.  =
As
a result, try_to_unmap() (reclaim, MADV_PAGEOUT, memory-failure) and
try_to_migrate() (compaction, memory hot-unplug) never unmap pte0, leaving
folio_mapped(folio) true until process exit or full VMA unmap.  Even after
commit "mm: thp: partial: support deferred split of partial huge" adds
TTU_SPLIT_PARTIAL_PMD to unmap_folio(), reclaim, direct migration, and
splitting after clear_partial_huge_pmd_lock() remain broken.

[Severity: Medium]
Does folio_add_new_anon_rmap_pte_partial() leak 2MB folios and underflow
NR_ANON_MAPPED under CONFIG_NO_PAGE_MAPCOUNT, and break VM_DROPPABLE?

Under CONFIG_NO_PAGE_MAPCOUNT, __folio_remove_rmap() never decrements
page->_mapcount and subtracts folio_large_nr_pages(folio) (512) from
NR_ANON_MAPPED on final unmap.  Setting page->_mapcount =3D 0 and accountin=
g +1
here leaves page->_mapcount =3D=3D 0 on free (hitting bad_page("nonzero
mapcount") in page_expected_state() and leaking the 2MB folio) and underflo=
ws
NR_ANON_MAPPED by 511 pages per folio.  Setting PG_swapbacked without check=
ing
!(vma->vm_flags & VM_DROPPABLE) also breaks MAP_DROPPABLE semantics.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-partial-hu=
ge-v1-0-9a3fbb223444@tencent.com?part=3D2

