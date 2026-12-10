Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 55E59606A687
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 15:56:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q7NqjTWT
Received: by kanga.kvack.org (Postfix)
	id 6C4396B08AB; Thu, 10 Dec 2026 10:56:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 69C4B6B08AD; Thu, 10 Dec 2026 10:56:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5B1756B08AE; Thu, 10 Dec 2026 10:56:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 377A86B08AB
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 10:56:26 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id D424EA0540
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 15:56:25 +0000 (UTC)
X-FDA: 85528525530.04.FA847E3
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	by imf01.hostedemail.com (Postfix) with ESMTP id E678040009
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 15:56:23 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=q7NqjTWT;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf01.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.161.42 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796918184;
	b=AHkwVMppmzVutZL+B1dSotsg+MVyhnlJERR1Dl1+b5oaj+5ir3O9A8SJXy7DwMpg2QxE1K
	ufQbNfVOhaNtW8HJe6bEqsJCkthWcn6MKw43YvEHKbMHgpe/BwkJqbvTKObyBlr/Bn0V0e
	Q9kloE8zb5kqOSFWRhh4bIsGAodjt3c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796918184;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ezAGzFE/+7iR2nJfwPa28UdC10j6ApwkSEBPgDPGWb8=;
	b=D8iFBVN8LlvFn39hiufjFz3KxMj+JrJ9WCNoA8iaGUQm1Re4Q0/h9FDJK05VhXEdd+NNaw
	04oieKfmtvt/kfR58AZ7aMWsLgQfgMnRjWlBbIp5UjwQjFM7m/n0HVW0D7QlWu6C4JKqxH
	WdHPpaG1iH2ddD9SOVwpNYewwe4a3b8=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=q7NqjTWT;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf01.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.161.42 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-71ab5e64742so522728eaf.3
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:56:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796918183; x=1797522983; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ezAGzFE/+7iR2nJfwPa28UdC10j6ApwkSEBPgDPGWb8=;
        b=q7NqjTWT+4bznWpgbD6/78rMSG20GSSruNpxo0mxUHWl9XNwMu3lQWVZICjq4z0sOK
         hhnjLf3/gTBplh6/Lm/OxduUcunsIhhuU0CrdFGm6vQYZy32AfOZBPRdkmQIn+VqvHEi
         P/1R/jFxTVKqlbdsNcoSx6W2ssSQENyjKTSnWUmqQl5S7Q7WE4rCqjULemLH0WDEKqob
         prtXl4oFDkW9veEw3QLvBrTmU7QmmXKmZJqKNV41QwG8lJqc65oUdbmKw6qC+m9gUm4O
         5AfKy7wqvVdR6MB8aRQe2Q22LT/wTctvLXnO587DPn7E689ezOmQMIL9b0HyANjhOtzd
         Z3CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796918183; x=1797522983;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ezAGzFE/+7iR2nJfwPa28UdC10j6ApwkSEBPgDPGWb8=;
        b=RDA48mh5C0mavDjlS3LApqXIWQUb2sWtqNteHdxAAs5+bSJCGVkFERnAtSSr91gz+5
         p0U5v+NmkMbRa8SKjpfvncknmrMfNnHteJ1tUwy818CzLe5/+HWKZPoTDJ8HbroPvk6d
         U2PTZqEdhMbAlU6RiLSpzqp2HGdZWbstyNHpPPlC/C4Y00jRuf3nXt4dM4tvrWiinY6W
         ecZUp5L4wkCHe3Rqaau1DILlCM3dGxUV+JB2xZrNl6W9VQa922IuwkvZrfBz8xpWnckb
         PKj2O/YtmvADsknQWYlX9y+9rhpi52AiUJLZL53OHTp6giIWopceAe6CTrV3lZx7oO49
         YgJg==
X-Forwarded-Encrypted: i=1; AL+hErGCm06VOIlE4Q5vQ601q2A4mBVgO65RqXuSxdhsYKYGMlWOKyPRxt8/VzZLjm9NY/y8MPvM/g8Yww==@kvack.org
X-Gm-Message-State: APuU4Z/wGNUlyLh7BiBvld/xVJ4WclfjsBtye6T1FVDf0JSt+yk5SkSn
	UkaQwXJv/czNrTb539lI6BgE8wNuaUUi3AscAy8Y7MF/A6ooQ3OI9nSK1rJRYDdW
X-Gm-Gg: AZFdTZcpMKSfvNf8g98RSL8cGYb/9yY/a4EahPuqqBOK1QGYihC4oQGCTJJt3H+yx8p
	t7hzpqIICzJlTfOKgk/6nfcuTrUL3Z4ftR3zz5J+pWzaifSe8gO5mwsajUq/mCWXntSxUfBOmNS
	CFz/cbsQyi5P2K6VIZrh0mN7cfPotbxtu8toiwa5H6zJlm8ThK2s3lMea2yU024kzzzDUq1CAWb
	5fxRU5TAcPtdMOac98GDtfPjD9Sani/c3Fi9eokBGyWpfV2yLC27Ystfgzc2ZQbGEE6V9t8qC0e
	wfJcLGBrQ3QiNh4ipflYixGOiR5iXZbN+V1x4O1D9BWGYTDGt1Tj2xI+iO5+n+pM+O4Hc1JVBNP
	z3FHOqxTKUGlhrVkjVGee+D9qFc7OOeALwWyt1M7isIOFNEHegZ4vrZDCkQVxfhERbV7GmtPHsl
	WFGyfbHGFEhEOssuys54vivTUKG8pxXd+nWOwGqQoUntrktBVcT+IOx9hbSHUAUVEys4kzv2M+Z
	5FEs8IhyKStRgxtV/61WuLoxpdZQN2OZ5nI6dmeUgONl3KOdzm8WHxBdJfWvIInY9rsi9wnAlDF
	64TC5kTeTTCzxK8CuGszpUKi2TvlvPmxXV7tMdqR9N6VOP8W0YN6//juTHs=
X-Received: by 2002:a05:6820:c44b:10b0:71b:82fc:ad8c with SMTP id 006d021491bc7-71c29bbe502mr3506517eaf.44.1796918182858;
        Thu, 10 Dec 2026 07:56:22 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:1::])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c2ac90275sm5391351eaf.8.2026.12.10.07.56.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:56:22 -0800 (PST)
Date: Thu, 10 Dec 2026 07:56:21 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, linux-mm@kvack.org, kernel-team@meta.com
Subject: Re: [PATCH] mm/page_alloc: keep IRQs disabled across pcp refills and
 flushes
Message-ID: <20261210154659.3155944-17-joshua.hahnjy@gmail.com>
References: <20261209121436.2496758-1-joshua.hahnjy@gmail.com>
 <sashiko-outbox-261005@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-261005@kernel.org>
X-Rspamd-Queue-Id: E678040009
X-Stat-Signature: mi3wcrahedomhzm3s6m1zo5bxyp6t19x
X-Rspam-User:
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796918183-140517
X-HE-Meta: U2FsdGVkX19m4fHam8tFgm7yeLH/b4GM/Rk//hzluVoQVPYaLbTUnXGN52ZNNLlhp/Ppz0usg9DWAget6nIaoXGhUW5zR8xAMOE+QmsbNIvk5mjU5IawBcBhKz76zYASms8IRSKjgTKfyGuRMRfwakySQjfF7UpFnda/cEP/V9PKE6XRw1YoDq6pm3RSQ91j7fHU5zHSbJGwYKD+JQiHmtkBak8aY9RFrSL9U/8Ne7Myqw4T1K+cFL+0qMhCW7aLRcUs0Pjz1eHn2xr3WcU0/Xm4hGU6vrrSHHlwvBfl8/3IXroUoXe104SA31U2mbkIFQQLEOX1LIjAc/HDP60aA0o40PpfbRmu51BWfaOvglHFMhxT7ZF9+/qgJQqHEILIg67AtiOrJAviD9Na0ud0ifIfI4Sv6TlmaQK6bzIlTUJ7KakACRi++D2HaTNDjXnQdRKdrFfQPO/1oCtZX4O/5UOrZMnw94c5zbYJDpA/bKaJmjV7g50zpMdT58G0Rh9GL/UXWlB7Qtpf8f/IwiRAfECb7b2Kw9lyG+7lVsfLhbkuQ1jj+fmSvN1pOBqC5JRtgrbDi6Hpq/7R2GcJ1b9xYUsO3Bg7MKXI3OzL9q+JshV371LZ6aXRsGqAHhz9b/mb6kgep6Zh0QA0LupqcGLHSAL2Dvr0kwGPWaprJ1++tjN+KgPZkaxccbDPzEmG5uFC02/HYr3lneyW1x8lhp3Ln9N3Yqvt0cOuYhbNcCduHd/ATdkVIk5eMbf6w+dV/bxifWI87+iWmgv9RAm9Svqrvoev0whwA5Ev5njkFgkEK650BX+DFa5DrySwaECzEJ23cEnovFEtg/4kIYnyMrNQpCwTGAX+cLW6tc+cW+ev9OIEZL3ADErJoGTHqxcCTyi/L6NGzkLRpOpPRGeyPtnONcyx+zno2B1EoTMnIvMHKdK2tD3ZEePvzgi9dqN5v4JCjoPZQqP6XhvsGnV+AFw
 yi7+Pv2g
 LZlOXBGvtn34jHd57z1+4317gltz4vSPZEa3YDXfczrACMO/Geb0U69hv9/rY9wyqbTCBcujdOYZVCqRpBdbSoozpPS8L/tmamZW+XxU+yQsrVSDrmJZJNTRXhnulAoCuX6ZxYYsXQ4TPOPO3ACXr43jB0y3yV+TenYHI9fqUQuKYxpY3/k4hbkMQ8l9IEYYmuLKQICL72P7XMChw2lZcBNSWLHbrgoxYB6R09NJ7H5+jv+fraFJgYBUY7P0J0fbDZQ23NS1/Ez5ejf4xyJP8fgmt7FVRjIeSJW/O90V/v6DWot8ps29ir1bgLssb5Z3IGCw9bgncEHjvk5HvIJtFN6fonFptomxGZ1kyJ5q4Ji1hFZnTzITvNU9OXCPVtmPNZXpHXcWf/q1CsCYNhmntzs3stCDQwFs8AMUGLCpLkWFl7a63dAaEeudyh6Sh3D0PRU6W29IMwg9Cm9xO7OBsMwiobssDgvN+KxOe6+KWS0xtGmOYJKYtvOthBghwCzT7rH3oDhHVq2lhS1Z+gnnY1MuUoihFK5HQk7FOIiM0I3mc+de5On3NYgypCZetBjM8WxtGOl9DemVhdkSsH2P/mRG/6+kcSL+Ted24UwDMdjAw4lSdL4ZfLX9M7fQvHsZZQH+/jEP5yki4h3mpRHhLj2SkBbRQJnlT0CPrSocY/9RoHr6htDdbkb4VIo2yOGmaG4wQHuGzLmci96QZO0FOOauRfoO/BaSI5PY37Fy/3Cqg9Xm6+kgB4urHA74HhNGE2vtJdoOSdjH4VUUgCdeKSa0yOcEJijVkKkA7Fkik8Dbou1go+bSZ1iCGLPM92C01mLaZ+WDzRC/Bs2d8B69P1U26zg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 12:14:55PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] mm: free_frozen_page_commit() breaks high == 0 invariants via
>   relock
> - [Low] mm: rmqueue_pcplist() relocks with IRQs off for ALLOC_HIGHATOMIC
> --
> 
> commit 26fae14f1e3f228032772bab36fb5c5d89d5e64c
> Author: Joshua Hahn <joshua.hahnjy@gmail.com>
> 
> mm/page_alloc: keep IRQs disabled across pcp refills and flushes
> 
> This commit drops and reacquires the per-CPU pageset lock with IRQs
> disabled before PCP refills and flushes, and disables IRQs across nopin
> PCP drains so that interrupts do not contend on a locked PCP and fall
> back to zone->lock.
> 
> > diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> > index aa1ed599c7c6b..b5a09f92be5ce 100644
> > --- a/mm/page_alloc.c
> > +++ b/mm/page_alloc.c
> 
> [ ... ]
> 
> > @@ -2903,6 +2943,8 @@ static bool free_frozen_page_commit(struct zone *zone,
> >  		return true;
> >  
> >  	to_free = nr_pcp_free(pcp, batch, high, free_high);
> > +	if (!pcp_spin_relock_irqsave(pcp, &flags))
> > +		goto out;
> >  	while (to_free > 0 && pcp->count > 0) {
> 
> [Severity: High]
> Can dropping pcp->lock in pcp_spin_relock_irqsave() break the high == 0
> invariant that a disabled or boot PCP is never unlocked while non-empty?

Hi Sashiko,

Yeah this is right. I think the fix is easy though, I can just flush the
pcp with the lock held like we already do in mm-new.

> [ ... ]
> 
> > @@ -3398,8 +3436,14 @@ static struct page *rmqueue_pcplist(struct zone *preferred_zone,
> >  	 */
> >  	pcp->free_count >>= 1;
> >  	list = &pcp->lists[order_to_pindex(migratetype, order)];
> > +	refill = list_empty(list);
> > +	if (refill && !pcp_spin_relock_irqsave(pcp, &flags))
> > +		return NULL;
> >  	page = __rmqueue_pcplist(zone, order, migratetype, alloc_flags, pcp, list);
> > -	pcp_spin_unlock(pcp);
> > +	if (refill)
> > +		pcp_spin_unlock_irqrestore(pcp, flags);
> > +	else
> > +		pcp_spin_unlock(pcp);
> 
> [Severity: Low]
> Does rmqueue_pcplist() need to relock with IRQs disabled when
> ALLOC_HIGHATOMIC is set?
> 
> When list is empty and ALLOC_HIGHATOMIC is set (e.g. high-order
> GFP_ATOMIC allocations), __rmqueue_pcplist() returns NULL immediately
> without refilling or taking zone->lock.  Gating refill on
> !(alloc_flags & ALLOC_HIGHATOMIC) avoids this extra relock/IRQ toggle.

In that case rmqueue_pcplist() returns NULL whether or not the relock
succeeds, and the caller falls back to rmqueue_buddy(), so the result is
the same :p

I think it's mostly harmless. The relock is indeed wasted work but only
for high-order atomic allocations under memory pressure, and checking
ALLOC_HIGHATOMIC in rmqueue_pcplist() duplicates __rmqueue_pcplist()'s
policy so I would actually rather to just keep this as is.

Thanks Sashiko!
Joshua

