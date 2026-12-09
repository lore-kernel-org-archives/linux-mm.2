Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E88D3606A32D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 09:29:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=LZQOxEXT
Received: by kanga.kvack.org (Postfix)
	id E586E6B05B4; Wed,  9 Dec 2026 04:29:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E09706B05BE; Wed,  9 Dec 2026 04:29:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D1EDD6B05D9; Wed,  9 Dec 2026 04:29:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id B44256B05B4
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:29:12 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 32F94C037C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:29:12 +0000 (UTC)
X-FDA: 85523920944.25.440ABAB
Received: from out30-98.freemail.mail.aliyun.com (out30-98.freemail.mail.aliyun.com [115.124.30.98])
	by imf21.hostedemail.com (Postfix) with ESMTP id 6ED931C0008
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:29:09 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=LZQOxEXT;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf21.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.98 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796808550;
	b=Q0j585Ezcxe5+Ds08z1MM3RI2GctuBwu4uX6vVPbSd4epVyA89h3tFeXM/1HenXQJ/kcpj
	/d1PigSrzfPXGvs6idzYLMl240C6Q2RnhRj0xDdBsmqM+mQGE8jal6OHbrDCSaoqFWL/7X
	ZbnEzy9mJzGeB4Po5+4Qmsw5ciCWoFc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796808550;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NgRsZAdOxxA9Ft0iAmNgDtRr56AX4Utne5r/IVFSA1Y=;
	b=wNpKTD1H2kiSZzA2JOjhsUYd3/Y6uQJp+7DRXfHCRBmNZ90cH8yjxxz1p0Y8VYxdLORPP/
	Bdqw88PpYOJC9hZ6K1Ii+OjZ67GAavSHKK5bhRqQTcjFUmWywIXuh1ccljNAmMKFlmBQ+U
	RpPTRiQud1EPMv7JSV17Gl+soW/sg+w=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=LZQOxEXT;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf21.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.98 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796808544; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=NgRsZAdOxxA9Ft0iAmNgDtRr56AX4Utne5r/IVFSA1Y=;
	b=LZQOxEXTHvszc9Vruf9Q3JSn6hgW40qYA1TffUx6RdDWWQQpYILCpu+7dF84UZ8JgeOuqsTv/KL02aJnBN85DKeq4+IJ/2+rIMCcJOTln4GbvYJUDeVnpXH2gVOskpfkDmp2DoKWeTa8SbQ2S7dWgSouS1RljHBCu69pG7OcP/g=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R991e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037033178;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XGtDKPE_1796808541;
Received: from 30.246.177.79(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGtDKPE_1796808541 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 09 Dec 2026 17:29:01 +0800
Message-ID: <03cbed3d-7343-4471-9445-86560c6c7d9b@linux.alibaba.com>
Date: Wed, 9 Dec 2026 17:29:01 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] Docs/admin-guide/mm: fix shmem THP policy count
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>, Zi Yan <ziy@nvidia.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Jonathan Corbet <corbet@lwn.net>, linux-mm@kvack.org,
 linux-doc@vger.kernel.org
References: <06AECC7186CC8C70+20261209075345.1319618-1-zhaozhengzhuo@uniontech.com>
 <fbdc7b8e-f132-431a-b69e-e47114883c2a@kernel.org>
 <68d2faee-30fa-4060-8da6-4ba2a9757a3a@linux.alibaba.com>
 <31faf348-7b3e-4539-b01a-b7acbe51b3d6@kernel.org>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <31faf348-7b3e-4539-b01a-b7acbe51b3d6@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 6ED931C0008
X-Stat-Signature: n98t8dcz6unwub8kc5drry1ojwm853a9
X-Rspam-User:
X-Spam-Status: No, score=-25.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796808549-641487
X-HE-Meta: U2FsdGVkX18WKStYjTTeIhJvWOgzXXaQQazhbq+qJOKEJJvXGtm/FGBuS4DeQPWUHatYkV+bD1oYs4Nb48jtuP4OUL9NdsFW3UIgRoyNH3l77cEirktNLaGIjv/pdt5wDtrkVH9s+M00Xt7LgeWAPxbndlQem/iaMsOJSO0kxhXznPD3MeS4FpkY/NiLLJLKhTPVWEfQdZQpPavmFifcIZuWEncssyDf/x1vXjvAqkonc9upzSUt3kUHXhtBVtiZUBFHa/rTLeYFxHDIzdChs8UugaQR6zAlPHfVH8P3QFuSITaVjwL2e9nS3apPX1Ua4bulBwRVdxUpsvDX+vkmFnUHU9JreSQwtyoMDzj/xe2nyiEcDheHAdXgMthL/5cWrRVX9kHLz7ij0PnHkjAEyh96csopodw/C7MnP5kl3c6dbHN8iiLSUgt1bvWtCwUvLbim/pQhfCTgtdWpJ/fnW6XaZaAfEPxk6B5BluZ+jxZ2iTXbfYXdoj6fSVWu49u/HnkHh3YYcSzjthFqDWzaqzalpNXeBg5EfOr9k0xfDb6OkyQkqTIiPXQzVWOawNku9XjPjhkROEXWol+iRWSTVarWU1SFdsbF0W8IRjpchyIg3KkVWTU2iNHDz6unlg8KUsr6seKItiQH9fzFUl8WxKMA4X6PY2Ihk9jlPy0tc3u3F21a2EXhnnOJ/U6wqjLoIbGmwWxx4TlqSFvnxmKIN4sCK1Mlp/v4TSQg+Qv0lO8G37wKOAPF8gw9OsX83TyFT3lDUdSLwJJERw04Zvkm3JtG08dMmfC7d1xVAQ6u6lSZZsM3WunohE0m7jdBflXxcp+YJvOuxnwCK4OXYIDEXFdOiDZolTUpokIOcmBm99kqWq/bHXyyJ23LLDeQxCtF051GvKzBS0I47Xnighyz3e8Lo4cVFSfEfElctAjx/pd6toUqTdAEIIcxIzNeF7VuD6h2TxmoJqbFxVXKEe7
 e164USM+
 M7ii48xLXi+ABbv6nyNtgTL4ooeCALZOJvcFvwenXrankhrVirDMoxjakqLWIwF2FDLEpeaHiQxBZPauIzXoVMm/BH+oYb65iTQvVGk3K+YlfTw48t+zz0mIlahG7z7Xestv5fXrxyekPvLcZCfwyZrEENPpkjozqXKZs4lgKdp7RXiQ9yh9XjL0d3x7ast53crQkbBxO3C9sHUjPXli4qqI8bcF6Uxi0d33aFbk5Wyws5sI8F7sRPZJ2Gb6D0cKQM9LGQW7eC9EjD9B1QjWvUruPfAUagLE8xIitoCHICAbzvrjJUXP5t0G94BTn0XVmvyJ09R9ABWysq+1xtS53vI3xCfLF5E0/nVgOyf+t1oOQNX0Ay/+QuIe6uBc7Vr0AEZkfM9RHViW5ok86QuOt99jgMpiAMpaVXWDaum6y//VcTQe0E8vb17iViN2VEvjoIi48Tn0XyflXxHhLzycwWduudQ7FvlcQ4soW5fusRxNBTrJwdG6cRRIOr53lvUwrA9YJTtE2FSIxB4jwEQC+g6d7AbJAybJSi8r7js6wUttfS8s=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/9/26 5:26 PM, David Hildenbrand (Arm) wrote:
> On 12/9/26 10:24, Baolin Wang wrote:
>>
>>
>> On 12/9/26 5:13 PM, David Hildenbrand (Arm) wrote:
>>> On 12/9/26 08:53, Zhao Zhengzhuo wrote:
>>>> The paragraph says there are seven valid policies for
>>>> transparent_hugepage_shmem, but lists six, and shmem_parse_huge()
>>>> accepts exactly those six (always, within_size, advise, never, deny,
>>>> force).  Fix the count.
>>>>
>>>> Signed-off-by: Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>
>>>> ---
>>>>    Documentation/admin-guide/mm/transhuge.rst | 2 +-
>>>>    1 file changed, 1 insertion(+), 1 deletion(-)
>>>>
>>>> diff --git a/Documentation/admin-guide/mm/transhuge.rst b/Documentation/admin-guide/mm/transhuge.rst
>>>> index b187d618452f..fd427d44f822 100644
>>>> --- a/Documentation/admin-guide/mm/transhuge.rst
>>>> +++ b/Documentation/admin-guide/mm/transhuge.rst
>>>> @@ -389,7 +389,7 @@ is not defined within a valid ``thp_anon``, its policy will default to
>>>>    Similarly to ``transparent_hugepage``, you can control the hugepage
>>>>    allocation policy for the internal shmem mount by using the kernel parameter
>>>>    ``transparent_hugepage_shmem=<policy>``, where ``<policy>`` is one of the
>>>> -seven valid policies for shmem (``always``, ``within_size``, ``advise``,
>>>> +six valid policies for shmem (``always``, ``within_size``, ``advise``,
>>>>    ``never``, ``deny``, and ``force``).
>>>>    
>>>>    Similarly to ``transparent_hugepage_shmem``, you can control the default
>>>
>>>
>>> Yeah, why not
>>>
>>> Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
>>>
>>> I'll pick this
>>
>> Sorry, please drop this patch.
> 
> The six vs. seven is a correct independent fix, no?

Actually should be four. I'll drop 'deny' and 'force' here.

> As I discussed with Lorenzo before, we
>> agree that the 'deny' and 'force' testing options shouldn't be exposed
>> via the shmem kernel command line.
>>
>> I sent a patch previously [1]. If you want this patch, I can resend it
>> with addressing Barry's comments.
> Then do that, please. I'll not queue this here for now.

OK.

