Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 679E0606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 11:08:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EHvhhVxL
Received: by kanga.kvack.org (Postfix)
	id 328826B05B2; Wed,  9 Dec 2026 06:08:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3000A6B05B3; Wed,  9 Dec 2026 06:08:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 215FC6B05B4; Wed,  9 Dec 2026 06:08:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 020336B05B2
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 06:08:09 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 37B6C80378
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 11:08:09 +0000 (UTC)
X-FDA: 85524170298.13.8A61669
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	by imf14.hostedemail.com (Postfix) with ESMTP id 3AD46100013
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 11:08:07 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=EHvhhVxL;
	spf=pass (imf14.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.161.53 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796814487;
	b=CJMGLCSItlEhzaEWctfm8hTZ3f0//wAUz5cKC2GKbe2w4/MCFdxuMTDdWp86rVCarI0Is7
	K5fO7eaizheMU11CNBETS4uR3osoIly4qphgIYD+VIjR5dEYmHVl1K/gugCbiTHaWRrtye
	XQI/i4btKFPWB/PJzTkH6c+/4C4KraE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796814487;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qw8WAMaq0hxDQJid8co5ahbRiO70dGz1jFNt4OEXL2M=;
	b=Uy5OqSSBJclvOLI+VQeUGRHPFFB6N65s3reN7XFRmLHSNDLKyrRtnp7+TaChUvS5kEGb46
	wamj2NtoL0jX5g8FxNLsENLISDIySmHovpDV9VVzcfYoKvoQoZLZezxVvG3QAeU0WwEmxd
	yj76Vn0fwKApLgmq2bF2xyatW+WSe7o=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=EHvhhVxL;
	spf=pass (imf14.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.161.53 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-71ad2c6491fso1016802eaf.0
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 03:08:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796814486; x=1797419286; darn=kvack.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qw8WAMaq0hxDQJid8co5ahbRiO70dGz1jFNt4OEXL2M=;
        b=EHvhhVxL6g67hZoNowsjGatI3Sk838F6k67j23knqz1uLOtlLMszq7SBjUxYIYlafo
         1pJUxwBhnkgvSEmH9I9hw2hAVsTbCMQi0z8B65VdEFivBy1pubKgr1UUEz0F3IkkhWXp
         ELXcb0CFhjZon4PXNIRPplNVfkf15ETzTQI68f04cZWNsTq0Tp/D0DOc0ekbVv6p2IwD
         q7jz4+Pt8FZCYDkhi1q6EgDY1N6mGURy354cyeGPBDvjB54kaD5nGswvHg+cuZeqvBD/
         sdulwAnIYkrv1xCQzlVhLhazSz+/waetrTuKu0CpP4g4jTkRJ5BVcWTwoFG4i0zXS9At
         1fpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796814486; x=1797419286;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qw8WAMaq0hxDQJid8co5ahbRiO70dGz1jFNt4OEXL2M=;
        b=KU6TTg/BwdAQPt8xJE4VGzqaW95bAgBZzW8GJXDUF5rhl/Ve0dluNKjrQfXdyRtS3J
         CbsanL6OEC+7B+yCLP7ecAvF4v1F9IOf/UV9oDrxG1+chXJxp8c9ibYLT5tavAOtSbtV
         kHgXe1HXDeQMG/oCZnZpKHtrezUKINdz/4xDJJZlXJkWsa+QV5yhBo1NjNDqSja3D1L5
         7lItC6J7HvtD+Rg0aSCGqZ1gCzjT2mfIpnpZWTsRt+p6PcvCWRHRdp62StyWFMXH2GKY
         dtSll2Jnw0apESYqg+hbbpaUsun3kp0PKI8nP40FKNCg9VBeMEiRqBcdmLxeOi4xz7U7
         8HIw==
X-Forwarded-Encrypted: i=1; AL+hErH1AC4sMFB1oL1to/DONBrM4RAsFXLduzGlLN3wScFBIGGpN7kRU41sLqf77g8Qj0SC4uBIdAaZZg==@kvack.org
X-Gm-Message-State: APuU4Z/olh6j+g+5GQXpKQuzxL7ZGCI+C5INy0s41KHo4iSN2hfdkKaU
	pnydIMpQbzmhgG2ZSypKVhvG4CJwdy2Wt43lu36EbUWCWurqgF1+Qu8O
X-Gm-Gg: AZFdTZf+hCVFPgTly4agfVQfAgZlw8JrUNrLW4uXw6C0fDCPvwef+hlk67krDIVChda
	JLnJJdrkgwT04BSd/l2BIl9xNYv6t4juUUog3dpUJmCvSMDYrDPE4G/ARiABrFI9PM7XBomU9db
	wOJewphJDZichO8M64irkZOMwFbohvniTMKKqI1HmSe+bC4O49W9hT6X6SYlteQ6T7OkQ2G3AK3
	WxoIeMhsxP1ZDaF+96IeXY2Ru1hJ8p/JCRBYhIE/TbHSPbdhcmaqtXO1F2qVRBFjUjG+LaaZRlz
	eZ3KwI52DVR353/1zJIxhTgx5QYbjifuklGaIP0obd5eaw12IL85oC44+r5vkFyKqzIWkdjPz/G
	G5qwiufUh+aApSc/bGkK/mEcy6vhnpB6kjeH3nTq9p58j6BAdDHhVAYPqgqQiGSwXJU3IAVJzE/
	wLtEf8kcbFf4G5qFoKa9v0uhzXN3nbeT5ZBvvL6ILQz6jYpldbrqs8fm0ZVEjT73Iu8zqrvxWfn
	k0P8ESIa75ffEJmgvIWyxMzW3c1Zp0nqQOfR29tFImNMK/ofajcE4jIxfarDgzPBqpPmkH/kIej
	nlr6LSKFLUGxFYWOxAYQalGNGYeFWZdNUXbEdyP0Ay3gz/2LgUjoyux005Q=
X-Received: by 2002:a05:6820:f034:b0:716:ab86:59f6 with SMTP id 006d021491bc7-71c2977ae64mr1331613eaf.8.1796814486096;
        Wed, 09 Dec 2026 03:08:06 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:43::])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c2acb87bfsm2196779eaf.9.2026.12.09.03.08.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:08:05 -0800 (PST)
Date: Wed, 9 Dec 2026 03:08:04 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Johannes Weiner <hannes@cmpxchg.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Michal Hocko <mhocko@kernel.org>, 
	Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	Kuniyuki Iwashima <kuniyu@google.com>, Harry Yoo <harry@kernel.org>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
	Maarten Lankhorst <dev@lankhorst.se>, Maxime Ripard <mripard@kernel.org>, 
	Natalie Vock <nat@pixelcluster.dev>, Tejun Heo <tj@kernel.org>, Oscar Salvador <osalvador@suse.de>, 
	Balbir Singh <balbirs@nvidia.com>, linux-mm@kvack.org, kernel-team@meta.com
Subject: Re: [PATCH v9 RESEND 5/7] mm/memcontrol: move memory stock to page
 counters
Message-ID: <20261209110615.3155944-8-joshua.hahnjy@gmail.com>
References: <20261207141943.3506310-1-joshua.hahnjy@gmail.com>
 <20261207141943.3506310-6-joshua.hahnjy@gmail.com>
 <sashiko-outbox-256729@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-256729@kernel.org>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 3AD46100013
X-Rspam-User:
X-Stat-Signature: c95ibetj49o6qdk5m1weqrq5q9z9d3ug
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796814487-702129
X-HE-Meta: U2FsdGVkX1/kmTVTIxuhY/WzyTBo6ajcnH+BOUJGEhZEUUOavZ6AA59QX9uDkLBrwMcTcfZDenusFGuHpGg0xgbwTys5Hd+Jgl97EMHzs6Lyy6iL1Rm9djWvsGhuIOGW0d3FcrD9V2Q1whYZ6LE7gSm7kGruWGaT4IIomTdyhJxxo/tI00UX3Se5yUvY1kWC7at75xE/fbgP4c02rnRJ+8Cx4kUrkOtn717J6shFkLWtTDkJqda4sRUj0JYrkF46YC7f+9B5jU2ma4i3pqEORuXNsnhtuOXH/rUW3qgAn2CPX4kXuAd/bjJj2IvYvu21Yc0KW1TQg9mcGrxNN+jrkyqJcGKSYPuxuLNG4qFb28KOu6vEj5cP9I+zBaEfOMQnNlrUrkcmoGtqV0c6kwj8Gp6kFpEZZ4IM08C1dew88udEogR+RXkRbhEBgZO50RJmzgG1F4FG6La8uWU1qzJbNtxaLhMAOUBUNSG29iN6vkbEovwYaH/WJ3RlTSx13WNe/SQXTaGddwPhyihGVBkJSNebGGcEJ5db/lA2z6sL8UwyfoUePcO3LZ5tYpJ2dEIUFq5qVQnoX4exGAjmI3GwdMUxMwYyHiij/p22eeE1AMF4OxRAm2m1d0LGGFgKnoFw5YBBuSEo8A2RP91XKFFmK8Pcida33ycVy5HTpBPol1yNqi7FgqXpaveK+PJInTSk5MTycX3pxR8L6emcRGJUCkj2mYOo1NUeaO/4mLv8Cs7hP5BCz5xJ7bvfEx2+X2g/DAlVkIpIcGLEZJlQ3AqcZLYW5PFzlxHGkNkw7a4UYWA8w3R/Zr3Kh6Fk9inEBaYZQy4JoKu1RTZXBbo+ukYxhi0cciCiGw//XabF8KFTzcpG9zY9+tQ12MnX+uUVtDs1clAxqJfB2m1o2C2nSuT9PD/jLLFi/iKHDqwRXRVJInevDyNgGT2aN/JStG6bQspiJBLY4bcpVkoJWN5TpjB
 fGqUuPJk
 K182AX6Gnk6CPYvvxYmXx4lyD8O7ScYbmKQ+Hzxg3RnHff+sqFcf0O+kK6w4+iwx4GEMSbjKhPmrrRcAGVKgTilahmD/K8zTy5TvruegItGOrM3zh96bPoWXtzI84RWTQnhl74hJFYBZt84rDu2+BHZUq9IoXR7k393FtRgjbn74dhjriCd3JpIQmULOqOqofS31UcEGa+lsqey7VJHNNyE5k8258y2HtWmII33AkY/HSm/QtJjgYanDDsWuWPPPpKMOSXxto494BpAuqRQaBwwUnYWzRfKZva+EUyr27FJz/Jfq8PypxxRs+YefKqRKF9pCNof1/Rhk4GGvsrvMR9tNmn7NeUHwNQu0JP/l9CHlj3tS7KBQ/1BLLCI59FiMyMm4DxuFGybCL2rDE2zAK2sNkLeaP4LpXyUZU/NysI1jKF6TibTeidv+9eRrHNwFMwhYL6cRzoracdA/KLT8EI71EarI6+6oVb4ABX5gFgQ2yl4ytI2Tez9Q7gAbU2nt3VmZjZ7wSi0gZ8TR1BGJLLkzsTahlf/q5WnYnCCwzaVWCJoB3hS69zepk/DK/qSZBEfG8dhtk3SBfDGk+80jcIrUAo9RQsuJx7HJvN0i9lg4ZlRo91ZiUMS79qLmRvkYa3mEqlaJVE50g1qlxY9cHX0lEu+eQ+tNfhdYqojsv0L8TVHU4kHZ7j+r8tcDjpJL4eyb4QFHEwS73aoankSSfsvSU/YExSDLzK+8NpwmLA3k8J5RWLYgi/sq1E9Fy768h01eB0cFM8p7dePArf5fPk9Y9F9GPvuL8BSH0GJpMhVY0fPHrW/4LEjBe54GaGULfwAKV2gd1SK59Zn4nQ1Y5+NhF8D8HPNDyhr+iGa0rsHosxQGQp1XoRCluLg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 02:20:06PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] mm: cgroup v1 memory.max_usage_in_bytes can exceed memsw
>   watermark
> - [Medium] mm/memcg: memcg_charge_reclaim_options() ignores ancestor
>   memsw.max limits
> --
> 
> commit fbd33e92380b3bd9a744e50ac4e319e0d7dd158b
> Author: Joshua Hahn <joshua.hahnjy@gmail.com>
> 
> mm/memcontrol: move memory stock to page counters
> 
> This commit moves the per-CPU memory charge stock from memcg into the
> page_counter layer and clamps cgroup v1 memory.usage_in_bytes to the
> smaller of the raw memory and memsw counters.  It also adds
> memcg_charge_reclaim_options() to avoid swapping when memory fails before
> memsw under equal limits.
> 
> > diff --git a/mm/memcontrol-v1.c b/mm/memcontrol-v1.c
> > index a146e54c6f9f7..2f29315b69fc3 100644
> > --- a/mm/memcontrol-v1.c
> > +++ b/mm/memcontrol-v1.c
> > @@ -122,10 +122,18 @@ static unsigned long mem_cgroup_usage(struct mem_cgroup *memcg, bool swap)
> >  		if (swap)
> >  			val += total_swap_pages - get_nr_swap_pages();
> >  	} else {
> > -		if (!swap)
> > -			val = page_counter_read(&memcg->memory);
> > -		else
> > +		if (!swap) {
> > +			/*
> > +			 * Both counters remain upper bounds on charged memory,
> > +			 * but cached charges can make their raw values drift.
> > +			 * Use the smaller value to preserve the user-visible
> > +			 * memory <= memsw invariant.
> > +			 */
> > +			val = min(page_counter_read(&memcg->memory),
> > +				  page_counter_read(&memcg->memsw));
> > +		} else {
> >  			val = page_counter_read(&memcg->memsw);
> > +		}
> >  	}
> >  	return val;
> >  }
> 
> [Severity: Medium]
> Can memory.max_usage_in_bytes now exceed memory.memsw.max_usage_in_bytes?
> 
> mem_cgroup_usage() clamps memory.usage_in_bytes, but mem_cgroup_read_u64()
> reads raw counter->watermark directly for RES_MAX_USAGE.  On the first
> single-page charge in a cgroup v1 memcg, memcg->memory is batch-charged by
> 64 pages while memcg->memsw is charged 1 page, breaking memory <= memsw.

Makes sense, I missed that path. I'll add the min() fo the watermark
path as well. Thanks!

> Resetting peaks via mem_cgroup_reset() also sets memory.watermark to the
> raw counter value, leaving memory.max_usage_in_bytes higher than both
> memory.usage_in_bytes and memory.memsw.max_usage_in_bytes right after
> reset.
> 
> > diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> > index 692349f70bb66..3d35b80569397 100644
> > --- a/mm/memcontrol.c
> > +++ b/mm/memcontrol.c
> 
> [ ... ]
> 
> > @@ -2819,13 +2622,33 @@ static void memcg_enforce_high(struct mem_cgroup *memcg, unsigned int nr_pages,
> >  		__mem_cgroup_handle_over_high(gfp_mask);
> >  }
> >  
> > +static unsigned int memcg_charge_reclaim_options(struct mem_cgroup *memcg,
> > +						 struct page_counter *counter)
> > +{
> > +	if (!do_memsw_account())
> > +		return MEMCG_RECLAIM_MAY_SWAP;
> > +
> > +	if (counter == &memcg->memsw)
> > +		return 0;
> > +
> > +	/*
> > +	 * With separate stocks, raw memory can exceed raw memsw, so memory can
> > +	 * fail first even when equal limits leave no room for swap. Don't swap
> > +	 * in that case, as if memsw had failed.
> > +	 */
> > +	if (READ_ONCE(memcg->memory.max) >= READ_ONCE(memcg->memsw.max))
> > +		return 0;
> > +
> > +	return MEMCG_RECLAIM_MAY_SWAP;
> > +}
> 
> [Severity: Medium]
> Should this also check ancestor memsw.max limits instead of only memcg?

Yeah OK, I'll make that change in v10 too. Sounds reasonable.

> Consider a cgroup v1 parent P with P->memory.max == P->memsw.max == L and
> a child C with C->memory.max == L and default C->memsw.max
> (PAGE_COUNTER_MAX).  Because memory_stock can cache pages not accounted in
> memsw, C->memory.usage can reach L while P->memsw.usage is still below L.
> 
> In try_charge_memcg(), charging C->memsw succeeds through P while charging
> C->memory fails at C, so this check enables swap.  Because reclaim runs
> before drain_all_stock(), vmscan swaps out C's anonymous pages and retries
> without draining stock until P->memsw.usage reaches L.
> 
> Walking up parent_mem_cgroup(iter) from memcg and checking
> READ_ONCE(memcg->memory.max) >= READ_ONCE(iter->memsw.max) would preserve
> the hierarchical equal-limit no-swap behavior.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261207141943.3506310-1-joshua.hahnjy@gmail.com?part=5
> 

