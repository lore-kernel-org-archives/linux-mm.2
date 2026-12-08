Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 250DD606A330
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 11:29:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MbtWe9dj
Received: by kanga.kvack.org (Postfix)
	id 24CB26B05B1; Tue,  8 Dec 2026 06:29:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1FD8C6B05B2; Tue,  8 Dec 2026 06:29:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0EC6C6B05B3; Tue,  8 Dec 2026 06:29:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E2A596B05B1
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:29:43 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 7A066A8A13
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 11:29:43 +0000 (UTC)
X-FDA: 85520595846.29.C65BB94
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id D3A2E40014
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 11:29:41 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MbtWe9dj;
	spf=pass (imf17.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796729381;
	b=P8ufmmhssVEvNbSXtO18AST9PaZQfOY1cRx9R1CZn37iDaCGKkunj8KATFQGh3/5UoTVcU
	arGR8MGv91Ku1X+dHBfSwqZvGDsn1HknkQuJZtWZaK+OHineomlT402/pZQi6fQlCNwXKB
	SO9bA2v9bzYyEAxXGP4VyjACn7qtSKo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796729381;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0s4S9pAodDfvSA88bwkRXevvXjF20UgERMXFdpcbyHY=;
	b=QWpBst6mB11t9VBmsGCTVCgCAn5x3dwn2z9FoSME0zyY/uqy9EReLEPi6xlFpzygZxfVx2
	7xIMmpBNPHCGz+VktNHiO7SpyKS1v1r2jMw7AdCK0STHvIr9X8++g9eUy2nw2Q2JHiEila
	Xkyx52YgHgq8N02sWOlrFKru9RPIlo4=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MbtWe9dj;
	spf=pass (imf17.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 42F33615A7;
	Tue,  8 Dec 2026 11:29:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BA781F0092B;
	Tue,  8 Dec 2026 11:29:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796729381;
	bh=0s4S9pAodDfvSA88bwkRXevvXjF20UgERMXFdpcbyHY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MbtWe9djmAR+qwZOZWJ7EUldSEE9iPvp95fPwOyxC9xsaY21bv9Qjbx5/iSWcT4Rl
	 KX/SqnHTMBWcuxOT1DkZbrvrreaDAqWX/BN/mHLXmo3OI2grsSO0vWmELLFtnxeeaf
	 BQz9lD7RWE7TnuXehgBR7Ip0bR9H/shLD20h+tTq82kxsjoB5qKq5nETEFAX13E34S
	 hAV2D6l6kHlEIx6wyCVaKsI9OgTPw0uYgE2m19OhDijm89zaC9DfaqEUC4FWAzJB0P
	 h+AeWzSUH2qGxgOZUmGEelKMOH8L9OkBk8uXS8XLxDdYhzbb7azke6Xhrxn7JPTmav
	 BvBd6y+Bo31mA==
Date: Tue, 8 Dec 2026 11:29:38 +0000
From: Harry Yoo <harry@kernel.org>
To: Roman Gushchin <roman@kernel.org>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	Miaohe Lin <linmiaohe@huawei.com>, Naoya Horiguchi <nao.horiguchi@gmail.com>, 
	Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
	David Hildenbrand <david@kernel.org>, John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
	Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
	Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Alistair Popple <apopple@nvidia.com>, Michal Hocko <mhocko@kernel.org>, 
	David Rientjes <rientjes@google.com>, Vlastimil Babka <vbabka@kernel.org>, Hao Li <hao.li@linux.dev>, 
	Christoph Lameter <cl@gentwo.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Chris Li <chrisl@kernel.org>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Nhat Pham <nphamcs@gmail.com>, Youngjun Park <youngjun.park@lge.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
	Dennis Zhou <dennis@kernel.org>, Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Yosry Ahmed <yosry@kernel.org>, Muchun Song <muchun.song@linux.dev>, 
	Suren Baghdasaryan <surenb@google.com>, Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Rik van Riel <riel@surriel.com>, Jason Gunthorpe <jgg@ziepe.ca>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 02/17] MAINTAINERS: remove inactive memcg maintainer
Message-ID: <axfoBFCJ4CNhkxSP@thinkstation>
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
 <20261201-cleanup-inactive-mm-maintainers-v1-2-a20c7610600e@kernel.org>
 <axHNXbFRzigP0e5I@linux.dev>
 <axcDUOjhaLGK3-0c@gremlin>
 <7ia4cxrcizu4.fsf@castle.c.googlers.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <7ia4cxrcizu4.fsf@castle.c.googlers.com>
X-Stat-Signature: w4jath5wx3t47rb44r6tm3j5usjtq9bw
X-Rspam-User:
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: D3A2E40014
X-Rspamd-Server: rspam01
X-HE-Tag: 1796729381-28138
X-HE-Meta: U2FsdGVkX18BqpiBkpxV9V5Tp9q7wuyNHiY2M5fVoXn6WLmcI7z9KKrAcZ++rzH3ItA8rg/Drrjd/WwwRSld8f/CQQlVbHMMOmMgDd0oLgJ5KNMOiCqIzyDs0Rp79CUCEE75mCDzJ51YHHwBmB5P5roCFipJwAzuCT0yB2v0brSLUmGoGKcD0Dmqg2VoLpD6V5QHFAxggi6B+Qj3AJ8d0cONyfDed0z2+5smmm+OQnB5m6exnxhyjohiSN4AitUoJQwciTrjTbFeFfInQpOZ1Q7yrqsYWKLRE4+o0VufubSbNCwxdhyYJRNmYFHSXUU6MNVOXyqsjsaLV3/MOm/gRFzBs2y9wrgh96G39T8Pdsk8Q90LAlDJ13ee+K03vapBvo7/VqcUwyc8a3lSN6wqu3BzhonWZwHou++uDbHGHA+FNOZNtIQo4w19V6L1Q8RyVMYaK9mDr4iBuq5vkfeIGKGm6j+labW0hH7L7zEn0l/3x0vFxoxuRbxiM7+C8jrc+mnMoI/vKUaiTRLG2s0MxZgHRCfxL8lSD8tIP6gy3hSzd4fNEKAToQIoj/RyaGaplPbcrGWed5TL27u9mFZ4QKg/Kl1vGJxQkSjFz+WmFZXdHz3h957nvUh9gKZQ5AbasNZpdWy0okRgKJzuFWCVSHa95neQ6jJqJkBtQtgYPWOu4lWhnwx6TweP0+lr6NUxMGcMR8tJ7An0QuuLBEdYIk8iN+8QlI0P1XR9b0ZWyGJkog+sW/Nv3fo/18878G6d4dh26KSrnJr1iieLHfTZhpghuXobMyRVAunL6WQyCjp7hgsQYoQzP64RwYVw7hS4D3JQxgnD65/AnnyLQe7ozKFeNGUp3AxdqOAiX+KSjigvIw3AFt8CG2vrN8+xSfwGHUxEG8fdED4D0FvdNPRplh5eAikL55sDS1FKSDXJAL5XJaG+LqEDVyOg0ltbRB7Z57puiTyx0oULmIXnDSL
 b5T71Q4T
 3nTb5hBYnMjFwijY4XhtDCsXUuYgaXp+9nEf6xwnz5/U+0HKIsHeRg5ulQlIDmWHnwOHBEFYxKzxDLOHwhyF2I+acgPgLRx6MUMWU44VGEmPD+paHsrmMXrqUVDcbfDnw0ZfmlxY0YI3pNrOorVW41na5euTYGP40lQlkuGk3WFzV4U86wgXlSGiGqov5CBSten+TQFANoQsNjroO/GJvDztUhr1dIKgITzxhTxb49gTjquTcAUVXBatZ4G7ZYNkNQLZmG56/GmAojyvf2XpFYYFn7jUbNhMKD/SHrE7AHQvPvNpxaPcTmWeNMKg4R9l9bSFCkiZu2F6qqcFBDEbI2E9r5ij/XCT/wUPpY+rvY3hRq7AqVJo2Wef3uaNu35RhFk21+68sLKM1RZSbBz5AwCsIWg/OnDBygQJyiwRs8Ab4hjHub0vHeD+ilsI1D1XskujMOAiBV5Hqg5Q+VMxuG/vdgiOBLGkFYEjJCv4oFNUCHjKpxCZtOti0fFSCZUf1wsSySjieF6IXjbWEiAK6jI4VwP8q8ZWJ0ljvlCHCFTBGlMAqvXa4Q0ws0f650UyM0x3O
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 08:46:11PM +0000, Roman Gushchin wrote:
> "Lorenzo Stoakes (ARM)" <ljs@kernel.org> writes:
> 
> > On Thu, Dec 03, 2026 at 12:14:12PM -0800, Shakeel Butt wrote:
> >> Please drop this patch as Roman will continue to help in maintaining memcg.
> >
> > Hi Shakeel, sorry for taking so long to get back to you on this.
> >
> > As per other responses, this is really only about bandwidth.
> >
> > 16 responses over the year and 4 over the past 6 months, for a component
> > this busy, suggests the bandwidth isn't there at the moment.
> >
> > As David said ([0]) there's no shame whatsoever in this, we're just trying
> > to ensure MAINTAINERS reflects those with the time available to do the
> > work:
> >
> > 	"A maintainer that is unable to keep up with the responsibilities, for whatever
> > 	reason, is in fact no longer maintaining that code.
> >
> > 	...
> >
> > 	It happens to the best of us and there is nothing shameful about that.
> >
> > 	But that person will be listed in the file and contributors will have the
> > 	expectation that people listed as M will actually take ownership of their entry
> > 	for code submissions, reported fixes, high level guidance, conflict resolution,
> > 	community work ...
> >
> > 	This gets even more important as we delegate more responsibility to MM component
> > 	maintainers."
> >
> > So I think it's a question of whether this is likely to change - Roman, do
> > you expect to have more bandwidth for memcg maintainership moving forwards?
> > If not, would an R: entry be a better reflection of things?
> 
> I hope so, but obviously it's hard to predict anything now. This year
> was really busy with Sashiko. So if you/David feel strongly about it,
> feel free to drop me. R makes not much sense to me.

I'd vote for keeping Roman Gushchin as M: in MEMCG for now.

He's been involved in memcg consistently for years albeit with less
capacity recently to raise Sashiko.

I also recall when we discussed the dying cgroup problem at LPC last
year Roman got actively involved in the discussion and provided
valuable insights.

We could revisit this and drop him when he actually disappears.

(I've seen a couple of maintainers completely disappear in slab, but
 Roman is nowhere close to that :D maybe I have high tolerance for
 this as I work on slab, dunno)

> Thanks

-- 
Cheers,
Harry / Hyeonggon

