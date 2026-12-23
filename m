Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 609FE606A333
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 04:45:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ebutx/u+
Received: by kanga.kvack.org (Postfix)
	id 752F46B00EF; Tue, 22 Dec 2026 23:45:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 703266B05B0; Tue, 22 Dec 2026 23:45:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5F1366B05B2; Tue, 22 Dec 2026 23:45:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 2DCE36B00EF
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 23:45:05 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 9C6981C4F68
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 04:45:04 +0000 (UTC)
X-FDA: 85574008128.07.E00236A
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf20.hostedemail.com (Postfix) with ESMTP id E9A701C0004
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 04:45:02 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Ebutx/u+";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798001103;
	b=7MtSdnSIqszB/5QcjvF75Dkmq9OD5Qm/d+xz9q/0oCQ0HZ4xaEzxnfeAGvO/PGupeONT1+
	XZPrINab9y6dZNpw7uU7Yo4fOX4LYgTnVY81BFlQdFN1rIgt/bn8tfzYaTnwUy59mgvDFm
	JZO2bjw6tghJWp270Q+YKlW1eFxSJBM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798001103;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GKIol8GlsoeccaC9Bty4dKn/pjDwiSVDgt0g+F42iHs=;
	b=QRK3jvq+toXQwbkmYsTewgyA79cKsNtLKSH3s4H4yVaFRuYaD/iFLvwuyz4pFoUcfGi2wf
	3G0lOpkMdVKBFSVeyERmsvq4KOajOvNMXpwRiotWF6j1GxPZ0N4c+JsBQwF0e/cnbPPxeV
	roG1X7zYu40E84aXuASwm4EHTSq5c64=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Ebutx/u+";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0AD6960F40;
	Wed, 23 Dec 2026 04:45:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E41A61F000D9;
	Wed, 23 Dec 2026 04:45:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798001101;
	bh=GKIol8GlsoeccaC9Bty4dKn/pjDwiSVDgt0g+F42iHs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ebutx/u+knOrc2WD+9QmxxD6mK16T2HRne3ZsrivEJIDHOvV/QepIExKJc00qkUrC
	 Lxa6qofSjpRZF+yKhXU8p07daynKk4O6KdaxCWE+1bk78nvz+l33SJXB4DEm1jOQHR
	 aE9DNsil7K8O3vEYW1iE/4ZJ66SOzlcxuf4Ti6BI6LzYJ3oj/gCxYm5ljlxEyApZKc
	 yZYjU8UtQOvX/Ha0aGJcqSijbcjntb+kdSkU1Y8q3OxE8Tyr6gsRI9HaXNKUgWyJeK
	 4I+NULP7KXRP+0+yHPk+erIcycH/2pbRbiG8UPV+n4busRjBX88LKARK2A4h4Ux2YE
	 GQE6KW9FBPHWQ==
Message-ID: <sashiko-outbox-285525@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] mm: Clarify size/leaf level assumptions for
 flush_tlb_page
Reply-To: sashiko-reviews@lists.linux.dev
To: "Linu Cherian" <linu.cherian@arm.com>, "Catalin Marinas" <catalin.marinas@arm.com>, "Will
 Deacon" <will@kernel.org>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "Mark Rutland" <mark.rutland@arm.com>, "Ryan Roberts" <ryan.roberts@arm.com>, "David
 Hildenbrand" <david@kernel.org>, "Dev Jain" <dev.jain@arm.com>, "Aneesh
 Kumar K . V" <aneesh.kumar@kernel.org>, "Nick Piggin" <npiggin@gmail.com>, "Peter
 Zijlstra" <peterz@infradead.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, linux-mm@kvack.org
In-Reply-To: <20261222044404.275475-2-linu.cherian@arm.com>
References: <20261222044404.275475-1-linu.cherian@arm.com>
 <20261222044404.275475-2-linu.cherian@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 04:45:00 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: E9A701C0004
X-Stat-Signature: 96ipmdzhrdmrg4ei9codfm8ca7o9hbo5
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798001102-812527
X-HE-Meta: U2FsdGVkX1/bKEDiAl4O7+RGd9bG1wTLcmLaxzAUpA/sBnke7FSOCABUfdG/aALaXQsQXsQlt1UTT/NMBA6x5DQGlcivv1rqMwV2gsu7tl4WD7ZcJA+Xxcfm6Um0QOd5qpQySmAqi1iYMa/z/9LwUgnyBr/B7DJX29ZwRT4MLjia1qFp3C3o/WjLdjHJrVBjYIlj+E+KkesBwbb3KviolEly6CyWyQ0nFczHnsDF91MMFqPpnXnB4g9B/URz1GoPR3g1vpCzQmS+Di9oZEwjkrD9LuBN7a3NNYy6BuQb/SY+yKu4XtoH8wByJnx1j2CD+0MrfvIkI4dylO0fEhNtpn6lAupx6bpIUAPyS/SvnG4xMrk52GQarSFUBdo3I/26owQ51aCfDPTsX+zylH33chtPXg0T+zdheYGO0RMrARZBK0C5JX5Kcn0RQaBvrhzHhPukWnawXYmMnE/rk+vIYduUJqPGi7apfE0Y/oU2jUXLSSSghuOXcc/yVlb9zmitJ7j6F938JdlVC4gLw3RwZHsh/0nh+TipL06BUk1Wq58wDPdot/JrAoHvadd1FUnGBghCoaRevNbBWAhyZFGnnICq93AlMbigyUW9vCkMsH6oQ9GbYp9arNKPagG7rWBwubh87yoV2j2iyrxlackJoX3aaE7wabEpqQ1ml1teY22ItYl7a9QOg0R6zBHrtWBMZ4BAXpWYkD+WiWz8HQ5lzfcLhDJUuCwU9nl+1M4TJhdbF4SYcHYqqI5N4lspRrdOGP+SlLp4vXe76EJ0DtITgwn2cxVeWd+QYctwbOHWeXc3w84LTu2tUELzWeTHK/eB5I3JnVxvgAsM3yhFGLB2lCGK+aTIViVnEuZ8lAya03l02hDidAXADcp7doIZ89GPDEUEMAmpp65OhaW6LQ7iY2YZFAST8ijxaKIg3dQXUmyE2K6tDm11mk0fsoznCxrasXt6bXB32NVX02atz6r
 w2Xyuztk
 bWsIv4lVHHP3l+CJPwTpfavjKOjieROiEGZ7kiigSedAgncaX89IM7bCIB1XUVmeEBnhS3vjIS0b0J/Xgo253EA4Ij3WCVSUD3SzGkVVVon8+xHKkEPGEAfxNIVBew/miTjGUNHA+XFEsnCTAdqMz8v0Bjvfj4xao4RZCuxlSdBTCxS3VcdV634wdwJLhuRIHTsZ9MoKCn4M2tqGl0sIkKvSdzORoZQjbVLsS/8Xn8BTNsU3hkwdnUQ0N4vwCaxrtxaDymcILxIyyEHV9QtfF4/5GfFCBW5RPQUgnGa0tLbZaszVg11X4t7QGuS1+8TxQ35SDW6EMsw8vqiN9YK/F6sACP3XhMqXVvaFg+ixPUVDKZCAPbjktpEdTh86zG1z9WFcyPSE8dCtCtP2j1GHstwWV0YTG8lk4YQi5Hkud1DclEUDky59NAqGmRhlbCwDLOeEtn9cei/i+pc/c9mJkDxgJEqsxZ9UQW3HIJe7saJ7+ZGEBoBqtnMaKc4XkKDc13uPDYkGDa1iX2QpSgEzY5SU94dKSipPT3Mb+fCOx1qQ1YPJ2tMnWDRc0HoDgjHzHWVqyukAxxIUFyYlNE5+2eCCxEbTKpnU4oRGsYDFkotqhhrxekhO1C1rbfEt8AJt9UPLahUN0jZREk5P9efSrd3DcLPeihj1DWWOsUe+w+gHLftMXWa8krXJQKPaeodJ2MOLXmDvgn3+2g9VCemcivLIeRRaVx5PsLLOs5WZu6n8V7VO2b076WQMGhGUWNB0twOakiSrTf/4hOw2nXE31vtyVTtA/SAYC88rxHnBsRBWvqPN415Ku2xnqvqGc5PvTIwPVQ4sBlZ0jOsMBpkCtobp39UDbYHGMLw52
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] docs: cachetlb.rst flush_tlb_page() contract contradicts powerpc
  radix
- [Low] docs: cachetlb.rst leaves flush_tlb_page() walk-cache semantics
  unspecified
--

commit e0875337dcf758ea97a11e72d520a9ed2c3f5e53
Author: Linu Cherian <linu.cherian@arm.com>

mm: Clarify size/leaf level assumptions for flush_tlb_page

This commit updates the flush_tlb_page() documentation in
Documentation/core-api/cachetlb.rst to clarify that the cached
translation covering the page may be larger than PAGE_SIZE and that
implementations should not assume its size or page table leaf level.

> diff --git a/Documentation/core-api/cachetlb.rst b/Documentation/core-api=
/cachetlb.rst
> index 889fc84ccd1bd..835f596e1da05 100644
> --- a/Documentation/core-api/cachetlb.rst
> +++ b/Documentation/core-api/cachetlb.rst
> @@ -72,13 +72,16 @@ changes occur:
> =20
>  4) ``void flush_tlb_page(struct vm_area_struct *vma, unsigned long addr)=
``
> =20
> -	This time we need to remove the PAGE_SIZE sized translation
> -	from the TLB.  The 'vma' is the backing structure used by
> +	This time we need to remove the cached translation from the
> +	TLB covering [start, start + PAGE_SIZE - 1] where start is the
> +	page aligned 'addr'. The 'vma' is the backing structure used by
>  	Linux to keep track of mmap'd regions for a process, the
>  	address space is available via vma->vm_mm.  Also, one may
>  	test (vma->vm_flags & VM_EXEC) to see if this region is
>  	executable (and thus could be in the 'instruction TLB' in
> -	split-tlb type setups).
> +	split-tlb type setups). Implementations should not make assumptions
> +	about the size or page table leaf level of the cached translation
> +	that covers the requested range.

[Severity: Low]
Does this new requirement contradict the PowerPC Book3S 64 Radix
implementation?

In arch/powerpc/mm/book3s64/radix_tlb.c, radix__flush_tlb_page() and
radix__local_flush_tlb_page() only handle hugetlb VMAs and otherwise pass
mmu_virtual_psize.  Because tlbie/tlbiel and pseries_rpt_invalidate()
encode that base page size, cached 2MB or 1GB THP entries are not matched.

Existing PowerPC callers avoid stale THP entries today because the PMD and
PUD invalidation helpers flush immediately, but leaving radix_tlb.c
unmodified leaves a spec-vs-implementation mismatch if future core mm code
relies on this guarantee.

> =20
>  	After running, this interface must make sure that any previous
>  	page table modification for address space 'vma->vm_mm' for

[Severity: Low]
Should this also clarify whether flush_tlb_page() is permitted to skip
intermediate page-table walk caches?

Even with commit "arm64: Remove level 3 TTL hint from flush_tlb_page",
arm64's __flush_tlb_page() retains TLBF_NOWALKCACHE, and PowerPC radix
uses RIC_FLUSH_TLB rather than flushing walk caches.

Under CONFIG_PT_RECLAIM on arm64, MADV_DONTNEED in zap_pte_range() can
clear *pmd and defer the walk-cache flush to tlb_finish_mmu() while a
concurrent finish_fault() allocates a new PTE table and calls
flush_tlb_page().

That leaves stale L2 walk-cache entries pointing at the old zeroed PTE
table until tlb_finish_mmu() runs.  Spelling out whether leaf-only
invalidation is valid would remove the ambiguity for arch implementations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222044404.2754=
75-1-linu.cherian@arm.com?part=3D1

