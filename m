Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DB2DE606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 08:53:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=WPdJyWqv
Received: by kanga.kvack.org (Postfix)
	id F2E576B00EF; Tue, 15 Dec 2026 03:53:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EDF746B05B2; Tue, 15 Dec 2026 03:53:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DCDC46B05B5; Tue, 15 Dec 2026 03:53:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 673C86B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:53:09 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id E910E80662
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:53:08 +0000 (UTC)
X-FDA: 85545602856.06.276118A
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf24.hostedemail.com (Postfix) with ESMTP id 382F7180010
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:53:07 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=WPdJyWqv;
	spf=pass (imf24.hostedemail.com: domain of linu.cherian@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=linu.cherian@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797324787;
	b=Ttg9FKMIcmV0byL5sC1DO2LJB3e/2jHTXyBQ4+gQDTqmZ9zyWUJVyM9RQ6I+peRWrAS09M
	igKQmkxJbRYbbX1Jr3vThMG7uTjjwLHWkvf8dn6rFXeI0wysNvdFR0wjfGNGazAukAQI9r
	qD0Rh22isS2XlFDglbMMOfqgFylVfwc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797324787;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+yyKTcK09oQqLZLWeJQXh95XceR14iO+2RVpBDvCL7g=;
	b=JNXYbxFPgcfS7xeth5As+MrccluYtc5EIz5Cg7fyH4XRPUuFCLYGlmejJP4+4nTKTkqpsX
	JpD4ZHTfZCWJbHlY9Rpu1V1WBAyltdSUY4KUYq72g4616RbWTh8+bfKqdU8kf+lQDcJAkO
	IGvJzpnjuFRCMIn20jsDjZqfSvdi3j4=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=WPdJyWqv;
	spf=pass (imf24.hostedemail.com: domain of linu.cherian@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=linu.cherian@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 81C43143D;
	Tue, 15 Dec 2026 00:53:03 -0800 (PST)
Received: from localhost (a079125.arm.com [10.164.21.43])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 70EEF3F86F;
	Tue, 15 Dec 2026 00:53:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797324786; bh=apWNmnBzQUrRab9Yyt0y6gJ3RefHfauIUrjytf0C5e4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=WPdJyWqvV0fG2+JROzZmrQQjAUfv0JFLhrkQbx6/GFilWEuDLj8Gvt/XB3jMd330d
	 VWkszDxwwS4D68EyCZgpPsajtAqAzJu6AYdGWZ6JFYOZ7lyoxjj/s4w4Jc98yn0Oug
	 a1GINILdTmTUwfpAevWapDxJfvjLc90biH1b0jVE=
Date: Tue, 15 Dec 2026 14:23:02 +0530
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
Message-ID: <dqj6iw55dlcptldo32bno74ky6ynwurxegs2rztqeawrolzucq@ab2mo5illpwg>
References: <20261215065636.3559103-1-linu.cherian@arm.com>
 <20261215065636.3559103-2-linu.cherian@arm.com>
 <44a3bfde-8269-4479-9789-78a4754e180d@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <44a3bfde-8269-4479-9789-78a4754e180d@arm.com>
X-Rspam-User:
X-Rspamd-Queue-Id: 382F7180010
X-Rspamd-Server: rspam03
X-Stat-Signature: owe3ss4x3qhwnjucnp4c8nz3w97d757z
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797324787-449033
X-HE-Meta: U2FsdGVkX1/qngBKZjitqCcrxprj1BcWFj//Kf2e1dtwBdqcqdY76Gq1wTxiQbzM+NhFLcvW0ZruCMSnniBULUQ35mIa3ax9ePUiimK2Z7edzcrYUGoigJoNz2q35EgSkgn7SCgwrbxPY+0ZfYSAIv9j9qozaqn78NM0PfP7tcck0NF71l+gRHGEIkMlJzsGOW0hqvrhiGCUBZuQuoA2yClUcKyDBN0gzPPTqMpkXF6So+ufB9pz03BObS+7yygDesFamFZoz4t6F1HqchxxrvFpvKhXMbPMQiN11hbeClVkg/B/+zHxepqOeM5ox7uO4+sAhriFNVguVoZiCqpBO3/W1gVHrNd7gwOzFWMaX89c6wdycpqr/+J+Nqad4oV+gfAEQ19ndvkjlVBFfhaVfjlEHv5CUuD+x09KmMBrOIku2f3GEvZ3h0GGQWIEKBI7REc25naywcN2zkUMvuodt/KJqfx0e9EB3QZy6ndVs23DZPMLNKrW6IzKg1KTcLp40eBWBSGLYcH+UXHZJ5o5NSnVfiFFA66TCf3mj/TS8ud/7J46fA5KbttuTGPuArb11M8fx1IgVcGfiLYNNPqPWy9CcYI5ahSQQvB3sslGrc3jAE7tK/U3jUmXL2ey+QDGsiFXngON0Xf5eBWqAEZRDXqRKvGPeiOAgNurRmjq7AbXWs6xWTtIbslgjG4NZp2DnIHlbSMRulfnR3ta/mYPlmpU/srk7ZMTsvvvvrZqAFSFQe8vCioyXxgJ3MDPiVTk7e5TwrEofs/mSDf1/A/ZYd1tS8xNdEShB720DwJG7vyfnKkF0anGAIvRzDn/ONFalNlTwl97Y2nv8zskicE+XR4jstCqCuOfKODNtsm6Hcq3kYk1Tzt7rIrP/CCQvVIq9sMxIjkqDt1AB+cLwtvpahCzkZ3oklM9YPbjrFTMAKBxeGsZBzN+4RiK15dZLmOZowpPRWILncLcTXuchJ7
 KWXFTHWN
 6gcMKVQ2+6jYn1m5huOtbk861z8vqaFt5/YmUNpCQ42P+x6sHoDZvheBfxZw0UutfMehJMfoag2xNKtlExNjAtQaxnjWOEMdPWfQOz/dzJUNaLmVZwZjHB4+abnwxiTE0ZHYBlKHiiYF4qPJFcp3R5oGjwAkAm5hc5mhEmvkYXmooN8caWXbAHtzxseIrfTwuoh4tKc2MM3dVUIAw+TygHOI+i03RQPahJjJ5//20qV6xaY7FNuD+v6OgqUlf0AYFtUrDNePQmNSfsobEgKiUzGI9SsYisRd8IWthRA8Y8ufLANirowtrlEs1c0Pckuwajept5dvufY4M4L6rga8FkOyMLpMHL1cypNzS36XJqEcLygyRBzrxIm+7RFI/8UaguIcD6UzXot2PmpItf9DaOoIQ71GRCyZ9Rx/iOkMWi/sxOoNdNUMEbq1a+cwy0Y1+4miu3hIpRO5LQaJ+UJT6XqkGxYr54IHCoYc77MtigLBezWgE7uZV3RmaMNzDxYUPE52bGFVZRJtXWAhxF+J2OY4uzWkhiOIUJSPEKETyUPnbRf4BpDxhai1oaNBZK7XYD3kS/pSaPXeg6vNibX5Lzq8JnQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Tue, Dec 15, 2026 at 08:12:59AM +0000, Ryan Roberts wrote:
> On 15/12/2026 06:56, Linu Cherian wrote:
> > Commit a643a82e27ee ("mm: flush stale TLB entries before installing a CoW'ed folio")
> > flushes pending TLB invalidations before installing a CoW folio, but
> > uses flush_tlb_page. On arm64, that issues an invalidation with
> > a level 3 TTL hint. This can go wrong if the old entry was at the L2
> > level (block mapped).
> > 
> > Use flush_tlb_page_any_level for this fault path, which defaults to
> > flush_tlb_page for other architectures and flush_tlb_range for arm64.
> 
> No; either flush_tlb_page() is correctly spec'ed for this job and arm64's
> implementation is wrong, or it is incorrectly spec'ed for this job and we must
> use flush_tlb_range() for all arches.
> 
> I was the one who added the optimisation to the arm64 implementation. From the
> generic docs at Documentation/core-api/cachetlb.rst:
> 
>   4) ``void flush_tlb_page(struct vm_area_struct *vma, unsigned long addr)``
> 
>         This time we need to remove the PAGE_SIZE sized translation from the
>         TLB...
> 
> So my interpretation is that we can only use flush_tlb_page() when we know the
> TLB translation is PAGE_SIZE. In this case we have no idea what might have been
> there previously because we dropped the PTL before flushing, so we have to use
> flush_tlb_range().
> 
> I vote for changing this to flush_tlb_range(). Alternatively, if others think
> I've misinterpreted the spec, then we should improve the spec and fix
> flush_tlb_page() to conform.
> 
> Thanks,
> Ryan


Would like to add some additional context why its done this way.
A possible regression on x86 was flagged during LLM review,
ie. flush_tlb_range is costly compared to flush_tlb_page on x86 for
single page invalidation and also that flush_tlb_page
would correctly invalidate the page address even if its part of large page.
Please correct me if iam wrong here.

Thanks,
Linu Cherian.

> 
> > 
> > Fixes: a643a82e27ee ("mm: flush stale TLB entries before installing a CoW'ed folio")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Linu Cherian <linu.cherian@arm.com>
> > ---
> >  arch/arm64/include/asm/tlbflush.h | 3 +++
> >  include/linux/pgtable.h           | 4 ++++
> >  mm/memory.c                       | 2 +-
> >  3 files changed, 8 insertions(+), 1 deletion(-)
> > 
> > diff --git a/arch/arm64/include/asm/tlbflush.h b/arch/arm64/include/asm/tlbflush.h
> > index a05520d3a013..d318a1d4cf7b 100644
> > --- a/arch/arm64/include/asm/tlbflush.h
> > +++ b/arch/arm64/include/asm/tlbflush.h
> > @@ -66,6 +66,9 @@
> >  #define TLBI_TTL_TG_16K		2
> >  #define TLBI_TTL_TG_64K		3
> >  
> > +#define flush_tlb_page_any_level(vma, addr)			\
> > +	flush_tlb_range(vma, addr, addr + PAGE_SIZE)
> > +
> >  static inline unsigned long get_trans_granule(void)
> >  {
> >  	switch (PAGE_SIZE) {
> > diff --git a/include/linux/pgtable.h b/include/linux/pgtable.h
> > index b920984c4c4b..727967ce2613 100644
> > --- a/include/linux/pgtable.h
> > +++ b/include/linux/pgtable.h
> > @@ -1503,6 +1503,10 @@ static inline void arch_swap_restore(swp_entry_t entry, struct folio *folio)
> >  #define flush_tlb_fix_spurious_fault_pmd(vma, address, pmdp) do { } while (0)
> >  #endif
> >  
> > +#ifndef flush_tlb_page_any_level
> > +#define flush_tlb_page_any_level(vma, address)		flush_tlb_page(vma, address)
> > +#endif
> > +
> >  /*
> >   * When walking page tables, get the address of the next boundary,
> >   * or the end address of the range if that comes earlier.  Although no
> > diff --git a/mm/memory.c b/mm/memory.c
> > index 7a0ed3a9ed2d..b0d84acd5e22 100644
> > --- a/mm/memory.c
> > +++ b/mm/memory.c
> > @@ -5921,7 +5921,7 @@ void set_pte_range(struct vm_fault *vmf, struct folio *folio,
> >  		 * the TLB yet. Flush before installing a new folio.
> >  		 */
> >  		if (mm_tlb_flush_pending(vma->vm_mm))
> > -			flush_tlb_page(vma, addr);
> > +			flush_tlb_page_any_level(vma, addr);
> >  		folio_add_new_anon_rmap(folio, vma, addr, RMAP_EXCLUSIVE);
> >  		folio_add_lru_vma(folio, vma);
> >  	} else {
> 

