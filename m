Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D514C606A32C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 12:49:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mHRHsa35
Received: by kanga.kvack.org (Postfix)
	id 3D0496B05B7; Thu,  3 Dec 2026 07:49:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 296356B05BB; Thu,  3 Dec 2026 07:49:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 15E486B05C3; Thu,  3 Dec 2026 07:49:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id D9A786B05B7
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 07:49:08 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 60A60C06BD
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:49:08 +0000 (UTC)
X-FDA: 85502651976.24.85D5176
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf19.hostedemail.com (Postfix) with ESMTP id 90EB61A000D
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:49:06 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mHRHsa35;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796302146;
	b=4mnJQtAzyxouHqAk0iOzc2+PZ6kmuIaqAYjJgLWfnYa19kca4O929/SvESzw5FPlfg8tkp
	yDdUStk+pFtdnGw7ShQ3/pijY+lAbHgcmrUdiK76GnQHvvfKx04eKMZ12q3M0BORQajnQd
	Q4tYzVH0FZAyoLHvaeXRYYNURiwI75I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796302146;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oRro3AbqDhR/jtikRLttpfr+6iQSrqPQ9w4vCLYd6kY=;
	b=zwznAnZ/Arngpeuvve6e1dmpK53bP7mo4gqkme9c5ece9t7lmgmqZe2iPYs3OVQ3x4qNyI
	YkrGW/D2imBvfZM38bt7x3bMdhbJiSBRJxgB0NHfrmgLkYA5b9l0l31I2yFpxWcvUPobCw
	857IyQPYU2JlI70EiEjRpVWGT8TCyJQ=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mHRHsa35;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2F35F6062E;
	Thu,  3 Dec 2026 12:49:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 228C51F00893;
	Thu,  3 Dec 2026 12:48:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796302145;
	bh=oRro3AbqDhR/jtikRLttpfr+6iQSrqPQ9w4vCLYd6kY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=mHRHsa35WwJ0gVoT0UdNRFk1167stZkGneOUGhapA6FGalCkneQSDJ5tnlYMrLy7J
	 ZtNTjgSOv/s/MXmgitTQ+TRkv7rvO1I7cc6T855huOiV0PNUsdzvdLSmxDDfZqNVX8
	 iLZIvkXQBf4R1FxkQ9cKg9VzarduwTkiIJiiqiq1kKe/Zl4VoZQRUsKLU1Oj19PjP2
	 c/O3Kt5RSBxtFuBbgvVFtg1J6dTLzVuNLhFbyYhrO1BHS0TvFkAfIBZozwFaHVzHv0
	 w+2rvaCwYSko3UfMni1pOfJW8zGG+7ykyD57otvmf9Yx4lYJEuwxZnnDcRm01tL78Z
	 pouZMVVQjdiwg==
Message-ID: <c4f430d9-fd66-4206-91ea-40cc5ad3640c@kernel.org>
Date: Thu, 3 Dec 2026 13:48:46 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 21/35] hugetlbfs: don't skip private VMAs when
 unmapping on truncation
To: sashiko-reviews@lists.linux.dev, Muchun Song <muchun.song@linux.dev>,
 Oscar Salvador <osalvador@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Hongfu Li <lihongfu@kylinos.cn>,
 Jinmeng Zhou <jinmengzhou22@gmail.com>, Mina Almasry
 <almasrymina@google.com>, Davidlohr Bueso <dave@stgolabs.net>,
 Naoya Horiguchi <nao.horiguchi@gmail.com>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Mel Gorman <mgorman@suse.de>,
 Hugh Dickins <hughd@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Dave Airlie <airlied@redhat.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Andy Whitcroft <apw@canonical.com>,
 Roman Gushchin <roman.gushchin@linux.dev>, Barry Song <baohua@kernel.org>,
 Andrea Arcangeli <aarcange@redhat.com>, Lorenzo Stoakes <ljs@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Shakeel Butt
 <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>, Guillaume Morin <guillaume@morinfr.org>,
 Yang Shi <shy828301@gmail.com>, James Houghton <jthoughton@google.com>,
 Rik van Riel <riel@surriel.com>, Harry Yoo <harry@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Axel Rasmussen
 <axelrasmussen@google.com>, Peter Xu <peterx@redhat.com>,
 Sasha Levin <sashal@kernel.org>, Kiryl Shutsemau <kas@kernel.org>,
 Christian Brauner <brauner@kernel.org>,
 "Steven Rostedt (Google)" <rostedt@goodmis.org>,
 Hongbo Li <lihongbo22@huawei.com>, Gregory Price <gourry@gourry.net>,
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>,
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>,
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>,
 Alistair Popple <apopple@nvidia.com>, Andi Kleen <ak@linux.intel.com>,
 David Rientjes <rientjes@google.com>, Joern Engel <joern@lazybastard.org>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-mm@kvack.org, Gerd Hoffmann <kraxel@redhat.com>,
 Johannes Weiner <hannes@cmpxchg.org>, Chris Mason <mason@kernel.org>,
 Jiaqi Yan <jiaqiyan@google.com>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-21-9bbeabb555d2@kernel.org>
 <sashiko-outbox-247744@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <sashiko-outbox-247744@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: 90EB61A000D
X-Rspamd-Server: rspam12
X-Stat-Signature: pac7wq1gr8xyab5hjy7pk8k851iinadw
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796302146-700344
X-HE-Meta: U2FsdGVkX18y5Jkpt9NXScEorUByKslZUX0yfHP9CAcTHF/iwqXWr03DW2PoOGMsnrrH1yk1LGlN2YmfKoaBiQ4cHXlPOoLB54fIC4F8WRYqUaLO1Piyy8TvwMsIrh3xMm93UkUI4KNRDD8kxibR9qQkommj9JMP9/2/nuHdxLyS4UQbhaO5bucStU7a0IiDvvqhR95QNiA9dXLIX5l8JysuXHE0p6c8F+F5DvxRdYLSVEwvVRL0gdvrS9eYesHwAp+qSj6wyn0T68mdM2WVs1sbjrFIWEaPvQa6YP8P1GXmuWvAoqz3rXX7Rd9wjoJ7I+F8VJIEnqCQHs8hYbh84a634/iprnxqmyWHpJqbgT2Jr/BGO6A6DZ27ZVYDqECylJTZL0ochSLfs5Kw2/ws+LN0q3crzgXwEVAcFYca/jmML6bHF8Bn/GLn3XwLYtPYeUPISWI3fIBRTX6mNGL+xatdjEnPJ7eCL7UioObPeNDaQzXbZVuJijE8VaX9phyoM6P3jbFr5AIT7RqjXZ/RJxnB1MEm8wjnRDbMrPDhySHcd4kYTnS5Cp2ATIrsZeZlYM7W+KDyIyN7KzUbxSpn4MxZn1nGvyNGfAllImVFkhr3grWt1+XRnXWZPau+WtPS2Ct9xnyFiL73e5mJrQT+0QSnGejmWeIYpiREr0mqXMpq6MkMeGuK9yjWm37evPa7jfGv9ZshAxJVW7SzViM9YHXGSp5ueFx2VyoJn0jNW+8ktYTpO6+j4yHKAgNftlPDcmEcl/eiI2DjzkK3omSXrocAH/9QaC8jOz/WyxXGGAcA9YY7KRyd343Pv4AqtW7OUALUJoA/GQCfJowmbHz5Imz0Xy31YbkdJdUV1zOlAKj1La0fUa5vYHkVL0zHWk7+rwDl9Jx4S//D4Oiidfh5Cyz3p9t8W/RkP+GsB0C3bFqi5+l3ZuFU5q4OYuDdLGeIVADF2jtMqPOTA4LejkI
 fDWJH/p4
 1PoEPH38JDanFGU8INu3BCPZ3aMwpbG4WAJDzPT2Js7ZYayWTkOUApq6Tbz1s3Q/jtdjS/Xs57nsug2hr6tkHGCt+1C8TnLL+Prjy74pNoicS3zjhQsrglwa0m3LGPea9sayyi7jTLs3N7iS9emjHhLu7f1FxWv0Bh8Mw29hop9c7VkTpFDZUAGLE3dez2sLfhy/KgnpBgU1S6DiY1MZYyppwcyRtpx6ze73RD0tNcBoEY0dpT2taME6tPp7ZR3PbdlVFlt2czebu9cWIACsQP3bG5cAHvwAMgCZl7NYeE5A79BcMfdq3L8MGhe0OJvvB7mIrrzmeH2kpBLjOjzx+kKwdMFO2HWGKVPkmBBi9Ibl1qQVMGWlb/PkStx47sgoXr0QK/jKvdI7immxrFmv4lHEnePQ7NSCwL9XQpobcWQU1/a4sb5d4jx0qNJWvHoMwYCeHUZNqvxTjCevl0xT0U27snFBgT9kmDEAfdHuyrwHP7ziF1XNKIXbIPpzy0Sa2MQlv0xLs0/QTAH79c/vneH+J4YcEngmIiKwdRu6vP3Y7YE75GqmYtUu5oy/WXv+EVmfEUCZQ1An+l44=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 13:29, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] hugetlbfs: skipping private VMA lock in hugetlb_vmdelete_list()
>   races faults
> --
> 
> commit 8e062b4ade15c4eb0dc06a09ad850ccd4f8c9850
> Author: David Hildenbrand (Arm) <david@kernel.org>
> 
> hugetlbfs: don't skip private VMAs when unmapping on truncation
> 
> This commit changes hugetlb_vmdelete_list() to acquire the hugetlb VMA
> lock only for VMAs with a shareable lock, so private reservation-owning
> VMAs are unmapped under i_mmap_rwsem alone instead of being skipped on
> trylock contention.
> 
>> diff --git a/fs/hugetlbfs/inode.c b/fs/hugetlbfs/inode.c
>> index db2af960ee7dc..5f44236785b5a 100644
>> --- a/fs/hugetlbfs/inode.c
>> +++ b/fs/hugetlbfs/inode.c
>> @@ -482,10 +482,16 @@ hugetlb_vmdelete_list(struct address_space *mapping, pgoff_t start,
>>  	 */
>>  	mapping_rmap_tree_foreach(vma, mapping, start,
>>  				  end ? end - 1 : ULONG_MAX) {
>> +		const bool need_vma_lock = __vma_shareable_lock(vma);
>>  		unsigned long v_start;
>>  		unsigned long v_end;
>>  
>> -		if (!hugetlb_vma_trylock_write(vma))
>> +		/*
>> +		 * We only need additional VMA locking here for PMD table
>> +		 * sharing, which synchronizes on the shareable lock. Other VMAs
>> +		 * never share PMD tables, so we can unmap them without it.
>> +		 */
>> +		if (need_vma_lock && !hugetlb_vma_trylock_write(vma))
>>  			continue;
>>  
>>  		v_start = vma_offset_start(vma, start);
>> @@ -493,12 +499,8 @@ hugetlb_vmdelete_list(struct address_space *mapping, pgoff_t start,
>>  
>>  		unmap_hugepage_range(vma, v_start, v_end, NULL, zap_flags);
>>  
>> -		/*
>> -		 * Note that vma lock only exists for shared/non-private
>> -		 * vmas.  Therefore, lock is not held when calling
>> -		 * unmap_hugepage_range for private vmas.
>> -		 */
>> -		hugetlb_vma_unlock_write(vma);
>> +		if (need_vma_lock)
>> +			hugetlb_vma_unlock_write(vma);
>>  	}
>>  }
> 
> [Severity: High]
> Can skipping resv_map->rw_sema on private reservation-owning VMAs race
> with concurrent page faults and corrupt h->resv_huge_pages and subpool
> accounting?

When I had claude check exactly that it said it would be fine. Let me dig again.

-- 
Cheers,

David

