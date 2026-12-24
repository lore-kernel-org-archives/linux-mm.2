Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DEDC7606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 06:44:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=T64x241V
Received: by kanga.kvack.org (Postfix)
	id C9A736B05B0; Thu, 24 Dec 2026 01:44:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C24C96B05B2; Thu, 24 Dec 2026 01:44:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AECDF6B05B3; Thu, 24 Dec 2026 01:44:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 742E56B05B0
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 01:44:16 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 0743CC0AB7
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 06:44:15 +0000 (UTC)
X-FDA: 85577937270.22.84B685F
Received: from out-100.mta1.migadu.com (out-100.mta1.migadu.com [95.215.58.100])
	by imf15.hostedemail.com (Postfix) with ESMTP id 18D25A0003
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 06:44:10 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=T64x241V;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf15.hostedemail.com: domain of qi.zheng@linux.dev designates 95.215.58.100 as permitted sender) smtp.mailfrom=qi.zheng@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798094653;
	b=sCpAA7z7Ak4ocaNHnZw1/df2bUWaUfRlDDHsFIwQqFfwvs+FC16vlVqPHmTYtYbE4oz3zp
	5KKQulYw02Bb8vLVQE0z3B/I+g1tAzuNvWBf5w+JWwCuSpKMI7WLi4r8mjt3cwbt+e/THT
	94NHV9B9qFvu0COnkPyMKBV8b5ILKBE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798094653;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8T51NY3NKiLJzOQQ9gSL2zzJQrhVq6sTKYcwqY7jAxA=;
	b=huxoFi/2mZn97qkSJedyV/3X6wgWVxgzWabeivJqZcpsu+AyDNrZzGwRtyJjXRz/QqR0qw
	erOGWPWa8EsaOmaeKRvLc1AY7TpjngiXaeNYOE3Ub6NdIgCPH9fnJw2oRnIIERWLucqCX7
	tkjcIro0s9Wsgd6Hd+7sJOSdbNKlDRg=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=T64x241V;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf15.hostedemail.com: domain of qi.zheng@linux.dev designates 95.215.58.100 as permitted sender) smtp.mailfrom=qi.zheng@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=i9FucOzCRTbACTDu4awSZzNV0UzXjY5YLJDr0u/xTiM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798094643; v=1; x=1798699443;
 b=T64x241VAUS9yrfev09iK05RqdUPwzKV6bRX8QZUUF3C02u3iR5ip/Dgz8nQcyr7VbaCnOIo
 yaLO+p9QtW+ScveO+KFI9ChqjQoPDYAr/nVMzFH4zoFEpnYVzT1GFyJEaREo2KE4+svN2UW4I2p
 8F/Yz03BLcwn4fTjCFO1Sbr8=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id e5ea0a178b73d2ed;
	Thu, 24 Dec 2026 06:44:02 +0000
X-Mizu-Trace-ID: e5ea0a178b73d2ed
X-Migadu-Flow: FLOW_OUT
Message-ID: <ab1aa783-b72c-4367-9eea-cfbcd9366657@linux.dev>
Date: Thu, 24 Dec 2026 14:43:51 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/2] mm/mglru: skip lru_gen_age_node() during boosted
 reclaim
To: Xiang Liu <liuxiang.277@bytedance.com>,
 Andrew Morton <akpm@linux-foundation.org>, Kairui Song <kasong@tencent.com>,
 Barry Song <baohua@kernel.org>, Bo Zhang <zhangbo56@xiaomi.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>,
 Baolin Wang <baolin.wang@linux.alibaba.com>, Yu Zhao <yuzhao@google.com>,
 wang lian <lianux.mm@gmail.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>
References: <20261216084713.3037720-1-liuxiang.277@bytedance.com>
 <20261216084713.3037720-2-liuxiang.277@bytedance.com>
From: Qi Zheng <qi.zheng@linux.dev>
In-Reply-To: <20261216084713.3037720-2-liuxiang.277@bytedance.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 18D25A0003
X-Stat-Signature: go74eb5gfqadxjcapj3ookfq3ws1qouc
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1798094650-982360
X-HE-Meta: U2FsdGVkX19PofwETbV5Bxw8ml/+OZ4jrAITDxhL5V3qQBiWDb0RfSQGpQGgaKFOgx23vqsIwXiY7JGxGNH9IGUfBfPCZ9097LTFG7G+KqxFhikWS8yzXbOvzk5bS5iKB8CgQPX6fEMqoDLLD4w6J6RiydFvXnsLPEyDh+LA6nerwiolpY6uY/odwt01sCmQ3Gz086M59xzea4NM+KI3TCzsU/uhxyIw485C5R7D9qqhq+gW91nEUGEo2qnsVdLDE+Eo+Oz7OXEoO4otzL+3NUTk/mRNGlMaFU3BbyoWaTBCmVy3QDxPstJ5GZLcy6HSgAKOu3YkbmlJUdltiggIglFm/9+Y/NUhsnV5uuxATRW0FGKD3teVR0J1XGfOGtnjIHmxCRXMk2nQZhmc2XEqGEXfEB44EdMOH8uSqZx02jW+mObvpnrnJtWY41XMzD7PpwllYrUpVZjyHRrMfQEYFSCAc4KzepIkGCR9oDKIRATKq0iCQO99aTEXuHOGV/VJR9q8iMTkPq68+jLxI2I+awzcE8fra63iyaEc8HEeIC/ZlY4rrNOS1usOXO5IAldh3ODcLFa1JOTQPnm1lUTWfn1kBzilaXsKH04myHYBEd9fRt2vXO2tRhws3bkFlerIqJUVcJVyZ1K2KsLSW+ZppoWgSisdTZsyE61vGK/MOVVSa5VdACAWS4P1TRzJyJFTPLohKpbaP2OB4riSR3ZXA8vuSLwh09GT4Aoffw1aX0sCK4XMK7GfneHwAry859jakhf6iMSYGbgL+tHYqq317AzLv97tCGrn5k8wTTbGkTzLj/v8xR9kID08OFxe0IJJzjKDRNH+BYnWaGnYRscY33Wq5U2+njFTbLehVEkIwaolGcsqn1ql6TrVDAfhWf64N4BoZh9jGMWj2IckpFtw8UmIw7NM0eqI8H9wdo31zrWELm38Rn3L/pAOX951BTH5JnAK4YskUfEieAXIG5D
 jSnjidou
 5wstV2U193JDnq3WH2Naxm13L0bd2qQMEZrZOosd3yj+11jvwIylAPSvV+3YvIIWuiu4nZiJ5H1YdssACgFfA0c8Aaf5dLDeGDKs76G33MUi7oxqQE3A2arFiIWGbdUdoVbjRUjKMhapKSVbGKlKJZQjkWBkrnEJTyRRpQK4j1DxepIUNUWdBgFKW8hHcWctLgV1bM2r0lheECDTbohxHT0DkOf/Snz0bDneJgEmMZDzfchl0Vzomy+EbdfCjpuZi4/Bk8AhITnkn+6vGmdHmBJmv+wcFjNeqig5mwA6ius2dN7RnvjxPFiHBoVL2Q4ZQ+A98CXfW2Dj5EHDshrYZru7fsWUHuS5tVH4oubCfhEjArHKLCojNg+hcDeLq1W4ebL0tU2Hd6bsqR1kCuHaDuuqs0q/VFjcRudMVZBYdo4PXocz5cfH9jxLT8KCi7Gs2x9vtEFr8Lu46oaw6SDAuZXCTai1SCiYCM9igxONvRZC/hIEINbLSfNPZCIs7cdrIIwxr02yAbR57/VKE3wDxCRJJc/yVB0s/qY7CcBOWTnDt5OpB/VKsDsZ1movebiR9gZzUz4dWiynMvX0NFXyLqKPCaOmVLmjF8I1tOIw52y/9yAAQSHzzzZDQbP/c8xea72QdTgOK0XvyC4pSkLlnXuKAEQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/16/26 4:47 PM, Xiang Liu wrote:
> Before commit 30d77b7eef01 ("mm/mglru: fix ineffective protection
> calculation"), lru_gen_age_node() returned early when
> sc->priority == DEF_PRIORITY.  Because boosted reclaim exits after the
> first pass (at DEF_PRIORITY) when no pages are reclaimed,
> lru_gen_age_node() never ran its min_ttl OOM check during boosted
> reclaim.  That commit removed the early return so that protection is
> always calculated on the first pass, inadvertently exposing boosted
> reclaim to the min_ttl OOM check.
> 
> In balance_pgdat(), boosted reclaim (nr_boost_reclaim > 0) stays active
> only when pgdat_balanced() is already true (if the node is actually
> imbalanced, balance_pgdat() clears nr_boost_reclaim and restarts normal
> reclaim).  For boosted reclaim, balance_pgdat() clears both
> sc->may_writepage and sc->may_swap before calling kswapd_age_node().
> Immediately afterward, lru_gen_shrink_node() bails out via:
> 
> 	if (!sc->may_writepage || !sc->may_unmap)
> 		goto done;
> 
> without scanning any memcg, and balance_pgdat() breaks out of the loop
> because no pages were reclaimed for the boost.
> 
> However, because lru_gen_age_node() still runs with sc->may_swap == 0,
> get_swappiness() returns 0 and all anonymous folios are ignored.  As
> also described in the Sashiko bug report:
> 
>    "Furthermore, during watermark-boosted reclaim (nr_boost_reclaim > 0)
>    on an already-balanced node, balance_pgdat() clears sc.may_writepage
>    and sc.may_swap.  Unlike lru_gen_shrink_node(), which skips reclaim
>    when !sc->may_writepage || !sc->may_unmap, lru_gen_age_node() still
>    runs with sc->may_swap == 0 (forcing swappiness to 0 and ignoring
>    anonymous pages) and sc->priority == DEF_PRIORITY."
> 
> When min_ttl_ms is enabled on an anon-heavy workload with very few
> evictable file folios, kswapd can trigger a false OOM even though the
> node is already above WMARK_HIGH, swap space is available, and no
> shrinking will take place.  Note that capping priority at
> DEF_PRIORITY / 2 (64 pages per memcg) alone does not prevent this when
> evictable file folios are below 64 pages.
> 
> In a 512 MiB QEMU VM with 512 MiB swap, ~270 MiB of expired anon pages,
> < 64 file pages, ~172 MiB free (well above the ~10 MiB high watermark),
> and a ~6 MiB watermark boost, kswapd invoked the OOM killer during
> boosted reclaim even with patch 2 applied.  With this patch, 11 boosted
> rounds returned early without walking memcgs or invoking OOM.
> 
> Mirror lru_gen_shrink_node() by returning early from lru_gen_age_node()
> when !sc->may_writepage || !sc->may_unmap.  This prevents the false OOM
> and avoids a wasted cgroup traversal.  Skipping
> mem_cgroup_calculate_protection() here is safe because
> lru_gen_age_node() is kswapd-only, lru_gen_shrink_node() will not call
> shrink_one() under these flags, and non-kswapd reclaimers calculate
> protection themselves in shrink_one().
> 
> Fixes: 30d77b7eef01 ("mm/mglru: fix ineffective protection calculation")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/bug/linux-bb7f3c07-5870-4b5b-b75a-4316b8d441a0
> Cc: <stable@vger.kernel.org>
> Reviewed-by: Barry Song <baohua@kernel.org>
> Signed-off-by: Xiang Liu <liuxiang.277@bytedance.com>
> ---
>   mm/vmscan.c | 7 +++++++
>   1 file changed, 7 insertions(+)

Reviewed-by: Qi Zheng <qi.zheng@linux.dev>

One nit below.

> 
> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index 3db55735b862..fc8153cadeec 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -4557,6 +4557,13 @@ static void lru_gen_age_node(struct pglist_data *pgdat, struct scan_control *sc)
>   
>   	VM_WARN_ON_ONCE(!current_is_kswapd());
>   
> +	/*
> +	 * lru_gen_shrink_node() bails out immediately in this case, so skip
> +	 * both the cgroup walk and the min_ttl OOM check.

Better to explain the actual reason here, or just say:

/* See comment in lru_gen_shrink_node() */

Thanks,
Qi

> +	 */
> +	if (!sc->may_writepage || !sc->may_unmap)
> +		return;
> +
>   	set_initial_priority(pgdat, sc);
>   
>   	memcg = mem_cgroup_iter(NULL, NULL, NULL);


