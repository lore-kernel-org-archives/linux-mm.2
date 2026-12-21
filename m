Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DF6FA606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 12:36:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=blxeNgQQ
Received: by kanga.kvack.org (Postfix)
	id 9A7646B05B0; Mon, 21 Dec 2026 07:36:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 931716B05B1; Mon, 21 Dec 2026 07:36:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7F82B6B05B2; Mon, 21 Dec 2026 07:36:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5739F6B05B0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 07:36:31 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id CA3AD141529
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 12:36:30 +0000 (UTC)
X-FDA: 85567938540.20.40FF4E9
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf03.hostedemail.com (Postfix) with ESMTP id A4A5A2000E
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 12:36:25 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=blxeNgQQ;
	spf=pass (imf03.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797856589;
	b=ORA/BU6gBdbmFRN8+2RALTbP+sQe0oVBMirq4Zcr8bDIggwz997Vp+pTHG/Ms83Ap38iUG
	PO7FHYSwqtkyUTYsfiqj1xcKu1G7+WM2l4ayc9canfssmglbh5r/xgCDWUI73aud4UR66g
	yBvy1fohl1Jsk/EeHL73uersI/XzcZI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797856589;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uWS3VIXFrZaP9+e1iLD/dusQ5tieiDMIZZCTdddcdGk=;
	b=46ijd36g5KnFkJLQkxSwC8HANVuDxpMAhT/6YiqyVZBOH9MxrebuPSWTTxAuVJfFNC7hM/
	YR6appcx4WtHO7MjiwyEtdFtyrpjQSm/VXhNTAX38sqkvsWjkipt9S6nGAhgqgWwtdGa5m
	FJquwRFnpBMSVPY4EpZlaVtcajKySy8=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=blxeNgQQ;
	spf=pass (imf03.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id B98B51576;
	Mon, 21 Dec 2026 04:36:21 -0800 (PST)
Received: from [10.164.19.51] (unknown [10.164.19.51])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 4E00B3F86F;
	Mon, 21 Dec 2026 04:36:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797856584; bh=X9KZW0ql5PqDblmIYalPDlkvL8Lbvxq0st28V54VCpI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=blxeNgQQnFKb/ahGIWRejpmlt/W+cuOXE/bLp+hBMk3pqS7I4Edccgk40jCOo97+2
	 TtsEPp5vaCwKg1bfcsSA7fsCHNdmXpYM2UG/LClBSu7FBfAFt5GdQBm+H/dqaLet+a
	 Irq8evcxab1mzll7PaKH0JRMUX4v+1dBqB4w/T5g=
Message-ID: <c034147d-0554-4419-bd98-2deb92746a33@arm.com>
Date: Mon, 21 Dec 2026 18:06:18 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/page_alloc: make decay_pcp_high() always make progress
To: Xavier Xia <xavier.qyxia@gmail.com>
Cc: vbabka@kernel.org, hannes@cmpxchg.org, linux-mm@kvack.org,
 surenb@google.com, mhocko@suse.com, brendan.jackman@linux.dev,
 ziy@nvidia.com, Andrew Morton <akpm@linux-foundation.org>,
 huang.ying.caritas@gmail.com, Ying Huang <ying.huang@linux.alibaba.com>,
 Harry Yoo <harry@kernel.org>
References: <20261215121904.3777003-1-xavier.qyxia@gmail.com>
 <20b823df-7a3e-44a8-b88d-39b67a56a766@arm.com>
 <CAEmg6AUTyi-K470dNkDp=HUrjOvz+pKXULjPSi6ZyiffJYBUsw@mail.gmail.com>
 <f803f760-03de-4cf3-bef9-f1fc46fdfe4a@arm.com>
 <CAEmg6AVKz9SGW=ToKVBW8ZU_zfJ6u6obyyowCXcN1==utY2PZg@mail.gmail.com>
Content-Language: en-US
From: Dev Jain <dev.jain@arm.com>
In-Reply-To: <CAEmg6AVKz9SGW=ToKVBW8ZU_zfJ6u6obyyowCXcN1==utY2PZg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: A4A5A2000E
X-Rspamd-Server: rspam03
X-Stat-Signature: atdgknexf1p17je6inn5ginthyi66tts
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797856585-715304
X-HE-Meta: U2FsdGVkX1+iiJkzlX7zahORxDF/Y7oJwuNkXIA6Dx9tBBkKTOEbYJ+CmIuHkzrTwqzccp6nXdNMn0CmV5TJf5p2VfOiQkxuIV9rgMT8R1iXkD+qJDj0QbKBjBwY5dkRYwU4kLNHfX3Nie/2AjEcgBkAM09y586HlYYHA3T+ZIBr/32vr9TPnwM417o9hSuEfxuFdXc3WcBbwlZ/7MFMJKQ5CrCodIurcMR72nN+qP9xa/OW4O5Fl4HiLrwCCT8aG/fSAo3G6AeGRtalKjRwEYh2uGmOMo+uNWsIIOcXktIHYSBIl++2y8bdPfnrE/cXq0rLA3mLoKRxJp8H2RaWIIo41uRFDT4cN70sNTvRkxt0shhfjRNOHnxjK9RPJl5zk9KfUtiPayb8wGrirpJNo2ouloaEC8R74azRjg0bvu0svmMiaKOnZPHZcyuZEO/WE8FjCo7pw1xha7tFx1qkilMbC+Hd9gUAzfzwG7Y18d80lNWcBcQZTpgiyErSxh+benlV5tTjfM5L5Wh3oV8/5+x9hOvY5VHiQYdeTKYrshTtgFvFhZGBdyBR0mUoesvasx8XYO61XdE+TpKu7WZx8IugdI7/1KFoiC5es019mJ/Yxxf+pNtV4qxrQvOCu8ZoHrdHx3GqnFd9X3iYOTeGWrIrsnNAfVgHRLmIXnyEiBHotVLrJQbM9o1xLiH49w23ABMtqcHE7KsHVLjrWMgV63xT02cmrK0/Us9z9Hel23d128hW2OByzx8dq88PZovxR14zYBcdZwVaxyH2a8vq77w8ooabuzvVn6GtjUZxglC5f2QysZIMt7NwraBB29I/OKFIbDQjEPbHGeMGa15SnWdEyyvWqtyMFuUk4EEyZa2EmKUf3x76f5FC319kOjKMSJuI8fv1z2DtVk0nvOqN9ZEpnsXiU/hAE5ax3NErsWl8zA0quNP/W3cQPQ1iNfYo9wMhuWbFsBG7/EmoFrl
 5b0GCldf
 ZsraehQWf4HdHh/x7mmZ6GLAoohxDCUYzaL4PSzvROnNe1tgi9sJxSRCIKnj1Qy59Wk5bZFS75QWjSs8nYikbQs6Cis/Ks/LsM4Z98zida0kRjBBQ+c+sFu+2OKxYmRooEKii0EWKIERKyAmla0bIt+D3gYsZkDwqQUn81BfUNqCswh1psIIqu9y2/2wVM5evoRQv0MCe8NtG0puqJyA2SdBLcjiLnu2VTL4qh0Ag2ODZ/OsgtTF0DQVHgVBzTuukVpR/dhd7cDSbWmlZy6skn98Akt2LGgyyXEXUhI+nqJS43K46oUfJ+8bVeg+giTEk6g6umbsLuljwQ2k5UA+qXhoLUbOCUnYb4R5g5VDjR3ZEPj8t0K8bMubB3fvCSBVNDNEqocis8HrriygGEtPaiRcYnD9NnRAstcRnsKIA8Hw4Wxdq2uDzBLmjoshEG7a+YTYoJ+ZPvBEjKsPLdJva1u/Gkiju3Tsb0aWzBsDMRd9tBbn1sl+vfsH2nnF1tm7aLFs+eHlpGJUdSFKAqIYkCRKrLq+7jy9TDOcMvqRqvP004ycOmluGIDffnlFkCw+674esWMqN5vvWDOJrgQt7XemuqD99R9hMkZQcnQYxGvluiW0AYJh9yFIElzGb6EFTx4oo5l06+EaDhg5YvSQS5lTijdW5vyuGEvNYEXK3H5z1/kIrdJtxw6hbno+NflDALs3m
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 21/12/26 5:19 pm, Xavier Xia wrote:
> Hi Dev,

Please do not top post :)


> 
> I see your point. How about decoupling the decay of pcp->high from
> the drain limit?
> 
> Something like this:
> 
> if (pcp->high > high_min) {
>     int decay = max(pcp->high >> 3, 1);
> 
>     pcp->high = max(pcp->high - decay, high_min);
>     if (pcp->high > high_min)
>         todo = true;
> }
> 
> to_drain = min(pcp->count - pcp->high,
>                batch << CONFIG_PCP_BATCH_SCALE_MAX);
> 
> Using the previous example, pcp->high would decrease from 16 to 14,
> while the drain target would still be capped at 32 pages, leaving
> 48 pages on the PCP for subsequent calls to drain.
> 
> This way, pcp->high never increases during decay, and we preserve
> the per-invocation drain limit. The existing drain loop already sets
> todo to true, so the remaining pages can be drained over subsequent
> calls, even after high_min is reached.
> 
> Does this sound reasonable to you?

I think this makes sense. We let pcp->high decay and still ensure we
do not do unbounded amount of frees. Let us see if Ying has any comments.



> 
> On Mon, Dec 21, 2026 at 7:14 PM Dev Jain <dev.jain@arm.com> wrote:
>>
>>
>>
>> On 21/12/26 4:22 pm, Xavier Xia wrote:
>>> Hi Dev,
>>>
>>> Thanks for pointing this out.
>>>
>>> Indeed, FPI_NOLOCK allows pcp->count to temporarily exceed pcp->high.
>>> However, in that case we still make progress by draining pages from
>>> the PCP.
>>>
>>> For example, with batch = 1, CONFIG_PCP_BATCH_SCALE_MAX = 5,
>>> pcp->high = 16 and pcp->count = 80, the current code sets pcp->high
>>> to 48, limiting the drain target to 32 pages. Forcing pcp->high down
>>> to 15 would increase the drain target to 65 pages, defeating the
>>> existing cap intended to control latency.
>>
>> The point of decay_pcp_high() is to reduce pcp->high. I don't think
>> we should tolerate a case which increases pcp->high. At that point
>> you are "reducing latency" beyond what has been set by the heuristics
>> elsewhere.
>>
>>
>>
>>>
>>> In the case addressed by v1, pcp->high can remain at 7 indefinitely
>>> even with an empty PCP, so no progress is made at all.
>>>
>>> I'd therefore prefer to keep the change confined to the second term
>>> and preserve the existing drain limit.
>>>
>>> What do you think?
>>>
>>> --
>>>
>>> Thanks,
>>> Xavier
>>>
>>>
>>> On Mon, Dec 21, 2026 at 2:58 PM Dev Jain <dev.jain@arm.com> wrote:
>>>>
>>>>
>>>>
>>>> On 15/12/26 5:49 pm, Xavier Xia wrote:
>>>>> decay_pcp_high() lowers pcp->high towards high_min.  One of the terms
>>>>> it takes the maximum of is pcp->high minus an eighth of pcp->high, and
>>>>> with integer division that step is zero once pcp->high is below 8.  The
>>>>> limit then stays above high_min, for example at 7 with high_min 4, and
>>>>> decay_pcp_high() reports work left to do on every call.  The vmstat
>>>>> worker keeps re-arming itself once per stat interval instead of
>>>>> stopping while the CPU is idle.
>>>>>
>>>>> Make the step at least one page.
>>>>>
>>>>> This needs high_min below 7, which requires batch 1, so it is limited
>>>>> to zones with less than 48 MiB of managed pages.  In a guest with a
>>>>> 40 MiB ZONE_NORMAL and high_min 6, pcp->high settled at 7 and the
>>>>> vmstat worker kept running once a second for the rest of a 40 s idle
>>>>> window on an unmodified kernel.  With this change pcp->high reaches 6
>>>>> and the worker stops (6 boots each).  On a zone with batch 63 the
>>>>> sequence of pcp->high values is the same with and without the change.
>>>>>
>>>>> Fixes: 51a755c56dc0 ("mm: tune PCP high automatically")
>>>>> Assisted-by: Codex:GPT-6.3 Astra
>>>>> Signed-off-by: Xavier Xia <xavier.qyxia@gmail.com>
>>>>>
>>>>> ---
>>>>
>>>> The idea makes sense to me.
>>>>
>>>> But you could also have a case in which pcp->count - (batch << ...)
>>>> is >= pcp->high: pcp->count can be greater pcp->high for
>>>> FPI_NOLOCK so maybe this is possible.
>>>>
>>>> So what we want to check is that after this tuning, did pcp->high
>>>> decrease, if not, decrement by 1.
>>>>
>>>> So something like
>>>>
>>>> new_high = max3(....)
>>>> if (new_high >= pcp->high)
>>>>         pcp->high--;
>>>> else
>>>>    pcp->high = new_high;
>>>>
>>>>
>>>>
>>>>> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
>>>>> index 2fef4092c913..06c79da5536c 100644
>>>>> --- a/mm/page_alloc.c
>>>>> +++ b/mm/page_alloc.c
>>>>> @@ -2596,7 +2596,7 @@ bool decay_pcp_high(struct zone *zone, struct per_cpu_pages *pcp)
>>>>>        */
>>>>>       if (pcp->high > high_min) {
>>>>>               pcp->high = max3(pcp->count - (batch << CONFIG_PCP_BATCH_SCALE_MAX),
>>>>> -                              pcp->high - (pcp->high >> 3), high_min);
>>>>> +                              pcp->high - max(pcp->high >> 3, 1), high_min);
>>>>>               if (pcp->high > high_min)
>>>>>                       todo = true;
>>>>>       }
>>>>
>>


