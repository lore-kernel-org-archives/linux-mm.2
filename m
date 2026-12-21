Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9B8DD606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 11:14:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ac/V42K4
Received: by kanga.kvack.org (Postfix)
	id 96D6C6B05B0; Mon, 21 Dec 2026 06:14:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 91EE06B05B1; Mon, 21 Dec 2026 06:14:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 80E156B05B2; Mon, 21 Dec 2026 06:14:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5EB6F6B05B0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 06:14:16 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id D324081481
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 11:14:15 +0000 (UTC)
X-FDA: 85567731270.21.4ED4BFC
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf06.hostedemail.com (Postfix) with ESMTP id C6356180004
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 11:14:13 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b="ac/V42K4";
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf06.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797851654;
	b=jmd0sI583I74MiPaWHmmQkrfFAmHN0GHfAjGNpcxfJ1B34Qheaaubzz6zcJuEpvk7mBOiN
	4jKhI8rBMQoewpxVX1eeMtPlWdGSE+ckIMnlt9zC683oJ1ZZtHyXYw/vmYS9R76k6AZLAq
	Nc3uNMQ70vqYKzYlclODjVS3Cocqxqs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797851654;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3MT1H93obccPGG07HF0QbGpR+T48J6wTJYrj142vrQc=;
	b=Hzwj5hlA4Mzd48IT/RkQ66BjMDxyjh3qQFYNd8HQyKJAFcXJDGJknBvoZ9QbDqbPj/671h
	fYOFe3hUSe1GZJ5i8ODqS5ggmpGc77fdepUvPAXc3JGfhfkdIo+laQrNNheOnWJ0gzvpWk
	W9zXIKfnMcTlP8ii5Z50OBVL0lh1cKY=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b="ac/V42K4";
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf06.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id E03F51576;
	Mon, 21 Dec 2026 03:14:09 -0800 (PST)
Received: from [10.164.19.51] (unknown [10.164.19.51])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id E711F3F85F;
	Mon, 21 Dec 2026 03:14:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797851652; bh=yzqy7vonHYzvCwEUTvfjy+1iyw4fhlW93snfOCL/4ic=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=ac/V42K4yMQTAcHB0IiFOfRILhfnk5OSq3xQIbJXIyhOIN8S/cB6UshqwD6uCEo0+
	 rzhwUZ6WMCFvB6Q4OueYcA02hcpdtjY4e0jV0UJPw/7dCxkN0Q+svJ1bSMVgUe7Xhw
	 fVdgB0RuVH3jeZwxqqSO/KfA9m+qN0iGOWbGHcfQ=
Message-ID: <f803f760-03de-4cf3-bef9-f1fc46fdfe4a@arm.com>
Date: Mon, 21 Dec 2026 16:44:07 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/page_alloc: make decay_pcp_high() always make progress
To: Xavier Xia <xavier.qyxia@gmail.com>
Cc: vbabka@kernel.org, hannes@cmpxchg.org, linux-mm@kvack.org,
 surenb@google.com, mhocko@suse.com, brendan.jackman@linux.dev,
 ziy@nvidia.com, Andrew Morton <akpm@linux-foundation.org>,
 huang.ying.caritas@gmail.com
References: <20261215121904.3777003-1-xavier.qyxia@gmail.com>
 <20b823df-7a3e-44a8-b88d-39b67a56a766@arm.com>
 <CAEmg6AUTyi-K470dNkDp=HUrjOvz+pKXULjPSi6ZyiffJYBUsw@mail.gmail.com>
Content-Language: en-US
From: Dev Jain <dev.jain@arm.com>
In-Reply-To: <CAEmg6AUTyi-K470dNkDp=HUrjOvz+pKXULjPSi6ZyiffJYBUsw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: ymmf86wdepczhee1uiptcq4n1zyw4ftn
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: C6356180004
X-HE-Tag: 1797851653-885551
X-HE-Meta: U2FsdGVkX1+KZb/AdHoaDGgfXDCReoz1bLSNQDsM2ZpfwNM0MMfgH8dE35iEBUtWGUvbKYP9Ds3nWvnZdvs5aOtDDF+mEFA7XNm1rOPoiptw7A8b3hzbGuQ60LWG9mZqZ7p913gBUlyFgy9+qvbUHVJdYCN8Sdp/SdxUC0+gYCzpuoYMoOUS/WcAD84JfrJzsC5MWKF59TniEXooxxyDYVQtfhzvSgJCEMsVeQ4G87oerxWKHVXxuZtiTbaDRV/2XjZEG1SEDShnlL/AUWuhN5XVYhvQ43jX3sx426PZuVvfbk2hpQ5nRYo4ALM3zwObiy9YkVsTHzullF48sa7PklEn2H3XWb9k4nWjDY5/HIAhtWbhTuyYgSQgRF8sXurM54NrrGmPDeyNsbIY/1vi0uBQQ+k4lW8Ew0cR3M5sMqg7D3VT8H/6Rw0PGsDc5UoEWKrbw245tjEJ9uBOwRFYcCwl/DMSnubz/VqqqP08F2TTQaPXoW3HaEaZtozDytbRXZFh7qH6ZGmbwC1b8JXEWMv1zspYMSedCYP2S9AQI3rJyrACefRCb9mZgrbpdHN57LH5uF1UpS1EgGV/ypsVqO5asK/qCN4KitYuIhWRq6H01lbMrNOKglLRiLMHSbXvHRkb3HRCZYTgRRQ4hV1LinJFM2LvdR0n6a5U0rteBJ8JnZFkoR+PkNvMFjMSWcirRg0Yjhfslzy6McdEVM24CDGuqhg+IatXInet0SoRfua1LTolqSVxkBWll/lX2P/QHZoM8DgjdDnjjB4Vqx+Bkq+c1XY4CAQn6Wq7bzfnedwByD+nXjDztb/uMspIGY7VL4xUT3xZu/9/DUctkIggxgWOiL+XfxF5U1teYcX4ZrWzy50AU109IO0H43HEX+CZr2vxv+5wcNXZHA7lNoq98pk4U2ZeYFyUgtxuQI8lOCoE6QMP91/khb2CX3IOcCE++NTZy6btvPX8F4bVEb9
 o5xK9J2u
 r+HUVr2yt0C8WcL2uOA8PkGj6aOHvfvtjJ44EkYpH77IE70ErYu3orBB3fSJOsvBIwkiPsVhaoH84uLp2x43N3jWeoSu0Nn/1AtIyLsHS3VmZb8hdMHA73SN8JE2BcC1pnkEw85/KROnaiBE44sqYparfrm28r3Gr56xPPHCUn/PIyiHiwxJ8DB1w8yFXNOn2ISNVpdC7nO70XmpnCG4iwLA/OCpAQjkCeLZgj1NhmXlaPWZLEhVj9AUyCvQssplqygkBPNRS5y+2CxlZEix9UjLOPqhV0Y0x+WiZ3wM7acMSXQlOtCvfvdvo3PQ+tr0u/dirUSedQWrjKOyEjMUOWIftiqFpBEnRCuMFXaqUZr4c4B9ryV50uoC3l1sbwHXZFUx+7QWLTLJQz1QTgcNryGc8Svp3lY+kOxjOJTdbZ/wVLzbeWlbLDSSS1c5IZZ5hL1nNkdwjVzyI+EcuFRw4N5t6pt+2JuW2+nhe6XUNo6+okx4vgDboo2h2Rxr1LOdAyvAWJXrgBHE0fi/US8zA+vGUPpoxGj7GWThHOjPqu6PfjEiamnWLCdFZlG/+09decuPeg9saHrmbJPk1ql5pGlUG0xrCOvrBhHcDS1J9GF3t8QlQZ9ioDRFzanJ1gk0Wph0cqZ4lR3lJhv+C63xV7sIx9fZ5/XA2IPEBhn0vBideZazgGW8Pe7Hpdg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 21/12/26 4:22 pm, Xavier Xia wrote:
> Hi Dev,
> 
> Thanks for pointing this out.
> 
> Indeed, FPI_NOLOCK allows pcp->count to temporarily exceed pcp->high.
> However, in that case we still make progress by draining pages from
> the PCP.
> 
> For example, with batch = 1, CONFIG_PCP_BATCH_SCALE_MAX = 5,
> pcp->high = 16 and pcp->count = 80, the current code sets pcp->high
> to 48, limiting the drain target to 32 pages. Forcing pcp->high down
> to 15 would increase the drain target to 65 pages, defeating the
> existing cap intended to control latency.

The point of decay_pcp_high() is to reduce pcp->high. I don't think
we should tolerate a case which increases pcp->high. At that point
you are "reducing latency" beyond what has been set by the heuristics
elsewhere.



> 
> In the case addressed by v1, pcp->high can remain at 7 indefinitely
> even with an empty PCP, so no progress is made at all.
> 
> I'd therefore prefer to keep the change confined to the second term
> and preserve the existing drain limit.
> 
> What do you think?
> 
> --
> 
> Thanks,
> Xavier
> 
> 
> On Mon, Dec 21, 2026 at 2:58 PM Dev Jain <dev.jain@arm.com> wrote:
>>
>>
>>
>> On 15/12/26 5:49 pm, Xavier Xia wrote:
>>> decay_pcp_high() lowers pcp->high towards high_min.  One of the terms
>>> it takes the maximum of is pcp->high minus an eighth of pcp->high, and
>>> with integer division that step is zero once pcp->high is below 8.  The
>>> limit then stays above high_min, for example at 7 with high_min 4, and
>>> decay_pcp_high() reports work left to do on every call.  The vmstat
>>> worker keeps re-arming itself once per stat interval instead of
>>> stopping while the CPU is idle.
>>>
>>> Make the step at least one page.
>>>
>>> This needs high_min below 7, which requires batch 1, so it is limited
>>> to zones with less than 48 MiB of managed pages.  In a guest with a
>>> 40 MiB ZONE_NORMAL and high_min 6, pcp->high settled at 7 and the
>>> vmstat worker kept running once a second for the rest of a 40 s idle
>>> window on an unmodified kernel.  With this change pcp->high reaches 6
>>> and the worker stops (6 boots each).  On a zone with batch 63 the
>>> sequence of pcp->high values is the same with and without the change.
>>>
>>> Fixes: 51a755c56dc0 ("mm: tune PCP high automatically")
>>> Assisted-by: Codex:GPT-6.3 Astra
>>> Signed-off-by: Xavier Xia <xavier.qyxia@gmail.com>
>>>
>>> ---
>>
>> The idea makes sense to me.
>>
>> But you could also have a case in which pcp->count - (batch << ...)
>> is >= pcp->high: pcp->count can be greater pcp->high for
>> FPI_NOLOCK so maybe this is possible.
>>
>> So what we want to check is that after this tuning, did pcp->high
>> decrease, if not, decrement by 1.
>>
>> So something like
>>
>> new_high = max3(....)
>> if (new_high >= pcp->high)
>>         pcp->high--;
>> else
>>    pcp->high = new_high;
>>
>>
>>
>>> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
>>> index 2fef4092c913..06c79da5536c 100644
>>> --- a/mm/page_alloc.c
>>> +++ b/mm/page_alloc.c
>>> @@ -2596,7 +2596,7 @@ bool decay_pcp_high(struct zone *zone, struct per_cpu_pages *pcp)
>>>        */
>>>       if (pcp->high > high_min) {
>>>               pcp->high = max3(pcp->count - (batch << CONFIG_PCP_BATCH_SCALE_MAX),
>>> -                              pcp->high - (pcp->high >> 3), high_min);
>>> +                              pcp->high - max(pcp->high >> 3, 1), high_min);
>>>               if (pcp->high > high_min)
>>>                       todo = true;
>>>       }
>>


