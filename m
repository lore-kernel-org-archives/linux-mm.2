Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1517C606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 11:47:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JLqQKXbP
Received: by kanga.kvack.org (Postfix)
	id 3FA866B05B0; Tue,  8 Dec 2026 06:47:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3ABD26B05B1; Tue,  8 Dec 2026 06:47:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 29A966B05B2; Tue,  8 Dec 2026 06:47:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 0A7EB6B05B0
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:47:39 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id A2E671A0B34
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 11:47:38 +0000 (UTC)
X-FDA: 85520640996.28.0A950FA
Received: from mail-oi1-f174.google.com (mail-oi1-f174.google.com [209.85.167.174])
	by imf22.hostedemail.com (Postfix) with ESMTP id CE5F2C0009
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 11:47:36 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=JLqQKXbP;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf22.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.167.174 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796730456;
	b=Hh0NfuIzx2QyH3Usy3RQ8Yk+p1xNRMoSKmI8eUozEQR56DEHyu721kzPdEMMs1PFrISjgg
	FLhb1AmUSqoS87zlyHuTQfTdZ+7uPc9K+oF31PyjmJALZ3yhfdW1quKocGdsiuX9uZhYfn
	3+vAcYJkSPWqKwRPKO+8QUXgpXZJlCw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796730456;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=aACPP5zGIiuFpwM7vUnY1PoezaDMTg4KRYbHPS5qHuA=;
	b=0ENfTRE6p12raSTN0ohIloXE2YsJNhK4vMT9bayCpTKxLbzKpjMeFvxfnc07HkCfqFyaWB
	tavuXlyswGs5HshS/jNlkcaHfhXvOFNbwiz5SnRLEpKf0+EDoDW9q+NNCy4dCVLY9JOLvp
	RMTk3h2oJIxkMtfASF5RufENccEXMto=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=JLqQKXbP;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf22.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.167.174 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
Received: by mail-oi1-f174.google.com with SMTP id 5614622812f47-4f14642adb4so2596913b6e.1
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 03:47:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796730456; x=1797335256; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aACPP5zGIiuFpwM7vUnY1PoezaDMTg4KRYbHPS5qHuA=;
        b=JLqQKXbPnO/kK2ph44KtN1u3WOQpWV6qE97MQwkljSmAdQZyPBRFgAB/TO3N4Cb8m4
         1c+dTWSGbzy2OaYuq3WrXX4lpHM0obbW6IpmWHppup1/aP4O5mXDM7cgcMI2cMEAmhps
         Ehk48HOuWFtkzJgay2GXt0vxNJ3rxT8buwoQ9gH1sKILss42hjpuONm2nTD+PLwQq6ry
         4OsXBIVn2wy/y6vaHVH2eXL9vX1V4dNy33SIUnQc6im11pCgUJRdVWeYOUoGEAPjs3sk
         DhA7GGM8+qBXUZGB4XBHU07lxNM8CP7d6moVSdfftYThAaTdlUWPewnjBvcrG1BxQyZ8
         770Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796730456; x=1797335256;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aACPP5zGIiuFpwM7vUnY1PoezaDMTg4KRYbHPS5qHuA=;
        b=G1pYaR6SSPXwyD3/hpcGXiMG5Gn/H3IPxt0RyXnMKGZm0P7Xz5pL3Kn3hVlY9Q+/yR
         IBE+X8E7zCvxHG/5XaeDeQXTPrqw/6ZOTwoAyB255H9dE+RCF/hY6Ke/DmDWmWwUgvKq
         C5f3vIlMQd+opKWfhVsP9vWlpR/i4IpUe/9EogrjQbHElweZtkJr2uAl9BTipHv8UqeZ
         LrRIe/ZyTNuVtDS1prMj0s64PC1Sx77hM2KWpLVWRnWJBOMX7Tal1gr5NMpKHfdIwHlB
         KkdXVMfsq1RlKsPcvYv0qDf3zhINysKL2csvDrkdJ9SPxsVfo9zSlFuVfd7LK9VqBgyn
         oNbQ==
X-Forwarded-Encrypted: i=1; AL+hErGb0yxV4emU3qfGD21nThW/Q2vBhAFdcN1ncdVmB3c2zNzmeX078AXCyduFHUdhVSL4C+5p/z1+sA==@kvack.org
X-Gm-Message-State: AB4q+uEgFMsP4UsW4QNIzp03jRl925y/Ianz87CIOz6BIgNJmSyDIYcx
	wKaPUwPENHkWcENeUxrXlRKAM+Xmd5gZncMgSkoCitfvAWuIPI8e76r3
X-Gm-Gg: AZFdTZeval/zXCTi/UhG8G9xQvoXDjUWz2f+Of83fNavAoHSBx9J8nbfB8LDQIqTMWi
	yR+MYTkyigo5sjRBOwdm8BIP8emnA4u6Tth4smu60q885JE562Fevmm3Dtayrm7ra1+dA0fwrnV
	Q7+/yU7thTfY5/kYxHr1etqP0p8+1jknORHaPwJ19xaS2fn/tosFugE5+TmGLH6x/SHW2+hKYmW
	XAJMXaNeAS8HP8vLJ6okr75sTMMComS9DMjL1MZYzWdsheWib2o9m3NFQrZ1hH7fD0yDDWCWoZB
	/nPic5hsP56e/p1Evr0ozfP91s9RMbzTEzIbOC3Q+ZX7Wq20hIxzl89WF3Ysrb45KGGQWw/oND1
	oEeuVi5nSlFZhtaN452BYen5Br9zOlPIaSOUtdjgfTv8swa007ZVHXtwYRnL0WCeIq6bCHhdMUN
	bDxJWrBfTdnl4XKF3e1xEAJfmzQhGT9d4zSDx3iVUw4qjy7mdoYAaxfsdk3A8MlB404LJ6a9wEs
	pfhX0tkRulBRpCdOKDyyLo373WkXEEKbORwloL9gf126b8wL1Hpuv1WCzObrmSD8vvzl6KVNM/n
	G/S/6Wa2kbzd2ZPZVrjx+rft81j9M2DF/Qy6abOC1V1bkwCtMwaEhGHqTg==
X-Received: by 2002:a05:6808:5389:b0:576:b73b:f273 with SMTP id 5614622812f47-57f205a7fe0mr12693833b6e.21.1796730455724;
        Tue, 08 Dec 2026 03:47:35 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:3::])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f750ed2sm10012040b6e.15.2026.12.08.03.47.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:47:35 -0800 (PST)
Date: Tue, 8 Dec 2026 03:47:34 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Johannes Weiner <hannes@cmpxchg.org>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, 
	David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>, 
	Rakie Kim <rakie.kim@sk.com>, Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, linux-mm@kvack.org, 
	kernel-team@meta.com
Subject: Re: [PATCH v2] mm/vmscan: don't demote in memcg limit reclaim while
 the node has room
Message-ID: <20261208111848.3155944-3-joshua.hahnjy@gmail.com>
References: <20261207085435.4189472-1-joshua.hahnjy@gmail.com>
 <sashiko-outbox-256026@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-256026@kernel.org>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: zrybwfh4kkcttspcfipd3a1ju5siq7tk
X-Rspamd-Queue-Id: CE5F2C0009
X-HE-Tag: 1796730456-760503
X-HE-Meta: U2FsdGVkX1/RodOK0z4vj0RQEcld40v3mFyewp7VN0eBK3Bt+il+/ISIgK7vfEcklfJb/NqmyP9HlZpA94JihEDfmBtPWKQKX99DLhx+udT4wXhhjkaiEiOPde5uzJD7T0kkjEfjQqOTGAYg/w8pws/X7UNSDnclBJtdfhS1NuB+3eCFo4SFgotSGhP6FiXwyDB+xkYErf4MyHaDeM/8p1O5lFFTcyA9z58U6gh5UFTZS/GVzu0dNMEuSiBHl2jK8CyU6AnR+/VMt+4VqxLhXbWCF4mil1Sj/54B+dRh3KsT80bEpExagrr4R61xOZHH9n0X1iMfb2VIw6h8OaNSXesy9acp8cdMX3xD+s3EZUlyHY+MPjYDJlSuOOeLkrOjpyOwtrNcRupfapMuZb3fSru6XG6N+qxD7nkBQvi7yuY7jWfKVVo7s7gMOjh6CZv3GRnM6n2hvYXuscQ7qp/CrGBEwxr1RkOpPUs+BGXB2oUpIJxViLLfMHIjcPo+XtNKuHPSR1z7ckb2O3/nZ3HoXsxN2DF3oLoTSp8PW24j01oL4e9r2oDzm4v9MpWLR5VYvEk2F/wbHGpRf+N+Di6gW/Hrh26nVBfBWquJTekWQsiy3L5+UuPf3IWxRECTxo8FnYn/caW3hPxHgbBCJ3H4rnWG8nVyxrVdYY4cUyIwTPx+Aeu2qDENaXPFBPufOGjVuUNMt+B727uPei2VlhlqTD3rdYQsSZl+bN+1Xy2WZFSrvCF963jjxF7eiGkrUm+QMhkbM4KJsdkIhm9ZFhdl7Xd4J8JMrEh2of7JIMt83gjLfUOXisu2hoblSkgC/uihC4LLdgIEhOSU5wC1IbC4SLs/JvJTRWFGi9cF+C+twyJqS3pk1Vym38uEYqb92L93/WATL9zOrcY9Jl2GpnKFGB2p7Mk5HSEEVn9rVYeOXG/y+1lH0cPvn3LgmSU+UT9mQLsiUUkLDvVsdPGqEXD
 vfTIUhHN
 tbiioL9YNDs6HM8nRA+chca6WmcGMbWk19rLt1smn9N8G3pqEq6DFni6ApDGdRuzd9FFeJ6WQh/eOGLZuOE3bLg6POgE3AKUOCZSiOLGvJUjpnQnu8Mv8SJ0aUSkMOmeyFjWUE3drPMbVmQv7+WfQpcC0w5DFbh045ywQDos5n9Bo/6ObyXUoZBGflJMpH0kozCIPC7UdTXlB7BGVyLckZU5jnrgK2hvKm/wXCeLETveU7lRvXVRzBFfMribrlcqECwkiyow4qgl0q4TUT2ZmBqTpTaZ+5+25nil3kvXmGDsb4dJkNkhxX+XdHHuvCEJRVYZCa2XzTDvE+xe9REz6QkoUogJcRGZNnWv8ZGjCzewiYtulkrbXQaZh6wggYliLkr+0RPWvyjk5LYOn7fHDo1zzmr3JJOol1dz4455heQQy+6U1pXPwXBDcPnvq2nFwB+/ApYro/4uMWHCDJ5AV28SFqif6z50tWlh5II+hEA8kzPW6NE0+rv/aO/VbVMpHIA/s+Tf+b4ZvdAL0m7GrzJOWyCEw8WpvPxQQ/11xW6AOIg+GgpCZR/YONFo78+vf65wYnChcvmqz+MKTMz9t7UxbgGQ2SGCNO0+WMD/vWGLu0tzDoDlTt+1lHZtjW2PoGfnSc97txEJ+R8wPkvzilAmHbjjWUgJRHGjvqMWQTeyhnQicjHKnu8ZchjUFW+35tfMixwmDcPAKx7fu0M4icNCeiTdeSJQdzuRYxi218scKdOBGlM5kfah2Z393Yq9vusXOyqrP4JwMpGCr2W7grtjrFl0ToWLF1RqPVDQ03RlAo1s=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 08:54:48AM +0000, sashiko-bot@kernel.org wrote:
> > v2 --> v1:
> > ==========
> > - Use a new iterator to check the limit against WMARK_PROMO + step,
> >   rather than using pgdat_free_space_enough directly. Thank you
> >   Ying for the suggestion!
> > - Factored out the check into "prefer_swap_to_demotion()" to make it
> >   easier to read.
> 
> [Severity: Low]
> This isn't a bug, but the patch revision changelog ("v2 --> v1:") is in
> the commit message body rather than below the "---" separator, so git am
> will keep it (and the reference to the non-existent
> pgdat_free_space_enough) in the permanent commit history.

:p That's a mistake on my part. Forgot this wasn't a cover letter.

> > +				    struct mem_cgroup *memcg)
> > +{
> > +	struct zone *zone;
> > +	int z;
> > +
> > +	if (!sc || !cgroup_reclaim(sc) || sc->proactive || !memcg)
> > +		return false;
> > +	if (mem_cgroup_get_nr_swap_pages(memcg) <= 0)
> > +		return false;
> > +
> > +	for_each_managed_zone_pgdat(zone, pgdat, z, ZONE_MOVABLE) {
> > +		unsigned long promo = promo_wmark_pages(zone);
> > +		unsigned long mark = promo + (promo - high_wmark_pages(zone));
> > +
> > +		if (zone_watermark_ok(zone, 0, mark, ZONE_MOVABLE, 0))
> > +			return true;
> > +	}
> 
> [Severity: Low]
> Can the lockless watermark subtraction underflow here?
> 
> promo_wmark_pages() and high_wmark_pages() read zone->_watermark[] and
> zone->watermark_boost without zone->lock or READ_ONCE(), while
> __setup_per_zone_wmarks() updates WMARK_HIGH before WMARK_PROMO:
> 
> CPU0                                CPU1
> prefer_swap_to_demotion()           __setup_per_zone_wmarks()
>   promo = promo_wmark_pages(zone)
>                                       zone->_watermark[WMARK_HIGH] = ...
>                                       zone->_watermark[WMARK_PROMO] = ...
>   high = high_wmark_pages(zone)
>   mark = promo + (promo - high)       <-- unsigned underflow
>   zone_watermark_ok(..., mark, ...)   <-- negative min, returns true
> 
> If watermarks are raised (e.g. via vm.watermark_scale_factor) so the new
> WMARK_HIGH exceeds twice the old WMARK_PROMO, mark wraps past LONG_MAX.
> __zone_watermark_ok() assigns mark to a signed long min, so the check
> passes even with zero free pages and forces swap on an exhausted zone.
> 
> Separately, if balance_pgdat() decrements zone->watermark_boost between
> the two helper calls, the boost is double-counted in mark.  Reading
> _watermark[WMARK_PROMO], _watermark[WMARK_HIGH], and watermark_boost once
> with READ_ONCE() and clamping the step at zero avoids both races.

Ah yeah, I guess that can happen. Shouldn't be too hard to fix:
unsigned long promo = promo_wmark_pages(zone);
unsigned long high = high_wmark_pages(zone);
unsigned long mark = promo + (promo > high ? promo - high : 0);

> > @@ -250,6 +279,9 @@ static bool can_demote(int nid, struct scan_control *sc,
> >  	if (nodes_empty(allowed_mask))
> >  		return false;
> >  
> > +	if (prefer_swap_to_demotion(pgdat, sc, memcg))
> > +		return false;
> 
> [Severity: Medium]
> Can disabling demotion here reintroduce cross-tier LRU aging inversion
> when the memcg already holds colder pages on lower-tier nodes?
> 
> prefer_swap_to_demotion() checks only the top-tier node's free watermarks
> and the memcg's swap availability, without checking whether the memcg has
> reclaimable pages on lower-tier nodes in allowed_mask.

Yeah, this is on purpose. I mean, say there are reclaimable pages on
the lower tier. This still doesn't change the fact that pages that
should just get swapped out are spending extra time in the lower tier
before getting swapped out. Also, for the case that I'm describing in
this patch, the pages in the lower tier are only there because we are
trying to manage a cross-node LRU when the entirety of the in-use memory
fits in toptier.

> When proactive reclaim or earlier kswapd pressure has already demoted
> cold pages and top-tier DRAM later rises above WMARK_PROMO plus one step,
> try_to_free_mem_cgroup_pages() still scans the local top-tier node first
> and directly swaps out or evicts warmer top-tier folios.

Yes, I think scanning toptier first is indeed a gap for this scenario.
I do think that work to improve that (i.e. reverse that) is a good
orthogonal effort.

As for what matters here, I agree that swapping out from toptier before
lower tier is generally not good, but I think the tradeoff we're making
here is OK. When there's no memory pressure on the node and the workload
fits, there's no need to push memory out and we would prefer to swap out
from toptier. 

I think it's also important to think about why there would be pages in
the lower tier in this case. They are there either because of:
1. proactive reclaim pushing them out
2. previous pressure that left pages there, and they haven't been
   promoted yet

In either case, if the workload does fit in toptier, the hot ones
should get promoted over time. The cold ones still get reclaimed when
the lower tier is scanned, and limit reclaim stops adding new ones, so
the inversion is limited to a leftover set that shrinks over time.
Without this patch, demotion keeps going for as long as the memcg sits
at its limit, and churns against promotion with tiering mode on.

> Once top-tier reclaim reaches sc->nr_reclaimed >= sc->nr_to_reclaim,
> shrink_node_memcgs() (and try_to_shrink_lruvec() under MGLRU) exits the
> lower-tier walk early, leaving colder pages on the lower tier while
> warmer pages are swapped out or evicted.

For classic LRU, shrink_lruvec() counts reclaimed pages per lruvec, so
the lower tier still ends up getting its share. But yeah, for MGLRU
it does seem like the lower-tier scan is stopped after one batch. I'll
add a sentence to the changelog in v3 (this time placed correctly :p)
so this is more explicit.

Thanks Sashiko!

