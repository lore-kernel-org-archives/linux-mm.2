Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 64A1F606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 14:35:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=K7nEd8XN
Received: by kanga.kvack.org (Postfix)
	id F0BF96B0866; Thu, 10 Dec 2026 09:35:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EE3316B0867; Thu, 10 Dec 2026 09:35:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E20B46B0868; Thu, 10 Dec 2026 09:35:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id BC3056B0866
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:35:18 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 22DAD16073E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 14:35:18 +0000 (UTC)
X-FDA: 85528321116.14.2A3D5F9
Received: from mta0.migadu.com (out-5.mta0.migadu.com [91.218.175.5])
	by imf24.hostedemail.com (Postfix) with ESMTP id CCDA2180010
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 14:35:15 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=K7nEd8XN;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf24.hostedemail.com: domain of luiz.capitulino@linux.dev designates 91.218.175.5 as permitted sender) smtp.mailfrom=luiz.capitulino@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796913316;
	b=6XtbSVYg1F2WNmpBeqrRQ1En2b+pn6nIS2MZtaeSdOQmzGM3NK+a3MT9cmZZMhArS9ZOMX
	yCzYOxXlgzF+sBXPKGFfvAvuYl5yZexScNj3mJmJUFmvtAekWlGqZ6OVIiLbmPMSaylBEn
	YciPftAyQB+dfDRu9EIbY5t/eniNFs4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796913316;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tmPV0+pGy0s2Nb/H9rtV3Pqov1b3b9Q3ZGah2XbXnl0=;
	b=Ah/YuKsM2pHaEXquQCGsUE+D+clR1QK0WPx1IQnpgWMwvLZNcfgAhVMNSyGm4BnPiGRXCZ
	rcigWKfsa9BgtwNiDVRbaCEwY6+Nb6LgRx2m6cN1V2FOYLupBfgam5rFI6UL4COZreYkA7
	BcUyWmLiwK7PML+/RNr1hl2Usde/Koc=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=K7nEd8XN;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf24.hostedemail.com: domain of luiz.capitulino@linux.dev designates 91.218.175.5 as permitted sender) smtp.mailfrom=luiz.capitulino@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=+SQ36XyPm9oKIpCvIryq7HZ0+8kjsCSuHmx6IdFVfDQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796913314; v=1; x=1797518114;
 b=K7nEd8XNgAwNB8JQOETJ273BsQuhR9BkAHqtP5cydR9P/4xuUrXpzDRQbCyY0tw7LpSOX0Xl
 dVpClGPBrm/xG/X/f4CrHvZfcEOEn/fA3RQi0TdOt88BAEj2vYXLvCGFee2fGZ0AB9ROTB0Zyty
 WTNKIqF3r2d1yuEInIUWtrcE=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 7c4bf05960516d10;
	Thu, 10 Dec 2026 14:35:12 +0000
X-Mizu-Trace-ID: 7c4bf05960516d10
X-Migadu-Flow: FLOW_OUT
Message-ID: <5498601d-f443-47c3-83fa-76fd54e6c362@linux.dev>
Date: Thu, 10 Dec 2026 09:35:05 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/3] mm/hugetlb_vmemmap: page table replacement hooks /
 re-enable HVO on s390
To: Muchun Song <muchun.song@linux.dev>
Cc: Heiko Carstens <hca@linux.ibm.com>,
 Andrew Morton <akpm@linux-foundation.org>, Oscar Salvador
 <osalvador@suse.de>, David Hildenbrand <david@kernel.org>,
 Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev
 <agordeev@linux.ibm.com>, Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
 "Liam R . Howlett" <liam@infradead.org>, Vlastimil Babka
 <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org,
 linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261208133219.1559914-1-hca@linux.ibm.com>
 <0dcbc890-80d7-4bc0-9755-97edb0b5d0f4@linux.dev>
 <0A19EE45-36B9-49B4-9040-70049C7286C5@linux.dev>
 <deef034e-c3d7-4e61-8c06-61f1d0dae6a4@linux.dev>
 <2BF29C19-1EA1-4C90-90AD-7861494F29CA@linux.dev>
Content-Language: en-US
From: "Luiz Capitulino (Red Hat)" <luiz.capitulino@linux.dev>
In-Reply-To: <2BF29C19-1EA1-4C90-90AD-7861494F29CA@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Stat-Signature: ggi9af3117ris8wzjbu8qz1nhb18tio6
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: CCDA2180010
X-Rspamd-Server: rspam07
X-HE-Tag: 1796913315-692095
X-HE-Meta: U2FsdGVkX1/FGUybl2MVKERAZuup0F4gXdpsioJghYHR/++r+i1sKsiI+kJ6BWvEh0c5eKqpO6w1tJhtSQx86HjsAZCjFd8JPDkQu+TsPRMpLCfeqLzGiZfbprH+bg2mb7JOO3oC8EYAzCX1pb98mW8jaxqT3sFEmPu0FLbFA/vQFagwqVszjuLuvytRCSweMj21l6ESmgg8PCLaBwiLt44gxb+oLyLWXLoFfIZ2eXj3+9AHOmdTP0js6Y7ICMrKW4ZOoE/7m1rT84A0G85qLVj9C4tOZtYw5NRs+kIEljBTytm9vdyJywMfQqvWAhcT7fac/e88U8CDsrCbTAsb4Gg12Y5V1roxr5riZB00uVaIa+P/odSH/ANTzSvk3t/lXwqeaQf08Htt7p9oYaTGdyGFviDW+ARf7mL2f3t+cByrkr/RZhYyFNsEtKqU0zgPAnMZ68GwhWav/cwy1lYNgAqaaNWckUEMkHBcYbFXXa9+BNIgOZlPCxYuQhdYIW+exQ2M4B6E8+j5X6LLoMBRsRaBWJMabWrMQUvac5JjtT6rZl/CRE+pcomwTJwI63iVZu2zV1GIznaQRtZl+RPxgBdKIpM0y4qr0VeIU43i5Akjr819FFJ8qZWSJWiPGxQ2FOcyqHkwzkw4m12vmDTFH7yEjNORsYuPf4DyOhIp9KxPCc3C0gVCCnrwlbcM4TxQwDntCEk9LBpW9j2VCIL8OrqGOGieodnLDEVFd11gf1o08aevc5coF1OInfsLfFQWKoO7eaMulcN7V1R092OhRvbUuPXfKATAyXKvb1pEWRwbiQWvTop6APpsGnhzwhNSjhfean44PIyi44q7eTRy22uJ1h1RlKhQyi3rnopKAcgy6u6McbI2s7VhCoyTtIHgPxbwJZUKOxj2o8u67U3mb1XD0b0TwgRVlX+5cfmj6PlaVrNZKywker9oFs3ftAm+qeghZfnB3D/jHN7I0uI
 RbQAtuc0
 lzfC7c6lUw1x3uZ2QFf+JHnT1vYL3tFBAgyxFDkiSG4okFG5QaWGHJNbOX05QUDStkUtldZlkHA7FOSHH/81GhZVq+TI5ElsDjeA0GdRDaglouEXIxssWcj9+WE6O3bdneTkq7el5QMpc7K/mIiu+Drrb2z84amFnO9ltLBkISzcWKQY5+7sFihAS8Ud7/2OJUmaqDSaODsGKJF96gJTAulfDXuPM9qduuRpx/fMpdAyh5J+2fntDibqhZ+4c283eLg/HuF0GUPoN5sdMvkpQ8zmdXkmN+/vDyTr1QniYkeNqNQzH7S3ExLonRUy0D1y/RtE/bqCpcd23qOU6B6//4IVWEK+AjtD73aal/UpAf5qXlAZWJKHxjM5bdz/TJswuGAFsK0tH8UWTeUBBbFjsHxiKv9W/RZePRpwTQNLRLMIEsqKaKpXGX2aEX7llpi/Yk0xYlQxD15T6P1m9UL79z5VGkYhu8IrHwvf/bTMqSyVyTx6VLezl5t0hj2+MGAV6J1XUvdelydJinBhq03Jt8+AAPgdoz3zGv9Q1
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/10/26 12:09 AM, Muchun Song wrote:
> 
> 
>> On Dec 10, 2026, at 12:00, Luiz Capitulino (Red Hat) <luiz.capitulino@linux.dev> wrote:
>>
>>
>>
>> On 12/9/26 9:27 PM, Muchun Song wrote:
>>>> On Dec 10, 2026, at 09:54, Luiz Capitulino (Red Hat) <luiz.capitulino@linux.dev> wrote:
>>>>
>>>>
>>>>
>>>> On 12/8/26 8:32 AM, Heiko Carstens wrote:
>>>>> Commit 64e2f60f355e ("s390: Disable ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP")
>>>>> disabled HugeTLB Vmemmap Optimization (HVO) on s390 because the generic
>>>>> HVO code performs live valid-to-valid kernel page table entry replacements
>>>>> using plain stores via pmd_populate_kernel() and set_pte_at().
>>>>> On s390, modifying a live valid translation entry directly into another
>>>>> valid entry via plain stores violates architecture rules and leads to
>>>>> stale TLB entries, translation errors, and crashes.
>>>>> This series introduces overridable architecture hooks for live page table
>>>>> replacements in the generic HVO code, reuses the existing set_memory()
>>>>> primitives for s390 kernel page table updates, and re-enables HVO.
>>>>> Side note: the second patch is identical (except for context diff) to
>>>>> [1], since it is also required for other page table updates in kernel
>>>>> address space.
>>>>
>>>> It seems you might need to do changes according to Muchun's review, but
>>>> I went ahead and did some testing given the work we did for
>>>> 64e2f60f355e.
>>>>
>>>> I tested the following on a small s390 KVM guest:
>>>>
>>>> - MM selftests with HVO disabled
>>>> - MM selftests with HVO enabled
>>>> - Ran hugetlb-mmap against a single 2 GiB and HVO enabled
>>>>
>>>> The original reproducer for 64e2f60f355e was running the hugetlb
>>>> selftests with HVO enabled in a similar guest so that's covered.
>>>>
>>>> All tests passed. I'm getting the WARNINGs below while running selftests but
>>>> this is also reproducible without your patches so:
>>>>
>>>> Tested-by: Luiz Capitulino (Red Hat) <luiz.capitulino@linux.dev>
>>> I guess you only test HVO at runtime, right?
>>
>> You're right.
>>
>>> What if you configure
>>> hugetlb_free_vmemmap=on hugepagesz=2G hugepages=1
>>> in the cmdline? Did you test this scenario?
>>
>> I hadn't test it. I see the Sashiko review now. So, I tried this now and
>> voila:
> 
> I have a few local commits to convert S390 to use the generic vmemmap population
> path. This might solve the problem. Would you be willing to help test it?

Always :)

But due to other priorities this may take some days.

> 
> Thanks.
> 
>>
>> [    0.272986] CPU: 0 UID: 0 PID: 1 Comm: swapper/0 Not tainted 7.4.0-rc6.hvo+ #4 PREEMPT(full)
>> [    0.272989] Hardware name: IBM 3931 LA1 400 (KVM/Linux)
>> [    0.272991] Krnl PSW : 0704c00180000000 00000308a2fad132 (__hugetlb_vmemmap_optimize_folios+0xd2/0x200)
>> [    0.272997]            R:0 T:1 IO:1 EX:1 Key:0 M:1 W:0 P:0 AS:3 CC:0 PM:0 RI:0 EA:3
>> [    0.273000] Krnl GPRS: 0000000000000001 0000000000000000 0000000000000000 00000308a3f4e920
>> [    0.273002]            c010fff03e9be350 ffffffffffffff00 0000030800000040 0000000000000001
>> [    0.273004]            0000027e00000002 00000288a2a03c20 00000308a42f4b08 c010fff03e9be348
>> [    0.273005]            00000000802a9600 00000308a4022270 00000308a2fad114 00000288a2a03a78
>> [    0.273010] Krnl Code:
>> [    0.273014]            00000308a2fad120: e3b04ff8ff71 lay %r11,-8(%r4)
>> [    0.273016]            00000308a2fad126: ec9400298064 cgrj %r9,%r4,8,00000308a2fad178
>> [    0.273018]            00000308a2fad12c: ec78ffd2007c cgij %r7,0,8,00000308a2fad0d0
>> [    0.273020]   PGM+PSW >00000308a2fad132: 9110b02f     tm 47(%r11),16
>> [    0.273022]            00000308a2fad136: a7e4ffcd     brc 14,00000308a2fad0d0
>> [    0.273024]            00000308a2fad13a: 5810a020     l %r1,32(%r10)
>> [    0.273026]            00000308a2fad13e: e300b0000004 lg %r0,0(%r11)
>> [    0.273028]            00000308a2fad144: eb56100000df sllk %r5,%r6,0(%r1)
>> [    0.273029] Call Trace:
>> [    0.273030]  [<00000308a2fad132>] __hugetlb_vmemmap_optimize_folios+0xd2/0x200
>> [    0.273033] ([<00000308a2fad114>] __hugetlb_vmemmap_optimize_folios+0xb4/0x200)
>> [    0.273036]  [<00000308a404ceea>] prep_and_add_bootmem_folios+0x2a/0x190
>> [    0.273041]  [<00000308a404dc90>] gather_bootmem_prealloc_node+0x2a0/0x2c8
>> [    0.273044]  [<00000308a404dcea>] gather_bootmem_prealloc_parallel+0x32/0x50
>> [    0.273047]  [<00000308a4043da4>] padata_do_multithreaded+0xac/0x490
>> [    0.273050]  [<00000308a404e904>] hugetlb_bootmem_struct_page_init+0xa4/0xc8
>> [    0.273053]  [<00000308a40472ca>] page_alloc_init_late+0x22/0x328
>> [    0.273055]  [<00000308a4024cbc>] kernel_init_freeable+0x194/0x228
>> [    0.273059]  [<00000308a38208b4>] kernel_init+0x34/0x180
>> [    0.273063]  [<00000308a2b784f8>] __ret_from_fork+0x48/0x1c0
>> [    0.273068]  [<00000308a382dad2>] ret_from_fork+0xa/0x30
>> [    0.273070] Last Breaking-Event-Address:
>> [    0.273071]  [<00000308a2facc26>] vmemmap_remap_range+0x96/0x110
>> [    0.273075] Kernel panic - not syncing: Fatal exception: panic_on_oops
> 

