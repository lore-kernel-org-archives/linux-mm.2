Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8EDFE606A6A3
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 08:38:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VrWntTDG
Received: by kanga.kvack.org (Postfix)
	id 92EA36B00EF; Mon,  7 Dec 2026 03:38:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8B7866B05B3; Mon,  7 Dec 2026 03:38:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 77E316B05B4; Mon,  7 Dec 2026 03:38:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 49EA66B00EF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 03:38:30 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id D3808A08FA
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 08:38:29 +0000 (UTC)
X-FDA: 85516535538.21.16ADC88
Received: from mta0.migadu.com (out-238.mta0.migadu.com [91.218.175.238])
	by imf15.hostedemail.com (Postfix) with ESMTP id C982DA000B
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 08:38:27 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=VrWntTDG;
	spf=pass (imf15.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.238 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796632708;
	b=AyetL8NNTBw132/c3nAJXWVR19+H8SOfDM0rx9p3DT2hc/Md39nKGgDuvIrduQ9LZ0z7pA
	1cfZHXDy8o6+/azNGJYa6vxU3tBhzPColfcqNpjodLajw3B5xE3tYAjBgrJCxF1UvXCSnv
	tSU8f9dj48+IoN7GbE97XPFeBobT5fI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796632708;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nDck784xEtlI5chd5ttHBkrJl1FG0j4yzKWCV0TacaA=;
	b=uwecTGJvm6RjW738J/sHwx6BLXiiisDnGzg4fujieyIJGUtneh8+nlD+VlWxBO249b4ReH
	E/OPg5jdrhtgIGYWlikjRQFCduuplq8L6Io5+vX7nB+yn8P+IvNs29KiPWBPFqIMTYjLGI
	YYONt7yKHTLHXpZZxwiMKsIrR5tR3KM=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=VrWntTDG;
	spf=pass (imf15.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.238 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=JIfN+E31/qpowAWFTtuX7rhpOvuZ7ZxMuYcsZPk/sXU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796632706; v=1; x=1797237506;
 b=VrWntTDGWCVr2LnGyeAakeoZ4WocgBIZ6Xi04DNB9puvhTVX5fcbZY4ym3WM31Z3rYGP0zRr
 pGp+xNfOu3bs87Mqj7WEoQG7Tc0prjQt9MQDq7j0gDk/6CnSKlLHs/IlRYHPvgUInsvNjMMbbYV
 F59dilcHEGl49MPpJiOeTPKU=
X-Envelope-To: linux-mm@kvack.org
Received: by mta10.migadu.com with ESMTPS id dc486c61dbe89b1d;
	Mon, 07 Dec 2026 08:38:26 +0000
X-Mizu-Trace-ID: dc486c61dbe89b1d
X-Migadu-Flow: FLOW_OUT
Date: Mon, 7 Dec 2026 16:38:16 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: Ridong Chen <ridong.chen@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	David Hildenbrand <david@kernel.org>,
	Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Lorenzo Stoakes <ljs@kernel.org>, Kairui Song <kasong@tencent.com>,
	Barry Song <baohua@kernel.org>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, Ridong Chen <chenridong@xiaomi.com>
Subject: Re: [PATCH] mm/mglru: prefetch the previous folio in scan_folios()
Message-ID: <axZweKmW_SibQgp9@fedora>
References: <20261207071321.3788560-1-ridong.chen@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207071321.3788560-1-ridong.chen@linux.dev>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: C982DA000B
X-Rspam-User:
X-Stat-Signature: 3q5ta65mz8ft3mpiz39zt3epq1hw94oh
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796632707-205699
X-HE-Meta: U2FsdGVkX1/gMnJUgWt/GS6JWcJQtQSgiM0uSODAro1tevDEi97Bs5rGvsPaFHaffHZpBUriFz+5dIOSHY7CEcYdFhVDQbjAe5Pvqi9K7ZVZgp3MfVLNETtirNZkmkwj7iUZPQdKPFX3kpC9dZcFh8rIlELutbOSH5bBFfn0rj20fRGM6t1tlEPaXYMKUQ+NPandzT9j4wm/F1ymwDBBtkS8Qh9zLsCCU59AryEB8qTZYmUndPSvkANWUgua+RwFiFBDH1UXCkRRhcUGsq8M3l05MNottQkIA+atizhCBJEK5xHgBDT2Bq6mXXps+wo/8OC9y3hh0FX8cxn1kt58j4OcwpWeTX9YMMck9V92umM2tlFC8MKMmXkIwzRV9jkCMolLZf4jcwkj6rgHqm57X6sibAUPK42ZN76QBw3PwxSlXZzZ6DHS2bgnYGDNVK7KdmMWnjwO6j3DtcYWOHDU3f/4TuGev7h+jYPfWnxwB8GUFmjQsHoo6N4Ln8ElTUw4kzOtDyz1ZBP8kz6tjiLVYHDoXyQTP/JiWjHQkM0roMeS2Dlaf1NcFXjWemXNr3I2uMv51WTR7Gtz9sysj7faZFPI55oMRIi+30+PQ7XkMrSAMGKVhVOhaQFwn9aMvgJ1+tQDG5KMMj+m2YwO9XI05TH+p8hWFqw9Y4MV0J8tUYACDpxQuqOR2E1sW73uxpcopChnFaT303pZEtrdmDM+E3cWeuKoECGQLjJLVo0qw9/4L6qrZLXmfrnCbt+vC4QO/qbLDbdAGH+415tzzxZTpNuhzzaZCEJRXCrik2GCHNAWcYWAGkoK7/kbLwLukaRLIbKz0czg/izzz2QzXisa2rEvBQTTuchRQmJ0orePok0sBHV5RZzQWAvxC28VtltcoD6jxIiF0xo0iIfTsO5LxyqRbg4USd5u9fkpHMzq/9iDcAa2J+Nsh/LtdADkeIyJ0w5F0dAkulMSQBrnNTd
 AfLSbHtE
 h5pC+g5o9NwxCctBtPBNbVWljsDe+APICi2c0p/stlJWJoiXKcyoW885D+Wusf5PbnSmtfLfr3tfngvc3jt5DyVxGigFfO973X0rkqPJGy+4evHxlFHn9aNx9FoSy5xwQ7YqEofEoGXCgQWWcH/JsosIVQGxhQGKQMuhty9XgoAqUbpPhQeOORkTlK0EKQANfSGjzEGJ050YHyPRv3ZEsm7q+N/vQGpRGXzn5v5u5vSMq0NqpkWuknKBa0mUCGUmeojvWfBPNCXqqBDkMfx0QcSL8YVGvLdQYcyok1LpbT86oWCEYuY+BauDUuf2QUHfAHrqzTJPF1VQfIoszFhsHb4dJyVAWnUjH7mF8q1yU59eW1t4sChvSrrWZNBEx0WtYsZbqXaINht9kGiPG2stf7VgRy8SuSiI5aANufiYRK+2AFblBG+Bh6oUqEEgCAS6qYrLy1ujjv9pXpkm28UiC4IIODjSwMYO9Sa8qBdsehWOTYLo8pBI7Xg/hYYvZJrz+/aT01kLlw+RCDgUoaUJogR0LwRQ4lWLB+G9zvK4J3YpRCuWBoF4IYxMgqxDECQ1Px+NDaV7tNU7NkxU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/07/26 at 03:13pm, Ridong Chen wrote:
> From: Ridong Chen <chenridong@xiaomi.com>
> 
> isolate_lru_folios() and inc_min_seq() prefetch the next folio on the
> list while walking it, but scan_folios() does not. scan_folios() runs
> under the lruvec lock, so the cache miss on each folio's flags and lru
> fields is paid while the lock is held.
> 
> Prefetch the next folio, like isolate_lru_folios() does. scan_folios()
> takes folios from the tail, so the next one is the previous entry on
> the list.
> 
> When many tasks reclaim from the same memcg, they serialize on the
> lruvec lock, so shortening the critical section also shortens the wait
> of the other reclaimers. That is why the gain grows with the number of
> threads.
> 
> Test: random 4K pread() on files 3x the memcg limit, one thread per CPU,
> all threads in one memcg, base and patched interleaved in one boot.
> 
> On an arm64 tablet with 8 CPUs, reads per second per thread (5 rounds):
> 
>   threads    base     prefetch
>      1     180688      +1.5%
>      2     189663      +2.0%
>      4     181787      +3.2%
>      6     168018      +3.8%
>      8     146523      +6.1%
> 
> On x86 (i7-13700HX), 3 rounds:
> 
> 1. Single thread, toplev:
> 
>                   base    prefetch
>   Memory_Bound    37.0%   35.8%
>     DRAM_Bound    14.1%   13.6%
> 
> The difference is within noise. perf stat shows the prefetch does cut
> misses, per 1000 reads:
> 
>                       base      prefetch
>   L2 miss loads        9621       9151    -4.9%
>   L3 miss loads        3512       3201    -8.8%
>   stalls_l2_miss    1005849     949796    -5.6%
>   stalls_l3_miss     721517     671991    -6.9%
>   cycles            5171345    5155932    -0.3%
> 
> The saved cycles are only about 1% of the total, so single-thread
> throughput doesn't change.
> 
> 2. Multiple threads, perf lock contention on the lruvec lock:
> 
>   threads   avg wait            max wait
>      8      17.7 -> 15.7us      76 ->  68us
>     16      52.0 -> 39.5us     200 -> 163us
>     24     116.4 -> 87.9us     332 -> 252us
> 
> The number of contentions stays about the same, but each wait gets
> shorter, so the gain comes from the lock being held for less time.
> 
> 3. Throughput:
> 
>   threads     1      8      16      24
>             +0.6%  +1.9%  +8.4%  +15.5%
> 
> Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
> ---
> This was patch 2/2 of the RFC series "mm/mglru: shorten the lru_lock
> hold time in scan_folios()" [1]. As Barry suggested, it is now sent on
> its own, with the topdown and lock contention data added.
> 
> [1] https://lore.kernel.org/linux-mm/ac71b91d-22ed-4209-abcf-1476dd0837d6@linux.dev/
> 
>  mm/vmscan.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index 3db55735b862..9ab20368df2d 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -5146,6 +5146,8 @@ static int scan_folios(unsigned long nr_to_scan, struct lruvec *lruvec,
>  			struct folio *folio = lru_to_folio(head);
>  			int delta = folio_nr_pages(folio);
>  
> +			prefetchw_prev_lru_folio(folio, head);
> +

LGTM,

Reviewed-by: Baoquan He <baoquan.he@linux.dev>

>  			VM_WARN_ON_ONCE_FOLIO(folio_test_unevictable(folio), folio);
>  			VM_WARN_ON_ONCE_FOLIO(folio_test_active(folio), folio);
>  			VM_WARN_ON_ONCE_FOLIO(folio_is_file_lru(folio) != type, folio);
> 
> base-commit: 7591a647c7f31081a71c7092c2529b0dd36cd016
> -- 
> 2.34.1
> 

