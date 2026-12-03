Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6620C606A32C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 12:37:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ji6QtGd+
Received: by kanga.kvack.org (Postfix)
	id 0F6F06B00EF; Thu,  3 Dec 2026 07:37:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0A8586B05B1; Thu,  3 Dec 2026 07:37:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EB2C76B05B3; Thu,  3 Dec 2026 07:37:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C29D66B00EF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 07:37:17 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 55EB1403A6
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:37:17 +0000 (UTC)
X-FDA: 85502622114.14.3AA5D7D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id 888EA40007
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:37:15 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ji6QtGd+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796301435;
	b=UZdYBLh9vyNA4H9YsR2ETctLZoMk1H/pawktVxOfFzaTeN2HXt+4Srib2jcU7UuZ04EnXb
	cRr6BbuxUPyAjowCx9PoT01r3VsSe3NYkEofZ22tbBWh/b3jNBiTPLKxnecxjEdrx5mwDu
	dy9cfhNpm97c5488HUc2AxEZnAnihOY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796301435;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AHC2yD8sfJWR1XfldPPxn9AVl8ttXvEwc1kQ0/V5i5Q=;
	b=c+nAhYPkrhgXSlM+y6kjvi6nxy6n3Hu5NAepAnQw5PYTLgi6Jl1T2Z/QZ2VccCSDz7xKNe
	05wQkfYrkXcxZ2+nmVIM2FPEZ7AtfUbhCwyk2hFquNfFZSSl6z3SxwED1/pOohQ27Hnxmh
	3pfQhXq2Uy3F1GNcoX24sB/LCxJQi1I=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ji6QtGd+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1AF4B6242B;
	Thu,  3 Dec 2026 12:37:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83B961F00893;
	Thu,  3 Dec 2026 12:36:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796301434;
	bh=AHC2yD8sfJWR1XfldPPxn9AVl8ttXvEwc1kQ0/V5i5Q=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ji6QtGd+xy1cBoWCaLsc1sI0fe+fHCpqU+lMYzFIl2KRr/CoCqcJOPCfn7Bb3NVIT
	 v7erjE1oHiSUyGCAojegvwFr9Vh4fBOgwzhKrcv3L2ex4BEOj5c6hL+vu0H/ZS0CRU
	 7IFwyTS7ibXLV6luRW5Yz2kJT3x8bMoPwFWF2bFOO+ln9rPirHqIJrfQ4ieiSMcQb7
	 Ch0ViDJ6R5xeedmXPRLvl67Cid1/kbk3ENItiF1BSK0S4dBb/F1Z6lgnvSAcsCb0gI
	 RxhkvTltuwm0zE5CRRYDuKl9ci0PSuPS4rQ7gR+fA0t0C+r4G1w6mY5MRgVePz+L4o
	 VuFZP9h2s289Q==
Message-ID: <dca1acb0-df43-49ba-a0f3-f65b674bb8fd@kernel.org>
Date: Thu, 3 Dec 2026 13:36:48 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 29/32] mm/ksm: use a migration counter to detect KSM folio
 migration
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: Hugh Dickins <hughd@google.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>,
 Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>,
 Kiryl Shutsemau <kas@kernel.org>, Manfred Spraul <manfred@colorfullife.com>,
 Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>,
 Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>,
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>,
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>,
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>,
 Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>,
 David Stevens <stevensd@chromium.org>,
 Kefeng Wang <wangkefeng.wang@huawei.com>, Alex Williamson
 <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>,
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>,
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>,
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>,
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>,
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Dave Airlie
 <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Ying Huang <ying.huang@linux.alibaba.com>,
 Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>,
 James Bottomley <James.Bottomley@HansenPartnership.com>,
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>,
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>,
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>,
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>,
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>,
 Christoph Lameter <cl@gentwo.org>, Roman Gushchin
 <roman.gushchin@linux.dev>, Sebastian Andrzej Siewior
 <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>,
 Steven Rostedt <rostedt@goodmis.org>, Alexei Starovoitov <ast@kernel.org>,
 Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>,
 Shivank Garg <shivankg@amd.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-cxl@vger.kernel.org, linux-rt-devel@lists.linux.dev,
 SJ Park <sj@kernel.org>, Chris Mason <mason@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-29-f66094116801@kernel.org>
 <179627564549.2841792.13187972375134523049.b4-reply@b4>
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
In-Reply-To: <179627564549.2841792.13187972375134523049.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: gszcjsmpchk1js6ww35gqi6uzq4os7dn
X-Rspamd-Queue-Id: 888EA40007
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796301435-524647
X-HE-Meta: U2FsdGVkX1+vw18LKNewysDoMcbx8DhMLLp1ZznHMhBXI7jwFmJDl4zSfrZfkdV9D8UNMBhUjGuY3Rf9/p17y4FPdktlwCvlEGg9AZv7wAvMZuiK7lVhbTJKzpgESPkIXp4hqzIVsi4qH5JNQPdGnA+8SnXiHiz/09VJgPEB0h9LfhGZoYllXT/UOSHfmAovjB3TS3a6iHQ1hLNU3F0MhEC7+//WnFlUw9FHQl1MtTzJCu78aC+sXsPPSQLDu/YvOP2/ajjsi3oW6gE2vxb4tCDvuSqHUszYCgaCXSxVxbgcl14a0IM1mDEhN3vsJSjT4NI20T9JdEf1wx8jvnFNVRf71q4QtJuNwTBSxjenUrienEd+8fe1AoNn2BOW/r3reu4Jn3qGAR6oAr+i8yBYUUSX3eYvtraZO43+5QEdrjmuT/MiKc3PLMrbIUhHjQAR7Lyf22GqBmdd6ZkKEssKDUKJxXn86JfC3SW8o5alAaeun3LV6ovbLFr/1Fx4pJA4HFpLq5B9hmfC6RVRPQN9Unlf0GKlZ69bEl+CWEDR3ezNXgs1moHJtoSHzdwVUS6QMZDtmIZ0KXooW0umEYcwU2oR/dPATp6/Xv5FhMOHz4TwyrHe0Nw6zCXMTo4SZgprXNzg9wlxB+pSo8cJjpt6eOeyif1KQl+Yv8FpC1BbebWi//8CZvDWinjLt3nPv658sBIJ7VZOMP2fAA3Fb16IH1S7UDf3FpMV8ocgc7sbSi0aQ3w/jvogLjmGawDA4jV3XNUKuj/dNWPh82ptv47wFWgGlmHOQPwKhdncbmkjxJnJsuePsQAz8DebMc6GVt/CVQZVLsgXbYKcxRHpdT0unSUzch/e0e2lzhVteHWN+n7rFl5m/lVNSSOgoznHJtLll3XUKeG0PlEHWi/587hsB6oYfQV+6530HM7Ve2Q5+PY94sxZweWA4PuS0AFsVZoWZHOVmttR3WwyxC7571Z
 cueT1zjR
 xZ+pRnQy1NUkGzO5HKIpwkW3gtZOz7j9ORIyWEVsmSEW2hZNRdq6WlKxeDiF/RGT1ltCD8thbb0w95+nM27cmXg+PRB96Q/3efGQNKYAFpwFDXHXyQgMkTQY0IaTZ0cc6bRjI1A7LTUGKOwRHWeLjQwS5SNb4GWcB1uoCVh9Gh2ixldQjf1Sz1gR2ycGlVkVkOw6q8aFwODTnb270stiDvr28v6TH4rhuiWqYP7dlbyYG4MgUKnH5d53lP0X5RENbb+hn1fqmlYef4w1m0+DvoGlzdWqy7k8Tq7jnrjy+Z3+0JdOqAgl0wuA2rwjGXOusNeGchte99gJxaGXWg0OzAc0wGgPhNMdtBMebSWM7R+yHe6Aghnto0crdTOCyww0zL2jlCq8SFjKsEWgWNp6iUdaSAzY3RHj9enBSgBapAE3+8jEcJ3SlaAK8M+boqh0/PouwZNnPqjwhKmWfVGF8VR3I5N2Kmxr4s7m9iqlbK1o8DaAHXAU/WuyM737zfjXaRYxMz7qnNNirodOfRe0HEKdHHVUQYmC/HM0kGzPEG0NqbbsCS/5m6XRtEdhuhZtoB7s7N6IlAPHUrU4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 06:27, Gregory Price (Meta) wrote:
> On 2026-11-29 11:07 +0100, David Hildenbrand (Arm) wrote:
>> ksm_get_folio() holds no reference on the folio referenced by
>> stable_node->kpfn. If the folio at stable_node->kpfn is no longer our KSM
>> folio, it was either freed or migrated. When freed, we can drop the
>> stable node; when migrated, we have to look again for the migrated
>> folio.
>>
>> However, a second migration might have migrated the KSM folio back to
>> the very same page in the meantime: stable_node->kpfn would be
>> effectively unchanged and the KSM folio is still alive.
>>
>> Consequently, we might remove the stable node of a KSM folio that is
>> still mapped, resulting in a use-after-free of the stable node, for
>> example, in rmap_walk_ksm().
>>
>> Let's fix it by storing a migration counter in the upper bits of
>> stable_node->kpfn, incremented on each migration of the KSM folio. The
>> existing check whether the value changed will then also detect a KSM
>> folio that migrated back, and a freed KSM folio will still be detected
>> as such.
>>
>> As a pfn never needs more than 64 - PAGE_SHIFT bits, convert
>> stable_node->kpfn to a u64, and use the remaining PAGE_SHIFT bits (at
>> least 12) for the counter. A wrap-around would require 4096 migrations
>> of the KSM folio while ksmd is between two reads in ksm_get_folio():
>> not relevant in practice, because even two migrations back and forth
>> would be hard to hit.
>>
>> This change doesn't grow the size of a stable node on 64-bit, which is
>> what we care about. We don't care about 32-bit and likely we should make
>> KSM 64-bit-only soon.
>>
>> Note that on 32-bit, the pfn will always reside in the lower 32 bits,
>> and every update changes the upper 32 bits, which hold the counter. So
>> even if we read a value torn by a concurrent update (2x32-bit accesses),
>> the pfn will be valid, and due to the existing barriers, the value
>> cannot look unchanged after a migration.
>>
>> Rename stable_node->kpfn to stable_node->kpfn_seq to catch all users,
>> and add helpers to access the pfn.
>>
>> This has low urgency, as it should be extremely hard to hit in practice.
>> As this was not reproducible and wasn't reported so far, and the change
>> is not trivial to backport, let's not CC stable.
>>
>> Fixes: c8d6553b9580 ("ksm: make KSM page migration possible")
>> Reported-by: Chris Mason <mason@kernel.org>
>> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> 
> Did finally reproduce the UAF.  It was very convoluted and required
> root to get there.
> 
> I don't love the new counter but i don't have a better suggestion so
> bleugh.

Yeah, I don't like it as well, but I didn't find something nicer. I had two
alternatives:

1) Use a seqcount: increases the size of an rmap_item, which we don't want.

2) Use a global seqcount: we then need locks and deal with concurrent migration,
   turned nasty real quick.

I also played with the idea of detecting just a single move back and forth by
using a single bit, but it didn't really improve things compared to the more
generic version.

Thanks!

-- 
Cheers,

David

