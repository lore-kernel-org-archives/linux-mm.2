Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 65776606A32D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 20:16:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LdZD3VzM
Received: by kanga.kvack.org (Postfix)
	id 7FC506B05BB; Sun, 13 Dec 2026 15:16:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7AD0D6B05BC; Sun, 13 Dec 2026 15:16:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 69D3A6B05BD; Sun, 13 Dec 2026 15:16:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 421036B05BB
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 15:16:57 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id B813EC0196
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 20:16:56 +0000 (UTC)
X-FDA: 85540068432.27.66C99FC
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id 1BC5B40005
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 20:16:54 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LdZD3VzM;
	spf=pass (imf27.hostedemail.com: domain of will@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=will@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797193015;
	b=Bnol51EuNg/E+S/6CZ1to+YhdstAaw1if9v1N9ma5ev/tQXg1PbkausiwjFrmJJ8L/GSWL
	06LS10TNS1Tm5KqpQxg0WgZ+DDZWNpfft/cBeXVr7e2HmeJuw1eE3tiD6S/cA/MVS8/FZK
	oPpTZ4LBhM4uEeJvCvVUDBmLzlEQ/Sc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797193015;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Gm2Us4Mh18rKdIbCrpyiu8dY3Z7oQx4Gj8dIcYEy9LA=;
	b=vK6KHJqr+cPRwsDSTQlPybFiXXS7Eb48htPrZLBwy8D7aHoPBKTFY0UIO5+NWWuPaB1QWP
	DdajWGqx004QEBqwi1yDji4a/TZ1L8NWSjZ3wVJRAxwLyMiAyUvzS7CN+A1mmnDCiigtus
	xpRAv6gqfOGu9A3WeMctR31nvk4Lq4A=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LdZD3VzM;
	spf=pass (imf27.hostedemail.com: domain of will@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=will@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5A46741E5C;
	Sun, 13 Dec 2026 20:16:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD96E1F01563;
	Sun, 13 Dec 2026 20:16:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797193014;
	bh=Gm2Us4Mh18rKdIbCrpyiu8dY3Z7oQx4Gj8dIcYEy9LA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LdZD3VzMlCByFFi0RbgmTnnbJtVsPUWMytjJ2JNqNvNuICM5hMA8vEBYp+4rnb+c9
	 XkeQvg98WGxHiyy6FAQ5R2UF8KTVxX4XD1yUQwFVmR3EN/uDnGeX5PbYQfPpQjQ4ni
	 i4bkS/lBsMp5K5UkohByDEz/zQNduPoBcO3wovnii1+SDlbEvbwShekVULzORjdb4z
	 emlV+GRFr8S6D3TYaSZdHk9cq+YHzCr75WSoEvRueaq5/Byqt/jzzAo4wpVRt4UQ+0
	 m/SYnKUGWMV6U/PxbLNma5wHKJBSNXOuSnuEQDiveAeDH7xWNW7lbx6HS4ZATNPBI1
	 WslDgVGbuMXcQ==
Date: Sun, 13 Dec 2026 20:16:48 +0000
From: Will Deacon <will@kernel.org>
To: Anshuman Khandual <anshuman.khandual@arm.com>
Cc: linux-arm-kernel@lists.infradead.org, catalin.marinas@arm.com,
	Ryan Roberts <ryan.roberts@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Linu Cherian <linu.cherian@arm.com>, linux-kernel@vger.kernel.org,
	linux-mm@kvack.org, kasan-dev@googlegroups.com
Subject: Re: [PATCH V5 1/4] arm64/mm: Use pmdp_get() for PMD accesses
Message-ID: <ax79MEQT5E0VDNCm@willie-the-truck>
References: <20261117012758.3814093-1-anshuman.khandual@arm.com>
 <20261117012758.3814093-2-anshuman.khandual@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261117012758.3814093-2-anshuman.khandual@arm.com>
X-Stat-Signature: axf5w39xuihyrwccgo4u81q1jrkfq3bi
X-Rspam-User:
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 1BC5B40005
X-Rspamd-Server: rspam01
X-HE-Tag: 1797193014-503987
X-HE-Meta: U2FsdGVkX19dTte2abFhcUqdbHo65VuwroRp8KblGvTXv1NPS2x5CZd97Glxxgb63ZEaWbVr/wIXfNd050lhdHOwX8EibeojzcKAFH+lwBFjGcCEpMSFUZkCNMKBGcj6+XAZL+VsfWwVHtw4nH8XGj7i/RQzCT9Ibfre7GH8Iyvx3tmXncwAMR7FXpQ43rbB5QqioTFTeyusTg/ZVYDmAj3X+zIHFN1XXICVAVW8n0aiP9IAqTTJoM/gvnlwtc+EQcuCl3PKzIfzvrwXb9d5XYUoUuadsLAJ+SgcBN3Y61VBF1dN2su7CwpvMiCGJB/q+Dvz5DWQxkViP06HZVAsw344y0xfPwSlsgCvXkIv5QqrV9PJKaW30qFFeI9Ps0S90+q/6VKAQcAsYZrZBU1uWPyaXRIRL2LNdGyzH55fwGNj83IfjAFTdBaLqKQe+Dvh0Rju41FuYCXarleiaed0KVueJccRpQIin2BCGFK1/29dh4m5rg+giE5EWJyX63aQHRQ6XqnvTEjIsYBwPZDkEW22l9h5OGr9LCD1HGZzdMPnlnRkoijbVfkzEtLgLauz53Xpp4KM4xbg03rwud5n/gKAuUU/1v+K9YKTGsWGEI80c7HIOtjfgIjOiE4QS+G4Zvs7h95W4olzD6JDH0z575kcuOpZAoIS1gl0AvaOMqnbY4NY5diXhs6PvRsMeq/pTBIdxpAx0HAPPRkGevRMb/x5jV+7gnB8rEDIVbLfyQpJmPadVqI3t07Ecqp17PqsvW4pjbOZsAv2gOWw7Xuw/Yaij5H6MRgppoCVs3MSVkbebWSupwgzUUWt3OpkQfdzUbWxegFnNo4InCYD+LzHB6tBbEJg3cRsdwhgruYM/dQDmv50eRsj//lwh1lH1fzz5CbFHr7J/zYfR9NkiJCRfCY+dj20vcgXvEXi62Lj4rErSClsRI8M2Jm6exCjlbeh/5yUh/VYMb9+c6XeCm9
 NQOdco3D
 5ppOSevcc37wv0/3dZCcEeNE5fOJh9AdarUsl6nOEjKBtup4kJsnsCjbyqMIjzUwJjqw0XM9rrs+GXHrlITYbrrsL6ZixOEC81hc+vwbCXcHmvg29nYOoooECKc5Kd7fm8Zu1iJbv9Ghw7aXFuRLM679DzRo5yFg+vWnKcXYv66cM6Y7zShwARE46tNjVQHqmpNJ2ua8FWoDfsESvqDr0u+Cgsm7reit5UwQ0NUh3ULRbQYiWa8wpkMjvoe7ndKf6ZGNRDiKnHdqK1gcmdmNDf5B3xwdz746bChBo7iHiwVgGNwb/heJiwptSjv116beyP8BaOnBWm287PUlUL/zQP8c1gCyU8m4VyHagewQp48mCjAFzwvCfoEllHxkWUv/JdYqHpTfWMkDS+PSbymbv1TVLVWL0uvSe32J2HvZskMjsUJR4qs0N2K0/RAXvP9oVvQN0YFE59dgcWuz42hKJMLj2JivW0p5sMlph1bb8A89+y3Q5ko4mp878dN7MvO27NNcULsvJD4rCM6uPSels5tCVzQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 17, 2026 at 06:57:55AM +0530, Anshuman Khandual wrote:
> Replace READ_ONCE() with pmdp_get() for PMD accesses in preparation for
> supporting both D64 and D128 translation table formats.
> 
> READ_ONCE() cannot currently be used for 128-bit page table entries on
> arm64 because it does not provide the required 128-bit single-copy
> atomicity, causing builds to fail for accesses wider than 64 bits.
> 
> Although LDP/STP provide the required atomicity when FEAT_LSE is
> available (as required by FEAT_D128), extending READ_ONCE() to support
> 128-bit accesses is undesirable. READ_ONCE() is a general-purpose API,
> so doing so could encourage other 128-bit users that would either fail
> to build in configurations without D128 support or, if D128 becomes a
> runtime option, silently permit tearing on systems without the required
> hardware support.

I'm not entirely sure I buy this argument. How is it different from a
32-bit architecture without single-copy-atomic 64-bit access doing a
READ_ONCE() on a 64-bit scalar? It sounds pretty similar to me, and we
allow that so why should this be any different?

In fact, why not have architectures opt-in to 128-bit atomics? You'll
need to do some homework to figure out what the set of atomics looks
like, but we already have cmpxchg128 so that's a start. If an
architecture supports cmpxchg128, that's a pretty good hint that you
probably want READ_ONCE() to work (i.e. not fail to build). You could
even help s390 out by removing READ_ONCE_ALIGNED_128().

Making this all specific to page-tables seems to miss opportunities to
use larger atomics for other purposes which, frankly, is a lot more
interesting than wasting more memory on page-tables right now.

Will

