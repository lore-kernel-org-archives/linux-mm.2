Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0ADB1606A31D
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 17:34:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=E2VSVJ8/
Received: by kanga.kvack.org (Postfix)
	id 135EC6B00EF; Sat, 12 Dec 2026 12:34:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0E6DD6B05B1; Sat, 12 Dec 2026 12:34:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F3E7A6B05B2; Sat, 12 Dec 2026 12:34:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C86B06B00EF
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 12:34:56 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 3182080D5C
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 17:34:56 +0000 (UTC)
X-FDA: 85536031392.16.AF64299
Received: from mta0.migadu.com (out-9.mta0.migadu.com [91.218.175.9])
	by imf07.hostedemail.com (Postfix) with ESMTP id E67D240011
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 17:34:53 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="E2VSVJ8/";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf07.hostedemail.com: domain of luiz.capitulino@linux.dev designates 91.218.175.9 as permitted sender) smtp.mailfrom=luiz.capitulino@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797096894;
	b=t0p+RCbvIOmO+aFAjliKyzVX8vJY9cjb0PxwdYtVTkPAJrNJsGZHm2Uja+fRHdAODTiElT
	ae9DZAHob1v3L9I7AFF+4oINr7VaR8xGE4f0yFGzq7uFi0/bK17Ed81/n3p6fyGY2Cs80t
	gN1i3CNF27DiRPB7ckVszhY2sTvOnYk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797096894;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=11D3KDoEPa/5FWqHoHfG2n/P94cQY3DQEremVGRK/h0=;
	b=kgA/Af2LowDR9mVZoR+dVV11AL0x4D64SAqHxscrlfOPAMFzkB70965cEx9yCNFd2ai5E0
	2aFBerAa+suQ99v1h4vZA5v46oWrimEIVmANZ4vEs4/tF+D9QK5eGT0SGO0ql3dljastUD
	3chATWLsbQOqjkyFY+YoECfb6ipyLUI=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="E2VSVJ8/";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf07.hostedemail.com: domain of luiz.capitulino@linux.dev designates 91.218.175.9 as permitted sender) smtp.mailfrom=luiz.capitulino@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=8m5HmixKDAyaJFAc8pFSYukD2NM6sOnJ2qmHMMtzAxk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797096892; v=1; x=1797701692;
 b=E2VSVJ8/u7j80aPQ5ypWJErKkN0T7MXCXa+TL3Oxb+g4qFH7rSAHKEXJEWOM4Xa4oZso/eUA
 fpVVFAQPtlKtbZg7F2YnA9TP4P6s8oJpgjyYR+vIKNQ3u0fpAgVZLcVzxJS/cR4fz6UydWu0Fjz
 7pQnB7pd3gWmfJZuKIlSrzWA=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 5c6cedb4e1cff8aa;
	Sat, 12 Dec 2026 17:34:51 +0000
X-Mizu-Trace-ID: 5c6cedb4e1cff8aa
X-Migadu-Flow: FLOW_OUT
Message-ID: <ca8e0c31-6035-465c-b7d0-a4b770cc5b1b@linux.dev>
Date: Sat, 12 Dec 2026 12:34:49 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/7] mm/hugetlb_vmemmap: Add page table update hooks
 and re-enable HVO on s390
To: Muchun Song <muchun.song@linux.dev>, Heiko Carstens <hca@linux.ibm.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Oscar Salvador <osalvador@suse.de>, David Hildenbrand <david@kernel.org>,
 Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev
 <agordeev@linux.ibm.com>, Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Arnd Bergmann <arnd@arndb.de>, kasan-dev@googlegroups.com,
 linux-mm@kvack.org, linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261210115613.2684136-1-hca@linux.ibm.com>
 <51dec564-71eb-46c9-991d-f207dca83630@linux.dev>
 <1F395698-F5F1-4194-A4C9-5496C4845A2B@linux.dev>
 <20261211193500.17564Bed-hca@linux.ibm.com>
 <DEB8C450-19B6-46A3-846D-4B38A9B44C91@linux.dev>
Content-Language: en-US
From: "Luiz Capitulino (Red Hat)" <luiz.capitulino@linux.dev>
In-Reply-To: <DEB8C450-19B6-46A3-846D-4B38A9B44C91@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: E67D240011
X-Stat-Signature: xshruqdg54aizfag8x8uzzo5ff4oex9s
X-Rspam-User:
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797096893-405977
X-HE-Meta: U2FsdGVkX1/dusaATgVm3eZfCgv8qGLlWpDIXPr4f0FCfACZ15bWV8ad1nJnpffidsRI7ddq2Cvl1Dmsn0o5jrGpxEX3XvCe5xk/F/jtdw2a+vCD+x2DbCHV2zTrna9cfzbfS4wyt0HCLV4kz9K4r1OpYCf0COBDkPOKJLuEOBzSdg+DGmDmfSfORUf3tyffwrUygmoyQJ3t6M5X8yVTDUFF5cSg6iYi6YNELS4OSkvBb/iDzhOSsQtpm0X0Oxn2d+inHPPkFhQYiiqD3aZGWmhvhzhpg29mlpGLsbmhg108XA+i2z9FCznqvLIPSmB0GJGJonO/XyaXJ1xo0RbwLbKGhRKAjHTIjOwKZ5A6MZ00LUklBPttCS3G8+3hbaNhtKsErrhILyC9WpMA6t/QdAxXs/pMEgA7H9PceDC8bALBgD0YwiWDAn0Q3IglTKthXILoa+gmDTVIKmq5exxBFDSB7kRe1/G5lBqYmKl0jrK1Jn959T0B4cGC/IRHhDLzXaq2wvUCwTqR1cVtV7SIVC4IZlCdRLwzseo6HPksAI4sBnZo4dPVAKBMCqzv4LaZFucc4KPaF3rCMyU6p70bvAtEoXaTM3P1V3hj+nxstX/8AgN4fKsYzwYJA5n5pef6zIs2/tyvsge8yjiAEG51/F65nUNF+OhIL09qZkebedZDc2FklLNu1icI4PGLjS0/6dBzzZTHT2eS0S/27lTpfrmNpFBQfGv3oDCoKHQUyJbNCiQGQIcKeEmEv3asRgRoo4adcB9oJ1sKoLaCEkna5civI/5kWKGKcDZlgAn8ybtLVm3IfyRVE18OsumDvM3jdb8YFJpdKNsg1QJ9yH9cBgtXg7MgnsTRpKZV71EhzqgDypwILFcOwzdxVJSAZncNpHuh24bmjywfPuK3qAqNPg2BTT1d98gPLnhCCRqzhLH9C553azKVYPSzCgAWRPsuBQiOpZTSueKXPyThWrw
 5MtXJp/R
 O2Yg0xljZLTxdb3iHS95OrkI81mBvl/Wrfb2bLzQ6/+160ry+l4RAvRuxydRl6fGapqyCpdWvD65Kqc2e8ZJxMd3gWCnaX85Z4Sd7H/fhiFQXfNfntnPxLv4gZaYtzie/Mx4D5HeGeVEMvsfSuxR/gtjcEsyjWjFEu0mwvDX5KEaYe7eNBaxcgJWS143vxnyZRHZ+oRp+xeGL0pbfVrKZbMXEUhrLjrRKZH5yLTDG9iT0m9h5emubtNByqZ9wZgzeQsx96sd3tDyYAPCA+23WdV8HBaPuL54RmCuzDAI+y6JQxV26ZRtVmpu5iNjFzR2QjtUUIyLDg6kkAFRUjht+0BdsRX42rr23sgWKZ9rV/7WiT5L8wldDUw6krhMJcSAN2BbOf7H85UDRvF7/tY0uNK5Lku7f+9WjGDQvPtWfn5DrHvzhRYYeYx7NyXpbE179EYjVmr4CEKPJrGZV0suzEyeB6WuM1BleNo8WZjyF3WGRqFXk7r2RXtU0CGACPlTWEyiEqGSxCzni1IM02eb+pLkVCii6Yr7z1lTDKw8EUeHsq13FOl4JI0TRzA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/11/26 8:09 PM, Muchun Song wrote:
> 
> 
>> On Dec 12, 2026, at 03:35, Heiko Carstens <hca@linux.ibm.com> wrote:
>>
>> On Fri, Dec 11, 2026 at 01:39:32PM +0800, Muchun Song wrote:
>>>> On Dec 11, 2026, at 11:58, Luiz Capitulino (Red Hat) <luiz.capitulino@linux.dev> wrote:
>>>>> Tested with 1M and 2G hugetlb pages, including boot-time cases, using
>>>>> mm selftests. Everything seems to work as expected.
>>>>> /sys/kernel/debug/kernel_page_tables also shows the expected 4k vmemmap
>>>>> mappings.
>>>>
>>>> I performed similar tests:
>>>>
>>>> - 1M run-time all mm selftests (HVO enabled & disabled)
>>>> - 2 GiB boot-time (Muchun's command-line) only ran hugetlb-mmap for this
>>>
>>> Thanks for your testing.
>>>
>>>>
>>>> All passed now, with the exception that I'm getting this new WARNING
>>>> even when HVO is disabled. It doesn't happen on mm-new w/o this series.
>>>
>>> The warning comes from patch 4 ("s390/vmemmap: Use the generic vmemmap
>>> population").
>>
>> ...
>>
>>> It is unrelated to HVO, which is why it also shows up with HVO
>>> disabled.
>>>
>>> Minimal fix is to restore the check in vmemmap_populate():
>>>
>>> int __meminit vmemmap_populate(unsigned long start, unsigned long end, int node,
>>>                                struct vmem_altmap *altmap)
>>> {
>>> +       /* The vmemmap area ends below the absolute lowcore. */
>>> +       if (WARN_ON_ONCE(end > __abs_lowcore))
>>> +               return -EINVAL;
>>> +
>>>
>>> This keeps populate and free in sync and restores the previous
>>> behavior (the out-of-range chunk is rejected at memremap time).
>>>
>>> Please note that this will still trigger a warning, now at memremap
>>> time instead of memunmap time.
>>
>> I believe this needs to be revisited when I'm back from vacation -
>> initially I though this would be just a trivial patch set, but.. :)
> 
> Never mind, it's already a pre-existing issue.
> 
> The diff below makes request_free_mem_region() and mhp_range_allowed()
> avoid or reject ranges above ident_map_size, so vmemmap_populate() and
> vmemmap_free() never see an out-of-range range.  It matches other
> architectures: riscv defines it as the vmemmap-covered range ("Needed
> to limit get_free_mem_region()"), and arm64/loongarch/x86 define it to
> their actual direct map limit.
> 
> I haven't tested it, but I think this should fix the issue. I don't have
> an S390 machine to test on.

I do :)

I applied your diff on top of this series and re-ran my tests. The
hmm-test WARNING is gone and my tests still pass.

Feel free to add my Tested-by to this patch and to Heiko series:

Tested-by: Luiz Capitulino (Red Hat) <luiz.capitulino@linux.dev>

> 
> diff --git a/arch/s390/include/asm/page.h b/arch/s390/include/asm/page.h
> index 56da819a79e6..b497d06351b1 100644
> --- a/arch/s390/include/asm/page.h
> +++ b/arch/s390/include/asm/page.h
> @@ -203,6 +203,12 @@ extern struct vm_layout vm_layout;
>   #endif
>   #define ident_map_size         vm_layout.identity_size
> 
> +/*
> + * The identity mapping and the vmemmap only cover ident_map_size.  This is
> + * the maximum physical address for which the kernel can create struct pages.
> + */
> +#define DIRECT_MAP_PHYSMEM_END (ident_map_size - 1)
> +
>   static inline unsigned long kaslr_offset(void)
>   {
>          return __kaslr_offset;
> 
>>
>> Thanks a lot to both of you for helping.
>> This is highly appreciated!
> 

