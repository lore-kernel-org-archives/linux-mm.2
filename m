Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 86E8A606A32C
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 17:20:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lWJ1XU/8
Received: by kanga.kvack.org (Postfix)
	id 82EDE6B05B2; Tue, 15 Dec 2026 12:20:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7DE466B05B3; Tue, 15 Dec 2026 12:20:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6CCE66B05B4; Tue, 15 Dec 2026 12:20:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 392B06B05B2
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 12:20:18 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id B1057A07BD
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 17:20:17 +0000 (UTC)
X-FDA: 85546880874.25.4A51487
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf04.hostedemail.com (Postfix) with ESMTP id 70B934000E
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 17:20:15 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b="lWJ1XU/8";
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf04.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797355216;
	b=5i73dP8lpO9LOjq+o7eUE7LkgK0rMwctQxjmNVdnT+3AT3e0pHKbVy4NxLCmbhGhSMQUuM
	YZ5oFtwrLBdUyNgGoSI1ukgZXu0qB/f0QbwE/FzeLXAkT6lXY20gSwvNYRrCsMwgOp6x/9
	+UlrPlZb1NFtmqgwk3WOOOgbAOk9oYc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797355216;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EcC08TyvqnuHng//pGCLh/b6WVNfQatnddg0kCeGf14=;
	b=QAdlYLDGzQ3UDzMbF6C0/npNwqA1keTRlhaVbDiThVSfRHb3oF584bLMz9eakV5GyQE64l
	1P7Fc2YmHjbEM/DZH/YMHRZbnd/rMT4fi2OuGONWVhA1OSusS3E0A86vjiXE3BamRPXihs
	LbH9/NHwoktcKhO9WCih7sH6lZAuxAc=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b="lWJ1XU/8";
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf04.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=EcC08TyvqnuHng//pGCLh/b6WVNfQatnddg0kCeGf14=; b=lWJ1XU/8DIgJhSXi+wHG/OmNRc
	vQBiyfoYoDUc4pZVvYZ5rGWLolAIuYCFXwumDMoWT8l8vEyU2Av8ZN0epPJnC59N6xi5MzU6atuM8
	ngiThl2bWqSOfCAGzbudvinpE36aXWXPLxGaNyLKGd3MWBBEImuwKELBZIlnvYKreH9zSKifhpl8k
	YJfp/ls/0Zdu3aU3m44eSsvExWc9DZqHXcpYJqOqOBj7s/RJRYrbDNb6yg5LMk3VH79GxRwNjC5KP
	LayuVWLHs3b1iVa532NCSnwlsvac8Ctp9xGmpCEGiC51yiIml9zIF7kkHAr+9x9MgVhE7SdyITyoK
	07yyuz8Q==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdWC7-0000000BG0I-0RUT;
	Tue, 15 Dec 2026 17:20:07 +0000
Date: Tue, 15 Dec 2026 12:20:02 -0500
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, 
	Hirotaka Yamagata <hiro@pisnp.net>, akpm@linux-foundation.org, linux-api@vger.kernel.org, 
	chrisl@kernel.org, kasong@tencent.com, rostedt@goodmis.org, mhiramat@kernel.org, 
	arnd@arndb.de, hannes@cmpxchg.org, mhocko@kernel.org, roman.gushchin@linux.dev, 
	shakeel.butt@linux.dev, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, linux-arch@vger.kernel.org, 
	cgroups@vger.kernel.org, jstultz@google.com, minchan@kernel.org, raging@google.com, 
	ishitatsuyuki@google.com
Subject: Re: [RFC PATCH 1/5] mm/madvise: add MADV_UNFREE to keep what is left
 after MADV_FREE
Message-ID: <vjmebl6dtxlgwhv3thvuxy2pdbkn5gj2464u2yjhnasznvozul@z4wbsgvmmhcn>
References: <m2rlaymsgsd4klnonfg323szdnpfmfrj5ljpdre2pab4lhfhaa@xgxxltxmpy4w>
 <20261209183228.1312235-1-liam@infradead.org>
 <20261209183228.1312235-2-liam@infradead.org>
 <11f63899-4729-43ee-b0c6-d6eeb605a1fa@kernel.org>
 <m3dcg36gq3dlnehkypdng66znrxkvqmtgy54ofwdjiemn4wvzc@uxqsptkwnb6l>
 <839efdca-ba0f-42de-8256-231e682c4a23@kernel.org>
 <xqkqu3f5bmi3y22qmeoa3skp276qume5xv2tyjgtf6idoii5fe@ygzofdf7f4uz>
 <fdfc40cc-236b-480c-83bd-6696e7447e58@kernel.org>
 <ayAK8nY1eVuuVirb@gremlin>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayAK8nY1eVuuVirb@gremlin>
X-Rspamd-Queue-Id: 70B934000E
X-Stat-Signature: yrdri15gty7ngh6ebqm3buho73kjb69i
X-Rspam-User:
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797355215-147765
X-HE-Meta: U2FsdGVkX1+QTqvh3QihV2SeW4qsZT9QjEV0ddDnVDMPnOMSzLAG7MDyFoXIP5bgXJbqTu0R1nNRUzqGDIPws46h1e9R8xYMsUNj6DHu80qs+UJiynULYGMKwmJZUPRTc1ByPJjpg2FNF5fGUb3+8VDZGYsgwugtw9lO3Ew18C5dd9+udMx53OuJ2++NyUmlWc508zvz2rhwOHGlKRu1YMkaZU6ipqE61e2DcxilXJ2FofCvOjGJ1nvgKb4SkrQgJh2nESAw47m99Fqyq8WsplKxpR3M9v5Pa8KZZHb5DBl7a5KeNmaMTVMf+7kSSR1iX68vl5+n052eLLMQD9zfkHUAGbmi1xIr6dMghdPFXCW0+5OosPP6uMrO9spISO+KbQ5d0WJDmHCHMiU0NRjbbQG3kTfTwEEfllE0UYRR6hToFzs2AH5o4/alA2NQjxiW9rXQ6nwnIZ3XEdzZmMD/toUf5H6/t1a3AmAUdpMLq+2URF/6oU1pD+OTGF+i7zNuBS0vdSwPUjV5h0+qe+ddl9u2yhuhaPveqqywd1le4HZzMm6TF4WzbQSEtTohNDDZVMfX4Cl6sKfvZ8GHuU13x9UJ+x9EIDD25bjxGcs0fPM19JE1UpPPPXlIrVUatfvXDNTPnZ4CDeuB3GNxLcdGt/iDohPZ4OTVV4mTk9GAwP8Nx/aegczuDUbcs7WbgNGEYxchr82TTMYY1ZL4+em87om0zO4f1gt310fbhAidDrnLUX+8woFaWpl7HEGHpGo+AZK+84LyWPTUCg4j/zqH45BXbwJF+A8j+/my0/deRxNqdzUveFTUq8JGwq3/rss62Uot4LLAWRGBEd6A8AGmzkQXJ0l/5s59oWH4UaSL21/8Zs28ml2GBOLL5m5C4PPDAs1p/PK9lctaOZEnzBxFbeEIxnERImsSCS9isSYdWEd8cnMZ0cOgOAVMwzBN2KwWK6Nj7ECQPum/yKhq3TQ
 hZoiZZfw
 oQ5O0ssuyhGmILGJl+ysRJu/IRygt9ksv9/RfE7ZOYyiXgR5i5aZ+Ori1An2+YKRvtC0fWi/KtBbkyxBLu1A6MOs7z542RPb3cI2qIgrESwDtYq2qFBgDwvj/6dXyp8hZAKcrnntFjZ653T33j8r20vVTUPsEsFtRXFKUfiZrJqXHOczHKIjd+BjTq9Bn8Hk/qxgsoKBCgMaBVsxV0CCy55d5d/Dwf5FZc/vypB9Wsewlp9XUc0sbsjqEf54JESyriqojzMPpFdn5cOFqMx0ih7O5/03e2cq+Ggt6v6xrsyreqqWgRONiAv8MVhYHHw/pcqJQVLJLI3vxUUlse1K4smkjFN9YQtjFwGmwkXA5GaKf5Vnbb8CG4vQKhpr7xoMOYQqYXjEXfhjdnlWaxJQH4P5Lr8haBZmUngjITmg4I00Wt3FktPEEAXM4UbyAlWTEQJmj1Cz37MRtI0VSPixYpTMEIs3jB/I6VHtUBqExg2nHCc81S+AGtR7KhiSsjwtevXIdEWTGlis0B/uIO2wNyCG/z8u//Q1DQggV4NDU8Qk+XiqgSkpoXk78VA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26/12/14 03:42PM, Lorenzo Stoakes (ARM) wrote:
> On Sat, Dec 12, 2026 at 04:55:20PM +0100, David Hildenbrand (Arm) wrote:
> > On 12/11/26 21:10, Liam R. Howlett (Google) wrote:
> > > On 26/12/10 05:58PM, David Hildenbrand (Arm) wrote:
> > >> On 12/10/26 15:38, Liam R. Howlett (Google) wrote:
> > >>>
> > >>> It is, sometimes, but not with threads.  As ASCII tables are awesome, I
> > >>> will now use one.
> > >>>
> > >>>                                pte dirty   folio dirty   folio dirty
> > >>>                                                           + patch 5
> > >>>     64K                              922           683           490
> > >>>     1M                              2902          6493          4089
> > >>>     16M                            38996        102127         62346
> > >>>     64K, 3 other threads           10303          1377          1003
> > >>>     1M,  3 other threads           12191         11341          7440
> > >>>     16M, 3 other threads           65322        139170         87777
> > >>>
> > >>>
> > >>>
> > >>> The pte is cheaper for a large buffer in a single threaded task, but it
> > >>> costs a TLB flush on the next MADV_FREE.
> > >>
> > >> You'd assume that if you unfree that you actually want to use it and write to it? :)
> > >
> > > I guess if you want to use it instead of make better numbers for ASCII
> > > tables.. ;)
> >
> > ;)
> 
> Yeah I think this is best overall, both ways get the lazyfree'd range to be
> not-freed, but khugepaged will collapse a pte_dirty()'d range (not dirty folio
> range if pte clean), and NUMA balancing will also not skip if pte_dirty().
> 
> So get some 'bonus' properties too that way.

That'll be addressed in v2, it marks the ptes as dirty.

> 
> And yeah, the flush might be pricey but obviously as David says you would expect
> somebody to be wanting to write to that range afterwards.
> 
> I guess there's also a bit of a philosophical problem here  - if I may (sorry
> :P) - presumably MADV_UNFREE has no way or rather doesn't at least see value in
> failing if it encounters already-freed parts of the range.
> 
> So what does it mean if a tree fal... err, a range is 'un' freed having been
> freed?

In v2 it will return 1 to let you know, or you use the uffd to keep
track yourself.  The return of 1 seems to be a good 'simple' use.

> 
> I guess as long as you manage expectations - if there's stuff still there it
> saves it from lazyfree, if it was already freed tough luck right?
> 
> But the invariant being that after you've done it, nothing more in that range
> will be lazyfreed.
> 
> Actually, how does it work in terms of ranges that are currently non-present,
> e.g. undergoing migration?

v2 will wait for migrations to finish, it was a bug here.

> 
> Because if it skips those, then that invariant doesn't hold, so I think the
> series really should be clear about establishing that invariant.
> 
> For me I'd find it very confusing if I marked a range as 'unfreed' only to find
> that some of it got migrated, retaining lazyfree, then got freed later.
> 
> I think that would have to definitely be locked down right?

Yes, that has to hold.  When you say you need the data it cannot
disappear because you said you can live without it sometime in the past.

Thanks for looking at this,
Liam



