Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 07F30606A684
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 11:44:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AHyNB/di
Received: by kanga.kvack.org (Postfix)
	id 9B0F36B05E3; Fri, 18 Dec 2026 06:44:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 988066B05E4; Fri, 18 Dec 2026 06:44:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8C4C56B05E5; Fri, 18 Dec 2026 06:44:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 62C866B05E3
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 06:44:19 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 2ABDF1A0718
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 11:44:18 +0000 (UTC)
X-FDA: 85556920596.16.EB02D07
Received: from mta0.migadu.com (out-242.mta0.migadu.com [91.218.175.242])
	by imf16.hostedemail.com (Postfix) with ESMTP id A889F18001A
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 11:44:15 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="AHyNB/di";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf16.hostedemail.com: domain of usama.arif@linux.dev designates 91.218.175.242 as permitted sender) smtp.mailfrom=usama.arif@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797594256;
	b=gDWNwheX5HVNGFG/HutmCvRyHAS7xlUUXnwmeURCnpCtQO9Tas48KIY6HZSKMbIzsshU66
	uV0yYs2jPRJF7yemr1iuK/LzEAi67bNM+uUypPCfLVvDT9ySEki5P7GSm1bIDYRAKSz66s
	PtaEbdcyYA2eVrICaKgbrQSEaX0zmA8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797594256;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HmFpara4Jk10Tk40BQoB2x7Qhb7ZZrGCIuQyzk6+dBk=;
	b=TIGYJhDN4+CQO69QZRdKAbof9ZB88wyEI6LUApcSWBgU5bZ+gK74lEr3n6yxY7kuu/fffp
	p2Zvm0IbsEolcPJScgwEjx+PCpZ1tF13AKzWwofW+bbK13WlNxMRC1hM2dS3X85VcYTiHZ
	afS/HF+CFUNPjbxCg8vmKE+gb5V2DdY=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="AHyNB/di";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf16.hostedemail.com: domain of usama.arif@linux.dev designates 91.218.175.242 as permitted sender) smtp.mailfrom=usama.arif@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=pQFDxj2KjwOcETNGoJvnWK0GW1p/xGEyHhqcYHlViIM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797594254; v=1; x=1798199054;
 b=AHyNB/diQtg0qOB+TnIN7bf47j2EiDSexurqPY7AW6AjxC1Px0R0mXsMoN1tlOLEzQRFBuXa
 YcodEQ6nnOl4kEXVkgCIQiZzRrJuJjraI017AS0O0KsUxsHP4iiwNRys1BgQXcZ69hdK638BmVo
 9MvMVF35sBybQmCAv6c+VJrQ=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 28e03768c89ab98b;
	Fri, 18 Dec 2026 11:44:13 +0000
X-Mizu-Trace-ID: 28e03768c89ab98b
X-Migadu-Flow: FLOW_OUT
Message-ID: <e5cf78c9-35df-431a-82e4-bc06340d153e@linux.dev>
Date: Fri, 18 Dec 2026 11:44:13 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] mm, swap: prefer nonfull clusters when zswap is
 enabled
To: Yosry Ahmed <yosry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, chrisl@kernel.org,
 kasong@tencent.com, shikemeng@huaweicloud.com, nphamcs@gmail.com,
 baoquan.he@linux.dev, baohua@kernel.org, youngjun.park@lge.com,
 alex@ghiti.fr, hannes@cmpxchg.org, chengming.zhou@linux.dev,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <20261217141511.3973653-1-usama.arif@linux.dev>
 <CAO9r8zOE0BgzA049Rq+QQibvxmyrhaRPqbd6U+1Ae4W2hH-uHw@mail.gmail.com>
 <e897bb93-3cdd-44a3-b4b5-a9be122b47e0@linux.dev>
 <CAO9r8zMa_GvsSAN=3_4RNt_FAnDLAbmYiAEkmf-Z2FnNj-XwCQ@mail.gmail.com>
Content-Language: en-US
From: Usama Arif <usama.arif@linux.dev>
In-Reply-To: <CAO9r8zMa_GvsSAN=3_4RNt_FAnDLAbmYiAEkmf-Z2FnNj-XwCQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: A889F18001A
X-Stat-Signature: hp4e1qcp4f7c9q5j8zw1wt13hf1ariqk
X-Rspam-User:
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797594255-642453
X-HE-Meta: U2FsdGVkX183nJpQNaKw3AvYs6THW4BqfLsR/rcWhmcEE5z4otNZ+arBn4iEP5zzfpp2UAa02ljVvn/yBKarzY+Xror3s5dKOFTuO3yF9H4QVaJ99iqrhOiuKrqMtG4bGiVEu7o7ucA336DwHOxAo+PXOw2pRC2UYd7HvkTIzhL/J22+V37yl8UOql5RXKIFnbs6F6H5c/wwE0u076mPtb/jkx5A8HdDoLCRLKuLeYJfiRj/QuTCzG0Molj7n83sQ5iok3TarqiYEApVRO260uQSj2pskiyrLWfavift3qneWhZAKs7iKgWT9oWlQc6Q9JsaKfSQR6AemANv02sWxtqWUrye6Q6mJuxqyLl7l6OGPzdcEtNvvbBai3vBcxVuh52kcuG3jXQ/f6WWP31Kzaea0kuZFBpu2otzdH7jGKL+L/i2nk12l/a0SxvDHqHqJowULt7t2q8+u5Wvn6El0hhWip7T3/ep5GjvL4OEmDiCm2T7mpS7/6AMAsedjIerS+/qi5cwg5mtC+fBGbtYubf4xfr1dHNCULHaj7YNMKCRO1RPCfn7WH3mWN0W4rcBnnxZsY8b+b6QCCZdN24ziTPAwgBERQ/vxIuwoWx469A+alCEcRXR9kWubfFtWZNw59a6ghMXAyIz4TknOWt9E1+Pjf1Pq2n2usKLmPooblc3muh7fqRh2oswstUuKI1ju2I2tU8niVkJIfNfepKPoYw8Kbr2vEew2lTgtwpLlJVhm8SDy356mu1m/1QGg2NilElcN8KSBlYuSDX04I8BWt4JnkP5nQt8bBNkL9Fwsy+giBHVQy1iRlc6M75pMOuNHSxDa8iVCisqYumjCyjUHTFS9QY7Lh/Fp7TfCvk674EbEMKTFWWZnuJAY7ypv529R0JumCe7D88FOBCS43jJ8fR+4+JLMaQ/BKt2glCbGKdUYo7ZXqYTedFuOFPDmzGjx+nVNK+TLOpWdlTVCsO
 ngyxqQm/
 YdWQksW7BiiSMGV7G9LRNWdL4qofQueISJw3+Mj5woU7h27f2/E9HcRKSMexI+TkuLcMSXte8K32P55sFSgfhztaow6PtJWWP1D9dSkwJITRDXBE5vn42kf6Z/rkmN7awVG/GJEvkhdRVIAlUmi4jbH+SJqYIibWHO8SDbUKyMkmOJTK1hL556AKnZ0RdlIGJEt8Kv0KlnfAd6pJIraUyEpfpI/7oY5NlPp+eqdC6MMD1Mi4khCo0EDkdXxOAKf3rAbxTjfcfXRf4t6qh3Fs8zX7N4fmTcFzFnCrzFmpIjOJIPJxQfB3I+tsenLMuskAD80WeaIeLBOnJ0kUjpb7N+YLzH2cDXgXAemEaCXvxy419PNXXShFUwK0q+1T4wougeWDf/l2M34sXGG/ouiSovz+PUmorXUMCCOv1M7qUY/PX5Wbl+m+wUpc6y8SQpnPgVqsOFzqKLNuhLAtnk55HkNqSyHPgGJa2Lqy98x2W03yEWiE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 17/12/2026 12:48, Yosry Ahmed wrote:
>>>> +/**
>>>> + * folio_swap_to_device_likely - check if a folio likely goes to the swap device
>>>> + * @folio: folio about to be swapped out
>>>> + *
>>>> + * This is a hint: zswap_store() can still store or reject the folio for
>>>> + * other reasons.
>>>> + *
>>>> + * Context: @folio must be locked. Does not sleep.
>>>> + * Return: true if zswap is disabled, or if writeback is enabled for the
>>>> + * folio's cgroup and the zswap pool is full, the zswap shrinker is enabled,
>>>> + * or memory.zswap.max is 0 for the cgroup or an ancestor.
>>>> + */
>>>> +bool folio_swap_to_device_likely(const struct folio *folio)
>>>> +{
>>>> +       struct mem_cgroup *memcg;
>>>> +       bool ret;
>>>> +
>>>> +       if (!zswap_enabled)
>>>> +               return true;
>>>> +
>>>> +       rcu_read_lock();
>>>> +       memcg = folio_memcg(folio);
>>>> +       ret = (READ_ONCE(zswap_pool_reached_full) ||
>>>> +              READ_ONCE(zswap_shrinker_enabled) ||
>>>
>>> Both of these can be checked before holding the RCU lock, and we can
>>> use guard(rcu)() to avoid the temp variable.
>>
>> Thanks! will do in next revision, the two flags will go in a local variable
>> so they are read before the lock.
> 
> I didn't realize you were combining this with writeback being enabled,
> I don't think we should move them before the RCU lock in this case.
> 

Ok, will read them inside the guard.

>>> But why are we checking zswap_shrinker_enabled? The zswap shrinker
>>> won't writeback folios in a memcg with writeback enabled, so why not
>>> just mem_cgroup_zswap_writeback_enabled()?
>>>
>>> If the idea is that writeback being enabled on its own is not enough
>>> to make writeback likely, then we would want to check
>>> zswap_shrinker_enabled && mem_cgroup_zswap_writeback_enabled(), but I
>>> am not sure what's the intention here.
>>
>>
>> It's the second. memory.zswap.writeback defaults to 1, so checking it
>> alone would keep free-first almost everywhere, including on the host
>> in the commit message, whose workload has writeback enabled but runs
>> with the zswap shrinker disabled, and writes nothing to the device.
>>
>> The expression already is mem_cgroup_zswap_writeback_enabled() && (a
>> way for the folio to reach the device): the shrinker writes it back,
>> or zswap_store() rejects it because the pool is full or
>> memory.zswap.max is 0. The shrinker part comes from Alexandre's
>> numbers [1]: with the shrinker writing back most stored pages,
>> nonfull-first cost his mysql test 3% of throughput under iocost.
> 
> Ack, sorry I misread it. On a separate note, I think the shrinker
> might be too aggressive.
> 
>>
>> The way I wrote it hides that, so I'll check writeback first:
>>
>>         shrinker_or_full = READ_ONCE(zswap_shrinker_enabled) ||
>>                            READ_ONCE(zswap_pool_reached_full);
>>
>>         guard(rcu)();
>>         memcg = folio_memcg(folio);
>>         if (!mem_cgroup_zswap_writeback_enabled(memcg))
>>                 return false;
>>
>>         return shrinker_or_full || !mem_cgroup_zswap_enabled(memcg);
> 
> As I mentioned above, it's probably not with the local variable.
> 
>>
>>>
>>> zswap_pool_reached_full is transient, unlike the rest of the items we
>>> check here. It could be a sign that zswap is heavily used, and even if
>>> it goes below the limit it may hit it again soon, but it's all very
>>> hand wavy tbh.
>>>
>>
>> It's transient, but while it's set zswap_store() rejects every folio
>> until usage drops to the accept threshold, so those folios go to the
>> device at swapout, and shrink_worker writes back stored entries at the
>> same time. The flag can stay set after usage drops, but only until the
>> next store rechecks it. In a VM with the pool always full, a cgroup
>> writing 192M to swap needed 244 write requests with free-first and
>> 19,623 without this check. With a small pool that fills and drains,
>> the check removed a third to a half of the extra requests.
> 
> But do we often hit the pool limit in practice? I wonder if we should
> just only check the shrinker.
> 

Not often: on a given day about 0.4% of our zswap hosts hit it. But
the ones that do usually hit it thousands of times a day, across a mix
of workloads, and about half of their device swap writes happen while
the pool is full. They run with the shrinker off, so a shrinker-only
check would put those writes in nonfull clusters, which is what
2ec6ad932675 avoids. That's the 244 vs 19,623 write requests case from
my last mail, so I'd rather keep it, but I can drop it if you feel
strongly.

>>
>>> I am generally not a big fan of this heuristic, but IIUC this is just
>>> temporary until vswap lands, so it's probably fine, as long as we come
>>> up with something reasonable and not too tailed for a specific
>>> situation.
>>
>> Yes, it's meant to hold until vswap. Once that lands, we won't need
>> this.
>>
>> Until then, hosts that only use zswap regress memory usage as soon as
>> they pick up 2ec6ad932675, for e.g. upgrading to 7.4 will result in
>> increased memory usage of ~180M without this patch within 2 hours
>> of running one of Meta's big workloads.
> 
> I was gonna say let's revert 2ec6ad932675 instead, but apparently that
> fixes a regression from 9a42aed48421, so we'd need to revert both. Not
> sure how people would feel about that.

Yes, as Alex said, reverting both wouldn't help zswap: before 9a42aed48421
every device was free-first, which is what 2ec6ad932675 gives non-synchronous
devices now, and it would bring back the zram mTHP swapout fallbacks
that 9a42aed48421 reduced. Reverting only 2ec6ad932675 brings back
Alexandre's regression for disk swap. zswap needs nonfull-first for
the folios it keeps, on a device that stays free-first for the ones it
writes.

