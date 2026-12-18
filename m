Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 52072606A32E
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 12:19:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a11vsSxw
Received: by kanga.kvack.org (Postfix)
	id 149AA6B05C2; Fri, 18 Dec 2026 07:18:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 05E666B0615; Fri, 18 Dec 2026 07:18:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DCA896B0613; Fri, 18 Dec 2026 07:18:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id E66FF6B0612
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 07:18:56 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 3268AC076F
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 12:18:56 +0000 (UTC)
X-FDA: 85557007872.03.DE3F45B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf12.hostedemail.com (Postfix) with ESMTP id 704F54000A
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 12:18:54 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=a11vsSxw;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797596334;
	b=0UX7N+ot/aboQX42TWE+9UTa/IwqHibLeDjbZ+x8gfQWR8G224PZq41QlVnCp6eC7Dx8/c
	kKB6H0kRgBZQE6xM3q07vGg30Jz9USD4RBWjqJL+wrlSc4HD8imJzzN/ORh44NBqNB/YKg
	9E9iuFF0nkhoX2gqZB+oCjbiBY3Y3s4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797596334;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DhxjOCvMhsyDHc2EXpBogvHl2UxztIrMcAyHqXZ3Kls=;
	b=klbyB7i715RrGFKl1zJTiCEnjfqFXZx1elPRFpCUnINSnWs4/gbmY1QTPK92cuylrxCjpr
	ahQ58WhdUMnNvHih5DR93IpUVspaWRx9qfgOOXlSb+3JVWopkr6ZfS/nfb7kAeuP4RrVkh
	hI8UoNTEnuLFWthvmr+snH2ohYxSY8c=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=a11vsSxw;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EC725611B1;
	Fri, 18 Dec 2026 12:18:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 017C81F000D9;
	Fri, 18 Dec 2026 12:18:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797596333;
	bh=DhxjOCvMhsyDHc2EXpBogvHl2UxztIrMcAyHqXZ3Kls=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=a11vsSxw2+Zv62ESvutVLqRg9HRUolEH49gbgBRMvBPApwMHa+3FfncKTxqMol6Yk
	 cpmluTlnJSA1mO8NDFAIr7lgao3hJGPTQxz6D04evnH5TH2PR0ae5imAameNTOlRlK
	 rygrO5xBPULuotEP+YKFLY4I/ZQ7AGuJap0qP+njYr5hpcDHrSpjsVADpQngb7PaxM
	 um6iq5lvmITdRfpHMnZzOT1bUt64QnuQK27Ng77vS6fijjGdBgDTENYvSL8TFGauJs
	 FPc0KyvRAUC0W3cxDFKMqjkF0bNyz0FHlObZhIBEIxMX6CCivZuZmQsLGtXDf8Fmve
	 oUoDJZPfDVrHw==
Message-ID: <sashiko-outbox-277581@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 5/5] mm: thp: partial: fix some pte leaks of partial
 folio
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
In-Reply-To: <20261217-partial-huge-v1-5-9a3fbb223444@tencent.com>
References: <20261217-partial-huge-v1-0-9a3fbb223444@tencent.com>
 <20261217-partial-huge-v1-5-9a3fbb223444@tencent.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 12:18:51 +0000
X-Rspamd-Queue-Id: 704F54000A
X-Stat-Signature: 6j9djq5en5gmziwjgxpctg8xhrqrcr8b
X-Rspam-User:
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797596334-757541
X-HE-Meta: U2FsdGVkX190CqSqWkcmdgpovNSqyGDZfFA68RNXtDA4QBQ6YnK41Evgf6FPMOJucD8KuCRmVMiFORzbn/BgxJaohyOObm4SkemJhVbYQaqxpyxrKXf8yQp/bEQf/KZEERwdeZCz416alWrntJetghBDDoTPM3jyJmIF5HTxYp1wJq+TczmxVIdIIw6wJl+ptayfuFgWFiKCfkQDiOe6TqHpv4jjGueC+9NGDnk4NWA5C/RcL6DnWCRW+UvQN+Rs09d1czUni1+rRhXVz7rd1fd5OI7InDs+qItau4UvsMatpikahyrneTR35fVpUoLgaZF6SFPHa73dv+y15VqyXJ4fOGhgseKhWo5/U4QT1vshhR2OMlb8/FlcxYe9SKShSmWxbioOfplLMeoxINU8KDDbf4+sGlnGLCIhnHZx9pMnBUL5bm1Ni9zzKHWqlZ2hGiFcLRePiH4wVJDfRHglizCeKr626/hXb47YBqQs1CxsFRiBhx3EF/lf2zE0bNsGrudwEKK7Y07cEu+Qvqo2hjVCbz44b/0iGkWBlno7HjlfTqG4Vuni2dHtLkUF5mCJNaj0UffkwzZamyFiCSvxCcQ6AKiJAlOy24YbhFsfh0qGZzX64MLMlftUHpl9qIDqU3OkEenhGm0V7feJc16iWtptQiisNmwgmTolpp0N1XGJMrPSxk94uY2foY0R4HKHD1uLhLHjmNDGlcgaPKy49Q4r4T7NQSmdEVm7QznmQVyjX75bL4Wzbt/SandEb1eId88kfQAMZung8aq1iV3ADntKmmwhw9NX3JVzUvmQyTW4FNm02Wbv1x/LZBzZpHip44cHwVBC/exsAX1R9jLxL1/zKLKirOBIsVFPwbWK0vTtiMVaA750VQItra3nMc2DR7NlVmF7bpDmXTUXQhYnbX4UjLE9hm9rCsfvs13C994ji1jtwlAC4na23JVP+Pf1YNhM0rchq/4Vrd6BsmF
 6Syg2GeN
 vSZ0+dytaIpjT9rOC+8Mnw6HthbdbnW6cEW+KdlccS9PtV/OEXBChRHYtq7GAHoIePqshIf+yhlbv6qVUB9O3PyoOQ/M+DsBXtZAr42lfDnEwEBN4L6VaGTK+pxgM68wVVX9BEFJfBFsbkSJWMP7dZjicmqUu2AnBeUnt/9IIgvg/lkeAShglC5pP490VxQCPloCki746b1rN1jWHUz8WDeYivdJX22ccntvM9UKsks5kwAzSO5nK+POeYt2udLl6SVL71oQxJU/em3DaoGFEnYIjLONf3QmK02Kv0En6TXxgSWT92DyhvmC+seBagdOIerc8xyE4xUxbWUEi+RxyEX9zT4Cg9+YYFaRboFPbX8JRyEOdLK8xzO0Dvh07CeVS12/WxvJUZfw+OBnY/K1IvBkweVCm8jjgpuwsDS9KjnwZKWOnr9QjxrYoss+zwTo7ku9mNB5FPbqJMiyf7PNy8215ALxsOP9rTix9NdxfV1PYUw8fIhIU58DRyp9z0k0zQeKcXJ8ruc4NeIfo0oD7usbx+wmyIzVxZt96GyI2De7LMS+rU3zrzOu7NTrl6xBzAThLZAYA6F0gmsei0cuPNMNtFFVVku+Wiaybl5FoeQz0ZuoNUUqrTCwcziC0+U/P5bedzdJl/9XrswuGH6H4/ujLy1JBOXVPq9xmLdOykVDGc+ZW8zFm+YvU/ycDICr3PHod4EGZugv9xkXLx4YOShuUNBmc620AvVbcXUr+9nfZv8TvAmD4W0fv7vbC6Ww0pRHQBNfRMu3jDnoScS85oFxxZUIXQbk6JrKAb7a+pBIQ46LYgjz9cXNXuOn/jMbnV/sOmXLwhEz9bYOJI1btnrbsOvaJNQJG+RVx
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 21 potential
issues to consider:
- [Critical] mm: partial_meta_fault() overwrites non-present PTEs and
  markers
- [Critical] mm: use-after-free on uncounted folio pointer in
  clear_partial_huge_pmd_lock()
- [Critical] mm: pmd_partial_thp() misidentifies x86_64 PMD migration
  entries, crashing
- [Critical] mm/mremap: missing pmd_present() check corrupts PMD
  migration entries
- [Critical] mm: clear_partial_huge_pmd_lock() called without pmd_lock
  in zap and madvise
- [High] mm: partial_meta_fault() triggers user WARN_ONCE and wrong
  is_swap return
- [High] mm: partial_meta_transfer_huge() warns on legitimate extra
  folio refs
- [High] mm: unzeroed tail page 4 private leaks 2MB folios and warns on
  split
- [High] mm: partial_meta_fault() and move_page_tables() still loop on
  relocated swap
- [High] mm: partial_meta_fault() overwrites non-present PTEs at
  non-zero indices
- [High] mm: do_anonymous_page() partial THP bailout bypasses
  userfaultfd_missing()
- [High] mm: lockset mismatch and missing PMD rechecks in
  partial_meta_transfer_huge()
- [High] mm: partial_meta_transfer_huge() lacks collapse flush, sync,
  and ptlock check
- [High] mm: partial_meta_transfer_huge() ignores VMA bounds and PTE
  protections
- [High] mm/mremap: pmd_partial_thp() check races with
  partial_thp_remap_clear()
- [High] mm: madvise, mprotect, and userfaultfd bypass partial-THP PMD
  handling
- [Medium] mm: CONFIG_PARTIAL_THP lacks arch dependency, breaking
  non-x86 builds
- [Medium] mm: split_partial_thp_pmd() mishandles special PTEs and
  ignores split error
- [Medium] mm: undisclosed WARN_ONCE checks in partial THP fire on
  normal paths
- [Medium] mm: unlocked plain PMD reads in partial THP checks race and
  tear on PAE
- [Medium] mm/mremap: move_page_tables() skips move_normal_pmd() on
  partial-THP PMDs
--

commit c29ff6e0856bba66ea946dd2c51e6d3a38aa9efc
Author: Olice Zou <zoucaox@gmail.com>

mm: thp: partial: fix some pte leaks of partial folio

This commit adds a partial-THP PMD recheck to the zero-page read path in
do_anonymous_page(), adds a read-only/unshare fallback and refcount check in
partial_meta_fault() and partial_meta_transfer_huge(), moves the partial-THP
check in handle_pte_fault() into the non-none PMD branch, and splits
partial-THP PMDs during mremap() in move_page_tables().

> diff --git a/mm/huge_memory.c b/mm/huge_memory.c
> index 2fffa1b471bbe..fb3ebeceb8770 100644
> --- a/mm/huge_memory.c
> +++ b/mm/huge_memory.c
> @@ -5800,6 +5800,7 @@ vm_fault_t partial_meta_transfer_huge(struct vm_fau=
lt *vmf, struct folio *folio,
>  		ClearPageAnonExclusive(folio_page(folio, j));
> =20
>  	folio_clear_partial_thp(folio);
> +	WARN_ON_ONCE(folio_ref_count(folio) !=3D HPAGE_PMD_NR);
>  	/* Adjust refcount: 512 PTE refs =E2=86=92 1 PMD ref */
>  	folio_ref_sub(folio, HPAGE_PMD_NR - 1);

[Severity: High]
Can this WARN_ON_ONCE() fire on legitimate extra folio references?

Holding folio_lock(), pmd_ptl, and ptl does not exclude callers that hold
an extra reference on the folio, such as a user pinning a mapped subpage
via vmsplice() or O_DIRECT, or deferred_split_scan() taking a reference
with folio_try_get() on a folio queued by create_partial_huge_pmd().  That
triggers a spurious warning (and panics panic_on_warn=3D1 systems), while a
refcount below HPAGE_PMD_NR would still underflow in folio_ref_sub()
instead of aborting promotion.

[Severity: High]
Does clearing PG_partial_thp here leave folio_page(folio, 4)->private
non-zero when the folio is later freed or split?

partial_meta_transfer_huge() clears PG_partial_thp while the faulted
counter in folio_page(folio, 4)->private is 512, and
clear_partial_huge_pmd_lock() does the same before zap_pte_range() can
decrement it.  Under is_check_pages_enabled(), __free_pages_prepare()
rejects any tail page with non-zero private via bad_page("nonzero
private") and leaks the entire 2MB folio; on split_partial_thp_pmd(),
__split_folio_to_order() hits VM_WARN_ON_ONCE_PAGE(new_folio->private,
new_head) and leaves order-0 page 4 with a stale private field.

[Severity: High]
Is partial_meta_transfer_huge() missing the TLB shootdown, lockless-walker
synchronization, and lock-aliasing check required to replace a live
PTE-table PMD with a leaf huge PMD?

Calling set_pmd_at() and clearing all 512 PTEs without
pmdp_collapse_flush() leaves remote CPUs with stale 4KB TLB and PDE-cache
entries (inc_mm_tlb_gen() does not send shootdown IPIs), and omitting
pmdp_get_lockless_sync() and mmu_notifier invalidation races with
gup_fast() and secondary MMUs.  In addition, calling spin_trylock(pmd_ptl)
without checking ptl !=3D pmd_ptl always fails when split page-table locks
are disabled and both alias &mm->page_table_lock, permanently preventing
promotion.

[Severity: High]
Can partial_meta_transfer_huge() promote a 2MB huge PMD across split VMAs
and override mprotect() protections?

If a 2MB partial-THP VMA is partially mprotect(PROT_READ) or PROT_NONE,
change_pmd_range() does not clear _PAGE_PARTIAL_THP and on x86 PROT_NONE
PTEs remain pte_present().  Faulting the remaining pages in the writable
half reaches partial_meta_transfer_huge(), which never checks that vma
covers the full 2MB range or that all 512 PTEs match vma->vm_page_prot, so
it installs a single writable 2MB huge PMD spanning both VMAs.

[Severity: Critical]
Can zap_pmd_range() and madvise_free_pte_range() clobber a newly promoted
2MB huge PMD here?

Both callers invoke clear_partial_huge_pmd_lock(..., true) without holding
pmd_lock, under mmap_read_lock only, so their unlocked PMD read-modify-write
races with partial_meta_transfer_huge():

CPU0 (MADV_DONTNEED)              CPU1 (512th page fault)
zap_pmd_range()
  clear_partial_huge_pmd_lock()
    /* no pmd_lock */
    entry =3D pmd_clear_partial()
                                  partial_meta_transfer_huge()
                                    spin_trylock(pmd_ptl)
                                    pgtable_trans_huge_deposit(pgtable)
                                    set_pmd_at(..., huge_pmd)
                                    /* zeroes all 512 PTEs in pgtable */
                                    spin_unlock(pmd_ptl)
    set_pmd_at(..., entry)        <-- overwrites huge PMD with deposited
                                      zeroed PTE table

This leaks the 2MB folio and its PMD rmap, loses user data, and leaves the
deposited PTE page table live in the PMD while still queued on the deposit
list.

[ ... ]

> @@ -5890,8 +5891,26 @@ vm_fault_t partial_meta_fault(struct vm_fault *vmf=
, bool is_swap)
>  		return is_swap ? 0 : VM_FAULT_FALLBACK;
>  	}
> =20
> -	/* Target PTE already present =E2=80=94 nothing to do */
> -	if (pte_present(ptep_get(pte_base + index))) {
> +	cur_pte =3D ptep_get(pte_base + index);
> +	if (pte_present(cur_pte)) {
> +		/*
> +		 * PTE present but not writable =E2=80=94 need to fall back to
> +		 * normal fault path for COW (do_wp_page) handling.
> +		 * Clear partial PMD so subsequent faults go through
> +		 * the normal PTE path directly.
> +		 */
> +		if (!pte_write(cur_pte) || (vmf->flags & FAULT_FLAG_UNSHARE)) {
> +			WARN_ONCE(1, "partial_meta_fault: read-only PTE, "
> +				  "flags=3D0x%x pte=3D0x%lx addr=3D0x%lx\n",
> +				  vmf->flags,
> +				  (unsigned long)pte_val(cur_pte),
> +				  vmf->address);
> +			pte_unmap_unlock(pte_base, ptl);
> +			clear_partial_huge_pmd_lock(mm, vma, vmf->pmd,
> +						    pmd_start, false);
> +			return VM_FAULT_FALLBACK;
> +		}
> +		/* PTE already present and writable =E2=80=94 spurious fault */
>  		pte_unmap_unlock(pte_base, ptl);
>  		return 0;
>  	}

[Severity: Critical]
Does partial_meta_fault() silently overwrite non-present PTEs and markers
at non-zero indices?

cur_pte is only checked for pte_present(cur_pte) and never for
pte_none(cur_pte).  When MADV_GUARD_INSTALL writes PTE_MARKER_GUARD into an
unfaulted slot (guard_install_pmd_entry() only aborts on pmd_trans_huge()),
or when reclaim/migration installs a swap, migration, or hwpoison entry
without clearing _PAGE_PARTIAL_THP, a subsequent fault falls through to
map_page and overwrites that entry with a writable present PTE, bypassing
guard-page SIGSEGV protection and leaking swap slots or corrupting
migration accounting.

[Severity: High]
Can unprivileged userspace trigger this WARN_ONCE() on normal read-only or
unshare faults, and does returning VM_FAULT_FALLBACK break do_swap_page()?

change_pmd_range() does not clear _PAGE_PARTIAL_THP, so mprotect(PROT_READ),
NUMA-hinting PROT_NONE PTEs, and UFFDIO_WRITEPROTECT routinely leave
present non-writable PTEs under a partial-THP PMD, and FOLL_PIN|FOLL_LONGTE=
RM
sets FAULT_FLAG_UNSHARE even on writable PTEs.  Every such fault triggers
WARN_ONCE() and tears down the partial PMD; moreover, returning
VM_FAULT_FALLBACK unconditionally instead of (is_swap ? 0 :
VM_FAULT_FALLBACK) trips WARN_ON_ONCE(ret) in do_swap_page() when is_swap
is true.

[Severity: Critical]
Is clear_partial_huge_pmd_lock() dereferencing a potentially freed folio
through pte_page->__folio_index?

create_partial_huge_pmd() stores an uncounted raw folio pointer in
new_pte->__folio_index.  If the folio is migrated and freed by
migrate_folio_unmap() -> try_to_migrate() (which does not pass
TTU_SPLIT_PARTIAL_PMD) or swapped out by try_to_unmap_one(),
_PAGE_PARTIAL_THP stays set on the PMD, and calling
clear_partial_huge_pmd_lock() here or from move_page_tables() executes
folio_clear_partial_thp(folio) on a freed or reallocated struct page
(use-after-free).

[Severity: High]
Can a relocated SWP_THP_PARTIAL swap entry still cause an infinite fault
loop after this change?

clear_partial_huge_pmd_lock() clears _PAGE_PARTIAL_THP on the PMD without
removing pte0's SWP_THP_PARTIAL swap entry.  If mremap() then moves that
page to a non-zero PTE index in a new PMD, move_page_tables() sees
pmd_partial_thp(*old_pmd) as false and copies the swap entry verbatim; a
fault on the remapped page reaches partial_meta_fault(vmf, true) under
!pmd_partial_thp(*vmf->pmd), which reads ptep_get(pte_base) (index 0)
instead of pte_base + index, fails pte_same(), and returns 0 without
clearing the entry, looping forever and leaking the folio ref and rmap.

[Severity: Medium]
Neither the WARN_ON_ONCE() in partial_meta_transfer_huge() nor this
WARN_ONCE() in partial_meta_fault() is mentioned in the commit message, and
both fire on routine paths (GUP/deferred_split_scan() refs and
mprotect/NUMA/FAULT_FLAG_UNSHARE faults).  Should these warnings be removed
or guarded so normal workloads do not trigger kernel warning splats?

[Severity: High]
Can dropping pte_lock before clear_partial_huge_pmd_lock() race with a
concurrent 512th subpage fault and promote an already-cleared PMD?

partial_meta_fault() checks pmd_partial_thp(*vmf->pmd) under pte_lock,
while clear_partial_huge_pmd_lock() clears it under pmd_lock, and
partial_meta_transfer_huge() never rechecks pmd_partial_thp(*vmf->pmd)
after acquiring pmd_ptl:

CPU0 (RO / UNSHARE fault)         CPU1 (512th subpage fault)
partial_meta_fault()
  pte_unmap_unlock(pte_base, ptl)
                                  partial_meta_fault()
                                    pte_offset_map_lock(..., &ptl)
                                    pmd_partial_thp(*vmf->pmd) =3D=3D true
                                    /* maps 512th page */
                                    partial_meta_transfer_huge()
  clear_partial_huge_pmd_lock()
    pmd_lock()
    /* clears _PAGE_PARTIAL_THP */
    spin_unlock(pmd_ptl)
                                      spin_trylock(pmd_ptl) succeeds
                                      /* no pmd_partial_thp() recheck */
                                      set_pmd_at(..., writable 2MB PMD)
                                        <-- promotes cleared PMD

The same missing recheck lets partial_meta_transfer_huge() promote a PMD
after zap_pmd_range() clears _PAGE_PARTIAL_THP, causing zap_pte_range() to
skip zapping the 2MB range.

[Severity: High]
Do madvise(), mprotect(), and userfaultfd() still bypass partial-THP PMD
handling?

guard_install_pmd_entry(), change_pmd_range(), mfill_establish_pmd(), and
move_pages_pte() do not check or clear pmd_partial_thp().  As a result,
MADV_GUARD_INSTALL and UFFDIO_WRITEPROTECT markers are silently overwritten
by partial_meta_fault(), UFFDIO_ZEROPAGE and UFFDIO_COPY inject zero or
order-0 pages directly into partial-THP PMDs, and UFFDIO_MOVE fails with
-EFAULT on pte0's SWP_THP_PARTIAL entry.

> diff --git a/mm/memory.c b/mm/memory.c
> index 094dd709bc0f0..1031ba50ddcb2 100644
> --- a/mm/memory.c
> +++ b/mm/memory.c
> @@ -5640,6 +5640,23 @@ static vm_fault_t do_anonymous_page(struct vm_faul=
t *vmf)
>  				vmf->address, &vmf->ptl);
>  		if (!vmf->pte)
>  			goto unlock;
> +
> +#ifdef CONFIG_PARTIAL_THP
> +		/*
> +		 * Re-check PMD partial flag under pte_lock, same as the private
> +		 * page path below. create_partial_huge_pmd sets pmd_partial_thp
> +		 * atomically (under pmd_lock) together with pte0, but only fills
> +		 * pte0 =E2=80=94 the other sub-page PTEs stay none. Without this chec=
k a
> +		 * concurrent read fault that entered while the pmd was still
> +		 * none could install a read-only zero page into a partial-THP
> +		 * PTE table, which later forces a spurious partial teardown on
> +		 * the first write. Bail out and let the fault be re-routed to
> +		 * partial_meta_fault.
> +		 */
> +		if (pmd_partial_thp(*vmf->pmd))
> +			goto unlock;
> +#endif
> +
>  		if (vmf_pte_changed(vmf)) {
>  			update_mmu_tlb(vma, vmf->address, vmf->pte);
>  			goto unlock;

[Severity: High]
Does bailing out before userfaultfd_missing(vma) break
UFFDIO_REGISTER_MODE_MISSING on a racing read fault?

thp_partial_vma_allowable() does not reject userfaultfd_armed(vma), so a
concurrent read fault on a VM_UFFD_MISSING VMA that sees
pmd_partial_thp(*vmf->pmd) here returns 0 without delivering
VM_UFFD_MISSING.  On retry, handle_pte_fault() routes the fault to
partial_meta_fault(), which never checks userfaultfd_missing(vma) and
silently maps a zeroed subpage instead of notifying userspace.

[Severity: Medium]
Should the unlocked PMD reads here, in handle_pte_fault(), in
partial_meta_fault(), and in move_page_tables() use pmdp_get_lockless()?

Dereferencing *vmf->pmd or *old_pmd without holding pmd_lock races with
concurrent PMD writers (KCSAN data race), and on 32-bit CONFIG_X86_PAE
where _PAGE_PARTIAL_THP is bit 57 in the upper 32-bit word, a plain load
can tear across the two halves of the PMD entry.

> @@ -6737,14 +6754,15 @@ static vm_fault_t handle_pte_fault(struct vm_faul=
t *vmf)
>  		 */
>  		vmf->pte =3D NULL;
>  		vmf->flags &=3D ~FAULT_FLAG_ORIG_PTE_VALID;
> -#ifdef CONFIG_PARTIAL_THP
> -	} else if (pmd_partial_thp(*vmf->pmd)) {
> -		if (!partial_meta_fault(vmf, false))
> -			return 0;
> -#endif
>  	} else {
>  		pmd_t dummy_pmdval;
> =20
> +#ifdef CONFIG_PARTIAL_THP
> +		if (pmd_partial_thp(*vmf->pmd))
> +			if (!partial_meta_fault(vmf, false))
> +				return 0;
> +#endif
> +

[Severity: High]
Moving the partial-THP check inside the else branch lets a
VM_FAULT_FALLBACK return fall through to do_swap_page() /
handle_pte_marker(), but does partial_meta_fault() actually return
VM_FAULT_FALLBACK for non-present marker or swap PTEs at non-zero indices?

Because partial_meta_fault() skips the pte_present(cur_pte) block without
checking pte_none(cur_pte), non-present markers such as PTE_MARKER_GUARD or
PTE_MARKER_UFFD_WP never fall through here and are overwritten with a
present writable mapping instead.

[Severity: Critical]
Can pmd_partial_thp(*vmf->pmd) misidentify a non-present x86_64 PMD
migration or device-private entry and crash the kernel?

On x86_64, pmd_partial_thp() tests bit 57 (_PAGE_BIT_SOFTW4) without
checking pmd_present(), and __swp_entry() L1TF-inverts the PFN offset
across bits 9..58, leaving bit 57 set for every valid physical PFN.  If a
concurrent migration installs a PMD migration entry, handle_pte_fault()
calls partial_meta_fault(), pte_offset_map_lock() returns NULL, and
clear_partial_huge_pmd_lock() runs pmd_page(*pmd) on the inverted swap
entry, dereferencing an out-of-bounds vmemmap pointer and clearing bit 57
of the live migration entry.

> diff --git a/mm/mremap.c b/mm/mremap.c
> index 70b7264aa6bf5..fc855a470e08d 100644
> --- a/mm/mremap.c
> +++ b/mm/mremap.c
> @@ -845,6 +845,17 @@ unsigned long move_page_tables(struct pagetable_move=
_control *pmc)
>  		if (!new_pmd)
>  			break;
>  again:
> +#ifdef CONFIG_PARTIAL_THP
> +		if (pmd_partial_thp(*old_pmd)) {
> +			/*
> +			 * the partial-THP huge page being demoted by an
> +			 * mremap move, clear the partial pmd
> +			 */
> +			split_partial_thp_pmd(mm, pmc->old, old_pmd,
> +					      pmc->old_addr);
> +			/* Fall through: now a normal PMD of order-0 pages. */
> +		} else
> +#endif
>  		if (pmd_is_huge(*old_pmd)) {
>  			if (extent =3D=3D HPAGE_PMD_SIZE &&
>  			    move_pgt_entry(pmc, HPAGE_PMD, old_pmd, new_pmd))

[Severity: Medium]
Does adding pmd_partial_thp() calls in generic mm/ code break builds on
non-x86 architectures?

config PARTIAL_THP in mm/Kconfig has no architecture dependency (such as
depends on X86_64), while pmd_partial_thp() and _PAGE_PARTIAL_THP are only
defined under arch/x86/.  In addition, arch/x86/include/asm/pgtable_types.h
defines _PAGE_PARTIAL_THP as bit 57 without a CONFIG_X86_64 ||
CONFIG_X86_PAE guard, overflowing 32-bit pteval_t on x86-32 non-PAE.

[Severity: Medium]
Can split_partial_thp_pmd() mishandle special PTEs or silently leave the
compound folio unsplit?

When pte0 is not a thp_partial swap entry, split_partial_thp_pmd() scans
present PTEs with raw pfn_to_page(pte_pfn(val)) and folio_get()/folio_put()
instead of vm_normal_folio(); a special ZERO_PAGE PTE (e.g. from
UFFDIO_ZEROPAGE) or an order-0 folio at a lower slot causes it to touch the
special page's refcount and return early on !folio_test_large(folio)
without splitting the 2MB folio.  It also ignores the return value of
split_huge_page_to_list_to_order(), leaving the folio unsplit on -EBUSY or
-ENOMEM.

[Severity: Critical]
Checking pmd_partial_thp(*old_pmd) before pmd_is_huge(*old_pmd) without
pmd_present(*old_pmd) matches every x86_64 PMD migration and device-private
entry because L1TF offset inversion in __swp_entry() sets bit 57
(_PAGE_PARTIAL_THP) for all valid PFNs.  On any mremap() of a migrating 2MB
THP, split_partial_thp_pmd() -> clear_partial_huge_pmd_lock() treats the
migration entry as a page-table pointer, dereferencing a bogus vmemmap
entry and corrupting bit 57 of the live PMD migration entry.

[Severity: High]
Can this pmd_partial_thp(*old_pmd) check race with
partial_thp_remap_clear() and relocate pte0's SWP_THP_PARTIAL entry?

move_page_tables() tests *old_pmd without pmd_lock or anon_vma_lock, and a
non-merging mremap() skips anon_vma_lock in move_ptes():

CPU0 (mremap)                     CPU1 (try_to_migrate_one)
                                  partial_thp_remap_clear()
                                    clear_partial_huge_pmd_lock()
                                      /* clears _PAGE_PARTIAL_THP */
move_page_tables()
  pmd_partial_thp(*old_pmd) =3D=3D 0
  move_ptes()
    /* moves pte0 swap entry to
       non-zero slot in new_pmd */
                                    pte_offset_map_lock()
                                      /* sees pte0 is none, exits */

A subsequent fault on the relocated address hits partial_meta_fault(vmf,
true), which only checks pte_base (index 0) and loops forever while leaking
the folio rmap and refcount.

[Severity: Medium]
Does the trailing else here defeat the O(1) move_normal_pmd() fast path for
PMD-aligned mremap()?

Even when extent =3D=3D PMD_SIZE, split_partial_thp_pmd() unconditionally
dissolves the 2MB compound folio into 512 order-0 pages, and the else skips
the NORMAL_PMD move block right below it, forcing a new PTE page-table
allocation and up to 512 unbatched per-PTE moves in move_ptes().  Dropping
the else restores move_normal_pmd() after splitting, or PMD-aligned
partial-THP PMDs could be moved at the PMD level without splitting.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-partial-hu=
ge-v1-0-9a3fbb223444@tencent.com?part=3D5

