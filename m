Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9F621606A327
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 16:58:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I3kcnPH2
Received: by kanga.kvack.org (Postfix)
	id C09566B08D3; Thu, 10 Dec 2026 11:58:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BE13A6B08D5; Thu, 10 Dec 2026 11:58:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AD3F76B08D6; Thu, 10 Dec 2026 11:58:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 3B1246B08D3
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:58:30 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id BA754A02E2
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 16:58:29 +0000 (UTC)
X-FDA: 85528681938.19.56CB7F3
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id DFBD0A0013
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 16:58:27 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=I3kcnPH2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796921908;
	b=gA526T4eTRJ8x0HpFLgRCcQyl5MfOSp5RcM30X9nR5gFeIKMrBVQIbiSiNZOHI82TBoa7Z
	cuKFT848+V2B4FGa25IV4JqLZFO53WH6RtmfbwYYlucUUF+z9dquTVlPtF6fEJGIJHGsdm
	wGRX7ldK5NvAzbZw6scAbTj3glaoIF0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796921908;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3Yi+c+Brgjh5F0Sos9gN61k0Bh0l11a/iLTnZnr/hFA=;
	b=b7OWpEngo4qWszG+JNHL90ylC3RRHDeWSPmV04KdZkcrVvJ3/TCfQL4h+VBfpj5XUCmG0X
	3EYNqJadrT4lSrVA49XkRZStgGRYBBYxWrXjBStAG9Z+WWBp94xBf67pp0BCijs8bzhtdr
	POn4Y5ozO4VNB8E7YwXrWgzS6FeJqEk=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=I3kcnPH2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 16E2A453C1;
	Thu, 10 Dec 2026 16:58:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 799501F00936;
	Thu, 10 Dec 2026 16:58:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796921907;
	bh=3Yi+c+Brgjh5F0Sos9gN61k0Bh0l11a/iLTnZnr/hFA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=I3kcnPH2aH22RzKRrgbiqQDPxAXqXB7pVWnKFceEiktb3AI2QHOxGpmZ0jKwt83Mp
	 EbLH27bENAWJ0OYoCDRTix6xysCqmvek3XRYZo9IMXqM7TtZl7n43+0tvNAONVEl4T
	 evJobkcFj4cb+SSG+mUM6BCQkKkvoLB1IKxDMgIH5Df12dQp51MPHnnjlzZcuKEAtd
	 Dwo2R6VbifUGH/IiNjD9H22/zm7bdrjZvIYUZQBZ3V+fnPLvmZmOpeNgVC4uDvqeVr
	 9WdRjOlzHhGyqQoy7c884IF1DdBR0gYa4yQFyV9AqthZZWWTj7/5m5OsUn6p9BIHuP
	 FLh7Q1c+eeTTA==
Message-ID: <839efdca-ba0f-42de-8256-231e682c4a23@kernel.org>
Date: Thu, 10 Dec 2026 17:58:18 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 1/5] mm/madvise: add MADV_UNFREE to keep what is left
 after MADV_FREE
To: "Liam R. Howlett (Google)" <liam@infradead.org>
Cc: Hirotaka Yamagata <hiro@pisnp.net>, ljs@kernel.org,
 akpm@linux-foundation.org, linux-api@vger.kernel.org, chrisl@kernel.org,
 kasong@tencent.com, rostedt@goodmis.org, mhiramat@kernel.org, arnd@arndb.de,
 hannes@cmpxchg.org, mhocko@kernel.org, roman.gushchin@linux.dev,
 shakeel.butt@linux.dev, linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 linux-fsdevel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 linux-arch@vger.kernel.org, cgroups@vger.kernel.org, jstultz@google.com,
 minchan@kernel.org, raging@google.com, ishitatsuyuki@google.com
References: <m2rlaymsgsd4klnonfg323szdnpfmfrj5ljpdre2pab4lhfhaa@xgxxltxmpy4w>
 <20261209183228.1312235-1-liam@infradead.org>
 <20261209183228.1312235-2-liam@infradead.org>
 <11f63899-4729-43ee-b0c6-d6eeb605a1fa@kernel.org>
 <m3dcg36gq3dlnehkypdng66znrxkvqmtgy54ofwdjiemn4wvzc@uxqsptkwnb6l>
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
In-Reply-To: <m3dcg36gq3dlnehkypdng66znrxkvqmtgy54ofwdjiemn4wvzc@uxqsptkwnb6l>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: ots477kaugzw5typeqee8ew9ni3io7yc
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: DFBD0A0013
X-HE-Tag: 1796921907-460288
X-HE-Meta: U2FsdGVkX1+dWhSjA4xbuaJoyBr2O/Kq21OhQ4xaLACbHp48A5k1iceNLQK78IogbCdPOrT8LtFYa3WX5SxmGgZ7uvIyY6YoX7gpIlPEhLlRQkU8EBKK/x0eBQAmvTpvOj9iKqatniiOjgFY2kpv56aqELcC/elAk/qKfzxoHoF5BggKb7TK/i/uf0Sz2pMolM02bnnI567Ut4PFVI00B+4ce7wUr95CVo8dozNXEhYxf1w7T8cnRKthdoPqSF1LFC4LASiC3N5mb0d6VV+cBx96Q1jjtfDt+cqlykylvAqBj3UA86dc5Poy5/eegYhPb6ib5lN/+rMq7Llbd1vTPLA68iKcCOYLgzOPG2WmgiKoetlaA0EGFg9b8ZejySnxW+iUya5dw3FNBpSIEqOmkOIMYlHPc+1ovmWU2RX+/ZsxJflTEXjCZJh3Hp8lHfHB5Nt+QtfHkhdd7BnEerqNZhw1MvChRin7va3/V7V2VyXcb3eb6jY1B7Kz5gsrYeB0qYqLL+GW9SU9GSUkab87eJyuEO4AdQGTahO6uaq54QYrSqmiQv/nKD1Pr4F1AjYmPvIl49Buy5b7+1FTThDqjW++1L9MrsqYJfTr+ollT1bsFQmYWZvB0+Iumv194VxiTGIr4cT/8I69rJrLy7G9mGYx53x3EI9cNBb8PgJAXMZd4MWsNdGzNrOIecnxneRcA0LlbweB6w6xwQguN2FifN16vIFVTOoeSWKRpU9OBbhpf7hwAv4Qvo3pfWmsK4RYYz9Nq6Fa5DfD5MNGvC9T/Qz1oG0W2M0IF3cwkzAhZLUdXkJ3tRqVrYH/uUV+9/PW9zKyZwnl9/Xzk3GYpu4MD2sZMMdxfVcWXo4JDFFAnIPfwa1MgJGuopEpsQdPoM9tY4i3k4QyAze00LKYnuPjwOaz8l1pl9cCk+7To4xFMtEmMaQU5VwpCJxKR5hslgM2Av/3xrZI8J5m84tPaud
 vEAngtdo
 VmyRRiSb0nSyEwGD576eCilim46c6uQTwLJtf31wGZXXlmE9Z0Fw/0y+R1Z7A08Gh74p84yOkDJM0aR3fdJ43CZSadbhWtxaIlwxNi0W70xX/D7qr8syAOvzaHV4psKKzZ+d6+N67BwKcfR/AQuPjlPddAGeVR49k8STgMfcQ3t5GwQLaSbX+1nmUBoTQmCAjHj5+PhvkG6oPTDLFmD9McLVo+UHnbirKfkqbReXZ1STRuq3Fm8P7fBDY3k/GygBkDTODdz2FaIzovMtHsQS5vFJmeAyaodJHrlXQ/G4lHSVRksjYcYT3TX7WIFTds2B4hgoxYCasj9xgJWVHpYfuqjQJ+5yNtOpwQ+RDxC6AXPFhNvOJFkgJ+EaJaKCWEg0hrtH3AH61w9az0rg7gtmKiM+ZgSSYDP5/ChNm7X4R3yHuG+OaljFtVkmcJSOn0wB/ebEa3QRTmhh+v13CBwR+inaX+dZl7D3vjH0YBhGkAxZ4BSHPhpSTcfa9f8Sa8N7fpDm/0Baj+v+xK2kzbXZ2cBB3LfWolzEecEr4
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 15:38, Liam R. Howlett (Google) wrote:
> On 26/12/10 01:02PM, David Hildenbrand (Arm) wrote:
>>> index 66600e82605c2..35f2c7f2693c6 100644> --- a/mm/madvise.c
>>> +++ b/mm/madvise.c
>>> @@ -985,6 +985,105 @@ static long madvise_dontneed_free(struct madvise_behavior *madv_behavior)
>>>  		return -EINVAL;
>>>  }
>>>  
>>> +/*
>>> + * madvise_unfree_folio() - Mark an anonymous folio dirty so reclaim keeps it.
>>> + * @folio: The folio
>>> + *
>>> + * Note: MADV_FREE may still have the folio in a per-CPU batch, so it is
>>> + * marked even if it is not lazyfree yet.
>>> + */
>>> +static void madvise_unfree_folio(struct folio *folio)
>>> +{
>>> +	if (!folio_test_anon(folio))
>>> +		return;
>>> +
>>> +	if (!folio_test_dirty(folio))
>>> +		folio_mark_dirty(folio);
>>
>> Marking the PTE dirty might be cheaper. Any reason we go straight to the folio?
>>
> 
> It is, sometimes, but not with threads.  As ASCII tables are awesome, I
> will now use one.
> 
>                                pte dirty   folio dirty   folio dirty
>                                                           + patch 5
>     64K                              922           683           490
>     1M                              2902          6493          4089
>     16M                            38996        102127         62346
>     64K, 3 other threads           10303          1377          1003
>     1M,  3 other threads           12191         11341          7440
>     16M, 3 other threads           65322        139170         87777
> 
> 
> 
> The pte is cheaper for a large buffer in a single threaded task, but it
> costs a TLB flush on the next MADV_FREE. 

You'd assume that if you unfree that you actually want to use it and write to it? :)

-- 
Cheers,

David

