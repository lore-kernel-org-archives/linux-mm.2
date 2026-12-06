Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 95A4A606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 15:36:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cmpxchg.org header.i=@cmpxchg.org header.a=rsa-sha256 header.s=google header.b=BCStLhKR
Received: by kanga.kvack.org (Postfix)
	id 1E1966B05B2; Sun,  6 Dec 2026 10:36:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1BEF36B05B3; Sun,  6 Dec 2026 10:36:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0A87B6B05B4; Sun,  6 Dec 2026 10:36:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C82356B05B2
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 10:36:20 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 5869840828
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 15:36:20 +0000 (UTC)
X-FDA: 85513959720.20.50601C6
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	by imf29.hostedemail.com (Postfix) with ESMTP id 066B6120005
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 15:36:17 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=cmpxchg.org header.s=google header.b=BCStLhKR;
	spf=pass (imf29.hostedemail.com: domain of hannes@cmpxchg.org designates 74.125.224.43 as permitted sender) smtp.mailfrom=hannes@cmpxchg.org;
	dmarc=pass (policy=none) header.from=cmpxchg.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796571378;
	b=FrtqvIDHMFqEBG7IWQbeNJlnasoDG0I1Yw5zmlkv8IeViP9pP1xxfvzGfx6jROIWzjOMSK
	LuhSmtnEz6bjqZoxDTuZzQ+dxPZvu9G6nLxX4QnCza9aIbVklS7qGYL1rByPvTb3qLO4PO
	fHhoLf2p/ko1tZDZ7joK8JShNVkTfEU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796571378;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IdnZxSCkmcpqsK2Qot+LYjbIwqLGkzc/uJHBbHSYCX8=;
	b=s6aKu3K6+o+gQRj97qNrdltlgTU/5Kup15PYKQ6AFMcsJN6VqRN6Oena7F3JXdwg/vSGHq
	kyMgc1udP+WrFvoyDDE6oY+91DMrqY/Q5WDSQpcXN6JYO+98Qf3FrdA6SvS2WU6fmwLhaa
	PmMN4C7nzE/XaVN6C2yRe6v7rS1hdNc=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=cmpxchg.org header.s=google header.b=BCStLhKR;
	spf=pass (imf29.hostedemail.com: domain of hannes@cmpxchg.org designates 74.125.224.43 as permitted sender) smtp.mailfrom=hannes@cmpxchg.org;
	dmarc=pass (policy=none) header.from=cmpxchg.org
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-67db6d4054eso2318536d50.1
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 07:36:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cmpxchg.org; s=google; t=1796571377; x=1797176177; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IdnZxSCkmcpqsK2Qot+LYjbIwqLGkzc/uJHBbHSYCX8=;
        b=BCStLhKRyzpHgk8OjDgwtQ8a5Cef6CmP7jwMl4CFpv8zFe5CnjQxGM4oaYJSXN+ya8
         B/sN/EN06St8RMQWLeFrK+07RvDRni4le/A4H3a5WdIyeyNRxtatb5ECy2+tnnK+vQhy
         FLqE7WGzN/o6mfOpDdaIMiqi/fxSD/h1H9gZNS6oSZm6gWLKDNdFHhVlSEDm4Jo3vX+z
         pkFP3Een/S0OZEyNBPBm/RUJ1CIb853btyVryYFYaTaDWg84K2A9lLNjSA7xKbH1SDvM
         KQvXNQVbB6ah9MscAFbqOs87zTb1MpB+s1lREfBG2SDcnv5u3VwadMozfzPC+WzblOp6
         Zhvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796571377; x=1797176177;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IdnZxSCkmcpqsK2Qot+LYjbIwqLGkzc/uJHBbHSYCX8=;
        b=hbaBd8ElBpIS2HU4IiDDVare4kce3ESQmMfkHzEBTDwJW9TMnEwQQza1CB/lAzRxfb
         1wmxw3xERqNl8TMO4eCzm97FKoaceEO0lVyoR7hjjT+Jis6QrL+Kf/rr+lyaQHPryTxB
         iQMDlk999+AR0F/DaxpLXl3+k9wj3EZRRmGxVJJBccgJ3VUgRVdfWjY6D5jGcEpIvyBS
         pJXxfFcVuUU1mwQQclRGYgHrQaPTKQD5lAttHkIz7r+YcCKLydQiAfT1Fu/gItDOi2ex
         cJkC8IrSQnBsSxJGS665wy/xSPpyvG8gEMhUegWSNr0q+1kuBOJKqhwn7pmVdhPgBqFZ
         7pqQ==
X-Forwarded-Encrypted: i=1; AL+hErHul7uu67O6ZCZQmzj2aDxE0I5YjqfBPFUwAnzFk1s15RAEU6LFY7FrG3FDHIgZXsy/rS4f/ri9VA==@kvack.org
X-Gm-Message-State: AB4q+uHoLDEmqMrzeMZojFc+Gqg+gyogwLEJWlKb+V15JLQSCFFJUP9V
	oakzzApJpgn1C0u+lZqjFFnPidEv1Y6+J0ar/fB4O+IjBf0QKamLYJ5QJPiivrxUi0s=
X-Gm-Gg: AZFdTZeb5ic38diGB10UFGQMrT53MZQgsWF3MzaqskqXiPD+zc8PM6doY4f9DwlwA63
	g4xilTfVs9VU6Lp2MTp8UF0pW618bGAEKjpOAkuFcpjsmrklzF6mimXSn+7Aq/aOU82GeUqEhFb
	kAkV6mRNAyNqB1QLfyi+IdlLUc3YcGQsGNPNqtCkRKgIAaKWzrN85YemQe5acwOwfOtBcBIJGG/
	1HhHJMC3uCuqOAVHA/r7cFdnixOedlrMhI8yxS526xqRXBeiR6G0LNn3Rtflr99H4NU9FlfiSmY
	ze8V7/hlP7pEFjminzk0O/R+WzFaNo/QOE/rtvGFBtpEaVipWrSLEOlZwzgRU11VxWoNetLuM8M
	brBf0niWwqMqpSgQ3IYDNwIGmB/Az5Ml1RUaXPaum3xhm4KHoNOwL57h046ptL6+MW5nRYX+0bt
	W22byCpp+BzcJOOcS7ZtW8nkIhhEqmp7czAw6UrNrC+FQ3cMsPza0ivjKlqLjWs6ydA81mTvdiR
	zkqzZuyqtBz8qzPgA7vbd5a21zqdP2Xu4iOJ7QCv35Hu6UAlfnB605IyUxIz1b9HxW/NeLmV1lv
	IfLbD3zUuXRlljnT7kXSepza/Q==
X-Received: by 2002:a05:690e:1699:b0:67d:b262:92fc with SMTP id 956f58d0204a3-67f6ec64506mr4371885d50.44.1796571376972;
        Sun, 06 Dec 2026 07:36:16 -0800 (PST)
Received: from localhost ([2605:8600:200:dc6:365a:60ff:fe62:ff29])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0be022f9sm3373415d50.1.2026.12.06.07.36.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 07:36:15 -0800 (PST)
Date: Sun, 6 Dec 2026 10:36:11 -0500
From: Johannes Weiner <hannes@cmpxchg.org>
To: sashiko-bot@kernel.org
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Chris Mason <mason@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>, linux-mm@kvack.org,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Dave Chinner <david@fromorbit.com>, Harry Yoo <harry@kernel.org>,
	Hugh Dickins <hughd@google.com>, Kairui Song <kasong@tencent.com>,
	Matthew Wilcox <willy@infradead.org>,
	Muchun Song <muchun.song@linux.dev>, Qi Zheng <qi.zheng@linux.dev>,
	Qinyun Tan <qinyuntan@linux.alibaba.com>,
	Vlastimil Babka <vbabka@kernel.org>, Zi Yan <ziy@nvidia.com>,
	tj@kernel.org, mkoutny@suse.com
Subject: Re: [PATCH 2/2] mm: list_lru: charge per-memcg lists and XArray nodes
Message-ID: <axWA65SJiqGFl1ac@cmpxchg.org>
References: <20261204173929.2355221-1-hannes@cmpxchg.org>
 <20261204173929.2355221-2-hannes@cmpxchg.org>
 <sashiko-outbox-250630@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-250630@kernel.org>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 066B6120005
X-Rspam-User:
X-Stat-Signature: ojucxufbiynazf8yxs3i74uw9tjc67u7
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796571377-566267
X-HE-Meta: U2FsdGVkX18ohQNy85KpUE48AXJ18JSPMFLN+pK/dz1hoOrkfq0DqXDOBgSfNdQl/lYxDJ+ceBEDXYLp+DC+MLB1cAouEnOgvj12YDf18cAGizI2SBZWwwTPvV4ZIh48GEpXrp9kbD41r6pd99t8Vv6kYKwBejLY5iEXTXBxiIV+jWXgKqONkz/BiCczeYRWNIbQ/C5loQv7hoUGFMwaZPZzjuqehGInxUkRVJ3w260Co5xW/ReW6ZKCFQyOFDj8P/4lUOBgtkVhdRiJR81gCgueqvt4UOp1iDv+p27NQJAHvifBptQW33/rkuvUq3wK9lvlBLZBMkSuy7kurpAiBMSfxDvVS9xB82VnXWgA+EcD43Ic/iUscUuAkV5Sdw1lIZJW9bPagjt9YIFLzmuDY3Uero8+8L//t6N9yX/xxFVYKCNy3vm0wqIyvYxadKnpY8u7Q3/+EujhLubJ6NR2qM9uvr0eypWVHMVj02qRvgYeqDPb9H5KjhOeC2k5urj4exoRLIpkxpTyHg3FPbk+noPhqqM+p5yZkS++s6NZUweKXDdsRyMU3QtpuAnIouhcsJx8T9R91omp/13fzjqXY1ivppVvk8qohqZWoOU2tKI7dye254HDCD18evCE91rJReNIJtZq5Kv0IUZfc/BcvxgwJDstEytvYT+KmxPzNvVKM+xvYm4RVp+BleDOQC1NX+d5JLlCvN1jLfbzGHg3MOHASda8s9VyFBMpf7uUurSx92FaKR9HtUOI1eZmGUM5pFGnCpGd6hzY2Y/ihZvdogzjU7ba9F+HQrlITSU07gGi58yvrrcuaRiw2vKTXHhosKkaSWjTpOekhIzKHsa1q3HPxvcGb/lnKv5eoWdfXb1ETQ/nKzjKFEdTL5eSIvZtwZGqLOgvEsgYz244kinkau2FeBlmu4XZ9MqKnB+rnJoC8QlBvb+GQr+UWUKeuOzPzAHC60hLaTmmT0lv1hI
 xQtGU62k
 U9U/w0wLOH+rMzr7zQwdPeKlgH8KsHT3f7JJWHU622uMBWCRkuZJPw6RMh5FF511ObXAnMZTXPpiZ+uijyD+f+qwxJNl8zm6aLmzI/IyLT+Xm/RK6KLAMpbErFJvHkXom7KAREGXG6gM/xSo9vnLS7fj2PJkqj0NFDt0Y31YQBkRyiIRY77AyB8YfEp9pbrvTA0rku4bFdg2qoQj+4qnrNYRlbtjQO21DtqHeyAczeGSGCtWzPbLZUDYsl7GCNuYjkcC6j+mwYNXIHhf+elVgQ6Ybn3ydlHDxFBdTMjsFyJuHWfkKFny/18Yf77PrvaySwE2i3SCU1UYMn4pQqjNGMOF7+qAn9oemdDWA9064ax8Zgj5/BFmrraoMIrhnio4hR5b+RNF/ArH57GIf5ymxkZNapHANR95GHBKsACl2La581HXt2VorA6mma4CYV/HuxFLxzSwaN5ZNU8C0xrqjOMcV2wiVoesjB1FUfgTnjNobJOdCgY0e47HpGYR3IHBsPcTeEX+gqs3S4s3MwZwoevvagrC+KmKtggvaYTG9mUM3vjkS5kgfwZY/PD+PGFrXs84Vp0GQrNPCIKuZF3BCVukxX3w5L+iSi3A98SAp8rMFP+ibcKVXz1QNOOou9w+Fx9WsKjqRDU6P1mEantIx6Et4E2dhGL6ds21S7H1/GDmaT2Z0njv30IoPqG3E0f+i8ElvR9imwDtjGiG1LQX9+H8QDA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 08:33:55PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Critical] mm: list_lru: infinite loop in __memcg_list_lru_alloc() on
>   XArray -ENOMEM
> - [High] mm: huge_memory: folio_memcg_alloc_deferred() still triggers
>   memcg OOM
> - [Medium] mm: shmem_unused_huge_add() can trigger memcg OOM after
>   charging list_lru
> - [Medium] mm: zswap_store() GFP_KERNEL list_lru charge can deadlock on
>   oom_lock
> --
> 
> commit 6f3d882240ba7c4819b5952c2c4c0480a5d5931b
> Author: Chris Mason <mason@kernel.org>
> 
> mm: list_lru: charge per-memcg lists and XArray nodes
> 
> This commit charges per-memcg list_lru_memcg allocations and lru->xa
> XArray nodes to the target memcg, and passes the folio's gfp mask into
> folio_memcg_alloc_deferred() instead of GFP_KERNEL.
> 
> > diff --git a/mm/huge_memory.c b/mm/huge_memory.c
> > index d065b26a94dfa..329da86c388ef 100644
> > --- a/mm/huge_memory.c
> > +++ b/mm/huge_memory.c
> > @@ -1048,11 +1048,12 @@ static inline void hugepage_exit_sysfs(struct kobject *hugepage_kobj)
> >  }
> >  #endif /* CONFIG_SYSFS */
> >  
> > -int folio_memcg_alloc_deferred(struct folio *folio)
> > +int folio_memcg_alloc_deferred(struct folio *folio, gfp_t gfp)
> >  {
> >  	if (mem_cgroup_disabled())
> >  		return 0;
> > -	return folio_memcg_list_lru_alloc(folio, &deferred_split_lru, GFP_KERNEL);
> > +	/* The folio's gfp: a failed charge falls back the way the folio's does. */
> > +	return folio_memcg_list_lru_alloc(folio, &deferred_split_lru, gfp);
> >  }
> 
> [Severity: High]
> Can folio_memcg_alloc_deferred() still invoke the memcg OOM killer when
> called with GFP_TRANSHUGE?
> 
> GFP_TRANSHUGE includes __GFP_DIRECT_RECLAIM | __GFP_IO | __GFP_FS and sets
> neither __GFP_NORETRY nor __GFP_RETRY_MAYFAIL.  A large folio charge with
> GFP_TRANSHUGE (for example from collapse_huge_page() or an MADV_HUGEPAGE
> fault) avoids mem_cgroup_oom() only because its order exceeds
> PAGE_ALLOC_COSTLY_ORDER.
> 
> Here, __memcg_list_lru_alloc() charges order-0 slab and XArray nodes, so
> that order check does not apply.  If the just-charged folio pushed the
> cgroup to memory.max, this can OOM-kill a task in the cgroup (even from
> khugepaged) instead of falling back.  Adding __GFP_NORETRY avoids this.

Failing an order-0 is an OOM, doesn't really matter. If we fall back
gracefully it would be to an order-0 page and OOM then. If this was an
entirely optional path, it would be different. But it's a fault path -
something needs to get allocated. order-0 is the smallest unit.

> > diff --git a/mm/list_lru.c b/mm/list_lru.c
> > index 5d4b660f9fe42..a00cd1f4ceeca 100644
> > --- a/mm/list_lru.c
> > +++ b/mm/list_lru.c
> > @@ -481,7 +481,7 @@ static struct list_lru_memcg *memcg_init_list_lru_one(struct list_lru *lru, gfp_
> >  static inline void memcg_init_list_lru(struct list_lru *lru, bool memcg_aware)
> >  {
> >  	if (memcg_aware)
> > -		xa_init_flags(&lru->xa, XA_FLAGS_LOCK_IRQ);
> > +		xa_init_flags(&lru->xa, XA_FLAGS_LOCK_IRQ | XA_FLAGS_ACCOUNT);
> >  	lru->memcg_aware = memcg_aware;
> >  }
> >  
> > @@ -591,10 +591,13 @@ static int __memcg_list_lru_alloc(struct mem_cgroup *memcg,
> >  {
> >  	unsigned long flags;
> >  	struct list_lru_memcg *mlru = NULL;
> > -	struct mem_cgroup *pos, *parent;
> > +	struct mem_cgroup *pos, *parent, *old_memcg;
> >  	XA_STATE(xas, &lru->xa, 0);
> > +	int ret;
> >  
> > -	gfp &= GFP_RECLAIM_MASK;
> > +	/* Charge the heads and the XArray nodes to @memcg, not to current. */
> > +	gfp = (gfp & GFP_RECLAIM_MASK) | __GFP_ACCOUNT;
> > +	old_memcg = set_active_memcg(memcg);
> 
> [Severity: Medium]
> Does charging list_lru allocations here also allow shmem_unused_huge_add()
> to trigger a memcg OOM kill?
> 
> In shmem_get_folio_gfp(), right after charging a large folio with a tail
> past i_size, shmem_unused_huge_add() passes the base GFP_HIGHUSER_MOVABLE
> mask into folio_memcg_list_lru_alloc() while holding folio_lock(folio).
> 
> Because shmem_unused_huge_add() treats shrinklist allocation failure as
> non-fatal, hitting memory.max on this order-0 charge can spuriously
> OOM-kill a task in the cgroup.  Adding __GFP_NORETRY in
> shmem_unused_huge_alloc_lru() would avoid invoking the OOM killer.

Here it's actually desirable. If that allocation fails, we're
basically leaking that unused large folio space from the
shrinker. noretry is the opposite of what we want here.

> [Severity: Medium]
> Can zswap_store()'s GFP_KERNEL call to memcg_list_lru_alloc() now
> self-deadlock on oom_lock?
> 
> During a global OOM (or SysRq-f via moom_callback()), out_of_memory()
> runs under oom_lock without PF_MEMALLOC and invokes the i915 OOM
> notifier:
> 
> __alloc_pages_may_oom()                (holds oom_lock, no PF_MEMALLOC)
>   out_of_memory()
>     i915_gem_shrinker_oom()
>       ... -> __shmem_writeback()       (holds folio_lock)
>         shmem_write_folio() -> swap_writeout() -> zswap_store()
>           memcg_list_lru_alloc(..., &zswap_list_lru, GFP_KERNEL)
>             try_charge_memcg()
>               mem_cgroup_out_of_memory()
>                 mutex_lock_killable(&oom_lock)  <-- self-deadlock
>
> Because PF_MEMALLOC is clear, try_charge_memcg() enters reclaim and OOM
> when the folio's memcg is at its limit; from moom_callback() (an
> unkillable kworker), oom_lock deadlocks permanently.  Passing
> GFP_NOWAIT or __GFP_NORETRY in zswap_store() falls back to swap writeout.

zswap_store() itself has long entered the charge path for the
*compressed space* it allocates. This sequence isn't new. There is
actually a warning in obj_cgroup_charge_zswap() on !PF_MEMALLOC.

I think i915 should probably use PF_MEMALLOC, since it is in fact
reclaiming memory. But that's a separate discussion.

> > @@ -631,10 +636,12 @@ static int __memcg_list_lru_alloc(struct mem_cgroup *memcg,
> >  		} while (xas_nomem(&xas, gfp));
> >  	} while (pos != memcg && !css_is_dying(&pos->css));
> >  
> > +	ret = xas_error(&xas);
> >  	if (unlikely(mlru))
> >  		kfree(mlru);
> > -
> > -	return xas_error(&xas);
> > +out:
> > +	set_active_memcg(old_memcg);
> > +	return ret;
> >  }
> 
> [Severity: Critical]
> Will this outer loop spin forever if xas_nomem() fails with -ENOMEM while
> populating an ancestor cgroup?
> 
> In a nested hierarchy (root -> A -> B) where ancestor A is not yet in
> lru->xa and B is at memory.max, memcg_init_list_lru_one() can succeed
> while xas_store() and xas_nomem() fail to charge a radix_tree_node with
> GFP_NOWAIT (e.g. __filemap_add_folio() -> xas_store() for shadow_nodes).
> 
> Because the outer while condition omits !xas_error(&xas) and pos != memcg,
> the loop restarts on the same ancestor A with mlru still non-NULL and
> calls xas_set(&xas, pos->kmemcg_id), clearing XA_ERROR(-ENOMEM).  It then
> retries and fails forever without sleeping.
> 
> When reached from __filemap_add_folio() under mapping->i_pages.xa_lock
> with IRQs disabled, this causes an immediate hard lockup (and an
> unkillable soft lockup on blocking paths like THP faults).  Checking
> !xas_error(&xas) in the outer while condition exits the loop on error.

Yes, there is a pending patch for that in mm-unstable:

https://lore.kernel.org/all/20261122031143.3639941-1-songmuchun@bytedance.com/

