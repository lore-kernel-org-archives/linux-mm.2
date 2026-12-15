Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5C2D5606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 16:44:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D9bUtcpP
Received: by kanga.kvack.org (Postfix)
	id 349396B05BA; Tue, 15 Dec 2026 11:43:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 320B26B05BB; Tue, 15 Dec 2026 11:43:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 25D7D6B05BC; Tue, 15 Dec 2026 11:43:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E417E6B05BA
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:43:52 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 56A7B1A074B
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 16:43:52 +0000 (UTC)
X-FDA: 85546789104.05.391FDF0
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf12.hostedemail.com (Postfix) with ESMTP id A3C9040014
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 16:43:50 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=D9bUtcpP;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797353030;
	b=nxVZ1bTgoJS0KV7LeIpNMCyd6xElK1Wb+o8B4IJJbbWRh5N1DX/ZqxXoNnAyS1hQlTe8W9
	C5044MZArlwXhMJJVLsh2jcW4OhRgXTGdW//hLtwWQHKl0wd6IDJv8TVesP+HGChPj4HfG
	hpqGK8fPTVtR9ZuaSW/xjRtd3CRbXlA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797353030;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=D9rirjIpjWdV8P1f8C10sTmqnRhKMGBHTAD66sITrLE=;
	b=2EOOj1OeUbvELEX7kylDp+5Ud9Lt8ZC6ZKberTk4SdQdhnFLoAv7igt638sJkTL7Uj4LDP
	khnGMsMBPL3ZqMZjS6G9eanvcQlhA8Ff3TvvnHjJawVbWvf312A4/AeV72YWqqHgfQMbkK
	IaA9Uqqu54iAtwrmr6304uQh7Yu0UxA=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=D9bUtcpP;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 452D662519;
	Tue, 15 Dec 2026 16:43:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40AF61F00936;
	Tue, 15 Dec 2026 16:43:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797353030;
	bh=D9rirjIpjWdV8P1f8C10sTmqnRhKMGBHTAD66sITrLE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=D9bUtcpPv3I11VgYczLZUgOV8t9YjbnwOKgCv+rP26L4BYhnD0syPiHUNCJzz0TbD
	 QStQdl2LGPnJa3dmRbBBE1PLw1EyFgugbWx6B2jLf3mGEilF2is9jTfZlMMfiLpweZ
	 oQPVE3lT8FnZe1VbWWLMVTMN43yvh6kJIav1muKdXWS+wtD3kxmZMsJawHBsO3TUcR
	 2bBHGK5l2cE3DxfXsuimxH8cfrE44jTUMpocR1mMWifiGuyEMR5oe964ZMyZJZq/hU
	 l5mYDy1O36uJYMY1XZX9t/LfL8laiHr43Z5N8izxn5TjIF2r3rM0bIJcHrlUFzd2Jb
	 yX38hKTQ1TQ5g==
Message-ID: <sashiko-outbox-271100@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 08/14] arm64: enable TLB flush synchronization for
 break-before-make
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
In-Reply-To: <20261214164156.176202-9-ryan.roberts@arm.com>
References: <20261214164156.176202-1-ryan.roberts@arm.com>
 <20261214164156.176202-9-ryan.roberts@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 16:43:48 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: k5nde73ep5mekjo3ggk94ymeet31u113
X-Rspamd-Queue-Id: A3C9040014
X-HE-Tag: 1797353030-291781
X-HE-Meta: U2FsdGVkX19J/GxIZAb6Uzesb3Ny+vz8QKT+oCDmqWJnZTz8urmnSi7JHlEMTdWjvvKRcAKOhpLLEOUUL8Xs1Z8fwWy6m1MKiam+skdnmXIjfVh+nOYIcVnDSJBalaBD8czn8Ijf1enxNV1WSui98YNjwXiiCHtmC8LCNVHyho3Qkio1cASgC3wOgpcL8DZehufZnpRF5Q7kRUHa3N+wkfR3QSoa0IMSUFwCK9T14jfPz1wZw1QXrMkSdF0/XVHbt+7wpjguNE+gdl9/eerhMw7sf38bzWv6oZCivbe0kgPK6OWsGPcpm4XwUZnCTZeXrkdAGQagCORYrGX3e1qVBR5BFM4ACUvYePewqJ+xtIiKtZ4bmkraacMyDbyNXLbMjns1yOt3VnCxGUDtYGc8vHtNY6DQawbo8tjSj3cvdEN10ZJ4uqOmMwzn7T649q9Rl91Vh341Q8VVse1TkZjVavmSBympBetQP+iZNYW/pm5A1LvbY7rw2XoEst8OItodpem7wZja+G716EQfGDLy9pyHejkKPdL6+VBIfEg8VRCbAD9cwsLMq78kvJ4kkltMcvqsrSCKbwyoorNBAdSYv+Xo+ld7Bx3H45LED+gv1LJlWkV557pay7CPlBlN3ryL0OqPLXgNzmI/ddHFOQP5dexRibs/EgKVdGVYYiqH3FF/J7Ayb7YsA/6WL/eoV7Mx+/97JcyI8TwF3dlSSMrH8T3likWJ46d5poj57BFwXW1FJFxTden6CnOf/y5K/Wnv7Y9jkp3vrIs1AP+E2D48NjOpfiCBrnDNacmH842clr3LnhYCHPgbLCB/CqLsYMJ4sBY9U2k30c1vofEi0Z/zwi1ZJjlbvUMV6vw83P+UfMDAUFCqWloAkahNK+mvxVopldVqqyobzd877d8sVzvMJJVAzqZ5qsh+eo4BRjKiEaiG02d3sn3SnfenTOfI4LTMKMtdoiLWi6C4WZHQe5x
 61vQORiV
 jbumeDIiimR38w9cw5MLhLsmDdb55wIj55ibn4akNg6g/PniPXVxvQonxp/Q8uwd1dB+yALjI5K/RuJuQQ2gSxZWFf18dfZlVpDgWtcENTQEwPxNoPVp0WLDhV6s4kzjIytGtA0OeRvgNVM5J34DlqiYLYRnXQ8H3nsm6OViCmxFYQ4z3fySBLb+btmSZWzj7SYK/mF9zMyhmlsSZL7Vx7+zocO/YxgNVSbd//iXcyY7uUeIrFBwDxi78WIbXt4NAITHrHUpPRHiHeindArb3Log6VA4abhGuADwI2QaUGoviaynGCTsSdu5CsMEUsVCnveYLMZVAPhqz0LrZX4pPCoHrfuknR1HH+1pyZ7R1DyvwMirDdTJvpA1reKextRJNQ9SgKtgMp1YZxPoZfCrnunGVSmmjmnUhuPw9fpNxwnodpsoO23pPFvaJ0+S9Nbsd8KNWsZsbwPs/tMcFupR5XVU0sBm1z9oLcsoL6JvzomfdtOYr9/MWR/vdLOyO7+fgHqbys2mIV+wiPmLrd5VIxrMd14FJQdbzAFDyxXZwzLPxEdOjKptR4Tni1AFI3aRsterWdnj/fNyynmpCLIZM1Ysd0aobLvEKP+4YCVi6RLMwEH0Ok32itaaYuD1wvQx4BvyVjcz3DYlT9683gy8Dqe1ULx4JhoQWhbMK9X86a8jcCJQnX9MjBzi1GVZtwI/PmTUye8N1O7QeST1kjllQAPwPDiRUAtKS5sM5rJWXp0KJvdUEXjfyMupD4gC7a9BL3c/XVympCZ0U6iynQGJsCnX5p1YEGVvISfn2mBESzg/TXbCryW3yvVcpRQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] mm: per-page BBM TLB shootdowns inside batched loops in
  move/insert PTEs
- [Medium] mm/hugetlb: sync_tlb_flush_for_bbm_range() escalates to
  flush_tlb_mm()
- [Low] arm64: confirm cross-CPU dsb(ishst) ordering before TLBI for BBM
  flushes
- [Low] mm: sync_tlb_flush_for_bbm_range() evicts walk caches on level-3
  faults
--

commit acd51604df0b6894760e92775dee5075357f8ff0
Author: Ryan Roberts <ryan.roberts@arm.com>

arm64: enable TLB flush synchronization for break-before-make

This commit selects ARCH_NEEDS_TLB_FLUSH_FOR_BBM on arm64 so core MM paths
synchronize pending mmu_gather TLB flushes before installing replacement
present PTEs.

> diff --git a/arch/arm64/Kconfig b/arch/arm64/Kconfig
> index 507f8b1613d1e..f3817dda99409 100644
> --- a/arch/arm64/Kconfig
> +++ b/arch/arm64/Kconfig
> @@ -66,6 +66,7 @@ config ARM64
>  	select ARCH_HAVE_TRACE_MMIO_ACCESS
>  	select ARCH_KEEP_MEMBLOCK
>  	select ARCH_MHP_MEMMAP_ON_MEMORY_ENABLE
> +	select ARCH_NEEDS_TLB_FLUSH_FOR_BBM

[Severity: Medium]
Can selecting ARCH_NEEDS_TLB_FLUSH_FOR_BBM cause per-page synchronous TLB
shootdowns inside batched PTE installation loops?

In mm/userfaultfd.c:move_present_ptes(), the loop spans up to PTRS_PER_PTE
pages under double_pt_lock(), yet calls sync_tlb_flush_for_bbm_range() per
page.  On arm64, each iteration runs a broadcast TLBI, secondary TLB
invalidation, and __tlbi_sync_s1ish() under both PTLs and the folio lock.

mm/memory.c:insert_pages() (used by vm_insert_pages() for
TCP_ZEROCOPY_RECEIVE) similarly batches up to 8 pages under one PTL while
calling insert_page_into_pte_locked() -> sync_tlb_flush_for_bbm_range() per
page.  Hoisting one range flush before each loop would avoid O(N) shootdown=
s.

[Severity: Medium]
Does sync_tlb_flush_for_bbm_range() escalate hugetlb BBM flushes to a full
ASID wipe on arm64 CPUs without FEAT_TLBIRANGE?

hugetlb_no_page() and hugetlb_mfill_atomic_pte() route huge_page_size(h)
through flush_tlb_range() with stride PAGE_SIZE.  Since MAX_DVM_OPS equals
PTRS_PER_PTE in __flush_tlb_range_limit_excess(), every PMD_SIZE or larger
hugepage falls back to flush_tlb_mm() under huge_pte_lock.

Even with FEAT_TLBIRANGE, flush_tlb_range() omits the TTL level hint.  Using
flush_hugetlb_tlb_range() for hugetlb BBM flushes would pass the hugepage
stride and level, reducing this to a single level-hinted TLBI.

[Severity: Low]
Will sync_tlb_flush_for_bbm_range() unnecessarily evict page-table walk
caches on level-3 PTE faults?

sync_tlb_flush_for_bbm_range() always calls flush_tlb_range(), which on arm=
64
uses TLBF_NONE and TLBI_TTL_UNKNOWN (TLBI VAE1IS/RVAE1IS).  On level-3 PTE
paths such as do_anonymous_page() and set_pte_range(), the PTE table is
already installed and locked, so only leaf level-3 entries can be stale.

Evicting L0/L1/L2 walk caches across all CPUs adds refill overhead on
concurrent faults.  Using flush_tlb_page() (TLBF_NOWALKCACHE, level 3) when
size is PAGE_SIZE, or a leaf-only range helper for multi-page PTE faults,
would preserve walk caches.

[Severity: Low]
Is the store-only dsb(ishst) in flush_tlb_mm() and __do_flush_tlb_range()
sufficient when a different CPU cleared the PTE?

This rests on an arm64 ordering detail that could not be confirmed from the
kernel source: when CPU0 clears a PTE and drops the PTL without a DSB, does
CPU1 need a full dsb(ish) after acquiring the PTL to order CPU0's store ahe=
ad
of CPU1's broadcast TLBI for a third CPU's hardware page-table walker?

If a full dsb(ish) is required rather than dsb(ishst), a third CPU's hardwa=
re
walker could still observe the pre-clear PTE after CPU1's TLBI and cache the
old translation before CPU1 installs the replacement PTE, violating
break-before-make.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214164156.1762=
02-1-ryan.roberts@arm.com?part=3D8

