Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5DC7A606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 12:11:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ez3ROuQt
Received: by kanga.kvack.org (Postfix)
	id CE35E6B05B2; Tue,  8 Dec 2026 07:11:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CBB4A6B05B7; Tue,  8 Dec 2026 07:11:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BD0C26B05B8; Tue,  8 Dec 2026 07:11:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 971A76B05B2
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 07:11:33 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 24C2240C5B
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 12:11:33 +0000 (UTC)
X-FDA: 85520701266.07.D7FE1B8
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf19.hostedemail.com (Postfix) with ESMTP id 519941A0017
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 12:11:31 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ez3ROuQt;
	spf=pass (imf19.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796731891;
	b=SUDY0xFWkPhnEyrGkKfDYyqLf2zOgnjXa/Ze99DPB9msGfYWjU2cnOBSfs/8X2SaDb5zw/
	xEAV0UI/EGoMqN3qlTKPq9ktXOSDP+BjMaRBG52JtqS3otoTfAgI955ikJFem8j84rUSOZ
	Q2JoaYzjPY/0p1hUmXUkkxziNPPO7o8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796731891;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xk9+jPD6RTJRPwk9lKRvbNFLW6GJCuSs3idaPXzWwis=;
	b=19KT9zTrwWuzfGEewpHFj38RE+cce/BvNkdlF8F2jS6UT8MY3hx7jx/lQrJx2Cx3WyB6t6
	iJ+nN3jQXAlIB/zPE5UoDV0vOd7UZzJMNhPaNJ9aoUrM6l8F/D95zg33X7tzXVqgjdYirT
	v7C4a5DbutG5nL6yWvDPb7dKffI/7iY=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ez3ROuQt;
	spf=pass (imf19.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 799B660258;
	Tue,  8 Dec 2026 12:11:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 565701F0092B;
	Tue,  8 Dec 2026 12:11:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796731890;
	bh=xk9+jPD6RTJRPwk9lKRvbNFLW6GJCuSs3idaPXzWwis=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Ez3ROuQtsOcy4L0ek/zNEA44efYDERTrbmAQ6cCv+aVm3AFhZclEPHwVrG8EaC2Fl
	 4jBLOjePWN17Ozph7T4BWf5Obvu0a5f0XkI0Susnq5eHJzZYNNDmme4NVHyQr95Jg1
	 ps3GQvh6HoQelO5/OJZQaZvakioj4zWiIvK+1UyorFUsO1htQQtPEDClZZRuhUUOw+
	 o8DAO7hM9YarKFajb+wdV3QM9l8w+MLeFJbixfLeda0KEnCNF2J4iW53Gom9WvT/kc
	 r+F5PfNWVwsuWEr1Hg+FWaPaRVlYcDw7ED57sfxnQvdN3qXTH+0MMHlJO27B1ihAgm
	 +MbL0gzufyG9w==
Message-ID: <0cb1d7b1-c423-4efc-9e30-4db5f526aba0@kernel.org>
Date: Tue, 8 Dec 2026 13:11:12 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 04/35] mm/hugetlb: return the reservation to the
 subpool on error
To: sashiko-reviews@lists.linux.dev, Muchun Song <muchun.song@linux.dev>,
 Oscar Salvador <osalvador@kernel.org>,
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
Cc: linux-mm@kvack.org, Gerd Hoffmann <kraxel@redhat.com>,
 Johannes Weiner <hannes@cmpxchg.org>, Chris Mason <mason@kernel.org>,
 Jiaqi Yan <jiaqiyan@google.com>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-4-9bbeabb555d2@kernel.org>
 <sashiko-outbox-247727@kernel.org>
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
In-Reply-To: <sashiko-outbox-247727@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: j6djihixc1u47m1478iurpzxh1eip8xc
X-Rspam-User:
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 519941A0017
X-Rspamd-Server: rspam01
X-HE-Tag: 1796731891-897004
X-HE-Meta: U2FsdGVkX1/99ungpXWtL+ckMeM1ohpOI4VIzi5IzGw25CUff9XtdYQNZ9tx2YdOSVnLr0Fa7pZhpEmD/Go9niHeFZA7Js5gleZYGvG/qgkytAKScTJ6gZQkObfmUqu4WaxBTRkk12PJITFknRQdxOsKFIcQhQ7RSxesQCDyp9U+pBpTyof3TOIq4xomNPHzA7KNmqjjz2Q84nhqIM1JQxkzrzrwYbsTCXTkGxHJAze9kdMg/q3QAesCp95nAy1kOqFom6sxlZw19vacNvk3AwxH0q+RsJMK8ET1dwqzyk4bWfpxVQpn8sxkRedC5O3bwWGRKfEzadA/y+5fQwSgIR0o38TiiGzNyEypA/uwh8ezuq+k6zwPPImrAswY71zSy3rMWIGXDjNTX5IXkkD0vZ6WrvRUziLIRrtSCukzmawb36WID2M9oqGWPb3BX22uZnT2Tos9vAB1k/oGdBc4OKBQQnjkewpW1QQ30tybuSjvusD/ZLpMF40I2ii1jNpegZbPS4YZqdRm+gyKUeJyAZrRN+B4KOmfD5aOvqEJ8fBuFRygfINdBe86mgaK61NCCwPImRCNMiHr59XYdWdjoNLcl3s1uCH4TzhR/PtyBflcGd/mkUeC7H4Er6U/cg/8AKCZ5SlmxY7IpWRa/mri2MvAqLAX+EB+X+oj+UAaDFIxO4J6KcuY94Y1HLaQxdfY7kTY+kZ+D9IB1ALy5AEQs5c0PPVtVlAoSb0c1QRyci3yggWAsOp3mOSG7yvYJuF8iSrkoi/u6R/EOg+SPoxKDxPOywPAHnjl7FYWdzf/boy1BfmnWADAg35i1upyu2VISICnAZv/+KLxI1GZC7lxU86REgaGvq3O7AQ9BbHTf6pu9ed++JYjdWIBIRzMaqdd0FFxCdFfwtl+b9nMx2FCMFyZDdr7P9MnXhXm+nrI5jIjGbvO1RGuutvSClHzdp8YfowZNQ5tpMrhtYfdNmJ
 4pofmmtc
 eMzciVtN+GP6axWgBiBqWcSivgGKonS3jEeo00pp9l0yzepfXV4p4/T3LkT2A+C80sYjITIHLFOq1ZwkM42jJtz+EJIH0JfLaQQczx6+8qcRUvyQ8pHrRx2C+F5y1Fz1PwzQARwNtgUwCnUWRP9k7hN4eLIjVDsHAwNJQquCOmSe9XuDpW3Dw0fQ5b+wXApwIGnN45Sbs3bfjDFcBKwLhhrDEGEAGQCJ9dwAtbGJpPDRspvrPxHL1EBJyir/XPrpX+SUO0UFmP+kNI6/njTlEFknaACOmRsZ8YB2kEYgOA9TZqvqPFB1Qfp9GGBJWgEfQ/FsSkmtCKudVDEWBpw8jAorkM33gP3V70D3pEs16i7AlbTcnVO016ou1IHCRSaW/D7yimzpGG8mLGhVW7/jq3xLP0p4UXVJioDsE5NQ+TE1GYuT8wKQXd0sr6VofEy3RS5JvuicC8kJJgyn1AplnpzNt7eGFOIvyLxK9FIq0Qyfp5Xp/mhBiwwM15YvxITRf05a3ay1ycLvd9ZpUsaYfNmk+8ENcY9CXZsi/Yel2bLxf8LVKqBd90SSgOjSAOB+Ta3yy8uX0as2ZjXw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 13:29, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] mm/hugetlb: stale CoW-only HPG_restore_reserve comment in
>   hugetlb.h
> - [Low] mm/hugetlb: inaccurate Fixes trailer citing 1c5ecae3a93f

Yes, I'll fixup both.

-- 
Cheers,

David

