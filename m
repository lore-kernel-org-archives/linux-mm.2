Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 87538606A321
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 16:17:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hssje8Ex
Received: by kanga.kvack.org (Postfix)
	id A858F6B00EF; Tue, 15 Dec 2026 11:17:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A5D976B05B1; Tue, 15 Dec 2026 11:17:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 973746B05B4; Tue, 15 Dec 2026 11:17:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 6D9326B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:17:03 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id ED80F4078A
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 16:17:02 +0000 (UTC)
X-FDA: 85546721484.13.61B1BB2
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id 2204EC0008
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 16:17:00 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hssje8Ex;
	spf=pass (imf22.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797351421;
	b=HIlG2GE5sSEO7+I5h82Sd+9p5w6DWAZbyt3W+xiZeL2wvCIRvOO2mtKlIr2RNevW1It0GP
	Fu37cGbHBaYpZifqdeHNe4gGvj6vnsQ2ErVP49PlAsOWdgxKUP6IqIWJsXD8VOJIT6e83Y
	n0aZZuSpGqS8VNnDTH+Vg1nbPWqbGEI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797351421;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=d8Z1P7QaOR3lAa0hucdAS71Gi5evrg8IIoTn41zo2fM=;
	b=mtcKuF0MoboBa6VRVQcAb3mMBvTD7LGubYetkb/vtF18vnvD4wjpNmOkTnopoCxVFeYPdj
	QG0jkh5cXT8+o1HBA2I70gvACFMT5aA82zDZ1tQrPdV4jh4oD+RhbBmYjnNn6vUVbHW/SY
	HJVmb5cxWpPIITxRoKFd/5abPVB7zKU=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hssje8Ex;
	spf=pass (imf22.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 43BE2441BB;
	Tue, 15 Dec 2026 16:17:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB3F71F00936;
	Tue, 15 Dec 2026 16:16:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797351420;
	bh=d8Z1P7QaOR3lAa0hucdAS71Gi5evrg8IIoTn41zo2fM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=hssje8ExDH3uArgyJCdM46EQ3uZZnQPeY04+q7ixHef5A19+T/bbNkFO+wFLgabzH
	 oCWOLOW1KSkB7EIU8N16UdLgFSyjNwBbiJzFkKE9FuEycq5IzZ+FdEXtcFWaEAAmfA
	 Y/aqJEAG0lowTVnMkHWB/cr4QKnbScPZ/pCV0omZ9fNWbaDMkKl2Q0QzkGk/c0z+XI
	 xA/w2N2DsVu6R/X4Fvp3NdJO9P8B5yc03Fr6tdmN1XVUnyZQi4w6aTAhRqK/ZGqjhf
	 OY4SvtGtkoh4nS7V8qpk+BDZWdx2a5JNESesNfL1WYDWFaTH8DYx5ebBa6Qt6pFQTd
	 NijRmh+jJZadQ==
Message-ID: <d999424a-e923-4284-90a0-977fd0e8d9a8@kernel.org>
Date: Tue, 15 Dec 2026 17:16:50 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/4] mm/mlock: don't mlock ZONE_DEVICE folios
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Suren Baghdasaryan
 <surenb@google.com>, Shakeel Butt <shakeel.butt@linux.dev>,
 Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>,
 Hugh Dickins <hughd@google.com>, =?UTF-8?B?SsOpcsO0bWUgR2xpc3Nl?=
 <jglisse@redhat.com>, Felix Kuehling <Felix.Kuehling@amd.com>,
 Alex Sierra <alex.sierra@amd.com>, Alistair Popple <apopple@nvidia.com>,
 SJ Park <sj@kernel.org>, Chris Mason <mason@kernel.org>,
 Josef Bacik <josef@toxicpanda.com>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org
References: <20261215-some-more-ai-fixes-v1-0-e6449ef993cc@kernel.org>
 <20261215-some-more-ai-fixes-v1-2-e6449ef993cc@kernel.org>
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
In-Reply-To: <20261215-some-more-ai-fixes-v1-2-e6449ef993cc@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 2204EC0008
X-Rspam-User:
X-Stat-Signature: 5mnr49ucjcppgsuszigiyuyxb3xxrbo5
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797351420-683596
X-HE-Meta: U2FsdGVkX18Yw9x6EyoVSAdvLTYiwYBzom6jTanO/tBSDe8brLb7h0jey9Ph+/rknj2FPj8pHutCZ6A5DAo1A2o3g27LHtX5ybuDdFO1nZiOj+43vWYWem4AXodEnWyDJ+Sv68/z62f5e3Ra/inXxTK8KqlZeVIIjlTeq4i0liLZlbZypNdGcWrgmrx+GNnlu2nI4OO02fdKQNzXCTHZ4U2p0fiGVoEs4S1vxW+wBKUYQt77LjSGOGCbDXm4C48d1PHOiK9jDZN6IwDEUhRxLJfwkQn9isAyBQIyDH/Qt2bSkHCUNciVqwpWpGI1wBygNMmK0plQhiZbtFxgxAPEbaPHM7nNPWnlxrbWP0A3QK/Are03bLNl/kYeoxPqwa9jlvGn1Nsm8Wj07QYDy0npji/VzX+7O1WE+nWymiN9UYwB072Y8jNgUUMhBk12Hrwq/4gCtGE/paeW3LtQFVSJnlav1vUYYHmsPPCOQnWKxR7AgxQOWsTrW9gYwKddZtj88KHBO7E8Sxac6OIxhhapgp6alUWQhxsrPk0wAxAvauAA/+GgSDcw8IH1j0JEoe5k31PEsp+ODHzL1BXw2jq1hYqO0TVRCLmJQB5QxjmNFR/P4UMA05YV+tNkTbpqO/GEeoUm2uM29VPz4K2xLtzq1Hj2KC56r+8cf6REudusk7/hOq8F0gKzeif5kortaa3A68UD5wxM9WiyrWYYg36TzwcieFMpM1FfMsUbvFgWv1blJgUCcpMZ9ctNIoocSSnpi3ZvA5AVy8um0HV/yv/2dPm+pDSmBNP4FxlOu+j29If7jQoERQnmsRTkRv441iw3LVTFMddHTOaP6U8uD26Wgro5SXaJejp5euee3PTUj4njq+C3JNXK0LF/gnkDghHw50Ai0KeJHvCKRdDa2G8F2DkLiofmdr0P6MiyT7qPE0DiZ7HqRwqrpaRAb76b3T/1FADoBdW3kbON/Y7eegq
 /98tj9v1
 C+T5tr1s1pqw4By76V5lFB4bDQMPxuahGRBHPoyoQjwregrJjmC/8gQpplBwgDF1YGughLfmIQ6i6t8HIUJet/M5+nGc438OQK+RgY/3YyomvC03SSxxiMaXLJEili6VaZgEWPuHr3t0tAhhjDjIJHCH8h0IngFK+7kN14LTWDxCQapLhI1Q4vV/fIIPZiJ/oAWxog1Q+uzs/QH82O+j0JW6q+z0cMA8a0/Sy/tb+15RfA31J05RtPrkeaww9CuSDkFU7exylCXBEpzmetPL7SaljBZI74atrsBDo4vpEywoCQJUcAAbZ/v7PsN/dx/xtq75JiaVUzU5w0zI/3H7JU9jAwjgXs4cfrihYIFjQaN16YzUe2JWSB7WWGWEJJsxhetS1xru4OvjTF3g0lZL+juWj4dHdJ6KxUcB+auTd5LUKDf5WXNKO+lNTp+D9SEKP+tRAv0J1hALDVcKAPM3v8/caxI5+ZwN8umtZIySri+sUj4/sj2Cn8yY5gOB2magi9QmdocjNE8Ej4LI6cyEAZ2a70s0id6sb2Si/C0RJGxg8tR8AjZdcfi3xPA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 16:47, Lorenzo Stoakes (ARM) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> mlock_pte_range() skips device-private entries and ZONE_DEVICE folios
> for both mlock() and munlock(), but mlock_vma_folio() only checks
> VMA_LOCKED_BIT.
> 
> So when a folio in an mlocked VMA is migrated to device memory,
> remove_migration_pte() mlocks the device folio via rmap and nothing ever
> munlocks it, leaving NR_MLOCK too high.
> 
> Fix this by skipping ZONE_DEVICE folios in mlock_vma_folio() too.
> 
> Fixes: a5430dda8a3a ("mm/migrate: support un-addressable ZONE_DEVICE page in migration")
> Fixes: 3218f8712d6b ("mm: handling Non-LRU pages returned by vm_normal_pages")
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ ljs: drop documentation change, trim commit message ]
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> ---
>  mm/internal.h | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/mm/internal.h b/mm/internal.h
> index 7f360bb2b6ab..823b35ab638c 100644
> --- a/mm/internal.h
> +++ b/mm/internal.h
> @@ -1008,7 +1008,8 @@ void mlock_folio(struct folio *folio);
>  static inline void mlock_vma_folio(struct folio *folio,
>  				struct vm_area_struct *vma)
>  {
> -	if (vma_test(vma, VMA_LOCKED_BIT))
> +	/* As with mlock_pte_range(), ZONE_DEVICE folios are never mlocked. */
> +	if (vma_test(vma, VMA_LOCKED_BIT) && !folio_is_zone_device(folio))
>  		mlock_folio(folio);
>  }
>  
> 

Nice, I was just trying to write the same thing working on a weird sashiko report.

Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>

-- 
Cheers,

David

