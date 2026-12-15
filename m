Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3CD65606A338
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 10:02:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Ye00yAu+
Received: by kanga.kvack.org (Postfix)
	id 198EF6B00EF; Tue, 15 Dec 2026 05:02:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 14B466B05B3; Tue, 15 Dec 2026 05:02:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 060B66B05B4; Tue, 15 Dec 2026 05:02:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D053F6B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 05:02:56 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 6E5FB8066D
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 10:02:56 +0000 (UTC)
X-FDA: 85545778752.02.56AA863
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf21.hostedemail.com (Postfix) with ESMTP id 4DFC71C001D
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 10:02:54 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=Ye00yAu+;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf21.hostedemail.com: domain of ryan.roberts@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=ryan.roberts@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797328974;
	b=Tzxui4INgzTyLcyHqBymfgeS0TJsnE2le1+q/vf7mbSojso5laTpCwERJjOLefwpCUnSGz
	SmnaQrLgn9I+Ej1CntFXtbKcCN4jAk8qXxqGXn9uguH16MuaHbnw7w0UYMzhr7iMtvhXja
	8CSYNZwcy7nAR6GUdZB9uFrHH4Werdo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797328974;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sWfBa+sL87oOcJgozKE9R/HZw2TKqWoTaRkwb6p6tOU=;
	b=K49e4xDriaVBNmplcr3HUkBgeSbxl7zy5GB1z6M2RhZFMOKDbpBsO0a6pD0yjvP/3ZjSei
	+bgr6C7h9Cv6xBWGVqcg21j7fdwz/axGCvIHDbs9VJSBvbfKlqsxz9JFLBoaQ0WWDcau05
	3SQjgJwGrUqstja+gTRrabZ1zSdBCOI=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=Ye00yAu+;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf21.hostedemail.com: domain of ryan.roberts@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=ryan.roberts@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 68B9B143D;
	Tue, 15 Dec 2026 02:02:50 -0800 (PST)
Received: from [10.0.138.98] (unknown [10.0.138.98])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id EBCC43F632;
	Tue, 15 Dec 2026 02:02:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797328973; bh=QrEX9rvhLAoSFNBfWbghyy0lCkSgg02p/no4Te2bIXk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Ye00yAu+Q6pJ7wzD5ztjK7+TyKzAwtOUKTZAoMChahBX4BzInyGR9e3Vw6PAFen8d
	 daeJ4soZQi9JXFdStl3UVLthMS/BtYD6e0jnsNUUH88RI5qTVq83YzFfTc1XjNS9IN
	 ontFlkG2XYR4GO0yduyVk1c04CgntInY0kub1nuE=
Message-ID: <f399836d-d4cd-43a9-8330-d34c9806af00@arm.com>
Date: Tue, 15 Dec 2026 10:02:48 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] mm/memory: Use a level-agnostic TLB flush for arm64
 CoW faults
To: Linu Cherian <linu.cherian@arm.com>
Cc: David Hildenbrand <david@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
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
 <dqj6iw55dlcptldo32bno74ky6ynwurxegs2rztqeawrolzucq@ab2mo5illpwg>
 <lx74omtfb6nrcggackwb5un5csaibyrineibiq7qxn6lunrvzz@2opjno7rjuhz>
From: Ryan Roberts <ryan.roberts@arm.com>
Content-Language: en-GB
In-Reply-To: <lx74omtfb6nrcggackwb5un5csaibyrineibiq7qxn6lunrvzz@2opjno7rjuhz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: h79nrz7hufns4cj86m5zd8e95yh8enyz
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 4DFC71C001D
X-HE-Tag: 1797328974-673519
X-HE-Meta: U2FsdGVkX1/vL30mjpkAQRlapDQbEqLNGWw+d43XE0c37BbhyVidaCpEIpaDI+XhQZ9TWk9pcYHIJm0YRyU0KFhpvYxW5tCiiKB/hPCAUPcYkKKhER3BBKEGUYSc+th92YGX6OlaZsaw0X9XeVYtbWThyPO/2yc6zr2Q70dGD7EiwaGLAot9VHBIWbvRkg0Llmi+YXFxepbA1DxXrtsVIHQiOpl9PC0/6d70KyGNUxxO7IiZIn6KmxkcFbqPiFMe4/KM2AfnLIpLFfIVBonRtLQKXD5fzshfSrK++Njhyu84f9LR3GFQXm2JuK/IVSdMvrFHPYgixWRGQ4VJJGjnCaDr/M49J7xc073EDPn8GTCAj2dEzAjW4MMiFjTSVet6G7NAn8c+w5QuR61j52TbrZM3Tugy+30ddimbzPVdExkSUcIWnQZi2wPysBdPlxVE6QBtkikim9LdFZJ4vEQlZaQZ6vfLgkErNe2jw85XL+QyiUUwxq0h9KFOqoNjCd1E7xIEAKLlCbSi2m8EsexgZEbIon5xliGU7XpngmYUoBbQlSdu9zyEePksG1wZpBh1nUVNKmzAFKBOkwHjOn31KwnWUApzZfse4kmRplJIS7jFOFHKm4GXIcfpzFviv5R5MBT01092zPAG6PEm6PD/rlPynD3opbEQ0HAqy89Gkdhjs9+bhXmVs8H/x/Xwx25+O3BDuEt1CeIyu/rwbMyojmhla/nQqR9qpR0I4IY1p8i8eIGpYTBgnWSZDpd0kE4cn8NGYJwqstxr0do1/arNs/P3u7w0VhyH6bQKLnq6t9RegNmdjujMip3W4/Nl7u8W5r88lHi6pjJ0Yesh53P2/uC6M5BlunKOjIHvRqatN3hdPY02ePuoC5o0HEtB5x3quzPpFuHNjZLryQbDlp8BpPLlgcetC1TaPh9VxlCj8R25nE4krlssl6cEKmr2hWQqQIsTcm5AASVZyUUjXQz
 7ctJWBS5
 iEIN2E6ugwJycIWWTqKs/emVXtvf1fyU+R2a5wVC395t5/pijvPnSusz1euEOSoFDkUQAUK0oa8a1mgQOfYzBWRSy/SoTupxS4bsfWeSfKLSS1ljYOSocDjKDqFoVgPoqJJXaK6cVAnBxS/fW05lOEHGg1onuWlh19cWNod9TQRz59nFPBYhepzP46duzpUL+VSwnZphoybzKwjViGRT0kE5VePBEE3Oq6+FNeIPttXwaNw+Q1Q2cGT1uB+uOJcqsW/H8ehwNXONBInsgL2lsQUnS4qBvtG5IqXHRke/ZG1ugY+DAjBCT4NIExJciG5lrGhS7/+PtG5pxbzvVIK2mZdm511w/046jJ60wMitwObx8GQRtMoVbJs0EfxVp3uBTC/B5Y+M5Z8DDG/Ib9SP/3WPiZ+C+fx6V1WHBxosqzRuKMF1E2zYhRQ2ZvRHoIhlsYtXFzBzH0/3MdEQp9YTLUW1c1LcyV2db9yxMqZLGoT6DU+kVhrwkGNnfVpQIBHogtnm+Q5Uc4gQvP/tvk8MRBrFLXksOpTnspNhxSifo0qeqj1Y=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 15/12/2026 08:57, Linu Cherian wrote:
> On Tue, Dec 15, 2026 at 02:23:07PM +0530, Linu Cherian wrote:
>> Hi,
>>
>> On Tue, Dec 15, 2026 at 08:12:59AM +0000, Ryan Roberts wrote:
>>> On 15/12/2026 06:56, Linu Cherian wrote:
>>>> Commit a643a82e27ee ("mm: flush stale TLB entries before installing a CoW'ed folio")
>>>> flushes pending TLB invalidations before installing a CoW folio, but
>>>> uses flush_tlb_page. On arm64, that issues an invalidation with
>>>> a level 3 TTL hint. This can go wrong if the old entry was at the L2
>>>> level (block mapped).
>>>>
>>>> Use flush_tlb_page_any_level for this fault path, which defaults to
>>>> flush_tlb_page for other architectures and flush_tlb_range for arm64.
>>>
>>> No; either flush_tlb_page() is correctly spec'ed for this job and arm64's
>>> implementation is wrong, or it is incorrectly spec'ed for this job and we must
>>> use flush_tlb_range() for all arches.
>>>
>>> I was the one who added the optimisation to the arm64 implementation. From the
>>> generic docs at Documentation/core-api/cachetlb.rst:
>>>
>>>   4) ``void flush_tlb_page(struct vm_area_struct *vma, unsigned long addr)``
>>>
>>>         This time we need to remove the PAGE_SIZE sized translation from the
>>>         TLB...
>>>
>>> So my interpretation is that we can only use flush_tlb_page() when we know the
>>> TLB translation is PAGE_SIZE. In this case we have no idea what might have been
>>> there previously because we dropped the PTL before flushing, so we have to use
>>> flush_tlb_range().
>>>
>>> I vote for changing this to flush_tlb_range(). Alternatively, if others think
>>> I've misinterpreted the spec, then we should improve the spec and fix
>>> flush_tlb_page() to conform.
>>>
>>> Thanks,
>>> Ryan
>>
>>
>> Would like to add some additional context why its done this way.
>> A possible regression on x86 was flagged during LLM review,
>> ie. flush_tlb_range is costly compared to flush_tlb_page on x86 for
>> single page invalidation and also that flush_tlb_page
>> would correctly invalidate the page address even if its part of large page.
>> Please correct me if iam wrong here.

I think x86 has freed_tables=false, which is equivalent to arm64's
TLBF_NOWALKCACHE? So we also have that optimization for flush_tlb_page(), which
we lose for flush_tlb_range().

> 
> But then if this race is considered to be race, probably that doesnt
> matter as well.

Yes this is a race that should be extremely rare in practice I think. Personally
I'd go with flush_tlb_range(). But if others disagree, then suggest clarifying
the flush_tlb_page() spec and removing the level 3 hint from the arm64 impl.

Thanks,
Ryan

> 
>>
>  > 
>>>>
>>>> Fixes: a643a82e27ee ("mm: flush stale TLB entries before installing a CoW'ed folio")
>>>> Cc: stable@vger.kernel.org
>>>> Signed-off-by: Linu Cherian <linu.cherian@arm.com>
>>>> ---
>>>>  arch/arm64/include/asm/tlbflush.h | 3 +++
>>>>  include/linux/pgtable.h           | 4 ++++
>>>>  mm/memory.c                       | 2 +-
>>>>  3 files changed, 8 insertions(+), 1 deletion(-)
>>>>
>>>> diff --git a/arch/arm64/include/asm/tlbflush.h b/arch/arm64/include/asm/tlbflush.h
>>>> index a05520d3a013..d318a1d4cf7b 100644
>>>> --- a/arch/arm64/include/asm/tlbflush.h
>>>> +++ b/arch/arm64/include/asm/tlbflush.h
>>>> @@ -66,6 +66,9 @@
>>>>  #define TLBI_TTL_TG_16K		2
>>>>  #define TLBI_TTL_TG_64K		3
>>>>  
>>>> +#define flush_tlb_page_any_level(vma, addr)			\
>>>> +	flush_tlb_range(vma, addr, addr + PAGE_SIZE)
>>>> +
>>>>  static inline unsigned long get_trans_granule(void)
>>>>  {
>>>>  	switch (PAGE_SIZE) {
>>>> diff --git a/include/linux/pgtable.h b/include/linux/pgtable.h
>>>> index b920984c4c4b..727967ce2613 100644
>>>> --- a/include/linux/pgtable.h
>>>> +++ b/include/linux/pgtable.h
>>>> @@ -1503,6 +1503,10 @@ static inline void arch_swap_restore(swp_entry_t entry, struct folio *folio)
>>>>  #define flush_tlb_fix_spurious_fault_pmd(vma, address, pmdp) do { } while (0)
>>>>  #endif
>>>>  
>>>> +#ifndef flush_tlb_page_any_level
>>>> +#define flush_tlb_page_any_level(vma, address)		flush_tlb_page(vma, address)
>>>> +#endif
>>>> +
>>>>  /*
>>>>   * When walking page tables, get the address of the next boundary,
>>>>   * or the end address of the range if that comes earlier.  Although no
>>>> diff --git a/mm/memory.c b/mm/memory.c
>>>> index 7a0ed3a9ed2d..b0d84acd5e22 100644
>>>> --- a/mm/memory.c
>>>> +++ b/mm/memory.c
>>>> @@ -5921,7 +5921,7 @@ void set_pte_range(struct vm_fault *vmf, struct folio *folio,
>>>>  		 * the TLB yet. Flush before installing a new folio.
>>>>  		 */
>>>>  		if (mm_tlb_flush_pending(vma->vm_mm))
>>>> -			flush_tlb_page(vma, addr);
>>>> +			flush_tlb_page_any_level(vma, addr);
>>>>  		folio_add_new_anon_rmap(folio, vma, addr, RMAP_EXCLUSIVE);
>>>>  		folio_add_lru_vma(folio, vma);
>>>>  	} else {
>>>


