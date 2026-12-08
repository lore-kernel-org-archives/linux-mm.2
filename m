Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 581BE606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 01:48:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OPX1gt2h
Received: by kanga.kvack.org (Postfix)
	id 562156B05B7; Mon,  7 Dec 2026 20:48:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 511AE6B05B8; Mon,  7 Dec 2026 20:48:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 44F956B05B9; Mon,  7 Dec 2026 20:48:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 17EE96B05B7
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:48:32 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id A41041C4630
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 01:48:31 +0000 (UTC)
X-FDA: 85519131222.06.ACA8963
Received: from mta1.migadu.com (out-146.mta1.migadu.com [95.215.58.146])
	by imf16.hostedemail.com (Postfix) with ESMTP id 77707180003
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 01:48:29 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=OPX1gt2h;
	spf=pass (imf16.hostedemail.com: domain of baoquan.he@linux.dev designates 95.215.58.146 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796694510;
	b=U4YMKcFEd+7gfMotORR9y6dxidcfHg+1tf1WK30JUvtU37z+FV02I9schUd37ohjrmrfo/
	isTGHglTeAZBLco5rk1ft8jALSg/toXPO4ka+0S3CTlsJb0XZ+TI0AsTFnOWeeidBIGGgo
	vZwDTJ6WUWrCj8bwezRnLadV72AGxS4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796694510;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZPkLJ16LxN7YrO0Zx0BxAYru2Mf5xwRHwAxZNj9Jvk0=;
	b=1utD0qksA+g2TmJWTY51lPt6ovumdxge7MLx0+zIaz6f5WB2xxIuv+QT+coupgovdcoTZT
	NOB9DG5Pwk/F36CecbhDgsJmeZ0lZhPZpf5XVmD7SP0SqqlITsVRkzbWwSVVUsyOoGmBeT
	HUJZoAa16ACHv8Dg/TqpJvtweM6Zoas=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=OPX1gt2h;
	spf=pass (imf16.hostedemail.com: domain of baoquan.he@linux.dev designates 95.215.58.146 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=YuBl3l2VghgVR/7m6nvHlAxeEPLw6RKMp6q0vGD8PI4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796694507; v=1; x=1797299307;
 b=OPX1gt2hP3Jj18PwkFgH1KRnI1Dq2GzjDZe5cl77M20V3SPZ56dvCtTBYntKAfyWoBacJAlT
 MTCc7jCjV8sUGXaew/jHVVMvBLGTd2D963etQ2ogZz9iaw7rUDq65kQNgYYKMZDqSYF9GLWQTxH
 I072/QVCF2uR01ufZ9hHOs6U=
X-Envelope-To: linux-mm@kvack.org
Received: by mta10.migadu.com with ESMTPS id 13a860e8c8c7d186;
	Tue, 08 Dec 2026 01:48:27 +0000
X-Mizu-Trace-ID: 13a860e8c8c7d186
X-Migadu-Flow: FLOW_OUT
Date: Tue, 8 Dec 2026 09:48:15 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: Harry Yoo <harry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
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
	Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>, kernel-team@meta.com,
	linux-mm@kvack.org, cgroups@vger.kernel.org, stable@vger.kernel.org,
	Chris Down <chris@chrisdown.name>
Subject: Re: [PATCH mm-hotfixes v2] mm: memcg: always move nr_pages on
 reparenting for all zones
Message-ID: <axdh31IhAVHrPvkS@fedora>
References: <20261207-mglru-reparent-fix-v2-1-a8bf706f8b62@kernel.org>
 <axctWWujs0DKWQF4@thinkstation>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axctWWujs0DKWQF4@thinkstation>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 77707180003
X-Stat-Signature: ztypejt4nobur8b8ti88p1m3d6kdm1em
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796694509-929016
X-HE-Meta: U2FsdGVkX1//3ZZY5ld5yPohGdKx0sFKGAncnkESJpPCKXTkfK4ov+xQnK4c5o7lYyG3Pv6db0TMrhLXm40iotdpajRw6QxQHXPlBVuGZEhQOp4n/jQ7RA17EW5sd8c7mrNCy2g7H4ZLY6vKrHx1Y7PGykTk1ycZK42VnQ2WbKnOT1f32Gg3ZBqchqWaEPK4d/7hTk5p4XnSvolQ18A6xVYjToC3ZTnoRt5gPL3kloghwGzunkBLkhG6nFD7v5XAg6hkzWbKk/Ng49bW7UoTMYiRE7kngnUGO5Y5r0hWSQyAlqVLGZR8ODPqvaKs/aB8I80p+mhjv00bFWtQSd8+XRB9SpES852iCX4XjHSSvDaomj+xWdaHbPfZzJsebFzhcF8GZhDwpeks5W8T30Kmpj8F2J0kZlhcA/PaK7WpOnsIwKDXSUw8vkKigdN1TzQ3oQPj7JJ5fXIYVrY1rPcqqBgXLO5Udh7DlGx9rtTuObkK+tSEY/zEiHKz/wtmpFeSNdqqteQ0X/WI2JhtCcQm7Ghdo9p/DClRByDg05qB7LAuiUC4dXL/MnToJDHNXHyTqyl+azLr0MKJTbQSVPJdnFHqSOcuOJvoo9wQ7SQwHIUgEpjxJC4LBMIWpCkvtRUqBOqbq/FoZdT0vukoCS/sw3ScCvMtY61D0qOxcF6lL0HOEaRouuskF+XYhEXvIPkrO2g3tPsyzXsLGPuy6qT6WfXs0+9Z68HcTPcv/aJeKJ1979qHFEkKwuIPpAab+p2Jrnzf6888ZhFCz2GDuHsya9wPW+G+1Dg4NzThZHIuOJyg0PLrMVflGF2v61BFIDUBBNccLiejunw0R2/k6dXyOF9sccJhMYFNR4mpf6TpcHJkh3bCkBbMPXf2A+wgt6vJZA9prSVEb9qQ6e4j6tGcNnEaPJn/PU+BTiIQ6JmEN2V6xJhDxdHdQO6tbgTJL4fKn5O3TOKCcwxR3dlKbha
 hd1Efs0T
 lElIu3vuD9/EZCojPemwUHazNurbAOUZ2wCoKCGuSL7jMUC5SfHoGy2/hlepIFvG1RBdBBWVXLVv2OuADQEcGpqjqPDw44GIplVGtEnzV+aAz8z5c8GUipUzAy1me1lB7e6t8TanwvJI8wukpLwDBZ++qo1G2dJTgoW31uDVSgMt5WakjQ3UCQibF0IeJtPjA74dZqqGkw8mtOru9rA504uBRLOkxyEnF9ZwOWemPHX2DD5nlqcJ90jSlveklKGlMnkwlManhlEmfRG/gI1daNUiHSU8/qsJhs8pty0tdizpWkyQN6H8lecrk2f3rpnum7Ykq79ONDvhMcTnqUZOLziORxVybxtN27Gsf6wCxYa0xH3xINZ5aDn/HB2Med9rHxc+KJVLdx/KWVaLB9flBTWhnQ0hVgN3R93HEg8QSiV9H581s5l2mFLDH3yUfmYaORZsrTW2bgM50vv1W3MpzHIALmORSlr2GfiwHFEjFJtO0VQ3LdTGXF0gvb4EI5NjZT3XERHDtgBiyFN3bt19uBz6VHN10XnIfDHQp4NYwoLeSbyrK9z/NCJ1riY+nXRsnX0O8lk24LcdC9ZUkBebgJ9q+Y7+9obSDQ75MRo8yiKIZWTaoCpvMPAiEyXSLYfnTydtQWFR1FK4gC1i7JhDvPbH3ox2ceEaiihet
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/07/26 at 10:12pm, Harry Yoo wrote:
> On Mon, Dec 07, 2026 at 09:07:25PM +0000, Harry Yoo (Meta) wrote:
> > When a memcg is dying, commit de4660898b7a ("mm: mglru: fix stale batch
> > updates after memcg reparenting") made the MGLRU page table walker apply
> > its deltas to the first non-dying memcg to make sure they are not lost
> > on a child memcg whose memory might have been reparented already.
> > 
> > This implies that the parent of a dying memcg may have inconsistent
> > lrugen->nr_pages[] until the child is reparented. The deltas are applied
> > to the parent first, and then the child's folios and nr_pages[] are
> > moved to the parent at memcg offlining, so the stats become consistent
> > again.
> > 
> > However, if either 1) MGLRU is turned off or 2) all memory of a zone is
> > offlined while the child memcg waits for offlining with its deltas
> > already applied to the parent, nr_pages[] stay inconsistent and will
> > never recover. This also leads to inconsistent Active/Inactive LRU stats.
> > 
> > This shows up as a warning in lru_gen_exit_memcg() when freeing the
> > child (it triggers even when MGLRU is off) due to a non-zero value
> > in lrugen->nr_pages[]:
> > 
> >   WARNING: mm/vmscan.c:6223 at lru_gen_exit_memcg+0x2e3/0x3c0, CPU#2: kworker/2:0/32
> >   Workqueue: cgroup_free css_free_rwork_fn
> >   RIP: 0010:lru_gen_exit_memcg+0x2e3/0x3c0
> >   Call Trace:
> >    <TASK>
> >    mem_cgroup_css_free+0xc0/0x190
> >    css_free_rwork_fn+0x121/0xfa0
> >    process_one_work+0x98b/0x18b0
> >    worker_thread+0x4e6/0xdb0
> >    kthread+0x314/0x3f0
> >    ret_from_fork+0x5dc/0x770
> > 
> > Split __lru_gen_reparent_memcg() into __lru_gen_reparent_folios() and
> > __lru_gen_reparent_size(), and add lru_gen_reparent_size() to move only
> > the sizes. Move nr_pages[] during reparenting even when MGLRU is turned
> > off at runtime.
> > 
> > As pointed out by Sashiko [1], walk all zones (not just managed ones)
> > during reparenting. This means __lru_gen_reparent_folios() will now go
> > through all zones, but the reparenting path should not be frequent
> > enough for that to matter in practice.
> > 
> > Fixes: de4660898b7a ("mm: mglru: fix stale batch updates after memcg reparenting")
> > Cc: stable@vger.kernel.org
> > Link: https://lore.kernel.org/linux-mm/sashiko-outbox-253315@kernel.org [1]
> > Reviewed-by: Chris Down <chris@chrisdown.name>
> > Tested-by: Chris Down <chris@chrisdown.name>
> > Acked-by: Kairui Song <kasong@tencent.com>
> > Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
> > ---
> > This was found while testing Kairui's MGLRU-FG v8 series. The series did
> > not introduce the problem but patch 7 made it much easier to reproduce
> > the problem as it exposes a new path (folio_mark_accessed()) to the race.
> > ---
> >
> > Changes in v2:
> > - Skip gens with zero nr_pages in __lru_gen_reparent_size() (Qi Zheng)
> > - Walk all zones instead of managed ones only when moving nr_pages[] (Sashiko)
> >   - I was able to reproduce the issue (quite artificially by inserting
> >     delays) without disabling MGLRU and confirmed it's fixed by this patch.
> > - Collect tags (Chris Down, Kairui Song)
> > - Link to v1: https://patch.msgid.link/20261207-mglru-reparent-fix-v1-1-b089a00a960b@kernel.org
> 
> Now Sashiko looks happy, good.
> 
> I'm bit less happy because I feel like I'm overcomplicating the fix to
> optimize things prematurely.

After fighting with Sashiko for a while, I personally feel that we should
not follow Sashiko's threats and suggestions completely. We need to find a
balance between maintainability, readability, and closing every gap to make
the code bulletproof in theory. Sometimes, when a scenario is very unlikely
to happen in practice but closing it would greatly increase code complexity,
we should have the courage to say no to Sashiko. Personal opinion.

> 
> This should do the job.
> Or did I finally lose my mind?
> 
> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index ec5acc3f8303..5f067a8e7e42 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c
> @@ -313,6 +313,8 @@ static void memcg_reparent_objcgs(struct mem_cgroup *memcg)
>  			lru_gen_reparent_memcg(memcg, parent, nid);
>  		} else {
>  			lru_reparent_memcg(memcg, parent, nid);
> +			/* MGLRU may have left nr_pages[] behind */
> +			lru_gen_reparent_memcg(memcg, parent, nid);
>  		}
>  
>  		objcg = __memcg_reparent_objcgs(memcg, parent, nid);
> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index a44cdbb30569..26f05db685c9 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -4772,13 +4772,18 @@ static void __lru_gen_reparent_memcg(struct lruvec *child_lruvec, struct lruvec
>  
>  	for (gen = 0; gen < MAX_NR_GENS; gen++) {
>  		long nr_pages = child_lrugen->nr_pages[gen][type][zone];
> -		int child_lru_active = lru_gen_is_active(child_lruvec, gen) ? LRU_ACTIVE : 0;
> -		int parent_lru_active = lru_gen_is_active(parent_lruvec, gen) ? LRU_ACTIVE : 0;
> +		int child_lru_active, parent_lru_active;
>  
>  		/* Assuming that child pages are colder than parent pages */
>  		list_splice_tail_init(&child_lrugen->folios[gen][type][zone],
>  				      &parent_lrugen->folios[gen][type][zone]);
>  
> +		if (!nr_pages)
> +			continue;
> +
> +		child_lru_active = lru_gen_is_active(child_lruvec, gen) ? LRU_ACTIVE : 0;
> +		parent_lru_active = lru_gen_is_active(parent_lruvec, gen) ? LRU_ACTIVE : 0;
> +
>  		WRITE_ONCE(child_lrugen->nr_pages[gen][type][zone], 0);
>  		WRITE_ONCE(parent_lrugen->nr_pages[gen][type][zone],
>  			   parent_lrugen->nr_pages[gen][type][zone] + nr_pages);
> @@ -4800,7 +4805,7 @@ void lru_gen_reparent_memcg(struct mem_cgroup *memcg, struct mem_cgroup *parent,
>  	child_lruvec = get_lruvec(memcg, nid);
>  	parent_lruvec = get_lruvec(parent, nid);
>  
> -	for_each_managed_zone_pgdat(zone, NODE_DATA(nid), zid, MAX_NR_ZONES - 1)
> +	for (zid = 0; zid < MAX_NR_ZONES; zid++)
>  		for (type = 0; type < ANON_AND_FILE; type++)
>  			__lru_gen_reparent_memcg(child_lruvec, parent_lruvec, zid, type);
> 
> 
> -- 
> Cheers,
> Harry / Hyeonggon

