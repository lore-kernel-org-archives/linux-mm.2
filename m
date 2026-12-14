Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B0F75606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 05:00:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=b7tRTwFc
Received: by kanga.kvack.org (Postfix)
	id 5B5706B05B2; Mon, 14 Dec 2026 00:00:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 566316B05B3; Mon, 14 Dec 2026 00:00:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4A4B76B05B6; Mon, 14 Dec 2026 00:00:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C42226B05B2
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 00:00:15 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 3EFE01601E0
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 05:00:15 +0000 (UTC)
X-FDA: 85541387190.13.9789CDE
Received: from mta1.migadu.com (out-122.mta1.migadu.com [95.215.58.122])
	by imf24.hostedemail.com (Postfix) with ESMTP id 1C710180002
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 05:00:12 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=b7tRTwFc;
	spf=pass (imf24.hostedemail.com: domain of hao.ge@linux.dev designates 95.215.58.122 as permitted sender) smtp.mailfrom=hao.ge@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797224413;
	b=lmY0oZc/46s9t6T5L5FfmgV1M3Yrckr7UrQ/7kKsL7x3w7uvXkhYAbxBxpEdL7EOEu4Ihr
	dRAKua/vsZ6f15EbpvAkTvuuMD06pXGiHoaMloFC4bYAu+nU67QPdUmqvhHMnCIcOQ3LBB
	VQndDl/87xiUxYDoiVXcBhXpd2ctHH0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797224413;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0Orv8lh7TS0Izv/wLWArs2Od4GlvE5xszQxULUYSY6o=;
	b=smLtpLE5DDgCQJnFfEix6nyvofBqw4Ie3BJTCcyhCzfV/QPilZ58EqisSBjCaAS3wU+J0W
	Y2Vth4LRkN7LMibIWYZ7MCqyUudL+cVJuz8zm8hCKBtKn12LjUcBs9NXX+59YZikkXhIGh
	0nxiN9EUYjTyqBtNp5zTs92SFsfaGhk=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=b7tRTwFc;
	spf=pass (imf24.hostedemail.com: domain of hao.ge@linux.dev designates 95.215.58.122 as permitted sender) smtp.mailfrom=hao.ge@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=meX7ApZ5EmkEuDcrhaE4V8d025MV407cksA/O6UlTpU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797224409; v=1; x=1797829209;
 b=b7tRTwFcQhIt5PCmjfQq9w6eNNoZpq9g9OFpDHa1UNPPHUVMNrQMk08/bvsbQvIaPXR6JMaJ
 znLfEOntxmMBAznddLqlux+Mrx9TshZcZWRup6R8LdEv2Ih7j2eSTpYqyTSLWNX53MPxLMxRCrx
 fu+L3/d6+cC12QmLMB+gnxX0=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 641586c485aee12f;
	Mon, 14 Dec 2026 05:00:06 +0000
X-Mizu-Trace-ID: 641586c485aee12f
X-Migadu-Flow: FLOW_OUT
Message-ID: <cda39e4a-f34f-4dd5-b7e7-8caf9dee0301@linux.dev>
Date: Mon, 14 Dec 2026 12:59:59 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/vmalloc: Fix __GFP_NOFAIL retry after mapping failure
From: Hao Ge <hao.ge@linux.dev>
To: Baoquan He <baoquan.he@linux.dev>
Cc: "Uladzislau Rezki (Sony)" <urezki@gmail.com>,
 LKML <linux-kernel@vger.kernel.org>, David Hildenbrand <david@kernel.org>,
 linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>,
 Suren Baghdasaryan <surenb@google.com>
References: <20261213181635.2596444-1-urezki@gmail.com>
 <f088e7f3-4a8a-48c3-9d8b-bc49a9fdcd96@linux.dev> <ax9q5EhIm12jEM0_@fedora>
 <7413ccf4-eb42-4d89-80ea-e72a033b82fb@linux.dev>
Content-Language: en-US
In-Reply-To: <7413ccf4-eb42-4d89-80ea-e72a033b82fb@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 1C710180002
X-Rspam-User:
X-Stat-Signature: kiczt4pdpxqrqo6ncj9jottyy9aznsod
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797224412-999457
X-HE-Meta: U2FsdGVkX18p5n5EjGDReOTZZvtV4nBa41JcT85LUfVUshq9nYTv2q35dchoc6OAOe8elZyQ0PWTBI3UKpGS1F+7r2bxcAUNckFzNU0gB377k7jpE6/Cw5lsiwyQprfkCMTFIUqazNLNFgdouz+IEr5OFKDStdT9QZsbTwQLe8F+hKPOyGj8jeKY3BFDSZlo+q8+Z5bgdBwz2FnO3iP+Fk0H8O2SM0DlHqxNT1yl+BkNcHMu2oq9VxbKg3ATrAzjbuiFTfryUvTUn0kCft6w71uAEdqLLsunsDckX3SZK7GJ39+5jz9KM7w1dkXiz+9r+zK7Fresuw4Xn5FIUky7XgGaYvvXlV71K8P71pvMRBJotV4kWNwc9tALW1e69xi1v3ol3ZbTeB/plwHf1dvj5l/6rcCx6kqv1LYU6S4eBp4M2+aEJYoHOhOw8szI9bZKlVfxlVIJp7UGcq6uxtK6GfjkOU4QucW72UvGs0L19WHw7X84m+xBX1rqi7I/pTygPeHg8bxRR4wyqJIM3oa9u2GWF+qO9ZstV5L+E5NTmyRjKc3OzqlL1Hjn8i0WvtPxcYzGiI+Ef4j+TBV6J1InkgGfTO9+P5sCqXHJYARNULejHSy5C1AxXz1x1PnKq8G2SNjC4Szkl3LHLiTtNkffFffyZZKkmYFxIU4DjEXxRhkSVH3YufyKxq8jV860moVvw7G5Z4/oVhK/bnvuPOCHYVA7CYlsKC522KsywnpoAUfTlOJ9b2lXeLaoH7swXXTtNpmU9ZRq7dSfuYU33tQLek7DH1EmEetpcBpKDKJa64Tc3uabtzUreD3FzOSbhjdZ8fazmn8LrYwQlqxPrP32GBqvtlvv2amtdcpu+zbEfWWQskj5Ak1StNLTQlrbJHG+CpMuRvUMpgfczTtcXGha4da887FH5bxmz2uFRJaGIxKFLIqFR3VXuF/jAPvdoF3tb0CyIOwLlmqWnh4jt95
 R6PHxGOr
 k2TlYBFitMMuUnVvKTSJpaTYxEdepXuQm1cDe98SAj6fXa3SW27Mc/v1BxM+YSUMHNDwEfa4420CPPLwnFBwUyHd3SysDj94O9pfNh2P6DAPD4J0SPiaCFgnlMKcIvi0DK1CqLJ0EXz5IvDs1AHGzR5ZeJ5DL6I/dtwIjFlJjhTRmhFgdWliA7Jzz7d/nrpok/7Q951C9lVCZQLZfAk604AATizD1DMWvRatLtUxYnNUTOuOHpTq08tqWH+CjD8hQGLdjXm14WIsTJeeDNCwSfVWjL+Qbb1Ml88VA3Hg3ipT4JzFPCzht7IJr6e78whqDqyyL3NOQG5KYhP38vorENh0kQ8QZnt/12TJ8n8Ym0l/oUQIhHVFoRtYlRGAC8Neq8eN4NBSAZoeNcca4qT93ZOqnhfeHfQtgUG3AOWWF0B7ZDKnzkOEgbWX2P1KfyWs4+sq2gWEAgARvfChBmpxAo2VAF58x1o4DehpJMtSrqzBbqCI21tuaQpbLoLLWSAEKJ9Dzks5+pwxgiEZfJDCfOUnyNBjxUiz+KQFaRzoZRCf7Z5H9dG84TVUcOIaugOTQ5tOYp1rdDEceYloFM18nbYCdobJwE+/SMRqahajLT7yD2SgfADjVDimbgFrjpRGQsjdj6HEhTedorTo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 2026/12/14 12:57, Hao Ge wrote:
> Hi Baoqun
>

Sorry, my brain short-circuited and I misspelled your name, Baoquan.

> On 2026/12/14 12:04, Baoquan He wrote:
>> Hi Hao,
>>
>> On 12/14/26 at 10:09am, Hao Ge wrote:
>>> Hi Ulad
>>>
>>> On 2026/12/14 02:16, Uladzislau Rezki (Sony) wrote:
>>>> __vmap_pages_range() may fail during installing PTEs. When
>>>> __GFP_NOFAIL is specified, the attempt is retried without
>>>> clearing the PTEs left in the previous attempt.
>>>>
>>>> The problem is that, next attempt will trigger a kernel splat
>>>> if PTEs have been partially installed within the mapping range,
>>>> the __vmap_pages_range() fails and the retry loop never makes
>>>> progress.
>>>>
>>>> This can be reproduced with a map fault injection:
>>>>
>>>> <snip>
>>>> ...
>>>> WARNING: mm/vmalloc.c:586 at vmap_pages_range_noflush_walk
>>>> CPU: 33 PID: 2091 Comm: vmalloc_test/36
>>>> ...
>>>> <snip>
>>>>
>>>> Fix this by calling vunmap_range() to clear the mapping, flush
>>>> the caches and TLB before retrying.
>>>>
>>>> Cc: David Hildenbrand <david@kernel.org>
>>>> Fixes: 9376130c390a ("mm/vmalloc: add support for __GFP_NOFAIL")
>>>> Signed-off-by: Uladzislau Rezki (Sony) <urezki@gmail.com>
>>>
>>> We are still discussing whether __vmap_pages_range should perform
>>> its own cleanup on failure, right?
>>
>> Yes, Uladzislau mentioned your patchset. I would keep the cleanup at
>> the caller side for this fix.
>>
>> __vmap_pages_range() has two direct callers: __vmalloc_area_node() and
>> vmap_pages_range(). The latter is used by vmap(), vm_map_ram(),
>> vm_area_map_pages(), etc. Moving the cleanup inside __vmap_pages_range()
>> would change the shared error semantics for all of those, not just the
>> nofail retry, so it needs a separate audit.
>>
>> If you want to move the cleanup into __vmap_pages_range(), that's a separate
>> refactor and should not block this one.
>>
>> And besides this is a real issue, even though rarely happen. It's
>> reported by AI, David collected them and distrubuted to maintainers for
>> urgent handling. You can continue the rest of your patchset.
> 
> I didn't know the background story, so I missed that this is an urgent fix.
> Sorry Ulad.
> 
> If that is the case, I think we should add 
> Close: https://sashiko.dev/#/bug/linux-a99dfd25-ba6c-40a4-94db-2046a2d97d70
> 
> Reviewed-by: Hao Ge <hao.ge@linux.dev>
> 
>>
>> Thanks
>> Baoquan
>>>
>>>
>>>> ---
>>>>  mm/vmalloc.c | 5 ++++-
>>>>  1 file changed, 4 insertions(+), 1 deletion(-)
>>>>
>>>> diff --git a/mm/vmalloc.c b/mm/vmalloc.c
>>>> index aeb1cd4a5385..ff04b4581dc4 100644
>>>> --- a/mm/vmalloc.c
>>>> +++ b/mm/vmalloc.c
>>>> @@ -4153,8 +4153,11 @@ static void *__vmalloc_area_node(struct vm_struct *area, gfp_t gfp_mask,
>>>>  	do {
>>>>  		ret = __vmap_pages_range(addr, addr + size, prot, area->pages,
>>>>  				page_shift, nested_gfp);
>>>> -		if (nofail && (ret < 0))
>>>> +		if (nofail && (ret < 0)) {
>>>> +			/* Remove PTEs before next repeat. */
>>>> +			vunmap_range(addr, addr + size);
>>>>  			schedule_timeout_uninterruptible(1);
>>>> +		}
>>>>  	} while (nofail && (ret < 0));
>>>>  	memalloc_restore_scope(flags);
>>>>  

