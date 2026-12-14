Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9B572606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 17:18:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Hceqk+vx
Received: by kanga.kvack.org (Postfix)
	id B1B176B00EF; Mon, 14 Dec 2026 12:17:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AF27D6B05B1; Mon, 14 Dec 2026 12:17:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A088A6B05B4; Mon, 14 Dec 2026 12:17:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6E9A46B00EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 12:17:59 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id ECE178048D
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 17:17:58 +0000 (UTC)
X-FDA: 85543246236.01.B71A380
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf02.hostedemail.com (Postfix) with ESMTP id 140FB8001B
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 17:17:56 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=Hceqk+vx;
	spf=pass (imf02.hostedemail.com: domain of ryan.roberts@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=ryan.roberts@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797268677;
	b=obyhwFjsXA1sveC5qiLSmV1yrOWgvIkHfwjO9L9m79qGgRbqfcHcMLahcYdRsdLp7Hs8eD
	aIyv9wgXH+14yulblhLFCXw7Iu1NUKgImgotLzM/ogm8aq2PI+1rBjQ27pPCqhZz3Q8BEn
	DckA3KJ2Ukr2c7HV25EgfOyGrL/X8uM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797268677;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=340w9Gjx+WY6foHJ9SktjNmOjDBHJdWS2wmgTFYRbOc=;
	b=c0DBCRwyqIjsgPs6HUJR0WzYttz0CRu4B5AQIXz5aM8hQr99uzo6Vifr9vInc79zNW6/d8
	WALIp4jfK+Z2cYnbaqTGnDzaIOnniO3UzDdSi8ZAbkDKnZRws75pHVa36W/+GT2LSbqZS2
	rqV/4ZrKn/YTUlDEExL4+Zjnw3A6REo=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=Hceqk+vx;
	spf=pass (imf02.hostedemail.com: domain of ryan.roberts@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=ryan.roberts@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 901442F;
	Mon, 14 Dec 2026 09:17:53 -0800 (PST)
Received: from [10.57.95.174] (unknown [10.57.95.174])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 2465E3F632;
	Mon, 14 Dec 2026 09:17:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797268676; bh=LnXCan4s3yLsVe+JkHO2mbs/FXbMbMknV4m3HcDrjZc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Hceqk+vxUGwACXwulROLn9ijB7Irw8fnAa25ucvQfB3sUJVUy/q4E/Po0o7g2Fyd+
	 eaLQzY0cLup0yB47VRgLIuc5H3wrWNKbpV1obkV1U9xKcTF2J3hrWQ/kMzA++dkwPr
	 C56XGnyiGvFxxlsh0zdr+DADwIxqIfZXgrW8I3Zs=
Message-ID: <abac76c8-958a-45c0-948d-717501933bf7@arm.com>
Date: Mon, 14 Dec 2026 17:17:51 +0000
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
From: Ryan Roberts <ryan.roberts@arm.com>
Content-Language: en-GB
In-Reply-To: <aa672b22-ca2e-433d-a162-f13361217184@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 140FB8001B
X-Rspam-User:
X-Stat-Signature: z8cmc7oy17ga3kthe8q7wfp878ym6drr
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797268676-946750
X-HE-Meta: U2FsdGVkX1+u12KkIwIhPf+3kKGOokWFwmgWlu+Yo1mgbf1jdqcM+QWq6Skby2NDjyME/GoyHir2MmDthpKJFk1wySHoSO0f6S3qgMEEIS4uhOASMfL900p/FkThizgwxaJi91Bv+ogOFpKTWMRh4MB5chKNLTc8KbNdOHZsgXYcFhqfCNJsgT0pE+76m22UST2QCUgmW8koWtsDb5qAAmQDWFuGQZt8poCtGRkjjfcCpfg2APdkHTch4+VU7/QYX9/HW06iUZCUBw1vdmxL8iAiYQoPZalFkMlpxeidQ8DzZsmpL4haDg5q35tSvrMDS3wLOWTnfKncbH0WWzIUHD4WKogqRw7TcE+xLys9869E7J3rJvzezFbK5YZ+QVsgPWU3VlnUrWA1kJidLDHA8kM5wQHSIr4tcoeEKcCu6EEF/ZiJuIwM5ZtTrMwGcaQBTdIROKLAiU9yYxgqsKRx5OjbRwUqtgQirVM7nlt34MclS4tWK3jsd2O/Dzrg7SJO269u2cYB6e998YJiP5NI7hTJoiEc9D8u/imOKpEmGDYtWXoimYdUkcDeu0CA0FzFi+Bojw56kNWvkczUBQFxODuvhO8uldHCbAvl79doobPS9kvPT2Op/HxYiJGBHoxLwyz9EA8qtMqEQfPif/3sVSIqOPUtSdkib+WW79g5gjxyOwGcfCGa3ngW2Soarr7bTUXHkjzGk5cS4b5907YmB4nD6ae5X33lHqRCrN1d0rRO3d7mOh7E2DTb5wSlymZMd06AgiXEqKNGjeTbjVORTVhuJxHZIHBVF0+JGHY8puA/tma5dYzI7Q+fNPMLJJ6JFjVQXSB4zLbpU7A5FUiEzhIIMH0KjsW+ljp9lF743LfLTy7qhvXlZX/DfNuW/84rLEiWqsjJ1spXXC4uQxBkRIXJjswXHmo4zN9tPAwIxWELNSzOQ/83HXYfI2mVSKXDHFn/eWTvUbQZlbrnSAH
 +8JKe5G5
 +EzUQVVtaLj6Z9LBCdyKhtg+rDdh+XWfq+zYzmF69XRLmlilzWc/TEgK54iOSCm2j4K0ZLtfwqWoB+zeBhPJ75UoKe4RVLoW6D6GWxV9MG7cQJseqpycnEx0mww/1Zo+3efq+Z6Jo1BrgYbgTIN59oz5i6kUYABKWh62UbBAxFw+tP10TgwFZPPjOai9jMavfiFN69cb/RuK00F2DH2M2pVxIERSl3p61RvTFZbIuFUZGs+S1a5ZOcMRJJAQEXOys7RqiH+En6LqpuDNV0ojrsIq3mIXJouvYzrGajzzyXBQA3aVoaKEYADRP2zgbGrNsgEo6Rf21ZmfM/XAhkuFGEX6JZvqXyVYc1fKPo/wqI9UX5867G4UkDFJnVN0+2mUzNO0ANngfj0buNdW0EmSRZa0QsVBP0pgZ9TgRJt2OtBSJqazzfaYnBq3qPe/yfe3VLNQecK6iMEVRLc9J5FXYPV/vgled7NMDDbite0FNy0AgzL305ygye73hLxYhRLtZZi4dziPoNB4QFJao2I66qBiTXDDSP7+y6SyPUvwikqZq0qU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 14/12/2026 16:57, David Hildenbrand (Arm) wrote:
> On 12/14/26 17:41, Ryan Roberts wrote:
>> A PMD may be none while translations through its previous entry are
>> still cached. Zapping a huge PMD can leave its invalidation in an
>> mmu_gather after dropping the PMD lock. Reclaiming an empty PTE table
>> can similarly clear the PMD and defer the invalidation. Either way,
>> pmd_install() can acquire the lock and link a new PTE table before the
>> old translations have been invalidated.
>>
>> For most architectures, this is not a problem (actually in general it
>> could lead to loss of coherency if different CPUs transiently translate
>> the same VA to different PAs, but I think the only way this particular
>> race can be triggered is via a syscall (e.g. MADV_DONTNEED) which
>> doesn't guarantee coherency if user space concurrently accesses the
>> memory the syscall is operating on).
>>
>> But arm64 requires break-before-make (BBM) here (see R_WHZWS, Arm ARM
>> DDI 0487 M.c, D8.17.1).
>>
>> Introduce ARCH_NEEDS_TLB_FLUSH_FOR_BBM and sync_tlb_flush_for_bbm(). If
>> the arch opts in, flush the mm if it has any pending tlb flushes when we
>> install the table. Apply the same check when linking a PMD table on
>> architectures that can zap a transparent huge PUD.
>>
>> This could have been done more optimally if pmd_install() had the VMA
>> and VA, but it's a lot of churn to add those, so let's live with
>> flushing the whole mm here, on the assumption that installing a PTE
>> table is fairly rare, and racing a concurrent flush is even rarer.
>>
>> Fixes: af07484863e0 ("ARM64: mm: THP support.")
>> Cc: <stable@vger.kernel.org>
>> Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
>> ---
>>  arch/Kconfig              |  8 ++++++++
>>  include/linux/mm_inline.h | 24 ++++++++++++++++++++++++
>>  mm/memory.c               |  3 +++
>>  3 files changed, 35 insertions(+)
>>
>> diff --git a/arch/Kconfig b/arch/Kconfig
>> index 1163736de1f9..d06e2e264a05 100644
>> --- a/arch/Kconfig
>> +++ b/arch/Kconfig
>> @@ -1110,6 +1110,14 @@ config HAVE_ARCH_HUGE_VMALLOC
>>  	depends on HAVE_ARCH_HUGE_VMAP
>>  	bool
>>  
>> +config ARCH_NEEDS_TLB_FLUSH_FOR_BBM
>> +	bool
>> +	help
>> +	  For architectures like arm64, which require break-before-make
>> +	  semantics when changing a page-table entry. This ensures any pending
>> +	  TLB invalidation is completed before installing a replacement present
>> +	  page-table entry.
>> +
>>  config ARCH_WANT_HUGE_PMD_SHARE
>>  	bool
>>  
>> diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
>> index 034575d7c5ea..7009d24f7e1b 100644
>> --- a/include/linux/mm_inline.h
>> +++ b/include/linux/mm_inline.h
>> @@ -11,6 +11,10 @@
>>  #include <linux/leafops.h>
>>  #include <linux/page_idle.h>
>>  
>> +#ifdef CONFIG_ARCH_NEEDS_TLB_FLUSH_FOR_BBM
>> +#include <asm/tlbflush.h>
>> +#endif
>> +
>>  /**
>>   * folio_is_file_lru - Should the folio be on a file LRU or anon LRU?
>>   * @folio: The folio to test.
>> @@ -821,6 +825,26 @@ static inline bool mm_tlb_flush_nested(const struct mm_struct *mm)
>>  	return atomic_read(&mm->tlb_flush_pending) > 1;
>>  }
>>  
>> +/**
>> + * sync_tlb_flush_for_bbm() - Synchronize an address space for break-before-make
>> + * @mm: Address space.
>> + *
>> + * A non-present page-table entry can still have a cached translation if the
>> + * thread that cleared it dropped the page-table lock before flushing. On
>> + * architectures requiring break-before-make, flush the whole mm before setting
>> + * replacement ptes if the mm has a pending invalidation.
>> + *
>> + * Context: The caller must hold the page-table lock protecting the entries
>> + * until the replacement is installed.
>> + */
>> +static inline void sync_tlb_flush_for_bbm(struct mm_struct *mm)
>> +{
>> +#ifdef CONFIG_ARCH_NEEDS_TLB_FLUSH_FOR_BBM
>> +	if (unlikely(mm_tlb_flush_pending(mm)))
>> +		flush_tlb_mm(mm);
>> +#endif
>> +}
>> +
>>  #ifdef CONFIG_MMU
>>  /*
>>   * Computes the pte marker to copy from the given source entry into dst_vma.
>> diff --git a/mm/memory.c b/mm/memory.c
>> index bf132a3bef2e..20a4b10a374e 100644
>> --- a/mm/memory.c
>> +++ b/mm/memory.c
>> @@ -427,6 +427,7 @@ void pmd_install(struct mm_struct *mm, pmd_t *pmd, pgtable_t *pte)
>>  	spinlock_t *ptl = pmd_lock(mm, pmd);
>>  
>>  	if (likely(pmd_none(*pmd))) {	/* Has another populated it ? */
>> +		sync_tlb_flush_for_bbm(mm);
>>  		mm_inc_nr_ptes(mm);
>>  		/*
>>  		 * Ensure all pte setup (eg. pte page lock and page clearing) are
>> @@ -7181,6 +7182,8 @@ int __pmd_alloc(struct mm_struct *mm, pud_t *pud, unsigned long address)
>>  
>>  	ptl = pud_lock(mm, pud);
>>  	if (!pud_present(*pud)) {
>> +		if (IS_ENABLED(CONFIG_HAVE_ARCH_TRANSPARENT_HUGEPAGE_PUD))
>> +			sync_tlb_flush_for_bbm(mm);
>>  		mm_inc_nr_pmds(mm);
>>  		smp_wmb(); /* See comment in pmd_install() */
>>  		pud_populate(mm, pud, new);
> 
> I don't enjoy us having to throw that in at magical places. Can't we somehow
> have that closer to where the magic happens? (pud_populate etc)

pud_populate() is called from lots of places where the race can't happen and
given this path has to do a full mm flush (there is no VA), I thought that was
best avoided.

> 
> Same applies to the other patches: Isn't set_pte_at etc the right place for that?

I don't love it either, but set_pte_at is defined as set_ptes(..., 1), and as
per my cover letter, putting it in set_ptes() has a number of drawbacks - the
main one being that it is circular; mprotect, mremap and split huge page, all
call set_ptes() while in an mmu_gather section which guarantees that we always
flush.

I tried special casing those call sites with set_ptes_bbm_safe() but that's
pretty ugly too, and still doesn't cover some cases in mremap.

I can share that alternative implementation if you want to take a look?

From cover letter:
  I initially tried burying this in arm64's set_ptes(), but it introduces
  circular dependencies since there are a number of cases where set_ptes() is
  called while inside a mmu_gather section. I tried working around that but
  didn't manage to resolve all the performance regressions.

  So I ended up introducing sync_tlb_flush_for_bbm[_range](). The upside is that
  it removes the circular dependencies, we only do the check (and conditional
  flush) on paths where it really is needed, and since it takes a vma, we can
  optimize by tracking pending flushes per-vma. The downside is that the calls
  need to be sprinkled through the core-mm.

If you have any better ideas, I'm all ears!

Thanks,
Ryan


> 


