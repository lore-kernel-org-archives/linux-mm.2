Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 23B00606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 16:44:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L0lyuThL
Received: by kanga.kvack.org (Postfix)
	id 592866B05B9; Tue, 15 Dec 2026 11:43:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 543216B05BA; Tue, 15 Dec 2026 11:43:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 40AAF6B05BB; Tue, 15 Dec 2026 11:43:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A8CF36B05B9
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:43:51 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 265A916067B
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 16:43:51 +0000 (UTC)
X-FDA: 85546789062.23.36D4DEB
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf22.hostedemail.com (Postfix) with ESMTP id 7E233C000F
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 16:43:49 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=L0lyuThL;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797353029;
	b=W+88/QoW4NshJ8fNnwPHcenItH34sNP62+H0h5UbbCJSwVEQIujk9bFU1xATSME7Tlkjk3
	5XJWQWot3PHo+dG9pDt3i0LHEte9MAYJTUQBtPxZvn9PjkO6gdcuOZBeiwOPlajwbm7beI
	2HnqG6CWyJMn6lsnHhvirlXg2awVt0g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797353029;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=V32PRl3o18HMgAz2ru7MyYK3/oP3s82tfe3kVcrLsxs=;
	b=zjUPQ9scpL9OfMTjWPSJAUrGI7UoT3IImhSXhjhTjxh03psEqIemQN1E5tY22tCukhXwZU
	gVeKdUjxuYokKYU3C/cWZ7uhfoQDO7zako8gS67Dq4RAwGkw0ZlTqAJLbJ83CmLos/+kNI
	KXTVBuFbswEWndinprs8a3Z8SHhfkGw=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=L0lyuThL;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 16C45625AA;
	Tue, 15 Dec 2026 16:43:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 193511F00936;
	Tue, 15 Dec 2026 16:43:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797353028;
	bh=V32PRl3o18HMgAz2ru7MyYK3/oP3s82tfe3kVcrLsxs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=L0lyuThLE2tHFYmw0CwJTFPs73ybTYfrSo8Vsjuj81bXNpN9eO7Cr3Dw2dvWU1vGA
	 sIVmnOl1xc9+DQ+POKIQztdEsajCBQKvnPR710I0HQLwm6Vh5uZETSl1rxpojACoGm
	 tN5WFjcI2D7oiCxELkzJxr+VfzyME9TmUTRjyPjO7melAXg859vaXrmN693AAUoXQv
	 4aPoT+Cql0oNLh1UHKZ5bgCdImmPOftthzA+WAUtV1E0MuguqlKJpzz+3TkN5DO14Q
	 e/e99JFYKUvTde5KDk8JyQdqb34Ph4OnMwubPt87KJzwPIsesG97Yxvn1ojCKwWefa
	 Y4zNTpePSRwWA==
Message-ID: <sashiko-outbox-271098@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 06/14] mm/userfaultfd: synchronize pending TLB
 flushes at fill and move destinations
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
In-Reply-To: <20261214164156.176202-7-ryan.roberts@arm.com>
References: <20261214164156.176202-1-ryan.roberts@arm.com>
 <20261214164156.176202-7-ryan.roberts@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 16:43:47 +0000
X-Stat-Signature: zd8dcdaxgw3kctbg9f6aqn5baft6z49a
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 7E233C000F
X-HE-Tag: 1797353029-934050
X-HE-Meta: U2FsdGVkX1+O6VNTmWqljHu7d1vCizHyp1hU9sBpZf6Yqe6TJpYXYygOSTr1oqxZlyWOvvGoQaTSecfVI6L9/466zWwMBjSlJgsvaUjovQ/IqvBo/QR9pdJen79p5MJUlCptzCRKXH4FGlclHM1Q1xPB9YgGf59+JkZzJIwn0OVJWTVWzltUHrvRH3aGYGCzJ4ogNkhEaULgLI2NL6eeLZ8bAe8Ai+Vc7Kt9Xo3sijoEC8CxeBnmSKV8vZvsAke3zlDDRwKnMafaxP/07cq2C88bersT+3vMMhzwfB/Q3soj4kE+mmMuo1+2MYMM7QhbAydn40OV+z5bCd8yiWAnXTW618JQMeahsrxinERfMW4kkh7Qlp4GXLw/s5utiu3i1BeOPnzmAD1weVS4ckE3T4oBLf9C7hBsDIrBfHAJ92TOPp9OH08bvGqIhSkGSB8y70isHLQESzTZQnB9qD+s0Rs5pq2wsV7cvHOrQX6TLnPq2YUYGWTsxsyO37v5YCgzHPFhpwX5586emiGeX4ks9mmsJcAR3dLzKlGQvYsjtjvf4ME736qZxbiHBeIgqlzdhXbl7CtQ/hMkJetMadPmMhfxy6BIgqqcbirOdxTuGNGdYerdBapGTbrzb9cBiaRE6LHLNa0UpwNg5Q+5IzmIbPtCMXe2nrcLx2y/HIHhpa5lVklJKhC26TmXs9fS4HqvPcbPWsO1nvbfezkpHWwgC4xwqtDtyrsCsCbPPlehSbYEKNuZa2ueFFr2C0l1NLVWr3q6uiVUNT9xjDT27hAMfSz03Om+uhnu8xTjtKL5Fw+9N4YQP/1ZilSuoswItXjF0XKxtGiUMLvgG+ByX1a0/y1GVrcx9hBea0huWpkRwK9RXLxSIXqZD6lsKZAz6IayW+9PQY9CN+O6SpGa0f6iV0jhwHe88dnUA0eH3qhjJc7MPfvqfYInaga+cRPvcbgXiZpgzL3Nb8qVmtGbgnu
 7Z88flE5
 UylgLBkgnskfU1xkdzjgQgE2/a6u5bwfTFdcWITeGclgSFYUE6/fbZ9o3btvi/CiWaVy8vIFGzzWrOgTvTImsB64v/mBqzMych9wj0fBxFgmNt00R86DKN7EDeg49f1IxCkgKgi8dcQZiSPUHVRBD7rdrR81ejdoqqa8l97EVVuSEZIiSerzWJrSz/2XWWkDEMl/4gQYlAij1eg7r2Lhrmcxt7GVRne+zxiAdpMKwuGr4FwYFfXfZ4K5eoSoL4wRgrDaKfvnfIjQ01QT0GVd1c7G8NzQAnHp75XsSFVF3Wsnru3UX817pQiAHGf39opxswF0k7E+ebfY2XiaVrntSQvJ2o5+C1S4Q21MUcBm4MBSsVuhD1+HS56pVr6o/d1gV1BNkssbTRnHT6Xm+TlDyBHi0I+v727qdKDVdKKEGSXMPeG5ZHc3oMAydQ13/Xj4NWITSIFgAbxRK+luL3rwMNKlSSIesjJaFUaOZBSG6gG+fLATO8gHfbyR9lX1QwLNLqBfdpZ01P872/s42pq/K9Wx04UliuMh003Xlu1Sxn8j7WriUWGsyMAofhuAXbYvmeW/NeI7/HbdnkGhuKF4Wi3pSGhNXsAdhxayaw98JIKRlKeeROGmVIZUsdC1tADiaNlYhlhAoU3Lb2xZjNCMHor2AwxbS4p+qT4CbwO9xsaQoN8+Y7DTt4sU11Hgj2ReYAMm/uc0h5dm5qgJw3SfL2v0yQ9BLS+JxSMofiuqAV6upeDah9hH1LfkElzbD4xS3lhFW2xDxQnFt/GgtX9c/fISdahQ6L+sYwhHEva7IP87Nr4GYZ1PH/r04uw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm/userfaultfd: per-page BBM TLB flush inside
  move_present_ptes() loop
--

commit bed9fdcb21a8ed8da6d74948e5633aca0d496da2
Author: Ryan Roberts <ryan.roberts@arm.com>

mm/userfaultfd: synchronize pending TLB flushes at fill and move destinatio=
ns

This commit adds sync_tlb_flush_for_bbm_range() calls before installing
destination PTEs and PMDs in userfaultfd fill and move paths, and changes
flush_tlb_batched_pending() to return whether it already flushed the mm.

> diff --git a/mm/userfaultfd.c b/mm/userfaultfd.c
> index cad4af2e46eb7..c2015ddcbe000 100644
> --- a/mm/userfaultfd.c
> +++ b/mm/userfaultfd.c

[ ... ]

> @@ -1345,6 +1350,7 @@ static long move_present_ptes(struct mm_struct *mm,
>  			orig_dst_pte =3D pte_mkuffd(orig_dst_pte);
>  		}
> =20
> +		sync_tlb_flush_for_bbm_range(dst_vma, dst_addr, PAGE_SIZE);
>  		set_pte_at(mm, dst_addr, dst_pte, orig_dst_pte);
> =20
>  		src_addr +=3D PAGE_SIZE;

[Severity: Medium]
Can calling sync_tlb_flush_for_bbm_range() inside the move_present_ptes()
loop cause a per-page TLB shootdown storm on arm64?

When dst_vma has a pending TLB flush from a concurrent MADV_DONTNEED, each
iteration flushes a single page while holding both page table locks and
src_folio's lock inside lazy_mmu_mode_enable().

On arm64, single-page flush_tlb_range() calls bypass FEAT_TLBIRANGE and the
full-mm fallback, issuing a broadcast TLBI, secondary MMU notifier
invalidation, and dsb(ish) per page (up to PTRS_PER_PTE times per batch).
This defeats both the batched move and lazy MMU barrier batching.

Since dst_ptl is held across the whole loop and src_end - src_start already
bounds the destination extent within dst_pmd, could a single
sync_tlb_flush_for_bbm_range(dst_vma, dst_addr, src_end - src_start) be
hoisted before lazy_mmu_mode_enable()?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214164156.1762=
02-1-ryan.roberts@arm.com?part=3D6

