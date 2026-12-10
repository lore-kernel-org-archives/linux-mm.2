Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3C1DC606A330
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 14:32:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lnfqO0uM
Received: by kanga.kvack.org (Postfix)
	id 5419C6B0861; Thu, 10 Dec 2026 09:32:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4F1F76B0863; Thu, 10 Dec 2026 09:32:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3E12F6B0864; Thu, 10 Dec 2026 09:32:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 12FE46B0861
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:32:53 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id A213C1A066D
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 14:32:52 +0000 (UTC)
X-FDA: 85528314984.19.38D3D94
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	by imf10.hostedemail.com (Postfix) with ESMTP id C1524C001F
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 14:32:50 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=lnfqO0uM;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf10.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.210.54 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796913170;
	b=28aW++2fNwrijBptJ8xYAYCM0lq9kzyTmfkuXLZZ4GeRu+SlntX2DkXfjp39s0RwDrHNzh
	1dpSgqZxIXzpaLHDcjV+4dbSjTZaTySfULFCfQHrBMRm5DVDMQVj4FlSljQUv124g1SaBr
	yi3iHb1JBy9bW5h7GccvBLJLC1aOyIA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796913170;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jBu++QvhYU0mbMX9CVXlV+20lK4Lf+l9aG30tEmKFbA=;
	b=0a0gpfFTgpqpjlK6xD/+BwTRZHQ0JrTMM/Au54av1M+xgYtvHHffqv69J20nENb+Zixn/4
	eqMtgCpRltcnWEJkLe6w9ZzLOJS51BNrLd6RasdxDZHLun0+xZ7y7mHMneeR/x9RhJGakE
	g86dFNsxZWHMil+rDOFbCgelSVGm5Uc=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=lnfqO0uM;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf10.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.210.54 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-862b98b2e47so886415a34.2
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 06:32:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796913170; x=1797517970; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jBu++QvhYU0mbMX9CVXlV+20lK4Lf+l9aG30tEmKFbA=;
        b=lnfqO0uMjSwuLB5OO6JL89XWm5d5JrzYXBIR/zJX0gsHfqczjYoXp5vqkCSVaVot0x
         2MkgaRC6qeSa9Ukl7OBWytx4sNIc6GUqfvquJdik4D/nQmHOPZPLjVDTYAs3+CKG/vYH
         Iu24uyz6JaXY2IP0NDM8HS1EINrNTcweC9ASkZDcl4qCSrMa/uTm0hMeY2wl3fqMqJ5F
         aBX31GW+YcN415RBn/pJdBNlwqTGQES90mhbXAj4mBf73Rqf6olWgw0K7skgIIaerLdR
         aByC5VeTxL2bY67/R6e/kxBPd2rrNl3QAhtSz3MQFn6IiLumxWoAuIHo8jIguRuNfFGD
         rC9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796913170; x=1797517970;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jBu++QvhYU0mbMX9CVXlV+20lK4Lf+l9aG30tEmKFbA=;
        b=hvXcGX9byDgJS0n9e4zmAzIPpFq2SvZDIxjdQqr6ERB3v3eTkzbY1h1/io99IOWCmD
         DfOGfA3qb1mH3SFFXeyAHlVK+2kIsXfuvVXoYrdkBtarUNn7pq4c5MtAseUu9yE24g72
         SyVEbE/NNnz+2hs6jxuBA08dTsBtGqMImIuXyzGdYGo5YbBM/L+Xn7pyYMaK2Xp/Jyqa
         tkGjiP6Y6RR8iu6QEml4P2JJsfOMlBfuh/XHL3x++0+jzMNXt11oNBP7oPcP0YckRpDY
         iWwlWjMleNUxMeFkuVyabuUn/aRytcSAIZDyLodPYVjy9riLlELDVMQlUBw/oi+DzQVJ
         4LIg==
X-Forwarded-Encrypted: i=1; AL+hErEGtcNjZE81n96HbTN9SCX+o4FyQ1f9Pd2qbjaZ/d6aX+d2LbRA6FkALWuw/H0LlkNFDT5gbIlmug==@kvack.org
X-Gm-Message-State: APuU4Z+RWbkDVMbvoj3ug0Ge/sQamtVvULf4T4Pe8iBR8hOfk/psd6Dy
	idtAsAEKW31VR6lKIvbl3+ZbXix1Qk1FL7sYbtcSIZNmxyHWC4a+vJWu
X-Gm-Gg: AZFdTZcA6KyQxFqIWQEbHiGy6I5cGepwjPvBT1xCWv3N03Gu3MXfvuWSG9gkKCBkdX+
	wcvMBvFuWROrzZ4yQeX0ZxfCVve1HA4Fe89V+2p2vBDFt+n+HipoXh/REjpZHotImRiTRtZZQpF
	vaMYgDLx/P14zn8FgBglmLmbznnbqG2R3tgxcjAyt9B93Xa799R39vTlTSSuoapcu5lbzoZiW4i
	W0x6O0c6NSR0LT1YLw9luvSMUEgjb3lt1Lvf5HlJP9ewayHhPHqGbcQmNXDcD1f8PyReAJOsf+4
	IBifqdJV8owI+azCgtdX/F/9cveXOuute6Q/cSu/q0o07MUMqumljwL80EDWDssU8/s8UFl/WqZ
	2iyYBJvn7f9fn9KLPyOZB2IRWW+S7xI0bj2beNHMTlFjMJLLSzRoybYhgVcQHHTrMsfbb8R/Y5h
	e1Kj90s4wDbRtWbAOePgjtRutdd5sypUX+jq6f+IfY+4F3tTr0JDyLDF85jkgZJo0ZIQsRW3GA9
	n7HTTVkoW+Gx3W5ReEU43eyN4lq3QGGxoLpc4ytgnij+D49XFRGQU565EKK5WWuQxn1fbj30PUi
	nRC1qTDjhN8XvFqpZvJC+J+n0iQCLB7/q0kwLkRd+iSWv701NCgPYdVs0Gk5
X-Received: by 2002:a05:6830:4388:b0:81e:b1d2:95f with SMTP id 46e09a7af769-8643c44f163mr4217504a34.28.1796913169482;
        Thu, 10 Dec 2026 06:32:49 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:58::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d969a02sm5611665a34.16.2026.12.10.06.32.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:32:49 -0800 (PST)
Date: Thu, 10 Dec 2026 06:32:48 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: "Huang, Ying" <ying.huang@linux.alibaba.com>
Cc: sashiko-reviews@lists.linux.dev, Johannes Weiner <hannes@cmpxchg.org>, 
	Dave Hansen <dave.hansen@linux.intel.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Michal Hocko <mhocko@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Qi Zheng <qi.zheng@linux.dev>, David Hildenbrand <david@kernel.org>, 
	Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>, Rakie Kim <rakie.kim@sk.com>, 
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, linux-mm@kvack.org, 
	kernel-team@meta.com
Subject: Re: [PATCH v2] mm/vmscan: don't demote in memcg limit reclaim while
 the node has room
Message-ID: <20261210133942.3155944-14-joshua.hahnjy@gmail.com>
References: <20261207085435.4189472-1-joshua.hahnjy@gmail.com>
 <sashiko-outbox-256026@kernel.org>
 <20261208111848.3155944-3-joshua.hahnjy@gmail.com>
 <87se067kl4.fsf@DESKTOP-5N7EMDA>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87se067kl4.fsf@DESKTOP-5N7EMDA>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 7ab4ozkq6u44x8w7fhm7b15rgwuzmi35
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: C1524C001F
X-HE-Tag: 1796913170-300889
X-HE-Meta: U2FsdGVkX198eLMWFRRcNBMeXdBsZLXnPvlzMXlKfWPUfc75Ixs+q4vZDyV+muI/+Z99PcbUXG0zvXyj2EIXHs/SL2fKSAsIF+5T607HNaxVxc9tU5uy2lXp7zAnoUl2NNoA3S7Ksei64qy8ZECd75rsLzYZdgUMx45X2EnNRHv8nqQhlUZeCSShDOpnuzv/rNz+sTa7itwUzBBxeRTfTEMJZnf3YeEoGNj0xK7yjScN4TY1zDTKmCkH7iGygWUM4zhv8MTGdaxNbZWz+zSeiqq0BRo26DXUg28w4w1lTBKSOOvml91TexUZ7HXIrnqv1KypeWJdommD8ud0/REH9Uzi5KJTBrqjyqUXM5oJ/2LuesafrSyHYplsWWK7bOlXvWlcBCJOZrFThUNUum6Lhla8QFJc5FP4VpfQmLy4jV4gRITZgnSCpv+uxcpAYTotnKQy63YaJMJDf9wbL0TEJLE8JZ1v6LInCey/SJBIDL8vQZLRLgGSb5JGHAXeUPGbprs6qK4gHnfksLErEDLxcQty1TDfaTB0yJoE/ZAdmUzZ/3zjKQCT2vpat9HxH1BufpgGy4cy7+mnMnih7anNK5kOw4MWC07Y7zE2UewWHOzHIcKYMFQx8KcVTk+88czVtp9/LJIIpSrcJHFEeFT6DhCsXiN/OeNgfnCjr852guqk5wiIteGAd3dlkMdCb2a9lpBGbAU4WJkPida9qlsb8l88BGcnTpPSHDZBwF91ENhwJwwda5/RkCsewEB6QbWhUVEaKZQeYUcglc6dHh6W7DW3PTNLDd+H1H3CyCHIpHr4ah/5g29CQeSiab6zd63e3QaqKtGBouwEHKK5PG2zrFM868RpSUyZ99FFyLJZWrWcDWA/vcU2+oPbjwl3dzC/Kag1yUhkwJhJC8pHrNHaREMu3icH355p4LVzhjKDzdU7gVsOnsygASj2dCFAuQuxf66c/YDATleSnKIbeJA
 +OSX8H1C
 OpIsENBVOZgt0VVL5BG3m5kaTZa5EmFY8USRZn7HZv1jpIXRsagZOtWmro86mUpSZ+2nwqW/kye6odUiD4OC5u5/PZx9XcbDjp7nPcLkBk7LDwDeBj37433BrhmARR3/z2wx90+Hg2KvfBZwkwGxK4H+esihtjOVExnuDLpcG/lsqYj7zYfI/YlfaOq2vsMjS60iQTJaXUIC3b+fI1vBCWcP2kzzhVJag1I0W9HrcOr66mqZsSso1mp3/79qZZBdrGH5pDBdIkSGwKYCTD04hJDHryd0RVyPelUDuVsmVsVJVornvDhxgp1daXG3wCXRciu/n3UndXWbsCv/rPlajAdN/rlAT++7B2Jk/fk3JOaDl6FNYuRvjLd85q5wyON+P3LwV98w+v/cuEVbyt0/Vp5oiIgyVwYO6woucJwgQjomQn20b2WVwD+Eqe+RV7H72eVLw+veCkDY1idYtlatifocMZ8FdZhZA5b9evEeF2oWQE9sOgeZ72D0vYI929qbEq8Sl7Ad5qTYabaLsB1UMoy/gWvB1pNHzE44lqOe6db4cclAWwKVDtBmrD1kGswvmYWY6Hzo5tPxTL16Ba3ISXMZizfh82Hyvq6avwHDnbdHax+Kn6gMRdHBBxfIDKYmR9IneFWLLKxdsuRF4HkfeniAibDu9z+pXoW/Rah2Lrghm/vHvNElt2Wx8GBTb+g4I5auhv5u3Ls+4WYO/MVapo+JL2C7UlxQrx6SfzpBT68vejSHu6giTqsbeFFtczkkx5qGI4kRrRgoZD/jj+TRhljfzQ95gqlRYqymu
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 07:35:35PM +0800, Huang, Ying wrote:
> Joshua Hahn <joshua.hahnjy@gmail.com> writes:
> 
> > On Tue, Dec 08, 2026 at 08:54:48AM +0000, sashiko-bot@kernel.org wrote:
> >> > v2 --> v1:
> >> > ==========
> >> > - Use a new iterator to check the limit against WMARK_PROMO + step,
> >> >   rather than using pgdat_free_space_enough directly. Thank you
> >> >   Ying for the suggestion!
> >> > - Factored out the check into "prefer_swap_to_demotion()" to make it
> >> >   easier to read.
> >> 
> >> [Severity: Low]
> >> This isn't a bug, but the patch revision changelog ("v2 --> v1:") is in
> >> the commit message body rather than below the "---" separator, so git am
> >> will keep it (and the reference to the non-existent
> >> pgdat_free_space_enough) in the permanent commit history.
> >
> > :p That's a mistake on my part. Forgot this wasn't a cover letter.
> >
> >> > +				    struct mem_cgroup *memcg)
> >> > +{
> >> > +	struct zone *zone;
> >> > +	int z;
> >> > +
> >> > +	if (!sc || !cgroup_reclaim(sc) || sc->proactive || !memcg)
> >> > +		return false;
> >> > +	if (mem_cgroup_get_nr_swap_pages(memcg) <= 0)
> >> > +		return false;
> >> > +
> >> > +	for_each_managed_zone_pgdat(zone, pgdat, z, ZONE_MOVABLE) {
> >> > +		unsigned long promo = promo_wmark_pages(zone);
> >> > +		unsigned long mark = promo + (promo - high_wmark_pages(zone));
> >> > +
> >> > +		if (zone_watermark_ok(zone, 0, mark, ZONE_MOVABLE, 0))
> >> > +			return true;
> >> > +	}
> >> 
> >> [Severity: Low]
> >> Can the lockless watermark subtraction underflow here?
> >> 
> >> promo_wmark_pages() and high_wmark_pages() read zone->_watermark[] and
> >> zone->watermark_boost without zone->lock or READ_ONCE(), while
> >> __setup_per_zone_wmarks() updates WMARK_HIGH before WMARK_PROMO:
> >> 
> >> CPU0                                CPU1
> >> prefer_swap_to_demotion()           __setup_per_zone_wmarks()
> >>   promo = promo_wmark_pages(zone)
> >>                                       zone->_watermark[WMARK_HIGH] = ...
> >>                                       zone->_watermark[WMARK_PROMO] = ...
> >>   high = high_wmark_pages(zone)
> >>   mark = promo + (promo - high)       <-- unsigned underflow
> >>   zone_watermark_ok(..., mark, ...)   <-- negative min, returns true
> >> 
> >> If watermarks are raised (e.g. via vm.watermark_scale_factor) so the new
> >> WMARK_HIGH exceeds twice the old WMARK_PROMO, mark wraps past LONG_MAX.
> >> __zone_watermark_ok() assigns mark to a signed long min, so the check
> >> passes even with zero free pages and forces swap on an exhausted zone.
> >> 
> >> Separately, if balance_pgdat() decrements zone->watermark_boost between
> >> the two helper calls, the boost is double-counted in mark.  Reading
> >> _watermark[WMARK_PROMO], _watermark[WMARK_HIGH], and watermark_boost once
> >> with READ_ONCE() and clamping the step at zero avoids both races.
> >
> > Ah yeah, I guess that can happen. Shouldn't be too hard to fix:
> > unsigned long promo = promo_wmark_pages(zone);
> > unsigned long high = high_wmark_pages(zone);
> > unsigned long mark = promo + (promo > high ? promo - high : 0);
> >
> >> > @@ -250,6 +279,9 @@ static bool can_demote(int nid, struct scan_control *sc,
> >> >  	if (nodes_empty(allowed_mask))
> >> >  		return false;
> >> >  
> >> > +	if (prefer_swap_to_demotion(pgdat, sc, memcg))
> >> > +		return false;
> >> 
> >> [Severity: Medium]
> >> Can disabling demotion here reintroduce cross-tier LRU aging inversion
> >> when the memcg already holds colder pages on lower-tier nodes?
> >> 
> >> prefer_swap_to_demotion() checks only the top-tier node's free watermarks
> >> and the memcg's swap availability, without checking whether the memcg has
> >> reclaimable pages on lower-tier nodes in allowed_mask.
> >
> > Yeah, this is on purpose. I mean, say there are reclaimable pages on
> > the lower tier. This still doesn't change the fact that pages that
> > should just get swapped out are spending extra time in the lower tier
> > before getting swapped out. Also, for the case that I'm describing in
> > this patch, the pages in the lower tier are only there because we are
> > trying to manage a cross-node LRU when the entirety of the in-use memory
> > fits in toptier.
> >
> >> When proactive reclaim or earlier kswapd pressure has already demoted
> >> cold pages and top-tier DRAM later rises above WMARK_PROMO plus one step,
> >> try_to_free_mem_cgroup_pages() still scans the local top-tier node first
> >> and directly swaps out or evicts warmer top-tier folios.
> >
> > Yes, I think scanning toptier first is indeed a gap for this scenario.
> > I do think that work to improve that (i.e. reverse that) is a good
> > orthogonal effort.
> 
> Yes.  I think reversing node scanning order in shrink_zones() can help
> when memory usage > DRAM and < DRAM + CXL, or right at the margin.  I
> thought about it while reviewing your V1.  It surprised me that Sashiko
> suggested that too!

Hi Ying!

Yeah, Gregory and Johannes were discussing this and I think we all
looked into it independently as well.

From what I found, one thing that I found was that memcg reclaim does
its best to pressure each node equally when the memcg needs to free up
space. This makes sense if each node should be treated equally, but once
we introduce tiers, I think maybe we need to revisit this.

The reason this matters for reversing the node scanning order in
shrink_zones() is because I think that alone doesn't really do much.
As I understand it, what we want is:
1. Try to reclaim all the requested nodes from the lowest tier
2. Reclaim remaining pages from the next highest tier
3. Until we reach the toptier, and then we try again from the lowest
   tier again

But instead what happens is when we get a request to free nr_pages,
we try to free the same number of pages from each node since we
ping-pong back and forth between the nodes up to 12 times.

1. Reclaim N pages from node 0, and N pages from node 1
2. Increase the value of N
3. Go back to 1, up to 12 times.

If we simply just change the node scanning order, we would just switch
the order in step 1:
1. Reclaim N pages from node 1, and then N pages from node 0

But it doesn't fundamentally change the fact that we're still trying to
free the same number of pages from both nodes.

I think what we need is kind of a rehaul of the semantics for memcg
reclaim, that we should apply equal pressure to every node within a
tier, but we should be iterating across tiers first.

With that said I think that work could be orthogonal, it doesn't address
the problem that we're seeing here in this patch, which is that we're
wasting cycles demoting when all the memory fits within DRAM.

After writing all of this I'm realizing that I'm speaking only for the
classic LRU case. I'm not entirely sure about MGLRU, I think the
behavior is actually quite different there...

Let me know what you think! Thanks,
Joshua

