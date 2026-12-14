Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C911E606A321
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 18:03:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZNLcUGwO
Received: by kanga.kvack.org (Postfix)
	id CE39A6B00EF; Mon, 14 Dec 2026 13:03:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CBB796B05B1; Mon, 14 Dec 2026 13:03:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BF8206B05B2; Mon, 14 Dec 2026 13:03:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 5776C6B00EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:03:54 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id D0F2B1C3896
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:03:53 +0000 (UTC)
X-FDA: 85543361946.25.E690FCD
Received: from mta0.migadu.com (out-115.mta0.migadu.com [91.218.175.115])
	by imf02.hostedemail.com (Postfix) with ESMTP id 9398A8000F
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:03:51 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ZNLcUGwO;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf02.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.115 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797271432;
	b=aCDjLXRYsDZrXBrWNCukbhXEzWHZnHpKPCroYF0aRMgwUJHcjjPEBpC4UloIlI4fySXnx5
	IT67rwUWl1KqQAo1QMPWH9NwKc4aaguW88LlwwbHTYTwgLrMTAq2D4vVx5f/3lWSpFAPLX
	pQ3OkNDmu1f+9dNS/lxfcuo1qp4QsjQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797271432;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zK4YF71Vs8EfSgBg3WuJLkIRCR1ZhnvBI7tnvMt1UUA=;
	b=WY/EsCheqbaY3+dWMO6U2nOFMJRi7N/rBzJ/3bEuz9VnL3pVtwv+NV8tcTP11Z821eiJr3
	N8FOoGrQvFGP+iyJPfa7cNzDUJih/z8+X/3EVrhVEt3zRtbwWhW5Fte8Ic9kX/+3p3XzcA
	vcgamcx1azI/eiqpJkSEP299EOesvoE=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ZNLcUGwO;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf02.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.115 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=arDenZeNzO7hBQhaYBR+ctnfRKyoo+VFFDmQv/eJgTM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797271430; v=1; x=1797876230;
 b=ZNLcUGwOcK+qSvPXBesDAs+Ic+ZcAjhqB40xtAl483LhLXERxKnXqPW4YhGZ8v8ZF1VWNcds
 +G2i/HFoLzgR8aef8Si87Xjx7rIJ+MtdzuzZwODsoZ1sTfE+dQ/10FTTZlhUlrmb3wZs5ftvQoY
 YmgXiACF5pvA5p65JgtvUzK0=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id a3e5de99d435d700;
	Mon, 14 Dec 2026 18:03:49 +0000
X-Mizu-Trace-ID: a3e5de99d435d700
X-Migadu-Flow: FLOW_OUT
Date: Mon, 14 Dec 2026 10:03:48 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>, 
	Barry Song <baohua@kernel.org>, Youngjun Park <youngjun.park@lge.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH] mm, swap: don't retry swap table allocation from reclaim
 context
Message-ID: <ayAsfxOoj6oqo_Cq@linux.dev>
References: <20261214141729.2689622-1-joshua.hahnjy@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214141729.2689622-1-joshua.hahnjy@gmail.com>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: s7ni9h18t8k3idu61x4b5ccp6waqa5a4
X-Rspamd-Queue-Id: 9398A8000F
X-HE-Tag: 1797271431-758034
X-HE-Meta: U2FsdGVkX1/RCrI/4CUUEDe4oyOPhcTBu5FhG7H5PhXnmpFnhldlysKKFDrzfquBPRdfXAoJR8bUvoICxT/Tg1iLbfi0yTWuebg1Ray9PvbJ1qiTYN3DPlcjFEw6gn5kC+RKYEBlpNE4xCUxnB71YfEHrKoU2N1P2M1C+8bFhZ8jPzlOjjEJUzCBHpwH98QUuh+2Mf3ZJVeYiTdL7f5hpgatJcytoaa7ZJQGnUJfnin44a1IyhEbmv9DCM4NW4UnvkwpNLt2DS7CV8LTDR+yO9g2gYPYuoJUqkOQNOpFMVsJiIMDG+Jt9Ysd1iqKMmx3R44Mvpr0vKuRb4fm9TPJHpwvAY6i0v1EYrtxSuu+txwJ+4NRcKkbZkqimT/roqkFSj6BtKd1N/S9suifha5ObLjXdBSRdArFMwRz7WBLPtNI+bhGYrNrmlpC6VVVfCJchmEaTthQ5tpx2mXs8fRHCnMRB3bEVTR550J/VGrUvQ0Yu+tPiD1HcA1lbyYSIWQJ/l6GtqHQeuzthgGZ2Qo/tlQjKLkFNANnI/Og10oyEqshEMRzEtVbTDr5PYwhkCnTBAbURIFIn7nMKovr+wjderGUSrEYfvvWYYp8zzOb9W0ndOtXs8UDwQtMmWmT44bMLvN6hcorKDkm1s4fQOdxycuD8Yc9KICJQPwjgK3fPM/ypVMhCVvErNOR7U12o/lGAX8Yz5R6I4iFS/vgFI9gNfzQQ191JGtKR1Bd/dv4LAUWw68zUVrl60kUvspw3AJXHygeN6s8gpItjJio9h2g1LRITs2r4iNclQSGYOioPF9xeH43BfuKI15m4pNaVDm3YCIi58OmL5tlhlcv11yxvmnLHhbrRCwGtR28TEatWUWzVNP4idnn+X/6iYwwxWVh72vNIl3TGRytfmpPaL6w3evU1sxPsfVu+mMtfHVGV36k7FEZgi0x5tFpNnfBM1NQ0WDoI3blqug4E3rf+iC
 1q7qPOZC
 2TfXCplE5OwK0s6hHvrc6wfe5hAn5pHWE5dbUogcKx+m+8/BSIRcYrJ7pm2HtVBR5hpwhcc0FfyDALptLqMJDAm3v1QQxQ6m9/+PPFVKN2tC0/LF78s6dYPBYIxZb2+/HT7wcRVF1yUeFIU+TiigwLGR8rrKdLRdmJ5rdYk6SvCzKIaC/4+cN/hHBVQw/zwLstlr5S68YKODpom6gBIpy89xKTaALzsZWuFyU3tJiY1YYkXTFwKU3+uKPaH4K09l+rs016hI6csnQZ5xTrAGnIYrEwOTS9O7Xgi83w6ijr0ul/25U7sLlFRjFJZ8k831+68hNQCpXsrDQeJYRdXESY/pkNZl4UMNljZIOh0sYjRM+1cZ9FZI5PjOfxfEHr5qRCgybEe0dGO3jBverh1PJ0+bh8+CnvQR8FAQOhBltlUA7ARleZx/gFgRRmhnlgDaUUC1JZM4+VzgBqfAbjKrC6bAjdV+tu7wsQIRF9rIlT6sb9LiWN3+Eu2s250rKEKcJZVP584q02OEExZv/VjKtbbKBqNr+xBKfpSpp808IMxut2ZZfz9kl0SWdgUKc+RxiQbZoS8ncdLeXRVU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 06:17:28AM -0800, Joshua Hahn wrote:
> When swap_cluster_populate() can't allocate a swap table atomically, it
> drops the cluster locks and retries with GFP_KERNEL. Every caller of
> shrink_folio_list() runs with PF_MEMALLOC set, though. In that context,
> apart from waking kswapd, the retry can't do better than the atomic
> attempt:
> - Both attempts pass __GFP_HIGH | __GFP_NOMEMALLOC, so they get the same
>   min / 2 watermark and no access to the PF_MEMALLOC reserves.
> - __alloc_pages_slowpath() gives up before direct reclaim and compaction
>   when PF_MEMALLOC is set, to avoid reclaim recursion.
> 
> In theory, another task (e.g. kswapd) can free pages in the meantime,
> which would let the second attempt succeed. But in a VM with
> vm.defrag_mode=1, none of the ~160k fallback attempts under PF_MEMALLOC
> succeeded.

Here we know how many second attempts failed but no idea how many succeeded,
right?

> 
> Skip the retry under PF_MEMALLOC and put the cluster back on the free
> list, as the existing failure path does. Callers outside of reclaim are
> left unchanged and keep the fallback.
> 
> Previously, the futile second attempt was made without __GFP_NOWARN,
> and at Meta this led to O(100k) warnings per day across the fleet.

I don't see __GFP_NOWARN in the second allocation attempt in latest mm tree.

> 
> Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>
> ---
>  mm/swapfile.c | 12 +++++++++++-
>  1 file changed, 11 insertions(+), 1 deletion(-)
> 
> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index bad1e45878cc6..759bb5746aa11 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c
> @@ -570,7 +570,7 @@ static void swap_cluster_assert_empty(struct swap_cluster_info *ci,
>  
>  /*
>   * Allocate swap table for one cluster. Attempt an atomic allocation first,
> - * then fallback to sleeping allocation.
> + * then fallback to sleeping allocation outside of reclaim.
>   */
>  static struct swap_cluster_info *
>  swap_cluster_populate(struct swap_info_struct *si,
> @@ -591,6 +591,16 @@ swap_cluster_populate(struct swap_info_struct *si,
>  					      __GFP_NOWARN, true))
>  		return ci;
>  
> +	/*
> +	 * Under PF_MEMALLOC, the fallback can't reclaim and has the same
> +	 * watermark as the atomic attempt, so it is unlikely to do better.
> +	 */
> +	if (current->flags & PF_MEMALLOC) {
> +		move_cluster(si, ci, &si->free_clusters, CLUSTER_FLAG_FREE);
> +		spin_unlock(&ci->lock);
> +		return NULL;

What's the consequence of returning NULL (or allocation failure) here?

Overall I think this is fine as only swapon, hibernation and DRM shmem writeout
can call here outside of reclaim context. We just need to clarify in the commit
message what's the worse that can happen with allocation failure here in the
reclaim context.

> +	}
> +
>  	/*
>  	 * Try a sleep allocation. Each isolated free cluster may cause
>  	 * a sleep allocation, but there is a limited number of them, so
> -- 
> 2.53.1-Meta
> 

