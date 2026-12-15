Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 71D77606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 14:06:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=f4t244YR
Received: by kanga.kvack.org (Postfix)
	id 84FF16B05BF; Tue, 15 Dec 2026 09:06:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8012C6B05C0; Tue, 15 Dec 2026 09:06:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 716246B05C1; Tue, 15 Dec 2026 09:06:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 510146B05BF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 09:06:09 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id DFB771A06D6
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 14:06:08 +0000 (UTC)
X-FDA: 85546391616.28.DAD6F85
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf26.hostedemail.com (Postfix) with ESMTP id AB639140003
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 14:06:06 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=f4t244YR;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf26.hostedemail.com: domain of ryan.roberts@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=ryan.roberts@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797343567;
	b=q9U7pOSmOiQWbdMaVgCF3hrzr8vYdm92/l0dQEgyjurkNWp+1qVy2tXbMbOdfOffHXAs8i
	H7n2NlBRx637XWrRcAGqFVfxYedRTCZp+OAcbWCjBW8VE3K0lxyFmiJvbTfxTmLqV9f40A
	0zY0xm34SkxkZHFmZ1XIU+8YmerpaVM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797343567;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uDlnPfSzFlFZk8NtQ7t1drnD0s/j0qp+G9vq3ELQR2w=;
	b=wT8w956VklhSMMFuSMw/gjP5ktSBM9gc6rYzYHVaiEU2aOiIiuRifHRRpriP5kUAlcraBi
	v9bRqufkh8GeHvjjhZLi7zvIvFFblxvu4tcBQMwKOS4QYCTSaT91iCARpBpfHZmZxh56Tx
	LLM/HhpRTiyY2zbh5D0VLONioVpNdyo=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=f4t244YR;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf26.hostedemail.com: domain of ryan.roberts@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=ryan.roberts@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id CB64A497;
	Tue, 15 Dec 2026 06:06:02 -0800 (PST)
Received: from [10.0.138.98] (LRYFGMQP07.cambridge.arm.com [10.0.138.98])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id A1B8A3F628;
	Tue, 15 Dec 2026 06:06:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797343565; bh=vsJLYauaUJT6JdeZgSwTgrLEmzkHXlIIJXs8mBt6gfI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=f4t244YRAThZzvpsou01EbuzscV4m/bAQipJlZHZ8EEFnC9UdZ9k7Z8Oowxm6AvOQ
	 W6MILNUVbBcDzMITT3qyvYRyI+nmoeyvriTrRsj8/29/nSj3OkemO/U2goGhDlGH89
	 p1btQ4lc4f6W6/eRhIR9qAtxeoNkqDHNt/UKeyho=
Message-ID: <93e2a779-e525-4b67-ab3c-265ee3069a89@arm.com>
Date: Tue, 15 Dec 2026 14:06:01 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] mm/memory: Use a level-agnostic TLB flush for arm64
 CoW faults
To: "David Hildenbrand (Arm)" <david@kernel.org>, Dev Jain
 <dev.jain@arm.com>, Linu Cherian <linu.cherian@arm.com>,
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
From: Ryan Roberts <ryan.roberts@arm.com>
Content-Language: en-GB
In-Reply-To: <0e35f308-31e0-47fc-b2d2-45601d46209f@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: fze18zh7xw8swc13rbcuyfdhqafrx68e
X-Rspamd-Queue-Id: AB639140003
X-HE-Tag: 1797343566-684112
X-HE-Meta: U2FsdGVkX18Fv8X2qSOPO66LGvvNRApxDd84vgCplsk6y9HSHmjMbiR5RsAH7ICFzw+Vtvw+U2oR4qbucaBTdqe8EnS+GzKO0hRUktASdfSvZvN9fS+cWSzSbHXEs8JFth4+YBXeVUXMvB9p16VE3l3+/simI4YU3F4wgR4luN/rEooYO+UFrTY5lGbUtLDHXvN5aTGchMIuOCjDybrtk1EH9CMR7SRXVP204BChuKHJ3sR26Vu7TJIPnqSoNuZ5C9Ce+Jumtw2A/+/RrQthypxi95SM1okqA5dfUjcoHZcio52ZSJ4QrImBdVKBQ8h1xmGDW1ngbVkzvUAsxoo6HGZGD9847ChIX61MpymMbTNg+Juz9hRdRz9MmBBCPtO4+HKXEk9yom6ZfFqtgGaG5Y7mk13eS2sSOXA9172/iLZ0uSj0vmDG/aeZI1FUBuHnpJzmq8268dr/ugULuJ0P4dJxcr5FQWhAyQxGlWKVHKKW6HAjdwHRT04eDYmVUMvroek143Zi9Xp6tiuu+95KW3r7Xtn/peuRCsJbFWBBFNgraRQVMH5fadtYLeaNjWl36AdmhwyWR+6HyJvaWrpPEBLbyHWgW7jVV/F4/fj/Zhjbw9aKyw2x2xT/ddT3NAw8KCj2GZnfS3kO26m1mbodCXZjfAv4M2t2WxdLo4M6Nv4G231tdj/5rExEonx3lJ+YHuCSQoDd9/WQU2iOtUP7P7XLZtz9jKyf6osuasMy4awPyePUnMjUh036NUwv/oumDmVxxYB6fRuzJs618li4vyK0wctfwv27VVImEm+afgClDUxgwnL/QqAOjcclAwUW3Q14yw9cp/BUlyMEUrKVf2vGKUOnDc8FuDmc+9017AfPH7CxV6dE9Hu1BCeQ4CIzUSbB1H45i1ttscQUFIXJgCL65ezsz6djVdeH3q9mum/PRq0MLlO3rLSLbU/LyrIaKC8PMh3bN4rf5t6L9zA
 0srzqA0b
 v+pl2LSmnfh7878Edmwa1E6sb16B+U0Th/Ya5Lr5r5KjCfMCUFrNiT1ViaAAuUSdxygajlcDq5aYjWlqkNPJP0vkgEtuG0VoaUlGrxa7EpGBTOfDjqYCQPS3xL7pNrOc55ay61gMBEAE0emYJHeNtZeCLa8TDU3niANTQmWywyxVbjw9HH654efTUMr00jIGARCy4/BsOQCXK97fV/lhjZzll750+66tbLLxY2cbsCn/tnbVFvKO265zDX6TENDdtWwZXdqppqpqweQCVJ1w54RIXWWl8oCxu9rD2w232mFVDDVsPfCmN3WQgOd/mTzG6mCItwPUfiiTxfEfsWNA4RjX+KRq89lsJvJ22CAoKYsiUBxIUOjv6lXre+f+qK4bzWBvDKx52J/Vp5iR8l7oxTjZP4HnXDotEkQnwMtfyBLr2JAqMd5+a0Xkz1SkYhmHPH+TV+WaCIEoDXD7rM0QblbcgYw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 15/12/2026 12:11, David Hildenbrand (Arm) wrote:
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

I'm not suggesting the range has to cover the entire PMD/PUD. You only need to
specify the PAGE_SIZE range, because that's the only bit you need to guarantee
to clear:

flush_tlb_range() spec:
  ...after running, there will be no entries in the TLB for 'mm' for virtual
  addresses in the range 'start' to 'end-1'...

flush_tlb_page() spec:
  This time we need to remove the PAGE_SIZE sized translation from the TLB.

I've optimised the arm64 implementation of flush_tlb_page() on the basis that it
only needs to target PAGE_SIZE translations, and is therefore different from
flush_tlb_range(addr, PAGE_SIZE), which invalidates translations of any size
that intersect the page sized region.

