Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B5C59606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 08:57:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ppcNPl4h
Received: by kanga.kvack.org (Postfix)
	id D157F6B05BE; Tue, 15 Dec 2026 03:57:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CEC0E6B05C3; Tue, 15 Dec 2026 03:57:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BB40C6B05C4; Tue, 15 Dec 2026 03:57:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 928A06B05BE
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:57:09 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 27681160E72
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:57:09 +0000 (UTC)
X-FDA: 85545612978.08.FA9C6CE
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf11.hostedemail.com (Postfix) with ESMTP id 5389B4000C
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:57:07 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=ppcNPl4h;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf11.hostedemail.com: domain of linu.cherian@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=linu.cherian@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797325027;
	b=Fb8ufom8x2137Z226Wzb/JxnicJpk0TgMBaBQFJD4g97fSm4fbBXOxRH9HBCmIw3RnHLWB
	HPEUb8TIoxHRMqE3ZVrRwvs4qisRmt/K9OHRqmg8Poa3lMSt3Z22pifG/ZYiWHwu8Fs6Xt
	eJqqiP1bvnLFwnH5xudNoxSGqzU0T28=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797325027;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CE1M+ez85m+Oa6g6MuzfNN8Fjq87gAqlNfJ9thaBn88=;
	b=wdHUJ7XPzYvCNq0T25hBJ0I7y1ELAgGzcgBkT883B2Wcvwkutj5tSI2eERuzqlnKavk9tZ
	0/E1z9oMj3gagAb8V9lx8PKhBbgkVJ2I/HFkcv5VtADNh1B2XADr6Nxy/7CY2bD/G6u0Yv
	mplaea1eoJCMi02Ndbn6R7PON4XEPAc=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=ppcNPl4h;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf11.hostedemail.com: domain of linu.cherian@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=linu.cherian@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 9F24B143D;
	Tue, 15 Dec 2026 00:57:03 -0800 (PST)
Received: from localhost (a079125.arm.com [10.164.21.43])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 922823F86F;
	Tue, 15 Dec 2026 00:57:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797325026; bh=WmNMX4fkoaplSwAgxdIU0bzSxz3ARqd1lMkJsmqRbgM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=ppcNPl4hpoGulBHQGbrTtBRQfeVxC59xu0SW26QzeEt/TVCTlDQBki3EHD0aXuuZ3
	 LM23/yaNZ1LEa9h5EwbHZc5nqiwP6o15LtsBdc9phlY5MJ1pG3WsU1wQFDZRxtaej7
	 iA9R62gt95GpGsnUwhrp1suRVuBu8R5iABv5VAMI=
Date: Tue, 15 Dec 2026 14:27:02 +0530
From: Linu Cherian <linu.cherian@arm.com>
To: Ryan Roberts <ryan.roberts@arm.com>
Cc: David Hildenbrand <david@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Kevin Brodsky <kevin.brodsky@arm.com>, Vlastimil Babka <vbabka@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>, Zi Yan <ziy@nvidia.com>, 
	Cenk =?utf-8?Q?Y=C4=B1lmaz?= <cenk@deepfinresearch.com>, linux-mm@kvack.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 1/2] mm/memory: Use a level-agnostic TLB flush for arm64
 CoW faults
Message-ID: <lx74omtfb6nrcggackwb5un5csaibyrineibiq7qxn6lunrvzz@2opjno7rjuhz>
References: <20261215065636.3559103-1-linu.cherian@arm.com>
 <20261215065636.3559103-2-linu.cherian@arm.com>
 <44a3bfde-8269-4479-9789-78a4754e180d@arm.com>
 <dqj6iw55dlcptldo32bno74ky6ynwurxegs2rztqeawrolzucq@ab2mo5illpwg>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <dqj6iw55dlcptldo32bno74ky6ynwurxegs2rztqeawrolzucq@ab2mo5illpwg>
X-Rspamd-Queue-Id: 5389B4000C
X-Stat-Signature: h67hgniodd9qo8kzyrm668cy8gk84sw7
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797325027-588192
X-HE-Meta: U2FsdGVkX1+3j5UMHZywIJfRe/8i7GlqpST4hULZBqzORM4TLzBjMcJFxFQ9ZLzOke/D8p1q3agIQf71zgCjoWe7S4WUoDxa4IPel03m10TPZFcV9B2Ez8DK0HC5gApUwOYihSOwlJQZ1v/eWBkmxLaVLoPMDhRPw0FkNQD/cLJ9c+fpwc7dd7vU7PSnXYhUq0/9AMI5/IO7dHNp+yuYHZ3WxYf+YAJVRCVLNa8z5Cz//dsFc/tOccnjymE9F0VTmuiPQ3b7GpLP+UqDMgz7DRClhjvMrI9ewavlm/sqHWzpkVRHEeihKlBBMcdXmgwtP7ktg3eNefAqFG1rnL9CDJ5rDLSF4C5dk8QVyf7gWSqEvOUBnGVXAxbXDsvAtXLtYp+t3tIJ8rPB9hKpxxRfD/g9JsRTw/PlHb4uHL6O04OAtA+YZfaOdT17BhdXiHRBtVj1ZRhM3Yv9ef7DaGVQjQWrXZAL+2CFjjN/yrQftuIBPYU6czNRsDl5HdtkMAdpJV+EJp9TzwGahAQiMSh6l5Vuo2kIF2lp5YIJdmebkTBBP5V9DTmIWUy/cw4ftMxKuD5QHMHHtYU3PJ1oCbSgIcuYemKfnayY+JgTXFQ+Vuf/k2fykOgVBh/WR/U3+KPmWoJWMN8QdI9AefUsDVR+0V32xQjFZzhWYOM4EPYiwKD6GfTLYLmsEDkWguuvAAuXVxwMjFF0Rw4eb3iXKUyZ94rMcWloWfAXGqyWRY0rWRiMRUwX+ClldSp9oC+z8vcI5xDOe+syLtI9SLmHR+vg2eHUi5bOPRmKA1QtHrQwdiBHtViSW8paoiO79/MlyJswvEluXSEUsi14K+nXf8D8kGvjtRjvMXPkClt8XOvWgNOp/hQlwIel/nBUBtO3yPq/NJ9a+ewLIAzSL4JQrVhByECB+hCIgPJvnvDeYtFtWQSZNlldg4tzSW+3fD1XpOE1a5t0oy3ifSeuABaJtTq
 M6rHsxOv
 Io1lSfcWTf32SaZ/S9XM2HMjTuDGt/L8LCaooAeXGsn9QXq5drrxvAmiweqOZDU65EYCWnoqmfZWKfRxRBELX2TuDhNnBL432m5362OZTOXlPO2+vhEzoydewIisT0IqysHjLPWRbEvfVY9LDzO0/aBCiorpqH76hHyl9bZSpJI1SoWdpg82/WMeX7eoiWchgyleTBZeetkx8Ktdv7CGzfFbjUHp9dhT/9A/oUSwKNJ8EXgfY/gL386hn1YdHJ5KhhY4Cbgsuzmd2J8g4mJ7pIUQjuyzhSR7tsJu6vkDHOlu1pAYPidq85FP7QYR0WiJL2NVBbtNuaMoJXBS2hjRO5NUaa8QWjznRliYPB6wvHyJhU6aMjl+O1zKTL61pVTcDi/fiJ0yLQFMERjVd2+7wdnzZELLmh9ysQbZFYiCWPy0on/9HcRM4f+P9ErSn8Y0r7/6W+ogXHqGxvdpm6/ORB7ZoFJpc9yCzPCXSK9QPxZkXYnKyek/EoZ2dkur6zuiBb08N/PKoAa3R4kUs4J+yak56rBS6XUgMQQZGEIdWLmBuvgmRS06jk66xib9RMenZHU+wUhPvgb/AvBytD3K2PsF/SA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 02:23:07PM +0530, Linu Cherian wrote:
> Hi,
> 
> On Tue, Dec 15, 2026 at 08:12:59AM +0000, Ryan Roberts wrote:
> > On 15/12/2026 06:56, Linu Cherian wrote:
> > > Commit a643a82e27ee ("mm: flush stale TLB entries before installing a CoW'ed folio")
> > > flushes pending TLB invalidations before installing a CoW folio, but
> > > uses flush_tlb_page. On arm64, that issues an invalidation with
> > > a level 3 TTL hint. This can go wrong if the old entry was at the L2
> > > level (block mapped).
> > > 
> > > Use flush_tlb_page_any_level for this fault path, which defaults to
> > > flush_tlb_page for other architectures and flush_tlb_range for arm64.
> > 
> > No; either flush_tlb_page() is correctly spec'ed for this job and arm64's
> > implementation is wrong, or it is incorrectly spec'ed for this job and we must
> > use flush_tlb_range() for all arches.
> > 
> > I was the one who added the optimisation to the arm64 implementation. From the
> > generic docs at Documentation/core-api/cachetlb.rst:
> > 
> >   4) ``void flush_tlb_page(struct vm_area_struct *vma, unsigned long addr)``
> > 
> >         This time we need to remove the PAGE_SIZE sized translation from the
> >         TLB...
> > 
> > So my interpretation is that we can only use flush_tlb_page() when we know the
> > TLB translation is PAGE_SIZE. In this case we have no idea what might have been
> > there previously because we dropped the PTL before flushing, so we have to use
> > flush_tlb_range().
> > 
> > I vote for changing this to flush_tlb_range(). Alternatively, if others think
> > I've misinterpreted the spec, then we should improve the spec and fix
> > flush_tlb_page() to conform.
> > 
> > Thanks,
> > Ryan
> 
> 
> Would like to add some additional context why its done this way.
> A possible regression on x86 was flagged during LLM review,
> ie. flush_tlb_range is costly compared to flush_tlb_page on x86 for
> single page invalidation and also that flush_tlb_page
> would correctly invalidate the page address even if its part of large page.
> Please correct me if iam wrong here.

But then if this race is considered to be race, probably that doesnt
matter as well.

> 
 > 
> > > 
> > > Fixes: a643a82e27ee ("mm: flush stale TLB entries before installing a CoW'ed folio")
> > > Cc: stable@vger.kernel.org
> > > Signed-off-by: Linu Cherian <linu.cherian@arm.com>
> > > ---
> > >  arch/arm64/include/asm/tlbflush.h | 3 +++
> > >  include/linux/pgtable.h           | 4 ++++
> > >  mm/memory.c                       | 2 +-
> > >  3 files changed, 8 insertions(+), 1 deletion(-)
> > > 
> > > diff --git a/arch/arm64/include/asm/tlbflush.h b/arch/arm64/include/asm/tlbflush.h
> > > index a05520d3a013..d318a1d4cf7b 100644
> > > --- a/arch/arm64/include/asm/tlbflush.h
> > > +++ b/arch/arm64/include/asm/tlbflush.h
> > > @@ -66,6 +66,9 @@
> > >  #define TLBI_TTL_TG_16K		2
> > >  #define TLBI_TTL_TG_64K		3
> > >  
> > > +#define flush_tlb_page_any_level(vma, addr)			\
> > > +	flush_tlb_range(vma, addr, addr + PAGE_SIZE)
> > > +
> > >  static inline unsigned long get_trans_granule(void)
> > >  {
> > >  	switch (PAGE_SIZE) {
> > > diff --git a/include/linux/pgtable.h b/include/linux/pgtable.h
> > > index b920984c4c4b..727967ce2613 100644
> > > --- a/include/linux/pgtable.h
> > > +++ b/include/linux/pgtable.h
> > > @@ -1503,6 +1503,10 @@ static inline void arch_swap_restore(swp_entry_t entry, struct folio *folio)
> > >  #define flush_tlb_fix_spurious_fault_pmd(vma, address, pmdp) do { } while (0)
> > >  #endif
> > >  
> > > +#ifndef flush_tlb_page_any_level
> > > +#define flush_tlb_page_any_level(vma, address)		flush_tlb_page(vma, address)
> > > +#endif
> > > +
> > >  /*
> > >   * When walking page tables, get the address of the next boundary,
> > >   * or the end address of the range if that comes earlier.  Although no
> > > diff --git a/mm/memory.c b/mm/memory.c
> > > index 7a0ed3a9ed2d..b0d84acd5e22 100644
> > > --- a/mm/memory.c
> > > +++ b/mm/memory.c
> > > @@ -5921,7 +5921,7 @@ void set_pte_range(struct vm_fault *vmf, struct folio *folio,
> > >  		 * the TLB yet. Flush before installing a new folio.
> > >  		 */
> > >  		if (mm_tlb_flush_pending(vma->vm_mm))
> > > -			flush_tlb_page(vma, addr);
> > > +			flush_tlb_page_any_level(vma, addr);
> > >  		folio_add_new_anon_rmap(folio, vma, addr, RMAP_EXCLUSIVE);
> > >  		folio_add_lru_vma(folio, vma);
> > >  	} else {
> > 

