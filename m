Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5211A606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 10:55:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b0ifoORs
Received: by kanga.kvack.org (Postfix)
	id 2D4856B05BF; Mon, 14 Dec 2026 05:55:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 285F06B05C0; Mon, 14 Dec 2026 05:55:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 176136B05C1; Mon, 14 Dec 2026 05:55:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E46116B05BF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 05:55:28 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 760AF140303
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:55:28 +0000 (UTC)
X-FDA: 85542282336.09.E2FA244
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf20.hostedemail.com (Postfix) with ESMTP id A12081C0011
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:55:26 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=b0ifoORs;
	spf=pass (imf20.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797245726;
	b=TVfirxzHKm4HMi7wNbBh3Fn84Ev5EgmaHZ2783qfW+xfBCaT/VU3QzyjUuMA9ErwR2qqmy
	k7KYUqFlQo8ijwyoouzXNAwO2XDFk4vOauOOgu2Hsag+jfNuyvA853RbdmqY0yPNXurXMv
	pwIXUdzizzx0L0CimWzEKF9hOlCT2wo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797245726;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=il2O3XasRp5rkpUZ3r0TJb6D6LGk1RTqGA2g82VJ2A0=;
	b=l/nnpepueVsr4Lpq/JxvTHdLuCkqJBfN63ZBsnGruUtr/ra++SA30+7DOC84HFh7aXkNDS
	F9xwor/5By+BkX4W4gWk/34VYOsmCBKNIIIuqrhjcLRf668TsBiCuZhp9PbYufY2rPATaZ
	t5ylRp8BitiwdRoyxmFPrbR1YeEOkB0=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=b0ifoORs;
	spf=pass (imf20.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EFE6643098;
	Mon, 14 Dec 2026 10:55:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1E2B1F00936;
	Mon, 14 Dec 2026 10:55:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797245725;
	bh=il2O3XasRp5rkpUZ3r0TJb6D6LGk1RTqGA2g82VJ2A0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=b0ifoORsM8yUTYwf0RXUEG/kMfowjgYMS1wLDjKmu5nY8iv0K1NTP9CyIgobiYZG+
	 rF8jQvYFCmftS0fdLvMsOkse1eaRWap6FOtGxkdHvSyrUL0WbVo3N4kL8UQ81kITEC
	 q/1mj2QIu4/DWaI/a8tYwtS/3byKKo6oWs6bMsoOSNrk+tVd+Ucnki22/teKKbWblB
	 LAP2x5akEQEXn3Z/7i61dojKOmrSFgiW+vvPd8FOe2U92o/fZNh2rMK1FfOf+R6MQm
	 h6aZUWpQTNyJBuyWfpjdQWmoH71eHopb2xGTQnHkPYHbhrRZr//9m6b0Do3k/5UeeV
	 c3OtsYaGifzHQ==
Message-ID: <a0022965-3481-42e1-86fe-7316025e8cd3@kernel.org>
Date: Mon, 14 Dec 2026 11:55:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/4] mm: Zero anon THP tags together with data on fault
To: Lance Yang <lance.yang@linux.dev>, ptosi@google.com
Cc: ziy@nvidia.com, hughd@google.com, catalin.marinas@arm.com,
 ryan.roberts@arm.com, will@kernel.org, liam@infradead.org,
 vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com,
 baolin.wang@linux.alibaba.com, nico.pache@linux.dev, dev.jain@arm.com,
 baohua@kernel.org, usama.arif@linux.dev, kas@kernel.org,
 akpm@linux-foundation.org, mark.rutland@arm.com, ljs@kernel.org,
 willy@infradead.org, mst@redhat.com, samridh@modal.com, linux-mm@kvack.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <aed95796-af99-4691-b93d-3998ef04f8f4@kernel.org>
 <20261214024148.71062-1-lance.yang@linux.dev>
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
In-Reply-To: <20261214024148.71062-1-lance.yang@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: tyi6s9g4wm9f7q9zhgp5uz6jzwb1etho
X-Rspam-User:
X-Rspamd-Queue-Id: A12081C0011
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797245726-120451
X-HE-Meta: U2FsdGVkX190mDhA6gdjIlAYusKFoguREiwcMo6p3EBmxD5U1PmpkSMscz5NJ/Zj6OFDendLz4aOas89XGq1idtVklWDYyXI5wK00/Bvy+mkaNG7CYZDzelmGUHaErpeV7/U/SPKhrOUVj9uEz2izuXjA/VuSicG/eB6ZVgaIYaptkMNJDoBAYTNbguGS6S6q5R0bXP9dS9473jsGI4He9UGcgvzRYS4tMiyOFDMAG70qr8sjgfTCESaTgJ1KwZRCF04saBBGV7dBFABTh64YgE12UBj96/kzkXRrh9y5Pqvql65TuLIFOpQZ79ExZbAerfmjSKqghwYJs58j60EdhM9CwegKEkonNhNWAFtLCT44EJ7jkTAa7cBolRUlQucRK1lNayXvL43LXUQuK2SKx2Ygfj8REsHm2JeTTJHW5y4VT0fLaHgGqTZt//lliX8WUQv+5iFtJX7XLfxNtG9JZQ0EELD5fk6hngTQIeqTmoxgQwEuYDTVmBM1Kn6qrnKHddI2A+6mg1L9jyFLocVy3kwdnkocdJTidoJgWftTV+s+0H6YkptgABqEu/SfLifiuCz4quE5Lmhv+l48KuJnqr7Q9mJ51czPU+zW96xzvv6k67uly91nNvGeC63VE3f/uuqjVpzfGF9JzE6zIoB6cJYIFGFkVSp89fLALGrqIvSQ1eiRddlUCwAM950OIwyGMFo4yplk1kt+slb/V2SYi+3GD3V+v4zUrJPkp80cejxG3hF0yT80BOZ2q1U4J7/LoG8AAGFSk91d6kRtbJd3Vcc8CZPaT1VJiHlGd2g0pqNFNIYI7oDyZ70Bwdn6JXwfqCLz2O5A2JPKaeFwYwTP8krqoNee3vFy7xdJP5IkiQV6/8aGTFK2FX1BbYQMqUeB+3L4WYXmYc6oUNMBRCVkk6lqdT9P91VkSaTfW4DAmmcQOVee7wYReP0VzHehztVx6Xrk/i79gbZ5AH0zpj
 k+039J7c
 Qdnyt9eAH41mp/ipt2s7PIqMqbm+FAgbMP6boXng9FMetUeoRLhmtYSFoOoPT92dLRw7PCBBGWjYBWJ47/XCA7e3OqH6sv6vz4GhJUS6iif0k6ubm442sI7896u6ntrFGOXQ8np4hP9Z3rzAr4dVFhM8d3AcfXspgqKF0oE+qBYEjmc/d8KzyctOdLsSzlI+JxGUudy3VNN5i8Ep6lI/UHL6Oc9UE+ntdtvv/60XTjaU0KOxUkZtD5/gkjeC382VxaY/hgVTvIRdn2hkcz19kWfncfZDi7HlEqpkN6uNwOAGWRZqCUvepUu7dDVSd0CN9h1Rx6RKWxKKT2OVVFLHO2Ho6c6AkHRQddgyX3vubIocvyWCxoD1RcIXwX+UcLKahP/4d8UMAPzzFLB/tJLgFltANTKqPekTa9O/cGBhrZFyKgMVzNTDooGz7Dvrs8ZZI2EW0TUkseOwE5S9ssdlkmmr7gBTYCOL9rQgWno+t+0HcuLHLldJHFClGc3wDlAm8oaBW
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/26 03:41, Lance Yang wrote:
> 
> On Sat, Dec 12, 2026 at 04:57:10PM +0100, David Hildenbrand (Arm) wrote:
>> On 12/11/26 20:45, Pierre-Clément Tosi wrote:
>>> (Based on my series skipping user folio zeroing with init_on_free=1 [1])
>>>
>>
>> Sorry, way to many core-mm changes to optimize an arch feature. We have plenty
>> of that already, no thanks.
> 
> Agreed. Doing data and tags in one pass is nice, though pushing it into
> vma_alloc_folio() gives up what folio_zero_user() buys us today ...
> 
> A few things come to mind:
> 
> 1) Zeroing after mem_cgroup_charge() succeeds, instead of clearing folios
>    we drop on charge failure (and repeating that across mTHP fallback
>    orders).
> 
> 2) cond_resched() on non-preemptible kernels (clear_contig_highpages()
>    yields, tag_clear_highpages() doesn't).
> 
> 3) Keeping the faulting page hot in cache by zeroing it last
>    (vma_alloc_folio() just zeroes in order from start to end).

Yeah. As I argued elsewhere, that's why e should have a single place to zero,
using __GFP_ZERO, not hacking around it in buddy users.

-- 
Cheers,

David

