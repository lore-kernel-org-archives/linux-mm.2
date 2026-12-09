Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 07CC4606A32D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 09:20:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dFBheoQ4
Received: by kanga.kvack.org (Postfix)
	id DAB086B05B0; Wed,  9 Dec 2026 04:20:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D822B6B05B2; Wed,  9 Dec 2026 04:20:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C6FB56B05BF; Wed,  9 Dec 2026 04:20:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9A33B6B05B0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:20:53 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 2F5E68035A
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:20:53 +0000 (UTC)
X-FDA: 85523899986.04.2D61C8C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf23.hostedemail.com (Postfix) with ESMTP id 5B992140009
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:20:51 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dFBheoQ4;
	spf=pass (imf23.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796808051;
	b=kkNPOk65fC7IliQoj1ACfvdX+uXra2XoEWN7cUq9omAasbuT/COGylC82c5Dwtt+VFBK8B
	gKYhwm4nATxjwwIrPFgwC689j3NRjplAimHo2TAxH5R5ar8uHSwlhT73WV8qxjkij6CXFl
	9A8dA+5ALC/6qKmmXdhucXWpUq/DSww=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796808051;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UJFA2W3m+4UvH0EzMx+NQxm4eH/aYbf6zYOM+XX3GRo=;
	b=wXs8zaMSIgwQAVk6uTVg6uLqcc4VCxMjY/m22+mEpCBpQn7ukS98jcTGk2bZq0eFBOHnby
	mZD+nai80WwOC5vu6wnUxgFbaRmwxFtmo91wyeeBqq4FQ/O75S7auGxDaDqyiLhiHuGuSl
	jUdFJsCqzei5E30ZjwgDNpLTqM1hs+M=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dFBheoQ4;
	spf=pass (imf23.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BF79D60D29;
	Wed,  9 Dec 2026 09:20:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE0EC1F0092B;
	Wed,  9 Dec 2026 09:20:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796808050;
	bh=UJFA2W3m+4UvH0EzMx+NQxm4eH/aYbf6zYOM+XX3GRo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=dFBheoQ4nfgyCnth3oIX3tx5Q9jYIyWQEBuWVtIj6mWBEdPUBU54y4a0DHF/x2NZM
	 VJ/S5y3+NznYK1XaqSVkwz5oWQzWC9aBSyw20IpeHB20Mbdx0NqtB7EyNzEX7IK0ne
	 TKESzmF2weQlgMQA6lS/2MgFJ7kvxfWS4JmI95P6bd+esP1gWVGmTZ831bRC70gsVY
	 gKahKJ3eOgJ6l0DcD9EJDNjRxDRzK9b7X/CFHtbesGfRxsbQSY8IpAV3Z6f8FBFWCk
	 e9zIVy9zyGY2IunknRbE05OltIWWKV1bUn7QcufHhOIdJYV+iVCV/LSb/asV10iOmF
	 LnTJOg56ifSmQ==
Message-ID: <28b8fa2e-265f-41e7-875d-6993f46a5dfa@kernel.org>
Date: Wed, 9 Dec 2026 10:20:33 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 20/33] mm/hugetlb: check EOF for UFFDIO_COPY and
 UFFDIO_POISON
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
 Jiaqi Yan <jiaqiyan@google.com>,
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
References: <20261208-hugetlb_fixes_2-v3-0-c58829b0625c@kernel.org>
 <20261208-hugetlb_fixes_2-v3-20-c58829b0625c@kernel.org>
 <sashiko-outbox-257869@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <sashiko-outbox-257869@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 5B992140009
X-Rspam-User:
X-Stat-Signature: ow5pjp17zccf5cs5tohx6mcky8i6m36o
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796808051-342953
X-HE-Meta: U2FsdGVkX1+tnPHEFGl0kmIi+8R/QzjqgcvXtIB49hBsXcil98C4T/H58oxFmBXqVghlujL3oC/D8/kCr/FcbpfxEFRNgqkRkGMGBC3pj95Sv/WTdvitbFNmVLjKijafMi5uIIwC0wQjlL4zlQ2FfFGG9qf50WObGmw57zpiP9qqJy7V+/UxvzQ2d7oYMUTIsOZjt/YE1w93V5n5P2KCbChqktiRxN9f0dHApyAC94EMO8IuGO+8CBQy5JdplaHRbZt2KdJy55maiPEliawRMJglkIAt0s/ZzPYz8eVv3iUR+tfOJjR4JPIEos5qjobRGdeRzKjCm+yGCFdDtYyc3KVdHS+OA9x9ZGmlrCqPliBWTUBhYnJFSBtVuzYiLN3PEj9a8cFrFBDnt9qriayPikR83WCgedJTnYIQ4hnZ33/tcKX7c4Yxg9A/kcfELeuU9RFbSKL6j8IOoCNaStD+YcoGzEpYiSQ51AS5A8j9wabrNC+60RGt4EvS1c46oxMP/3ORM1m1NvopOijsSvve/ux5G5hq+bsExyYL/Lrw7MU1v2mHsN0TdGhzN0pUem2ngcl2Deebb3FsnLauzXR7vEEauvtIZz5petu4qri1XlnVvVRHD745/F+ZE/XEVvCckRADCCgep8+NKj+9vEIpwtPrX++WH66L2t5fMhleSpM+05G2p3CzXDSZbXocHBytFkFpEEgKGOgn0i7h5EVw+8R7lrEgUUA4y7gF2E7J8TvuTGJKadBCu7XyEbLEF2hxXka7FoKKoE8GJjrzdPxgopN0YJeisvs/D2biuzEpS28zKJjbN+kxKd4w0OaWRVB+SRyb8R5Z/GLHzB3rnMcq+FecQ7BFYLfnMmyJYfzpjHUY3uirQEDh8VvhZiyFjWFnCAkBCc9FvfLOt+iQ3cgzAdzpysVC1Yeree+0Png4RWZPGZTuYipuXehyZ/mOOSCns540AZQDrjxX7w/HP50
 V2xTNE1s
 Kd9vou/NmNdfnrMtejDOAjVPRY7qhZH19/BApL6lLptOEb8hhE40aMc6KmYHcS0zkBa4M516SdNEmyg+n5Hcz/awtCVGvGUoGH+WcyLt5vAqS25Ucvhtn27Ws4oWHsRA5mhqi8tAxuAYoqehrQJ4LF1R/kXoUfaE4mV++zWWZl2T6On3iIa3S1+fkUo1h01RlI6IlcTdVCJgq/OYCptBiz0yYouJPP+Ms6yoHq1K46ITTg6iTbE1rVTihAYfPEMYFwmzrwGHHm0+EEklek8WJnsEGb87iDfH2Q7xXZGBM+wy6FMBY1ogtZpDxxXflGK7uH44tnlNkHYNUvNZfUPWV0MyulgUTHnJzfN4bJJrDB5qLH92Qly5A9gFsb6W2EqqOhDOlYdwRWTzBNd7ppITLjygFPguGXUZaPM9KXwYEzRq0dydzwd37Dmtl473pj523miHMDgGDMTmdI4X8D4Rj0qs2+FTC2hqqpv77rKLua+zHFsUIykdx8HuC0YeBQy6ztINoVNZAgtfS9k/WrL31v9NK8nxhtECbGMf7Sbo90Q3soHKeeFJxPJtNyxK0Kj/ezOY1atbJ1KVv4CIRPeYmy+4T4eP1Drhtogzq1aRNRVQiGJayctp65f8lNw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/9/26 03:26, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm/hugetlb: hugetlb_mfill_atomic_pte() unlocks
>   invalidate_lock under vma_lock
> --
> 
> commit 9803128d869af6dceab8ee2e1c0161c5f4cd3b29
> Author: David Hildenbrand (Arm) <david@kernel.org>
> 
> mm/hugetlb: check EOF for UFFDIO_COPY and UFFDIO_POISON
> 
> This commit extends the filemap_invalidate_lock_shared() EOF check in
> hugetlb_mfill_atomic_pte() from MAP_SHARED UFFDIO_COPY to also cover
> MAP_PRIVATE UFFDIO_COPY and UFFDIO_POISON, holding the lock until the
> PTE is installed.
> 
>> diff --git a/mm/hugetlb.c b/mm/hugetlb.c
>> index a0fc9e82dcb51..827b480894ee3 100644
>> --- a/mm/hugetlb.c
>> +++ b/mm/hugetlb.c
>> @@ -6556,13 +6556,31 @@ int hugetlb_mfill_atomic_pte(pte_t *dst_pte,
>>  	bool folio_in_pagecache = false;
>>  	pte_t dst_ptep;
>>  
>> +	/*
>> +	 * Check EOF and keep truncation out until we mapped the new folio or
>> +	 * installed the poison marker: truncation unmaps or removes it
>> +	 * afterwards.
>> +	 */
>> +	if (!is_continue) {
>> +		filemap_invalidate_lock_shared(mapping);
>> +		if (!hugetlb_pgoff_valid(mapping, idx, /* partial= */ false)) {
> 
> [ ... ]
> 
>> @@ -6754,7 +6761,7 @@ int hugetlb_mfill_atomic_pte(pte_t *dst_pte,
>>  	spin_unlock(ptl);
>>  	ret = 0;
>>  out:
>> -	if (alloc_pagecache_folio)
>> +	if (!is_continue)
>>  		filemap_invalidate_unlock_shared(mapping);
>>  	return ret;
>>  out_release_unlock:
> 
> [Severity: Medium]
> Can a concurrent ftruncate() still leave a newly mapped MAP_PRIVATE folio
> or poison marker mapped beyond EOF?

The MAP_RPIVATE stuff will be handled separately. Poisoned markers beyond EOF in
shared mappings we won't care about.

So nothing to change here.

-- 
Cheers,

David

