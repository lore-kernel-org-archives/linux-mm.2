Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 168FE606A327
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 11:47:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ThYxMEfU
Received: by kanga.kvack.org (Postfix)
	id 020486B0791; Thu, 10 Dec 2026 06:47:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F39B56B07A3; Thu, 10 Dec 2026 06:47:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E4E6A6B07A7; Thu, 10 Dec 2026 06:47:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BCB8C6B0791
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 06:47:10 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 570311406A2
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:47:10 +0000 (UTC)
X-FDA: 85527897420.28.2BF8A53
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id 7D508100012
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:47:08 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ThYxMEfU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796903228;
	b=IK+H7MvdE5qXqKp1P4H34HGhwbl1rOO0JBQFBPJ2WcwGLiIBDUnnLZp68JIAHVu/vacdOO
	ociJQnsT0SNSTR8UG1tAvcegWTRUWhCUkCuJgw3goFBEY3pPV8GfNa9CjInw0ScFTGD4Be
	QZv8MUX93vF9rqmOVtUwNF7zFE5SvXU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796903228;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IqkslKw42hxKqq/GWXykNRkW/2jiEfVX86xxybzLtVE=;
	b=fgTjxrUZdQEWbgoo3eSAZQxO5M5mckQw2lTsJYZV08Lgy7nhEhxMxvxbNXMHzEMOAtY+TV
	wDDlMYvMqKBwwZRWULBWFqA4ehVzQm0HPBQorHdSDW2EKVyaAB9r10MnnGLtIe3qR1de99
	ZPWnWDO90DPnKXT4Uus6Rt8pG/yfDjE=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ThYxMEfU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9E2D442226;
	Thu, 10 Dec 2026 11:47:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74E4B1F0092B;
	Thu, 10 Dec 2026 11:47:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903227;
	bh=IqkslKw42hxKqq/GWXykNRkW/2jiEfVX86xxybzLtVE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ThYxMEfUph4CUTgi6xX+c5ku3nr0ThNHNuX0plmjHqVmuejdo5EVeXQ2TNik8cXh1
	 1O9lVBTPPILDezlGzqIvboHGlH6fg73FDXKqLAY03LCnrCjbYNMaVA+/QYkmGe6JYi
	 s2ztmNSMpozbC7Kp7S8gtLPJEqY279+59XOAnCdapqQBsLUufYN3yfiyvJxv6qr6B7
	 oMP2ae6gSfVSx/e72CJZ2dPLrP+B4Rmg4J2s9ypI14CoK4uCywEu2aWzsyMXFozlJG
	 p88/5a/DflqL993b8Ix006wvd+LRf3z/Mm56GYncfOsQTNSB5tfow90TPE4xOFR75g
	 a1Ii4XJQhRChQ==
Message-ID: <a1ed19ba-83e6-40be-8937-eee39941a634@kernel.org>
Date: Thu, 10 Dec 2026 12:46:59 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm: shmem: don't expose 'deny' and 'force' via the kernel
 command line
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
 Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: hughd@google.com, ziy@nvidia.com, liam@infradead.org,
 nico.pache@linux.dev, ryan.roberts@arm.com, dev.jain@arm.com,
 baohua@kernel.org, lance.yang@linux.dev, usama.arif@linux.dev,
 kas@kernel.org, linux-mm@kvack.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <5cbfef77032c2c5e69ee7b4df68d209c8e4f26c3.1796808953.git.baolin.wang@linux.alibaba.com>
 <axmNiIUpdt0W8bao@gremlin>
 <2ce41558-c8a1-490f-b1ea-fe8aa4901279@linux.alibaba.com>
 <axqN6ZniqCtgcmIL@gremlin>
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
In-Reply-To: <axqN6ZniqCtgcmIL@gremlin>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 6if5bxqih5huccitgxiyrdhz3gyb54yi
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 7D508100012
X-HE-Tag: 1796903228-456907
X-HE-Meta: U2FsdGVkX1/Sbx0H6A3MedoapUGcxzVEi9QS+ZlVSabYd+z6OVScDQezzCx9ilTdqLSRX6MhQmcWMLP+uZsJ1+1g/hH27063LqnB0GuCMNk98kouVc2I48FQ/pa2UF+UQFkP4Qz1UwccSPuDmcr77iINXCHRnqRYbhuG02GIxeohzt1dgv+/IUqXWWj0NgIHroUgcjNLKksl6AkCzd7iwuPH1pVDQWmqZhjnGRwXsXKUz4yL2f+r67kmRmV43i6KeXpL2BbGlmVGrRifgm9xvT5XwonjN8D8O7sb9/808WOVHHDKzNYOmp7wflfCbUrupW14D/uNx8xL9nuMZasOAQOON5HQI1Kpro4tNSroHlmtujKfG/+x0XAHsfOi56N5IybaQKMuboL//D3mjnFDkyGdgYyBLkK7Om6uKgt+5zeRiWSu3GAqq+oLBcvVVlzTYJLoRyWEsVz73XW8RWqXZ5Pwxi2UraI1Cf4zTXCgW3PT8rfoylZOyA5dBm7HOTj8ID8fL4whp1sfnFhsODLJB/aVxuwEzfTNbu46YmjpuU76tGi/ZgfWy41aUsB0ie2BjHhX44Xit/KWuRfAiJhrAi4ZHYQluWx5N3UEVsbadNtFMAERw1cjEA6wQkf7GMUZw1LH+nfJRRoRACOeA7Df1+Xd2OtIgoMp1NIv34LvK1BvAlfYlFBazSsgozLPl2gStJYnqDfyQG9pO29fI0w1t/Yqs5VboLV7151XLbfvN/x24K/UYs2TegcHWksghAFTlbYtxxF2czsDsIQYDJ8LAdfnIGiLlhT7OYakIMey1ZtgbF2TFN/7f+1Fm7RO5JF+KbJ+5HiSNK5R2p/naSXj7CV2pIY2muCSJ83I1J1NMpx8pQnaXXyrQkgKK6JmEihP4XmCVXjcNcSLokEsqifXJMbgnZXljt3Cq8VH4sXl7WHZleYs6plKr1PLkXqRrZnmw7PTQN7nZLaVcg6A+Wz
 WTMeO2ln
 Cd0hwrhlkT1fStuyh90rAGQ7kb+Pt57kM1WzcqEYgGdeccGNbRZBEkIzva1AVtbgR6re2OkMwrqnU9qnlPcRMh7fLDSIaLjoKvZpSCGZ38LPavyT8858QR8taszcbWeg/jyARVttEIMJII5T13LajTUY9FWZiAdyWDuZcbxDV5NzWIJ7/p2CEbyMJj6a3cGd4EIlrHvrZAoDQ1F78D6tNNZ3ZfAgMsNmy34EZxafJuPyWBZm4zXr9yFSIQUu7W43qlkOHcAjWmmQWagejoqzgF/C9h/bGRpIfAg/nxHy355EkXTTXOGssUndVgHPYLBNjm9Q80/YZVFVC8gMIQOrrX1CMNPyhq+VFyWwPfOPWmlidV9SqqFx1ak1L7C2wqqDnwaIdlUXx/dWTJMTnJ615i7wO7HfLlH+WUMlNyUzFJF36D8Psj/hym7Rn5FUxd2FTcIVA1VG7Ag29f6Pa9//aA7eH0iIaLrGpZ/j3pGMDtESPjPQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 12:41, Lorenzo Stoakes (ARM) wrote:
> On Thu, Dec 10, 2026 at 01:36:39PM +0800, Baolin Wang wrote:
>>
>>
>> On 12/10/26 1:43 AM, Lorenzo Stoakes (ARM) wrote:
>>>
>>> Thanks :)
>>>
>>> The clanker points out that this was already all totally broken anyway. So if
>>> somebody sets transparent_hugepage_shmem=deny that's parsed in:
>>>
>>> start_kernel()
>>>    -> parse_args()
>>>      -> __setup()
>>>
>>> Which happens before:
>>>
>>> vfs_caches_init()
>>>    -> mnt_init()
>>>      -> shmem_init()
>>>
>>> Which does:
>>>
>>> 	if (has_transparent_hugepage() && shmem_huge > SHMEM_HUGE_DENY)
>>> 		SHMEM_SB(shm_mnt->mnt_sb)->huge = shmem_huge;
>>> 	else
>>> 		shmem_huge = SHMEM_HUGE_NEVER; /* just in case it was patched */
>>>
>>> So transparent_hugepage_shmem=deny would just end up as never before. Which is fun :)
>>>
>>> For force shmem_parse_huge() does:
>>>
>>> 	if (huge == SHMEM_HUGE_FORCE &&
>>> 		huge_shmem_orders_inherit != BIT(HPAGE_PMD_ORDER))
>>> 		return -EINVAL;
>>>
>>> And huge_shmem_orders_inherit is still zero there unless thp_shmem= set it
>>> somewhere previously.
>>
>> Yes, before my patch, 'transparent_hugepage_shmem=force' could not be parsed
>> either.
>>> I think probably worth mentioning that this was already totally broken here?
>>
>> Good point. Will metion this.
>>
>>> But now we have an issue in that transparent_hugepage_shmem=deny previously
>>> would set shmem to never, but now it sets it to SHMEM_HUGE_DEFAULT, which could
>>> be set to e.g. always if CONFIG_TRANSPARENT_HUGEPAGE_SHMEM_HUGE_ALWAYS is set.
>>>
>>> I wonder in general whether it's worth having a shmem_parse_huge() failure
>>> fallback to 'never' rather than to the default?
>>
>> Sigh, there is always some contradiction here. Before my patch, parsing
>> 'transparent_hugepage_shmem=force' failed and it will fallback to the
>> default.
> 
> Yeah I know, it's a real pain :) sorry, I really appreciate your change
> here, but obviously the kernel makes everything tricky especially when it
> comes to THP which is riddled with all sorts of weird legacy stuff...
> 
>>
>> Moreover, as you said, both 'force' and 'deny' were broken before, so I
>> think the semantics of falling back to the default on a parse failure sound
>> reasonable.
> 
> I think better to go to 'never' AND fail the parse rather than the default
> mode.
> 
> I think arguably you should set to 'never' on parse fail _in general_
> actually. If you can't tell what the user wants, disable seems sensible to
> me.
> 
> Thanks again for the patch :) I think if you tweak it a bit it's all good.

Ok, I'll wait for a respin.

-- 
Cheers,

David

