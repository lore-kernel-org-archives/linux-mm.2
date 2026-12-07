Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8D993606A322
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 02:45:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lNxwp5sj
Received: by kanga.kvack.org (Postfix)
	id AD7456B05B0; Sun,  6 Dec 2026 21:45:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A88336B05B2; Sun,  6 Dec 2026 21:45:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9761E6B05C7; Sun,  6 Dec 2026 21:45:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 6EFCB6B05B0
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 21:45:52 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id ECE30A0169
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 02:45:51 +0000 (UTC)
X-FDA: 85515646902.25.C5B2B9F
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	by imf23.hostedemail.com (Postfix) with ESMTP id 228CE140006
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 02:45:49 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=lNxwp5sj;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf23.hostedemail.com: domain of vernon2gm@gmail.com designates 209.85.210.174 as permitted sender) smtp.mailfrom=vernon2gm@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796611550;
	b=UG1D7y+XhgyzSNQqeb+F7JAJUk5FUNwJzWpVIPl+qQwqZMq22GCQpXnSKF3J69NdJeMqDH
	9AwD0FNvODZxxb6e3Mozykgn3kdaw9cbwEjHaFdAuo2uQAdw0vP0k5ZmF5PVnmpK3BxV/D
	A5eDQu+3vEMywvZC+xdkWjBfMT/d+d8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796611550;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yeo/ivXwKObtjL9NVj8zbkfoF7Y0XFErryLflKmvUl8=;
	b=Tzm4hkTLQsS5nEcYKjCx34yTw5UQbQnk0pSBXj0nRRcyQzk+cYD9wEjX/jluq2eyjrcEHy
	jfznYT4V6LB/x7oXjKt92VUkFItIp1PZGRF9LKhWKj2s0NY9YXXctoSc8hwq78JxieFsGP
	b+kz0ctAZg0n/LCnpNX7aoMcDVUYkeo=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=lNxwp5sj;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf23.hostedemail.com: domain of vernon2gm@gmail.com designates 209.85.210.174 as permitted sender) smtp.mailfrom=vernon2gm@gmail.com
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-89d6bd67045so1486167b3a.0
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 18:45:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796611549; x=1797216349; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yeo/ivXwKObtjL9NVj8zbkfoF7Y0XFErryLflKmvUl8=;
        b=lNxwp5sjD/j+JpmOG5ioRH2xqylB3DGa33C287dvwCR4n8zkIQoS0JFODSpJUja79V
         qeFBobb5ZIylCgYvRWQTlrgpnMgL9oAiodqy9wP4DfwInwv7rrd13hOJl5AyBONCCoAy
         BBuIBDe3cdO6DpzXqd5snRs673zvQOR8j/7vA56v1aKPtx+33F3k8Ng/6FCjoMw0FBys
         x1H5TpEZBSDmrD2NuAMhf/0ja+ro0NkYYMhzxbrbx2TIcetvCHqDsiU6UjKqMxud3+i0
         IjaXDol+Xr+7fR8B+riuY5qRbZDd6lLCF5VvuwIUTNghpRdjC1A1eof0y4mrhk6z0usG
         LXmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796611549; x=1797216349;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yeo/ivXwKObtjL9NVj8zbkfoF7Y0XFErryLflKmvUl8=;
        b=b9RuIgJl344Qp45o3Fhy83EsOZvj7SWW4geidA8RC8V9s+Of5iHWWngrhb5gDwF3+C
         sFy5Y4GhGWISoGu/jXw4VsAs6iYBiHSkhf4X6mNrkhAVC7tYGWvG8xAgwGbZSuZhwKsz
         VkmYbjImnP7UV09b3wFyXJpEfucYSKlkmBGCGq20t/a2gcP897rMW39WESSI+yrM4tBM
         PgB7w4T1iTHKZdVUKEB/qXzIQmjlY6FxdKbIhkY2sJfpBLXFpglqcF8/f6BgVyR+cVgU
         2gm2Vu2QjXDOFqTDY52+DUr48A7KhO1uaTXPRdAXwKa56Ji92WOBPtTP1mEJwCmbm8YU
         QqMQ==
X-Gm-Message-State: APuU4Z/YsVEUCvsJtjQ8B6pDfmHy1aqNVxtaAAGaRAEntotmVaEXf7mm
	Q6dS0ifKv/F15y+gMDeO2pW89s/KoBxxHwOt6QVYmCFI5UKH4MCbBKDt
X-Gm-Gg: AZFdTZfQiwpWm88UTb8mH7JEUZml3slSRk/GqPnG2u3L4Xe8VAe6pvdVqq82Vr7tgLA
	wEPk82Y7vh90CRg9HVVuIAh6bot0uwzlu82UQXQOuxFoKy+6i8SdI6M2Kb52LoF+ltg10kH1qPO
	rm9KM7XdROmMGCGOaVCRs4+8IDhAAsJdx7ylIYIOt7kDDWy32mqruZFHoX1D/aAstGAvjzO19JD
	FoWoRNWVp1Mis3eiESZXnxBJW00vFRXg7EvDKuMgj13/aAa3dHgCtI/7vg/LpZ5rfe+bkzd1YWy
	UT84FjzyDxojAWJPOr4JdFWT5uZw+hBElVhFc9pV2A3C9DrD62ouho+J3sDCqNhQsYRLuhgo04C
	EyrQBnC0pekjDoXqz9A/WiVSYMnYoHKdYBrGRQwQNe43E1DMellRPcU/ypDxaKZg/7li4mESf4u
	LyuQB45O6YM6hETJGek05CiUN1EwdYuLsIPgnyYHDqpItHF3sBZwZUWMw80mG5tJzQ8prEctuUX
	eRmzj4ekSoMQoj1VR7wt3G3JhZSky4vcgTtU/ENH7EmmZGHAbkwNsRbK75hhSf0SAS8lvOorSUI
	IW6ozIxG9pjTrr58CTHaUuQK3bVyuQj/W7hKFJslb8Q=
X-Received: by 2002:a05:6a00:4149:b0:8e1:e58e:75ba with SMTP id d2e1a72fcca58-8e1e58e76afmr1085390b3a.23.1796611548300;
        Sun, 06 Dec 2026 18:45:48 -0800 (PST)
Received: from localhost.localdomain ([240e:b8f:1df9:a600:c693:b19f:ada0:748])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e298b5517csm173753b3a.3.2026.12.06.18.45.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 18:45:47 -0800 (PST)
Date: Mon, 7 Dec 2026 10:45:35 +0800
From: Vernon Yang <vernon2gm@gmail.com>
To: kasong@tencent.com
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Muchun Song <muchun.song@linux.dev>, 
	Qi Zheng <qi.zheng@linux.dev>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Chris Li <chrisl@kernel.org>, Baoquan He <baoquan.he@linux.dev>, 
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
	Yu Zhao <yuzhao@google.com>, Zicheng Wang <wangzicheng@honor.com>, 
	Tal Zussman <tz2294@columbia.edu>, Kairui Song <ryncsn@gmail.com>, 
	Xiang Liu <liuxiang.277@bytedance.com>, Ehab Ababneh <ehab.ababneh@intel.com>, 
	Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>, Lian Wang <lianux.mm@gmail.com>, 
	Joanne Koong <joannelkoong@gmail.com>, Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, 
	Maxim Muzafarov <maxmuzaf@gmail.com>, Tianyi Chen <hi@tychen.cc>, Aveline Noir <jm5905938@gmail.com>, 
	linux-kernel@vger.kernel.org, cgroups@vger.kernel.org, damon@lists.linux.dev, 
	linux-doc@vger.kernel.org, Ridong Chen <ridong.chen@linux.dev>
Subject: Re: [PATCH v8 07/19] mm/mglru: frequency guided workingset promotion
 (MGLRU-FG)
Message-ID: <34630c50-3448-4afd-b69f-fc3ea7d5e20d@gmail.com>
References: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
 <20261204-mglru-fg-v8-7-64f81c876c15@tencent.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204-mglru-fg-v8-7-64f81c876c15@tencent.com>
X-Rspamd-Queue-Id: 228CE140006
X-Stat-Signature: cwioc3o8qhw7tm69fnx47agh8k5pscq7
X-Rspam-User:
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796611549-284186
X-HE-Meta: U2FsdGVkX18iFXFEWOmGUXObDiePVS+gq5gvADu2HnrSd4ohaS4hF+1mVenuUe/xNUrr2YvmkdveCErdmdRknDG7TkzAwE9Ir3GOPjYYBL3M33KkdL3+9lL0WUbsYuQaYKsoWCzGFLaN9h5Saq1m0Hu2SJIaExjnxnPuQl6KDASX3umntlFV5IZ3pYG7tkhNSLDlWuFu4lSnRz4o4w74i0ZSzMPpoLvNuYGGsPIkUBbMAo7QSeWCGLxONayt1NgUArlZLdUnLZLscCMwrpBhVeidmMQmo7KG4kUBN/wQUjlrdEzwox2VReT3y32ylPBUDejQ+FnwLRhj79XEOkV7jOC/hDiSYaC35XYYP7aW+C2BlpYKzxMytbZFbjPF//FQ+10FgtsX5LDMYtpXZ7vhC5u5HFs/rb4AVbBfUJ9Zc8PSkeK69Opv04oYtuHYRlTIv4lah6133IMf36eB4jLpD/QMe3bWEXmUBFa7/c4RCeiCa3baZ+FVZKNh7tp6DwLW2BnEbA2tgeQ4akX9C4XOP+C9/HYh/mChBcOCsA+7+yrBsflwdUznoY/KJlCGf4kP3TxXnBvYMvF2WMd+wIgCAk5i8TVd7GN+5v95R942+G5wqJhhv7TatqJsgl5+U/hPBQTm2ZNM5WTG7gNpO5ZzvOIdjUlDUASDUtHZdfr3vpdQmShdb8HkKBMw2goJdbZLvYSXTkaIuwJwMAS6el04Z+N7GCtItS4S8JXfJJtwLgLOxSK7+WyVgIMwmhceZNC0X7wztZgRvknck6YRqxCfYXm/kqxFKE/R+QKy8WVAZ5VDA7spMBCuXG7IxytySxCuBd4QduGfCBm7yxbxCt/7Ks/WSZGbzpeDPSP1AkkfRUqKo0bfRu022NkKYN3pIdqM/m/Yn54Tw21k+A1Fhy0YlFjq3w7j7+0e5sC5IKYaqK6cxGQB9HICj3RrA73YTj3iJxRRS6bKkBFw5PjQIK/
 YtC57jZx
 26XQEwtaFSNYkfLsGK61O9Pk5HzKpfqmf+8Zq8HHiHS1a8NYbsVPNV4t2GhLgYPOm7CdEa/IFFNc31T3IJlspt6cmopY2awEtZSBl99ZqFRQ6DU1YiqQ6CCv2iiN1pzgT/DPrpUIUtY9zuxsqGJmOQQj7d2sSM+U+KQgnNWZDRbP+lqxekL7nsG7Nxt5khvvyvqZLpTKUKuvNKxBy8gbRsW5ZTfxqVquM52JjYINk6SX/XFQKbz74K4ow/d2W9trHyCV2Tuutj7dmzF6m3HwWcjGgrNDR4qpsYc6mOPCtlzGx/8NlxLxHeAPRxS0ZQlA+pQmbHftzImQGSLSKgywQ3rxHHkzdbvUHjrx+mbkI4/X7kOzv/SdeviHPk/y/uT7Vbq4eQd9cl+vESRYkxX1YXmO7H3nDdqK/UUGVGMUqTyQoJH0l2kF2Qyy/JelqU0ayO9ifU+H1jHAGaa0mMaQtJcsNYKw7CrW+4JhoLyYk+9hyAGDP3rGfLfj7Ko6Nej0dpjNxEqZHdhmV3MaZTtvvIwLEy67zm1yKimduHJVtkfrDGc72ysFWpbGh54LRwpb3ECpjmTxyvUkLa7DeVYt8YelU64UGrKFdhfT8L/SG3zYOswfGRP2ZghUR8bXoHy2nNOA5izwX8QXY+qWggZBDXiLudJA45kwDkH6MNUQyWT0Ue4ed8193T2IKo9A83AhMqHIGBuTW+taMr2SF53rYRohKv2xNLNdp8PIpaKlA0RsL9DOc8lnfbG7UAmmnqhPGd/ayLrWRn82bdMdeF7v+Xk873V1iZkkL1/stXhUTnVWBosUN3cww/KyoUuWvv5K8ggl2cmPd7gLXJxahCs2HVN2C3w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 01:02:38AM +0800, Kairui Song via B4 Relay wrote:
> From: Kairui Song <kasong@tencent.com>
>
> Complement MGLRU's eviction-time tier-PID protection with access-time
> frequency-guided promotion.  Introduce a unified set of helpers based on
> the referenced (access) count of a folio.
>
> Like LFU, this uses access frequency to distinguish hotter folios, but it
> still reclaims by generation: the generation and the bounded refs together
> form a "logical refs" count.
>
> Accesses increase refs; refs crossing a threshold trigger promotion, which
> moves the folio one generation newer and caps its refs at a lower
> threshold, so a folio in a newer generation with lower refs is hotter than
> a folio in an older generation with higher refs.  Gen aging then lowers
> the logical refs without updating every folio.  Accesses from the page
> table and from file descriptors are balanced with defined rules.
>
> This limits protection from old hotness at close to no overhead, and
> enhances MGLRU's ability to distinguish hotness levels over a much larger
> range.
>
> A folio's refs still map to a logarithmic tier just like before, but with
> more formal bit definitions and more finely defined thresholds:
> LRU_REFS_REFERENCED (1), LRU_REFS_WORKINGSET (2), LRU_REFS_PROTECTED (3),
> and LRU_REFS_MAX (7).  The PID controller can still operate coherently
> with the new FG promotion, but the protection ratio is softer (2:3 -> 1:2)
> since proactive promotion is mostly good enough.  The setpoint now also
> spans the cumulative mass of the tiers below the candidate instead of tier
> 0 alone, as the new thresholds are fallback tiers that a folio never falls
> below.
>
> By making use of the newly defined thresholds, simplify MGLRU's usage of
> PG_workingset and PG_referenced: they become the low two bits of the refs
> count, with the higher bits provided by LRU_REFS_MASK.  This reduces
> MGLRU's original refs count bit usage by one, since only one extra bit is
> now needed to record a max referenced count of 7.
>
> This doesn't affect classical LRU, and it addresses several shortcomings
> of MGLRU's file-descriptor cache protection:
>
> - Long feedback loop: protection is only activated after enough re-faults,
>   by which time the hot folios are already evicted, or no longer hot.
>
> - Limited tier resolution: once the refs count saturated, MGLRU could no
>   longer distinguish hotter folios within a tier.  PG_workingset also
>   forces a folio to stay on tier 3.
>
> - Eviction hotness reversion: because PID protection activates upon
>   eviction and always targets the LRU tail, it tends to protect cold tail
>   folios at the expense of hotter head folios.  Once the tail folios
>   consume the PID protection budget, head folios lose their protection.
>
> - Additionally, the PID cannot distinguish the access time of folios that
>   share the same reference count, and there are only 4 tiers.
>
> To achieve a frequency-guided framework, this commit introduces and
> reworks the LRU_REFS related helpers and definitions. Most of the work
> are done by the helpers below, check their inline comments for details.
> They collect references from different access channels, following the
> same rule but different context:
>
> - folio_inc_lru_refs(): Called on any cache access (folio_mark_accessed)
>   or page table access.  This is the main helper: it promotes folios
>   according to their access frequency. This performs lazy promotion.
>
> - folio_inc_lru_refs_walk(): Used by the PTE walk path during aging and by
>   the batched look-around, both without the LRU lock.  This also performs
>   lazy promotion.
>
> - folio_inc_lru_refs_isolated(): Used by the rmap check before eviction.
>   The folio is isolated and hence this doesn't perform promotion by
>   itself; the folio will be added back to the right gen upon return
>   according to the refs and PG_active placement hint.
>
> Refaults restore the saved refs, capped at LRU_REFS_PROTECTED.
> Fault-driven refaults with prior references also set PG_active, keeping
> the stronger protection for page table access.
>
> Consequently the placement hint for newly added file folios also uses
> LRU_REFS_WORKINGSET instead of PG_referenced, so a folio accessed only
> once now starts in the oldest generation rather than the second oldest.
> The previous one-generation grace was an artifact of the fault bias which
> is well described in the cover letter of this series, and it depended on
> LRU drain timing.
>
> PG_workingset and PG_referenced are no longer independent flags under
> MGLRU, so existing raw folio_test_*() callers need to be adjusted, which
> is covered by the following commits.
>
> Tested-by: Andrew Morton <akpm@linux-foundation.org>
> Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
> Tested-by: Wang Lian (ByteDance) <lianux.mm@gmail.com>
> Tested-by: Tianyi Chen <hi@tychen.cc>
> Signed-off-by: Kairui Song <kasong@tencent.com>
> ---
>  include/linux/mm_inline.h | 107 +++++++++------
>  include/linux/mmzone.h    | 126 +++++++++++------
>  kernel/bounds.c           |   2 +-
>  mm/folio.c                |  49 +------
>  mm/vmscan.c               | 342 +++++++++++++++++++++++++++++++---------------
>  mm/workingset.c           |  47 ++++---
>  6 files changed, 418 insertions(+), 255 deletions(-)
>

I carefully reviewed each patch, and the overall design is excellent.
Thank you very much for Kairui's hard work.

I also tested it on my Fedora workstation, and the performance gains
mentioned in the cover letter (SQLite+grep, FIO, build kernel) can all
be reproduced normally.

LGTM, Thanks!

Reviewed-by: Vernon Yang <vernon2gm@gmail.com>

--
Cheers,
Vernon

