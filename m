Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BD50160A382B
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 11:40:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mn515vUu
Received: by kanga.kvack.org (Postfix)
	id 98DF06B05B1; Mon,  7 Dec 2026 06:40:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 93F676B05B2; Mon,  7 Dec 2026 06:40:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 855BE6B05B3; Mon,  7 Dec 2026 06:40:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 57F7B6B05B1
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 06:40:45 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id E34721205C3
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 11:40:44 +0000 (UTC)
X-FDA: 85516994808.28.DC192DE
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf09.hostedemail.com (Postfix) with ESMTP id 371FD140002
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 11:40:43 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mn515vUu;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796643643;
	b=yp9qpSNFJMHTUUoEyzIBLkLzYTjfqcKMs0Og6WVSSDCS/r+OY/QnCjZu4w229X2rLJ2524
	jCN58C5JNAV4avouirjF6HvWwA70DZUx0EpeUMw2pa7JPFRcxk+eKt2aCnfyD0b8wUtPWA
	IS9to+MQfaVyGShWK6vWLVgdx4Yaj7A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796643643;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZszRuq2ZvegQ0PnfOBxXob017xGPIZxw7sY7BXtYsJM=;
	b=ryaryL24VTwx/W5PPUs4vQ+Tia1Rotbv7roGdeH5LHNlrQXVFHsMaxvdbyU0OxCjQ0Vj1s
	ji3w4Rry0A05UKKLlbfFdphPtB+LkPIc4JKc4Il9TpgSVIWJ/b5rdW3oE2ZHnk4um8sAbC
	zQwlrzHLXFBBSu0wdGH1CPKLECa/zmI=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mn515vUu;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A302B40EAF;
	Mon,  7 Dec 2026 11:40:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C83171F00A1E;
	Mon,  7 Dec 2026 11:40:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796643641;
	bh=ZszRuq2ZvegQ0PnfOBxXob017xGPIZxw7sY7BXtYsJM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mn515vUuiK2yelYf1OoKFc5XoZ5ozFyRL6cgkyHRRtGjCJ2lQs4KT3mFV10SQUSqu
	 10wwIVbdkT50yd40yTogFpj6zsvf0JivLm6xeJJZLQ5pKwr0PMwd6tIjbmSEikNhvJ
	 ZFEr8tP3kEX70NqUnIxR6GlFm1wQHSKmt4Gu6GYwJfINdrfv5hGeOlss0bWqgVxFlk
	 cRqbuT/DSPk7N6jCaDokQkth2pGopWRcnkZzDtccpa8/0GBywEQ2jYyoGgtDnflnOt
	 E4ABhvhtC8pKBDnVebEgnzOACIPZXUwTseHM7MmA5Exw6986ixpF2gJrbzdfZYwYSq
	 zRM2UmDaIZSUw==
Message-ID: <sashiko-outbox-253921@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/8] sched/numa: Sample the accessed bits of pinned
 memory
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qiliang Yuan" <qiliang.yuan@linux.dev>, "Peter Zijlstra" <peterz@infradead.org>, "Ingo
 Molnar" <mingo@redhat.com>, "Juri Lelli" <juri.lelli@redhat.com>, "Vincent
 Guittot" <vincent.guittot@linaro.org>, "Mel Gorman" <mgorman@suse.de>, "K
 Prateek Nayak" <kprateek.nayak@amd.com>, "David Hildenbrand" <david@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: "Dietmar Eggemann" <dietmar.eggemann@arm.com>, "Steven Rostedt" <rostedt@goodmis.org>, "Ben
 Segall" <bsegall@google.com>, "Valentin Schneider" <vschneid@redhat.com>, "Zi
 Yan" <ziy@nvidia.com>, "Gregory Price" <gourry@gourry.net>, "Ying Huang" <ying.huang@linux.alibaba.com>, "Kefeng
 Wang" <wangkefeng.wang@huawei.com>, linux-mm@kvack.org
In-Reply-To: <20261206-feat-numab-series-v1-1-2af21ad24718@linux.dev>
References: <20261206-feat-numab-series-v1-0-2af21ad24718@linux.dev>
 <20261206-feat-numab-series-v1-1-2af21ad24718@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 11:40:40 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 371FD140002
X-Stat-Signature: xug56dzkzuxw914tsyzb67r4pnj6if7h
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796643643-983899
X-HE-Meta: U2FsdGVkX1/DmV/ZS2Lk5JRXxWrByAYAZ3jv+n29DHjennjeCzIpoZOsEQUeOF8Flz1KKEhECQr58WXVMdyPPC2ulDcC1kmvT4hsZO5LdRT9FVZLQ3/rflgvSFaHCKl9L/qxbcwdhVKfGCjlQdw4KeaADN1SRnxHRyvHO5nExmw9WZ4ttj9euFoqCi1Xv8gS+iabjC1kdr470GbNQpLzdODDCPTQ2FK2ujiWxhC/gCE6Gi2kfKWoWYJBpzslecttJjlr37zvivO1k90hj5QUQejM04tYdpxEY61NO9nTcbbbQRFap7pmjbMMts6RFwxbLOoN5UZA2ZRVbSyeCVxtlr8ZKVBX6bixn7AcLRhi/yI5U5kTcO37SLa+E7DQlaPU2lBwBRu6+sL4UklWEc+iFkePRNq/Bot99I52qjN8qzz7+/CWxfms0qsRJAFLYkXfzVzOnIsPFw0rfae9tj0OD6Z6jLzng7rgRpHVcJfJnhbsV9Q3rPVl7X5iulLA5cpAanpTCoYbi8ps+Pq1zoXSDSHM4oBr5GNcNwXSR4FPROTmy2Y2+iA/Vy1dPetWUbgD5VuuOdbNDuPgZJso5PIObp3tdCpgsKp0I3gw7cHBNyqrZycIGx/zjzvk/WjLjOGAKWetGXsWqCcDf4Q+Qi1WmAJPxR+Muqx/HDXxngP/ujKA5PoiUzd+f3hFgHbk57VFaJ+zsAkEz7Z9RfFjvE3nu3l+50+tpw4P9sxzaFBQBNLOkY117Z1FSdg2953B/wyo/C85vi8a0+PkwjaMOz81cb58HRFc1eQKt83vkrjSEBp5REnmgvcUcYH18cG3/nEjaTyDCXJZRJyGjYI9iJ1QR0m4xdFVRxksjR4k7lZ1wI2jMPyi8Xa1eizDP/VkOY+DsCrEmLQ8I7IQ31+V6t5I7TOuSUTdPxQbeOnpEfCOQEFocsUNz61mK8wGts5SrSjpOPwiB49LThJXajqjrWx
 NWKwjUUB
 tGpmu8IbgCITZXTO6w9cuC3EMkw5X6Ra1JN5icoi/ACjzOAafGmsCRz0Jwl0zsCNMz+SA/LnBpS2WKHr+z+kQu/3D/NfhYxaQ+I0b58FIYXWQY6J7LzfUp0BPS8fAMPCLwOGEV3wDdtVvGTUlEvh3U879x/34J9qXBrSehG9781UecuYcELhB5WlPzlSIMKxihkhS11PcHoDTOKIBXAVJ0fFgzrs1tc1pDTMem0peYZhvoiVr9skw5l7oG6nw1lRo/9lNQUuhOjTp9UA+UNA6P+0uIzUoXLOEuPU04OMq0ETIALu8dLVoTBIo3SnNpRdrPk6SxE03fpKXyvgp4EV0+Y0bM5zcr2SMd1w7Ahe6nhiiB9yu5EQo6opnGoqPaT9EtVc44QQY2vDTs7Ee8g1fs3xJmiAkzJoq9XipymOhFPiXhLOoMrEUnhaeilMEr+Bww0UUwXrN9LV+tqzyX2r8G2fnFraZxyq7yDcPCaBIavsl1YMs/CD/mYBt3vPO5FYynu66nc69i1qU0opJW5pBr3ADl1j0hQYAbcCJAhgd7+TqCAESV7jFOJGVvdbuO2l0SISuKFkMuMfTF17pbAeqXmifTTkCdorsvL1UGdlZ41uvScwSCnagl2Na4bPSiShj/csrUx8zjYsCjoMR3UWng9qpJBKI+l9OOKE0wqkdhTEvkoMoIW1ejeKLh1S8+cQ01himzXvKPDcBQdg19b1hHAunSJy4XL80KF/7AQcPCYFVY7D8iuvhQdi41aXAx1M7LT5irrVv1O3lh38XMQ1PZlWwrX2P4oP4ynxf
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] sched/numa: pinned memory sampling ignores
  NUMA_BALANCING_NORMAL mode
- [Medium] sched/numa: redundant second page-table walk gated on sticky
  MMF_HAS_PINNED
- [Medium] mm: numa_sample_pmd_entry() clears young bits without
  updating folio flags
- [Medium] mm: numa_sample_pmd_entry() unbatched young clear skews arm64
  contpte
- [Medium] mm: numa_sample_range() lacks arch_has_hw_pte_young() check
--

commit 4157d1ea67f228a213fd834240238087129e0800
Author: Qiliang Yuan <qiliang.yuan@linux.dev>

sched/numa: Sample the accessed bits of pinned memory

This commit adds a page-table walk in task_numa_work() that tests and
clears the accessed bits of DMA-pinned folios in mms with MMF_HAS_PINNED
set, feeding the sampled per-node page counts into task_numa_fault() so
tasks with pinned working sets still receive NUMA placement signals.

> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index 8a55571b9719d..14a4a15ac2747 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c

[ ... ]

> @@ -4347,9 +4350,14 @@ static void task_numa_work(struct callback_head *w=
ork)
>  	if (!pages)
>  		return;
> =20
> +	if (mm_flags_test(MMF_HAS_PINNED, mm))
> +		node_pages =3D kcalloc(nr_node_ids, sizeof(*node_pages),
> +				     GFP_KERNEL | __GFP_NOWARN);

[Severity: Medium]
Should this check sysctl_numa_balancing_mode & NUMA_BALANCING_NORMAL
before enabling pinned-memory sampling?

When kernel.numa_balancing is set to NUMA_BALANCING_MEMORY_TIERING alone,
folio_can_map_prot_numa() skips top-tier folios so normal cross-node task
migration stays disabled.  Without that check here, numa_sample_range()
walks and clears accessed bits on slow-tier pinned folios whose counts
task_numa_fault() immediately discards, while top-tier sampled counts pass
through task_numa_fault() and trigger task_numa_placement() and
numa_migrate_preferred() migrations across top-tier nodes.

[ ... ]

> @@ -4468,6 +4476,12 @@ static void task_numa_work(struct callback_head *w=
ork)
>  			end =3D ALIGN(start + (pages << PAGE_SHIFT), HPAGE_SIZE);
>  			end =3D min(end, vma->vm_end);
>  			nr_pte_updates =3D change_prot_numa(vma, start, end);
> +			nr_sampled =3D 0;
> +			if (node_pages)
> +				nr_sampled =3D numa_sample_range(vma, start, end,
> +							       node_pages);
> +			if (nr_sampled)
> +				vma_set_access_pid_bit(vma);

[Severity: Medium]
Does gating a second full page-table walk on MMF_HAS_PINNED double NUMA
scanning overhead for processes with no pinned memory left?

MMF_HAS_PINNED is never cleared once set, so any process that ever did a
single transient O_DIRECT I/O (iov_iter_extract_user_pages() ->
pin_user_pages_fast()) will run numa_sample_range() on every scan
afterwards.  Since numa_sample_pmd_entry() only skips !pte_present() and
walks one base page at a time, it re-locks every page table and calls
vm_normal_folio() and folio_maybe_dma_pinned() even on the PROT_NONE PTEs
change_prot_numa() just installed, extending PTL contention and
mmap_read_lock hold times.

Could sampling be done inside the change_prot_numa() walk, where the PTL
is already held and folio_maybe_dma_pinned() is already checked?

[ ... ]

> diff --git a/mm/mempolicy.c b/mm/mempolicy.c
> index ffe4e45cc97d1..d11c38828ee87 100644
> --- a/mm/mempolicy.c
> +++ b/mm/mempolicy.c

[ ... ]

> +static int numa_sample_pmd_entry(pmd_t *pmd, unsigned long addr,
> +				 unsigned long next, struct mm_walk *walk)
> +{
> +	struct numa_sample_walk *sw =3D walk->private;
> +	struct vm_area_struct *vma =3D walk->vma;
> +	pte_t *start_pte, *pte, ptent;
> +	struct folio *folio;
> +	spinlock_t *ptl;
> +
> +	ptl =3D pmd_trans_huge_lock(pmd, vma);
> +	if (ptl) {
> +		pmd_t pmdval =3D pmdp_get(pmd);
> +
> +		folio =3D pmd_present(pmdval) ?
> +			vm_normal_folio_pmd(vma, addr, pmdval) : NULL;
> +		if (folio && folio_maybe_dma_pinned(folio) &&
> +		    pmdp_test_and_clear_young(vma, addr, pmd)) {
> +			sw->node_pages[folio_nid(folio)] +=3D HPAGE_PMD_NR;
> +			sw->nr_young +=3D HPAGE_PMD_NR;
> +		}
> +		spin_unlock(ptl);
> +		return 0;
> +	}

[Severity: Medium]
Should numa_sample_pmd_entry() call folio_clear_idle() and
folio_set_young() after clearing the accessed bit here and in the PTE loop
below?

Non-reclaim accessed-bit scanners such as page_idle_clear_pte_refs_one()
propagate youngness to the folio flags so folio_referenced_one() can
recover the reference via folio_test_clear_young().  Without those
updates, hot pinned folios can appear idle to page_idle and DAMON, and
shrink_folio_list() can miss references on pinned file-backed folios or
transiently pinned folios once unpinned.

> +	pte =3D pte_offset_map_lock(walk->mm, pmd, addr, &ptl);
> +	if (!pte)
> +		return 0;
> +	start_pte =3D pte;
> +
> +	for (; addr !=3D next; pte++, addr +=3D PAGE_SIZE) {
> +		ptent =3D ptep_get(pte);
> +		if (!pte_present(ptent))
> +			continue;
> +
> +		folio =3D vm_normal_folio(vma, addr, ptent);
> +		if (!folio || !folio_maybe_dma_pinned(folio))
> +			continue;
> +
> +		if (ptep_test_and_clear_young(vma, addr, pte)) {
> +			sw->node_pages[folio_nid(folio)]++;
> +			sw->nr_young++;
> +		}
> +	}

[Severity: Medium]
Does calling ptep_test_and_clear_young() one base page at a time
undercount arm64 contpte-mapped pinned folios and amplify atomic writes?

With CONFIG_ARM64_CONTPTE, contpte_test_and_clear_young_ptes() aligns to
the full CONT_PTE_SIZE block and clears the accessed bit across all
CONT_PTES entries on the first iteration.  That iteration counts only 1
page instead of CONT_PTES, while the remaining CONT_PTES - 1 iterations
return false after re-executing cmpxchg_relaxed() over the entire block
(16x to 128x undercounting and O(CONT_PTES^2) atomic updates per block).

Omitting a pte_young() / pmd_young() check also causes unconditional
cmpxchg_relaxed() writes on cold arm64 entries and ptep_xchg_direct() /
pmdp_xchg_direct() TLB flushes on cold s390 entries.  Batching large
folios with folio_pte_batch_flags() and test_and_clear_young_ptes() after
checking pte_young() would avoid both.

[ ... ]

> +unsigned long numa_sample_range(struct vm_area_struct *vma, unsigned lon=
g start,
> +				unsigned long end, unsigned long *node_pages)
> +{
> +	struct numa_sample_walk sw =3D { .node_pages =3D node_pages };
> +
> +	/*
> +	 * Like the MGLRU page table walk, clear the accessed bits without flus=
hing
> +	 * the TLB: a stale TLB entry only hides some accesses until it is evic=
ted,
> +	 * and a flush here would interrupt every CPU running the mm.
> +	 */
> +	walk_page_range_vma(vma, start, end, &numa_sample_ops, &sw);

[Severity: Medium]
Should numa_sample_range() check arch_has_hw_pte_young() before clearing
accessed bits, like MGLRU does in should_walk_mmu()?

On NUMA-balancing architectures without hardware accessed-bit updates
(such as arm64 without AFDBM, riscv without Svadu, LoongArch, and s390),
clearing the accessed bit causes software access-flag faults on pinned
memory.  On s390 in particular, pte_mkold() sets _PAGE_INVALID and
ptep_test_and_clear_young() invokes ptep_xchg_direct() ->
ptep_ipte_global(), triggering global TLB shootdowns on every pinned entry
as well as faults on the next access.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-feat-numab=
-series-v1-0-2af21ad24718@linux.dev?part=3D1

