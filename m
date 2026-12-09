Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8C789606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 17:07:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bPZY2Mf4
Received: by kanga.kvack.org (Postfix)
	id 89AE36B05B0; Wed,  9 Dec 2026 12:07:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 824326B05B7; Wed,  9 Dec 2026 12:07:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6EDD06B05BD; Wed,  9 Dec 2026 12:07:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id EC28F6B05B0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 12:07:33 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id CFFF6C04BE
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 17:07:31 +0000 (UTC)
X-FDA: 85525075902.21.F614D1A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id E619F140003
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 17:07:29 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bPZY2Mf4;
	spf=pass (imf26.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796836050;
	b=oESdb7ER18OKze0aDW3SgvV27phkE5zqvYxFOL3m8AIXdg7Are3ImEnACeQM1+C4bQn14a
	sYHyMLDB1KhvjRw2Jr0XFDAiMcAhAtMYyq6FTGd4ddyfncSj8+xmpFiffYZA72OLizx1j7
	PNFEZ8Zf2kRmbfou41BzsdL7AdfseTw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796836050;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bDrH/FxIwMVf4J+9kkw/e9j81LHN9KFZRtQ9eqdkxFA=;
	b=zmg8VgQKaRbrPHd2+VKhpTpWhFp+NENFe8K66JtrfvtXN8Zs7CkxC3lRrGvhEZjJ4W3SPC
	lrYjXeEmR9vsgA/cx/KnQGtTf6yeiztbeA/+tt6jmqQ5kon1owt9vKQZ++O+L4ZgxWTb8a
	XKGZNQSc59BQoceQ85uczrOpn+ypXkI=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bPZY2Mf4;
	spf=pass (imf26.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 25C5F452EC
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 17:07:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1D691F00A17
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 17:07:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796836049;
	bh=bDrH/FxIwMVf4J+9kkw/e9j81LHN9KFZRtQ9eqdkxFA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=bPZY2Mf416rl5ptLhU7Dx9mCG/DqAcYi9swzjocAuaXDrfzw/7hals8coZ48IWqrz
	 KA5UYa0ZX2VVW6FkyBm04N4uJgmvGcf/5lgcn0/35cCeJZAqAuGKpOUax6eqx1j0H0
	 j4zf+0ohh1SPKFmc9LzIKtknyARbT3l4fcSqmUFzka8L1njh3QnT5Fk+WLReybXhPx
	 8IdU58RNT2+6TG8gSEHSjqwsH/f/iLUBhleoBKTAqxRfnyWlP7kxPaUDbTKc56gYqe
	 099152YHd7YoAvvW1+AyVgCb/IkyQ0dVRbRyXLSOUqpvcm/7T6fu3VsVPq1eefHC7s
	 xioBeIDUQUGIg==
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c5545be0390so164727766b.2
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 09:07:28 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFOHbISBUYTOddoAGSRX7Cgo2DlW1MfMj7xuCRxYDlSJL+1t/2sR9Ci3+BzanznJ3pcoK99eYEXbg==@kvack.org
X-Gm-Message-State: AB4q+uHpANychvXmEQ3hyN6qldnCV/d0z/9wYtO5XnB6At+sxc0BEU6p
	Nure44AAnamCbBMgddQr0UJq/20JF30QSHGAb9ChjLokS4Zc+nVWFq98r8/6s21vZYI7EPQ2hvF
	5M98L8go3Md14L9sdq+C8CSK6V0EqJ5E=
X-Received: by 2002:a17:907:c387:b0:c52:4f3a:bb15 with SMTP id
 a640c23a62f3a-c55965f20a6mr268617366b.19.1796836047925; Wed, 09 Dec 2026
 09:07:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209081416.1152860-1-alex@ghiti.fr> <CAO9r8zN6T3U+tV8TStCf24_8Wge5aD8V3GtcW0Xc55SP3Ah2iw@mail.gmail.com>
In-Reply-To: <CAO9r8zN6T3U+tV8TStCf24_8Wge5aD8V3GtcW0Xc55SP3Ah2iw@mail.gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Wed, 9 Dec 2026 09:07:14 -0800
X-Gmail-Original-Message-ID: <CAO9r8zPCC36BSWSC0e5Pf7LYF33DO=QGo8PuFsnyc9BKiCCPPQ@mail.gmail.com>
X-Gm-Features: Aa3M54riNPoG_z4gAQnP3U3oj8SLNhegBmWuOnJwtuCuH_KUeho2noy9g66-tvY
Message-ID: <CAO9r8zPCC36BSWSC0e5Pf7LYF33DO=QGo8PuFsnyc9BKiCCPPQ@mail.gmail.com>
Subject: Re: [PATCH v6] mm: zswap: don't evaluate a refault for the writeback folio
To: Alexandre Ghiti <alex@ghiti.fr>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Nhat Pham <nphamcs@gmail.com>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Chris Li <chrisl@kernel.org>, 
	Kairui Song <kasong@tencent.com>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
	Youngjun Park <youngjun.park@lge.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Joonsoo Kim <iamjoonsoo.kim@lge.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: bmbcba8dbfhkzokegh9ic49qd6uhx5bq
X-Rspam-User:
X-Rspamd-Queue-Id: E619F140003
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796836049-20313
X-HE-Meta: U2FsdGVkX1+TlKy0x0G2gz3ApXjrJhnnkWH3fUwOSCNIdZMnZm+99ofsse0KiPA7RU2Uw8EgwocAb1uBtai/OGAcvF+lYB+bHAMPR2gHZLSvUW0LMbnjjaEb3gWs+BOfUkCww3+UoqpzMPt5XLQreLt/5Z3yIBZwWNLR8WhQkYPbGiVSifuBpX6Jp+zaA3mAbUg1YAe6xn/dIjn5fXTCA8QMvHIEraVzOftMrQVfRId5y/ha4uOQv7dBOmKzIem3gNF22tJDQ7xc5JBGxEAx5OCeCiLP7uWY+WpJZMYeEtHq3RD9RIzlSuHvYdPcu5apnDNem1UPBcO3ONvrHG5aaOX3bglOXGQmAtViE/CuMvsxQGP4kFZPsPDU3zW3yxqCQilfIt+qS40qYXR/5i7f9QLnW86mfyW89iQt8QWLGpFQbrmXXyRst+2tT8CTJDgCTRgKYu4ixA4dq9qHyeOPWXMIH1PkGqvdNg2WkXZXz4C82vNt649YkQx7xZe104/F//UZ1TU+TFxiuixOLw5TbJJhsX2l+AdPERSmQ776qOdwDegYuJIwNqL6SyNOZYerPCD2uZ2Wob7VRaLkASBjV4eP+OjIV89YHIQaR0pluFF98ZpB6Ar6Qa3KZtIgjY6FM0ZfZ62y0o/PdNdcAiX7doTi1CWPIL4Zbhi65mzfJlJd4/kwW0zLwMfKC5G6xesrwPyettQAYeDSCcPEmLi3QkqFUYNFYpAkUn6L6wkH8Q2G6YjWHxtpCSP7WZLsLOlxeRkbO//J8CQ9hu2jXG01MWW1gctd2SOxh3zKqWEnyYnhttP+h1GqDFcE6ikW0p9TBq5n6l8yZCRSuQVYzqRkrAbFEnKg4UKp71rRO+bu5SALKl72mnfsRyPFHhHs48NVrFbQu8mJWWKPUGIoj16e48Ti/HdRdxpX+r+g1JpaOjOrgdSXK5DiP5CjjLg1QSEEgBGEz1uXbuL1QpMuXsE
 hN+QaZYs
 FSxnwwiU9J+CJqi1GJEBDIqT8813QkRa61Zh3bcb6YQIlTuo9xUCNRgVl5Qo1KvrhDjyo+k1WRRo7tghpYbEHUf7gvFyH2PiqmAEaPFYTyFfkdBDdQ82UFtDhkVv5A8Tdz2TKKJzmcjyHUEXqneCSk7tUWDi2hZ+7Vaae7tn55AZLZhdVTl1HNW5RibkwmAF+5XbNeIIo18A61IOcLZh+vFK6RoIz+JqYA/aiyxDmJ/0HDpfFOYKwhGV759BnCrYCA834WxlGwdWHsX+I6ep6c03InbtKtQkrXJw6HClbEk/IgUGZZN/rMC7wLsb4tQc+Etk6PHsBH6ZUW89PlA2hn1+yP9VgqS4XpoprIwatLT5BpVkKIuLXx7F/ThY8ibnXX35Qz3IDydQ6AHEJ9O/Bt+8mMzon7zb+UAsq2uiHZJiWEpToKGw5DlOSaYCFSQI87b5XpVGLjdk8YfZVL0gKQNmgUecWukSXSwMr9m2EL+gbFAgcpzo2NumV850pWpIux/p7
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> > diff --git a/mm/swap.h b/mm/swap.h
> > index d488a69c2809..778c0b2c10bf 100644
> > --- a/mm/swap.h
> > +++ b/mm/swap.h
> > @@ -316,6 +316,9 @@ void swap_cache_del_folio(struct folio *folio);
> >  struct folio *__swap_cache_alloc_folio(swp_entry_t target_entry, gfp_t gfp_mask,
> >                                        unsigned long orders, struct vm_fault *vmf,
> >                                        struct mempolicy *mpol, pgoff_t ilx);
> > +struct folio *__swap_cache_alloc_folio_norefault(swp_entry_t entry, gfp_t gfp,
> > +                                                struct mempolicy *mpol,
> > +                                                pgoff_t ilx);
> >  /* Below helpers require the caller to lock and pass in the swap cluster. */
> >  void __swap_cache_add_folio(struct swap_cluster_info *ci,
> >                             struct folio *folio, swp_entry_t entry);
> > diff --git a/mm/swap_state.c b/mm/swap_state.c
> > index da65d75ceead..5ccd93946132 100644
> > --- a/mm/swap_state.c
> > +++ b/mm/swap_state.c
> > @@ -432,7 +432,8 @@ void __swap_cache_replace_folio(struct swap_cluster_info *ci,
> >  static struct folio *__swap_cache_alloc(struct swap_cluster_info *ci,
> >                                         swp_entry_t targ_entry, gfp_t gfp,
> >                                         unsigned int order, struct vm_fault *vmf,
> > -                                       struct mempolicy *mpol, pgoff_t ilx)
> > +                                       struct mempolicy *mpol, pgoff_t ilx,
> > +                                       void **shadowp)
>
> I was going to suggest keying off vmf not being NULL instead of adding
> a new *_norefault variant, but I realized vmf is not always passed
> through in the swapin path. swap_cache_read_folio() always passes in
> NULL. Is that intentional? Seems like only the sync swapin path passes
> in a vmf.
>
> I honestly didn't look too closely to figure out if it's the right thing to do.

Never mind this, I don't think we can key off vmf anyway.

