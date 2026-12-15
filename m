Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B358C606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 16:43:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m4RLpBSz
Received: by kanga.kvack.org (Postfix)
	id C22106B05B5; Tue, 15 Dec 2026 11:43:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BD6196B05B6; Tue, 15 Dec 2026 11:43:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B10016B05B7; Tue, 15 Dec 2026 11:43:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7D71C6B05B5
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:43:48 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id CD55E14065B
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 16:43:47 +0000 (UTC)
X-FDA: 85546788894.06.EF84F1C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id 1799BC0017
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 16:43:45 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=m4RLpBSz;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797353026;
	b=zp47gsyADoVlqrLEybv06ck592mEozMBpQSyfxi2ENQ9Y+OcBlLEUlmwS/V9oRcarSC65O
	jmnKqblkVVWHJkYvbt5ftmjS/Zg+8jQoQSp9ZJnEW10a7IBlsJ9y64IO7NkAL8MjCwq+j1
	hc3ULr13iOMuGBzYMwDnM2e/AlBfQ50=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797353026;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PG5G9UwF3jVVeG0KHm1iZzJFXTYTySVIhDWXUUAXEUk=;
	b=J2VJv+yy3nGeD8HpSOibJqlYMPtn/Jw2GW+7G9WJEwE5tUbciE9rsfxvXQY5G5tPacqUIN
	HvxQvv6qs8NOPDwHZZpatYCilsNUBTEklV+HlZLUOyPvskYYl/lCRsxXFRMSX5L+pAxOPr
	n/TQrXMntMXJ+yvqC9L8cTrGxhVmj3s=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=m4RLpBSz;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3AD8144335;
	Tue, 15 Dec 2026 16:43:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C9371F00936;
	Tue, 15 Dec 2026 16:43:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797353025;
	bh=PG5G9UwF3jVVeG0KHm1iZzJFXTYTySVIhDWXUUAXEUk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=m4RLpBSzUBcdqItNuVVa5rNbhjpGCYJcz0A2kf8tDeXwrPmO7kyIFZ2+YpJRODhmP
	 npVmAZT5Uat8NxHUy08n5cuNNyk2k5ROikmLbWnyNPlJKcj+SZJuy6hDa5wk01Ypby
	 /N0WRxpd3J8xEwcoh/fLTULa+wYRzBmL2hp81crIQ3t6l2qyrcvpE8wyBnXuwls0Tw
	 GPrBM5b1OLwHzGkyqv0Cs3JMSyX0M4ZwnmIb/IruTLx7omOqgMgsHyjk+HNVf5V6sw
	 7nQ1M3VwioEjCtChPFSBfuj8wy+6zzYd9DVchT38BK/EK1RrFdYmr1chGCmhRNqVN7
	 zKYTJevX1U89A==
Message-ID: <sashiko-outbox-271095@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 03/14] mm: synchronize pending TLB flushes before
 installing page tables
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
In-Reply-To: <20261214164156.176202-4-ryan.roberts@arm.com>
References: <20261214164156.176202-1-ryan.roberts@arm.com>
 <20261214164156.176202-4-ryan.roberts@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 16:43:44 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: 1799BC0017
X-Rspamd-Server: rspam03
X-Stat-Signature: 6ngah7yt1s97exm6tna8h465k1zwa63b
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797353025-386425
X-HE-Meta: U2FsdGVkX19/yhKhaPUH8RRBs4XbRS0Pz4bgdmv36CAcAeO1z4+xQljJOYjrT+LYiRFus+pID7rdpBAtJbw5l03MKnxRJq1CNhEdoldYf1mE/y+5j4/ZHDD9pbHdLm5O4PKP7mJjwBV/KzCvawnOItCAg5oy66qMXYMXxMjNj5gks5CvKixUDLwwnu4UOv2iWMQZRV1Kpy538P5KcYXqqJNK8cxqE6BZVTVuokLWqQ75pEaYQljVaAnE1zDjGC0924eVT9H9LXex1VZt5va35rnPsqdbmng7U83UZIhDZHTrUrDK1j1OgD3V7Iz1Zo29MMtF/juuUeFUCgUm1qdp/+UWfojXTvHzTizmGjvGRQzvUUvMISeGMO4NmEqiMjcFPNtuo37UaTGpBdEaoGKtTTKfhsS9FRVuUvS97EleBo6bVaZ2XZ3kb5OFXbokazyvTf9Kpjqp23PxfemQRG4rUllrWE1rEG34Xya3sRtRdVZeqGFP4Eeee26qnQ1DgCSlOpEyq4JNYQEhZ//CLR65cNVMZEf5V9Pm9mruHVeeT3CbUp+s9ml532esTBULlFfx6BLXE34+7BVJDUmj3OnkKsfAe5mr+JTUaOSbJ3nYnDzgrjdaIv9xVs5rkWWAZhOYkGOFeysmE5Y656/jmHLFMb3kLL3nyOulffezU/ifjSAu9WaLPMqtgcdIgACqwi1wZnuVLgA8yR7MFYQXfFcqPFHlYaXf0fvJOPvDyaHFmVWOPx+ZO0y9ef3KYltXbKLLqawvSgL+eppNAceMWMArCt0P+rov4cFLpjprhKIpfIlkZvhtF5K5NTCQNWsUxH4rNU8kmMb6sn+XMh7r+yV6QAO6UXQZRplANyDGGBM7FQYeLBsQTLkCGobex4dri7oWkfcL1mR68gkGgDVebdkMniLiIMGUIVrb/bJ0OACBi8LQU2djBc3eorOqUzqxYDJoMKchCNyxvdQARxUuRtl
 ul5pb/td
 QMPjjwTimpQV4idmRbv+WCoEBX1FI2TfaH3i+zIbFzgNYVwVml+OvTPN7wlxmq7+CPm1CAnTItvvzOQ7LscQzUM7F9DEUApNBv0r9o4bRgmqN9X7uMLw4r7cAtTpmCRgteuSIjzq5svuVEcBvWUMtFiCDI/DiX/YfHbazHKa9eYnER7Yt2tr55a2rxyWIFHjV9BS4DqBgfuLuR502S+052dWih4YV+OKGx89YFsFg9yrh5PtFAQjNiJluwHCRtd9Bz2/JS+ESVAF8q+QKy9PYPSD/IcHxpDgvLd7DT88LcYUKJ3zCNf2RXSkONFbo4XyLPQyAUk7znHz2Cf9r52KJRQqkzYBIm0yOhSOB0skXG45nq0lKVNZMAyH8zKLSkT4X3+A0KVZ9B+1/RiWQjnNT+m2Mt3OPE/3XJrg8JuW9AXS98zYEDDM95JICejKFtpNovHgPeT8ckLj8asZ4b6Df0igixRyDuXSxPjoJ6vUYLqzItatmkVGsezfDGyfaNLgUmpiahBsY3NS82DWX0fRrmryZBux1G9DhYapTAcliD3IpJ6WXdARNPO+v6p6LlbKObzfwXXpmHFegSkd8tR2mJKuJkADVjkUamwvrSGUdfH6NYTcBuQtsJ3qAN4qYmKvB51gacpsyKE/iG6bGj8dOqBSYrnPV6Vs49C8AE90+h6AZmOHzGTIc/dw3n1FAnxaHYlLY9PAxfBEgQw8xgxAJkp/eJrLMrki3A+2GL3Vfz9Un6Ah6SXfGGHljS5wb+3a848s/m6zwdyUeCPhyuw04ExLaWmYD4brEdtA+wDIq41YID/ERWa+3J2LOrg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: repeated whole-mm TLB flushes under PTL in
  sync_tlb_flush_for_bbm()
--

commit 6bb05e2a48635ce4d7721883a099aafff5920b2c
Author: Ryan Roberts <ryan.roberts@arm.com>

mm: synchronize pending TLB flushes before installing page tables

This commit introduces CONFIG_ARCH_NEEDS_TLB_FLUSH_FOR_BBM and
sync_tlb_flush_for_bbm() to flush the mm when mm_tlb_flush_pending() is
non-zero, and calls it from pmd_install() and __pmd_alloc() before populati=
ng
a page table entry.

> diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
> index 034575d7c5ead..7009d24f7e1b4 100644
> --- a/include/linux/mm_inline.h
> +++ b/include/linux/mm_inline.h

[ ... ]

> @@ -821,6 +825,26 @@ static inline bool mm_tlb_flush_nested(const struct =
mm_struct *mm)
>  	return atomic_read(&mm->tlb_flush_pending) > 1;
>  }
> =20
> +/**
> + * sync_tlb_flush_for_bbm() - Synchronize an address space for break-bef=
ore-make
> + * @mm: Address space.
> + *
> + * A non-present page-table entry can still have a cached translation if=
 the
> + * thread that cleared it dropped the page-table lock before flushing. On
> + * architectures requiring break-before-make, flush the whole mm before =
setting
> + * replacement ptes if the mm has a pending invalidation.
> + *
> + * Context: The caller must hold the page-table lock protecting the entr=
ies
> + * until the replacement is installed.
> + */
> +static inline void sync_tlb_flush_for_bbm(struct mm_struct *mm)
> +{
> +#ifdef CONFIG_ARCH_NEEDS_TLB_FLUSH_FOR_BBM
> +	if (unlikely(mm_tlb_flush_pending(mm)))
> +		flush_tlb_mm(mm);
> +#endif
> +}

[Severity: Medium]
Can calling flush_tlb_mm() here cause repeated whole-mm TLB shootdowns while
holding a page-table lock?

mm->tlb_flush_pending stays non-zero for the entire tlb_gather_mmu() to
tlb_finish_mmu() window during concurrent operations such as MADV_DONTNEED =
or
MADV_FREE, which run under a per-VMA read lock.

Even when those operations only clear leaf PTEs, every concurrent 2MB fault
reaching pmd_install() in unrelated VMAs sees mm_tlb_flush_pending() still =
set
and repeats flush_tlb_mm() under pmd_lock().  __pmd_alloc() similarly calls=
 it
under pud_lock() (mm->page_table_lock) despite already having the address.

On arm64, flush_tlb_mm() broadcasts tlbi aside1is, syncs, and invalidates
secondary TLBs for the whole mm.  With an ARM SMMUv3 SVA device attached,
that busy-polls arm_smmu_cmdq_poll_until_sync() with IRQs disabled while
holding the page-table spinlock.

Tracking pending PMD/PUD clears separately from leaf PTE flushes, or scoping
the flush to the target range or VMA, would avoid false triggers from
unrelated leaf invalidations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214164156.1762=
02-1-ryan.roberts@arm.com?part=3D3

