Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4137B606A31F
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 22:34:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gt7vHgNH
Received: by kanga.kvack.org (Postfix)
	id CA5416B05B7; Mon, 14 Dec 2026 17:34:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C56BE6B05B9; Mon, 14 Dec 2026 17:34:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AE95C6B05B7; Mon, 14 Dec 2026 17:34:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 831496B05B7
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 17:34:56 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 7F3AB1C3DC8
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 22:34:54 +0000 (UTC)
X-FDA: 85544044908.28.07A1747
Received: from mta0.migadu.com (out-142.mta0.migadu.com [91.218.175.142])
	by imf13.hostedemail.com (Postfix) with ESMTP id E3B9020007
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 22:34:51 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=gt7vHgNH;
	spf=pass (imf13.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.142 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797287692;
	b=qrUGbUewYZzT2mTSWhNjiQoDBr0lvexLTks+cxilz/5WrAP2YBeMLjVPT9BhNwb6G9RrVq
	uknVGqjnuGi4/vR4796wJ9WWVEM/7UfYXjpV3LPCwEKyzi7mgQMu0nC92xC5R+I8uLknS7
	2iYLaV/AB0xWCiZDZ3hA85LPOfTWHBY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797287692;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hlOSrZ/S/OBoC9G+0iG/AcryijHfoERvT38OFkxX0hY=;
	b=gSxcpcaNS9+fznqvQAwOtoFhV66mMduCdYWmlmu4ZlZ3o12xOcFEjCQJ19zqfJTMCkHvIb
	EcAsiHsuw6AcNDipFjLay5ZLqyReuJpUJK2IEVLoYr1xObPLDFwvlyYBTsd1edBK52YxxW
	X9aFrNP3FmzocMV2a+Ul1sWPdAKwO4M=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=gt7vHgNH;
	spf=pass (imf13.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.142 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=mCe6kOYJD86vAAN4RMO+ss4NT2lX62G6pF8gbjs3FWU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797287689; v=1; x=1797892489;
 b=gt7vHgNH5E/iyi5YryXLFlapf30AtqRrXFr+9nw8g+qoJGTuGkVd92I5jsxqjPU0Nnbxzujr
 5solVyzpEpVNwxvxxrqgOZdYpF0ixuIK95Q0N0iKJXavhYQ6WsZYJTnZyWJ29L2f239ntYzgxKn
 zTWx+dhOkwj/RbLz4bEo2tfs=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id b673c6caf6b4776b;
	Mon, 14 Dec 2026 22:34:49 +0000
X-Mizu-Trace-ID: b673c6caf6b4776b
X-Migadu-Flow: FLOW_OUT
Date: Mon, 14 Dec 2026 14:34:44 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Kairui Song <ryncsn@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, David Hildenbrand <david@kernel.org>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Lorenzo Stoakes <ljs@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Nhat Pham <nphamcs@gmail.com>, Usama Arif <usama.arif@linux.dev>, 
	Hugh Dickins <hughd@google.com>, Meta kernel team <kernel-team@meta.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, jiayuan.chen@linux.dev
Subject: Re: [PATCH v2 0/4] mm, memcg: stop orphaned swap cache from using up
 memcg IDs
Message-ID: <ayBVKl-AGp1gMolk@linux.dev>
References: <20261209193504.737094-1-shakeel.butt@linux.dev>
 <CAMgjq7BRTdtLZ5LEEA6vj7qu8jntt9DEuthjpViiiZCgwKEX=g@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAMgjq7BRTdtLZ5LEEA6vj7qu8jntt9DEuthjpViiiZCgwKEX=g@mail.gmail.com>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: E3B9020007
X-Stat-Signature: ha5rmi7583oyhwe5ebj78bnqsabzwcw9
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797287691-375352
X-HE-Meta: U2FsdGVkX1+0lSIDRrLYdVCxh6A2bdFQFsEr9K5WFQfJovhnjO4p7jt1WSLfPreOlPZ240KKJJpShUxbbnyh9LV++/5Dd7sArvemCyBt+0HzCb5ipJyb9M2rvB/vteSiIhhmdNmQpC22LINXBBo7ZgccGyd53sNCF5KsKFplVUYpv5xcsi6zjncgM5Zl4Y0NKvztczblQRlobzS7+EX7ofqF5yfj0uU5CIRjnSgalr1ziTiTQ/1j1N6JBcIZ//HvlVt+fTCujpYbbDFL77gVtWVL+8LxiYODNKiIn0ixs8b3FGWa9FCMUQ8cWKisaFRTloHp4RV0WPkGpliPwQcH2D+oNMnFZCzW5EowH0gJ/dRiRiNYurQlrYIwbvSMhYYukBM1Z+IRTgM5uvAaNmxsKUmmlCZEjf71JWKX0yiKOzeaBoyJ2Upz8nr2ZwGWiuKpTXMYsjHCWG13kGP/uVT1H/jf+jSFzmt25Jl5qlAI3F4gYO0Wr+rPlzar9JVv1Mb9Lbj8eQXcxJbfxsilUaNy0EHT8AobxGaSHHhaWZjcf8A0a9kgRO6ZJICwcjlVGWUINY9QBBmdqdbIWv+Vtb+luf6ix40/8D+8URbHrEwzI/YFhgR9oV2oEb9NpDYZVlpT/ktqkZSLEv7Lc+WOP2T9OQHzCaC5bdx1sBu2FfULM/JpTGFHaUZ3IESbP/OzsQQxt0tWvSLJ55bx6mOc9RRcSAdQRN2btXLmCJQX3VoDp7v1Vl2+JRcIFNRFyJcUU6nY65dpeNE4enfAn44FxCgTErIwryN9+NadKrN4Islyv0mUZEbv1rCsVSqoVciPX9cmEgjt6V4nUMItpzPqG36vSgoGEjF9ZQB4Wav09y9nkVHdS90O6xZv/prAIa2cd+xi8qIBP0W8loOxHYCpMxL8k+fCm9g9Wy58NBEh8tJs6joSbZI3+kYOIOjx0jPoZYVtHpuXqIhwTleEapWou4U
 Yo4SiU5Z
 QURyQJRdeslcg5nad+HOfzC4J+H2KHtXHiviczNkUnzYplhNj984WVGwBwP1C+aS13eRAVPOuLJcZT/WGTNFkqFDwnsmZZB6nDxKTRpRJcaeU1ooadq1XUaqg0uGBbRvdnKovhAVRIASQXWNU1Y9VOCjkPWxCF6iv/gE8m8PpaLQun93ePV2zSxl78Zx8Nww6LkyRyLofkAATEf7sgjjny/waiEp+CQGIa4OanT3HtyxQ/4ROjwndkQ+Mm8uymIho3zDDP3gvk8GfF4/8ABRWKucZmlFRAd1w9ZIJzUb2pDILNcL4XLdYNNivVQxh6wMYf0yXk1XsUnUiqkf+dpr/sYJRusyo/xu2Z3+VdGm7hFogFlK6xndVLs4i0zMLGf7YkKsJ4BkKcU/aWjCcAztFtKHISKpfFfSqDUI5VmpLtvy4eNACgQGichlIDqPJ4xHsjJeKcVjCJ4XlyupHPJ5xIoHm4KGzmSwZ4imsXXQANCPz/ta3awSaoykdLd2Gsy0O5kvTD9wbVQUDJMEEjarujR+vfw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

+Jiayuan 

On Tue, Dec 15, 2026 at 02:16:00AM +0800, Kairui Song wrote:
[...]
> We had a similiar problem but with a different source, we are seening
> that swapped out shmem pins the ID. And they can't be reclaimed, until
> umount or swapoff, so I think the root fix should be something like:
> https://lore.kernel.org/linux-mm/20261209-b4-objcg-map-v1-0-a896dc7ca970@tencent.com/

Hi Kairui,

Thanks for taking a look.

Yes, removing the private ID space, as your objcg map series does,
would stop the ID exhaustion no matter what holds the slots, shmem
included. However this series is about the orphans themselves. Even
without the ID limit they keep their memory and swap slots: Jiayuan's
report has 250 GiB and I am seeing couple of GiBs to tens of GiBs
stuck in orphaned swap cache.

> Not saying I'm agains your fix :-D, actually I agree with fixing it
> first. And orphaned swap cache is a problem, and we have another
> related report and fix attempt here:
> https://lore.kernel.org/linux-mm/20261014090821.227366-1-jiayuan.chen@linux.dev/

Thanks for the pointer, I missed that thread. It is the same race as
patch 1. This series retries only the slots of the folio that could
not be freed and walk the whole device only if the queue is full instead
of walking it each time. Though I think even that can be improved. In
addition the patches 2-4 cover additional sources upfront like migration
and split, the KSM copy in do_swap_page(), and reclaim after the process has
exited.

[...]

> Hmm, will this cover all paths that can leave orphaned swap cache?
> Seem not and this is best-effort?

So, for the paths that are covered, the retry is not best effort i.e.
a folio is retried until it is freed and if the queue is full, a full
sweep is done (which should find such folios). However there are
definitely paths that are missing and leace an orphan behind. I did
another sweep and found that I missed __uprobe_write(), KSM's replace_page()
for folio under writeback, device-exclusive entries.

> What about reclaiming from the swap-cluster side instead? The existing
> per-device reclaim worker could be extended from full_clusters to sweep
> in-use clusters with cache, just an idea though.

That worker, like the allocator's reclaim of full clusters, only runs
once swap is more than half used. In our prod hosts, ID exhaustion is
happening even when swap is mostly empty.

A walk over all in-use clusters also has to read every slot and look up
every folio still in the swap cache which we should avoid or should be
very rare. However I think if I move my patch 1's retry queue to the
swap side by marking such folio's cluster in a per-device bitmap and have
a per-device worker walk only the marked clusters then that would work, no
need to handle fixed size queue (in my patch) and should be better than
full sweep. I will prototype this and if numbers look good, v3 will be
that.

Shakeel

