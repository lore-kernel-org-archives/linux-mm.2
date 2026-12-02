Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B1B3A606A692
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 02:21:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HXthz2rv
Received: by kanga.kvack.org (Postfix)
	id C515F6B05F4; Tue,  1 Dec 2026 21:21:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C27F66B05F6; Tue,  1 Dec 2026 21:21:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B65586B05F9; Tue,  1 Dec 2026 21:21:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 95DE66B05F4
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 21:21:26 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id AC4EE140195
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:21:25 +0000 (UTC)
X-FDA: 85497441330.24.1950507
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id 167CF20005
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:21:23 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HXthz2rv;
	spf=pass (imf31.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796178084;
	b=iWGrZZYWAbI+0KL1jC7gAGP7w3YMwo2h4/FwVfIDLKt3IGOquSfI/bvUGvpHzaklGrh4No
	io6zSf/a1THjdo3AqwjsMhONSt1U6Lv8ZxbWPliH3ME/ptTBvNk4rry+ZwgKbiXvR8akqD
	IB/7r22RXvXLgiRO2eHH6damCURQwBI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796178084;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2Co5RfTBj6VWq980lyZfDG2reFYsoJ3sG5Sly+0WPYI=;
	b=JVA8JX1tPHaaDmnJsw7QvWktocBP9UW29HIEZttqH4yaygpvgqWQbHQivLvIbDz3opEkKB
	Fm1RLWfI4jsvNADzb8oMG3+5fyXv5AmQcRLwepalzqrFwlZUZVxqUvEUtn79u9Y+r0ld/z
	2KjIYBOiNuRDqTU21AL8LumpHkGpOgs=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HXthz2rv;
	spf=pass (imf31.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4E6BA40DAC;
	Wed,  2 Dec 2026 02:21:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8C9B1F0089B;
	Wed,  2 Dec 2026 02:21:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796178083;
	bh=2Co5RfTBj6VWq980lyZfDG2reFYsoJ3sG5Sly+0WPYI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HXthz2rvLRvzX5z8HPnJjQOBZRyxlscicp1luQZs5ZqzocA3pmj24JzyH2O+xMuUR
	 rajSSI5A7VpM5Bv/rh31R6nb873lqVhY8WWTvFclOQu92j+WCZpOTlalgIiP6xZi/4
	 IkPnKjYR5nmrImtPL/c6aoH4neHDHm/+W2DeOUsEWtCk/7TxhrR/sArrUT+7GlBVwX
	 kmlEBKFpKo+2ZiE2m/DGPzBe9DnaS5v31eiZE0b1N3MT1tRIG+Cp0FRirRCZLfSTL6
	 p/bjye++gWYhHf7eBT4XUYQUPjUlXhTAqHdGtcDSwABrqUmJR+C2ucgTvz+Rej22pZ
	 1Zj0qY4HGJHIA==
Date: Wed, 2 Dec 2026 02:21:21 +0000
From: Harry Yoo <harry@kernel.org>
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Suren Baghdasaryan <surenb@google.com>, Brendan Jackman <brendan.jackman@linux.dev>, 
	Zi Yan <ziy@nvidia.com>, Muchun Song <muchun.song@linux.dev>, linux-mm@kvack.org, 
	cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH 0/2] page_alloc,memcg: add myself as reviewer
Message-ID: <aw-AY7_ID68gJj-Z@thinkstation>
References: <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-0-afaab853ab3a@kernel.org>
 <16696177-9351-4c36-8f32-23e92c08b736@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <16696177-9351-4c36-8f32-23e92c08b736@kernel.org>
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 167CF20005
X-Stat-Signature: k4zy3oq54w677c1rnewg7g6on3kn6sox
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796178083-578503
X-HE-Meta: U2FsdGVkX18V+3uUuNpHeSES+sp9/MIwQBFDPPNZk6e9YgLdG2KZAQ0+i/jrntFABQzfoLC7UV5768meOp2BfEmYZimnJzSqsILPb/BKUFzsynzsajnaGc4MCNwASRjEWwF7n9JiBACacLWw3Atfykh0+YneB8j3Nh1V7lDA/oWaUJW4u4jp/ey+YVAmY2pWXG+qJoqCisUyMSQh88zSQxb3pY22A60fXyfkwk4GYL4Zfev9IGbpqn00NZEg0f4rb0WYs9klcWqUJeo4mJJ9giQdEBUiqdPYikOPyOMv6xwC9EcdK97s5HEYLIYM1haynV32sYhg7r9XdB0tjLfl3qJ0/sNXlJNo0igvnXjEDW0oSo2FOmiY8ulzZQQBM+tmFX7xBJ54BIGKDqKe5hbX/NsYGmT785nk0vlJj+SxKp9oyWo3nlIJht1uxXC5mWdsUZcJyPT/j8NkmKFM0YsFdZzYP6ErlTOVOd/rgIfcIYWS0JJyJykD43NAQ16l+23UToJA/s94xN8Wq9095bnbMChi6DkrJ9jjrzQQ1Nmki7DLB+Ko1O6w4BeU0oPy7ft/MRl4SG/pKSO0IZ7iW153Y30ivj6PpFnDJ+gnje+yXJ3a9HidSyVPgrJg6/A7v7XKnb2/SyyAP7w+RrZQFGLomre+v15FOxgSw7Kngoyb96X6YUgpRXdxwSqor1q8TIZFMivGP6dKfuNY/24hB8t1JEWx5QsNZHdmVrbnYD7NWRQEjdk3yWhLiJHMMldyCnaJUTSwrxrzb0DdX3pzqSgjKRUzU0xLW0HGHukFcuRkHCVPq9Je1L8yQADpse90Q9jeubz40N3xupjgUk2SGNdomkVVJAutmMMVfRCv8tUup8i8epMRfuGlS99LeXYubtIruMycrk0h+4aELmUe0zVzOD+W/JIQiNvB8KQix30NJ1t/FoJO9opKKe8nmbxFYbW5AEcUtYDEKnU7JeLs1KU
 gJpsIaot
 4URMLgcCWwkPJZrRkjk8oGcqcC1GiWcpPEOeScGonts3b5lk69VvGXFVsZ7yGxiA/iCTFm/edljT5nQmG8VhDZ314mURZXVT7M0ZdMu9G8So72KbrLpPvK4Dp9sT02ALLtcnCh2mvrWMXkPtiSFmCpTMn86v3vZA4pgazHNkJaBmI1DzQIL4t40RZD8et4VKrTgQwSQwI1u/V5qKK//jNrxeBW5JbrPQNtXYiaB1w06H6OhlB5FltqYERnMVToMnkvcVdPF1nO/EuqRsT5oCiqD4Y2maXbZbxijmTzWrULDiqXZniSfMxuu8+EKsAOvrb08BVYOR8xJGc4t0bQz5G5WIYELgzn5WAm8cfpdhq67Fvre8xege0SAA1Zojj0qgK1MPvtJh8CLbQZvHnflMX1n7LO+ovoYoUJfFfR5wqfjHm3Aiqg+8rqogLgJ000hKddCX2Mx43ixel/ht44jOuhoKUbWhWI5mJlp9KTZi8Zm8D3tFrWLoFxUDgDFarLm2ivwnKHTT50ZcJC7IAgwDwb9OfkTfp9v1iMwP/+ZLN+utER1A=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 06:43:48PM +0100, Vlastimil Babka (SUSE) wrote:
> On 12/1/26 17:04, Harry Yoo (Meta) wrote:
> > Looks like I have decent amount of interest (both personally, and at
> > work) and some grasp of the page allocator and the cgroup memory
> > controller.
> > 
> > Let me add myself as a reviewer to help reduce the burden of reviewing
> > them. I'm pretty sure I can't review everything as my capacity could
> > easily be saturated but guess I should to keep trying ;-)
> 
> Great, thanks!
> 
> > b4 prep --check complains that I didn't write proper commit descriptions
> > but frankly I don't have much to add in the changelog, sorry about that.
> 
> Ah well could be also a single patch with the first 2 paragraphs as commit log.

That works for me if maintainers are fine with that.

> > Thanks!
> > 
> > ---
> > Harry Yoo (Meta) (2):
> >       MAINTAINERS: add myself as reviewer for the page allocator
> >       MAINTAINERS: add myself as reviewer for memcg
> 
> Acked-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>

Thanks!

-- 
Cheers,
Harry / Hyeonggon

