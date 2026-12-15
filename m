Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0A2C4606A326
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 19:00:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hravz4zb
Received: by kanga.kvack.org (Postfix)
	id E689B6B05B2; Tue, 15 Dec 2026 14:00:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DF15F6B05B3; Tue, 15 Dec 2026 14:00:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C6AC26B05B4; Tue, 15 Dec 2026 14:00:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 92E946B05B2
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 14:00:18 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 0F62E160417
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 19:00:18 +0000 (UTC)
X-FDA: 85547132916.03.1F10372
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id 3A0D1A0014
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 19:00:16 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Hravz4zb;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797361216;
	b=hJkhz5EOhSszTWTLLinrzO6YGJsYvfHlwg8O9vNDxMe89dKUPcsv8i5YmzXleFh5ozJ4c8
	hxaBTKXe5g6Jb+wtulTUWIIM40IJkcch6CEQGKoGTunTZONjBtHEE6shbucyp7+RkYRtCg
	eDh+KBRn795WrAeIu3DXtE/ogygULn4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797361216;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Jn6GHP3VXSJ/VdFVXo3eSc6Q9kKsrnhsUWWcUfXuQzM=;
	b=E6uyFGHjz0wBrFmJVyQ0g+lzkDOlWCvjIO9DfzCE0SPNdyfdga6rLhH0osi5ANlUp9y8DL
	UYRK1sS+zXgpe56TSuPb3I0WPzyckcomH2BV1wRp+OBcFt4tQqvizpl6f8qH6CPY3Wt+oS
	Z8qFZlTeYAxJwAfdW4MpzsgSRd0y66s=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Hravz4zb;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0CD8A41936;
	Tue, 15 Dec 2026 19:00:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 618AB1F00936;
	Tue, 15 Dec 2026 19:00:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797361214;
	bh=Jn6GHP3VXSJ/VdFVXo3eSc6Q9kKsrnhsUWWcUfXuQzM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Hravz4zbpy1GBDnAi3HY4H0fQ9v54QpJPf6ia630JKFl1MQPJ9L1wn5gIH8KdbtNb
	 FNbCLM2GmvZZBGzMrb5VHlk5IXuN32lxzMtUKnvdMdK4VaJ8EHSKMh8HGrRjusZU2E
	 88A6KA3HmSGD1V1RTMLobbJajCaECvKc18DIav8IWXzP50/CuxXhSVhZJl7uB/ZwSF
	 IYRmBQzHxKK2ua+yK/TeXcS5hE1Hr6068vigNeLRoXzHqpOU2JAWzVm8GPWlpQBlv4
	 MTJQqMbeD+PmG0IsnRP6khZljbQfo79PYefOemQHPDXAaAhRDvIxe2wgkOC4qAhBeU
	 BgvZiT7qcEZlA==
Message-ID: <fbad0e1e-3e9f-40a2-b5ce-0fd8eb253984@kernel.org>
Date: Tue, 15 Dec 2026 20:00:07 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/migrate: unqueue a freed THP before dropping it
To: Zi Yan <ziy@nvidia.com>, Chris Mason <mason@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
 Kairui Song <kasong@tencent.com>, Yeoreum Yun <yeoreum.yun@arm.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 linux-kernel@vger.kernel.org
References: <20261215141331.35341-1-mason@kernel.org>
 <C1EEB0AA-4A31-45E2-87AE-8819DD5C0A3B@nvidia.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <C1EEB0AA-4A31-45E2-87AE-8819DD5C0A3B@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: n338zhcro7y4siwoytjsfo47mkkm3ofs
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: 3A0D1A0014
X-HE-Tag: 1797361216-814660
X-HE-Meta: U2FsdGVkX19wOgpFdzvngBReO1s010cP489Fs6/LtdYhV98jOazuG6ypbdMhCiRdDZcl3+k83XtXzFE7ZstlsejJJ2E2Y8X9G2diiaFCFTVQ3Wb7yS40HhPPmgfmz8VmTMOmIULeM7voGmDt4gDQHftVCyY0Cw4Z4kLZQD9vC9wfiRLavfPkZxPysMsOoYiWQ2/WIB3QwCeVGNz7ALNJr9sP1veH3mWqZJgg7Y48QWD9hd7mTuarYqGgBpbFFaEBk3m4mBUV+pDjH7LYhlgfKkgzlCbzmyfGu+p8DoFBjl7nl0InowQY0jErAEYAbUBXOt4r6S9YnMb90TzSvnF7mPyhSJogW8qzZiVr6InJhrmQMvKV9tfsssTeYEDaWlgSoRJhUCiE5XNYvENx8bTn2dkW2ynpc3HjUObCs1NnONzAqLmyqWSuvpLnlJjTOCgT79Vy0xFAqNJEiGis2dcpJTclb6+nHM0Sbs1LSDLK0t6sBH4/RG9rMEG8jWcCseBw/JrOV+rM/4WK93EJ4CvbaeDyGjZ1OIgD5XRAhk3+v9LpGC/A012hTfx/8lLcpO1adFSpkG0vkx/GIo/Gt45NS0/MZIFRka6BMpdSrKw3LHzzYlaeux5lUbzWHOy2fq+Wow9aL+g7PL3ZnuRcHKAdPP6V0sRGzuVrbbGu6k73bEW4mKSmX1/tcddD4W04/4fyqcAZc4wTMNL395cPNQMxVscTVRtrTfbyibrvW8oLn5YT62DR6C6OMhFBCnY6O7mm/wguPsInLKsR5ViYIhvzEqevJj0WTwqkOYs+oQ8EXVjNDWM797hGeSQoOyy0M4i46NSUMZhcjzOrfreoBjZm1nGjhxuug0NYFvX5MGdyYc0StMRHDr7s7GA32iq3Y7aicj7WsRM4XYeIu5JFyNqGxl7UVXticaEIXKwAO8JEg9JQMkCMFVqdDQFoixx5reuKszdcPFJOIsJiIqNvJKL
 f/w/GUTn
 YxbB+AfGJixUD8i5I6eoLfZ0kdZed+qVChOX9b63JDQlRH+lc/NVnysmlg9kPK0SxJ/XchWa464NVrRQqSo/Z0C4jxVINXZqpTB6NoPIPMvIGqFCO0BgPZ9KMl6PotyltFbzgPe572aXWlOfqt7zeg4bQZwOzoWb99/LDP59Q6w5gP4q297h/9e9yAbWi01XKxCAbtbxDZdcDs8JMml4GlweVofW3f91IhvHOAaqaH7mFeEbjxKFGKsjD1dsZ7H3+PI3uZ+8POd9Xdc4imamL3OK1b9GFvvteuLxjw0hDpXPtZREqNz8x3SWEn4xlWSj9qZiUo08NyTWs6lD24gy2vh6NQGMptEOuXX4eDuK2gok/YlXQdlcWjGRm+fABZ7w82ymzj0iTXMPCg6QxJD8LQzqh/IdhvQGU99IhtEokJi7QjcAqEu0H2rrSiZswX5fVG+DwfWQokQWX9uJzGQT0OK8l7U09K9m5zezZA0hn/jYLTHj+SpYj1eUiTP+dAQ5Tb2CvvZYgSm47pEY60ncDltPozYCnXjBlPIcHqQ3Tk1zhoZ2w+/y7a4OEzvIjGIkTXGJZ8xSMTVytHgI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 19:58, Zi Yan wrote:
> On 15 Dec 2026, at 9:50, Chris Mason wrote:
> 
>> The deferred split shrinker oopses if it races with the migration of an
>> unmapped anonymous THP.
>>
>> A THP stays on the deferred split queue when it's isolated, unless
>> migration manages to split it. If the process races in with an unmap,
>> migration sees a refcount of 1, and drops the THP without putting it
>> back on the LRU. A shrinker that grabs the THP in between is left
>> with the last reference, and splits the THP as if it were on the LRU:
>>
>>   migrate_pages_batch()         deferred_split_scan()
>>     folio_ref_count() == 1
>>                                   folio_try_get()
>>     list_del(&folio->lru)
>>     migrate_folio_done()
>>       folio_put() // 2 -> 1
>>                                   split_folio()
>>                                     folio_ref_freeze() // succeeds
>>                                     lru_add_split_folio()
>>                                       // oops on poisoned folio->lru
>>
>> This race was harmless until commit fea0f0ed65e8 ("mm/huge_memory: move
>> anon_vma handling into the anon split helper") allowed splitting an
>> unmapped anonymous THP.
>>
>> The fix used here is to test a large folio's refcount by freezing it,
>> and to take the folio off the deferred split queue while it is frozen.
>>
>> Fixes: fea0f0ed65e8 ("mm/huge_memory: move anon_vma handling into the anon split helper")
>> Signed-off-by: Chris Mason <mason@kernel.org>
>> ---
>> This is an AI generated fix for a regression in v7.4-rc1.
>>
>> I do have a repro for this one, happy to send if needed.
>>
>>  mm/migrate.c | 22 +++++++++++++++++++++-
>>  1 file changed, 21 insertions(+), 1 deletion(-)
>>
>> diff --git a/mm/migrate.c b/mm/migrate.c
>> index 7841968dd1f52..7a6d2115b1c53 100644
>> --- a/mm/migrate.c
>> +++ b/mm/migrate.c
>> @@ -1829,6 +1829,26 @@ static void migrate_folios_undo_unused(struct list_head *pending_folios,
>>  	list_splice(pending_folios, from);
>>  }
>>
>> +/*
>> + * Returns true if we hold the last reference to an isolated folio, and may
>> + * drop it without putting the folio back on the LRU.
>> + *
>> + * A large folio has to leave the deferred split queue for that. Otherwise
>> + * deferred_split_scan() could still take a reference, and split the folio as
>> + * if it were on the LRU.
>> + */
>> +static bool folio_unqueue_if_last_ref(struct folio *folio)
>> +{
>> +	if (!folio_test_large(folio))
>> +		return folio_ref_count(folio) == 1;
>> +
>> +	if (!folio_ref_freeze(folio, 1))
>> +		return false;
>> +	folio_unqueue_deferred_split(folio);
>> +	folio_ref_unfreeze(folio, 1);
> 
> This freeze -> unfreeze -> folio_put() sequence still allows
> speculative-gets after unfreeze, right?
> 
>> +	return true;
>> +}
>> +
>>  /*
>>   * migrate_pages_batch() first unmaps folios in the from list as many as
>>   * possible, then move the unmapped folios.
>> @@ -1943,7 +1963,7 @@ static int migrate_pages_batch(struct list_head *from,
>>  			 * was freed from under us, so just drop our reference.
>>  			 */
>>  			if (likely(!page_has_movable_ops(&folio->page)) &&
>> -			    folio_ref_count(folio) == 1) {
>> +			    folio_unqueue_if_last_ref(folio)) {
> 
> Is it better to freeze here and use __folio_put() on the frozen folio
> directly? And we will need to handle MR_MEMORY_FAILURE differently.

I was about to comment the same, the freeze -> unfreeze -> put is quite nasty.

-- 
Cheers,

David

