Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7656B606A321
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 12:11:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xca+j4ws
Received: by kanga.kvack.org (Postfix)
	id 8D0B06B05B2; Tue, 15 Dec 2026 07:11:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 881EE6B05B5; Tue, 15 Dec 2026 07:11:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 770446B05B6; Tue, 15 Dec 2026 07:11:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 4DFF26B05B2
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 07:11:15 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 003BC1A063E
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 12:11:14 +0000 (UTC)
X-FDA: 85546102068.10.34CCD02
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id 21FE920009
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 12:11:12 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Xca+j4ws;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797336673;
	b=LKyXdLF+CkKFZ+0mz6PiCTCM2jGekiJ9UE0m+OSyvPuVRkkRg69wL7lfNH/23UKL8QdyTs
	5Xc2DC3eaemHUUXal6pqT/drPxJqIHu6Zpol4vXCU6+5yumbW2No7LCFnbz6V/prHQy85h
	BwySkIzI3ZgHq3y//Eh4F1i9r5rNdig=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797336673;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WmCmJwQzYIng0WNvun60ISQDyeDMTXWH5nq+Vm/bed0=;
	b=bfSnOifiITVuxN3cUttxm30e0V8K10UwvpL2Ck8l1Pn742t2CJ4XISAxEtCk0ZMywbgB3Z
	xShT6m9EQcd+zELN4tYoXny0x4kqIbajODfexJWU0hsn9HJQDTnuyQFcQdty3EsGia+T8G
	8uXXSR/WQlTOx5PWALX/V1SGe28+4rg=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Xca+j4ws;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5BDB844E70;
	Tue, 15 Dec 2026 12:11:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8A251F00936;
	Tue, 15 Dec 2026 12:11:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797336672;
	bh=WmCmJwQzYIng0WNvun60ISQDyeDMTXWH5nq+Vm/bed0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Xca+j4wssWfWAdNDvuXkLc7MrwwNet2Eo+pPiJtoirCwdg7mkxYjyvBOUbkykBOFw
	 /+plrIcU1mjYsnC0l8MIV+/Rp/QZwqUUWtJ4L+007VJqWLYL5A9XcnyPPCmYGtcHIU
	 pszPEY1iEMvr77/IHWZBjN6VOrns5LYd0y2+0fcCpHd0ZQG1O1m00xaABgN2Pm5gDB
	 NqROZVByCt5xrzpvU64LlNQpcLqE0DEYtQTPmuVMGxClsgBbEwLim7KDWM4HCG1cqd
	 ZJd/IWm2A6QGzd++jugwRDWec+Q21lDzIbmPCbDpmxuJp3OazRMbCw+xFPadBZvdHC
	 vMv44CAYdDtqw==
Message-ID: <0e35f308-31e0-47fc-b2d2-45601d46209f@kernel.org>
Date: Tue, 15 Dec 2026 13:11:05 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] mm/memory: Use a level-agnostic TLB flush for arm64
 CoW faults
To: Dev Jain <dev.jain@arm.com>, Ryan Roberts <ryan.roberts@arm.com>,
 Linu Cherian <linu.cherian@arm.com>,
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
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <eb7e1ff8-c9e1-44c7-87e3-976ecbe333f1@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 21FE920009
X-Stat-Signature: crr8sbyiit64qqwycku5kjspq3u5zui6
X-Rspam-User:
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797336672-606713
X-HE-Meta: U2FsdGVkX19KjsjoyacreS0Hc9bT6b4bMGfmPORIdZqEQf3ILkJg7Lz95KYIsKQjGbDCRwQvjVjif5cu2TPVRZ+YOlvBGd/iC4x5DZjBGDmaiJx0BPfQTHpigXmeIXvWLrqniGP8XER1T+DPdwrZs+dvMMu3azSe7CCf3c7hmKm3CzsamNMZRufer8KLeziszBN/m9nZX9HZvx+0Igr4e7pJU9uPEINXmJt75lMG4L+D6LMWSTgz+EXUN5D1CKYoUhnWVnwD37Yid3zwkPGOPo3k12NWU80S2CTXEwNwlW6hjFinWNt6zph07d9e75pnmxdmrGXz0kYmxTXg/aho5QK7vaVc1R5nUk52UsRFytYyE4cN6HBb7CS9d9YDXhQJWHAzCHim2ZLJW9dBOVxlgkSAGZ1L/+VF5a6IgFWIqeZ3lKnYm4mv1H3wHaHp4Q6jWEECvcIcOtBbQlDxTsfWob2VKqt3t/tdPURq4EaYb5sEcrfT9N8RUgkMwcJ8k+tvPDXsM4/X+rHEaZb2FxR837k5gP6sDsD2UITg1wCMUa21XbeGhb48ZQA9BBzy6AY3xZagPXybLbvhcENjfOS+Pc+hHcM9c2NOu0XZOV8n8SbCOOaU91OUEfX1ic1DQGFp/sXVmsiaJLpj8eRQ1vDB1om9rcvB2GSTqpiYz5LyCv9WYv3Lblv92ssuTYBOaNPzDVpYI6NCf55mmLj3pe2Ee13mkY9BSOIcEv18nOOXQHFtQWmYD4NSTBjS1Rn4glc8JJHMHKtGySLOHZbJ4uNFRBrkmPMaCZVkyLKUVZvcYLsZ0KUEEbspN2GwniKjLgm8rAqlMJRd3IB+p+aLn83MSoFU7ERUOmDCuaL80eQFaDYk/hHdHZcZsOvbZF0DrcJtRjQqx8KlYxqOAv+Ac5pLOdBUthc8EuSlUPzmCrvBZFRebICylShlJmdlY+Ya/Dd1TaHVt8Ype3hOafMjkU5
 cb17OY1Z
 CXXIp++vBEToOFgR6IjdoDSDUlFU+xsJifc+6R9ySr9dpggw6xok1Jkl82Zy9Qf4mj6XsYYqc+Onyvf2XKio+7ck9FBbn4GATJqhTDnytAEKVtIn5yiou+LHr+OnvIimCXhaXtzoAGG9s2cO/LLImRWDbRXtezn6MVqEI93zw5+lyCHAFWliFLBnOdi0pFJq+ZYL+0mgNCxk8Jb38e0CMYJ/l7qgxL+rhXzaIGhPixJehkUlWaraA6ULm88UJPV7Wk5qf93ak8D/KgOlVyJjny6c1CEfP2Cyyj0A2tMOQGUjfxZPg7kgQH/sJ2gWH7OTkfkmd0Qy+6o7y0rtehRIRmzZMl0IMhIFLpsMtZ4OQL43e+dHLNw8U4HXAC3Se8+8raWFZNUv+XtknJZnfX80SIcRh/fCn6L92jj7YvH2t0+digjP+7g+/bp1Arh47TVHttzMdT8+BkWM675XUFRNGahBL4crsJ+MT7c3T24GG3xlThDs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 11:07, Dev Jain wrote:
> 
> 
> On 15/12/26 1:42 pm, Ryan Roberts wrote:
>> On 15/12/2026 06:56, Linu Cherian wrote:
>>> Commit a643a82e27ee ("mm: flush stale TLB entries before installing a CoW'ed folio")
>>> flushes pending TLB invalidations before installing a CoW folio, but
>>> uses flush_tlb_page. On arm64, that issues an invalidation with
>>> a level 3 TTL hint. This can go wrong if the old entry was at the L2
>>> level (block mapped).
>>>
>>> Use flush_tlb_page_any_level for this fault path, which defaults to
>>> flush_tlb_page for other architectures and flush_tlb_range for arm64.
>>
>> No; either flush_tlb_page() is correctly spec'ed for this job and arm64's
>> implementation is wrong, or it is incorrectly spec'ed for this job and we must
>> use flush_tlb_range() for all arches.
>>
>> I was the one who added the optimisation to the arm64 implementation. From the
>> generic docs at Documentation/core-api/cachetlb.rst:
>>
>>   4) ``void flush_tlb_page(struct vm_area_struct *vma, unsigned long addr)``
>>
>>         This time we need to remove the PAGE_SIZE sized translation from the
>>         TLB...
>>
>> So my interpretation is that we can only use flush_tlb_page() when we know the
>> TLB translation is PAGE_SIZE. In this case we have no idea what might have been
>> there previously because we dropped the PTL before flushing, so we have to use
>> flush_tlb_range().
>>
>> I vote for changing this to flush_tlb_range(). Alternatively, if others think
>> I've misinterpreted the spec, then we should improve the spec and fix
>> flush_tlb_page() to conform.
> 
> A PMD-sized pagecache folio can be mapped with a PMD-leaf when we read from a
> private-file mapping. A concurrent zap can come, then we write on this mapping,
> CoW will install a PTE mapped page.
> 
> So we should use flush_tlb_range().

That's not a scalable approach. What if we had PUD-sized folios, should we zap a
PUD range?

Simply because of a corner case scenario?

There must be a better way ;)

-- 
Cheers,

David

