Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 07F7C606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 15:30:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gyumktUI
Received: by kanga.kvack.org (Postfix)
	id 2C5996B05ED; Wed,  2 Dec 2026 10:30:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 29CDB6B0629; Wed,  2 Dec 2026 10:30:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 18C6B6B0636; Wed,  2 Dec 2026 10:30:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 560D16B05ED
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:30:22 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id EFECCA7DE0
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:30:21 +0000 (UTC)
X-FDA: 85499429442.29.601DBE3
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf06.hostedemail.com (Postfix) with ESMTP id 25BE8180014
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:30:19 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gyumktUI;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796225420;
	b=l53VqqeuvYboS6MeLdQGUHUeP6LVHdXOPn8L3gT2Ohqa54kbSdoieGmNNhvciG0sBbrhqX
	YTpc+/EyMX1pzfz2anIBgxXdV8BRsdk/0ObbJxq9KUn3U92CgkQiSmHd9uvLdljlG53RfT
	+rVffbavvygg0xpSRGPTGUeFYGm6Dn4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796225420;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YwYnhQdVFLkSEuCU0ymjB8hlWdG4bnJBDR8FTaarVbg=;
	b=xr81JIJqz+XKxsREtUoi+6Y7kmwpUNtUu4Yt/AoXtryAiMTXRVixbcdhkElf2ooNeYB2pZ
	lgoj9VwkMA7e1gqXZt0pL1cheNpOsMlrGk3NlXtlSaT9zkZjcq4/LceQEQjXHe5Tx95Mse
	AtMnsi74c3Yvxv4eQnSyNALkUu9Qjt4=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gyumktUI;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 99EF862424;
	Wed,  2 Dec 2026 15:30:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88EB91F00896;
	Wed,  2 Dec 2026 15:29:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796225419;
	bh=YwYnhQdVFLkSEuCU0ymjB8hlWdG4bnJBDR8FTaarVbg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=gyumktUI0r/lEX0GQoQa9psHWDus/R70T1lzZbcCeA3nYWaU4o/Rf98czEeLCL6mT
	 fngx+m8td04Nx/ew2uPmnvGTM0iZekqOcuDvYSPQHW5Lwyc2OGjONVBkP6KhM5vhvP
	 LQyL9rB1fGjCNEH6lQz/JszehK5i1LCRKNJ8tJ73bbvu5vkL2qvqBZYeTTcsDpmh7V
	 tgGWc9pKaSIs9IArWjXB++d+dUq5lzs331iic87nMu0MM5YvYU5w/Mn5kMfPWwe5Bo
	 TwE94elTssvVCucff0FOFwvkxNWhL4rXlIGMvBMTlmDfsp2AoW6scrV7cZbtpkw6Kw
	 wJBevy+QhQ8Hw==
Message-ID: <4f294d03-9c14-48fc-b100-3ae96c939c7f@kernel.org>
Date: Wed, 2 Dec 2026 16:29:54 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 12/32] mm/khugepaged: check PMD support with the folios
 locked
To: Baolin Wang <baolin.wang@linux.alibaba.com>,
 Hugh Dickins <hughd@google.com>, Andrew Morton <akpm@linux-foundation.org>,
 Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>,
 Michal Hocko <mhocko@suse.com>, Kiryl Shutsemau <kas@kernel.org>,
 Manfred Spraul <manfred@colorfullife.com>,
 Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>,
 Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>,
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>,
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>,
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>,
 Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>,
 David Stevens <stevensd@chromium.org>,
 Kefeng Wang <wangkefeng.wang@huawei.com>, Alex Williamson
 <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>,
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>,
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>,
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>,
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>,
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Dave Airlie
 <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Hagen Paul Pfeifer <hagen@jauu.net>,
 James Bottomley <James.Bottomley@HansenPartnership.com>,
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>,
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>,
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>,
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>,
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>,
 Christoph Lameter <cl@gentwo.org>, Roman Gushchin
 <roman.gushchin@linux.dev>, Sebastian Andrzej Siewior
 <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>,
 Steven Rostedt <rostedt@goodmis.org>, Alexei Starovoitov <ast@kernel.org>,
 Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>,
 Shivank Garg <shivankg@amd.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>,
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-12-f66094116801@kernel.org>
 <c627f633-f922-4b8c-ad90-78e0fcb825fb@linux.alibaba.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <c627f633-f922-4b8c-ad90-78e0fcb825fb@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 37j79krqzz85y4c4af7ebbqx9q3hiaip
X-Rspamd-Queue-Id: 25BE8180014
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796225419-150640
X-HE-Meta: U2FsdGVkX1/hLwsvG0k9RnaNgJ0nPjV4rrw3Auufl5NG2RjAJedPAyJRqIN5NyhBWCANppfhOnFRO/8DEPxvhrqf+DbWe0z9sRxWgJHRa3JcQgJ9fhRA1YvTWmsPRbLUY3XPC/LP7xc811r06I5gQ7M/cvzM3jFSQLQgzNjzxQ4SwZ1cQQtJkxsVAJ+mMEeBG7GYn2CI9wIyEjvkZQUS2Cdqxur0fwzDwoKMtpkwVbao5AJgVzRurBXxQznaVENv6Mddlth2dtXzox1JWsvUc+Q3wxzIHVF1r6lT/zan0LKGutIo6AsKRzW52mJesh/tHSrJaGDfAJTQwjxe8CmNRs3P+e3SYA5mdkVONkQhOW54DLL/9jfFUjPj573ElV5begsiYOCFn2YtFwxaf84vK1N7n3wZsy0F2XsPz3L2tM9iE/W/SszyUl7WFSlspSfEVn5mb2z6eTTODZPkkTOuHDQgNeRAjvznrDADlIPp4cMxTKplqed7RDVchlvfX9mhyGtyqzCvVzRND+BypxqsMKrl6DP+dOA5VNeSfmp2HB1btUkianf84xKrj8lrsDJUr8LUs4jPSzJKSd08RfxDtM0mslrxaQZUx+WBsZcwqnlYXI/Od4kjUgMXa/usKkg9p8k+scWlpPLpmaRhETS/e/5LRx5ljOLvIdV810jjXOy4C6fMV2JyBJz22RJ+GCLH5xLjF9euq2jngNuXeLHncsfWCm6A4VItdNtQGLGoSjGyqKqGmI+KIuqGvL5/erDGT7J0RGRTz3Xs9iReuOMGdtFZqjeJvUcIJRcL1sl/hudphFlisIv/0iLeyYfX++PvlRE9JpAwVBbc478i1Z675dMHg/H3X0hubSKUIa54M8FLJZour88Ahhw2fsKgVmY5+RuaqTqw+/zImQII/tGsELuHUxe9FQSvrPLQhK61XAv7mieRJO96vMdtroIm0ivf6OudyD4j1pdaQJkpHC2
 NFmq0xke
 Dz1Cd/ZKM6aNh/WE0KjdCkSxneEhlaA66VdV5f7g4DsZo+MPdgj4zCSmjOIp/5P0Tvx3RJwbn2p86CGIpRQyIHIiilyLktSdJzzcwzF/pMBsqtoEEyGM3BrFHVomiz0pY08+fhJkqnNFG9Hap6OagUfJJAPTheT9XpxALPTbdhbSxmxt9pvZSaOdBWW/xapTitZyBuD8/Kmeoyr4byUW956TNh6wCJrbfSPdh9CgynvoYsFKvL038kf5wj11IkrDdEqUVicL2WmvwNpBASonSPJLmvEskJxfQZnQc6eHWXffEhAM8Wj0ylbsIt2xkgaGT8tjb2LcCzj4EW9XI2iZBS1TxioTNWJzJh46nNqwr0bmQ1BvsEpGliulIn4dXUDRiiTw0PiencQyTs2/84JS2MIIvXDY95FpcODrr+S11axyBBvBqr61XvJC0snkrH7pH7u3MwmQ5/jovxT8U8nMEsFI4izWyYQXAkvvXOunEkLCMr4/L1ZVdu83ENGyAG38kVM1dKCLM8BZkAhEslFkMP3rOsrIQAiB9RXRMdCyMgAJyLCAU7SCZ8uufDUOpumkzn4tXeCuDE58nCUU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 10:42, Baolin Wang wrote:
> 
> 
> On 11/29/26 6:06 PM, David Hildenbrand (Arm) wrote:
>> From: Chris Mason <mason@kernel.org>
>>
>> A collapse that races with chattr +j on an ext4 file can store a PMD
>> folio in a mapping whose maximum folio order no longer allows it, as
>> the maximum folio order can change once the page cache is empty.
>>
>> ext4_change_inode_journal_flag() empties the page cache and then lowers
>> the maximum folio order under the invalidate_lock. But collapsing only
>> checks early, in file_thp_enabled() under the mmap_lock, and
>> collapse_file() merely has a VM_WARN_ON_ONCE() that the same race
>> triggers:
>>
>>      madvise_collapse()                ext4_change_inode_journal_flag()
>>      ==================                ================================
>>      mmap_read_lock()
>>      file_thp_enabled()
>>      mmap_read_unlock()
>>                                        filemap_invalidate_lock()
>>                                        truncate_pagecache()
>>                                        ext4_set_inode_mapping_order()
>>                                        filemap_invalidate_unlock()
>>      collapse_file()
>>        page_cache_sync_readahead()
>>        xas_store(new_folio)
>>
>> Consequently, on a nodelalloc mount, a write fault on that PMD folio runs
>> out of journal credits, resulting in SIGBUS and an ext4 file system error.
>>
>> Let's fix it by checking again once we have the page cache folios locked,
>> stabilizing the maximum supported folio order. A MADV_COLLAPSE that loses
>> the race now fails with -EINVAL, like one that starts after the chattr.
>>
>> This has low urgency, as chattr +j requires CAP_SYS_RESOURCE.
>>
>> Fixes: 8a088263a097 ("mm/huge_memory: remove READ_ONLY_THP_FOR_FS from file_thp_enabled()")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Chris Mason <mason@kernel.org>
>> [ david: rework code; adjust comment and description ]
>> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
>> ---
>>   mm/khugepaged.c | 26 ++++++++++++++++----------
>>   1 file changed, 16 insertions(+), 10 deletions(-)
>>
>> diff --git a/mm/khugepaged.c b/mm/khugepaged.c
>> index c25f732f2bf84..091e4136ba037 100644
>> --- a/mm/khugepaged.c
>> +++ b/mm/khugepaged.c
>> @@ -2300,13 +2300,6 @@ static enum scan_result collapse_file(struct mm_struct *mm, unsigned long addr,
>>   	bool readahead_done = false;
>>   	bool any_non_shmem_dirty = false;
>>   
>> -	/*
>> -	 * MADV_COLLAPSE ignores shmem huge config, so do not check shmem
>> -	 *
>> -	 * TODO: once shmem always calls mapping_set_large_folios() on its
>> -	 * mapping, the shmem check can be removed.
>> -	 */
>> -	VM_WARN_ON_ONCE(!is_shmem && !mapping_pmd_folio_support(mapping));
>>   	VM_WARN_ON_ONCE(start & (HPAGE_PMD_NR - 1));
>>   
>>   	result = alloc_charge_folio(&new_folio, mm, cc, HPAGE_PMD_ORDER);
>> @@ -2542,9 +2535,22 @@ static enum scan_result collapse_file(struct mm_struct *mm, unsigned long addr,
>>   	 */
>>   	try_to_unmap_flush();
>>   
>> -	if (result == SCAN_SUCCEED && nr_none &&
>> -	    !shmem_charge(mapping->host, nr_none))
>> -		result = SCAN_FAIL;
>> +	if (result == SCAN_SUCCEED) {
>> +		/*
>> +		 * A filesystem can lower the maximum folio order only once the
>> +		 * page cache is empty. Recheck now that all old folios are
>> +		 * locked and still in the page cache.
>> +		 *
>> +		 * MADV_COLLAPSE ignores shmem huge config, so do not check shmem.
>> +		 *
>> +		 * TODO: once shmem always calls mapping_set_large_folios() on its
>> +		 * mapping, the shmem check can be removed.
>> +		 */
>> +		if (!is_shmem && !mapping_pmd_folio_support(mapping))
>> +			result = SCAN_FAIL;
> 
> I sent a patch[1] earlier to clean up the shmem comments. While you are 
> touching this part, could you remove those obsolete comments and check 
> for shmem?

Ack, that makes sense. Was a bit careful about including a cleanup in the fix
first, but both relevant commits went into 7.2, so it's just fine.

Thanks!

-- 
Cheers,

David

