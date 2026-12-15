Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 08E08606A326
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 16:44:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M6yPnraf
Received: by kanga.kvack.org (Postfix)
	id DD08F6B05B7; Tue, 15 Dec 2026 11:43:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D59996B05B9; Tue, 15 Dec 2026 11:43:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C95FB6B05BA; Tue, 15 Dec 2026 11:43:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 94E966B05B7
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:43:50 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 212F71604CA
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 16:43:50 +0000 (UTC)
X-FDA: 85546789020.10.9695DC6
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf11.hostedemail.com (Postfix) with ESMTP id 5D70B4000C
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 16:43:48 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=M6yPnraf;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797353028;
	b=LBbIsc09sznpCXH9j3aRg73pe3mkjIrJRCL6gUsYorQ+rvb1peRS9x5ySGuNTSVBEPulo3
	kYxZC4zUdywsUQ8mbWOLz+dM3t4QzCiYnz808SmyH1PKFzCZsO0tj3sY8oK1YHKeXpDYEM
	9Iv8ukHhhWJNtFEWBE92xiHtFaONhdo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797353028;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=u8XvspHOkX/e9946jj8kRCi6aceR7z5TVvLVLnIfe5k=;
	b=BWuqNMASIvHf4C03E7Fsyli/rsKgvllCNGzELW1pFcGjj0m7LnpTBtd5/Z4aei/5uWiIeX
	C3NtWNEQBTWl0sk0Ki+cb0qF3tmbWnkT9lGGv3tC8d3UuMSrOc9imusJe8Z+7tSecxap8q
	UeW55DN4/s5EMfBlHFURGd5JM5EI9gY=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=M6yPnraf;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AC424442C9;
	Tue, 15 Dec 2026 16:43:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4AB01F00936;
	Tue, 15 Dec 2026 16:43:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797353027;
	bh=u8XvspHOkX/e9946jj8kRCi6aceR7z5TVvLVLnIfe5k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=M6yPnraf/rappEa1uRhTE4vkRhNdmqhXronQCMex1ZAmc72xxSpZyR9Q9qGAY/WYA
	 j4XIGZWGi8f3FIiyU/7OSKMgDvTqyyksCeVJmmo8THyceQoePGEM9uDCoFNEG3PtpW
	 MsvaETdn7CVgNSBFHB6sHHIPGdgl+Bi31RKLZEof0ZNVTnOrB49/fFFwHo9pFQ2azW
	 foImgBakid3AHQaBDW1Mz2LMYDBjVRch1Dffrl8RtCWpu0Yvnn03NCoB6a/eqepOn5
	 +Y0YhrKPEl2OKA+H23VFv9NiS5zAc8ax2/W1MX+bTwA3h7kd/UEnIeqA/LEKZFOY8R
	 PeWa9xTDnENaQ==
Message-ID: <sashiko-outbox-271097@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 05/14] mm/hugetlb: synchronize pending TLB flushes
 before filling huge PTEs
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
In-Reply-To: <20261214164156.176202-6-ryan.roberts@arm.com>
References: <20261214164156.176202-1-ryan.roberts@arm.com>
 <20261214164156.176202-6-ryan.roberts@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 16:43:46 +0000
X-Stat-Signature: dhr1ggptp477kst3dnq1ysz81xpfuc5e
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 5D70B4000C
X-HE-Tag: 1797353028-940855
X-HE-Meta: U2FsdGVkX1/6TepTA98tX9HRE3fPFZWE2Yf7hnANO0qCAKrdR9nlhJQlP64tZpafjLj0KAPuACKNSKw6YrAu2FFLqXDYMQvLb+Wu4guoKKQRsQaRA3/gwlC2/Q1aeMxbCmlYrWsRuLCH6V0enfqZ8FsopqB0ortCfajjr2gTo1cLlWhCRWPJoFxxeGd/qBSC9IRTt+xE4/w5aoqx874QUdTfF6NkUINGnXkil4F6H14/lQ6x6oFHYE3bKJDGCSkBNnmGjE8558dsp1Qlpuds1+ozRitB7gNx/8E3bA8ex4w4oi+HxJcLJ3J66vRl3qhuvOHij1kCJpNrWLRfuiurFAiQZlWEZYtl9mVBTW2jzvJaOjZNe5wS10/vhuS4DwZZJoGCjI99Mj7SFk2rUHUxpheUYoOre6gEDbJ0sje0mjtT41ltaMvOh/qMS3oGWrzkg35TDxCuaSAlg4aXpkvz7ZLR0Ub/qITiODVET9987WfTtP4F6inWDJ6cbivZmVYK7UYTtVedzB+ERfmrxgYgmYZOcNUhIPVt56quVDxVdn/dVaDILORkXqd84UFnHOQCu5hYKdsN6eOHP8Euhf3FyOlMd8KvWPqEybVvBLTQZBe6hV7RBqD1zJ7rIgOhcAOdekO4s6cUYo6o33sdXTSzvJRVZrGitpS65B21bdax2VSwTCLYRuV2LsHV1LNLjW3Z+twxPSAYdiFZwr5XPPSviV5mSfGy/jKJDEpKHMdFUDx3RppRM7/X1FZslItkjEv5RAb5urxcE61e1JP6G+21jpqBLWZs/bBMmoBCD3mKXpiW7BRa9oCvIkoH2a19wsxd+i15GC7yiLq14E9yt/9VcFximNMN46L8tUoDgpA8+NazR95ppcG9UCyNFKfa91infNMINEhRZ/MaduvSbmYJeowTa9WCbDn3Asxs/q5Sc2/0jkuRWhKO4yOAZwzYr0wLZ4SbRgWfPO8g9hh/sBm
 i3uLZ/uC
 gyEndk76/dU4Oh1RhLbNoqbfaNwkPsyzEj4CvYaodyhYkDbav9aLEy4XjPsVc/QMBJ5XtyJnG2B9wMWZItkcFiSVjDOlStacuWT3sMd04N30vIXfpK20M8BsahSB6cnh8CIxUe0utvZdDb5isNTLLf0y3azUPK6qrQu6XStd16Nw1/MNLxefTP+NYwbzo2pGT68/mnvAju7Luif651TcvsuZ72W7bJylGQY+ZgBzd1Im3pTinqQag2HFvjZcT+IdlFAfAg1l7Oof3avcuvpJ8G0K0eKmg7rHpyVL9dsE6hMaNrSMt4691R83T1hguRVBZBkkkds89A6iO6y82RK8oMEzgeHz+Et4OEKTW6TB/na0uZBtScm+evUQsl6Bu8MeW0GFkEZTx5XrZYkgeC1F9bL4UCsgL1YwvGF99ZSgxanFij4X1efb8iCH++pR0wN9eucwnNkWAkwTMgqQcsRfCl5n3rQieLZ/hcpNsBBbNytonPKxGHMnSN0kBVpWfjpCwBcrePOrhuKwY/Xcm6gtYL8iCexFlpLq2etod7DiTwbEsKPhaJJXQrIz+NbM9UyeEBcT5eB1dYcJxTEghAOrIuqCbvfAlfqZ5N478mJP49TR2GHlaShNy7WHhIe3h7vH1zHgvITDsDgyJj3MhS8ZlcN58oDOkImfqACugTMIT3hz/WxvJasHHgm3GV9Cf5tmT8MbAUrvbq0xLZw0xWnppavdbnp10hagBOfHuAEFX/YhAFHD0v1A52dUx2LUieErdjm2YZos4MlKw42rb4VrbTCcTIAIuFehx5e9wf2eb3tnfKnJIuW9fx4es+Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm/hugetlb: flush_tlb_range() escalates to flush_tlb_mm() in
  BBM sync
--

commit 8e51f4278b19dd4f64d27858ed40538cea754688
Author: Ryan Roberts <ryan.roberts@arm.com>

mm/hugetlb: synchronize pending TLB flushes before filling huge PTEs

This commit calls sync_tlb_flush_for_bbm_range() before set_huge_pte_at()
in hugetlb_no_page() and hugetlb_mfill_atomic_pte() so pending TLB flushes
are synchronized before installing a new huge PTE.

> diff --git a/mm/hugetlb.c b/mm/hugetlb.c
> index 18ae12149df43..ac886c23f7fce 100644
> --- a/mm/hugetlb.c
> +++ b/mm/hugetlb.c
> @@ -6239,6 +6239,8 @@ static vm_fault_t hugetlb_no_page(struct address_sp=
ace *mapping,
>  	 */
>  	if (unlikely(userfaultfd_wp(vma) && pte_is_uffd_wp_marker(vmf->orig_pte=
)))
>  		new_pte =3D huge_pte_mkuffd(new_pte);
> +
> +	sync_tlb_flush_for_bbm_range(vma, vmf->address, huge_page_size(h));
>  	set_huge_pte_at(mm, vmf->address, vmf->pte, new_pte, huge_page_size(h));
> =20
>  	hugetlb_count_add(pages_per_huge_page(h), mm);
> @@ -6790,11 +6792,11 @@ int hugetlb_mfill_atomic_pte(pte_t *dst_pte,
>  	if (wp_enabled)
>  		_dst_pte =3D huge_pte_mkuffd(_dst_pte);
> =20
> +	sync_tlb_flush_for_bbm_range(dst_vma, dst_addr, size);
>  	set_huge_pte_at(dst_mm, dst_addr, dst_pte, _dst_pte, size);
> =20
>  	hugetlb_count_add(pages_per_huge_page(h), dst_mm);
> =20
> -	/* No need to invalidate - it was non-present before */
>  	update_mmu_cache(dst_vma, dst_addr, dst_pte);
> =20
>  	if (!folio_in_pagecache)

[Severity: Medium]
Should these paths use flush_hugetlb_tlb_range() instead of
flush_tlb_range() via sync_tlb_flush_for_bbm_range()?

sync_tlb_flush_for_bbm_range() calls flush_tlb_range(), which on arm64
hardcodes stride =3D PAGE_SIZE and TLBI_TTL_UNKNOWN.  Without
FEAT_TLBIRANGE, __flush_tlb_range_limit_excess() caps the range at
MAX_DVM_OPS (PTRS_PER_PTE), escalating every PMD+ hugepage to flush_tlb_mm(=
).

Under huge_pte_lock(), that turns a single-hugepage flush into a
full-ASID shootdown and full-range secondary TLB invalidation whenever
a concurrent mmu_gather flush is pending.  With FEAT_TLBIRANGE,
TLBI_TTL_UNKNOWN also drops the hardware TTL level hints.

A hugetlb-aware helper invoking flush_hugetlb_tlb_range() would pass
the hugepage stride and TTL level, avoiding both the flush_tlb_mm()
escalation and the missing hints.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214164156.1762=
02-1-ryan.roberts@arm.com?part=3D5

