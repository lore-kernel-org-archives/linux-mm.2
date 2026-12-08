Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3EE3B606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 12:24:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ooUVkFGj
Received: by kanga.kvack.org (Postfix)
	id 317826B00EF; Tue,  8 Dec 2026 07:24:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2C5C86B05B0; Tue,  8 Dec 2026 07:24:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 190156B05B1; Tue,  8 Dec 2026 07:24:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D85886B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 07:24:06 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 70F56A8A6B
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 12:24:06 +0000 (UTC)
X-FDA: 85520732892.02.D23F91D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id A9CDF100008
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 12:24:04 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ooUVkFGj;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796732644;
	b=6iJBi1uW4gzvB+0flnVeckNyorTYgbqizF0NCdgwhrCTO2n/SU1BCRHe5qgz+FH+EDvXbK
	+Py2DgHaUU02VFHb4nP9Inn87+DyVtlsQ5FYgfXvkYUAhuJ7J8YD76erJs33HZ0KkwpxPX
	/clA6/lNCMMHyx5ZIh/yvRrLXAkIEU0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796732644;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Qzy46ssbyvBGny3nr9uwABrNLiWiEBdz+hUx/lcYfOo=;
	b=wouvJ2YLcIxK4Vx8OoLZ5Z7fB38sW5zWHluLxdnayiHOWvm5MVmuDb1cf/jA0gt252PeZ0
	3zYNFMWKr57GG2DzfzvMxudiJ6Umj61eaAXQtBjgegAu9udM1XaK/nxQZc83TgG9XWUFKm
	+oHE/KmMMwcyVcwTUBbp68OljcGu32I=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ooUVkFGj;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BFDDF44F6F;
	Tue,  8 Dec 2026 12:24:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41D021F0092B;
	Tue,  8 Dec 2026 12:23:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796732643;
	bh=Qzy46ssbyvBGny3nr9uwABrNLiWiEBdz+hUx/lcYfOo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ooUVkFGjQE5S3LoxLHy1fNqb+yg51LgQsbs52+scaJACiUCZQMb3tECClr56TPV6x
	 8mOrJsbk1yw7F5c44YCbKJFGjcunuEMzFuJZx+NvZF2Ol1ghYThEppfLxY4VuaE1zi
	 8fwsafn3Bf+dUomwqmk3p9XZXstcxd05R3W9hwPtPr48MNHQnK01DdLPiZBkwmeEej
	 8okI6qLPu15RlkwLHmcqOkfd6Bg94O1JXZPFCJWNwGvrdbJF1hRD+Q3rDNfY9zCGbW
	 k8dTBjab+qkmsIUN8/fhxAo7a3tzqRwR4aj9+kC98P8UgNvdZzqwSWtHUktgfBGzCr
	 dLgUsDLn/Os0g==
Message-ID: <89dd27c4-cdaa-4c3d-940b-09441e651884@kernel.org>
Date: Tue, 8 Dec 2026 13:23:46 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 10/35] mm/hugetlb: wait for deferred frees before
 failing an allocation
To: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Hongfu Li <lihongfu@kylinos.cn>,
 Jinmeng Zhou <jinmengzhou22@gmail.com>, Mina Almasry
 <almasrymina@google.com>, Davidlohr Bueso <dave@stgolabs.net>,
 Naoya Horiguchi <nao.horiguchi@gmail.com>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Mel Gorman <mgorman@suse.de>,
 Hugh Dickins <hughd@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Dave Airlie <airlied@redhat.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Andy Whitcroft <apw@canonical.com>,
 Roman Gushchin <roman.gushchin@linux.dev>, Barry Song <baohua@kernel.org>,
 Andrea Arcangeli <aarcange@redhat.com>, Lorenzo Stoakes <ljs@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Shakeel Butt
 <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>, Guillaume Morin <guillaume@morinfr.org>,
 Yang Shi <shy828301@gmail.com>, James Houghton <jthoughton@google.com>,
 Rik van Riel <riel@surriel.com>, Harry Yoo <harry@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Axel Rasmussen
 <axelrasmussen@google.com>, Peter Xu <peterx@redhat.com>,
 Sasha Levin <sashal@kernel.org>, Kiryl Shutsemau <kas@kernel.org>,
 Christian Brauner <brauner@kernel.org>,
 "Steven Rostedt (Google)" <rostedt@goodmis.org>,
 Hongbo Li <lihongbo22@huawei.com>, Gregory Price <gourry@gourry.net>,
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>,
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>,
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>,
 Alistair Popple <apopple@nvidia.com>, Andi Kleen <ak@linux.intel.com>,
 David Rientjes <rientjes@google.com>, Joern Engel <joern@lazybastard.org>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org,
 Gerd Hoffmann <kraxel@redhat.com>, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, Johannes Weiner <hannes@cmpxchg.org>,
 Chris Mason <mason@kernel.org>, Jiaqi Yan <jiaqiyan@google.com>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-10-9bbeabb555d2@kernel.org>
 <bc31ad1a-fe96-4a43-ae9b-42e2260da7d3@gmail.com>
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
In-Reply-To: <bc31ad1a-fe96-4a43-ae9b-42e2260da7d3@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: c46x7dsioa5yn5bu7cfp3dqkb44nftjq
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: A9CDF100008
X-HE-Tag: 1796732644-719337
X-HE-Meta: U2FsdGVkX1+lIRJtZjp2YqOTPUgd8qflxP9PaEztGwgM1bptUDnmrdwtGsJln0QAkskpGiIAs86Db8+WkPvL3pozYofEL7bDxfqjIoYexYrhpTrMrFwCGAzhZyr760OLncQfRivD6CnMm4N5xBdXk93Zt3n5SnLSFCzVUkW1Hd9apB6V8VU6iVjbd+IpAVL+4osFJbNO2nG8ouhvtcpFHfhvVV/vI+PCo3JUGSD9ToeIKiHENfcK5QEUzrDBRDbQ9tp6HreU8h+3q1A9B9oou9vT1JOp3oEMw8Cp9oRbxg9AXfmpmKV8cKuYbfX/CUcSiXgGKNUiUp7HLQ1ePS4P5NlLvetrXy2o/8yLykc6OhhICxdM6yO//zt/eHnIaa6EBR8iEzxeV9o87VcgBE5Fpo4BVwM9IV/A8ZyYAorv/DC/3iMbQ4yBdXDXEt8rFkBboMmYPf5EHwAFzGrvCHSk3wFFG6Rq+Dp6eJmnrDfpCr3cG6Naz92Y179o7scV1YD1AyWBHttmcFtMomgs57d7uOwFMElTD112Huh5bFzMBMSqYzwm2v18o1bDaUzEcpXcvMS9vRDpUkP2bxADPxcFksqyki2LHMQx+lrQB6VlBH4nj4Cu5xJ6JuEPbLs8OpP1ikKFpmfwi7R5AiKN2IECe7v1388+7yhUzPaegU2w6T4zsPg2bwmx7/x8muaWHlCPtld+OqwA8RCXnp5qTZ33+JWJ8iWgbaUX50KGf8MieZ4gfKshzGd+g5lmTgU8wniY3SGuwC0RLKM3P2R5nPlDIU3tBp7ERlN0P5q8TDMbBSq9QAWmWrzfzTEJSR7q/iCVePldMIKmz0ELQeINgvUTIx0NvVn2PS3pj5aHLfmD1pYskHlG2ok3LFLTic/lkuSb9F7Io4fA2u6uIEc8DBeLIrpbL8u8uiqfbx6Gh6OlizFQcxtulHoSHKvSH0vd3BbVfSP/3Mc9I2QPx8qzqUH
 3WAuqWwD
 sG5PA+5kSGSbf6iwNAXW8dSXuUUAM/k5Dtsrgw+drws3Pi5gUvSw8U/Iu88EiGGr1AKg8N0w0NzBbdmDNYoL+D0YbA/+rNcmlFNfpiSrAQEU3pH/icO5H0SNFhrNcHCvEcomwZoMsQccOw1yut5s1bJkYvVVB/Hgsdo0E7Ado1Qm4Jx1p1xiKTIuSOVyj9YKmnTvFuazI6/a6GeqIbp40G7frbNICfM23aMfcnF0TZ9qVIqZqbXKyxxg8EVXyB58HOvqDkg2UmBI81iXG/zHcS4yfnEnYxIsPrhvyF/RnOG0jse8dXE+npeivDoDohw/9LPTkAe+OjB0vtN22YGDNtM3MmQ6d0BGF74XcDu+0BXfKaAX7Kc3fjHgjqKnc6VnPS1V8B3fzeWorO08aCvAI59anhAw0Ef5+xQ/GuNzZ4r1EA8BFxrj3dFaBS9qARGV7jAvfJv2FHhVszkWSIpdwBxiwVXtA5yZVluPxyipFVdEbHM9ueWCcQAqf6gvMPzWFKaTpCVHYxYwBI8zzSngxm3p3TVhGvauxokPStzUmU6K6hd5CUB4q+P4MFRDKMFwL+rGSJSrfAV8aYfGQLAatCcdygCptbCC0py9B
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/4/26 11:50, Jose A. Perez de Azpillaga wrote:
> On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
>> With optimized vmemmap, we defer freeing surplus folios to a workqueue,
>> which restores the vmemmap and frees the folio, or adds it back to the
>> pool if restoring the vmemmap fails.
>>
>> However, until the worker has run, the memory is neither in the buddy nor
>> in the pool.
>>
>> Consequently, a task that unmaps surplus folios and immediately faults
>> in new ones can get SIGBUS.
>>
>> Reproduced by artificially delaying the worker, filling memory with
>> surplus folios, unmapping one and touching a new one: the task gets
>> SIGBUS.
>>
>> Let's fix it by waiting for deferred frees and retrying once if an
>> allocation fails while frees are pending.
>>
>> This has low urgency, as it requires overcommitting surplus folios under
>> memory pressure. No need to CC stable.
>>
>> Fixes: b65d4adbc0f0 ("mm: hugetlb: defer freeing of HugeTLB pages")
>> Reported-by: Chris Mason <mason@kernel.org>
>> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> 
> with sashiko's WQ_MEM_RECLAIM point addressed feel free to add:
> 
> Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
> 

I think I'll drop this for now. Looked simpler than it actually is. And unless
we hit this in practice, we probably don't care.

-- 
Cheers,

David

