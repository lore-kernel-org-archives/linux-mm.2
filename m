Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2206B606A329
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 14:38:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R1w4IRLg
Received: by kanga.kvack.org (Postfix)
	id 32BC16B0869; Thu, 10 Dec 2026 09:38:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2DCD46B086B; Thu, 10 Dec 2026 09:38:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1CB596B086C; Thu, 10 Dec 2026 09:38:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A82336B0869
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:38:17 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 4664916074C
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 14:38:17 +0000 (UTC)
X-FDA: 85528328634.29.E71D475
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf09.hostedemail.com (Postfix) with ESMTP id 9B7C114000F
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 14:38:15 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=R1w4IRLg;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796913495;
	b=tS5oOL8pPrip0YO0mravUXXpXLk3Qy8BgC+xbmQbWKf3kv6wYeObpZE1qBbq9L0aGBaC8G
	uiudzB3RY8xrKYyRAWPpE/mRkOxX9qf4x58tyNvU1LrRVi0T0TUzgjFTuDbFe0vzQsqGGX
	VKfKKJFNqReN7hyXSm8EHFnlo6kQzmQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796913495;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Omeie0LD0aaImzRsRd6EAw20aUN8KycsdomsCqQa+88=;
	b=gCYP6CkgCrBLyZXWtboh15F56KwYgmYDnymBBQcHr950DM/725WDaZI/N6cQeKxXaAUVOE
	TDxq3yGoHK/izBhwgEDHRQ5YxOkfhA7XnPYilqXObey294JgmuwXfr9Cpi0ewRWb4IPVfX
	lxF4M+6aAiivlWqnwgbIopuPYm7Pmy4=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=R1w4IRLg;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B91B745C3C;
	Thu, 10 Dec 2026 14:38:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 551061F0092B;
	Thu, 10 Dec 2026 14:38:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796913494;
	bh=Omeie0LD0aaImzRsRd6EAw20aUN8KycsdomsCqQa+88=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=R1w4IRLgcMLVAu8drr+ZVzwbcgwtu4+N5fk8Yrbiyvemn/OZH5pBRJRkBEOXo2Hhp
	 4a4A2Sib7pbZMIlZDeIAS017AzTYHJaql0dLDTt2uDTjZAbVw/weH9IkAhQOWPcv9F
	 xB5tejKn8QTp65xsbWUF5xqM3k3D2gK0t95sZ+gDOlF8Dde7rCdZW8AX0DV2Bk7Cp+
	 fbgliSDHSYplAYCSIHaJNvplFwUZA4dHDmuOaTSz/0nrsGhCBDUcGz9ywgfkKWqXtC
	 1RsbTZHjv79v1mA6I9DWjBMrgyFDbNPihsHxoQvaWfOB9eYXhAo0OOoa3ufqzxVZkP
	 ouTFC5civIM1g==
Date: Thu, 10 Dec 2026 14:38:12 +0000
From: Harry Yoo <harry@kernel.org>
To: Chris Mason <mason@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>, hao.li@linux.dev, cl@gentwo.org, 
	rientjes@google.com, roman.gushchin@linux.dev, david@kernel.org, 
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH slab/for-next] mm/slab: fix a hang in sheaf refills for
 __GFP_NOFAIL
Message-ID: <axq4QHNOsF2dkE36@minisforum>
References: <20261209050705.18210-1-mason@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209050705.18210-1-mason@kernel.org>
X-Stat-Signature: xidc33psnw8yf8fj515d3dat1fphfaxu
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 9B7C114000F
X-Rspamd-Server: rspam07
X-HE-Tag: 1796913495-158195
X-HE-Meta: U2FsdGVkX19et0g4l3Kjz9Y8Qh8Wy0a/aczYmo5OViJAgkQm3wj6Q0f5SfxSd1xbOF4BEng0500kpsoaovjfK52td/zM42pm1u/1YKPJ3E07w/82cWGNkHJtpdeJO0UiExwVybxtdRw8Moh8j8ex44czj/g2p9VhvewijeeARjkA0w6ZBfUswNI6Hq4NQlO3SPs+9QREfO9hd1AEIl9yDS3B/6tKAjYRAx7o1S66/sA2ZWJcSoadk7NJXI8rTTf0LEulc+WJ3p0fCgHqx2+o1eAhyJ85M7NQnjeU0RdSW6PiESM2+7pmBl0YcGi8QsWLKMpRbpelwgab+RcWzA84MyIH0lVV8yK21ENJYXPlhPV9RvhBlZt/kXU4dgYpSTAGSFc5osO5hkaXsxAs3vdE0ayJRVXRZY52TxEpPgUVQQNvWnKC9VQxNDDY5cztSp2ofAzvQc5w+HJYfcfkJvveXi07OuCfnv15xXwRkArX9an3jGsz0okVxsLf/RxMCwnHg7FUywbA6hjVUI5bOKExIOIL2k4NeBMAGFKvLKHD9SFKPUHBBj+M7UWufyRSMDLA4V58O1PO7EI+tm4dCRUTZ1zOzlPEyP9eh4iDw8NdlqyYK+gNvmLORbehxP+ygJV0CzIB/e7Y7W7/IfQ2SBZR5IpA2VgQrNJGrsbySuVDp64OxOR4YthDJWjcXoX97B4grJqx9q0ohfoSHjm/q5/VLcz0PPpNZJi7uu8fAH13xRFlG3vBTVfUwXJdXanZcDc9wYxjcGpbn4VGWsyxBfWvta99mxjsfDQt4MHo83yPyswCW8/ut7y1xOlx4hDWHwQ384Axoxlt7QjutWmagxowlPM6CDz978trC7W19026yZwdllcQvHZ+j1hV8x/nAcgKbYtifKDGeR/C1QsLl1wgu6A4Up3qGCK6/E6iOOpJxomR6eTVe7CnyqvtyWAE6mU8eEusn+IqvLfGh8YAscs
 EZsQbl9w
 N3x9JuVI4j701VgexB+Tl9i9MnvKKLY+4WZUoy/l/LFeo8XrDyOg2FGor1J8IPqIKU0cbqhA6mLFDdClSUUCxY0sxie8pPe+mV1gJCiKeLIuuIdsGdgGGcbhoSCJxF222iw2aJ07cQG4IE5e7J5fIiehGAaJzIqrCvcad1WeHH6S9d3uV0Z8Bs7jMNCwvOCmuoqk0VcY9xypg2VpI+Es+ABziV8Tkq4F1CtYfOEgFmVKvM4mhPpCUMtedHgcvpksiOPeQ5I+GoTQTEM/dNZzP9qR5nm/maZoKb9DYmy9UN1anHnFqCvlPGzDh0D+nVFcJq3bcKpRyXyIMmYNvrNDKvBCFgISY3ctnjDJyQbMeurfmZYwXaDlXui46FTnavrh0ZRip/AIT0yL3ZgHBt17PbFxX94ONyk/VMxOTR8LGiri20FxzUkvnw1tVotw+lWJ9toIICjR1l5OtSBfeNXSDks58vlntMWrmS5u24MnDmCf83Z8HqK6QjO/F2lSOj9w43TRZjtbx9PaTv6xyL0ei2QERiM77taX5m9Lbm8bXdCDE2AI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 02:44:52PM -0500, Chris Mason wrote:
> If memory runs out, a slab allocation with __GFP_NOFAIL hangs until
> another task frees memory, instead of using the reserves.
> 
> A sheaf refill drops __GFP_NOFAIL, so that it can fail if memory is
> short. Then the fallback can use the reserves. But the page allocator
> keeps retrying small allocations even without __GFP_NOFAIL. So the
> refill doesn't fail, and the fallback isn't reached.
> 
> alloc_empty_sheaf() also drops __GFP_NOFAIL, so it can hang as well.
> For an OOM victim, it can even fail, because the page allocator stops
> retrying. But kmem_cache_prefill_sheaf() has no fallback, and returns
> NULL despite __GFP_NOFAIL. The error path of mmap() doesn't expect
> that, and frees VMAs that are still in the maple tree.
> 
> The fix used here is to let the refill fail early with __GFP_NORETRY,
> and to keep __GFP_NOFAIL where there is no fallback.
> 
> Fixes: 7226265425e7 ("mm/slab: drop __GFP_NOFAIL when refilling sheaves")
> Fixes: 73eccf8075ca ("mm/slab: handle __GFP_NOFAIL better with prefilled sheaves")
> Fixes: 4c0a17e28340 ("slab: prevent recursive kmalloc() in alloc_empty_sheaf()")
> Signed-off-by: Chris Mason <mason@kernel.org>
> ---
> This is an AI generated fix, on top of slab/for-next.
> 
>  mm/slub.c | 10 ++++++++--
>  1 file changed, 8 insertions(+), 2 deletions(-)
> 
> diff --git a/mm/slub.c b/mm/slub.c
> index c0068a7e47398..e68057b6a9d8a 100644
> --- a/mm/slub.c
> +++ b/mm/slub.c
> @@ -4849,7 +4850,12 @@ __pcs_replace_empty_main(struct kmem_cache *s, struct slub_percpu_sheaves *pcs,
>  	/*
>  	 * We don't want refills to rely on __GFP_NOFAIL or memalloc reserves to
>  	 * succeed, nor to warn on failure. Leave that to the fallback.
> +	 *
> +	 * Dropping __GFP_NOFAIL isn't enough to get there: without
> +	 * __GFP_NORETRY, the page allocator keeps retrying small allocations.
>  	 */
> +	if (gfp & __GFP_NOFAIL)
> +		gfp |= __GFP_NORETRY;

Why not set __GFP_NORETRY always if the page allocator keeps retrying
small allocations?

Whether @gfp has __GFP_NOFAIL or not doesn't matter here?

-- 
Cheers,
Harry / Hyeonggon

