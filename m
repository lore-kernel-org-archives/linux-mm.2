Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0B23F606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 09:21:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GnahW8oL
Received: by kanga.kvack.org (Postfix)
	id 2D5CE6B05B2; Wed,  9 Dec 2026 04:21:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2ACDE6B05B8; Wed,  9 Dec 2026 04:21:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 19C2B6B05BF; Wed,  9 Dec 2026 04:21:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id DDA156B05B2
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:21:36 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id DC6CA1A0369
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:21:35 +0000 (UTC)
X-FDA: 85523901750.25.D7FFF66
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf25.hostedemail.com (Postfix) with ESMTP id 1BF9DA0010
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:21:33 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GnahW8oL;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796808094;
	b=B3CXuqsRFhHpduLNFdSGAwCp5g2v6quCJ4Vhs2OCJ4PkSqMKTAtehW8x1U73oOS6sBefSb
	hmqzkNwSbEzPl+BvMLWkwBdJFyyddp+28v0MJ7kKw8VB1nXY20eKgR8y0Q1nURX5qLSAfh
	Yg7N9n7ww7a54pkFer1YmMK9U7sX5x4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796808094;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jJRve5PKkLo39XkiwnChjt6HN1Ftwp+f2DOvM4fs7tA=;
	b=f3zpUh9v8XBXHk1ynDn0hilhEmlyN+kok+CjBQ4z3wjF0rmQFk+jQS6Xav5ZW1zDIyDPP1
	hA6p8zibM3pgJUqGGvCBkHcqvFHFXmM14DrzwvpynDNadk1cCU4o6DSS73Fze5EttoepFP
	rnw/G6OjALHRuma0BB+Br8n3fT43SlY=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GnahW8oL;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AD04261B17;
	Wed,  9 Dec 2026 09:21:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF3EC1F0092B;
	Wed,  9 Dec 2026 09:21:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796808093;
	bh=jJRve5PKkLo39XkiwnChjt6HN1Ftwp+f2DOvM4fs7tA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=GnahW8oL0ah05pfVlUAoCZjv3vJ0LnWHfZxyEELjUeZmJX5whExP73cUq3WnZT8Y+
	 yLfHNrkMtSsIsNVgScCu6X5rxRWNN0EGR/7I1HiObF4LxxJkbXFeigc6IT7fYsmL3f
	 RWezo5jljI/n4Rqayuk7mA9OAGgZ/wm/JXcghiGCgH12p3wwFYtcO/D/QkPXiB9G9K
	 CUqY79E7zoSCPPmlHSRA08RyHXWfowXQBYxGMbVsRSoeujEb3kUUTz7EWAOXDZsn/o
	 eMjqRJCZEqZti0HzEKjlFqsT9i8e2FKQ1gBlwCR5V+26iQP59VpEnp86DWTbv4IXMq
	 rM/Hs5Y4cDgRw==
Message-ID: <2c95372a-7c42-4b54-beed-bca13629eda8@kernel.org>
Date: Wed, 9 Dec 2026 10:21:15 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 14/33] hugetlbfs: don't zero poisoned pages in a hole
 punch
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
 <20261208-hugetlb_fixes_2-v3-14-c58829b0625c@kernel.org>
 <sashiko-outbox-257863@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <sashiko-outbox-257863@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: aorxcy4ordn5xo1tbdd5nc318wbswj4p
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 1BF9DA0010
X-HE-Tag: 1796808093-610703
X-HE-Meta: U2FsdGVkX1+hdFuw9TdAeAqA8/NSixdC3anTygfPPA/urJlolJGx8mVoPt4vXMSuUqCKcXqbKJoc8PdiQq49tLdX12aL+Fu2LwQCWnm4e+X8s5aapRwvgUnGD2Bnc4Wm3Uxmzp0FhyC2bBZIfEBQwVKjwg2DntktJUzXC0+1VFOX5vyMqlpQYroaCmPAtxYf/VWVjpsHrA7hYdwui7C7qMh6OzBEJoY+P+buC49a8vTAlfJ+tyDbU6lRiCPBfyXEhExxUelVWWwl/0IvNQgEIF55+cG7G5cJWEnNlZn/HJiJtGZ67NtI+HJh/Q4wVae9PtQv/8ZoiJTDie+H40p2n1nPUWQ0eq5kI5aVzv+6mJuAb12hXDtEkA6AlOgiCxImj3ZGIpU3EZr2vJmZJrl7CIuRJ8dOIrIMaoEZP+e2b+tj1CEYjIFXjP6O1i68obPQ9u/s6SYXpY/+RzBu9dQ67aIJGx25oqVvG3mafq8/IiBXR7bNpQuGEa4aTZYzDU2mdz+7IiTh093HQfCOoOAixHAYwGfvqrkki2LXfw7Rd9w61DckbGI0WcRWEliYDTM0ctPbDD17PlvOEXZDEJ2CWqtPMZ/bkgMAPg+B0GA7MTdYmsJrQtO7R4A3C/+sW4xm2gqZKKEj00LeK8PmeKmYq1HIxcL8sjpulu7DYyIwm/DS52z2zgDm8vsuTNCWwsWjsZANp/VdHS5Tsbl+tb6mfj6zOa0ZYHI9gWbQWL0MZB+qcS6W6b9INZFMawrMncG3sBlJ7vs71DudT3LngG1YzJ/oGCXOn/Fh+8AqayHJMPO+t+RDQEvW1f3OSjgRygMXJALEUICW3sDEiqYxJB+NclN9/0tVm8IGERWphAwfo/2H35zBYOgPRatniutY9Tqbrmtx8zjLjLiGtdWQi5A3dIynBLDwehAuHtiz1m/aeBcJgokKQtf1AXGnyi9WWBEq7lhUPFGIRwVOqGPfCYF
 who69Yyo
 ZUI0TppvivjN/M0YEkrUkIzTH9m2U8QFIB6dAO+5mOTCCZsbVNl2SFNz7N4M4rvQ2CREo617x4wNjTuYt/+ATB1Y3wzX3eFZ7RnXt/Yn3u2JP9LuEuVNxzvY2AZdN/V27p4TQL6PmOxEJIJovBT983Ynffdo/PrqcM6ECZzDcuJ+oy8MZMQIJmx2jFLVm/7GOKeuPWA233QHLKMdOsFvpMcFwpHeb8De9ROmr029L+Ti6EwgVTXvO9OkD0LydKDJST0d0EWZ5c1Z8pMCLihxYiRWE5ovVtbyL6cg9NeQome+1KBDqgCp4MQnSgNyzZKz36cRNTJ1NuPMjkOIL5egSyt1o3gtW2Hcj5GVGEEHvPQ/XwfvJioakqfYcqGGXcv2IGcTj+Q4eYmHUo2L3xAr4EF4BxIyer2cjZzLbCl+ZVZndd69N0Fqz/VfwnF12ixXAR974lNE422o5oryP2qnOXcUEzc6JJgJjS97xtVD88URyVU29++lOPv3lWTYM1TPJGq7rTu+mn+um89Z6rjv7KbCVka6utHZ4LBPb0Muck/AZaeG/D7SyPGZuIJjGx8QI+19E1ysw+0vN6h0=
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
> - [Medium] hugetlbfs: hugetlbfs_punch_hole() returns 0 after skipping
>   poisoned zeroing
> --
> 
> commit 10e594970336fba5e54c0460340f4363d308515f
> Author: David Hildenbrand (Arm) <david@kernel.org>
> 
> hugetlbfs: don't zero poisoned pages in a hole punch
> 
> This commit skips calling folio_zero_segment() in
> hugetlbfs_zero_partial_page() when the target hugetlb folio has
> PG_hwpoison set.
> 
>> diff --git a/fs/hugetlbfs/inode.c b/fs/hugetlbfs/inode.c
>> index 8ac8925d7ad8b..dd0cc0384a181 100644
>> --- a/fs/hugetlbfs/inode.c
>> +++ b/fs/hugetlbfs/inode.c
>> @@ -656,7 +656,8 @@ static void hugetlbfs_zero_partial_page(struct hstate *h,
>>  	if (!end)
>>  		end = huge_page_size(h);
>>  
>> -	folio_zero_segment(folio, (size_t)start, (size_t)end);
>> +	if (!folio_test_hwpoison(folio))
>> +		folio_zero_segment(folio, (size_t)start, (size_t)end);
>>  
>>  	folio_unlock(folio);
>>  	folio_put(folio);
> 
> [Severity: Medium]
> Should hugetlbfs_zero_partial_page() return -EIO here so
> hugetlbfs_punch_hole() does not silently report success when zeroing is
> skipped?

I don't think so.

-- 
Cheers,

David

