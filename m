Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 157B9606A681
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 17:10:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vK6hlDdg
Received: by kanga.kvack.org (Postfix)
	id E294C6B05B1; Fri,  4 Dec 2026 12:10:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DD9A66B05B2; Fri,  4 Dec 2026 12:10:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CA1366B05B3; Fri,  4 Dec 2026 12:10:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 96F1F6B05B1
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:10:56 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 25506A8060
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 17:10:56 +0000 (UTC)
X-FDA: 85506940512.18.6DA6B16
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	by imf11.hostedemail.com (Postfix) with ESMTP id 4B2C540011
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 17:10:54 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=vK6hlDdg;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf11.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.210.172 as permitted sender) smtp.mailfrom=ryncsn@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796404254;
	b=vjyn223IDIkmtC9Xh478H1yQK8RNLTGgcmoKUh5FauOUBY6+nbGNsiEbE92HDG41l45Xda
	Ru79rworWACiOz4lAG7nkyhZPNOz+kLFhEOodsoRo6MCyVo8nJKJ8NMcwn402QK2f61dg1
	UAqy2wbkGKxroa7xMbZgkMgYwUcAx8U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796404254;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IlCzhrtA/6cAK+QyFKjDBcXpOoqznDWejXQH4pKKVQQ=;
	b=zyDavSfj3p5SmZn8pOwezVnXDz4Z++IAsEVYONoC4dchYIidnF81zE9EYnWIGCZ8uetIzy
	0Jew1LMf7cBL//57c28NmYbVvtCqukHb9iDj/IPuAv2F/XJlQxqq8TSjpp+BbNyFTYQ9rp
	WwcSOEZ3s7Ab5gJMvAHzABt4mWJvX6w=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=vK6hlDdg;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf11.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.210.172 as permitted sender) smtp.mailfrom=ryncsn@gmail.com
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8d9a1df134eso506394b3a.2
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 09:10:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796404253; x=1797009053; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IlCzhrtA/6cAK+QyFKjDBcXpOoqznDWejXQH4pKKVQQ=;
        b=vK6hlDdgoFZkEIMogYdddHNex/j/Uur4mjFEKo5mL4hOt9fzi3XcMrsHWRlwwYsCEV
         I1e4y1RnCRI1o+Vk/ZvluCfSUheGA5mRn9umL8bOsvBMAy035tDI2P7ptukSwpMO/ZQq
         oxYCl0fXCO7I7ZcwqT/rMZM4G1gzu2/+zQGM2NXkMynZURbE35a0R1kB69ouyb3X4P5p
         WLVM3fhsqQ+DW552dhSITwDJEM6bHmHHhrUy1XbYH1D972tQJ0nJQG7DHsIZjXAPnac+
         oyzfuEMUL1r9rYB/rrXsFYwYAiqZ9C5o5XAghNBGBpD1wcdbOaRp0XQX0sCGbkX8RheM
         WkQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796404253; x=1797009053;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IlCzhrtA/6cAK+QyFKjDBcXpOoqznDWejXQH4pKKVQQ=;
        b=yemn1HfZaDCO4+H9KRfH4RKJ/fs0AungLojyiSSLy6CZnjlXJ595rvizuPzNCn64av
         BpkW1939ZaMV0aXlhaccsXs+2ltFhnHBZGb6OwQbcvaBo9nhaRG5+VC+rRoylmkL6I6g
         EoiPcZdkrZzFaJ380JBW1tCZeNWTQxhs+y1gvJQYVhJmdjG3NpPUOuIWa6BjyP2C1RnE
         /ag905wcM1DwAwyXbK6BOz1BiqVXhnbD4AIApXyoerwx53RiISfGMjp8kI/BON2peBsa
         0QPqPJTFZbqQwbi2gHsGi5VeRDiKakpAseIci2E3SQLGJxSqTvx+uNuX/apMGikCM2vk
         Y9Yw==
X-Forwarded-Encrypted: i=1; AL+hErGeo+8GjWTyi12P+hby+xm+jO+3hE9nb4xCrpfTFHE7q9DEyElpoTfk8QUpsmj8qsbb8inJ2tjx3w==@kvack.org
X-Gm-Message-State: APuU4Z+NBGrySTRbJ5wQ8Akge1rEHN6K9DXjUvGZxGLLKFReFynuCAGK
	wFXCLr5oUySsnjiOu0WJ89CQa3eo7fOL/fWMTN3hyaH4Oi+QxkwgQl+q
X-Gm-Gg: AZFdTZeQB94kfI0TK7ln20O1Tv3rEIN+vgCAIGmt9uM+SGz3gRMBNbHroe9WkfqBDEH
	ZyAZbT39PbksB1VbQ7s5Ya6cxf/04T8Q2gr76rhadQSmKMj13jzomxEjZTGAmEtu5Bypt4xKvPf
	dZICWS+JaHo3rrR4tNJ9kFJGPTxosYw2oaaAGLySMUvPEVtUQBmBA8AKpDB9+L94FbUcL3RIW4e
	DdIZUFMFkAWYbzbImNQgTvH+4wwUpW9O/kh6flod3Aot9+Zsa0mbuZJ5xN4jeveijYGOSCXSfxr
	+y/qK23rnd5+wjrk1LyXlCS2zx/X9r1KVbA3OWD/PPw6GUAVufB4JyyyMZm5pppCSd83aHZQ5yI
	+jHtBGMi7WY4hkVvgHfwznNat8iCh71EPrmy2dEjBmVXwv6EqSqWVw8mijqRXwG7VxcaSK9APFO
	/mwRCv/wdupw7NHuLQ6YxPB/bCDSDH29mxOhPKUlrAUWhfsMsgz7fXxYlwpPxgrIfosvMcfrXs5
	IaCViJrSTXTF6OZKGFd7Rje8L+4H/A3m2YFxWszxAmxSj2fMEn/vkecE3Q/HZUeDClsKpIYj+ht
	xCas58QNkH2GXJp8sN6nL+TBERosqBF0A1vBCvvIS/xmxIsz+xo23gzkgOFVbir6wo56
X-Received: by 2002:a05:6a00:2906:b0:89e:9560:fc7a with SMTP id d2e1a72fcca58-8de2db0b726mr2333630b3a.29.1796404253192;
        Fri, 04 Dec 2026 09:10:53 -0800 (PST)
Received: from KASONG-MC4 ([101.32.222.185])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de130a27a6sm1944846b3a.41.2026.12.04.09.10.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:10:52 -0800 (PST)
Date: Sat, 5 Dec 2026 01:10:39 +0800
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
Subject: Re: [PATCH v8 19/19] mm/mglru: make folio_inc_lru_refs lruvec
 lockless
Message-ID: <axLzTReLpTjotNb5@KASONG-MC4>
References: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
 <20261204-mglru-fg-v8-19-64f81c876c15@tencent.com>
 <sashiko-outbox-248752@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-248752@kernel.org>
X-Stat-Signature: goisuheomdi5w4fzitn8nhkki3boprjb
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 4B2C540011
X-HE-Tag: 1796404254-369190
X-HE-Meta: U2FsdGVkX1+FHW5CoChvbgY0odCnPlR0GOzwbmG0L+PxX2swkC/QPXBcyO/T2P6LjMbqIA7/59sfk8V85GkF61qSY5jhaM+ZR22C2KWmHqRIeZGxNcXMjPJ3cx8TayEZBxRgGaoWc2FqXci7OrR7WOfAVBcz3akzG4oxoN8lDT0OhgPE8W1dtXR9aRshr6BBEuidzB+LHy4m3dB8JyDtXnZ+gWQXWFfxmJddtVu6/J+A1Ma5m/8tkng9bjR4OQ7L+hLR2Xo38woNy8Nzvwl8bXHRlQRZTaReuxYrPGB+1ZG7Tyg8ozsgqbKC1yVjuecd+pL/f7RoYlOTJIGr1qATX2k/YULdTsMgqs7PC22MI6J8BhEhuiN7tmowub19YoGab+S5SR6YZWqj6T0fA3l6fSijnDui86y/Ilt4vCAGRQaLjmrwBk00LyauyhmZBQyZVIvMciXUudQhE3OgUfKcxgKEXGt95NJKLMdBXL64ZuIwbMsAnqy1rbw2A09X4GI6YORrQ8pDOqu3ICGhOZqOBt0Zb7QSS0dJSBJa2uSgpsenrWpslTOpf9IBy0OfThAifd9q2cl9aBN55Xjjsdwzy99/iwtxMef6NSKePcjEI6qCVvFYPdVoMmWSwtl/UJN2XDvDKh7mP080eLSu2ZY7aT0TxuXE9VQ8M/L0wKnyBsM66XgAtgwGwDEJSE71/RfpC/P77Bm9u8U17QAEDUZFAM11iVrcYr7LYs3ii4gpm4OP2GlQaza0BpZfvDn7KD1zfCPcQ0MHqC+DRgUjXl17JuA0PLUcjcjg7Xpi2xv3+aqKEhB5HfP1i2oneESRtoylNy8PaCOniCHkIciiqHb+1FmHYZGygCv0hQmgGCg4j1KAzaFUwSVdrrkh767ajNdhhebSxs/KNY4u3zCiUBgocYj8wHGhB232qOn/YgGMydQnqTLadpqeKvTdgN9E0muN7m8LYvOMalbim/Tx3pD
 Vb1WkIGP
 UZOG+/MM9YXmlr6wOTLkmwBa4b7sib39XoiMeFwoCeEmsS9th4upLmqatO+NlAzRA0oh519ZQsrX5y2w0Ym9kgJ1S6j0CgzV/eBgfL1yQQkWN7kYohCW98tod44udteMf9z0OQRiNce4grBe31LLJxcwSa+RNIq9x6oUngUA6Z3vZQJm4ec4Nmprlp6Y9ndj77ZJptxZJt/pUd6ciL0T3X2BDyIUTS4qjVyTjC/14bitvCFUcJnf3Jk8udvLzwMpF6gnvQDQhwcL/DbEGIykOUg1YtPpkecwyTAhM1T6g41cSyvG02GkixXDG4VjWDoMMH1HUwB+wY9TiL/teYZ7nX0BcUl4xrUnDTGi8iTweDGu8ZQXWdUibnUegTKkOE/7bOkM3g7bzaOAvqiTvWxWkXaRBVgHX3USMoALC3iAEDnnwtt7V5oRE3ijG1IWKft3pvpQJONCDCiA/xJekFNqDMZAJMcNsToqKop0WYPYFGK8F+Njcf3KOSrgxV1+bSEzPhnSjOgbYZCygl+T9f97v1val9I9SwS6IVZNJkGOgoK9P7UA8mElulOHyBY+SvLBMa6E2jAO4BXRNFKkdZg0mtykrrWweDdvM1E6BmZ+7INhE7vtpnlvF3YfYt2UO0MJAjC5wDTwZKPWFgndGtLeQzdJIvcp6y7fTxymQKS6VlAhyyP6GjOk5J59uMrm4KUWvh60HI0FKDA63Z0XwxrSAnDOb67ZsF/jDEc0xW2og2IaIpqWeFd8Stgy9/qBz/4r6uL6fy8Mv7WAeQmrDf7zjGuBwq2N6sNys3kUttYO68XjarTQgRWxjSby8TG1OX1Dl0yXx
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 10:39:12PM +0800, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm/mglru: unnecessary lruvec/RCU work on first read in
>   folio_inc_lru_refs()
> --
> 
> commit 7de20732c529ae133ce4e3d556fee78af099121c
> Author: Kairui Song <kasong@tencent.com>
> 
> mm/mglru: make folio_inc_lru_refs lruvec lockless
> 
> This commit drops lruvec->lru_lock from folio_inc_lru_refs(), using RCU
> via folio_lruvec_live_get()/folio_lruvec_live_put() and lockless LRU
> size updates, and retries with LRU_REF_FORCE if concurrent aging moves
> max_seq.
> 
> > diff --git a/mm/vmscan.c b/mm/vmscan.c
> > index f30c80c738ca3..8d365f80f43ea 100644
> > --- a/mm/vmscan.c
> > +++ b/mm/vmscan.c
> > @@ -876,38 +876,35 @@ void folio_inc_lru_refs(struct folio *folio, unsigned int flags)
> >  	long nr_pages = folio_nr_pages(folio);
> >  	struct lru_gen_folio *lrugen;
> >  	struct lruvec *lruvec = NULL;
> > +	bool aged = false;
> >  
> > +retry:
> >  	old_flags = READ_ONCE(*folio_flags(folio, 0));
> >  	do {
> >  		new_flags = old_flags;
> >  		old_gen = lru_get_gen_flags(old_flags);
> >  		old_refs = lru_get_refs_flags(old_flags);
> > -		file = folio_flags_is_file_lru(&old_flags);
> >  		refs = old_refs + 1;
> >  		gen = old_gen;
> > +		file = folio_flags_is_file_lru(&old_flags);
> >  		if (old_gen < 0)
> >  			goto out;
> > -		/*
> > -		 * Lock the lruvec if the folio is on-list. We are already
> > -		 * doing lazy promotion so in theory we don't need this,
> > -		 * but for now, concurrent aging would still corrupt the
> > -		 * size counters.  This is a temporary limitation and
> > -		 * will be lifted very soon, so the lock here is not a
> > -		 * performance concern.
> > -		 */
> >  		if (!lruvec) {
> >  			lruvec = folio_lruvec_live_get(folio);
> > -			spin_lock_irq(&lruvec->lru_lock);
> >  			lrugen = &lruvec->lrugen;
> >  		}
> > +		/*
> > +		 * Read the flags before max_seq, paired with the store of a
> > +		 * gen, which samples max_seq first.
> > +		 */
> > +		smp_rmb();
> >  		max_seq = READ_ONCE(lrugen->max_seq);
> 
> [Severity: Medium]
> Can folio_inc_lru_refs() skip the lruvec lookup, smp_rmb(), and max_seq
> read when !flags && !old_refs?
> 
> On every first-access streaming read, filemap_read() ->
> folio_mark_accessed() calls folio_inc_lru_refs(folio, 0) with
> old_refs == 0.  Since refs becomes 1, neither gen nor active/inactive
> accounting can change, regressing the old lru_gen_inc_refs() fast path.
> 
> In the else-if branch below, lru_gen_is_old(lruvec, file, old_gen) is
> also evaluated before lru_refs_is_workingset(refs), forcing a
> READ_ONCE(lruvec->lrugen.min_seq[file]) load even when refs == 1.
> 
> Jumping to out when old_gen < 0 || (!flags && !old_refs) and checking
> lru_refs_is_workingset(refs) before lru_gen_is_old() avoids this
> hot-path overhead while remaining safe if try_cmpxchg() retries with a
> newer old_refs.

OK, this seems a pretty nice mirco optimization indeed, can include it.

