Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 91FF8606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 10:28:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f+GgkX9G
Received: by kanga.kvack.org (Postfix)
	id B1ECD6B05B2; Sun, 29 Nov 2026 05:28:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AF5396B05B5; Sun, 29 Nov 2026 05:28:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A0DDE6B05B6; Sun, 29 Nov 2026 05:28:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 7A9676B05B2
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 05:28:05 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id ED45C1A05DD
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:28:04 +0000 (UTC)
X-FDA: 85487781288.11.70557AB
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf12.hostedemail.com (Postfix) with ESMTP id 3507C4000B
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:28:03 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=f+GgkX9G;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795948083;
	b=E7Htk6dw6S1y6fZ6YotlAReeIj8AFutBqHXQhqBg7yJkBTGk2yLKP4GCBgv8SN7pvDlHKG
	eKNvywynS62T39I0x6ZGavbpsiW4vMTVsacN7BFLJrCtDVKxDeqADvhcJJQmqFQblf/RYI
	djKdRMq4jp8zA8gIWiI7K7m2mbNotDI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795948083;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=s5Uz0cFMj4tDGkotXrR4oVAYBNhUCJA74TDEeuLCHQI=;
	b=4rajueVYwz0JyJZPIK25mVTWyEv1XPTDXNCR+aTZwDlg501TmpCP8ht0kZBUPFtD9KBqeC
	eYZ1q/9vWjLGXruT3rEJA/D0xV4LMwiP5g/0xJe+aGRsfnVfQeSdddmJD/VmoFEVrTZk6G
	1kVAnReWnW7LXBKbQCT6khOR6FHkQMw=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=f+GgkX9G;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C9EB560E0A;
	Sun, 29 Nov 2026 10:28:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73CA61F000C1;
	Sun, 29 Nov 2026 10:27:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795948082;
	bh=s5Uz0cFMj4tDGkotXrR4oVAYBNhUCJA74TDEeuLCHQI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=f+GgkX9G/v/G8Q70MY6uOIOeZAC58XP0eJUQRViVHESL28O//vW9pZ9BtsEy2G8VI
	 gdf5cTsGnKpXJkFbcMIQ8jfcRQny17fSqWgbrW3GsZ5l5vDR5rFctvK9Exn7EKaHtP
	 9CALK/Xl4Ky80V8UrnnOmAFYgS5jgJSIGD169nhLhTUdmjCLj0RkRMG4tRVIuYYT7I
	 cdBrqkKZ5jVUqSF/MG0rB9tlMhDl3uOFoTHb1ipSnfmid6J0Yi3zV2xC9ZRKgBfyUl
	 zWi9wc9ZCwA/6tfsfDI1wwC2jnFZF5Fa4jcwQJPunkVPrkHOEpEra3peb13iLdq3LH
	 FjK3zBwTmVKvQ==
Message-ID: <56cabcdc-a228-4e57-b8f2-8a007335a897@kernel.org>
Date: Sun, 29 Nov 2026 11:27:50 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] mm: free the swap slot of a dirty swapin folio
To: Alexandre Ghiti <alex@ghiti.fr>, Andrew Morton
 <akpm@linux-foundation.org>, linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org, Barry Song <baohua@kernel.org>,
 Kairui Song <kasong@tencent.com>, Chris Li <chrisl@kernel.org>,
 Nhat Pham <nphamcs@gmail.com>, Johannes Weiner <hannes@cmpxchg.org>,
 Yosry Ahmed <yosry@kernel.org>, Chengming Zhou <chengming.zhou@linux.dev>,
 Baoquan He <baoquan.he@linux.dev>, Kemeng Shi <shikemeng@huaweicloud.com>,
 Youngjun Park <youngjun.park@lge.com>, "Liam R . Howlett"
 <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
 Michal Hocko <mhocko@suse.com>
References: <20261127142357.1112193-1-alex@ghiti.fr>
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
In-Reply-To: <20261127142357.1112193-1-alex@ghiti.fr>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Stat-Signature: p8zbauxzodzguwzt5aa9d5sx8itjb3au
X-Rspamd-Queue-Id: 3507C4000B
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795948083-273244
X-HE-Meta: U2FsdGVkX1+4vik5qOuQ8kqZxTf2IiENqBr188uzvrCmt+ve+p3yN26dLIuZYILXqlge6kr2+AIqDMEwNPScjXmnZR2VXrZU2f6u85q5GS8OMdKLsIjR7ZIhY4fhuu1S0juPNg4PsEwCcI8OTl3W7z5gkE+xp6Yr3iVtqi0enl/f6Z4tc5+0gkzsG/P/lyudUl5tHHGS712M4VbWwFEExhocmRsRwc+Ln69WZzpZYSf6tpVBkUTVYhkiCvhk0bjBvfte8YGTWsun5wlGUkdgoc1pXDIeHZ5hYamDpf5u3XTiaVFF0H4aLnKnznN/RmlI9XrWzFikRD4fTDOseuAkRXymK2V3BUUS+Y9V3VH6ylSpAxe7kmjLs0vhZQND9+GX3EOMUsTcJZmj9OCLJEVZXysiPSHUyR3ba3muFhCT15oTa/KBVsaHvMx3e5oejlLLIM05g+UeKLFnCEkwqz9mpAuteGm1CvqKKAvfCZZziOkqDiHEkA8tzkEzC03N51zUAulc583bCKb9N/RL8tzm3oIi/i0hY3IEtVDOoVbW2e8kOEcLXASC4c589QcrZ5CvP8yU19UDdNS/6zB+pSQjryuxVsblbdmUFyUtwD64xxiy4TOWhxmhW5eyd5kwKUESX4OVd7fhKjqf2qM7D/uWD58g3Wn7V9txWMcRCaheE0fSxxbR30BnAVyCfvPRw9/xxNM0aSiK0rQAk8PCwqf1PPOXXIKEkfRR8lWU2OZb/fhuVJV1ymxKR6nIq8ny3wJcADRno3K8p61ls5hAJly9Il4w3a4BzASW9WCo7fpkqCeDmOW8LaIAlzAwWzc5oMLhJkf58B3D2qYoFLAQTnhN6/2eHIGXJxu/g7PWZymKnrY0mkChXm60QdU+Q1TKgel2hlVBTEHAdefESJxZDeNpUv+RElEcKjR3imchI9oQX3oSMZPj6A8+6XDsMZDvqq6rZf3+K5K90efOnxlnLRq
 gOFybfLr
 YUgyUbqVwnU4vO2QZo/k8GANJCGPdOAdgUBXP11dU9ZuECcZlTsl0GTSIFk0drFj5w8mDWEDFTVeCOnGgH8LGaVZg1q/tghy2Ivj+8ePMj6T329M6Gx4O924NbTHiSf6wgEwnwAAuvoM3p25zMTr3cLVt2bKxHQTNenDpTNZNk4+27mJgpfpJgXgkrGjnZcXOy2Bb91zXrzuUQm6sH/hZguWKmWBf3PeDFWPuAr9Lgcu6JwmSJdC58ldvRWYvYAvxeT07FUfJUsIrUs+uK0vRzUT7Los08LRlw6w6fewIUtw6Gp3GEF2k2QWS4H2jUoUYVohNarqOJj08w+3KiWIyJ2x5PnuHN/RnzLHROms6zfeJ1Z8BwE8neQz/XLspLzWiC9ExFY0t40MCZoIuUh0PZOdZfSfZm879RkiZjeRsZ9fKQNankOu57vugQ8aweeBojyiglBE+8sc/ZTDOfU4dX27o6oBxbRFk0fk9FDWZ8HZm+2l8s6FaJCDyuuCb6ECp01u6
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/27/26 15:23, Alexandre Ghiti wrote:
> do_swap_page() frees the swap cache of an exclusive folio on a write
> fault only. But when the folio is already dirty, the copy in its swap
> slot is stale: the slot only reserves swap space until the folio is
> reclaimed again or its owner exits, and the folio has to be written out
> again anyway.
> 
> The common case is zswap: zswap_load() drops its compressed copy and
> dirties the folio, so every zswap read fault leaves such a folio behind.
> Without zswap, it only happens when reclaim bailed out after adding the
> folio to the swap cache but before writing it out, or when the swap
> write failed.
> 
> Such folios add up, and they are expensive to free at exit: on a large
> production workload, the exit time doubled when zswap was enabled. A
> third of the increase comes from the folios left in the swap cache,
> each costing about 3x a resident page to tear down; the rest comes from
> freeing the zswap entries.
> 
> So free the swap cache of a dirty folio as well: folio_free_swap() only
> releases the slot once no other page table references it. The only cost
> is a new slot allocation on the folio's next reclaim, which write faults
> already pay.
> 
> On the production workload, this patch removed that third: the exit time
> decreased by about 15%. On a simple microbenchmark, 4 GiB of anonymous
> memory in a memcg pushed to swap, read back, then SIGKILLed in a QEMU
> guest (mean +- stddev of 9 runs):
> 
>                      base            patched
>   exit time    989 +- 24 ms       502 +- 28 ms   (-49%)
> 
> The cost is paid by folios that keep cycling between zswap and memory:
> each reclaim allocates a new slot and adds the folio to the swap cache
> again. On a kernel build in a 600 MiB memcg (-j4, defconfig), this is
> not measurable (mean +- stddev of 5 runs on bare metal):
> 
>                        base            patched
>   time (s)        592.4 +- 1.1      592.4 +- 0.9    (+0.0%)
>   sys (s)         256.6 +- 1.5      257.5 +- 1.4    (+0.3%)
> 
> In the worst case, random reads over 4 GiB of anonymous memory in a
> 3 GiB memcg, so that about half the reads are zswap read faults and the
> task spends all its time in the kernel, throughput drops by 1.1-1.4%
> (mean +- stddev of 5 runs on bare metal):
> 
>                        base            patched
>   reads/s, 1 thread   37310 +- 182     36889 +- 77     (-1.1%)
>   reads/s, 8 threads 291937 +- 802    287954 +- 373    (-1.4%)
> 
> Signed-off-by: Alexandre Ghiti <alex@ghiti.fr>
> ---

Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>

I'll wait for more review before picking this up.

-- 
Cheers,

David

