Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 73CF6606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 02:44:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=xU9yrwAW
Received: by kanga.kvack.org (Postfix)
	id 25D336B0641; Wed,  9 Dec 2026 21:44:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 234C26B0643; Wed,  9 Dec 2026 21:44:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 124296B0644; Wed,  9 Dec 2026 21:44:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id BAED76B0641
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:44:32 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 27B4FA0646
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:44:32 +0000 (UTC)
X-FDA: 85526529984.25.0BB1505
Received: from out30-100.freemail.mail.aliyun.com (out30-100.freemail.mail.aliyun.com [115.124.30.100])
	by imf11.hostedemail.com (Postfix) with ESMTP id AB56D40009
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:44:28 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=xU9yrwAW;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf11.hostedemail.com: domain of ying.huang@linux.alibaba.com designates 115.124.30.100 as permitted sender) smtp.mailfrom=ying.huang@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796870670;
	b=h8Pe9GgieUXcUmpTyHBjwDvAKmzfzaM0aYavZmBOlUtrUC1iV+8n3ysPxjCv1zJ45zXg1D
	zloqh7Zqg1UMR4hnu86IDcsO11eUsJ1yURPVLBoOt7jEEegirHUPKxKjQCUXse3uZzlnAY
	esVmx9yaGIal69sF7Y4RhFGmQHp9UmU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796870670;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=msl/SHUTKJpWYjvadLf/jYBc0KsumjMa6B9hV1n4gYI=;
	b=Ccg60id5hhqZdr61NmkKgCeK9PyKE6LHDI4EiRaLxPomlsRda5oEMn9N0Ar/CIx9oen1Tc
	gSx0AGmODvQzcQ0rTF+S2I6aJA87vvzfn9zzMVKou+gnW4I+fQeJqXkKPTXi7HEGo25ZFf
	91EQdwgFjgpzOVmGdaRKPAfAUrmBq3g=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=xU9yrwAW;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf11.hostedemail.com: domain of ying.huang@linux.alibaba.com designates 115.124.30.100 as permitted sender) smtp.mailfrom=ying.huang@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796870665; h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type;
	bh=msl/SHUTKJpWYjvadLf/jYBc0KsumjMa6B9hV1n4gYI=;
	b=xU9yrwAWJ+nsesAQPmfkNKz4NNjJxF5mShSk0by6ZscJTyGQks+6a8GKZVvSsWoXJnUBtJMj6Mww4MFKXFrXaEixC2HtzIn+ugelGZFSegcRBKvcWwe++uNievLvVK1ccTvBWqNyAnwLMOQkpsv4ZF2I7Wg5cpuacJFLMbMGF/8=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R261e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033071064103;MF=ying.huang@linux.alibaba.com;NM=1;PH=DS;RN=21;SR=0;TI=SMTPD_---0XGv9fai_1796870661;
Received: from DESKTOP-5N7EMDA(mailfrom:ying.huang@linux.alibaba.com fp:SMTPD_---0XGv9fai_1796870661 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 10 Dec 2026 10:44:22 +0800
From: "Huang, Ying" <ying.huang@linux.alibaba.com>
To: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>,  Dave Hansen
 <dave.hansen@linux.intel.com>,  Andrew Morton <akpm@linux-foundation.org>,
  Michal Hocko <mhocko@kernel.org>,  Shakeel Butt <shakeel.butt@linux.dev>,
  Qi Zheng <qi.zheng@linux.dev>,  David Hildenbrand <david@kernel.org>,
  Gregory Price <gourry@gourry.net>,  Zi Yan <ziy@nvidia.com>,  Rakie Kim
 <rakie.kim@sk.com>,  Kairui Song <kasong@tencent.com>,  Barry Song
 <baohua@kernel.org>,  Axel Rasmussen <axelrasmussen@google.com>,  Yuanchu
 Xie <yuanchu@google.com>,  Wei Xu <weixugc@google.com>,  Baoquan He
 <baoquan.he@linux.dev>,  Baolin Wang <baolin.wang@linux.alibaba.com>,
  linux-mm@kvack.org,  linux-kernel@vger.kernel.org,  kernel-team@meta.com
Subject: Re: [PATCH v3] mm/vmscan: don't demote in memcg limit reclaim while
 the node has room
In-Reply-To: <20261208121446.2571154-1-joshua.hahnjy@gmail.com> (Joshua Hahn's
	message of "Tue, 8 Dec 2026 04:14:45 -0800")
References: <20261208121446.2571154-1-joshua.hahnjy@gmail.com>
Date: Thu, 10 Dec 2026 10:44:20 +0800
Message-ID: <874icl97nf.fsf@DESKTOP-5N7EMDA>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ascii
X-Stat-Signature: b7a3o9iyyy6pamjgi9d55uez84yqgd3n
X-Spam-Status: No, score=-25.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: AB56D40009
X-Rspamd-Server: rspam07
X-HE-Tag: 1796870668-855680
X-HE-Meta: U2FsdGVkX1+NticeCRir28oyQDz4g5jnkN3zxmdDE8eU5o5HUPDjwQZE6BKBcODf7fsQvPxF2Yqkk/uucHLIWDSTf47QhjRD9IQwXZh2HM8rZ7z/95cXRJL/4EKJYW2UU0zlsgphwTaRUSsuNyB0muwLWaT+UKNUHfaqx9+fLiqKumQF6AnHk9OEiFvm0IRlyioyuknUTTtq1HpwJOypr2MI8fnuW9uZzdArb/p054SL6r/M8YxbByXwgvK7law6V4TkHRergn/3TP4RwcN9CP+7N8eFfsAd6Nic1ZGYPPanJjMy33/FpNrvvE9xo3D5MYTxpOuLgBPIKl/HdYa2OdWBxWSV2FmujtzoMrlmHGqJGtRTx/CM9pWgXAfdZ9hiUadsxBK1tgsWyw5euxNuqqRLZCoexK20WEc1F4Q2w4N+OleVuXQJa+yurpaguHHZQ8c/qN0bduXVr2mqNaiTbq3uF6m6X/UMAGOvzL+bfXJR4NT3XUPppYFdvnTazr0JKZ5T8vXhN54RJ6qA26H60WrM47HIdA6ygb7HxZghP8FjV2FdtTarrDkK4t516tjPIMhgBwOCf5yAyVXiqtdVLowRb80wW8PWRvIZ41q5+od9E4DcJpH7vjoQcCsgstUl+HBprlNIl/lLzs8koZdl643a3zITonPlL0EjF7peAMMai8l3NAWOG/tqTjq0e9xGlxfuxs74yt5WxhRua8KbLtpaj0Le3/HH1exEiqy4wcvTm//T2ejvZg+VQVtCFr/HdvCP/0uEho/RrEyZn/M+koW3ewRuXgHjowHMtbWADqimIsFlQiNMY61cfyaOHL7Y4xLUog8GD/9GVb7IkqzRFLwTrsL93Veq7pMN2dFbffutC6KN1RC+tUN/x6jPyGtIXvYiVJ49WP3vbbCEUKvtrxWUUL3DDR6dentv6/Wd/2iwMrhmxSB3fHLVJ8WhbUZpT80RG3noVCAQLovKeVA
 BLUs2hJe
 Lmu3Vuj704pHA0C4q49sfK+QG6gS0zCI8OAa/KUcvIY6BAxjlgk14kJwTOTUMPBtI9Yl0tpAzEg0I9pGlaMZYBPFbIKL9U+iRVT5cSxO8SM0aTDl77WqkH2SpJfONplW2rFkVGQOII0z9Ol0/ykAf4bzJeBkxW4ZkXoUoFM5JpwNu6RyDCkEEweOcF8Gv5KFwkedvBMdKimrERr4gq5/KvLaSnwBXJI2ZbIrTcJzmdBhXCDUWVUXM3B0jwnxFvdzUR070cbxqkCOG2dMdGv1bfYprnX7e/aYA56sD+j6n9vB4P9kcRIBPrd8EqMo3DNpUjmGHd6kd0zyxBIZ/b9BXLP49znGAIW8jCCKWYpkr3feqhFpGXQHtkzfbm0AHZS4AFrIVhUjMGSOP6KE5eV1lHbrdz3WeHgjLNvHlMd86ZJH1EMfi0eagIbMuYmfwmtvVGGslXkTAmK1nYCVEf1YRioRHpMNPbQzmOCofbXLWeQCKa3NrOQFuJXOxuT8JTP9+6Hjsz7UdvKrRIEM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Joshua Hahn <joshua.hahnjy@gmail.com> writes:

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
> ---
> v2 --> v3:
> ==========
> - Made sure not to let the watermark underflow. I opted to leave a
>   comment there since it wasn't really obvious to me that this could
>   happen.
> - Wordsmithing
>
>  mm/vmscan.c | 34 ++++++++++++++++++++++++++++++++++
>  1 file changed, 34 insertions(+)
>
> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index 3db55735b8628..ddaca0d4806f0 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -235,6 +235,37 @@ static void flush_reclaim_state(struct scan_control *sc)
>  	}
>  }
>  
> +/*
> + * Demoted folios stay charged, so demotion for a memcg at its memory limit does
> + * not reduce the memcg's usage. Prefer swap over demotions when the node has
> + * more free pages than the promotion watermark, plus one extra step. The extra
> + * step keeps a node that kswapd just balanced from counting as having room.
> + * Proactive reclaim and memcgs that cannot swap still demote.
> + */
> +static bool prefer_swap_to_demotion(pg_data_t *pgdat, struct scan_control *sc,
> +				    struct mem_cgroup *memcg)

The function name feels a little too general to me.  Could we make it
more specific -- for example, demote_for_cgroup() or something similar?

> +{
> +	struct zone *zone;
> +	int z;
> +
> +	if (!sc || !cgroup_reclaim(sc) || sc->proactive || !memcg)
> +		return false;
> +	if (mem_cgroup_get_nr_swap_pages(memcg) <= 0)
> +		return false;
> +
> +	for_each_managed_zone_pgdat(zone, pgdat, z, ZONE_MOVABLE) {
> +		unsigned long promo = promo_wmark_pages(zone);
> +		unsigned long high = high_wmark_pages(zone);
> +		/* A concurrent watermark update can leave promo < high */
> +		unsigned long mark = promo + (promo > high ? promo - high : 0);
> +
> +		if (zone_watermark_ok(zone, 0, mark, ZONE_MOVABLE, 0))
> +			return true;
> +	}
> +
> +	return false;
> +}
> +
>  static bool can_demote(int nid, struct scan_control *sc,
>  		       struct mem_cgroup *memcg)
>  {
> @@ -250,6 +281,9 @@ static bool can_demote(int nid, struct scan_control *sc,
>  	if (nodes_empty(allowed_mask))
>  		return false;
>  
> +	if (prefer_swap_to_demotion(pgdat, sc, memcg))
> +		return false;
> +
>  	/* Filter out nodes that are not in cgroup's mems_allowed. */
>  	mem_cgroup_node_filter_allowed(memcg, &allowed_mask);
>  	return !nodes_empty(allowed_mask);

---
Best Regards,
Huang, Ying

