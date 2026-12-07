Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 44591606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 06:20:04 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 64FCF6B05B3; Mon,  7 Dec 2026 01:20:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6280F6B05B5; Mon,  7 Dec 2026 01:20:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 53D176B05B7; Mon,  7 Dec 2026 01:20:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 3441F6B05B3
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 01:20:03 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 9329D1C4332
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 06:20:02 +0000 (UTC)
X-FDA: 85516186644.30.2B99908
Received: from lgeamrelo12.lge.com (lgeamrelo12.lge.com [156.147.23.52])
	by imf03.hostedemail.com (Postfix) with ESMTP id 8FCE320015
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 06:19:59 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=none;
	spf=pass (imf03.hostedemail.com: domain of youngjun.park@lge.com designates 156.147.23.52 as permitted sender) smtp.mailfrom=youngjun.park@lge.com;
	dmarc=pass (policy=none) header.from=lge.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796624400;
	b=1rGBlwoEPSJraCINdOVAHFjh+eDZTgPxVG63qyjtDaK1SSX4SFCJKNnDfubmRtr7FR2NOO
	TjWx7S2hM/kI/282T8Kn5D9AcMoPQZvWB+QGrHhrb/kptndN3T4O793O6VkPPrgob5WWYg
	MXdj0S6grMBluti41wVBx8XvDREKWqA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796624400;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xnPNhMosUfd7zga6Ek7gzoEmqMJvdE/ISMwwrDmgNhs=;
	b=zwqFESyQecd1y9NUsmpzZH+nt3FBN0vxmH0Mw3HAyhtPXdaPRrF3ag+YrkE1C2hcMD3+tD
	I41wIVwiwTYUJCWlN7MBXT4vjNyIJHpznzsSc/3kz8LjaXzlAMPIVLK/Jq58PSRmh1A6vE
	crAEY73hBUZpNLSC6Dzf5oGa7o3YHw4=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=none;
	spf=pass (imf03.hostedemail.com: domain of youngjun.park@lge.com designates 156.147.23.52 as permitted sender) smtp.mailfrom=youngjun.park@lge.com;
	dmarc=pass (policy=none) header.from=lge.com
Received: from unknown (HELO lgeamrelo04.lge.com) (156.147.1.127)
	by 156.147.23.52 with ESMTP; 7 Dec 2026 15:19:56 +0900
X-Original-SENDERIP: 156.147.1.127
X-Original-MAILFROM: youngjun.park@lge.com
Received: from unknown (HELO yjaykim-PowerEdge-T330) (10.177.112.156)
	by 156.147.1.127 with ESMTP; 7 Dec 2026 15:19:56 +0900
X-Original-SENDERIP: 10.177.112.156
X-Original-MAILFROM: youngjun.park@lge.com
Date: Mon, 7 Dec 2026 15:19:56 +0900
From: Youngjun Park <youngjun.park@lge.com>
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
	Johannes Weiner <hannes@cmpxchg.org>, Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Yosry Ahmed <yosry.ahmed@linux.dev>, Lian <lianux.mm@gmail.com>
Subject: Re: [PATCH v12 3/3] mm: swap: add debugfs to set memcg max swap tier
Message-ID: <axZQDBbnxZ4orcnT@yjaykim-PowerEdge-T330>
References: <20261202084826.2131931-1-youngjun.park@lge.com>
 <20261202084826.2131931-4-youngjun.park@lge.com>
 <sashiko-outbox-247385@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-247385@kernel.org>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 8FCE320015
X-Rspam-User:
X-Stat-Signature: kpcfzk1xbn6in7j4ju9kabc6fu95wo5u
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796624399-36885
X-HE-Meta: U2FsdGVkX1/Zg8KhV/XlbhwjwW7piCgczPzBRG5iGXm2H6LkoVUfbRlngX3dcSOPZu2U5egpH2aOqiyqIeXy9+BnPU8p3DjWElxzkSPDaH8u1zs1MGKZYAzfO4gsYAyfZlifCRk9NnOS1eyCdqZfvlYVIv0/AKtZi7SVJFVXQnyHMbI3r17gtmO40JvD0fsXEOyKo0qpuPLoHAEvQu9OJ/PKsE+XRjbgeEfovMuhevKdu3zxoofzUBTlUKNq+7+hRUm/kxjhGVwS9xZtSD3BGFbPQt1y4HnmaaI3KhVgpTembNHbKwhFoCguKhcNEw2VMUx8BWgmlO9ZFGQlhYyMRi+fZqrpK1Q7XCBAtHIG2FLs8Z6IB8JB35AgM3+buHkGXROCcKQqou8Qq7GM5n1JLuMYcX8JhQV7ztQ9yni96kLiFVWLUzozpSCgxRtYgsW76jWJiAXjrx/5prI+zDGLRT9JJjYkEF3pLF2Z8gblB1+a/d9pq+MpuZyraCs8nQIi3UNSxavdbddvZn5QPiYCiMFtDFWeWnR5XCLq5DKD0HA037Hh1nfs+/ON92jhNWBkNvWmwfbjneFDXBJN6Ob9Guy8BYAT1QVMKK5+PFND3bepROWmaWzWhN3V9SsMQgkJ60A/4LStx56Ip1zoq7rt167jkiyfLksZus0xmPK87+xXeZlOgDbj5dsNmeapJgo52YfbiFlXl6uO5wGgA7u8P5ME9sXZp+Sa+ZpnT5sJuZ78zfSEmnNe4WYJoPgGX8cJrabRflDlYirBEA699WTHxLH+TTOmDT6QaGk17qcpwrjxSnp+IhCShpknLzwh5KQCmeR3GoP7UCglWrFBn49lW+K2mLHxWLNm18uZdKb9oZ2/1TbRcbIH0lTF1zyDuU4WBdDIvZ7v8Lxla75KckQkyWCpbqQnWLQNJxkLvbLenvnyY+zm3QD5oadpQ+x44rWGU089/HWvYCxXt5/lYc9
 Pddo9Gz5
 MYU2oEm2v7rUAWt70KZg6zoTPU3tZJ5vDvcotWVTyIBrBF+6K6WJZGPxalLz7D/IAiEvzFopvbfsLvbh/rZugr7crqHbfeKRQbnha9kKvPOniGGJsFj3hs467HHX0dsIhB8nEQRtkeI7kxZa/1yvmZaX85+w7z8OymHHVuqp9OeH+tJt25mlVglGkQWSXrBrMvzgZXCvCf03NWY5oDzNgJBS65O/jWRjIB8n09nApSXp3NlvyC9DNI3S4aCg6sJozGV62fUxYhMNsoKcT7bWE/eI5LAytXNHxhe78E4s0flsc6Qu2Kjt90m1vnk6vjH5XSTPAzs/J9eReukO7y3yCpKl9SArAru3TXstXjyDrQRx1DsPXMnIXPoHB6vyxNW/2B1GGrukk2CGGQ/TZQbzUMu6HzuWMpnNtEE0ysA1R7DwwXfGU+x0A9lrU9YRcAmLcAkoW0mmnAGdxu9KxLM7r/xINryEwVN2bENMe86Fvd/CqAbY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 08:48:45AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [High] mm: swap: tier limits break percpu_swap_cluster and exhaust
>   free clusters
> - [Medium] mm: swap: cgroup_get_e_css() resolves disabled memcg to
>   ancestor
> - [Medium] mm: swap: folio_alloc_swap() ignores memcg tier limit on
>   fallback paths
> - [Low] mm: swap: SWAP_TIER_MAX sentinel collides with valid priority
>   32767
> --

All are valid. somthing are redundant from 2/3 review.

> commit 2d5665a5aba7f63f5075e6bf592fe86a3b0bdc09
> Author: Youngjun Park <youngjun.park@lge.com>
> 
> mm: swap: add debugfs to set memcg max swap tier
> 
> This commit adds /sys/kernel/debug/swap/memcg_tiers to configure a per-memcg
> maximum swap tier (priority) and enforces the effective hierarchical limit in
> swap_memcg_max_tier().
> 
> > diff --git a/mm/swapfile.c b/mm/swapfile.c
> > index d30ee41f82176..6acf177cb2dfc 100644
> > --- a/mm/swapfile.c
> > +++ b/mm/swapfile.c
> [ ... ]
> > @@ -1439,14 +1441,219 @@ static inline short swap_tier(struct swap_info_struct *si)
> [ ... ]
> > +/* Highest swap tier the memcg of @folio may allocate from. */
> > +static short swap_memcg_max_tier(struct folio *folio)
> > +{
> > +	struct mem_cgroup *memcg;
> > +	struct memcg_swap_prio *r;
> > +	short max = SWAP_TIER_MAX;
> > +
> > +	if (mem_cgroup_disabled())
> > +		return max;
> > +
> > +	rcu_read_lock();
> > +	if (list_empty(&memcg_prio_list))
> > +		goto out;
> > +
> > +	for (memcg = folio_memcg(folio); memcg;
> > +	     memcg = parent_mem_cgroup(memcg)) {
> > +		r = memcg_prio_find(mem_cgroup_id(memcg));
> > +		if (!r)
> > +			continue;
> > +		max = min_t(short, max, r->max);
> > +	}
> > +out:
> > +	rcu_read_unlock();
> > +
> > +	return max;
> > +}
> 
> [Severity: High]
> When swap_memcg_max_tier() returns a limit below SWAP_TIER_MAX, how does
> swap allocation interact with percpu_swap_cluster on SWP_SOLIDSTATE
> devices?

Same as the 2/3 report. This is a regression of this series. In v13,
I will use the percpu swap cluster when its device is within the
memcg max tier.

> mm/swapfile.c:swap_alloc_fast() {
>     ...
> 	/* The per-CPU cluster is shared by all memcgs, so skip it if limited. */
> 	if (swap_memcg_max_tier(folio) != SWAP_TIER_MAX)
> 		return false;
>     ...
> }
> 
> Every swap allocation from a limited memcg skips swap_alloc_fast() even if
> percpu_swap_cluster.si[order] already satisfies the tier limit, falling back
> to swap_alloc_slow() -> cluster_alloc_swap_entry().  On SWP_SOLIDSTATE
> devices, cluster_alloc_swap_entry() isolates a fresh free cluster from
> si->free_clusters, allocates one folio, moves the cluster (with 511 free
> slots remaining) to si->frag_clusters[ci->order] in relocate_cluster(), and
> stores the next offset in percpu_swap_cluster.  Because the next allocation
> from the limited memcg skips swap_alloc_fast() again, it abandons that
> cluster and isolates another free cluster, draining all free clusters on the
> device at 1 folio per cluster (0.2% usage for order-0 pages) and causing
> large-folio swap allocations to fail with -E2BIG.
> 
> In addition, alloc_swap_scan_cluster() overwrites
> percpu_swap_cluster.si[order] with the lower-tier device, so subsequent
> allocations on the same CPU from unlimited memcgs pass the check in
> swap_alloc_fast() and allocate from the lower-tier device instead of the
> highest-priority tier.
> 
> > +
> > +static void memcg_prio_free(struct memcg_swap_prio *r)
> > +{
> > +	list_del_rcu(&r->node);
> > +	kfree_rcu(r, rcu);
> > +}
> > +
> > +static int memcg_prio_parse(const char *tok, short *val)
> > +{
> > +	if (!strcmp(tok, "max")) {
> > +		*val = SWAP_TIER_MAX;
> > +		return 0;
> > +	}
> > +
> > +	return kstrtos16(tok, 0, val);
> > +}
> [ ... ]
> > +/* Set (or remove, for SWAP_TIER_MAX) the max tier of memcg @id. */
> > +static int memcg_prio_set(u64 id, short max)
> > +{
> > +	struct memcg_swap_prio *r;
> > +	int ret = 0;
> > +
> > +	mutex_lock(&memcg_prio_lock);
> > +	r = memcg_prio_find(id);
> > +	if (max == SWAP_TIER_MAX) {
> > +		if (r)
> > +			memcg_prio_free(r);
> > +		else
> > +			ret = -ENOENT;
> 
> [Severity: Low]
> Does using SWAP_TIER_MAX (SHRT_MAX, 32767) as the removal sentinel in
> memcg_prio_set() collide with valid swap priority 32767?  Because swapon(2)
> accepts priorities up to SWAP_FLAG_PRIO_MASK (32767) and memcg_prio_parse()
> accepts "32767" via kstrtos16(), writing "<cgroup> 32767" removes the limit
> (or fails with -ENOENT) instead of setting the maximum tier to 32767.
> 
> [ ... ]

Priority 32767 is the highest possible value, so "up to 32767" is
equivalent to no limit, and the behavior is semantically the same.
I will drop the -ENOENT for removing a non-existent entry and document
that 32767 means unlimited.

> > +/*
> > + * "<cgroup path> <max_prio>" sets the limit, "<cgroup path> max" removes it.
> > + * An entry of a removed cgroup is shown as [removed:<id>] and can only be
> > + * dropped by "<id> max".
> > + */
> > +static ssize_t memcg_prio_write(struct file *file, const char __user *ubuf,
> > +				size_t count, loff_t *ppos)
> > +{
> [ ... ]
> > +	if (*target == '/') {
> > +		cgrp = cgroup_get_from_path(target);
> > +		if (IS_ERR(cgrp)) {
> > +			ret = PTR_ERR(cgrp);
> > +			goto out;
> > +		}
> > +		css = cgroup_get_e_css(cgrp, &memory_cgrp_subsys);
> > +		cgroup_put(cgrp);
> > +		if (!css)
> > +			goto out;
> > +		id = mem_cgroup_id(mem_cgroup_from_css(css));
> > +		css_put(css);
> 
> [Severity: Medium]
> What happens here when the memory controller is not enabled on the target
> cgroup?  cgroup_get_e_css() returns the effective CSS of the nearest
> ancestor with memory enabled (falling back to the root memcg), so id becomes
> the ancestor's cgroup ID and memcg_prio_set() silently modifies or removes
> the ancestor's tier limit.  Similarly, memcg_prio_show() uses
> mem_cgroup_get_from_id(r->id), which also calls cgroup_get_e_css() and will
> print the ancestor's path if memory is disabled on that cgroup.  Checking
> css->cgroup == cgrp (or mem_cgroup_id(memcg) == r->id) would avoid operating
> on an ancestor.
> 
> [ ... ]
Nice catch. I will reject the cgroup if css->cgroup != cgrp 
set an error code when css is NULL, and apply the same check in
memcg_prio_show().

> > @@ -1495,7 +1702,7 @@ static void swap_alloc_slow(struct folio *folio)
> >  	spin_lock(&swap_avail_lock);
> >  start_over:
> >  	plist_for_each_entry_safe(si, next, &swap_avail_head, avail_list) {
> > -		/* Skip tiers above the memcg limit. */
> > +		/* Skip tiers (priorities) above the memcg limit. */
> >  		if (swap_tier(si) > max)
> >  			continue;
> 
> [Severity: Medium]
> When all swap devices at or below a memcg's max tier are full (or none exist)
> while a higher-tier device still has free space, does folio_alloc_swap()
> handle the failure paths in a tier-aware way?
> 
> mm/swapfile.c:folio_alloc_swap() {
>     ...
> 	if (!order && unlikely(!folio_test_swapcache(folio))) {
> 		if (swap_sync_discard())
> 			goto again;
> 	}
>     ...
> failed:
> 	if (get_nr_swap_pages() <= 0)
> 		return -ENOSPC;
> 	if (mem_cgroup_get_folio_swap_margin(folio) <= 0)
> 		return -ENOMEM;
> 
> 	return order ? -E2BIG : -ENOMEM;
> }
> 
> For large folios (order > 0), get_nr_swap_pages() is still positive because
> of the higher-tier device, so folio_alloc_swap() returns -E2BIG and causes
> shrink_folio_list() to split every large folio in the limited memcg even
> though order-0 swap allocation cannot use the higher tier either.  For
> order-0 folios, swap_sync_discard() discards pending clusters on any device
> in swap_active_head without checking the folio's tier limit, looping back to
> again until all pending discards on disallowed higher-tier devices are
> drained.

Same as the 2/3 report. In v13 I will fix.


> Sashiko AI review · https://sashiko.dev/#/patchset/20261202084826.2131931-1-youngjun.park@lge.com?part=3

