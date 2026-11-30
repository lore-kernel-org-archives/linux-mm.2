Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7129D606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 15:56:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IwkHTcjX
Received: by kanga.kvack.org (Postfix)
	id E50C06B05B5; Mon, 30 Nov 2026 10:56:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E27106B05B6; Mon, 30 Nov 2026 10:56:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D3CE36B05B7; Mon, 30 Nov 2026 10:56:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id AB11B6B05B5
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 10:56:37 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 2D4C5120B01
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 15:56:37 +0000 (UTC)
X-FDA: 85492238034.04.FEA96DE
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id 85285C0003
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 15:56:35 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IwkHTcjX;
	spf=pass (imf22.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796054195;
	b=upOvU3XD1L4x3k8CbqDAom/aw9N1fSLJC8d9HyqDjYBkIy/3AlQ4bCSiKuTEA5c2/VObk0
	xZ6920OYw1SRub1TA0JymxCjYM/H0f0nMnKM05Mth+xbn+5i1adkRncgk+4cArhzNZHBCl
	BA4ZTiUnb4fclsTuRTN7gRwn49XgYlU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796054195;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=g2C8iGiDaQlDKox5ChXQWmO5VvmMwCg8J46nqzWAqcg=;
	b=E8GNWiDRf/tvNVB1yvh4a91b1niBXWmqTQ96Rd9XktQIol7+xqSPlWxcyrUCBQNPChZLL3
	NytIrZ3PEamP7vqHxYkhfk27CaXY6gBLZaLHWXA7hDTHKowxNADjFB3h4onycbwXLa+w0r
	xfdgYuvObv2ZSTesbHtkOhdO3fFbhMs=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IwkHTcjX;
	spf=pass (imf22.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A16134114F;
	Mon, 30 Nov 2026 15:56:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA8851F0089A;
	Mon, 30 Nov 2026 15:56:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796054194;
	bh=g2C8iGiDaQlDKox5ChXQWmO5VvmMwCg8J46nqzWAqcg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IwkHTcjXRmto91GdyHUJ4auMBrNBIwksasvTfXGYiqn8QNCQo4u7wsw5oP7pzRGZ/
	 AQMJCA7gEnp/xsgr1JWVIIcRRWKYiXpFZ+YmRybUA2OyOo/9m6hkgdQsQTf36zra9X
	 s+SQyKSCwN73CHIFN8JmBBU6EDK7WT6HfqTaeq9njIRJmRX9NWbor2IZkgbvZiJt68
	 LEbmMgygCRDk5/VezCMDedUhHniQnkRVMgjfmm5y4wm5f6P9xOEHk9RthTZWSRd4AZ
	 k+X/pMN+RX7OVX8YWLR34Ys+NOl8GItlPr4lv5z9s7GDD9J7DbwYaT2RurxuJIlL+4
	 B5fQscWP4kDJA==
Date: Mon, 30 Nov 2026 15:56:32 +0000
From: Harry Yoo <harry@kernel.org>
To: Qi Wu <shijing.wuqi@linux.alibaba.com>
Cc: Vlastimil Babka <vbabka@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Mel Gorman <mgorman@techsingularity.net>, linux-mm@kvack.org
Subject: Re: [PATCH] mm: page_alloc: do not capture HIGHATOMIC pages
Message-ID: <aw2YvsxiydxuBY4B@thinkstation>
References: <20261129142350.123923-1-shijing.wuqi@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261129142350.123923-1-shijing.wuqi@linux.alibaba.com>
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 85285C0003
X-Rspam-User:
X-Stat-Signature: 8a866qjc7t855finxfa9o71g9c9ayfi4
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796054195-748570
X-HE-Meta: U2FsdGVkX1+jjip8ZHJnnBzgsLlSWVjLurbXPa510I+XyeWuJJXKNoTOf4unAgaxJBvVtsBIES0b0mFDabmV8xvDPwqbgZN43e2K1Pm8KJXhfuDM3IzDr+hqe+Yp7umxOp5QJY6UMvUOdrAP6r4NVkmKKFr/nZlqc/GQyp2Wwf0OYbqmT0gHEJzK30yDWyvoe1MYG1XsUFAEmAjKK0PEziVaFobLgteZiqBixxWV18Q8Xq02PPyqyGCCSa2tU/JLLoOmgpHQBu9hVimuMkC5M1klDepVNkytPluUn+iiNyPYCVYSt6bJ79OBH2IIvPcMkPI4yG2B9xMfrjW4l3L2By3Xbh5HZrQ339vg3+X7YY+U9gDKG8gcmo5eLCD6D35yra6XN3lE+ZcupcBie3hjhDE3u5d0rh4U0C2MCFPpJ4s4hNJSKxnsRm/uPGKabxEyfb5KEWHDZlPXJWserX+M1PgvSrcztUzTncGf1Sd2f1ho+UWrZGng/F+rnfHHstG561pDeSBXKH56ZLaAsh8RnKMaws+h1gpq8h9NQzyemY5DwC2SE1K85SVNn1ZDaNJeu6rKyFM+6L5UzkV/5Q0Du/ldtL5CgLBIzc5OqgbjJAyohew6cDtZRJOA0ojWTYrr8+nF0yVzwMUkCKJQYs1EGu4aDmfg9wObq6fHSf//ASwtkd8azww1hKmwu3Wu6j9I26QN0qDWk5xjICpsl703lGss5nbSakJ0VzMDJDdJJKJ5IOUbqcQhMSwOqn+zvox5nmCGznj2HDP1W123UAKk/R87RdfdCQbQ3WV3QbzM+A7QhOJnZFhTOLqbEPoJrX1B3KK5xg5az1pPJWt2N7tnAPZXA2/y1LIn9hWloljpaKEkoLztlbt5muzTGriHWSRweJmiojhUTXvDCMtOfWSJ12ZLO3Cqx6KCHmcnoCOixtdFd/OWUCoRgIPF9eCRVOEh2/6oM9LSFYBVni8FaHu
 iS7ToqsZ
 ZsZ7pL/uGKhiAA54/+UIodiYweqKB5GeWfI6RPIX1Q3OF0YQ5pfEgNiMNZc4UVHAkPOFchPAXdU/L9ZC77s6qjk074OSed4bjflBZVl7t3VMgvetPVQoBc02IUf5rBQ7xPuZ3a32J3SREUO/nad1Be63qQIcSeRHKB6ysmxqt8uLVSY2FFyU7FZLtmjVb/g47QH9irkSxK3n2X1ad5a3o1Y/LCtFSZAMplNu05r9Dm2+I3e2dITM31a3UFDWZoxfot15BvORhVpOBSi0QMt9vbWDAgYDpJXvmitwg91ESaqnccMWAdS0x4Q2zngPO7k73Tl3f/7ggm0Z5F+F88Q+bGZH1LxWgDGxFKilN499DhKmWRpuJUKHJsfswB0bX+uJpxkVxc+zNuG3r0aKa3oJ5ebEoSiH1TNi63xQ49dLn9i2T/Mx9/Y9TbfvaY/FghiQdzKq8gHpQ0YySs2YkWvn2/Ue4ax4QUBE74iVdIkl0lbYjeU3GP4lxohjnNxfMbBk5Al6pB7zIoEfX4FRplQ/Ha1Fp3yVvcL5f83vOnVCckbCVPVhwFG+81D/OkglLyN+v2WW0
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 29, 2026 at 10:23:50PM +0800, Qi Wu wrote:
> compaction_capture() filters CMA and isolated pages but not
> MIGRATE_HIGHATOMIC. A captured page bypasses the buddy freelists, so it
> escapes the ALLOC_HIGHATOMIC check in rmqueue_buddy() and the
> nr_free_highatomic watermark accounting: a plain blocking allocation
> can consume a page reserved for atomic allocations. HIGHATOMIC pages
> reach the hook through PCP drains, which re-read the pageblock type
> before calling __free_one_page().
> 
> The gap has existed since capture was introduced; commit 7e8756d7ad22
> ("mm: page_alloc: fix non-movable reclaim storm in defrag_mode")
> widened it by sending non-movable order-0 allocations through direct
> compaction when defrag_mode is enabled.
> 
> Refuse HIGHATOMIC pages like CMA. The page then enters the freelists
> and the allocation falls back to get_page_from_freelist(), where the
> reserve checks apply.
> 
> Found and drafted with AI assistance (Qoder); build-tested only.

The idea of this patch makes sense to me, but would you please at least
try to reproduce the problem before claiming it _fixes_ the problem :)

> Fixes: 5e1f0f098b46 ("mm, compaction: capture a page under direct compaction")
> Cc: stable@vger.kernel.org

... especially when backporting a patch to -stable.

> Signed-off-by: Qi Wu <shijing.wuqi@linux.alibaba.com>
> ---
>  mm/page_alloc.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index 2fef4092c913..4443d715df2d 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c
> @@ -735,6 +735,10 @@ compaction_capture(struct capture_control *capc, struct page *page,
>  	    is_migrate_isolate(migratetype))
>  		return false;
>
> +	/* HIGHATOMIC pages are reserved for atomic allocations. */
> +	if (migratetype == MIGRATE_HIGHATOMIC)
> +		return false;
> +
>  	/*
>  	 * Do not let lower order allocations pollute a movable pageblock
>  	 * unless compaction is also requesting movable pages.
> 
> base-commit: 4f069ab1ec243e6b60dc438772905855c60774e8
> 
> Notes (not part of the commit log):
> - Checked against akpm mm-unstable (890dc639d8a3): compaction_capture()
>   is identical there. The in-flight freetype_t rework and the
>   "claim blocks captured for non-movable use" RFC touch this function
>   but are not queued yet, so this applies cleanly to both trees.
> - The hit rate of this path can be observed with the
>   mm_page_alloc_extfrag tracepoint (fallbackmt=HIGHATOMIC).
> -- 
> 2.47.3

-- 
Cheers,
Harry / Hyeonggon

