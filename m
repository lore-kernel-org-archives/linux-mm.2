Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EAA85606A31F
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 14:39:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S74wRkrr
Received: by kanga.kvack.org (Postfix)
	id DE2F86B05B1; Mon,  7 Dec 2026 09:39:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DB9D06B05B2; Mon,  7 Dec 2026 09:39:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CF70F6B05B8; Mon,  7 Dec 2026 09:39:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id A9EC76B05B1
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:39:50 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 3BB9BC0292
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:39:50 +0000 (UTC)
X-FDA: 85517446140.18.F4F9CC7
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf23.hostedemail.com (Postfix) with ESMTP id 91C4A140006
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:39:48 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=S74wRkrr;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796654388;
	b=26AoXMwPJqWxiCCtVYsJ7wwV129dxj/LKltUQ6mNQN1NoAEUHykUftSlyPv/vKvTMBGCiW
	7LPtP/o6dUR3V0PMdYq0St0PiXQeLsp7/cgq5RmULt5Y56Xk7ZIcLPefg/Td7xTbctPZHm
	rUOK+s3UYhR8Nb2OfJEsQItR7SDipd8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796654388;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2kEewkLQ8eLmj07Lx6rRB+94AeV7gEhZBJoMs5O5YdI=;
	b=wm+S8aqHp0U13IrbgmezYmmK46lN1xzWHgy3pejSLc77i9V159Z0K4upN1FD52i+3k6O8G
	hEvvAI3zPweAnQUYtp018NMsjeaxOmxf5jrdbv4oBGCnsOeJMlgMB0kFY6hRgQGlsptabT
	diLeCCxUCZeGH8ji6pUC5WV6BLZDV/c=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=S74wRkrr;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0A31E621BA;
	Mon,  7 Dec 2026 14:39:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47D151F00A11;
	Mon,  7 Dec 2026 14:39:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796654387;
	bh=2kEewkLQ8eLmj07Lx6rRB+94AeV7gEhZBJoMs5O5YdI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=S74wRkrru+Ty3lnII2KxMbva/D6VGvWQhp5sdLRw3XiTHqhNoagIIWrcwXqNkg4UL
	 ai2nE0RfwVkJ+1ev/fmy1OXQHS/Q3ZrqFgJNPFN7pWqhgEmCu40EiyoFTBOETBPuMz
	 3ZlhsOC5P1oIpYuhNeMzcaM5KqjchMTNjw6f1kqhSrop1doe7U1cAjr4dxKpPcX+Q8
	 8KLZjdUr4OZgxJa3ZYX/G6RTWIJNxoJGIK81+3hfvwt3qcDRJ/JpVlQRXr5UCEL17q
	 vcicFGhP6UyNe5Fh0h/RGYFtj/2quVnVi/IhZElj6HXw5+CaFQ22XRG4yA+n/RJ84y
	 1fPBXVVBhac3w==
Date: Mon, 7 Dec 2026 14:39:45 +0000
From: Harry Yoo <harry@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, kernel-team@meta.com, linux-mm@kvack.org, tj@kernel.org, 
	mkoutny@suse.com
Subject: Re: [PATCH mm-hotfixes] mm: memcg: move nr_pages on reparenting even
 when MGLRU is turned off
Message-ID: <axa7lGfnhydarCcg@thinkstation>
References: <20261207-mglru-reparent-fix-v1-1-b089a00a960b@kernel.org>
 <sashiko-outbox-253315@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-253315@kernel.org>
X-Stat-Signature: xwsegb5rm9m8jozo7ybxacc5rbqxok7x
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 91C4A140006
X-HE-Tag: 1796654388-81631
X-HE-Meta: U2FsdGVkX1+fMwzzRNlCyNu5ppQ5t547WNp+myTtFTW/1he/6VtiVtQ2bLDCpR8AyFujJFdhYYyx2dbBmylEKQF8IS3mOuFCRFv30prOpLQ4SyryR7/7wgJlx3sOWOVV5MU5k5EgcDvV/QcG1WOWFfIXduaN7GTk53YsKCenOib8/XNRvPHhi5d4zvw9suUHKoDmPWqf7In61RHmbxRAuhs7yMlOu5CX8LzKeX2p9OjqB+q8NzAmvMl62R0vU1DY6F3bHHnE8QU3VgYpM/LcBRyI9aYYqrqq8D1VnyYi7SIhslnwxLZW87gH3mAU+r/0Du667otYdwfIv/tVJLN3KZ234sUvAfLT9u2oqfjMCxBx68hNXdTT5bc9a9wvPsv/eEbCYotzPtxkB/Eow91E1hCzVaBRmIu8+tkvQ+MFvWzphcxahwaj1ovQAX4Qx/Id+g8jUA5A7pTiOWnGmx/AffWlnvkI/LP1hVLTE3Cib/BbdATWIfwU28k0tvpaOgkD8NU7KRP5TbeXRRbTXWy2o5CVbrjD07lUboLufdDVCd0fnbI2CaGvsgvVniSgq/c+T+P3O+HH8dmzuSinXVwennglEu0/UANDKQkv8vYaD1QZgmksSUEPvfeLLd381td32hq0qlopQpcqrrpDNGNMajLpb4R+mNRmN98IfM7zcY5CD9V1X1jisLUV6nZwlRGyuHnd4mY0ROEvsRcjItCiSeHStZJOiYimHMPZQ9ZS6U7PDW95OxeWlh8e1Mlf2NgaI8YiM1OJRtAytVrlws5+la9Nht1xJuS6RM0sls6f9vZbhFPJzbQJW13Df1NU1UTGWgLN18RHuo1862oUQy1gqjnnxa0klOfwvXGg+K9I0kAQyuBZKwLiM+SEajHFEFCJIvjzxptX2AkJITl8mVPeulOF44xVBqnc71o3jWQ0eU69cEky9+5OuRXGVMVPgtKCHLhzFfegI78zJ6vZG9V
 S/UfgkEH
 h2N3wzzjy/0UQGzGOCF7tBeQPaoCQCMpWL9385sKxNHcQG2W0J/vPRZp9bRgrpOoCsl5gspNRN+YTGsa12GVYRx3wgYJRfEprMJolpGnPLyefdbPtQ56Gyfhork/4SvntI3uIg2DHHHmVbyFv/u40DtWG/PYBtQsdzloaIlj3JX5Jv7oimH38aSdPJC6DKsSHKR2cjqbtHrBIFzTTBlvIU6RK6CjiWvMZJ0a5POSMD7nQ0XDEG4bE9yHdVlZ6YCjbc1Ex76+OwjLRLxhqt6/u+nx+8XkrwHikNeWIbortM5ZFOCxsTd6PC3KD53Q5GGN0Fne9Ev8W3US8/ikkiK0DXcr0ts9vZqLB/8lgMj5POObvFmazqwtF1wAWn/nyVKGL3k+BPaP7FtuWWarYIPMqPenrw0iS/R7UJ3ZOzHESn9rieAefahJJdu5+8PRHB0g0ydJOgVmWjWhqlqp520+NmjWkqC3HnD//nZQYef6vgLpy8BqvsxyKnQWrqQ/ezhpnXYZSkGZETI598//RvaogxkGgJpIJDWcYF/ugxuVe7NfYasoBrx0Z6sBIF2HvuVoWNnWQexqg00cxfV1sHTSrx7TlDQg38FqJiyFzXa0erqKLDP7iPcHzHK3G6F80v4DxlBRo
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 04:58:32AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] mm: lru_gen_reparent_size() skips offlined zones with stale
>   nr_pages

^ This one is already discussed with Qi

> - [Medium] mm: missing zero check in __lru_gen_reparent_size() causes
>   redundant work
> --
> > @@ -4800,9 +4825,12 @@ void lru_gen_reparent_memcg(struct mem_cgroup *memcg, struct mem_cgroup *parent,
> >  	child_lruvec = get_lruvec(memcg, nid);
> >  	parent_lruvec = get_lruvec(parent, nid);
> >  
> > -	for_each_managed_zone_pgdat(zone, NODE_DATA(nid), zid, MAX_NR_ZONES - 1)
> > -		for (type = 0; type < ANON_AND_FILE; type++)
> > -			__lru_gen_reparent_memcg(child_lruvec, parent_lruvec, zid, type);
> > +	for_each_managed_zone_pgdat(zone, NODE_DATA(nid), zid, MAX_NR_ZONES - 1) {
> > +		for (type = 0; type < ANON_AND_FILE; type++) {
> > +			__lru_gen_reparent_folios(child_lruvec, parent_lruvec, zid, type);
> > +			__lru_gen_reparent_size(child_lruvec, parent_lruvec, zid, type);
> > +		}
> > +	}
> 
> [Severity: Medium]
> Can for_each_managed_zone_pgdat() skip an offlined zone that still has
> non-zero deltas in child_lrugen->nr_pages[]?
> 
> offline_pages() drops zone->managed_pages to zero via
> adjust_managed_page_count() without serializing against cgroup_mutex or
> lru_lock, so managed_zone(zone) can become false before reparenting runs:
> 
> CPU0                                  CPU1
> walk_update_folio(F in zone Z)
>   folio gen: old_gen -> new_gen
> child C marked CSS_DYING
> reset_batch_size()
>   applies -nr/+nr to parent P
> MGLRU disabled -> drain_evictable()
>   lru_gen_del_folio(F)
>     child[new_gen][Z] -= nr
>                                       offline_pages(zone Z)
>                                         adjust_managed_page_count()
>                                           zone->managed_pages = 0
> mem_cgroup_css_offline(C)
>   lru_gen_reparent_size(C, P, nid)
>     for_each_managed_zone_pgdat()
>       skips zone Z                    <-- stale +nr/-nr left on C and P
> mem_cgroup_css_free(C)
>   lru_gen_exit_memcg()                <-- VM_WARN_ON_ONCE()
> 
> lru_gen_reparent_memcg() shares the same for_each_managed_zone_pgdat()
> filter when MGLRU stays enabled and offline_pages() migrates F out of Z.
> Because lru_gen_exit_memcg() checks nr_pages[] across all MAX_NR_ZONES,
> skipping Z leaves parent P's stats permanently skewed and still fires the
> VM_WARN_ON_ONCE() on child teardown.
> 
> Iterating 0 .. MAX_NR_ZONES - 1 unconditionally (as reset_batch_size() and
> lru_gen_exit_memcg() do), paired with an if (!nr_pages) continue guard in
> __lru_gen_reparent_size(), would handle offlined zones without touching
> unpopulated ones.

Uh, this is far more unlikely to hit in the real world IMHO :P
But fair enough. Will adjust in v2.

Planning to post v2 ASAP (realistically on Tue. or Wed. this week)

> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261207-mglru-reparent-fix-v1-1-b089a00a960b@kernel.org?part=1

-- 
Cheers,
Harry / Hyeonggon

