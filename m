Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3BACF606A329
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 07:51:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qrv7prsW
Received: by kanga.kvack.org (Postfix)
	id 5F9156B05B1; Thu, 17 Dec 2026 02:51:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5AA3F6B05D1; Thu, 17 Dec 2026 02:51:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 472F66B05D2; Thu, 17 Dec 2026 02:51:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 209706B05B1
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 02:51:47 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 1C4A84020F
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:51:46 +0000 (UTC)
X-FDA: 85552705812.09.39F8826
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id 4DA5C2000E
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:51:44 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Qrv7prsW;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797493904;
	b=vLSvRDRN8InU10nhEXuXIZJnarHvdn+dluFKpUzaZ2VVUp+T5AyK8StfMwxsgUZDcaXUcU
	RN/lqSejmZ7leQEf4PHQ+psuW5HmKl0Fs4fpvQb6wIBTCOM+NdCtMpH4dwy2VRUauHYwR9
	4umogwThHIVGazcPnJ5tDTwbUe/mW0s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797493904;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wb3+GiF2+1qMcgdAqve6BUpdPuSuOKQoi8+FnukREQQ=;
	b=1n805d2uTUcLrRJThE76lEg1qWIKxx4mJq+BwIo+oL707wHL7GPBYJNzQc6nHLa83a7wrU
	ZFhwAec67aGxUJvDoCbWsvAu9x8egGG2d0EKGFJQtKpNonHiXNySZ7hLaKGplTjlhWwMXm
	m0nSV5o8GEH0smcHIjPyWYcBxFn6bMs=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Qrv7prsW;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6D86240F0E;
	Thu, 17 Dec 2026 07:51:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B65161F00936;
	Thu, 17 Dec 2026 07:51:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797493903;
	bh=wb3+GiF2+1qMcgdAqve6BUpdPuSuOKQoi8+FnukREQQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Qrv7prsWJPvTJA9RAX6qhTFGhZFKwJP4PNxKYfNiDN4o3Ikk6se0IIsFpAcawTcYH
	 YWLHSmkPPsKwu4Cqb6q1sv1LjhPCBe2gUTOxIfSteEXB2UAo6vQGosZzL3mUUm+0lk
	 Hs6OIssPoRBtoLiNvohjji9YJSYPWyKVUmG2XvbPC/85LQbYIOb1+NeNYfm+7ueSKy
	 Tj+16vN6KGTUMMOQdunYWgWd+3QJBc2aarYn1/k6UrwpyXKiqZ2ux0vi6gIk9EKc5C
	 0vOA1WrebNfgB2ichOGV+QSREABqLDZDhHPPKN3e11HehGTmkyJnhhqx+iOydTD6V4
	 q8ApA5YFFFvSA==
Message-ID: <887ede06-ae72-48aa-9928-7e9b0287093c@kernel.org>
Date: Thu, 17 Dec 2026 08:51:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 16/28] mm/huge_memory: read i_size after unmap in file
 splits
To: sashiko-reviews@lists.linux.dev, Zi Yan <ziy@nvidia.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Andrew Morton <akpm@linux-foundation.org>, Balbir Singh
 <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>,
 Xu Xin <xu.xin@linux.dev>, Xiaokai Ran <ran.xiaokai@zte.com.cn>,
 Oscar Salvador <osalvador@suse.de>, Dan Williams <djbw@kernel.org>,
 Andrey Ryabinin <ryabinin.a.a@gmail.com>, Mike Rapoport <rppt@kernel.org>,
 Peter Xu <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>,
 Chengming Zhou <chengming.zhou@linux.dev>, Hugh Dickins <hughd@google.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>,
 Saurabh Sengar <ssengar@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>,
 Naman Jain <namjain@linux.microsoft.com>,
 Michael Kelley <mhklinux@outlook.com>,
 Roman Kisel <romank@linux.microsoft.com>, Dave Airlie <airlied@redhat.com>,
 Gerd Hoffmann <kraxel@redhat.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 Anshuman Khandual <anshuman.khandual@arm.com>,
 Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Jens Axboe <axboe@kernel.dk>, David Howells <dhowells@redhat.com>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>,
 Muchun Song <muchun.song@linux.dev>, Dave Jiang <dave.jiang@intel.com>,
 Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>,
 Mel Gorman <mgorman@suse.de>, David Rientjes <rientjes@google.com>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 Kemeng Shi <shikemeng@huaweicloud.com>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Lorenzo Stoakes
 <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>,
 Chris Mason <mason@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-16-294d43c772ab@kernel.org>
 <sashiko-outbox-274708@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <sashiko-outbox-274708@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: qadx3mgyf79frgqzujqz4a6nf9jby6hr
X-Rspamd-Queue-Id: 4DA5C2000E
X-HE-Tag: 1797493904-975243
X-HE-Meta: U2FsdGVkX1/0tEmVoUjMAN87apVQnpI9DehW4A+47baM6YgokEkFzjShb/3w/XvjOqTtHIaMpHNoifkojmY/w4aHxWjLqqCObpkanssU+RgDaWFjd7Axaj1YVudixfR7pqacYxx8oC8Nw0Mvddqq/vQ9ABG3bTt7OsNkHBjX9/YLwLq0cR0FK7/mY+XqsxnjUOc4GbKmA2Y9emCw/ftUEqgqLitJzPc5+YKShRCQX60gAWPKSq/7kFgNH7HuhL7F0VN4nsJ7QsT9+AgpJRMOAJe8iGVoVIgPAbHbIaOsGtoiWRaDwF0Ebdr98INLJNGIa/FgyC4+VN3/LI995KJgl6/OsCabHuZTyTXuLrmeomGH/BKzUb9rqXKLyIAnt9ZvfRE3vZgapxqJolnq1EFUCRN74Z2W78MeOMd/nhp3ORA8FaFf5TZrD2RzTYVGFCf8+xaTQR6//L/HVyGRPnZT7aXUrH1u6hAoCK3OcHH/4UgMlJeK7B21VTuu/FE/JSlY/Baom25+jV6aPw3Jaoxm3XK+b/0Adf0UyOnReqVE9seWOy809sIsdpmyFG03Z7MTFP/ypwXUAgkht+cjl7aWf+UP2m2JZ9qxp7LcnyFkl1Gv90yqt8bAvFhOcswjtwk9FTgMkze+pN0ddfFToRjWkdQcSMpTyLPfZEw2Fb1Bg2GZ8rMRTeiiLrfA0HBKUDO6X/YSsZn/RBpjGuKP3VHMeRYkbRMcNAahQRfczos9Pui0vi8rPsRHpOtHfAjbIBnLRdaZdICE6odMQpqanIKrOQIp2oRztycKsE6c9Spl25X1dsrKhGQRJqfkjrCmdHvkP2XTNlI0n1iSt9FRT8VBBUP/w4WqDCdDa5qmGyjPr7iYSTZ/LIbzorDevrThWFhLYwSxMtUsqRf9VPL15YH0IcFETnCGpiUBElQ4rvFsOsHf4TkhL4C9/rr2ZCYpadIDjz8CrB2kFm/pPDeW409
 ayYI6nGQ
 PV10brSdoxD/nIv5sd8WNobo/au885bPSiKPuIx4bFd47ILxcNgxwXuR71lL3X0V2hwTdILddsILR+dgfQXpTASzgQ1sDQBxe7mSx13m+N6dxRsB77YJkUEi0y2vBs/9rT5xQfjm40c+Dk9ItKUy+SDeT497D9Wn2RGawyGY32aL5z5ktwBJRWLH6mQn5Xf772Qgltun9pwKuBRc9aH72iYky9/bTSn3QPGuQM/XNqb817PrinXkld6stluIh6q8NaQ6UquvJk9+iG9C+/L7YPbqOcNDih882PPFiVpXA1f71SpP2ngS6Tb6eewWzL7IrO3CVKPDIMltPG+rdxcUtcRAxBBv4oo28UGSBvf8hXBrs3d9ks0iNbp+bpxVUtcrDLxhEFlTcIxZPLqMwOy+FQCfZ0rTqcUmRiI7ywtn2oU/B/3Ni5s8FlAsyMfjiI0jw5w/pahfkHV1xiSM95QfJnTHTjVPlAoQ+DAwSAncaiFDDHmmSCjqP1UWl/tI+XcgtV18tsqvZjW9+jJJMpK5qb6GfxLRRJoaWwOYZFGCapi0n1/71RkLiZY5PLhDawp9sm68woIIsgH5iPdHNhblQYjGlteKKIBo0XjToJLfcjMQBq9OjUmgnnHG1hN0IEAIMEUOI
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/26 08:39, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm: __folio_freeze_split_file() freezes folio before
>   acquiring xa_lock
> --
> 
> commit 87742be97cdec0982a7a293620d842cb7d93906f
> Author: Chris Mason <mason@kernel.org>
> 
> mm/huge_memory: read i_size after unmap in file splits
> 
> This commit moves i_size_read() after unmap_folio() and folio_ref_freeze()
> in __folio_freeze_split_file() so that EOF trimming cannot drop pages
> written after an ftruncate() growth.
> 
>> diff --git a/mm/huge_memory.c b/mm/huge_memory.c
>> index 49660d86b7df2..cd79003e8e7b8 100644
>> --- a/mm/huge_memory.c
>> +++ b/mm/huge_memory.c
>> @@ -4340,33 +4340,41 @@ static int __folio_freeze_split_file(struct folio *folio,
>>  	/* Currently device private folios can only back anonymous memory. */
>>  	VM_WARN_ON_ONCE_FOLIO(folio_is_device_private(folio), folio);
>>  
>> +	ret = unmap_folio(folio);
>> +	if (ret)
>> +		goto fail_mmap_unlock;
>> +
>> +	/*
>> +	 * Page cache lookups spin on a frozen folio, so we must not get
>> +	 * preempted while the folio is frozen. Disable IRQs, which the
>> +	 * i_pages lock below keeps disabled until we unfreeze the folio.
>> +	 */
>> +	local_irq_disable();
>> +
>> +	if (!folio_ref_freeze(folio, old_nr_pages + 1)) {
>> +		local_irq_enable();
>> +		ret = -EAGAIN;
>> +		goto fail_mmap_unlock;
>> +	}
>> +
>>  	/*
>> -	 * The loop below may need to trim off pages beyond
>> -	 * EOF: but on 32-bit, i_size_read() takes an irq-unsafe
>> -	 * seqlock, which cannot be nested inside the page tree lock.
>> -	 * So note end now: i_size itself may be changed at any moment,
>> -	 * but folio lock is good enough to serialize the trimming.
>> +	 * Read i_size only once nobody can write to the folio anymore, as
>> +	 * i_size can grow without the folio lock (e.g., shmem). On 32-bit,
>> +	 * i_size_read() cannot nest inside the i_pages lock, so read it
>> +	 * before taking the i_pages lock.
>>  	 */
>>  	end = DIV_ROUND_UP(i_size_read(mapping->host), PAGE_SIZE);
>>  	if (shmem_mapping(mapping))
>>  		end = shmem_fallocend(mapping->host, end);
>>  
>> -	ret = unmap_folio(folio);
>> -	if (ret)
>> -		goto fail_mmap_unlock;
>> -
>> -	xas_lock_irq(&xas);
>> +	xas_lock(&xas);
> 
> [Severity: Medium]
> Can freezing the folio before taking xas_lock(&xas) cause lockless
> page-cache lookups to spin while splitters queue on
> mapping->i_pages.xa_lock?

We indeed want to minimze the time we freeze folios. Let me see if we can
improve that without making the code a mess.

-- 
Cheers,

David

