Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1CA27606A338
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 19:59:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YvOq87Aw
Received: by kanga.kvack.org (Postfix)
	id 2FB666B05B1; Fri,  4 Dec 2026 14:59:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2D2ED6B05B2; Fri,  4 Dec 2026 14:59:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1E8DE6B05B3; Fri,  4 Dec 2026 14:59:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id A484E6B05B1
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 14:59:42 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 460DD12041E
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 19:59:42 +0000 (UTC)
X-FDA: 85507365804.02.8E6B5FB
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	by imf01.hostedemail.com (Postfix) with ESMTP id 6205B40006
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 19:59:40 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=YvOq87Aw;
	spf=pass (imf01.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.214.173 as permitted sender) smtp.mailfrom=ryncsn@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796414380;
	b=26KeBRx1EL7NeUSa8N54OX/lRj3z4plvML5w11mwpnbQKLnptksWcLmt/AaZuscI3lkECR
	V2x5Xq8GTYQL7KQASl7smzXO3DEqtCdz8ENs/8jc67li15IdG5Q2gt8d3OWgxaSM1SLIXs
	CrFUj8AZRhaee0r0Bb2Ilaom15BV6OA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796414380;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wUErhQhGGOzvcHQEcQBhVdIDjMTqzx5yZs3ypc8b7no=;
	b=qNtiZYZ+pEjeFfxLcTVParlCIlgDVS8Gmry1rViq1ejujyB4N18e3aPQNzIbCXjFqlP1OQ
	GqRUkcZqQXwAzI7ts5vP+jSOr9mQPQsCC1suPVE/24+JOymqBJxnaqtoxvTqoFD89DW1ZG
	A6U3WqpnkSx54OiBIfSWezOOb2Bi6bE=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=YvOq87Aw;
	spf=pass (imf01.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.214.173 as permitted sender) smtp.mailfrom=ryncsn@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f04f61282dso8696165ad.1
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 11:59:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796414379; x=1797019179; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wUErhQhGGOzvcHQEcQBhVdIDjMTqzx5yZs3ypc8b7no=;
        b=YvOq87AwCxEwh7to2GqsEYr3xv00QVhbOd5aP5DfDI1qsO7EaiL4JrdLSONwutOKTV
         hzQc13t4++sLV5P8Hd6mk83K2Lm7p4LPcFIkUyirfdBVIzsEb7PZTVnRpEybzue6fKup
         qHWFdniIMskCLoQQp/bapEvZZLAM78imNJe/i31or3sHyEwTXtLMC0jq78t8U1l4WSj2
         fuPZxVMt1/5WiLdGOd+sHb/u3sfH02/ipFRuLjubBLSK32vPt/km3lUztbwxSXfa66nH
         CnQ1Cy6slQPBVG8XG7XMayz9Q7ipb42+xKvl20aDj/gTDWx8Vz8DGlXcuCiBt4H+jgLr
         hK8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796414379; x=1797019179;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wUErhQhGGOzvcHQEcQBhVdIDjMTqzx5yZs3ypc8b7no=;
        b=lF+xcLbpAVPxwBPhl295gvL5ArbvbOdkIIbT6tR206kWJ0FzWu83uXuCRWVpXN6bvY
         em2vkjit2vW9R9jt1dM6JEXr0UNzn01Xt3JmDvzjxVivsdAR0+u5io0D+cn0/P6yGnqM
         EFQtgVJ02taPtTjHseAjjvThOzvsOXfL9oeW9a7vnVyTfl3kxEZlkqso8IzC2PvcJRX2
         uB6asE0GMm+BPIFnqsDXoKP6/8Yf1s8SBUTsOTs8kwA8Q0eROExeqP9oL+YwDJ7hhiSU
         Br3InSoX1edAmqbLR5TB0kp+dfGpS6StwJzx5+qYeC3+jgd0XUjzsdB3c2tBkPNpiC17
         8bMw==
X-Forwarded-Encrypted: i=1; AL+hErEGnUIeBQXNLNLCNf99TnsDfExJIK9nc1UDdOOI7dq84V0uu3lg3pFTOkwrnlDwXkm4fc/8Wa1zZQ==@kvack.org
X-Gm-Message-State: AB4q+uHP13S3HGlnERsJ5kHIvwKRkwyrHUJ9RwKKRq5pAmFRWVMdoQbM
	eCg28Nqzwnb2AjpcxHeJ1cbt/MMazwxg4veEJzFAnXp2V24JqsHBNKb4
X-Gm-Gg: AZFdTZf13AMfzkCMDSYMzJaU4y0tcOczSXv50MgwiOcWk3+CtVtVVUZ/idlycTbSR3+
	RK+8/5I2sh/7C+wNpNe52LfWtY8YkjfZhTBwdglKE9aA/EjaDTUWII+R+gvbLP4GPha/VCIkEkD
	D5GZAU1xaYRg6SHkEOOiynNDJsvYM8e1xyyPMjnxdWFejH0LNIx+nw4MFP23AGW1SUdl5R9r9BM
	CIgQGJoIINcAk7WT8WuoH5M9mEEKQgtBxEFWAJeAPck4jrfKeyC81igYuGZICURuIyVSrqrevv2
	dWTg+FGZwxQ1A1hdb1CXcxC0CBu+9EF/D5I37uiQQW0w3JBqYvXnT1MZqndu3PMhA9EJ2pRDxkh
	Eb4Rc1a5/cWVlAP+4B4he8n8wL7FPwdEDWMVg5SrA8Ve5OXYVZtSp3Sa+Ihtq/nGd2sX6O/ewKk
	4qkt9ZEnmNXnMQ4O1kG5p6Yy1J1GruyNppj+0oN3doa8D/tDtH9DsO6kUvzpuESTE9WBesbuNGs
	CoSAkJp6UCntUyIhoDRcNQNzXIpDX3/cgYy4qaVj0bztQk+aJ2HRQ0cAfNDt1l6KCP654cctF7u
	EJFI1tuU/eOYZsdEmiaUyXIdG0sgGrRtbF6Tz1qOMe48NkXobTI3E/rTfvQPMPHWQtIbRA==
X-Received: by 2002:a17:903:37cf:b0:2ed:c9bf:9570 with SMTP id d9443c01a7336-2f1ba174bf7mr29494915ad.26.1796414379058;
        Fri, 04 Dec 2026 11:59:39 -0800 (PST)
Received: from KASONG-MC4 ([101.32.222.185])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793f035sm18033425ad.45.2026.12.04.11.59.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:59:38 -0800 (PST)
Date: Sat, 5 Dec 2026 03:59:25 +0800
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
Subject: Re: [PATCH v8 16/19] mm/huge_memory: mark folio as accessed more
 accurately on split
Message-ID: <axL57yltmLTcHPY0@KASONG-MC4>
References: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
 <20261204-mglru-fg-v8-16-64f81c876c15@tencent.com>
 <sashiko-outbox-248708@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-248708@kernel.org>
X-Rspam-User:
X-Rspamd-Queue-Id: 6205B40006
X-Rspamd-Server: rspam03
X-Stat-Signature: q8xihhcw111arixq4t5ppbsofcbnhr7y
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796414380-737837
X-HE-Meta: U2FsdGVkX1+nh0uI5K73TWuJP713zs5Svf/ymSjF8EOB/6YI/qsmOsDoTmlWaNBVP7lKkNajLlrB6pmCZMXmzN/mA7dE04X6PAgix10L2p9ZSk+JVWycc4zant0CGHcEeO/ftsOa2WDa5yfjN2hnMFp9R7I48QKrqxDcB/sHvO7Nuhd0UFlGyqfViPoWI8TTYN2/j8++3cRa8IDyct+C2k06lRFqsQpuJWUxHbyK2VsS7g4Ige9BfLeCsd6kCr3rd9JOF7Kvs/qG83ozQTDTLkDWD7JDQy0Q2qui/LQOHvp3cKwtfufTgBDDH26NBdAlxsLI+PBgv6ApSLjpBZ2LYQjCmtPr1DP7hGAuBzSHv80VvPuZJA20fJvJowsyDtMohC1qT8jgZmwQ/lnV5HX8x2yXo0MDM6wy4Azo1p41wtuCTLmueRjFxogBn0rDTxaM0WuhktKtVyU2lnv7bgp4urBHD88ztaCamek9sHZKl0FRH/ZkS7Iw8O7riqiiJizcl2x062/RREip68nYImXqOsm17hnFnoftNaBCpr6nZfe2MJFBQusG0EnOvfR7si1EkTKzc4RLCT9548pEPGiM85mpy7Hl3HVK25Eu3bS7I/cvYdv9QPc3HOQo9UpdwoY/D4/f55BJprwUbPn3QiOtJhCOObWZjfvweqlf4xTVXGvK1WYLtBLyJmSmY8kW1ey0W8yXjTJgLH7WL3MRMsn4yxjXfppAmQMnpCiyeXAPysHduEL9pV4voSKXvF4KmG2GZ5APPHPpczq5uka/arTd6x0SQI/J65coy+86zaEN0Oyar/pvANPuItUaq80j9N/vZ3TmFxBde4T3Fz1JKTO2jNoTCmPkIKyuW8GQ8plBGFT5zK9reW/WzLKWuqBNlcdNIpx66ExCjzgle+8AaT/9N2ZYR32CFytK1Idwd/Dczb0nJQvF1eGcS5c+7voBL6SM5dwDhmqFGtQLMnsMTXQ
 /tjv3Mdy
 hCbE9t+1T/OA/eDapMUVjGqpKxB3uNBK5LBP47C2xK1tXP9HcFiYFaoWyuJs4N3brT4UL2hGZlzIb1MkeynWOBmySU0Bhh3EoEgM25cvbXyQyKVUDT9IAp9jueOzoEda+M29OjwheOmiDw6VcEa3iK3tUYm7c6E2SY3mGdkfB/elyMtyMNI+N/69zWv3isB36LLkdlz5dZN3UwVU3AekNO1nVv6UGMBVSL0yT4VRGa182VVOZ+o0mppZaM99FB6UH17kGm5jwsbHQ2KpbkGVG90o3ZCRWPrdwRmoRcuUGWLpVsOHvwhz3J/gyoht1VTFn8YCioXas2OpuIW78ELcY8hPTPAFQCkcNj53olwdf5i5tmPNPEY6t1jSftli47DlyNpg97nkBG5Fp8+MuqWkJgaJylGJ9fMLFxQWtUUB+FTnnNfGuj6hsWLJfu49tQFg156xLJZIIZIn4q17q2XLsX3EIzai4QAy24nCFhbzE5dRjR6fdHXW/MrVGjefc0ESecpMnLru9NOIdJjfRUQ4QvJVJPXwoSVsssu6tevQV3+7jhpp6WJyzu46kgl2o2rcjORXqtQEghglh5LucSemHTAVtfEHa/4I7OmopLt1FMYbpzFJ61iYNsEa1YpVMjTpXOPbUngvgVWc23aVmDOKjeU9GmupO6M5QQLv2ah5kyx1cDJEOe1QuEMgePT9fks+H5iEMDxmxN6agSO1ELZX7x3CYe8kvrBx5DIHhxG8gIQRU+wgbTYaFawLdgma+P9C+3u+ANrxcdxjKXFuVSlAH0gVapNqi+HibsF4X4rQFR+AtwhRjOwY9Zx16Lg8BIPvpA3Gl
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 09:41:30PM +0800, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] mm: __split_huge_pmd_locked() re-enables IRQs under
>   flush_dcache_mmap_lock()
> - [Medium] mm/huge_memory: calling folio_mark_accessed_vma() on non-LRU
>   DAX folios
> --
> 
> commit 10c876791c125736457511bf876f07949b94e3a5
> Author: Kairui Song <kasong@tencent.com>
> 
> mm/huge_memory: mark folio as accessed more accurately on split
> 
> This commit replaces folio_set_referenced() with
> folio_mark_accessed_vma() when splitting young file-backed huge PUD and
> PMD mappings in __split_huge_pud_locked() and __split_huge_pmd_locked().
> 
> > diff --git a/mm/huge_memory.c b/mm/huge_memory.c
> > index 415df65c14bdc..e9f9b924e08b1 100644
> > --- a/mm/huge_memory.c
> > +++ b/mm/huge_memory.c
> > @@ -3112,8 +3112,8 @@ static void __split_huge_pud_locked(struct vm_area_struct *vma, pud_t *pud,
> >  
> >  	if (!folio_test_dirty(folio) && pud_dirty(old_pud))
> >  		folio_mark_dirty(folio);
> > -	if (!folio_test_referenced(folio) && pud_young(old_pud))
> > -		folio_set_referenced(folio);
> > +	if (pud_young(old_pud))
> > +		folio_mark_accessed_vma(folio, vma);
> >  	folio_remove_rmap_pud(folio, page, vma);
> >  	add_mm_counter(vma->vm_mm, mm_counter_file(folio),
> >  		-HPAGE_PUD_NR);
> 
> [Severity: Medium]
> Should __split_huge_pud_locked() call folio_mark_accessed_vma() on
> non-LRU ZONE_DEVICE DAX folios?  __split_huge_pud_locked() only reaches
> this path when vma_is_dax(vma) is true, and __split_huge_pmd_locked()
> below also reaches it for dev_dax and fsdax PMD folios.
> 
> Because DAX folios are never on the LRU or in cpu_fbatches.lru_add,
> PG_lru and PG_active stay clear.  Under classic LRU, repeated young
> splits (such as madvise(MADV_DONTNEED) on a sub-PUD range followed by
> re-faulting) alternate between setting PG_referenced and activating.
> 
> On every second split, folio_mark_accessed() calls
> __lru_cache_activate_folio(), which takes local_lock(&cpu_fbatches.lock)
> under ptl to scan cpu_fbatches.lru_add, clears PG_referenced again, and
> calls workingset_activation().
> 
> When mem_cgroup_disabled() is true, workingset_activation() adds
> HPAGE_PUD_NR (or HPAGE_PMD_NR) to pgdat->__lruvec.nonresident_age,
> skewing refault-distance calculations for real page-cache and swap
> folios.  Skipping it for ZONE_DEVICE folios would avoid this.

This is a pre-existing problem too, zap pmd will call the same
thing. The consequence is again, barely observable performance
change, we should fix it seperately.

> > @@ -3235,8 +3235,8 @@ static void __split_huge_pmd_locked(struct vm_area_struct *vma, pmd_t *pmd,
> >  			folio = page_folio(page);
> >  			if (!folio_test_dirty(folio) && pmd_dirty(old_pmd))
> >  				folio_mark_dirty(folio);
> > -			if (!folio_test_referenced(folio) && pmd_young(old_pmd))
> > -				folio_set_referenced(folio);
> > +			if (pmd_young(old_pmd))
> > +				folio_mark_accessed_vma(folio, vma);
> >  			folio_remove_rmap_pmd(folio, page, vma);
> >  			add_mm_counter(mm, mm_counter_file(folio), -HPAGE_PMD_NR);
> >  			folio_put(folio);
> 
> [Severity: Medium]
> Can folio_mark_accessed_vma() re-enable local IRQs while
> flush_dcache_mmap_lock() holds mapping->i_pages.xa_lock?
> 
> On 32-bit ARM with CONFIG_ARM_LPAE and CONFIG_TRANSPARENT_HUGEPAGE,
> flush_dcache_mmap_lock() is xa_lock_irq(&mapping->i_pages).  When
> munmap() splits a file-backed THP VMA at a non-PMD-aligned address,
> __split_vma() calls vma_prepare() and then vma_adjust_trans_huge().
> 
> On !CONFIG_SMP with classic LRU, if the folio is already PG_referenced,
> inactive, and on the LRU, folio_mark_accessed() calls UP
> folio_activate(), which unconditionally re-enables IRQs:
> 
> __split_vma()
>   vma_prepare()
>     xa_lock_irq(&mapping->i_pages)
>   vma_adjust_trans_huge()
>     ...
>       __split_huge_pmd_locked()
>         folio_mark_accessed_vma()

OK... this just indicates another pre-existing problem IIUC:

__split_vma() / commit_merge() / vma_shrink()
  vma_prepare()
    flush_dcache_mmap_lock() -> xa_lock_irq(&mapping->i_pages)
  vma_adjust_trans_huge()
    split_huge_leaf()
      __split_huge_pmd()
        mmu_notifier_invalidate_range_start()
          might_sleep()                        /* sleep in atomic */
        pmd_lock()                             /* vs ptl -> i_pages */
        __split_huge_pmd_locked()
          folio_mark_dirty()
            __folio_mark_dirty()
              xa_lock_irqsave(&mapping->i_pages) /* self-deadlock */

Here is already broken. While calling folio_mark_access is quite common
under PTL, we are actually not doing wrong thing here. We need to fix that
bug instead.

