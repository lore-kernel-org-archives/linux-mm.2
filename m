Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DBC8E606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 03:30:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fPN4KY16
Received: by kanga.kvack.org (Postfix)
	id D23056B00EF; Mon,  7 Dec 2026 22:30:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CFADA6B05B0; Mon,  7 Dec 2026 22:30:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C37486B05B1; Mon,  7 Dec 2026 22:30:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9B4C36B00EF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 22:30:25 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 53CCF140A7C
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 03:30:24 +0000 (UTC)
X-FDA: 85519387968.07.1A76EC2
Received: from mta1.migadu.com (out-107.mta1.migadu.com [95.215.58.107])
	by imf11.hostedemail.com (Postfix) with ESMTP id 1D3D440009
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 03:30:21 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=fPN4KY16;
	spf=pass (imf11.hostedemail.com: domain of baoquan.he@linux.dev designates 95.215.58.107 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796700622;
	b=l3OCBDtTfQ140v/vDvkA0wi+erzGCzOU9AfqXH/GnmPJPER5corRsX+g+e+iuUKClLGQfl
	7nzkJ4HzBaUkGnwRI6w/SAnuwVko4+xE2JnObW6hNSDo/OwkcBv/3wphmNhm7iHGBoqSla
	tKN1MkYXkdqcAb5U8Ob1/qndZahrHK0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796700622;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RJPNuwfhqtk24L2yYDJgnzgfIjPAI/C74XT9sNxgq4U=;
	b=z6h2TDVlA6b35PC5muVoEvm/M+QdB+amOgLmtX8ie9iwX/CoZjWXWz8H5Qz4Z3P9D499iQ
	Jxnw7QYCviuUcgh4e4l4QclWoDCnw0IHHZ0GthreJb4kcru6iYkjBWxSHUJfvQ8P0oXZKL
	de+2BXhjwDivBD5ewl3D6BnN/Am0NGU=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=fPN4KY16;
	spf=pass (imf11.hostedemail.com: domain of baoquan.he@linux.dev designates 95.215.58.107 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=lJWhuWfZdXyS2LntJrdG2MoMTuSFsZW51unq2EII8YE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796700618; v=1; x=1797305418;
 b=fPN4KY16gYW/DkmXXK8qXq479YmIqtgB8fwKN2qnrdP/WE4qXAdVpt4IuGvDjBfx4YAa9LKp
 RcjHJIGt6qU5noArT7ttQ21sprDPFW+Ss/mmocIuZRwvFAd20Ntsh7PFdT6ReGOWE4Ol/H/G3CB
 mPMILt8ZYDPvCrghjkQnRZYk=
X-Envelope-To: linux-mm@kvack.org
Received: by mta10.migadu.com with ESMTPS id 4559a0b577066583;
	Tue, 08 Dec 2026 03:30:15 +0000
X-Mizu-Trace-ID: 4559a0b577066583
X-Migadu-Flow: FLOW_OUT
Date: Tue, 8 Dec 2026 11:30:10 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Harry Yoo <harry@kernel.org>, Andrew Morton <akpm@linux-foundation.org>,
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Muchun Song <muchun.song@linux.dev>, kernel-team@meta.com,
	linux-mm@kvack.org, cgroups@vger.kernel.org, stable@vger.kernel.org,
	Chris Down <chris@chrisdown.name>
Subject: Re: [PATCH mm-hotfixes v2] mm: memcg: always move nr_pages on
 reparenting for all zones
Message-ID: <axd5whJEXqlgQ2B9@fedora>
References: <axdh31IhAVHrPvkS@fedora>
 <94305B24-3670-4AA0-868E-6124A27B9B75@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <94305B24-3670-4AA0-868E-6124A27B9B75@linux.dev>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 1D3D440009
X-Stat-Signature: wai5qcd7m7bongh7zuswtc7dbtzj35b5
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796700621-592354
X-HE-Meta: U2FsdGVkX1+kSZCyEaF1z8gADcEgbfKUQ8eAsimegN5b1IpiANe+Ez/f2NNnC6+umsonFGy4nZrm6Zj3n6GEy9N/cDFTmkhQuvx9AXEWxL3tzy0XQZ2efg9yKZZ5M6T2jBp0stzEd33LbIvGyIiOcCuhgwealBD7Gz4Wf29oDmXJ24YSh4Nro1slxgxVesK5uS5Z8Vl3gbK4v2q0EODSxaIP80va7Eh+KyJI5Li7ZdBZ8sdrGtIYr6yJeRHGFREd2YSDPZd+2ULuYrAx2W/UtyJvO4fZGMVO8Kn5/RW09iEbRUab73qZNF/PVeMbP+ZLRKSnWcQ84dVab0DnjsndLpcUb3o2i1XtRttsJEHGgPEVqUteAHugNWN2EsQ2EeXTntaGbzLjvBRRpadcJDHgTZALlo6Bue6zj94HKw3eMg1Hw+chcV7jz0w8hKcA4un0fHvvkmXhpYF3NSRlYNljPLOQXqiodq3AB5KBqY/IDTOCNX8tGEhCHXIvCAUyAOODxn0Gfy56hnTqSAUOqkq+UEsvRkACqXbXnzEUTfwQKPL0KBaqZYlhX+oXKBEbjYPa0H+CjJgx3BmvP5a707LJp5NPr5XvTrz0FINXw2Ckj/vrXPGqcQxSor5rOtJt2hZxPsinqCgmyiziWazum+bO1WdpOLJKWbTCjENgpkGMqVvb2a/VSfw41frNAF/Ej9ke4cF+FsEO9liwsTaJmvY0MMZ7wYQ1339CRaennjQGdXLc/RW8MNFCfeX648wkEbyOEfZyAZkmMNACVBLLaENcauvAmwoBga0OvOM7qc/EHI2vSIQV8ffQtRsbojI6++LJfUPRO4ojsEJRg1jiQRE6MIMaqFeqWr4XNEulRogbYuqHuTZi8P+0F3fjuqm1Ji0EWYc3144t276HdOircHglWyV1YmI0S+iUWOgr7t/lEYltJI5LTD97Pv/vvrXJc1Xq2visPDdXNHhcvdjbpZ/
 By7kR/AB
 qrix4EuN/u8NsAh/M2jN4sqWlXw0SaPwuwtaHwCIVAt8UuxBGWuj2qF3iJzNoF2FOAD/39dZLI10QWcHo6CfkKTEVAdSND+Inn9axeH0A5TD4ZsDgWEzY9HXRh8777U4oyyhFOaoVG1MoawBvG3hxauTpculX/Mrt883h0wXC0ufNNLE9MZL24o6hPEbHNh2626Qn3M3VzgjHKJyugyBEb9SZpAVJTCZ9X2euvNy9f829LhTYD+H+1ml2SCY6RquvyYrzV2gHnwMi9FgLU5x7LFzw8PuidFKbKVrQIhZ/lOv/4PPHGK7TDZ3Y7YEhL16eIiNcdd8R4/hBHEHzwvOlsc08voUKivyarzT6hVpIUzdIB6RmsaNavClqg3pAIn6ZaHBoJufKP+MWEu05FuBYOpRNg+DjzIkc1Hx00IIENGNOuTKN0RPRVDf3FVQ+LF8M0otZdTSTEEoOQpkXT9oThx1Qij0dmJERQi7l4Tkk0tDoc5tiU8kjtqkRD+eCMMSIloGq/EkY9IWVY0x2LLNffBegkJ5i/tkXHoRpmLcVY2g7IyZ5TjvAJuZcidmDETZHUEWhkjyaoLgR6T5/jrZtEAJxxEK5CiF1GEZflrpzg1NYSYURP4UggbvBGYZjMOkkVLpdexQHLjzinZBk2U+cEl+9pQ1F9g5CxT3b2WH5uu/Bsf0nqZYM9nWLjA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/07/26 at 06:48pm, Roman Gushchin wrote:
> 
> > On Dec 7, 2026, at 5:48 PM, Baoquan He <baoquan.he@linux.dev> wrote:
> > 
> > ﻿On 12/07/26 at 10:12pm, Harry Yoo wrote:
> >>> On Mon, Dec 07, 2026 at 09:07:25PM +0000, Harry Yoo (Meta) wrote:
> >>> When a memcg is dying, commit de4660898b7a ("mm: mglru: fix stale batch
> >>> updates after memcg reparenting") made the MGLRU page table walker apply
> >>> its deltas to the first non-dying memcg to make sure they are not lost
> >>> on a child memcg whose memory might have been reparented already.
> >>> 
> >>> This implies that the parent of a dying memcg may have inconsistent
> >>> lrugen->nr_pages[] until the child is reparented. The deltas are applied
> >>> to the parent first, and then the child's folios and nr_pages[] are
> >>> moved to the parent at memcg offlining, so the stats become consistent
> >>> again.
> >>> 
> >>> However, if either 1) MGLRU is turned off or 2) all memory of a zone is
> >>> offlined while the child memcg waits for offlining with its deltas
> >>> already applied to the parent, nr_pages[] stay inconsistent and will
> >>> never recover. This also leads to inconsistent Active/Inactive LRU stats.
> >>> 
> >>> This shows up as a warning in lru_gen_exit_memcg() when freeing the
> >>> child (it triggers even when MGLRU is off) due to a non-zero value
> >>> in lrugen->nr_pages[]:
> >>> 
> >>>  WARNING: mm/vmscan.c:6223 at lru_gen_exit_memcg+0x2e3/0x3c0, CPU#2: kworker/2:0/32
> >>>  Workqueue: cgroup_free css_free_rwork_fn
> >>>  RIP: 0010:lru_gen_exit_memcg+0x2e3/0x3c0
> >>>  Call Trace:
> >>>   <TASK>
> >>>   mem_cgroup_css_free+0xc0/0x190
> >>>   css_free_rwork_fn+0x121/0xfa0
> >>>   process_one_work+0x98b/0x18b0
> >>>   worker_thread+0x4e6/0xdb0
> >>>   kthread+0x314/0x3f0
> >>>   ret_from_fork+0x5dc/0x770
> >>> 
> >>> Split __lru_gen_reparent_memcg() into __lru_gen_reparent_folios() and
> >>> __lru_gen_reparent_size(), and add lru_gen_reparent_size() to move only
> >>> the sizes. Move nr_pages[] during reparenting even when MGLRU is turned
> >>> off at runtime.
> >>> 
> >>> As pointed out by Sashiko [1], walk all zones (not just managed ones)
> >>> during reparenting. This means __lru_gen_reparent_folios() will now go
> >>> through all zones, but the reparenting path should not be frequent
> >>> enough for that to matter in practice.
> >>> 
> >>> Fixes: de4660898b7a ("mm: mglru: fix stale batch updates after memcg reparenting")
> >>> Cc: stable@vger.kernel.org
> >>> Link: https://lore.kernel.org/linux-mm/sashiko-outbox-253315@kernel.org [1]
> >>> Reviewed-by: Chris Down <chris@chrisdown.name>
> >>> Tested-by: Chris Down <chris@chrisdown.name>
> >>> Acked-by: Kairui Song <kasong@tencent.com>
> >>> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
> >>> ---
> >>> This was found while testing Kairui's MGLRU-FG v8 series. The series did
> >>> not introduce the problem but patch 7 made it much easier to reproduce
> >>> the problem as it exposes a new path (folio_mark_accessed()) to the race.
> >>> ---
> >>> 
> >>> Changes in v2:
> >>> - Skip gens with zero nr_pages in __lru_gen_reparent_size() (Qi Zheng)
> >>> - Walk all zones instead of managed ones only when moving nr_pages[] (Sashiko)
> >>>  - I was able to reproduce the issue (quite artificially by inserting
> >>>    delays) without disabling MGLRU and confirmed it's fixed by this patch.
> >>> - Collect tags (Chris Down, Kairui Song)
> >>> - Link to v1: https://patch.msgid.link/20261207-mglru-reparent-fix-v1-1-b089a00a960b@kernel.org
> >> 
> >> Now Sashiko looks happy, good.
> >> 
> >> I'm bit less happy because I feel like I'm overcomplicating the fix to
> >> optimize things prematurely.
> > 
> > After fighting with Sashiko for a while, I personally feel that we should
> > not follow Sashiko's threats and suggestions completely. We need to find a
> > balance between maintainability, readability, and closing every gap to make
> > the code bulletproof in theory. Sometimes, when a scenario is very unlikely
> > to happen in practice but closing it would greatly increase code complexity,
> > we should have the courage to say no to Sashiko. Personal opinion.
> 
> Absolutely agree!
> 
> Also I periodically tune sashiko on feedback from maintainers. If nobody objecting,
> there is no signal to improve on. Obviously there is no way *everybody* will be ever
> happy with sashiko, because humans disagree on so many things.
> 
> I generally think that critical/high deserve at least a comment, while low can be ignored
> if irrelevant/low value/not a priority.

Totally agree.

And by the way, I relly love the sashiko report summary replied to
cover letter in kexec mailing list. Thanks a lot for you and your
team's effort, contribtion to community. Salute to you all.

Thanks
Baoquan

> 
> Thanks
> 
> > 
> >> 
> >> This should do the job.
> >> Or did I finally lose my mind?
> >> 
> >> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> >> index ec5acc3f8303..5f067a8e7e42 100644
> >> --- a/mm/memcontrol.c
> >> +++ b/mm/memcontrol.c
> >> @@ -313,6 +313,8 @@ static void memcg_reparent_objcgs(struct mem_cgroup *memcg)
> >>            lru_gen_reparent_memcg(memcg, parent, nid);
> >>        } else {
> >>            lru_reparent_memcg(memcg, parent, nid);
> >> +            /* MGLRU may have left nr_pages[] behind */
> >> +            lru_gen_reparent_memcg(memcg, parent, nid);
> >>        }
> >> 
> >>        objcg = __memcg_reparent_objcgs(memcg, parent, nid);
> >> diff --git a/mm/vmscan.c b/mm/vmscan.c
> >> index a44cdbb30569..26f05db685c9 100644
> >> --- a/mm/vmscan.c
> >> +++ b/mm/vmscan.c
> >> @@ -4772,13 +4772,18 @@ static void __lru_gen_reparent_memcg(struct lruvec *child_lruvec, struct lruvec
> >> 
> >>    for (gen = 0; gen < MAX_NR_GENS; gen++) {
> >>        long nr_pages = child_lrugen->nr_pages[gen][type][zone];
> >> -        int child_lru_active = lru_gen_is_active(child_lruvec, gen) ? LRU_ACTIVE : 0;
> >> -        int parent_lru_active = lru_gen_is_active(parent_lruvec, gen) ? LRU_ACTIVE : 0;
> >> +        int child_lru_active, parent_lru_active;
> >> 
> >>        /* Assuming that child pages are colder than parent pages */
> >>        list_splice_tail_init(&child_lrugen->folios[gen][type][zone],
> >>                      &parent_lrugen->folios[gen][type][zone]);
> >> 
> >> +        if (!nr_pages)
> >> +            continue;
> >> +
> >> +        child_lru_active = lru_gen_is_active(child_lruvec, gen) ? LRU_ACTIVE : 0;
> >> +        parent_lru_active = lru_gen_is_active(parent_lruvec, gen) ? LRU_ACTIVE : 0;
> >> +
> >>        WRITE_ONCE(child_lrugen->nr_pages[gen][type][zone], 0);
> >>        WRITE_ONCE(parent_lrugen->nr_pages[gen][type][zone],
> >>               parent_lrugen->nr_pages[gen][type][zone] + nr_pages);
> >> @@ -4800,7 +4805,7 @@ void lru_gen_reparent_memcg(struct mem_cgroup *memcg, struct mem_cgroup *parent,
> >>    child_lruvec = get_lruvec(memcg, nid);
> >>    parent_lruvec = get_lruvec(parent, nid);
> >> 
> >> -    for_each_managed_zone_pgdat(zone, NODE_DATA(nid), zid, MAX_NR_ZONES - 1)
> >> +    for (zid = 0; zid < MAX_NR_ZONES; zid++)
> >>        for (type = 0; type < ANON_AND_FILE; type++)
> >>            __lru_gen_reparent_memcg(child_lruvec, parent_lruvec, zid, type);
> >> 
> >> 
> >> --
> >> Cheers,
> >> Harry / Hyeonggon

