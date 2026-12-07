Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3C2FF606A31F
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 05:43:15 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 512996B05B1; Mon,  7 Dec 2026 00:43:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4C2056B05B2; Mon,  7 Dec 2026 00:43:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3D7366B05B3; Mon,  7 Dec 2026 00:43:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 159DA6B05B1
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 00:43:14 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 9020240920
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 05:43:13 +0000 (UTC)
X-FDA: 85516093866.06.A5F8DB2
Received: from lgeamrelo12.lge.com (lgeamrelo12.lge.com [156.147.23.52])
	by imf17.hostedemail.com (Postfix) with ESMTP id 18FF740007
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 05:43:10 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=none;
	spf=pass (imf17.hostedemail.com: domain of youngjun.park@lge.com designates 156.147.23.52 as permitted sender) smtp.mailfrom=youngjun.park@lge.com;
	dmarc=pass (policy=none) header.from=lge.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796622191;
	b=t+X9dBztdzkGf6B3kXHiiQz7Euy8KiV9r36Sz6BAn2/Q0rMRwAODzHLlWatjmGKTgCJC0S
	y/XsNgMtDpoe85MP3jUzs0lFCIExLUkQB9OQmHU++dtfh7rpZAP+N4PyPUbqDfpwcMhQe/
	nDTbExUS0K+1zg18xGODdVAf5pTQvAc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796622191;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=NyprY0yuCG/5++C97y8TzTw5Cl4jrSuiS90MaN2xJMY=;
	b=nQStBYHsY5I5Cq1AuaKQ/wzoKuqHooab1u7aT6bjsa+OC8DAXpi/9lkYGNiPu0nFdSmwHU
	mjx432NbwieGSX88Cv1UU0nu1dHNvGakbIOQ9nrLz3vYbR715GhlFidJF2ss1JFsMMJ3YV
	pvdefTXaDfRmiiO+eRRs0GBjISY+i2E=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=none;
	spf=pass (imf17.hostedemail.com: domain of youngjun.park@lge.com designates 156.147.23.52 as permitted sender) smtp.mailfrom=youngjun.park@lge.com;
	dmarc=pass (policy=none) header.from=lge.com
Received: from unknown (HELO lgemrelse7q.lge.com) (156.147.1.151)
	by 156.147.23.52 with ESMTP; 7 Dec 2026 14:43:07 +0900
X-Original-SENDERIP: 156.147.1.151
X-Original-MAILFROM: youngjun.park@lge.com
Received: from unknown (HELO yjaykim-PowerEdge-T330) (10.177.112.156)
	by 156.147.1.151 with ESMTP; 7 Dec 2026 14:43:07 +0900
X-Original-SENDERIP: 10.177.112.156
X-Original-MAILFROM: youngjun.park@lge.com
Date: Mon, 7 Dec 2026 14:43:07 +0900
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
Subject: Re: [PATCH v12 2/3] mm: swap: skip swap tiers above the memcg max
 tier
Message-ID: <axZHaxt6P6iM23vw@yjaykim-PowerEdge-T330>
References: <20261202084826.2131931-1-youngjun.park@lge.com>
 <20261202084826.2131931-3-youngjun.park@lge.com>
 <sashiko-outbox-247384@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-247384@kernel.org>
X-Stat-Signature: ywkjt9pmudhyxrqdsymrz3zaga4t6xbw
X-Rspam-User:
X-Rspamd-Queue-Id: 18FF740007
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796622190-506533
X-HE-Meta: U2FsdGVkX19vr02kaWx1DEXJJaJZ/UVyn8SMqBqRlWlMV3BS/lrquYnbTphK33IiI+nPiRa/6/MrEhnJqig6l6rMIk9G4G6iXpO2ULiCbukN8kHp4am/jLcWD/PjM1+IyyX2Nd96EJOo0eLnIgruI2qiuxBM7naJSi1SEE+P6Cd8X+AvQC6Dj2w638iJLYxtts1e8QLULTxkFsvgXTD7+yKWPzYV9Xv3JH5coTS7M9A4XrV7oiM3w1oBmOzIUK88TzZ6zkpTlNrLwX8+DAmzhB2v+48zVRIsQPQ19Av5ckDgzRfpiuluQ2gcYResPwBpDj65FDdnWxSwIfxO302mIbIiDxaVEyfP3sDbAhAwjY5Hk+jsxotK/OAANnsXe20gvHSelr1nO+EQ2PLDlzGy7+qDzuJOp55aKfkMNRpomxdmTgioL5Cm1Fv05BgVb+8LASqLofURzfhXn0WSRMuEUlncez9dOQnVcDx9qsYpr2R39H44yLkdz9UjCw/jjkjTMhbJYI3bmrxHm3wA2iWTSQr3YUAkWjuo96SJyeuB7Ns0Iw+BwGGht8whIyoXLKrkUkwnRaP/7T6JkOygTGDpgptsoLOIC4WuHOLufHQuq7I2G9/EscmlJZf5xizede2TVGbTfHvLw+WTTPzThYU5q8+X3tFYRM1DPYWMt2zmhnkL2wznRC07RE9HUDFAqyZAl7m3gEZBCH0CfDZhK1g3rLL2RN5HKYBG8HBhy41LE75Mq8DpZaA5O4QmcJJpRy+74zvbL41tmrQN/LmQgVLQ4USuo9vObN5rai6sH2yTMun9pST2PGvAre9o2LGiRGGHw/SYI2Sr7LMxuOncVX6zYzVZwd8kOtupZdcZGU3wG5vX8a9jwI/o3xenx60mJvybkXnxB7P05WiZCqNTYX5mWcF56FKIIy6q7WJLrkq2U89p7CLlVHUC1/xEsYD6yQhZx9dViFNWhiXv2KDJ1/x
 pT+0XrFg
 jcI0eC6rFOUPgPHToNa23ut8uWdH4JxeHa+SQsxdUYqIRyWUwnndOtb7FdDw/8P5e0Xrjzbkrw9xxjZlU0El1ZzNWfVr07blI2kASAonw77mWA139fl2e3KIapBc3YITI+MOH4cF/A27c9+/Ls/p7FiAUcj4v8g75wUQk2P5QOUTczB8o+OWfg+JeBox5Pd2NWwoxY9IdDTA13+jsB0eTw6DoB/smAfTXycjUhs9lhIMgQiq6n2REomkQoRa6/pnIGa2okbGEmN9ipPRq0M0wNsMcN3+hoCyWQcHy1PXbEBXixxdZr95uWDTifF/01NxcVhClcf2oKJTqn78o3jIiduzqWbb/Qi1Ckrqk3aoUYYQG8XFH6U5z5ub0BJOQMvja6BlvWew4S5PYE/lI6GFBPcSvHBHm59guKwRQ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 08:48:44AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] mm: swap: broken percpu_swap_cluster handling in
>   swap_alloc_fast()
> - [Medium] mm: swap: unfiltered discard and -E2BIG return in
>   folio_alloc_swap()
> --

Thanks, Sashiko. Both findings are valid and will be fixed in v13.


....

> > +/*
> > + * Highest swap tier the memcg of @folio may allocate from. No limit
> > + * can be set yet.
> > + */
> > +static inline short swap_memcg_max_tier(struct folio *folio)
> > +{
> > +	return SWAP_TIER_MAX;
> > +}
> > +
> >  /*
> >   * Fast path try to get swap entries with specified order from current
> >   * CPU's swap entry pool (a cluster).
> > @@ -1456,7 +1465,12 @@ static bool swap_alloc_fast(struct folio *folio)
> >  	 */
> >  	si = this_cpu_read(percpu_swap_cluster.si[order]);
> >  	offset = this_cpu_read(percpu_swap_cluster.offset[order]);
> > -	if (!si || !offset || !get_swap_device_info(si))
> > +	if (!si || !offset)
> > +		return false;
> > +	/* The per-CPU cluster is shared by all memcgs, so skip it if limited. */
> > +	if (swap_memcg_max_tier(folio) != SWAP_TIER_MAX)
> > +		return false;
> > +	if (!get_swap_device_info(si))
> >  		return false;
> 
> [Severity: High]
> Does skipping swap_alloc_fast() whenever swap_memcg_max_tier(folio) !=
> SWAP_TIER_MAX cause every allocation on a SWP_SOLIDSTATE device to isolate
> a new cluster from si->free_clusters while still installing the lower-tier
> cluster into percpu_swap_cluster?
> 
> When swap_alloc_fast() returns false, swap_alloc_slow() calls
> cluster_alloc_swap_entry(si, folio).  On SWP_SOLIDSTATE devices,
> cluster_alloc_swap_entry() does not use si->global_cluster; it jumps to
> new_cluster: and pulls a fresh cluster from si->free_clusters via
> alloc_swap_scan_list() -> alloc_swap_scan_cluster():

This is a regression introduced by this patch. In v13, I will use the
percpu swap cluster when its device is within the memcg max tier
(swap_tier(si) <= max), and fall back to the slow path otherwise.


> mm/swapfile.c:alloc_swap_scan_cluster() {
> 	...
> out:
> 	relocate_cluster(si, ci);
> 	swap_cluster_unlock(ci);
> 	if (si->flags & SWP_SOLIDSTATE) {
> 		this_cpu_write(percpu_swap_cluster.offset[order], next);
> 		this_cpu_write(percpu_swap_cluster.si[order], si);
> 	} else {
> 		si->global_cluster->next[order] = next;
> 	}
> 	return found;
> }
> 
> After allocating a single folio, relocate_cluster() moves the cluster with
> its remaining free slots onto si->frag_clusters[order] and caches the rest
> of the cluster in percpu_swap_cluster.  Because a limited memcg never uses
> swap_alloc_fast(), its next allocation isolates yet another cluster from
> si->free_clusters instead of consuming the remaining 511 slots, draining
> si->free_clusters after 1/512th of the device is used and starving large
> folio allocations.  At the same time, an unlimited memcg running on the
> same CPU passes the check in swap_alloc_fast() and allocates from the
> lower-tier device left in percpu_swap_cluster.
> 
> >  
> >  	ci = swap_cluster_lock(si, offset);
> > @@ -1476,10 +1490,14 @@ static bool swap_alloc_fast(struct folio *folio)
> >  static void swap_alloc_slow(struct folio *folio)
> >  {
> >  	struct swap_info_struct *si, *next;
> > +	short max = swap_memcg_max_tier(folio);
> >  
> >  	spin_lock(&swap_avail_lock);
> >  start_over:
> >  	plist_for_each_entry_safe(si, next, &swap_avail_head, avail_list) {
> > +		/* Skip tiers above the memcg limit. */
> > +		if (swap_tier(si) > max)
> > +			continue;
> >  		/* Rotate the device and switch to a new cluster */
> >  		plist_requeue(&si->avail_list, &swap_avail_head);
> >  		spin_unlock(&swap_avail_lock);
> 
> [Severity: Medium]
> When all swap devices with swap_tier(si) <= max are full while higher-tier
> devices still have free space or pending discards, how does
> folio_alloc_swap() handle the failed allocation?
> mm/swapfile.c:folio_alloc_swap() {
> 	...
> 	if (!order && unlikely(!folio_test_swapcache(folio))) {
> 		if (swap_sync_discard())
> 			goto again;
> 	}
> 	...
> failed:
> 	if (get_nr_swap_pages() <= 0)
> 		return -ENOSPC;
> 	if (mem_cgroup_get_folio_swap_margin(folio) <= 0)
> 		return -ENOMEM;
> 
> 	return order ? -E2BIG : -ENOMEM;
> }
> 
> For a large folio (order > 0), get_nr_swap_pages() is still positive
> because the higher-tier devices have free pages, so folio_alloc_swap()
> returns -E2BIG instead of -ENOMEM and causes shrink_folio_list() and
> shmem_writeout() to split the folio and retry order-0 allocations that
> also cannot use the higher tier.  For order-0 folios, swap_sync_discard()
> walks swap_active_head without checking swap_tier(si) <= max, so it
> synchronously discards clusters on disallowed higher-tier devices and
> loops back to again: even though swap_alloc_slow() will skip those
> devices.
> 

I missed this one. It is also a regression of this series. In v13,
swap_sync_discard() will honor the max tier, and folio_alloc_swap() will
avoid returning -E2BIG when no allowed tier is available

