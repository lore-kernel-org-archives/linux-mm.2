Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CBC79606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 04:58:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=A5pLsnyG
Received: by kanga.kvack.org (Postfix)
	id BC82E6B05B1; Mon,  7 Dec 2026 23:58:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B79936B05B2; Mon,  7 Dec 2026 23:58:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A66BC6B05B3; Mon,  7 Dec 2026 23:58:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 7FB8F6B05B1
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 23:58:35 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 27A7340BC0
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 04:58:34 +0000 (UTC)
X-FDA: 85519610148.05.940E576
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf08.hostedemail.com (Postfix) with ESMTP id 24CC8160006
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 04:58:31 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=A5pLsnyG;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf08.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796705912;
	b=SBgok95WpIVsXJMnLr8XufsssAuaDTFuCosiP1EAzDNFj2ZNnwuLmNTCAJsUQqq6MD/EXR
	aTzu5AygOsZHYk70Z91mYs/EABiOZBWeD9la5Rers2AYGIN70lmLAejL7AsRTamRSKki1t
	RI/YCsn9pltb6rgOT2nN436Ak78YSjM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796705912;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5WmE+57s6K5xS6iWixDE1Q9bM9NW03EJXm9/TaAU95o=;
	b=OjwKGLNkTII2zTR+HOqFaisLNccw5ZG1BZkpooVr3iEYv6TeevTOAbDlGPXVCK2mHqGIBA
	fwDX9AsANlOKmVE0l+R82sh7TmMSsh72Nc0CjAGqL0+LDkHCNpx9Tcyom71NotFtPylTVY
	16J/AFa9eRQ8uPBExDlhJCV6R9H8VeE=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=A5pLsnyG;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf08.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 971001476;
	Mon,  7 Dec 2026 20:58:28 -0800 (PST)
Received: from [10.164.19.53] (unknown [10.164.19.53])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 81ED93F7B4;
	Mon,  7 Dec 2026 20:58:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796705911; bh=aqRKr0VSTQ/F9tJekjJZ6Oh6ZPdZjBAoqU6QzdC7Z6s=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=A5pLsnyGulXdRF6eln0kH0LRy8v3BC8xu5mlTiOuS/BpZXfNIfV+E2eX4ubnCXreH
	 8UOXpm32tsdOeEYMaEzq+i5Bhm9JCmXpLRmse1+MpbPvugyiBSQLfarRnQ3lAvoVhE
	 SALL2SMSKSWAt+y1sA4dWjhNI/XhhAmiKeqdk4+c=
Message-ID: <0d1ccc51-278f-49f2-b290-8feb8635c25f@arm.com>
Date: Tue, 8 Dec 2026 10:28:23 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/4] mm: page_alloc: move change_pageblock_range() up
To: "Kiryl Shutsemau (Meta)" <kas@kernel.org>,
 Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 Zi Yan <ziy@nvidia.com>, Rik van Riel <riel@surriel.com>,
 Qi Wu <shijing.wuqi@linux.alibaba.com>, Harry Yoo <harry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Mel Gorman <mgorman@techsingularity.net>,
 David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, kernel-team@meta.com
References: <20261207182441.2810512-1-kas@kernel.org>
 <20261207182441.2810512-4-kas@kernel.org>
Content-Language: en-US
From: Dev Jain <dev.jain@arm.com>
In-Reply-To: <20261207182441.2810512-4-kas@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: ksherzgyap7jzqqi7m81hqxd119deecp
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 24CC8160006
X-HE-Tag: 1796705911-273772
X-HE-Meta: U2FsdGVkX18L8CXsaYM984cvv0MB4DrMH5uckrOxGA5T+Wxg7FzeE8RSiDL27I/5zMxdq+8nsPJG41Gp/q2+CPJK3jYGs0FHmlRG4KygWjbXFWf0w9gk1Y2NEcNyBb2rsz9WaUgSO7vsNPoH+tdxoqPYQ9/Jcci2A8ybRvjOBkex8vHrHbkh8DZn+KHvrp9b8hR9+xyxqkzVXYDhNzNALVl6HPrCsoTx1xywJHMce9nrWfvPrq/YDzpBfIwzgbG87IudG+zZtajpR5btPVc8OemiPgYS8yCyqKQGxLWMcriE/KT/ymOqL9sCdYQKjawEpg/uO1/L0TAsDfyrKjPr3j2eP1gZc6/cYBn+jKhxtvXV8laeSpx54sdxQZVPI1EyflQiUdf6diM1K32xxjAN9XXTbCaLloxP6i9RfB8vnXw0eTiB4nTS6TI217QEkldu/n2Iiy7jxPKz1kOJ0IVNc/2sGlij7G5X/1L8/4NWt577HyQzJO9gcYBvrgprdbY8+AcU0L06OD2h0UHjf1LzCKsudEho2LZFS2QrbYqkY+MP2HUy2ED/NRKrDVrlqhJLeNIYkFsajYQWJS5eF/e9vU09jatRFUBjIU3Pl/phRdxwYsJkwcxLYioO0kfQl6gs/Q/m0kDi+6WL9j56WRHTUVZKMIQFCt2is9JzpfbsMSNY7KhcP9ijDdhYzPRJSHSzRtdWYN8CmlUdmrfQzuaidN20RqjjuuE4COEcUUFfSGALUjuV8D9x5mxGNGtjfOznLzWa19WSB9JC4BETB8v5WhdNp2hoBuEiQBMGeoNKVpJP+BtlObF5ZSTpIggHlYS7ZT7sRdy8YNeS90xkHt7Q44pRyONa+N4tf0mBMMH5okPDh87dJ0Z+G5RvwtuiF8lCM1DspA0cXEfWVC7Kaot8q6rDY5gQgjLRS0Y/rBFZ9xQGl7fpNCIWsWcWYJ621oKdznO8Nw9e/cWl3h9Lqjt
 bt0rWJf9
 ZLLvRMeTeSWkx7pm/9a0IgdbJXCs8d1Aor9XdrHa2/qU5AD0fA2MjOhMSBd3HyYNIbBiPLgiwIHuz3amIw6EJo5bTaf23hSK5JFvLYwfqjqjonA6+u6qtrAGcRggXL9ZySgCk9B4cuojSK+aoS8x3OM2T1EUUpgVetPbpqfhxGExPbR36Xd+duLaKG1s5x65l51h0QarnRqm4jxcXMx0SueZ3JjpZutFPtnbz0PmcQ6JrTmoqOHdskmJ6k/nnharJe7TpELoafVIOGSu+XKnlvkDYtfRGgJkcUtp9kDDcFuHGQKjX4bbxn4fMZhuut1Qkx0OrVllZ/SF1hdI7at9tBaeeVT8cZPy6EgwrnK9F+MwCxUjI60G2dCbGbVl9KiSH7NxVTMo2YU8iANXUvI2fEgd8ElUb7Yx+dHziZCQ2xWWbXx4qhHNPg8aSfSrDp7jRAhwOufOAWzd7OkGmJGVCsMRzAPnMSU++kYePzEI9SB/5Ce/T238kozLH/UmOlPe279xF4tzNxXMGz305wqE8VglE06IHMgRtI7eOSurojGnv24eAcYkWF+i+eib1A97q5lz4ka1nqUkGkFbMdgpW1tlszw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 07/12/26 11:54 pm, Kiryl Shutsemau (Meta) wrote:
> Move change_pageblock_range() next to set_pageblock_migratetype(), above
> compaction_capture().  No functional change.
> 
> Preparation for converting a whole block taken by compaction_capture().
> 
> Signed-off-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
> ---

Reviewed-by: Dev Jain <dev.jain@arm.com>


>  mm/page_alloc.c | 22 +++++++++++-----------
>  1 file changed, 11 insertions(+), 11 deletions(-)
> 
> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index 0bc2c81fe8f8..bcd984d4ef70 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c
> @@ -545,6 +545,17 @@ static void set_pageblock_migratetype(struct page *page,
>  				  PAGEBLOCK_MIGRATETYPE_MASK | PAGEBLOCK_ISO_MASK);
>  }
>  
> +static void change_pageblock_range(struct page *pageblock_page,
> +				   int start_order, int migratetype)
> +{
> +	int nr_pageblocks = 1 << (start_order - pageblock_order);
> +
> +	while (nr_pageblocks--) {
> +		set_pageblock_migratetype(pageblock_page, migratetype);
> +		pageblock_page += pageblock_nr_pages;
> +	}
> +}
> +
>  void __meminit init_pageblock_migratetype(struct page *page,
>  					  enum migratetype migratetype,
>  					  bool isolate)
> @@ -910,17 +921,6 @@ buddy_merge_likely(unsigned long pfn, unsigned long buddy_pfn,
>  			NULL) != NULL;
>  }
>  
> -static void change_pageblock_range(struct page *pageblock_page,
> -				   int start_order, int migratetype)
> -{
> -	int nr_pageblocks = 1 << (start_order - pageblock_order);
> -
> -	while (nr_pageblocks--) {
> -		set_pageblock_migratetype(pageblock_page, migratetype);
> -		pageblock_page += pageblock_nr_pages;
> -	}
> -}
> -
>  /*
>   * Freeing function for a buddy system allocator.
>   *


