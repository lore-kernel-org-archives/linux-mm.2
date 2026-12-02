Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E9D88606A325
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 11:22:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CkQFTb9h
Received: by kanga.kvack.org (Postfix)
	id 074326B064E; Wed,  2 Dec 2026 06:22:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 024B56B0650; Wed,  2 Dec 2026 06:22:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E55376B0653; Wed,  2 Dec 2026 06:22:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A8E736B064E
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 06:22:31 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 0799B1C307C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 11:22:31 +0000 (UTC)
X-FDA: 85498804902.11.48104E9
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id 635B6180010
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 11:22:29 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CkQFTb9h;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796210549;
	b=XZcz4rg6QT8NoubzBuVRRDEnFO9K65rYcqirtvk+oSGonnukC4Fuz/p3K3Jk+kB1E+wKd9
	MloytVyT/xh1A0rct/QLxoRDbusQoTERys9kR1ROVo34Mpk0+kZvZErVrG3RZFqpUYhy6B
	7s14i9FOtnkOYNDAPNYXx2z3lY73psU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796210549;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FTCDNiYwVkyIQjNl9pK07FNN9NurZhWi2RlcOd/i0aY=;
	b=OCvYFEJSskpKjBoWvLRthKoEG/otdaIjHEXpv9FaV4vwZhFT3824xlFGoN2gjrm2TxjmU4
	YfsNtybh13rzzTj+7HsMTu0Gtex8LHzdWBG+VOdwp5K56Kj9k4agKYub+JXQ/XuFWo00gK
	tQVsvN6hzMC/4YdEArL9Xw+l+qzTkxE=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CkQFTb9h;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 94FC160EFD;
	Wed,  2 Dec 2026 11:22:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 428FD1F000C1;
	Wed,  2 Dec 2026 11:22:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796210548;
	bh=FTCDNiYwVkyIQjNl9pK07FNN9NurZhWi2RlcOd/i0aY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CkQFTb9hshwV9Ht/5hHfrAuEgj8W21M8F7Qg/bSwjByaszQ6Pcnp+LrvE4hoKUUv3
	 g0PM7oBWSSivxMqwD5dotIUGBcU8IDiuLw9iIAZE38z2mKUANwM3q9xLuZcOxvOQFB
	 oPYXSgVIKHAeXg4EfSN0kIiOcDWsKccLU6g/PB5dmuUfEpwkmEI+9N/9xrU0a/xZ4+
	 rubhgkYkJUguFgBXMzFBzN0mxA0s8bEKUQFne8x6/DU2KaQlupIDjKtqqM3yL+kD5k
	 tEAvp75lPTEX2tm24A1qep4/nYELpHudxnxeNeLTVnSmAmEF9BBmqLRTRcC7CqHN4r
	 FdVnvCgo3YHow==
Date: Wed, 2 Dec 2026 11:22:20 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Alexandre Ghiti <alex@ghiti.fr>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Suren Baghdasaryan <surenb@google.com>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH] mm: madvise: don't split a PMD on partial THP
 MADV_DONTNEED
Message-ID: <aw_5scncVDiSIJmU@gremlin>
References: <20261202102818.1317130-1-alex@ghiti.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202102818.1317130-1-alex@ghiti.fr>
X-Stat-Signature: jgt87bj7mu3j1s8cqfjgsccb31rwwucz
X-Rspamd-Queue-Id: 635B6180010
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796210549-198022
X-HE-Meta: U2FsdGVkX19O8QdwriiMFBx5n7NXmZnaVBP9zbdUp3yqgEB4tHrxTd+tOkOxm9A+vxaXPdt4w8VQ13OufVkRyrloEgCEWzREJ/rn5/lBFT8dN0zNaQahq9glY1GdEi6re00cIWpg00gFC20bxWhkn7VctfrumAbvd3xXEbz17jJaenr8RTeCJrDQiAPcS01le8sW8pMux+44KPKPbpE2KyKbi8B4Jqrhc9fix8aozlaxcjcfoXmGurfNplhrH3Wt9DMV2M8spaUkxjY8l5ISL2jqIXPDa6hziL4lD4enwIlNaoqe2c6/QynFHEyxW+nCXtGQ9/1A2fiTHh9Cdsi3T9QUOKY/tEYrk61Rj1warzg9iC7J2ghJJ1n3woKSHAMa+yN8rIird7w/911s0PPEup5SmDylURwfKhQ18NZoxWomDUe0L7DYJgGSITCc1mlD5JtWBIUVNEiWk+Dh/ovBRa1OSIUGyB3poOvw7t0OiEj8vsvATzTKnBBxmu4/GWie2BJdllOnEwfZ4BCaKfHW7KCBZsgDCpd4lHr0JTOdQjdgGsl9fwSs3sFtuWs2ZFzO14PKcdCRD07c8q5O2lmMWYSGmaAAQP72e2mdUlRdNezcv3YCHehOvY5aCXlc3O5ADLk54dCEQYccDsbS1jmWL+73dfHoCV68UbcNljcjp44lT2IL1beuYQD+pbMyK66yf9AjOVqbvwphIngvubWi89KAD+wK24jwtiHEoH2fbfsgUI6V6c1HB1baItzid3JNpCNVyNQRPmoKHNi28aDPiXca7LbJSXjRBPvhAYN3WOefzY7rYqSi2ggJZVtrZ8GwU/nzDhDOtT79/bMxJdyRwulSVVrKH6u128nFRtBZ8/z121yM4d5wHFiMS2EzEZM5pIh+O6ifAXZ/jPq2cUk8ZYelik/VRY1+HwnoNTMQ7CRoZHAAWDJaUbLDN16r5ZZJmNqtatXTfMpgEsQp/4Y
 ro6wfZ9s
 trl3X2Bk8SaskGsrrMDiNzxsojamyMzYG928mpNzns1pPCJWJ0wNLeR7U5jAKfXgdQtH797n9VQKj1yfZEPmertWiuOIO6IRMLnWMjMmSW2V7Gg6ECcMY8pvK7N/8LsI1SWjDUmA5k7x0gZaIFbUIZi84i/0WLnSQ6GcEUUDC2rNoVedIheh5OhCX8N4mkUB5gyv0zgZg9atTB2DBC3UUf1IKGlgssyiqdWc7UpetTufwKdsyOfovuSAeF7oCTEboECS6M56bjI+jc6UP9OlN+EDTgM5FdWZzDg4/Ftajd+rWkVpZ9rdP8opmleAEKYIOjjS1AqN/jIIIPUPUHsAExIfVwZfVMoCniEremIQkhMr4RcSDbUMXzR89BzhCphoMe32IBDyoElESypuABFMvW4FK4pHeh7IQzxMhOvsRmnms4JMTycmghay02MmCNYAdxc/z/PZsHaBHX6UeyDSmX7Jni/KchZTjPkmItMMKxAl2fLUGLNqsNJno1ASSSTQTYGQX9B/az+AuCbvy5NnYmQIjjg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 11:28:10AM +0100, Alexandre Ghiti wrote:
> MADV_DONTNEED on a range that covers only part of a PMD-mapped THP splits
> the PMD and zaps the PTEs of the range. The THP itself is not freed: it
> stays allocated and charged as a whole, now partially mapped, until the
> deferred split shrinker splits it under memory pressure. Until then the
> process has lost the PMD mapping, and the TLB reach that comes with it, for
> no memory benefit.
>
> Besides, a THP is checked for being underused only once: it is queued on
> the deferred split list when it is created, and the shrinker drops it from
> the list for good once it has found it not underused. A long-lived THP
> whose pages are freed later is never looked at again, so its unused memory
> can't be reclaimed.
>
> When the underused THP shrinker can reclaim the range later, zero it in
> place instead: it reads as zeroes, as MADV_DONTNEED requires, and the PMD
> mapping stays. The THP is queued again on the deferred split list, so the
> shrinker looks at it again.
>
> For an exclusive anonymous THP, MADV_DONTNEED on part of it thus no longer
> leaves it partially mapped: the range reads as zeroes at once, and the
> memory is given back when reclaim needs it, once the THP holds more than
> max_ptes_none zeroed pages. Below that, the THP is not split even under
> memory pressure, where the partially mapped THP used to be split: it keeps
> up to max_ptes_none zeroed pages, the waste khugepaged already allows when
> collapsing.
>
> The range is zapped as before when the zeroed pages could not be freed,
> e.g. with max_ptes_none at 511 (the default), or when anyone else may see
> the THP, e.g. after fork or through a GUP pin.
>
> Results on a large production workload (THP=always, max_ptes_none=0,
> allocator purging with MADV_DONTNEED), same allocator configuration before
> and after this patch:

This whole thing reads like AI, too dense, too may words, not to the point,
not for humans.

It needs human rewriting to be succinct and sane.

>
>   THPs and memory                       change
>   ------------------------------------  ------
>   THPs partially mapped                   -97%
>   memory mapped by THPs (AnonHugePages)   +29%
>   underused THP splits                   +145%
>   PMD splits                              +10%
>   workload anonymous memory              +0.2%
>
>   Performance                           change
>   ------------------------------------  ------
>   p50 latency                            -1.7%
>   p99 latency                            -2.3%
>   throughput                      within noise
>   dTLB misses per instruction            -0.4%
>   IPC                                    +0.2%
>
> Signed-off-by: Alexandre Ghiti <alex@ghiti.fr>

OK I see this is an RFC, I will leave it to the THP maintainers for an
architectural review, but the code needs rewriting for it to be
in any way upstreamable.

> ---
> Open questions:
>
> - MADV_DONTNEED now zeroes the range synchronously, up to a whole PMD
>   minus one page (2M on x86, 512M with 64K base pages on arm64). Should
>   zeroing be capped, falling back to the split above some size?
>
> - A pin taken while the range is being zeroed goes unnoticed, as neither
>   GUP-fast nor GUP takes the folio lock: a device write through it (e.g. an
>   O_DIRECT read into the range from another thread) can land after
>   MADV_DONTNEED returns. Only a process doing I/O into memory it is
>   discarding can see it; pins that exist when the THP is checked fall back
>   to the zap. Closing the window would take a PMD invalidation and a TLB
>   flush per call, which this patch avoids, or GUP backing off on a folio
>   being zeroed. Is the race acceptable?
>
> - RSS (and so oom_badness()), /proc/pid/pagemap and mincore() keep showing
>   the range as resident until the THP is split, where the zap made it
>   disappear at once. memcg usage is unchanged: the THP stayed charged until
>   its split before too.
>
> - The cow (THP_RUN_SINGLE_PTE), khugepaged and transhuge-stress selftests
>   use a partial MADV_DONTNEED to split a PMD, which MADV_DONTNEED never
>   guaranteed. khugepaged sets max_ptes_none to 511 first, but cow and
>   transhuge-stress keep the host's value: with a lower max_ptes_none they
>   still pass, while silently testing a PMD-mapped THP. They should pin
>   max_ptes_none or split the PMD explicitly (MADV_NOHUGEPAGE, mprotect() or
>   debugfs).

This reads LLM-generated and packs a ton into each paragraph. Can you write
this for humans please?

>
> PTE-mapped large folios (mTHP) are left for later.

Is that the plan going forward? Weird to have a million words on open
questions above then nothing on this :)

>
>  include/linux/huge_mm.h |  2 ++
>  include/linux/mm.h      |  2 ++
>  mm/huge_memory.c        | 69 +++++++++++++++++++++++++++++++++++++++++
>  mm/internal.h           |  3 ++
>  mm/madvise.c            |  2 +-
>  mm/memory.c             | 14 ++++++---
>  6 files changed, 87 insertions(+), 5 deletions(-)
>
> diff --git a/include/linux/huge_mm.h b/include/linux/huge_mm.h
> index 087920c38163..4ca675435856 100644
> --- a/include/linux/huge_mm.h
> +++ b/include/linux/huge_mm.h
> @@ -28,6 +28,8 @@ bool madvise_free_huge_pmd(struct mmu_gather *tlb, struct vm_area_struct *vma,
>  			   pmd_t *pmd, unsigned long addr, unsigned long next);
>  bool zap_huge_pmd(struct mmu_gather *tlb, struct vm_area_struct *vma, pmd_t *pmd,
>  		  unsigned long addr);
> +bool zero_huge_pmd_range(struct vm_area_struct *vma, pmd_t *pmd,
> +			 unsigned long addr, unsigned long end);
>  int zap_huge_pud(struct mmu_gather *tlb, struct vm_area_struct *vma, pud_t *pud,
>  		 unsigned long addr);
>  bool move_huge_pmd(struct vm_area_struct *vma, unsigned long old_addr,
> diff --git a/include/linux/mm.h b/include/linux/mm.h
> index 00abd4d250a9..d28ba827f1d5 100644
> --- a/include/linux/mm.h
> +++ b/include/linux/mm.h
> @@ -3413,6 +3413,8 @@ struct zap_details {
>  #define  ZAP_FLAG_DROP_MARKER        ((__force zap_flags_t) BIT(0))
>  /* Set in unmap_vmas() to indicate a final unmap call.  Only used by hugetlb */
>  #define  ZAP_FLAG_UNMAP              ((__force zap_flags_t) BIT(1))
> +/* MADV_DONTNEED: zero part of a PMD-mapped THP in place instead of splitting */
> +#define  ZAP_FLAG_ZERO_PARTIAL_THP   ((__force zap_flags_t) BIT(2))

Do we really have to expand this horrible interface any further?

>
>  #ifdef CONFIG_MMU
>  extern bool can_do_mlock(void);
> diff --git a/mm/huge_memory.c b/mm/huge_memory.c
> index 4fc888ddfb69..121da9397194 100644
> --- a/mm/huge_memory.c
> +++ b/mm/huge_memory.c
> @@ -2623,6 +2623,75 @@ bool zap_huge_pmd(struct mmu_gather *tlb, struct vm_area_struct *vma,
>  	return true;
>  }
>
> +/*
> + * MADV_DONTNEED on [addr, end), part of a PMD-mapped THP: zero it in place
> + * instead of splitting the PMD, and queue the THP for the deferred split
> + * shrinker, which frees the zeroed pages once the THP is underused. Return
> + * false if the caller must split the PMD and zap the range instead.
> + */

This comment is horribly schloppy. The functino name has nothing to do with
it, and this is now a function you're exposing to a header called 'zero
huge PMD range' but the comment talks about a use case?

Horrible sorry.

> +bool zero_huge_pmd_range(struct vm_area_struct *vma, pmd_t *pmd,
> +			 unsigned long addr, unsigned long end)
> +{
> +	unsigned long haddr = addr & HPAGE_PMD_MASK;
> +	struct folio *folio;
> +	spinlock_t *ptl;
> +	pmd_t orig_pmd;
> +	bool ret;
> +
> +	/* With max_ptes_none at 511, no THP is ever underused. */
> +	if (!READ_ONCE(split_underused_thp) ||
> +	    khugepaged_max_ptes_none == HPAGE_PMD_NR - 1)
> +		return false;

This feels like it should be abstracted.

> +
> +	if ((vma->vm_flags & VM_MTE) || userfaultfd_armed(vma) ||

Why are you using the legacy VMA flag interface in new code? And why
explicitly reference an x86 feature?...

These are all signals that you didn't abstract things correctly.

> +	    mm_forbids_zeropage(vma->vm_mm))
> +		return false;

No (SHORT) comment to explain why these are excluded?

> +
> +	ptl = pmd_trans_huge_lock(pmd, vma);
> +	if (!ptl)
> +		return false;
> +	orig_pmd = pmdp_get(pmd);
> +	if (is_huge_zero_pmd(orig_pmd)) {
> +		spin_unlock(ptl);
> +		return true;
> +	}
> +
> +	folio = pmd_present(orig_pmd) ?
> +		vm_normal_folio_pmd(vma, haddr, orig_pmd) : NULL;

Err what? You just use vm_normal_folio_pmd() no?

> +	if (!folio || !folio_test_anon(folio) ||
> +	    !PageAnonExclusive(&folio->page) || folio_test_mlocked(folio) ||
> +	    folio_contain_hwpoisoned_page(folio) ||
> +	    folio_ref_count(folio) != folio_expected_ref_count(folio) ||
> +	    !folio_trylock(folio)) {

This is DISGUSTING :) I'm sorry. 7 conditions all in one continued line of
varying types.

You need to abstract the code in such a way as to avoid something like
this, it's totally un-upstreamable and isn't what kernel code looks like.

THP code is horrible enough let's not make it worse.

> +		spin_unlock(ptl);
> +		return false;
> +	}
> +	folio_get(folio);
> +	spin_unlock(ptl);
> +
> +	flush_cache_range(vma, addr, end);
> +	clear_contig_highpages(folio_page(folio, (addr - haddr) >> PAGE_SHIFT),
> +			       addr, (end - addr) >> PAGE_SHIFT);

Why is this function now exposed? Also _horribly_ open-coded shifted
values.

> +
> +	/*
> +	 * Mark the PMD dirty, and soft-dirty, as a write through it would. If
> +	 * the PMD was split meanwhile, let the caller zap the range instead.
> +	 */

Where are you marking it dirty? Also please don't mention soft-dirty it's a
distraction and no need to point a niche thing out (begs question as to why
you didn't mention anything else niche).

I find the comment actually quite confusing here in general. Needs to be cleareer.

> +	ptl = pmd_lock(vma->vm_mm, pmd);
> +	orig_pmd = pmdp_get(pmd);
> +	ret = pmd_present(orig_pmd) && pmd_trans_huge(orig_pmd) &&
> +	      pmd_folio(orig_pmd) == folio;
> +	if (ret) {
> +		touch_pmd(vma, haddr, pmd, true);
> +		deferred_split_folio(folio, false);
> +	}

Again this code is just utterly horrible. Also you already checked for
pmd_present(orig_pmd) above...

THP code is horrible enough without just piling on more horrors.

> +	spin_unlock(ptl);
> +
> +	folio_unlock(folio);
> +	folio_put(folio);
> +	return ret;
> +}
> +
>  #ifndef pmd_move_must_withdraw
>  static inline int pmd_move_must_withdraw(spinlock_t *new_pmd_ptl,
>  					 spinlock_t *old_pmd_ptl,
> diff --git a/mm/internal.h b/mm/internal.h
> index 8942e57744a9..afa301cf8eaf 100644
> --- a/mm/internal.h
> +++ b/mm/internal.h
> @@ -281,6 +281,9 @@ static inline int mmap_file(struct file *file, struct vm_area_struct *vma)
>
>  /* unmap_vmas is in mm/memory.c */
>  void unmap_vmas(struct mmu_gather *tlb, struct unmap_desc *unmap);
> +/* clear_contig_highpages is in mm/memory.c */
> +void clear_contig_highpages(struct page *page, unsigned long addr,
> +			    unsigned int nr_pages);
>
>  #ifdef CONFIG_MMU
>
> diff --git a/mm/madvise.c b/mm/madvise.c
> index 66600e82605c..35114546008e 100644
> --- a/mm/madvise.c
> +++ b/mm/madvise.c
> @@ -888,7 +888,7 @@ static void zap_range(struct madvise_behavior *madv_behavior,
>  static long madvise_dontneed_single_vma(struct madvise_behavior *madv_behavior)
>
>  {
> -	zap_range(madv_behavior, 0);
> +	zap_range(madv_behavior, ZAP_FLAG_ZERO_PARTIAL_THP);

No explanation? So somebody reading this 'just has to know'?

>  	return 0;
>  }
>
> diff --git a/mm/memory.c b/mm/memory.c
> index 82e1ec8e44e7..36a43b7ece84 100644
> --- a/mm/memory.c
> +++ b/mm/memory.c
> @@ -2112,9 +2112,15 @@ static inline unsigned long zap_pmd_range(struct mmu_gather *tlb,
>  	do {
>  		next = pmd_addr_end(addr, end);
>  		if (pmd_is_huge(*pmd)) {
> -			if (next - addr != HPAGE_PMD_SIZE)
> +			if (next - addr != HPAGE_PMD_SIZE) {
> +				if (details &&
> +				    (details->zap_flags & ZAP_FLAG_ZERO_PARTIAL_THP) &&
> +				    zero_huge_pmd_range(vma, pmd, addr, next)) {
> +					addr = next;
> +					continue;
> +				}

This is also UTTERLY disgusting lord above. And no comment, obviously...!

Don't indent like this, don't put so many conditions on one line, _refactor
code_ to accommodate your change sensibly, don't just add technical debt
into open-coded bits.


>  				__split_huge_pmd(vma, pmd, addr, false);
> -			else if (zap_huge_pmd(tlb, vma, pmd, addr)) {
> +			} else if (zap_huge_pmd(tlb, vma, pmd, addr)) {
>  				addr = next;
>  				continue;
>  			}
> @@ -7674,8 +7680,8 @@ static inline int process_huge_page(
>  	return 0;
>  }
>
> -static void clear_contig_highpages(struct page *page, unsigned long addr,
> -				   unsigned int nr_pages)
> +void clear_contig_highpages(struct page *page, unsigned long addr,
> +			    unsigned int nr_pages)

Why are you exposing this?

>  {
>  	unsigned int i, count;
>  	/*
>
> base-commit: 0bbbdf85abf48b019cb8dd7a6e87f0a8995fdcd2
> --
> 2.53.1-Meta
>

--
Cheers, Lorenzo

