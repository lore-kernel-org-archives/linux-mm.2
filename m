Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 58A4E606A33D
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 11:04:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KsAxvsL9
Received: by kanga.kvack.org (Postfix)
	id 7F3976B05B4; Mon, 30 Nov 2026 06:04:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7A4266B05B6; Mon, 30 Nov 2026 06:04:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 692346B05B8; Mon, 30 Nov 2026 06:04:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 373266B05B4
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 06:04:58 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id B0A78A8741
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 11:04:57 +0000 (UTC)
X-FDA: 85491503034.23.D464A37
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf01.hostedemail.com (Postfix) with ESMTP id EDD7740011
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 11:04:55 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KsAxvsL9;
	spf=pass (imf01.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796036696;
	b=zLI2teeMUYmtSa8Z5iVn5Uc3yJH7mgoyewost+Wittj7CJyARApBxS1s7+RSaxqAZeBLxD
	6K1SRtHyfW/A26CNCWgC+wV4eMnizDFd+RpY31KHzUdDRb7VqFZj+7rHZP/Putp+6EdmzQ
	LO0IAdnptXfCw4+T/VOIBnpkV0EsVSk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796036696;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NhKrQau7iMfEyTphI7b2bspA6nwlbp5Cg5Xb+Z53DAc=;
	b=RIeoDmVvtRRPb1zUWSoPBqYKkrqWWnMazaQqVbEtLxp1PbbROjfX++7J5W251IZTFSeie6
	hRb+VnVzVq/NUQSDmFi94FRW3/3zrUWA/BdBK3Kw0O2H9qfX1nCuNSOt16vEfBr0SejGRp
	xtKVsKwpDeT5bKz8d1oP97B/S+33JuE=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KsAxvsL9;
	spf=pass (imf01.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8A775605E7;
	Mon, 30 Nov 2026 11:04:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C25D31F00896;
	Mon, 30 Nov 2026 11:04:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796036695;
	bh=NhKrQau7iMfEyTphI7b2bspA6nwlbp5Cg5Xb+Z53DAc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=KsAxvsL9DlUO8LZDRcmwxaYv3OuhyKgcOI9mTsULQyflBnN8jnchyUsjRE6h5jpbJ
	 AnxoKW45/bGbwxof/EqKi2yaOLSyC38nubbOGvITVZ8OATWaXCCO2dLSUtg2RGr3Nh
	 csFee31sz4IuFHe+i+BIiJa0smarNV7AcLIvRL0e7BWxJwV5PDDsqJAAkLFoW9DNC9
	 uni3mQTAxPq0BnAK6gfESCXWWXpDdk9t8YOW5b332VLuOiIxz5S4/jNWF9a+I4Q+iL
	 Sw4B0PdkxasSoshmZrLKpBTLwU5Mnu3x2BgPFLdqrbkVTFS5iHn374SqExPfKpfuzI
	 jGjYzYb1lcKVQ==
Message-ID: <957202f6-f0f1-4855-8a7f-7e554abacccc@kernel.org>
Date: Mon, 30 Nov 2026 12:04:35 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 00/21] mm/hugetlb: various fixes (2)
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 Jinmeng Zhou <jinmengzhou22@gmail.com>, Hongfu Li <lihongfu@kylinos.cn>,
 Andrea Arcangeli <aarcange@redhat.com>,
 Mike Kravetz <mike.kravetz@oracle.com>,
 Naoya Horiguchi <nao.horiguchi@gmail.com>, Hugh Dickins <hughd@google.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>, Dave Airlie
 <airlied@redhat.com>, Vivek Kasireddy <vivek.kasireddy@intel.com>,
 Gerd Hoffmann <kraxel@redhat.com>, Mike Rapoport <rppt@kernel.org>,
 Mel Gorman <mel@csn.ul.ie>, Dave McCracken <dave.mccracken@oracle.com>,
 Andy Whitcroft <apw@shadowen.org>, Adam Litke <agl@us.ibm.com>,
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>,
 Lance Yang <lance.yang@linux.dev>, James Houghton <jthoughton@google.com>,
 Yang Shi <shy828301@gmail.com>, Suren Baghdasaryan <surenb@google.com>,
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>,
 Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>,
 Ying Huang <ying.huang@linux.alibaba.com>,
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>,
 Alistair Popple <apopple@nvidia.com>, Wanpeng Li
 <liwanp@linux.vnet.ibm.com>, Andi Kleen <ak@linux.intel.com>,
 Kenneth W Chen <kenneth.w.chen@intel.com>, Hugh Dickins <hugh@veritas.com>,
 Michal Hocko <mhocko@suse.com>, David Rientjes <rientjes@google.com>,
 Joern Engel <joern@logfs.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Michal Hocko <mhocko@suse.cz>,
 "Aneesh Kumar K.V" <aneesh.kumar@linux.vnet.ibm.com>,
 KAMEZAWA Hiroyuki <kamezawa.hiroyu@jp.fujitsu.com>,
 "Kirill A. Shutemov" <kirill@shutemov.name>,
 Sasha Levin <sasha.levin@oracle.com>, Guillaume Morin
 <guillaume@morinfr.org>, Wanpeng Li <liwp.linux@gmail.com>,
 linux-mm@kvack.org, Jason Gunthorpe <jgg@ziepe.ca>,
 linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 Andrew Morton <akpm@osdl.org>, linux-doc@vger.kernel.org,
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
References: <20261125-hugetlb_fixes_2-v1-0-db27fd2f71a8@kernel.org>
 <20261129185204.20f65fa57874e1243cddff42@linux-foundation.org>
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
In-Reply-To: <20261129185204.20f65fa57874e1243cddff42@linux-foundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: EDD7740011
X-Rspam-User:
X-Stat-Signature: k616n1yb8puhcsh5oredeg4e1grq67qc
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796036695-550708
X-HE-Meta: U2FsdGVkX186m4Kipfo6xGjrAimjwRsMnA3OWqgZkKxaeftumkRlTGHSzS/p3+sbMabEk/Ziylz5bXxHiDTHGRm3bj4N3FT1xKhvUcHlZDP/MrUpon/f6uAqqKEH1qa2/jJQ9NKOIk3DsiiMtNhWrrmFFzZmdQyCrdMw3tYXCUZ/EXj0/EUGXO9jJDUvDe89yDViR7uvofN0Lw52qQF5oZQ4ltV4nNpJpIttWeWI3lmxI0WKL7lQW8xy5HSaVNJJWXlvXL6/DPIAYt3/Cpq4Zta4kFtK7n8qXYhwvuBkEXKdS/ZFTi003kG0vqhzuVenxsUOv6lwKaH/XQs8Icrh8eG/vGMbilJhC4xCimua26Cr5+G52s4y3nebhmQMeQS2vvFSCc8LSVSK9iXpd7mYjJs+b+/iUc31tVMnbq5uo88MiJ3HaLdleNeXhkSlv9nnvEce40JsACSRDEE1YvypneGY92doQwkFs5wDudv0TLRy07Rq7YEzwxcXFBJnFDkZLjy3NPFbW3CfJkyyWz6ZG91/hnX9+vRJNq50ey2NwvsdU6uClryHU4M3PVYOb/S8USP7TrNb/PSG+3ziM3+DaYMt01gL3L27l2VDlm1S/Lj7LmlVOBqeq1HVzU9nGdhyw+m4H+EjBPSQuOB/Fe6DJVA+lMOseH0NfdVvV8iTgkrg+2J7S3xmf/7K6VN6rsceRYxcbrvQ6lkc74sSuJEXb/GrOR//ee3Tm2GI4RnRPrrq6vDxJUnTxE3tK21s4lLomd89Vdj1P63PsyE6b+0RYziGOEZ2mpXzj2qJs1AkrmP4g6woa189e+uiaY5MKCyhFuyNg9hofOnHm9G04rc0+rbeqT3dSYzDr8/L8dw5Doa4JXLoa14/s4mAbToX4zuYR6fq5jI+IYL/QU9eAieIY7IyeICVDFSOV2xJQfMf2zLDzNQlTlFm6imYHoSfcilus24jdHX9d4h7AR7P3Pm
 1abg0VjV
 JKTo4+zFCiO6qMsygda3NdxgoVYtvvV5WD+lF1uNAivIgGXzD7VVRTfMKnmfw127hm1AP5KWwVcyhxOyfk3CKTI3RXz1XvMwzv4obSDNOw1OG6yvLeDCqP29llohnH3bQwE1UZk510lRU5aPDFzSzjN6orhj4gcsCFuu5NJBlJ3vseI3RxpwM+CwI7qht1oq8COIkn0Ft4aTEcxOyg+3u9ehmlQ893RZ/wUjCLVLxMZzSGQqXCGIG2dvdA7wF42iemhq6nQQTq3Kbp0bwZiSyhTipwWSkMDTeVOWrc73p9LFyhsW2iP31DlRta0b1QRRUsh1z40n6C/0ymm/SRNMMemA81QKbgbirGnG2FpZcbNR0anA2uacH/dontqHEAEG7PZFqMR3vJlCcMTIWekj9LwDukEpNfG6svecjfnxvPOBmMIE63BC6tWdAPDziXScrIMAuy7gv81WSwa6iFLNZhpu4bE3ofvDjA6GBSFpoDBr45lOULFlXzRfnlROeITpzkG9559FrGR8kG8RVKGTphcN2hLCxjKZiIBL1Go12UizOvbj1W23/PVopZjkw3VbDwuUTaZBOcxP5ETA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 03:52, Andrew Morton wrote:
> On Wed, 25 Nov 2026 23:32:58 +0100 "David Hildenbrand (Arm)" <david@kernel.org> wrote:
> 
>> Hi,
>>
>> some more hugetlb fixes,
> 
> What's a "fix"?

Fixes only come in bulk nowadays ;)

> 
>> this time not as horrible and confusing stuff as
>> last time:
>>
>>  - Patch #1: a hotfix for v7.4
>>  - Patch #2 - #18: a bunch of non-urgent fixes
>>  - Patch #19 - #20: two related improvements
>>  - Patch #21: an RFC for a hugetlb cgroup fix
> 
> I queued #1 as a 7.4-rcX hotfix and presented the rest as a 20 patch
> next-merge-window thing.

Ack, that's what I had in mind.

> 
>> I think patch #21 is the right thing to do, but I am not really a cgroup
>> expert.
> 
> I added a note-to-self to ping cgroup peeps.

Pinged off-list just now as well.

We should drop the RFC label in the unlikely scenario that this doesn't need a
resend.

> 
>> Patch #19 deserves a closer look from our VMA locking experts :)
> 
> you know who you are.  Added a note for this also.

Also pinged some off-list.

Thanks!

-- 
Cheers,

David

