Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 59F8E606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 01:08:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VrVJDwAd
Received: by kanga.kvack.org (Postfix)
	id ED1C26B05B1; Tue,  8 Dec 2026 20:08:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EA8A16B05B2; Tue,  8 Dec 2026 20:08:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DBEB66B05B3; Tue,  8 Dec 2026 20:08:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 4B0C46B05B1
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 20:08:37 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 85D1DC029A
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:08:35 +0000 (UTC)
X-FDA: 85522659390.01.90D0BE5
Received: from mta1.migadu.com (out-182.mta1.migadu.com [95.215.58.182])
	by imf07.hostedemail.com (Postfix) with ESMTP id 6959D40012
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:08:31 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=VrVJDwAd;
	spf=pass (imf07.hostedemail.com: domain of hongfu.li@linux.dev designates 95.215.58.182 as permitted sender) smtp.mailfrom=hongfu.li@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796778513;
	b=fezJ4mZKc7yXyWpWCct4ygflHk34jHbMdCL0KizByMdQrgV32NqdzUtypP7534WEyPqicx
	23zJUeaZmIsdsF959z7DzpV8p+pQK394Q3JqNWXOmBAfZqd6Rrm9/FWtF4D2CuOWWmlrLp
	jJ/063zSjbhbkAk2SgsW1H3XGjYQrfI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796778513;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=js9/o81rF9KgRNpOd8DwVGA/1JDZmMFuqj59wP4Kj1o=;
	b=qlbp6GJfJP+5lP4X+WXFUUB9R7KnWDYi6idMVW+RjXTDpWJXPlrYShHhDfQ66MDqqcvqFl
	A9MKEMBiar3t9VJ8kN4+zdM0ZsEuG7fmLBIFbYFHoeqcQOkVpg0b3Z8gnuBhlyx3t21H3l
	MfYCnQ+dukpd5RL16XxDdQpDo2e8MWg=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=VrVJDwAd;
	spf=pass (imf07.hostedemail.com: domain of hongfu.li@linux.dev designates 95.215.58.182 as permitted sender) smtp.mailfrom=hongfu.li@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=2TazF6rCi2dMjDIy484qFbR4otxNpy2PuGensMg5cY0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796778509; v=1; x=1797383309;
 b=VrVJDwAdwmIn6hQcXJ6uGPsYyC61XhqxWZ7npYcFtR/OkAEAkE+QPybs8fXwqiGozm57P0su
 O7r5skUuB8MBGip9hOfqIHZ80p0zLzAeaOcOfOUzBWiNUs8azMq1MmMioNay/QN3JanB28xZOYx
 dD2Xfiw5CL3MXCQ9Czgszpuo=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 4b03fc1297020e8c;
	Wed, 09 Dec 2026 01:08:29 +0000
X-Mizu-Trace-ID: 4b03fc1297020e8c
X-Migadu-Flow: FLOW_OUT
Message-ID: <a1328b2d-e5c5-4ce9-9494-87371ac6d547@linux.dev>
Date: Wed, 9 Dec 2026 09:08:24 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: hongfu.li@linux.dev, linux-mm@kvack.org, Hongfu Li <lihongfu@kylinos.cn>,
 stable@vger.kernel.org
Subject: Re: [PATCH] mm/hugetlb: always wait for free_hpage_work in
 test_pages_isolated()
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>,
 Ge Yang <yangge1116@126.com>
References: <20261208-for-hugetlb-patch2-v1-1-0ef4fe6c7bed@kylinos.cn>
 <2c17745e-e5cd-43ad-b8a8-4e6c81ded7db@kernel.org>
From: Hongfu Li <hongfu.li@linux.dev>
In-Reply-To: <2c17745e-e5cd-43ad-b8a8-4e6c81ded7db@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 6959D40012
X-Stat-Signature: 13x9a75ufj8fikeabhxyq6jjyfw16mx6
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796778511-19105
X-HE-Meta: U2FsdGVkX1/ylZQMwHqSzjGMDhqQ3i7S7OSMthcSamxlG1K4Wn92U+zE6LRDOqwvCMX3NIW0EwB7xFqdGJancNrPmcDEYG/6DWhKPPVHB+6/XzuHlFoUtl/tuVoVVhQLzUU87LDSNmFptcEg2Oq7oe+yvUnlYpnpsCQl+o6Y3Vnj8iPGiLEpvCKAPeC4j/9qC0N3fTH/ufsRe++Ourv9zn8XVU1t3j7f/Ft0JL18UFxF1O4CW/Ah9lpYI2h4wyDWEBvuJ+wnPy7tjm6bPjojhNxjXU0m4zTSLiLDe24Oj/k6Em2jrEdLWPaPM6L+UlcMhL4GDK51eVLanmfYXosr4qvYD7HpqF8zXlkmfaFMPmpQY3u3DMxrfGFTCCrZJSjEwUrm6W0O79gtAZc9sOXn4MWDpNcBE2LYK+gmiJ38Fxc2/tggSzhNpfP8KymUlOYdUrdnlxEJ7u1Lc7sC2XdgLOlcs8PboImcOK7HmLXlSjBTaE+pfog+oEny/FFnhzwFQE6OjHVoVl+8MoCv+M46S7XJl7W0DXGxlvlnwWRsZmowvVaQHOwbpys/W1yLwzqH4MXgKWRo8Oj6ruY7BenMdEkEXQ7lZVXpLnqBZCHU3qraCySZ2iRJNJCiywy95deU5OYzVg0mMkMvSyijUeyI8JsmlZ4mBJJLUNmnGepQ9bUZMvVl0CLHI/GuVHaq5CF0Jw9iNFX9H/ExRp2wxbkOra9Eitv70A/hVDNEgNqr00/1hfpah3glORkfmSVLIqir70ZDu7PhpJfGd9tMbh/3nRhIrXRtXsdvycTkiZF8ABWFWtaE2idDsWpJPoinEt/rzXY3PnuCtQ2DAJbE+O07P9ZA9jEw/aKUjDpss/OXu7TivVFi/d7m3Z5tej9TXh62rf+y/4HhVJxqpjxG5732UlmbKEUBAVR06obKn1jbMrC0wIs4ov4xfueMh0m3AKj56aPo9T2a3gCTtLkPTji
 2YfJtthP
 1Iyp1UaKf6mDq2oZ56/3aRv49KEMCZQns39mgmOb6G3Gm5CO3+0Vk11/q2uHdtoFXgdfeysTIc5gJ+3UwOkXTDwXWPExwF56Gm6hC+eLttdhTuWzEi7L4iBpRh79NkR7ArP0QbJHRLru5HI9LPPvzaTgDuuqjJKy8yHhZa/PVGelQdhkGi2+XDi3VvYTgc7ao3deb4SnPoswFLcpyTCpH6DlmdnAfJF9DqVOoFFpFYjtmKHEyq2aAgyo8UFNShpa7la57TTfrbOIj45IKRV5oluw0/3TmuccmHAJYa1dlcYMrl4YvrxcBI0equ87ndQqW0SGHy4rVwUCheXGH3eL1da0tzfaF7NmEeH0OoshWnh1LPAJVLu9Th+wiXF1VUbT9NqDKZtJ8Om01T73U3Bwdewr4k1uqMeMOBqF2WC3ClivHgNTy0z7fMKIYK+qZnYtFIWyKgO1cFgKYYjSvACCZr/TsT7wb4DMZT+AUlz5CwyizU923sgJJhdRXjuv13XosN9HLN07hLL/WB7DwNsO4+TOxDYFtbCv6+FtP51S7j6ZtM4eDhOswaTfLQqdrmZvwSEMgN9HPUM4UMeI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


在 12/8/26 21:27, David Hildenbrand (Arm) 写道:
> On 12/8/26 14:15, Hongfu Li wrote:
>> From: Hongfu Li <lihongfu@kylinos.cn>
>>
>> wait_for_freed_hugetlb_folios() skips flush_work(&free_hpage_work)
>> when hpage_freelist is empty, but free_hpage_workfn() calls
>> llist_del_all() first, which leaves hpage_freelist empty, and only then
>> walks the detached chain, restoring the vmemmap and freeing each folio
>> with cond_resched() in between. The list gives no indication that the
>> work is still in progress: while the worker is walking the detached
>> chain, hpage_freelist stays empty and the folios are neither in the
>> hugetlb pool nor in the buddy allocator.
>>
>> test_pages_isolated() can therefore run in that window, find
>> PageBuddy(page) == false for the folios that are still being freed,
>> and fail with a spurious -EBUSY. cma_alloc() then returns NULL although
>> the memory is already free.
>>
>> Flush unconditionally; flush_work() returns immediately when the work
>> is not queued or running.
>>
>> Fixes: 67bab13307c8 ("mm/hugetlb: wait for hugetlb folios to be freed")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Hongfu Li <lihongfu@kylinos.cn>
>> ---
>>   mm/hugetlb.c | 3 ---
>>   1 file changed, 3 deletions(-)
>>
>> diff --git a/mm/hugetlb.c b/mm/hugetlb.c
>> index a0f25fbb1a74..6264a0495a0d 100644
>> --- a/mm/hugetlb.c
>> +++ b/mm/hugetlb.c
>> @@ -3058,9 +3058,6 @@ int replace_free_hugepage_folios(unsigned long start_pfn, unsigned long end_pfn)
>>   
>>   void wait_for_freed_hugetlb_folios(void)
>>   {
>> -	if (llist_empty(&hpage_freelist))
>> -		return;
>> -
>>   	flush_work(&free_hpage_work);
>>   }
>>   
>>
>> ---
>> base-commit: 6855c02e7d65a8539dc3f8a24946c1ff9bd81361
>> change-id: 20261208-for-hugetlb-patch2-531c0845b3e1
>>
>> Best regards,
>> --
>> Hongfu Li <lihongfu@kylinos.cn>
> It's probably best if you send multiple hugetlb fixes in one series. Easier to
> track.

Thanks, will do. I'll group the hugetlb fixes into one series next time.

-- 
Best regards,
Hongfu


