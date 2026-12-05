Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C7C0E606A693
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 04:19:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hrQsrCHJ
Received: by kanga.kvack.org (Postfix)
	id 562E26B05C3; Fri,  4 Dec 2026 23:19:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 539ED6B05C5; Fri,  4 Dec 2026 23:19:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 429546B05C6; Fri,  4 Dec 2026 23:19:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 19A946B05C3
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 23:19:36 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 8795D12028A
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 04:19:35 +0000 (UTC)
X-FDA: 85508625510.09.A2E3095
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf28.hostedemail.com (Postfix) with ESMTP id EC3EAC0005
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 04:19:33 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hrQsrCHJ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796444374;
	b=iLDHDo+GdhKY19mudeumFzFf+1HakDgTmjm5LA+oxlhYUAojcD04vl9wRbtkwYnAshnZR1
	ttW5XmrC3+ChMQNYZoa0dKuSohRfMtXpiyUSba9jQKLJOw9NOciZWinxW8pnsa8e2ThTfA
	X9cD7j9inI65FiSgFoX7cl25dD9JoLo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796444374;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=E1ztAhCb4zjzVLGF6g6iaHwRucWce8IQCVOhkH99Wv8=;
	b=aeZ94RXOUTKoRK1VAA8NyB4S21yq9M336jylk2mM++0nNAzG67IDbFg9Dh7e9eeKSyzhew
	khqZ0h3BA3pY6Dt2IyFYcq1VLhOVp/MRO31HFkCvzNqC0kTyAq09oMVUCIaHhk9eKewbMZ
	3jsVc9xCHJSpeGqyBeaBrKzWHIcviNU=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hrQsrCHJ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 84BFF61CB9;
	Sat,  5 Dec 2026 04:19:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 877891F0092B;
	Sat,  5 Dec 2026 04:19:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796444373;
	bh=E1ztAhCb4zjzVLGF6g6iaHwRucWce8IQCVOhkH99Wv8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hrQsrCHJ/G5bqjcm3Bk/H5GJ6p6L1HFhZnw95OGtWzMtHCDSAsqRXWPqjlUfm4YKE
	 nks+oSPNK5I79Qn/f5Uu0ydqHXNGO7QKdz5HA/YpsZuUYgT7ziXra/K/p/Z5/xCnUS
	 QWOnUZw28lH1vthqpdT0iFyf6r/IEA90+IMS94GiDXYBlAXfCelC9+LH8OTaS1UMn8
	 EMfE62NHzikMF+tcz7F/qGpId+VLCn7vwI+Ijzy029dkhaxoowKqz5OJ8qX6sQ1wZb
	 /dLqPSGMz5KugrX1zhMzom74b4v98L64a0yfCuhZVeUl8xsHN+hWNvFphgWnm8m9+T
	 +4XsMBgGPV+yA==
Message-ID: <sashiko-outbox-251076@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 8/9] mm/rmap: re-enable discarding lazyfree THPs at
 PMD level
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zi Yan" <ziy@nvidia.com>, "David Hildenbrand" <david@kernel.org>, "Baolin
 Wang" <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, "Nico
 Pache" <nico.pache@linux.dev>, "Ryan Roberts" <ryan.roberts@arm.com>, "Dev
 Jain" <dev.jain@arm.com>, "Barry Song" <baohua@kernel.org>, "Lance Yang" <lance.yang@linux.dev>, "Usama
 Arif" <usama.arif@linux.dev>, "Kiryl Shutsemau" <kas@kernel.org>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Rik van Riel" <riel@surriel.com>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Harry Yoo" <harry@kernel.org>, "Jann Horn" <jannh@google.com>, "Kyle
 Zeng" <kylebot@openai.com>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org
In-Reply-To: <20261203-anon_vma_uaf_fix-v2-8-3d4c746e8839@nvidia.com>
References: <20261203-anon_vma_uaf_fix-v2-0-3d4c746e8839@nvidia.com>
 <20261203-anon_vma_uaf_fix-v2-8-3d4c746e8839@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 04:19:32 +0000
X-Stat-Signature: o7bq3zk781gfyu3qrefcgu41dn1csjg6
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: EC3EAC0005
X-Rspamd-Server: rspam07
X-HE-Tag: 1796444373-759135
X-HE-Meta: U2FsdGVkX191Q5qfRuN65+41cHQrOHd/ekkuO+TAjo8qxaiJyKvGEFTVMUV25xxxZ7+0lH8DuDlf7YifxsBfbRE8OG5iLoBIGjPBcZtXhGu6VmTQ4YNpJwnvmfy8tMXlAu0lAGXlovflTOKXfKy10gTWAlIjwcz2G7E2wc6J3PXt8asNk3frc8LbQgDGN0anQXIrray17fF9oqs/EfnSol66APgip/fZIYak8PpGPU4mDXMc1H1P7/x2t7Fh7ZDS0gtibigI/bhRjLEE1IqE+EviMRtImJKXcxzC4pjfO8XCEPQiWettKc4EKDk9s0A15DBgwcoc3GfI2YkITf31uN99zNVfQXgsu6L1D3IK1hOvkD3DgfplFY/pVWxdHAGMIbkmyf+luIsbTCm39YeAOZpyLf/8f6Okk56M1LkXMTX/oA/byHpaspV8gGbECnbjitu8iV61Zh6XzRqe7NPSgUf4A7dQ1JnvKNWvWWSMQy9ryLAXVCWOOx3kWD4hbnktAVFTNDCBe3enRBHnLufQOfFYyiTRX4DDSysMSI5Dy8hhEdw0ZDotG9+CmA9nE6pKpk8Uf0++SZ2d5+sLzo5lUz77vJaf3f8Rt+vPmBjuXspgI889gbQvg8YN7RMz0snrhUMLu4c8VqbIWJyrG0N4cLKh/XIUDVqlaI11tlE0esqOFCU34oJLlCktDL3zjZ7GqsWZmw35khVDbHD1xDzQv7fCvDuH9WcAM9liby5qLQr7nk2OLBEXRnnNIoFeeez6nlUnVzd8OkMSIi3r/F9myfmvHvIGT5V7pI9bgsybh+9kPht0WHZnQsawmMbwl8FOHBw9DV1Ki2efDvtmRYcqa88/Z66OPEUPT9vIkE77AjDtWktTje0ceL/TY2Dv4PTsVlRAzK+77VUK+VbR064oGUb0+tmsDyou4y7a4hr4NhQas4EXjInJcRQSV+JfZgjPKoQtcb8dKop6G+3fqNm
 CXDwkCsS
 ZFGnzXTzYSH4tfcYmWLhi97ICvA5o86w6ylpjNu3QpksVk0iHJ84aUujmLituTze8t0bK2IhwZg9q+t9QVghyPePHZU+apeeSvn6CDp5jY+srD8ohZpQ8eZLAdeHTLcWaiiukCEmIWqRZtGHxAE+tLLHhpUwV1qeCyVv179PmifKsAEI69sLXm7e1iQgE4+Lj/eVisXAhA6GyGpnXrABgYqW2QHqR+qws3uOK9j8I7HvQDVHvRCX//ugzGSMsLVjYgMoUgv0ITRZ8FzeLtS5IqhkFyg/8JhbT3T2BGsh2hKNP0JpC22Xss4x+pDwyNy0+qYRALweJNMBZnn7yY8BwH4qngu48bNDhRfcH6I26B/LIRFKkZn1/pQYwkrJG1x4V5sW94xzIb9TrXDzq3ZpthoULUqvm88STo/aM9mcFvybju7XasG4HAG5wLLLCBgAOG2Eo3gNKSuImByUFPEeYJC5awmUAxKJtxOneAKQYxuPr7CaKAwTB45D3oNt7XPuJaCyXBQLxJfSVk3fiZZyXZ6j9S+8i2AdXGB7pYrcVJUxHPZHi8biDsQrNv3Mf0ewIXNi1m/DuyGh3qDWkwxTX+Zyae8w3EyowyRKu3qcv1wDljUSUPC74mLH+soOAE7yf74wtTLYDXmNATQayZxNaRER6NuC/lV0DB7Apc22EadC1U9gGTVIXmywSmCZhfqFl8ji+6gPvA3GFqyfSpMQAZG4pP9pNgolyV1GDiX4GKWjiw1idD1sk9TftThlVG+MybDnwIrVzwwhPjFINzF77XdfIYmllRgAkGOnVVv7Asg8QSCBpbgfMMtAZ5Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] mm/rmap: 32-bit MIPS GUP-fast still follows invalidated THP
  PMDs on discard
- [High] mm/rmap: lazyfree THP PMD discard skips flush_cache_range()
--

commit 479154fc094b2551853b0d7d30d7d879d05e867b
Author: Zi Yan <ziy@nvidia.com>

mm/rmap: re-enable discarding lazyfree THPs at PMD level

This commit re-enables PMD-level discarding of lazyfree THPs in
try_to_unmap_one() via unmap_huge_pmd_locked(), and calls
update_hiwater_rss() before lowering RSS.

> diff --git a/mm/rmap.c b/mm/rmap.c
> index f0c17d2e04847..32acae9efc313 100644
> --- a/mm/rmap.c
> +++ b/mm/rmap.c
> @@ -2285,6 +2285,19 @@ static bool try_to_unmap_one(struct folio *folio, =
struct vm_area_struct *vma,
>  		}
> =20
>  		if (!pvmw.pte) {
> +			if (folio_test_lazyfree(folio)) {
> +				/* Update high watermark before we lower rss */
> +				update_hiwater_rss(mm);
> +				if (unmap_huge_pmd_locked(vma, pvmw.address, pvmw.pmd, folio))
> +					goto walk_done;

[Severity: High]
Can 32-bit MIPS GUP-fast still follow the invalidated PMD during
unmap_huge_pmd_locked()?

__discard_anon_folio_pmd_locked() keeps the invalidated PMD in place
across the folio_ref_count() check until pmdp_huge_get_and_clear(),
relying on GUP-fast to back off.  On 32-bit MIPS with THP enabled,
pmd_mkinvalid() clears _PAGE_PRESENT, but pmd_present() ignores it:

arch/mips/include/asm/pgtable-32.h:pmd_present() {
	return pmd_val(pmd) !=3D (unsigned long) invalid_pte_table;
}

Because MIPS uses the generic pmd_access_permitted() and has no
pmd_protnone(), gup_fast_pmd_leaf() still accepts the invalidated PMD:

CPU0 (reclaim)                     CPU1 (GUP-fast on 32-bit MIPS)
__discard_anon_folio_pmd_locked()
  pmdp_invalidate()
  smp_mb()
  folio_ref_count() =3D=3D mapcount+1
                                   gup_fast_pmd_leaf()
                                     pmd_access_permitted() -> true
                                     try_grab_folio_fast()  <-- grabs folio
                                     pmd_val(orig) =3D=3D *pmdp -> true
  pmdp_huge_get_and_clear()
  folio_remove_rmap_pmd()

Reclaim then discards and unmaps the THP while GUP-fast holds a live
reference or DMA write pin on the detached folio.  Later faults allocate
a fresh zero page while the GUP-fast caller reads or writes the old folio.

Checking _PAGE_PRESENT for _PAGE_HUGE entries in 32-bit MIPS
pmd_present(), matching arch/mips/include/asm/pgtable-64.h, would close
this race.

[Severity: High]
Does this path skip flush_cache_range() before unmapping the huge PMD?

Unlike the PTE path in try_to_unmap_one() and other PMD unmap paths such
as set_pmd_migration_entry(), __discard_anon_folio_pmd_locked() calls
pmdp_invalidate() and pmdp_huge_get_and_clear() without calling
flush_cache_range(vma, addr, addr + HPAGE_PMD_SIZE) first.

A MAP_DROPPABLE THP can be discarded while dirty without madvise(MADV_FREE)
ever flushing it.  On MIPS R4K with cpu_has_dc_aliases, flush_tlb_range()
assumes flush_cache_range() already flushed aliasing VIPT dcache lines, so
delayed writeback after folio reuse can corrupt reallocated pages.

Executable mappings on MIPS and 32-bit ARM LPAE and user register windows
on SPARC64 also rely on flush_cache_range().  Calling flush_cache_range()
before pmdp_invalidate() in __discard_anon_folio_pmd_locked() would match
set_pmd_migration_entry().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-anon_vma_u=
af_fix-v2-0-3d4c746e8839@nvidia.com?part=3D8

