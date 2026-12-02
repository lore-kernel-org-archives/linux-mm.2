Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0AB70606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 11:22:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SyHkzc/u
Received: by kanga.kvack.org (Postfix)
	id 30B1E6B060D; Wed,  2 Dec 2026 06:22:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 295516B0655; Wed,  2 Dec 2026 06:22:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 15CBF6B0657; Wed,  2 Dec 2026 06:22:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E183F6B060D
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 06:22:51 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 7F7311402A2
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 11:22:51 +0000 (UTC)
X-FDA: 85498805742.29.DFDCF5F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf08.hostedemail.com (Postfix) with ESMTP id BE45D16000D
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 11:22:49 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="SyHkzc/u";
	spf=pass (imf08.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796210569;
	b=W4pKoy43Xy9pRULUbx0OFNKdzNQy1UUr7pEOX/Sr6wxiuZ5ru3TBNVkJJIBC+w+ad1ZzEQ
	3KgV+pHqEjXXpzmWBIyb8+fkbo5kmlFQxRkDnGg4hPFzTi/knO4EcDLYNYdwhtg0RZujwh
	07JpX5ExtcCGkc8DBpwxt9sGY4GXtLI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796210569;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uDpd4J/SA69cWHugmYYycEEsXAhygChMfivIJq3oabw=;
	b=p77VMZbIDXU0BikCFv3Bkbsvn1XVGlhUVHYqoER5pM74D/d/JZZfxdjUPqTt/P5sKda/F7
	LBTnkgrvf/gbGk0HeZosxJB9WMej5jpYvvFPOhnVvlv1/f2aazABo99Z9pY7imgI30kZUH
	QnZSkHELkhIcqhH31fzu5GXZ0RQrnHo=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="SyHkzc/u";
	spf=pass (imf08.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 352E362123;
	Wed,  2 Dec 2026 11:22:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C766C1F00893;
	Wed,  2 Dec 2026 11:22:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796210568;
	bh=uDpd4J/SA69cWHugmYYycEEsXAhygChMfivIJq3oabw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=SyHkzc/uP7ekscVfrkr+bNggvkZzFhLxCEnU3nUe52BaHKvrAUKxCKgjrpvUMaNVr
	 2LwBx5UTZ2MtUjYMM2KbioUzF1FVjdIFmcD5Jjqp90LgiLe02Z1m//zg4An9+gFwPR
	 n3rLrKl7TYU9C52tE1L4JXe5oTxVip3zn3fOY2CwZOjnMQf3AtZLK2uwPUKHckyXZK
	 3UjrGFWYorsBunAYinI08EgteU/7GTqqx8RgP+xECw6LqhMu02u+4K9bQET6+3rq28
	 1WK3aClH9JcQShvqri965DF2AUVUw94YxdxvhVLYomJo54lRLXej4LSWql16N9q1oL
	 rEW6ovSSOGIHg==
Message-ID: <d613d0af-f924-4da8-803d-3c955870214e@kernel.org>
Date: Wed, 2 Dec 2026 12:22:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH] mm: madvise: don't split a PMD on partial THP
 MADV_DONTNEED
To: Alexandre Ghiti <alex@ghiti.fr>, Andrew Morton
 <akpm@linux-foundation.org>, Zi Yan <ziy@nvidia.com>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, Lorenzo Stoakes <ljs@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Shakeel Butt
 <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
References: <20261202102818.1317130-1-alex@ghiti.fr>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261202102818.1317130-1-alex@ghiti.fr>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: BE45D16000D
X-Stat-Signature: cepxuzng44mgxuyfyw6kjm7uc5ho5etn
X-Rspam-User:
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796210569-560419
X-HE-Meta: U2FsdGVkX1+hg57gHSKWNJECsQBhVEw3Zu22FXnQw5+IhWAQ5xsKnfYpofBpjAhH0F6u+Ge0OQNRF5Z8o/cT+uLQepgeWhKKLf99KMjoVA3Adp5pyglGcobN+a8m89GRmY/uBL4FQYi+qeTRdrZe3AqD0bsUfC72wEIEKBWGIffDHRGB43/jzuCFSoZ3sZQIeBK48mVquJqIju28EyuFg3yOxkuxOdBUR3CiahDHufNmduiQVzs+jqX/vyjuh6NzeS+UIJ/9Yldsm/ezq9sS18iGrpGXU84VwUZT4nICas7oXzIFIVh8jZv8idSCml4bDGOhu78WTNMByoajEV6dZqlec7WNTGbUW+tCqQIDKMhfyPyEQd3cmoBR2Wa5imGj43QNQ4jODJ9J/swcjRBpqmRAqK+iyZOkbGT2UqTJRnRH6Z+QTW//412uI/bUzJK2Zn5ukeQXDV3oUD/iASXWDGswYgWfUIM14Y5bpruRmtIV3ffyD/5stigD0nEZtQPuEEOgnSOc56jvLif1vdcuVxKaiaNYhn0QGEoaWdEdlLDcOYuV0wSNx1v2hiE6zWBT/QZgMhS81+nuWhIR96O2JMunCqHPrkAdHP6X3lvfgAkCvWsrD/OlNUU4RP5Di/8GcvzXM5CG+JRjwNDY9l0uxDTrRr32Xw3D7eUQoYYMsEpu0UWNscwV44A1Y7mWDkGDC01HWm0mMlC0FW7y0lMfA461I08/MOBynVVI7Q1NuBxtn4a7Mvx0Z0wo0s9tvMSPdjXYp2e6wgv2eMbjkpCdUkdDHd//30fJb+Xl0GIgr4sD7PIvKNrbZYPVi22bDzbVfQjbqnuK6wOhXJgOqCYc6fvhWvdkxgZOUxaJy9S0WBGRvlXFBm7dHbzW3uoFZRdKKk1bVkzOB1KUPmZuwEEKk/99KifTtkXGlWX09apXaUp1lmJHPInx343rxJjVKt6pexCNB2bxCCcHbhlLEp/
 m8fIvBMq
 IwhuG9h5aMdB8e3F/jiquWwPN7o/u8q/mNEiooMbBsM1WQuZZPuUd92kUiGpfjfMhle1wbyA6PTp8RWiJUHrSMvB3VwKwUp7z6se7oYzoVLBOI8tp04chUA7Lboq0bVmu3RS2L2UlMXk0OA4nr9R3vSk/jLqbGIMyjIcEJiU5RIST2X+XjzyJQEe1h8/DAhj3MfyamT5ZvqRLVOkJ1hZRHew9+rc4wxZXzHS8WztNZ4gT4Or8tHQ/8gF2/WkamsiertSfhNoptKHc7PIpUZAIaAOiQm6D1jhRrZTcDqpPS8k8pkise6JCvuAF6brsiDC2kzf44QABxgqo7Wv+FlzbNa7r4bJaooIPcVK5vzaS98ploT1XF/h75rEhBoUSwNqIfwZK48I40diN4BCUWO9DVQ1NxtVjo21neM0WbctGvblflc9v6ToS+mHiu5OxviKqTKv/iwtAsuoyvTBsGkrEVDbuRkrq0XgboLQA1n9GeYLQ/CdwEvjNOidsiwXJO+x9y6yqgfLb+XEaH6MaKQbpRt5G6A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 11:28, Alexandre Ghiti wrote:

Hi,

> MADV_DONTNEED on a range that covers only part of a PMD-mapped THP splits
> the PMD and zaps the PTEs of the range. The THP itself is not freed: it
> stays allocated and charged as a whole, now partially mapped, until the
> deferred split shrinker splits it under memory pressure. Until then the
> process has lost the PMD mapping, and the TLB reach that comes with it, for
> no memory benefit.

Right. User space should avoid doing stupid things.

> 
> Besides, a THP is checked for being underused only once: it is queued on
> the deferred split list when it is created, and the shrinker drops it from
> the list for good once it has found it not underused. A long-lived THP
> whose pages are freed later is never looked at again, so its unused memory
> can't be reclaimed.

The job of the underused shrinking is to detect over-allocation. Not "user space
used it and then partially freed it".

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
> 
> PTE-mapped large folios (mTHP) are left for later.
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
> +
> +	if ((vma->vm_flags & VM_MTE) || userfaultfd_armed(vma) ||
> +	    mm_forbids_zeropage(vma->vm_mm))
> +		return false;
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
> +	if (!folio || !folio_test_anon(folio) ||
> +	    !PageAnonExclusive(&folio->page) || folio_test_mlocked(folio) ||
> +	    folio_contain_hwpoisoned_page(folio) ||
> +	    folio_ref_count(folio) != folio_expected_ref_count(folio) ||
> +	    !folio_trylock(folio)) {
> +		spin_unlock(ptl);
> +		return false;
> +	}
> +	folio_get(folio);
> +	spin_unlock(ptl);
> +
> +	flush_cache_range(vma, addr, end);
> +	clear_contig_highpages(folio_page(folio, (addr - haddr) >> PAGE_SHIFT),
> +			       addr, (end - addr) >> PAGE_SHIFT);
> +
> +	/*
> +	 * Mark the PMD dirty, and soft-dirty, as a write through it would. If
> +	 * the PMD was split meanwhile, let the caller zap the range instead.
> +	 */
> +	ptl = pmd_lock(vma->vm_mm, pmd);
> +	orig_pmd = pmdp_get(pmd);
> +	ret = pmd_present(orig_pmd) && pmd_trans_huge(orig_pmd) &&
> +	      pmd_folio(orig_pmd) == folio;
> +	if (ret) {
> +		touch_pmd(vma, haddr, pmd, true);
> +		deferred_split_folio(folio, false);
> +	}
> +	spin_unlock(ptl);
> +
> +	folio_unlock(folio);
> +	folio_put(folio);
> +	return ret;
> +}

There is not a lot I like about this code :)

Why can't user space just do reasonable things instead?

-- 
Cheers,

David

