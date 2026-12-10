Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6D82F606A33F
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 17:37:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=aktPnIio
Received: by kanga.kvack.org (Postfix)
	id 730956B08EA; Thu, 10 Dec 2026 12:37:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7089F6B08EB; Thu, 10 Dec 2026 12:37:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 61DD76B08EC; Thu, 10 Dec 2026 12:37:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 3DA816B08EA
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:37:47 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id C6B861607B3
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 17:37:46 +0000 (UTC)
X-FDA: 85528780932.12.18E2A6D
Received: from mta0.migadu.com (out-4.mta0.migadu.com [91.218.175.4])
	by imf04.hostedemail.com (Postfix) with ESMTP id 8D77340004
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 17:37:44 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=aktPnIio;
	spf=pass (imf04.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.4 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796924265;
	b=29qTwxBPM++RJZ3epMyK1og52qJSwJb+76zgKOhFfo6OXLbAZarQjjo0C0HRoDldZVcG7d
	bdF8x40GC7gJBJRmDSQJAP6VAJhPy8m9C2zpLwCceeVBMevGOSbu2QelXO3tObBuUt+cK7
	M53wlh7oHa1LR3DkwYl+Tmr+Cl01QE4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796924265;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+JQOYBxdSDHBd9qbuhiP5Eej4DBJ8hVf0dRxRlEwSJ8=;
	b=DQKgvzY9unlarsJn1Q4gb5YlAC1MBUkIAXk5Ye6OiiATi9m7+BmpQbRDSkFLcwEAKwNz3j
	ROHoZsB3/gttJyW/3aUgU578G5BRBb9zPsUzd5a/U5W6S4fvFMd/j5lz20/TwcWrKT/t1K
	I1bWJI3lgk0eFSW5HBsMzWhZnWkso1Q=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=aktPnIio;
	spf=pass (imf04.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.4 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=zYQKAEWArvZlE1Un88ZzPYF8XwKX1qn2TsbXAXpBMms=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796924262; v=1; x=1797529062;
 b=aktPnIio87yJbBQ64tRhTVROELeHKp9HTUpPVqmeDLUln88AVqLPCIhwlTVMBEXic2jvWTix
 L95stiA/B6RUsqUOUc2rQGKqZvhBTyVoFhXReXSt1M7bEWtIpv/EWgoL47sBxHlr5p/ejDrgiIe
 p0OP0J6OW9qe126B5i1nKtUE=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 19b5d703af50108b;
	Thu, 10 Dec 2026 17:37:42 +0000
X-Mizu-Trace-ID: 19b5d703af50108b
X-Migadu-Flow: FLOW_OUT
Date: Thu, 10 Dec 2026 09:37:40 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>, 
	Rakie Kim <rakie.kim@sk.com>, Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3] mm/vmscan: don't demote in memcg limit reclaim while
 the node has room
Message-ID: <axrhndQ0Jy7qB0qj@linux.dev>
References: <20261208121446.2571154-1-joshua.hahnjy@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208121446.2571154-1-joshua.hahnjy@gmail.com>
X-Stat-Signature: xzfjbk9corqdrej1ncuw7xw4amkppfns
X-Rspam-User:
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 8D77340004
X-Rspamd-Server: rspam01
X-HE-Tag: 1796924264-772217
X-HE-Meta: U2FsdGVkX1/hI+EFXOnRmK+t08uwPTFMPBFF+aLy2xLAmoNE2QtIQj8ifuiR/54tUDg6tdX4KgVr/Ml9ME1JFy/KQMOFHXGV2TcvkLBF0nwU7B0hAjkUm0ptxysX6KB8ja5W/0rcDT3iv71R40GFYfrzScmQToOr7nNPmSJkC5fyNRRZVwaU4PPgbMHA0Ec74HepIVdEQFkqvITdIekQ26Y+XmQP4RUIhePlE+tNAI3L8eKY3nfpbro27drrcgMYMqXW+WxeHf2gWRfhcyxbQjXQB1KHBmjcMDyOiNTW3OlNSEtyMs6QckoZ0F9dkEeg0wDArtWZpOYTNHyRB+uy03grZFAL4poZpkshNJwD5+cwWJw6tbc8UkXSUzND80joxpUZBWBiRP0+ff+L8FBweL8P/uykDeMY9v2/IlEyCXIF/afH/F//I2w6fY9jqswS8lNwHUS2HtemO98Mhcrb0x79EePIHoUXe2EubIETuz6R1ZLBbnJcde5rjgtmz8ECU//JKmbSjCzW7TD9ft57uCU9IsolUbv0J9y4InPXDjwUaaglncSiPg1lO6LI3DjSV8KIarfYnQHO0Tf1yZriz/e99LjVSb12GpxfmTMdGsmSHbe6LaY5obixAi50vfGf/YK4Y/4zRt0UxRvbZ3IORAPCGjC52lw4sjOXMjMCnKNLwoWVMftPnH++h8/ZImAERcrle3uasr0lHtlBVbJfJK8cXPlxPtFKnUbOZwNpc2mK0ijg90ouku8g8RAvx4hABIaY1dPpIl7OTGZPDrBMXS+PIZzK539XgDIz6BlQjU7j1IsrYYzfTUIg1OkljMgnU+h8kM6nY/PYz6ky1higLsnvYBGn8Uo9d4q1Pbn5lG2Ct7AVoX3dyziu9tNnEpLmR02MRbUgRLrSTeu3CU8FJMHVSvHAwysZswTq74avh6TUkHVH6aYljtgi2+1JtDsoAKNHwYjWZY3PLsAS8aO
 BBD2Nqg3
 JmENMa6HB+S9gjfuk7KWfJMKzEYxpie4RkA4lGKr0uV/5TnMfGBxMkwI3tXv+wYnXQXMhmWBPe+isM/cEU9IVmuQjiv98ika1xMA7h1orpWu7iLzcszq8rB4lF32DRoyKrUGjysHYqsgcywLe8WEUZ0shLTBD/KWZul4lnW+dahDRa1SNWjKkfJvoxTDxf4ZjMHC3m6UDspPan0jdeF5eeidsBQou1aDG/t+H72ZhvB4xZcfGcyBs7ISfsdCq3o1/UqJHKyh+6gi+NR5nPCaV8Ew+X9B0qoGYrkkWlGIVVs87LLRpVZaFn2DLzKDddpO89LGo5WnfcrEZWIBYpUcvas7GY/ua4ESrzZsF6RMgfJj+fXDSjxLQ2F2v2cLJYz/SBerFspfhw1i+vTAf3EKTngXN0wwvGr3pLHTSnLlWv+0YlJ5ieRlMOT5hhE1S7NrQ0ade4xMY90dFRcAAlqV3eiNGQvvmK2l1hY7/5UEPmxKKU8bx4+ob+//eWi9pl5LvwDMS8/58PGH8Y98duLD3sF6Bh1nY9XpWE1KOiZtIulKK4cddTWlD3xXF60yR0l/nS2UUSovEIEtsQog=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 04:14:45AM -0800, Joshua Hahn wrote:
> When a memcg hits a memory limit, reclaim demotes folios from toptier
> nodes and only swaps out the ones it fails to demote. This is so that
> limit reclaim participates in the cross-node LRU aging process.
> 
> But demoted folios still stay charged, so it does not bring the memcg
> closer to the limit. It still counts towards reclaim progress though:
> - try_to_free_mem_cgroup_pages(): if demotion can satisfy nr_pages,
>   the pages are not swapped out.
> - try_charge_memcg(): Demoted pages count towards progress, so retries
>   are not used up.
> 
> When toptier nodes have room, this is the undercommit case that commit
> 3f1509c57b1b ("Revert "mm/vmscan: never demote for memcg reclaim"")
> describes at the end. A memcg at its limit keeps demoting its own memory
> to the lower tier with no bound, as long as demotion target nodes have
> capacity to take the demotions. This leads to memcg-limit bound
> workloads on otherwise empty machines to run mostly out of the lower
> tier. If NUMA balancing tiering mode is on, the demotions constantly
> churn against promotion that then brings those pages back to DRAM.
> 
> This has been observed in Meta production workloads, where we see
> pgdemote_direct taking up about 80% of pgsteal_direct, and CXL bandwidth
> continuously being hammered while DRAM still has 60% of its memory free.
> 
> In can_demote(), for non-proactive cgroup reclaim, don't demote from a
> node whose free pages are above WMARK_PROMO plus a watermark step, as
> long as memcg can swap. WMARK_PROMO is where kswapd stops reclaiming in
> tiering mode. The extra step keeps a node that kswapd has just balanced
> from immediately counting as having room.
> 
> The tradeoff is that while the toptier node has room, cold pages that
> the memcg already has on the lower tier (e.g. from proactive reclaim
> or earlier pressure on the node) can stay resident while warmer toptier
> pages get swapped out first.
> 
> This still leaves 3 participants in the cross-node aging process:
> proactive reclaim, kswapd / global direct reclaim, and memcgs that
> cannot swap out.
> 
> Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>

Hi Joshua,

I think this patch is just papering over the corner cases of the
existing reclaim code, which is itself very confused about aging now
that we have tiering and demotion.

Before tiering, each NUMA node aged its memory independently (whether
that makes sense or not is a separate discussion). Once we define NUMA
nodes as tiers, aging spans nodes/tiers, and demotion is part of the
aging process, similar to deactivation from the active to the inactive
list. Johannes made the same point in 3f1509c57b1b. In that world,
avoiding demotion messes up the aging, and the tradeoff paragraph above
is exactly that. That said, activation and deactivation within a node
are much cheaper than promotion and demotion across nodes.

However the reclaim code is still structured around aging within a
node, and demotion is patched on top of it as a hack. For example,
get_scan_count() computes the scan targets of a node only from that
node's LRUs, and shrink_folio_list() treats demotion as one more way
to evict a folio and counts it as reclaimed. That is why demotion
counts as progress for a memcg at its limit even though nothing gets
uncharged. This patch adds one more hack on top, which decides who
takes part in the cross-node aging and who does not.

We need to take a step back and restructure the reclaim code so that
demotion is part of the aging process from the start, for example in
how we compute the scan count. I think aging needs to be done across
tiers/nodes, not within each node. I don't know yet what that will
look like concretely, but I think we should invest in that instead of
adding more hacks to reclaim.

Shakeel

