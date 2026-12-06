Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A7E7C606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 13:30:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=QC9iHwyb
Received: by kanga.kvack.org (Postfix)
	id 2EED86B00EF; Sun,  6 Dec 2026 08:30:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2C5F26B05B1; Sun,  6 Dec 2026 08:30:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 203676B05B2; Sun,  6 Dec 2026 08:30:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B7D7C6B00EF
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 08:30:09 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 488751A0733
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 13:30:09 +0000 (UTC)
X-FDA: 85513641738.17.9FF2232
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	by imf16.hostedemail.com (Postfix) with ESMTP id 6364F18000F
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 13:30:03 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=QC9iHwyb;
	spf=pass (imf16.hostedemail.com: domain of wsw9603@163.com designates 220.197.31.5 as permitted sender) smtp.mailfrom=wsw9603@163.com;
	dmarc=pass (policy=none) header.from=163.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796563807;
	b=2vybXchNDRCqJhkLUdZ+gdBAEjD5YSn09XLzYAhD9xBUpYGOMmCk91iDdNmdQiQJncpmwn
	x4hozEHZMhNnCigDxNnp2lENzXqsBdZc1Y1EWkjx0IHKD3/5QPUXPq53TzvlYXOCE8gIk4
	DOym1fK3OCPLIuZtcPf+4lvCvk3Oas0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796563807;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sX7Lc8b4FVs/YpRnEeg35cPAVZWLBU/KsnkrOShW8XE=;
	b=FFCHAcay6TfFNbZE2FBLy0PTNEnIonHA76MF0KW9zemzzcBjhJxZV+BHEXAf/l433Fg4x2
	iIc7BPxO3HGkf2zKGTQyylg0gEg11Otv9XFk11QPHRJy+2cbUgp9WK12oIxqPuKi0IrS3N
	pQ6BihYTUlSU1rQB+b+dbaBA7V7SN2U=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=QC9iHwyb;
	spf=pass (imf16.hostedemail.com: domain of wsw9603@163.com designates 220.197.31.5 as permitted sender) smtp.mailfrom=wsw9603@163.com;
	dmarc=pass (policy=none) header.from=163.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=sX7Lc8b4FVs/YpRnEeg35cPAVZWLBU/KsnkrOShW8XE=;
	b=QC9iHwybEwFa/plRWpb3u6hfrOzzNnYBwAoM1msvjB40HtIbD3cmtn6n1XkeuY
	WjTPJkKAVqxn8gP0jK/yNh9XBpmLGSOkrl/2n2UE4suhFx1DNxZmkEfm+df5jo/P
	z+lKiP3r28pTpVmpClZVxkbq8Ppze+yNeVQSjiwZ81HAU=
Received: from [IPV6:2408:820c:8f88:f630:87a1:4dd4:8f00:1aed] (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wCXXc0zYxVrveMXMg--.48815S2;
	Sun, 06 Dec 2026 21:29:24 +0800 (CST)
Message-ID: <4d3ff8bd-227e-4fc6-8835-ecec4e9d6502@163.com>
Date: Sun, 6 Dec 2026 21:29:23 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] mm/page_alloc: Move PF_MEMALLOC warning to nopage tag
 in the slowpath
To: Michal Hocko <mhocko@suse.com>
Cc: vbabka@kernel.org, hannes@cmpxchg.org, surenb@google.com,
 brendan.jackman@linux.dev, ziy@nvidia.com, akpm@linux-foundation.org,
 chrisl@kernel.org, kasong@tencent.com, nphamcs@gmail.com,
 baoquan.he@linux.dev, baohua@kernel.org, youngjun.park@lge.com,
 david@kernel.org, linux-mm@kvack.org
References: <20261203142306.468748-1-wsw9603@163.com>
 <20261203142306.468748-3-wsw9603@163.com> <axGlt4RCRwaRDND0@tiehlicka>
 <6164d115-448b-4649-80f6-28480b123ac0@163.com> <axKIEH3vTwapq9Vg@tiehlicka>
Content-Language: en-US
From: wangwensheng <wsw9603@163.com>
In-Reply-To: <axKIEH3vTwapq9Vg@tiehlicka>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wCXXc0zYxVrveMXMg--.48815S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxAryxCF1kuw4UZFWfCw4rZrb_yoW5Ww1xpF
	WxJFyxAanFyF9akws2vw48WF98Kw48Gry5Gr9xWr15ZFnxZr1Ygr42ka1j9FyrCr1kJ3W0
	vFW8ZwnrZ3WjvaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zEzuAUUUUUU=
X-CM-SenderInfo: pzvzmliqt6il2tof0z/xtbC3RQGDmsVYzTklAAA3Y
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 6364F18000F
X-Rspam-User:
X-Stat-Signature: pmu8hmfiag6o7o7qgtpe16tkk67zfmom
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796563803-298361
X-HE-Meta: U2FsdGVkX1/dJRjaBcpis8IErneP7CPKP7p50+hPTOF0LIHDbY0BFnRFWl4dw0Lm6jqdssgL5eKp2a62nwt658TdmpIOTXnl1QS1pAWgodVNdpsNUEkR8MfqUEkRJYmTEwoPf1wIQuRi+PKg+IjyLJFHbOx2XC8PC6jPCSy35pa4/ISj+dzv6dh6/i4i+OJjq4pKipMryeGk6mxHjN2FSsgJcoKEShCVWCjLSloQ3YTxnCBK745fogmsJOizbKxghh/u2FBDTFAq9Q4Ebw6xlO5TBK6v1XyGEUyWHtwUSrupchHlfIRxchF1JdAHsaUcGZKbiL/u6A5peSSa0PiiMh6wcPxabD+wN9Im2NZv2Z5vYuUzLKVrKos72Om0o9zqH48kDnv3hRM09Iv/ozrsLAVgezKAAnKaUfxC0Dzs4MB+qOYT8hOIv270+8/kpWf1XTjWD52PUmI4xbDWcGt2u1wOHdQiXqTdXyOoM8xmtAVL5HsY2C2hFiPM9bfmOPVfxwe4eueZneuPyq8O2+CBPC4kkTvWB6mwPRCg8KsA4AzP8rlR9Dl+c7uK5v+lHCrGZOm/3L/3KKe+sj2LG9NnK0tKJNA9qKZZ87ZNe1jtS9F8yksVl18osVwq6XBgO7JHJfgFy7rCn0i8vNW7THtGcNIcrnQkcIqUgK7VwNf2YF5p3oRXTxYdtMItzGaH0jWQGHIz5VaKvqgXUXCuYEcLktGZPKwr+dYw+5n5EkKqLssexDcWVhqpGs+4McbCBxzhE4EiG23WAEZuAeWkfb46b6cvTXis5/c0oTooZe+Lq6rs4uwm9pYNjovdrnPd3l9jPfhjYUlbA5LsHZf/Ektmz/gVZacSI37kMN87MYPHoYnn/HvLFqvFBLeWUA4C3OAputowXys8osCLMzPLPQCIU94XJxIvsYqUrEP/jnDcc3Q/7YiC7sMeYiZB3xEJVhqEEOcAjurfhRRuB/vr+MX
 cU3+Jcdc
 GB6Mxx3UyXKZB0awoFYgDA/llNWKgNELeFN2pdfZQzshnaactzkSn34gLWHdj8GmQFHhsUgvBlAsRuzbLOKH47SRQVPNGt9UXyp/MyYtP7HUH9R+ZxAatW/D0LGY08xjNwYNp2P2lENQw/zMydieVTeSFF923z9BcoDpW1AVZAq3KeHK2A5iruVjhYWn0R49Ab+J21Y2KY93qUKxfNWQVkfkM3ri4LmiKWerDUm8vfcqWbI7+ud4uBOWi7Lp7QP5W85FG8Fu3XMvFhR0/usEVtRljxVqg8v9z8STdSozg3xtlb0VMZWTucXxnz/TrruZXmPLb9i3n/F9U1cjcrpqr7t8L9faDHBjjayvvlLauuxGyYTRThS+iVSwVutC2+RXt2HLK9RGzmtmB0hp23uclknv7NyU5lQiTw3ByU0Gy+GJz7pfvIkIYPI5smzTfJIG3oTp6th6JoAcbWNK/vWYyxIXzui8QLb+9odvBSBIFw3TOJ5vQajo7ABKV5RSfvGaj/zmi8uEx1WhsOf24hyccnu6d35/XTpXFJlJyAUOQZhkBLN1JSbBnNTL00zV9sjkEBxpB2zIMNPJclrOkf4/pIdW692/PJWqoVlI7oYzEwXRniCrq3lH7Roh7uiCbp5riR/I1yKkympBNKqW7VvbPVPeTxz6PiNEF1nE0IwT70fw5hb0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/4/26 17:29, Michal Hocko wrote:
> On Fri 04-12-26 09:42:55, wangwensheng wrote:
>>
>>
>> On 12/4/26 01:24, Michal Hocko wrote:
>>> On Thu 03-12-26 22:23:06, Wang Wensheng wrote:
>>>> It is not uncommon to enter __alloc_pages_slowpath() with both
>>>> PF_MEMALLOC and __GFP_NOFAIL set during memory reclaim. The original
>>>> warning was placed where an allocation attempt had failed, intended to
>>>> alert about a potential silent stall: with PF_MEMALLOC, direct reclaim
>>>> cannot be performed, while __GFP_NOFAIL forces the allocation to keep
>>>> retrying.
>>>>
>>>> Commit 903edea6c53f ("mm: warn about illegal __GFP_NOFAIL usage in
>>>> a more appropriate location and manner") moved this warning to the
>>>> very start of __alloc_pages_slowpath(), before any allocation attempt.
>>>> This causes frequent false positives: PF_MEMALLOC allows allocations
>>>> to ignore watermarks, and the fastpath only checks the low watermark,
>>>> so the first allocation attempt inside the slowpath is likely to
>>>> succeed.
>>>
>>> So essentially you are telling that we shouldn't warn if the allocation
>>> just manages to succeeds because there are memory reserves available.
>>> While the intention of the code is to catch the unsupported GFP_NOFAIL
>>> use from the allocation context. See the difference?
>>>
>>
>> Am I right to understand that __GFP_NOFAIL must not be used together with
>> PF_MEMALLOC? In ext4, however, many memory allocation failures are hard to
>> handle gracefully. Meanwhile, PF_MEMALLOC is set within the reclaim path and
>> has no direct connection to ext4. This rule would therefore couple these two
>> subsystems, which seems difficult to adhere to.
> 
> GFP_NOFAIL allocations from the memory reclaim context are simply
> broken! There is no way to guanratee any forward progress while being
> stuck in the page allocator which is blocking the reclaim. This is a
> dead lock scenario. See?

OK, I understand now. Thanks for your patient explanation.
> 
>> Besides, it does not make sense to emit warnings when user workloads remain
>> unaffected — I believe this should be a common understanding. Hence this
>> warning needs to be addressed. Do you have any alternative suggestions for
>> this scenario?
> 
> Yes, do not require NOFAIL allocation from the memory reclaim path.
> Exactly what the warning tells you.
> 
>> For additional context: this issue occurs on an embedded system. We have
>> very little free memory, the workload is stable with low memory usage
>> fluctuation. The same workload ran for a long time without trouble on older
>> kernels. On the new kernel, we only hit this warning rather than an OOM.
> 
> THis is not about how much memory there really is. This is about a wrong
> memory allocation use. If the caller can handle allocation failure
> gracefully it shouldn't use NOFAIL in the first place.


