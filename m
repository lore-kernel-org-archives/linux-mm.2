Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1F0D2606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 18:32:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eSaXVsMj
Received: by kanga.kvack.org (Postfix)
	id 430FB6B05B0; Mon,  7 Dec 2026 13:32:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 407326B05B2; Mon,  7 Dec 2026 13:32:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 344BB6B05BF; Mon,  7 Dec 2026 13:32:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 165436B05B0
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:32:28 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 17D75A8733
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 18:32:27 +0000 (UTC)
X-FDA: 85518032334.01.D9FD0C5
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf11.hostedemail.com (Postfix) with ESMTP id 646C740009
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 18:32:25 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eSaXVsMj;
	spf=pass (imf11.hostedemail.com: domain of yosry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796668345;
	b=PeexQ+MZnmRPDgily0pXMQAr0diPkpKdXQfSicCDa42EKasTHcYwfARTkLqsUdeGdZGsr6
	LAQ1NZkab2NC4BQecK1HuuWvMCAXsNy2bj6AYn2gjb7D+IQHkl16UKn03vDNgCtngMDYIN
	Ioh9nCIY0uWqT/Rein98tYCG8p2xPyY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796668345;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=azn27XOkKXZRE684bmtJdpJRa6NJICSOZ8hPMgt3RgA=;
	b=hu2+AWrSwRkfB6nBzaaoneYsXSLLyWoLOCYrs7YAYCMCFUh9iAx6UgBQl53uyNj8FUF96O
	mAFWB6gsaL3vsMYR7Jo90oMM2X8BJjsfiSPi8ajylqQHO0/E2jiZOTnsmiw408uuwZSDti
	iC+rCgwADQqxnGimr/XWJxY8yaL2TEg=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eSaXVsMj;
	spf=pass (imf11.hostedemail.com: domain of yosry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DB7B761B54;
	Mon,  7 Dec 2026 18:32:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24CA51F0093B;
	Mon,  7 Dec 2026 18:32:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796668344;
	bh=azn27XOkKXZRE684bmtJdpJRa6NJICSOZ8hPMgt3RgA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=eSaXVsMjHbNSY+mcJ85hmNXDOrQmGG4bWYYXdn1oqswFdiiKLm5bZaqqyjEJfHAa1
	 4arPjVBSWTaL2yACsYdm/5aALjWWWgghs6d6gTLdUtLPrL0RhzpsEiSQtksss9NTvU
	 SwZ3PQhArAhRnF2xCd1jaSZioA7VlbnDjVGaq0zwHttPF9Uo8EUkXwkdrdQmpRRZq9
	 3j24qm/4Yk0vrMiw6eZHFRTNMXjPrL+1gMtaoRM/q5Eb/SlFfz4k+3iyVScBGMpmxV
	 0DQVzcHGW8lrj0/3qP1zKxijW616VueX3XWKjD3TLZ8ofqOo37pWIHOPf2nBI/vgCR
	 5Ir5jVGG4jghw==
Date: Mon, 7 Dec 2026 18:32:22 +0000
From: Yosry Ahmed <yosry@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>, 
	hannes@cmpxchg.org, nphamcs@gmail.com, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, rientjes@google.com, 
	willy@infradead.org, senozhatsky@chromium.org
Subject: Re: [PATCH v5 5/9] mm: zswap: Store the folio's node id in the
 zswap_entry.
Message-ID: <axb7o1aDp4TF2JvF@google.com>
References: <20261201053711.8090-1-kanchanapsridhar2026@gmail.com>
 <20261201053711.8090-6-kanchanapsridhar2026@gmail.com>
 <sashiko-outbox-244913@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-244913@kernel.org>
X-Stat-Signature: 3gnfaydd8iggmi39cjfyd7synek9s7wa
X-Rspam-User:
X-Rspamd-Queue-Id: 646C740009
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796668345-285478
X-HE-Meta: U2FsdGVkX1+brFMwIhn+q23HpJbY28A48PFX8/KiKS5czVkDInAf/o5rdjOU3D0NDfzR1hbsTNDbAIw3/vbnFmOxrsGZ5bMomPel/2Ws3hkAsr9aL8ik5ewPpnX6i03g+kgxCxDU+Fhxr71WpR6D3Kf/W7S70BeYosXS0/q2LZBgMMhZT6g4ZyI0a2dbIzqXbszI6Qhpp/3Zk8TJl/wUdXKwVm3GxhgRn7EIQfbcFirgB82e19meV2+x1gWYf7GnU8kk4NQKQEbgNS7n+K9oLeE0izck7HK+6P7VaGa/2VRkkaTcgUbOkv1rabtxDc9ShSOB7148wr629mYetBHdJ/ldH7RL8iSd+yXi6cBMlOhvxllQo7Vn9oS0bb61pCEJ5usMRJURvNVdBbetkyCDZ+dI1uaXqaqLhYVS5Le5zC3UllnzxGh5oMLWP5k89FD+G1dV6G/Fbf3hbxxpp78nxYAl3WC0ByI9TWV6yjAMMtG5m1sJulpQoyHOGch+EMXj41ZxMTvVqFDrVIHDsUz5kOukEHW3oH+ITt8/9d4ZU7M33TNH+WBlP7ASCOlrFZFDl0oLObTsrqT665/WKB0RqAFYCaC56ex3rAypRf1uIave/R1QYBcU5nBF3yI+V13lN41nraftN+CFM/2aXN6oKkpuiv9rcnyUofFH/SKSa7dqNkjalKMFnoj0rfVghJ0RBkm9TCplVYbbUufp4Cqnzc9HmV1e1pDRTAu3VS1xGUnivqlWAkvpqtr2m9BxxFC+TK3VoKN8SlsxNaP9eKD6vkvlY6zQs7xbA5gJO6BZkMGLuqI8KngqaOxrkFli0JMu5L6Or+r7tqR+HQePxI8dddKSPV2szsFSZgi7RF+PYtEKHOCMZAsIV+V4lqHQGY77nPw3eRygXwnyIRXD3rN1UMwEVigd4w9WLjUha7jcbWHeGrAaQsYVxhpaLgwh6dDXlwVDsXJLM2SpFA5Bg3t
 MfeQZo0x
 gxOMdo6/dxJBYvfw7N2OvhtA2665HbWDFhLj6uSieVlfp3ZWYbXUAsZrVjEp9074RLriRCKh1ChpKuTp0n5mKB0BeCqPoSW4q4UL8MJS/Aq2efl+kW8mUX0pe0cYaxPh90gS32o3S+jceTObGU4uizez+gBBFNdtecLqUCZJfpnt/dNVlcXeE1ya3R1F4HEWMlWy/DGgCF/9zuEQzt+Qw7jVLR0fcVBo16AIBncAhsj/x3F4j9z5PiRqyUOuiMF0w5Hbc2dAKmZUMsM6Upb0o2hce3TDwEuqb4eM/G7Jl4PvYCzjJ7HOMLKNTWTp13XBE35kvOBApl/hksWO4wS8l89R0+WJSdsGJYDucSibwSih1oEOndCDBGXJobsokVKreE0szt+rz/EicxjvlHlrDAR/9AyEB8gm7KHDfFkyUPruyqF0Jknzty59y4192uP2tOsqFtQVCxsCATeZBrW9hWYqeoDgV3qvo0d40ijcY7FWL97GMljt/gk648y8TliVcrPHMitBEuofVJisM3GAjRixZf0WCy0GClfj+uqvX2GowUlpCxG2Y+osfzFlXfW1ldbpI
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 05:38:35AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm: zswap: shrink_memcg() skips non-N_NORMAL_MEMORY nodes in
>   zswap_list_lru
> --
> 
> commit 3dca6b735f1c7e1dee1dc2d9901ad7cbacbdefc6
> Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
> 
> mm: zswap: Store the folio's node id in the zswap_entry.
> 
> This commit stores the folio's NUMA node ID in struct zswap_entry for
> list_lru indexing and makes zswap_entry slab allocations node-agnostic.
> 
> > diff --git a/mm/zswap.c b/mm/zswap.c
> > index 9ee20b576eff8..cdca497ef8dbb 100644
> > --- a/mm/zswap.c
> > +++ b/mm/zswap.c
> [ ... ]
> > @@ -680,14 +685,8 @@ static int zswap_enabled_param_set(const char *val,
> >  * lru functions
> >  **********************************/
> >  
> > -static inline int entry_to_nid(struct zswap_entry *entry)
> > -{
> > -	return page_to_nid(virt_to_page(entry));
> > -}
> > -
> >  static void zswap_lru_add(struct zswap_entry *entry)
> >  {
> > -	int nid = entry_to_nid(entry);
> >  	struct mem_cgroup *memcg;
> >  
> >  	/*
> > @@ -704,19 +703,18 @@ static void zswap_lru_add(struct zswap_entry *entry)
> >  	rcu_read_lock();
> >  	memcg = obj_cgroup_memcg(entry->objcg);
> >  	/* will always succeed */
> > -	list_lru_add(&zswap_list_lru, &entry->lru, nid, memcg);
> > +	list_lru_add(&zswap_list_lru, &entry->lru, entry->nid, memcg);
> >  	rcu_read_unlock();
> >  }
> [ ... ]
> > @@ -1537,9 +1536,10 @@ static bool zswap_store_page(struct folio *folio, long index,
> >  {
> >  	swp_entry_t page_swpentry = folio_swap_entry(folio, index);
> >  	struct zswap_entry *entry, *old;
> > +	int nid = folio_nid(folio);
> >  
> >  	/* allocate entry */
> > -	entry = zswap_entry_cache_alloc(GFP_KERNEL, folio_nid(folio));
> > +	entry = zswap_entry_cache_alloc(GFP_KERNEL);
> >  	if (!entry) {
> >  		zswap_reject_kmemcache_fail++;
> >  		return false;
> > @@ -1554,6 +1554,7 @@ static bool zswap_store_page(struct folio *folio, long index,
> >  	 * to an unrelated live pool.
> >  	 */
> >  	entry->pool_idx = pool->idx;
> > +	entry->nid = nid;
> 
> [Severity: Medium]
> Can shrink_memcg() miss zswap entries queued on nodes without normal
> memory?
> 
> Previously, entry_to_nid() derived the list_lru node ID from the
> GFP_KERNEL slab page backing struct zswap_entry, so entries were always
> queued on a node in N_NORMAL_MEMORY.  Now entry->nid is set to
> folio_nid(folio), which for movable user folios can be a node in N_MEMORY
> that has only ZONE_MOVABLE (such as a CXL memory-tier node or hotplugged
> movable node) and is not in N_NORMAL_MEMORY.
> 
> However, shrink_memcg() only walks N_NORMAL_MEMORY nodes:
> 
> mm/zswap.c:shrink_memcg() {
>     ...
> 	for_each_node_state(nid, N_NORMAL_MEMORY) {
> 		unsigned long nr_to_walk = SWAP_CLUSTER_MAX;
> 
> 		shrunk += list_lru_walk_one(&zswap_list_lru, nid, memcg,
> 					    &shrink_memcg_cb, &ctl, &nr_to_walk);
> 		scanned += SWAP_CLUSTER_MAX - nr_to_walk;
> 	}
>     ...
> }
> 
> As a result, both per-memcg and global zswap pool limit reclaim in
> shrink_memcg() will skip entries originating from non-N_NORMAL_MEMORY
> nodes.  Should shrink_memcg() iterate over N_MEMORY instead?

Can you please look into this and insert a patch before this one to fix
it if needed?

