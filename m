Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1E789606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 13:12:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YlwyfZxT
Received: by kanga.kvack.org (Postfix)
	id 0A9FA6B05B1; Tue,  1 Dec 2026 08:12:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 05AB56B05B2; Tue,  1 Dec 2026 08:12:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E8BA66B05B3; Tue,  1 Dec 2026 08:12:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id C5A5B6B05B1
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 08:12:40 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 4AE1EC0EC9
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 13:12:40 +0000 (UTC)
X-FDA: 85495453680.07.B0BF482
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf13.hostedemail.com (Postfix) with ESMTP id AD2C82000E
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 13:12:38 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YlwyfZxT;
	spf=pass (imf13.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796130758;
	b=IVQX8WlL38lIQtGV30Qo/I/0Wvx4/dEgW08fQiraOZlatLSkurWp78PuqqdFT2dHuaQQ/U
	EtoxUzwWSrxnJch6nYpVvb1AzgrR7q1CFrpumZI2iOXIla0xamM/R98XoU1Lln5qx7+JpY
	ZWFPZEHeQxyTvrD0HoJc5oeWlZ8aa8w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796130758;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bu5yXhQT5bS99uUQfoOUwfczWqxzyz8NG77Ybb/xiE0=;
	b=ZnZUUuDH3flg6UDH7awOKV+LWjmkrYVBq2+m1+AV43UtWAIMoPohXizzoFjMFWGrth9Gm9
	STbO4T7R0e7EDf8f32OMnTLu64lEIz53Vg876QfXGqLRY/24NiQVLyjSE9gIGoQvVghl6p
	DbPhjTIK/X5+PZwAADqM+kQ807RklHc=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YlwyfZxT;
	spf=pass (imf13.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 20AF462514;
	Tue,  1 Dec 2026 13:12:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D14AF1F00897;
	Tue,  1 Dec 2026 13:12:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796130757;
	bh=bu5yXhQT5bS99uUQfoOUwfczWqxzyz8NG77Ybb/xiE0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YlwyfZxTR4VvUFuUqu0Vu3fPrqEXA2SLN+jo0jP8bqXYyndGNe3Xdp00FAuJKIbSP
	 fbN8ZVBxj4lE+ZxkiwIcVZY3Ez40ma0AGtwWCHXgvBPWP0B3DFwoNdpUJir8YEi5bd
	 PJgD30BAEwaWCa/5H6+QRRwdsw2JCT/yZfKOQiyuDe6xKWwpRs6X7vtdt//jSdYwRe
	 0iyV99ZsbXwaAue4jldvCRf1GQTTT0KnpkQXrV+X5xGYFmPMC/nx1IFcI+k88KrTA9
	 GXiINnrBoN9TtPpFYhqLZ0JTEMHm0YDIGJw615k6OsxnFO9yc1M32YOurxk+EWkzFE
	 7h5AhxRsxYE8Q==
Date: Tue, 1 Dec 2026 13:12:29 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Cc: David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Zach O'Keefe <zokeefe@google.com>, 
	Hugh Dickins <hughd@google.com>, Kiryl Shutsemau <kas@kernel.org>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Dev Jain <dev.jain@arm.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Barry Song <baohua@kernel.org>, 
	Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	linux-mm@kvack.org, Matthew Wilcox <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
	Johannes Weiner <hannes@cmpxchg.org>, Rik van Riel <riel@surriel.com>, 
	Song Liu <songliubraving@fb.com>, linux-fsdevel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 1/3] mm/memory: allocate the deposit page table with
 NOFS in do_set_pmd()
Message-ID: <aw7HtMf_ALxIcTrv@gremlin>
References: <20261127091344.113688-1-azpijr@gmail.com>
 <20261127091344.113688-2-azpijr@gmail.com>
 <aw2-nfMdne49Mf0l@gremlin>
 <667eee5b-03af-4c29-8860-c4b911b4c48d@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <667eee5b-03af-4c29-8860-c4b911b4c48d@gmail.com>
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: AD2C82000E
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: amnne13jnsqhxu15geo63c3cqictz4mj
X-HE-Tag: 1796130758-738099
X-HE-Meta: U2FsdGVkX18OKlS5NWKZS91l0ofLlLP9ak5o3X1ISV6FukeS8l/3skiekLtvHsywd7W/2hotX0QiZAR9wAgBXcSf6x4MLfqz+kMHOpIFnXUbq6/Q+oTmUcaDkiXvMxuu/3hRWbiLB71hoEOOwSmGN1h3DRA4b5bHXaezSrmq9Vt3gwXyxuOJTtDcF6w0f83R6tATTywD9N++wbc7L/3I5pgywga0KT1TpLoaCu1lJqCrMQ/A/z28Y8SpvJZeHui///lP2pADY6vRZlL/8v6OwJh3rtLc6l52eeBT7bw3PCEqFgdhDI8C9PScm/Ya3wkB5S/roBZjARRRhDtsc2LBc2MPqL85vSpSZrf3ihh4kX6wa5MqfbVW+93LMTSfSrKFKOsOfTdNn5S7ZH5DaiLsHEjMlY5EN3z3qH+Z4eDCqgCj2yc1l7NGK8+8gtj6Qu/7FrvbNSgDM/6i9rOC9C+ujyLIraRkD8irOlXLt7jSvw23XrcPogztw6IIMcs5lELRgNhSq3T+YN0i5GBCWKdMV3b/aJYH5hwDv4I2Y5FIu3H5Lzlt6XhIH31jaPkohYuleDp1pqv/6uW5YHMxq954Lcj/C4Qz5G0LCWZETj5VseZt4Q5416nIP7NE7V7XqltQz+k2Od4sGylFjtndTCs1QCyUPdP3aHu7pcRP3DMtBIPNsTBvM6DTBXrt2HbRhd6W8+fvGfTF+JncVyD2TbOtYcWN7C97FSZRVO9adoj8t2vik9j5IvP5NBk3auoV9IdfMk8UKcnyF8R/Rge8tboeR/SVHaTqC6Fj6t9eU1dzCT4xxW1vtoSxNLd81hGxY1poRFqH9jVFbDNo+Oz/xCrNPIqAtnbqL98k2pb5BwZLUwX7NO15fTx8OxFY+VbXIbqIVpeqAIOzTz9BCsYqOIrPFxHzohRVxZCMQxDd6oOT2RZlXjCLxmkoziwTwWSsHL4zJ7p01LjRdWRUs6Xdgxj
 rJc9thJD
 +A01f04OoFlhxxtIvhuZA9lbnw6Rb1F1Vr/wlDIc1yHRG4qQC8pUsdQDH8OFLAsYO+LJ+6J6HQEf1bHDb1HVJSxE8B8ppLHVOMF6DKSHdoOqbia9xGr3PFiYP2DoYUx3ToYK5+3qGgwKL+iEuBNzFZvPENtF9R9oBaj3V3V5Of4K7V1pRpiI4fq3TX0c1CRTE7bAbM1vOkUBkEp8zV2nQj5jn7Y1CQsYVrjXqhKwRKY5P6N6wCH1UldMEXxkld4cSIlXx0eeKyjP78TGQ1Sg2dELZ0z+B3EOsGp32eF11D1LTWAZIBEDkcGQWOpe3pVzFAbVP3sBijQZuuUuu6WtY5k/s3QJF42qAl/O3pjQEIGqN9ztRgk2yo/sdSE2kvWV6khdG8vUGUD9p1nEdyrsdC840/q94i0WpLWTIlNxZNAdtqbL1uf9JCen2ez08NdjD7jSLdZPZG+XXZnoBD2W40t8HULxp6z2jPDQJOLjol0hhphGqtY/lCgU5vceOqwBpAvyycBBWnuO+XHy9MagmQLseazhcjSwObjsgI9vUsTLaH5SeN+0dqLu8fhkMLeymqoRH
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 11:21:17PM +0100, Jose A. Perez de Azpillaga wrote:
> On 11/30/26 7:33 PM, Lorenzo Stoakes (ARM) wrote:
> > Looks reasonable so with changes requested and to commit msg:
> >
> > Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> >
>
> thanks for the review! I'll address all of it in v3 :)
>
> [snip]
>
> >> +		/*
> >> +		 * The folio is locked, and reclaim or compaction with __GFP_FS
> >
> > It IS locked? Under all circumstances? Presumably so.
>
> yes, finish_fault() and set_huge_pmd() both hold the folio lock there.

Thanks for confirming!

>
> --
> cheers,
> jose a. p-a

--
Cheers, Lorenzo

