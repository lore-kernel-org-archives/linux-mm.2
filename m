Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 79EFD606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 09:17:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=bXsvqQeC
Received: by kanga.kvack.org (Postfix)
	id 749526B0640; Wed,  2 Dec 2026 04:17:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 720156B0641; Wed,  2 Dec 2026 04:17:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 65C8B6B0642; Wed,  2 Dec 2026 04:17:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 440926B0640
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:17:37 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id CF8C6A7535
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:17:36 +0000 (UTC)
X-FDA: 85498490112.17.FEC75A3
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf13.hostedemail.com (Postfix) with ESMTP id E0B9420004
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:17:34 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=bXsvqQeC;
	spf=pass (imf13.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796203055;
	b=DULQEIhavgLFb00bXzr94mfIiA21fbsj600JsVw+7GNXxEiyve0qXWuVMHhmZ0oCQ6Cmrt
	qFD7mfWkFV801nHbUoV8ZM1cKklEAkZ5WXzfIRq5TH4TxoiUqX0FzAYHbD18NKvXWf6qCU
	uWKifmTSNgaAUYoiFgHKOp5q/7RNyoY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796203055;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OdXQloqqvPa0w0gusqPaqI4xHe37SX7C/COTaTDIawE=;
	b=03E+FsVCHTH94IDJMcTmXVla3ESdcUCw1msqjUN7QbP4foYC2V+KpvO3KxoZGAL70tF+yD
	k8Qkr+GgwS4sDDNWuvUOZdVfU2CtR3ISqKO5lvhUE7NMSLISiGvm7LvlodeNLrSc/tL5ik
	SjNHbuUtwQUtTx4wJoqQ8/4znI76oaQ=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=bXsvqQeC;
	spf=pass (imf13.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id EB2D71682;
	Wed,  2 Dec 2026 01:17:30 -0800 (PST)
Received: from [10.164.19.62] (unknown [10.164.19.62])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 6FFE53F7D8;
	Wed,  2 Dec 2026 01:17:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796203053; bh=RWXrai9HPxKI9uFtz0fdar97Jj21kf3F+jlUYf9Pxks=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=bXsvqQeCog5SealYE9R6AHESqSMlw569FGcVSD/tL3QlTAfjVpcAAhx/dSLfqVr6s
	 MV/i/uP7xKN7g1DGKZSKAhSo83AEalg51cXkuA9veEBcgTdq4nvQbrrY26ua7t350/
	 3XT58/7taNNplB7yHrR3iYZpWY0+VNqB5WJngR7Q=
Message-ID: <1343536f-86ec-48f2-a136-895d306fc07d@arm.com>
Date: Wed, 2 Dec 2026 14:47:24 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 5/8] mm/internal: rename swap offset helpers to
 softleaf offset
To: "David Hildenbrand (Arm)" <david@kernel.org>, ljs@kernel.org,
 akpm@linux-foundation.org, hughd@google.com, chrisl@kernel.org,
 kasong@tencent.com
Cc: riel@surriel.com, liam@infradead.org, vbabka@kernel.org,
 harry@kernel.org, jannh@google.com, lance.yang@linux.dev,
 baolin.wang@linux.alibaba.com, shikemeng@huaweicloud.com, nphamcs@gmail.com,
 baoquan.he@linux.dev, baohua@kernel.org, youngjun.park@lge.com,
 linux-mm@kvack.org, rppt@kernel.org, surenb@google.com, mhocko@suse.com,
 pfalcato@suse.de, ryan.roberts@arm.com, anshuman.khandual@arm.com
References: <20261123053543.295467-1-dev.jain@arm.com>
 <20261123053543.295467-6-dev.jain@arm.com>
 <c0b75d88-3559-4a0f-957c-dd9d8748d176@kernel.org>
Content-Language: en-US
From: Dev Jain <dev.jain@arm.com>
In-Reply-To: <c0b75d88-3559-4a0f-957c-dd9d8748d176@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: E0B9420004
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Stat-Signature: 8gsictq68a558mrettgpbiwucyzdb63e
X-HE-Tag: 1796203054-368036
X-HE-Meta: U2FsdGVkX1/CXs2Jeetou9Lez15sz3FwFprQDhR4t2yBhcpxg83qgA+vQA0zlQFUCxJa3t6vm9fvshcxi+6uLA7ofCFJeM4jnAMDYUUvwBWtMP8QBYkd2yWWI2hKbYs7c7Ewr0pWefEv20pu4qKEgIyQ/Espk7YYHjmcElo4rGqAmsOXXh6ZpOG2SyngeWkyjQxuQS/vRMm5ORqOlWtKC0lgh+WaAqeBEhRv5Lkr1ObuV6eJcficEL7RBvmHWVDGg9OdHYjlzcjKKjMjSrpcFh8P/JBS/ynMPf3hqZxpTgh2Dvm7IYsFzId/2eMriJhll7GKGZKJr0A3LHLVbeHvr0phe8/ooTPQVepAmUE7KZ2TWH42VGtL/oXrNDiU2Rdw1CFjiL09biaXVeJc1JZZYRMky0etEFo+4w0YJPx2EfM9OgCjx3VgYoPy9bzT/ZWb26HAUVi8xUSrQOWTwo5ZuiKzVl7FUTm85drX8CmaoUbDVKY1W4G/LQYBWtE2upIUYjjlpLUqPDM6OQj7uXExL3nbEh0gjQc6kOz2k9Gg9a+yCfId1BrW2gLA3GHJbSNJ7mnEvhv9+LqceSRwJeXt7x3UMHK60Qd4uoMM87HpynQpDhLTn8lwVLe6dK+luXJYO2k4icNHeoMMG3SXh3/LKPB7Pc2NOioL5Mtg7yMdVrBMJM6jMOdRsFLvGmgYVMXy3R4KDh6lzU8vyS4euXxqKmDV5w7/JJnleUWHov1Tkfvkb0QcVPgQcPetgf91ZtJPwtpSQ10fKgaF/vifFbWX9flYiOxKiHB9hoT7qzpw84c2EvFI88uGTP9UanBhEL+tYHPsFis8Q33Q/HQ7OWxzvfkOI+Q+Ec5Uur6YYTGdwdT2wCJ3gya/tP+E7gWKgtdoSnQgpiSovIIdktT4rxLsKYh2To4dW/f2FbNFd4jvPdbvPbMkyMLxNUHhvxpReg3362twRuegWZ7FX0HuhQC
 CwmUncKh
 sSL7Wpk9DC7C1ve8mpes8IdLfo0+WpnV+zTl4XkdZi8ecLWr9YNsGzih6nwpLsRFDeryWfGrxUZEY0CeDcRA9q8SvhnBTbqHqadFbpHOe0A1riidbRAMWF7vkSb9/HydyXrNXFQTLeZQj3pxMHhF/+wV+k5dsYwbmq1+FedwMvn+x95NTOQGdAnvglFZSA7PlCUyP77O3FiGJsocSkURja0yn5YkuhMmvZEGgd38Z+fmYdFUWB3Id1OXDVK9hwMQj+Ff8xbMr6Bo+x1t/KsFxUkv5E50eE6VflLkngA6mC135xWhQM4mY2NnWJlwvRsPrVkRTJ8j66Ah71cZbcTGWs4U1+VTDuZPE4vTe1Hxp9lXrK8CDokvYmzwUVDUswv4Zx9mYK7cacifnbvKnrWUK8PndYT/ZgXShEcHCdR5DjPyQi8O4sMa+pxTV6qKucZ2WO1lIchPdRkO4xlV9Nhgy5f+x30cA4oeLLWN1q2GugABH0ZRrjyXP9rxEhfuvYLLdm5nM4tb4IhsgSG8pxeiwkvoMmgzI7ZUm075+ha8HzFE7fmg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 26/11/26 5:39 pm, David Hildenbrand (Arm) wrote:
> On 11/23/26 06:35, Dev Jain wrote:
>> In preparation for adding a helper to set softleaf PTEs in one go,
>> generalize the helpers that advance a swap-entry offset so they operate
>> on softleaf entries.
>>
>> Softleaf entries use the same type/offset layout as swap entries, so
>> advancing the offset works for swap softleaves and PFN-bearing
>> softleaves. Preserve soft-dirty and uffd bits across the move. The
>> swap-exclusive bit is meaningful only for swap softleaves, so guard that
>> preservation with softleaf_is_swap().
>>
>> Reviewed-by: Barry Song <baohua@kernel.org>
>> Signed-off-by: Dev Jain <dev.jain@arm.com>
>> ---
>>  mm/internal.h | 31 ++++++++++++++++---------------
>>  mm/memory.c   |  4 ++--
>>  2 files changed, 18 insertions(+), 17 deletions(-)
>>
>> diff --git a/mm/internal.h b/mm/internal.h
>> index 530c022117ab..ae0c37ee3406 100644
>> --- a/mm/internal.h
>> +++ b/mm/internal.h
>> @@ -480,16 +480,16 @@ unsigned int folio_pte_batch(struct folio *folio, pte_t *ptep, pte_t pte,
>>  		unsigned int max_nr);
>>  
>>  /**
>> - * pte_move_swp_offset - Move the swap entry offset field of a swap pte
>> - *	 forward or backward by delta
>> - * @pte: The initial pte state; must be a swap entry
>> + * pte_move_softleaf_offset - Move the softleaf entry offset field of a
>> + * softleaf pte forward or backward by delta
>> + * @pte: The initial pte state; must be a softleaf entry
>>   * @delta: The direction and the offset we are moving; forward if delta
>>   *	 is positive; backward if delta is negative
>>   *
>> - * Moves the swap offset, while maintaining all other fields, including
>> - * swap type, and any swp pte bits. The resulting pte is returned.
>> + * Moves the softleaf offset, while maintaining all other fields, including
>> + * softleaf type, and any softleaf pte bits. The resulting pte is returned.
>>   */
>> -static inline pte_t pte_move_swp_offset(pte_t pte, long delta)
>> +static inline pte_t pte_move_softleaf_offset(pte_t pte, long delta)
>>  {
>>  	const softleaf_t entry = softleaf_from_pte(pte);
>>  	pte_t new = __swp_entry_to_pte(__swp_entry(swp_type(entry),
>> @@ -497,7 +497,7 @@ static inline pte_t pte_move_swp_offset(pte_t pte, long delta)
>>  
>>  	if (pte_swp_soft_dirty(pte))
>>  		new = pte_swp_mksoft_dirty(new);
>> -	if (pte_swp_exclusive(pte))
>> +	if (softleaf_is_swap(entry) && pte_swp_exclusive(pte))
>>  		new = pte_swp_mkexclusive(new);
>>  	if (pte_swp_uffd(pte))
>>  		new = pte_swp_mkuffd(new);
> Do we want to check that our softleaf either is a swap entry or softleaf_has_pfn?
> 
> I'd document that and throw in a VM_WARN_ON_ONCE.

Sure ACK.


> 
> Apart from that LGTM.
> 


