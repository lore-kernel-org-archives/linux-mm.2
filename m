Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 353D2606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 18:38:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S1NXEX1/
Received: by kanga.kvack.org (Postfix)
	id F358C6B05B2; Fri, 11 Dec 2026 13:38:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EE1016B05B3; Fri, 11 Dec 2026 13:38:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DCFB66B05B4; Fri, 11 Dec 2026 13:38:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id B32D96B05B2
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 13:38:29 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 41E9CC0B3C
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 18:38:29 +0000 (UTC)
X-FDA: 85532562738.25.4F4EB5B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id 7526F40015
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 18:38:27 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="S1NXEX1/";
	spf=pass (imf17.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797014307;
	b=UH2L/7o8g/VHbOUwG7OKmFGHiKp2wVkSD7XHyCzqyB9xb063kdvkV9GMsVTYoszSML8+RZ
	6y/w548nvnZOF6VlfLaEBd8bdgKMTNrZRexjDPo+N8C305MZ8bTuopMLCAtM1t9nTMqZrB
	jgVFKAlemSf0kfBZg1IMf51z5QHweHc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797014307;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fYnB3FXf016/XdgYK0flCvw7p3VAyTixTQHbJ/tHoX0=;
	b=u8he5ai7+ydX0vmPkXHpWHnlQ4vydOY4YXQBqUdM3QsRggGj0UqD3p9SYmZSojUYfA1zaX
	YhDR994V5B5OI9JBKtvBRg+tYFAigonBnYwvwUKUsnGg8YeUtBWnCjMLOF1mo+MHAPwblG
	QWAC5mQCiaFZ/00UwoxXcf2qpsRF+xY=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="S1NXEX1/";
	spf=pass (imf17.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 01CE5605DB;
	Fri, 11 Dec 2026 18:38:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7F3E1F01562;
	Fri, 11 Dec 2026 18:38:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797014306;
	bh=fYnB3FXf016/XdgYK0flCvw7p3VAyTixTQHbJ/tHoX0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=S1NXEX1/x1ex4xESL5yUoip2uHMWtPUFJqQi0qmzp4HCHz+l38nZtoOcnyXrC72Xs
	 J7uxKJLWU3dTVuDsnP2dCtmFWkT8rIkpe9d8nW+V8y5Y3nKVUpH+fnOWnbUhyYTIH5
	 OlrqENAjh+UF6sv/eY5W0huCi2QSBWMtm4xnbyjDusFpVRGRvWocO6uAoD58Xm83/q
	 /Ot7678klR6LjsKYeyWe1oVXNiGqa3ucxLm7q8qNZAhfk4YiveAZPUXMDs5P8HZJa/
	 LeUfZxQUFyiDIvWKQGrAgUVeQTXwjky4goE71oKnR1AKIidLs///6cuZery3rktyeB
	 xBjRUgreupA5g==
Message-ID: <c7c66c18-6945-42a2-933d-bd129664b6ad@kernel.org>
Date: Fri, 11 Dec 2026 19:38:21 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [GIT PULL] memblock: updates for 7.5-rc1
To: Mike Rapoport <rppt@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org
References: <20261210-memblock-v7.5-rc1-62e8f885b1b7@rppt>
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
In-Reply-To: <20261210-memblock-v7.5-rc1-62e8f885b1b7@rppt>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 7526F40015
X-Rspam-User:
X-Stat-Signature: jtf1e644qkwb7d78p8h16yjtf9hm5jcj
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797014307-358698
X-HE-Meta: U2FsdGVkX18RlntgF3mbf6ZCn/nJxrCy5qAuUAFNLCMCjCB3Sx0FAWVHasI7n8ML0Ie+QQ03AN0Qx79oBCClknsEi5Wz0a1oMcIBiQvKoh/yOuYwR5nsm9m5mfcVZ6BuqivRpiKP/qVdQDJDXSgGYxTwWWhum9f6x5L6wKDdcBoz0dc318RbsXA0QA3L+kUXO4KbhbnOtkX+9iB7ZkzhLRTK7AKMeMeFMBHkpeTqxKJZb6cXemOl5ocpyAWg+R9udH8ChKLpzVayLC/9hZ0Y7W10az6EALTGECEVyu08J7dtWlkJdqiotkEvMRnV5AGDay7+AcV4fwAumFqlSQT5zQRb2k4cacnvIMMg+ZtsGf/cwUMn2s8xWrARBZ6prVCLdXeBAP7F/RRn+7AgD4uVLA5ekDj5KOZ090n2OdJqt3lwk5Ys7szmqb6hMNi2uIwA+J5IZWw88tsnev+0iw6/ItG2X5zgErEAPWg8btVAh6/mxxK1Fs14fcIvnb+5O+t7WNYZEmQcPT51kyXVD1tqx+5zwJ/42N61I0pqfNyq5CTWrIy+DkXXXnWjhDVhLODH44u31XHC26r4PfRCg3y4Oa2+PwAqHSv8/9pSW+uePHftIPjlJ0CO2t5VU55i47/0z8uj6AD/pAVVVJuVCZwjjftXVsUdT9W1BSQY7761+2+Rg1bIEt47noLrhvdZ2L9xgA7/X/VXnSRlXRfUPAbY1KWV5bo9tDgGpH9NreWMaeZCa1PKva/CeiB3LV9KscUTc2GcsKYiaWO2jrpZuaCIgjhQN8bKMyqv/TYYJMgxVpMvPhbKn3UJJxndnryn52ZkGQCQgqAouOmGkCiItdT88fJOIjJe4brjCN58Gg4aYutbN34Gio4NN1nsPoCR0KEFiXBX7BRSM6SMe1g2At2+JlWxVRA2YDTxEiruS4GpzrB/0gD58v/hK1aRryY/pItd0XtuBV3VZz90X950uCA
 XJIAHHOb
 whibftIep35GkBkaxk6E9iAnC+/3TM5vO9/yspH7VABshcJG2VkTW/UadQoxaSWWccYtnneHfC7uXq7wX51hhU5WPLFNcXKCSEFs7ACW88zyrr8N4yoYLrzqvEpP9vZElA5Qt3/KvadvtqFxePTuWSFgWG2c6mfNGJ/jupnltjBdBFhz3kLuUJ2x8Ua/SZy7LPGfMfRqmYnkP0BAJkH53Fced9cuFPMfhyvEWPh/NkoBOW3ju8JG2xD9Vw38AoPr6XMYTNApxUP3Yv2UxrZVydh189sGVFFfV7uSCeMlkbQpPgy8M631Iea7i/PfR8E2jjyOmgPhxleXcvo3ynWZP8Sioui0D6lctowP2+X6fl+9o2AC5ctIeJEIiW/4T0rlqg6lFqsn8R6VYuYC9GiCH+cXazNPQTEiZhFjSoRpbdUXoZwhgc021CpA7HfK4EnHdcQkIB/v7M02sixIXsRqeXM+KjkDx74Kw1k+eDocpLF3+XwG1MHecm2w/7NmY6GI+c7JJ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 19:25, Mike Rapoport wrote:
> Hi David,
> 
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/mm/memblock.git tags/memblock-v7.5-rc1
> 
> for you to fetch changes up to ac7c811188aff9c65e9ae64d876a5a7146e26fa2:
> 
>   mm/mm_init: don't shrink large system hash tables below low_limit (2026-12-07 17:52:39 +0200)

Pulled, thanks!

Another milestone :)

I'm now merging for-linus as the first branch into linux.git/for-next, so we
have the full thing, including the merge commit, in -next.

-- 
Cheers,

David

