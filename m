Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EF9F8606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 04:25:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S1aCL0o3
Received: by kanga.kvack.org (Postfix)
	id 5FCDF6B05B1; Wed, 16 Dec 2026 23:25:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5AD606B05B4; Wed, 16 Dec 2026 23:25:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 49D006B05B5; Wed, 16 Dec 2026 23:25:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id D54766B05B1
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 23:25:38 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 51069120110
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:25:38 +0000 (UTC)
X-FDA: 85552186356.04.632D531
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id 9A6124000E
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:25:36 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=S1aCL0o3;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797481536;
	b=1+Wo/k3PLLhXL0+V9p00RrrcAdpreUWa8CUcbCpmDoI1dXbkfFtEmgG4NSa8QA0I4KB+MU
	TLRfSqjNDQfum69rTQXWmKw/FBZX41/9fkPZoUVi5dG66zXkMRdH+4XeaGv8zc6Qe7XyBU
	tJp/Xjyq1wAgfcXjMmXmBYC0DbU74Ys=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797481536;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mLdH4z2yzGxgwedMB1OIa7sLkO4Gr5/XYZh1rpvKkVA=;
	b=hwwsbwsFfQQIdjfPvIiFSMG460sPwi7GyBwZAkrDQQ0ar/S5jY79C1clw1ZEC2pxdC++by
	KqmLNNlmSRd/lFFpKXkwSeANpdhiCPDLfXtcD7T4HJnstXxB0xQX0W2/gmsLFuy46dTa8P
	tTimHIr88/LLHlnpeKU3lEm+9NNS86g=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=S1aCL0o3;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1AA0E61934;
	Thu, 17 Dec 2026 04:25:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 386811F00936;
	Thu, 17 Dec 2026 04:25:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797481534;
	bh=mLdH4z2yzGxgwedMB1OIa7sLkO4Gr5/XYZh1rpvKkVA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S1aCL0o3G3ELJsNQBVNJg9BFDs6oQLN17UbCHIT41qw7fDtOmH2JAKH7Bcz4HfJ2t
	 gj4ytU12dpScQ+v+s8m3g9fv43Wxa8zauRzUQ3e6DocS+Pa9jaGCQWNeTlrfCHyZJ2
	 i9VQVPnkr+15oVLy0kI6ZHSKt38114xhO29f6xvd9SnK64ujrbvBfxl8rXovTUuzW+
	 oXZeZdFLLRK0xhXbBkI+m+AuLRek08w+XyS9LvXj9/J3WdXqCF6qWxbQLJoLDgrmh6
	 Um43lr8oNqU1PZh9zdH77sL7BUkexCJMjHPUcFvTqX8RcZpvQwhoURwachlArpNvgF
	 Bn3mMaQyqFzBw==
Message-ID: <sashiko-outbox-274465@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/3] mm/migrate: skip mlocked folios during
 compaction migration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wandun Chen" <chenwandun1@gmail.com>, david@kernel.org, vbabka@kernel.org, rostedt@goodmis.org, hannes@cmpxchg.org, akpm@linux-foundation.org, ljs@kernel.org, bigeasy@linutronix.de, clrkwllms@kernel.org, hughd@google.com, Alexander.Krabler@kuka.com
Cc: liam@infradead.org, rppt@kernel.org, mhocko@suse.com, mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com, vincent.guittot@linaro.org, dietmar.eggemann@arm.com, bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com, surenb@google.com, brendan.jackman@linux.dev, ziy@nvidia.com, matthew.brost@intel.com, joshua.hahnjy@gmail.com, byungchul@sk.com, gourry@gourry.net, apopple@nvidia.com, shakeel.butt@linux.dev, pfalcato@suse.de, jannh@google.com, riel@surriel.com, harry@kernel.org, lance.yang@linux.dev, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <20261216042430.3383748-1-chenwandun1@gmail.com>
References: <20261216041725.3378564-1-chenwandun1@gmail.com>
 <20261216042430.3383748-1-chenwandun1@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 04:25:32 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: wb3nn9e3apxop64shmu36hryuw4gwe6r
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 9A6124000E
X-HE-Tag: 1797481536-507188
X-HE-Meta: U2FsdGVkX1+h6h50Nw/s/jSETzwBIDtdBI9QsMIvM76DwHLcsQbmGIzRwrjtrtqzEqVGtMe3TQRMdJ7q/cwUalnO4Ijaj6z8YRD0CP1ryvXh7uJnCI8e8qblsThvwLvt//5gLBIdG5tP0v6aiX5MI/g4wmIbPlXR54ib29JrmCOB1hqHcOUBGGAwCvLwZVg6rK25WJuXsOupnl7h139jFyB7nlkBPUtDJRJvxGI7wyfAj1nkeR2u50Hz2VdfjsbEznDfXze/89tjlDqKZfDIy8LF//wo+ZKPfnGfZ3PaT75p5jE/WahVD8ad/uiCPiBc5UKQ8/nuOAgZlF5PhVwXf6GQA1YYY/bW5e+HEy/Oa1Ph36P4vMyD6ruY1vOEGCNPD7W+XGSMhBJ6YcqfVl8geRNjJ6v/xFj+mFDQqVwttNKWphxz/8Uu8PSfXoybdOB7fiYTg9dqESuEOajS8jPILDz45BS4WIaf221GcmGMS9ZIPiDHL9gCjOtdAmR9O/13fR+h9uRPMg5EjrrPwV3DXLmtJ0PcXg+S1KPiehxopL+/QEIzvtTF/suqhv9Yj8HqelUGBSqQSsMZFByd/26VmYOVYJrL7NCBEzQRYNrGB4iKr8E3ZWFQ+gwVHaiJbLcvniA1Uz5J8J3+BgVkEOeVz+K33RcDfCTCx176hzd01l1Ho4VMT8TPg0XxFMVjpzO88p1OcXNOi0Hq1O1A3rvLiJWSLXac7Cl9doH8+4YdNdHYr4OEAPgzFH0Ax+YW5b6lar5bjLOAq5qxODV818bW6JUFBnEBMsItGA+Eb6MVaj1IM10mHUntwjvCcxp8suO600JTUGUGOD3QiAdlClkMvunJU922yujni8fRguoURXNYqLgjmDS7xTNsZVTROqdKtcWX9WISSaxQr2IUdje7HvoPUXYvW9LK+IHNAUcy1FH+5Ok4iNJXoEEp5lDX6XV3oMt7zhyMTriESbN7ZI9
 e9Ib9LgJ
 CCgEkDUKmXjXpDFf2Ceef+FNP5sWCuPALfmzOPSzM8L1kTzs8n/1+HDpPfoOwaIiT6ahtJb+l+ZNLXUbEMTYk0RCbhb45qGGTCtH6idI5W02yKS9dc+0c5e+n3fJiw23y1PCpg6oDN14nX0hJgZqZhK8AhiQuyuRKHUAkZ4UNf5N7tw1xcoxmFfrcvj6XVg3a6WO+EbJtVk3QDXV7qMkZSLFC9YpMzmLEArXqfeSHKus/cvsg/Mpzfn+wSn9uT96hPyZJd9Pmxrc+fCCDKv67V1/juyS6+gY4FY0ahVxYD8faRADwYDVikO1kRrz03SizsWG6Yt1MpCL2PxXVxVICHtI2UYGNQwyN/ZV2hNV+Y4P1nwApgkZW7iO1QQ7I/nJVVDrkW6wMy/Om16K6luPvwvfFlIE8BuzN+mF5XMb9MO3QPioim/JWVwejMVzIu6c3hgPL5NHvQCb9X9EFjo84+1zaPE66qD81p/tGm4aIMKTe8aW5FXBKo6xO0gisoTdojY7qr7uwTltAh0KEp8mAxbx5WrILBO2K6AJe1s5fEVUklWloEuIdusVhW9XhaGxygTvg5Iqh9AqorJY9y0Ncl8dKgE2k6D0Oj2o65zBgdRVVigWEaHCxvhYI25DBkK3UUOHzr0cSnmPQzmBoXB2SrIdQiYFH5ybmR0gq/wrV2UiRUywqi46+G8eZ/xUGN44FAMIY/WDBpvrRfm+rUVj3du/G37FJkG4bThoZjYC0RFHKnVDy6v8ihxFVndH5lbQJHUfrdBdaVm7l7zHts+BoXV0Bnz59/0j243QN8g5RXgT8JndgEQe/bxoHLg+40WWpSN5n/kq5C2lJugrheIvwVN09Hv4oMRT96Dt3fRn6dTzDMUfzkw7eLekmijvtNp5WBmeEKF80Kb2GWinhbwM6c7OMvgLpd8fXUoSGSSCVTH8u1RU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] mm: compaction split still unmaps file/shmem large folios in
  mlocked VMAs
- [Medium] mm/migrate: try_split_folio() mlocked skip aborts
  compact_zone() with -ENOMEM
- [Medium] mm/rmap: try_to_migrate_one() fires mmu_notifier before
  VMA_LOCKED_MASK check
- [Medium] mm/migrate: VMA_LOCKED_MASK abort in try_to_migrate_one()
  retries 10 times
- [Medium] mm: try_to_migrate_one() mlock abort returns -EAGAIN instead
  of -EBUSY
- [Medium] mm: mlocked skip in try_split_folio() aborts compaction with
  -ENOMEM
- [Low] mm/rmap: stale try_to_migrate() comment and missing
  VMA_LOCKED_MASK comment
--

commit 9dd728a0eda278e665f222cdd7c2669a617eb204
Author: Wandun Chen <chenwandun@lixiang.com>

mm/migrate: skip mlocked folios during compaction migration

This commit checks PG_mlocked during compaction isolation, migration setup,
and folio splitting, and checks VMA_LOCKED_MASK under the page table lock in
try_to_migrate_one() when compact_unevictable_allowed is 0.

Link: https://lore.kernel.org/lkml/c372e68f-2bfc-45b6-a431-01bf55717247@gma=
il.com/

[ ... ]

> diff --git a/mm/migrate.c b/mm/migrate.c
> index da41c092b19ae..3e5bf0ea88202 100644
> --- a/mm/migrate.c
> +++ b/mm/migrate.c

[ ... ]

> @@ -1643,7 +1649,11 @@ static inline int try_split_folio(struct folio *fo=
lio, struct list_head *split_f
> =20
>  	if (!migrate_try_lock_folio(folio, mode))
>  		return -EAGAIN;
> -	rc =3D split_folio_to_list(folio, split_folios);
> +
> +	if (folio_test_mlocked(folio) && should_skip_mlocked())
> +		rc =3D -EBUSY;
> +	else
> +		rc =3D split_folio_to_list(folio, split_folios);
>  	folio_unlock(folio);
>  	if (!rc)
>  		list_move_tail(&folio->lru, split_folios);

[Severity: Medium]
Can splitting a large file-backed or shmem folio still unmap PTEs in an
mlocked VMA when PG_mlocked is clear?

After a partial munlock() or when allow_mlock() skips setting PG_mlocked
on a partially mapped large folio, try_split_folio() proceeds into
split_folio_to_list() -> unmap_folio():

mm/huge_memory.c:unmap_folio() {
	...
	if (folio_test_anon(folio))
		try_to_migrate(folio, ttu_flags);
	else
		try_to_unmap(folio, ttu_flags | TTU_IGNORE_MLOCK);
	...
}

Because try_to_unmap_one() skips its VMA_LOCKED_MASK check when
TTU_IGNORE_MLOCK is set and does not check should_skip_mlocked(), the
folio is unmapped from the locked VMA, split, and left to demand-fault on
subsequent RT accesses.

[Severity: Medium]
Does returning -EBUSY from try_split_folio() cause migrate_pages_batch()
to abort the batch and exit compact_zone() with COMPACT_CONTENDED?

When compaction_alloc_noprof() returns NULL because free lists lack a
contiguous block of folio_order(folio), migrate_pages_batch() falls back
to try_split_folio().  For MR_COMPACTION, any non-zero return falls
through to rc_saved =3D -ENOMEM and breaks out of the batch, abandoning
remaining non-mlocked folios and causing compact_zone() to return
COMPACT_CONTENDED without updating pageblock skip hints or calling
defer_compaction().

The deferred-split call site in migrate_pages_batch() also ignores -EBUSY
and falls through to get_new_folio(), either hitting the same -ENOMEM
abort or allocating a destination folio that migrate_folio_unmap() then
rejects.

[Severity: Medium]
Can a single partially-munlocked large anonymous folio near the start of a
fragmented zone prevent whole-zone compaction from making progress?

With PG_mlocked clear, isolate_migratepages_block() isolates the folio,
and if compaction_alloc_noprof() only finds lower-order free pages before
scanners meet, migrate_pages_batch() calls try_split_folio().
try_to_migrate_one() aborts on VMA_LOCKED_MASK so split_folio_to_list()
returns -EAGAIN, which migrate_pages_batch() turns into -ENOMEM;
compact_zone() then aborts with COMPACT_CONTENDED before reaching the rest
of the zone.  Skipping just the mlocked folio onto ret_folios and
continuing would avoid stalling whole-zone compaction.

> diff --git a/mm/rmap.c b/mm/rmap.c
> index 93355f0768544..498f9764fe2a8 100644
> --- a/mm/rmap.c
> +++ b/mm/rmap.c

[ ... ]

> @@ -2524,6 +2525,12 @@ static bool try_to_migrate_one(struct folio *folio=
, struct vm_area_struct *vma,
>  	mmu_notifier_invalidate_range_start(&range);
> =20
>  	while (page_vma_mapped_walk(&pvmw)) {
> +		if (skip_mlocked && vma_test_any_mask(vma, VMA_LOCKED_MASK)) {
> +			ret =3D false;
> +			page_vma_mapped_walk_done(&pvmw);
> +			break;
> +		}
> +
>  		/* PMD-mapped THP migration entry */
>  		if (!pvmw.pte) {
>  			__maybe_unused unsigned long pfn;

[Severity: Medium]
Does calling mmu_notifier_invalidate_range_start() before checking
VMA_LOCKED_MASK zap secondary MMU page tables for already-locked VMAs?

For KVM guests, kvm_mmu_notifier_invalidate_range_start() handles
MMU_NOTIFY_CLEAR by unmapping SPTEs and flushing secondary TLBs during
range_start even when try_to_migrate_one() aborts on the first iteration
without touching host PTEs, causing secondary page-fault VMEXITs and RT
latency stalls.  Checking skip_mlocked && vma_test_any_mask(vma,
VMA_LOCKED_MASK) before mmu_notifier_invalidate_range_start() (while
keeping the check under the page table lock) would avoid this for
already-locked VMAs.

[Severity: Medium]
Does aborting here cause migrate_pages_batch() to retry the same locked
folio up to NR_MAX_MIGRATE_PAGES_RETRY times?

Because try_to_migrate() returns void, migrate_folio_unmap() sees
folio_mapped(src) still true and falls through with its initial rc =3D
-EAGAIN instead of -EBUSY.  On a partially-munlocked large folio where
PG_mlocked stays clear, migrate_pages_batch() keeps dst allocated and
repeats the rmap walk, secondary MMU invalidations, and migration-PTE
churn in any unlocked sibling VMAs across all 10 retry passes.

[Severity: Medium]
Can the -EAGAIN retry loop from this abort repeatedly contend on the
locked VMA's page table lock and delay other folios in the batch?

On each failed pass, migrate_folio_undo_src() calls
remove_migration_ptes() -> remove_migration_pte() with PVMW_SYNC, which
unconditionally takes the locked VMA's page table lock a second time per
pass, while other already-unmapped folios in the same batch remain locked
with migration entries across the retry passes until migrate_folios_move()
runs.  Propagating a permanent -EBUSY from try_to_migrate() would abort on
the first pass.

[Severity: Low]
As reported by Lorenzo Stoakes on v2 [1], this VMA_LOCKED_MASK check under
the page table lock still lacks a comment explaining why the earlier
PG_mlocked checks are not sufficient (concurrent mlock_vma_pages_range()
and partial munlock() on large folios).

In addition, the comment in try_to_migrate() still states that migration
always ignores mlock, which now contradicts try_to_migrate_one().

[1] https://lore.kernel.org/r/ak-2VAwNNuCD98Jv@lucifer

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216041725.3378=
564-1-chenwandun1@gmail.com?part=3D2

