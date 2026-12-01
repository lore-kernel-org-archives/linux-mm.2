Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AF26A606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 07:06:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Y947fDll
Received: by kanga.kvack.org (Postfix)
	id B0A2F6B05B4; Tue,  1 Dec 2026 02:06:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A44AD6B05B5; Tue,  1 Dec 2026 02:06:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 933C96B05B6; Tue,  1 Dec 2026 02:06:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 70F8D6B05B4
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 02:06:30 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 008E3C0DAF
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 07:06:29 +0000 (UTC)
X-FDA: 85494530898.30.9414C4B
Received: from mta0.migadu.com (out-249.mta0.migadu.com [91.218.175.249])
	by imf04.hostedemail.com (Postfix) with ESMTP id DBCD440002
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 07:06:27 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Y947fDll;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf04.hostedemail.com: domain of lance.yang@linux.dev designates 91.218.175.249 as permitted sender) smtp.mailfrom=lance.yang@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796108788;
	b=LLj1t29daijVRiYnDuHs7JdegzbhsJ5KLIBWKIqIMugG+wEkdGNzGj93Uqn1k4ZYP5l+Wd
	F4pN62fAovv2siLGli6PAA+0Tuw5U5Z5Y248WPQ2+9T+c6rjWZSW4wboBDXQzt+vZPECJy
	35qWR8eQbCDWsQAD7aSuWmhN9QTExNc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796108788;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=P0zmpex06t+fffQh/XqwT5j1ST694ZAxk3IDbqJbHL0=;
	b=4yF2p+c+hujiRu0fbu7FAVsemT4czNMxxe3GkDAqRqsm0YMUZLw4Vu2gZJQO9LgqkDNNmR
	jMwwDjV1m1XYIdKQvMviEOXzGVZQmxbCkNzw62BBy5sXibo2AevVjZsEyDw0JE1v8YGyg/
	VFKUvij1KmoNJ++iVhdLUVP5emslZ+g=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Y947fDll;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf04.hostedemail.com: domain of lance.yang@linux.dev designates 91.218.175.249 as permitted sender) smtp.mailfrom=lance.yang@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=f5MpiEf63ScJNm0EAyZnP9syvuH6ikO9KFcnWs25xVM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796108786; v=1; x=1796713586;
 b=Y947fDllAbuLKvRi3Uk+GGlGmZRAXiCHcWpO+C8addvNN+Z8EwxgycRsbOL6p+6iwGZN3e59
 HNNS7dqEMldqK5z1vXEdNaCqHh7nPr3Whhul53CMNoYXP3frYlgLlZIVrlS6qpHcS8PyEb+1sUh
 uXZmF9N/G+qXUZVk78QJuXNA=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 3512a8da6125ac2a;
	Tue, 01 Dec 2026 07:06:25 +0000
X-Mizu-Trace-ID: 3512a8da6125ac2a
X-Migadu-Flow: FLOW_OUT
Message-ID: <abb4c10f-1b7d-4d83-a521-8ba4c927409d@linux.dev>
Date: Tue, 1 Dec 2026 15:06:19 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 4/6] mm/hugetlb_vmemmap: open-code free_vmemmap_page()
To: Muchun Song <muchun.song@linux.dev>
Cc: songmuchun@bytedance.com, osalvador@suse.de, rppt@kernel.org,
 david@kernel.org, akpm@linux-foundation.org, qi.zheng@linux.dev,
 linux-mm@kvack.org
References: <20261124110530.3004071-5-songmuchun@bytedance.com>
 <20261201043508.24503-1-lance.yang@linux.dev>
 <FBFB20BF-3687-4883-AC6A-29F7DF1B504E@linux.dev>
Content-Language: en-US
From: Lance Yang <lance.yang@linux.dev>
In-Reply-To: <FBFB20BF-3687-4883-AC6A-29F7DF1B504E@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 6gzaog1h4bf7qhysqk7a6jdp85yu3uqj
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: DBCD440002
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796108787-151481
X-HE-Meta: U2FsdGVkX1/C2hc8LuZQqZaBP+6QkfZ51bVzMHwnHhLNz4/m194igbsECpwaNumYUCYQcVNHUBijKPM0R5594/4oWhL33UeG74E5aOq0Kcg9TyD1zaH2zu2CpENyY7G9cSRHX5HFZY+BBL6l0sKdv4KwT9WuCDkjC+0kBS6jmgcY0Re5s/XodmSoLDJdf8FlI7NT60RCASj8S75s7ux8Q0v4HdYJpeDpv2taGxP485cVdr+t8JDEq8I2eiqx1e3ZN+JFY2hwduRsmvI+71SZ6YW2tl5k9IErXQZq8pkVPmqheES4ly4E2OJRJ4P27dyZL7jULIGmnaJ1btVq+0lCl6RaJ7iVa7yq43xbO4hS4VTn8Yn9fR/vZZsNIMClWl6zAgbdAjeDsqr6WUrxGKrnNPBLmVO/UQl500y+Qx1SSWpnEgReOsvODQqAOXeYdiVhxZmOjkcloEkD0A2a0AWKE1UPZi9sVP8JTordaoXjALNl85Ujp4nU+C2h2aVKRMWuw6dFONkG4n5vb5PnUfBCkUreBdBmh8vQNLuHEnvJA+kqEJOBBCK6RJVBp4ZWP+geotIgsdjwu/Lhiy4kTBH9LBEfuDqOnGclkQW42+OvxpuM4wa2vJtdMmO46++e4oSqBr6VpCNjMfQzkxsB8KTHrjLoylcc+3lGAlEGVLc5T3aot0BjRK2G9kr85KVg37Xb66R7S9BXAFIZUSoC+rlfvt3oDKCkQcvL+GW/lk2ESlILamO31iHAaxyzr7PmuguPGVkxSB2eIMnLaYN9my+SNtdDrWGefPrJG9ZMDPcZWxvQxXKw6Zw2L1lWMwz5wg4x0MqgSukWBKCSPm3t4AQVFNfQGtfn6ciInVCSKhjBhHGo7YAQ2egIPepeQzk3xbHbAQdeCNGP9WE5g0BHbDUFODRPC6WTtF89Uysui0sIdX5xu3WD8/rqeeiIpzFDY/ZzIbO0AoQkPNL5jL83Muj
 AWTWkbWJ
 G+F0OvUk2c0k2AvLxKooHIf1z4Et7Cp3447n0u7EYuBdW/2hkcxvIZK3+SDU/eWgmD0Uhi6prNWV7pl3+QUGTshQESenn4xrmtoATgOqGWsfDF25yWkZ8C9WXZmJqldYWTqkuISNyXEVnYbL46NgG74zqCNix9YFDaBUJVfOIvQy9xvwAx2XkCPh4KMXGBBXwGU29nM2HwA+SQg2DeYEn5S65aszUOoQt4YlMDr94R9ooMSonXQd3uTlmyK4fvcvVgDGeOzu+avGWUObIsse/ze5HCzDVdVlMmrJnjKXi1JRtJ//DrimXLd/Gu1W3tzlv3TXCalSbkMDw1GTKNfMwU6iWRFWZQXMZlZl0dRXZYu16zFmh63yFrG+F7xCWTn0puEyXAfKpWt6wIsBkSgS3Ti9wszgHiIjSLEFoL8EfmUcw5EvS+9EiqRn4NXeRrXQ7W4bDPYEGoX+mLIY7iaW6bfbgt+//bueOMz1Arv1kV6U/7+IEMu1ZlP0mNeqVDD63BZKLYbOiXlfPKs6nWefMppFVvteYodTTTFLbLJyS7HGwHjXboboh5s27aB015p8MeHB6a5q6PIQXVYc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 2026/12/1 14:14, Muchun Song wrote:
> 
> 
>> On Dec 1, 2026, at 12:35, Lance Yang <lance.yang@linux.dev> wrote:
>>
>>
>> On Tue, Nov 24, 2026 at 07:05:28PM +0800, Muchun Song wrote:
>>> free_vmemmap_page() has a single caller. Open-code it in
>>> free_vmemmap_page_list() and remove the helper.
>>>
>>> No functional change.
>>>
>>> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
>>> ---
>>> mm/hugetlb_vmemmap.c | 29 +++++++++--------------------
>>> 1 file changed, 9 insertions(+), 20 deletions(-)
>>>
>>> diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
>>> index 4ed2db189f59..7ede6b6fb4eb 100644
>>> --- a/mm/hugetlb_vmemmap.c
>>> +++ b/mm/hugetlb_vmemmap.c
>>> @@ -172,30 +172,19 @@ static int vmemmap_remap_range(unsigned long start, unsigned long end,
>>> 	return 0;
>>> }
>>>
>>> -/*
>>> - * Free a vmemmap page. A vmemmap page can be allocated from the memblock
>>> - * allocator or buddy allocator. If the PG_reserved flag is set, it means
>>> - * that it allocated from the memblock allocator, just free it via the
>>> - * free_reserved_page(). Otherwise, use __free_page().
>>> - */
>>> -static inline void free_vmemmap_page(struct page *page)
>>> -{
>>> - 	if (PageReserved(page)) {
>>> - 		memmap_boot_pages_add(-1);
>>> - 		free_reserved_page(page);
>>> - 	} else {
>>> - 		memmap_pages_add(-1);
>>> - 		__free_page(page);
>>> - 	}
>>> -}
>>> -
>>> -/* Free a list of the vmemmap pages */
>>> static void free_vmemmap_page_list(struct list_head *list)
>>> {
>>> 	struct page *page, *next;
>>>
>>> - 	list_for_each_entry_safe(page, next, list, lru)
>>> - 		free_vmemmap_page(page);
>>> + 	list_for_each_entry_safe(page, next, list, lru) {
>>> + 		if (PageReserved(page)) {
>>> + 			memmap_boot_pages_add(-1);
>>> + 			free_reserved_page(page);
>>
>> Might be worth keeping a short comment explaining that the reserved
>> vmemmap pages here came from muemblock. That's why we free them with
>> free_reserved_page() ;)
> 
> I dropped the comment since it mostly restates what the code is already
> doing. Given that a reserved vmemmap page implicitly comes from a memblock

Ah, I see.

> allocation, the intent seemed clear enough from the code itself—happy
> to keep a brief note if you think it's still helpful for clarity, though.

Thanks, either way works for me. No strong feelings about it :D

