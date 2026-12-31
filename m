Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 39C8B606A31F
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 08:54:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=At7zW6wu
Received: by kanga.kvack.org (Postfix)
	id E526A6B05B1; Thu, 31 Dec 2026 03:54:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E29126B05B3; Thu, 31 Dec 2026 03:54:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D66546B05B4; Thu, 31 Dec 2026 03:54:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6E2B86B05B1
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 03:54:09 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 55252A8BBD
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 08:54:07 +0000 (UTC)
X-FDA: 85603666134.29.6776421
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	by imf07.hostedemail.com (Postfix) with ESMTP id 5AC0540004
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 08:54:05 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=At7zW6wu;
	spf=pass (imf07.hostedemail.com: domain of mhocko@suse.com designates 209.85.128.49 as permitted sender) smtp.mailfrom=mhocko@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798707245;
	b=1VJqcNbQL/lZ2Cc1vFebJrhH06OTrrgDoFPs2DznuhmezOebkr5yuJp3H3k7WIcSwjzPC2
	lZJyd7uhzqmiGikzSTEieD4/Y+c7etjiwiNb+8Rh8qOFSRS1H5X7GMo3Gg0rXPDmJ12QV1
	OODZaQ7IhOfzEh4kfy+D0oI7Jhc+MGk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798707245;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vSSgvyXdrQU13P3S96PyeD6w/xtFi+By8vDd+sS4Abw=;
	b=PbgWnILCzP2XRXSLe9wb9powLd+WpOLLyXnoeyGndV/KGYr4Q/gTpIzxuKiszmJzXoYaAI
	byvKheEI0HW1+xDq5RNowighuosBsQ9q8Yvx2YCmz5YvJXLf7TFVUJmRGuciRxh4XfzNG1
	3GvJS/BfMXlXbB5Ws6AFf66W/G/sLAU=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=At7zW6wu;
	spf=pass (imf07.hostedemail.com: domain of mhocko@suse.com designates 209.85.128.49 as permitted sender) smtp.mailfrom=mhocko@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so54650085e9.0
        for <linux-mm@kvack.org>; Thu, 31 Dec 2026 00:54:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798707244; x=1799312044; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vSSgvyXdrQU13P3S96PyeD6w/xtFi+By8vDd+sS4Abw=;
        b=At7zW6wuqvQ09CO1wT/JnEPE6eR3AZcu+xBFaf3Gp3Eo4Dve3SATyxQxREb6/qTIEG
         MBcNdBg/R7Kt3AG4cn7SstJfnG2yBZY8AmkqWX5jgiCCbZXi4FrJQhvtdEb7i54o7hhy
         9D2oL4+8ZOoW9BPsjH55m3mqIlwCyqZrRbOL3sGcSXuAdYo+XZubvWMHiSVs53gYfpJX
         f4I1ktuVrTF+/MPIgVEssXvrDo7ezhpEGQJ6hqYqY+x4wwSUIyeWUjgKMIgkcCjnqh4k
         LX0HPDuEoRs02hYEg+jVr53i5T62o9zPugyUZC+pFzE7vKxBWfPk6Nwin8qVMTQL+L3z
         cK8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798707244; x=1799312044;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vSSgvyXdrQU13P3S96PyeD6w/xtFi+By8vDd+sS4Abw=;
        b=r4nUDUU0KtIRnXA180ZXyzNgQ/7EP8CbZ9dEAjbSK5JJ7VkzHzo9/s6bG8+6UOOzfM
         L7TsiM5wVpSG+1ivDs8JsjXnJf5hD1VgoK/zVpLEGIFdME1y8BTBzxp/XWh4EWGv4N5C
         TyvE4mzzB1bO89Bpqz9uIzpCFUXbJypUnagd326Z/CNX84gvW1fvgQwcL6ojkkoZPKvB
         LkfClazg40G44wPufRP+AaJzpV+dl3WBbaN/AWJ9Ockf03hR3jz3GDuT1aBjV8eKLuqQ
         T6uUJfWpM2424GkhVgHhcIVm+oefun+6ql5X7vN25sMjFWGtbsWrzKRsnr38lhD5+tvg
         kXAg==
X-Gm-Message-State: AB4q+uEsuWc1xKoPMxZujNIN2gaowPQ34ROSTL/oBy5v41U8frT/8Bsz
	H7Rnc6vYSBF81/1VsRrhIKvlVY2fneK92bTVgyNrCzeB3pBkqUMEvy6nEWXTy7oL2Bw=
X-Gm-Gg: AZFdTZeSntzu0LdVDRFOJO+Q3pStsYWU1cIxvILCVzLmt+ptB2ZKdZpayxuOGqMyAKz
	YMe7LWbiFlcHN70hswfiBK2uA3D9f6kH8SwuP1opYuIR6quiAUvg14cchpgJKOAlTiLgS5+6Uir
	qZ8L0oy4N8f1G9hjtIBa390WcAtYxVxVGLGPoX03vxzVzd4i8gO233iZVE+Q29RParD8R0+2o93
	ZWVre21d7toyklRJkr/KQ/fv8NbbG/2oGiZyPWRnKztu5Q6i8aBa2CH3GmUaM9bkLFcHdJCk9bI
	pBql5OSajHthXgVfNegk8xaLCsOSXeeeTMDxcNiqqKN4ZdeAlxNz82kXSgEcQqD+a6594njARPd
	XjmsuFuu1vLws1sLlncg4FgmFObH89rBOtE+Ue+HxBTWfL64j/yji1dfMfxvAUu49Uvf6PwtpLH
	Sf0CyKeJy0qReOz5B2AjoApt8fQFWVGWocApqesqLdCkXnDaMy4KyJeKW6EMbLWrTe/b42HyhI3
	6s5G4SZ7aWFI5q7uF2WKVFIr0Z5J55/i3R2ptuimi6AzTvT1xOw3ltW/jznrgBpmK3QnkI34kYn
	LHQbKmy2WFL5C9zr8p4DP0qqGecKncjvBem1WnAoJJIT8ReSDFv+sR664XTDQg==
X-Received: by 2002:a05:600c:1d22:b0:4bd:ccd3:7281 with SMTP id 5b1f17b1804b1-4bdcf8d9ddfmr459495305e9.28.1798707243949;
        Thu, 31 Dec 2026 00:54:03 -0800 (PST)
Received: from localhost (109-81-35-19.rct.o2.cz. [109.81.35.19])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef510accc5sm76461369f8f.59.2026.12.31.00.54.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:54:03 -0800 (PST)
Date: Thu, 31 Dec 2026 09:54:02 +0100
From: Michal Hocko <mhocko@suse.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	Robert Kolchmeyer <rkolchmeyer@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Roman Gushchin <roman@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH 1/4] memcg: make the per-CPU charge stock page size aware
Message-ID: <azYYKnry0tz980Hc@tiehlicka>
References: <e0a356c2f0bc4db08483e21f4409601e.0@linux-foundation.org>
 <e0a356c2f0bc4db08483e21f4409601e.1@linux-foundation.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <e0a356c2f0bc4db08483e21f4409601e.1@linux-foundation.org>
X-Rspam-User:
X-Rspamd-Queue-Id: 5AC0540004
X-Rspamd-Server: rspam03
X-Stat-Signature: 7887s4watfhc1h1co531s6nr6rykfmqe
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798707245-809554
X-HE-Meta: U2FsdGVkX1/OjGGzyjFp7rvB1Vjb3mzqArlkXIMRpmQp/QgXoIuYlv0SNhQlvBsuRv6w9iZHQ5WKZ5MlC/G/xZFDMcPAypyaR7GjdqdMclggLGFcPmtNGF5ocZmQ0VmGZx0tPnHlMQu6NvhFskQ9sYPKpnDJsMboSsz5+M6LyUIC4rddRHdHAPokawoqw7ANYd8E9DbNbkjXGlRWGMc+wlkrpWA+mhO4ZfCQ+Vg5hDv2h7vY3bl9SZkLXF3M4v59cBFh7XCeGxg852y/3g7aCz46IpunNUV9BNuCBsI/UBLYf8rOMHFhzwqgeR2/au3Bk0xQEHun24lOyL1siZmdkh+QHuJlrKunB47N5j/ev9V3L1vgblyxfnWVKOFIkOLKVZj2KUCGJbTH/K9o1I1Bym5MNpySNOWS+prYxnfksU0lRDupCYqMLuvPtiRam4W1/jtVmIRS1Erj+kbkTU7rY+WUujdgLeXp9a1CMdxdkAVZx3lXQd9mcVoiXFmoXZQjuW6oaxe45TvGsUmN/M83VxDX4Q+mowMZTvbHaHIEC33k4Q60TbwnAc5vl9aHt4Ttv6RcT5qiMhwJuIplBOw8EtQyaqZSqauvcumem/RXLdAJ8nvHfPCl+VngyLoX+1inI4U1fZeCk3zxHyvSUzfrid0nyTq0JSF4UxXuDrhMoGRz17+ET9RuivKPoizyzPugFPLDYD9w6tvSKB1yumbd6kp6lZncxaJxt4op6ZAyXUYg6EVRCwxzdRhXxHRU2hwkPqWTKCi8nrWA3XyiEP/V8T1HEPjCn47VdCqL2ga4z3rPIV0ofASjZMNV6wjIp6wOJ4WuMW9Z5o7NmIoN2sAAoVWVs15F43D0zJO9MUztgyF7NMfjq2uGYSkngaH+81leasi9h0rg6ZrnjjFnttDCB/Y/FHkkvWWTxzhAGRcQRnSGrVh2bRULql7vyMwO98e+o4UvCACn9XXuUmAMGc3
 Npslrm3s
 D44Z0s7DDMd1UhkT0rvC1u0cRFuk/TErlRBcmCmCZLEbJFBym9tkgrcOTARfoU4c3OSOQriyMCsbU61tUP2lKCibUdgnlJPmiMqpElr0tKfq1cLHGE9+SthGTMECCHJ8oT+HHFykcDF6JFqtusuAST/7hMlXwJ+iapNJBDbNxZepywHTaIiWOFCAaqP7JGWqyD/Y++/pk5Zg4jQexhs5oEvRka51MhAlogSXM6M209zR89TOJ2URlU/do9JPsckAgHRKN7tXdwebxoYVcJC4HBlBEQa2o515nwbH+ZxMi15H+/FxIDskHYpyklBD4hqsGqreWTMU9hQAEpLHMw1u4oyGKv0UPhEuKfSOlix43gXgNamWJhqxGpraIB3Pe8dhYGtjuhDx6o3Z/KGCggSGXXxd5lxp8u3ULSufw5ffU2Z7Ywk3WVNNCw0m0Ak4OI5W+I2wpKuHSA8Fe0jfu7HOI0urGzVob1GMLkzxpAZAwDMU1jsHr9fsnKvkQ5DHaN1Gcp4TIPHM1NvI8Luwz1EnXR7FFj3A3Chlb5O6ONqF+m9aHfIeowTYrS0uKQGouquZ+WDn95JbfxJlmqwYEZ9K8Lm79n63kczHxzF6t3IQFuYDu0xUTQcqAXylxBWE04+5QCge9Sj+arFxP1FRw4ZSCv41ayRSlxOGQY+jIfMo2akwSWv/e/pcKlkNE6o73rpXggmivg3zEed/xTLiH0TGaIs3KCEyFWPWV5/qYZ2wvDRK7IccYzqtcTM1EIdvTz8FfN+LiXzNgAiAxhTZvo8GcLGXRL2w3IeTCCPQkbN8D23Fa4ao=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed 30-12-26 17:38:23, Andrew Morton wrote:
> From: Michal Hocko <mhocko@suse.com>

Andrew please send this as your own patch. I am not convinced that we
should be separating MEMCG_CHARGE_BATCH from the actual charing
(MEMCG_STOCK*). This just adds a hidden complexity.

I am not going to nack this approach and will let other memcg
maintainers to decide whether we want this or 
https://lore.kernel.org/all/20261230095927.237372-1-mhocko@kernel.org/T/#u
(with updated changelog sent as a reply) merged.

> Size the per-CPU charge stock at 256 KiB rather than 64 pages, as
> proposed by Michal Hocko [1].  On 64K-page kernels, this reduces
> the stock high watermark from four MiB to four pages.  Keep at
> least two pages per slot so the low watermark cannot be zero.
> 
> Leave MEMCG_CHARGE_BATCH at 64 pages.  Reducing it globally caused a
> busy memory.stat reader to flush statistics more frequently.  It also
> reduced the amount of work done by one BPF proactive reclaim call.
> The stock-only change preserves those other uses of
> MEMCG_CHARGE_BATCH.  Measurements are below the cut.
> 
> Link: https://lore.kernel.org/20261230095927.237372-1-mhocko@kernel.org [1]
> Suggested-by: Robert Kolchmeyer <rkolchmeyer@google.com>
> Signed-off-by: Michal Hocko <mhocko@suse.com>
> Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
> Tested-by: Andrew Morton <akpm@linux-foundation.org>
> Cc: Johannes Weiner <hannes@cmpxchg.org>
> Cc: Shakeel Butt <shakeel.butt@linux.dev>
> Cc: Muchun Song <muchun.song@linux.dev>
> Cc: Roman Gushchin <roman.gushchin@linux.dev>
> Cc: Michal Hocko <mhocko@kernel.org>
> Cc: Roman Gushchin <roman@kernel.org>
> Cc: <stable@vger.kernel.org>
> ---
> Testing on 72-CPU emulated arm64 with 64K pages:
> In an earlier three-way test, an unpatched kernel and this stock-only
> change had 113 reclaimed pages in the same focused BPF test, while
> Michal's global batch change had 57.  A separate powerpc64 test
> measured about 10 versus 160 statistics flushes per second with the
> global change; stock-only retained about ten.  On the four-change
> stack, 72 sparse page faults succeeded; peak memory.current fell
> from 52,428,800 to 18,219,008 bytes compared with the unpatched
> kernel.  Neither endpoint OOM-killed the workers, so avoidance of
> Robert's production OOM was not established.
> 
> The tested source is identical after folding the two diffs.  The
> effects of "memcg: make MEMCG_CHARGE_BATCH page size aware" and
> "mm/memcontrol: limit page size scaling to the per-CPU charge stock"
> were not separately isolated in the latest run.
> 
>  mm/memcontrol.c |   17 +++++++++++------
>  1 file changed, 11 insertions(+), 6 deletions(-)
> 
> --- a/mm/memcontrol.c~memcg-make-memcg_charge_batch-page-size-aware
> +++ a/mm/memcontrol.c
> @@ -2104,9 +2104,14 @@ void mem_cgroup_print_oom_group(struct m
>   * Watermarks for a charge stock slot, in the spirit of pcp->high and
>   * pcp->batch: MEMCG_STOCK_HIGH is the high watermark at which a slot is
>   * trimmed, and it is trimmed down to MEMCG_STOCK_LOW rather than emptied.
> + *
> + * A slot's charge is in memory.current but is not in use, and every CPU can
> + * hold one for the same memcg. So size the slot in bytes: 256KB, which is
> + * MEMCG_CHARGE_BATCH pages when pages are 4K. MEMCG_STOCK_LOW must not be
> + * zero.
>   */
> -#define MEMCG_STOCK_LOW		(MEMCG_CHARGE_BATCH / 2)
> -#define MEMCG_STOCK_HIGH	(MEMCG_CHARGE_BATCH)
> +#define MEMCG_STOCK_HIGH	MAX(SZ_256K >> PAGE_SHIFT, 2U)
> +#define MEMCG_STOCK_LOW		(MEMCG_STOCK_HIGH / 2)
>  
>  #define FLUSHING_CACHED_CHARGE	0
>  struct memcg_stock_pcp {
> @@ -2177,7 +2182,7 @@ static bool obj_stock_flush_required(str
>   *
>   * Consume the cached charge if enough nr_pages are present otherwise return
>   * failure. Also return failure for charge request larger than
> - * MEMCG_CHARGE_BATCH or if the local lock is already taken.
> + * MEMCG_STOCK_HIGH or if the local lock is already taken.
>   *
>   * returns true if successful, false otherwise.
>   */
> @@ -2188,7 +2193,7 @@ static bool consume_stock(struct mem_cgr
>  	bool ret = false;
>  	int i;
>  
> -	if (unlikely(nr_pages > MEMCG_CHARGE_BATCH ||
> +	if (unlikely(nr_pages > MEMCG_STOCK_HIGH ||
>  		     !local_trylock(&memcg_stock.lock)))
>  		return ret;
>  
> @@ -2304,7 +2309,7 @@ static void refill_stock(struct mem_cgro
>  
>  	VM_WARN_ON_ONCE(mem_cgroup_is_root(memcg));
>  
> -	if (unlikely(nr_pages > MEMCG_CHARGE_BATCH ||
> +	if (unlikely(nr_pages > MEMCG_STOCK_HIGH ||
>  		     !local_trylock(&memcg_stock.lock))) {
>  		/*
>  		 * In case of larger than batch refill or unlikely failure to
> @@ -2822,7 +2827,7 @@ static void memcg_enforce_high(struct me
>  static int try_charge_memcg(struct mem_cgroup *memcg, gfp_t gfp_mask,
>  			    unsigned int nr_pages)
>  {
> -	unsigned int batch = max(MEMCG_CHARGE_BATCH, nr_pages);
> +	unsigned int batch = max(MEMCG_STOCK_HIGH, nr_pages);
>  	int nr_retries = MAX_RECLAIM_RETRIES;
>  	struct mem_cgroup *mem_over_limit;
>  	struct page_counter *counter;
> _

-- 
Michal Hocko
SUSE Labs

