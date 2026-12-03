Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BDC77606A32D
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 12:48:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FNTxgM95
Received: by kanga.kvack.org (Postfix)
	id 6B4386B05B6; Thu,  3 Dec 2026 07:48:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 68BF06B05C2; Thu,  3 Dec 2026 07:48:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 57A7A6B05C3; Thu,  3 Dec 2026 07:48:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0C5D36B05B6
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 07:48:13 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 9411BA8245
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:48:12 +0000 (UTC)
X-FDA: 85502649624.27.AB9B44D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf20.hostedemail.com (Postfix) with ESMTP id 298FF1C0007
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:48:10 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FNTxgM95;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796302090;
	b=eclMwPayaBlCehmCrWdBXSRIVEiaLlQfS0WuBa6MprrM7WbNpdhg3mD1j0ahuRMf6Mz/JB
	Ikm7s3Sjs1icOHe1mzkM5URjeumUktAcwZcEU9qxx0m3iRoV2OyrszpB12QbcSWviVAO7R
	qo+0PW3AS1cftYkIVJQ1m9wbmE3K6X4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796302090;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+lFbf3sTNjawVEp9X7RgNEzKFFwE2ZXXE4mVuHmcsjE=;
	b=qRvq4ZKi5r6/bxTei7EkR2VhYratMHc7muhX0yK5spx0lm7HodKJXxQ8sFarWhWQr/Zp8x
	sjTBCDfJp99CJpCmmiF2xucD83l8+PjcLnKy95VzsVBMQ8Mv6FAF+SW7ZcC2qHg9+lRh4E
	7T3ghH0dYBp5ix8m+Ycv9NtseEbASKc=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FNTxgM95;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B4D73611B6;
	Thu,  3 Dec 2026 12:48:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 971D01F000C1;
	Thu,  3 Dec 2026 12:47:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796302089;
	bh=+lFbf3sTNjawVEp9X7RgNEzKFFwE2ZXXE4mVuHmcsjE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=FNTxgM95GnLtDWGYARm4fd680I02Hhk+BfdbpGZniengWJXi/i0jleBPlnetaZtW1
	 YX3MR51O6tREPRVv9OaOYkW/KOYIwqBxtsPsg1Q/mDAx0ls4Asvf1wcGYOFAFKG9k7
	 IyVGJEA1sXaaqicWDebtLSmWUSq5QgZN+6W8DHTn1b80Ow/Lv7Ns2OXMw6n0YbUz4d
	 grTl9xuOHEpxHJ/zwoYXeZ68RuPyqgndg7bxZnLkOMRSWraNOCsNq5guS8kGJl4ViA
	 o31su+E/RA4SbTCZmNYZb7tmY0TVpiwBQamFyrNcqXsEpOQoO1AI8UM/qo7aIg+v77
	 gGY3YlNCu7+kA==
Message-ID: <03c0c584-94cd-4c4c-b144-3d73419b339a@kernel.org>
Date: Thu, 3 Dec 2026 13:47:49 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 23/35] mm/hugetlb: check EOF for UFFDIO_COPY and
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
 Jiaqi Yan <jiaqiyan@google.com>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-23-9bbeabb555d2@kernel.org>
 <sashiko-outbox-247746@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <sashiko-outbox-247746@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: ztfxhx3e9uiznt4jpwuwx4966ehzy518
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 298FF1C0007
X-Rspam-User:
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796302090-174134
X-HE-Meta: U2FsdGVkX1+rYyKTHz8OOfpY7Rf+c5WsXQtUDOHVUAv8UmjxsJmkllXrczc4Xu1jRmo2gzI7Md3tnGSuKtBk76tTTJRQXGY9/BjAMqAdDv6OvEXuJlbHjrzBoVM9/PW+oazpSWEyrWOpDfbAob9sG8L5oCJc4uMiU52ZvgCu1avO5jy6Ke+tOO0UzMo6Hyy1aT9HgWbtbe3I9neGlqQnsqWM/opMVTQijwKHJwIm9Xym1G5+iKUy6oBEUy5vozv6pLimU4tjmBNscQpKshV1cQAVMJ4SLDMSinThXkuVT8AGRgnDeD3F5LB0tltzEOJcYpz4CwhFNXuVFVCWPUvs2BhOYl9oxs25fbLswoDF2PIhPh2DnhbgxUNb/Vh8dmjxMHPG4yqcbQ1Wx1UvQkZkzaE+X9TkMMtNplTtOAO8vS3RYvL7VVuU856cPpaWSaNzMhyvAWrRiPwXWizTEYNHbMuBCJweff74uKVUHStPp2HTOem+ov5jfvDly1itMYr0TqB0KjZHVniazamFGNMUitsbDUZRxwl0OVAHXDfcm+us7fHzGRePMIzN2n0zFLulfP6sgoOlj9AZe8okeGw7v4FUcj3ir0D1d6ZIFAv5qgu5oPFDRCguwZ84aMBtC94m875AOoqwCL5GzVKLw3mS3Gd6zvnGP0d9cqRsUgDjdk07pYyWCPKuOqlMumXCsT7iz8fDfzUlyhJ6GqXi/lm43z4pB/lbcuNtEDnWtXID//Ne0VgqNGjIrjct4cPWN5aHg7oIzb93n6WqAMuU4bnJNOitkKcKg65O6IF5MTXew+HhE3NR5TYSQi1n4H9/4tJSxAJL7ha0xrqW1w7F4WGjbvIW+wtKbsvzNZyZD4nEra7yT50v3Q98zFU+I0u4YzQTpb0SerilIkr4+sNhAvbU8gfsxrafo/hdv+6XYXiytmn8IMdmlcKxmc+bEViGGHf5r3K4ulPjuxopCjYY1cZ
 VAiJy3+x
 oGdJ42QutV8FomrNY7AuYqTn+a1i9bwQqCkjGptysPthxeAlEsdRcCItCowAh5+OZWnlBLKsXbLx3g4dYgDbYUBZFnnPZYKUwh3BYFX0yCI0IbaPdy5VbFoltJWum5EhJ8lzACG1GxAhYVYvU2RPQ3wPRR+PsFyq3uyonErIdGvUEG4PwCubk5IEAuHN+ydjaxUYwFKbtOECo5KB6dsRyrbtPGOSI3y9PvYLm22c+sgg+f3E+XHflqWeESknAfvBAX67HwXSEsZ40+NYVZw57El4HrMuDM4QNgG2sst135d/qEx23b5MfZZNPzHSaTGG7YtHHM4QTQl0rExki+Wc5v3jlW1qO1wRjDHz007StzvW+HELtxYfnKhWQCer2qYllOgvtKcKqcrTvcSxhDjB8+BviaRAnoWD/Uzgw/cltzOphdwyUFcZEQsrfPQGLk41lMcJGddrrvt8SbKOyhxWaTsFQpHhqTzlCp0o5X8hPXxhGd6Ny9e4GXq4tbpoeaY1h7BgV71tbkVk0Pn2yimYDJ/ytFz3h6IBRdnxjAUO65ZAq99YG9HQJhL+DvBlsN5G2dfhthBQaDiuFfpb5JCYlLyocw/aCK8Fhq7oD
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>>  out_release_unlock:
> 
> [Severity: Medium]
> Can a concurrent truncation still leave PTE_MARKER_POISONED installed past
> EOF on a MAP_SHARED VMA?

Yes, and I don't care about that.

-- 
Cheers,

David

