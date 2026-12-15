Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ED68C606A322
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 10:07:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Skz8GMWh
Received: by kanga.kvack.org (Postfix)
	id DFE856B05B4; Tue, 15 Dec 2026 05:07:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DAF9A6B05B5; Tue, 15 Dec 2026 05:07:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C9DEF6B05B6; Tue, 15 Dec 2026 05:07:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 1CDC66B05B4
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 05:07:17 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 18212A0DDD
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 10:07:16 +0000 (UTC)
X-FDA: 85545789672.17.7E80368
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf09.hostedemail.com (Postfix) with ESMTP id 1B835140004
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 10:07:13 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=Skz8GMWh;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf09.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797329234;
	b=zxFN6TClF6pMZe2Lafcqj04hDn6YB9HyNkq7Y8NUaoG5gxlwTggXxtyTVRhSLBzyqjq4Cq
	rq4uJxjbSXH91OV5jXO7ibAtxLJ8HieM3q46r0IDbzldifPDQ7M2qYqW0sS96dzcUbIOTd
	9E+QHLCVDcmgdvV+gaR+falkXkSlsUw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797329234;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Aieax5A8A3jarI+T7FYdFJuW0LFOKq0Mi3tybWwsgIc=;
	b=0+C/uQZ83YobK+sxZBwy+vwhuEgehNmvOrnvkLmzfS+BqqotrZWoP/pE8VORc3Ck2YubdH
	x+U4TVzcQVMYkWUZezI+UX+aoMjL7EpvB96P5lAfvjIPqBZIaSb2bhKxgWfz1oiM7yr3G2
	iFBn0BzDjQyaylZptEwglCzqAx/MHNQ=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=Skz8GMWh;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf09.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 4F2001477;
	Tue, 15 Dec 2026 02:07:10 -0800 (PST)
Received: from [10.164.19.72] (unknown [10.164.19.72])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 24F4B3F86F;
	Tue, 15 Dec 2026 02:07:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797329233; bh=OTgKF4eI+DRERM6DmlmPAJnjxg3fp4IxP6n1BoorG4U=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Skz8GMWho/drA6oFQMwtv9OeCIYt3Nc791vC89wUC2o2pp26zqfYyJhbc1No80q6d
	 vv4L4XOxE3CPMaIw/OugpnBfEdRJWZEEmgzmpHXU8NubCR8uYmM5dpNt3Nb1NKcP0l
	 sRzPUOK8UV0/h8fKgXIAiLc9drhz/FstaYGU7YiY=
Message-ID: <eb7e1ff8-c9e1-44c7-87e3-976ecbe333f1@arm.com>
Date: Tue, 15 Dec 2026 15:37:05 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] mm/memory: Use a level-agnostic TLB flush for arm64
 CoW faults
To: Ryan Roberts <ryan.roberts@arm.com>, Linu Cherian <linu.cherian@arm.com>,
 David Hildenbrand <david@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>, Kevin Brodsky <kevin.brodsky@arm.com>,
 Vlastimil Babka <vbabka@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, Zi Yan <ziy@nvidia.com>,
 =?UTF-8?Q?Cenk_Y=C4=B1lmaz?= <cenk@deepfinresearch.com>, linux-mm@kvack.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261215065636.3559103-1-linu.cherian@arm.com>
 <20261215065636.3559103-2-linu.cherian@arm.com>
 <44a3bfde-8269-4479-9789-78a4754e180d@arm.com>
Content-Language: en-US
From: Dev Jain <dev.jain@arm.com>
In-Reply-To: <44a3bfde-8269-4479-9789-78a4754e180d@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 1B835140004
X-Stat-Signature: kgaqncm55i1x4xitbekshgf77hj8hbj4
X-Rspam-User:
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797329233-31823
X-HE-Meta: U2FsdGVkX18ScTipcgZnOZKIyBVEDvp0T5HRMn9sYTGxkGSoOU5rl/ZEJoousyyRtjW4C9NXsYHhRvmAy/ioXPkp/8Ho3zvA8/hkDr5+c7xX7zntPm/bwcpZwi1K832WzoeZbNTkOJUI3O82s9RUwsHSbVVblhS0tFySTUpbbh3zp6bFb87PqsWRtaFPvBzslOY8navoaT9N+GMg3cAYxDuRddktW8AEmPPzLJ7mRHjU+KS9ecRY7clObAQCVEIGQN4fu5xUaQoYg8sH1Rh8irT3X4su35f6TZWoYRtK9aMnw1LqlYk/Hkpodq8eX0HOEsMWki1VQMKZknE3Zqtg6SGTweVj2q4MbmD01oH8jg+jE6W5AdprfP2xgFrGuM0Yv6D6XNAcPEwkH/xYI3kyDPToGyRUPMvxQ/GkDmPMrnZGiJ09KepU5KAOkwaVthdxPU+l6LP7HH7zuOp1uzpTca88h2R0zdMO/ESLpuwqL2UUndrsMDgATJbL3XUoY+PC6BZ4rGro0ZaExUyCIJe0FqwMDkE4EI04xIFQ3AcGbgJQxA8BcZSt7d0pi5C0/Nrg6DEoWDN7ykWJ148edPgS3No/FE3Jg8oLk/WdTo2qwhLUJDvdKXCO1JgeR+Z78qs/d/mD6O5bYQ1ReQ/FPezNaOOMrDNZRT035TxSWa2ShmnjOqiEUOtiO0DwHvcxrZwb/SX22X5t+ObXuvmjIBLT0uj0rEVR7PrNTOf1wOWcRDFjRbSMy02KPdUOpYucl1ROQN1hcaLLr78fbdz1KHYpzCCUH6p5FEP6DCJ8GFEwaPDVSJBB8x/d/uaY6fGWu3fCKhxru9e41FG/UNwYV4SUwpnZbmI3uN3ixSxxgjNUwbT++TDaG3Zict2WrXn0Q6jNcuZcRb/2o8gz7PkCTZhIAD8tmre9sUuCw1nfOy6FRaluXCpE4mcbnwgLBjyFTkh6jXhzFqASLg/IqfQF/Kh
 ltQdrrfp
 7WWf6ub9YMZ94nxJbZqmuq+8UAcJrCsUbngZjy0TXGatYXtMOScJXf2ttNBKVgmG+8Axu0BLUC27t2mgHe/MEZA7Wo5G0zpqCBfq5k5UNU+GZQAIBZ0JmHBkx7t9YhmTB/6Yrk6MVk8MnNdI/8aMMHtMCKtGIcYNoDkGcCZfWbZ6SYlD1ztHYcYXYSgQWRua7BWqDNN7Zjie6k2vIGeeYJsGx49ESmllKtovPYtzAK0a9hP0UCHPRwMwyLy7PZLAowVuBS/FVY2Am1O8F7vZEzayUMJAVVgmQL7aKtsIUa2LjHF0QX2+SqiU+GivhvUzilXRba2jxXDwxqt+HJ4f2sC+D65HKlZ6v2VatmaLxA2VgO6UuhqcGbj7ZhCLE0I2lahcSO/lfH3pSsaDoKNLKLu2hKbKlJ7Wl0vkZA0OgyKRQq6EErtUTcHuCGqHIR9tPo8/0OWe6qp8y/A2s9RKSjCyxK5VdeLgewdPPUfICdG9ioJvid44K499xPCOVveeHETwHi0WWXpVIIfLHNfc0SDjNAGAP3RT3rzGH2nAIojIwNF8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 15/12/26 1:42 pm, Ryan Roberts wrote:
> On 15/12/2026 06:56, Linu Cherian wrote:
>> Commit a643a82e27ee ("mm: flush stale TLB entries before installing a CoW'ed folio")
>> flushes pending TLB invalidations before installing a CoW folio, but
>> uses flush_tlb_page. On arm64, that issues an invalidation with
>> a level 3 TTL hint. This can go wrong if the old entry was at the L2
>> level (block mapped).
>>
>> Use flush_tlb_page_any_level for this fault path, which defaults to
>> flush_tlb_page for other architectures and flush_tlb_range for arm64.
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

A PMD-sized pagecache folio can be mapped with a PMD-leaf when we read from a
private-file mapping. A concurrent zap can come, then we write on this mapping,
CoW will install a PTE mapped page.

So we should use flush_tlb_range().

With that I wonder, do we have the same problem in do_wp_page()?


> 
> Thanks,
> Ryan
> 
>>
>> Fixes: a643a82e27ee ("mm: flush stale TLB entries before installing a CoW'ed folio")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Linu Cherian <linu.cherian@arm.com>
>> ---
>>  arch/arm64/include/asm/tlbflush.h | 3 +++
>>  include/linux/pgtable.h           | 4 ++++
>>  mm/memory.c                       | 2 +-
>>  3 files changed, 8 insertions(+), 1 deletion(-)
>>
>> diff --git a/arch/arm64/include/asm/tlbflush.h b/arch/arm64/include/asm/tlbflush.h
>> index a05520d3a013..d318a1d4cf7b 100644
>> --- a/arch/arm64/include/asm/tlbflush.h
>> +++ b/arch/arm64/include/asm/tlbflush.h
>> @@ -66,6 +66,9 @@
>>  #define TLBI_TTL_TG_16K		2
>>  #define TLBI_TTL_TG_64K		3
>>  
>> +#define flush_tlb_page_any_level(vma, addr)			\
>> +	flush_tlb_range(vma, addr, addr + PAGE_SIZE)
>> +
>>  static inline unsigned long get_trans_granule(void)
>>  {
>>  	switch (PAGE_SIZE) {
>> diff --git a/include/linux/pgtable.h b/include/linux/pgtable.h
>> index b920984c4c4b..727967ce2613 100644
>> --- a/include/linux/pgtable.h
>> +++ b/include/linux/pgtable.h
>> @@ -1503,6 +1503,10 @@ static inline void arch_swap_restore(swp_entry_t entry, struct folio *folio)
>>  #define flush_tlb_fix_spurious_fault_pmd(vma, address, pmdp) do { } while (0)
>>  #endif
>>  
>> +#ifndef flush_tlb_page_any_level
>> +#define flush_tlb_page_any_level(vma, address)		flush_tlb_page(vma, address)
>> +#endif
>> +
>>  /*
>>   * When walking page tables, get the address of the next boundary,
>>   * or the end address of the range if that comes earlier.  Although no
>> diff --git a/mm/memory.c b/mm/memory.c
>> index 7a0ed3a9ed2d..b0d84acd5e22 100644
>> --- a/mm/memory.c
>> +++ b/mm/memory.c
>> @@ -5921,7 +5921,7 @@ void set_pte_range(struct vm_fault *vmf, struct folio *folio,
>>  		 * the TLB yet. Flush before installing a new folio.
>>  		 */
>>  		if (mm_tlb_flush_pending(vma->vm_mm))
>> -			flush_tlb_page(vma, addr);
>> +			flush_tlb_page_any_level(vma, addr);
>>  		folio_add_new_anon_rmap(folio, vma, addr, RMAP_EXCLUSIVE);
>>  		folio_add_lru_vma(folio, vma);
>>  	} else {
> 


