Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 47F30606A322
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 16:43:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=N8BpM2KH
Received: by kanga.kvack.org (Postfix)
	id 4F5076B05B2; Tue, 15 Dec 2026 11:43:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4A5D16B05B3; Tue, 15 Dec 2026 11:43:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 394CF6B05B4; Tue, 15 Dec 2026 11:43:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 145596B05B2
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:43:21 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 96F7DA069C
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 16:43:20 +0000 (UTC)
X-FDA: 85546787760.17.89A903B
Received: from mta0.migadu.com (out-115.mta0.migadu.com [91.218.175.115])
	by imf02.hostedemail.com (Postfix) with ESMTP id 4910B80012
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 16:43:18 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=N8BpM2KH;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf02.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.115 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797352999;
	b=cIibK8B1Aihu3O0PY4y4S5r3R7wlJ8feBffbVIcQUFSqdlFT+oqkU4nk5JFzrGW0kbDybN
	VtSpyILbu8V+KP/F4+HPDhmTw+QR6kHsnTwyBJni4J8yX2Pvyttwkm1UiCFDgtwK/puYkf
	RbIOgrQH1IfaQ+jwm3rttLa+JpwCRbQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797352999;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1IUNxR1mxt4GD7pPE/rGN4XZhkJkzNLYE1oCGQCsPOU=;
	b=qP07eQh9J7MCH8wX3k0ThVM3URXD246EqYPQ8DV/LwAgk+f+WQawz6ORZqHjhspp01wKjf
	qsysX+En876sjKfv/Z4Y2Mgmki/1WRqimC/ZMP7e0hx2geOTyTaJ3n6c0fstmEfXyiAQYh
	H0yQ8dSq849WSTc3i5u3lA08Tf6ZrJA=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=N8BpM2KH;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf02.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.115 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=zyXMMvpNw8N9jcfXUyKhRluTY61tkDWmWX+qsg/7IwU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797352996; v=1; x=1797957796;
 b=N8BpM2KHGTFAzIa8Xj24uLWVHKoGrLlHacEKJiOZm2BqAs6iR1QyRsVjHrC0n05W0tfffKm4
 EVtSw9Jd3CGslm8+a1de0Q0LzTvBu4ugl/kT9U6NG7CDxilMb9jgSW80T35ov4Gp2r+XmaTgESh
 kPEIzfOgHzVTNwU31uD4LHjM=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id fc7784fe9687c164;
	Tue, 15 Dec 2026 16:43:16 +0000
X-Mizu-Trace-ID: fc7784fe9687c164
X-Migadu-Flow: FLOW_OUT
Date: Tue, 15 Dec 2026 08:43:13 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: sashiko-reviews@lists.linux.dev
Cc: Joshua Hahn <joshua.hahnjy@gmail.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>, 
	Barry Song <baohua@kernel.org>, Youngjun Park <youngjun.park@lge.com>, linux-mm@kvack.org, 
	kernel-team@meta.com
Subject: Re: [PATCH] mm, swap: don't retry swap table allocation from reclaim
 context
Message-ID: <ayFtdREbk3S8tmlJ@linux.dev>
References: <20261214141729.2689622-1-joshua.hahnjy@gmail.com>
 <sashiko-outbox-270785@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-270785@kernel.org>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: ec1nor5ppniix1k71gdo999f4o78damj
X-Rspamd-Queue-Id: 4910B80012
X-HE-Tag: 1797352998-304250
X-HE-Meta: U2FsdGVkX1/RXeIOnIsGcvRGzTIrdJUszzElMa0P/LBgCcjeC+jHZJQ8ZziC9qNdN+qgoutrsUk53UfHPyQdj6icQ2HtNhoCGu5oyAqwKqOgQ2mTpWsqa697/gqD6dHdojKu53NuPo/CXK0GFOxU7grQeoSVHZtrqgPFQUobaeVgHia2Yr9xUTJLGTDAe3OXVGJk59OQ0v+DmADU5pPBaY1fltJagoDAAI2IX8Kc5198AMc/gXDod7Ts8QzahnyBrVhEqSm+k2+kCL4FGDoFkb+QRPVe/q+ycn8VZx4lzLri8UIKaBkKRk4yKnNqte0YEIA0extDsvtZBqyyq8Uz+OgKnCLj7TIMCScGUDzYvZkXfdRrTBErxQWDuwRdgQrmdp6gZI9A1hKyaF/awaZSSTO4FUr9wQSmPBiNbCig2keBS4JWsgc6+V/28ENa7YbNbHUqgp2alOWjSzuOTTqMDOBwkVNJc7aCMWXTbSsXudms+nXGTTMv49BKSZPwooj9TPpdYZ/cDH1yTek2YqoCxZkAJMpJztxm9a+sm3qPO7jXuTNFQluq4Saa0Op+BaPfPx/eZFPZx1m/IAF5eMDxP/flZ/Ko5g23J02ajey6cSR0C0rGmvF/o+ByoybX+m/gRGywQAUyCWMRuHvzbVIDI/H5ymzKM0T2qD1clcIKT+zg5j86Jz9vvvcrMtewibMuVz7VXzLUU1eG9MYKkkCy+Ed8T5K54dYhptRdjhIajO+l4fBSF43S8FANgz6v6sMza4osESIajfnLcbfW/8awFxgR79TcOtNGeW+c09zwFRLoiQQcGALkPC7oR0EtJPKAE/7gTIjjAqRdPxzy0JhxVZIuelDAzo0oYQVvfyHcI360RJJy4mwBBvEh7BlgFjDJNc/n4rxt3RzfR4Fr5e0a4ATkA6mWL7mXMZhF7JEIgYBXbRc/v5cXGxptCBatTtXBk47h7O+3lApNEk3F6Q0
 qoZxdS96
 PFJDGiHpfmHQOwkTvHOWxcH2CAY038zLI2Lslqu1tKSRoy1WWvfoZf0vCtEKtTHj7TCuXT4AlUsiHwB4x05QhhLIn7HvTAHAp9XgRD5QH1Gn/u0szaaCTJ41lJhNQI1DpjxXJQcu9Nf2SfeOLiRwNm50L54gyQk0Jtrjfo9IgTs94NMgh0W+YHkxsZEbWUus0d7zteNia0nWCHfTKXnWlkzS+nyfhVnovaRCJsYUb3HzIbLfsT013/OF/eOs1A/LnppZMAJolitkKfSwPMpyQtqya47ZibwlOAQTeiClAvbFe+hTCVIZQcJpvAlXSXLMCcqKGpxrdtsyAuDYntgN/bS5fFwlFzf7SV12SoT4dHnT3uq3W9OpKgxFTMFaDJYRqPpp5/iu5EeEqbQcKRZiLIz79mPnV3UDwgwKXJHYl7OjUXJaEiw33DXkzbz7akQ6B+HB2KHJBAbb5w026t0eZX0xYuAWCDZWRaMSo6VpmwmQLKg5AtvESaE6BcUqAFikRKQtRPJZNcf25rtwa7MU2XTWsgMKxLlM6hAh9KhiANZK2mQ2/VPDYaAQw5cHXgBuwdC0+Vj4sMw5/nhrg0BscW9l8ZE2OAohnotUIodcPfHUSAAE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 02:17:39PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] mm: swap_cluster_populate() drops kswapd wakeups under
>   PF_MEMALLOC
> - [Low] mm: swap: missing Fixes trailer for swap_cluster_populate() bug
>   fix
> --
> 
> commit 0b9629062542401e122a1ce0703d3cc1eddb60e1
> Author: Joshua Hahn <joshua.hahnjy@gmail.com>
> 
> > mm, swap: don't retry swap table allocation from reclaim context
> >
> > When swap_cluster_populate() can't allocate a swap table atomically, it
> > drops the cluster locks and retries with GFP_KERNEL. Every caller of
> > shrink_folio_list() runs with PF_MEMALLOC set, though. In that context,
> > apart from waking kswapd, the retry can't do better than the atomic
> > attempt:
> > - Both attempts pass __GFP_HIGH | __GFP_NOMEMALLOC, so they get the same
> >   min / 2 watermark and no access to the PF_MEMALLOC reserves.
> > - __alloc_pages_slowpath() gives up before direct reclaim and compaction
> >   when PF_MEMALLOC is set, to avoid reclaim recursion.
> >
> > In theory, another task (e.g. kswapd) can free pages in the meantime,
> > which would let the second attempt succeed. But in a VM with
> > vm.defrag_mode=1, none of the ~160k fallback attempts under PF_MEMALLOC
> > succeeded.
> >
> > Skip the retry under PF_MEMALLOC and put the cluster back on the free
> > list, as the existing failure path does. Callers outside of reclaim are
> > left unchanged and keep the fallback.
> >
> > Previously, the futile second attempt was made without __GFP_NOWARN,
> > and at Meta this led to O(100k) warnings per day across the fleet.
> >
> > Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>
> 
> [Severity: Low]
> This fixes spurious page allocation failure warnings introduced when
> dynamic swap table allocation was added.  Should this include:
> 
>   Fixes: 07adc4cf1ecd ("mm, swap: implement dynamic allocation of swap table")
> 
> > diff --git a/mm/swapfile.c b/mm/swapfile.c
> > index bad1e45878cc6..759bb5746aa11 100644
> > --- a/mm/swapfile.c
> > +++ b/mm/swapfile.c
> 
> [ ... ]
> 
> > @@ -591,6 +591,16 @@ swap_cluster_populate(struct swap_info_struct *si,
> >  					      __GFP_NOWARN, true))
> >  		return ci;
> >  
> > +	/*
> > +	 * Under PF_MEMALLOC, the fallback can't reclaim and has the same
> > +	 * watermark as the atomic attempt, so it is unlikely to do better.
> > +	 */
> > +	if (current->flags & PF_MEMALLOC) {
> > +		move_cluster(si, ci, &si->free_clusters, CLUSTER_FLAG_FREE);
> > +		spin_unlock(&ci->lock);
> > +		return NULL;
> > +	}
> 
> [Severity: Medium]
> Does skipping the GFP_KERNEL retry under PF_MEMALLOC drop kswapd wakeups
> during reclaim?
> 
> The atomic swap_cluster_alloc_table() call omits __GFP_KSWAPD_RECLAIM, so
> previously the GFP_KERNEL fallback was what called wake_all_kswapds() in
> __alloc_pages_slowpath() before bailing out on PF_MEMALLOC.
> 
> Reclaim paths such as try_to_free_mem_cgroup_pages() enter
> shrink_folio_list() with PF_MEMALLOC set without waking kswapd themselves.
> Under vm.defrag_mode=1, when free movable base pages stay above WMARK_HIGH
> but whole free pageblocks are exhausted, kswapd and kcompactd stay asleep.
> 
> Repeated swap_cluster_populate() failures in folio_alloc_swap() then force
> THP splits (-E2BIG) or fail order-0 swapout (-ENOMEM), which can cause
> premature cgroup OOM kills despite free swap space.
> 
> Passing __GFP_KSWAPD_RECLAIM (for example GFP_ATOMIC | __GFP_NOMEMALLOC |
> __GFP_NOWARN) in the atomic attempt would preserve kswapd wakeups under
> the held cluster locks.

I think this is valid i.e. skipping wakeup of kswapd, particularly on
vm.defrag_mode=1 hosts. Also its suggestion to change the first allocation to
use GFP_ATOMIC seems like the right thing to do. Though page and slab allocator
has moved away from "lack of kswapd-wakup gfp flag means no spinning" model but
I don't see any reason for the first allocation to skip kswapd wakeup.


