Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B10C6606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 08:13:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=QP5IQfEY
Received: by kanga.kvack.org (Postfix)
	id C671C6B05B7; Tue, 15 Dec 2026 03:13:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C19196B05B8; Tue, 15 Dec 2026 03:13:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B5CFF6B05BB; Tue, 15 Dec 2026 03:13:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 94B546B05B7
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:13:09 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 2587E120E83
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:13:09 +0000 (UTC)
X-FDA: 85545502098.27.E0E9AC2
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf22.hostedemail.com (Postfix) with ESMTP id 0E7AFC0009
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:13:06 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=QP5IQfEY;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf22.hostedemail.com: domain of ryan.roberts@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=ryan.roberts@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797322387;
	b=3o3grDbbpoK93pX43rbZC177im5ylfMqQzCOlwmQJfVqOG0Pa4HqhgKUn2pyeWFG2aUw5h
	gyoy2gpd6yeaUbh4y6D0ExkytS4ZbXl9Iim6Ks6K9HYXbuiWH5cGvvchPNTCUjajWd+7Q2
	DeNCWB0jDKPHrLpUNbXlNOA5w/scHA0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797322387;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NBjW/LzRAgoGbDJNNhXdU2qazlJh/hpuvhEErF9rASU=;
	b=QWgaDG331BHi1MdNpr6i8WV1ftzKzT+3Kft/cgirpKLn6lF/CkaSo/rLbt8d9QdVlhnRiA
	k0IVwGwfPHgB5hmjJbH2bdfnRQBGavy0xf60Qitd2KO9F9PoX7dh6O2qdaSiEsHHPHoI5t
	bkz2FoHKtZB7xCR5cvuDXpeewKM9L1I=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=QP5IQfEY;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf22.hostedemail.com: domain of ryan.roberts@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=ryan.roberts@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 537D91692;
	Tue, 15 Dec 2026 00:13:03 -0800 (PST)
Received: from [10.57.91.191] (unknown [10.57.91.191])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 297733F86F;
	Tue, 15 Dec 2026 00:13:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797322386; bh=zCDvx4yLhBCAeBDUGi+yoHTPMcA2HAB8sUylfnTQrLU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=QP5IQfEYN5zsDGwuUJ1yUR2mtSW7fi2eQUkt/aDKgmF3NdN2ZHXWAp5DrcONI8m5R
	 +YdfGHsYHygUGj4LnSVSeluERofIGt2/stYJXhSVnYuz4wExVHCO8p0HcOKa6cPwPk
	 FyDKsfticUBCtY2Q2TUM5cr5d1FtCaxeM9UgA6r8=
Message-ID: <44a3bfde-8269-4479-9789-78a4754e180d@arm.com>
Date: Tue, 15 Dec 2026 08:12:59 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] mm/memory: Use a level-agnostic TLB flush for arm64
 CoW faults
To: Linu Cherian <linu.cherian@arm.com>, David Hildenbrand
 <david@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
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
From: Ryan Roberts <ryan.roberts@arm.com>
Content-Language: en-GB
In-Reply-To: <20261215065636.3559103-2-linu.cherian@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 0E7AFC0009
X-Stat-Signature: nozpuwkp1uhxfc8rejuxetrcytgup6ea
X-Rspam-User:
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797322386-56722
X-HE-Meta: U2FsdGVkX18rT3rf/Tm/dybH2tTte+ROOEGHkJx5dQqSDNgP99XCbcLnc0yJnUWq4Q6rVglWqKJOqITv4m3gGVYNzSh+5M1lLMCC3XMK9U40tHw6cjg7LpWvXtLJSo8fL5mvBNvlyUT4EAVUGxbCVAEmZ/XFEirdOZWs02xbPtCWLFFT6c2/YbNfmxoYILbFTmhb7pzqzgwVEe7TFzKh7Mfbtrc1zE3HcfO4/XR4ZrBRQmi1/m3LWgrqRplmlF5T701v1jr+vwjwIWl2BgLT/z7IlsmY0uQkwI+/CTZJqf+BbI7XlnqenKJxN+KgVqdijSgXdBlAGY0OmaZhIOqA3kJp4ZglnZTFIJqtJoXXHoVDgrQK2F1I8vmkdIu/5i6m+ewcsSPGVl4dj1zGcvKwutHHjX8JODmnuuOfYxZ3RBlVYIZeTjlfoQXephZOy8VDuxlCOV6c5xuAncgZjs2qHXWDqcWf49rBWdWhDMzTcbln6r4iCjDAKHc/uBV8IgShhTxzceVgvbZFHM2Ch/10C/a4toC07O8OMcQ4xcdLZqDvapVXdhcfr2G6DKw9YvU8EwxAL2n2Z6OUIjdvpnazXNSBqmZDTv6YSnYFxZ79p47wcltCsFHrhXKdpUcIEmABU1crm059mKUoM2H/odbUo+kIzP5HZTWOHCfVKtmR456MnksGANR8jSc5gqsYSjlnmkK+wGr8Gx7CF3SCD52RKen5SqnfWe/kA6k8kiRSYlMb7+rbG+hI8GUHYgR8aAfOPLmnKIAJgUB9vbQG1YnqXwl986u3HgcQnYxILJt7ydxpF6p+USYVqF1VNHj+mmaYh6s8PONo3FLTuGUBoG68HYE7DwJEnbRgAXTNDpG2IcQh4uwodIuPTySKlnBlfDQlHoalu1KSflewZEGZtImp4p1xSe2ke86Cd3oa3HDsr2nYE1M+/AgFvWVq9IKVlTVAXpf0/ARLF6yK45dLaqz
 W702uVDx
 hqrukORAp460GaJdiELf8qKxqDMWvGzXOd5WzKDN74MnjNAf756IfU7qJAfsMtFzva2iGVsFMFg/4V7PutFEHtDJZHlFDrESKNi4KnveXq98Gy91jSw5g9QIyTm+VCkdBsovSSBD2W5usMZXIiKzJ5VncdAeuqbtMqKVWWSQCdbP5uv6UPme86jRF6aySfQtCvMdwa274p8an7qBsmGcoH/JTVfsr9/tDtugyqNxixks3M5rt7cGH2DSDza5mej9qjges7uY2d97k/4QLvGOuTb5zXJRuNtQG0BaHh9z2OpWmQYbMLoBISt4PO8n4yAOiN88+EXDHWIShGwS3tQyRIP5lvsPwDBNmhInqIZruV5sVV6LLcfFb89L/zT3xOzQGhzdUks+SnLeKG7PU9awVmiNKJOx2531IOMC3qgGgz2stGQ5AKnfgpYO0U463U1BW96iq34UF/3ApRzmcikDatEmaO/4aLP0EKoP3pCli7X4HN6RoKkl9HYtMZjjPBL3ZKzcFNJS//NL/4tzATxKvsarynj0vMCMK+wOR7sNBkFCdPAQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 15/12/2026 06:56, Linu Cherian wrote:
> Commit a643a82e27ee ("mm: flush stale TLB entries before installing a CoW'ed folio")
> flushes pending TLB invalidations before installing a CoW folio, but
> uses flush_tlb_page. On arm64, that issues an invalidation with
> a level 3 TTL hint. This can go wrong if the old entry was at the L2
> level (block mapped).
> 
> Use flush_tlb_page_any_level for this fault path, which defaults to
> flush_tlb_page for other architectures and flush_tlb_range for arm64.

No; either flush_tlb_page() is correctly spec'ed for this job and arm64's
implementation is wrong, or it is incorrectly spec'ed for this job and we must
use flush_tlb_range() for all arches.

I was the one who added the optimisation to the arm64 implementation. From the
generic docs at Documentation/core-api/cachetlb.rst:

  4) ``void flush_tlb_page(struct vm_area_struct *vma, unsigned long addr)``

        This time we need to remove the PAGE_SIZE sized translation from the
        TLB...

So my interpretation is that we can only use flush_tlb_page() when we know the
TLB translation is PAGE_SIZE. In this case we have no idea what might have been
there previously because we dropped the PTL before flushing, so we have to use
flush_tlb_range().

I vote for changing this to flush_tlb_range(). Alternatively, if others think
I've misinterpreted the spec, then we should improve the spec and fix
flush_tlb_page() to conform.

Thanks,
Ryan

> 
> Fixes: a643a82e27ee ("mm: flush stale TLB entries before installing a CoW'ed folio")
> Cc: stable@vger.kernel.org
> Signed-off-by: Linu Cherian <linu.cherian@arm.com>
> ---
>  arch/arm64/include/asm/tlbflush.h | 3 +++
>  include/linux/pgtable.h           | 4 ++++
>  mm/memory.c                       | 2 +-
>  3 files changed, 8 insertions(+), 1 deletion(-)
> 
> diff --git a/arch/arm64/include/asm/tlbflush.h b/arch/arm64/include/asm/tlbflush.h
> index a05520d3a013..d318a1d4cf7b 100644
> --- a/arch/arm64/include/asm/tlbflush.h
> +++ b/arch/arm64/include/asm/tlbflush.h
> @@ -66,6 +66,9 @@
>  #define TLBI_TTL_TG_16K		2
>  #define TLBI_TTL_TG_64K		3
>  
> +#define flush_tlb_page_any_level(vma, addr)			\
> +	flush_tlb_range(vma, addr, addr + PAGE_SIZE)
> +
>  static inline unsigned long get_trans_granule(void)
>  {
>  	switch (PAGE_SIZE) {
> diff --git a/include/linux/pgtable.h b/include/linux/pgtable.h
> index b920984c4c4b..727967ce2613 100644
> --- a/include/linux/pgtable.h
> +++ b/include/linux/pgtable.h
> @@ -1503,6 +1503,10 @@ static inline void arch_swap_restore(swp_entry_t entry, struct folio *folio)
>  #define flush_tlb_fix_spurious_fault_pmd(vma, address, pmdp) do { } while (0)
>  #endif
>  
> +#ifndef flush_tlb_page_any_level
> +#define flush_tlb_page_any_level(vma, address)		flush_tlb_page(vma, address)
> +#endif
> +
>  /*
>   * When walking page tables, get the address of the next boundary,
>   * or the end address of the range if that comes earlier.  Although no
> diff --git a/mm/memory.c b/mm/memory.c
> index 7a0ed3a9ed2d..b0d84acd5e22 100644
> --- a/mm/memory.c
> +++ b/mm/memory.c
> @@ -5921,7 +5921,7 @@ void set_pte_range(struct vm_fault *vmf, struct folio *folio,
>  		 * the TLB yet. Flush before installing a new folio.
>  		 */
>  		if (mm_tlb_flush_pending(vma->vm_mm))
> -			flush_tlb_page(vma, addr);
> +			flush_tlb_page_any_level(vma, addr);
>  		folio_add_new_anon_rmap(folio, vma, addr, RMAP_EXCLUSIVE);
>  		folio_add_lru_vma(folio, vma);
>  	} else {


