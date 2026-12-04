Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 56F29606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 22:46:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XKxIrzEQ
Received: by kanga.kvack.org (Postfix)
	id 68F156B05B1; Fri,  4 Dec 2026 17:46:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 63FBB6B05B9; Fri,  4 Dec 2026 17:46:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 52E8C6B05BA; Fri,  4 Dec 2026 17:46:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 2F66E6B05B1
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 17:46:08 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id A87A940309
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:46:07 +0000 (UTC)
X-FDA: 85507785174.05.B3ED0DC
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id A7A624000F
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:46:05 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XKxIrzEQ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of kas@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=kas@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796424365;
	b=6yteHqy0HowqQCNavaLXkj0zcbErMWIXW7k5r1b5IxquX2r0a5EkYnWJdd9ejEOhUgYEic
	kOD93uexevRg3j59CQaUdQnc/6MhQdwDWC+NQnRLjm2sKXCjc1RJ4sLnrvgWMDetTFBAip
	9lNSk6wmIBZ+mb+jn4vO8+E41i/warI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796424365;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VzWTrrH5rqQlTz2ei7QGlbz6QW1AZbXnFH36NbTM3PY=;
	b=seRPArP9NPT95c+gu0H0lDrBU5iWkl6TMun6EYbC472mw9p+9NCEufnlVrYA7P0fJl+WI5
	YPeO5fQA2QrhtHdXpxeD+AO5Hi7qnq2yihnzu2jbcXbYZZFV6cSKFusSDq7O1/eco6XlBA
	+pbRV9kHBojfII/BtxHPmAQxdprq/qs=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XKxIrzEQ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of kas@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=kas@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B645F46325;
	Fri,  4 Dec 2026 22:46:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E03471F00936;
	Fri,  4 Dec 2026 22:46:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796424364;
	bh=VzWTrrH5rqQlTz2ei7QGlbz6QW1AZbXnFH36NbTM3PY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XKxIrzEQsHxkMl0Eh4wFPU+k1imE80f52JJxx08hWnqS8BAAVyVaDNG8M8jtIOALW
	 R3WK+5S/25OUELtRZWT7b0fCAq6j34fQPtGCRVqwVGjXlmH5hq14eoBfB+4CsH8lTo
	 QSy9De11gF2mastGtWfzV9QV8UWve8jMwh0ih8AubAQP7sphghgyQAwJTXqyjmKPrh
	 +9gn774R3qtYGPDDgY4pKvOVA6ewbxXoZhbf9G/9WBHhdolWz07Wgy9blCP7L0Qrdc
	 sHYu+FGGqg+IZZU32CkS/lPZq8uDA62Z4h8K49n5I3EomeM3PV2wUjPIejrMR1GrSF
	 tN/6/+UKYdHyA==
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfauth.ams.internal (Postfix) with ESMTP id 84643198003A;
	Fri,  4 Dec 2026 17:45:55 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-09.internal (MEProxy); Fri, 04 Dec 2026 17:46:00 -0500
X-ME-Sender: <xms:okITa9u2CBJA0_HNvl1aP7ARis-oMysqg2gnhxA1DBoLCm3M6ylb2Q>
    <xme:okITa5dTgXgXVPqtxCk0jnNZnQ13LJmuwKXnf-nfuBVwLWaFVFYdEM8w31MBskW9W
    a2MM9prqRlnjeQePU3XFYojOxcUjlopKDxGgfG5L2fvC5lNZg1cWTDs>
X-ME-Received: <xmr:okITa8ZDYl2nbKMsSyBhILtCnVVjAYrXg4_bjM1zQhSP5ROcnMuoJatpCvw>
X-ME-Proxy-Cause: dmFkZTFC5LXTcv36HxrCZC7SLu2dOeAJJXSH/JcSsE+wpUYvT4pz7QT05FXGZ0qNcwS0U8
    h1YI0D08+EqqWDkKPehiYzirh1bcI8Ntj77cEc0kSs3K5dZ57kyh15526tYF7uHEZt2HBL
    gwMkS3Y2kIxMni5hfQT4M6f3oxfWfR5GwToJoWcDRt+2t71FFw5gEJ/ivTxszkKfMtt+wy
    XMIFj2l7MP1/hPX1wfQy57GYyI6+EgzVqVFyxemk5tm1Gk9N0yoOKy1SPEaSlc1yvo6z8+
    k6HaXYaZGkrc6sFN5nl8hCeFY3U+UOOnT1x9QMdYKS9rLwG6eYJ39lvS/9YqHyBDDgaJH4
    +cl3+KimeDMX6t7+clZqvBXqt2Y9HSym1ua0Pz6ej+2NNTKnoXPZctSOpn162W7V4Ln+la
    Ws3B1STj3fZrH1JJY7n44YIWEU89up2sgDNqz7mcGc08c9SZbVVSWnCgMlau2CFWfyCa41
    z/2xJTmFLHGl4rI7AwBhiIisYX8/QaHF9UOLioEXV6pknEYBDULNHqX749SWbXqahWHj3F
    Cyn5JN4emDgNhQfTvzs5RSCYsFnL6uNX3ijKdNEmAmPc+36ky1NOCWC+Hc8iPOMDy5rfhS
    kdDlL35F4E5/0Sp2GHnYPE4MHbK0b7nU9Y3FCroLBOoS1m2149rauDEhXzUg
X-ME-Proxy: <xmx:okITay5KCn2J5JFWI-mC4VKiO-gbqoti6tTvP-lZz4BKRyoIa4mKTw>
    <xmx:o0ITa8A4kSWOeZBaDAHnVpavadIj3j-2MVNpeNPM-9jjgHOHqw1cLQ>
    <xmx:o0ITa1l2Y8pEQORma3PyWB5HduOlg43pHqY_sQ84j6Cm1XkZcdCW6g>
    <xmx:o0ITa3mi7h-J4nKddZ3-oN_CoL-B0r8So1HSut1FWW-xZ9nu9wqM1g>
    <xmx:o0ITa0fwfzRryaKE8XhHwdQ22qJ5QLs03ydOwZ4EWEBhrR5L6lmKpHJv>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 4 Dec 2026 17:45:52 -0500 (EST)
Date: Fri, 4 Dec 2026 14:45:51 -0800
From: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
To: Harry Yoo <harry@kernel.org>
Cc: Salvatore Dipietro <dipiets@amazon.it>, linux-kernel@vger.kernel.org, 
	hch@infradead.org, abuehaze@amazon.com, akpm@linux-foundation.org, 
	alisaidi@amazon.com, blakgeof@amazon.com, brauner@kernel.org, dgc@kernel.org, 
	dipietro.salvatore@gmail.com, djwong@kernel.org, hannes@cmpxchg.org, jackmanb@google.com, 
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, linux-xfs@vger.kernel.org, mhocko@suse.com, 
	ritesh.list@gmail.com, rvvandan@amazon.com, stable@vger.kernel.org, surenb@google.com, 
	vbabka@kernel.org, willy@infradead.org, ziy@nvidia.com, 
	David Hildenbrand <david@redhat.com>, Christoph Hellwig <hch@lst.de>, Dmitry Ilvokhin <d@ilvokhin.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, usama.arif@linux.dev
Subject: Re: [PATCH v6] mm/page_alloc: avoid direct reclaim and compaction
 for costly __GFP_NORETRY allocations
Message-ID: <axNCXqd77MnUVhlO@shutemov.name>
References: <20261001082152.2879289-1-dipiets@amazon.it>
 <aw12ZA6QugnWNSnX@thinkstation>
 <axHjfsDZpq0Oj3-W@shutemov.name>
 <axK6nSmiF7FYG4kM@thinkstation>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axK6nSmiF7FYG4kM@thinkstation>
X-Stat-Signature: n8jdcasw9jubj98xg4kosqzbuo9wu9ri
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: A7A624000F
X-Rspamd-Server: rspam07
X-HE-Tag: 1796424365-641848
X-HE-Meta: U2FsdGVkX1+/VvT737IFJjgMbazfHd45ddmANkEnmFeX2GGLaZdlkM1s9Xb+9SXRCfQxuaK3jk6n/Mb42PJg61cvZqvrlJ6+a6NZs9MF/Y+AiUnJgFO/G/pElxS4L2VY4MKo1jMaDvVqePDIkfldGIuaneBGfBKdJZVI+kN8GKlT+F424Vjhmtx7IZyk5ziRFRYJlURDQ/+Ky011RsXvNsSJTRN0fhaHIoZleHC+hk2jylqnj/zPHs/KFvoGrYJn52rDDvQ73aFyEpMDTtMW+rEVlIYTOW0aBiGHrgVyC2RCYKc8hJ9aAsKcR3mFpXoS4TyqPTp1JV5lPnGHzDREbuaiM+lqmS1dxJvXqZTVllq6/3WadJiAV7oeVLipDJz+6t0fWTJMfh1WzdLmj07Ie+mjBDXQYDVNbpdBv/ssUF1hZEWqRtytF2FmBzI4KcMk0YPukKvNhnuz/vkudv6TRaJ9YE7yNwVtttU6OTA3jpqQiBrWApRAz8Tn8jHLe0WIZYEkAwd3g8OLYnbKdUqU2rBf10E+KIcjtHeRWD0xky8ZkTO6ymNVWANLQswhcdY4fMpM6dAY+UarX6Jn9NIYnfZw7LleYAEVQ9GexNyRhFNPtVGjymTx/xZyOjvO1wZufnIvkwxsx8h+aRLG0BzBX9oc/xWQRnIOn3qsLpWNtCh0V3/rQJHMtAgY/p1XW5i/bRjxF1ivhYAMqnCFZyEHfNEC3pMUw0GTctV308bFX0gQ29NGXy07JEO4Ayhxmv9GjORQK7OcFVZNuUDgWp4Dw8TnhdUyCMpMhgi0OgZR++BmNw4izRQVKOxGl9s76X7iRk1lEfwKoIWTTpIDuZBuVuqnGlGS8bT2E6j5BbDXCB6D9CVdjJ/LpsgLgxb2BJ3Rd1EdC1pjiUV4GLj+E4BIDgygHrbOTCaXPg+5fkwurUMfh89zda9SVM21bpguKsAu4oc5DBCG9tK0hyyGbi8
 0w/0iryC
 OuCELuSoRJLt6bZDwRqtgF604+T0fg6Y1uw5dngcSsRHacHn0vkejiY5AvcayyLk/0U7iss+3GFByy5IJPk/CH143hM8jHg6tk6N/cacqk6SK1t9FE8d7UiEte56oK15KlSfM52u/OzeXc/Z+Ul2eHMBPHRwW5fV6jecDCo7OcKURdBiJu3wVIPXAeLErEc2Tw7VFlxsiQodiWLSSk8QKQ0EOzjgX7t6CxNJi0EnRigAWFxUrc322f/WQr3MxVzunwKmPccMiSGWsL79rrOM1TYTwtkq2KTjE43+lSyq9tMz8m8rQ6wCOCNSSZ/kB5DI6XPbOpsIKtmoDe+Us05XynQg02AAlMIyff+nEvt7PHUKZQmUWqgkTiKcNQb+p6fraeGuWn2rn6fkMBMgh4EyED2vuF1WAE7mK/tgf5XI7DyvHDEfknEhNMqvqBX9TkylWP+tG+BUjA7mrOh0XClgmtVyLm/eOebfl/lTmlWfvMK/Q6bpvJBQwu+QBFPNSVgmYfFP9Qhtgl7LhhrezJ88k2u4tm5MilXeYzwsJhsRr8g2Wof/SFI9+wMX7hieY84FlB94RMAcjZb5VMPUu3ZFKGJhH3FbGHDfsY0f7qVBpsH0gdnE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 01:12:34PM +0000, Harry Yoo wrote:
> On Thu, Dec 03, 2026 at 02:05:24PM -0800, Kiryl Shutsemau (Meta) wrote:
> > On Mon, Nov 30, 2026 at 01:27:02PM +0000, Harry Yoo wrote:
> > > > @@ -4802,6 +4802,18 @@ __alloc_pages_slowpath(gfp_t gfp_mask, unsigned int order,
> > > >  	bool can_retry_reserves = true;
> > > >  	unsigned long alloc_start_time = jiffies;
> > > >  
> > > > +	/*
> > > > +	 * Costly __GFP_NORETRY callers have a cheap fallback, so don't stall
> > > > +	 * them in reclaim or compaction. __GFP_THISNODE callers are exempt.
> > > > +	 */
> > > > +	if (costly_order && (gfp_mask & __GFP_NORETRY) &&
> > > > +	    !(gfp_mask & __GFP_THISNODE))
> > > > +		gfp_mask &= ~__GFP_DIRECT_RECLAIM;
> > > 
> > > Does this apply when the order is not costly but reclaim_compact_order
> > > is promoted to a costly order by defrag_mode?
> > 
> > No, the check uses the request order and the promotion happens later.
> > 
> > I think the question is whether, under defrag_mode, a __GFP_NORETRY
> > request whose reclaim and compaction get promoted to pageblock_order
> > should skip direct reclaim like a costly one does.
> 
> Yes, that's what I meant. Thanks.
> 
> > Such a request of order 1-3 currently compacts at pageblock_order,
> > reclaims at pageblock_order and compacts again, then fails without
> > dropping ALLOC_NOFRAGMENT.
> 
> which should be avoided given the purpose of this patch.

I am not sure. I can see it both ways.

The request is not costly, but under defrag_mode the only way to serve
it is costly work: reclaim and compaction at pageblock_order. That is
what this patch spares costly __GFP_NORETRY requests.

On the other hand, non-costly requests are expected to reclaim and
compact. If these skip it, block device writes get order-0 folios
whenever no free unmovable chunk is around, even when one pass could
have made a whole block for them.

-- 
  Kiryl Shutsemau / Kirill A. Shutemov

