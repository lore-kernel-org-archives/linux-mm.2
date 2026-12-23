Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6D7AE606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 12:24:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gVoZRGC/
Received: by kanga.kvack.org (Postfix)
	id 7FA506B05B4; Wed, 23 Dec 2026 07:24:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7D1666B05B5; Wed, 23 Dec 2026 07:24:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 711656B05B6; Wed, 23 Dec 2026 07:24:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id E0FD26B05B4
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 07:24:52 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 68E89A0712
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 12:24:52 +0000 (UTC)
X-FDA: 85575166824.07.35E0445
Received: from mta0.migadu.com (out-189.mta0.migadu.com [91.218.175.189])
	by imf09.hostedemail.com (Postfix) with ESMTP id 5F801140007
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 12:24:50 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="gVoZRGC/";
	spf=pass (imf09.hostedemail.com: domain of usama.arif@linux.dev designates 91.218.175.189 as permitted sender) smtp.mailfrom=usama.arif@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798028690;
	b=kmIhBIAaIrn4+YJiMYIiDHx9MpBFx1ruqJAPRz4v5AAvBrDiXhGdPL7Xh/PruATIJ65U7N
	ARU4lZ8fwm849esENy9nRwOkSLCsrw4b8ioDV8Zqdid7YqGSQmCjSqAVVBWM4LQ339X6Hc
	0XudS3vjK20DwcPlZD/9EYe4gBLXPwQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798028690;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hbfF+HhasksbutFW6PfiYKVsZYZYE1+sJfo8ijlmAe0=;
	b=Rf/ca/4QVBTBXX3xtcGQPzMajOnkDE+igdKeRDPCSLcrOEK8Ntk2ZItGX5YZiS5zHJ6ZRP
	/euHveRrU0td4dZWji8DnZOrFg3Fe136w4Cex12YCrdQ0sv4M3jtteyslKPMQruVe514zw
	wXr1Y9QKs9snPTyGNpDBx6jJ6oyiTDM=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="gVoZRGC/";
	spf=pass (imf09.hostedemail.com: domain of usama.arif@linux.dev designates 91.218.175.189 as permitted sender) smtp.mailfrom=usama.arif@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=M/PvXfuQERVODYEQCbpvSOP55lKRwa89ckrmUm975xo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798028687; v=1; x=1798633487;
 b=gVoZRGC/TC4mwRKGApnUXGeFUzmnP9qisAdCCoST6pVXCSZnoHHMdTIeec5vCIGe4bBa6Ruj
 Qt22jFQyBWelJ5d+PV5sYCTtj4DFVogTn+BAUfizEOA4bz4EYR6igkmEVbgbPIw0++5MfiTHp1q
 Vv4g1Fp6DOAZ2Vu8COfBFi0E=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 93ee13dd57f32d10;
	Wed, 23 Dec 2026 12:24:47 +0000
X-Mizu-Trace-ID: 93ee13dd57f32d10
X-Migadu-Flow: FLOW_OUT
Message-ID: <376a6105-9d36-4041-81fb-649b1951e5b0@linux.dev>
Date: Wed, 23 Dec 2026 12:24:46 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] mm, swap: prefer nonfull clusters when zswap is
 enabled
To: Nhat Pham <nphamcs@gmail.com>, Kairui Song <ryncsn@gmail.com>
Cc: Yosry Ahmed <yosry@kernel.org>, Andrew Morton
 <akpm@linux-foundation.org>, chrisl@kernel.org, shikemeng@huaweicloud.com,
 baoquan.he@linux.dev, baohua@kernel.org, youngjun.park@lge.com,
 alex@ghiti.fr, hannes@cmpxchg.org, chengming.zhou@linux.dev,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <20261217141511.3973653-1-usama.arif@linux.dev>
 <CAO9r8zOE0BgzA049Rq+QQibvxmyrhaRPqbd6U+1Ae4W2hH-uHw@mail.gmail.com>
 <e897bb93-3cdd-44a3-b4b5-a9be122b47e0@linux.dev>
 <CAO9r8zMa_GvsSAN=3_4RNt_FAnDLAbmYiAEkmf-Z2FnNj-XwCQ@mail.gmail.com>
 <e5cf78c9-35df-431a-82e4-bc06340d153e@linux.dev>
 <CAO9r8zP6ibRdzndW5HFm+i48Jekskh8rcQ1aDMG+J9bqQXTNRw@mail.gmail.com>
 <347652fc-1c80-46a3-b9b3-06e98a2bd865@linux.dev>
 <CAMgjq7CBsA5U7tvnpNHwa+FAjiDTQY7mtuigACsgdKW9wPzoag@mail.gmail.com>
 <CAKEwX=PhUvwHYv0_Zhy5GWoSgPmKK7cHgTGbYsvHKQFV6NGw7Q@mail.gmail.com>
Content-Language: en-US
From: Usama Arif <usama.arif@linux.dev>
In-Reply-To: <CAKEwX=PhUvwHYv0_Zhy5GWoSgPmKK7cHgTGbYsvHKQFV6NGw7Q@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: k4k7thoq4m3cd71f3eog8e34869pn1ym
X-Rspam-User:
X-Rspamd-Queue-Id: 5F801140007
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1798028690-27827
X-HE-Meta: U2FsdGVkX1/+3ve/KDVq3mO/G09NvmLuIG4Cup1pC2XtUR/5nAPWLJU//ZE/P+RgztT2ylGrlGNeAemMNSKGxeQWLtu0QvF3lMqhwJIZnQabWbuDPzTMqXS4uAYqSdCLp3nAo3UY29B60cvy7ZFH6hGBwzRBwQ4eskpgZJIKr9xCAJvhiI1Cl6baAtmYqKAEvjvXDblUAQurqhIiBUxNqNOOJbcKhTzrDZkyEhGdh61y6KeDZrqjKhW2B4s+y3Vcn8sOJdZ51x7aOlmjFp4tAmVqiu1+eT05rD4u1A0vActY22DNVyZf0ZpvBnTMkgthCRcwwBqg7tuz9NQQaxf0ibdiQHjOX4vhhV1gdTDHKWjgOi2PrGAW5Co8C422aR5luunaTnLKz5PXv5gnJdI2dML7jXKfqBZdUP0/ZrMLOhdj6U8955AT+tWwCW2ePHXL2J0lCw8yfskZxGVfdQH/eT2JifkG95Vub9BZrHgeG4qwc5D/LUANanY1bh5zhEPBbHnVIgsCx1ZRHLok/mqPRweJi6SqcIITeiN/7+3hYcy7HFJuxiqN69RBommpWz3N5fjQLQCRGgaikV+zq4ZvNfAvlWUr41M2dusmuE/wAfKCtxgAp4ck5amKMRcLCkKv9+wDApPi9zxweMk1hPSKbIf+or2OIKGL4tBm8c00Jh1pP3E8N2+3DtyUnzNSqxqLgtePocjAMpBo2edjixhgOfv7F7v7U04vNWkOr25WFknkLOB5ey3jd+P3N4bhFNL4NBNh/0joWE3AU7aTKhs+GhC6S08h/P+v1rsOGYga1tuJkoijAbtz4G1iVkiVGQf8pgzsSz+X3KTw0U8grwXM5f77baLaezNhhxe3lhjUenEHc55TKW5I9g/l4J03lVToc9tvfnXX3ORXI/1y1+qsoLSsQCahwMi+vhgYx61SXj5/8Uch5NQIdyjwd/mllxnysqBePqSoFheAXf3IYOL
 g+yoNdxz
 yckDh9lLG0aO1s3lnInnvQvjRN1I85HM/EfMrAsNG5yjzGHQJfHfuZd3jXOMHatHlaFvoK3VstFW8GheFW7LqZOaQ2n9j2IuJr6bIpU02aDlI2ooEiq1q4uFgUUhdwIWjqNpD/cRdYzG/xrsQzAKTig5d3QCO1xctzwIe6dSeDMAcNhUEqn53z9G7tdPe0JvKcRKiv85TQHj0QoEqcg1bqsdI/1Q3+BqHJ1YfWpeCC9di8zO8OnuqD6hR1s3HKUQbqXH020vmI3/VFvCnDinhFITHWK2u2c25yztjWadSG06ItQQ1WzYIO/PwCtw4a3eH4e6kliucUsmfV5ySPCmLx+02rD8yA4pBLhIi3/DsisX1CkaVZlmtMOIhefNgtzaZDgOj6SJffl2y5U++1tsMvrBS/B9OSmqWh7mxC78JI3kcXOPF517LKGDG66yZ1H1JDsy+7KeU2rPjhHOyFaxt3E2UT2R7Ei/OfGsavTCFmC4NF5BkPZLEp0rcszxJ1sO9gfW1hMw3jY8bEXiL7cc10tGN0FFi1aQQZH0j
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 23/12/2026 00:28, Nhat Pham wrote:
> On Wed, Dec 23, 2026 at 1:07 AM Kairui Song <ryncsn@gmail.com> wrote:
>>
>> On Wed, Dec 23, 2026 at 1:49 AM Usama Arif <usama.arif@linux.dev> wrote:
>>> On 18/12/2026 07:56, Yosry Ahmed wrote:
>>>>>>>> zswap_pool_reached_full is transient, unlike the rest of the items we
>>>>>>>> check here. It could be a sign that zswap is heavily used, and even if
>>>>>>>> it goes below the limit it may hit it again soon, but it's all very
>>>>>>>> hand wavy tbh.
>>>>>>>>
>>>>>>>
>>>>>>> It's transient, but while it's set zswap_store() rejects every folio
>>>>>>> until usage drops to the accept threshold, so those folios go to the
>>>>>>> device at swapout, and shrink_worker writes back stored entries at the
>>>>>>> same time. The flag can stay set after usage drops, but only until the
>>>>>>> next store rechecks it. In a VM with the pool always full, a cgroup
>>>>>>> writing 192M to swap needed 244 write requests with free-first and
>>>>>>> 19,623 without this check. With a small pool that fills and drains,
>>>>>>> the check removed a third to a half of the extra requests.
>>>>>>
>>>>>> But do we often hit the pool limit in practice? I wonder if we should
>>>>>> just only check the shrinker.
>>>>>>
>>>>>
>>>>> Not often: on a given day about 0.4% of our zswap hosts hit it. But
>>>>> the ones that do usually hit it thousands of times a day, across a mix
>>>>> of workloads, and about half of their device swap writes happen while
>>>>> the pool is full. They run with the shrinker off, so a shrinker-only
>>>>> check would put those writes in nonfull clusters, which is what
>>>>> 2ec6ad932675 avoids. That's the 244 vs 19,623 write requests case from
>>>>> my last mail, so I'd rather keep it, but I can drop it if you feel
>>>>> strongly.
>>>>
>>>> Yeah let's keep it if we have data to back it up. I thought you just
>>>> included that check for completeness.
>>>>
>>>>>>>> I am generally not a big fan of this heuristic, but IIUC this is just
>>>>>>>> temporary until vswap lands, so it's probably fine, as long as we come
>>>>>>>> up with something reasonable and not too tailed for a specific
>>>>>>>> situation.
>>>>>>>
>>>>>>> Yes, it's meant to hold until vswap. Once that lands, we won't need
>>>>>>> this.
>>>>>>>
>>>>>>> Until then, hosts that only use zswap regress memory usage as soon as
>>>>>>> they pick up 2ec6ad932675, for e.g. upgrading to 7.4 will result in
>>>>>>> increased memory usage of ~180M without this patch within 2 hours
>>>>>>> of running one of Meta's big workloads.
>>>>>>
>>>>>> I was gonna say let's revert 2ec6ad932675 instead, but apparently that
>>>>>> fixes a regression from 9a42aed48421, so we'd need to revert both. Not
>>>>>> sure how people would feel about that.
>>>>>
>>>>> Yes, as Alex said, reverting both wouldn't help zswap: before 9a42aed48421
>>>>> every device was free-first, which is what 2ec6ad932675 gives non-synchronous
>>>>> devices now, and it would bring back the zram mTHP swapout fallbacks
>>>>> that 9a42aed48421 reduced. Reverting only 2ec6ad932675 brings back
>>>>> Alexandre's regression for disk swap. zswap needs nonfull-first for
>>>>> the folios it keeps, on a device that stays free-first for the ones it
>>>>> writes.
>>>>
>>>> Yeah, it seems like we are stuck between a rock and a hard place, and
>>>> the heuristic is probably the easiest way out of it. So I am not
>>>> objecting to that.
>>>>
>>>> I am curious though, when did all of this start? The swap table
>>>> rework? Or were we always doing something similar and it's just that
>>>> new workloads started hitting that problem?
>>>
>>> The swap table rework. Before 6.18, swap_map and the swap cgroup array
>>> were allocated for the whole device at swapon, so slot placement
>>> didn't matter. Now the tables are per cluster and freed only when the
>>> cluster is empty, so spreading slots costs memory: a fully populated
>>> 256G swapfile needs 640M of tables, against 192M for the old arrays.
>>>
>>> 9a42aed48421 made allocation nonfull-first in the same release, so
>>> free-first and per-cluster tables didn't meet until 2ec6ad932675.
> 
> Just to be clear, before swap table rework, it's *always bad*, i.e
> either way we're paying the full metadata cost, which is statically
> allocated.
> 
> After the swap table rework, we get to be smart with the allocation strategy :)
> 

yes!

>>
>> Hmm so if we shrink the metadata down to ~1 byte per slot then we are
>> also good? I have a series for that (discussed about that many
>> times... plus the recent objcg_map) but considering the load of
>> ongoing works in swap I deferred that swap table shrinking series on
>> propose to avoid more conflict, and pushed on other parts first.
> 
> Always good to reduce metadata overhead (to save it for something else
> *hint hint*).
> 
>>
>> But anyway, having a smarter swap_prefer_free_cluster looks good to me
>> at the moment, we can always simplify it later.
> 
> But yeah I agree. I think this patch is small, works out of the box,
> and is backportable. This will unblock real deployments.
> 
> Let's just land this now? :)

Thanks! I will send v4 with Yosrys' guard(rcu) recommendation in the new
year and hopefully that will be good!


