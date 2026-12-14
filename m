Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4E812606A685
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 09:00:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Lx4Rd+lh
Received: by kanga.kvack.org (Postfix)
	id 6BAE06B00EF; Mon, 14 Dec 2026 04:00:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 672796B05B3; Mon, 14 Dec 2026 04:00:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 581226B05B4; Mon, 14 Dec 2026 04:00:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 3A1C36B00EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 04:00:10 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id AE103A02C0
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 09:00:09 +0000 (UTC)
X-FDA: 85541991738.29.912C308
Received: from canpmsgout08.his.huawei.com (canpmsgout08.his.huawei.com [113.46.200.223])
	by imf31.hostedemail.com (Postfix) with ESMTP id 5AA732000F
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 09:00:06 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=Lx4Rd+lh;
	spf=pass (imf31.hostedemail.com: domain of tujinjiang@huawei.com designates 113.46.200.223 as permitted sender) smtp.mailfrom=tujinjiang@huawei.com;
	dmarc=pass (policy=quarantine) header.from=huawei.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797238808;
	b=8dIuf2kIMgsewn8bQO0+ln94gdtPcYf2WblFa78RHPCSqXUL48xZCpnQuRlFoTbCOewiXE
	QqZTNgXE1lv9YLVG8Dv8fSjDBNKaId9Mhuo0lIbL2lPuVw36wvAlWWx7wZ0CFKvR/+pest
	US5ZrWE8qvyMlFdS62o/s5vd0JMsWm4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797238808;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9myOuGN5f6ny0tuy964zOhcAkjYULlC12J/rcuqq+iY=;
	b=RX2XDDvYpp8/Hdlb+lariGucT40z92zHAKxwJ1/kYBa4rcRt4CD/1oEVsl/rKbGwZY/8Vq
	ymSFjIJGxT6+TJfFE194r5RiwBIgnxk8j8NLyaxAW1FZ0vhQojvncNmN3VA++z7WSx1e6J
	nRBoCyGFjh5/yi0zojvr0G8igHfM6VY=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=Lx4Rd+lh;
	spf=pass (imf31.hostedemail.com: domain of tujinjiang@huawei.com designates 113.46.200.223 as permitted sender) smtp.mailfrom=tujinjiang@huawei.com;
	dmarc=pass (policy=quarantine) header.from=huawei.com
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=9myOuGN5f6ny0tuy964zOhcAkjYULlC12J/rcuqq+iY=;
	b=Lx4Rd+lh49bEa9pWWIhpz/zhBXAL0+T1NJ/+LozxQ8FwazbRSbGheqAxkb8igN0O1lXat9heL
	Om06jBdUyIECXye+ZXqfkamGGwlsZgNcLHajttqIDDMAsuBRxCJVnugomBv21NpI6DPrDvCU3Js
	l2LlV694rpRck8xvgkUkIEA=
Received: from mail.maildlp.com (unknown [172.19.163.15])
	by canpmsgout08.his.huawei.com (SkyGuard) with ESMTPS id 4jnvGl2xQkzmV8r;
	Mon, 14 Dec 2026 16:58:23 +0800 (CST)
Received: from kwepemr500001.china.huawei.com (unknown [7.202.194.229])
	by mail.maildlp.com (Postfix) with ESMTPS id 5CBDF40578;
	Mon, 14 Dec 2026 17:00:01 +0800 (CST)
Received: from [10.174.177.174] (10.174.177.174) by
 kwepemr500001.china.huawei.com (7.202.194.229) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 14 Dec 2026 17:00:00 +0800
Message-ID: <0f98e77a-c2dc-43bb-bc70-9f331b8f592e@huawei.com>
Date: Mon, 14 Dec 2026 16:59:59 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm: fix excessive TLB flush for spurious PMD faults
To: "Huang, Ying" <ying.huang@linux.alibaba.com>
CC: <catalin.marinas@arm.com>, <will@kernel.org>, <mark.rutland@arm.com>,
	<david@kernel.org>, <liam@infradead.org>, <vbabka@kernel.org>,
	<rppt@kernel.org>, <mhocko@suse.com>, <akpm@linux-foundation.org>,
	<ryan.roberts@arm.com>, <andrew+kernel@donnellan.id.au>,
	<rmclure@linux.ibm.com>, <baolin.wang@linux.alibaba.com>,
	<kevin.brodsky@arm.com>, <tj@kernel.org>, <kas@kernel.org>,
	<anshuman.khandual@arm.com>, <linu.cherian@arm.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-mm@kvack.org>,
	<wangkefeng.wang@huawei.com>, <sunnanyong@huawei.com>
References: <20261214064307.465223-1-tujinjiang@huawei.com>
 <87ik0wgu3p.fsf@DESKTOP-5N7EMDA>
From: Jinjiang Tu <tujinjiang@huawei.com>
In-Reply-To: <87ik0wgu3p.fsf@DESKTOP-5N7EMDA>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemr500001.china.huawei.com (7.202.194.229)
X-Rspam-User:
X-Rspamd-Queue-Id: 5AA732000F
X-Rspamd-Server: rspam03
X-Stat-Signature: 5r1wgw6cg8bixidckyef5o59ex4efudg
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797238806-299519
X-HE-Meta: U2FsdGVkX1/RJr1E3yQ2tAKXKimQEiAqvuXLFjDG7Biun7W3I89IoMuGuDXKY0l5kP6GV1FEGVt5B2jRynr7XrjTrIk/L8Oe97ED5iZWA9h4XIwZ+TctwZ1RzIvXpirr72glDGL1I18r4wGAu/M7NFSCfhf2qD/eV4mmn+j1PMf2x5lR2ky0IfUSk62VGSMyUNWGremepeK7GPXF/GrAomoJb5JkdFaX6gK3e+3zBae5FJ8nQM3O5UWBJKU0tBXgveQmxH9SG34rDeoHAq8C99J1ZqxoQgw6LTLrjpt59FuS0STGdjuT2dFZGCCOHhXxQlA9PZnApSp+rMIdfelIRh9vz1bUncavSi32LRQ0CPu5vLD5RaWBHabTJCQ1Ged7PvdeTdWe9X7+f/I29Ykg/vvK0qVrrmp7t0kJmx8HVkXoubNlzG5GqyQwQBiYHQw2yLapOLn3mYsrGRr1Lp4KsDcr5433FbrX2Yb5XDMwlEdTz4MpOJ74vMs69BbOef2zSVBLMPAeJWE2Bruhyt/jA+V1BoWHIC+ul4WrPwtwc24YxZrULGT7zSUQP2x8otMqcnPIqdgyiKKwTPX522AUpEhFZxYENmSl7NosEr8oxRHd/qnkWVQ5eoZ0MRJue8LMY+R2IzoAvYddC+t/KOIXvSmbDaF4cBuJHk86hBgPvIxRIsDNO/PDd1EwTvW2aZ/aGHA0sEgt4gq6oK+TLd3bT8hiWwbNlzkU+OQfPHbEs+wnaxa9BFh9HnzaFE7bmIP1dyCBu5mAhtoyQYeun4fKp5ObQ6jJvdDdoHZkDWo2OM3ylJhkjozBVGgO65NhJ0/vnC/Bc9QVUh1L01CstSJaPP8F3IHjUBudw7M0rMZB+jGeieYIQjVBAGuCY53f9qBDP1rEDGN83VtiNCtXm5Mpr03dtaHHLMKPmhUhVgSJjWJNrNPXoexuo+JxJYd6Zn/kQ1+dSvLzXrW35JZIjbD
 a+6/Tdi/
 8haGDZuUhCRa8GKKL0frytFOAkuwA7j89g4Zjoi+fcJPhEydf551iuXaRE+8A/h1uea0qFzvYwdLCUxqWmLQ2fxTcibmTYU551QMt+EZTIvTT84nJiHpzQPUrH440Q1tQhQXo1YjGPRATmi5kf4D34PA6/VzD8ps2Zy3jC+zW58fjfX5idzr1n1SWEK75/uAp9Y+Rt7pF89F3A1CL6HnsNhMStIDD7ERmzPtvsuQEanP9nQHLm/trzRs8OgGu/Ph3XO43OSQSO+iXkr1YcNfoYqF0NBteB3qYCW8ML0/9YJAhEmZ18MjeRXNmFndktP8ZEPnYvbBhl8QAFVwGZ5MKzIoNK+rozjvhzt0VKjvToqc1u3n/wXXTF5yhJJ1khLQDn66FDDy22SwBgxwS/TgfoVIDiacK6OfoMYLV92LmZTCpFbZJs1xnVmoa7RHAyBcdZcvKm4iTYiqnLyi/xM2dHy4S5sw5d8vyI74xjHVmidUmiz8zx+5T0t4zU1tOen0/RU9EK1ROsaFiBsh/27/N/eLTh7BxBvKRplS68AACKspWw1Y7vKa2aS/EGHSeMZ4Ep2Ojngeg9vZc+t17z5OBvOHYOsKLQ+fcNqdNYpzKcjXwQzpBeXVqChir9RNsvas9nqba
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


在 2026/12/14 16:11, Huang, Ying 写道:
> Hi, Jinjiang,
>
> Thanks for your patch!
>
> Jinjiang Tu <tujinjiang@huawei.com> writes:
>
>> On arm64, flush_tlb_fix_spurious_fault_pmd() is meant to flush the TLB for
>> the PMD containing vmf->address, but it may actually flush the TLB of the
>> nearby PMD as well.
>>
>> vmf->address is guaranteed to be PAGE-aligned, but not necessarily
>> PMD-aligned. flush_tlb_fix_spurious_fault_pmd() flushes
>> [address, address + PMD_SIZE) with PMD_SIZE stride. __flush_tlb_range()
>> rounds the start down and rounds the end up to the stride, so the flush
>> covers two PMDs whenever the address is not PMD-aligned.
>>
>> Pass vmf->address & PMD_MASK to flush_tlb_fix_spurious_fault_pmd() instead,
>> so the flush covers only the PMD that contains the faulting address.
>>
>> Fixes: 752a0d1d483e ("arm64: mm: Provide level hint for flush_tlb_page()")
>> Signed-off-by: Jinjiang Tu <tujinjiang@huawei.com>
>> ---
>>   arch/arm64/include/asm/pgtable.h | 2 +-
>>   mm/memory.c                      | 2 +-
>>   2 files changed, 2 insertions(+), 2 deletions(-)
>>
>> diff --git a/arch/arm64/include/asm/pgtable.h b/arch/arm64/include/asm/pgtable.h
>> index a474c9fb485a..5e2abdb2f370 100644
>> --- a/arch/arm64/include/asm/pgtable.h
>> +++ b/arch/arm64/include/asm/pgtable.h
>> @@ -104,7 +104,7 @@ static inline void arch_leave_lazy_mmu_mode(void)
>>   	__flush_tlb_page(vma, address, TLBF_NOBROADCAST | TLBF_NONOTIFY)
>>   
>>   #define flush_tlb_fix_spurious_fault_pmd(vma, address, pmdp)			\
>> -	__flush_tlb_range(vma, address, address + PMD_SIZE, PMD_SIZE, 2,	\
>> +	__flush_tlb_range(vma, address, (address) + PMD_SIZE, PMD_SIZE, 2,	\
>>   			  TLBF_NOBROADCAST | TLBF_NONOTIFY | TLBF_NOWALKCACHE)
>>   
>>   #ifdef CONFIG_ARM64_PA_BITS_52
>> diff --git a/mm/memory.c b/mm/memory.c
>> index 7d09749c2676..981265266eaa 100644
>> --- a/mm/memory.c
>> +++ b/mm/memory.c
>> @@ -6625,7 +6625,7 @@ static void fix_spurious_fault(struct vm_fault *vmf,
>>   			flush_tlb_fix_spurious_fault(vmf->vma, vmf->address,
>>   						     vmf->pte);
>>   		else
>> -			flush_tlb_fix_spurious_fault_pmd(vmf->vma, vmf->address,
>> +			flush_tlb_fix_spurious_fault_pmd(vmf->vma, vmf->address & PMD_MASK,
>>   							 vmf->pmd);
>>   	}
>>   }
> Is it better to restrict the change in arch/arm64?  That is, something
> like below,

Although only arm64 implements flush_tlb_fix_spurious_fault_pmd() now,
other architectures may need the same helper later. Since this is a PMD-related
function, we would generally expect the address argument to be PMD-aligned.

I think both changes are ok. If you prefer the arm64-only change, I will resend.

> #define flush_tlb_fix_spurious_fault_pmd(vma, address, pmdp)			\
> 	__flush_tlb_range(vma, (address) & PMD_MASK, ((address) + PMD_SIZE) & PMD_MASK, \
>                            PMD_SIZE, 2, TLBF_NOBROADCAST | TLBF_NONOTIFY | TLBF_NOWALKCACHE)
>
> ---
> Best Regards,
> Huang, Ying

