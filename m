Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C7BCA606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 01:23:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=s/TLGf3M
Received: by kanga.kvack.org (Postfix)
	id AED886B05B5; Mon, 14 Dec 2026 20:23:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A9D0E6B05B6; Mon, 14 Dec 2026 20:23:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 965FD6B05B7; Mon, 14 Dec 2026 20:23:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 565246B05B5
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:23:50 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 74D9214056D
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 01:23:49 +0000 (UTC)
X-FDA: 85544470578.06.B17DE89
Received: from mta1.migadu.com (out-229.mta1.migadu.com [95.215.58.229])
	by imf24.hostedemail.com (Postfix) with ESMTP id 50F23180011
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 01:23:47 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="s/TLGf3M";
	spf=pass (imf24.hostedemail.com: domain of baoquan.he@linux.dev designates 95.215.58.229 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797297827;
	b=m30NMPonE6k5H9Yg+aHZ+4pqirLBAvYz3hV6SUumue6hgkeejzTIx5DJHhqlp/YJMBE+FV
	82qCvh6R64mxQU9wZWUxxB3E1Ri+VZoyvGK4SdcVSz5H/57LlCk+T84affIMilq0oIhZq6
	SfPYhGgyiuXNV1WjRzcoNqjKq5+5vpY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797297827;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FqwA86o8S+aeP8RhfEUVnzTxfoPmwWNiQqqYaTyUbAM=;
	b=jkm2l6a+IrumSK6GKiiIbFwy5WKl3qDan0PcU40DMaZN+CWPx22YrP3G36EKfJcl1z7lgd
	Pm06OegssOEJ/UqRTXqTF5xX/eEnrqYfYTFHoxKghRge5gxhoQR3y5wxatbJnjQTFT5qjY
	ck4CUlyaHvjtRJXuKzrUvmGHLfTYtk0=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="s/TLGf3M";
	spf=pass (imf24.hostedemail.com: domain of baoquan.he@linux.dev designates 95.215.58.229 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=XWKOx+OABBYfyKx+/TTfznELQq8zUbSbE4DEuJ7Xr5Y=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797297824; v=1; x=1797902624;
 b=s/TLGf3MDAaQz8bzS+cYNhlKBtwhRNKKxffgwyL4cFOKh/uH3qivzq5AYgML2gCQKbytB4nA
 mr8WczX9TtZnl/1QiAN/FyGnDhsY+xGH6Uyr10YAXxeWfn6uZ1U8bJisSUKwJ2GfuvQ142w/MR5
 JT+mVFtLc1IYoqmF8DaoszU4=
X-Envelope-To: linux-mm@kvack.org
Received: by mta12.migadu.com with ESMTPS id 0090a181a53d767f;
	Tue, 15 Dec 2026 01:23:43 +0000
X-Mizu-Trace-ID: 0090a181a53d767f
X-Migadu-Flow: FLOW_OUT
Date: Tue, 15 Dec 2026 09:23:38 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: "Barry Song (Xiaomi)" <baohua@kernel.org>
Cc: akpm@linux-foundation.org, david@kernel.org, kasong@tencent.com,
	axelrasmussen@google.com, baolin.wang@linux.alibaba.com,
	hannes@cmpxchg.org, kaleshsingh@google.com,
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, mason@kernel.org,
	mhocko@kernel.org, qi.zheng@linux.dev, shakeel.butt@linux.dev,
	stable@vger.kernel.org, weixugc@google.com, yuanchu@google.com,
	yuzhao@google.com, Kairui Song <ryncsn@gmail.com>
Subject: Re: [PATCH v2] mm/mglru: Fix a potential memory leak in
 reset_bloom_filter()
Message-ID: <ayCWmjCDllHxyzl4@fedora>
References: <20261214200839.47372-1-baohua@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214200839.47372-1-baohua@kernel.org>
X-Stat-Signature: hqzbw7ftjg988ranspu8xg7sn3sooocc
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 50F23180011
X-Rspamd-Server: rspam01
X-HE-Tag: 1797297827-893624
X-HE-Meta: U2FsdGVkX1/GAz3r2cgbdTzwnEmO3mAvzhKdtz28epNX5Pqb12hgJHM/iP9RJPkMXmDximLTN1yiRDCz3Kd/Zav10DOT3cCPbVSPXBsPu58vDMTkD6gZXrrCMguyobaE/ZKywZbm1RHdM8s5S3o2OXgWOWUNpNw76cncLVRGZs9emA3OmDufKMC0fbUJb2OOfyrOvIX+gFobyb/bZHByhPkQDE+QAm2xBl5IdjB1sRByNEShJqfXjdQIFDLYy7P8p24FjCSYV/m+PZbuMXPN328pbaJysSxbFIRplppx4stiI8ZTixd3wURbH83S2Czu/YQUeSVWcngzAyZhOvK7lXF2FIgJ3BPHm2ql41D66ua82jtwjEBJzgjQPDvpU4x3jfdKsc4WxQnvL2aK8nScJmQGIIzLMn4LL+C5B2j8ObGA7h8yuLuPcg8dH+Z1fktfn3GxqHV3JUJhaj8ZsefUxUauJ2gQArVllRVSIw737J+ZiCMz/J8RulmZu52cdxkmDLRVhKg4Mpz7d7yxcfNDouOMolGDFV46W54AXM2XXscVX3VziPQ+FaFrin8UFSuX8XXe78Q4QAr1SEYXlSxdy17blL6pJHc9OKhqIfZxZ4nOpz/pcFrNJ786t/tk4b/916gW5Ulk8f/3/yUk6VuYmg+J4i1NUeMNI0DY23GHa4k5NaaSow9E5r6TOm6mB0p2wfkaCaRy2XqXcrV7vGN9s4WsQUp4iF7Um0yBWTdN6clzHoQ2orWi7zzdAZujtfkQ6p2EeJmoXNEN4M4YIWkRtVl5B4sF5hnEEQwEiB5NZOBlHbf7+FhiaFmgUl7+6hTS1IKHkpyGD/pl6ZxZoJ2DSfJMYYGJlaqgXlDHGCRJ1M8HixH6Of9NmndRNwmYCVDHgCbHzY75kplVkEMn0gPUg3H3aP4s80/Q1ifE20sb/BowNMIRqteC/3bFrevKXCRyKhRPLXujyjo+Uddkkoo
 ghGHq8kM
 VWHyqvLX2BJlBW0lNBecrhMldcHEJP05t8ZYkZDX6m874Gd7wm8MydQQYxXYdYae6PPqaMnw5J77L0TeUMKFdaykR9NiGDtAls2XW4NMooIXDPSlc4w3uDFT8lfE/exsz0egFMtY1hgiANJgWpUhX+17ZfmDicH7p1iuRaOnJnCqO4oJ8yI2jmkbgMev06TUASTslC8ONDkYFfk7yBb9ULc71aRywLA8sSxEm8OKyw7tMbkT8kUTvPRIzYpjuminuQWV5/iGkZ8lqnrkZeOfk3PbVceuLwo32w8E6+gLPdJFLv6oqyjvt/9+gh5Djf0prRG1JGqQN81JasnXwW+z69rLaqM4vkGanmDtZ163EfrGKDgngR1HbFBckalExeDBLMwKmkBCMd5q1BJbvgdN9zjELxqAy1+ZlNz1Ybe8gUN2pZr61NsAVYsnFqU1muaFBgqZjsTZ8X6xZnZ/QWGSsMoMpjtvrlJJIsYNmHYwc/pZiI1JrpC3kuWJpC6MR+PBBeohpmrh1479nzcDZhKaoMrqV9KENukHNO6Zz4sK4uKsUZqhTHPeXcMsgDcyq+8UxWC3eELJcEeBIGPI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 at 04:08am, Barry Song (Xiaomi) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> reset_bloom_filter() leaks a Bloom filter if two page table walkers race
> to allocate it for the same lruvec.
> 
> iterate_mm_list() picks the first walker of an iteration under
> mm_list->lock, but that walker calls reset_bloom_filter() after dropping
> the lock. lru_gen_del_mm() can move mm_state->head back to &mm_list->fifo
> in between, which makes the next walker the first one too:
> 
>     walker 1                          walker 2
>     ========                          ========
>     iterate_mm_list()
>       spin_lock(&mm_list->lock)
>       first = true
>       spin_unlock(&mm_list->lock)
>       reset_bloom_filter()
>         filters[gen] == NULL
>                                       iterate_mm_list()
>                                         first = true
>                                         reset_bloom_filter()
>                                           filters[gen] == NULL
>                                           filters[gen] = bitmap_zalloc()
>         filters[gen] = bitmap_zalloc()
> 
> Nothing points to walker 2's filter after that, so it is never freed.
> 
> Fix the race by using cmpxchg() to install the newly allocated Bloom
> filter and bitmap_free() to free it if another walker has already
> installed one.
> 
> Fixes: 7f63cf2d9b9b ("mm: Multi-gen LRU: remove wait_event_killable()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> Suggested-by: Kairui Song <ryncsn@gmail.com>
> [baohua@kernel.org: Changed the title and implemented Kairui's suggested
>  fix using cmpxchg() and bitmap_free()]
> Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
> ---
>  The patch was originally proposed by Chris and passed on to
>  Kairui and Barry by David.
> 
>  v1 -> v2:
>  - Use cmpxchg() and bitmap_free() instead of moving
>    reset_bloom_filter() under mm_list->lock, as suggested by Kairui.
>    This avoids a potential lock ordering inversion on PREEMPT_RT.
>  v1 link:
>  https://lore.kernel.org/all/20261212091933.58467-1-baohua@kernel.org/ 
> 
>  mm/vmscan.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
> 
> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index 5f95176f7969..e4847142b566 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -3180,7 +3180,7 @@ static void reset_bloom_filter(struct lru_gen_mm_state *mm_state, unsigned long
>  	unsigned long *filter;
>  	int gen = filter_gen_from_seq(seq);
>  
> -	filter = mm_state->filters[gen];
> +	filter = READ_ONCE(mm_state->filters[gen]);
>  	if (filter) {
>  		bitmap_clear(filter, 0, BIT(BLOOM_FILTER_SHIFT));
>  		return;
> @@ -3188,7 +3188,8 @@ static void reset_bloom_filter(struct lru_gen_mm_state *mm_state, unsigned long
>  
>  	filter = bitmap_zalloc(BIT(BLOOM_FILTER_SHIFT),
>  			       __GFP_HIGH | __GFP_NOMEMALLOC | __GFP_NOWARN);
> -	WRITE_ONCE(mm_state->filters[gen], filter);
> +	if (filter && cmpxchg(&mm_state->filters[gen], NULL, filter))
> +		bitmap_free(filter);

Reviewed-by: Baoquan He <baoquan.he@linux.dev>

>  }
>  
>  /******************************************************************************
> -- 
> 2.39.3 (Apple Git-146)
> 

