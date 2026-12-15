Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BB45B606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 08:31:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=SrUsvV7w
Received: by kanga.kvack.org (Postfix)
	id C8F736B05B3; Tue, 15 Dec 2026 03:31:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C65C26B05B4; Tue, 15 Dec 2026 03:31:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B7A676B05B5; Tue, 15 Dec 2026 03:31:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 466B06B05B3
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:31:25 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id CB366A8084
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:31:24 +0000 (UTC)
X-FDA: 85545548088.06.AE85009
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf10.hostedemail.com (Postfix) with ESMTP id E18DEC000C
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:31:22 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=SrUsvV7w;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf10.hostedemail.com: domain of ryan.roberts@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=ryan.roberts@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797323483;
	b=BVnZ5YfgCUH2JIhdS55eUfd3k2cI/05Q4rV7v6lwNmVASDfPAtNpZJ4kqwMcwK9jTgjHVc
	LTMvYfO78o5i+R/SKKLR1BWETZ6OyJB4K0nXF57ccU9plRn+kHTnLrrrmPlSXZ5+QvMelX
	7g4h5s83wXZNpVj+9WI+v0gzybFvbqU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797323483;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vifPSlP/pXTr4ibsmtgQl2GlXeMPjVBSZSotJJr/1Qg=;
	b=T11cFOFALAvi6XPZraYOmW9VlJOKuQSPi5JKxjnnnXNVBIfZfv83fnKPKIxztJwg2+5+B6
	QBLJS+KcB/E0yWZp+xXKThh47wgQrTSLKtj6p3gSSpEt4NxsEHgSQXrAztFuj/Vn0Yk35I
	stFKa1DckO3Q4v34tSz+1RGj8uV1oaY=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=SrUsvV7w;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf10.hostedemail.com: domain of ryan.roberts@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=ryan.roberts@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 4CD061477;
	Tue, 15 Dec 2026 00:31:19 -0800 (PST)
Received: from [10.57.91.191] (unknown [10.57.91.191])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 7BFFB3F86F;
	Tue, 15 Dec 2026 00:31:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797323482; bh=p6jFi1Cu71dg8s/g+63Lx8hlEdeWypOVfUVIatT2WF8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=SrUsvV7w2L1tJZPV7sTU0ZvjkImsPNUNwf2g0cmFNsYN7aMQTqc089WZeNqxhT5p/
	 UdcyJEhjzxGvj4TgQFg7AeG+cyOqiKZkDt6nVqpEYcfpfvbTi9mdKqDQOck7NA6s4C
	 YVJ8yIrb2TiC+A/Tzh6IapZBvpo4n3kU5b67oc70=
Message-ID: <2b4308e1-f90e-4966-8aa8-bbcdb0822110@arm.com>
Date: Tue, 15 Dec 2026 08:31:16 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 03/14] mm: synchronize pending TLB flushes before
 installing page tables
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Nick Piggin <npiggin@gmail.com>,
 Peter Zijlstra <peterz@infradead.org>, "Liam R. Howlett"
 <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Lorenzo Stoakes <ljs@kernel.org>, Dev Jain <dev.jain@arm.com>,
 Linu Cherian <linu.cherian@arm.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mm@kvack.org, stable@vger.kernel.org
References: <20261214164156.176202-1-ryan.roberts@arm.com>
 <20261214164156.176202-4-ryan.roberts@arm.com>
 <aa672b22-ca2e-433d-a162-f13361217184@kernel.org>
 <abac76c8-958a-45c0-948d-717501933bf7@arm.com>
 <0f86e4c8-4c40-46f8-a161-ff0ec27b813e@kernel.org>
From: Ryan Roberts <ryan.roberts@arm.com>
Content-Language: en-GB
In-Reply-To: <0f86e4c8-4c40-46f8-a161-ff0ec27b813e@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: E18DEC000C
X-Stat-Signature: r5hkiixfnymi3r13fpccwf6hm87srs8w
X-Rspam-User:
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797323482-5087
X-HE-Meta: U2FsdGVkX19grajePGRt+MqccTGMVm15GueuS6VnNK7yxVbXQ0ml1htNo9deZe2y76U01q6KJo1vbz5rL29B/lhU3HIl1PMSJ75QAkAgBaLKJiPqKr4aw7G84oVx5uehOSofMY2TNy8MrcgFnDHpONHaE6UIlVcTMSAfRMpy5VSab9vSsLrdSI5K77Ssxtml3OvcHl/+rfwP2IDK0RbWhbLXk7SjTp9fsS1NqbCBGDT9bpAp3ImqxMN2UQD7jgXTsCYbzYKRhjYyROJU0HRKM9Lj8Yc7CBvvVwsriG1d2Er3w0q5N1m0KrpFZavb2gaFi//EGI48q69wW59MrUrvfDlvH6wCwsZVP2CGOyAVucaAQ69gIIpBtfsIks+YmARyxySlebx3/xdOk+IsiKpEg1M2niGb80jYV+xGcslLK4LLCVEm4NJduNuIHKXWKVwoS2w/Zy9H1RObsGN1WrbcORvDebHNEuqBMVkcWBFAQ4l0c66D4cXBASW1L2nOyTPmJodvn04PqUM0xDYHipjk7zcSYf/4kFxzsKQYY6fBTAoSihkYJjJmlO1nPmOaOiiNskGPZ3sG9yEt64+cX4797dxLL8yIOVlZKCjHWV9RyKg3K0+cpeRW0bD6NzR7PktVoX2QWWhlqiXSh1eSiFi+UzqU2ypxBY8BufyFsASoAUBnFAZ9po9bzuTev7l2p2kz8AkVsWpiGiz+rcj/CBJHcz1FSZvcQj6uYHu/8dLPbivG+PmZKhjf9x29lCwDpGQTVnPGaK0/AeRPS5hfEYO9vckOi5EglmS6QdT1k+0TcAEyyxQrwk1HvUDjYPdR+mWdOoBDlmI/vLuW0DM2nvTmnjyPGmaQcIpLsxHDPk7mdoKG5OSKnVovonZPRTjfltlgS2UDKeMwzdm/ch8z2XI7TdAaf5ppGAHx/ZICd1VUzRhhLxOJwnrmqe3Fk2q6EdplXoDAztgoUNp3KLDoEzN
 FZnPJf63
 hW8pQiLJrrvbZzrWdqOdfkyLYmJRXnxwiqkBHU53kJFeTG2vlIJhndqFRPIGGmT8/aCobQL/dntZjPCqSkFKIQ+p+YDtH1hu0Szcs4E/O2f86HJYkp+dosf+XnIhNByZ61iku+KLqgizKdvQtVP9Y08hRGV8dZTER1sPzsPCQPb66C4pA5qlujOpHD41L3KEb/pVTlU+pLpB7er0rqw8MmJL+JXyiJCr3SkwDiMwYpadoU/58I89ukJW1kaCCmFO13sAPYdVILvdQV9M8K3QnUupx9KDUEJ1fKtLZt6e8Il/IopeRXmkWf9/MCPM5Dl3iu+Rj0I6wRuidrfMfmZnB9G5s4Z0UNlX1m+42DRG85h898t0LOJ00lNWezPTaouEQJv6H6OjUoOiKT2GohpZohnejnI82HBrIosbcVbn8yCuq9lOaPhImUZaX5umPII9H+saDdG38BDS2JE4Rw6H7EVW2JKJ80tQNXEGDx+X/0mQf+ZNHMq2aqEI7dEpq2N8OTR3AHpWhNoO3z7rB5Z/jbD1jwqkWnIdXl6adYyIriQXpNco=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 14/12/2026 19:35, David Hildenbrand (Arm) wrote:
> On 12/14/26 18:17, Ryan Roberts wrote:
>> On 14/12/2026 16:57, David Hildenbrand (Arm) wrote:
>>> On 12/14/26 17:41, Ryan Roberts wrote:
>>>> A PMD may be none while translations through its previous entry are
>>>> still cached. Zapping a huge PMD can leave its invalidation in an
>>>> mmu_gather after dropping the PMD lock. Reclaiming an empty PTE table
>>>> can similarly clear the PMD and defer the invalidation. Either way,
>>>> pmd_install() can acquire the lock and link a new PTE table before the
>>>> old translations have been invalidated.
>>>>
>>>> For most architectures, this is not a problem (actually in general it
>>>> could lead to loss of coherency if different CPUs transiently translate
>>>> the same VA to different PAs, but I think the only way this particular
>>>> race can be triggered is via a syscall (e.g. MADV_DONTNEED) which
>>>> doesn't guarantee coherency if user space concurrently accesses the
>>>> memory the syscall is operating on).
>>>>
>>>> But arm64 requires break-before-make (BBM) here (see R_WHZWS, Arm ARM
>>>> DDI 0487 M.c, D8.17.1).
>>>>
>>>> Introduce ARCH_NEEDS_TLB_FLUSH_FOR_BBM and sync_tlb_flush_for_bbm(). If
>>>> the arch opts in, flush the mm if it has any pending tlb flushes when we
>>>> install the table. Apply the same check when linking a PMD table on
>>>> architectures that can zap a transparent huge PUD.
>>>>
>>>> This could have been done more optimally if pmd_install() had the VMA
>>>> and VA, but it's a lot of churn to add those, so let's live with
>>>> flushing the whole mm here, on the assumption that installing a PTE
>>>> table is fairly rare, and racing a concurrent flush is even rarer.
>>>>
>>>> Fixes: af07484863e0 ("ARM64: mm: THP support.")
>>>> Cc: <stable@vger.kernel.org>
>>>> Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
>>>> ---
>>>>  arch/Kconfig              |  8 ++++++++
>>>>  include/linux/mm_inline.h | 24 ++++++++++++++++++++++++
>>>>  mm/memory.c               |  3 +++
>>>>  3 files changed, 35 insertions(+)
>>>>
>>>> diff --git a/arch/Kconfig b/arch/Kconfig
>>>> index 1163736de1f9..d06e2e264a05 100644
>>>> --- a/arch/Kconfig
>>>> +++ b/arch/Kconfig
>>>> @@ -1110,6 +1110,14 @@ config HAVE_ARCH_HUGE_VMALLOC
>>>>  	depends on HAVE_ARCH_HUGE_VMAP
>>>>  	bool
>>>>  
>>>> +config ARCH_NEEDS_TLB_FLUSH_FOR_BBM
>>>> +	bool
>>>> +	help
>>>> +	  For architectures like arm64, which require break-before-make
>>>> +	  semantics when changing a page-table entry. This ensures any pending
>>>> +	  TLB invalidation is completed before installing a replacement present
>>>> +	  page-table entry.
>>>> +
>>>>  config ARCH_WANT_HUGE_PMD_SHARE
>>>>  	bool
>>>>  
>>>> diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
>>>> index 034575d7c5ea..7009d24f7e1b 100644
>>>> --- a/include/linux/mm_inline.h
>>>> +++ b/include/linux/mm_inline.h
>>>> @@ -11,6 +11,10 @@
>>>>  #include <linux/leafops.h>
>>>>  #include <linux/page_idle.h>
>>>>  
>>>> +#ifdef CONFIG_ARCH_NEEDS_TLB_FLUSH_FOR_BBM
>>>> +#include <asm/tlbflush.h>
>>>> +#endif
>>>> +
>>>>  /**
>>>>   * folio_is_file_lru - Should the folio be on a file LRU or anon LRU?
>>>>   * @folio: The folio to test.
>>>> @@ -821,6 +825,26 @@ static inline bool mm_tlb_flush_nested(const struct mm_struct *mm)
>>>>  	return atomic_read(&mm->tlb_flush_pending) > 1;
>>>>  }
>>>>  
>>>> +/**
>>>> + * sync_tlb_flush_for_bbm() - Synchronize an address space for break-before-make
>>>> + * @mm: Address space.
>>>> + *
>>>> + * A non-present page-table entry can still have a cached translation if the
>>>> + * thread that cleared it dropped the page-table lock before flushing. On
>>>> + * architectures requiring break-before-make, flush the whole mm before setting
>>>> + * replacement ptes if the mm has a pending invalidation.
>>>> + *
>>>> + * Context: The caller must hold the page-table lock protecting the entries
>>>> + * until the replacement is installed.
>>>> + */
>>>> +static inline void sync_tlb_flush_for_bbm(struct mm_struct *mm)
>>>> +{
>>>> +#ifdef CONFIG_ARCH_NEEDS_TLB_FLUSH_FOR_BBM
>>>> +	if (unlikely(mm_tlb_flush_pending(mm)))
>>>> +		flush_tlb_mm(mm);
>>>> +#endif
>>>> +}
>>>> +
>>>>  #ifdef CONFIG_MMU
>>>>  /*
>>>>   * Computes the pte marker to copy from the given source entry into dst_vma.
>>>> diff --git a/mm/memory.c b/mm/memory.c
>>>> index bf132a3bef2e..20a4b10a374e 100644
>>>> --- a/mm/memory.c
>>>> +++ b/mm/memory.c
>>>> @@ -427,6 +427,7 @@ void pmd_install(struct mm_struct *mm, pmd_t *pmd, pgtable_t *pte)
>>>>  	spinlock_t *ptl = pmd_lock(mm, pmd);
>>>>  
>>>>  	if (likely(pmd_none(*pmd))) {	/* Has another populated it ? */
>>>> +		sync_tlb_flush_for_bbm(mm);
>>>>  		mm_inc_nr_ptes(mm);
>>>>  		/*
>>>>  		 * Ensure all pte setup (eg. pte page lock and page clearing) are
>>>> @@ -7181,6 +7182,8 @@ int __pmd_alloc(struct mm_struct *mm, pud_t *pud, unsigned long address)
>>>>  
>>>>  	ptl = pud_lock(mm, pud);
>>>>  	if (!pud_present(*pud)) {
>>>> +		if (IS_ENABLED(CONFIG_HAVE_ARCH_TRANSPARENT_HUGEPAGE_PUD))
>>>> +			sync_tlb_flush_for_bbm(mm);
>>>>  		mm_inc_nr_pmds(mm);
>>>>  		smp_wmb(); /* See comment in pmd_install() */
>>>>  		pud_populate(mm, pud, new);
>>>
>>> I don't enjoy us having to throw that in at magical places. Can't we somehow
>>> have that closer to where the magic happens? (pud_populate etc)
>>
>> pud_populate() is called from lots of places where the race can't happen and
>> given this path has to do a full mm flush (there is no VA), I thought that was
>> best avoided.
> 
> Hm. Maybe we need a new set of helpers that wrap this and clearly document why
> it is required, maybe?
> 
> Right now it's really magic where we have to use it. And people will easily get
> this wrong.
> 
>>
>>>
>>> Same applies to the other patches: Isn't set_pte_at etc the right place for that?
>>
>> I don't love it either, but set_pte_at is defined as set_ptes(..., 1), and as
>> per my cover letter, putting it in set_ptes() has a number of drawbacks - the
>> main one being that it is circular; mprotect, mremap and split huge page, all
>> call set_ptes() while in an mmu_gather section which guarantees that we always
>> flush.
>>
>> I tried special casing those call sites with set_ptes_bbm_safe() but that's
>> pretty ugly too, and still doesn't cover some cases in mremap.
> 
> Its all pretty ugly.
> 
>>
>> I can share that alternative implementation if you want to take a look?
>>
>> From cover letter:
>>   I initially tried burying this in arm64's set_ptes(), but it introduces
>>   circular dependencies since there are a number of cases where set_ptes() is
>>   called while inside a mmu_gather section. I tried working around that but
>>   didn't manage to resolve all the performance regressions.
>>
>>   So I ended up introducing sync_tlb_flush_for_bbm[_range](). The upside is that
>>   it removes the circular dependencies, we only do the check (and conditional
>>   flush) on paths where it really is needed, and since it takes a vma, we can
>>   optimize by tracking pending flushes per-vma. The downside is that the calls
>>   need to be sprinkled through the core-mm.
>>
>> If you have any better ideas, I'm all ears!
> 
> Maybe also for the setting part we need some proper helper functions that wrap
> both operations, and clearly document when/how/why they are used?

If we want to make this less magical, I think we should try the approach of a
special helper for an *opt-out* case; that makes it safe by default, and
performant where it really matters. That's the approach I tried (and so far
failed at) with burying it in set_ptes(). Let me have another go.

If I can't make progress there, I'll try to formulate a clear spec for an opt-in
helper. But it's hard to be clear about "if some completely unrelated previous
operation could be racing with this one"...


