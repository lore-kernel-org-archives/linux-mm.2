Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2362F606A321
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 16:44:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N5UZjq8o
Received: by kanga.kvack.org (Postfix)
	id 82B3D6B05BB; Tue, 15 Dec 2026 11:43:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7DB946B05BC; Tue, 15 Dec 2026 11:43:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6CA396B05BD; Tue, 15 Dec 2026 11:43:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 4094F6B05BB
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:43:58 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id B3C69120775
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 16:43:53 +0000 (UTC)
X-FDA: 85546789146.29.F62BA4D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id 09EAF20006
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 16:43:51 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=N5UZjq8o;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797353032;
	b=zT1dFPdBIgNPP/1Fy0QQhvHurLWxXNBQdZx3asi5sGFo2dT4h+LtXgx/DH1+324fIcV9Rs
	9pDgtLkpItjUP9eao5fAR1vJITGkgKFPaK52jSH4ahjmHV28J9bsvEfkRqUP36xt1BekQ9
	BaGtfFyAH99e45VLLoyI6L/Cc3eXSK0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797353032;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RyUly0hmcYSgjgOKfjFWgJeMknhx6S42G4oIjngnIU4=;
	b=S2Ap9F+eiQYTSOSeqRf4vFxSvMYyxMqBlv8aTs/YltOufPMrYcCOmYyY/m0EbMnKOIkL6P
	4aro8VZm5mOnvnB/QvQgcluJ1pVpzzzvr3O3/CgwLEvDRcxyK7wCXglRmmP7cglBORfVLu
	6TWiJCkDaijX2rbab4xcBJpZ72te1As=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=N5UZjq8o;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 51BC542A6C;
	Tue, 15 Dec 2026 16:43:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 735AE1F00936;
	Tue, 15 Dec 2026 16:43:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797353031;
	bh=RyUly0hmcYSgjgOKfjFWgJeMknhx6S42G4oIjngnIU4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N5UZjq8oQikp1jFjznnhY+Zbmy7AO/GAhLf8rPYvcgsaSzkEUsbnY2vWQb7mtzBRH
	 Uk7RytyzoQFfV44Bo40GMRL2NT0Kb9FbID4FDJDlZtH2kB9YU94JUI4xgVaJRiWzYA
	 rK80dw9nxJ073QDlje+b+Ek4cFn0Lio9WZF4ioXCWN8r/EH2vqOIWBqpyA5ZFATIwT
	 nvxHlQxJF3iLzDREeATpDnJSXlKDWk9Gba0WU4aJw1ANfomtIMdX3CsHbXYqSwbLjI
	 6vrJ3NHMWa0wNG44AiEGA7941sP+8Xjk6MiaAwM/f2kHQH/OGRlbVQPx/EuAE7ZLwX
	 Ebfa7RG4b3h2w==
Message-ID: <sashiko-outbox-271104@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 12/14] arm64/mm: Preserve contiguous PTE layout
 across protection changes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ryan Roberts" <ryan.roberts@arm.com>, "Catalin Marinas" <catalin.marinas@arm.com>, "Will
 Deacon" <will@kernel.org>, "Mark Rutland" <mark.rutland@arm.com>, "Aneesh
 Kumar K.V" <aneesh.kumar@kernel.org>, "Andrew Morton" <akpm@linux-foundation.org>, "Nick
 Piggin" <npiggin@gmail.com>, "Peter Zijlstra" <peterz@infradead.org>, "David
 Hildenbrand" <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, "Lorenzo Stoakes" <ljs@kernel.org>, "Dev Jain" <dev.jain@arm.com>, "Linu
 Cherian" <linu.cherian@arm.com>
Cc: linux-mm@kvack.org
In-Reply-To: <20261214164156.176202-13-ryan.roberts@arm.com>
References: <20261214164156.176202-1-ryan.roberts@arm.com>
 <20261214164156.176202-13-ryan.roberts@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 16:43:50 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 09EAF20006
X-Stat-Signature: 8g1txt4one33y5mojehxy4q6bd9skkij
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797353031-331239
X-HE-Meta: U2FsdGVkX1+8bbIu3n3f9rRHutBJX14dWv3PEykA7ROQBPn1ExhHJKQ5QpfNR4V+uQUaGClUpb0Zd8tscX6Du0GCFGSJBBMYhM+y2mfnF+jJdFclsL9u2ouHxPQLoln70bF7VKrSNAWcYzSxzpna2pHOBNnbOz9zrCkkY4bvsRnnkFbhrr7ptovXSUCB5ZWSv/5KP5aQLXPpymmBBBLbPbCHqpTpsEihoMbrMFxxUy1A3/2Y5ecwNqi1UozzF2SE7mKK2gNyV/oNd1YPiofHSUzWem4GXyahjE+bhmukhH7uHP0086BKcUrvSeUajS7AbDYlbBNTdLbfLoLfYQ6nVkDhxqr+D7Mcv2gjOmvBN4V599t170+Ryjdn8n2N7z8jAqoScqJskRaRs7zifvxyyo1Lc7YNtNyAXlUuFCqwMJ19A4Pzy2GtnqkNrcxYAqqEvnCQTQXEJ6VMJkNHX55dHxVPpFfuao4WKuZ5Ccm4OAjDIKHz37GB7/juv6n3IKS3smBtz3dTPlAjfDWRVy8fgwrxnT1u624z+OnNaVF9ehrGSwM5ienrFHW6KBLYDnsVlhk1H593SZq/aI7uT0sXhCY4bAWrquERHNhu/9oa24QlJMwlfeCwFP2Iwhx0vRHOaNE8GrRrhmBtIVNRh1tG3iXf4XfoKnmOQss8UL28vYctDeGwKLv3jXehatiFTPCMo4M0SKqJ8IczhuIeHbZofXZs2BO+u2ryG3qjjZVF6eDmLT2m6BynByzbrLMIdYAaxT5Qz2EFOVMobZKj/l4gsfoT0JGzXCi/A8J60/Jqluxq4jzo8MSUAI9VnwVvttV4WVvhS0uzf1auNTJptwHPOPhUM4vNGyaCjLEjCmeoEFcRep+id/sQ/Eb0TH/DZ0tKePohy2BbvDsWvZYjxXii3CSBHx47wZ+c5DPtr8TBT47o4xluGeNb25CPfFlBhiJvWIJ7OaD2TiH3d6GaLWT
 dKpfAkvb
 5WqIuN9SHFChVolsvds951Wp7b2NH/Tiw32XJ8DdqnVpSugryiTrrdkfSh3GX3CFyfzVh7hMWN61Pn7ChMUADbTHKTY5hqCQD0RTzu7EZGhjIseDdtp+VmkzgFc4Zpjf/LaXCYeIXjy7hMBExBVZI9T+XDjNh0ikll1YT0KQXjKm8h1MfYSxNC10XByN/NKOftOlW7Hskt9jFqbDOX4VNmvQKOXvPS7DMoGfNJ6ZrTv5NvDi6RZi6W2kYsKNoSPzzEgNVHBzWj60ceZt/FBVzkVv599IXv60ALIe41gJQKNXqyi1DqTzGvYLFRWfg/Pv2edyWAacBhmfTsaaZsGxD3I+VBZ7mskH+JCsnI/VBwK2qjxqIw++zcMHFOeIBm4WdFWHEqAzbRuprsti3ImpabhQmIbq694EnDuWs+D5xm71mjV8JBp3xtcpfpbPmk8sDClYGGfPJsUvmnd2a0z6wXVI6vsiEpvd5/vucKDp91a3LJeiIJHlT2N9J+0PrJpyFcawRNXJZeTWazHfzIcOsBJmZ2prNUg5MLYWZ4EiUMUFXU4sDCgu8hdnLje2zgJEoMFs9qTeZvUhZ+V8ESojYSOTblL+GgbjqyFXVzanD0pQJkEdSOAMbbNijAmSQeAGEZY9nby1xEkzvG2KqrTlFoGxumEbgdXMAX9PVSN1/yDSsJWdiWIvuff5KB83lApcFViwuNAb7ZPxm9djo1VgsaGC4RkgP44Evj75DMz1EOMG0Cbbwc5jwo/0PIqgKn5h4O9YdlC9/IWlV687uV9cBnGMqPcrORdgslzWVvCaBzXAlT5DDKyXE/VeDbw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] arm64/mm: partial-block TLBI in modify_prot_commit_ptes()
  breaks SMMUv3 SVA
- [Medium] arm64/mm: unconditional broadcast TLB flush unfolding
  PROT_NONE contptes
- [Low] arm64/mm: modify_prot_commit_ptes() stops folding nr > 1 batches
  on BBML3
--

commit 661f8bf23c6b2a3d7a4943f5adf65c47cfb62830
Author: Ryan Roberts <ryan.roberts@arm.com>

arm64/mm: Preserve contiguous PTE layout across protection changes

This commit updates modify_prot_commit_ptes() and the contpte helpers to
preserve PTE_CONT on whole blocks, including present-invalid (PROT_NONE)
blocks, and to invalidate partial commit edges on systems without BBML3.

> diff --git a/arch/arm64/include/asm/pgtable.h b/arch/arm64/include/asm/pg=
table.h
> index a7bced9b9b8fc..c3f4cf8272957 100644
> --- a/arch/arm64/include/asm/pgtable.h
> +++ b/arch/arm64/include/asm/pgtable.h

[ ... ]

> @@ -1630,14 +1635,14 @@ static __always_inline void contpte_try_fold(stru=
ct mm_struct *mm,
>  static __always_inline void contpte_try_unfold(struct mm_struct *mm,
>  				unsigned long addr, pte_t *ptep, pte_t pte)
>  {
> -	if (unlikely(pte_valid_cont(pte)))
> +	if (unlikely(pte_present_cont(pte)))
>  		__contpte_try_unfold(mm, addr, ptep, pte);
>  }

[Severity: Medium]
Does unfolding present-invalid (PROT_NONE) contiguous PTEs here trigger
an unnecessary broadcast TLB flush in contpte_convert() once
mm_tlb_flush_pending(mm) has returned to zero?

On systems without BBML3, contpte_convert() unconditionally calls
__flush_tlb_range().  After change_prot_numa() completes tlb_finish_mmu(),
steady-state NUMA hinting faults in do_numa_page() ->
numa_rebuild_large_mapping() rebuild each page one PTE at a time under
vmf->ptl, unfolding on page 0 and re-folding on page 15 of every
CONT_PTE_SIZE block.  That doubles synchronous broadcast TLB shootdowns
from 32 to 64 per 2MB PTE-mapped large folio, even though a present-invalid
PTE cannot be cached in the TLB when pte_accessible(mm, pte) is false.

Gating the flush in contpte_convert() on pte_accessible(mm, pte) would
avoid the extra shootdowns.

[ ... ]

> diff --git a/arch/arm64/mm/mmu.c b/arch/arm64/mm/mmu.c
> index a61464cf73673..e30c01edfc7fc 100644
> --- a/arch/arm64/mm/mmu.c
> +++ b/arch/arm64/mm/mmu.c
> @@ -2336,7 +2336,41 @@ void modify_prot_commit_ptes(struct vm_area_struct=
 *vma, unsigned long addr,
>  			     pte_t *ptep, pte_t old_pte, pte_t pte,
>  			     unsigned int nr)
>  {
> -	set_ptes(vma->vm_mm, addr, ptep, pte, nr);
> +#ifdef CONFIG_ARM64_CONTPTE
> +	VM_WARN_ON(pte_cont(old_pte) !=3D pte_cont(pte));
> +
> +	if (pte_present_cont(old_pte)) {
> +		unsigned long end =3D addr + nr * PAGE_SIZE;
> +
> +		/*
> +		 * A commit can cover only part of the range cleared at start
> +		 * and split a block that was cleared in full. Invalidate the
> +		 * addresses which may be transitioning contpte -> !contpte
> +		 * before installing their PTEs.
> +		 */
> +		if (!IS_ALIGNED(addr | end, CONT_PTE_SIZE) &&
> +		    !system_supports_bbml3()) {
> +			unsigned long head_end =3D ALIGN(addr, CONT_PTE_SIZE);
> +			unsigned long tail_start =3D ALIGN_DOWN(end, CONT_PTE_SIZE);
> +
> +			if (addr < head_end)
> +				__flush_tlb_range(vma, addr, min(head_end, end),
> +						  PAGE_SIZE, 3, TLBF_NOWALKCACHE);
> +
> +			if (tail_start < end && tail_start >=3D head_end)
> +				__flush_tlb_range(vma, tail_start, end,
> +						  PAGE_SIZE, 3, TLBF_NOWALKCACHE);
> +		}
> +
> +		contpte_set_ptes(vma->vm_mm, addr, ptep, pte, nr);

[Severity: High]
Can flushing only the partial sub-block ranges here break Arm SMMUv3 SVA
invalidation on hardware requiring ARM_SMMU_OPT_FULL_CONT_RANGE_INV?

In mm/mprotect.c, commit_anon_folio_batch() can split a cleared
CONT_PTE_SIZE block with mixed PageAnonExclusive() subpages into unaligned
sub-batches (including nr =3D=3D 1) and call modify_prot_commit_ptes() on e=
ach.
__do_flush_tlb_range() forwards those exact partial [start, end) bounds to
mmu_notifier_arch_invalidate_secondary_tlbs().

For Arm MMU-700 (erratum 3777127) and MMU-S3 (erratum 3673557), a single
range invalidation must span the full contiguous block.  When a split
sub-batch has nr =3D=3D 1, arm_smmu_tlbi_add_range_cmd() also downgrades the
request to a non-range single-page invalidation (tg_enc =3D 0), allowing
stale contiguous IOTLB entries to survive alongside the newly installed
non-contiguous PTEs.

Aligning the edge invalidations to CONT_PTE_SIZE boundaries, as
contpte_convert() does, would satisfy the full-block invalidation
requirement.

> +	} else {
> +		__set_ptes(vma->vm_mm, addr, ptep, pte, nr);
> +		if (nr =3D=3D 1)
> +			contpte_try_fold(vma->vm_mm, addr, ptep, pte);
> +	}

[Severity: Low]
Should this branch still fold nr > 1 batches when system_supports_bbml3()
is true?

Previously modify_prot_commit_ptes() called set_ptes(), which re-folded
aligned CONT_PTE_SIZE blocks via contpte_set_ptes().  With this change, a
previously unfolded large folio undergoing a batched mprotect() in
prot_commit_flush_ptes() is never re-folded even on BBML3 systems where
folding needs no BBM invalidation, leaving it demoted to base-page TLB
entries and keeping pte_batch_hint() at 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214164156.1762=
02-1-ryan.roberts@arm.com?part=3D12

