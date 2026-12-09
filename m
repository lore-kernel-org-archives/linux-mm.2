Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3A19C606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 07:50:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XxPyOtdp
Received: by kanga.kvack.org (Postfix)
	id 477246B05B2; Wed,  9 Dec 2026 02:50:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 400A06B05B3; Wed,  9 Dec 2026 02:50:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2F0A36B05B4; Wed,  9 Dec 2026 02:50:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0AE266B05B2
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:50:29 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 9D05080336
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 07:50:28 +0000 (UTC)
X-FDA: 85523672136.13.A41320D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id F272A40004
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 07:50:26 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XxPyOtdp;
	spf=pass (imf04.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796802627;
	b=7Xg/kdPjY91LhVy5Q8IkUk9Ot3Hpro47IHQ+xgmAbNTE9hhznowdBwgmXg/4/4ESjybtzO
	nyTSXdsUe8YNR/SWv1vzLV7v524iA3EIfOXN5xYkHw9/7RUocCWc08IyE9IHWKR8omiMwv
	awLfg40tdLOO/TTy5gYMpxp+eBvjSk8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796802627;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FT7zipiXWdlwPXm00Wsn6scX+lTuZtVvKmQlcB/+Ag4=;
	b=O5HBVSvnIDaIi7Fojvr6nzHz9BmwnbbpKJUndMpU/Ta5S/3kodF0OJS+jgEjfuiEC2glE4
	uiqzJQtep5gzxc+AThlCiBmeCMWy/hf7IWDFJS7nxcHs5ad6UcVtGwl5V/f8CPw4tqn9Wr
	SSWr0mSQDEChT0FyGLjouYWvaGjc8dM=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XxPyOtdp;
	spf=pass (imf04.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2C73941934;
	Wed,  9 Dec 2026 07:50:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D3CD1F00A06;
	Wed,  9 Dec 2026 07:50:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796802626;
	bh=FT7zipiXWdlwPXm00Wsn6scX+lTuZtVvKmQlcB/+Ag4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XxPyOtdprbdQ+E/6gziV+nKbGd4k8Gh7aLHiNW6W+ikhhkQmhasxt1AKHEZgJ+bI0
	 dbazdHVR9CxRHtC6ChQRy5ek+LDJSQnSZrl91Z7B2+IpT0zYlRpoFsZ4ecTIHYvc9G
	 E4J8xkdC8u+WymzXq6DFzci1JHX0/8fv0SyPltVLoy5RR3L2wByl4IP0sId0QW16tk
	 4VJAhk1Y1FpUV13xvcXyOf0G/bGhGI/Pn1oKOvNXDNvjpnvupQE/IFIB3uLntzihzS
	 Z9WvI7HMiGSRbVAnwJeaMGzF8Bi+SZdI/HAVhUt6+XBdk829l0XSCtcKtzTDXFJKDS
	 7Sk6nmb8LzKBg==
Date: Wed, 9 Dec 2026 07:50:24 +0000
From: Harry Yoo <harry@kernel.org>
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Cc: Alexander Lobakin <alobakin@pm.me>, 
	Mel Gorman <mgorman@techsingularity.net>, "David Hildenbrand (Red Hat)" <david@kernel.org>, 
	David Rientjes <rientjes@google.com>, Gregory Price <gourry@gourry.net>, 
	Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Kefeng Wang <wangkefeng.wang@huawei.com>, 
	Usama Arif <usamaarif642@gmail.com>, Suren Baghdasaryan <surenb@google.com>, 
	Michal Hocko <mhocko@suse.com>, Brendan Jackman <brendan.jackman@linux.dev>, 
	Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH 2/4] mm, page_alloc: honour defrag_mode in the bulk
 allocation
Message-ID: <axkEXFdU9oUS6Oga@thinkstation>
References: <20261208-page_alloc-sashiko-fixes-v1-0-ee7f3bb197d4@kernel.org>
 <20261208-page_alloc-sashiko-fixes-v1-2-ee7f3bb197d4@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208-page_alloc-sashiko-fixes-v1-2-ee7f3bb197d4@kernel.org>
X-Stat-Signature: ous1n8us8jjd8qi8ct3rusphmftne1ez
X-Rspam-User:
X-Rspamd-Queue-Id: F272A40004
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796802626-231957
X-HE-Meta: U2FsdGVkX1/VAANLVigKieFfouKZZR08oQTKRON/wugY1R1wSPO8wEE0Ywzd2G/8f+KlUVmBqkHBzwppwsTWvXeLverZqnbRjaS8k0VHesXVMvp+xZr0vmUkRYCtVIngprtagsRv0X1ZLD5661Bkk6D8TxSHMBqyk8Ctjdwfp2F0qvRxJDqgLyDaPf1mKyfnT0RQOVUTtQV/JbumgUndDEfL47ZcWodFwjjY+fpVT4XgAUqPJCizpUeZPa0OZTJiE+WFMPfTmUgsjyIw9NxtT3r2fMoyQ943egfjvvmCY25gX3oqYR5TArHFdNeBaZFJUkJWFr5+5phSE5Wy/tx0V5VJtH1+D+N2YsBV8MjQg/3BCZLiHcq9a35jwQvmKP/yK/y/yLHYpVwMLwJcipf6T/WczwWn6E9S2Li0CFB2p9Mm8ePuY/smAovCuVhokTkbNiAE44WlHH270l+LtoKor+1W4mMsWnWeAXp+SP/rmm3YGTDiNZnqczLo1gyMWfdqOybyKNnHVipVOWsL9F2mBKPHKNCMBz/RZRsMjAWTKJCBNcRUAbIZGqmdkBg07r77k7GicbYbxJhMuajHMcZGgbaKD1hyY+1Y48ea4KU8yJN9uZF9Ikt3+w0BJYfN9aRjAcYnkwgMT+Nd99Z8vdZhUyFJpnFrysSiHuceiyCZUkmeOY5R+HVZ6Sh0aF5wVBNSWx0l236rJka+izv9f7VWVZaq28kpnufqjTwKWzTzgFWS+GJk2m9qevmvLfdfk7dxVaLJThakTtnmrX9vrWtJ1Zg1rsnraJRINAwpyV2lSqGEjaTI4rf7vRrKMNKJVM5RqJgHMtu1JxlByOKgv6nOIB5Sf9v6oGw5cdOpOlPa/fXyNMqqnuj0bNRET4XEfE7FcT3Sx/81m/RM5cKRraNRLHxm7NsSxY6ITQsrLqvyA1FWHSfzCsx0hDJH8vzSHkVRKqxoDLJpoOk7C8VscrU
 bf0xmDsY
 4VlJrU2QBf/X2lZMbA3mL6e85U17cSf/DztQ27/zD4VFwrw/ut1XLiHilx4ceNmmB00AjyPUplh7jRSxeyzJdzeqCKXr/eNFU+OE1TgMgOCJqVTjSmv7XJag6WiQT+XvEeCk+xYzVjUFbFrmtdRYmwfteHYsUPaZn2dMO4/8qzDJouWDUWJraDaFLe9teqoCT8d4gqe9QjOw4Z7x4GDLp6qV2moDGlEJy4ACYUCdF/3HDOktBhnFv+Cj/7uDEV3MxaMyJNRGPfML7Kr8zBCxPQ6tpef0qAHOX87qYBBFl2trsiK6HU7BXTNi2RQ05xfiWUvoZG65O0yyKC8OnKUPkrHPBqcWEUUe5FmTxo4Pro5ZowG1p3FCeJRM7HNSgZdDeh8VotLmCBkhGrJRi2BEQtUwMcwZBCdnw8cYYgu8ZT0k8KXtKcE21aYw+3DxlSPrfNJJhhthJ5uUjlARoXBxIqr/coJ2iLKAPveb/guVVz4Xbu8Xnc66W/W9kGo+s85bkjqga9idxgyZ3yEBrZgmP4/M4keTAB6DxmOSo+pLtTrN91TxjRC/Da5vlyxTtC8FlIHjIM2AHOdx0o9AV6SNtkIdZSL7T2U7rxc30u+LujV2VmYw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 07:12:02PM +0100, Vlastimil Babka (SUSE) wrote:
> Sashiko reports that alloc_pages_bulk_noprof() does not ever set
> ALLOC_NOFRAGMENT despite the comment saying that it can be set.
> The biggest impact of this omission is for the defrag_mode, but it can
> also lead to unintended ZONE_NORMAL fragmentation where the regular
> allocation would fall back to ZONE_DMA32 instead.

Ouch!

> Thus add an alloc_flags_nofragment() call as in the non-bulk allocation.
> The downside might be worse performance of bulk allocations once
> pcplists are exhausted, but that's the intended tradeoff of
> fragmentation protection, especially with defrag_mode.
> 
> As a side-effect, ALLOC_KSWAPD will also be added, which may result in
> try_to_claim_block() setting ZONE_BOOSTED_WATERMARK. It's not wrong to
> do that.
> 
> Fixes: 387ba26fb1cb ("mm/page_alloc: add a bulk page allocator")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/bug/linux-fefe4798-e704-4f54-a5f3-bfa0da952689
> Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
> ---

Looks good to me,
Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>

-- 
Cheers,
Harry / Hyeonggon

