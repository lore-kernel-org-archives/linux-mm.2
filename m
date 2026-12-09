Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5680D606A32A
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 19:45:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y6/CLgGS
Received: by kanga.kvack.org (Postfix)
	id 6ECFE6B05B7; Wed,  9 Dec 2026 14:45:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 676546B05B8; Wed,  9 Dec 2026 14:45:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 53E4A6B05BB; Wed,  9 Dec 2026 14:45:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 25ECA6B05B7
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:45:04 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 9608A120506
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:45:03 +0000 (UTC)
X-FDA: 85525472886.16.8877B12
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf22.hostedemail.com (Postfix) with ESMTP id CFE74C000B
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:45:01 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Y6/CLgGS";
	spf=pass (imf22.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796845502;
	b=zKhRz8R+StmXE0yQWzIRCkysSRV5oLoYwHNmcL07mj9Rw6cFih1aU28LtZjzKUeg3e4NI7
	LbD4zXMCzdbls4qNNlrsiSCx6CE9FiF2BRkbCAzEe3vbxu7eiLa1s3Z1kF1HyEgAub2Bzf
	tGy8WIoqnKkaOZVAhJ7swIkpDZAm7jI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796845502;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=po/WqgmNfIKyclqNy753dXZh2XB7JAklgD/gCPgxs90=;
	b=v3y/YqRYORY+sTYgorLCzKOL0TRXi4C2+mGjdTtrGrDy1GjxluSIDXYNPek3SmCoDLxpFr
	Cz7bfmu1JGpCxOlWhrxl4BaM4wgnCConA1e5QZN/9epcJC/Lp+bSdBF+8mE5vX8bIhNLdc
	Tum3PYI+tLpmrKnj5jw+NIplStfD9FI=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Y6/CLgGS";
	spf=pass (imf22.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7090260CBA;
	Wed,  9 Dec 2026 19:45:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 026A51F0092B;
	Wed,  9 Dec 2026 19:44:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796845501;
	bh=po/WqgmNfIKyclqNy753dXZh2XB7JAklgD/gCPgxs90=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y6/CLgGScFXPIEcPbiOCxddp66UoBPOcOSKu7QOv3Lo81iRORVOVBlMBa1JE3MGFv
	 lTlqabE7Wf0pjRaCwL7a1THUNmY/0bEwtMsf8iVBzPRsehHZFDc+U/rHanS7ZO+2bG
	 ekU0lygvnFZ6Qrjp2kn1kgkLIOrL7utUSoHZ8YXQc+HgH7hHdQ4/hNXSzy5sZTOOti
	 QH6BOiYmJdLRUodl852hnkDn5/Mh4WrhK9nz/ZRYjJgUA5l1YyRrPMnNVBNMrM/mOj
	 /ncZrBgJXUq4alrAdO1MyBBFguon2m7jSGrSDbBbefiV7BnfP3TQVMoUS5M5iEIOd8
	 2rBE52dfcrQiQ==
Message-ID: <sashiko-outbox-259534@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 1/5] mm/madvise: add MADV_UNFREE to keep what is
 left after MADV_FREE
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TGlhbSBSLiBIb3dsZXR0IChHb29nbGUp?= <liam@infradead.org>, "Hirotaka
 Yamagata" <hiro@pisnp.net>
Cc: ljs@kernel.org, david@kernel.org, akpm@linux-foundation.org, chrisl@kernel.org, kasong@tencent.com, rostedt@goodmis.org, mhiramat@kernel.org, arnd@arndb.de, hannes@cmpxchg.org, mhocko@kernel.org, roman.gushchin@linux.dev, shakeel.butt@linux.dev, linux-mm@kvack.org, linux-trace-kernel@vger.kernel.org, jstultz@google.com, minchan@kernel.org, raging@google.com, ishitatsuyuki@google.com, tj@kernel.org, mkoutny@suse.com
In-Reply-To: <20261209183228.1312235-2-liam@infradead.org>
References: <m2rlaymsgsd4klnonfg323szdnpfmfrj5ljpdre2pab4lhfhaa@xgxxltxmpy4w>
 <20261209183228.1312235-1-liam@infradead.org>
 <20261209183228.1312235-2-liam@infradead.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 19:44:59 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: CFE74C000B
X-Rspamd-Server: rspam03
X-Stat-Signature: oyyhyndqjnmdip5pq7pd5muqtmeyuxb5
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796845501-259771
X-HE-Meta: U2FsdGVkX190nKZB0w+Ldz1KfJ5M6jFbwP/NI84LsW6W2JsJoYj0D5sbMVIoUib9LYo4yhT/ZqTlbSz9cm72r7vEHSKPM1PtcFrEPESPHbhoKwn+y3kkepGyhLEVfzNdzRi3/1fQR1Jp7BsYV9JDuTLyifohsifD1NdkKRroKszTBdfYtinjn+S6QZM1lB4pGuUhuWzCC0F0f9SY4Wzh3Mwvv/3rNvWVKBzzmdiwqfJrN8EY8sif+GVNeHwU4AsCs1D8ns6rcilfoubvDAv1oxSgQk1XpVzTaINsZfCHm2OBieRZBQqoF0E31qHvJhOoIZfhc3S4JFg1LWgiHrmpmppo2K9rNnb7paLvz9ZGVK+ThHAT03kiLAbj7SsMKT7H8MIANfl5dkGPtUtRrYBfcpvyksraofP3gKXbnazEJlYScQ/xqxO3XQ3uFqszzjtfETR77EJIhkvUbUF2qOFf2imFiZSVaDue3YoupOpfK4KlmndnJojNvGJGY6rXaRsFevU545qYeZHED1CWuDPnnvCMhYIy58M/Ha3JIDXU+DjkaSoi6mYRw5joJ6C4xjnG6pQg2ss2vKJlKkZ3LioIIJxsxqjd6c2LB6L7mM2o96M9w4gd9S57iU2qIv6C8kxEG/G9nTuvdeT5qVManwIpuVzWJotxdJq+HuOAPoNaBRbsahZHRubnQ2LU5CXXA0DB1ubsD93V0bKSlpTq6Z+jp/Ff0sWdLLmkvK6nJNz4iIZwXr928+C7fL/SeCaP3K8f0NpmA4ump1YTz5uDzO/mD7yMY56mEDN8wVaAR3uKhEYzVx7T/Dy/OYoxL1jFXULPulTCPLIUngGTEZwejw2szse2upqlfsrDfLYDotmVCiqMmwqy0lgwd74zAY/YJ+ZkJfDmTknnhQMK6u0ENYHRYsXsolMACBjI+gEzU7O2LDMH0ie+ei9lV48u2NSl+p0bOkKRi3lmkICoUfdaly9
 rETqdD9G
 eEEsb6kf0Thi3TgChueUqt3hzvX3+TvO8spfV7Cld13etbSbeFkBr6LRr6v03z4Hs+q+tNBWz/qqN/ZGPGY31D9D4rhTpfFHmdQWYaGMUCVxoxrM4lEoOg9Xhc3tyzoHiHheNfzcKf7NrqhGEXfPYbPeBd+BxyqIs2jPVQ1q7mHK8q8viighW0L7UnehGQ0dYvtZur2LviCznM1kCEExKZFnOxAjo+1Xo5QhnNIR+XmlJXb1z6Y4A++lHpe7SlNAKober5CvsbjvApCyKCwo7q4CKyVq3Yei1sUo461IQkTXT6x8MQ+o8JD0lBLe0rgjdIHlbe/YfiVrhkGbDy3/SqLKDbqgaImMg3ZV0QGx5Y0TLtf4s2PMLnYjwjeBLefWCr600SnXfvVPGBaB2kH4InRVRJh24DHj6dpQm8GaUy3En7nZxF4W0X8crBQE1PpvbSSzrLyuEpSmG+RI9T5moCHUOXCNV7bRdFehah2zDyciOf9YW14Rb1hBucY9hanC4wIzziDd/1TyD2inZF8+QARTAivK31Qj1PZGlPjrMSPohii3O2OxpxcSpqrgMOrdBt4n5jchVd2jEOPwWfa3uWy9LeFiPv/y1YWOZhREmW6jDMlNNeUyylUrCbq/bNg9qpEIB3KcrbdTepRqtOZ9OrdH33XymgE9UOcLGeB8hTjwOy0Ay9Zn3zoAf+wptD4mAqRww+hZ8DPelHk3CtzL8DRBfMjO9fqmclQPDtxzseTNV+nuo/UH13syh2xqU4OmMZMAnfJy3MmA+q+GupKZtucBjqdujbhLcuWQpgpUtFkZOpwQmTDxI5CNxWzGEvi04g7UI+FtENJ59elO7FsuTideLbGmvm2FAR/NSNydq55EVjZtpa3l70dKRiwwuntlZXgS3Zi3CIWJdjJvwkQRhd6AOzpTC1/IpRfQzDqvRz/UdMmcPQQQclCPDgVyVCLcPa25je3jefsRIlpbEoWvhZpQlKOEP
 ojJtJjoq
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] mm: madvise_unfree_pmd_entry() skips migration and
  device-private entries
- [High] mm: missing cond_resched() on huge-PMD paths in
  madvise_unfree_pmd_entry()
- [Medium] mm: khugepaged lazyfree checks miss folio_test_dirty() for
  MADV_UNFREE
- [Medium] mm: MADV_UNFREE dirty file-LRU folios skipped by AutoNUMA
  balancing
- [Medium] mm: file reclaim splits PMD THPs and flushes TLBs for
  MADV_UNFREE folios
- [Medium] mm: missing flush_tlb_batched_pending() in
  madvise_unfree_pmd_entry()
- [Medium] mm: madvise_unfree_pmd_entry() omits folio_pte_batch() for
  large folios
--

commit cf602c168aed5c186cba29223526cf5b502036a0
Author: Liam R. Howlett (Google) <liam@infradead.org>

mm/madvise: add MADV_UNFREE to keep what is left after MADV_FREE

This commit adds the MADV_UNFREE madvise() behavior, which marks mapped
anonymous folios in the given range dirty so that reclaim keeps them
instead of discarding them as lazyfree.

Link: https://lore.kernel.org/linux-mm/20261130083407.2669584-1-hiro@pisnp.=
net/

> diff --git a/mm/madvise.c b/mm/madvise.c
> index 66600e82605c2..35f2c7f2693c6 100644
> --- a/mm/madvise.c
> +++ b/mm/madvise.c
> @@ -985,6 +985,105 @@ static long madvise_dontneed_free(struct madvise_be=
havior *madv_behavior)

[ ... ]

> +static void madvise_unfree_folio(struct folio *folio)
> +{
> +	if (!folio_test_anon(folio))
> +		return;
> +
> +	if (!folio_test_dirty(folio))
> +		folio_mark_dirty(folio);
> +}

[Severity: Medium]
Will khugepaged still skip these ranges as lazyfree?

Marking only the folio dirty leaves PG_swapbacked and pte_dirty clear, so
folio_test_lazyfree(folio) remains true.  Both __collapse_huge_page_isolate=
()
and collapse_scan_anon() in mm/khugepaged.c check
folio_test_lazyfree(folio) && !pte_dirty(pteval) without testing
!folio_test_dirty(folio), so khugepaged will abort with SCAN_PAGE_LAZYFREE
and fail to collapse read-mostly MADV_UNFREE ranges into THPs or mTHPs.

[Severity: Medium]
Can setting PG_dirty without restoring PG_swapbacked disable AutoNUMA
balancing and trap MADV_UNFREE folios on slow memory tiers?

Because folio_is_file_lru() tests !folio_test_swapbacked(), MADV_UNFREE
leaves anonymous folios with both folio_is_file_lru() and folio_test_dirty()
set; lru_lazyfree() in mm/folio.c also does not check folio_test_dirty(), so
an undrained MADV_FREE batch still clears PG_swapbacked on them.

Both folio_can_map_prot_numa() in mm/mempolicy.c and
migrate_misplaced_folio_prepare() in mm/migrate.c reject folios with
folio_is_file_lru() && folio_test_dirty().  On tiered-memory systems,
shrink_folio_list() demotes these folios in do_demote_pass before
try_to_unmap() can restore PG_swapbacked, leaving them trapped on slow memo=
ry
unable to be promoted.

[Severity: Medium]
Does leaving MADV_UNFREE folios on LRU_INACTIVE_FILE cause file reclaim to
split PMD THPs and trigger TLB shootdowns before rescuing them?

When shrink_folio_list() scans an unaccessed MADV_UNFREE folio, it enters
try_to_unmap() with TTU_SPLIT_HUGE_PMD.  In try_to_unmap_one(),
split_huge_pmd_locked() splits the PMD into 512 4KB PTEs, clears the PTEs,
and queues or issues TLB flushes before ttu_anon_lazyfree_folio() checks
folio_test_dirty(), restores PG_swapbacked, and reinstalls the 512 PTEs.

[ ... ]

> +static int madvise_unfree_pmd_entry(pmd_t *pmd, unsigned long addr,
> +		unsigned long end, struct mm_walk *walk)
> +{
> +	struct vm_area_struct *vma =3D walk->vma;
> +	pte_t *start_pte, *pte;
> +	struct folio *folio;
> +	spinlock_t *ptl;
> +
> +	ptl =3D pmd_trans_huge_lock(pmd, vma);
> +	if (ptl) {
> +		pmd_t pmdval =3D pmdp_get(pmd);
> +
> +		/* A huge page is kept or freed as a whole */
> +		if (pmd_present(pmdval)) {
> +			folio =3D vm_normal_folio_pmd(vma, addr, pmdval);
> +			if (folio)
> +				madvise_unfree_folio(folio);
> +		}
> +		spin_unlock(ptl);
> +		return 0;
> +	}
> +
> +	start_pte =3D pte =3D pte_offset_map_lock(walk->mm, pmd, addr, &ptl);
> +	if (!start_pte) {
> +		/* Raced with a collapse or zap, retry */
> +		walk->action =3D ACTION_AGAIN;
> +		return 0;
> +	}

[Severity: High]
Should the huge-PMD return path and the ACTION_AGAIN retry path also call
cond_resched()?

walk_pmd_range() does not reschedule between PMDs or retries, and
cond_resched() is currently only reached at the end of the regular PTE loop.
On non-preemptible kernels, walking a large VMA populated with huge zero PM=
Ds
(or repeatedly retrying ACTION_AGAIN) can cause soft lockups or RCU stalls.

[Severity: Medium]
Is a flush_tlb_batched_pending(walk->mm) call needed after acquiring ptl?

When reclaim unmaps a clean lazyfree folio with TTU_BATCH_FLUSH, it clears
the PTE and defers the TLB flush:

CPU0 (reclaim)                    CPU1
shrink_folio_list()
  try_to_unmap_one()
    lock(ptl)
    get_and_clear_ptes()
    set_tlb_ubc_flush_pending()
    unlock(ptl)
                                  madvise(MADV_UNFREE)
                                    madvise_unfree_pmd_entry()
                                      lock(ptl)
                                      !pte_present(ptent) -> skip
                                      unlock(ptl)
                                    returns 0  <-- stale TLB still live
  try_to_unmap_flush()

Without flush_tlb_batched_pending(walk->mm) under ptl (as in
madvise_free_pte_range()), CPU1 can read the unmapped page through the stale
TLB entry without faulting after MADV_UNFREE returns, and then suddenly
observe zeros or a userfaultfd missing fault once CPU0 flushes the TLB.

> +
> +	for (; addr !=3D end; pte++, addr +=3D PAGE_SIZE) {
> +		pte_t ptent =3D ptep_get(pte);
> +
> +		/* Nothing to keep */
> +		if (!pte_present(ptent))
> +			continue;
> +
> +		folio =3D vm_normal_folio(vma, addr, ptent);
> +		if (folio)
> +			madvise_unfree_folio(folio);
> +	}

[Severity: High]
Can skipping non-present PMD and PTE entries silently lose live data when a
clean lazyfree folio is undergoing migration or is device-private?

Compaction, NUMA balancing, or demotion replaces a clean lazyfree PTE or PMD
with a non-present migration entry while keeping PG_dirty and PG_swapbacked
clear:

CPU0 (migration)                  CPU1
try_to_migrate_one()
  installs migration entry
                                  madvise(MADV_UNFREE)
                                    madvise_unfree_pmd_entry()
                                      !pte_present(ptent) -> skip
                                    returns 0
__folio_migrate_mapping()
folio_migrate_flags()             <-- copies clean, !swapbacked to newfolio
remove_migration_pte()            <-- restores clean present PTE

Because MADV_UNFREE returns 0 without waiting via migration_entry_wait() /
pmd_migration_entry_wait() and retrying, the page stays mapped and produces
no userfaultfd missing fault, yet later reclaim sees !PG_swapbacked and
!PG_dirty and silently zeroes it.  Non-present device-private and
device-exclusive entries have the same problem because their backing folios
also stay clean and lazyfree unless explicitly marked dirty.

[Severity: Medium]
Could this loop use folio_pte_batch() for PTE-mapped large folios, as
madvise_free_pte_range() does?

On arm64 with CONFIG_ARM64_CONTPTE, MADV_FREE leaves PTE_CONT folded with
young and dirty cleared, so each per-PTE ptep_get() calls contpte_ptep_get()
and scans all CONT_PTES entries, causing O(CONT_PTES^2) PTE reads under ptl.
On all architectures, stepping one PTE at a time also repeats
vm_normal_folio() and tail-page lookups for every subpage of a large folio
while holding ptl.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209183228.1312=
235-1-liam@infradead.org?part=3D1

