Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 49DC0606A336
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 10:50:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XBXIyKIS
Received: by kanga.kvack.org (Postfix)
	id 5A8E06B00EF; Fri,  4 Dec 2026 05:50:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 57FF06B05B3; Fri,  4 Dec 2026 05:50:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 496246B05B4; Fri,  4 Dec 2026 05:50:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 1FD546B00EF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 05:50:17 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 7DE5D1C37E7
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:50:16 +0000 (UTC)
X-FDA: 85505981232.08.320C253
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	by imf12.hostedemail.com (Postfix) with ESMTP id 8AFD24000C
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:50:14 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=XBXIyKIS;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf12.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.54 as permitted sender) smtp.mailfrom=azpijr@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796381414;
	b=xoPlkXVERS0x0Z8iT8vOQIBy5K0Zj870iyf+EcvLOqTh1g+kTjvU8y3xkD5+Bjo7PuqP4j
	rVm+bvBixXoAQKped9luc3g129qYXmNpBCKyxt07YSrrqfJV06DSlo0lx/XRZeuxzCTBj+
	SOKhwbEMc6bcEfccEjFL0Tig9gyetWA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796381414;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pknAtBri9I4eJ1n7ZYbJNbNyFHupqD4EAQU9bV952vk=;
	b=eaSpwNxnbn/Uabp/Vu2dEYB+jsaq1ipjDZe1cpHVZsnK5p9kpzrZs2XK2xa67vaB3E8rau
	WLWheMNIMoNpI0WFLtJy1PBZfUvfYJOBvXowaVFP56jJnStLjjpCFqyhBhlOiUEECKWvpq
	IBwK7LmCMJH+oqOQEoEYxfjPrJv9bQk=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=XBXIyKIS;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf12.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.54 as permitted sender) smtp.mailfrom=azpijr@gmail.com
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a357b1c649so437125f8f.3
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 02:50:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796381413; x=1796986213; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pknAtBri9I4eJ1n7ZYbJNbNyFHupqD4EAQU9bV952vk=;
        b=XBXIyKISA6Gn+awtgTZQZ0kz4ROqUhkTFheTnM2AGGsOGch0qDysxMChqU7oPGuL7L
         3vtA9Eml1bMDXD0bC9UhAvFw2CjYHDNorVNJxK222T6f0IGO/P9RFGPHK4aXNqSWduG8
         dqEA+WDt+/TJ3uakLWZmj07d8AF7ON+u2K6aW+XKUK9eX5IHgl8BDgwHE5jZ/H5WbJlE
         yVIXTMXhBEMO5/nh+pUAoY43LlGFhyc0ysiaMLSO2mU0TaHlLuZh7AUj9M6fCgL+eciu
         5/TgWqJUJf1vM87IhgjsxDoODCnhZR7d6tA1osNyTo3wn/UdFrCrwFYqpcQWrHs5jcA8
         IyBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381413; x=1796986213;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pknAtBri9I4eJ1n7ZYbJNbNyFHupqD4EAQU9bV952vk=;
        b=B17IQH7VQRcl/MX79A96h/CQbp/uDZRLnIA+nbDgDI2pJEg/u/Vnnd0+zBK2pc9tRp
         tsB+tggSRMQqrbtL+PJYGkaMB01+t9F0cdA+dy9ATip4fJbzSDEEYXbktaPX56YZVHlC
         WR6nJzaG+1GM5YHAzHBxXrB4fXKsb0bycs05BnXYFVa4C9gd4Xh4C0KTqvfommxwmxZ3
         NxB1M47HxsD29q2NlGEWqs0Bz0sJxfg34cSPx6QUgqsGaNuEzJt3Fsp0QUML2XWZxnaz
         5Wgvt0S4d1I45rPM/KGjl709BTKZu6M1+w7SN1d95DpAQkEaO8hzy112DrCdZFGtrw5j
         GiUw==
X-Gm-Message-State: APuU4Z/J1r3jZDUReN57WrmLVBjjV6BpesdCfyOyXMM07Cfzm9yBBeAZ
	E3iDoomLooLFbophC9xR2BQ/SRH9A3cZ4CCjy3CIx5XfN4XIITYtm4CC
X-Gm-Gg: AZFdTZexYMPEBDcE9eJKGZK8q2J46EkBNpHftQxEiQcHeSpzN1mPsAHEW1ZmLt9p61f
	G9eVljLVjVg2KXsC7bnotHSWLUjIa+PGAJBYoz/zgcJBfLJjq4Te6wHvTbz/x383NHub2+oAEeK
	vZNyqsDzinbt10dwgeFGB/BFt3ZQpRaClW2pWfni2p4gBfAKvm4HDbD80ISSKnKlVleJi4brMnN
	HKlKbK87bVGOVHWkr8zm0WpJSRWZsvSHhw1IV5tL85ljnbs5pe7UQLG88e37djclbZVK+LLWUTC
	UIm9Zga+SELS9d6SvWIZ53bU40ODltclQDjpYRQAgSz9LZ35whu2yx46N7Q837o2d/B+DNCmfiu
	NkXuMVVJskL4oszvSMXlXHyTj8+WBqgQVdBTuyp5RWhGR9JBGgE88l5R/TtKA1ut0sMlWBronXI
	edODJMQ4plK0M5trtCvyLyM7jMw9t2HCwEarTtAUNE66n2wGeXjkX/pOdSyRm2vQxhqys+MylD5
	0nOk69qSV9YYnUF/pg8SmNjdmCNFbOyZsrOZO3z4nQdXVF1moVfulIK5j0OVqJ2K6BQqowRqVVT
	atjW3YTau/bFMj5BRymU33kCACBmeoQuSa9IJHlx/NWX2Ppr+mRcRKtYz4uG5Ov3XsMIJBPt9Ta
	F
X-Received: by 2002:a05:6000:1ac5:b0:4d1:2eca:5b1a with SMTP id ffacd0b85a97d-4d1ea3be8b9mr3236759f8f.38.1796381412973;
        Fri, 04 Dec 2026 02:50:12 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e113sm4767028f8f.52.2026.12.04.02.50.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 02:50:12 -0800 (PST)
Message-ID: <bc31ad1a-fe96-4a43-ae9b-42e2260da7d3@gmail.com>
Date: Fri, 4 Dec 2026 11:50:09 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 10/35] mm/hugetlb: wait for deferred frees before
 failing an allocation
To: "David Hildenbrand (Arm)" <david@kernel.org>,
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
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-10-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 8AFD24000C
X-Stat-Signature: bger4j7kxskby1qoz8to84d1yx46dyg8
X-Rspam-User:
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796381414-597873
X-HE-Meta: U2FsdGVkX18C4dM/d8pN6oQgiSR+TptO6EI2QJjgEWh2QLcbzv0w7+9a+QndbeZ9yomJHlVnwZ0mSYXJYXIqmDEgcGJhP6o6wyG4q2wcFqLmoCYnXRRLECHNBwB1wJ4mUoMQxg5aMg9Q6dCkD4nX3Lguj9cbRR8NPYIbpGMokLosfxaVt15WYw4xu88e/iB1BS1zWgmczuzvjh+34zwD8TPPfN4cDcgg+wG7oKirbqd03TiVyzTORPULU2pnLHhaHethj0ZyGuXxTJ2RuATS9S7NVMYemmAlml2V7JERoWZSLAPaFeaDNV93oIJD9R324JJ8v1dda23Q6f525esqIqEqnVfZCznvcE+WNN+DWrmJ05fe9NLaH070q8boNg6Rw/VofpObPEbojlHKIeROTZkdTaBv4PXwuGGWEYHQIXa5jEchLS5L50iHSTddu/dZhKNV+y4rdUSA2yqUDELkygyDQDv/EL1aE9Im1jKund67FxqfcjDZcrJmkPk3w9hfGqkrOWkht+4Ysb4Ot7weTgUHkmw6OoTkB1tPGBd8rO4yB67daM4O+s4rXpHaJt2sOpQq6gAU7G4GKa6FAsjLA5o4WgAxdfejqgnohGTDSeXYGBUnpNubLU3aS6nndrxBxnuz+Ny7OfxbIrwTJtHTdV868DAdBUVMlhdaISJ6gvwhxgO0Rtk4xV+yLke/2hMxFNRjyIj33vKOnL1RRb63+9mRNzkslNUsj2BlaFH3LV+91iPeZ8cFRQmjB40o0I6bYjydbOpaiTAMrAmoGgEjAkfn7TAhghViouwIXk++C94AJoHjJ/pJDcEzv5syb1MuNrFPkQydoCSd2sWeaYa+h7ohYe+LZLIT1umsTYz1y+GpN360NnbehB2GdXxb9U31xKYoOo86x33aPrXn1jDiPswf5NxiSNtBcdqwX9q7ss6hm41onOVIBhyPmAQPJSqvqXWXsVSwy++ySopdV20
 sPwSvPan
 0gOOvtYbE0anxbV3/CdHDslpNd/1XELreoC4sd9i7CHqa2XGBkUY5O5sMOB8+d8ey2zKO79AqIrh1QmjYS3eBSOdalcq9pRtfpTPBtrOVlCFiX+lz8Z9fGIZ8+TWMNkVj8YH9f8Rb8MKrSgfDqb6GClVDBEmHqFa7qLTw+D08vtdFRQomdDyo3REHX6a7Z1xbqyWjWnBPZIrR/phzt/fPLrKU5mazueK8QXDV7Mq2r7Zr1PhET4zf9hbfAl6P23AfgGZrVdM5YkrsFiTOM29XY3/Q6IKhsVRkfx4xv3lixZUk+JVR6zSsiHRMRGyhUftE6V1wZ3lMLqDimy1r+a1W3nAmHyI2SevoEVCStgbCL1erk9fZ0SHYxB5RGwoumjssSAbXAbkRjnh415xSb4CUyC0iHZpwul4mbUfWDYRkaqsNLp/c4N0clnwIvHPm8rtieIIvZzkfQgqJpocL2iuxTonvFS75XHHyDeg8VbIzh1l0Cer+AgWnpSGmkcz3ooV3qelNbjRkrNz70KpotUUTwBPmQBSpXM/8Iqltkwkt/GxwP9GwYtIiygiWgxZuP/JxQ78dkImrOF5Mak5DeYqQ49E8AUuMg4r/BbR4PHsjQ3HSwdELsJbMKgyYaegrjDWNZzRZE6BvzJcyxz1nIcMJSA+R3706THTxzfcgsQBANWJl8pkMo40haqDhDcIUWZReiTzRqBUgi+BrpPWRK1haNQM8kO+bm2+4UjFICO8ld8oLRrhYNBJcqZwMP4J6S56E0AP6NF6pdZWlohu9y8Q1Uje+GQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> With optimized vmemmap, we defer freeing surplus folios to a workqueue,
> which restores the vmemmap and frees the folio, or adds it back to the
> pool if restoring the vmemmap fails.
> 
> However, until the worker has run, the memory is neither in the buddy nor
> in the pool.
> 
> Consequently, a task that unmaps surplus folios and immediately faults
> in new ones can get SIGBUS.
> 
> Reproduced by artificially delaying the worker, filling memory with
> surplus folios, unmapping one and touching a new one: the task gets
> SIGBUS.
> 
> Let's fix it by waiting for deferred frees and retrying once if an
> allocation fails while frees are pending.
> 
> This has low urgency, as it requires overcommitting surplus folios under
> memory pressure. No need to CC stable.
> 
> Fixes: b65d4adbc0f0 ("mm: hugetlb: defer freeing of HugeTLB pages")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

with sashiko's WQ_MEM_RECLAIM point addressed feel free to add:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

