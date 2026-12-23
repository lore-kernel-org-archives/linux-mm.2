Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 30C5A606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 12:20:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Y7nbJHO2
Received: by kanga.kvack.org (Postfix)
	id EF4D76B00EF; Wed, 23 Dec 2026 07:20:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EA53D6B05B0; Wed, 23 Dec 2026 07:20:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DBAF56B05B3; Wed, 23 Dec 2026 07:20:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id A74C66B00EF
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 07:20:10 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id B11111206D1
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 12:20:09 +0000 (UTC)
X-FDA: 85575154938.18.A43189B
Received: from mta0.migadu.com (out-117.mta0.migadu.com [91.218.175.117])
	by imf16.hostedemail.com (Postfix) with ESMTP id E0E64180017
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 12:20:06 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Y7nbJHO2;
	spf=pass (imf16.hostedemail.com: domain of usama.arif@linux.dev designates 91.218.175.117 as permitted sender) smtp.mailfrom=usama.arif@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798028407;
	b=h7S1xz990s2ic5ETOSe8h5iPkolx07JiOitCeLXaDajTYV/LD94ffr/EIEuBjzbOIAyjNR
	GUtF0QhXiW3zwaxNB6ShZ+tplakULn8Ani0M1aKtlF99v0Z/Mz+2p7MHYsSI7kSiAE9Cyk
	ahk94EsKc7kLCafh0EnuP2WPMG+9dAU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798028407;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KMaHC8bMLkJtM09p53zr/0G7rniztsu6fZ3Du4w+ASM=;
	b=l/G1vTkSKpa9a2Axk1BDw/F+o6gWFYqlsLye4vYetXZttUvRefS6Pr2B0hzrclNN01xegM
	RLVApRhgv+MFDGjhWl07ZrpX4B2ZhHBaoDGnyKnqAATZ6u98k2tykETC4/DakEwOYsJoez
	2RTVkeh0QDTeAuFamqoBz1G7AOYlgAI=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Y7nbJHO2;
	spf=pass (imf16.hostedemail.com: domain of usama.arif@linux.dev designates 91.218.175.117 as permitted sender) smtp.mailfrom=usama.arif@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=UNMZTK3ZBEA00vl7Vba7H5ws5h8+YCwOuiwtPemeA6s=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798028403; v=1; x=1798633203;
 b=Y7nbJHO2lTQARhTQrsNj0RXMft+5McFLuJK19/vkHGcl17w0uQ+ESsY17134kBRqV9K8vwZE
 1GgdeC6ugAe597h5tXhjT3iyVQLR4Hg3+nrqM2GOtuelTOt5QuWa1Zyq7useRnbHxb13zt6bpTe
 777xd1RZ0vaSVz3SwHHdvYUU=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 3d42c4728f10f7cd;
	Wed, 23 Dec 2026 12:20:02 +0000
X-Mizu-Trace-ID: 3d42c4728f10f7cd
X-Migadu-Flow: FLOW_OUT
Message-ID: <2660ea7a-0f40-439e-bf38-14db34dbfb42@linux.dev>
Date: Wed, 23 Dec 2026 12:19:56 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] mm, swap: prefer nonfull clusters when zswap is
 enabled
To: Kairui Song <ryncsn@gmail.com>
Cc: Yosry Ahmed <yosry@kernel.org>, Andrew Morton
 <akpm@linux-foundation.org>, chrisl@kernel.org, shikemeng@huaweicloud.com,
 nphamcs@gmail.com, baoquan.he@linux.dev, baohua@kernel.org,
 youngjun.park@lge.com, alex@ghiti.fr, hannes@cmpxchg.org,
 chengming.zhou@linux.dev, linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <20261217141511.3973653-1-usama.arif@linux.dev>
 <CAO9r8zOE0BgzA049Rq+QQibvxmyrhaRPqbd6U+1Ae4W2hH-uHw@mail.gmail.com>
 <e897bb93-3cdd-44a3-b4b5-a9be122b47e0@linux.dev>
 <CAO9r8zMa_GvsSAN=3_4RNt_FAnDLAbmYiAEkmf-Z2FnNj-XwCQ@mail.gmail.com>
 <e5cf78c9-35df-431a-82e4-bc06340d153e@linux.dev>
 <CAO9r8zP6ibRdzndW5HFm+i48Jekskh8rcQ1aDMG+J9bqQXTNRw@mail.gmail.com>
 <347652fc-1c80-46a3-b9b3-06e98a2bd865@linux.dev>
 <CAMgjq7CBsA5U7tvnpNHwa+FAjiDTQY7mtuigACsgdKW9wPzoag@mail.gmail.com>
Content-Language: en-US
From: Usama Arif <usama.arif@linux.dev>
In-Reply-To: <CAMgjq7CBsA5U7tvnpNHwa+FAjiDTQY7mtuigACsgdKW9wPzoag@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: E0E64180017
X-Rspam-User:
X-Stat-Signature: 1df6u5tgh4534jpdpjyaxa6mmn9mz7yi
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1798028406-573273
X-HE-Meta: U2FsdGVkX19/CueriNI2eGjq1LZOD70wHPu+0/ZPCBGCXvn7q4QWtV5ReaIx9efzWB2vTz3SPMxKIU1r6DzrtjPFLTECX0Dk0/2mkuEaptS52/NQR3fgcvP5FZK1Oiqz/tS7ncXjO1QZgHMUyu2O0HQyNzIghIyGAgPw9NJyVniYKpLojJQIFjDzR9tDyBQ5q0DG8EQ9pFrWIop3v/rzRteY+2LuW3x1l/aFwo0qJGNHq68rcLqvacHmnOObrZiXs60+SrC21L9WpN+uFEmF6+8phWeDiFx5ivVOvJHPXyR9qXrvN7cKvgYGUnR0LMtmxSObIxdJeSe/1h54c6Sm3Y9yegJaeN6oloq1NKljvwzoSyH4Rf5J8eW71jaDq+VQB9HO7TS36LgrsIobzFp4NY2SwyNMRlmTlPu8U363tdwt8ToTHzWrQpK1O/qs5tya2ngN5BoAuK7jsX4jhHTf2QpF69SHvp0u5ntvc/BeOtVreAW8PPMXp4P/1lH8oBa+CfxeIwr3OQ8PYy5RJCZB9qz8qcSFCTGQmGH7pIs+EyqalL5zyUEDFnF+rwW68YeXuRpEpL1xCDQcQd1SVzkeNQlyosMbaFR8AdTMvjC3LGcaBzWDFSaa80Cxejgr6Xm8xhV8B4PvLMhV61/ZvpQUY3Jq2Ougf0SvH+gHKnf8Wu4h5zDiloTWdGjlnFrVd1lV2B3Vs72FmDFpgf8UCm+vcNQYwUu/VydlxLe9F2XDk+o1TOwSXGYXy8FBdv+id7UgOxZ7jtB+Hd+3uDTdxfL4OB6KjhwhZHVrQHn3qWSTcGl8EJghxN3g1VXrNg1HVXPiGr3KqMA/LrOKtIdDsqx0NrPwC/e4zjup5u4buuCQevn+j94gl1fr7VPGGizBaJqNxJv5xPPbv7p1E/6GQVRaxmIjZOqDWPoKMZ5wGtiPFQGTCzcncmade0BbRyifXRz3JLTXqB6fiDisGB7ioUK
 HO2Pdyju
 UUhO6WKOf0iLnRFQJ0YSxFtAyUq3Q6wNxjw1Y5f+d27l+38ZhNknubDG8nF8JoP3Ncu877U4dJkYNjUrg5okfo+kOjyxUrocpnCUKVUZqofJkNAfuaGzYe9B2HTeuTx+ISSRzoulWOL6v2pJpjm8oQIwha1u92lkVO2FZualnDX/+xCERL+8YpFpAO2Jt6zdu1y//w8eAn5x+URObPMhP7bCbPQlTJwHlFiDsOlSPyf/XIzuIfjYGqvA2SrGlAoY9eA1+cmu2ajz/FSTCMfFSzdtbIqCj5Fa67yXkC11vqEnzIX6ws5BgZvjYBokBa5sgl+uh+8UvalWLK/s116mvkMs7RqmM51H3byqmkk6Di/kW1j0nWCVSlGjkS7sbHCZwrmGSfev7g42dlMLUo3EY3R0B3Fd5LqZMUUA8Bi1RGOszKKR8p1jk6l/5EXkH9CKvCsdj6HwAYWLdO5NNjo4z5URWiS+C7ZoOOLFLjmp5jg2eyJcSbrY47hMJ5gvd5OQboxvmk+7HFSEc1GY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 22/12/2026 10:07, Kairui Song wrote:
> On Wed, Dec 23, 2026 at 1:49 AM Usama Arif <usama.arif@linux.dev> wrote:
>> On 18/12/2026 07:56, Yosry Ahmed wrote:
>>>>>>> zswap_pool_reached_full is transient, unlike the rest of the items we
>>>>>>> check here. It could be a sign that zswap is heavily used, and even if
>>>>>>> it goes below the limit it may hit it again soon, but it's all very
>>>>>>> hand wavy tbh.
>>>>>>>
>>>>>>
>>>>>> It's transient, but while it's set zswap_store() rejects every folio
>>>>>> until usage drops to the accept threshold, so those folios go to the
>>>>>> device at swapout, and shrink_worker writes back stored entries at the
>>>>>> same time. The flag can stay set after usage drops, but only until the
>>>>>> next store rechecks it. In a VM with the pool always full, a cgroup
>>>>>> writing 192M to swap needed 244 write requests with free-first and
>>>>>> 19,623 without this check. With a small pool that fills and drains,
>>>>>> the check removed a third to a half of the extra requests.
>>>>>
>>>>> But do we often hit the pool limit in practice? I wonder if we should
>>>>> just only check the shrinker.
>>>>>
>>>>
>>>> Not often: on a given day about 0.4% of our zswap hosts hit it. But
>>>> the ones that do usually hit it thousands of times a day, across a mix
>>>> of workloads, and about half of their device swap writes happen while
>>>> the pool is full. They run with the shrinker off, so a shrinker-only
>>>> check would put those writes in nonfull clusters, which is what
>>>> 2ec6ad932675 avoids. That's the 244 vs 19,623 write requests case from
>>>> my last mail, so I'd rather keep it, but I can drop it if you feel
>>>> strongly.
>>>
>>> Yeah let's keep it if we have data to back it up. I thought you just
>>> included that check for completeness.
>>>
>>>>>>> I am generally not a big fan of this heuristic, but IIUC this is just
>>>>>>> temporary until vswap lands, so it's probably fine, as long as we come
>>>>>>> up with something reasonable and not too tailed for a specific
>>>>>>> situation.
>>>>>>
>>>>>> Yes, it's meant to hold until vswap. Once that lands, we won't need
>>>>>> this.
>>>>>>
>>>>>> Until then, hosts that only use zswap regress memory usage as soon as
>>>>>> they pick up 2ec6ad932675, for e.g. upgrading to 7.4 will result in
>>>>>> increased memory usage of ~180M without this patch within 2 hours
>>>>>> of running one of Meta's big workloads.
>>>>>
>>>>> I was gonna say let's revert 2ec6ad932675 instead, but apparently that
>>>>> fixes a regression from 9a42aed48421, so we'd need to revert both. Not
>>>>> sure how people would feel about that.
>>>>
>>>> Yes, as Alex said, reverting both wouldn't help zswap: before 9a42aed48421
>>>> every device was free-first, which is what 2ec6ad932675 gives non-synchronous
>>>> devices now, and it would bring back the zram mTHP swapout fallbacks
>>>> that 9a42aed48421 reduced. Reverting only 2ec6ad932675 brings back
>>>> Alexandre's regression for disk swap. zswap needs nonfull-first for
>>>> the folios it keeps, on a device that stays free-first for the ones it
>>>> writes.
>>>
>>> Yeah, it seems like we are stuck between a rock and a hard place, and
>>> the heuristic is probably the easiest way out of it. So I am not
>>> objecting to that.
>>>
>>> I am curious though, when did all of this start? The swap table
>>> rework? Or were we always doing something similar and it's just that
>>> new workloads started hitting that problem?
>>
>> The swap table rework. Before 6.18, swap_map and the swap cgroup array
>> were allocated for the whole device at swapon, so slot placement
>> didn't matter. Now the tables are per cluster and freed only when the
>> cluster is empty, so spreading slots costs memory: a fully populated
>> 256G swapfile needs 640M of tables, against 192M for the old arrays.
>>
>> 9a42aed48421 made allocation nonfull-first in the same release, so
>> free-first and per-cluster tables didn't meet until 2ec6ad932675.
> 
> Hmm so if we shrink the metadata down to ~1 byte per slot then we are
> also good? 

It would take care of most of it. In the 2-hour replay from the commit
message, free-first's extra ~180M was ~100M of swap and memcg tables
and up to ~80M of zswap xarray nodes. At ~1 byte per slot the table
part would drop to ~10M, but the xarray still needs a node for every
64-slot range with an entry, so spreading would keep costing zswap
until vswap.

> I have a series for that (discussed about that many
> times... plus the recent objcg_map) but considering the load of
> ongoing works in swap I deferred that swap table shrinking series on
> propose to avoid more conflict, and pushed on other parts first.
> 
> But anyway, having a smarter swap_prefer_free_cluster looks good to me
> at the moment, we can always simplify it later.

Thanks! Agreed, it can go away once the tables shrink and vswap lands.

