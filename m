Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0B635606A687
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 12:17:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=QmahzzLU
Received: by kanga.kvack.org (Postfix)
	id D734F6B05B3; Tue, 15 Dec 2026 07:17:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D24676B05B4; Tue, 15 Dec 2026 07:17:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C61686B05B6; Tue, 15 Dec 2026 07:17:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 86D036B05B3
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 07:17:29 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id AF575A046D
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 12:17:28 +0000 (UTC)
X-FDA: 85546117776.05.F92AE3F
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf05.hostedemail.com (Postfix) with ESMTP id 9D1B710000A
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 12:17:26 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=QmahzzLU;
	spf=pass (imf05.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797337047;
	b=Ag2+Es+SRpBIkKtnIW6ZL1cVkL6UVmgTPqKm8h6y1LGIWemDuOgIfKgVE9ugrjiNDNq5uL
	ikaXLxDUYajxbs+SKFnYn2KuP3bBrD/6tBSwI0uN3WU6VDLOuzvd/tmahaoio3dLWSKRJO
	3JOlBkTBsqlZ358D8b2IaYrR4tsNhyQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797337047;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kDYqX0grEwV+mzaJHybJxWtd1zmrzb5+zR7GeEC6ryg=;
	b=y2DwzNM6GHEa1+DrSMhna84SGKcAsT4Bj59wJoys0EV8hTyRAFsmQHvf5YviakurN/++Dp
	kCBrAiCez4dvmy9/yyNj3Xfi2H3qW5gZthdkfOmAWIHAmgaVoBFUqQigCk2aKqtIRTGW82
	U4HaTBzs6M5eAArug0bU1soUS0v67oc=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=QmahzzLU;
	spf=pass (imf05.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id AE550497;
	Tue, 15 Dec 2026 04:17:22 -0800 (PST)
Received: from [10.164.19.72] (unknown [10.164.19.72])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 83F0D3F86F;
	Tue, 15 Dec 2026 04:17:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797337045; bh=RhVbq/AH2vIsTV7mkhy1Qu9OSVztljBBEt8ky5w0a7g=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=QmahzzLUnSGInfFFPOdcvIm6A30QVVtKWPfINM6bFuniFm316XhY3u1EPeX0YlIey
	 b1TKvEII0bFWKlv2xyaHko8gawDx+igALf1ocrt7A9R6UZxhrDisWEa9L7+904idcc
	 AGvimoVNJNu+RbQMDzHgUuaiUBJC9wMMzWEC/4lQ=
Message-ID: <1a52cbcb-38db-4776-aa15-2ed8db3c61d3@arm.com>
Date: Tue, 15 Dec 2026 17:47:17 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] mm/memory: Use a level-agnostic TLB flush for arm64
 CoW faults
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Ryan Roberts <ryan.roberts@arm.com>, Linu Cherian <linu.cherian@arm.com>,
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
 <eb7e1ff8-c9e1-44c7-87e3-976ecbe333f1@arm.com>
 <0e35f308-31e0-47fc-b2d2-45601d46209f@kernel.org>
Content-Language: en-US
From: Dev Jain <dev.jain@arm.com>
In-Reply-To: <0e35f308-31e0-47fc-b2d2-45601d46209f@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 9D1B710000A
X-Rspam-User:
X-Stat-Signature: jhdbouj4dhc6a9zmm43prm3f8d8hyxge
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797337046-826654
X-HE-Meta: U2FsdGVkX1/6hUcdQRGMfXDag0JVw1Eu+d0fZhHJ0KO6++p8JXpyMm5ObTVBqBm3nSfJ6+YAbj4q3aHQkdTWW65kJO5fzSvALN9VvAyqHvTWsI9kTl9UZ6kLC4MMFMA4iMAB518NMhEq5UDDdE35eOz93IJJrbnESk27rF0sHpUBRJ933P43ERfhmjbsqIXeJYJyeVNf3fJlf/aMbUu0qUL5P1gG4nCWVM+RX9ijFWXYdMiUem9FZWWxP1u0Eear0FXiNb/kWzm1oftDPNKAjuHDU6putL32gZb5DOEJa6bLdlWDCPPVKC7xEQtSZBwQCCeOxNDZn4Iw1WcAfnZNGUVsyaAv6vxBW3GOy5EmMsxwssSKJSCrQ2Gbi8pZujyLTzFhw3Up4ii/bls2kK6JRjgwzndDvx38RFBkqZoRdH+/22gu+1p6tAZ25MOyUBhB5lO8UWd4ULTiSl+1p+9SIWO5MipISPiyRuqz+CHqrTbM8lSRzrg86XP0VaIt5H2n/xWXS6BVb1IFzFJqV2IeFqxcESWKJQE1BxlXBdQrS81jLCUtwOZDtcMDJEexyu8ikjtRkO70oyWERMhlTgGYx23UNqVwBvk5ZcEn+8DwZnxZInBr5K6a2E2z5IYwQgnOYMjHSoOLx7qzUBW2JLConaNxhwkHw4qor6EbxtWBC5aOnYfzjayLCv7QKyb2N0N97fIq9wwbUNEGSbna0p2+Dro2ZLCHn+03rVzoB7DYhk3OE95lcUAXmt0cQhAkFlOLIkBs/tJAxAYSLqEsmGCoGnvQPFybxvBR4EKYPzq3QvULDenWurcLb+tzxaYBA+AcCPlnQzvDHu9v4shXVH+PWlrRSlFbVnZ4l/W4PvxDh7Itk0BBnNPg33LGQh6d7LxtifX+scFy14DNBvNIVME0hTY6n7az7uab3VI9Qt7249zjY2T+fGyL036encR9v4KUQtPZMYrafcXOZVrIbf9
 7B8vkgQ0
 Bb4T9OiSpCvqEHnrMu2fVoK0aJqF8WFZsPflYfwTovEb2KX6CbKdwkbn0T5HhJMBMgPKBh5w9fbxeaPFMi4ISKaQhOs1Wi9Jpu+CdRVCp/JTxejdFa7aId34XE+BJ80T4rNLfLQ0LsvGC1IIaXvipj/f4tYUr7vEnlJAJDK/xpFU/YkV7DrhqOioopaK1sdBUz5fQ3wDJ1OOKob2Co5OaF3Lkr0hhxQpSiUD1+VYx3S5qMEsoNDL8uzbsXd+4nTmCca+gnGQ5H3lUjERbs/NSONNGOcD34P62Uz8b6lRP55/O6u29hrSO/+n+wZsPiph13JEOAKiuR3WFMzk20OPVl/HuCPRHFgJ8sfGic9aQIbBefpEO8FJsaN7Zr/adSv5EwvNeSCulOOaVvKO6atOSwjkvMmrRpUn7ZhzxPDoZO2a1g749F3RqwaUE4vtnUCeFbQMlaaDyGpNSpz5Wx0lp6ig3RA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 15/12/26 5:41 pm, David Hildenbrand (Arm) wrote:
> On 12/15/26 11:07, Dev Jain wrote:
>>
>>
>> On 15/12/26 1:42 pm, Ryan Roberts wrote:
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
>>
>> A PMD-sized pagecache folio can be mapped with a PMD-leaf when we read from a
>> private-file mapping. A concurrent zap can come, then we write on this mapping,
>> CoW will install a PTE mapped page.
>>
>> So we should use flush_tlb_range().
> 
> That's not a scalable approach. What if we had PUD-sized folios, should we zap a
> PUD range?
> 
> Simply because of a corner case scenario?
> 
> There must be a better way ;)

We will still flush on a single page range. But without a TTL hint. I am not
sure what is the overhead of that.


> 


