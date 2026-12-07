Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A3E00606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 03:41:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=c54m6Za4
Received: by kanga.kvack.org (Postfix)
	id 5ADA26B05B3; Sun,  6 Dec 2026 22:41:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5849E6B05B4; Sun,  6 Dec 2026 22:41:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4C2876B05B5; Sun,  6 Dec 2026 22:41:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B7E3F6B05B3
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 22:41:05 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id A2ECF1A07F2
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 03:41:03 +0000 (UTC)
X-FDA: 85515786006.09.3C483E3
Received: from mta0.migadu.com (out-103.mta0.migadu.com [91.218.175.103])
	by imf06.hostedemail.com (Postfix) with ESMTP id 6ACFC180013
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 03:41:01 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=c54m6Za4;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf06.hostedemail.com: domain of ridong.chen@linux.dev designates 91.218.175.103 as permitted sender) smtp.mailfrom=ridong.chen@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796614862;
	b=HeUZh/qSmnuuhkCUE39c+2RONbjuKOOeCdJ3Gw4A4uLdZ5YiCXfTazZOxxMs+JlcEzrkJw
	vrkmFjctfMBwhuf+p+DwzFNJs8nfb6xdRcVeBwLA6xu5Qupz9AyZGjP6hhZhK95aQYr4d7
	FEBEvvBqkdZ6qCO//HH9k4n1CiGDeis=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796614862;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4C19DpHy4nFzfAGAdHOv82G5Pc1h6yY5/VtqL6JAaUo=;
	b=j30JZmybTZfkmzvgmD7iCfYRCB9yU1tAVq0PDB+mGMjqvm+cO8qmr2GRPsQSXqDkDxvrQw
	fYVOxWs5Dc1QYCPn2XnJG398tVddyvQuEM4TO4vj9W5oIcpYUfKX29siLkK7ZI1Oh4H6A+
	bF/LaGu/6Sm4y6KL7UYtrlWM9qwbe3c=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=c54m6Za4;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf06.hostedemail.com: domain of ridong.chen@linux.dev designates 91.218.175.103 as permitted sender) smtp.mailfrom=ridong.chen@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=ffRTNOLZeztgbdzdWhZXOV79BcGIjNLDFv5Fm2Kcfow=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796614859; v=1; x=1797219659;
 b=c54m6Za4MqnT32tNE3dPqUM4H1EgtdXQxn4tBAo4yuNWPnyWFw8zEsbmGEYwM+hc1uJj4znd
 Uja3VX8bHVjR06zIKqs+8Aq3zLW28NieaHWi6x+K7r+knX0RMWTzYXWUxH2soSZFUqCCX4Zbtz9
 fYtqnDKq4fQGXcA7z0bMEACU=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id d6db4aed36ebb30f;
	Mon, 07 Dec 2026 03:40:59 +0000
X-Mizu-Trace-ID: d6db4aed36ebb30f
X-Migadu-Flow: FLOW_OUT
Message-ID: <c33beeb7-172b-415d-8b54-84626a04c721@linux.dev>
Date: Mon, 7 Dec 2026 11:40:47 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 0/2] mm/mglru: shorten the lru_lock hold time in
 scan_folios()
To: Barry Song <baohua@kernel.org>
Cc: Kairui Song <ryncsn@gmail.com>, Andrew Morton
 <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>,
 Johannes Weiner <hannes@cmpxchg.org>, Qi Zheng <qi.zheng@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 "open list:MEMORY MANAGEMENT - MGLRU (MULTI-GEN LRU)" <linux-mm@kvack.org>,
 Ridong Chen <chenridong@xiaomi.com>
References: <20261127060315.1119672-1-ridong.chen@linux.dev>
 <awnYv_mxag0b6Dny@KASONG-MC4>
 <42195463-c50b-4f80-ad2c-ecc106e4c2ae@linux.dev>
 <CAMgjq7BPMcW=F6KtMZe05Nq4kBqQp2Pv991YOt2qv_OLhkbsCw@mail.gmail.com>
 <ac71b91d-22ed-4209-abcf-1476dd0837d6@linux.dev>
 <CAGsJ_4zOQQn=Gjxnam+A5w9ufNHEBxoB+KKLvcEP9a_378DCuw@mail.gmail.com>
 <e4597f98-912f-4feb-b61b-cbad651a3c11@linux.dev>
 <CAGsJ_4wVFdhpeBfuvk13dQWi2N2dsXDEv+RY+gvevS1p=zoY6w@mail.gmail.com>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <CAGsJ_4wVFdhpeBfuvk13dQWi2N2dsXDEv+RY+gvevS1p=zoY6w@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 6ACFC180013
X-Stat-Signature: 8r1bnzqfu8q77cyqwtnw49fbzwkgmqwr
X-Rspam-User:
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796614861-471173
X-HE-Meta: U2FsdGVkX19u6ZQ/wCwDiB04q0fL+a7GeVsNaV8RzQubN3c6EAwDeWuEOEU+X/dDf1NAKWce6m0fazKRSjjQnp3Tf+vJv6Q/0LDhuQNiCohUJwKahw8/P9lwRMj/DZkQsgZE4Umz3qY8jaisNkadk7+ZgINC+2h7Gwb8/jdXftvcvTfzqfs/DD8aHW/2k/WChJgvh7yJRNAs1ILEBMuvudED4/USIFqcslMc8hSgZTGgxB/vLStNzCJieA5FNv2kRebY2MpbEsQRsUtlehso+A0F2+38+jzLGen/U2DEKXy9fffaWdiMwdufUY9WqwbnroirvzsqNShkI+Cb8OaJPpoUUEQvYTmVHMwOD8MNjOqo8j5bslBYME32gNddKG76Pjq6Afp64dY6hto1c9R5cEIJKgftidZ5xMJ8Lao9sP08UwBXUtzOZZ/b/kcLv7Eys6qUNCIXC+FIllSYep94Dlj21vWOINGCeEi9U77MNoFdTnqRu0JY1UnfOsxbKieXh+yVi6be7XGWN/cMpyecB1gL7IWlSee4DOn6G6x6nk5y/wkaXwL+qnacdzitXPyj+TSNbYDXSBwKPCcy/Crn259z4zNE6TaDqzrDXElZHlBjXNVGGfc1haE5+KfbzWjff9PmVN7aLCLhBOIjAeMiJb0RiuxfvC/ivwjH+5W1JM5BjZBRM2L+DU5bUaKwD8NzxJZJQs6LKfwNzJyCQsqRBg6nKZ2deyTDTfv61ue5EpL2meOan+IH/tSY6/DJQTFGzlDiGq84erHC0vdfdKLrsL9HgWYorp/rt0VzfnUE2NyjDGaxSESeuNWiSgCDfPJM4anTTny6v92ZEOOdm+2mIR3aJQg9TBGDVkJJbzQ3tSTw86oQZhgnYNLhbsD4uwehqKBNWA2WIP4fAXspbmjNQI6BKlyPCuzcZgANnztp5Ide8lup/K8Du0q2evqXutKa3zzsPp6lK3tGGxsYhvz
 yDBeLAZ2
 8fIqM7lRwBt0IvdOAScLtkU76BL/Y0Ow7pd+ICY0ULA/QOB+5F6KfPoUhWKoLGLwkmkPU90IKWrjPCQmTeplVV3dc57gNXpezxHso6buXgqK6+0gbwWe0JD7LymNFqq6Ms6542LFfinDXa5LfFcUx6ZMyCA/E7chWHz4+id8tQdSxXVmyh+tfgVMrgPEsMkBh3FkWqNjXr2kcX2yM++Ser9FSqbMKMCGeEIVsgO/CcPVPnRk/pS2vA463tFz6zpsmCA9F7e4nISwxPrUqXQ0fN2gVcKgic5L8ZWwyWeOaBZeZYj/7hS5NCqr/SnL7X+G7rWI9YX13SDtUFpORGj3fZN9vBG+qi5i6DkYf1SMlmLY+0612zHNdOHyVgiD3HrGss/9d+A5Wr8wJGcq9uCfkLg7RFdPOO5GHe31kNDyDPiopq8YbHQfR+t39q28nEsV4gKxs7UCqfuZKIhgvzpu+j1zfIhpkqe3FjuxDwUp4speLXM1oxC2fdblly7SHLXuZ4qpiftA9wWNQRw2fkybCAHQhnlTO6TLuReKH8ory9NrrOYKW+F3xNkefHQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/4/2026 7:12 PM, Barry Song wrote:
> On Fri, Dec 4, 2026 at 7:00 PM Ridong Chen <ridong.chen@linux.dev> wrote:
>>
>>
>>
>> On 12/4/2026 6:51 PM, Barry Song wrote:
>>> On Fri, Dec 4, 2026 at 6:36 PM Ridong Chen <ridong.chen@linux.dev> wrote:
>>> [...]
>>>>>
>>>>
>>>> Hi Kairui,
>>>>
>>>> Sorry for the late reply.
>>>>
>>>> I've been looking at MGLRU direct reclaim tail latency on Android.
>>>> When many tasks enter direct reclaim at the same time they pile up on
>>>> the same memcgs and slow each other down [1], so the time spent under
>>>> lru_lock matters there.
>>>>
>>>> To check the prefetch on arm64, I ran the same kind of microbenchmark
>>>> on an 8-CPU tablet: random 4K pread() on files 3x the memcg limit,
>>>> one thread per CPU, all threads in one memcg, base and patched
>>>> interleaved in one boot, 5 rounds each. Reads per second per thread:
>>>>
>>>> threads    base     prefetch
>>>>       1     180688      +1.5%
>>>>       2     189663      +2.0%
>>>>       4     181787      +3.2%
>>>>       6     168018      +3.8%
>>>>       8     146523      +6.1%
>>>>
>>>>    From 4 threads on, every round was faster, and there was no regression
>>>> with 1 thread.
>>>
>>> I think this one-line change is fine if the data supports it.
>>> Usually, though, this kind of optimization warrants an explanation
>>> at the microarchitectural level, for example, using the top-down
>>> analysis model to identify where the CPU stalls.
>>>
>>> I assume prefetching reduces memory-bound stalls, but what I don't
>>> quite understand is why it provides a greater benefit in
>>> multithreaded workloads. Could this be due to increased cache
>>> contention and more frequent cache evictions?
>>>
>>
>> The benchmark is concurrent reclaim on one memcg: all threads reclaim
>> from the same lruvec and serialize on lruvec_lock_irq(). The prefetch
>> shortens the critical section in scan_folios(), so the gain is in how
>> long the other reclaimers wait for the lock, not in the reclaimer
>> itself. With one thread nobody waits, so there is no change. With
>> more threads, the more of them wait, the bigger the gain.
> 
> Makes sense to me. So, in the single-threaded case, prefetching
> reduces memory-bound stalls, while in the multithreaded case,
> shorter lock hold times also help reduce lock contention.
> 
> Perhaps you could use toplev.py to measure memory-bound stalls in
> the single-threaded case and perf lock contention to quantify
> lock contention in the multithreaded case.
> 
> I think people would appreciate seeing these results in the
> changelog. Personally, I'm quite interested in microarchitectural
> performance analysis using the top-down model.
> 
> If collecting these data doesn't take too much time (and I suspect
> it won't), I'd appreciate it if you could include the results in
> the changelog when posting this as a standalone patch :-)
> 
Thanks for the suggestion. I measured this on an x86 machine, since
toplev only supports Intel. The load is the same as before.

1. Single thread, toplev:

                   base    prefetch
Memory_Bound      37.0%   35.8%
   DRAM_Bound      14.1%   13.6%

The difference is within noise. perf stat shows the prefetch does cut
misses, per 1000 reads:

                     base      prefetch
L2 miss loads        9621       9151    -4.9%
L3 miss loads        3512       3201    -8.8%
stalls_l2_miss    1005849     949796    -5.6%
stalls_l3_miss     721517     671991    -6.9%
cycles            5171345    5155932    -0.3%

The saved cycles are only about 1% of the total, so single-thread
throughput doesn't change.

2. Multiple threads, perf lock contention on the lruvec lock:

threads   avg wait            max wait
    8      17.7 -> 15.7us      76 ->  68us
   16      52.0 -> 39.5us     200 -> 163us
   24     116.4 -> 87.9us     332 -> 252us

The number of contentions stays about the same, but each wait gets
shorter, so the gain comes from the lock being held for less time.

3. Throughput:

threads   1      8      16     24
          +0.6%  +1.9%  +8.4%  +15.5%

I'll include these in the changelog of the standalone patch.

-- 
Best regards
Ridong


