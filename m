Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5A465606A685
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 19:40:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SWkLYTnu
Received: by kanga.kvack.org (Postfix)
	id 77F8C6B05F4; Fri, 11 Dec 2026 14:40:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 756F76B05F5; Fri, 11 Dec 2026 14:40:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 696D06B05F6; Fri, 11 Dec 2026 14:40:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 461AD6B05F4
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:40:29 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id CE194A8940
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:40:28 +0000 (UTC)
X-FDA: 85532718936.21.3061AB8
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf11.hostedemail.com (Postfix) with ESMTP id 3EDD040009
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:40:27 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SWkLYTnu;
	spf=pass (imf11.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797018027;
	b=Vkl8rd+eRQ3cuQKuBLO4R4yzFZQSRZyynd4JsBG+1wkrPRZSzXLbNadgA5Y3hdfo9ywPCI
	dO+ww5ngeINz7v7A/kUlcdyXjKCpvIcKFQu7dTGc1vW9ZQAgNRs3IjXupB/cBWQiImA4YQ
	ptVPQV4WRybsT1PGT1NPWraLluMFLvs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797018027;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=slohvWu06bT4bLUzblkG1XuVhBDHXVHmtgSuYNOyp84=;
	b=o5VlUUu45HD9tr+Qkg41ghSSEOi2pf9+q5qKNT0ZRoxWBYdsftuwWuhdqNABlfu/oTBMeS
	zFiI3mSf0a1he0oLrtTdRjfgXMBFURZj8GTKrvY+7r/E2SpkunB7dFKa9de10pH8dSu92n
	/SvVj+W2g1WBxGz3osvC/0ba/Pr1HjU=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SWkLYTnu;
	spf=pass (imf11.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 907AA62C90;
	Fri, 11 Dec 2026 19:40:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD3FA1F01562;
	Fri, 11 Dec 2026 19:40:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797018026;
	bh=slohvWu06bT4bLUzblkG1XuVhBDHXVHmtgSuYNOyp84=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SWkLYTnurkCS+eB/DB30Eg+0SEj978rW/uVL7S2a01g8hXi2XViy5KwM7LY7T1+XW
	 IqOnLEGms8MEEPhAehK2RExXbOYQ/P8J37gvvaWDamTLvtyok/rqRNU3n/4oD/ZUNU
	 6FErZC84ByTlOIo5++iOCXfbHtoBIKKZFxBXVc8zygbsL31CLERrZaQZKUrHe+UJMD
	 uiQ5cLJiFvhdyYvVb4xM3OWFX8xPjCybw7MI0Z8oGDcFT6yUrA2EFLc1ws7v+5uWxs
	 uhSK6mNvRL4EuC1Rc955Wkb1WTt4evXadAYbjWyVwy6tExz8mf+eK1zik+1n/iuBlX
	 by7O1nODQoYnQ==
Date: Fri, 11 Dec 2026 19:40:24 +0000
From: Harry Yoo <harry@kernel.org>
To: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
Cc: Salvatore Dipietro <dipiets@amazon.it>, linux-kernel@vger.kernel.org, 
	hch@infradead.org, abuehaze@amazon.com, Andrew Morton <akpm@linux-foundation.org>, 
	alisaidi@amazon.com, blakgeof@amazon.com, brauner@kernel.org, dgc@kernel.org, 
	dipietro.salvatore@gmail.com, djwong@kernel.org, hannes@cmpxchg.org, 
	Brendan Jackman <brendan.jackman@linux.dev>, linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, 
	linux-xfs@vger.kernel.org, mhocko@suse.com, ritesh.list@gmail.com, rvvandan@amazon.com, 
	stable@vger.kernel.org, surenb@google.com, vbabka@kernel.org, willy@infradead.org, 
	ziy@nvidia.com, David Hildenbrand <david@kernel.org>, 
	Christoph Hellwig <hch@lst.de>, Dmitry Ilvokhin <d@ilvokhin.com>, usama.arif@linux.dev
Subject: Re: [PATCH v6] mm/page_alloc: avoid direct reclaim and compaction
 for costly __GFP_NORETRY allocations
Message-ID: <axxBod5DSY2KjXoV@thinkstation>
References: <20261001082152.2879289-1-dipiets@amazon.it>
 <aw12ZA6QugnWNSnX@thinkstation>
 <axHjfsDZpq0Oj3-W@shutemov.name>
 <axK6nSmiF7FYG4kM@thinkstation>
 <axNCXqd77MnUVhlO@shutemov.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axNCXqd77MnUVhlO@shutemov.name>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 3EDD040009
X-Rspam-User:
X-Stat-Signature: a8f7tqzqo1nmmjopu51ycu3oc3df9jo4
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797018027-375384
X-HE-Meta: U2FsdGVkX1/rd8vvkZrd3eCJlwlybcB12CSa3wpiNt5guVh/e4Xy0b20rMc4mPboquoOgxovX6jeMK3lNWgjGJDDNFWUV7LovXJGkk2LG+ag+hgrKD4hOXhjytg2CW9fepnLKlO6cQHFvm6oKjw6NmdXxWHSQLsI/QAFr8tiRFlg/5fWDfPLe+F9mDD6aNe3Y0XUy7LcmEWsg+rIO0gznlqgKPU2mBrZyR2KhuVEmbH/hroCQ0nQwVmysLbF8GYVwpmTFeqwsAxa74AtlGNRt/Wzyv3PjOdbwlDmt3plLFSh7251m4d438KdyoGZfPRqEzovqkb1Sp1aAc58liHsYLEGQ0sf1N9WY0d7hQY1yF/6afNbeAGkIln6goV1K2HO5JD+F9VuTPOwn3AAPPwcmEVQEY0gGMZrjW+sWQHQSK29AjtNVUi5mBxJpibSHgu6hJMT2CnUElUIb1kgocUHLrQ0T9gdV1LQC5eQ7zB9Ith468dtXupTIgx5Cg3B5VF6BEx4RI2CemEvh41bPoli8TVtu4D8AK7HhyHkgJ803CEc3dM5wm2M+k1xlidnu/AUqq/cNFh8Z8mExXbPlZ4WfxzIMBOOMpSIQmy3HxsmXnf8HVuSa6xtUkVKgBYP/7gdyvR2RWouQA+Z9K4Cx4cocLKDhVXMrIAaVpVxn0f4rFDz9zl+IahNQJQBVaj4wM/cJ5C4nvUjyYmXLuwr+VLXfwjot0l1RkNnQkEMsRxDL59ZP0yZi83pDf/+hhUq97jqMlnmbU93T5aFoOKYWBy/TuIi62MT4+Ytt5N9qI5GMDWj7SHcX9HLXrRbPj65y0h0/aAoHDnECa02SBE/euXmxLXNd0GypX7fDLFKqoxJaSd5YKAEAsVJ2XPB4VwkW31siw5JzuC3f+sPR+KuHg1Tk6vLYjzDik0uZQgs1vjgCq45rDHWegfYJJoUVIZsAaSHNQofYJUp6wB0lgtObAY
 yq+B88yA
 IXf8foqDC1OcLyedMvrkJ6TWxI8PVJ3OVsSlnyC4kJoFmCtW0Rcc7eyFTj7ZpQNxzsrjUqu8+PSsjH0pnCPrsZ+OTQ0CHZgoPSB7idE3QoJ53vafyhhlT+amoR0HYACCa+6Br6R5NLUJzxOqnsuJJmlrtXLkO8SM/ieeEVIw5qUM4/qFfCDWxGyoH0poHuH/rHf+D1vWK4HKL951ykHftX5B20Hjz8PiUmcwwrpEtkRzVgmMh1OtjqjIhEgrpyuUG2vTIxD0wFgPu6UCL3Ta5i1QAm1Id+ABDG6zuKq7K7l+ftu7bhqFBnG1GBFu1cTWoJnfZRw/4k02iAr0eiWixkz/11+Bqnaovt7Lx45LVu37RfNBTVEj66v9SWa9V9EPErjMwODB4xpp+UH5e7ODLsPWX2/e1ycL3hzftvtqdI7OP9FELaOx9Jw+QNyyTwokOQso0fbUwVohKNUP+c7udNxAg4ferHWEYBLRPaZ9UmsNc4Cq4+aAyZOQDHlp+LLHFFWS672vXeU26FcYrb2rKoSFC/G0qMNn+Ve+JxW/Z0n3fXLIhIRF73ezg2aKO0misQ0Nthmv442Hm+sWOliUhzpzqKi5YYz8CHqPn
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 02:45:51PM -0800, Kiryl Shutsemau (Meta) wrote:
> On Fri, Dec 04, 2026 at 01:12:34PM +0000, Harry Yoo wrote:
> > On Thu, Dec 03, 2026 at 02:05:24PM -0800, Kiryl Shutsemau (Meta) wrote:
> > > On Mon, Nov 30, 2026 at 01:27:02PM +0000, Harry Yoo wrote:
> > > > > @@ -4802,6 +4802,18 @@ __alloc_pages_slowpath(gfp_t gfp_mask, unsigned int order,
> > > > >  	bool can_retry_reserves = true;
> > > > >  	unsigned long alloc_start_time = jiffies;
> > > > >  
> > > > > +	/*
> > > > > +	 * Costly __GFP_NORETRY callers have a cheap fallback, so don't stall
> > > > > +	 * them in reclaim or compaction. __GFP_THISNODE callers are exempt.
> > > > > +	 */
> > > > > +	if (costly_order && (gfp_mask & __GFP_NORETRY) &&
> > > > > +	    !(gfp_mask & __GFP_THISNODE))
> > > > > +		gfp_mask &= ~__GFP_DIRECT_RECLAIM;
> > > > 
> > > > Does this apply when the order is not costly but reclaim_compact_order
> > > > is promoted to a costly order by defrag_mode?
> > > 
> > > No, the check uses the request order and the promotion happens later.
> > > 
> > > I think the question is whether, under defrag_mode, a __GFP_NORETRY
> > > request whose reclaim and compaction get promoted to pageblock_order
> > > should skip direct reclaim like a costly one does.
> > 
> > Yes, that's what I meant. Thanks.
> > 
> > > Such a request of order 1-3 currently compacts at pageblock_order,
> > > reclaims at pageblock_order and compacts again, then fails without
> > > dropping ALLOC_NOFRAGMENT.
> > 
> > which should be avoided given the purpose of this patch.

Hi Kiryl, sorry for the late response.

> I am not sure. I can see it both ways.
> 
> The request is not costly, but under defrag_mode the only way to serve
> it is costly work: reclaim and compaction at pageblock_order. That is
> what this patch spares costly __GFP_NORETRY requests.

Yup.

> On the other hand, non-costly requests are expected to reclaim and
> compact. If these skip it, block device writes get order-0 folios
> whenever no free unmovable chunk is around, even when one pass could
> have made a whole block for them.

Well, the downside is with defrag_mode non-costly unmovable allocation
will be stuck in compaction trying to create a free pageblock even when
there is a cheap fallback :(

-- 
Cheers,
Harry / Hyeonggon

