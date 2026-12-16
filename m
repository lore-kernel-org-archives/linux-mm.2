Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CFE26606A32D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 15:16:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LX1V+PKC
Received: by kanga.kvack.org (Postfix)
	id EE5F66B05BC; Wed, 16 Dec 2026 10:16:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EBE346B05BD; Wed, 16 Dec 2026 10:16:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DAFD66B05BE; Wed, 16 Dec 2026 10:16:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B30006B05BC
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:16:53 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 1714E1C4490
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:16:53 +0000 (UTC)
X-FDA: 85550198706.15.4E3C08C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf03.hostedemail.com (Postfix) with ESMTP id 6E1402001B
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:16:51 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LX1V+PKC;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797434211;
	b=ZtF2sSBgcS66DdMxtcsRSO6w3hq92lshbQolubChkCflGGq5p1PJpGeDCfQ5tpQupunEmL
	zTd74DOAg7mhuU/PAh9lQbQi2RWg2uxIwm5AEatjRyJZEyJtbauLSwzRCQtGOqdytOWopB
	hDdX74V5vG01Xlqpnqesr+7JrNC5lvM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797434211;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jjISsQoOgsZc3df4NjVHnTi6YtxK+PBJdaRV//bBxaE=;
	b=h1RZOL10IRqTQdVCCpI4CrZENk2JTqjVxBwqxZoP2yEPvj51oMS+vJ6yeGqbpkVLBhsJ41
	DiwzLVFcdB+JB0+dTBOZeZ/p+ltkJdUcYfN2m2tjKw4XWZFeDr/Jj+ABBZIfJlyLqB1c73
	vTskrzFrDsVwOnbw2WgzUBRIsAZJU6A=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LX1V+PKC;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D13A661385;
	Wed, 16 Dec 2026 15:16:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 787141F00936;
	Wed, 16 Dec 2026 15:16:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797434210;
	bh=jjISsQoOgsZc3df4NjVHnTi6YtxK+PBJdaRV//bBxaE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LX1V+PKCkktfFiwre27T5xOXZ+l4k+TCsqN46o5VqiQrVRowc6KrKvwu6lI2Mg2Yq
	 JSjF/Q7CM7GiomQFTO90inY+y++lXYZjVgH3j4IY05sTsLpPzmdEHlrDHKRY7Dllii
	 ESDZ6Z0TK4Tsof1g9hW6dPTzKee/dLf6iusQKRg3Wpzne9N0gkPvomE8wUSuwS02zT
	 tJbXyFPgQCcUJgBrwZIt9qIFrLhomRoVoNI6tnt5KmGAl0KjwcPxkE1kODD+WsWic3
	 s/afKpIUwJzKALCZJ6AM3BwmHElAKXCKotoNfWiHGgA7RBPkBkSx3RT+7V/NAUYtIu
	 NdA5aY+TogJMQ==
Date: Wed, 16 Dec 2026 15:16:44 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Suren Baghdasaryan <surenb@google.com>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	"Matthew Wilcox (Oracle)" <willy@infradead.org>, Hugh Dickins <hughd@google.com>, 
	=?utf-8?B?SsOpcsO0bWU=?= Glisse <jglisse@redhat.com>, Felix Kuehling <Felix.Kuehling@amd.com>, 
	Alex Sierra <alex.sierra@amd.com>, Alistair Popple <apopple@nvidia.com>, SJ Park <sj@kernel.org>, 
	Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, linux-mm@kvack.org, 
	linux-doc@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 0/4] mm: yet further AI fixes
Message-ID: <ayKrAyy5_09HltU_@gremlin>
References: <20261215-some-more-ai-fixes-v1-0-e6449ef993cc@kernel.org>
 <20261215114020.d1859b9c19f54898e40f0e14@linux-foundation.org>
 <ayJwZ_lXFziZ-a6L@gremlin>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayJwZ_lXFziZ-a6L@gremlin>
X-Stat-Signature: rsxnr3fu6ga76c5cgpg83ih763jpeu34
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 6E1402001B
X-HE-Tag: 1797434211-743895
X-HE-Meta: U2FsdGVkX1+OLEXL8mLNTQcWDZeZn+TezRdGH3EjASt6VWJmpFjjKdZImU5ERZrfHMnaAh1A4jIuzRLxsbNU6PHF8oXp/cq3zSj4WyoC8ClLnzXXLCWen+3Qskv3e9H/Cwoh1eqmw9Uu3pJbwH9bpFesThJiy7f7mEbslKo7QfJEqNcXtaIdkW3gij1rdQKUg6hNFlyomvqgHxZt1OB4nNYxtAsFCfpEKq8Cz+0NIzPl+LcBMI4UQLJs88yFUVpAFimDYvGIeCcdzonFyn2+xw6yCQhF3fP0HIvRju8V4PihyxucZGxaD2gc19CWLWodhLDn0l0wU6pzU6yFSob51xmvTlNYfY6w4kzgJbATJFtR9IBQWPJtknH4L5+jaDGe3UarLJ6cJShbnSci7ipBqlaEWCdrEyQnoZDQbu3rCy6Jy2SUdZFWXMTiJRyO7hvQ4HnoxR9E5dX83Ze9NIQgGP20THNhW7hXlDy+9Wg2eORaTdXnJJVFA+EWvkreGvELppofD98NdOQVitvB5axVyMAklEo41u83wfKKpWqlj7PkHZGSrrcxixLMEZpTW1f7XeDI3yvafUrYcHFleJK6YGMfJOjiXKs0LVIj7QREnY4wN1WgDiitlpVyh3AoGP1vshMKP5HhJQvdoEDImmvfAYECRStZ7b7UfLujEOFyi6Xni0IRfTENSrr1XhgAyIFoIrZdlChq3+wFtblQ0kqvOgzjmg18q0M8S5qZQiaosNlwSOQRPaY2Y94SrthgTFhn41HuRdCrSrgCNT7incdBkLiqSSSDr8dFkgrdtaZ9+irYuwuvmaBHlAQAnkt9XGaPyh9nenu6jeb8bnvy/YWNU7EDkIzQAJ2giqNh8NSWMwcb5UE6Mqtd7C6gTeFHtU4xzXHglqta6alIJwd67lfwmYtHAJNfVAcZdpvCsfsP2lezVVKXvzarPYEIPvwySxnJlmX9gU3TNDKrerf0cDZ
 v+0b1Rgi
 cTi26ETo940ZIBuhjlLMGnihmJxZgNc8M1SL7g9TWvIML6lmbymbEblVKVK7c/+qwOLufaZbV4zj+8GnRuIp9SJMUfXKQtRV2vXFst+4sFOx2a6G+QwrzWoBiZXXisDy3aliv6mVFJ6WK9yK/HoWxuEc0ApBub+KvnbzC5BYzcMQdMrqyIbAbflhbuHn2tHXGLqmJHemFB2MDeFAd1I9CY1SOBAMWiMV0I1aES1u6duFSuvKPzvC3YjLXquwjxfcMAHuB0iwcKyoWlaEhwldpXEMBS+/ZQwJGDhyFN/G+0UzaSZb5+GPiMcwEeBz1IfAikjw75oHIl8T7oa8w/mlLvMvgq4Xet/ExQigaHW2cgzeYD7EYIhADs4Yit0gK331hOYfKq0J8L7rfdbUQFuT058AXS5TMti/7SIt2fsNnjrzQJiww7r8Wv2EooRfToHeq4N/mBXd7uFP63RnFg97pqWDkOb9cLtMRAvDs
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 11:22:35AM +0000, Lorenzo Stoakes (ARM) wrote:
> On Tue, Dec 15, 2026 at 11:40:20AM -0800, Andrew Morton wrote:
> > Claude isn't very happy with [1/4], so I did a quick runtime test:
> >
> > : 1) The direct path takes the lruvec lock once per folio where the batch
> > : took it once per 31 folios, and that hurts when several processes mlock
> > : the same file.
> > :
> > : Test: a 64 CPU KVM guest with one NUMA node.  One process keeps a 64MB
> > : memfd mlocked.  N more processes map the same memfd and loop, either
> > : mlock() + munlock() of pages which are already mapped, or mmap() +
> > : mlock() + munmap() so that mlock() faults the pages in.  Millions of
> > : pages mlocked per second, median of three 10 second runs:
> > :
> > :                              before    after
> > :     mapped,    1 process      11.56    10.85     94%
> > :     mapped,   16 processes    25.53     5.68     22%
> > :     mapped,   64 processes    22.48     3.32     15%
> > :     faulting,  1 process       7.07     7.04    100%
> > :     faulting, 64 processes    15.15     2.67     18%
> > :
> > : With 64 processes the time spent in mlock() goes from 1.5us to 18.6us
> > : per page.  I don't have a profile, but the lruvec lock is the obvious
> > : suspect.
> >
> > A 6x slowdown is a lot.  Many processes mlocking the same file is the
> > case which Hugh's mlock rework was written for (ebcbc6ea7d8a
> > "mm/munlock: delete page_mlock() and all its works").  He said "We have
> > recommended some applications to mlock their userspace" so presumably
> > real-world workloads care about this.
>
> Ack I'll take a look at it.

OK I have a version that doesn't hammer the lruvec lock so hard, will send
in v2.

>
> >
> > : 2) A batched mlock cannot tell "my munlock has already run" from "this
> > : is a second mapping".  If two mlocks of one small folio are both queued
> > : before either batch is drained, mlock_count now ends up as 1.  That
> > : needs no race and no second CPU:
> > :
> > : - map 8 pages of a memfd twice, mlock2(MLOCK_ONFAULT) both mappings
> > : - touch the pages through the first mapping, then through the second
> > : - munmap() the first mapping
> > :
> > : nr_mlock then drops by 8 pages although the second mapping is still
> > : VM_LOCKED.  Without the patch it stays where it was.  Reclaim will mlock
> > : the folios again when it finds them, and mm/mlock.c already allows
> > : mlock_count to undercount, but until now that needed the folio to be off
> > : the LRU at the wrong moment.
> >
> > I haven't got my head around this at all yet, but it seems minor.
> > Shall poke at it between eggnogs.
>
> OK let me investigate, wonder if it's similar to what Gregory mentioned?

The undercount was pre-existing it seems, and unrelated to this series.

--
Cheers, Lorenzo

