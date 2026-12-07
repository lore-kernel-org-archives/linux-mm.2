Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D7D9D606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 22:12:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B1YQIu6g
Received: by kanga.kvack.org (Postfix)
	id D483C6B05BA; Mon,  7 Dec 2026 17:12:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D1F1C6B05BB; Mon,  7 Dec 2026 17:12:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C34AE6B05BC; Mon,  7 Dec 2026 17:12:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 916A96B05BA
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:12:38 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 1BAD81A0A13
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 22:12:38 +0000 (UTC)
X-FDA: 85518587196.18.DF8647D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id 5A709180014
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 22:12:36 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=B1YQIu6g;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796681556;
	b=mvKR4fM/SGl7Ub6Hst9rxziAguEE8Tkpkqz8XwYc3ENRe099O5AVAfIrNuvhASUe0hgrm+
	A8+B63fu9JuASaB6eJPpW31ZIoPm/lALzsTxoi/ggM3+uOIq5EG7T+y2XyzHeDbTeIXhwz
	XywQqKpffv12Wnezj2gpScp+pyEk2Vs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796681556;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3N8/AxAmSRyhS6KaZMWx5jKoOX/4VYRPb2Jk2GLv2As=;
	b=nI+Ip6/bLx6mk1SK54ird77uWIlGBz1FNeC3G117uTAaP2ggOjwUE1RdNjDezDgC/jqAZw
	7wdD1rwyZKEeeEFxeom8erj6Dm5aqGadB2OfLdxE8+bWfp/KFAfa+97cnpyFb3rKSw7C6V
	KwgKpQpdoE4X41kTcnSD6yECmHV3TDs=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=B1YQIu6g;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7F71142AC5;
	Mon,  7 Dec 2026 22:12:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEF8C1F00936;
	Mon,  7 Dec 2026 22:12:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796681555;
	bh=3N8/AxAmSRyhS6KaZMWx5jKoOX/4VYRPb2Jk2GLv2As=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=B1YQIu6gwE9MLbsyP2SvTSF1sTqppwgVsIMx3K0kG35WUQpYnjtaqGVoeHi6h3DDD
	 iLYuRpAxoOo/MtmQa745byIYO5jlcG2pFPi0HWUv7nd1yllcDwjL5x5A47IGExW4Y5
	 HSj4jxGBiJiGVFTEKNWoG+vTSq0e1e/2L1ym3FeMJswSU4ks5r06z+7B21oWzLrmKU
	 ff50e4KTI2kVIkBHqDz/uCp4ydzXsYNJUIpqCDXRRQN5YLFIUNL8wWEFe0XdweSbFS
	 otZx0l5AQbKapIhPIqvNu0Z3XOgM/01DTGlW6oBHazyEq0A3s6stMgVfJzfrF10S/r
	 A3/ZydkE1mm1w==
Date: Mon, 7 Dec 2026 22:12:33 +0000
From: Harry Yoo <harry@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>, 
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>
Cc: kernel-team@meta.com, linux-mm@kvack.org, cgroups@vger.kernel.org, 
	stable@vger.kernel.org, Chris Down <chris@chrisdown.name>
Subject: Re: [PATCH mm-hotfixes v2] mm: memcg: always move nr_pages on
 reparenting for all zones
Message-ID: <axctWWujs0DKWQF4@thinkstation>
References: <20261207-mglru-reparent-fix-v2-1-a8bf706f8b62@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207-mglru-reparent-fix-v2-1-a8bf706f8b62@kernel.org>
X-Stat-Signature: qryjcmbg4xgizb4t1c7oxuyguyn1arky
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 5A709180014
X-HE-Tag: 1796681556-195567
X-HE-Meta: U2FsdGVkX1+C+p48bHw3EQmhBeUIo83yxp9OKNabJj126cIh9OCo8UFa8kJvGepaiT2YT5AhCjpfRqUMKaWbOF9NOIPlAtx+OW2UJKdQY45xBYhqLyYUhF4dmOT6c2KPXIRFgtAL/nqEb2nXuRpAe+2KMgvXpLo80AfekmBFCFlW+Q/Htgm0DJGimDu0WioK95flYBmHQc7r5uRUGh8QMw9lj43qT7ITRjOSfN1hVZz4tWeuulKSIrw7Bie+IbA+UxKWeCmja+NTAte4SX2KB7RU24uAjZ6HWhsrmgEH+vlh44UnRDy488COGl2Zl2KANQgg6mChITybJNK1dYzOojSM5xz1S760FL7Hr38lqNNNmQaFXzZiZkWcUSpOO0v8Rg9yEQvr6xwaaiJhMUZ0eb6ssR30yt/tRxnKwVTeuWAsGiR3Rr5LgdJyP3hyLteplUyms5G/zZNRZ4nnOJ6xZU/KFetLb5rpCxvdFvvgalbTq1jeMhSvoQZaRddIgFj+fG8spXb1NBrRf8wYJPcbim4MsS/5Ein1XcfF+n+WyXJgrM3kq+2hsIW+nCd96Xn0p+I/1MialZy5FpIKqbNli3sk6evYAnLNXA9duLx3jhEiaWdqEKH7X73PPmsfUGb2bTJJJkHDRWOSjZ1NLrflJJQMpTqxLl47Wy4XEIo4Mglbc/1JQH66mk1L3niIo87ElKcdUBTUCN4mzvPBkAyLzae7wrsvnPOCqkgXQdiFG5j70go5wgPh/23lQ2TLP0WxMTO8AY8xdEhNI0URkZlvjZwJIa1mZb8TFWeg5l61Zpi2fNPgPFSE2kDZaBvM1Uuw/+xthuZ23g+p2qGtvymzfcMGhM4U8ztE5PBbyLhvkXb2fV5H8Gx6n3CMp1K2gFVI3581eNjnKF6trnQTWK5xehYDg4gHAhiVss8gP+pwnPhby2ApzRePxTtmZ32u6/jwmDKzEJZXuIW9WNs61/d
 Tgy+hHCX
 GI2530OdzAIWl7fy154zaQPqv0kk3ZLTTZgE5xelepSI3j/aGAFlJfRWrEP//Lev7AWqLOXe+URwLfnktXRpdtmVbJzg/SkuQgS5FaJqQxhWmIMCV+LWyAHie3v/uJ7BVgTaekRv0WG6jM1H/AJEn/OROM4TQDIaa2nz8S25CWNhCoK19Tk3w3UgnjgqTf6GRZH577VMUPz4kD3pdx9v3vSNXmfSUh+bIJEZqUM6Urs0ITjaZEnP8gQwSU//zd6qhkgDhf7nzVa6ECyVjPzjc9p9FwJWRC8FCfJX3VkAA3FIIX7EKWNXwAFSOTG7C2bmbCt5jBQKmR8eXMNi7w9g+ZL6aTGR1pQnP4Oaric3RfVhtm2Aj9N/n0LmIvJRLYBEbiNbdpH73yzvgWQqfDNsnU31Zbkm9p1WO47gwVYZ4tKs/L2KGBGE9OSF4QjHDUAxcngrkrJrn1YJZFO/qCtJgSeY/zCXuq5MSE00AdwGTmA5NymXUrmygugutjgG8Ryf2BldHDxXi9JIfH/GfgFWr1jsPQhqhDIqXbZ/Mq4uerkaefgep7rXHWJcTopgHqW6CJOc6504W0j9JgVJwAZGtYQ9vDJAFVt9yoey1GueJh/UfxvulA3TMBP92q2ijDDy7H/G1QtRnIBW4pN9Vmpnr/F6OAw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 09:07:25PM +0000, Harry Yoo (Meta) wrote:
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
> Split __lru_gen_reparent_memcg() into __lru_gen_reparent_folios() and
> __lru_gen_reparent_size(), and add lru_gen_reparent_size() to move only
> the sizes. Move nr_pages[] during reparenting even when MGLRU is turned
> off at runtime.
> 
> As pointed out by Sashiko [1], walk all zones (not just managed ones)
> during reparenting. This means __lru_gen_reparent_folios() will now go
> through all zones, but the reparenting path should not be frequent
> enough for that to matter in practice.
> 
> Fixes: de4660898b7a ("mm: mglru: fix stale batch updates after memcg reparenting")
> Cc: stable@vger.kernel.org
> Link: https://lore.kernel.org/linux-mm/sashiko-outbox-253315@kernel.org [1]
> Reviewed-by: Chris Down <chris@chrisdown.name>
> Tested-by: Chris Down <chris@chrisdown.name>
> Acked-by: Kairui Song <kasong@tencent.com>
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
> ---
> This was found while testing Kairui's MGLRU-FG v8 series. The series did
> not introduce the problem but patch 7 made it much easier to reproduce
> the problem as it exposes a new path (folio_mark_accessed()) to the race.
> ---
>
> Changes in v2:
> - Skip gens with zero nr_pages in __lru_gen_reparent_size() (Qi Zheng)
> - Walk all zones instead of managed ones only when moving nr_pages[] (Sashiko)
>   - I was able to reproduce the issue (quite artificially by inserting
>     delays) without disabling MGLRU and confirmed it's fixed by this patch.
> - Collect tags (Chris Down, Kairui Song)
> - Link to v1: https://patch.msgid.link/20261207-mglru-reparent-fix-v1-1-b089a00a960b@kernel.org

Now Sashiko looks happy, good.

I'm bit less happy because I feel like I'm overcomplicating the fix to
optimize things prematurely.

This should do the job.
Or did I finally lose my mind?

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index ec5acc3f8303..5f067a8e7e42 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -313,6 +313,8 @@ static void memcg_reparent_objcgs(struct mem_cgroup *memcg)
 			lru_gen_reparent_memcg(memcg, parent, nid);
 		} else {
 			lru_reparent_memcg(memcg, parent, nid);
+			/* MGLRU may have left nr_pages[] behind */
+			lru_gen_reparent_memcg(memcg, parent, nid);
 		}
 
 		objcg = __memcg_reparent_objcgs(memcg, parent, nid);
diff --git a/mm/vmscan.c b/mm/vmscan.c
index a44cdbb30569..26f05db685c9 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -4772,13 +4772,18 @@ static void __lru_gen_reparent_memcg(struct lruvec *child_lruvec, struct lruvec
 
 	for (gen = 0; gen < MAX_NR_GENS; gen++) {
 		long nr_pages = child_lrugen->nr_pages[gen][type][zone];
-		int child_lru_active = lru_gen_is_active(child_lruvec, gen) ? LRU_ACTIVE : 0;
-		int parent_lru_active = lru_gen_is_active(parent_lruvec, gen) ? LRU_ACTIVE : 0;
+		int child_lru_active, parent_lru_active;
 
 		/* Assuming that child pages are colder than parent pages */
 		list_splice_tail_init(&child_lrugen->folios[gen][type][zone],
 				      &parent_lrugen->folios[gen][type][zone]);
 
+		if (!nr_pages)
+			continue;
+
+		child_lru_active = lru_gen_is_active(child_lruvec, gen) ? LRU_ACTIVE : 0;
+		parent_lru_active = lru_gen_is_active(parent_lruvec, gen) ? LRU_ACTIVE : 0;
+
 		WRITE_ONCE(child_lrugen->nr_pages[gen][type][zone], 0);
 		WRITE_ONCE(parent_lrugen->nr_pages[gen][type][zone],
 			   parent_lrugen->nr_pages[gen][type][zone] + nr_pages);
@@ -4800,7 +4805,7 @@ void lru_gen_reparent_memcg(struct mem_cgroup *memcg, struct mem_cgroup *parent,
 	child_lruvec = get_lruvec(memcg, nid);
 	parent_lruvec = get_lruvec(parent, nid);
 
-	for_each_managed_zone_pgdat(zone, NODE_DATA(nid), zid, MAX_NR_ZONES - 1)
+	for (zid = 0; zid < MAX_NR_ZONES; zid++)
 		for (type = 0; type < ANON_AND_FILE; type++)
 			__lru_gen_reparent_memcg(child_lruvec, parent_lruvec, zid, type);


-- 
Cheers,
Harry / Hyeonggon

