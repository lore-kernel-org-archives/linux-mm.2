Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E8FCF606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 22:39:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L89KyHgp
Received: by kanga.kvack.org (Postfix)
	id 08D4B6B00EF; Tue,  8 Dec 2026 17:39:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 03EA76B05B4; Tue,  8 Dec 2026 17:39:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E96A76B05B5; Tue,  8 Dec 2026 17:39:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id BC87F6B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 17:39:27 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 0CA2BA0200
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 22:39:27 +0000 (UTC)
X-FDA: 85522283574.03.34FFBC6
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf13.hostedemail.com (Postfix) with ESMTP id 5CBB320008
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 22:39:25 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=L89KyHgp;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796769565;
	b=PGdEINOmYeOQnEB4EGN0Pz4w9HoVfW1Vbs6WugWvNZuCZqAVfDVWniw0JNrjtE73gDREzq
	MguEOPHg4hMT7pi+qaCEYYHBbe52MofjPHNlJmO4Y1QxSpyjiJN2/ct9GoIwZ6WuMqzCoW
	qc0U/6ZiHeTjylryYAGWZtmFGxKP2J8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796769565;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sZXsLy5drEjWXGyU1WRRCjmhKj3DF75o/dn7yXVK0y0=;
	b=LqUT7GuBhOacw7acmMVmZx4QlYRwYInXcbu8mmW12SNVZtaoeMIOtGroYPvFrXeSW63Unv
	51J+2pxrEkOwv9YiLifKix5Av6lK5YRPeVBNvmfXGlL/B159B0aDgO403o/iK3zOApPag/
	Ab8n6UAL704m285nAqfaJTrAlSiSGtA=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=L89KyHgp;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6DC7560608;
	Tue,  8 Dec 2026 22:39:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9BC31F00A10;
	Tue,  8 Dec 2026 22:39:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796769564;
	bh=sZXsLy5drEjWXGyU1WRRCjmhKj3DF75o/dn7yXVK0y0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=L89KyHgptmDp6eX2Iq9smxCNgEyGezBArgB7Aaoez4QSI6XwXnlqWfyQsKqKKw5vk
	 D063VS0vh6vKNOjs3bgrTWGQ8UR1lyQex3CN2QNyfXGcxYcKzdnJB1+e8BtYAq+5Rm
	 ErpXfFRo5OOq0c/CY4NDv4wkkodOyIQB3K1rjCbJGtdhSmwIaH79CVjQZ/l9Sk0x9T
	 SH4kdSR8iyU9mTBJa93CYZsxg44IYMH34q8A5kMPa2RbEFuqvtZdDlO3q2LNB/w0lP
	 hNJnyDLgRdxCqBLfyomoYFw6GHisrF5EyGeBmdotKJopxgF07X8FpjMu/EYdpb4YHi
	 xrc9QOB2Yy6SQ==
Date: Tue, 8 Dec 2026 22:39:22 +0000
From: Harry Yoo <harry@kernel.org>
To: Yosry Ahmed <yosry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, Nhat Pham <nphamcs@gmail.com>, Chris Li <chrisl@kernel.org>, 
	Kairui Song <kasong@tencent.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] mm: zswap: Rename
 mem_cgroup_zswap_writeback_enabled()
Message-ID: <axiHE0qj75irZLWg@thinkstation>
References: <20261208222554.1468689-1-yosry@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208222554.1468689-1-yosry@kernel.org>
X-Stat-Signature: e43kgegijg5o3ehatjj7ie9ya7rqjwun
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 5CBB320008
X-HE-Tag: 1796769565-807467
X-HE-Meta: U2FsdGVkX1/PwgILC6m2S7wMap93O07LzCQOIyjxaR9r1fH/ly7EKkTkOWeuL/mpS50S6sIDxxeSZ2XeM4r9aIV6d+U7rwVlufaHexnv4/pM9HwHfSGSI1qk73MVFj9dWvjGCqMSJlW4QvZ6P+zIcLZecZ0m4hcVYvi1eu2uTQGOCZ7wNx47Q93T0eTuk4wX/JnZza0MIHF5d87Wp6v1UA8WOCFegsoiPxEqFynN0O74uErZxDic/S47m/3rMa+KII37VR2z5TqcCZFUYAWVtgqWATygGRejzokSeVvjLfq6U50RQ+3nucRpFz6CEDecPyaftoWs45nGxCl9r5/Fg9B4P5DETY4bXu34673WNdYPWtRShnuDBov/f2zfEB7wuW3C+VOSUC4wJ2iZLqdsL5ZV/b9H0VJ6Heu4eJL46mOjdZZzXbgm/PfLYAzJcpfJstU76KoOzGSojtgAQZtsuCfu9pxsN+JuAPtZH7cZUuoEqSBk/oBdg6ucZ6Fb6aQdOBB5cEoyqjJWEgexaZ3Lcmx+6s7In/OyNdge/h4cA4DxvPWsKWadSAtiDjw64ZF2jbUltAps9u7qBotFqv+vWE9U9Ds3bYRa4q6udXHX/7csRSYz8Xwkhc7zb22D8Extqu1LyTEyPmtCkVhX5ymHUK7hI06tWTJpqArCDw1E/hwyYyb9ngVH5Jz0M/bHq1605vsjIbrTpNcEBI1Q+xuOYuQVN3jQ2LRZIIc4aVex5EJZ5Cx3tjLzoCZmwBoGqGVwREAnr3gm13qQbN6Ijtz8ah4azuR1bOgx3CeWhCw1qgi580qpvyitwMB4O5llwCX8L1xDNbL2h4lxhvwESvkRcJ/AdzSGtKv9TZLwZDmKpZ9YjWYKqyqAYWwpZ70VHxWe/OGs9llOFbHU3OMEFZsndI5WidZQVZ4vXR6mRxJNbbrTdatilYxffCtbJyjXlST+14qQxUCGNA/rZRKmGfb
 AurZkLNH
 7aErP1HqCHwwC+bQYexsVY+UtNuazpXvyHrnG670RVag8O+/L4R2WyQfMvWThjsYFcZ7A3JLznCe1eTZAQ89IFVvtiL8kOGoUWRwZ5oinChrvWLCD0xQ3EVQye4ulA12wOOeBxy6yz+okgjf54SQSMfjZhzthQxvmSY+h++0KIWVOIx6qwCypQM9pEFYc6pLK9abiOYcly2t9p0AQmRwrury+sULw1QsXbO6iQ7RAcez3W0ekxbeVbf/WxBtgnyGEc2ZxxFHpeVTGDjA55Wxi4geyNbcRksnaAEwH5F4FfWCTcU+xPDPg2b2GplnYxeSwIWL130ahPvHc2DSDm8IIIcCdTubcH9pvEor+kMqBrM0HgW2Pq/Eai3E6FcoYZxFehXfGecvYjtZAY2xbAnoaEsJJG14qP3PtEkm8EV9HbXweF0QvDb8sVdvB20eWysvIffBX8FavyqdDJOMaxcfTT7HjGTns03oFDHJf0dnGixbWjTc6e+DNE2jjlZhDha4oVKx5Gg+1C9dPfT3TLBLRstsUjCHQf6tHJEdkv08XVOds7uE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 10:25:53PM +0000, Yosry Ahmed wrote:
> In preparation for adding a folio_*() variant, shorten the already long
> name by replacing the mem_cgroup_*() prefix with memcg_*().
> 
> No functional change intended.
> 
> Signed-off-by: Yosry Ahmed <yosry@kernel.org>
> ---

Looks good to me,
Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>

>  include/linux/memcontrol.h | 4 ++--
>  mm/memcontrol.c            | 2 +-
>  mm/page_io.c               | 2 +-
>  mm/zswap.c                 | 8 ++++----
>  4 files changed, 8 insertions(+), 8 deletions(-)
> 
> diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
> index 72a2a385b3570..fe2381f858348 100644
> --- a/include/linux/memcontrol.h
> +++ b/include/linux/memcontrol.h
> @@ -1954,7 +1954,7 @@ static inline void mem_cgroup_calculate_protection_path(struct mem_cgroup *root,
>  bool obj_cgroup_may_zswap(struct obj_cgroup *objcg);
>  void obj_cgroup_charge_zswap(struct obj_cgroup *objcg, size_t size);
>  void obj_cgroup_uncharge_zswap(struct obj_cgroup *objcg, size_t size);
> -bool mem_cgroup_zswap_writeback_enabled(const struct mem_cgroup *memcg);
> +bool memcg_zswap_writeback_enabled(const struct mem_cgroup *memcg);
>  #else
>  static inline bool obj_cgroup_may_zswap(struct obj_cgroup *objcg)
>  {
> @@ -1968,7 +1968,7 @@ static inline void obj_cgroup_uncharge_zswap(struct obj_cgroup *objcg,
>  					     size_t size)
>  {
>  }
> -static inline bool mem_cgroup_zswap_writeback_enabled(const struct mem_cgroup *memcg)
> +static inline bool memcg_zswap_writeback_enabled(const struct mem_cgroup *memcg)
>  {
>  	/* if zswap is disabled, do not block pages going to the swapping device */
>  	return true;
> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index 3d040fea074ac..17b33f8a14465 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c
> @@ -6431,7 +6431,7 @@ void obj_cgroup_uncharge_zswap(struct obj_cgroup *objcg, size_t size)
>  	rcu_read_unlock();
>  }
>  
> -bool mem_cgroup_zswap_writeback_enabled(const struct mem_cgroup *memcg)
> +bool memcg_zswap_writeback_enabled(const struct mem_cgroup *memcg)
>  {
>  	/* if zswap is disabled, do not block pages going to the swapping device */
>  	if (!zswap_is_enabled())
> diff --git a/mm/page_io.c b/mm/page_io.c
> index 12deab296718d..0d2bc0037b96a 100644
> --- a/mm/page_io.c
> +++ b/mm/page_io.c
> @@ -252,7 +252,7 @@ int swap_writeout(struct swap_io_ctx *ctx, struct folio *folio)
>  	}
>  
>  	rcu_read_lock();
> -	if (!mem_cgroup_zswap_writeback_enabled(folio_memcg(folio))) {
> +	if (!memcg_zswap_writeback_enabled(folio_memcg(folio))) {
>  		rcu_read_unlock();
>  		folio_mark_dirty(folio);
>  		return AOP_WRITEPAGE_ACTIVATE;
> diff --git a/mm/zswap.c b/mm/zswap.c
> index 811e240d71c8e..19aea0d90fd2f 100644
> --- a/mm/zswap.c
> +++ b/mm/zswap.c
> @@ -938,7 +938,7 @@ static bool zswap_compress(struct folio *folio, long index,
>  	 */
>  	if (comp_ret) {
>  		rcu_read_lock();
> -		if (!mem_cgroup_zswap_writeback_enabled(folio_memcg(folio))) {
> +		if (!memcg_zswap_writeback_enabled(folio_memcg(folio))) {
>  			rcu_read_unlock();
>  			goto unlock;
>  		}
> @@ -1285,7 +1285,7 @@ static unsigned long zswap_shrinker_scan(struct shrinker *shrinker,
>  	struct blk_plug plug;
>  
>  	if (!zswap_shrinker_enabled ||
> -			!mem_cgroup_zswap_writeback_enabled(sc->memcg)) {
> +			!memcg_zswap_writeback_enabled(sc->memcg)) {
>  		sc->nr_scanned = 0;
>  		return SHRINK_STOP;
>  	}
> @@ -1313,7 +1313,7 @@ static unsigned long zswap_shrinker_count(struct shrinker *shrinker,
>  	unsigned long nr_backing, nr_stored, nr_freeable, nr_disk_swapins_cur,
>  		nr_remain;
>  
> -	if (!zswap_shrinker_enabled || !mem_cgroup_zswap_writeback_enabled(memcg))
> +	if (!zswap_shrinker_enabled || !memcg_zswap_writeback_enabled(memcg))
>  		return 0;
>  
>  	/*
> @@ -1405,7 +1405,7 @@ static int shrink_memcg(struct mem_cgroup *memcg)
>  	int nid, shrunk = 0, scanned = 0;
>  	struct blk_plug plug;
>  
> -	if (!mem_cgroup_zswap_writeback_enabled(memcg))
> +	if (!memcg_zswap_writeback_enabled(memcg))
>  		return -ENOENT;
>  
>  	/*
> 
> base-commit: fb7215802075673f30f2aefe28ccf4e0dfcf94d4
> -- 
> 2.56.1.987.g2ec0ab4260-goog
> 

-- 
Cheers,
Harry / Hyeonggon

