Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 626B3606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 12:19:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ARtpLj1Z
Received: by kanga.kvack.org (Postfix)
	id DCCB56B0612; Fri, 18 Dec 2026 07:18:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D2FFA6B0614; Fri, 18 Dec 2026 07:18:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BCF046B0615; Fri, 18 Dec 2026 07:18:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 6FA156B0613
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 07:18:57 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id F29FA1C3F78
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 12:18:51 +0000 (UTC)
X-FDA: 85557007662.04.713D9D6
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id 2BB1D40010
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 12:18:50 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ARtpLj1Z;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797596330;
	b=0oCeDu3GIXClu2ManTeyPyrXSCbUDx+mxu4DIAUoXS1g4YlhJmD8yrhl6oF0s649Qulkx2
	SQt+DPq9Ysd2taTks4Gk5WS/x3C/Zz39oj3K/cfzuY95ZwJoIw6QF9s/OH+N5WVztSedNg
	8lZkzd9vGKKT0yhbdHppd6ICbDKEZNk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797596330;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=V0ul1TVmzoKy3P4WGJtlfOWFmPOSDr+8upPzmLtIOoQ=;
	b=EZYd+z8GJUdJxVBCgGMyDXZVvYSXz2WUvueraBHYLxAoSycMpTR2+z6KbxpmkWEtpENVuY
	k4QEn4E6w0FYGzsH3DqHJkPS3fDzkvvcwf9D7LsYFPiUucOviTewymbHvbDCA6sc95RxI+
	IDVPP0WeXIk+cccSFCn7tyOwYjeQ/Cg=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ARtpLj1Z;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 78D1142275;
	Fri, 18 Dec 2026 12:18:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 634AF1F000DC;
	Fri, 18 Dec 2026 12:18:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797596329;
	bh=V0ul1TVmzoKy3P4WGJtlfOWFmPOSDr+8upPzmLtIOoQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ARtpLj1Z/AOvN08vbdC4bTlKia9B8WKPuEIPzUg6zIpYZLeU7Ess2K5QYozWcaCOO
	 7Tu8eAu/QKjOGIGmHzlocX2qNbkcn8+PmtEG1kzMGY2L70TtPSR0dH/J41HdnakXCS
	 hk0qJSAtJsNWDcWQxE/2d5Kk2aw6VuC0BUeZU4I9IXlEZRdUWFFjqZO5WH+GpM/j2W
	 ABSRPjTKikk8ex/NhBDDWnBnLhYVj3RH8oMj+03EuYT3iWpXA4xNzNTqRQ0jl+cvz4
	 fQ6jmZxAzHFiuflrK45ua+G3SSimWIWfLTuv260jFoVtLOo18g48vA+NfVgMth6raF
	 3FP6AGLCer3yw==
Message-ID: <sashiko-outbox-277579@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 3/5] mm: thp: partial: support transfer to huge pmd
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
In-Reply-To: <20261217-partial-huge-v1-3-9a3fbb223444@tencent.com>
References: <20261217-partial-huge-v1-0-9a3fbb223444@tencent.com>
 <20261217-partial-huge-v1-3-9a3fbb223444@tencent.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 12:18:45 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 2BB1D40010
X-Stat-Signature: wnsiobgrhd81mxg9mm4c6s83o693jt4d
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797596330-368158
X-HE-Meta: U2FsdGVkX1+slFnkLcnWSwCXq6tum2RrXFoQ1keXKXUUgPBx2YSeL5IQ92GzI5KXIJXqkwmRjoEdVqE/2yneRRGbISqO+Tb07gBHI+B/HgoCUq7Kh9YH4Z0tG0TD8NRuucSi5Jcp+AYmdZA3d+81EEeVBZt3U8Dumes0dk0GKFZFR2LJRtYMLpm7QmN5X6P8Uhph15/8st7FDUM/GMzuQtdIM9NUTe/xYfzX66BBZGFS+sBj3QZtoUX2PU4zzt/qiQGsWZGVdyCH+z6TJwEH6xSQIJP5zk7rjtMWNrHcpuHuPrOp85hj4LNMhxUKZsVOaxdhf3GxYVoE3eavKqBzZ1A7EDNgGzpdqO8H3Jh01gnkSyPBZRGwGtghRDLwqTvgS84wHiWqRrV76AtNiygvs+Ev8nIO8r824rQdQ4rUmacckvwHg3lq4QfqrLwgN59D4q4qp9kMXpGAv4QjLu9+m0+WbqP51UKNCUZKEryCc7k53lgXasar2RizmoxNCOWZb+lGXzwOxElexs8eWMBIpJ3hiFfjFTInblvBPY3arMZpLHJvlpr4DUdHKHyAA3ecv1uO/yD8Aq/rCsrS4tt5dtYojd4omH9NRU+YvU9dkMa/4PBAeCNTqpevQ9oJLDgpdHW5UCVoBOO/Bb18BxZ+iWQUgE8duAw0Sa+z2XWPIvn8E7+Y8aLi+n7HR/OE6wXswiSgtqc5qJlRyUariJat47WyAL38COWx2LzwX8pQGmN7UHKRR2n3kBnpQPd1uxvJTZazVMhYlKMiJEDvblGLWJ2sPRpFjXrZjnPJTiS93SuSoUe9fUWR7aEVZfTDg7gW8K++J+2buorgUvyurCfhDapRNfV4eq/DflHLwWN1HZQMSe50jAb7rYt03j8gIsmurFD3qR1fbyi0hOZWK6swOd7I+mwD7QardKa2OuYFbCaak+WQF0kU8dNk+Aw4m9gU8a/iUEY1rsG8QMGVUuF
 swWFP9Kk
 lfZH2bHjn52+R629nqqTWJco5O18spPGRaxPQ9nId8arTnKh0Bo/0ryusxuBkYJW7whqHFfv+fur8VqE/uJd0MgqRbFDUKUZfLRAdmte4lhLoqHUmiOKyFip8F/Pc6sHKrPxeFqeEycEqzxZuod8HVy6Ckttau93QmbOpSnP5sQgWpPB/eLREjtjx46r750k/2pkDCmMLKVsR6B1MqZ2XdxMc5ygLNYeO9kILRYLLRSwML4bznSB8PnIn7XcQs1TgyAtzbL6k1ltu/QyuYetmTAUybaFQ6cRZLUD0jLWdPVPldnThLMg8W5dIhxBc6eKTn98AsFneCDP2roVuogMdSTaa/fi7AyG2Hb3dprHcvBW2alvjCaPSYG2+DfWCWf/H8DpGpAg0u0NHUAL/LOZUM4dqB2pzTiwWE0NLwc5mxwuFaRT96XScYZQs7uzl2VfwAvTNP3abiLFd/LbPm79SC5ypYwGde89B/GqqGIJd1oDo4sSV3KwzslKXime0zZfB24g+rx/d/TJB5DrmcOjju6WWsCrsBeg+Ip+lW0xgsiTJH7SI8s8Tbsjak1Jfn4rtgZlVCMZfP/7S/y0fOFJfzHlqsHsc+mCIdKAu55nnsBSnZiml+j3V/iT0vSWj6zG/EemdtEUCLkqQXSXlu85XiT2+abop88zZVriefnZC7moSKA7HAjJqEAdGcz4iWvqhNzNJEkfOtQqGBJ983cSNmwBm7rcRiZVqTfltf7io+7g8PvM1VZcZKSt6IeuF3ndS+3d3nay1xJwKNJN7rEZVlqRjjLYThzXky2XgfQgeHz7XLSuEG408GP58xFTmIlmhyjF/0pZ1JQnXeigCZZq1EOh/TjetkYI8+ytB
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 22 potential
issues to consider:
- [Critical] mm: partial_meta_transfer_huge() lacks break-before-make
  and TLB/MMU flush
- [Critical] mm: partial_meta_transfer_huge() omits VMA span and per-PTE
  checks
- [Critical] mm: partial_meta_transfer_huge() lacks VMA, PTE perm, PFN,
  and pin checks
- [Critical] mm: stale PG_partial_thp after folio split causes OOB write
  to page+4
- [Critical] mm: partial_meta_fault() overwrites non-present PTEs and
  livelocks on RO
- [Critical] mm: UAF in partial_meta_transfer_huge() from folio_unlock()
  after unlock
- [Critical] mm: live pgtable deposited without RCU/IPI causes
  pte_free() UAF
- [Critical] mm: unlocked clear_partial_huge_pmd_lock() causes Oops,
  UAF, and PMD clobber
- [High] mm: partial_meta_transfer_huge() skips PMD partial/none check
  under pmd_ptl
- [High] mm: unreset tail page 4 private leaks 2MB folios and corrupts
  split
- [High] mm: partial_meta_transfer_huge() clears PageAnonExclusive while
  PTEs live
- [High] mm: unbalanced partial THP migration causes counter underflow
  and folio UAF
- [Medium] mm: partial_meta_transfer_huge() calls x86-only
  inc_mm_tlb_gen()
- [Medium] mm: partial_meta_transfer_huge() missing static qualifier and
  prototype
- [Medium] x86/mm: _PAGE_PARTIAL_THP overflows 32-bit pteval_t shift on
  non-PAE x86
- [Medium] mm: recursive mm->page_table_lock when
  !CONFIG_SPLIT_PTE_PTLOCKS
- [Medium] mm: inc_mm_tlb_gen() in partial_meta_transfer_huge() poisons
  TLB gen
- [Medium] mm: pmd_ptl contention and single trylock defeat partial THP
  promotion
- [Medium] mm: zap_pmd_range() clears PG_partial_thp before
  zap_present_folio_ptes()
- [Medium] mm: sub-PMD zap clears partial THP causing 4KB fallback
  memory bloat
- [Medium] mm: unreachable partial THP branch in try_to_unmap_one()
  breaks faulted count
- [Low] mm: format specifier mismatch for 64-bit pte_val/pmd_val on
  32-bit PAE
--

commit 75936fefbb539f7100dcf370f771659ceff1b8da
Author: Olice Zou <zoucaox@gmail.com>

mm: thp: partial: support transfer to huge pmd

This commit tracks the number of faulted subpages in a partial THP folio
and promotes the mapping to a 2MB huge PMD in partial_meta_transfer_huge()
once all 512 PTEs are faulted in, using inc_mm_tlb_gen() for lazy TLB
invalidation.

> diff --git a/mm/huge_memory.c b/mm/huge_memory.c
> index dcc5c5df69cfa..cd8faf9dd5ee9 100644
> --- a/mm/huge_memory.c
> +++ b/mm/huge_memory.c

[ ... ]

> @@ -5680,6 +5683,112 @@ int clear_partial_huge_pmd_lock(struct mm_struct =
*mm, struct vm_area_struct *vma
>  	return addr;
>  }
> =20
> +vm_fault_t partial_meta_transfer_huge(struct vm_fault *vmf, struct folio=
 *folio, pte_t *pte_base, spinlock_t *ptl)

[Severity: Medium]
Should partial_meta_transfer_huge() be static?  It is only called from
partial_meta_fault() in this file and has no prototype in any header,
which triggers -Wmissing-prototypes and breaks builds with
CONFIG_WERROR=3Dy.

> +{
> +	spinlock_t *pmd_ptl;
> +	pmd_t pmd_entry;
> +	pgtable_t pgtable;
> +	int j;
> +	int bad =3D 0;
> +	unsigned long pmd_start =3D vmf->address & HPAGE_PMD_MASK;
> +	int index =3D (vmf->address - pmd_start) >> PAGE_SHIFT;
> +	pte_t *pte_check =3D pte_base - index; /* point to pte0 */
> +	struct vm_area_struct *vma =3D vmf->vma;
> +	struct mm_struct *mm =3D vma->vm_mm;
> +
> +	pmd_ptl =3D pmd_lockptr(mm, vmf->pmd);
> +	if (!spin_trylock(pmd_ptl)) {
> +		pte_unmap_unlock(pte_base, ptl);
> +		return 0;
> +	}

[Severity: Medium]
Can spin_trylock(pmd_ptl) self-contend or recursively lock
mm->page_table_lock when CONFIG_SPLIT_PTE_PTLOCKS is disabled?

When split PTE locks are off (UP or SMP with NR_CPUS < 4), both
pte_lockptr() and pmd_lockptr() return &mm->page_table_lock, so
pmd_ptl =3D=3D ptl.  On SMP with NR_CPUS < 4 the trylock always fails and
blocks promotion; on UP without CONFIG_DEBUG_SPINLOCK it succeeds and
leads to a double spin_unlock() of mm->page_table_lock.  Guarding the
lock and unlock paths with pmd_ptl !=3D ptl avoids this.

> +
> +	/* Re-verify PMD is not huge (another thread may have collapsed) */
> +	if (pmd_trans_huge(*vmf->pmd)) {
> +		spin_unlock(pmd_ptl);
> +		pte_unmap_unlock(pte_base, ptl);
> +		return 0;
> +	}

[Severity: High]
Is checking only pmd_trans_huge(*vmf->pmd) enough under pmd_ptl?

partial_meta_fault() checks pmd_partial_thp(*vmf->pmd) while holding only
ptl.  A concurrent madvise_free_pte_range() or zap_pmd_range() under
mmap_read_lock can clear _PAGE_PARTIAL_THP (or clear *vmf->pmd to
pmd_none()) without holding ptl before partial_meta_transfer_huge()
acquires pmd_ptl:

CPU0                              CPU1
partial_meta_fault()
  lock(ptl)
  pmd_partial_thp(*pmd) -> true
                                  madvise_free_pte_range()
                                    clear_partial_huge_pmd_lock()
  partial_meta_transfer_huge()
    trylock(pmd_ptl)
    pmd_trans_huge(*pmd) -> false
    set_pmd_at(..., pmd_entry)
                                    pte_offset_map_lock() -> NULL
                                      <-- MADV_FREE silently dropped

If *vmf->pmd became pmd_none() instead, pmd_pgtable(*vmf->pmd) yields
struct page 0 and deposits it into pmd_huge_pte.  Re-verifying
pmd_partial_thp(*vmf->pmd) and folio_test_partial_thp(folio) under pmd_ptl
would prevent promoting a revoked or cleared PMD.

[ ... ]

> +	/* Verify all 512 PTEs are present and belong to the same folio */
> +
> +	for (j =3D 0; j < HPAGE_PMD_NR; j++) {
> +		pte_t pteval =3D ptep_get(pte_check + j);
> +
> +		if (!pte_present(pteval) ||
> +			page_folio(pfn_to_page(pte_pfn(pteval))) !=3D folio) {
> +			pr_debug("collapse_partial_thp: verify failed j=3D%d pte=3D%lx presen=
t=3D%d folio_match=3D%d faulted=3D%ld pmd=3D%lx partial=3D%d\n",
> +				j, pte_val(pteval), pte_present(pteval),
> +				pte_present(pteval) ? (page_folio(pfn_to_page(pte_pfn(pteval))) =3D=
=3D folio) : 0,
> +				partial_thp_faulted_count(folio), pmd_val(*vmf->pmd), pmd_partial_th=
p(*vmf->pmd) ? 1 : 0);
> +			bad++;
> +		}
> +	}

[Severity: Critical]
Can this verification loop bypass mprotect(), pkey_mprotect(), and UFFD-WP
protections across a 2MB range?

change_pmd_range() does not split or clear pmd_partial_thp(*pmd), so an
unprivileged process can map a 2MB RW VMA, fault page 0, call mprotect()
with PROT_READ or PROT_NONE on that page to split the VMA, and fault the
remaining 511 pages in the second VMA.  On x86, PROT_NONE still satisfies
pte_present().

Because this function never checks thp_vma_suitable_order() or per-PTE
permissions (write, PROT_NONE, UFFD-WP, soft-dirty, NX, pkeys), it
installs a writable 2MB huge PMD with the faulting VMA's vm_page_prot
across both VMAs.  That overrides the restricted VMA's protections and
leaves a huge PMD straddling a VMA boundary, hitting VM_BUG_ON_VMA in
copy_pmd_range() on fork().

[Severity: Medium]
Does pmd_partial_thp(*vmf->pmd) trigger a shift-count overflow on 32-bit
non-PAE x86?

arch/x86/Kconfig selects HAVE_ARCH_TRANSPARENT_HUGEPAGE for all x86
builds, including CONFIG_X86_32 without CONFIG_X86_PAE where pteval_t is
32 bits.  In commit "mm: thp: add PARTIAL_THP base operation and
configuration", _PAGE_PARTIAL_THP unconditionally shifts pteval_t by
_PAGE_BIT_SOFTW4 (57), causing -Wshift-count-overflow and broken bit
encoding on 2-level x86 page tables.

[Severity: Low]
Will pr_debug() emit -Wformat warnings on 32-bit PAE builds?

Under CONFIG_X86_PAE, pteval_t and pmdval_t are 64-bit u64 while unsigned
long is 32 bits, so pte_val(pteval) and pmd_val(*vmf->pmd) do not match
%lx.  Casting to unsigned long long with %llx would avoid this.

[ ... ]

> +	pgtable =3D pmd_pgtable(*vmf->pmd);
> +
> +	/* Remove PTE-level rmap for all 512 pages */
> +	folio_remove_rmap_ptes(folio, &folio->page, HPAGE_PMD_NR, vma);
> +
> +	/*
> +	 * partial_meta_fault sets PageAnonExclusive on each PTE-mapped
> +	 * subpage.  folio_remove_rmap_ptes() does not clear it; stale flags
> +	 * on tail pages survive promote and cause do_wp_page() to REUSE
> +	 * instead of COW after fork + split.
> +	 */
> +	for (j =3D 0; j < HPAGE_PMD_NR; j++)
> +		ClearPageAnonExclusive(folio_page(folio, j));
> +
> +	folio_clear_partial_thp(folio);
> +	/* Adjust refcount: 512 PTE refs =E2=86=92 1 PMD ref */
> +	folio_ref_sub(folio, HPAGE_PMD_NR - 1);

[Severity: Critical]
Is it safe to remove contiguous 0..511 PTE rmaps, clear PageAnonExclusive,
and subtract 511 references without verifying PFN contiguity, single
exclusive ownership, and absence of DMA/GUP pins?

Because the verification loop never checks pte_pfn(pteval) =3D=3D
folio_pfn(folio) + j, PageAnonExclusive, folio_maybe_dma_pinned(), or
folio_ref_count(folio) =3D=3D HPAGE_PMD_NR, sub-PMD mremap() reordering can
underflow an unmapped subpage's _mapcount below -1 here, and MADV_DONTFORK
combined with mremap() and fork() can install a writable RMAP_EXCLUSIVE
huge PMD over a folio shared with a child process.  The same path also
clears PageAnonExclusive and adjusts refcounts on GUP/DMA-pinned folios.
Note that commit "mm: thp: partial: fix some pte leaks of partial folio"
mitigates the mremap() entry vector, but these checks in
partial_meta_transfer_huge() remain missing.

[Severity: High]
Can clearing PageAnonExclusive and removing PTE rmaps while all 512 PTEs
are still live break GUP-fast and lockless folio_mapped() readers?

Between ClearPageAnonExclusive() on j =3D=3D 0..511 and
folio_add_anon_rmap_pmd(..., RMAP_EXCLUSIVE), neither the head page nor
any tail page has PageAnonExclusive set while the PTEs remain present and
the folio may be FOLL_PIN pinned.  Without clearing the PTEs first,
issuing smp_mb(), and checking folio_maybe_dma_pinned(), concurrent
gup_fast_pte_range() can misobserve exclusivity and trip
VM_WARN_ON_ONCE_PAGE in sanity_check_pinned_pages().

Removing the PTE rmaps before adding the PMD rmap also transiently drops
folio_mapped(folio) to false while the folio is still mapped in the page
tables, racing with lockless folio_mapped() readers such as vmscan and
page_idle.

[Severity: High]
Does folio_clear_partial_thp(folio) leave folio_page(folio, 4)->private
non-zero?

partial_meta_fault() stores the faulted count in tail page 4's private
field, and neither promotion, zap, unmap, nor split ever resets it to 0.
When is_check_pages_enabled() is active, __free_pages_prepare() checks
every tail page's private field, reports bad_page("nonzero private"), and
refuses to free the folio, leaking 2MB per folio.  Splitting the folio
also hits VM_WARN_ON_ONCE_PAGE(new_folio->private, new_head) in
__split_folio_to_order() and leaves subpage 4 with corrupted private/swap
metadata.

> +
> +	/* Deposit pgtable and install huge PMD */
> +	pgtable_trans_huge_deposit(mm, vmf->pmd, pgtable);
> +	pmd_entry =3D folio_mk_pmd(folio, vma->vm_page_prot);
> +	pmd_entry =3D maybe_pmd_mkwrite(pmd_mkdirty(pmd_entry), vma);
> +	folio_add_anon_rmap_pmd(folio, &folio->page, vma, pmd_start,
> +				RMAP_EXCLUSIVE);
> +	set_pmd_at(mm, pmd_start, vmf->pmd, pmd_entry);
> +	update_mmu_cache_pmd(vma, pmd_start, vmf->pmd);
> +
> +	/*
> +	 * The deposited PTE page is not walked once the huge PMD is live.
> +	 * Clear stale entries so a later split withdraw sees empty slots
> +	 * (__split_huge_pmd_locked expects pte_none).
> +	 */
> +	for (j =3D 0; j < HPAGE_PMD_NR; j++)
> +		pte_clear(mm, pmd_start + ((unsigned long)j << PAGE_SHIFT),
> +			  pte_check + j);

[Severity: Critical]
Can overwriting a live non-leaf PMD directly with a 2MB leaf PMD and
zeroing all 512 PTEs without break-before-make or a TLB/MMU flush cause
TLB multi-hit errors and stale secondary translations?

Standard THP collapse in collapse_huge_page() calls
mmu_notifier_invalidate_range_start(), pmdp_collapse_flush() (clearing the
PMD and flushing the 2MB range), mmu_notifier_invalidate_range_end(), and
tlb_remove_table_sync_one().  Here, set_pmd_at() replaces the live page
table entry in place and immediately zeroes the PTE page while active CPUs
still hold cached 4KB TLB and PDE entries.

Calling inc_mm_tlb_gen(mm) later does not issue any local or remote TLB
shootdown, is ignored completely by AMD INVLPGB global ASIDs in
choose_new_asid(), and bypasses
mmu_notifier_arch_invalidate_secondary_tlbs(), leaving KVM, HMM, and
IOMMU SVA translations out of sync.

[Severity: Critical]
Can depositing the previously live PTE page table into pmd_huge_pte
without RCU or IPI synchronization cause a use-after-free in
pte_offset_map_lock() and GUP-fast?

Unlike khugepaged, which deposits a fresh page table and retires the live
one via pmdp_collapse_flush(), tlb_remove_table_sync_one(), and
pte_free_defer(), this path deposits the live pgtable directly.  Once
pmd_ptl is released, a concurrent zap_huge_pmd() on this or any sibling
huge PMD in the same PMD page can immediately withdraw and synchronously
free it:

CPU0                              CPU1
__pte_offset_map()
  rcu_read_lock()
  pmdp_get_lockless() -> pgtable
  spin_lock(ptlock(pgtable))
                                  partial_meta_transfer_huge()
                                    pgtable_trans_huge_deposit(pgtable)
                                    set_pmd_at(..., huge_pmd)
                                    spin_unlock(ptl)
                                    spin_unlock(pmd_ptl)
                                  zap_huge_pmd()
                                    zap_deposited_table()
                                      pte_free(pgtable)
  <-- use-after-free on ptlock

Concurrent GUP-fast walkers under local_irq_disable() can also observe
pgtable->lru corruption and zeroed PTEs before the table is freed.

> +
> +	/* Release: pte_lock first, then pmd_lock */
> +	spin_unlock(ptl);
> +	pte_unmap(pte_base);
> +	spin_unlock(pmd_ptl);
> +
> +	folio_unlock(folio);

[Severity: Critical]
Can calling folio_unlock(folio) after spin_unlock(pmd_ptl) trigger a
use-after-free?

folio_ref_sub(folio, HPAGE_PMD_NR - 1) already dropped the refcount to 1,
leaving only the new huge PMD's reference.  Once pmd_ptl is released, a
concurrent MADV_DONTNEED under mmap_read_lock can zap and free the folio
while PG_locked is still set:

CPU0                              CPU1
partial_meta_transfer_huge()
  folio_ref_sub(folio, 511)
  set_pmd_at(..., pmd_entry)
  spin_unlock(pmd_ptl)
                                  zap_huge_pmd()
                                    pmd_lock()
                                    zap_huge_pmd_folio()
                                      folio_put() -> free locked folio
  folio_unlock(folio)  <-- use-after-free

Unlocking the folio before releasing pmd_ptl (or holding an extra
folio_get() reference across folio_unlock()) would prevent this.

> +
> +	/* lazy flush tlb*/
> +	inc_mm_tlb_gen(mm);
> +
> +	return 0;
> +}

[Severity: Medium]
Does calling inc_mm_tlb_gen(mm) break builds on all non-x86 architectures
with CONFIG_PARTIAL_THP=3Dy?

inc_mm_tlb_gen() is defined only in arch/x86/include/asm/tlbflush.h, while
config PARTIAL_THP in mm/Kconfig has no X86 dependency and can be enabled
on arm64, riscv, powerpc, s390, and loongarch.

[Severity: Medium]
Does calling inc_mm_tlb_gen(mm) directly without updating any CPU's local
tlb_gen degrade subsequent TLB flushes and context switches?

Every CPU running mm is left one generation behind mm->context.tlb_gen.
On the next targeted single-page invalidation, flush_tlb_mm_range() bumps
mm_tlb_gen again so flush_tlb_func() sees f->new_tlb_gen =3D=3D
local_tlb_gen + 2 and falls back to a full-mm flush_tlb_local().  Every
subsequent switch_mm_irqs_off() back into mm also sees a stale local
tlb_gen and forces a full CR3/PCID flush instead of a NOFLUSH switch.

[ ... ]

> @@ -5798,8 +5907,17 @@ vm_fault_t partial_meta_fault(struct vm_fault *vmf=
, bool is_swap)
>  					RMAP_EXCLUSIVE);
>  	set_pte_at(vma->vm_mm, vmf->address, index_pte, entry);
>  	add_mm_counter(mm, MM_ANONPAGES, 1);
> +	faulted =3D partial_thp_inc_faulted(folio);
>  	update_mmu_cache_range(vmf, vma, vmf->address, index_pte, 1);
> =20
> +	/*
> +	 * All 512 pages faulted in? Try to collapse to huge PMD right now
> +	 * while still holding pte_lock. This avoids the race window that
> +	 * exists if we release pte_lock first.
> +	 */
> +	if (faulted =3D=3D HPAGE_PMD_NR)
> +		return partial_meta_transfer_huge(vmf, folio, index_pte, ptl);

[Severity: Critical]
Can partial_meta_fault() overwrite non-present PTEs at index !=3D 0, trigger
WARN_ON_ONCE in do_swap_page(), and livelock on present read-only faults?

partial_meta_fault() only checks pte_present() and never pte_none() for
index !=3D 0.  If index_pte holds a guard marker installed by
MADV_GUARD_INSTALL (guard_install_pmd_entry() does not check
pmd_partial_thp()), an active migration entry, a swap entry, a hwpoison
entry, or a UFFD-WP marker, set_pte_at() silently overwrites it with a
writable PTE, bypassing guard/hwpoison protections, corrupting migration,
and leaking swap slots and MM_SWAPENTS.

Several error paths in partial_meta_fault() also return VM_FAULT_FALLBACK
unconditionally even when is_swap is true, which hits WARN_ON_ONCE(ret) in
do_swap_page().  In addition, returning 0 for any present PTE causes an
infinite fault loop on write faults to read-only PTEs or PROT_NONE NUMA
hinting faults; commit "mm: thp: partial: fix some pte leaks of partial
folio" mitigates the read-only livelock, but leaves the missing pte_none()
check and is_swap return bug unfixed.

[Severity: Medium]
Can contention on pmd_ptl or a single trylock failure permanently strand a
fully populated 2MB folio as 4KB PTEs?

partial_meta_transfer_huge() runs over 1,024 locked atomic RMWs across 512
struct page cachelines (folio_remove_rmap_ptes() and
ClearPageAnonExclusive()) plus two 512-entry PTE loops while holding both
ptl and the shared 1GB pmd_ptl.  Because promotion is attempted only once
when faulted =3D=3D HPAGE_PMD_NR, any single spin_trylock(pmd_ptl) or
folio_trylock(folio) failure leaves all 512 PTEs mapped with no retry
path, and khugepaged does not collapse it under partial mode because
set_global_enabled_mode() clears the standard THP flags.

[ ... ]

> diff --git a/mm/memory.c b/mm/memory.c
> index 2237462f2c9bc..094dd709bc0f0 100644
> --- a/mm/memory.c
> +++ b/mm/memory.c
> @@ -1793,6 +1793,12 @@ static __always_inline void zap_present_folio_ptes=
(struct mmu_gather *tlb,
>  		/* We don't need up-to-date accessed/dirty bits. */
>  		clear_full_ptes(mm, addr, pte, nr, tlb->fullmm);
>  		rss[MM_ANONPAGES] -=3D nr;
> +#ifdef CONFIG_PARTIAL_THP
> +		if (folio_test_partial_thp(folio)) {
> +			partial_thp_faulted_sub(nr, folio);
> +			WARN_ON(partial_thp_faulted_count(folio) < 0);
> +		}
> +#endif
>  	}

[Severity: Critical]
Can partial_thp_faulted_sub() write out of bounds to
(&folio->page + 4)->private after a partial THP folio is split to order-0?

__split_folio_to_order() clears PageCompound on page 0 without clearing
PG_partial_thp, while pages 1..511 become independent order-0 pages that
can be freed and reallocated to unrelated kernel users.  Because
partial_thp_faulted_ptr() indexes folio_page(folio, 4) without checking
folio order, zapping or migrating page 0 (for example after
madvise(MADV_COLD) -> split_folio()) performs an out-of-bounds atomic
write to another page's private field.

Commit "mm: thp: partial: support deferred split of partial huge" adds
TTU_SPLIT_PARTIAL_PMD to mitigate mapped splits, but unmapped swapcache
splits skip partial_thp_remap_clear() and still leave PG_partial_thp set
on the order-0 head page.

> @@ -2170,7 +2176,7 @@ static inline unsigned long zap_pmd_range(struct mm=
u_gather *tlb,
>  #ifdef CONFIG_PARTIAL_THP
>  		} else if (pmd_partial_thp(*pmd)) {
>  			// clear partial thp and go to zap pte
> -			zap_partial_thp_pmd(tlb->mm, vma, pmd, addr);
> +			clear_partial_huge_pmd_lock(vma->vm_mm, vma, pmd, addr, true);
>  #endif

[Severity: Critical]
Does passing locked=3Dtrue to clear_partial_huge_pmd_lock() without holding
pmd_lock race with partial_meta_transfer_huge() and concurrent zaps?

zap_pmd_range() (and madvise_free_pte_range()) run under mmap_read_lock
without pmd_lock, so clear_partial_huge_pmd_lock() skips locking and
performs unlocked reads and set_pmd_at() on *pmd:

CPU0                              CPU1
zap_pmd_range()
  clear_partial_huge_pmd_lock()
    pmd_partial_thp(*pmd) -> true
                                  partial_meta_transfer_huge()
                                    set_pmd_at(..., huge_pmd)
    pte_page =3D pmd_page(*pmd)
    folio =3D pte_page->__folio_index
    folio_clear_partial_thp(folio)
      <-- wild-pointer Oops

Because __folio_index aliases folio->index on the promoted huge folio
head page (holding pmd_start >> PAGE_SHIFT), folio_clear_partial_thp()
executes clear_bit on a user-controlled non-kernel address.  If CPU0
instead reads *pmd before promotion and writes set_pmd_at() afterward, it
overwrites the live huge PMD with the deposited zeroed PTE table, leaking
the 2MB folio and causing a pgtable double-free.  Two concurrent
MADV_DONTNEED threads can also race on the uncounted
pte_page->__folio_index pointer, causing a use-after-free in
folio_clear_partial_thp().

[Severity: Medium]
Does clearing PG_partial_thp here bypass the new faulted-count accounting
in zap_present_folio_ptes()?

clear_partial_huge_pmd_lock() clears PG_partial_thp before zap_pte_range()
runs, so folio_test_partial_thp(folio) in zap_present_folio_ptes() is
always false on zaps arriving through zap_pmd_range().  For sub-PMD zaps
with addr > pmd_start, clearing _PAGE_PARTIAL_THP on *pmd also leaves pte0
holding a partial swap entry under a non-partial PMD, so a later fork() in
copy_pmd_range() skips split_partial_thp_pmd().  Replacing the sole caller
of zap_partial_thp_pmd() also leaves zap_partial_thp_pmd() as dead code.

[Severity: Medium]
Does unconditionally clearing partial-THP state on sub-PMD zaps cause
memory bloat and prevent huge-PMD promotion?

Unlike the pmd_is_huge(*pmd) branch above, zap_pmd_range() does not check
next - addr !=3D HPAGE_PMD_SIZE before calling clear_partial_huge_pmd_lock(=
).
A partial MADV_DONTNEED or munmap strips _PAGE_PARTIAL_THP without
splitting the 2MB folio, so the remaining mapped PTEs pin the 2MB folio in
RAM while subsequent faults to unfaulted offsets allocate fresh 4KB pages
on top of it (up to 2x memory usage) and can never promote to a huge PMD.

> diff --git a/mm/rmap.c b/mm/rmap.c
> index 79ba99efb2c8a..bd449404a56a6 100644
> --- a/mm/rmap.c
> +++ b/mm/rmap.c
> @@ -2377,6 +2377,10 @@ static bool try_to_unmap_one(struct folio *folio, =
struct vm_area_struct *vma,
>  			}
> =20
>  			goto finish_unmap;
> +#ifdef CONFIG_PARTIAL_THP
> +		} else if (folio_test_partial_thp(folio)) {
> +			partial_thp_dec_faulted(folio);
> +#endif
>  		} else {

[Severity: Medium]
Is this folio_test_partial_thp(folio) branch reachable?

Every partial THP folio is anonymous (thp_partial_vma_allowable() rejects
non-anonymous VMAs), so execution always enters the preceding
folio_test_anon(folio) branch and jumps to finish_unmap or walk_abort.
Even if moved into the anonymous path, try_to_unmap_one() batches
contiguous PTEs into nr_pages, so this would need
partial_thp_faulted_sub(nr_pages, folio) instead of decrementing by 1, and
the earlier hwpoison and pte_unused branches also unmap present PTEs
without updating the count.

> @@ -2766,8 +2770,13 @@ static bool try_to_migrate_one(struct folio *folio=
, struct vm_area_struct *vma,
> =20
>  		if (unlikely(folio_test_hugetlb(folio)))
>  			hugetlb_remove_rmap(folio);
> -		else
> +		else {
>  			folio_remove_rmap_pte(folio, subpage, vma);
> +#ifdef CONFIG_PARTIAL_THP
> +			if (folio_test_partial_thp(folio) && pte_present(pteval))
> +				partial_thp_dec_faulted(folio);
> +#endif
> +		}

[Severity: High]
Does decrementing partial_thp_faulted here without handling migration
rollback or success cause counter underflow and a folio use-after-free?

When migration rolls back (for instance when pte0 still holds a partial
swap entry or target allocation fails), remove_migration_pte() restores
present PTEs without incrementing partial_thp_faulted, leaving the counter
at 0 so later zaps or migrations underflow and trigger WARN_ON splats.

When migration succeeds, folio_migrate_flags() does not transfer
PG_partial_thp or tail page 4 metadata, and nothing updates
pte_page->__folio_index or clears _PAGE_PARTIAL_THP on *pmd.  After the
source folio is freed, a later munmap() or MADV_DONTNEED calling
clear_partial_huge_pmd_lock() dereferences the dangling
pte_page->__folio_index pointer in folio_clear_partial_thp(), causing a
use-after-free clear_bit on a freed or reallocated struct page.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-partial-hu=
ge-v1-0-9a3fbb223444@tencent.com?part=3D3

