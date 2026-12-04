Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1B94F606A32F
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 06:27:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BfQJYkHT
Received: by kanga.kvack.org (Postfix)
	id 358786B00EF; Fri,  4 Dec 2026 01:27:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 309076B05B1; Fri,  4 Dec 2026 01:27:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1F7E06B05B2; Fri,  4 Dec 2026 01:27:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id EC73F6B00EF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 01:27:47 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 81C711A029D
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:27:47 +0000 (UTC)
X-FDA: 85505319774.10.68A629E
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	by imf23.hostedemail.com (Postfix) with ESMTP id AD2A1140006
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:27:45 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=BfQJYkHT;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf23.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.210.176 as permitted sender) smtp.mailfrom=ryncsn@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796365665;
	b=E5LNTPpe/KF0vnrzpF7FQxBzoaFNYy9xWnYxuc+G5BCArRj06plfxQ3+SpWkxEY9baaf2M
	7tzLah0CnUnY19WJBUIf2rIVUBYrJH6VGURW8yk2koSE5GHqAC+6BWBoFYJl5ZpRZuTFOc
	NPysvnJ+s2va7hXumjwSEuPj7o9BHME=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796365665;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8qFNqcJTwEHkylJIn7rUqGyT9CKDi1ggqY4s24xVcBE=;
	b=EaJ1935ysFZW2uHm8TY+sr1DmucA9aTg6YkCjypaNGU/TIrFO2WHW+3GrGdeGFya6mfzDV
	l5gpTqZbDcWXgxwuf8u0npnpIx2OvfLcRJPmrbapZ84Q9NfUGj1FtE+OKopMHZRlWryG/o
	lwlbS2q/wmWZQdfKBafCZvioZXk9rSs=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=BfQJYkHT;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf23.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.210.176 as permitted sender) smtp.mailfrom=ryncsn@gmail.com
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8a070781f63so324582b3a.1
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 22:27:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796365664; x=1796970464; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8qFNqcJTwEHkylJIn7rUqGyT9CKDi1ggqY4s24xVcBE=;
        b=BfQJYkHT/wgRFjAWy+TLY7HOFM/+/PT7kBPwO9pq6INo5E9/UDpqULgIaBw5YDpFLh
         e5L6nxsGCgAtmpd4hRzJYSWRiJHERDWPeo+EAYkgmKF6MYfcEty+NFArC10FKL7Ibzby
         r3caG0D2b1z5nLHy5LNAzuGctVV5WdgtTnP+o5Dbqw9TRcq+YFbN29DzXPO9w6TgK612
         Tww3LjvJnIpU3wz9WEwwLVwRvr0oeujjSdfeDB/DPsRx0BV+GVNDf+JH70gCcB3DGJbx
         YGN8At8AQ79sLObpQ/bGpm0WkCBmw0Kg/vDBw2ebQdBku+qVd6j2Kfv8m3FC3mVxMZ6M
         h/FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796365664; x=1796970464;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8qFNqcJTwEHkylJIn7rUqGyT9CKDi1ggqY4s24xVcBE=;
        b=VYR7IAe3It6Z92hXBigSwBt6Uo9oUOWTpIjiIGUvhDCzl6gqry6mx41auDn7Bim21g
         eRgU2P3DFYBne0Qo3HKhopZQgSuF6IekXahsm1elfbygiOpWCfnf+5gUF/Hm6JapwmiP
         eLW4Vi3XCSCNB2G5eBZIKV9TjYwkc5J1fNm2w97V62eUwNDpZLvYO1c3b/K1BxLnIGJo
         OSRhUHrPycBzTMGltT8SVzS1sadXXZ6f/IxPzXAVcEWUuFWVYthuN8LxLdh3MMlOpRXj
         wQ1E/tJ9Sel6vHCGekAUcMs4VPjP6vHw4SpYr1esOnWaKayNtUBDFL5BD0zWG5ykcNeu
         Scjw==
X-Forwarded-Encrypted: i=1; AL+hErE/QV5GMXMBSNpq2XTb3w3QUKLCqU4JnRHv6hcZ3cHJH81kNxhCOahcqQsh33eOr8xPhyt7Y8VpFg==@kvack.org
X-Gm-Message-State: APuU4Z8fzJBJK4uTKmS6HMyg5kRSwt+YMYEBB7ZOPyLswgZUQmNbaTbO
	+XcQXrOYjC3kqV4SKdiS4YvPWzIRVd783BXKHL4VJ88PI/EQrT9dtvmb
X-Gm-Gg: AZFdTZcG61ha5zgJY1tpOIa9ND7NpPg6xLv+r8ZIAekqPoolh2LND47XZSCWc721S/Y
	p/SNO25aFNdzokRLQ3ze+AmRIKpZfMXWQM8k7QV71R4ZX0f5LtS0dsLePExU6AfQr446M/rk8Td
	Q11fG8PNiVKhwYbNttvHk5fTPRQyqASK8AWER8c7nf9tKmi1NgsrYmLB75c45Yt1b3Hb6z6UyaS
	pXSZ1QNCAsfSQOPAxyLv8g8ocrKEY9BIO9IMY7go8+IcoV8xOTIysy58o53BB7VdNi/50d/iD4G
	gyLCnFrwGwhr5iL8egpnfNRX/zBe/LW+Igf54+ggUVHqiRVQ1A2luEAH+teIP25dQy858KtFmLC
	cjYlPjHEn8MEnrrMpih3nm2GyIzi9gJ+wb0+4fujx0LVjK049fS2qn5Ojpo1xwtnZz2BK8VRSA9
	o2I4gHDMtIPBYqbXMwQGBR6s0RMl9VNZ+lHo2nDa8qXcanrnsWFOpmsmCLUUMhB4fi0LYfT9liq
	CTanMMI/1jNP0Ctrm85WNxULJYFGx+IYBI/U/u2dxYbCUxZqmzgU96qnVqte6w7h+RoYQpTHRKZ
	48bngLKKJXqT0ff3wQLVb7a2NRaBRP3+cOn1+6nHDwwkdTf4cV0iy60dzXAnlr+t8Ic49jJ7qQ=
	=
X-Received: by 2002:a17:90b:5628:b0:3a8:59d3:530f with SMTP id 98e67ed59e1d1-3b5e067649bmr884090a91.57.1796365664144;
        Thu, 03 Dec 2026 22:27:44 -0800 (PST)
Received: from KASONG-MC4 ([43.132.141.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d486efsm7672736a91.9.2026.12.03.22.27.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:27:43 -0800 (PST)
Date: Fri, 4 Dec 2026 14:27:31 +0800
From: Kairui Song <ryncsn@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Kairui Song <kasong@tencent.com>, linux-mm@kvack.org, 
	Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Muchun Song <muchun.song@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Chris Li <chrisl@kernel.org>, Baoquan He <baoquan.he@linux.dev>, 
	Nico Pache <nico.pache@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, David Hildenbrand <david@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Barry Song <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Nhat Pham <nphamcs@gmail.com>, 
	Youngjun Park <youngjun.park@lge.com>, Zi Yan <ziy@nvidia.com>, Gregory Price <gourry@gourry.net>, 
	"Matthew Wilcox (Oracle)" <willy@infradead.org>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Lance Yang <lance.yang@linux.dev>, 
	Hugh Dickins <hughd@google.com>, SJ Park <sj@kernel.org>, David Rientjes <rientjes@google.com>, 
	Yu Zhao <yuzhao@google.com>, Vernon Yang <vernon2gm@gmail.com>, 
	Zicheng Wang <wangzicheng@honor.com>, Tal Zussman <tz2294@columbia.edu>, 
	Xiang Liu <liuxiang.277@bytedance.com>, Ehab Ababneh <ehab.ababneh@intel.com>, 
	Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>, Lian Wang <lianux.mm@gmail.com>, 
	Joanne Koong <joannelkoong@gmail.com>, Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, 
	Maxim Muzafarov <maxmuzaf@gmail.com>, Tianyi Chen <hi@tychen.cc>, Aveline Noir <jm5905938@gmail.com>, 
	damon@lists.linux.dev, Ridong Chen <ridong.chen@linux.dev>, tj@kernel.org, 
	mkoutny@suse.com
Subject: Re: [PATCH v8 01/19] mm/memcontrol: allow update of LRU statistic
 without holding LRU lock
Message-ID: <axIMH9p09G3jZPSr@KASONG-MC4>
References: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
 <20261204-mglru-fg-v8-1-64f81c876c15@tencent.com>
 <sashiko-outbox-248361@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-248361@kernel.org>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: AD2A1140006
X-Stat-Signature: d8q7itsbp8ji1err86ykdc6aq11wiwx5
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796365665-257104
X-HE-Meta: U2FsdGVkX18bmwZUjXzJVSGMUFB78J+LR3AH3JxKXyVO4H6UdtDUrxV/8haeMtPdTeY2M9TzmwPv2safcqbiL3RDqRpXmK4tG6N9E7bmUMenpoufxWAcSh7lu6ESJ74ZdJwPQ19Eld7Thep5orjCP9XaemI0IfG4aLl99akl0HRym7dEQsUTu9no9JYjBiZO3vr/0UXI5ZvmhoAIFixznzBA9AKQxKBC8L1gTrRDSR/e7SYDYc6JHfhVKWcUi4bw+srdkbClFzVICEhyWfYP09sBdkXZbiwSeuaDSk/eK0AL79kLP5kbO78yldc3a50BYryo7BUjFZco4Lkg8kQEZ5zcZs28Ol33e+6QhNYD5dUxCRJ7v6/gDEjXKvW4xL2nuFWGtJwVHqQRQ3KzTfsRmVHZXItcdCviYAhIcFkGwlz1GAClL1zD7XGOECg9Zd1gl2SucPyJ9S1z6d47jA4MKxedrTnRKu3/+34sIcb8shTLAlUpcqtZErCsDs7P4/ddw7F1djMgxwBtpIUf0myue5BOHxJJeoAOW9xDkU4dGi7wPrSbOKETeBZBa2FjnoxTSVdvGQPe+2U4krKuEYJafZA8/R/ap77UjLEl0OQ1fh4vTE4oUOIrPQSRhuMk2B6xdB6GURBOezAPQBpMRmUVmWONkOXjsFBYVcIjMNU+wH60EHCvIgUOn9DGFxxvjdW+g4YsKwbmd1zxgFqJmxNpO4kYOF4X3yLsbFC8HA02+EXZpZeX++6UIWe3airFm48J0M/L8kItJQuO/vRCavsP7m8SUvB6Qru8RPJ+savz45pDFN19fKLCb8GGLDapCFD8iy1mPkGyyHrUs4ReK7ZxiS+gtA0R4RM2QaOwuBNjN4mK4LUchx7Sl5XSucCoDTT2+8HVXVYU6HkemAsMYNpzXLDJtVle0sWB9cGAEYUbKJXRORXne+8M+wa0+mqN3z0TWFHpt80gVk/Q9Nu9p5E
 eut37Q6M
 6vA1h8nj88ZIDoRaLbELXqB7XzA5w8ohz5AsWe1MM7yDQxAedjbnHRQXFC9Al9A4o8ksEE8Hp8vuD+VeFaWI8BJKV16SMb2dL7kl1H4NJF2uBpoIsYUX39sZH8H1bhwPTwNzv08lxOu+dsLSZH+wZE/W7vlCjO4uIiL/99YcHckehGGnR9YmzYSlCPTpVO79GZKBNfVZhVR91AS0Zqdqfllpm3OO7Qt8KBvNevYiMlgbm4JXSAG4dmuS0UDBfsAaoMlPOgrnc+zKKeAYgJ9fZTiiRpwKgc2tgWIlg9lTrRKI40qrtcd1kzdhtHUOFNSv+CYsprTdbah+mq9J26qE9I9LeN40wyEhkSQ5uo+4GaiCxGoDN62ldUDczlmRfEVMCVmWLzDflCSJWZOchtE5FWD3RFvePfT5wcLy5Oa6MI95wVZZ6f7pP5mo8q0YS5+OzlIsjMABvuyWB7tf57Xoh0NqMJCjKMWgxVJMWMjC7VYnpR/OFn4U8xGvgE16Ceq9gNVbTHitAzrvbG8xjn6QWOQdun3b4vzQPilvyc9uwu3FOsQoJtP6PdA2DZXPr3D0SD6+bTIkx0MXgJq9hOCN7q7C6OZ1co5sLnwnZDyhYGCCVIbgjgnERoyEEOFrk+d9XAdOmo4CDtjCabKMsB+6LKpOBjQefBkU+xqeSHWNa1Ne72yessW+zPTriY736cK+vp/Hsn+OLzLfc71CbHXgkOmSheldgNu3bqN0Bg/2ZLoOFYYoYW4nQUuaFyB9cr6m64hTp5iWpQOb+tWxWefw0rZTWM02hrD5aCmnQSW/255zEykHBG/YN9QbBIAwdWELwNAEtRJwpbVDPTbZN/1+5HMBgm92twS0SZMKTS6K7gv1Q/1XwIu3ca3DtL6P4Hz2HlVmUFSQGRXnFTUg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 06:16:32PM +0800, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] mm: lockless LRU counter underflow wraps to ULONG_MAX on
>   !CONFIG_SMP
> - [Low] mm/vmstat: vmstat_refresh() warns on transient negative LRU
>   stats
> - [Low] mm: commit subject prefix mm/memcontrol: mismatches mm_inline.h
>   diff
> --
> 
> commit a24f6a4c56faf2531e82abb1319104f85ad71220
> Author: Kairui Song <kasong@tencent.com>
> 
> mm/memcontrol: allow update of LRU statistic without holding LRU lock
> 
> This commit adds __update_lru_size_lockless() in include/linux/mm_inline.h
> so callers that do not hold lruvec->lru_lock can update LRU statistics
> without relying on the lock disabling IRQs.
> 
> Link: https://lore.kernel.org/20261029204157.117879-1-joannelkoong@gmail.com [1]
> Link: https://lore.kernel.org/linux-mm/387237c3-c2f8-4782-9ba6-481f459cf7f2@linux.dev/
> 
> > mm/memcontrol: allow update of LRU statistic without holding LRU lock
> 
> [Severity: Low]
> Should the subject use an mm: or mm/mglru: prefix instead of
> mm/memcontrol:?  This patch only adds __update_lru_size_lockless() in
> include/linux/mm_inline.h and does not touch memcontrol or make
> mem_cgroup_update_lru_size() lockless.

It's not touching MGLRU code yet, and I think this is really trivial.

> > diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
> > index 27c7bba542bce..02a09a2aaf6cd 100644
> > --- a/include/linux/mm_inline.h
> > +++ b/include/linux/mm_inline.h
> > @@ -55,6 +55,23 @@ static __always_inline void __update_lru_size(struct lruvec *lruvec,
> >  				NR_ZONE_LRU_BASE + lru, nr_pages);
> >  }
> >  
> > +/*
> > + * __update_lru_size() for callers that don't hold lru_lock, so can't rely
> > + * on it disabling IRQs.
> > + */
> > +static __always_inline void __update_lru_size_lockless(struct lruvec *lruvec,
> > +				enum lru_list lru, enum zone_type zid,
> > +				long nr_pages)
> > +{
> > +	struct pglist_data *pgdat = lruvec_pgdat(lruvec);
> > +
> > +	WARN_ON_ONCE(nr_pages != (int)nr_pages);
> > +
> > +	mod_lruvec_state(lruvec, NR_LRU_BASE + lru, nr_pages);
> > +	mod_zone_page_state(&pgdat->node_zones[zid],
> > +			    NR_ZONE_LRU_BASE + lru, nr_pages);
> > +}
> 
> [Severity: Medium]
> Can temporary LRU counter underflow wrap to values near ULONG_MAX on
> !CONFIG_SMP kernels?
> 
> CONFIG_LRU_GEN does not depend on CONFIG_SMP.  On a preemptible UP kernel,
> a task preempted between updating folio flags and calling
> __update_lru_size_lockless() can race with lru_gen_del_folio() and leave an
> LRU counter transiently negative.
> 
> The vmstat and memcg stat readers only clamp negative values under
> CONFIG_SMP:
> 
> include/linux/vmstat.h:global_node_page_state_pages() {
> 	long x = atomic_long_read(&vm_node_stat[item]);
> #ifdef CONFIG_SMP
> 	if (x < 0)
> 		x = 0;
> #endif
> 	return x;
> }
> 
> zone_page_state(), node_page_state_pages(), and lruvec_page_state() have
> the same CONFIG_SMP guard.  Besides corrupting reclaim heuristics and
> /proc/meminfo, an unclamped negative file LRU count in
> global_dirtyable_memory() can make x equal ULONG_MAX so x + 1 wraps to 0.
> 
> That triggers a divide-by-zero in node_dirty_limit() or
> domain_dirty_limits() when vm.dirty_bytes or vm.dirty_background_bytes is
> non-zero.  Should the negative-to-zero clamps in these readers be made
> unconditional?

Actually, look at it again, this is a pre-existing problem: MGLRU's
walk_update_folio() already defers __update_lru_size() until
reset_batch_size(), which is a much wider window than folio_inc_lru_refs().
Reparenting may also cause temporary underflow.

I'll post a separate fix for this, as it's orthogonal to this series.

> 
> [Severity: Low]
> Will transient negative LRU counts trigger spurious pr_warn() messages from
> vmstat_refresh()?
> 
> When /proc/sys/vm/stat_refresh is accessed while a lockless LRU update
> leaves a global vm_zone_stat[] or vm_node_stat[] entry negative,
> vmstat_refresh() logs a warning because it only skips
> NR_ZONE_WRITE_PENDING, NR_FREE_CMA_PAGES, and NR_WRITEBACK.
> 
> This can also cause false failures in mm test suites that use stat_refresh
> to check for vmstat imbalances.  Should the LRU zone and node stat items be
> added to vmstat_refresh()'s skip lists?

This is really trivial, all mm tests tolerates some degree of delayed
counter update, and still we are hardly adding more latency.
And same as above, reset_batch_size() already defers __update_lru_size()
over a much longer window. A separate fix may help.

