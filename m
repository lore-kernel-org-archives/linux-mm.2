Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DC1E7606A32E
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 12:18:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nWzgRsoJ
Received: by kanga.kvack.org (Postfix)
	id DCBAE6B0610; Fri, 18 Dec 2026 07:18:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D7CC06B0611; Fri, 18 Dec 2026 07:18:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C6B156B0612; Fri, 18 Dec 2026 07:18:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9D5816B0610
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 07:18:54 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 0DCD380736
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 12:18:54 +0000 (UTC)
X-FDA: 85557007788.18.0362F3E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf25.hostedemail.com (Postfix) with ESMTP id 4F533A0005
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 12:18:52 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nWzgRsoJ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797596332;
	b=wz+n5vHMKMYaejs6if8hVYizN9CGymd3Vj0/V31Hj35Bf6uHfUWGgqq7L/Ef77li5zzoaj
	enFIlYzg0jWDlCnRjeAf2JSk3UC1YAdlWTPax7IxSsFqSQBFludmV8cLyVMCkOG/dAVRwV
	WJGc1yqgfO2zf65T/6rXqjQ1E2B4IcM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797596332;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5PLusggX9Oaln8Yk1NfUFcCgxLH5spTYdNNO6SAts4A=;
	b=zcaIcswgNSqqbi9QB6tjRpJ+4iUmVpG5n/3srGSn+pbJsHh4T7AbR6XOYIdmUorfuQ7yXq
	rQ9u08x4AHW6Qp02R/NWbv+3IXzaRMFQMZQcDmVahXZ6HVApB7nSBVeM5hnu00VbwdV+ay
	e51qrReTsz9H//Xc5gOdw87TGdf3OM8=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nWzgRsoJ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CB72860D76;
	Fri, 18 Dec 2026 12:18:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFE401F000E8;
	Fri, 18 Dec 2026 12:18:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797596331;
	bh=5PLusggX9Oaln8Yk1NfUFcCgxLH5spTYdNNO6SAts4A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nWzgRsoJUyeuDB+ko3QDAYtuoIKNZ11s1gNpZvRnn+4W5uy5WlIsaz0pjt15RQ4O5
	 B/pPe/067PbmFYXeVaMEL6iYjo/iVUxOfNzhyxxVt/4F0Mh2Dy8N39+9+ZoELvuLJB
	 10cZfPDqiIGNcDydqesL+6QML695lzvy3mu2lq1iv+6H4wJFwPB93RHunowYq3Lr8s
	 3oODcBv4JbgommfdSpBlT08NeJsF9mjP6+b2Pz/gk2Sc80l2VIRaKDuXJzTi3yUpPI
	 37tRXAU9TUENj+QtdHUru1s5yxPxI60NPkLdOStZix9Eyw9iuRCSP7uoLlWV7nVWQe
	 7Q+rEOls8IO9g==
Message-ID: <sashiko-outbox-277580@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 4/5] mm: thp: partial: support deferred split of
 partial huge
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
In-Reply-To: <20261217-partial-huge-v1-4-9a3fbb223444@tencent.com>
References: <20261217-partial-huge-v1-0-9a3fbb223444@tencent.com>
 <20261217-partial-huge-v1-4-9a3fbb223444@tencent.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 12:18:49 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 4F533A0005
X-Stat-Signature: cjrbxbrt5ft3itxwb7pn1mr5hyzcoj1c
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797596332-239723
X-HE-Meta: U2FsdGVkX1/JPqZlO3iubrrqzC1Q6XrdHOhSu9+eG6cY8e+FwxRTXjm4PgpiCy54ftehTUotQR6ONTZUcRNMgNQIn+t9L6S2TxsqtJ5Txz1Zi5a/OgzJqGUNFOvJckXmQmGeQ7p2wC09kHgMo9R66ujyIajCTUHpVnIQ2OTt+nkE8C6D3bPgeUHRxll78Us6i/1k3g+o7QO8BihoSp1cSjt5PGipVTIlkCinPNWaaKBWv/XDR5iOE031iMjob1ab7lRXZD3pzsDEZDPlSa1r1+UI8Ofn/CLOTytJlTgLDpWak68RCkaoJFCklmCk69pdzbWRNt9SYRpVKlu8oU1ubz+b7NNTzTVD6KiCde7IXxCe6c1BkL8HTA1YtleOuMveSSahURBopZgu7xAFO1ljJeu7TmcZNGxq3UT2oZXn7TCu252apsFaM9cdMV9ImQq238RbahlvgEijeUDhqJ/A0QZG5Fg2E518ujmznzI03d0NxZEsFb8h/20Y68D4vFermlnjJnersN3QLBmiLL9DqqBfkAVQ14Er4PkDoX9MfeevtyHJEh+T/NAoHm7z7MjSP4XSiX6sQwzBML5r9wThNJNK4OB157ghjVqNwhX9WSl1h3hi333KU5b/rX7Zomn/RgwlEORAaeq8OwJSJhsCuPcCdmpHFeywTzQ+XQJs5BPpGrILPTD4YFDCT5qxIbkgApRR/ZtuTstusO84XyA7teKAbq0ksApUfT4fFQwTGoKls1ME/OjH38kRLW8PocPru35amLKYFxlsHBodSSbca3hAF+x3dU9BHymeaiL/R/Vw/P6VBBUEwf4Htk057nq8nT403gnhpGRebGMRkRtSzV61hLcdudF9RPygFU3xrg2xDurPqvac2BPRVxQdgtRcxlCkhYcNP3fJgnz1IPtl6dQzFOFVrGfYT03PjQ6Fi39Y0kJLp7dQC0vv/Z/gPgScLCn5Ka31LFvK2aRWEf5
 i8TwEoTF
 lzJTqG/qnuzsbfYHFa2GEfWPhM9a0Z3A9kHodKcZN0mMO/vU8bjs6jefnqLVuT96g8wCrwto7I0W5v51jiD7lcKaTIX76zK1Fe8Nv1LEwxqiP2wmzcp+t9MghQIrjDXf6A1Vcr3ZKYaqdARknRDJ76k5Y8PVqhobmzCqr1QtY5E2KmXdiLhdc+L2fcbDfXr06DTbGrxSiOCwR3GplwzDdS6jISyXx0QWl1+wfBg8mSSW39fPutPlrZ8u2XN/WfVvD76z0/kZy9pmkZ4g9G/YR23HPE/ViRDDw0rLkK7kny6lQHm68xyVyVREUOxhekBNrZxnN0d+iodVPixz5YE+kWyt1IyO2Y7kcc51is980+h6G4MzBzF/LB4vKWjzorheDXr3aOZgSkJ5DBRAcDzHdSV92bCWhUWeDBIMDehy+tRzhLgKHhi534PqEga1CXUlJdGRD6qyuLX68fyeWImXy1YYZauMXsylbgxHkvD80afWgAHC2KKOmtSl1c2tazjH21YJaQyBJvAWeZ7wiR4ODhkEd79trmKVSo+5DE/MlXdTMbUJ9DwH7AKmMTocAj+Rf6E4Ncaclhz85GVa8HPxmW1DYKyV80mYbB9cz//5iVILvWB5WG79m/lZdV1uhOxeTtF4d0Zv2c76Qh863wo3WNvvnbifyszyCIoeTutL2GJOYLvLHsor5BGc+ssKs7mFcBnbfeFPmCjnQsVTfFLUGQIzpTAKQEPK+gh02e9TM1xZkEKXX7nDGffBQ/fuxwo5TIRx8/rU8LaRUgiaE/zIQYyXbZ24GpwhUdltLNagAcDXBLqoYRCTAoSHWfjPO2O09koYCcZaHllBjHZrIfrTjByvgrG6dME/PQ6p+
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 17 potential
issues to consider:
- [Critical] mm: missing folio check in partial_thp_remap_clear() causes
  UAF and leak
- [Critical] mm: UAF in create_partial_huge_pmd() calling
  deferred_split_folio() unlocked
- [Critical] mm: partial_thp_remap_clear() corrupts non-present PMD
  migration entries
- [Critical] mm: partial_thp_remap_clear() lacks folio check and races
  with faults
- [High] mm: partial THP stays PG_partially_mapped after
  partial_meta_transfer_huge()
- [High] mm: unmap_folio() skips orphaned pte0 placeholder after
  PG_partial_thp clear
- [High] mm: partial_thp_remap_clear() leaves tail page 4 private
  non-zero on split
- [High] mm: UAF write via uncounted folio pointer in
  clear_partial_huge_pmd_lock()
- [High] mm: lockless PMD RMW in zap_pmd_range() and
  madvise_free_pte_range()
- [High] mm: missing TTU_SPLIT_PARTIAL_PMD in try_to_unmap() and
  migration callers
- [Medium] mm: partial_thp_remap_clear() clears pte0 outside split VMA
  bounds
- [Medium] mm: partial_meta_transfer_huge() misses pmd_partial_thp()
  check under lock
- [Medium] mm: create_partial_huge_pmd() unconditionally contends on
  deferred_split_lru
- [Medium] mm: partial_thp_faulted counter corruption on migration
  rollback
- [Medium] mm: unreachable folio_test_partial_thp() branch in
  try_to_unmap_one()
- [Medium] mm: unconditional PMD/PTE locking in
  partial_thp_remap_clear()
- [Low] mm: malformed kernel-doc, dead code, and inaccurate commit
  message
--

commit 2a30e12aeda667c6537f4484ff4d531293329ac8
Author: Olice Zou <zoucaox@gmail.com>

mm: thp: partial: support deferred split of partial huge

This commit adds TTU_SPLIT_PARTIAL_PMD to clear partial THP PMD flags and
pte0 placeholder entries in try_to_migrate_one(), and enqueues newly
created partial THPs on deferred_split_lru in create_partial_huge_pmd().

> Add TTU_SPLIT_PARTIAL_PMD in the anon walk. It splits the partial huge
> page and clears the anon map in rmap_walk_anon().

[Severity: Low]
Is the commit message accurate?  The diff does not touch rmap_walk_anon()
or split the folio inside TTU_SPLIT_PARTIAL_PMD; it hooks
partial_thp_remap_clear() into try_to_migrate_one() and adds a
deferred_split_folio(folio, true) call in create_partial_huge_pmd() that
the commit message omits.

Separately, the /** comment above partial_thp_remap_clear() lacks a short
description and @folio/@vma/@address parameter descriptions (causing W=3D1
kernel-doc warnings), and partial_thp_remap_clear() leaves behind a
commented-out line ("//swp_entry_t entry =3D pte_to_swp_entry(pte0_val);").

> diff --git a/mm/huge_memory.c b/mm/huge_memory.c
> index cd8faf9dd5ee9..2fffa1b471bbe 100644
> --- a/mm/huge_memory.c
> +++ b/mm/huge_memory.c
> @@ -3680,6 +3680,11 @@ static int unmap_folio(struct folio *folio)
>  	if (folio_test_pmd_mappable(folio))
>  		ttu_flags |=3D TTU_SPLIT_HUGE_PMD;
> =20
> +#ifdef CONFIG_PARTIAL_THP
> +	if (folio_test_partial_thp(folio))
> +		ttu_flags |=3D TTU_SPLIT_PARTIAL_PMD;
> +#endif
> +

[Severity: High]
Can unmap_folio() skip an orphaned pte0 placeholder once PG_partial_thp
has been cleared?

If userspace calls munmap(), madvise(MADV_DONTNEED), or madvise(MADV_FREE)
on a sub-range that excludes pmd_start, zap_pmd_range() or
madvise_free_pte_range() calls clear_partial_huge_pmd_lock(), clearing
PG_partial_thp on the folio while leaving the SWP_THP_PARTIAL_FLAG entry
in pte0.  Because check_pte() in mm/page_vma_mapped.c ignores
softleaf_is_thp_partial() entries, omitting TTU_SPLIT_PARTIAL_PMD leaves
pte0's reference and mapcount intact, so folio_ref_freeze() fails with
-EAGAIN and deferred_split_scan() requeues the folio indefinitely.

[ ... ]

> @@ -5449,6 +5454,46 @@ void partial_thp_faulted_sub(long val, struct foli=
o *folio)
>  	return atomic_long_sub(val, partial_thp_faulted_ptr(folio));
>  }
> =20
> +/**
> + * partial_thp_remap_clear
> + *
> + * need pte_lock to clear pte0.
> + */
> +void partial_thp_remap_clear(struct folio *folio, struct vm_area_struct =
*vma, unsigned long address)
> +{
> +	struct mm_struct *mm =3D vma->vm_mm;
> +	pte_t *pte0;
> +	unsigned long pmd_start =3D address & HPAGE_PMD_MASK;
> +	spinlock_t *pte0_ptl;
> +
> +	pmd_t *pmd =3D mm_find_pmd(vma->vm_mm, address);
> +
> +	if (!pmd)
> +		return;
> +
> +	clear_partial_huge_pmd_lock(mm, vma, pmd, address, false);

[Severity: Critical]
Can clear_partial_huge_pmd_lock() corrupt non-present PMD migration
entries here?

On x86_64, _PAGE_PARTIAL_THP is bit 57 and pmd_partial_thp() checks that
bit without testing pmd_present() or !pmd_leaf().  In non-present PMD
swap/migration entries, bits 9..58 store ~pfn, so bit 57 is always 1 for
every valid physical PFN.  When rmap_walk_anon() visits a sibling VMA
holding a PMD migration entry at address, clear_partial_huge_pmd_lock()
treats the migration entry as a PTE table, dereferences
pte_page->__folio_index from an unrelated struct page to call
folio_clear_partial_thp() on a wild pointer, and clears bit 57 of the
migration entry, corrupting its PFN.

[Severity: High]
Can clear_partial_huge_pmd_lock() perform a use-after-free write through
pte_page->__folio_index?

create_partial_huge_pmd() stores a raw folio pointer in
new_pte->__folio_index without holding a reference.  Once page 0 is
faulted present, migrate_folio_unmap() or reclaim can unmap pte0 and free
the folio without clearing _PAGE_PARTIAL_THP on *pmd:

CPU0                                CPU1
create_partial_huge_pmd()
  new_pte->__folio_index =3D folio
partial_meta_fault()
  sets present pte0
                                    migrate_folio_unmap()
                                      try_to_migrate(src, 0)
                                      unmaps pte0, frees folio
clear_partial_huge_pmd_lock()
  folio =3D pte_page->__folio_index
  folio_clear_partial_thp(folio)  <-- UAF write to freed struct page->flags

This clears PG_partial_thp on a freed or reallocated struct page.

[Severity: High]
Does adding this pmd_lock-protected call to clear_partial_huge_pmd_lock()
expose a lockless PMD read-modify-write race with zap_pmd_range() and
madvise_free_pte_range()?

Both zap_pmd_range() and madvise_free_pte_range() call
clear_partial_huge_pmd_lock(..., true) without holding pmd_lock, so they
read *pmd multiple times and call set_pmd_at() locklessly:

CPU0                                CPU1
zap_pmd_range()
  clear_partial_huge_pmd_lock(..., true)
  reads *pmd without pmd_lock
                                    partial_meta_transfer_huge()
                                      locks pmd_lock
                                      deposits pgtable, installs huge PMD
                                      unlocks pmd_lock
  set_pmd_at(..., entry)          <-- overwrites huge PMD with zeroed pgtab=
le

That can overwrite a newly promoted huge PMD with a deposited zeroed page
table or crash when pmd_page(*pmd) reads a concurrent PMD update.  Passing
locked=3Dfalse from those callers would serialize against pmd_lock.

[Severity: Medium]
Does partial_meta_transfer_huge() re-check pmd_partial_thp(*vmf->pmd)
after acquiring pmd_ptl?

It only checks pmd_trans_huge(*vmf->pmd) under pmd_ptl.  If
madvise_free_pte_range() concurrently clears _PAGE_PARTIAL_THP without
holding folio_lock, partial_meta_transfer_huge() still promotes the PMD:

CPU0                                CPU1
partial_meta_fault()
  partial_meta_transfer_huge()
                                    madvise_free_pte_range()
                                      clear_partial_huge_pmd_lock()
                                      pte_offset_map_lock() (waits)
    spin_trylock(pmd_ptl)
    pmd_trans_huge(*pmd) is false
    installs 2MB huge PMD
    unlocks pte_lock, pmd_ptl
                                      returns NULL  <-- MADV_FREE skipped

madvise_free_pte_range() then returns 0 without retrying, silently
skipping MADV_FREE for the 2MB range.

[Severity: Medium]
Can partial_thp_remap_clear() avoid unconditionally walking page tables
and taking pmd_lock and pte_lock for every sibling VMA in anon_vma?

Because TTU_SPLIT_PARTIAL_PMD remains set across rmap_walk_anon(), every
visited VMA with a non-NULL PMD takes pmd_lock in
clear_partial_huge_pmd_lock() before checking pmd_partial_thp(*pmd), and
then takes pte_offset_map_lock() even for ordinary non-partial PMDs,
immediately before page_vma_mapped_walk() walks the same tables again.  A
lockless pmdp_get_lockless() pre-check before locking would avoid O(N)
cross-process PMD/PTE lock contention across forked siblings.

> +	pte0 =3D pte_offset_map_lock(mm, pmd, pmd_start, &pte0_ptl);
> +	if (pte0) {
> +		pte_t pte0_val =3D ptep_get(pte0);
> +
> +		if (!pte_none(pte0_val) && !pte_present(pte0_val)) {
> +			//swp_entry_t entry =3D pte_to_swp_entry(pte0_val);
> +			softleaf_t entry =3D softleaf_from_pte(pte0_val);
> +
> +			if (softleaf_is_thp_partial(entry)) {
> +				struct page *page0 =3D
> +					pfn_to_page(swp_offset(entry));
> +				folio_remove_rmap_pte(folio, page0, vma);
> +				pte_clear(mm, pmd_start, pte0);
> +				folio_put(folio);
> +			}
> +		}
> +		pte_unmap_unlock(pte0, pte0_ptl);
> +	}
> +
> +}

[Severity: Critical]
Does partial_thp_remap_clear() verify that the PMD and pte0 actually
belong to folio?

rmap_walk_anon() visits every sibling VMA in the anon_vma interval tree
overlapping folio's pgoff range, including forked children mapping
different partial THPs at the same virtual address.  Without verifying
pte_page->__folio_index =3D=3D folio and page_folio(page0) =3D=3D folio, th=
is
clears an unrelated folio's pte0 without dropping its reference (leaking
the 2MB folio), passes mismatched folio and page0 to
folio_remove_rmap_pte(), and calls folio_put(folio) for references the
sibling VMA never held, underflowing folio's refcount to zero and causing
a use-after-free while try_to_migrate_one() still holds folio_lock.

[Severity: Critical]
Can a concurrent page fault on pmd_start race in the lock gap between
clear_partial_huge_pmd_lock() and pte_offset_map_lock()?

CPU0                          CPU1
partial_thp_remap_clear()
  clear_partial_huge_pmd_lock()
    clears _PAGE_PARTIAL_THP
    unlocks pmd_lock
                              handle_pte_fault() on pmd_start
                                do_swap_page()
                                  partial_meta_fault(vmf, true)
                                    softleaf_to_page()  <-- VM_WARN_ON_ONCE
  pte_offset_map_lock()

SWP_THP_PARTIAL_FLAG is missing from softleaf_type() and
softleaf_has_pfn(), so softleaf_to_page() fires VM_WARN_ON_ONCE.  In the
same gap, another thread can also zap and fault a new partial THP at
pmd_start, causing CPU0 to clear the new folio's pte0 and drop folio's
refcount; additionally, partial_meta_fault() reads *vmf->pmd locklessly
and adds rmap entries without folio_lock, racing with
__folio_freeze_split_anon().

[Severity: Medium]
Can pmd_start fall outside [vma->vm_start, vma->vm_end) when a partial THP
VMA has been split?

vma_adjust_trans_huge() does not split partial THP PMDs on mprotect() or
mlock().  If rmap_walk_anon() visits the upper split VMA first, masking
address down with HPAGE_PMD_MASK clears pte0 in the lower VMA and passes
the upper VMA to folio_remove_rmap_pte() and munlock_vma_folio(),
corrupting mlock accounting when the two VMAs differ in VM_LOCKED.

[ ... ]

> @@ -6038,6 +6082,10 @@ vm_fault_t create_partial_huge_pmd(struct vm_fault=
 *vmf)
> =20
>  	spin_unlock(vmf->ptl);
> =20
> +	/* Enqueue for deferred_split_shrinker so memory pressure can split
> +	 * the partial THP back to order-0 pages for individual reclaim */
> +	deferred_split_folio(folio, true);
> +
>  	return 0;

[Severity: Critical]
Can deferred_split_folio(folio, true) use-after-free folio after
pmd_populate_partialthp() and spin_unlock(vmf->ptl)?

create_partial_huge_pmd() holds no folio lock and no extra reference
pinning folio once the sole allocation reference is installed in pte0 and
published in *vmf->pmd:

CPU0                              CPU1
create_partial_huge_pmd()
  pmd_populate_partialthp()
  spin_unlock(vmf->ptl)
                                  madvise(MADV_DONTNEED)
                                    zap_nonpresent_ptes()
                                      folio_put(folio) -> __folio_put()
                                      free_frozen_pages()
  deferred_split_folio(folio, true)
    __list_lru_add()              <-- use-after-free on freed folio

Calling deferred_split_folio() before pmd_populate_partialthp() (or while
holding an extra folio reference) would prevent the folio from being freed
or split concurrently.

[Severity: High]
Does enqueuing folio with partially_mapped=3Dtrue break fully promoted 2MB
THPs after partial_meta_transfer_huge()?

Core MM treats PG_partially_mapped as irreversible while a folio is live,
so partial_meta_transfer_huge() leaves PG_partially_mapped set and folio
on deferred_split_lru after promoting all 512 pages to a full huge PMD.
As a result, deferred_split_scan() skips mlocked and thp_underused()
checks and unconditionally shatters promoted 2MB THPs back into 4KB pages,
migrate_pages_batch() splits them on compaction/NUMA migration,
shrink_folio_list() splits them before 2MB swapout, and
MTHP_STAT_NR_ANON_PARTIALLY_MAPPED stays permanently inflated.

[Severity: Medium]
Does calling deferred_split_folio(folio, true) unconditionally on every
partial THP creation fault bypass shrink_underused=3D0 and introduce
hot-path lock contention?

Passing partially_mapped=3Dtrue skips the !split_underused_thp early return
in deferred_split_folio(), forcing every creation fault and every
subsequent __folio_put() teardown to acquire the per-(node, memcg)
IRQ-disabling deferred_split_lru spinlock and bounce the shared per-node
nr_items counter.

> diff --git a/mm/rmap.c b/mm/rmap.c
> index bd449404a56a6..a61720a7ace64 100644
> --- a/mm/rmap.c
> +++ b/mm/rmap.c
> @@ -2485,6 +2485,11 @@ static bool try_to_migrate_one(struct folio *folio=
, struct vm_area_struct *vma,
>  	if (flags & TTU_SYNC)
>  		pvmw.flags =3D PVMW_SYNC;
> =20
> +#ifdef CONFIG_PARTIAL_THP
> +	if (flags & TTU_SPLIT_PARTIAL_PMD)
> +		partial_thp_remap_clear(folio, vma, address);
> +#endif
> +

[Severity: High]
Does calling partial_thp_remap_clear() before the page_vma_mapped_walk()
loop leave tail page 4's private field non-zero?

partial_thp_remap_clear() clears PG_partial_thp via
clear_partial_huge_pmd_lock() without zeroing the faulted counter stored
in folio_page(folio, 4)->private, so the later check in
try_to_migrate_one() ("if (folio_test_partial_thp(folio) &&
pte_present(pteval)) partial_thp_dec_faulted(folio)") is skipped.  On
split, __split_folio_to_order() fires VM_WARN_ON_ONCE_PAGE on subpage 4
and leaves a stale non-zero private/swap.val; if the split fails and the
2MB folio is later freed intact, free_pages_prepare() rejects it with
bad_page("nonzero private") and leaks the 2MB folio.

[Severity: High]
What happens when try_to_unmap() or other try_to_migrate() callers operate
on a partial THP whose page 0 is still unfaulted?

Only unmap_folio() sets TTU_SPLIT_PARTIAL_PMD and only
try_to_migrate_one() handles it.  Direct reclaim (shrink_folio_list() if
pre-split is skipped), hwpoison (unmap_poisoned_folio()), page migration
(migrate_folio_unmap()), and device migration (migrate_vma_unmap_chunk())
all leave pte0's SWP_THP_PARTIAL_FLAG entry and _PAGE_PARTIAL_THP intact
because page_vma_mapped_walk() ignores softleaf_is_thp_partial(), keeping
folio_mapped(folio) true and causing unmap or migration to fail.

[Severity: Medium]
Can migration rollback corrupt the partial_thp_faulted counter?

When try_to_migrate() runs on a partial THP without TTU_SPLIT_PARTIAL_PMD
(such as from migrate_folio_unmap()), try_to_migrate_one() decrements
partial_thp_faulted for each present PTE converted to a migration entry,
but remove_migration_pte() restores those PTEs on rollback without
re-incrementing the counter.  Subsequent zap_present_ptes() then drives
partial_thp_faulted negative and triggers WARN_ON().

[Severity: Medium]
Is the folio_test_partial_thp() branch in try_to_unmap_one() reachable?

mm/rmap.c:try_to_unmap_one() {
	...
		} else if (folio_test_anon(folio)) {
			if (!ttu_anon_folio(vma, folio, page, address,
					    pvmw.pte, pteval, nr_pages)) {
				set_ptes(mm, address, pvmw.pte, pteval, nr_pages);
				goto walk_abort;
			}

			goto finish_unmap;
#ifdef CONFIG_PARTIAL_THP
		} else if (folio_test_partial_thp(folio)) {
			partial_thp_dec_faulted(folio);
#endif
	...
}

Partial THPs are always anonymous, so folio_test_anon(folio) always
matches first and jumps to finish_unmap or walk_abort, leaving
partial_thp_dec_faulted() unreachable during reclaim.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-partial-hu=
ge-v1-0-9a3fbb223444@tencent.com?part=3D4

