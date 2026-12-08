Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D4E43606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 12:14:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BmIQQomP
Received: by kanga.kvack.org (Postfix)
	id 08E516B05B1; Tue,  8 Dec 2026 07:14:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0665F6B05B8; Tue,  8 Dec 2026 07:14:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EBE896B05B9; Tue,  8 Dec 2026 07:14:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id CBD2F6B05B1
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 07:14:21 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 1EA8F80C03
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 12:14:20 +0000 (UTC)
X-FDA: 85520708280.09.1AC541A
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf01.hostedemail.com (Postfix) with ESMTP id 5121E40007
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 12:14:18 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BmIQQomP;
	spf=pass (imf01.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796732058;
	b=2ygsnxPPUds8nxmUwLYiav1kqxcG6WLUbof5dr5JOppbR58SVIREyCM98C/Gtjr5ou7eT1
	30RK6TP7cSLjLycbHoIar9elhd07Jzy4BZRLjy4fW0iXRQeGwmY4Zl79yWQCi/PIfUSWJA
	xeG2+DZmGFNUqVexYPqE5fwKruEcnkY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796732058;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zZvRLitdnFonLsDacD8yygnFSM2Ib94flX9UcmkMd+8=;
	b=wINgTTR68ex73l63n/xAZk61r3GrjGVCqKT/eXz9dQaHJmIwN84wylTbncl89JC8US0pkr
	BOYA5eRvipSzufgnUeK6k+g85ewVaW1GpIS24Uj24nY8ctWVLPjiKr+RkqcAvg94l1qDzS
	83k8Hg1g27pef6NlzBcc2eXaBv4NKmo=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BmIQQomP;
	spf=pass (imf01.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E032861237;
	Tue,  8 Dec 2026 12:14:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 540D01F0092B;
	Tue,  8 Dec 2026 12:14:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796732057;
	bh=zZvRLitdnFonLsDacD8yygnFSM2Ib94flX9UcmkMd+8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=BmIQQomPruJkpBf0MQdvAUK0Gq7ucGbHnpxl62ijhL8RXCBXBiL/kNMMUSR1V/02B
	 e4AkP6KkuYZXMzXjwlvjxokMhuuYLOZhTLKIenv/SBq6KqgW6lpaHe0Y04CLToPHSq
	 OqgeCWjqrmveqTc+DwWSH92dlZvCNBx38CvienaGsh1UcyRe4fUGRKsqKS4BfRx3Ss
	 kSn0MclnXtYt/cgAiV5nzxZOukXdJlqXiYzWeR+7bP3T+yYa/wYFB+Fmra2Eaq5Hio
	 PVp6p9Oe7htwrjC7+UgV8DlYLerdVr3vx7hgUmprdbH4lAysgU+5AsLYqnfsfKizmX
	 Eqqfk3N8Q2b2A==
Message-ID: <d2cafbc9-aa33-4579-a112-3e60a64d72ce@kernel.org>
Date: Tue, 8 Dec 2026 13:14:01 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 30/35] mm/hugetlb: unshare PMDs of a split VMA if
 allocating its lock fails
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
 <20261203-hugetlb_fixes_2-v2-30-9bbeabb555d2@kernel.org>
 <sashiko-outbox-247753@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <sashiko-outbox-247753@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 83tee5erzetwu99pchsk7aj46ex8wu4h
X-Rspam-User:
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 5121E40007
X-Rspamd-Server: rspam01
X-HE-Tag: 1796732058-12482
X-HE-Meta: U2FsdGVkX19sFw3c8MUAoiA6q9MrcNBqE/vTg4z6Q1qAM4G9+ie4aePRYJc/WKqIhMfjbcy2OAfS6GgcOWjs8wz1sghO7pUZ/v5aL3O4FyOZlX3eNGC1sOdZGCtQdIL+iVakiWJGzvwl0TXD63o7jmuApCTyLXFpdkBu8NWfRi3fk01t4NDYoPjY5+de3eh4xUzZ5kKmNE4AlOsCHkcvlJ4Tqy96mAzGT3W6hXSGPJglDsikEtnG7pOCs0F/tNHVB+4JYGIw+qUTZOQsTmudQ/W2JlpGTiDGK0utrJaXEhCIJsIkUdFrE7fUkovTkgvOmnn/IPMEGHmfPg1lpPsO59Q8mNIb629MK2P9IRlMCnD0KripkToP9X/441s1taRI1Oc4vrxSY6Q3ohTaqzB59eV6lcYoFpa395LGYH7SONQwl4xhb15Z1soCpXOSvyc45I9Ksga1/TAi7dtTHILq6AlFAHgwvFiqlvQBm0dXaC+/2Rgxu5YEhb8YfDs+zRmV8kvHN6tCFFFo1yDzqhMShZ2biL5ms0Tk8JoGJ4mwoCRL3oaQ5CUXXObzmN6gw03Sd3UbMThOkfgltx6qT+6l1Q4seG7c3p4TKvqkhEV5tUt7Z3FHkCx9LYumyifAfujBJ4LT2R7sUSYUMsGqHaavFCYSkrcpSZ5gMIvpM6IrLAplHI1poq0+JDr9WgIIbpEjPQ0n3sjx8MVxeOatNPOCnDp3JswtlXjVaB4af4K9ZyuoZ3/xz+WXhf0gtwUV5Mm19ZCmvWSNaYGKSmWCNeemcJ5cHM5hrTwYR2MXDwSOyfegfN3BiMDdg6sVfvaTI0MT8qBE6Aa31xDFRXwH8bRa0g3FEmCUkceEEoJwoawSMcZGZdVW7u/Ueoxf4c/LmRBmuHxdAdaVLXddl+kcRvbSomx1SLe2N5esYWXwKmdW82Pm8NudT6/tbmGhbY5WAtz8zPH9ad3180QB1r+G93g
 9BJ7SfRG
 VMknmPrAXKxTOauotrTsDqzCj3ol7DUgkuJS+yPvjDouxc+nof+0IgFekhVkUT0U1YwKSYGxcyuNhMGcomCHdUgeuQGByv/AOt9vufYFdxYnSeZnpszJ1IKfzerCCO5YRV+cN/gpzX4L7rS0MygL+6Gl5Q90PAbYg07OY6tFNBJfsjbWBsY/93xnbZJgTwvS6ThgMXD/AxEAVnm/Ny9uHrU5LIX1oiSu9sbH6X79hWeFjEkTxip2jrLxXcE6DL8PLAIwzpHFqXEDyNOq9W5y+WrBHdl8DeBk7LtOZCqjFghUkbhdz6r6Hf8XhvuUI/oViOLT/qYDmoFeojvIxyrdP+04kjm8E1LUDNCn8+YUwKMMYOQ55qjxgewQ7Hxl4lPuHOquz3Y96IeDUVk+MW/IdOGM22TwToLAM2DE/tiQbh1H8UuQrhupl0VRRQeTePp5paBWOuf37Hd43DKJmBKAjy7hbh6gmgmdykSe87FAB7rH0VUqBM3W79Q/2QTCO+zmHNxWefOD3tekMEVy2BOyjTVHVa6pnHfIfxs1QOcy8jKBD6mE2R6YcXtQ0+VEcUXfl29ZC4QzZObdLXuY=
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
> - [High] mm/hugetlb: hugetlb_split() sleeps in atomic context on
>   ARM/PA-RISC
> - [Medium] mm/hugetlb: ALIGN() overflow in hugetlb_split() wraps start
>   to 0 on s390

Yes, I'll fix that using an early return.

-- 
Cheers,

David

