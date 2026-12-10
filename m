Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 809E2606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 21:31:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NazeRfmM
Received: by kanga.kvack.org (Postfix)
	id 5E7C76B099C; Thu, 10 Dec 2026 16:31:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5BF8D6B099D; Thu, 10 Dec 2026 16:31:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4D5876B099E; Thu, 10 Dec 2026 16:31:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 271806B099C
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 16:31:36 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id A9B328087D
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 21:31:35 +0000 (UTC)
X-FDA: 85529370150.10.464873D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf22.hostedemail.com (Postfix) with ESMTP id E7C2AC0011
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 21:31:33 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NazeRfmM;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of vbabka@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=vbabka@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796938294;
	b=RWzWwAbhZGwB6FwRUebOWLiS8DtazubwlccfA9t6ATIVVk0LNQ+e0QEKbevDSmP3dXjjBG
	spALRszEayrB2KEPJAXmIm4PDQr8Z3YWrWfps5zETubrjPsmuHlLfUl2PYoHMpCwehEize
	mTzM/cFES5flQybcRNwBI2v/05SwOIY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796938294;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5frenXk5ScRh9nizYiriStF6qu4cIaugV+0NA+8cVoQ=;
	b=1D0s7HUt555gORZIcSDQQQA09CfP+NXdfSivU5/324cxF2YC59f+aSNKhzBTw9UgothDjd
	F49k3f4DwDM2ErNRZSkzsdwWNJWWvqSgwZ9fkWxNYWFnpi2fxfG0QFNbKCV0r7J5P0niMJ
	i/nLD95ugbdBEYyzgvz2KRMzMbNOfWw=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NazeRfmM;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of vbabka@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=vbabka@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2F6FE60A89;
	Thu, 10 Dec 2026 21:31:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54A291F0092B;
	Thu, 10 Dec 2026 21:31:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796938292;
	bh=5frenXk5ScRh9nizYiriStF6qu4cIaugV+0NA+8cVoQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=NazeRfmMLHRg1l4OPJiPLJKbkm+t+xOT0eL3vhaO2SQTsY16fHR7cAzZn99I5kw3K
	 BSk5eHsFu7nT8nyjrbkLAzU+3Vv5gFuhcTVLNhBnUsPhMmqpRY/DWS2Nge3XHtm7zX
	 vObGsjt383Jdv5frkn3xypa2ST2iafVMGuIc6SGmResb/JirdaBpLHs1uk8OG2Vh3o
	 ikYGwbDqJx01lP+wRVLkiIYGJgluFpr8FpFt2BuuF9VkeUS3cjuyEBOrkqMbxJXSe4
	 rqVxQGy2djyDqROxRnpdkU/Dr46a4Fj0+KXgjSNOrbWGFJby3/nMm/RHU3CPD+zxgR
	 pzzAPRUPLPLQg==
Message-ID: <77c72cb4-dac7-4b3b-b346-cca1563ac94c@kernel.org>
Date: Thu, 10 Dec 2026 22:31:27 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/4] mm: only set the refcount after fully preparing pages
Content-Language: en-US
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
 Michal Hocko <mhocko@suse.com>, Andrew Morton <akpm@linux-foundation.org>,
 Jan Kara <jack@suse.cz>, Kiryl Shutsemau <kas@kernel.org>,
 John Hubbard <jhubbard@nvidia.com>, Johannes Weiner <hannes@cmpxchg.org>,
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Oscar Salvador <osalvador@suse.de>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org, stable@vger.kernel.org,
 Chris Mason <mason@kernel.org>
References: <20261209-set_page_refcounted-v1-0-9608eebc4f7d@kernel.org>
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Autocrypt: addr=vbabka@kernel.org; keydata=
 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
In-Reply-To: <20261209-set_page_refcounted-v1-0-9608eebc4f7d@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 38xwc4et1sj4inibky57hx3x73nmc1q8
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: E7C2AC0011
X-Rspamd-Server: rspam07
X-HE-Tag: 1796938293-560184
X-HE-Meta: U2FsdGVkX18rqlphjZSKV2BgZrEyPv2DntmjMySBoZ1hEAqz9U7x9sSVuIlpskNCZ/5AyJV5P/AFWh6FSKYQWupi5k8UFAlLMrZw5QVeMot82gBwZObLTcA9NXbjA7X3iUaQPuUtNK7VEsVANwH/u+hiRm+3BPW+K05n57PYzLP0DbKuStnKNdy7YtCwQYjbVLJtNhBG+S1VGzoshy4EhIoN5eK4x+eDUY+870TPJAMn53cnCB7PBvtkhAd3jcy9MyuhBj8THAzTgwKyGNFUxOz0kfeonbk8b3r5HnGoo1i+a5eFQKhuL7ieht1DkGd7FmuFoRZsjcBzOhXDYDKAW2l5Nq2f5vxacUramLr2lIjFNqzAzPqUFIwMTMdfXYobF0XwzrlP6DHyM/E/e4f43sE2MmSEWVGbC8EyRkZrYpyKVh8KZa7QsreNR14iXVsyxGzIZuijYBt8LY8zxdqO0FATLiPYXSLL7ZdKbKzrtv5B+CmNCZLqGEOI314FbaLOHlUe9zBjIxddmdmufZmK9KS6vrmKV1hvTB88K0DGT8/3d5Ga1ouUapRPeHuBn0YQUYZQ9IkR4Aq/WiNTRT8O2v/B7DO8US7wvj0ZS88UI/tkBl6T5Cm4GyxcoZNPxwAwahRZ6KDouCDyxip0UuM/nsHAMzx4wtyyKpnvilAUtoxzaxQtuqwxNHYA36iuJa24+HMKwxMIPgovokiYBHq+cKUnx7N21TmzivCLjX98RV3SGDzydMfNZGVUcQKHt3F2dRanV1CbBkdGMo43ZN7OljmidSJDW4aKCNQpzYbgZGeKC1E3rmxB4lmz7a0h+wk4iTgj4e9tqxfBnY9/OQMsJEflnraJHzKRnvwvNZqcLQUlBs5XCTKIxyIy2STKROCywtlgDIbHBlkdFnWcwKp40StvmGamTR5mD3k1jU5QqIANjDMWsluvcxXE95Lg4l3ryO8k16mQmyYdfaUwzjS
 Jl4zQbmj
 g0GzCXrLNRH5N6/RyP7C+ZKd+CEchYP3QbMWmI8nvkU2+ECqVjEr3HfqsLC8lEUKXcFGaCxaPm+F1xWXzUT0/Idy3Q7R/IP3ovvw245MPuOKNANyuGPeg0OZDcNyDfSYTVX6Trr2HNCcdw7bMEx5+n4ldJRF0qlMC8HR9H6pc9eFgwVDBwrCpUL4pvj9/Dfa7DrTbbNoDcnuNb8SFtz7/3rLZLdnOWjTos/zjb7RMbDHYaB0HTWsuko+TvUz4c2aHWcSluxPKez4XZfr3R0VnBXjS1DuEzp5bIOKMsKw9ogsjjSOgBYo6SLrx6Lyn3U/84C3FMMy45mEW+n+JVjZ+7cwgbgDPouvbVtVau+pKNSrp9yHV55tXnJ6o8klAedJpg6mOw3P9d/TJiC6CZ/nhl10Xkjn+Frl5M+YCxYjOjWlARMDo/RFbHUc31WOWSWymUmjMLJrFUy7qQvLrgShXh/N2vLea6DLirAjHggxiuUUoJq3a1xx2RVwrzHnihJN6Eweb
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/9/26 21:20, David Hildenbrand (Arm) wrote:
> Hi,
> 
> the issue in #2 was reported by AI, but I concluded that we should do
> this properly and always initialize the (compound) page / folio before
> setting the refcount to 1 and allowing for speculative references.
> 
> Patches #3 and #4 are consistency cleanups, not fixes.
> 
> This should likely go through page_alloc.git.
> 
> I am not touching kho_init_folio(), which also sets the refcount before
> prep_compound_page() (but the refcount is likely already 1 from
> memblock), and callers that call page_rmappable_folio() after
> set_page_refcounted() (nothing relevant should care about that flag for
> now).
> 
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
> Chris Mason (1):
>       mm/compaction: call set_page_refcounted() after preparing the new page
> 
> David Hildenbrand (Arm) (3):
>       mm: use release semantics in set_page_refcounted()
>       mm/page_alloc: call set_page_refcounted() after preparing the split pages
>       mm/memremap: call set_page_refcounted() after preparing the new page
> 
>  mm/compaction.c | 2 +-
>  mm/internal.h   | 9 ++++++---
>  mm/memremap.c   | 4 ++--
>  mm/page_alloc.c | 3 +--
>  4 files changed, 10 insertions(+), 8 deletions(-)

Applied to page_alloc/for-7.5/refcount-release and merged to for-next, thanks!

> ---
> base-commit: 19eb226df2a55785b9234d086fc69673fe31e671
> change-id: 20261208-set_page_refcounted-1d37f721510b
> 
> Best regards,
> --  
> David Hildenbrand (Arm) <david@kernel.org>
> 


