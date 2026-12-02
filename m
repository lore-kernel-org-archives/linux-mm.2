Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8E284606A327
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 17:23:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SulKvjI+
Received: by kanga.kvack.org (Postfix)
	id B3E0E6B0641; Wed,  2 Dec 2026 12:23:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AEF556B0642; Wed,  2 Dec 2026 12:23:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9DF606B0643; Wed,  2 Dec 2026 12:23:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 2B2A26B0641
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 12:23:55 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 9E01E40010
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 17:23:54 +0000 (UTC)
X-FDA: 85499715588.14.6B87EF9
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	by imf01.hostedemail.com (Postfix) with ESMTP id B007F40006
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 17:23:52 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=SulKvjI+;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf01.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.215.172 as permitted sender) smtp.mailfrom=ryncsn@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796232232;
	b=F9QPrUsOZ90EKn/yHrxVePamQS7YAIkjrEu1pX3OWOlOd8eOlekwxYlE9xBYkilB1MIe5Q
	4w+JRPGHUh9lyUXI04l7fht60SX07bz7NBcG5RvHa26y8vLnJgHqyYB0IzAjTX4oz+b9Bj
	W/tDiHAOE6u4qSZLlkqpg9Hyc55hKXM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796232232;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hfMZY6pWU9VuE8rbC+zq4eaIllsn7WtpGri93fUlVrM=;
	b=B55J6KLTSNefuNlmVtcRozdq0TWRR+RikEg8YqYonqSgGzShkaFIsA4qQtKSGmK7tMR2cE
	WBqyMHUy0j+vLJ6p2nJiAVCQMr3uii66CwDeXVpZvjNSaxvg4NzROMrXE4UFxarpudWlQj
	VMt7al4Ka94rK734gpANzWoEsUWOCsc=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=SulKvjI+;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf01.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.215.172 as permitted sender) smtp.mailfrom=ryncsn@gmail.com
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cd69954c755so9673966a12.3
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 09:23:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796232231; x=1796837031; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hfMZY6pWU9VuE8rbC+zq4eaIllsn7WtpGri93fUlVrM=;
        b=SulKvjI+k7eSTU/CPAyIFWHZI7Em8JN/52PBybCu6Rc7PrTJircQM/qUynGqoPERwY
         WjLU2ki9FH4fCqOVbsB8W40VWszeayRmWuJ1MZUpbzGBpWGBMpCGAM+NxFyUcXNj7VB6
         Fb+FhUA0nRfFVKhDu0xFLXhajoX7RibA75A99FZFMRuQhKaj6XiX+byWJybCIzdW0LkI
         4Yj/e9XkDJYsivDhM0cFLmRAb48hc05WXy+fSk2YNHTJhRl4n5Uqv3mu5maQckFf3rW5
         7sr3+eYYoQzoHycLA09MqmnU4QNGhI+02e/Gc28ztI9bywbm1el8yz1CA980eVLfHo5S
         lHNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796232231; x=1796837031;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hfMZY6pWU9VuE8rbC+zq4eaIllsn7WtpGri93fUlVrM=;
        b=BpufJ2furhB0GuXgpe7JD5tQNtgS7bPa5BZg/s1EIZmXLxerR8nc0BdaMrnezsLyOI
         /8a01nYrASdik3SKXuY1hSnzKwpT4YUucIJbxcTYAjJpsZfljq8QbTMKQPNcyGISHOsG
         vggPbqz+UtIlKvD4Z2rbQFPy+809UpVcB1hVFydy1E1o+5VTZ6HnqZBvymCG/kKCslWI
         qha8m853j92IL8GkwkwqXeyb8a1WLEFTC9dLD1GYIkEwIqXYdfsjvzQlGvthetpQ8dCn
         m89KCrld1Vc1y23hzIqDZqL85SL1lZlq1Ba3GFaZ2+oFj2TWWD0DHbjdGJEM9dC9Zy6A
         zlow==
X-Forwarded-Encrypted: i=1; AL+hErGybGCrnfT63bt37+ruxh7m1HTlBWNZBg0/qq4VLb5v5w/zdluFAUnBQBn5498L/kIaBGqId9qx7w==@kvack.org
X-Gm-Message-State: APuU4Z+wt8t71HaTkbnuMrcB5Z/HPocaKu2Zmwagf+x5K3mbnZ0uCStC
	g5D7TX1xHLl/mnpgwsO4i7S14l3BZp13m/kG0/uOEyOxhNGhg8aX7Jq8
X-Gm-Gg: AZFdTZcTSCnJvresXN5j60hgQK9ExxS9xhXjypSHMdTe2i/4lYuZBU+H+6JgQhpPH3m
	QMzUr2iNhj8ALBgywqLBpnl1UhuUbuYEhalN6XJmW/Q7CxtWt3ze7xuX5KgyvxoLURIbB/j2Q/q
	fyeXhieMlpTY9nukwrnw6zWXFLpF+Kmtg7ODQJtjnUAagE61uPpp9YwFCamdtyj7qs2jMsKXIMU
	kYuNIPyw7T0Vu5N0whnl/vQoqhT6PL5uxZ/YgRzbGHxCqBgHlzhLAofliNWNpgoNs45lgOY7prr
	L9zRi1T4kTc1oWQAEUPxnC95Ypxlv13QEExcZSzGbML2VFWwQ44LeBr8On1jC8q6qy+Df8AMY3i
	DT3vQ+KphLW0XurCKIBpcTCPOlAnZpHwMwZpUJD1Bd6oC64no2A/+jZzQqrnsKcitZl3u2thVHS
	thJNDmHBwvAIMLEsGADdyH5/Wrjn7kwiyHkbX6aUvUABvrSGBh5fR+e4eIiDWFZ7A6js746Gg1g
	3wUQneStC4PelM5fZxoexFqhkNJkB3LrwHRHP5+fU+kQQ6eO3nWs9XPjacutCrZxaHkVCO9TKKq
	cU2wDJprihS3nbyOUjVxEaWFWFlvdrqM/83u922E9+7PiLRtQ3XlNQKv8kSJphHlw1G/
X-Received: by 2002:a17:90a:ec86:b0:3b3:ab75:c940 with SMTP id 98e67ed59e1d1-3b41c9b2ddamr41570028a91.18.1796232231226;
        Wed, 02 Dec 2026 09:23:51 -0800 (PST)
Received: from KASONG-MC4 ([101.32.222.185])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7649efbsm119434a91.3.2026.12.02.09.23.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:23:50 -0800 (PST)
Date: Thu, 3 Dec 2026 01:23:36 +0800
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
	Zhao Zhenzhuo <zhaozhengzhuo@uniontech.com>, Lian Wang <lianux.mm@gmail.com>, 
	Joanne Koong <joannelkoong@gmail.com>, Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, 
	Maxim Muzafarov <maxmuzaf@gmail.com>, Tianyi Chen <hi@tychen.cc>, damon@lists.linux.dev, 
	Ridong Chen <ridong.chen@linux.dev>, tj@kernel.org, mkoutny@suse.com
Subject: Re: [PATCH v7 14/19] mm/madvise: adapt for LRU refs based operations
 for MGLRU
Message-ID: <axBTxVM89stA4yL9@KASONG-MC4>
References: <20261202-mglru-fg-v7-0-5965a96d86d0@tencent.com>
 <20261202-mglru-fg-v7-14-5965a96d86d0@tencent.com>
 <sashiko-outbox-244206@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-244206@kernel.org>
X-Rspam-User:
X-Stat-Signature: sxywgg9giu693etu8w53ugm7k6nqz5rh
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: B007F40006
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796232232-59224
X-HE-Meta: U2FsdGVkX18hx/xCa+lW3s2NzuRQu9gamHhKKPmc8wzU2fkz2OSanMRjhiSHWU7tvtadxUJHnpWbXWUASdLIXvMZd14CSIsl260+khmId0SBgzU17KR4BuZf6n7zKFAKuaY457CXq7oWsryccj57uyfhbqNyTof77TT/hClfCw+E+HL0bSFD7anG+971EP/8IrwTj6/ieZJkm4BQnDYTdzOvOFMMyrNp+NjFLlnmYeLOmgP9L6nBrb8zFsQvPIlK9F71Oh2ChBZBzOpiZpjfWo2csIVIWcMlw6MCXJ/Lv7Dn+a0Gc/fSLNNH2OCpZiSeYLxD0AJvuEG6GXGcmBwonqWh4E/WrwFJEENNdv673dwSQ/TrVed7xNQb9JXSGgRixTWORbponD9/4JWBCi9Wg74U5RY+B4RMYqKUG8o5Lk5QUS94wet/F1Ljd9wRP3d+qBE+ExUFf6DbwOF6Erj+v/24G74sNWGF5PxbKTsknUegxQ7BSRYwPI11NKLgKJgqfy7KIe8Q9x9FdY5QSUCLkbqbjhdfoz9/T/yvYpFjuxacyCwqCLkbBqTtTM0jmB3aBNs/9cj+MAQfkcOTocGQ4YZLBDkrINpbtBftYCIBBxi/iznyha0rEcnMKR2oKIPQpN0Qi0nysE89wG3drL6ytSGmJL6ZhlemA7E4FjfOF/vcBEnuLlu13k5KLE5MTzJAuhHywgws1XIQSQJTNmUljy6mMXQY6Y6l1h25Aswm/oFT/mfoFhJ9QNcJggekp+L/H2wvql/HmeXjMxu8XY+lNbhpub5eoRMI52ZpROaEI0B0LI073a21NOaMax+aHabbaGwYalunvl3coj+4iZbcnez13fwVHuaECN93hFjzeIzWfQ64s1f4SCdXgRgQ8aLd6ErgZxORo2WRxHdM33vyTMfJ06ae6RArlnGV4iUpBt7oa7U31j1DFiOFRAXN6MihUTGzuybEUwRzWHWZYJi
 1GW8uBkp
 ylZTHnVlXxtwJOdu0D1waoafnO4vTpveLHCn1sz3V+H8nd4g5LJ42ncEW4+CA8NWrPYxAHeeafHrmS8g25FWJpbhP+qUzrXDjEej/G8FVIs34r4ZYvPX94+YgCuFWX90UPT1GPNTECb8OmfubL3PGdoV3VmDcbeNXE06S6eqTRb9jrmR/d7N+Oamz2MVkhDrPs1I1TnbmVpehth1M2dnpNAEuBAz+IeVPf9EC5WTO205P6P7UmY3hQeAqDccQHD2G9ED6BEX1zmR0SueHZnXCZNGfUZyMkBafIQkBdZm7azaMi6XNnQi4hH8nBpRRCbjy71R40NEamqVX8N5WlgVKRBZDhZngGjQhA1sHEja3/n6NQ8g+GYu5SNK+fj6ruSm7hNPqz4NvG6pAYymGNUQZfX+TnUjFZOM8yI9hmjzT6o5dwbDzEfFt3VsxEuBVMUa6/9asoTZlScrBQrNgnRdIPuT/UbPibUAA/jWiuFXfhz0FFlWyZqlDkUV2UYnjo4uriX/RjoIVJTL4ktVIpgoxh3csY7hDAiCa6Av/CZf0EvGfTA6qC4VOrdXUf52HjY88L4WBPuw9MGIwV4MJxny4OpCsaHINmM6O8ioYlYCioaW5JQxPp7y6Oz1HGfOmkD+/SkDoTk3k1v2fA3MRlTQbDdpLP+OWlTeLKSeG5ZHILdPheLBAG2v3DFBjGLgg1rII+1xLDAa/5Ls0+u9Qmid+8UaYba+RLVIQH5VT6baJ4/w1GzAREOG+D3Cl75tTWMyt29nwh6SUX8U6Tdk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 08:31:15PM +0800, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mm/madvise: open-coded LRU and MGLRU ref manipulation in
>   mm/madvise.c
> --
> 
> commit afb8e93f4729e4e9ddecb1a2901862b67ca1c853
> Author: Kairui Song <kasong@tencent.com>
> 
> mm/madvise: adapt for LRU refs based operations for MGLRU
> 
> This commit introduces madvise_cold_prep_folio() and
> madvise_pageout_prep_folio() in mm/madvise.c so that MADV_COLD and
> MADV_PAGEOUT update folio LRU reference counts and workingset state
> appropriately for both classical LRU and MGLRU.
> 
> > diff --git a/mm/madvise.c b/mm/madvise.c
> > index 66600e82605c2..c6c2e8189f4b1 100644
> > --- a/mm/madvise.c
> > +++ b/mm/madvise.c
> > @@ -359,6 +359,38 @@ static inline int madvise_folio_pte_batch(unsigned long addr, unsigned long end,
> >  				     FPB_MERGE_YOUNG_DIRTY);
> >  }
> >  
> > +static void madvise_cold_prep_folio(struct folio *folio)
> > +{
> > +	/*
> > +	 * For the active/inactive LRU, a folio demoted out of the active
> > +	 * list should have PG_workingset so its refault is still accounted
> > +	 * as a workingset refault, and the referenced bit always needs to
> > +	 * be cleared even for inactive folios. For MGLRU, MADV_COLD clears
> > +	 * refs in folio_deactivate(); MADV_PAGEOUT handles refs after isolation.
> > +	 */
> > +	if (!lru_gen_enabled()) {
> > +		folio_clear_lru_refs(folio);
> > +		if (folio_test_active(folio))
> > +			folio_set_workingset(folio);
> > +	} else {
> > +		folio_test_clear_young(folio);
> > +	}
> > +}
> > +
> > +static void madvise_pageout_prep_folio(struct folio *folio)
> > +{
> > +	unsigned int refs = folio_lru_refs(folio);
> > +
> > +	/*
> > +	 * For MGLRU, clear refs below LRU_REFS_WORKINGSET and cap
> > +	 * the rest at it: MADV suggests the folio is cold, so the eviction shadow
> > +	 * should not record its hotness in the high tier counters, but
> > +	 * the workingset classification is preserved for PSI.
> > +	 */
> > +	if (lru_gen_enabled())
> > +		folio_set_lru_refs(folio, refs >= LRU_REFS_WORKINGSET ? LRU_REFS_WORKINGSET : 0);
> > +}
> 
> [Severity: Low]
> As reported by David Hildenbrand (Arm) on v6 [1], can the LRU and MGLRU
> reference, workingset, and young state handling in
> madvise_cold_prep_folio() and madvise_pageout_prep_folio() be moved into
> folio or reclaim helpers so mm/madvise.c does not have to branch on
> lru_gen_enabled() and manipulate LRU internals directly?
> 
> [1] https://lore.kernel.org/r/fe08f69a-0e62-4e4c-b87f-d4f3f9fb2a0b@kernel.org

This is not really an issue, it's a clean up, we will do later.
A proper cleanup may need more attention and review too since it may
change some more generic helpers.

