Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8D1C2606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 17:58:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aR7/rytF
Received: by kanga.kvack.org (Postfix)
	id 786446B05B6; Fri, 11 Dec 2026 12:58:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7365F6B05B7; Fri, 11 Dec 2026 12:58:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6730A6B05B8; Fri, 11 Dec 2026 12:58:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 3279E6B05B6
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 12:58:52 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 8D94F120596
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 17:58:50 +0000 (UTC)
X-FDA: 85532462820.25.E71CC2F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id CEFC0100015
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 17:58:48 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="aR7/rytF";
	spf=pass (imf14.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797011929;
	b=f78b5+NtdAjKC6GZ3gNqh1LfDtbRsI6qDo87/9ESKqM0coYw4QFni/vQDwoCI6HWeMuCMd
	wfdokm+g6oGC92ZXonA8lz+ftjJtRkaF1wpPxdELw557Cn32m0DrwgRYapprJIOsRFNh9f
	Pr5wUQHXbEBCqIy9tC7U8a81DWpIWgk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797011929;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Ts4Bn0GzBvQIJGVR+YFooJmizxBL3gIRGVKUVD86ig4=;
	b=qIsJ5x0k5GdO3j85YMuA55t3+dmRLP9urmL6UeXq0NSMZCEVnO/z63If45NtcqNwLMm/HT
	mykogdFbjM2858SsgSC+xx3lyJ0qjB9fbPjCb/7QVPW2SbvYcp/FNr0Zj5UnJETQtBoId6
	WTXEMMok3kX8QfvoVuLQPlzgkFZu8MU=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="aR7/rytF";
	spf=pass (imf14.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3427942D5F;
	Fri, 11 Dec 2026 17:58:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FA3D1F01562;
	Fri, 11 Dec 2026 17:58:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797011928;
	bh=Ts4Bn0GzBvQIJGVR+YFooJmizxBL3gIRGVKUVD86ig4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aR7/rytFv6jEzM449Mypf2USCcL4pQP2FEB4qgLgDFW0ZgnbNdITmCobW1x6nm3vM
	 R9U96TUWgGbSwXbT1HEJjc0XpBVv78ZMANIrQOThKbxKAd8daFztHC+30Z+r8mojAU
	 YU2WhHbiD0+3pBKNbzWCYz7aWtLqNyQ2tzyfiho2ySCpu63LJt/M/x9WsniXjykZES
	 WdvJ5xlhmNhMU7XTlUpFydOR4nMpp6hhyCqEQBir2yp8T1vEMzFaRDjtGKHr9eL6cb
	 F7lFtth6MtwrGAXACa4lhrk37C5SV4ZEOdFg366iZnr3qFkPKZdON57ERNHawCTri9
	 v7ChECUjU3B5w==
Message-ID: <sashiko-outbox-264197@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 8/9] arm64: Introduce zap_direct_map() and
 restore_direct_map()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vincent Donnefort" <vdonnefort@google.com>, catalin.marinas@arm.com, will@kernel.org, rppt@kernel.org, akpm@linux-foundation.org, m.szyprowski@samsung.com, jenswi@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: mark.rutland@arm.com, robin.murphy@arm.com, ryan.roberts@arm.com, sumit.garg@kernel.org, sudeep.holla@kernel.org, ardb@kernel.org, thierry.reding@kernel.org, david@kernel.org, danielmentz@google.com, linux-mm@kvack.org, op-tee@lists.trustedfirmware.org, devicetree@vger.kernel.org
In-Reply-To: <20261210175209.224169-9-vdonnefort@google.com>
References: <20261210175209.224169-1-vdonnefort@google.com>
 <20261210175209.224169-9-vdonnefort@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 17:58:46 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: CEFC0100015
X-Stat-Signature: 9pmjfrjucpp1sbj15s3fmaac1au851si
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797011928-604980
X-HE-Meta: U2FsdGVkX18jZ8Y48p11kvQ3yzkPXMHlzQAGUbJLpnANRVJpADLOCXRnrFEB+OgHEaeBp6AD37UEu1XLkSxFSb0vLW4ooF9YtV6Kyv3RxOA/kNiDv/J90Ux6yZ8v1fVi5OaOAZ0KtIeR4G7tM7khVYsmT4YMjefpGkgQuP0oEaCOMWv+QBvbm+a9Hd5crI8OBZIHaEsAIwvDbhk+gKVDIMWXq/VAOPF1zdGpsSa/JyJKSArrans9a7wyCgYGfBegIi0odt3+bolpDMKQfFwJcwzwfyC9VMpokqNmCoEO5w6UO7uamRAfiDJZVDStG88MiuMCwvjG9nJ8aRWdKlpKurPWXY+rMttPA9Rk5Txe7TV8vRMSzfbbZ4pIW+Mkq+egvkXwdIdCIeuET9+MeiGFr/araeHXw5lc3eUznhS8nm5bQlwDgnUR1/G9rE6ASfaZhyFlJ2UfFjKAOK2UfVt6am2EHgttxSqNNYFMF8m1rdJuClHDEpirUz0UY4c1/hzMZGDe52G+OcppzcwP1J7vIx97a/KMvqPH12tSNnehrxd6UzXupM2DgMpZNY/2ZBi/8FNi0HJ/VAxUItgVs9zA833BwViWVkxklpxdcMqmv97FRxt7S4NUivOSwjgXAZxhmNRLZegd1UuSPmsPYi4CoS7fjjN4maJFXyL+cH10QKARY+ZvDtKs3UlbSlh2Qq1p2CIPKTm6jZcpD4hZwjV3uzF9TMTJxHBoWfXSBWF6Q4+A0NjN9jZpKVmOaitHHqL78uv4yUhaaKlf/LzBuLJsrxC0Z/eAmoanZhwQcrevHo4gRqTyJepRB5RORE4OPahP2mlgzMJ/pKQR79Q2fr/DfELr2OKradSY/ye4ElP93AlSIhuQoertdQUnFliN/FmoKOlrzgNqY+c8rr7f9Ra3B/9DqggNjBitMmQHNpw+fCqpiUKj8FpDJPlkaiYUA5fHYwXinjXs5UZo/PRwgV7
 sFakvI5i
 3/8wC8aFaVG9QJV5IyZTRVn1jf700O3/Bb7ejJHO+c5PVZw4bee06f57bviL6U6xHLfxuMggPGkQDb8YTHD8JXbzNWfwp6c6cpTGdG88Px7PcfFzVTtvwjxWnJncGAeJLcq9HagYbs7fLqGv28KG9pzhelBd8W6LRVLm1jiqT26LELOrY1yqdHJelpIji09xMZWpEzzO6BV+KKHzN0rHps937+l8euRra3MkY/IObqlPxzcGpgkoOrwLQEoEkcHa4mvXPoDUb9pV4oxjHtZ7UhwXqyJPlROSCkRURpwOVcoyZ/9m6OCTVJ6iP0anR6Amlma2mAmIfNi+dYO1ADMnPo5PkY1c5gLnUm2x/PmU6uFiAt3slhIp6PfXeMwgq2H7uGDkQknXR7NurOiNTWfca5LCDtLrZU+mBNwGZfh4XlmStDN4XDKfEHibpm8q2mZekeqRgeS1kRhNngu+ovq/zSKKUY/ebs2iHia5UbEXrSEiBXfdDqsK0SxZCrTdF57cQ3SDjmAge/qEq0mQNx6yFErJOxhI3DsB5ug1rYpUFDU9SovANXDS1p8/whv/0pBXHqiGWLJI/dzvZLpjw6HLa7CjJ/XhxFBsAagvLyWDgYA5cauMeIZi+ivpx3jBus7UHmgS5eb6XG3ArJ10292CEHIX0hshx923dT4IOBoQN3FZqtKTNyu0IYM1BP0Kt0/l8zNjIqGeKlwcXOxHNDxfZ43LpP1XLcIImZ+9sULXWqZi7vt6OVmekB5MGONa5xzc5Et0sD5KU9ACZKiNslYSDaqFB5wjb4TOrtwHqiamYrdt6k9GuH4gPjiai9Lkf3tCnZiTEexW1Z/q+Uuf6trY+cAldcUswBX7XDGOXQx1mV9bQF93HQNWsZOhK+4ab93NV7+YK41q1fEbIgxPfvUKOWBo713ZBONVsz4TO3coLMGaN/nDBO/ZyxLb0C0xaRMuqdwgbTc3HfAZ76to=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] arm64: mm: restore_direct_map() can take non-IRQ-safe
  swapper_pgdir_lock
- [Low] arm64: mm: MTE tag cache maintenance in
  zap_direct_map()/restore_direct_map()
- [Low] arm64: verify stage-1 unmap in zap_direct_map() suffices under
  pKVM stage-2
--

commit ec3aff510daa132b08a898b6a41ac0a8474b162f
Author: Vincent Donnefort <vdonnefort@google.com>

arm64: Introduce zap_direct_map() and restore_direct_map()

This commit adds zap_direct_map() and restore_direct_map() on arm64 to
unmap and remap kernel direct map ranges for memory lent to secure
world, along with cache and TLB maintenance and hibernation protection.

> diff --git a/arch/arm64/mm/pageattr.c b/arch/arm64/mm/pageattr.c
> index 07d3dd9324599..697e77cbb2bf9 100644
> --- a/arch/arm64/mm/pageattr.c
> +++ b/arch/arm64/mm/pageattr.c

[ ... ]

> +	/* Flush any lazy vmap TLB aliases left from a previous use */
> +	vm_unmap_aliases();
> +
> +	dcache_clean_inval_poc(start, end);

[Severity: Low]
On systems with FEAT_MTE enabled, do dc civac (via dcache_clean_inval_poc())
and dc ivac (via dcache_inval_poc() in restore_direct_map()) also clean and
invalidate cached MTE allocation tags to the Point of Coherency, or do they
only operate on data cache lines?

This rests on an architecture detail that could not be confirmed from the
kernel source.  Because map_mem() maps linear-map memory with
pgprot_tagged(PAGE_KERNEL) when MTE is enabled, if dc civac and dc ivac only
maintain data lines, zap_direct_map() would leave dirty allocation tags in
non-secure caches that could be written back while secure world owns the
memory, and restore_direct_map() would leave stale cached tags on reclaim.

> +
> +	if (in_ptemap)
> +		ret =3D __set_direct_map_invalid_noflush(page, nr);
> +	else
> +		ret =3D set_direct_map_invalid_noflush(page, nr);
> +
> +	if (ret) {
> +		atomic_dec(&direct_map_zapped);
> +		return ret;
> +	}
> +
> +	flush_tlb_kernel_range(start, end);

[Severity: Low]
As reported by Sumit Garg on v3 [1], when an arm64 host runs under
two-stage translation with host stage-2 enabled (such as pKVM), can a CPU
still speculatively access or cache-fill physical addresses whose EL1
stage-1 direct-map PTEs have been invalidated and flushed with vaale1is,
solely because valid cacheable host stage-2 mappings remain?

This rests on an architecture detail that could not be confirmed from the
kernel source.  Under pKVM, __do_ffa_mem_xfer() handles FFA_MEM_LEND via
ffa_host_share_ranges() -> __pkvm_host_share_ffa(), which marks pages
PKVM_PAGE_SHARED_OWNED without unmapping them from host_mmu.pgt.  If the
answer is yes, unmapping only EL1 stage-1 in zap_direct_map() would not
prevent non-secure speculative accesses on pKVM hosts unless host stage-2
also unmaps lent pages.

[ ... ]

> +/**
> + * restore_direct_map() - Restore a zapped page range in the direct map
> + * @page:	First page of the memory region
> + * @nr:		Number of pages
> + *
> + * Restores the default kernel direct mapping and invalidates caches for=
 a range
> + * previously zapped with zap_direct_map().
> + *
> + * Context: Any context.
> + */
> +void restore_direct_map(struct page *page, unsigned int nr)
> +{
> +	unsigned long start, end;
> +
> +	if (WARN_ON_ONCE(!page || !nr))
> +		return;
> +
> +	if (WARN_ON_ONCE(!is_ptemap_range(page, nr) && !can_set_direct_map()))
> +		return;
> +
> +	if (WARN_ON_ONCE(__set_direct_map_default_noflush(page, nr)))
> +		return;

[Severity: Medium]
Can restore_direct_map() acquire the non-IRQ-safe swapper_pgdir_lock,
violating its documented "Any context." guarantee?

On systems with 3-level paging (!pgtable_l4_enabled()) or 2-level paging
(__PAGETABLE_PMD_FOLDED) and block mappings outside MEMBLOCK_PTEMAP,
split_kernel_leaf_mapping() leaves full aligned PUD or PMD leaves unsplit.
Restoring such a range calls __set_direct_map_default_noflush() ->
pageattr_pud_entry() -> set_pud() (or pageattr_pmd_entry() -> set_pmd()),
which routes entries in swapper_pg_dir through set_swapper_pgd() and takes
plain spin_lock(&swapper_pgdir_lock):

vmalloc() / zap_direct_map()
  set_swapper_pgd()
    spin_lock(&swapper_pgdir_lock)
    <hardirq>
      restore_direct_map()
        ...
          set_swapper_pgd()
            spin_lock(&swapper_pgdir_lock)  <-- spins forever

In addition to self-deadlocking on interrupt re-entry, spin_lock() sleeps in
atomic context on PREEMPT_RT.  Should restore_direct_map() document a
stricter context requirement?

[1] https://lore.kernel.org/r/179578166371.172025.10770561998032628043.b4-r=
eview@b4

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210175209.2241=
69-1-vdonnefort@google.com?part=3D8

