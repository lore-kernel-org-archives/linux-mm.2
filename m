Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A5E25606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 20:30:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a8ZmC1f7
Received: by kanga.kvack.org (Postfix)
	id BD1EE6B060C; Wed,  2 Dec 2026 15:30:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BA9A86B0620; Wed,  2 Dec 2026 15:30:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ABEED6B0622; Wed,  2 Dec 2026 15:30:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 82B166B060C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:30:25 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 1446AC04A3
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:30:25 +0000 (UTC)
X-FDA: 85500185610.22.99AEA2E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf13.hostedemail.com (Postfix) with ESMTP id 1CC0A20004
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:30:22 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=a8ZmC1f7;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796243423;
	b=riMLOXBkvQf79BMyec7QK6oBVVjxw1J5S/hddAUO6VUPFf1JDjxNn5n/raffIEyFroI1BQ
	p0k6ew3XjJm4SXLr95Pd95NuZHCapkI/iNwRj3zwW9OeFfs9O+Yv17LCTEv4t4+kp3IKxx
	/7Lfmt86d1VjAIUV+aMZOOtKw5F/iqM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796243423;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PfO7x0Gw7v+yYRn3Q2sCMuZMJmk+xteIatCyEXjK7iw=;
	b=e4z+py/axR3hsu0LSZuXX0/XqIO49T0EgZODPsjT1bcIB6jR5Mlfdr4ERWRYqMbR/zgxw5
	BjqPbKvFxTmZ+uRChL0CYYxBtng46bckvlHgClISzeQSGcgDBAxcuR0j5yhoSl+xMTQNyO
	KUWPt/8+3eSxb38XtuCpEn81XxwPfZE=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=a8ZmC1f7;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 346B64328E;
	Wed,  2 Dec 2026 20:30:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB4141F000C1;
	Wed,  2 Dec 2026 20:30:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796243422;
	bh=PfO7x0Gw7v+yYRn3Q2sCMuZMJmk+xteIatCyEXjK7iw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=a8ZmC1f7rhJCfEsISkNMjfjuYi/RTobzfUJmYZd35P3oZcQMTJmLHW2qG2vVjukrT
	 VjJfL5YWU3HcIbCbrT/aHtpJtBn0jqWOHYwBa1/r/YEjguTNkjXE1TQWmRvdn1kKTP
	 Wug4aj3dwsqCvdgEgGGaPvDcMJ5TgbQl7psdv0KoRiJ1IRYjXW2ddDb0DxBJnXvShH
	 1a01vbgv5niqcpe3sOCbnNu5KTDWS407SqxsrnVaWWgWrFyrRVEvleT0KL5qz1pMKp
	 X2dIO6/BRpL9zwcOlF1Dio379jCBc/V+eBkCwJ2po5198S9XXYiktH63rBOl8TNG4o
	 +/vOjgwFlWMFA==
Message-ID: <d2bc78bb-fd95-4a0e-bd5b-9837e05fded2@kernel.org>
Date: Wed, 2 Dec 2026 21:30:03 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 01/21] mm/hugetlb: charge the copy made at fork to the
 parent
To: Harry Yoo <harry@kernel.org>
Cc: Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 Andrew Morton <akpm@linux-foundation.org>,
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
 Jann Horn <jannh@google.com>, Lance Yang <lance.yang@linux.dev>,
 James Houghton <jthoughton@google.com>, Yang Shi <shy828301@gmail.com>,
 Suren Baghdasaryan <surenb@google.com>, Shakeel Butt
 <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>,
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
 Chris Mason <mason@kernel.org>
References: <20261125-hugetlb_fixes_2-v1-0-db27fd2f71a8@kernel.org>
 <20261125-hugetlb_fixes_2-v1-1-db27fd2f71a8@kernel.org>
 <axB19FLEQFJUYZK2@thinkstation>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <axB19FLEQFJUYZK2@thinkstation>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Stat-Signature: h9nkt71fpycwehiyfh5hydscqax7wy69
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 1CC0A20004
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796243422-298628
X-HE-Meta: U2FsdGVkX1/msnE/gXPK0atu/NW/o0e51RvKb3lVMjQF0JUgCHe4+EcMFVB0+FoRr3jm32rSMD3axb0wwzI5duT3JFCxPQGPdOJ1kCYYTTiRIIdtawQfxqXwQEAiTv0i4vv/j9lul6zdPM+qf2UrSQA4KWcQEdSuVyuVj052otgA7XRNhgR1KFGRaBmE2rI7ezyuXcnUSXUVtMURKV0WxQNO8JqTh2VqAkY9O6LgdTs5cjTRQWFQHTARn2Z5FN7IY1Vbft6G+Diy9sq1cQvg6/893nQpelzfJL4pm4YET9T0u3UE5wirWInE/ewK0bfCnPOtvu50FIwA5pqvM2yF9VXyqnoKHJtwjp7sE+KUVAW/g1s97prUB9TC8D7Rxtoj8HzjCNLgLYXzpxM6GA3fTWZgTqOsm7tBxt4U/QsM2LlD/jiyOcOMKIFnBFgMKGrnEj3jP9awsBuYdkouJ0KzR1gRqbd+KMzix6oJfDql0SKg8FQFQBbktH46b3/Nd6fZjWOGlRlTKxAIc53h6N2NUopPRfPdxXlpkfnr2c4fMTYwpcPiUYAQQxqjFwHhWxtLfvI9ACznKPtCMvSLy623ijQzsh7mJ0oGKsLBDYtqkYwIXIwQ0H82WTfVNcaNKzB/gRVh1h9b35H+JomdcBitbAegZtqgSoT2Tm80gx6QIPfycX0l+6PiyY3Vxzo2UEOumL2DNdSdwGbpqIcaZBsJyU9u4RiVgqUQpZ4F7C5YPcAzV6HimMdhTnOWWfhw0oGy/R6A7SBGpz6ABW3cv6G6bUglOEPBNIOLYdtR65drWzEJgxQ6HvFOnM5zljeIEZlMFoBgeAxtGhRIS1HnWDaM2cl91plZBdAa0kXV13/Yxl9Hlo6IpIcpUcT3np5zzVV+x4CckWDZd3+mycaEQ4QRM15lD1cjT3sF+p3N+n8nNDp5QXJXe3djZqR7Z0F7vN1Dx1fe6UzguROODeHKStm
 uRxHKwBF
 AlClwPGHRcNnlUQifbDivjgFwgooMVC7Gx2nabE898sP96rJa3vEz53DJMXdlkd3FdaNWJbLp0Enev7lioMeEq696o2WGTbof8twR2NVXwvH0+WjUEuBW/vFdK+sdi5G/nAIxZ7NHXADLT+wPARvarvT5MZ0nrlLPhenOeyp1rTemATm9ZJiZLaC1Blo15VRKooBCMExLD5b7uB5bRJS4MKs8mOuqqICa2KUDjZA3WH4m5DzTjFntk/Qr5V1fIpEUi7r5ezC0ttoTp1KltpTbcwnKhepBJTyp7bizhhbVBxxCbGCnYfZUhAUTaUQME47r49Cz9fwGoA+4rq3xfsQD+XeYxu6t6iPtRuWNBAXkSEqv+jwTKGuLa5V5J01p6m9RatR8sL84hSUHjqjnhXCiSPUAsdeldSRF3aMcffo0GyFthbQw1PdG+Xbleo+aw4bKiNEAtVGWJ2Q9ayNiJ1LeX+7zitqF57V97/s2cdwsfm2W1fRjbA7ov31vWf6Gt5eN5NzT6p8GHAa7uMchJT0dEkUky67Ggwmyr+gQlWf4fthmEqI/40go/q7Y9brcA5SYQiLo0J96Mv71VfxakV6o3ayuithy8b3aXt1z2HN8ehLIbtxGL+ChsUpolZXpzwNUuMGDAJcYJjkUROQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 21:07, Harry Yoo wrote:
> On Wed, Nov 25, 2026 at 11:32:59PM +0100, David Hildenbrand (Arm) wrote:
>> When copying page tables during fork(), the child is not yet assigned to
>> the right memcg. When copying possibly pinned anon hugetlb folios, we
>> must charge them to the parent's memcg, otherwise we can end up
>> allocating more hugetlb folios than allowed.
>>
>> Let's fix it by charging the copy to the parent's mm, like we do when
>> copying small folios in copy_present_page(), introducing a new helper
>> function alloc_hugetlb_folio_for_fork().
>>
>> This is a hotfix for v7.4.
>>
>> Fixes: c2deb1356d82 ("mm/hugetlb: charge folios to the target mm's memcg")
>> Reported-by: Chris Mason <mason@kernel.org>
>> Acked-by: Michal Hocko <mhocko@suse.com>
>> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
>> ---
> 
> Might be bit late but FWIW...

Not at all, thanks!

-- 
Cheers,

David

