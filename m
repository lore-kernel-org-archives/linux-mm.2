Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0669E606A321
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 11:40:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MCR0Pe13
Received: by kanga.kvack.org (Postfix)
	id 2FE9E6B05B3; Mon,  7 Dec 2026 06:40:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2AF666B05B4; Mon,  7 Dec 2026 06:40:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 177196B05B5; Mon,  7 Dec 2026 06:40:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 911EC6B05B3
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 06:40:47 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 20BB81208F1
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 11:40:47 +0000 (UTC)
X-FDA: 85516994934.09.22824E0
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf03.hostedemail.com (Postfix) with ESMTP id 7D8F920016
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 11:40:45 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MCR0Pe13;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796643645;
	b=cWxnsa6j/YEoYRtXMCOCT1Fn/ufN5Qd102VAltYfxNtLlmN2fvDNj1NmVGC9UXjHspfSoW
	uwTTa0dtwdNNJ6JTFSbeTMu45DDgMGcTow0TPeMvlkh+odLGIGkmQgO+GJFtMdZfah0sfg
	YM+KCqdapLGvFfFN3HczJlqDdiWm6Ms=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796643645;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Eevz0B+W5EsTmQWeXWsIoRJ7tG51+Ph+CR5rGaKTgtg=;
	b=syv7LR7B+MrasHAnomx+rF72xijsnetkcCnhgmldR/0VpXTdsT29PKwT0jVwG734R7T4vj
	R2ueZUwGymaxf7p1o4YwD9+ibKCzM3Ud7RVDxMneGvTOvJp77rwTuBbyJtCS+HqAi1QLC9
	FTvR0XYSEwrX+I3Hj7SqIykYQXcqcdw=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MCR0Pe13;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C5EC561351;
	Mon,  7 Dec 2026 11:40:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3E051F00A10;
	Mon,  7 Dec 2026 11:40:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796643644;
	bh=Eevz0B+W5EsTmQWeXWsIoRJ7tG51+Ph+CR5rGaKTgtg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MCR0Pe135Nk8gAJsBD51MWNasC7381Hk9M0yNN7DUC+WYglP7JZvDhUwrkFB3nJdk
	 kA5ZPOQLoXLm7Ud199QcqSKHyL8gs+1Ygtyq7Hb5pvT4YlUzoWo4iEOFzG0ecsZQwJ
	 PP/tcoeIwW2LVRzhtchcYDelQWRtINvit1yIyHtMmUcLSjH3Ufna3YcabmmBANmsNy
	 Z+AV7T2nPF6A8md0WoISPj40X738qluxl0paHgyr56PRqlEvMLWZCR6eYpKMG34sV1
	 /7scz3obo9BW8wTzPxMRV5/qAKaiiPKt9MKdNMHHNY6kuWzd09KpLoK3SfVTaADmVp
	 /dXud8wqcveNA==
Message-ID: <sashiko-outbox-253923@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/8] sched/numa: Extend accessed-bit sampling to DAX
 mappings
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
In-Reply-To: <20261206-feat-numab-series-v1-3-2af21ad24718@linux.dev>
References: <20261206-feat-numab-series-v1-0-2af21ad24718@linux.dev>
 <20261206-feat-numab-series-v1-3-2af21ad24718@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 11:40:42 +0000
X-Rspamd-Queue-Id: 7D8F920016
X-Stat-Signature: 6at3kkdoinn1x5smoga1s6iq585scgbe
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796643645-903242
X-HE-Meta: U2FsdGVkX184AvDIyZUrQX7wz0SsKYlMs3t9q06O/qrgzgGEG/PBmXdqDtG3oiD5msufGdgXwpWB4BSPyMK1zB338x5luWc/ZkqqrJVFFWdO1U3ahw7sb7NvJMSOesEFZqVVz72YIoWy3YKO+aSw8BTNuqnuyyeJ/s5izTQ9t83ZyrDHkmwhFmngBUQP05Ucbg2KElSaTBkViLdjudOqnw+I1k2A4siFCqZvNRSLhIx2a1Nq0/gMPitSeXffxiVk/iHeboi7nNdt9rM1UmMcDzTzS9BF8Jv53RiBCUbEsgZgjOM1YspvQrr6G24NrvDwk0BAoDoX6Bnpp/QXkmOf4JlJSBkBMDzcU+nCd4+BK4yPXY5aM30XjYFy6FE7THt/TwtT83y2wU1fo1rlNnLR3XWvXzXUKj+BdRiOB3EaibZJD7AYKSYPzDImMSUQLcCiFnPXOIOdvlsak6hmvQWjgZ7U6um5KesmCW0vOhx/ZpBt+3OhOQtG5WSJ+d55HRkYc1e1WQJD+MOOx1Qearm21/SXxDIwHcpzNd2vNTc32+1svvVh9YaAICfypZsDC//dxFo0FFOXnOlTHiZE73vFTdca/QMWFoR/eFVn6+v4mV5dbh/Yy8R3/ohlTzmOgjCjM8lkFXSpZMMtGpd1hTe7ZZNLW0cxWNEb1uH4N5TCwVAn0QKyAetbfk4yrAMwfiK/fQNQOZHNjzQbJKexwgK7Nng42GtZH8KuADuvgp4rKlr0D98yBJJZLQ2LTluObe9jgb89WTnlGfWLS3OpGsl7SSH8ZI+MrSbGYCUd6fs/jZF1zU8aW1tQQvPhqTF+lCdHCmkc9jk4/oIGnfK0wL5njYA0r7AbObKZRSs01tU1xWYyhy1hQUWDNnfUbAmC9FxcP85Ak0ff0M4W4gWjByHIf0vLUX3tODKVe3RXVJG1GByq+z+lA3JSbR2B64jLPAKCYxCZzQ2Xz11JvVm7fc8
 NIsphC5P
 G3R4LP/uKoT9qbUNX7NOz6por3rBS7ERq3NjWJ+GXNBA6OHWJK5ZxexnKayK3nIwnqPHBL1Xvm+4DHVkKNoUGGK8tnMP8PCmBZJVeFA6M7IIxii1lTuq+3y3ZueO80S3B23OL/BkDBCt38L+w0hfawI603peLi5+X4YX5Sar5gTS6bLaEhCo0Evqs3D+/60HJKFFgqH6paCIuj0Rb/46m/INVdGnY4cPckArxHpRjF57Mw+vIKku+d25n2hInFckBztCAWyp86nIXnySKdpmEH4waanBHWjPJvxVmcUMgbXfVzOMp/AUNjECjXcg09oddP8XhOIAzakIhf4gb+fmdYir05oHRlXfyf6QB7itsqbRcFOdB/q//gd9NH7AxUe7qSR4V56AY1h5d8Yq7Ik6pWdvCoE/gAVj9IS2s0cygWcy0kZM3FlcTEitOc3Ogtc3Oj3db91tUOncG9bix2W1MhrpFMuo2ZnpV8QApUuXIIZzHGb1bZEw0fgXVU+2KzkIqr1qrVxokgCGMt7UagQ009B1M+lkWQ2LcDHH5Ahzg6FufiUfQrQ/EVQYYR2FdbAwDLHeJSeF6iH7NV0q4eWOhJGZ3++/8tEsx/qHEamSQokr4bbrGaZIIsxECuJAUEA4blVxNLQv9aE58hgmL4uVqTXqnBik8Jl/5Ef/ZwmU+PdNdIxegegsEUWW5sMDRvdTIN3OcDCUIbwZTcBnfRTdnz2Qv58QMKAYedgl1U8SyGYdjjl8r45UOrOX2WEizOOdRnCxHd5KxYrPSmMxh5ANWImdCHPQ4lt+MfrJF
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] sched/numa: non-toptier DAX node samples dropped in
  task_numa_fault()
- [Medium] sched/numa: numa_sample_range() ignores disabled
  NUMA_BALANCING_NORMAL
- [Medium] mm/mempolicy: 1 GiB PUD DAX mappings skipped in
  numa_sample_pud_entry()
- [Medium] mm/mempolicy: accessed-bit clearing lacks
  arch_has_hw_pte_young() check
- [Low] mm/mempolicy: stale kernel-doc summary for numa_sample_range()
- [Low] mm: numa_sample_pud_entry() omits !pud_present() check allowing
  PUD split
--

commit 752de315dfdbc307929d5097362ffe645c1b6da8
Author: Qiliang Yuan <qiliang.yuan@linux.dev>

sched/numa: Extend accessed-bit sampling to DAX mappings

This commit extends NUMA accessed-bit sampling in task_numa_work() to DAX
VMAs and adds an @all parameter to numa_sample_range() so every folio in
the range is sampled rather than only pinned ones.

> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index eaf8b77ecb6ac..520728ada00fb 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -4378,8 +4378,12 @@ static void task_numa_work(struct callback_head *w=
ork)
>  	}
> =20
>  	for (; vma; vma =3D vma_next(&vmi)) {
> -		/* Hugetlb pages are not migrated but their accesses are sampled. */
> -		sample_only =3D node_pages && vma_is_hugetlb(vma);
> +		/*
> +		 * Hugetlb and DAX pages are not migrated but their accesses are
> +		 * sampled.
> +		 */
> +		sample_only =3D node_pages &&
> +			      (vma_is_hugetlb(vma) || vma_is_dax(vma));
>  		if (!sample_only &&
>  		    (!vma_migratable(vma) || !vma_policy_mof(vma) ||
>  		     vma_is_hugetlb(vma) || !vma_is_mm_managed(vma))) {

[Severity: Medium]
Will DAX mappings on lower-tier NUMA nodes get silently dropped in
task_numa_fault()?

At the end of task_numa_work(), sampled pages are folded via
task_numa_fault(-1 & LAST_CPUPID_MASK, nid, ...), which hits this early
return:

kernel/sched/fair.c:task_numa_fault() {
	if (!node_is_toptier(mem_node) &&
	    (sysctl_numa_balancing_mode & NUMA_BALANCING_MEMORY_TIERING ||
	     !cpupid_valid(last_cpupid)))
		return;
}

For lower-tier persistent memory or CXL nodes where node_is_toptier() is
false, this discards every sample both in memory-tiering mode and in normal
mode (since cpupid_valid(-1 & LAST_CPUPID_MASK) is false whenever
nr_cpu_ids <=3D LAST__CPU_MASK).

The page-table walk still runs on every scan, while task_numa_placement()
never receives the faults to place the task on the nearest CPU node.

> @@ -4485,7 +4489,8 @@ static void task_numa_work(struct callback_head *wo=
rk)
>  			if (sample_only || (node_pages &&
>  					    mm_flags_test(MMF_HAS_PINNED, mm)))
>  				nr_sampled =3D numa_sample_range(vma, start, end,
> -							       node_pages);
> +							       node_pages,
> +							       sample_only);
>  			if (nr_sampled)
>  				vma_set_access_pid_bit(vma);

[Severity: Medium]
Should numa_sample_range() be skipped for top-tier nodes when
NUMA_BALANCING_NORMAL is disabled?

Setting kernel.numa_balancing to NUMA_BALANCING_MEMORY_TIERING alone still
enables sched_numa_balancing, so task_numa_work() runs.  For migratable
VMAs, change_prot_numa() skips top-tier nodes in folio_can_map_prot_numa()
when NUMA_BALANCING_NORMAL is clear.

Neither task_numa_work() nor numa_sample_range() checks
NUMA_BALANCING_NORMAL, so top-tier DAX, hugetlb, and pinned VMAs are still
sampled and fed to task_numa_fault(), triggering normal NUMA task placement
and migration across top-tier nodes.

> diff --git a/mm/mempolicy.c b/mm/mempolicy.c
> index fcdcf69f8e6c7..e69a4b38b136e 100644
> --- a/mm/mempolicy.c
> +++ b/mm/mempolicy.c
> @@ -935,8 +935,14 @@ unsigned long change_prot_numa(struct vm_area_struct=
 *vma,
>  struct numa_sample_walk {
>  	unsigned long *node_pages;
>  	unsigned long nr_young;
> +	bool all;
>  };
> =20
> +static bool numa_sample_folio(struct numa_sample_walk *sw, struct folio =
*folio)
> +{
> +	return folio && (sw->all || folio_maybe_dma_pinned(folio));
> +}
> +
>  static int numa_sample_pud_entry(pud_t *pud, unsigned long addr,
>  				 unsigned long next, struct mm_walk *walk)
>  {

[Severity: Medium]
Can 1 GiB device-DAX mappings ever be sampled when numa_sample_pud_entry()
skips all leaf PUDs?

mm/mempolicy.c:numa_sample_pud_entry() {
	if (pud_leaf(pudp_get(pud)))
		walk->action =3D ACTION_CONTINUE;

	return 0;
}

A 1 GiB-aligned /dev/dax VMA satisfies vma_is_dax() and maps exclusively as
1 GiB leaf PUDs in __dev_dax_pud_fault().  Because numa_sample_pud_entry()
neither samples the accessed bit nor accounts HPAGE_PUD_NR pages, these
VMAs get no NUMA placement signal while still incurring repeated scans.

[Severity: Low]
Can numa_sample_pud_entry() race with a concurrent zap and refault and let
walk_pud_range() split a live 1 GiB DAX PUD?

Exposing 1 GiB /dev/dax VMAs to numa_sample_range() under mmap_read_lock
allows this interleaving with madvise(MADV_DONTNEED) (which takes the VMA
read lock):

CPU0 (task_numa_work)             CPU1 (madvise / fault)
walk_pud_range()
  pud_none(*pud) -> false
                                  madvise(MADV_DONTNEED)
                                    zap_pud_range() -> clears *pud
  numa_sample_pud_entry()
    pud_leaf(pudp_get(pud)) -> false
    (leaves ACTION_SUBTREE)
                                  __dev_dax_pud_fault()
                                    vmf_insert_folio_pud() -> sets leaf PUD
  split_huge_pud()                <-- zaps live 1 GiB DAX PUD

__split_huge_pud_locked() tears down the live 1 GiB mapping cleanly, so it
does not corrupt memory, but it triggers a 1 GiB MMU_NOTIFY_CLEAR, a TLB
flush, an extra fault, and a spurious THP_SPLIT_PUD increment.  Setting
ACTION_CONTINUE when !pud_present(pudval) || pud_leaf(pudval) avoids this.

> @@ -962,7 +968,7 @@ static int numa_sample_pmd_entry(pmd_t *pmd, unsigned=
 long addr,
> =20
>  		folio =3D pmd_present(pmdval) ?
>  			vm_normal_folio_pmd(vma, addr, pmdval) : NULL;
> -		if (folio && folio_maybe_dma_pinned(folio) &&
> +		if (numa_sample_folio(sw, folio) &&
>  		    pmdp_test_and_clear_young(vma, addr, pmd)) {
>  			sw->node_pages[folio_nid(folio)] +=3D HPAGE_PMD_NR;
>  			sw->nr_young +=3D HPAGE_PMD_NR;
> @@ -982,7 +988,7 @@ static int numa_sample_pmd_entry(pmd_t *pmd, unsigned=
 long addr,
>  			continue;
> =20
>  		folio =3D vm_normal_folio(vma, addr, ptent);
> -		if (!folio || !folio_maybe_dma_pinned(folio))
> +		if (!numa_sample_folio(sw, folio))
>  			continue;
> =20
>  		if (ptep_test_and_clear_young(vma, addr, pte)) {

[Severity: Medium]
Should accessed-bit sampling of DAX mappings be gated on
arch_has_hw_pte_young()?

On platforms without hardware PTE accessed-bit updates (such as arm64
without FEAT_HAFDBS), clearing the accessed bit here causes subsequent
accesses after TLB eviction to trap into handle_mm_fault() to re-mark the
entry young.

That introduces periodic access-flag faults on DAX mappings, contradicting
the predictable access-latency rationale in vma_migratable().  MGLRU avoids
this by gating its page-table walk on arch_has_hw_pte_young() in
should_walk_mmu().

> @@ -1038,6 +1044,7 @@ static const struct mm_walk_ops numa_sample_ops =3D=
 {
>   * @start: Start of the range.
>   * @end: End of the range.
>   * @node_pages: Per-node counters, indexed by node id.
> + * @all: Sample every folio instead of pinned folios only.
>   *
>   * Test and clear the accessed bit of hugetlb pages and of pinned folios=
 and
>   * add the pages found accessed to @node_pages for the node they reside =
on.

[Severity: Low]
This isn't a bug, but the summary paragraph still says only hugetlb pages
and pinned folios are sampled, which no longer matches the new @all
parameter description above it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-feat-numab=
-series-v1-0-2af21ad24718@linux.dev?part=3D3

