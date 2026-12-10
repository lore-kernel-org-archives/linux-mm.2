Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 08B3C606A325
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 12:17:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jRqAfffp
Received: by kanga.kvack.org (Postfix)
	id 283066B07EF; Thu, 10 Dec 2026 07:17:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2335E6B07F1; Thu, 10 Dec 2026 07:17:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1496C6B07F2; Thu, 10 Dec 2026 07:17:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id DB4936B07EF
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:17:14 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id C0C441206B0
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:17:13 +0000 (UTC)
X-FDA: 85527973146.16.40277BE
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id E0F1E140006
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:17:11 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jRqAfffp;
	spf=pass (imf26.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796905032;
	b=1cLUv7H9ofmzmyjz0SZ6KV6KAaMdavnV6ZMuF8Wt9Y1MXYHYRLvjtp3+Kk4DR+cVt+v9Hd
	zokbjlyKXsvjKl7rInnZI+QjNxR1kpT9PAHlnhVhcemzV+nKIUSQ5K4LaIs6cc8NorKdhw
	NwJC11tRfxd8qfYljN2rf2Rn2hX0aA4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796905032;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=g1Uu3cNp0esQxQss0HGPJCh/n0ARp+v4WGp6szmXx5s=;
	b=DyuFh0RZ1lb8yxYT1gDjr1YaNKVgsmgTWOdtOq4vVLDniMdpEIfvSKkiNtlXIIGvtgJBZ6
	OcwHYw++K1srjhDiieb9dgcZKzHlkUQpgX7IzgLhpOgBYJZnC5U8riq2crVmOBj+FdLtKF
	Efd9L3a+ASNeRb1+RI/d7B41qVRbvQg=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jRqAfffp;
	spf=pass (imf26.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 27261448B0;
	Thu, 10 Dec 2026 12:17:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DAF9F1F0092B;
	Thu, 10 Dec 2026 12:17:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796905031;
	bh=g1Uu3cNp0esQxQss0HGPJCh/n0ARp+v4WGp6szmXx5s=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=jRqAfffpQAFrEA3Ip9CSF7UZ5p80PnGK9bAyKAUasr3rtrRuUb0Q+kxQtGDBqFRR0
	 14IOSIScrz+PhHGM+uHsd6EC24hMs1gmuZKkOLwfxacGcXrUBPW7hV46OtPk0CKDEc
	 09gP6B2yeORhn6qxiGnXXBPRwfXbCWJJooFxA6m9vGugFWNl7lxuVvQ/wrKHJ1ngW3
	 I0KP0aDow4ibhzUb4K4tE6zgFYdR5UoEF9Eut+Un4Z+as5rN6iUOfOcMVTSnymfs8h
	 ussKQS8Sa8fZY/2G70xW3h1nsT3V2zFmWhkkndjAQGkHCxR5lRqebw1ltDsoSICXev
	 ubDAOqoUA80fw==
Message-ID: <d47cc53c-781b-474f-aa23-ff4923c90c2d@kernel.org>
Date: Thu, 10 Dec 2026 13:17:05 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/7] mm/hugetlb_vmemmap: generalize the self-hosted
 vmemmap comment
To: Muchun Song <muchun.song@linux.dev>, Lance Yang <lance.yang@linux.dev>
Cc: Muchun Song <songmuchun@bytedance.com>, Mike Rapoport <rppt@kernel.org>,
 akpm@linux-foundation.org, osalvador@suse.de, Qi Zheng <qi.zheng@linux.dev>,
 linux-mm@kvack.org
References: <20261209113010.86993-2-songmuchun@bytedance.com>
 <20261210090015.7699-1-lance.yang@linux.dev>
 <B7C4EA8B-9235-471D-9FE8-28C933F44388@linux.dev>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <B7C4EA8B-9235-471D-9FE8-28C933F44388@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: E0F1E140006
X-Rspam-User:
X-Stat-Signature: w8qg5dea8koucd5drkjfh6p8gmukqh7d
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796905031-935016
X-HE-Meta: U2FsdGVkX18UCkNfWFMf12pxRJ1o0qtcfBg3Nec2x2GXxB8wHa5d8TzyAjtSrMKtU5tFXaJSaM5Mxkaz0gdg1AM4nC4tmgFijNGZdezxeui/wPhIAx2K/UWbxd/anIWE7iGN4vIHafWyFYYqh/BLYaCjU7Oaugf5E1CZhdGvjVcDQP3N68wHBhdxBQ42ktDE9P2Eo2tsRxQSr3GEmdLGAk9rj9iTbq7JybJCxVMWS4ISs59gxXzL/KLwmj4ZOaBjIZGMIFKxvnxWlMb6gomn0nybQ9N4A6mXO1uvKC1DMImG3RfCEZCdawjVt5uTWLHeYH2VvkOzcZ5Tb278evXyB0MjgHzAMHIKJIyeRqDZW/TO3TBSyhcMan7LEPM130w/9uiygSjvEhnrIbVUmAKJfLKZu5XqqBj1YqmM2j7BBcSu5+XhPf8zSHY7ij7IjSwMLnN7yM2Zqdtw55b17kx+XjaHbT+Ym75IuJONg1Jm+wnpSazBQg+ZwgpZ6peMhcQLVgHnuJwHJ9CYBHnBNBvFublvUpTybDfmQSWNA3f441PBIouhz4vc5pMxdDsqNgwXvR27sSFPIzh2fsCP4DZwYpOhVAlprVFPwsV3MdMxOBfRhmDPY6GCzbK4zfeKecoXNneWWkABLKMATW3fAx8XQkJDmSY/Qr74ZeyVs7JUTCJ7AmYt8aoSFiUWwQj+1mXlL3DtyVka+obOblmaz3Q0AUGAkmj1wmP9AQLhqfK3nIPQ5q7Z9CV0niGwzw1OnIuSBSC0ckoDcvUVxyY0TIWRmp3yNqPSm5FlyjGWJTxa1xHuBjr86W/Na8c+MADtAYQhK49+ujtJXe+97zOAEChAIOeCyILpjHH9JoWkW1fXWc2wEfAChMozLzfbrL0uz5LxUjhYTbQ9qc27TYFWakpgJVjvNb1GNu6wkKIx/dY4M2NnEdnlO12m98qM/houa1ydNmU6PIhrsVELKhnlppP
 9pF6VZo0
 UZ4hFSkZLlauAlmxo34QCCgoIKgAbtNnADOeiPtjVLMen+YMe0ghoqLJiQ7u8clyNwjnRCrIrTL/pEZgaDHiR+nvNCLOKJDtjJ4irK91qCWIDd/XTBMq+9oK7YEvElX0x/XubgF3Ma0h6FHOUDYZRtcNgMNvoR+KIGf5vn3ghLJQ5KJRJKEgG/3mzZo+BU5vy+rbNGXFyQ/4aMdQtTaHc/wpzdwLfKST95WNm+AeoJduRBIpFKkUNhxsAbc6rEzzII0rFt0pI2nCbMTDlW5ADFsLmIQyJhWrfW90RObu3fyYGdghG6LKdPELQEvddI6+ii+eO9J2ZPyQ+T40pO/ggfcaXs3K2n3P/gLBpns44RooU5DBYfVnGKmwJWDk51h8egtD0YcAU0zj08SXBMBMBfq5yYXokLgk7z+OB8JRgcMzi1Zu8Xy2Vw+bfKULK+ibceQr1MEpkwbI+uU19lK5QQSb/LtaecU7l121O47JHUZSZL2iXI1BQXme8LUPEpWAjwee5whdHDdGJvuNa1vibOd3wyKwOD9CI7x4cupf9NTpK6uYfn207dsQXlqt+t9CQ+uxxCYXfB7hkxm0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 10:22, Muchun Song wrote:
> 
> 
>> On Dec 10, 2026, at 17:00, Lance Yang <lance.yang@linux.dev> wrote:
>>
>>
>> On Wed, Dec 09, 2026 at 07:30:03PM +0800, Muchun Song wrote:
>>> The self-hosted vmemmap check is based on the natural alignment of a
>>> large folio and the placement of vmemmap pages at the start of a
>>> memmap-on-memory region. Neither property is specific to HugeTLB.
>>>
>>> Update the comment to describe the alignment requirement in terms of
>>> large folios.
>>>
>>> No functional change.
>>>
>>> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
>>> ---
>>> mm/hugetlb_vmemmap.c | 10 +++++-----
>>> 1 file changed, 5 insertions(+), 5 deletions(-)
>>>
>>> diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
>>> index b3d0a5c0127a..9eda9d8f91af 100644
>>> --- a/mm/hugetlb_vmemmap.c
>>> +++ b/mm/hugetlb_vmemmap.c
>>> @@ -109,11 +109,11 @@ static int vmemmap_pmd_entry(pmd_t *pmd, unsigned long addr,
>>> 	spin_lock(&init_mm.page_table_lock);
>>> 	head = pmd_leaf(*pmd) ? pmd_page(*pmd) : NULL;
>>> 	/*
>>> -	 * Due to HugeTLB alignment requirements and the vmemmap
>>> -	 * pages being at the start of the hotplugged memory
>>> -	 * region in memory_hotplug.memmap_on_memory case. Checking
>>> -	 * the vmemmap page associated with the first vmemmap page
>>> -	 * if it is self-hosted is sufficient.
>>> +	 * Due to the natural alignment requirements of large folios and the
>>> +	 * vmemmap pages being at the start of the hotplugged memory region
>>> +	 * in memory_hotplug.memmap_on_memory case. Checking the vmemmap page
>>> +	 * associated with the first vmemmap page if it is self-hosted is
>>> +	 * sufficient.
>>
>> Maybe this reads a bit better?
> 
> I'm fine with this change.

Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>

-- 
Cheers,

David

