Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3AD14606A334
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 07:21:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CsFKZiVP
Received: by kanga.kvack.org (Postfix)
	id 1DD9A6B05B3; Mon, 21 Dec 2026 02:21:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1B4FB6B05B4; Mon, 21 Dec 2026 02:21:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0CCB76B05B6; Mon, 21 Dec 2026 02:21:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id DF4746B05B3
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 02:21:19 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 03FB61213B7
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 07:21:17 +0000 (UTC)
X-FDA: 85567144236.24.776E44F
Received: from mta1.migadu.com (out-153.mta1.migadu.com [95.215.58.153])
	by imf15.hostedemail.com (Postfix) with ESMTP id 4E67DA0012
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 07:21:14 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=CsFKZiVP;
	spf=pass (imf15.hostedemail.com: domain of baoquan.he@linux.dev designates 95.215.58.153 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797837676;
	b=h4oFSpT76f9G2xqjoV+YpIM2Vy5jhVvOgUW7PDCdeaSYe7qQCPmNKR1bBKlKxE1DHvVO9w
	top6k6qAuSVGlNg7NjQKa6muYjRlY/DLfvJPZxZvWYVv7DVGOTm5NwVO81EkB1a6QG7o29
	ks+NBLpLcgp5hHTVwQq7jVznl9zShG8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797837676;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RY4XWdo5xS/fCDH2NMeVWv9AlFI4X4OzqW6sx2SkmEE=;
	b=JMU2MBEEgAZ3Nv112XEjkrIuqq3EKvUTb7eY2al4ZsPr7knrmyq2shiRkjqs06SQHK/sdF
	90wQlsPrbdzQ0Af3MUchwDhl36UNDkprR/pWedbgT8YdJxXJnwV592LHk1vYvO+xDFl3Nl
	1oBi83YHTq4GgbIxqmtyJOc12gKqs94=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=CsFKZiVP;
	spf=pass (imf15.hostedemail.com: domain of baoquan.he@linux.dev designates 95.215.58.153 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=UyWQOhM+hL2uGPTfyucyghw98K4YzepBnVPPWBwhCCM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797837670; v=1; x=1798442470;
 b=CsFKZiVP1ETsxRdRcIrqdp7nm6M/Sh9tvC/isUinus5J3aOKQX6oqCu2HnobK091aMeUhP2s
 pdebSueUfH2NszQZ2Afo4+zsCwuC1mgZShTZitCtQGINrtuLHpmt21I2vVDRugU4t5qhFpA83C1
 VZelnK0JUV8+4+3JPjde5A8A=
X-Envelope-To: linux-mm@kvack.org
Received: by mta10.migadu.com with ESMTPS id 6048c2e2acfa76f2;
	Mon, 21 Dec 2026 07:21:10 +0000
X-Mizu-Trace-ID: 6048c2e2acfa76f2
X-Migadu-Flow: FLOW_OUT
Date: Mon, 21 Dec 2026 15:21:03 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: "Barry Song (Xiaomi)" <baohua@kernel.org>
Cc: akpm@linux-foundation.org, linux-mm@kvack.org, kasong@tencent.com,
	hannes@cmpxchg.org, qi.zheng@linux.dev, shakeel.butt@linux.dev,
	axelrasmussen@google.com, baolin.wang@linux.alibaba.com,
	mhocko@kernel.org, wangzicheng@honor.com, ridong.chen@linux.dev,
	hanchuanhua802@gmail.com
Subject: Re: [RFC PATCH 0/6] mm/mglru: allow cross-memcg aging and look-around
Message-ID: <ayjTX2b031-ROjJx@MiWiFi-R3L-srv>
References: <20261220060245.11903-1-baohua@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261220060245.11903-1-baohua@kernel.org>
X-Rspam-User:
X-Rspamd-Queue-Id: 4E67DA0012
X-Rspamd-Server: rspam03
X-Stat-Signature: gdabqp1r1wxd8rg9u339i3zu3uosf4bk
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797837674-993268
X-HE-Meta: U2FsdGVkX19fj/zZRyRBNRCenOieWtVIrcp4AkVNcBLHY1gwSwkcCyiXg7kZeTNiUhj9sRbyyZjTIs0b8y7d+6rOw6s9gifm0+/Qi8GLNTEJComRU0S5CHrKyhU2CNQ0NTYiWMbczYMr2ynyqNDrllnu1yvgCJLIP/0/oHc/t6emrc6lcWzcWuw5UrxSItuHyXPC/7tPjDM3cZjrkgFOHA9uA9jq+YPJ7R7LEcgumBYhBSJ1THXNFePKjA8tzs0i5AjQnObeFGE9PMvwQEbO4LeGdBLmGqQru+wr4vV6KhCPXSJt2h0nB0vU3yQukVB3RNP1yaEwIS6On2lu8umf6Gxe/tOzxJ7AOgvvzTdh0igGsZAxWSc/S9YnJZ+8CCquhieAsz9c29+GgLfD22PZq3Cum4QbKqMz/pJWTlysF7CofwDmcVVH8Q7cTObsvGlKg26fu9loy26Rooe7SAPNDoYlqCJ5iI7QKUM35qgMBHzfc8J7yjeaOb7q0X18pg/CNUYfmxbl4glNP05V85TaHfSezkRGKLUyco/EcBI75MyKSjW9BwQYY47O1Id+Gn++2thZK+5r80pK1KFiEtLalUNGtOIMLqm7ZFcA+Sy3SgRczNjNRNKYg/to/xSh5REqV1dzX/P0iZuVfebqxveLymezR+4iL00MCeIw5bQE9nArh8NyeAd6+H90oB7Msf+c5aIk8jRmUiRbrESBecNumuNE5KQNccZc/4Cv/cTJf/CGGAD2xjMOXF+JURCjBmCBzzCHJbqVRufWqfiii4kIUY4QfCjHoIPK9OBl750b1fdFsdpcEOOXNl5MnBozug76UPodWn8ezq6tNdq73DQ/h5YCM/VMKbc1zPN9XwDmjW0INeBTc6Spp2xLJ0QuzGEwiTBMbkHI9n9uJIIHVryV9vbDNnQTeS+dCCLF3O6kkPcsH0o3zmdD4B9EOifF1wC///RzftWFfm3gOA3e/wJ
 cpHwBZIE
 30PmvYwAWRV9DI16RivWev3cipGWKRjCv3gauoBkFz/lqGxoCsbfZ85HHadL/n9YdeyBwZrXNd+gZcim7WG87SJT4ZTSyKaH5Prpz4cDbnMzGULLGVakZPE34APhu1ETMX25qPWirij3FCj4S5GNjTchkUe9HKNqHSwYebQ3cQJHIaiiRrOYxuRuSn7oReZQBkgq/9YuNI0LMuEXeZA2yukkVePmtR8IuHlK6NCaBY9OtzwdCdgF0+rQ27Air8SC2EtvNAoLXELwFx6W0b6fNHGeRS1egcSOeYZaRJJuIg5OiOYrLFr6slR2oVrDEXE5WYQKsptlcIUOLVUZSAeXg5+F+B1hh71I7pzkypMqHs+9H74z5YTQ/euM4+a3LIUjSYKBZcltmR5yGBECU4Uyi3a9AqzGbDT6VOTbn+pBXlU8xV+tDnKUdrhVPgO3yu5xzSQnfIrkNznvG7f75QXTqqLUIxsFxIVBAEcrfWvBJ2V3KVf/S0OdAaUjZHKfuij3tfMnrpWppJyRdyxY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Barry,

On 12/20/26 at 02:02pm, Barry Song (Xiaomi) wrote:
> Shared file folios, such as those backing system libraries, can be
> mapped by hundreds of processes belonging to different memcgs.
> 
> Currently, both aging and rmap look-around skip folios that do not
> belong to the lruvec being scanned. As a result, even heavily accessed
> shared folios may remain in older generations and eventually become
> eviction candidates, requiring expensive rmap walks to discover their
> accesses.
> 
> Observations on Android show that such folios often reach the rmap
> path with mapcounts in the hundreds, incurring substantial rmap
> overhead. In approximately 98%+ of these cases, folio_referenced()
> finds that the folios have indeed been referenced.
> 
> This series enables cross-memcg access tracking in both aging and
> rmap look-around, allowing shared folios to be promoted in their
> owning lruvec regardless of which memcg is being scanned. This helps
> avoid expensive rmap walks for heavily mapped folios by discovering
> their accesses through more efficient page table scanning.
> 
> Barry Song (Xiaomi) (6):
>   mm/mglru: simplify folio updates in walk_pte_range()
>   mm/mglru: simplify folio updates in lru_gen_look_around()
>   mm/mglru: simplify folio updates in walk_pmd_range_locked()

Move patch 1, 2, 3 to a separate series and add some testing stat? Seems
you could change the behaviour of large folio when page walking even
though they are minor cases.

By the way, do you have testing number for patch 6 change?

Thanks
Baoquan

>   mm/mglru: avoid per-folio RCU read-side locking
>   mm/mglru: remove redundant NULL folio check in walk_update_folio()
>   mm/mglru: track folio accesses across memcg boundaries
> 
>  mm/vmscan.c | 67 +++++++++++++----------------------------------------
>  1 file changed, 16 insertions(+), 51 deletions(-)
> 
> -- 
> 2.39.3 (Apple Git-146)
> 

