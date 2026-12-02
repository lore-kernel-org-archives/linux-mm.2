Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5512A606A323
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 15:28:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mX70kzwg
Received: by kanga.kvack.org (Postfix)
	id E5A496B063E; Wed,  2 Dec 2026 10:28:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E0B3E6B0646; Wed,  2 Dec 2026 10:28:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D20A06B064C; Wed,  2 Dec 2026 10:28:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id A3BC06B063E
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:28:56 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 1BD051202C6
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:28:56 +0000 (UTC)
X-FDA: 85499425872.15.A71DF17
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	by imf19.hostedemail.com (Postfix) with ESMTP id 426A71A000D
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:28:54 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=mX70kzwg;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf19.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.210.51 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796225334;
	b=B1TASJkMMVTNu3lt3i83+sJgHYtEju33ht0eKZgkWIwSo+RGnm3VKqgPnTXY7kB09hgEH8
	7eIiBJELPC7UtI5Xhw3nGKQonlsiKx5DqQPKkKk2o0kDDCq5T9/8gwVew9Xu+jugF3B3tB
	xgPv0c29sPF+6U6xMJXyg+M9SaZXXv4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796225334;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XFJBYwP1fuWfiX99UGlTfLEbR4UArSwKKNbwo5MVp4w=;
	b=lGuKAXwHGWcHKBrDo4Jj7iSAE5f9jP1KRSN/alyTN2GpLZUY7COqaRzZonU/qCIPDc4YbQ
	zKW26FjzQ3+tyJEfMWqhWfQGbnqiDOxTWyxOUKITHM0XUQhTWtDxYUKF4NRH8JXtuiRn/i
	dYapSe0JfQ6MfWOG0CSUruANCx50n0A=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=mX70kzwg;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf19.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.210.51 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-862df509d48so9649611a34.0
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 07:28:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796225333; x=1796830133; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XFJBYwP1fuWfiX99UGlTfLEbR4UArSwKKNbwo5MVp4w=;
        b=mX70kzwgXsZMH6D5n0UysHe2YBJVoiPq3Tz1/eEaM8Kqw4AGdJiOYnFJIMr+7lapAj
         X9DPh82Wa17sAqrKIsN14UsAqeLPXJemV7BsUgDfbz8VvxKlRbwerqNiBmOyC28JIKSS
         vC84IvpagxLw4FuNwvyTYGpqZanvYK2DlDs/wDVBrD1UAbZrJl0KGbsFk7IC+G09RZrk
         PEA117ADXA4Ab6xzxWlhdMOGbwWfnLYUIJ+fWvf41yAATqVVY5Cg5AvLITl/hIBgCK4p
         yNLo6EN64owUBsiMIySUsdXSS2VXyBzdcd/5wAZbOHDrNC3VjW/2fJJLJIDq7XqbQ1bV
         rU3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796225333; x=1796830133;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XFJBYwP1fuWfiX99UGlTfLEbR4UArSwKKNbwo5MVp4w=;
        b=hp4jLULszFJs2LMHzWUdGOH/0P6XQ37Hmim6WxCBcFVzQcJ99olw+9wAXBrZvsm9EM
         fBXMFCEjCcqpDUT7CD36MKWYzEG/an2FmbnUp/Z+8yOShRdQ/yrrdlhxxJ+vTmTzxJbg
         8ALgQ8St94As7c/HFdC+syY131EGpUUmxWMHyTDEslygcIlLtuV61S/xb6mGbpAM8oPg
         U9wAYM6EEIjNcBVL0heDjQsm92pqb1L1rn9UL5o+NTejgBlS5J1+hM4R6CLWYUoZI0oo
         t6UmWo1uGyEGvL+/W78HesvjaXDyqjNrofOh95yqZiK7v8+5O2/HwI7c7Mnr19Uccb4m
         1a5w==
X-Forwarded-Encrypted: i=1; AL+hErFriNZRb8ei3qy4eDHvRLDMvcb0P8URKaxY3rnA7wEBBFEuEaSJevzGyFzMPWvR4awKmSn1ezgjow==@kvack.org
X-Gm-Message-State: APuU4Z+UhKt/RaslOvw6FOccYQQnG7aQuMqaNpFwFoiexmPNLYnlQPnU
	h4KbBE5tfiU+N7ol3+pejb25PNSMleZ0Ub/eQQ3OcuturS+8mBQdPMde
X-Gm-Gg: AZFdTZdjWfYLMV0vSuGCHDIo94rkb8oNui7x/WGi+M+a1rYhUqRsNVeU049eqaqgVFW
	KYQNYbUOQwAiOqo+85sB5IxLM8bYLKM2SoTi5qWeCotoNKw4bSLG24/vSC0dvaabHn8OlsXbdDf
	DC8wP5MtZ/gqXJAcyhT+iOUUOEOFw0gPhmlZfpzQYFKVlXxk13VYke1WFhfwNAgdtZZoQcYmsBU
	mC8fdeD5QH5kxGxELEZ1PT0PAHHaPQ0EMuSvSW+WxkFHnsUHqJnQqPmlzXkios/zjbN4pskeBB4
	yJ/ClbYJ8DN1ZtJL/opuLRNYk6L+yRVnKrfv8b7hz8pFiFP9UMu8nCpKJCd0wKUyG6+nNX0xsmQ
	WOqdk/z6cvj/LXvWWHDrixKrKZFranI3GOWghTxfwr0mQsmcu2I/ld9gZj8TYvR1xh0YPbZ43xa
	DyGjA3qZFNrNrp8Yq+NJxfqrQINvqVNRxwSmFOduHAFvOegWZqdCJqK8pdB/ftBq30Ki6r2M1B6
	KIzftPvrYjZxw5gHc3AfK3QGXPED76TY0QYRq6vFM/ygF892GeL5ExGsVvRdrXzuVR3Y78CQzUi
	9/cIjRnsNxU9EZEIWBLWXnt7cpGi/xNO59RKhoTZYvH2DV1WGpDxFV3zDzg=
X-Received: by 2002:a05:6830:4c0e:b0:862:b1cf:cdcd with SMTP id 46e09a7af769-8631594f21emr31185695a34.16.1796225333091;
        Wed, 02 Dec 2026 07:28:53 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:10::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168c1bc5sm28037906a34.6.2026.12.02.07.28.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:28:52 -0800 (PST)
Date: Wed, 2 Dec 2026 07:28:52 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: "Huang, Ying" <ying.huang@linux.alibaba.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>, 
	Dave Hansen <dave.hansen@linux.intel.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Michal Hocko <mhocko@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Qi Zheng <qi.zheng@linux.dev>, David Hildenbrand <david@kernel.org>, 
	Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>, Rakie Kim <rakie.kim@sk.com>, 
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [RFC PATCH 2/2] mm/vmscan: don't demote in memcg limit reclaim
 while the node has room
Message-ID: <20261202150538.294531-6-joshua.hahnjy@gmail.com>
Mail-Followup-To: "Huang, Ying" <ying.huang@linux.alibaba.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, 
	David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>, 
	Rakie Kim <rakie.kim@sk.com>, Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, kernel-team@meta.com
References: <20261130215258.2202513-1-joshua.hahnjy@gmail.com>
 <20261130215258.2202513-3-joshua.hahnjy@gmail.com>
 <87qzg1yv12.fsf@DESKTOP-5N7EMDA>
 <20261201155714.294531-1-joshua.hahnjy@gmail.com>
 <87fqwgzau0.fsf@DESKTOP-5N7EMDA>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87fqwgzau0.fsf@DESKTOP-5N7EMDA>
X-Rspam-User:
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: 426A71A000D
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: uf1eh39d4h4zbkzxwiqc6xq5c3nanqpr
X-HE-Tag: 1796225334-236781
X-HE-Meta: U2FsdGVkX1+Zbrv4u46ZiwHe5/SZm/RDj9cf/GYMVgMwaCts/LcVIXams4vDcF0QP7OxyPG7bJrWZvP6u/DsskbtgjnA5nrp6UPPCGz6HXooXge6lbpqG27AaMZqtZZvs6pbs0Oj059GJqIWMNPsuFkZ2EOuCezSe1uZnkwIqEeuez3dBOpe0iTDVdyTz4nmya0lFHtF9jLaLeKl+ofhLzzX6Y89c5ukU/IO+CsNxkXSM8P9hq2gnm9vWNEr+L4vzHgcX48er6gcEeHzvCPZuvTFNCbhVAT9YJ7O3yU9+qUReFbFRnpJ4KgUq2WHVRleyLBB+IIIyGqtdL/jFLXZTb+vgJazvqyJoCSbQZlCBkZ5sIOuirbJsbFNZQ5fltxdVrRv5p2MdFP778DqRk0jqLuNjdnEHmgrm1yIQtr3W2pjB3d/QoRsJ8fYbDyccDEdwM1/8kncdc9AW/vCyUZwJGW7hzoXTOPBiML8xYZhBJvPL4rLy431NQl4KGyxfsK+sLE27kNDpijNu061Q0SuroyZEiaxF70qgWNg9XGIqaW7nVNR2nQK73F9mtLrjNmpuolOXU6PgIqH5l5mHWDnS8zNWWEiqEptgTXP7obaIwQv2iuY7mGr+4om9K1MQ71/MjgcIrycrlaQz71AG9BMy4OgpZlDXTjZsW8DgAbUTNmKPu3n+2gKtE+REbNZG3MVg1PKycljYjlh76bDL9p7tGulyHpOvPLEUN93k1evIO9Mvxp/YeFuN/Xn62AB3oQfXy40ckZ7du83ssV3mYCNvZS+rO80avghNcJVsEOM9tiSJLeUIyrP8xGrbDXpNU6wElh/bB9gbeorKvl7GsXVsEri9etDlFRDHqWXc4MV9sJdbNRbpzk1LPhAaCuapa+BkqQEtl42t+tkSV/3Hpx8LJvZdjseIlwKF2S2lnn7NoickUUFnBqE6SFQw8LZr/ZR76kT++XoXntD5p4ziN4
 aeWlXwFx
 Kyv47YgZpUV7ysdhPMq73ILgaf5HaMw0R1dfE2vKVzltAx6W7C2yCdjfEywLSRDJBLd3dLb4N7mWSXrH0TMtUxrl1g9WjM0fFalXi0/rT1Z7xk7jT5CbzNcxN3ijbfGsF88LsqVyJ6J+hvchRPh8kaiFJZlag+YdpTAbgvtTPVInuaK4keVlvQsFcAhmxHvAjNzM6tx3TL+7w9QUp1A7Dlh44aoiO0+752xmNPsqXU/GKIh2PP7CS0Ga8GWQ3JPd2OoIK2OJQ8RWe8X9zlG4uIXkqOloVgCME1oGwIvOYxewNDCTLuKU/Extplmom4IH+XST44EQ0LNNiWLa9cERMgs5m5/It106APQTLrAtZ248lOh6IRyV86i8BLfK3AaBvLUW3R0jQm+pRdKCOr/Le3J7BKGC9a5LURMVezLP3weh+G3oALAwgmc6HWHTEnRNljEefV6KICUwkQCMfQYsgjojJTlM6ijZV0h81qMg8XOHVrThWOqnvGWhLvtPczPq9skIDfF5b/NIbYrKY/pEY7RpHK4TX0Y64J/0KuVCJ80pHu90mO0hpK8t/+NKhvlveFAmvDrF2PDViMjn8wM9r3BPW/4EnUn9gMCjuWrgL34X8lEGQndtqZcdNh7K28qst5mA6ESoQUNSIr3BRCagS4UyE7WCYHPK5xlP01TtPJ2r151BrAvQRl2tOfDdIeyJCnIxcWQzJ7ZbqORk2TM/xMwx0fZ1u4yyJl/fi+oGH5K3a2qu0MauPDOLYGWSahIJyJL6wXJieqxizlE0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 10:16:07AM +0800, Huang, Ying wrote:
> Joshua Hahn <joshua.hahnjy@gmail.com> writes:
> 
> > On Tue, Dec 01, 2026 at 09:45:13PM +0800, Huang, Ying wrote:
> >> Hi, Joshua,
> >> 
> >> Joshua Hahn <joshua.hahnjy@gmail.com> writes:
> >> 
> >> > When a memcg hits a memory limit, reclaim demotes folios from toptier
> >> > nodes and only swaps out the ones it fails to demote. Demoted folios
> >> > stay charged, so it does not bring the memcg closer to the limit.
> >> > It still counts towards reclaim progress though:
> >> > - try_to_free_mem_cgroup_pages(): If demotion can satisfy the nr_pages,
> >> >   pages are not swapped out.
> >> > - try_charge_memcg(): Demoted pages count towards progress, so retries
> >> >   are not used up.
> >> >
> >> > When toptier nodes have room, this is the undercommit case that commit
> >> > 3f1509c57b1b ("Revert "mm/vmscan: never demote for memcg reclaim"")
> >> > describes at the end. A memcg at its limit keeps demoting its own memory
> >> > to the lower tier with no bound, as long as demotion target nodes have
> >> > capacity to take the demotions. This leads to memcg-limit bound
> >> > workloads on otherwise empty machines to run mostly out of the lower
> >> > tier. If NUMA balancing tiering mode is on, the demotions constantly
> >> > churn against promotion that then brings those pages back to DRAM.
> >> >
> >> > This has been observed in Meta production workloads, where we see
> >> > pgdemote_direct taking up about 80% of pgsteal_direct, and CXL bandwidth
> >> > continuously being hammered while DRAM still has 60% of its memory free.
> >> >
> >> > In can_demote(), for non-proactive cgroup reclaim, don't demote from a
> >> > node that pgdat_free_space_enough() considers to have enough room, as
> >> > long as memcg can swap. This is the same check that promotion makes
> >> > to determine when the toptier is full.
> >
> > [... snip ...]
> >
> >> > +	if (sc && cgroup_reclaim(sc) && !sc->proactive && memcg &&
> >> > +	    mem_cgroup_get_nr_swap_pages(memcg) > 0 &&
> >> > +	    pgdat_free_space_enough(pgdat))
> >
> > Hi Ying, I hope you have been doing well, thanks a lot for taking a
> > look at the patch!
> >
> >> pgdat_free_space_enough() is much larger than WMARK_PROMO.  Is it better
> >> to use a watermark that is closer to it?
> >
> > Yeah, that's a good point. Thinking about it again, I guess space_enough
> > is only the ratelimiting threshold, so it wouldn't make much heuristic
> > sense here anyways. Maybe pgdat_balanced() is a better fit here? Then
> > this check here will be in agreement with kswapd.
> 
> I'm not sure whether it's good to use pgdat_balanced() directly.  Could
> we use a simplified version with just some extra free space to deal with
> stats drift?

I think you could have an iterator that just checks the usage against
the promo watermark, maybe like:

for (zone) {
	if (!managed_zone(zone))
		continue;
	if (zone_watemark_ok(zone, 0, promo_wmark_pages(zone),
	                     ZONE_MOVABLE, 0))
		return true;
}

As for if we need the extra free space I'm not really sure. It would be
there to prevent an accidental demotion skip, but given that the drift
can be at most 125 pages per cpu, I'm not sure if it's big enough to
cause too much concern? Also I think this would push the error in the
other direction where we demote when we have enough room.

I don't feel particularly strongly about this, just wanted to think out
loud. FWIW I think migrate_balanced_pgdat() does something similar.
If you think this will be a concern, I'd be happy to just change that
watermark check above to promo + step.

> > Hopefully the rest of the commit makes sense to you.
> 
> Yes.  I think that it's a real problem we need to deal with.

Thanks Ying! 
 
> > Thanks again,
> > I hope you have a great day!
> 
> You too!

: -)

