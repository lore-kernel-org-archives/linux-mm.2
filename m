Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 12FB6606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 10:52:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gpGt24pD
Received: by kanga.kvack.org (Postfix)
	id E6C5D6B05B9; Mon, 14 Dec 2026 05:52:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E16ED6B05BB; Mon, 14 Dec 2026 05:52:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D05F86B05BE; Mon, 14 Dec 2026 05:52:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A00B96B05B9
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 05:52:26 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 438DBA84F9
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:52:26 +0000 (UTC)
X-FDA: 85542274692.08.BBB91FD
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id 6CB53C0002
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:52:24 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gpGt24pD;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797245544;
	b=KzjMEpsIxzjk/I8zAzbsBYeZbwZj0VkXDzxRs2pOUFhyQ+GQG3afmAvp5UjbGND6DHmxaK
	bNW30cfnih9p9W7W7wdfyvM+VDewp+e3IY4G1Rj5K5/8O7xmnW70CuEeGhG/9mVJtW5ft5
	+/fWpzY6Lp09mJyMNG7nQzLtQxRtHtE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797245544;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pX/MN516HuktGitbR5q/1rOSajHtnYUQRso3m3EPlu8=;
	b=C3yYbNSxVKxnX1NjFzY1h1pbmmffR01RIgp6e+6diklE11ID+h6nSyOApsjs0c3xKv829b
	a7obJ8ROZNT1Yw937jqHnOHjduyrGMx4U/EIZxic9aUmqa56ct5tRSpkeiC3G3HjO4Q4zE
	fgpepexDXxySEq1wxhZM6ZIJlK7nr1M=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gpGt24pD;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AE053403C3;
	Mon, 14 Dec 2026 10:52:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C35E81F00936;
	Mon, 14 Dec 2026 10:52:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797245543;
	bh=pX/MN516HuktGitbR5q/1rOSajHtnYUQRso3m3EPlu8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=gpGt24pDIzLfEYOCUz6uKi1cM1fWRdLSV26vuE1mlZUjY94/PpSLMcerxpr/Umkyk
	 DzMAIEDiSfKwhSXuClAjSpB35knKRlIUvc45seaNfiuyVkvy055od8VWMyfe6EvYO1
	 uN4E4RqVIoxKQ8YRgolR+v2ETiOiy5ylgXiBVntLaG/JW543WK5Z/fpTX2m5xk7HEi
	 RA4uCHKVaKfwXqfSfdtHvG/X5Uf3gxWwUU1MMTK4xnSlIRvqCvGgmxHo/4K9/r6Tk3
	 At/QLvQ6b8ErMsPxYQFHj4Y2q/sDBaxgWFoyhUabMYu+V7ZPVaShQKztZynAQrt4eo
	 IxuVVtGVU0aTg==
Message-ID: <3297270d-0b51-477c-9fb3-861f9be05168@kernel.org>
Date: Mon, 14 Dec 2026 11:52:18 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH] mm: skip a zero refcount add when mapping an
 anonymous folio
To: Offihito <gserdar734@gmail.com>, akpm@linux-foundation.org
Cc: "Liam R . Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org
References: <20261213165643.771197-1-gserdar734@gmail.com>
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
In-Reply-To: <20261213165643.771197-1-gserdar734@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Stat-Signature: s45sxkywegfxdis7ikszfjkofnowzpdx
X-Rspamd-Queue-Id: 6CB53C0002
X-HE-Tag: 1797245544-631367
X-HE-Meta: U2FsdGVkX18YlyjoAfYifViLIo/Jtx4dhgpkHQs8GyPfvnrYBWJ0IV+WDHyta5D7To9jBXElDtBpI4IAR6ggXNn4E5DEoJ+A4aPDOZzIrnufimEYkW2WWY8kWSTBUcUUaCxNT0qpz/8CS2tugdjKMpiwgXcCXztkiKGkjuZHzuoADyOHWuMCHMAiwobrW2TiqF90Gwzrrs82tYbpw/jgek77D42XxSXVfHnZpUwbGEkWrBdr3Tf8xvt/IOnBU29CuvYD6o9t8jSXXcO9FZVAEKevturzWoKC5W89fRkgHjrmWaBTd5C4xkksuRpNz1XyhKQlryXGDIMqVunuwoHAuRn5fmPadm2SDZzB12Yy84G3GWpRHnx3X9TRCtEWO9OIkqaDzOlG1tpsRcPBnxy7FqoxhyeWqStdS8g54MOfaRweJK/io3gYHHHkO/WQJABRZ+VRIB9xX4U4hO4Q2KbztXcDNr1hPZMQ5t4XJ9t8N0UFjizLxjsPncEWYnBHQiPy4LiD0HxMx0yOqG0MWOrlyMPS1ktOqVSmLik5DYXAU2olnN2wAjM2Aem6671Fx9LDoGgD+fqmeUIgmDhw7sP8oU1DLBlc1rELxhXIOfhSqqQAHliB7DJk1Tt2vGUywd9IBKMPr6QbBtqj92W2iraRBG0r/ORiUSGsmjshja8PDA9e16dGy1LAYbgrNcnAlNKvvMnGaK4Y6YRvtKfQgB6tCltp6GvcEH0eZMYNAMafoulwrWKkiIs+Q7RqGC7tOytKxRLybXt4Jf2iWOSvQjOgYLfXKbeUShn2LgmbZmlQ5asaCoHCYUehhvuDGgzr5mBgpBpBzwHgJPlsppdocUq7FvEg6yt24DiIMzlhGz/MTixR69N/Amft1GoF3SSpK9Qf1v+gO4+oI4e17RAC53/98m53CRmqLlKiSfI3xv65ZJr/c6FNgrQz7AwF3xcYN3lRbv1oGPGYJVsPZe/DLUO
 D1PMlBV4
 sljpQzrRqtNeuGK0e7gZQgS+qgd0ME+Hg9H1pbA53IeDjGYzrcla6kj8SqvqyREhASmPFLgwST4tlSN+/72qrxy4S6dllrIMCw5767AyTRh0AvIFVcYKS7dEwICCfROUjGwLUuDophPPEKtNfdgCxSC//Xx8/Qv8GKR9lBDJtsYpaBAM1lqOyjtAA7GwYN7JM2lcE5Z+9nF5WkZZ4cw5HmaFPy042UXyNcF1AkE+0ZE13Fgv5ODzRtgkAgbQdrwZwAmHUjVaBQ5iHaE6wV7fJ8qLAmSGqWwQtkC86ypvCeE4qyeHS8ULHFzphqiET6IzwcnWHenffj3vJrVwE99Qo0uPEVegpMMSa2L+/YXQnR8JuG8kxaFpnxeiUg4gIyFanxjLWoyDSiHQZV/I5Rh3naIrYcwVaYw02dRqmh2cDs225kOlpVvvR431xR1B04K7yNXcDv5mUFezn8/q7TrnmRbi9GnDL6nRcsh1q/dwhzaBZitSolycnRXS4kEFxkHjkugSf
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/13/26 17:56, Offihito wrote:
> map_anon_folio_pte_nopf() adds one reference for each additional page
> mapped. A single-page folio already has the one reference it needs, but
> folio_ref_add() still emits a locked add of zero on x86. Skip the add
> when the folio has only one page.
> 
> I compared the change against the base commit below on a Ryzen 5 7600
> using QEMU/KVM with 1 GiB RAM and two vCPUs pinned to separate cores.
> Each boot ran page_fault1_threads -t 2 -s 8 from will-it-scale 75f66e4.
> Both images used the same config and thp_anon=64K:never. The boot order
> was baseline/patched/patched/baseline, repeated twice.
> 
>   Pair       Baseline      Patched      Change
>     1       1,548,214    1,643,583       +6.2%
>     2       1,617,041    1,626,419       +0.6%
>     3       1,671,497    1,696,229       +1.5%
>     4       1,706,835    1,717,385       +0.6%
> 
> Throughput is base-page touches per second. The median increased by
> 1.6%. Earlier VM runs without per-vCPU pinning were inconclusive.
> These results cover the 4 KiB path in this guest. Bare metal and
> large-folio comparisons are still pending.
> 
> Signed-off-by: Offihito <gserdar734@gmail.com>
> ---
>  mm/memory.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/mm/memory.c b/mm/memory.c
> index 7d09749c2..e30698cc2 100644
> --- a/mm/memory.c
> +++ b/mm/memory.c
> @@ -5524,7 +5524,8 @@ void map_anon_folio_pte_nopf(struct folio *folio, pte_t *pte,
>  	if (uffd_wp)
>  		entry = pte_mkuffd(entry);
>  
> -	folio_ref_add(folio, nr_pages - 1);
> +	if (nr_pages > 1)
> +		folio_ref_add(folio, nr_pages - 1);

Thanks for the patch!

I'll be reworking the refcount handling here in the near future (hopefully for
7.6), so this intermediate change is not worth it.

-- 
Cheers,

David

