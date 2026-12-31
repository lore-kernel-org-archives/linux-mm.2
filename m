Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 86769606A31F
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 10:22:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=IkfQfXRK
Received: by kanga.kvack.org (Postfix)
	id 816726B05B0; Thu, 31 Dec 2026 05:22:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7C6DB6B05B1; Thu, 31 Dec 2026 05:22:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6B60E6B05B2; Thu, 31 Dec 2026 05:22:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id EE0766B05B0
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 05:22:26 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 64F0214021C
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 10:22:26 +0000 (UTC)
X-FDA: 85603888692.07.AA66E41
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	by imf10.hostedemail.com (Postfix) with ESMTP id 34BBDC0005
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 10:22:24 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=IkfQfXRK;
	spf=pass (imf10.hostedemail.com: domain of mhocko@suse.com designates 209.85.128.51 as permitted sender) smtp.mailfrom=mhocko@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798712544;
	b=vc3V4nDGM0XMYbW3uXl2A+0qL2B1dwtOrc+a5GTAN5hTbXm48nXlyxIuEl4TvgZvyaKC50
	LCZttZmJoYBva+eKeF+137qXORMed9IAzFd6KHhcPxCHFFT0YlsbPkgJn60wYVy91EUCER
	jY0ACjYErg2YAKTe6du0+QFqHR41Agg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798712544;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=A5MzdaQNtGiyP3oVanG90UCnJVJB3eAC8FOhWFc6ZoE=;
	b=l+QXLhvzTN+xNhhnyLq1RMxSAnPjNWsq8O9PqMTwCjs3ieKFDcHZBanor4PVxndfp/NLqp
	oQ/TE0Yep1vXKo0sVTks7/dcyn2tRfMgSI3BuwDtK2lTPKlZU63LCBzdJx7eNP8iHZ1ffY
	WQhij3SDbkTqHW5nH2p5RKzfrNDxlnw=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=IkfQfXRK;
	spf=pass (imf10.hostedemail.com: domain of mhocko@suse.com designates 209.85.128.51 as permitted sender) smtp.mailfrom=mhocko@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so71073825e9.3
        for <linux-mm@kvack.org>; Thu, 31 Dec 2026 02:22:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798712543; x=1799317343; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=A5MzdaQNtGiyP3oVanG90UCnJVJB3eAC8FOhWFc6ZoE=;
        b=IkfQfXRKCKZylgWDzoGNbUEY7slwI3EsDiuhtGaXXlMeoXorjeMjnvg6Tv5o2dU9Lj
         dTbQqd+tUQN8z+LKbGEl+Slhv5nxsMuZm+kP+x/mdDdgWi671jwD557DnpLpXuFxcgEx
         eDVB9DMPlJS/nA+zYXqR4JcEXD7ipVquuOLphWWF8+DCDIzFIZO/5S+Qvcy1lAF3ncXQ
         ZBZmY2s11JyAGEcADLd6/Nm20v1wsG96OkqLRxlmWL/cs2Cwib9caXamK7NJB9FdtkWJ
         puVmnM8N2JB/WM6BUoe18pkwls8xxGqb87uSyNjfSnBU+BjuN3p/pSHsa5o0f/4hDpX6
         t3Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798712543; x=1799317343;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A5MzdaQNtGiyP3oVanG90UCnJVJB3eAC8FOhWFc6ZoE=;
        b=rm3GZWaqvJqHPSdAPCsL9IFxPsEvKs0H4PHlN8afEJpKlZI+YhSCIeC2S0dymgafyZ
         hvPB70F7W7NlfCmxEWab9RsEXNKGg5EB7wMgLSaEU4IkRODmb4Bj+lOi2/7UD1tDyOuo
         VV550etP46K0M253pb7oJ39IFUPivQRMUwdevlG4zD3T7oU66p8VLSLDdx1PPhYT8M33
         A0PbnSGESEJr1drpZi+rjMBVI+a81pHl6IvRmhphWusyu9zDbfknyqRNC4NS+rx8nfNM
         38ETUvwspFfYY1lWewU2G8ShT0Z8eh0uu+v3GpoNjO/IT6B3vxsQgIuVofXEcDRNLwSi
         Mkyw==
X-Gm-Message-State: AB4q+uFYL9dD3J2oyVZr/uh5DF8eIatMbyAB3Ww+VJMB/ERYTo+4wAFJ
	C4khF6AR9W4CxDdyPBNp8vDvMBmNdDSc+7vWaQVca6JGqlIF6D+39PLqbdWCTPq6oRE=
X-Gm-Gg: AZFdTZcqnyVPTah4KQn0KAReeAc6P9smg0hLpkINh4RhopIa/lxvI6rjOOSeeQrLLjH
	6Z8SyTFxw3QljrZKf7ZuyKW5lzZcVWsX08KGWBxt6azr1X8lRFCmUEiDEaluPgHD8aB9enJ3ROu
	gmdli5yHXEo3Ds11rqh5JWEAA9+ObIb3dZ4Be3y0XV4HV23EnUvecJq9jouqsCtkSe39UexYOI4
	vWhYF/AmjyOSHxGGOctRoW5BGf24QFUrPDz006sQGcnut65eVtImDGOR/K6h2tGfAhSTYqPArQK
	aFzkGuJasxXlGW7eEec8DQgk20w+DKvpRZCTlK5rdnRNV6xMyqzLp4gGAs/bbiutfrm1vGIggGT
	4VYGOS2YWG7VddF3IDCiDqJVQNAWk/MitqPsso/64uM64WBil7hL78mSRDLmETEgi4NccS8ENTT
	HfO8RpKHGUqwj02MnM5r1sM7nQz7YZggpy4b6L8nru3QxaO+SrnNhc5iZ3ke9/Gq5w1YBtOkvte
	XHn0fbj96hp2A4qn6nMD1Hs8kOKnyurqletNEH4kGnFgERopQiQpzaMAmI5Wk7bMaWUSOInwd+i
	Xut60LE0kGbQFNa3+d0mPoFQGDjb4CZHKSghUyqn0c46kxLVt0aS/BUYLXZSoA7PS9xStwd0ZVJ
	HVj6BPrJM
X-Received: by 2002:a05:600c:4ecd:b0:4bb:5c92:ce22 with SMTP id 5b1f17b1804b1-4bdcf8b9332mr499782515e9.8.1798712542656;
        Thu, 31 Dec 2026 02:22:22 -0800 (PST)
Received: from localhost (109-81-35-19.rct.o2.cz. [109.81.35.19])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm1005147605e9.13.2026.12.31.02.22.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:22:22 -0800 (PST)
Date: Thu, 31 Dec 2026 11:22:21 +0100
From: Michal Hocko <mhocko@suse.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-mm@kvack.org, Robert Kolchmeyer <rkolchmeyer@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Roman Gushchin <guroan@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Muchun Song <muchun.song@linux.dev>
Subject: Re: [PATCH 3/3] memcg: do not skip draining completely on contention
Message-ID: <azYs3ZEvA5Rh_0tG@tiehlicka>
References: <20261228175443.1531068-1-rkolchmeyer@google.com>
 <20261230095927.237372-1-mhocko@kernel.org>
 <20261230095927.237372-3-mhocko@kernel.org>
 <sashiko-outbox-293835@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-293835@kernel.org>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 34BBDC0005
X-Rspam-User:
X-Stat-Signature: ka6w3w6t3azeo9ktdps5tt5ogy3516k3
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798712544-298737
X-HE-Meta: U2FsdGVkX18bhUF1PxJrzETMuSSyv06AaHvGB+TBCZkG5gXeSuHX/cQ1Xsre4c42Poj+kSpyAX1a3S6NwHr/GzX/orqmI7KiAZV45xFEriMnwcKO4rV8+yU1DdMRgovQ9yk3mIA25EILUgKoYw0Vk11lz1QTLOguuSazn0Daq0JUBXqBLajzuCAHgTjKyMvq5N86hDnZZZbtus6hAQmrwxynuJjkX6TFjlg+XcrBVorGXz2ZkPrNJRkxbXRkG0vSge1JpTohMQJfSE47zLS/y5GRV0WU8pu4EQSTf0A0hG64URei/xYI31LRovVhqT+RRAQ0U5cJmKMEH1AnUENmJIPFu+vLbph6ZXgn8EPCdRRtQzHLJMKrOqvUw9maMm9UIocnT7jfRCxYZmKDcU46IJjYxteAuqj48kqim2DpIkjC2F6k75ykHI5WBB024WTjnPqbBoXnFqPFbuGM9OyDRCwtQ1hwOiqfJZkNGQ/ULvpgGeMhc+I5MWFsL2xsYMUJflsGJg2IE3mKnhol8BbQoP/vRZZ6pvjfI0pZh4nDhAB2RgdzTmai1Y2jIZolAH8bPDxDzNG87WfwidSslrvAE68VYMWIeMCPQXDeDpOochAS6RDhxx5DPZTlnOkTE08IlrzKT85T//2EcndG4lAYSh/O1sicwgY2dzCOt3yyL4wIe3QosM+vMWOV64bQaNw/ApL1+LTnZo0WJXMXPVVUISUURw1xj+tRRELMrv8CNEmJb0Iut2y5gWw0X2ubbf7MgacdXTVxptfSh8+6/Rk6sdCRTHbe7P9uzpI21Ze/72HDeM2D0ijl2y2MpOigJt0/o1NJfz3dfsv81rsQ1TGpbT/pswhdOjC+HUAiCnjjZ54EEA3JicmJl97CFEqbDW4ZbhzQABSlXGGvs0UD3ZZd6FcQP675T9tGicbG27NfwwVUIcRnOv1S+cYXL7ISyf8n5J9cP5AF9w+yoQqPT5s
 y5KI9ju7
 Sv+JNd8os8Lg2W1cv4540Ox0Gk7RgpZXFasKDU2IpFO4Mj4ZhSVZGfKql1lWinCWYr2f42L9o1CXk/TQfwefKAONdurszH3p3AJPxNxtnRQpObTG5+NyMQjV9mC3PRgFty/Jcvs66gSFycItHr5xnAUmIhhs/Nfu5mKsPNXae6dJo24XkPWRWanCB+XJ5JcKolt/ZkNHi0as0/zvLTMJNG6dl5dIhSSloTrc8IO8yVm8uh6M9+sRD7MlgaifkB24DTYKybOW8bupvFlsyMzVOhrnGUK6WxGd3V3qIAPcTwliF0ShugWUJ+Ev8XmSd5KBOM8i8ORvGx0AtlRVC03Q1OuU8PGdy6ZJExZFeNJjtevtvn3d0K7GNJRCo22aUJvQ6zkzDcFsOG61Adyct9Y7mjsf36oPWkbQ0qoqOcy2paKKkJos3BoR5ZruRPZjqIfNXQkbLpCW4YNhmcsYX2j0U6Bhvb31Rwd7mjmsZyIfK+jTUMLwxEaXbEUh09EPTr1dyQM1iHiISvf/RtWjj9M3m47jr5bVHbB3EXKxDC2UXisE1ITG52sbRqrahxlcZEIKACt3qc8IG5durEWdyKEVnnwgWijGuh5LpY+1n
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu 31-12-26 10:00:05, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Is 6d3d6aa22af3 ("mm: memcontrol: remove synchronous stock draining code")
> the commit that introduced this bug?
> 
> That commit only folded the existing drain_all_stock_async() into
> drain_all_stock().  The mutex_trylock(&percpu_charge_mutex) bailout came
> from 26fe61684449 ("memcg: fix percpu cached charge draining frequency"),
> and the one-shot drained guard in try_charge() was introduced by
> b70a2a21dc9d ("mm: memcontrol: fix transparent huge page allocations under
> pressure").
> 
> Should the opening sentence and Fixes tag point to:
> 
>   Fixes: b70a2a21dc9d ("mm: memcontrol: fix transparent huge page allocations under pressure")

Yes, this is a better fit for the fixes tag indeed. I have fixed that up
localy.

> [Severity: Medium]
> Can mem_cgroup_resize_max() fail immediately with -EBUSY when
> drain_all_stock() contends on percpu_charge_mutex?
> 
> Unlike the v2 callers, mem_cgroup_resize_max() has no retry counter:
> skipping continue falls straight into try_to_free_mem_cgroup_pages(), which
> returns -EBUSY immediately if it reclaims 0 pages.  When the excess usage
> is held only in per-CPU stocks with no reclaimable LRU pages, the shrink
> fails on the first iteration without ever retrying drain_all_stock().
> 
> Even when reclaimable pages exist or the contending drainer already covers
> this hierarchy, skipping continue regresses by entering reclaim before
> re-checking page_counter_set_max().

I do not see this patch would be changing the actual behavior much if at
all in that respect. If we had a contention then we simply follow the
same path.

> [Severity: Medium]
> Does returning false unconditionally on percpu_charge_mutex contention
> defeat same-hierarchy drain coalescing?

It doesn't change the existing behavior at all. It just allows user to
retry which was not possible before.
 

[...]

> [Severity: Medium]
> Can __GFP_NORETRY charges fail prematurely with -ENOMEM when
> drain_all_stock() returns false?

Again, not a new thing and the patch doens't make the behavior worse or
different.
 
> [Severity: Medium]
> Do memory_high_write(), memory_max_write(), and try_charge_memcg() still
> trigger premature reclaim or OOM on percpu_charge_mutex contention?

Same reply here.
-- 
Michal Hocko
SUSE Labs

