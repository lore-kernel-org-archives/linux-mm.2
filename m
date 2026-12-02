Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1662E606A69C
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 08:52:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=GJzPD/tw
Received: by kanga.kvack.org (Postfix)
	id 3DAFB6B05E5; Wed,  2 Dec 2026 03:52:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 38BA16B05E6; Wed,  2 Dec 2026 03:52:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2A1446B05E8; Wed,  2 Dec 2026 03:52:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 0A60F6B05E5
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 03:52:48 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 862471C27AC
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:52:47 +0000 (UTC)
X-FDA: 85498427574.25.8287CE8
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf02.hostedemail.com (Postfix) with ESMTP id 5556980007
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:52:44 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b="GJzPD/tw";
	spf=pass (imf02.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796201564;
	b=0kcjwB6an1OEWt9bmJPteAkAXbnL38dFLAZjSpJ37iyQeGKN+KTxtdA7y9WgtWF0rmi0wK
	ajArALLcQ+DDDIHb0wVnteqOIBzZbXQKT5ZDqWP89s/B0y4xk/t1fy0fgCXwZnOIJMg/3u
	6f7zPsTkWlQNp7lPbZe6FLl5C0cTZes=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796201564;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ALh8HMxgLD5f0AwZjZmrLrPchHCZ1wIb4ZnGLuUBeQE=;
	b=oM7mOSYxMOoA9g6JbJFvAJH6+Wj/wimoUB7fpYYblZEIDtFCpEnT3h3XPRv9TGHo7jZcT7
	8rfz3viDl0VoiGc458QAd9FfmqzUo4L4BgshrsNhYFfJ8Kq68XtiV+P3l6XmJFu3Fz0btv
	FS7UysS/xunTDNH+zq0Cqb0xqYUSATk=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b="GJzPD/tw";
	spf=pass (imf02.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 5D1F91570;
	Wed,  2 Dec 2026 00:52:40 -0800 (PST)
Received: from [10.164.19.62] (unknown [10.164.19.62])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id BA1A73F86F;
	Wed,  2 Dec 2026 00:52:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796201563; bh=TVsSOcvREiTutqN9uxd5dqLxRts44DBTLjQTDO6swgk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=GJzPD/twgCLE6cEFDQitFyO/mgkaUuVXd+2qGvm0AtP2FCNLvmzFWiZpNMKBpgeXw
	 NyNsKzfBb8yqt4bZNCSoJ0ZXdT1HiF3fgPa+bL9y6vzV4iiUKW690uvn05roulOQ7Q
	 167UuLKU/SnstLERhMAsxj1j+3fJgHNgNGER8Dlo=
Message-ID: <fa28de4a-f2e8-4473-a037-4fafcd9ba9cb@arm.com>
Date: Wed, 2 Dec 2026 14:22:34 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 3/8] mm: move anon-exclusive batch helper to rmap.h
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
 <20261123053543.295467-4-dev.jain@arm.com>
 <cbbd77ec-447a-4eec-a45c-c934c0011edb@kernel.org>
Content-Language: en-US
From: Dev Jain <dev.jain@arm.com>
In-Reply-To: <cbbd77ec-447a-4eec-a45c-c934c0011edb@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: 5556980007
X-Rspam-User:
X-Stat-Signature: cor7yokx1sq7ihpdyudxat1wcmmo3shr
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796201564-915677
X-HE-Meta: U2FsdGVkX1998ZiXDb+kMaks2rcEAtzClEmoYa37RJlNNokbLofb/BGNkHZQ3Z/ZxADsdlFa7QO9wylZOr8rQUx0Aqm+0a9d/pF11gBCYsTaTeiCNxyM7hIpV4G4Un6NWV1OOp28Nih6IQceg0topvmTEHShX9TatwtZiNlp/hrlgPAVhjS/HG/FZF+FO2rYSBXzFJpuBgGIkAo/UVXRm5b/R/SkTUAaP9ttZHNom/mWXKNR0Kpwgr7fU1S5aJ1UZyWzD3RCjlnVE1LBmEDKkK1Fa+d4pHgs5cBYe5wwehiX0IcdZiX2dGTa4PkKP96H+8HQihsjvI1zIiEkseM/6KtgBErzdVHIrXh5aAbEGIpJ87nfPYXLQ5UYxJzXWqLAW1/oDdAD9u78iCTwla3QQKx8pZREDS4T/UE3mtr7ZLWF0aja4yPW9Zd/MWP6xnDJ4fqp18o7BKlpdRZINkjhz9IyRGlhargD783KgCnYT7GhglmbZGGYrGgbTeKtdNp5WUhwBrQ0ggpD3QtKJcJc1/2zrZku6e7LatyjxDV8G5GNNa9hww/bi4KlArtKOsWXLeKiTvR0wjY3VCzr4VOVQflCyNc3T3voZOeDWtI1uLDPhE4wYSkx6Ak8nqYqlIzTHD7hDMh6dYrobM2uQrxyTmWFHa+n6u6kOm014ZQMcQEZedjCJs9rG8AZWiaJ0cep2pmccKRp8u7AVNVuOst+sQJYIyvqi3RXvcXf2/UKiX4UthaN8MLyW4paRylXkj+le0ruJya+PU3tRRxLocCzdkbkrzjqxfAzj9fglNs/u7Fw5N3cciIhfABz/fAx966oD8nA21LsYGdaKNgQTt3ojSRCEc8hXg1ZiixKUgbfEFCLHVsG5vf4qcv6OES6YU28s1GL885aLGUBve28/a1HSpUkmqaGC0ezdJws1wgVNlxww/h3qStgtk0K3t+lUR7/SAO5dIPXtGYI3J1pv2f
 D8xx/E1+
 qOUd13LwiHvbmwmE+TUKK+j25Vp5Cz8Rk7n1q1H2f8w5fLKtKQr30lmX/903a6ZZfXMFEbPEOCjYMyKV/jOB+x7i2/GkbhfKBpmKoZrWTJ+zfTxCIi1xVwOkCMtp9yZBTyhRN01avwbwreREFPKj8T7xK8UHiHXWxuBaclqUAJ2sI+cLw5ISUQfbhpseDBvHoV6kkyScQhdOspI0fEFXEV4KW4u9Hz8sRsOyzQHmgRBvkxYxOCbVB+Lyb8JXFAhEZJiH206HB+/s9zbv8YN2sQBEhsXbXozN9vYrYFkIjv3POrCSD6ylOigtz4Y8ygjijVVsPT2oP2f5N5QwObR011bt3hPX9zFD0B5Mu8iNCoCE2IPf4fho6PzV9BEc7roFw6ad/NSvU8wYKIb2dNaCPmqRqgjbFmfD26qDnmftFB3H5O98rENgoyqSsGcaEBaCAEOQFSQja9v8KulDmIL3KNOa7fH85c0QlpTFrB2ZHrXxxkrcYt55o/fJ6HbbQpp08Y+ddi96okEuxvxnv9kQnRZsTLSxKGwK+VH4XMQXy1Q1NC78=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 26/11/26 5:19 pm, David Hildenbrand (Arm) wrote:
> On 11/23/26 06:35, Dev Jain wrote:
>> In preparation for optimizing large folio unmapping, we need to reuse
>> the page_anon_exclusive_batch helper in rmap.c and rmap.h and obey the
>> existing use in mprotect.c .
>>
>> Therefore, move it from mprotect.c to rmap.h.
>>
>> While at it, change return type, start_idx and max_len to unsigned long
>> type for future proofing against THP support at >= PUD level. Also
>> make the helper return the anon-exclusivity state through an output parameter.
>>
>> Reviewed-by: Barry Song <baohua@kernel.org>
>> Signed-off-by: Dev Jain <dev.jain@arm.com>
>> ---
>>  include/linux/rmap.h | 18 ++++++++++++++++++
>>  mm/mprotect.c        | 25 ++++---------------------
>>  2 files changed, 22 insertions(+), 21 deletions(-)
>>
>> diff --git a/include/linux/rmap.h b/include/linux/rmap.h
>> index 9f5bfa317a5c..ec1e85855be1 100644
>> --- a/include/linux/rmap.h
>> +++ b/include/linux/rmap.h
>> @@ -106,6 +106,24 @@ enum ttu_flags {
>>  
>>  #ifdef CONFIG_MMU
>>  
>> +/*
>> + * Get max length of consecutive PTEs pointing to PageAnonExclusive() pages or
>> + * !PageAnonExclusive() pages, starting from start_idx. Caller must enforce
>> + * that the PTEs point to consecutive pages of the same anon large folio.
>> + */
> 
> Can we just add kerneldoc right away?

Okay.


> 
>> +static __always_inline unsigned long page_anon_exclusive_batch(unsigned long start_idx,
>> +		unsigned long max_len, struct page *first_page, bool *exclusive)
> 
> s/max_len/nr_pages/

Okay.


> 
>> +{
>> +	unsigned long idx;
>> +
>> +	*exclusive = PageAnonExclusive(first_page + start_idx);
>> +	for (idx = start_idx + 1; idx < start_idx + max_len; ++idx) {
> 
> ++idx looks odd when not used in a statement.

Huh? ++iterator is pretty normal to be used in a for loop. If you want
it changed to the common idx++ then that's fine.


> 
>> +		if (*exclusive != PageAnonExclusive(first_page + idx))
>> +			break;
>> +	}
>> +	return idx - start_idx;
>> +}
> I'd write this as
> 
> const unsigned long end_idx = start_idx + nr_pages;
> unsigned long idx = start_idx;
> 
> *exclusive = PageAnonExclusive(idx++);
> while (idx < end_idx) {
> 	if (*exclusive != PageAnonExclusive(first_page + idx++))
> 		break;
> }
> return idx - start_idx;	
> 

I am not a fan of writing while loops when we could clearly write
a for loop :)


> ...
> 
>>  /*
>>   * This function is a result of trying our very best to retain the
>>   * "avoid the write-fault handler" optimization. In can_change_pte_writable(),
>> @@ -173,16 +157,15 @@ static __always_inline void commit_anon_folio_batch(struct vm_area_struct *vma,
>>  		struct folio *folio, struct page *first_page, unsigned long addr, pte_t *ptep,
>>  		pte_t oldpte, pte_t ptent, int nr_ptes, struct mmu_gather *tlb)
>>  {
>> -	bool expected_anon_exclusive;
>> +	bool exclusive;
>>  	int batch_idx = 0;
>>  	int len;
>>  
>>  	while (nr_ptes) {
>> -		expected_anon_exclusive = PageAnonExclusive(first_page + batch_idx);
>>  		len = page_anon_exclusive_batch(batch_idx, nr_ptes,
>> -					first_page, expected_anon_exclusive);
>> +					first_page, &exclusive);
> 
> Is that only oddly indented on my screen?

I'll fix that by aligning "first_page" below "batch_idx".


> 
> In general, LGTM.
> 


