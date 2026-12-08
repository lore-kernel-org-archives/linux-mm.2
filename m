Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 53696606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 15:18:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ewZfWcJf
Received: by kanga.kvack.org (Postfix)
	id 75B8A6B05B7; Tue,  8 Dec 2026 10:18:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 732CE6B05DD; Tue,  8 Dec 2026 10:18:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 66FD76B05E3; Tue,  8 Dec 2026 10:18:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 485326B05B7
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 10:18:49 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id CE6EF40D0E
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:18:48 +0000 (UTC)
X-FDA: 85521173136.07.C320280
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf28.hostedemail.com (Postfix) with ESMTP id 3CABEC000D
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:18:47 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ewZfWcJf;
	spf=pass (imf28.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796743127;
	b=b00GWkRkeaPELKJEH3aW7mU3FjQcPqy1HlTVMUQMIYVFSF4YxWSfLURni8HLTq9jmBkk34
	WLKpWMYAjio7rJJWd2mpeO/xkQz7S0esGyrz+KPt3KLbDMVxnRTIhsPlia7liZXiSv1Cjv
	xUwCZkbb/Pt9HZFU54PLRHNJDkyD2w8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796743127;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vu64disdCwFhp6pCYm2T0A6AJ+DX/7IPxBlHfe8Xg88=;
	b=jC6/xvdbUNV2ilbU+MJoQD2wnKrBemHDN1w73jfzGZFrsLad7p+4Qn9n4iyIfW7GL0sDLx
	R7AYo5vgUuwZbenXFHCSb3T9JEIsZgDLuGUWChZ228Ipz7qN15oryaO+nteYHaiIIMLs2o
	fxYZcuozGJQcHm5gi1uxUYs9OqVLOao=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ewZfWcJf;
	spf=pass (imf28.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CF05661297;
	Tue,  8 Dec 2026 15:18:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E1B61F00936;
	Tue,  8 Dec 2026 15:18:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796743126;
	bh=vu64disdCwFhp6pCYm2T0A6AJ+DX/7IPxBlHfe8Xg88=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ewZfWcJfjhAN0rPShd7VfAlx+AVXzTdgjb5oC1sY0+vIrgLBKvWNnN8GBx65RrJya
	 +xw+pcACOalwntglqP1oRvtNAp9+uv/e5CEowlN4IyiD+78T+/VTC87wXQRXp5yDqi
	 aawt0zD657NhAFefYnWJCO9udQoNmxj2z4p+dspVj27TbtqF72Mlkktp7EkrxOaWxD
	 nRlt2DuaO8KUkWl+KRfTJF/DXryAIBUEQCLZQHCYE2RDvUa5fv/dNxqyl0/sNim5n2
	 AeXw5pHkzS/8VFe17jtDC9O8sj1FlGOcZjuLYevNbXy6w7+4m6+GmPl1Y2M1D4S2yh
	 T4HuuBbNtcL1g==
Date: Tue, 8 Dec 2026 15:18:44 +0000
From: Harry Yoo <harry@kernel.org>
To: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>, Dev Jain <dev.jain@arm.com>, 
	Rik van Riel <riel@surriel.com>, Qi Wu <shijing.wuqi@linux.alibaba.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Suren Baghdasaryan <surenb@google.com>, 
	Michal Hocko <mhocko@suse.com>, Brendan Jackman <brendan.jackman@linux.dev>, 
	Mel Gorman <mgorman@techsingularity.net>, David Hildenbrand <david@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Mike Rapoport <rppt@kernel.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	kernel-team@meta.com, stable@vger.kernel.org
Subject: Re: [PATCH 1/4] mm: page_alloc: do not capture HIGHATOMIC pages
Message-ID: <axgfMFkcD_Hmi6lk@thinkstation>
References: <20261207182441.2810512-1-kas@kernel.org>
 <20261207182441.2810512-2-kas@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207182441.2810512-2-kas@kernel.org>
X-Rspam-User:
X-Rspamd-Queue-Id: 3CABEC000D
X-Rspamd-Server: rspam03
X-Stat-Signature: mxjkueuj8wf4nxsdhaixa993hmhym6aa
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796743127-181943
X-HE-Meta: U2FsdGVkX1+xV5I4G/fDJj5cflDPc7iUN/Qs/GUmVzlLmfMxtHjarjbDa7Rw5zkicDk0OKINRCQAi2bcyOKmvZ6ME7ehrNSKTA/BBiTqMoN9Gr+H9C5CMMbvI56EEtQc9Wa/mhT4B6dMmurIzxbLDQ013Ka/4NKSQGslPok/nRH0VZ17RAWNXrafL3DrOX43i0Ne4+q8DTgPGYIpEF0uOiYHGG0HxjgA/7BGsPFWxk/XRBg4wcakRc3j59SNcObVGrw/B10WRqJ+cv0znhKzZNHPto0Zjt5iq5P/rgfXMoWq/p0hN/lKXAcsnRvWhmgJnS8PaWBtrFU1WAOzUEV+nB/NpICuwwPxjsjC8mNXlseoUdxb1ONkiprnZDEqTy6MNi9G5YZ199tG5pXYi/UoJItysmy3UsfUZCh34yyMcIMchA97CVrkJ07WgXoEh/N7K9KJepw8uYFzVsriB8a7vd3KdeQSq86uNkZKOWKXSqV1veLzpskqawQ69iK27gMwpgqJp07f+aCzIAl0ig09I55j7qX/mR2D9gTtBaRv67iXxdHSlau2anF+ijg3ssJ7CgdHAONo4k3p4xZQnpHspMHnoQWvH5wwYTgzSoSdeOJjYIBn1XXeDaCXOWUV89dGvHDI/SVy8yizIhGqwn6Jb7j/EuDXyJkPSmeH8AdHW8XRw3dYqNVwH75dfYVILa0OZcHmfqTTq5oYl9PQ+4xZ70EjC+2EV/APRvJ6asLVAKsY7waxgTgY8FT86P4+uuu/2qeYcVdNOywWwQA2JWt/tiKXipPgg2oTq595SGsFNiJhLvH/je4yUQbpevxiQrwJwZWeLc2pqH/FvgSXsfJ2oGVpACRYG4kAY8kYl9lW2LRmvYQd1o8Jy/4dRJlpLfVhWVeonwe9WXHsYJffXQbsGU+OZ8VgAz9NLLzdJB8RbIU45vilXaZBI840SskFr+bBbXEn1RpHmw4dw74762M
 BgTrqZx2
 xotFB9sbLiqQ53zB5jin6JYxagrp472dheoDVsSR1g4HuLpE8++/BNQkved2mD7JV0l+IgxiiZBZ6ItOXyNWr/N6vzrAYiOmBuZFvuUjYXtr+MNxUsBQRLYYOtFNQBDYO0+IFnYKPPB1qAMw+n6S657twnBlJ6HZIENlWTsoEVGR0l8KpE0onlZP6+S20zeLjSC71xGXhTTOEqFHDglQ+eoJVPBgfgPLfLeZ4vGsJ6L3C8TE9OmJd2yFcXLGzwa1BnZvZ69+PgwJoxO4io9Q1aBmfBuRxuzD9acbDNFM7XEuNWjVsNmGk1F2diHqPj+XSurHUwQd3cRtx4s+qjkwJDxQZlzOcmrU4T0oAXaE9JD6bbW1zYQytYMoDzCrtLKHxkTC3ihJ8w1vRThxKwBFGgn3T1Kp7JthV7nD+OjnqR7DQnxN9tRchWFCnR9+9/8umK4AjSUn/9hC1z5vU0JO/RXJIZutBoDfv95vfGLouspQoCNxLAagjrYoH5oJymUovzfTRbfAuY64brjiQIviCgPOmuAHMnLWCGJIyi/8GhNclRp/JI1nKdJxgIT8ljTGQyVqFq4rNA6K5cBGdS4lThX1NZ/MDE5Nas+H5huWoReBTUZJz/THjrqGZvLTt+X8EAteP
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 10:24:36AM -0800, Kiryl Shutsemau (Meta) wrote:
> From: Qi Wu <shijing.wuqi@linux.alibaba.com>
> 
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
> Found and drafted with AI assistance (Qoder). Reproduced on 7.3.7 with
> defrag_mode: order-0 GFP_KERNEL allocations in direct compaction captured
> 18 HIGHATOMIC pages, freed from a hardirq timer, in 300 seconds. None are
> captured with HIGHATOMIC refused.
> 
> Fixes: 5e1f0f098b46 ("mm, compaction: capture a page under direct compaction")
> Cc: stable@vger.kernel.org
> Reviewed-by: Dev Jain <dev.jain@arm.com>
> Signed-off-by: Qi Wu <shijing.wuqi@linux.alibaba.com>
> [kas: replace "build-tested only" with Qi's reproduction]
> Signed-off-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
> ---

Looks good to me,
Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>

-- 
Cheers,
Harry / Hyeonggon

