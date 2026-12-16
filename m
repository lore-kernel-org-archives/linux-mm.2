Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AA16B606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 08:32:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lRFawfYw
Received: by kanga.kvack.org (Postfix)
	id AE3416B00EF; Wed, 16 Dec 2026 03:32:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A93D06B05B1; Wed, 16 Dec 2026 03:32:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 982786B05B2; Wed, 16 Dec 2026 03:32:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 76BA66B00EF
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 03:32:24 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 013EAC094C
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 08:32:22 +0000 (UTC)
X-FDA: 85549179366.04.81341EF
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf13.hostedemail.com (Postfix) with ESMTP id 3700C20008
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 08:32:21 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lRFawfYw;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797409941;
	b=BzNaaLZGvES86TL54JBLS+iuuBi2xP2JWmTCtH2nfNImQsAA4vRkib0pwIi3ablHmBsjD9
	RcNDJ/m0x1SqHwwJ7WgblibUslEMKy3WgSg09whnVnmcFwRrkgTkw/CgUrmAezrqaxtvyI
	zkADaosYHs2ppDi/fWx6DKVYu9g9MNc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797409941;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PylQ34zPhu3vdSdgGIz1yoFuvbFdjaPjxm0YvOnkZrc=;
	b=yiaiTJIbR2ZpaI8ehsbkLic6rb3u/WiB83ftVB71wB+uBnsoo9OtLLVRMF8QtQ78Vmj3G7
	ibWaZNnJfkKUdtqNgTYOduBoxwsZUqSQb0hGI7DYuAYJvWd/zKu+xLecMqC3x9XSa/weYY
	1EykMhIjEOKr7ngpJy6wb4eJdQcbqB8=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lRFawfYw;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 114534088B;
	Wed, 16 Dec 2026 08:32:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E9B3B1F00936;
	Wed, 16 Dec 2026 08:32:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409939;
	bh=PylQ34zPhu3vdSdgGIz1yoFuvbFdjaPjxm0YvOnkZrc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=lRFawfYwjV4tv+A+0srH8lDImnsgzK7nKeiBCxClM0VagaEvW5UWi00HkWqktQ5oh
	 ilIybM0H+WE27Xq49sp4KK1KlnYjtxU5voO2H7IsKzz+GoZIrqRuGWocQ2WF4hCpOC
	 /SSkxZmi1EV2xZQE7N0Ljy3fPSIMYI7fw44ee39pHh4t406nucyxrYidtcrOuIxAC6
	 norTq7v9BiDbhX0zlazDFuJSz47lVaguuNqwLC7kzymRhkmSSxdQDcPzA5FEyQk4vi
	 o5cix0jmbyRjMQFtmg0eOw0a/UMVgACAT4gWICG4QfjUDLxyTpaJDqxQeNFY8wqSu9
	 lvTBk2ggb76uQ==
Message-ID: <4a7ff047-33f9-4892-b547-fca63cd94040@kernel.org>
Date: Wed, 16 Dec 2026 09:32:11 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] mm/hugetlb: don't map page cache folios beyond EOF
To: sashiko-reviews@lists.linux.dev, Muchun Song <muchun.song@linux.dev>,
 Oscar Salvador <osalvador@suse.de>, Andrew Morton
 <akpm@linux-foundation.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Rik van Riel <riel@surriel.com>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
 Jann Horn <jannh@google.com>, Lance Yang <lance.yang@linux.dev>
Cc: linux-mm@kvack.org, Chris Mason <mason@kernel.org>,
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>,
 David Carlier <devnexen@gmail.com>, Jin Huang <studyjinhuang@gmail.com>,
 Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>,
 Axel Rasmussen <axelrasmussen@google.com>
References: <20261214-hugetlb_private_truncate-v1-0-15536421e57f@kernel.org>
 <20261214-hugetlb_private_truncate-v1-3-15536421e57f@kernel.org>
 <sashiko-outbox-271431@kernel.org>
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
In-Reply-To: <sashiko-outbox-271431@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: hz3mx9b1bgn7iaeae9syrtihgx8zx83t
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 3700C20008
X-HE-Tag: 1797409941-266482
X-HE-Meta: U2FsdGVkX1/84HNNAMeEj80y6k6ZJaBzsjE1hjuELksPs+5WG/hXXDkWoewwPm7thl3WjlMMsiH/XMi6rndZXq+UYmu1jhtr1IvinWWpnO0kYq/qcyo2tVZ2o5Ddp8rJMD/mJ6ETE6ZkmNkayUNmnHAE6L92aRLfQD27lNRH3F8w9W25NpqsCZVlUb7clD40up7HCzlByKZirkMSCG7KsmG6OpBLs//djGu4sLZr2+ZsPAZb0rkhCoaY36voG1u5LedwPPl2EFH8x3lFlTPy8CzZr/ahEzllqxODwLwX413F2vQ8SDh+L4gp1VAmBSfT9ASkHBzQeLgfFTX2MpWipS8//3w0hhyNTUcz7JeJgdxWqZzaL5UEI071TR4yt7+r/USM2XZnSZG04RAz2fdvq7DPrfJXyPeNZIndJ52gUIv0635JBCx+UfWhgtpmFNhje2w89DSn952j0ilU3/uQSxB4+0yTFomziSCMAPTLPYvuEAoZd9nsrKJtk4cw1CGjCkj9gs1NRBAzKwXDWJ0lFSvs5B+uWi+Rm/qLQnbZwSZrN3VkGhRVLl4aNp4xRBgDQNf6c0BdyTDonYAMny0dXbaZlBsYnGdYUvJyTrZqzpgwfCfbrXaPiGngbOBCopF4uWmd+L6zVsHAA7bY4BcOrvP//64SaGO9hBWQM87+UdwMDiq3/mH0STu8chSic776NScczfe/8tgYnaXxoHTFmUQgFLC2aCVms+yg6kGex96H8ndAojdtXelD2SYQ90axeq0E2/fZcvW3bdvttmkOufzE5OCpfoSqSntDIH55sa/E9jcpPDGWjkVF5jPpcduxXq4FxHfELa7EslX4oRWc0XYVjwgjK+WdhKuwh1gGCvmKhOg/Zu4aeXpDFYsWfV3t3SQvS2SJ1EViwTX9G1kRUhL133Gy/Fmt5zsS0N57yRI3ZrrU95bslkUTX5LBPiYDpYAwXjn2wzIBJ9dB+o8
 3vg+/H1l
 y+5C1iDQXG8SrRxMLqfp/ZAsXz72K26sFg4eHJUoZNMPeeWN7HcO9OrMFmp98OeEQ0OaaeUJYiqk4BpIcA6KX9SOVhf/bFP+NkCOQTYOkoW8gYH72LmDMdv6Dj/dmWqkURbGEdRrTCE+hGciXFbDUMgwxBz+UY/yz+6dxKoaEd/KSzRPpNQ1GexhslyrGvX8vloost1lvm9XXrbIiAQGkfQfaB9KHHLyOKf9AcnxTmShwzfqH5jFuKzZIr4aQIGT+D4jazZDu3CDMRyLvAB4yT3wxYEjYvXbMMGATdS1EGsWwfn7uAm3L1FfLb1GnsLt7qgiXwKbxGbJ8K7uV7d6cOx1TlIrThd1TzITnO8LMQXLp+/U3J3wJcQBpuYTHyeQjhoc+q8tA0enGUsjW+RI+LeGd6DxV9XlnWFiZ+VB7L67rTAaex7L0vhOSqSsZnIYZ+cC0mTUdEun/rmxJLNQlIUv3WJOotYnZ3m/mbT79c4yXP2I4SvsvMAz0rAXKYvgbG+RQ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 21:17, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm/hugetlb: unnecessary invalidate_lock in shared
>   UFFDIO_CONTINUE
> --
> 
> commit e967d0284edbc788076c754bdd0090f6c98fb633
> Author: David Hildenbrand (Arm) <david@kernel.org>
> 
> mm/hugetlb: don't map page cache folios beyond EOF
> 
> This commit checks EOF after looking up page cache folios in
> hugetlb_no_page() and hugetlb_mfill_atomic_pte(), and acquires
> mapping->invalidate_lock in shared mode during UFFDIO_CONTINUE.
> 
>> diff --git a/mm/hugetlb.c b/mm/hugetlb.c
>> index 6eecafe953438..8f8397bde078b 100644
>> --- a/mm/hugetlb.c
>> +++ b/mm/hugetlb.c
> 
> [ ... ]
> 
>> @@ -6642,20 +6646,19 @@ int hugetlb_mfill_atomic_pte(pte_t *dst_pte,
>>  	pte_t dst_ptep;
>>  
>>  	/*
>> -	 * Check EOF and keep truncation out until we mapped the new folio or
>> +	 * Check EOF and keep truncation out until we mapped the folio or
>>  	 * installed the poison marker: truncation unmaps or removes it
>> -	 * afterwards.
>> +	 * afterwards. UFFDIO_CONTINUE checks EOF after looking up the folio.
>>  	 */
>> -	if (!is_continue) {
>> -		filemap_invalidate_lock_shared(mapping);
>> -		if (!hugetlb_pgoff_valid(mapping, idx, /* partial= */ false)) {
>> -			if (*foliop) {
>> -				folio_put(*foliop);
>> -				*foliop = NULL;
>> -			}
>> -			ret = -EFAULT;
>> -			goto out;
>> +	filemap_invalidate_lock_shared(mapping);
>> +	if (!is_continue &&
>> +	    !hugetlb_pgoff_valid(mapping, idx, /* partial= */ false)) {
>> +		if (*foliop) {
>> +			folio_put(*foliop);
>> +			*foliop = NULL;
>>  		}
>> +		ret = -EFAULT;
>> +		goto out;
>>  	}
> 
> [Severity: Medium]
> Does UFFDIO_CONTINUE need mapping->invalidate_lock for VM_MAYSHARE
> mappings?
> 
> mfill_atomic_hugetlb() calls hugetlb_mfill_atomic_pte() per hugepage.
> Taking mapping->invalidate_lock unconditionally bounces the shared inode
> lock cacheline across concurrent UFFDIO_CONTINUE callers and stalls them
> on unrelated offsets behind exclusive writers like hugetlbfs_punch_hole().
> 
> For VM_MAYSHARE mappings, hugetlb_wp() never CoWs an anonymous folio, and
> racing truncation unmaps the folio in remove_inode_single_folio() under
> the fault mutex and folio_lock(), which is why hugetlb_fault() skips
> invalidate_lock via hugetlb_private_invalidate_lock().
> 
> Guarding the lock with !is_continue || !(dst_vma->vm_flags & VM_MAYSHARE)
> would avoid the contention regression on shared UFFDIO_CONTINUE.

How about no.

-- 
Cheers,

David

