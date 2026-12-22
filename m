Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 24658606A33D
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 20:36:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=s7zUcQ2j
Received: by kanga.kvack.org (Postfix)
	id 21F426B05B2; Tue, 22 Dec 2026 15:36:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1EF266B05B3; Tue, 22 Dec 2026 15:36:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 12C276B05B4; Tue, 22 Dec 2026 15:36:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id EAE0E6B05B2
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 15:36:55 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 6E1B61A045D
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 20:36:55 +0000 (UTC)
X-FDA: 85572777990.18.1F28E3F
Received: from mta1.migadu.com (out-147.mta1.migadu.com [95.215.58.147])
	by imf14.hostedemail.com (Postfix) with ESMTP id 4C229100013
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 20:36:53 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=s7zUcQ2j;
	spf=pass (imf14.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.147 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797971813;
	b=EQI5exKxriCMVUcFZ0A544IcSDSmj1hphD6g+8ttteED9HQjeRLWwDyF9ETRYL88KGRelx
	K7X5MJikEAfllzFvQQndBkYLJPtwghLblveDyR5ayefPInli62/GTBBq47vGp5fQREbfIn
	SnLLxYWIIQep52PAfsg5w8qM/RtjvC0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797971813;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=X0/HGGwvEY4OMJZvV0aXVtQ5pZYdFXSbRH/s0R5apNo=;
	b=5TVIavlyO04XBMu+ri6Sm1vgM3xkh9ijOYnZVwNdSWEtz2SWYQkEmd+83kh3BhtTMFNXxr
	WQsLb/zFP0DT3SRBU0FRQVd8BE2aW/K44A2N33kowcnF63VOjsdwk2WvK8K+ImEtIPWIQb
	6KRHUitzX/ey6ncq06mQ5UvAtxpj+7Y=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=s7zUcQ2j;
	spf=pass (imf14.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.147 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=iGeDVXVyCCcB0Fy1cXx63iNfZ/W4VueDk5MrMNX3/0w=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797971811; v=1; x=1798576611;
 b=s7zUcQ2jko26NwfDXDtpj82AaYEl1r2pAEWNizesQxHubvtMATdB5ysPQmKA2YtL2xkSsxoZ
 BlJd6pdfwK9rMY+3EAQ+xUZUeo8yrp+qJQELNFK70tvTdB76VUkYdM4f5zSlCPndpEbLUXQ02sj
 H0fcy2ofu6W+k60PfusfOcX0=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id baada39a516de9ef;
	Tue, 22 Dec 2026 20:36:51 +0000
X-Mizu-Trace-ID: baada39a516de9ef
X-Migadu-Flow: FLOW_OUT
Date: Tue, 22 Dec 2026 12:36:49 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Christian Brauner <brauner@kernel.org>
Cc: Tejun Heo <tj@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Christoph Hellwig <hch@lst.de>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Koutny <mkoutny@suse.com>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Muchun Song <muchun.song@linux.dev>, Jan Kara <jack@suse.cz>, 
	Matthew Wilcox <willy@infradead.org>, David Hildenbrand <david@kernel.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Zi Yan <ziy@nvidia.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Nico Pache <nico.pache@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
	Meta kernel team <kernel-team@meta.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-btrfs@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 3/7] mm, fs: handle memory.high overage in buffered
 reads and writes
Message-ID: <ayrfO7WGWGidWwcB@linux.dev>
References: <20261122024737.2741569-1-shakeel.butt@linux.dev>
 <20261122024737.2741569-4-shakeel.butt@linux.dev>
 <20261202-entgleisen-erlitt-seelenruhig-b2b94243cd9b@brauner>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202-entgleisen-erlitt-seelenruhig-b2b94243cd9b@brauner>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 4C229100013
X-Rspam-User:
X-Stat-Signature: ihcnjst1ez9eth3ssazejugnarnpmhjc
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797971813-953834
X-HE-Meta: U2FsdGVkX19vyy7Z7ylVwVV84CiX5wum0u67EFKqhYRc1hDNONAhutdcfgu1v83irGpLwcMvEkpLLqsbxSDmhF3g3BwReYOQWmz64Zg6fZTiMRgFaSUOTMn1EtGHcQqTnMfR+Q5U9bbeS2T2o4bbLNDQ6JYCdC4pmJv0LiX33qyqXNNsdIB+Nm0m5gcvQx2k2KxiiagYulr60gWbBANkpobbPo0b1/BsOJkdItmhBbzCUAmJ/wRFfmlU2J8bd2FTFVgLmJLWSYDf9CVczBXcp5jhJ2Ihj0wkyOxZ7S1jkAO4qLtNRdd1x7e5n1BOCWOEXgmwz2i0MwYR0HD1XBzGFqsk4VWxMPfbqhAl4PskfA6vq5pXBCtNgJ9Neo+Kjas5l9cQmM2I4/3e81uVYyXBipd/YACrnp8lqx23rQNiT7+uzqBx0Bt3gy2ffn4zHIqlO0dZt8FTYlrIV/RN/5N7M6/TGQP81dL/ScUZ/CQF9E5jBgUiKRV6z7TfquHujEYWeXqNFpTocWHZTOMKu+0EWtzcOn6BvdzEoX6fInH68yhT995QpKDcDiFPr6LbIDVWbpwOoMFbj66NYE/u+fh2DUb5vw2q6/bzIRaMac2Pesr/teRi0trq6MsM1yqGwNH9A4k1RgYVgPYeBliJbquOqrHjF9DKHcUKwVoNjO2hRAxkOSzi3fN0D7pzZJWbuU3lssJd4zxj1t8A87QxugAxm/cBh9xXV7KLDXA6T42BxoQG1xdvAs04XzFK8WW3zrLT32IPPkplOemXMTIZnO3vHux6GdsJoFcKgYZJlf8fOxPqDE2wA/FPMx7jqahZsF3DGeGX43YIfYiasKe+Bc+QNKrJvWpdKxqyPPPIgjGJt4YiDsEKuFVD6E6b56+npI/2LwSOVA4GTXCBkgvYQke+cLogM35ntjDJTaUG5vE2SjbP/xRoIK4xb2vsZLH4+ZibZesWYW6AErGOjBHmrIh
 38EvTmpa
 gyqRDg9Xr6nWMMxDOEL+GKbWN5Q9QeR5W5m+ypzTlXad3Vuu04hSjaz6BZQ8fAWPUSMm/H8aC9zwiupwy/mKpgMKZTv7jgo/T+t4iZ8pawL3vFZlFP2k2Zo2S+Mi7etc2xdTn+BQDJYpJlE/wnUKxaSGXP7KuR+7q30JvSaqHgeP6aVOQlkp6T859kSj8JItOBTIGO2QAXT93zzhJB1j7jEaZ5D8csQubvJkuGIZvAPnaCXpVZLxTW55gYq+J930Tlac3vfP91fluEKzmuThAhc/CYuh3Ps31UzS35WOYqkq1UGnM77Iy6nSPBGcUroCLje0eoEkh5WdPhainI0TCsmxj67t4wUtfr2OUDadiRviuNxwQWMPDBHDiAEDixjYNsRx1wH8KRTwpXZe9OAlMVBxB2zyf7R3OmvW+wguDqk8DiTXsq2V9xcwtY7thjjMSqHsqjjjOEeKO9nCB6vN+8eR7dm9A206l3z2h6PFC5pREFiAsLhbhfaaZEGsTG22/DI0Y
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 10:46:23AM +0100, Christian Brauner wrote:
> On Sat, Nov 21, 2026 at 06:47:33PM -0800, Shakeel Butt wrote:
> > Writers hold the inode's i_rwsem there, and dirty throttling already
> > sleeps under it.
> > +		/*
> > +		 * A large write can charge a lot before the task returns to
> > +		 * userspace. Handle memory.high overage here too.
> > +		 */
> > +		if (!(iter->flags & IOMAP_NOWAIT))
> > +			mem_cgroup_over_high_throttle(high_gfp);
> 
> Seems fine to me. Christoph should take a look though.

Thanks for taking a look. I will CC Christoph in next non-RFC version after the
rc1 is tagged.

