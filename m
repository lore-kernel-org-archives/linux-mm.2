Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2E008606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 06:57:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PD2wtiKl
Received: by kanga.kvack.org (Postfix)
	id 05BB06B00EF; Wed, 16 Dec 2026 01:57:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F0E596B05B1; Wed, 16 Dec 2026 01:57:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DD5F26B05B2; Wed, 16 Dec 2026 01:57:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 775856B00EF
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 01:57:27 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id F0D46406E8
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 06:57:26 +0000 (UTC)
X-FDA: 85548940092.04.DFDE308
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf31.hostedemail.com (Postfix) with ESMTP id 546AA20005
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 06:57:24 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PD2wtiKl;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797404244;
	b=b03TRYW2IwkWwAd96wTQKB5JP+nX16B39LNAIrCa3g9Ttv6PdZCIyK4prDPXn0Mhy7mzWX
	USV5VCWlUO21/igXZCuYbwpcQ5xh28gEN6p/KfaZE81jMhH6jwl/2vbBhVEsMabXKVhWak
	uVZP4Cw3tYk4HDpiZdIGYmVvE0ykTow=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797404244;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=k8olyS9fI609vHzaMd7cs6dfs6E8SsmuNZAkP2y6JlQ=;
	b=k+s7dTIGMih2A8V6ZCSdo2AUSj/Li2907y3eaBYRfYwOlPO5cNhffIzZf5Hbw2HFrgwOlm
	+mUPZfqp1Q6lWfwDWLpZcZG7WxEzJDznha5AFXJXvYo4bKpM5XB+C5ZpRuPEX/UlaA9MOu
	tunOZv42RVODxXFn3HceQT2VBGEYtlc=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PD2wtiKl;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 85E7260F98;
	Wed, 16 Dec 2026 06:57:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 803021F00936;
	Wed, 16 Dec 2026 06:57:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797404243;
	bh=k8olyS9fI609vHzaMd7cs6dfs6E8SsmuNZAkP2y6JlQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PD2wtiKl457bkfQOfZ9aSQaMI/dNYmiBnB9BWBKzqyg3NREjNVQbnYrWnKPTI97qC
	 5XaaaH2hXDFe2XF4Ttnx6WDprvgRsoHboknUmkyKisaeCerYeqZkve4DwkjAU49/8q
	 gb4sH7Upnf11ztdDMwQXn5v3jA5oNCeqUxzRuBTZtQVOclSAVLHgqnBHKzAsCMdTM1
	 k5BMtHYsZJ1ER2jj9nEGuXqvMb3VERt7iB1rVT7php486H0fmepXp9LwcAuDcuGjW6
	 pN+kzQ90wmp6P9diR8BISAEMVJClcF1BLzpRAifgQRZXIJ5p1Hqnc6DtqEMHurD58c
	 n69/fgDwgZIig==
Message-ID: <sashiko-outbox-272348@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] mm/memory: Flush stale TLB entries before
 installing file folios
Reply-To: sashiko-reviews@lists.linux.dev
To: "Linu Cherian" <linu.cherian@arm.com>, "David Hildenbrand" <david@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: "Catalin Marinas" <catalin.marinas@arm.com>, "Will Deacon" <will@kernel.org>, "Mark
 Rutland" <mark.rutland@arm.com>, "Ryan Roberts" <ryan.roberts@arm.com>, "Kevin
 Brodsky" <kevin.brodsky@arm.com>, "Vlastimil Babka" <vbabka@kernel.org>, "Liam
 R. Howlett" <liam@infradead.org>, "Mike Rapoport" <rppt@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, "Zi
 Yan" <ziy@nvidia.com>, =?utf-8?b?Q2VuayBZxLFsbWF6?= <cenk@deepfinresearch.com>, linux-mm@kvack.org
In-Reply-To: <20261215065636.3559103-3-linu.cherian@arm.com>
References: <20261215065636.3559103-1-linu.cherian@arm.com>
 <20261215065636.3559103-3-linu.cherian@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 06:57:22 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: 546AA20005
X-Rspamd-Server: rspam03
X-Stat-Signature: k5yfeus4fcigkxpo75coejeeqgt8asx3
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797404244-136805
X-HE-Meta: U2FsdGVkX1/iRL+HupHTXREpAo4dKORVZoD4VTUMcQFyNPxaZz9+9gq3sA6feaui7/X3H5/6NXonjw9sVkxp2cdwNjPBv+xFtyG846TPe/Eh5iSnnlsuc3b1MBNj5NMtNwxWi8lzch88H2hrcQGZJIpHqVblofUP6LSnnws0vBLaExxvUiwO/XyCwYBkeWbUa+bRdHA7XNj5EouvTIgIxcjJXHGgnlhjQ9VnT4vuZwIf/NmwihJwccg4kA8y3p+hHUNtOgaJwQ1r+ZlUE+rAPeGWa1o6NysnspFDB+EHUS9+n30h3Wo3dbDlkg/L7VFVLGLOcsxyl6OoiBHLBqXc+VmATKH2QL7HCIduyXXC0BrnjpeYFE7x/qGG0FB6tpWaXbIDLu6tT8Y+zEUbthxrN3l1wk8i5ASJ5LR+NEYWMz/eaOGUiPIqbFmnEOKuFglILgrGEN+fkjsaUSvrJtRTuAPnkoDGBhxrRJAO6FaBoZgPx/R8a/bUhn/KU2mB6QWSMR+dqjKyU1d8jzcjTwV3mWTo/Ea0RTk8+GsrGnI9/6bg8BvuDVBLFzATZmaZ0FHEqEjKUWtP9U0CNmU6rguChgd8YE6hF81CK8v/E1oQY36JM8P02E2ig4UdL3ejZ5unrHTxrCRhZW8pOtYVfbqh9oJfu/83liyokpq/8B8eoG+o9OO+TQe1D4X55qr8yZUy1C7VlsSQEPTqUO9X+AupWq0PuqHue+qKIsBW+YmySSZcnsFhgvWG3SJ5MjbpE+n3mAEmYoSSRUuCbyk+iwXVibqEyDWoXhNiURFRA+QjPG8bIackW6Gc5y/7S3hdFzU3MqnDKOyDwJMkrwPvL9HtD8DeeiJYj7/S6sarArq194eVa6UbKaJN2hgY9JINS0ciKkX3Kb767qUtbNn9ULQGT929mnVdpHk+Ih1DPMgOWfsNFf9vv8oVZN93pQCFUvi7K7iCK029olW6bC6EAXU
 edNr4Mqd
 xuW9FuQt7yczzwyOOnefs8rcEbZBAgnJypj68L5vLZJK+83MAvTqWOx6fzCvUAuH46bF7Yd5MKr4NEuakeGSdhWQaShDO3eHGv/3A7kdY/NJXe/SJbl1DyV8MBryUmmQgr+TxKb81JiJ5vcRvvk5/c+oL44IB++7T0r9k3M0BNesOkuoGRpZBKRoo6kbidudl9vTwNczbFnyYt58Prtk73fIjMkT3rIE8GfYywA0RUPr8Q+v+4q+7JyPX6xZpmScsqox4vqyZkOb9VzMsDu/ew8nPM5TKbszMCqUmIhtcSpBEamxvjg+9f+ojHWLKQ3WFJcgno3QFk42jmNhcI1UCGWz/4FnZLLYCvE2e2LmBZTsl3t1EiF3ng5BfH/wbCI+gBTFHWd2aIGgigEJLwKLc8JjUVgkEjpq6xTFuXuIprBfvN6YxB5m2XPeTpUy74/u3bRl/5KqLhHrLHRQIm2fv81s0wf3wVOR/FKmvL4BcyPyzHA/fuBanWwpMDD1F/Imdu6QHY4TGy6X0FCh8QJ8gJrJ1UJ3/dBHC7fXIHsOdbEVNpvzN1YFWNZHtwDB6jDXtPwyQSCdUf21PXp2pos+ah8e1nCYQAShvhrI4FGkJASs8W+gJLQ56ZfGSg2UPPH1wURkIUEN9r4i4zOnFqB6aSK+oqIHMzsVjorA1zXM/C28AwfeLrk92V2Y8Q0zGUhKBrMpFFXD8fWjPA6G9pHLIFya48gNK2Ose97kCN8kFJpj1u6b2Z3wSXC1inO9flsvYZrsBxF1DBgPyrvCiT2kMgxeXt3CI2UUvGoIKGbTa/mIl9NPYespMqua9wg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] mm: unbatched flush_tlb_range() loop in filemap_map_pages()
  under PTL
- [Medium] mm: flush_tlb_range() full-mm escalation and lazy-TLB IPIs on
  file faults
- [Low] mm: set_pte_range() duplicates flush check and skips single-page
  helper
--

commit cb01168b7d54fda45b3edacde37c7f2ae1626b87
Author: Linu Cherian <linu.cherian@arm.com>

mm/memory: Flush stale TLB entries before installing file folios

This commit adds pending TLB flush checks to do_set_pmd() and the non-CoW
branch of set_pte_range() so stale TLB entries are flushed before
installing file-backed folios.

> diff --git a/mm/memory.c b/mm/memory.c
> index b0d5040e9d224..2e7e0ed7e87ec 100644
> --- a/mm/memory.c
> +++ b/mm/memory.c
> @@ -5808,6 +5808,13 @@ vm_fault_t do_set_pmd(struct vm_fault *vmf, struct=
 folio *folio, struct page *pa
>  	if (arch_needs_pgtable_deposit())
>  		deposit_prealloc_pte(vmf);
> =20
> +	/*
> +	 * Concurrent zapping might have dropped the PTL but not flushed
> +	 * the TLB yet. Flush before installing a new folio.
> +	 */
> +	if (mm_tlb_flush_pending(vma->vm_mm))
> +		flush_tlb_range(vma, haddr, haddr + PMD_SIZE);
> +
>  	set_pmd_at(vma->vm_mm, haddr, vmf->pmd, entry);
> =20
>  	update_mmu_cache_pmd(vma, haddr, vmf->pmd);

[Severity: Medium]
Will calling flush_tlb_range() over PMD_SIZE escalate to full-mm TLB
flushes and wake lazy-TLB CPUs while holding pmd_lock?

On x86, flush_tlb_range() uses PAGE_SHIFT stride and freed_tables =3D true,
so do_set_pmd() (512 pages) and large-folio set_pte_range() calls (nr > 33)
exceed tlb_single_page_flush_ceiling (33).  That escalates to TLB_FLUSH_ALL
and bypasses should_flush_tlb(), sending IPIs to idle and lazy-TLB CPUs.

On arm64 without FEAT_TLBIRANGE, PAGE_SIZE stride over PMD_SIZE also hits
the MAX_DVM_OPS limit and falls back to a full-ASID flush_tlb_mm().  This
triggers on file THP or large-folio faults whenever any concurrent
tlb_gather_mmu() is open in the same mm.

> @@ -5871,6 +5878,8 @@ void set_pte_range(struct vm_fault *vmf, struct fol=
io *folio,
>  		folio_add_new_anon_rmap(folio, vma, addr, RMAP_EXCLUSIVE);
>  		folio_add_lru_vma(folio, vma);
>  	} else {
> +		if (mm_tlb_flush_pending(vma->vm_mm))
> +			flush_tlb_range(vma, addr, addr + PAGE_SIZE * nr);
>  		folio_add_file_rmap_ptes(folio, page, nr, vma);
>  	}
>  	set_ptes(vma->vm_mm, addr, vmf->pte, entry, nr);

[Severity: Medium]
Can calling flush_tlb_range() inside set_pte_range() trigger repeated
unbatched TLB shootdowns under the PTE spinlock during fault-around?

filemap_map_pages() holds rcu_read_lock() and vmf->ptl across the entire
fault-around window, calling set_pte_range() for every uptodate folio via
filemap_map_order0_folio() or filemap_map_folio_range().

Because flush_tlb_range() does not clear mm->tlb_flush_pending, a single
file read fault can issue up to fault_around_pages (16 by default, up to
512) back-to-back synchronous TLB shootdowns under one PTL hold whenever
any concurrent unmap or zap is active in the mm.

Coalescing one flush for the fault-around range, or skipping fault-around
when mm_tlb_flush_pending() is set, would avoid this amplification.

[Severity: Low]
Should set_pte_range() hoist the mm_tlb_flush_pending() check before the
if/else and use flush_tlb_page_any_level() when nr =3D=3D 1?

Commit "mm/memory: Use a level-agnostic TLB flush for arm64 CoW faults"
added flush_tlb_page_any_level() so non-arm64 architectures keep using
flush_tlb_page() for single pages.  Using flush_tlb_range() in the else
branch duplicates the check and forces lazy-TLB IPIs on x86 for nr =3D=3D 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215065636.3559=
103-1-linu.cherian@arm.com?part=3D2

