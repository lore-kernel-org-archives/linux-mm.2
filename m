Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 94DF8606A32F
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 05:20:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wBE1Ld1O
Received: by kanga.kvack.org (Postfix)
	id 792DE6B05B2; Wed,  9 Dec 2026 00:20:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7432D6B05B3; Wed,  9 Dec 2026 00:20:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6801B6B05B4; Wed,  9 Dec 2026 00:20:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 001846B05B2
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 00:20:54 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 6BBEF1602AD
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 05:20:54 +0000 (UTC)
X-FDA: 85523295228.26.DBF863A
Received: from mta0.migadu.com (out-188.mta0.migadu.com [91.218.175.188])
	by imf07.hostedemail.com (Postfix) with ESMTP id 3F8A040007
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 05:20:52 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=wBE1Ld1O;
	spf=pass (imf07.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.188 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796793652;
	b=GIb+gmpPII+NkqS6ibrZNkhhYbpevA8Q0n4r5ZYMoYdWKPfhExaAt0ehUkLXxZNy/okp5m
	rBeveR7/EQXdPZz1d3mgwNzIsT7A/3u4iju7i5Y9axFC1sa/QoLPa16fGYJmPoPTJz5OcR
	J0Mp3psMcxqBt2/ZhNapR/9Qgn/2cQs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796793652;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DpnBGQc1q01k1vBMnQRUodmunvbOETtP3wr8zrUzyG4=;
	b=tQUxrpcs7xRw0aL+7l7ZBVQ7JB020rnBbOmr4JIx+OmSZ/5WuIq78IrxZZVO3Gjusow2SK
	1UNDXnzwyzzopGPUl8VyfBBakviznDAgovMR8Ed5ZI8xWdKqHCqHVPKacdIA3+cd8qW8ie
	fxHjtnaEslC4PY4jGhjfybGjEqQZafU=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=wBE1Ld1O;
	spf=pass (imf07.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.188 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=NaS7znMUOOR6KPLZ9eifMROXZGA/7SW5+2Zu/lHIsuw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796793650; v=1; x=1797398450;
 b=wBE1Ld1OOgCc5mD2dVUITZAmGEilJSEeZQrK4Rw95DtGMmPQqRPnhO4CROlKrWT1tGmbK9FE
 j/+yP0QTy/d3tYLjZgw9O6bcGeZm17IgKMc0vN96hj0TMHN2u1e2x9gdU5WoRlNpINZsf1flBBt
 ezfzarsprC/qr028AZZCDepY=
X-Envelope-To: linux-mm@kvack.org
Received: by mta11.migadu.com with ESMTPS id 18d5e213b41d8092;
	Wed, 09 Dec 2026 05:20:50 +0000
X-Mizu-Trace-ID: 18d5e213b41d8092
X-Migadu-Flow: FLOW_OUT
Date: Wed, 9 Dec 2026 13:20:41 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: "Harry Yoo (Meta)" <harry@kernel.org>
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
	linux-mm@kvack.org, cgroups@vger.kernel.org,
	Chris Down <chris@chrisdown.name>, stable@vger.kernel.org
Subject: Re: [PATCH mm-hotfixes v3] mm: memcg: always move nr_pages on
 reparenting for all zones
Message-ID: <axjlKQDGxI5jnwFY@fedora>
References: <20261208-mglru-reparent-fix-v3-1-d0de7818ba38@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208-mglru-reparent-fix-v3-1-d0de7818ba38@kernel.org>
X-Stat-Signature: jkafkte1k3319bjqhz66yzh3tiz8hgbs
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 3F8A040007
X-Rspamd-Server: rspam01
X-HE-Tag: 1796793652-922477
X-HE-Meta: U2FsdGVkX18SCEHYzboMF+HVUrgFat08+5fIdfDKG4EdtYtm1YYkXTLFGYQ6RpZAzY1piUR3j5xwZE1eN4do7pg7pj3bW1l/1ZQpcra8IfFppnRnGYftIrMgb4splfH+Pp0S2WcJUQcduvE6Cpu4DB9MD7b9rYIrBAsqEZmKj6gG0NAZHtcrGJ88xGG5bWEULkFbo/2Wol5C8A6k1XZCJBq+tZGrt9NNO7tC9F/8Y0wSM5lV74XZRh1t3HiiRtjyvK2M2l7OgCd70x3eV5V/cB0mL77C3u9HNtPMLIoVNRBuX7SDUkPDbCjBFGJG+DKpv7NMwU4TvlpsNIJkDZLxEP4p4NoGrsLhwI4/aFI1oxUGesUz3BY18Fm4g4TJ3nRG34Sjj/yWeItLQX8kLezsFfdD/6oqKlmqMiBXzAYMGQslIITXXlRVIKUUiETSiRWglp8h1tXWWMlt0GfclswDhi/5t441/wUCy3iDUzwtT5Kdonz1xIlBARvrXvlvd0oSAtESmNhpPo2LyF3X3NQnmLN5NixsQpLqj4k/1fFGL2JhaZloTbmUat6J2p/qSKLczvZzQ4cGRnJdpa/qxWXnR1IEdAEmumdNyCxQOcbQmjYpTR4HCgHZtqT2dxrEwQap1IjKUqf6H2BTZ2sqfM6kgrMRpOBeY5BFGy7uNhbtQ77JkC0dweMbRLuIkAcr9vHeoOhHsPFksa2LEc7iFKLj5uCrN9NUbk3QSXYEqSLIjO/oP2yl7rIkllqXqXfst7SvaX2WtcBPxd7vGWbUkcQkT6UInKe58HuIB3tvchzM9wdvKDnPSr0xxVC4jXTZeX+Y0N8jMYPiJTKIvgLOOMvSczP4VNDsWHTysRPV001ROmWUTmhi9ErJs0WCY/OgCtpPCsEy4t2H3xtElxx8VqDiUAwZ/oYQMWpnQkdtP+cUY/YNxJ6k/86+0Tl3+AG2092EaerD1dt1OWzvnO5OEBB
 pOPc9eR9
 RXo1gu9+xAcywSwv0jWnBqEdxIaXIgjK1CUE5TUj1naFFZTgeq7pnxb5NWkLlAMUPa+JPhmYlhQ1D3LflNfRu/GX2itmu4b5yBGapLHYY0enfTRVmRxvdV9LqD7MUamTaCFL12Fqp99krcO7+bO4y7HYOIVLTQ1uzY3jTC2QlAw8AXF7kY6b217+ptbbJ9cOV+xLLcap3Qwh1/9IkbdBEYCRMFxmaFxSz25zEO7gzznKAOyRwEFrLGUX0WcsllisdvyZxzp8xAAbwC1EL/F7tgUnlnYLyj/YHp2ckTyfupvRNluac2P6cb9F5beHFl3z3NNYgqHIDitW2R2kUqKrtRCabSkUowNlKe59lrtWgPfPI3hX3etae2N8SAyK5Tz2YpnnylOJULwlRSVjWE/t3uA+aaque2sW/h7tljnEDbx+c9fCfd83LO9oHt9Lu9majMpDIwoI1XOBojVb0NTfXxzRobq06C9rg2a+CcmpIUUEcQ+WOQZi5hTkfa+SgZ0Lp96EvTk/SbzFxoZa+Sa2N10oPF2uOBDvKY+sl/8MThclkUwquIGbCFmp8qHSaXAMye131yU1svXQkmmyAC7Od13UzB6VaOSB5WgLtIKyLVdlN2glZVr8hzpNeYCS28yluEojb
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/08/26 at 11:14am, Harry Yoo (Meta) wrote:
> When a memcg is dying, commit de4660898b7a ("mm: mglru: fix stale batch
> updates after memcg reparenting") made the MGLRU page table walker apply
> its deltas to the first non-dying memcg to make sure they are not lost
> on a child memcg whose memory might have been reparented already.
> 
> This implies that the parent of a dying memcg may have inconsistent
> lrugen->nr_pages[] until the child is reparented. The deltas are applied
> to the parent first, and then the child's folios and nr_pages[] are
> moved to the parent at memcg offlining, so the stats become consistent
> again.
> 
> However, if either 1) MGLRU is turned off or 2) all memory of a zone is
> offlined while the child memcg waits for offlining with its deltas
> already applied to the parent, nr_pages[] stay inconsistent and will
> never recover. This also leads to inconsistent Active/Inactive LRU stats.
> 
> This shows up as a warning in lru_gen_exit_memcg() when freeing the
> child (it triggers even when MGLRU is off) due to a non-zero value
> in lrugen->nr_pages[]:
> 
>   WARNING: mm/vmscan.c:6223 at lru_gen_exit_memcg+0x2e3/0x3c0, CPU#2: kworker/2:0/32
>   Workqueue: cgroup_free css_free_rwork_fn
>   RIP: 0010:lru_gen_exit_memcg+0x2e3/0x3c0
>   Call Trace:
>    <TASK>
>    mem_cgroup_css_free+0xc0/0x190
>    css_free_rwork_fn+0x121/0xfa0
>    process_one_work+0x98b/0x18b0
>    worker_thread+0x4e6/0xdb0
>    kthread+0x314/0x3f0
>    ret_from_fork+0x5dc/0x770
> 
> Fix this by 1) calling lru_gen_reparent_memcg() even when MGLRU is
> turned off, and by 2) walking all zones as pointed out by Sashiko [1].
> 
> When MGLRU is off, its folio lists are already empty and only
> nr_pages[] and the active/inactive LRU stats are affected. This adds
> a slight overhead in the reparenting path when MGLRU is
> disabled at runtime. But let's fix the correctness problem and avoid
> optimizing it prematurely with additional complexity.
> 
> Skip gens with zero nr_pages[] but only after splicing the list, as
> it may still hold folios of another generation. Document that as well
> as it is not immediately obvious.
> 
> Fixes: de4660898b7a ("mm: mglru: fix stale batch updates after memcg reparenting")
> Cc: stable@vger.kernel.org
> Link: https://lore.kernel.org/linux-mm/sashiko-outbox-253315@kernel.org [1]
> Reviewed-by: Qi Zheng <qi.zheng@linux.dev>
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
> ---
> This was found while testing Kairui's MGLRU-FG v8 series. The series did
> not introduce the problem but patch 7 made it much easier to reproduce
> the problem as it exposes a new path (folio_mark_accessed()) to the race.
> ---
> Changes in v3:
> - Call lru_gen_reparent_memcg() also when MGLRU is off instead of
>   adding lru_gen_reparent_size() (Baoquan He, Qi Zheng).
>   - Thanks for voting for a simpler fix! I'm now happy <3
>   - And apologies for causing bit of noise at -rc6.
> - Explain why the !nr_pages check comes after splicing the list (Qi Zheng)
> - Drop tags from Chris Down and Kairui Song as the code has changed,
>   and collect tag from Qi Zheng.
> - Re-tested and confirmed the two cases described in the changelog
>   are resolved.
> - Link to v2: https://patch.msgid.link/20261207-mglru-reparent-fix-v2-1-a8bf706f8b62@kernel.org
> ---
>  mm/memcontrol.c |  2 ++
>  mm/vmscan.c     | 13 ++++++++++---
>  2 files changed, 12 insertions(+), 3 deletions(-)

Reviewed-by: Baoquan He <baoquan.he@linux.dev>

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
> index a44cdbb30569..5fa48a903eed 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -4772,13 +4772,19 @@ static void __lru_gen_reparent_memcg(struct lruvec *child_lruvec, struct lruvec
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
> +		/* nr_pages can be 0 while the list holds folios of another gen */
> +		if (!nr_pages)
> +			continue;
> +
> +		child_lru_active = lru_gen_is_active(child_lruvec, gen) ? LRU_ACTIVE : 0;
> +		parent_lru_active = lru_gen_is_active(parent_lruvec, gen) ? LRU_ACTIVE : 0;
> +
>  		WRITE_ONCE(child_lrugen->nr_pages[gen][type][zone], 0);
>  		WRITE_ONCE(parent_lrugen->nr_pages[gen][type][zone],
>  			   parent_lrugen->nr_pages[gen][type][zone] + nr_pages);
> @@ -4800,7 +4806,8 @@ void lru_gen_reparent_memcg(struct mem_cgroup *memcg, struct mem_cgroup *parent,
>  	child_lruvec = get_lruvec(memcg, nid);
>  	parent_lruvec = get_lruvec(parent, nid);
>  
> -	for_each_managed_zone_pgdat(zone, NODE_DATA(nid), zid, MAX_NR_ZONES - 1)
> +	/* Walk all zones as unmanaged zones may still have nonzero nr_pages[] */
> +	for (zid = 0; zid < MAX_NR_ZONES; zid++)
>  		for (type = 0; type < ANON_AND_FILE; type++)
>  			__lru_gen_reparent_memcg(child_lruvec, parent_lruvec, zid, type);
>  
> 
> ---
> base-commit: 1bf8555f485409fa2e71c110155a355c07664f94
> change-id: 20261207-mglru-reparent-fix-540e69db5580
> 
> Best regards,
> --  
> Cheers,
> Harry / Hyeonggon
> 

