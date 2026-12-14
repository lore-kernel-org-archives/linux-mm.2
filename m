Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 751E6606A338
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 02:02:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bWKXlp7J
Received: by kanga.kvack.org (Postfix)
	id 6E23B6B00EF; Sun, 13 Dec 2026 21:02:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 66AD66B05B1; Sun, 13 Dec 2026 21:02:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 532E76B05B2; Sun, 13 Dec 2026 21:02:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id DCDC66B00EF
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 21:02:33 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 50CDD1601FA
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:02:33 +0000 (UTC)
X-FDA: 85540939386.17.7495996
Received: from mta1.migadu.com (out-79.mta1.migadu.com [95.215.58.79])
	by imf25.hostedemail.com (Postfix) with ESMTP id 4F92DA0012
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:02:31 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=bWKXlp7J;
	spf=pass (imf25.hostedemail.com: domain of baoquan.he@linux.dev designates 95.215.58.79 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797213751;
	b=1i+NcuKNHRQlYKzbljnQRqy9Ib8J3wGhxdRhnPWVu7Q93FELYR3KtYp+gFMl4FhYXBxCKL
	gBOiC96cwmLdjCfzRJdaZqMb3f0foPeB3bbyteTJW96/Bj8P3z8HYeEx/+byFIiePBcaNQ
	fRkrfqBkJnA3dUkd+a3JPTfylYS5MKs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797213751;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3FU2Oh1nMSodPLTbeNlwOc1jRcaxPUq2s7CJTRYU/Gg=;
	b=p0aD7wttuEFVC9vbY2dxkGoDn5P/fZblQt7PyUAXdbl+rXDKm7dCMAt4sYXFMrNaYgbOM0
	WEaiXCJITkSwLONUohSLlhX0lDIViMC1YncOE60ygFjokXU87WhKvenO8bo6vzEYkOLZ0w
	Fe9K3fC+q0sQ/HPfAxyBwLI2kGG/NoM=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=bWKXlp7J;
	spf=pass (imf25.hostedemail.com: domain of baoquan.he@linux.dev designates 95.215.58.79 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=kwAzKZ3JieD4eiSFaYtOdQIHuu48mfmVxKEoxAarzlo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797213749; v=1; x=1797818549;
 b=bWKXlp7JiTEBM8OzLT8uGDW+OW63iizn9Hh/drGCoHoZ3uYkq2Nvgu2y6WNWlpvmvzVUKpHe
 Vcg/VFhTZJSg4EgTR/jRpyZWhd0q4LEiTriHz74ZQoQ4gUjtyh2JvdL0aY4be/5PwlM+VysjuLZ
 HH9iuE3kkcbJZL9ZywV1Rd8A=
X-Envelope-To: linux-mm@kvack.org
Received: by mta11.migadu.com with ESMTPS id 3f6f354c67aa7df2;
	Mon, 14 Dec 2026 02:02:29 +0000
X-Mizu-Trace-ID: 3f6f354c67aa7df2
X-Migadu-Flow: FLOW_OUT
Date: Mon, 14 Dec 2026 10:02:26 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: "Barry Song (Xiaomi)" <baohua@kernel.org>
Cc: akpm@linux-foundation.org, kasong@tencent.com, david@kernel.org,
	hannes@cmpxchg.org, mhocko@kernel.org, qi.zheng@linux.dev,
	shakeel.butt@linux.dev, axelrasmussen@google.com,
	yuanchu@google.com, weixugc@google.com,
	baolin.wang@linux.alibaba.com, yuzhao@google.com,
	kaleshsingh@google.com, mason@kernel.org, stable@vger.kernel.org,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm/mglru: reset the Bloom filter under mm_list->lock to
 avoid a memory leak
Message-ID: <ax9OJTwVmc21Gg4-@fedora>
References: <20261212091933.58467-1-baohua@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261212091933.58467-1-baohua@kernel.org>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 4F92DA0012
X-Rspam-User:
X-Stat-Signature: 4pgaw5rm9i83wetza6ri64zmjdrrm9xb
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797213751-483093
X-HE-Meta: U2FsdGVkX1/xqS4yYD8cnxpfstGTrG4kGcc+5oZAZ/1eRsP2s1o2qPRLf6gMXUj5DQv1hTLvOJxZAJvGj8CTAH4c9I8wrdkE6pRAYFL78BnPaJQqNObh7hrMUnRCakkSp+kv7KkVqdckcDTU6/cIkAqPv2mv5+b5+7OnkGgAmzCgDrF8FMCL77nFrOQuuZTdjeNE4/hWX5hw0rD3DsjTbT4UJS3sLbdm9jwVPUX2qY6caPIjLPZ/b3NS1BcLnIHQm3youhtisyf73Hjokq/qZvUutDkaFK2gSp3xfZkRGXG8JLtlqqSsf/TEjODoMWhB6nd8owtG1rHpvg8mhCRzDL8Vm4uz+wot1ZKni1s9j9iDaKtvDRVk2tgIXLesyph9mWaHvqBhWWmrh2n+PamjOyaqAu3SK5hOGHMVP0IR63kcN77ev3H+C0vaDIWjDs55djC15mkKoeD5nhJeB8303W1Y0gJwCppH9CnmVNGnQAVE7n+bBsz6XIAzaALKmwVkcLWQ1gVPV8Nbs64fgg1a8Gpuvkg57AMzC0iZaOYDivweXjL/b+QDOpEWf6i3ptI6spHGtLs7fzMnM6zw5uoMUy3A2d/WTLhIiC4JW5kLlRLp8emzJO+zXltWjpqeJTkV/ZgAzI7zesEd20sB2EN2hdzHbRMG61YExiAJ24IoSvqBgbhmVGQ2rLVN12AyjXhr3U25HLLDBcWmVhPI/OxUDlLKI6An4BaaaOgFqQEgwlxkpBx8tqR4Hr9rFo4ys7wXIPvYIT5zxNITeYlb0XrSCSzyis8CwMwCG0Jqy5Vu0Sb+w3DgY87+UlwlhSR36+KqqVuH9axQUBi3/D7nVlhn4TuwGkagFMtTTLwCMmr5FUy3CRapyu38iVfGpenETt9Pb+H3PT5gq6emDYe2jXYKW/iUriKOtMsNt8UY9CKcAldtBIgoqnU5RwcHWgFyTAacDh3qcaH9VubGIkBOrp9
 05TZKmy6
 JWHrGk5+g3h9g5mju7MRnLl+Z0j+do73ecPSehP7GUxlTdjAHtsN1VKY15v3+MZqwPdrxir3BpDzAYifzW1rtYehW/Q1PzU5NFpZrOuDJZC3z3Nx9aYcBdjW37PbfAjt06rq7CSRaQ7MSmoY2ocRjmVfzjRYS7eYp16q5d8OTbF6NbuCASlx8yl0GKvJPdIKiW5HL2dxE+VhW9g+IuX9rhiKUW5AlIdQkG9drDT3fCqKH4nfaZQ4Gfh07xYsNVKnAm5xtj6bGmo9LPNX0wZzxBR3/8l3ODoFUYunD2o5lZ6HrhX1xUTluOzldGgPDAgJ6MreP/j8QT2h92S9R8RWlJRMSaI5biWJqYAPA5Ht2UAWnX4gyw/ncK2dnonlrFtoQ6t6J54QoNrpSNMuvjuUTwG6Ih6aEoMwLtxcz3KutngzLvErOtNqbjK/z3tE+hkylACP6ET5kRREqOdOOdxuNKSL/G6T1/UzBUVqg+z/Ve6WgooRBj1EI7V8kCs8NkUwZmFTIOJOIM6G8Ym9m8KHaRDcsld5l9EkDZrCftIq1OlLSS4XZpdrYWY1a2iUi1HceW8kxDeJOJgdk3pNo7QzrqnKyZA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/12/26 at 05:19pm, Barry Song (Xiaomi) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> reset_bloom_filter() leaks a Bloom filter if two page table walkers race
> to allocate it for the same lruvec.
> 
> iterate_mm_list() picks the first walker of an iteration under
> mm_list->lock, but that walker calls reset_bloom_filter() after dropping
> the lock. lru_gen_del_mm() can move mm_state->head back to &mm_list->fifo
> in between, which makes the next walker the first one too:

The gap is really tiny, while does exist.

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
> The fix used here is to call reset_bloom_filter() before dropping
> mm_list->lock.
> 
> Fixes: 7f63cf2d9b9b ("mm: Multi-gen LRU: remove wait_event_killable()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> [Barry: Clarify the patch title to highlight the memory leak]
> Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
> ---
>  The patch was originally proposed by Chris and passed on to
>  Kairui and Barry by David.
> 
>  mm/vmscan.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)

LGTM,

Reviewed-by: Baoquan He <baoquan.he@linux.dev>

> 
> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index 5f95176f7969..73ec56bdc4eb 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -3428,11 +3428,11 @@ static bool iterate_mm_list(struct lru_gen_mm_walk *walk, struct mm_struct **ite
>  	if (*iter || last)
>  		reset_mm_stats(walk, last);
>  
> -	spin_unlock(&mm_list->lock);
> -
>  	if (mm && first)
>  		reset_bloom_filter(mm_state, walk->seq + 1);
>  
> +	spin_unlock(&mm_list->lock);
> +
>  	if (*iter)
>  		mmdrop(*iter);
>  
> -- 
> 2.39.3 (Apple Git-146)
> 

