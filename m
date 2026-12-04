Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B96AD606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 15:46:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oqyvI5Yy
Received: by kanga.kvack.org (Postfix)
	id 8185F6B05BA; Fri,  4 Dec 2026 10:46:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7C8386B05BD; Fri,  4 Dec 2026 10:46:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6B75C6B05BE; Fri,  4 Dec 2026 10:46:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 4170D6B05BA
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:46:23 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id B29EA12046E
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 15:46:22 +0000 (UTC)
X-FDA: 85506727404.27.95CDD1C
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	by imf12.hostedemail.com (Postfix) with ESMTP id CC7D24000D
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 15:46:20 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=oqyvI5Yy;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf12.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.216.43 as permitted sender) smtp.mailfrom=ryncsn@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796399180;
	b=thArpsX6nc+MLPIVNDQk2A1mCJG2O44twlvE+cTaUweZmrJ+GvnrwSTprGSi/NoqCHnWjN
	0McbhXtKbXI4FkQI4KjuIH/7B9Z73Z74B6p1hKTWA37JgeHl1++2QcZZiHFZO1zpdwaC6n
	oljxBSNjis0cU2Er8a5gH2qDcUxGP5g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796399180;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wqD3Hucb4Xcwf2RzNpK4Uoz0fQmdkob4lkC3Sgpmja0=;
	b=qk3887rF0COR21ad/JnPOyzQnZ+NmEcb0Yxysct78GeVc1q8ZmyNM55lGN2kPCeP3rXTBm
	eai3IJ68cJBLDutyFapJMHfm7dbW1Z+pLbvcM3qvr2xixkY8g9W7GqE9enlybkIpOK5xDZ
	xe7LPPFempKRpoGYVTMFK0bjAqv8k+A=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=oqyvI5Yy;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf12.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.216.43 as permitted sender) smtp.mailfrom=ryncsn@gmail.com
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b53db3d0a5so561681a91.0
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 07:46:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796399179; x=1797003979; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wqD3Hucb4Xcwf2RzNpK4Uoz0fQmdkob4lkC3Sgpmja0=;
        b=oqyvI5YydCsBw21nVA9DSww7m89HwYY6CF6jPWUFaQdhierfs8XczTY4rf2LZNtih+
         eUG0QUxyVSfCNQr7MQqdZ4qJFrJy23gQiodyZgAK7Kn4KBecGi6k0jiudrvYsivgenFk
         3TZg+WZ3yT8v75pzkcek6VsvVkWQpHne0HVSs58ykx/ij8EI8byaRIN4XMZTrEl24JJl
         jsHNy396FfYkrEbCXovL+V3T5k6zEflbdLy6hHYGeXFhCjgpB1AWxteiOCQK+xWHqTc+
         lUQTT875NXVnWJL8mNSamljIKzvv+RJAbWYj3RiAwif6H5HzKZkGUUCMSGG5zRBNEmEl
         4pcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399179; x=1797003979;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wqD3Hucb4Xcwf2RzNpK4Uoz0fQmdkob4lkC3Sgpmja0=;
        b=x2dmclEQwosQsSK/prgLBAhjRdV1dW3eqrJmrnSfFab0qlNLMrTcleVZBzB+suDNjO
         HG6+vLroFm4DOXUonSGh8KsUzNLqzUhf4Voia8DXuRKW9Zk+sAdzD4nglVNV9VF6b1FU
         ne57LqZ9gK3mDgr+W4k09oy3DujN3Y4kZd69uKKd++Q6TMvn4c3N+JPYoBZGmCcBOwF+
         Xmd7ab3p+WYsv13tyFBlpzof5HOepPsx6CRRnyaUeFryunWEluZ5XGAe3XdcfoZGqlIA
         0jT5A9I8j0zmIFZCegl4p84F3/Ji8xWmE+O5pXe1PUgvyCSzZ4COinNC3LoI2bb/u1Nc
         M+FQ==
X-Forwarded-Encrypted: i=1; AL+hErHYOppI2Ho8l7TkH84E/ea/J0ieT1tGuUo9GdGY308zQDU5tJAbnzvDTnirgw4QQZv9QC1BKdgHkw==@kvack.org
X-Gm-Message-State: AB4q+uG2gb+uiz7v+HTsfTzes3CFZV5pQSEZ+AK7/YN70T7wPowhlK9c
	9YBUcgF31NfFl4kF1KZiq9PTiCbEHO5QIbeQ54D99yPk4NtQZL3Cbeym
X-Gm-Gg: AZFdTZcDFNvWBnDKORqEHxC4e2rSxwae9pLdRd4Yh7FuEkfZA+4U88unFopr/ksnoVf
	xTmnelbwEqjTe9r/GVCkD59YpCNDt7GSGaSNkiFEoW1Vme0eqnC2BqHFSL750sfUvYTP6F7lQpk
	3+U04nO820qthNuoF/HzUoreFaD0/2gQnoiBwWR+CWk+3HDeBFdNR0UP4q3Vj2DuY/1tOvg/tN6
	JsHTaiD7N9wL1KyJ4xui8smLww4CmKiLLOElHvynhnjEuJYbHaJsHSHx8b5/NG/p3hMU3b0XlrD
	prQLtIOKlM8HlHO7O/x+1Kmd9B981kS0kPeXNg89Gf2/ejbKbncL8+IKGMAFL0nCkWQ2OH/omdY
	o2XYPKzIgmwNA7SxRXjmPcVTkUNVeLUBJIgEy4gk+V7eMk0Z43xAHUhKZc76PcmXMesW7g/YjUj
	OTz9T4dHnkXgdZCFeHE4FfVKmkilJctpUWFpsBCC+YsWn0jIWIiUS6X2LpNbhejxjCWQEU7hdcf
	c777WmyCoWHnakGo5T+dvbYDGMqV45a6IT4A9DSXWz0v+h1oM6H+dolasm48ep5wb5Kpk4MSeIP
	yJxrdmmufj/FP2AmJB7ofgJ7grsiVu21KgFpQRg/fQK0988KXFvDoD9OJcz/c+3df7i7
X-Received: by 2002:a17:90b:1e53:b0:3b5:32db:117 with SMTP id 98e67ed59e1d1-3b5e063e1f3mr1937961a91.53.1796399179296;
        Fri, 04 Dec 2026 07:46:19 -0800 (PST)
Received: from KASONG-MC4 ([115.171.41.91])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d9893asm9865215a91.16.2026.12.04.07.46.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:46:18 -0800 (PST)
Date: Fri, 4 Dec 2026 23:45:58 +0800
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
Subject: Re: [PATCH v8 07/19] mm/mglru: frequency guided workingset promotion
 (MGLRU-FG)
Message-ID: <axLSTpgRQRsf2W91@KASONG-MC4>
References: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
 <20261204-mglru-fg-v8-7-64f81c876c15@tencent.com>
 <sashiko-outbox-248582@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-248582@kernel.org>
X-Stat-Signature: fm7k89c5d3hfreax3imp8xeq4bdf7xce
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: CC7D24000D
X-HE-Tag: 1796399180-16698
X-HE-Meta: U2FsdGVkX19TQ94YKGthWj+GYrkQMT6usffid43WjImpwn7cTw5X3M0bA4tVWVVvx3L252gEuNsgQyxubyLxU6xOh1TECZHSYuMigrUewl/c9IYyWi83SKqvQCBsSTB/jHxb6dqRjxBP5X8InNy4NuBymEkxJN8DnN0lrPJe/+nG58ywQTMgCf7lueYnBbk6RWuhYZN3qlRmpuRwY5skj+A3WO+OnlOddCar2zbF4oveDImWyVSaOLEmNFBJ4aeqztjOZValLXCZEH7CIFcCJcM8RuZ8GAbKcDKgWsB+sJS52iSgTHLkodyW1HMe2gzFf54GSoTEB5Et9NBmSaI88o/ilxfYIpe4UvXJyeB11K09e7598QWTDGTx+IXxlAuy9cti2ZUlL0AQDJ4mUK4+R0GcY8/B10jSLMzZj46Vq7yguLXX2gjkIxO2N1YSh1yBrpkNuEgyZs/1DS/zQaVpF1/hpHbx7lpwOpp3EWiClO7maaG0pH5XU+JBWhwBlzZYVX5xp/NAKS8oXT69FK34EnxYzoKwfT1stJHgwZYoAPEoE9Kdc1GfxMDMUITR1g1xsGgDRoNOhY9/JoI47uFmKVgcFquHVotp2d07i12f0gX7xmsA1imWeXQ7knOyWSNxVhuZm7ipc9z5yIrfFYmLWSGTid06IUiN7teqHWc2FtOO9eRBADtOoNtOW0R8g3wzJTMkcPIFX5lyneImm+uWy9hXefhsVhd4O0xURxfmiXfibh+wjvZv15vG64nVcdtVl4JXfAl2/5TYKVlXEtabdsGxFSaR4bhiTOQ9Fyo10nkmW71p+yRDhPpqQSJePGr6sZiFvu/h+Z5qMmkj/6E4GauM8vLwInlghQ79cqFe1+b0eP3ARedW3rslpnhYiodh+3L+XtQI7B9AVdjDGzC2gnheVcFuEpKfYwVubi3Z+VrBLwmkGEy+1JeXucPCN3kWQQUvvx7317a9Cnv2Wwq
 YtsDYex3
 krjLXyq/QhER2kF+Co9I6KF1XDLcBJkW/ePt6qJ80NxHCtuafaOr8Ve74it69P+p+SA6ez9M47Nw7KkPTKt2IJE/7PWIUthWCiIJ08wUjXEFR/3i45J5d+bUsSEGjJFOICiXapHvkPQdL3ZSX/62ad+VcQC+SSKw3ztPPzPpxbOjA3oD/bwIfVzkU9VPy/fbwSnaDCeaKCss2tFZ2MwlxqsS3bxav6uKGPhR4zX3UD2CH1kXoajSxcHvO3Da7If94XA0KfA1Jfyadh1DBgQFbGrIiSz8bCs34gaYcV7Qtcqv0KfVA0n8y7dumDa3HdfCnLiwU9kzY1LT3gbtznsW/YGirYbr48XLkgJqWHj7KYmqIkW1MCyEaS6A5C1Y5q3rGCm2zpGXIxO4bn4+1zT9tUCefCsY4YJrniKaj+62XiIoeeYMGq6SgAUpF9LVn+coDf/r8dOnuUKJ1dFzl697tcCM4Tj7mmGT/tFtOsgqL/XhOmjZgdy7eVQuU2x46L8Bleej6NczWEp3BIHoJDNs/ShHT7m2hgdasjw7HGMm5dyLY6ZEqPlWMcdZRfRPa+HfY8feiWqgoY/awLNFneIjfwIFRbzakQfGlsBGwdOEXOe6KhXeQ1miCqgCFWhEZA9+vt/ezYkYJRVRejx2PvitWFqifG/QE83dL5Dct3G/yOkB8xSnxXEtcdXSH8nBvJ8Krc3UbhurSqTk4Vqe4qdYxRoqGXj1CeM9MYlO1y2I2qrZDsWADoRSZUdbr3tC9xwQK0LH8DXngEzgwfG0UVVHViUOZiPrUHA4P393y+pOK7tJZHd+n5jcLoghthfoZBCkH+dEl
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 07:59:33PM +0800, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 6 potential
> issues to consider:
> - [Medium] mm: folio_inc_lru_refs() splits nr_pages on dying memcg
>   during MGLRU disable
> - [Medium] mm: missing barrier and max_seq recheck in
>   folio_inc_lru_refs_walk()
> - [Low] mm/mglru: non-atomic refs cap in evict_folios() can clobber
>   concurrent access
> - [Low] mm/mglru: folio_inc_lru_refs_isolated() cap overwritten in
>   evict_folios()
> - [Low] mm: folio_inc_lru_refs() loses promotion hysteresis when
>   LRU_REFS_WIDTH is 0
> - [Low] mm/mglru: mislabeled generation columns in lru_gen_folio_seq()
>   comment
> --

That's a lot, I took some time to look through, and they are either
non-issue or pre-existing, and in fact we even somehow partially
fixed part of them.

> 
> commit f60ab4b20362a3e3a11b61fa80e017171cf6f339
> Author: Kairui Song <kasong@tencent.com>
> 
> mm/mglru: frequency guided workingset promotion (MGLRU-FG)
> 
> This commit introduces frequency-guided workingset promotion for MGLRU,
> encoding PG_referenced and PG_workingset as the low two bits of the
> folio refs count and adding unified folio_inc_lru_refs*() helpers to
> lazily promote hot folios across generations.
> 
> > diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
> > index a86f680f12571..3cdad5765b58d 100644
> > --- a/include/linux/mm_inline.h
> > +++ b/include/linux/mm_inline.h
> 
> [ ... ]
> 
> > @@ -325,27 +351,28 @@ static inline unsigned long lru_gen_folio_seq(const struct lruvec *lruvec,
> >  	int age;
> >  	int type = folio_is_file_lru(folio);
> >  	const struct lru_gen_folio *lrugen = &lruvec->lrugen;
> > +	bool workingset = lru_refs_is_workingset(folio_lru_refs(folio));
> >  
> >  	/*
> > -	 * +-----------------------------------+-----------------------------------+
> > -	 * | Accessed through page tables and  | Accessed through file descriptors |
> > -	 * | promoted by folio_update_gen()    | and protected by folio_inc_gen()  |
> > -	 * +-----------------------------------+-----------------------------------+
> > -	 * | PG_active (set while isolated)    |                                   |
> > -	 * +-----------------+-----------------+-----------------+-----------------+
> > -	 * |  PG_workingset  |  PG_referenced  |  PG_workingset  |  LRU_REFS_FLAGS |
> > -	 * +-----------------------------------+-----------------------------------+
> > -	 * |<---------- MIN_NR_GENS ---------->|                                   |
> > -	 * |<---------------------------- MAX_NR_GENS ---------------------------->|
> > +	 * +------------------------------------------+------------------------------------------+
> > +	 * |     Accessed through page tables and     |     Accessed through file descriptors    |
> > +	 * | promoted by folio_inc_lru_refs_walk()    | protected by folio_inc_lru_refs/inc_gen  |
> > +	 * +------------------------------------------+------------------------------------------+
> > +	 * | PG_active (set at isolation or refault)  |                                          |
> > +	 * +--------------------+---------------------+--------------------+---------------------+
> > +	 * |     LRU_REFS_MAX   | LRU_REFS_WORKINGSET |    LRU_REFS_MAX    | LRU_REFS_WORKINGSET |
> > +	 * +------------------------------------------+------------------------------------------+
> > +	 * |<-------------- MIN_NR_GENS ------------->|                                          |
> > +	 * |<----------------------------------- MAX_NR_GENS ----------------------------------->|
> >  	 */
> >  	if (folio_test_active(folio))
> > -		age = MIN_NR_GENS - folio_test_workingset(folio);
> > +		age = MIN_NR_GENS - workingset;
> >  	else if ((!folio_is_file_lru(folio) && !folio_test_swapcache(folio)) ||
> >  		 (folio_test_reclaim(folio) &&
> >  		  (folio_test_dirty(folio) || folio_test_writeback(folio))))
> >  		age = MIN_NR_GENS;
> >  	else
> > -		age = MAX_NR_GENS - (folio_test_workingset(folio) || folio_test_referenced(folio));
> > +		age = MAX_NR_GENS - workingset;
> 
> [Severity: Low]
> Are the four generation columns in this diagram mislabeled?
> 
> The code branches on workingset (refs >= LRU_REFS_WORKINGSET), placing
> folios with refs >= LRU_REFS_WORKINGSET into the 1st and 3rd columns
> (age 1 and 3) and folios with refs < LRU_REFS_WORKINGSET into the 2nd
> and 4th columns (age 2 and 4).  Labeling those columns LRU_REFS_MAX and
> LRU_REFS_WORKINGSET suggests that LRU_REFS_WORKINGSET goes into columns
> 2 and 4 instead of 1 and 3.

I think this is fine, it's mostly left as a demonstration of how we would
extend the usage when we have more than 4 gens, and yes we are deciding
whether the folio goes into the oldest or second-oldest generation by
LRU_REFS_WORKINGSET.

> 
> [ ... ]
> 
> > diff --git a/mm/vmscan.c b/mm/vmscan.c
> > index c1b24e4029e2b..d0cc88bb9e085 100644
> > --- a/mm/vmscan.c
> > +++ b/mm/vmscan.c
> > @@ -818,38 +818,207 @@ enum folio_references {
> 
> [ ... ]
> 
> > +		if (!lruvec) {
> > +			lruvec = folio_lruvec_live_get(folio);
> > +			spin_lock_irq(&lruvec->lru_lock);
> > +			lrugen = &lruvec->lrugen;
> >  		}
> > +		max_seq = READ_ONCE(lrugen->max_seq);
> > +		max_gen = lru_gen_from_seq(max_seq);
> > +		if (old_gen == max_gen)
> > +			goto out;
> >  
> > -		folio_set_lru_refs(folio, 1);
> > -		return false;
> > -	}
> > +		if (flags & (LRU_REF_MAPPED | LRU_REF_EXEC)) {
> > +			/* Promote second page table access or executable */
> > +			if (refs > LRU_REFS_REFERENCED || flags & LRU_REF_EXEC)
> > +				gen = max_gen;
> > +			/* First access only defers eviction of an old generation */
> > +			else if (lru_gen_is_old(lruvec, type, old_gen))
> > +				gen = (old_gen + 1) % MAX_NR_GENS;
> > +			refs = min(refs, LRU_REFS_PROTECTED);
> > +		} else if (refs > LRU_REFS_MAX) {
> > +			/* LRU refs counting overflow, bump the gen */
> > +			gen = (old_gen + 1) % MAX_NR_GENS;
> > +			refs = LRU_REFS_PROTECTED;
> 
> [Severity: Low]
> Can this lose promotion hysteresis when LRU_REFS_WIDTH clamps to 0?

Honestly, MGLRU never works well when LRU_REFS_WIDTH clamps due to
page-flag bit limitations, and we are working on avoiding that. It would
have to either lose promotion or over-promote, neither is a good thing,
and I should aim to avoid LRU_REFS_WIDTH clamping in the first place.

> In include/linux/page-flags-layout.h, LAST_CPUPID_WIDTH is allocated
> before LRU_REFS_WIDTH.  On 64-bit arm64 configs combining CONFIG_LRU_GEN,
> CONFIG_NUMA_BALANCING, and KASAN tags (for example CONFIG_KASAN_HW_TAGS
> with CONFIG_NODES_SHIFT=8 and CONFIG_NR_CPUS=4096), LAST_CPUPID_WIDTH
> can consume all remaining page-flag bits, clamping LRU_REFS_WIDTH to 0.
> 
> When LRU_REFS_WIDTH is 0, LRU_REFS_MAX evaluates to 3, which equals
> LRU_REFS_PROTECTED.  Once a non-newest-generation folio reaches refs 3,
> every single FD access overflows refs > LRU_REFS_MAX, advances gen by
> one, and writes back refs = 3, promoting the folio straight to max_gen
> at one access per generation.  Reserving __LRU_REFS_WIDTH ahead of
> LAST_CPUPID_WIDTH in include/linux/page-flags-layout.h would prevent
> LRU_REFS_WIDTH from collapsing to 0.

And it still works even with clamping, taking bits from other fields may
not be a very good idea, so we should evaluate that separately later.

> > +		} else if (lru_gen_is_old(lruvec, type, old_gen) &&
> > +			   lru_refs_is_workingset(refs)) {
> > +			/* Defer eviction of just accessed workingset */
> > +			gen = (old_gen + 1) % MAX_NR_GENS;
> > +			refs = min(refs, LRU_REFS_PROTECTED);
> > +		}
> > +out:
> > +		refs = min(refs, LRU_REFS_MAX);
> > +		lru_set_refs_flags(&new_flags, refs);
> > +		if (gen != old_gen)
> > +			lru_set_gen_flags(&new_flags, gen);
> > +		if (new_flags == old_flags)
> > +			break;
> > +	} while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));
> >  
> > -	/* Promote on second access */
> > -	if (folio_lru_refs(folio) > 1) {
> > -		folio_set_workingset(folio);
> > -		folio_set_lru_refs(folio, 0);
> > -	} else {
> > -		folio_mark_accessed(folio);
> > +	if (gen != old_gen)
> > +		lru_gen_update_size(lruvec, folio, old_gen, gen);
> 
> [Severity: Medium]
> Can folio_inc_lru_refs() permanently corrupt lrugen.nr_pages[] on a
> dying child memcg and its parent when MGLRU is disabled?
> 
> While a child memcg C has CSS_DYING set after kill_css_sync() but before
> mem_cgroup_css_offline() runs, its folios still sit on C's lruvec.
> folio_lruvec_live_get() redirects to the live ancestor P, and
> folio_inc_lru_refs() never checks lrugen->enabled, so it applies the
> -delta/+delta generation shift to P while the folio stays on C:
> 
> CPU0                              CPU1
> rmdir(C) -> kill_css_sync(C)
>   (sets CSS_DYING, queues offline)
> folio_mark_accessed(folio)
>   folio_inc_lru_refs()
>     folio_lruvec_live_get() -> P
>     updates folio gen: old -> new
>     lru_gen_update_size(P, old, new)
>                                   lru_gen_change_state(false)
>                                     cgroup_lock()
>                                     disable LRU_GEN_CORE
>                                     drain_evictable(C)
>                                       lru_gen_del_folio(C) (subtracts new)
>                                     cgroup_unlock()
> css_killed_work_fn()
>   mem_cgroup_css_offline(C)
>     memcg_reparent_objcgs(C)
>       !lru_gen_enabled() -> skips lru_gen_reparent_memcg()
> mem_cgroup_free(C)
>   lru_gen_exit_memcg(C)  <-- VM_WARN_ON_ONCE on non-zero nr_pages[]
> 
> Because drain_evictable(C) debits the post-promotion gen from C and
> memcg_reparent_objcgs() skips lru_gen_reparent_memcg() once MGLRU is
> disabled, C is left with +delta/-delta balances that fire the
> VM_WARN_ON_ONCE in lru_gen_exit_memcg(), and P keeps the opposing skewed
> nr_pages[] counts permanently.

I believe this is a pre-existing issue too: reset_batch_size() already
redirects batched updates on a dying memcg to a live ancestor via
lruvec_live_lock_irq(), so skipping lru_gen_reparent_memcg() when MGLRU
is disabled has the exact same problem. We simply should not skip MGLRU
counter reparenting there. This needs an orthogonal fix patch, not really
related to this series, I can post a separate fix.

> 
> [ ... ]
> 
> > +static int folio_inc_lru_refs_walk(struct folio *folio, struct lruvec *lruvec,
> > +				   const vma_flags_t *vma_flags,
> > +				   int *new_gen, int *type)
> > +{
> > +	unsigned long new_flags, old_flags = READ_ONCE(*folio_flags(folio, 0));
> > +	int refs, gen, max_gen, ret;
> > +	unsigned long max_seq;
> > +
> > +	do {
> > +		max_seq = READ_ONCE(lruvec->lrugen.max_seq);
> > +		max_gen = lru_gen_from_seq(max_seq);
> > +		gen = lru_get_gen_flags(old_flags);
> > +		refs = lru_get_refs_flags(old_flags) + 1;
> > +		*type = folio_flags_is_file_lru(&old_flags);
> > +		new_flags = old_flags;
> > +
> > +		if (gen >= 0 && gen != max_gen) {
> > +			ret = gen;
> > +			/* Promote second page table access or executable */
> > +			if (lru_refs_is_workingset(refs) || is_exec_file_folio(folio, vma_flags))
> > +				*new_gen = max_gen;
> > +			/* First access only defers eviction of an old generation */
> > +			else if (lru_gen_is_old(lruvec, *type, gen))
> > +				*new_gen = (gen + 1) % MAX_NR_GENS;
> > +			else
> > +				*new_gen = gen;
> > +			lru_set_gen_flags(&new_flags, *new_gen);
> > +			lru_set_refs_flags(&new_flags, min(refs, LRU_REFS_PROTECTED));
> > +		} else {
> > +			ret = -1;
> > +			lru_set_refs_flags(&new_flags, min(refs, LRU_REFS_MAX));
> > +		}
> > +		if (new_flags == old_flags)
> > +			break;
> > +	} while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));
> > +
> > +	return ret;
> > +}
> 
> [Severity: Medium]
> Can folio_inc_lru_refs_walk() promote a folio into an unborn generation
> or demote it to a stale one when racing with inc_max_seq()?
> 
> This helper runs without lruvec->lru_lock and has neither an smp_rmb()
> between reading folio->flags and lruvec->lrugen.max_seq nor a post-CAS
> recheck of max_seq:
> 
> CPU0                              CPU1
> folio_inc_lru_refs_walk()
>   old_flags = READ_ONCE(...)
>     (gen=1, refs=0)
>   max_seq = READ_ONCE(max_seq)
>     (max_seq=2, *new_gen=2)
>                                   inc_max_seq() ... -> max_seq=5
>                                   inc_min_seq() ... -> min_seq=4
>                                     (swappiness skips flag update,
>                                      valid gens: 0, 1; unborn: 2, 3)
>   try_cmpxchg(flags, new_flags)
>     <-- writes unborn gen 2
> 
> On weakly ordered architectures, missing smp_rmb() also allows loading
> a stale max_seq before observing a folio freshly placed in the new
> max_gen, letting the (gen + 1) % MAX_NR_GENS branch write the unborn
> generation or letting the workingset/exec branch demote it back to the
> stale max_gen.
> 
> Once a folio holds the unborn generation, sort_folio() moves it onto
> the unborn list instead of isolating it even when min_gen == max_gen.
> Adding an smp_rmb() before reading max_seq and rechecking max_seq after
> the CAS (as done for folio_inc_lru_refs() in commit "mm/mglru: make
> folio_inc_lru_refs lruvec lockless") would close both windows.

Well, this is another pre-existing issue, and it's not that simple.
First upstream folio_update_gen() already worked the same way. Both
callers (page table walk and batched look-around) run only under
the page table lock. But the page table walker is the aging path itself,
so concurrent inc_max_seq() is very unlikely, and we actually fixed
the unbatched look-around goes through folio_inc_lru_refs() which now
does have the barrier and recheck.

Swappiness skipping flag updates is a wider problem too as it ruins
hotness from time to time, we didn't made it worse. Still an orthogonal
problem, the fix would add many complexity for a self-healing edge
case, so we can revisit it separately later.

> 
> [ ... ]
> 
> > +static bool folio_inc_lru_refs_isolated(struct folio *folio, const vma_flags_t *vma_flags)
> > +{
> > +	unsigned long new_flags, old_flags = READ_ONCE(*folio_flags(folio, 0));
> > +	unsigned int refs;
> > +
> > +	do {
> > +		new_flags = old_flags;
> > +		refs = lru_get_refs_flags(old_flags) + 1;
> > +		lru_set_refs_flags(&new_flags, min(refs, LRU_REFS_PROTECTED));
> > +	} while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));
> > +	/* Promote second page table access or executable */
> > +	return lru_refs_is_workingset(refs) || is_exec_file_folio(folio, vma_flags);
> >  }
> 
> [Severity: Low]
> As reported by Barry Song on v4 [1], does folio_inc_lru_refs_isolated()
> need to cap refs at LRU_REFS_PROTECTED when evict_folios() immediately
> caps all surviving folios back to LRU_REFS_WORKINGSET?
> 
> Under MGLRU, evict_folios() is the only reachable caller of
> shrink_folio_list() -> folio_check_references() ->
> folio_inc_lru_refs_isolated(), and nothing in between distinguishes
> LRU_REFS_PROTECTED from LRU_REFS_WORKINGSET.  A referenced workingset
> folio with refs == 2 therefore performs a try_cmpxchg() from 2 to 3
> here only to be lowered back from 3 to 2 right after shrink_folio_list()
> returns.

Not every folio will be returned by evict_folios by that cap and I prefer
to follow the convention that all folio_inc_lru_refs* helper following
the same rule. We may even tweak evict_folios instead later.

> 
> [ ... ]
> 
> > @@ -5122,12 +5245,11 @@ static int evict_folios(unsigned long nr_to_scan, struct lruvec *lruvec,
> >  		}
> >  
> >  		/*
> > -		 * See the comments on LRU_REFS_FLAGS.
> > -		 *
> > -		 * The rejected folios are never added to the oldest generation,
> > -		 * so this effectively promotes them by at least one generation.
> > +		 * Putback keeps rejected folios beyond scanned_seq when possible.
> > +		 * PG_active and refs are placement hints; cap refs to retain
> > +		 * workingset history without carrying a high tier into the new gen.
> >  		 */
> > -		folio_set_lru_refs(folio, 0);
> > +		folio_set_lru_refs(folio, min(folio_lru_refs(folio), LRU_REFS_WORKINGSET));
> >  	}
> 
> [Severity: Low]
> Can this non-atomic read-then-set clobber a concurrent
> folio_mark_accessed() increment?
> 
> Rejected folios on list are isolated and unlocked, so another CPU can
> call folio_mark_accessed() -> folio_inc_lru_refs() and bump refs (for
> example from 1 to LRU_REFS_WORKINGSET) between folio_lru_refs() and
> folio_set_lru_refs().  folio_set_lru_refs() then writes back the stale
> lower count, losing the concurrent access and causing
> lru_gen_folio_seq() in move_folios_to_lru() to place the folio in an
> older generation than intended.  Computing the min() inside the
> try_cmpxchg() loop avoids overwriting concurrent increments at or below
> LRU_REFS_WORKINGSET.

I mean, it really doesn't matter? With a very short race window and an
almost unobservable consequence. There are many race windows where we
could lose some hotness info, and this one is really trivial.

