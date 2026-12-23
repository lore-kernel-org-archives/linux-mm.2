Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7D452606A333
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 06:22:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gSXGUjLN
Received: by kanga.kvack.org (Postfix)
	id 8EC576B05C2; Wed, 23 Dec 2026 01:22:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8C3F46B05C3; Wed, 23 Dec 2026 01:22:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7DAD56B05C4; Wed, 23 Dec 2026 01:22:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 4102F6B05C2
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 01:22:17 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 9C3751605B2
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 06:22:15 +0000 (UTC)
X-FDA: 85574253030.03.5A82360
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf20.hostedemail.com (Postfix) with ESMTP id 8C7861C000C
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 06:22:13 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gSXGUjLN;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798006933;
	b=hHRUfuy9mGqjA1Hng325YSOt4ilLtZpTOds8EV9DVJsNABs+znARbHyQuQx54yLjwwVTYU
	lKXmCftwG/j3Ofb4WE0DH8Z/ot7u8cSbU50iZmwEyK9qBe2ubnyYEpJ0gBoNoBV4FoeLUg
	i/yuUfzsKeXWyECzN14lSaR2BHwm4Ws=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798006933;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=TVjXdKE5wYmvdV/er8OftVF/M9Yt2AZ8WSjCdyA79Ok=;
	b=za/hWh8U1Ckuh0/e/eb7ZRIAiEABDtibwdCtVhRK/Mbt+Ym9GTJ/ulIfdjuW2KhItTxqeE
	DoILI6IA4/pIS38xxMrnI4x+8XHxOQ0bazl74nJBERpa9YvkC69B/V9oPxJcGKEAQZDqup
	ysrKRiWOMS7Fj/w4odSPsM6uA3FkFnY=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gSXGUjLN;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0D24D61219;
	Wed, 23 Dec 2026 06:22:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB22F1F000D9;
	Wed, 23 Dec 2026 06:22:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798006932;
	bh=TVjXdKE5wYmvdV/er8OftVF/M9Yt2AZ8WSjCdyA79Ok=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=gSXGUjLNfRxvDMs4/qX6ft96VhL3guTJ+pwk9rHI5YlNHekKN0EGiI3j+6REnejK3
	 OGxmlThubEgrN7hF8cn4I9iLZRaspYw/Gq02QxJFfGtPos9LZay31yVsdXUYKPe+Cl
	 Vgo/qHCubxykLPGG/VTAQdYVP64NdBfsyQZh80FeDcumPUvPsiELmAVYgMsR7LuNHB
	 0lvD/XW4p6g0CJB13oSUw0aDvJ2og9gS6bjo7VD6htTPdr/YPhyk7mce1HSwEUVI7X
	 mIZLoHyuQ/1W51jPwTWcUD+mv3yFliH4Fez84QNntK8Aj9kpGNwTJfJxx+mt+iRuoB
	 dTDXYTe5hOCCg==
Message-ID: <58bbe3cf-63d4-4d62-8d15-3613a64b1c31@kernel.org>
Date: Wed, 23 Dec 2026 07:22:00 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v2 0/4] mm/mglru: walk page tables under per-VMA locks
To: Kairui Song <ryncsn@gmail.com>, Chuanhua Han <hanchuanhua802@gmail.com>,
 Barry Song <baohua@kernel.org>, Baoquan He <baoquan.he@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
 Chuanhua Han <hanchuanhua@xiaomi.com>, Suren Baghdasaryan
 <surenb@google.com>, Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Wei Xu <weixugc@google.com>, Baolin Wang <baolin.wang@linux.alibaba.com>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Michal Hocko <mhocko@kernel.org>, Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>, Johannes Weiner <hannes@cmpxchg.org>,
 Matthew Wilcox <willy@infradead.org>, Yu Zhao <yuzhao@google.com>,
 Kalesh Singh <kaleshsingh@google.com>, Hugh Dickins <hughd@google.com>,
 Ridong Chen <ridong.chen@linux.dev>, Zicheng Wang <wangzicheng@honor.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261217120221.4124777-1-hanchuanhua802@gmail.com>
 <9afaa6b5-851f-4df9-960c-7499ec84f885@kernel.org>
 <ayPzHjoPXMe8kEgT@KASONG-MC4>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 xsFNBFXLn5EBEAC+zYvAFJxCBY9Tr1xZgcESmxVNI/0ffzE/ZQOiHJl6mGkmA1R7/uUpiCjJ
 dBrn+lhhOYjjNefFQou6478faXE6o2AhmebqT4KiQoUQFV4R7y1KMEKoSyy8hQaK1umALTdL
 QZLQMzNE74ap+GDK0wnacPQFpcG1AE9RMq3aeErY5tujekBS32jfC/7AnH7I0v1v1TbbK3Gp
 XNeiN4QroO+5qaSr0ID2sz5jtBLRb15RMre27E1ImpaIv2Jw8NJgW0k/D1RyKCwaTsgRdwuK
 Kx/Y91XuSBdz0uOyU/S8kM1+ag0wvsGlpBVxRR/xw/E8M7TEwuCZQArqqTCmkG6HGcXFT0V9
 PXFNNgV5jXMQRwU0O/ztJIQqsE5LsUomE//bLwzj9IVsaQpKDqW6TAPjcdBDPLHvriq7kGjt
 WhVhdl0qEYB8lkBEU7V2Yb+SYhmhpDrti9Fq1EsmhiHSkxJcGREoMK/63r9WLZYI3+4W2rAc
 UucZa4OT27U5ZISjNg3Ev0rxU5UH2/pT4wJCfxwocmqaRr6UYmrtZmND89X0KigoFD/XSeVv
 jwBRNjPAubK9/k5NoRrYqztM9W6sJqrH8+UWZ1Idd/DdmogJh0gNC0+N42Za9yBRURfIdKSb
 B3JfpUqcWwE7vUaYrHG1nw54pLUoPG6sAA7Mehl3nd4pZUALHwARAQABzS5EYXZpZCBIaWxk
 ZW5icmFuZCAoQ3VycmVudCkgPGRhdmlkQGtlcm5lbC5vcmc+wsGQBBMBCAA6AhsDBQkmWAik
 AgsJBBUKCQgCFgICHgUCF4AWIQQb2cqtc1xMOkYN/MpN3hD3AP+DWgUCaYJt/AIZAQAKCRBN
 3hD3AP+DWriiD/9BLGEKG+N8L2AXhikJg6YmXom9ytRwPqDgpHpVg2xdhopoWdMRXjzOrIKD
 g4LSnFaKneQD0hZhoArEeamG5tyo32xoRsPwkbpIzL0OKSZ8G6mVbFGpjmyDLQCAxteXCLXz
 ZI0VbsuJKelYnKcXWOIndOrNRvE5eoOfTt2XfBnAapxMYY2IsV+qaUXlO63GgfIOg8RBaj7x
 3NxkI3rV0SHhI4GU9K6jCvGghxeS1QX6L/XI9mfAYaIwGy5B68kF26piAVYv/QZDEVIpo3t7
 /fjSpxKT8plJH6rhhR0epy8dWRHk3qT5tk2P85twasdloWtkMZ7FsCJRKWscm1BLpsDn6EQ4
 jeMHECiY9kGKKi8dQpv3FRyo2QApZ49NNDbwcR0ZndK0XFo15iH708H5Qja/8TuXCwnPWAcJ
 DQoNIDFyaxe26Rx3ZwUkRALa3iPcVjE0//TrQ4KnFf+lMBSrS33xDDBfevW9+Dk6IISmDH1R
 HFq2jpkN+FX/PE8eVhV68B2DsAPZ5rUwyCKUXPTJ/irrCCmAAb5Jpv11S7hUSpqtM/6oVESC
 3z/7CzrVtRODzLtNgV4r5EI+wAv/3PgJLlMwgJM90Fb3CB2IgbxhjvmB1WNdvXACVydx55V7
 LPPKodSTF29rlnQAf9HLgCphuuSrrPn5VQDaYZl4N/7zc2wcWM7BTQRVy5+RARAA59fefSDR
 9nMGCb9LbMX+TFAoIQo/wgP5XPyzLYakO+94GrgfZjfhdaxPXMsl2+o8jhp/hlIzG56taNdt
 VZtPp3ih1AgbR8rHgXw1xwOpuAd5lE1qNd54ndHuADO9a9A0vPimIes78Hi1/yy+ZEEvRkHk
 /kDa6F3AtTc1m4rbbOk2fiKzzsE9YXweFjQvl9p+AMw6qd/iC4lUk9g0+FQXNdRs+o4o6Qvy
 iOQJfGQ4UcBuOy1IrkJrd8qq5jet1fcM2j4QvsW8CLDWZS1L7kZ5gT5EycMKxUWb8LuRjxzZ
 3QY1aQH2kkzn6acigU3HLtgFyV1gBNV44ehjgvJpRY2cC8VhanTx0dZ9mj1YKIky5N+C0f21
 zvntBqcxV0+3p8MrxRRcgEtDZNav+xAoT3G0W4SahAaUTWXpsZoOecwtxi74CyneQNPTDjNg
 azHmvpdBVEfj7k3p4dmJp5i0U66Onmf6mMFpArvBRSMOKU9DlAzMi4IvhiNWjKVaIE2Se9BY
 FdKVAJaZq85P2y20ZBd08ILnKcj7XKZkLU5FkoA0udEBvQ0f9QLNyyy3DZMCQWcwRuj1m73D
 sq8DEFBdZ5eEkj1dCyx+t/ga6x2rHyc8Sl86oK1tvAkwBNsfKou3v+jP/l14a7DGBvrmlYjO
 59o3t6inu6H7pt7OL6u6BQj7DoMAEQEAAcLBfAQYAQgAJgIbDBYhBBvZyq1zXEw6Rg38yk3e
 EPcA/4NaBQJonNqrBQkmWAihAAoJEE3eEPcA/4NaKtMQALAJ8PzprBEXbXcEXwDKQu+P/vts
 IfUb1UNMfMV76BicGa5NCZnJNQASDP/+bFg6O3gx5NbhHHPeaWz/VxlOmYHokHodOvtL0WCC
 8A5PEP8tOk6029Z+J+xUcMrJClNVFpzVvOpb1lCbhjwAV465Hy+NUSbbUiRxdzNQtLtgZzOV
 Zw7jxUCs4UUZLQTCuBpFgb15bBxYZ/BL9MbzxPxvfUQIPbnzQMcqtpUs21CMK2PdfCh5c4gS
 sDci6D5/ZIBw94UQWmGpM/O1ilGXde2ZzzGYl64glmccD8e87OnEgKnH3FbnJnT4iJchtSvx
 yJNi1+t0+qDti4m88+/9IuPqCKb6Stl+s2dnLtJNrjXBGJtsQG/sRpqsJz5x1/2nPJSRMsx9
 5YfqbdrJSOFXDzZ8/r82HgQEtUvlSXNaXCa95ez0UkOG7+bDm2b3s0XahBQeLVCH0mw3RAQg
 r7xDAYKIrAwfHHmMTnBQDPJwVqxJjVNr7yBic4yfzVWGCGNE4DnOW0vcIeoyhy9vnIa3w1uZ
 3iyY2Nsd7JxfKu1PRhCGwXzRw5TlfEsoRI7V9A8isUCoqE2Dzh3FvYHVeX4Us+bRL/oqareJ
 CIFqgYMyvHj7Q06kTKmauOe4Nf0l0qEkIuIzfoLJ3qr5UyXc2hLtWyT9Ir+lYlX9efqh7mOY
 qIws/H2t
In-Reply-To: <ayPzHjoPXMe8kEgT@KASONG-MC4>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: r1rkpk6xe9hpricotyderzdsbzgntziw
X-Spam-Status: No, score=-8.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 8C7861C000C
X-HE-Tag: 1798006933-255392
X-HE-Meta: U2FsdGVkX1+Q0T4ooMwNrJU9rWvnsqC2hXaes06arapu1D0Yv39BxoGyc//oisOMGD0kP6IC6p4/VU8As/V34kSt1o4UfckTuWq7tCbv8uTeJ83RADAllnuKe5URzfayUSo076loPpS0qz2PAFuZKUgCyYXxF7WREhtVJkXr4E/szsPfOhU6hZZhzYX9HksDHYX9rG4eZ6UVqk4OptwVpLP+3uLhkbj1hsuoUX0SxbUHQo65lcunwptw5oEpA0weBn7qDCKFP9CguBdh2JGk7i/omTUfH90vLDg1AfmNcPMaBu5jEBTBsgRUhGsW/46wtLdP9C7w0Lw73JnQmu4ZFQDlWmLWTS2gyQfNV0rwYy1Okl1D3+b5caRsz/Ju2RHbrx122w/SMwIL5FFJG5iC5f3h8f+mBNe7Ct9uA9+GtGA1JmxOtQp2YjNnY4CyXmhhG80V15rO17z+F/HIHHeTe0hWBjiAcckWaeKcKhl1AopdTYTlu1JaXcaIv5FA/JRH4NWj86t9evcsBlGVSmVeJWRcmj4iW5e3/K6yseOkKwLAnorZ0yP0xS2/AHNmBOpbLHv6HwNW/Fg7cj7/4ACQXgqPpaKK1p2TcuLrdonHKWO9wytfA+IFoM1NXK2/uCqahf/kNjZABP03xxiAsuldy6CsOmAcQiNO4RDyr1ZkSOwHxYYhft1ECp1oUKuMpm3uSz2nFeu7ZJA9AkliOKRuYmLggXEyJIxbtf+HoUIHsTdOJzs4UZ9qccsUll0OqkMfb9orpbL34qefJPSSALKaNA3Z46jWTX5qDEWHRVughxdav6yRvTAA6qXS0FKwPH2EFNf4ZJ2qR8goZzkF5O6PRgummGOEi3HyRpmuuo7wVrFt797HVUfajR4X2+Uqtrhkl70avQUTSKC9iSTjIgNQ+uMnjbQTHB7QzlwApZDlcVxTnRgcc4Ok4JsLLTmwbrSerXCvVeQt/iJBpzBixMs
 V1qyXDup
 yKO+bGYh0MxPF5wxoICPWiba3x99TEPQ4dntePzzZ0d4UuJWUM1e+1prUbIRZRJ5Qr5xZqHgys1HqDJ8CdxRNKxVRMecLDWTf0S1hY0ZI3JeXLcTdJpbgE/LZuHjg1ZguHk6pyXCzrVk/bS7sk8sfuq0umdNQB8JA+IybK48OAy9f7uzFgQ/ffhMrB2VjQBjpuBeEfcF7ymXDhxv/E3sdxeRIp1VWCQGjcu2bE+55i/Dy1dq9PQ7GntuMM4JK67Kt7dJRLT5a/9PF+1DEu5EQh24h7zqi17wkWvSr7n4pF6uSZNGjcmOk88m6ObIXkjQPM0bOCgGW2PTM4vLdI2M96h/GqS3EeCr3r7u0YtSQZG2dHYgRhoo+tKZYkRG1avIFJzBnlN+XRh5SDK2y8CBAQLwatnKt7WNJGqJRYRvNeZ3UfK6Y6XQ2aRsNE8GibPEl//Ezi/AhrkfigSUdKSmefYn3YNMZPJ0rkaEwpgfuwKZ627c=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/22/26 17:25, Kairui Song wrote:
> On Thu, Dec 17, 2026 at 03:21:20PM +0800, David Hildenbrand (Arm) wrote:
>>> Series layout> =============
>>>
>>>  1.   Preparation, no functional change: should_skip_vma() takes the
>>>       VMA and the walk, so that the new walk can call it directly.
>>>
>>>  2.   Walk each mm under per-VMA locks instead of mmap_lock.
>>>
>>>  3.   Keep the PTE lock across a handoff at the PTE level, instead of
>>>       dropping and retaking it for each VMA in the table.
>>>
>>
>> There is a lot of hand-crafted VMA lookup+walking code in there that makes me a
>> bit uneasy.
>>
>> Does it really make sense that vmscan.c implements all that itself?
>>
>> I mean walk_trylock_next_vma, walk_mm_per_vma and get_next_vma_rcu.
>>
>> From a quick glimpse this is open-coding too much in vmscan.c
>>
>> VMA (lock) maintainers, please have a look if/how it should be done cleanly.
>>
>>
>> Last but not least, it was raised in the past that we don't want to make MGLRU
>> ever more special. What's the plan here?
> 
> What I have in mind is, for the page table walking part, it can be
> merged into the generic walker, and optimize the generic walker instead,
> so others can benefit too, while de-bloating the code. I had a try locally
> and it worked fine, with even better performance for some cases, while
> removing the burden of re-implementing page table walking in vmscan.c
> competely.

Yeah, the page table walking part is one thing, but the lockless VMA lookup part
another. This definitely shouldn't live in vmscan.c like that.

-- 
Cheers,

David

