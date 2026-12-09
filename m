Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7A24A606A32D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 09:18:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uewbz3sp
Received: by kanga.kvack.org (Postfix)
	id 9D5476B05B1; Wed,  9 Dec 2026 04:18:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 984FC6B05B3; Wed,  9 Dec 2026 04:18:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 84D396B05B4; Wed,  9 Dec 2026 04:18:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 6526D6B05B1
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:18:50 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 1DACE120336
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:18:49 +0000 (UTC)
X-FDA: 85523894778.05.5835563
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id 4A87840010
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:18:47 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Uewbz3sp;
	spf=pass (imf04.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796807927;
	b=EqEOBWJ1MvQcBsOuoK5kpoBlYu2EKP19De+d8jhDwmH+kWbV9vto/oSbK9btt9HbbCd+ug
	FLoBtKCYaW6x69KczxLEi08JkIkXYNagahlFQee7NrTgpr1394m+dVSWIwfg20WW6wBhMk
	11xgLKqAcwpT2Jc2+DEt/rm+KF7D3N0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796807927;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8/ZYs/h7STbbnC7PLi5L8gP1H+x7Iw5nMmVpL5x/m8Q=;
	b=OHFUkx0nv5kAVR4jCxZ+kL4PhcPh15m2a4RDVh2DCyOHMR4tGYNJSjFFbUnl6d86YK7M2C
	d81zjNG5U54hiDxOhIzTNfrQB6gPbQ5DPG+D301oWl8kq4awJcuJ00/pM4dqH0J3ytXVMH
	pF24s29ds6VBVVdzewYdN1+v87UD6Kk=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Uewbz3sp;
	spf=pass (imf04.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 79EF74083F;
	Wed,  9 Dec 2026 09:18:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15C9F1F00936;
	Wed,  9 Dec 2026 09:18:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796807926;
	bh=8/ZYs/h7STbbnC7PLi5L8gP1H+x7Iw5nMmVpL5x/m8Q=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Uewbz3spOr6x/Nzm3zdad1yAZcZrSGScq+FiD1RxkqN41vlw2oQNu+1KVQgAd4a9+
	 llMaQba+X7chJWrorEgSq4kwJ18x9yuyRHptMPYqLuRGA1i+Y0x0sgE+6gxTXIGISh
	 xIHglEUDf5qe269rffRzAhswUeLiwmj4ZAf9YUYK/DeXu56VU+PDNSl1M7DaSQymZZ
	 onexQoLcudOs+ZFkTBcD9pwd07u2Y8QZiN8DowhlMXUroGWzUrBzhwvfvM8kD5dO9b
	 7XZ6/z5CgB+0Tc1EBQ14o6G0h5gAofUpiiFZ4aUgXkqRlQOFNPH10jaJzPRmd3wyL7
	 3X9mguE2jgKGw==
Message-ID: <2458bc35-4afc-4b3e-8888-b097507c28b4@kernel.org>
Date: Wed, 9 Dec 2026 10:18:28 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 09/33] mm/hugetlb: free surplus folios of other nodes
 on free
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
 <20261208-hugetlb_fixes_2-v3-9-c58829b0625c@kernel.org>
 <sashiko-outbox-257858@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <sashiko-outbox-257858@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 4A87840010
X-Rspam-User:
X-Stat-Signature: 5dtbuh15sm7gdi1yrnodfhea5a13ohg4
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796807927-366124
X-HE-Meta: U2FsdGVkX186d8fMRrLi6g5+laD+fRVdVzDweFVQxUxXlcbXIRgJGMZfRpaXMkpDj+gdtKzBgqP6zRvR5fZbsXUt7izm3mNbkaj2a5X01WtGEaSeOWn34nE6qzESYqliwlIYqwdfs1rHO02RP2QMO1rV978OYWAXdxk7FxdOAvXnRhXfN255nmGCqqwFauxsv49spiwTqLFYAi0TJrMTp+tL7QhA7WSHnAXnVFt9EPph4c8IKBrCvgtwd1FT3ry6aM9+iJMn5sAZ2OV+lyojQwHAyJkqwSx9Nzbm3jQeMvcDIvQzxFARqy9CL89gV5Sr8u8jF18M4LNEUsjsmMZxb3cTZRY5+5Cifz4n2NMlY2eUQ/i1evshfIto65gAcS1gYvIB6BIplQ84Gji4yzvmpBHy4NsrGtBeWxWD6m0e4jnev2v8w8emkQAEr0bzPwY6BwwkAGPlA0FNZ8he+FRcpBd0G/y7A9BPxY6CYz54v3XXAjTfEyT/Lvn044MHkm43FGEFHAVZNKEyB/eBM9MpRKb8etVZ5A2Mpr/3V1C0Ve2s6wdeJN+NddLkEhesXyHTei4Cc38DXcOHsfFLgz9FLo/gQpbE2+O+snOQVhIU/KWmG157BHfEnlCNx25vTGrN38OFibOJli1USX2ToaUuON4wXF5EDI65jojO7PEKpsNTKSdUrscNXn7rWa6KiHQZUtMkr4uJ5fNqqNuBQOAl1jrd9hj2VJ83145w0p9lCGEP95ijup5Xs/VLn4SBylAVeHblVxInQhP+KPqzlpj3g0gdlwzwn/QttkifMs9cTGZ0+lPYTtSUj0SRAH1+07W0GOmyeFXE8Ns0EuM2MCXSudfLRHY/UQ+Ifwg0gH9FcVITpHSzXJnYy9IFP/S19TTAeEzn/d+KtUzqjQ1xZBrl3ceMX9T9p2HMAMLih/Epb2I4/mmhy1qHZ/CXCWAgXobJHTf6lPEKMTIhA/J+2x4
 DZQLCmIn
 WOgNF4eyIyAZz73kuqZj1065lA2Bek9JEENUa13aLVHTxSk7bcWHjFDh0ogb+JDQKEYwKUtlL8iZ2/Ln5co+uYBDT1ylyMQt1ns7AU1HdY+JYuxE6dOP8tGwer1DPVhvixzpB4K0/NFm7/tyi1iAw04bEYkG5Lu4B2A3hDr5nZvfw0ihwCuJ2iNP+eApYtg2BqyiDrTlFYDQ/gXwOy6/jk8bLlKKKKUxqxM2GIbhMf8kZ0Zl6RPtPdj8JWK8/l6FY+RB7oEX9xnMTRH0kAgqCA6wfFv1Iv8kHKxsHv68WbIn5WC7C18UchUb+7KXZw7ZX9NjelSrz12bUzcgnva4/RK3ukG8rZ2R5uP+UqAs52nBxioalfA6MyKoqlgwMJPjD95yUWTUyFmtZtuTV3ak349yymPxZI7+TXG1Wa6a0gPFBFR4PfB3Smbc602UEvyKeZdUZDt16KKXNL/zR3yyutIN2WEbD/7kGAAu648x66imlU7CyBbU+d00E6TIpCX9YfauhqDydnJ7bCzKVak5q0yQDVTV8itDz1oq+vRATtPByVkVWMiZVE7qdVTJeMHZTFZb1PAQfzfYZth8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/9/26 03:26, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] mm: repeated O(N_nodes) scan in free_huge_folio() under
>   hugetlb_lock
> - [Medium] mm/hugetlb: free_huge_folio() only checks head pageblock for
>   isolation

We'll ignore both.

-- 
Cheers,

David

