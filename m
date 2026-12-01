Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 63EC8606A320
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 02:12:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oMbdhSEz
Received: by kanga.kvack.org (Postfix)
	id 978866B05B2; Mon, 30 Nov 2026 21:12:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 929B06B05B4; Mon, 30 Nov 2026 21:12:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 817956B05B6; Mon, 30 Nov 2026 21:12:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 527A86B05B2
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 21:12:08 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id C9C9EA0D23
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 02:12:07 +0000 (UTC)
X-FDA: 85493789094.05.8FD9F2E
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	by imf25.hostedemail.com (Postfix) with ESMTP id E8A49A0009
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 02:12:05 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=oMbdhSEz;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf25.hostedemail.com: domain of vernon2gm@gmail.com designates 209.85.214.174 as permitted sender) smtp.mailfrom=vernon2gm@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796091126;
	b=Rl1CAihCFUS5RldwJ1jvRP6hkVeSkB6hlHcU3OXtu6MPaO80tcaNZj5vtWdSZtbgMiwk+x
	GfZDCJmALxXHPK9cCHkGpi/qPKCLUj9xWow9dogCMXTwHlnZ1CDoGhkjbVN/UJucTNsNtT
	6tetc9mwRFmAmj7avflMWRwiT0nPSFg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796091126;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PxM/+VLzAQMcz55L9CAGtC1eXBhSpTm/VaC6IFOki40=;
	b=l1j4qV+u4USiqNtn9EMs5VDvK/0sACSqlbkR3SRy1qDWYr/AnNjnaV/NFiaNzFnzvbNFFo
	Esa/+Np9EjpZ2MzDAK8GDO06Q8He5iCitrKUZrwMio2BOyV9OSvBShHjuO1uXtvNxcn4IX
	C0TmgDPrmWOQvp15xO1kDMRPxPJEN88=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=oMbdhSEz;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf25.hostedemail.com: domain of vernon2gm@gmail.com designates 209.85.214.174 as permitted sender) smtp.mailfrom=vernon2gm@gmail.com
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f0621eec70so80863275ad.2
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 18:12:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796091124; x=1796695924; darn=kvack.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PxM/+VLzAQMcz55L9CAGtC1eXBhSpTm/VaC6IFOki40=;
        b=oMbdhSEzIFUDhEDsFfS2/k4eEA6M00dTLKjY2uI7leItsXVOXOYhwxsYKgz8diDBkQ
         Kg1lKPpVmHtnYSTBXwHOfBTdPoLKeR5ZqNSnrsqEyHePRWz7mp1PRgWJr0ldBveHtEEH
         SgOglYn6A6UWVsm1Pb2X/R5cWzFO4KqPjEVUOYnEzUGw6x1IWx5qZyLDdmzwa2Ir2zKm
         rfO0JT8GfSB0enEs/0ivnPFNbHuz778nCR8Xg3MNlwjXpnbriARy/637Th7JAMcny6rs
         mGMtKvebeUbCAFpPXfRaWhMDL6/PAg6xFspIPjnRa4/KI++kCHrPket51d6sBSpaywY8
         ip8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796091124; x=1796695924;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PxM/+VLzAQMcz55L9CAGtC1eXBhSpTm/VaC6IFOki40=;
        b=XYjegcMYLLoy82Fbq9aipNN2tS6enJx6tkzeGuVKTYwK+jesdsQhSsKhV1yKaVh4yr
         O4X5kS/+QUAaPHjUgxTGRzeuZIrUWDNb5ay2ReSA0tC8eSaRfxW05YeiEqGFweDyfJlQ
         MfHjlTxoogqil2LTghYP9DGV9cBiZaJEp52V7KwL0UaaOxSaMavAgxBmafqQweeF3e3r
         Na7dgDcu51OrToWC0p+P62uOErqG+v/lI/5CLKtKKO+vRqW+TpNWH4zQHh915DdT80Vm
         pfx4udwRUFu2PQ1zohcRi4lTXrdzfLS3+bJxt4PEvv08HCr1Ce4V+DL37uAkJsAhL0Tb
         Q5fg==
X-Gm-Message-State: APuU4Z+4bOF4NUPLOFOZYzqoc12rKT55+Qa8kqYHx6SclDaEyfLv6R+d
	hP3joNy3bWHnyhlEHL3uDTZve8NFnk16iNoQ63zSm14lPAdLmrp+8hPD
X-Gm-Gg: AZFdTZcUpZbBRvZyBFUm71EyiL2U7lkYEh5RJuGZZrhVVC+arF3dPnSJPVNKZKUcV6J
	aPIXHtHPPIjUopPZKHPM1bupMTOOL7VGZqhHY1Del2a7P0eghfBYXMiX32v+j+qCF7G4ndCBEtl
	y3PoHs4oxVuC7JMjZmAvzoK+HjkLj4aRMrfBkhRujz1S+BTZKEQaASLmedBi+Hk7pP6EbhUQXdK
	K6i+4uoCuknqEJTU3Df62e6VOumfnmWvk3MNOcumUXV7fdH6OYC577z6ZE9/z6YGetnXgtgJYN9
	/+rlTTT1jNxKGvxWlmfCxhyrpJOuP6gcFBJ8ZQf5LkFbQ25hmGsj356upDeac/wDxg3Gp0aNWY4
	hIA3P8zMKY1Uknt/H4rFRZGuyf8EgfXLmX1xMXvaTkwX2HNpG/uJkGJmzu2wv5z9b/ARzmkKQMv
	7roorqDwZeM9uw+LnynveisGvRdzALFCvqaGm8J1x7NRJUjgCnDUq1fAKp6SQYug193AUQs8Wqo
	ygNOVWmcDgcTWgYzlJZ6EFzeMTbDkO4O11XRvkxTnqU9Fc9FnjfF2UiZjg2cqSfO5n7uxpXt61r
	/mXuIRE7e6oO/9s0dn1Caena4y0vCKlqIOW2/QLjkHq+egTjGVj+5YUUU+gCqynDrw==
X-Received: by 2002:a17:902:d60f:b0:2e2:c283:354f with SMTP id d9443c01a7336-2f0b9123089mr229446445ad.28.1796091124298;
        Mon, 30 Nov 2026 18:12:04 -0800 (PST)
Received: from localhost.localdomain ([240e:b8f:1df9:a600:c693:b19f:ada0:748])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0bc695f31sm116891195ad.49.2026.11.30.18.11.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:12:03 -0800 (PST)
Date: Tue, 1 Dec 2026 10:11:52 +0800
From: Vernon Yang <vernon2gm@gmail.com>
To: Kairui Song <ryncsn@gmail.com>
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
	Tal Zussman <tz2294@columbia.edu>, Xiang Liu <liuxiang.277@bytedance.com>, 
	Ehab Ababneh <ehab.ababneh@intel.com>, Zhao Zhenzhuo <zhaozhengzhuo@uniontech.com>, 
	Lian Wang <lianux.mm@gmail.com>, Joanne Koong <joannelkoong@gmail.com>, 
	Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, 
	Maxim Muzafarov <maxmuzaf@gmail.com>, linux-kernel@vger.kernel.org, cgroups@vger.kernel.org, 
	damon@lists.linux.dev, linux-doc@vger.kernel.org, Tianyi Chen <hi@tychen.cc>, 
	Ridong Chen <ridong.chen@linux.dev>
Subject: Re: [PATCH v6 07/18] mm/mglru: frequency guided workingset promotion
 (MGLRU-FG)
Message-ID: <9f9954e6-bc95-4320-bead-316423d9bbd6@gmail.com>
References: <20261124-mglru-fg-v6-0-8ffea39934a6@tencent.com>
 <20261124-mglru-fg-v6-7-8ffea39934a6@tencent.com>
 <04b1403e-8c34-4045-a75f-6c40df113af3@gmail.com>
 <CAMgjq7AML1LeAm84P6dSA1Gd+2GxDObQf6h9_W-c9HnxVVXgaA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAMgjq7AML1LeAm84P6dSA1Gd+2GxDObQf6h9_W-c9HnxVVXgaA@mail.gmail.com>
X-Stat-Signature: xnegnfgohij987tsm3c47dj1h41nctpr
X-Rspamd-Queue-Id: E8A49A0009
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796091125-434182
X-HE-Meta: U2FsdGVkX18DeHlk7o51LjhUPwPzwNg8T/l5LwqStrqdYvK5pcqyLyS+6VQMliSu4LZN3Ya1VvZkW3pEbDHRcPLoOwdzQmNJPHAASpKTOmQRMwGgPi3F5qYvsqxkYcZmG4/bF/OzhHW+Ozftifa8bPA0bhdC01hSPeeXT6tGqOEV/aPeOlVfyZHi08K4p+ZDovq+YSSvB2m2/AbhYGv6qd3bpyOoRLE8Q8v++wJx5z0g2CHVFpH5qZlafd9Y/V6JgywBFrRv4J9q52CJrCfud+N8OH5R/ipKeBwkTeRilSc9cjKa4/cXWJFGjoNl237Dh435Y9miU/hdnPx+IMIxr8teE0GzLyWdnbzKDwed5MPAYZr+bBPERfav8OuloQfSJS0NtWf3yoTHhjCsO7gtrGTNgORV4VLpowsiHUvAFmm91lGSxLzWRRszSKMg3Sm1EKxhn3sEcd4/I+trDArSnhy62f7uVrfNHpB9L9dCVs5fHv9ub3dL4kkgO1kySo6KhUw4Oqeg3q7pIt4EJNusvu7GRteQnJYG3qMSot2z/KxGgwYNmHUAKyBkjg57EaF0jqBghb/Rv7ZYyrVBD37eBxxNWgrcnOimwFAPFJr7MgdZ0KQCCsq3HOL8DMW8b7kCvPfHd4xPVK5/UUOMonCltmxWhr7sb5e6eSbuP9v+MuWc6hMgFpa0lXTEneD8uEulZ9wKGhZBpE4rmgkePJfAxZqg0WmxgOs95uQ/mHUtFp+LkDPVDpogkjHMNH6Md5EXedkMQnkpFNGv90qNxNKk+QXUIHzHGpgrZteBdvfud9W304IhsWrr6ycbZDlDv1og2F2U6ZPRj7lUGCO1iibvYB3QYB8hZvrf+IdwhT3MwvsieGKSTWzdG7hxGZrtyLKrfyUoWDR9xp1t1novLAy2+98OXswHP/vJniqvjSS/nyCubXAGyIL4f6hxSPKO6LCKCx3UbDQsNOm5fuz2N/I
 a23C3D0W
 SzIJ/pfbST+fIaHyL1KkWXV1EOL0IfwMu/xc+MlFbf4ouzY9/PLg8mrvHG1GWy8Czn05/IgSecF2sRmdPiBMu/lTQidsj+PjcQP8jP+8fmkDEN9pmrg0yevGMZWBrkNBxcmWau+ko/QP+WoRcTQh6/m/V7pNFvL1v1NYu79lCvLub7xJ1Nkyq3tpisyBLsIFAy9DFKVyvWZ8KkP5oqq4poAvNMU+ljMvFngQdTE3FvqNQuRpyHCo6G5jwyHLNWold70uIkq9htg8Jlw0XIiWcCdPQ83mEcIxBmNWWMcgfAm5PpFnb9sgh0easC9VEitsJ/A5c8ETq//lb1TwzkoQxXykoaUEpZwyhCd/KV4YokYCu0SBwMDV9IfURNAy269w38ro3es7Bdha0kXpfCtbpUEBrDMh9s5IaTl40LMPYrAUZr8zkONgjCPlhossG0ncWrKXjOpb4Ja1EWotBnbftI0RMKd8AYUpi/iCaM3giugCqyoaAysGnY2nxVCwie9ssXrKKbVpnowbB4CMc4PLKE8taCqb36MOsqZTGlGF+5pX1svGpC+gZW1GotKsUx74P2AUe0TmeFvuf03g1kK2PwHQqKHEJFlmu9VZ3kXeAvCT/ns0VXdMzUaPPjTYJF3iGnNE0u1cCuD+YjLFqqN4QrwEgRR1XgiJ1S6HjEKaXBo2eTGxBssG+VAilKZkSrc7HtzCARPI740GLxTPXf9axJlhbuEXhWmWAGRX3QQ/eSFtVCyPMFp12feYwuaeqivLCzHXPWj8W+jeW9M5YSLo1OjrxzD3ru2AryyMxxM0EHjWz0Q+S7/B+4obvng==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 11:55:28PM +0800, Kairui Song wrote:
> On Mon, Nov 30, 2026 at 10:43 PM Vernon Yang <vernon2gm@gmail.com> wrote:
> >
> > On Tue, Nov 24, 2026 at 02:52:59AM +0800, Kairui Song via B4 Relay wrote:
> > > From: Kairui Song <kasong@tencent.com>
> > >
> > > [...]
> > >
> > > diff --git a/include/linux/mmzone.h b/include/linux/mmzone.h
> > > index 4e85bb520f76..27ba7fa6ddd6 100644
> > > --- a/include/linux/mmzone.h
> > > +++ b/include/linux/mmzone.h
> > > @@ -453,57 +453,103 @@ enum lruvec_flags {
> > >  #define MAX_NR_GENS          4U
> > >
> > >  /*
> > > - * Each generation is divided into multiple tiers. A folio accessed N times
> > > - * through file descriptors is in tier order_base_2(N). A folio in the first
> > > - * tier (N=0,1) is marked by PG_referenced unless it was faulted in through page
> > > - * tables or read ahead. A folio in the last tier (MAX_NR_TIERS-1) is marked by
> > > - * PG_workingset. A folio in any other tier (1<N<5) between the first and last
> > > - * is marked by additional bits of LRU_REFS_WIDTH in folio->flags.
> > > + * Each generation is divided into multiple tiers. A folio's referenced
> > > + * count maps to a tier as shown below (with one extra refs bit):
> > >   *
> > > - * In contrast to moving across generations which requires the LRU lock, moving
> > > - * across tiers only involves atomic operations on folio->flags and therefore
> > > - * has a negligible cost in the buffered access path. In the eviction path,
> > > - * comparisons of refaulted/(evicted+protected) from the first tier and the rest
> > > - * infer whether folios accessed multiple times through file descriptors are
> > > - * statistically hot and thus worth protecting.
> > > + * MGLRU (frequency guidance)
> > > + *  Refs  Tier  |- Refs: observed accesses, capped on promotion.
> > > + *   0      0   |- Mostly cold pages, readahead, etc. [1]
> > > + *   1      0   |= LRU_REFS_REFERENCED: Used at least once. [2]
> > > + * -WORKINGSET-+|- Workingset floor, unless explicitly reset. [3]
> > > + *   2      1<-+|= LRU_REFS_WORKINGSET: Classical workingset, accessed twice, protected. [4]
> > > + *   3      2   |- LRU_REFS_PROTECTED: Protected workingset, promoted pages capped at here. [5]
> > > + *   4      2   |
> > > + *   5      3   |- The tier here is MAX_NR_TIERS - 1
> > > + *   6      3   |
> > > + *   7      3   |= LRU_REFS_MAX: Promotion candidate. [6]
> > > + * -PROMOTION->-/
> > >   *
> >
> > Excellent design! Unifying the scattered PG_referenced and PG_workingset
> > bits. Thank you very much for your hard work.
>
> Thank you for the review and comment!
>
> > >
> > > [...]
> > >
> > > +/**
> > > + * folio_inc_lru_refs - Update the folio's LRU refs and lazily promote it.
> > > + * @folio: The folio being accessed.
> > > + * @flags: The type of ref: FD access, or mapped access optionally with
> > > + * executable access.
> > > + *
> > > + * Used by both cache access (flags == 0) and page table access (flags ==
> > > + * LRU_REF_MAPPED, optionally with LRU_REF_EXEC).
> > > + * Context: The caller must keep the folio alive by a reference or the page
> > > + * table lock of a mapped folio.
> > > + */
> > > +void folio_inc_lru_refs(struct folio *folio, unsigned int flags)
> > > +{
> > > +     int max_gen;
> > > +     int type, refs, old_gen, gen;
> > > +     unsigned long new_flags, old_flags, max_seq;
> > > +     struct lru_gen_folio *lrugen;
> > > +     struct lruvec *lruvec = NULL;
> > > +
> > > +     type = folio_is_file_lru(folio);
> > > +     old_flags = READ_ONCE(*folio_flags(folio, 0));
> > > +     do {
> > > +             new_flags = old_flags;
> > > +             old_gen = lru_get_gen_flags(old_flags);
> > > +             refs = lru_get_refs_flags(old_flags) + 1;
> > > +             gen = old_gen;
> > > +             if (old_gen < 0)
> > > +                     goto out;
> > > +             /*
> > > +              * Lock the lruvec if the folio is on-list. We are already
> > > +              * doing lazy promotion so in theory we don't need this,
> > > +              * but for now, concurrent aging would still corrupt the
> > > +              * size counters.  This is a temporary limitation and
> > > +              * will be lifted very soon, so the lock here is not a
> > > +              * performance concern.
> > > +              */
> > > +             if (!lruvec) {
> > > +                     lruvec = lruvec_live_lock_irq(folio_lruvec(folio));
> > > +                     lrugen = &lruvec->lrugen;
> > >               }
> > > +             max_seq = READ_ONCE(lrugen->max_seq);
> > > +             max_gen = lru_gen_from_seq(max_seq);
> > > +             if (old_gen == max_gen)
> > > +                     goto out;
> > >
> > > -             folio_set_lru_refs(folio, 1);
> > > -             return false;
> > > -     }
> > > +             if (flags & (LRU_REF_MAPPED | LRU_REF_EXEC)) {
> > > +                     /* Promote second page table access or executable */
> > > +                     if (refs > LRU_REFS_REFERENCED || flags & LRU_REF_EXEC)
> > > +                             gen = max_gen;
> > > +                     /* First access only defers eviction of an old generation */
> > > +                     else if (lru_gen_is_old(lruvec, type, old_gen))
> > > +                             gen = (old_gen + 1) % MAX_NR_GENS;
> > > +                     refs = min(refs, LRU_REFS_PROTECTED);
> > > +             } else if (refs > LRU_REFS_MAX) {
> > > +                     /* LRU refs counting overflow, bump the gen */
> > > +                     gen = (old_gen + 1) % MAX_NR_GENS;
> > > +                     refs = LRU_REFS_PROTECTED;
> > > +             } else if (lru_gen_is_old(lruvec, type, old_gen) &&
> > > +                        lru_refs_is_workingset(refs)) {
> > > +                     /* Defer eviction of just accessed workingset */
> > > +                     gen = (old_gen + 1) % MAX_NR_GENS;
> > > +                     refs = min(refs, LRU_REFS_PROTECTED);
> > > +             }
> > > +out:
> > > +             refs = min(refs, LRU_REFS_MAX);
> > > +             lru_set_refs_flags(&new_flags, refs);
> > > +             if (gen != old_gen)
> > > +                     lru_set_gen_flags(&new_flags, gen);
> > > +             if (new_flags == old_flags)
> > > +                     break;
> > > +     } while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));
> > >
> > > -     /* Promote on second access */
> > > -     if (folio_lru_refs(folio) > 1) {
> > > -             folio_set_workingset(folio);
> > > -             folio_set_lru_refs(folio, 0);
> > > -     } else {
> > > -             folio_mark_accessed(folio);
> > > -     }
> > > -     return true;
> > > +     if (gen != old_gen)
> > > +             lru_gen_update_size(lruvec, folio, old_gen, gen);
> > > +     if (lruvec)
> > > +             lruvec_unlock_irq(lruvec);
> > > +}
> > > +
> > > +/**
> > > + * folio_inc_lru_refs_walk - Update the folio's LRU refs and lazily promote it.
> > > + * @folio: The folio.
> > > + * @lruvec: The lruvec the folio belongs to.
> > > + * @vma_flags: The flags of the VMA being walked.
> > > + * @new_gen: The gen the folio is moved to; may be unchanged.
> > > + * @type: Returns the folio's type: file or anon.
> > > + *
> > > + * Similar to folio_inc_lru_refs(), but for the page table walker and the
> > > + * look-around. The LRU size accounting is batched by the caller for
> > > + * better performance.
> > > + *
> > > + * Return: The old generation the folio belongs to if the folio is still
> > > + * on the LRU and not in the newest generation, or -1 otherwise. -1 means
> > > + * the folio should not be promoted and @new_gen is not set.
> > > + */
> > > +static int folio_inc_lru_refs_walk(struct folio *folio, struct lruvec *lruvec,
> > > +                                const vma_flags_t *vma_flags,
> > > +                                int *new_gen, int *type)
> > > +{
> > > +     unsigned long new_flags, old_flags = READ_ONCE(*folio_flags(folio, 0));
> > > +     int refs, gen, max_gen, ret;
> > > +     unsigned long max_seq;
> > > +
> > > +     do {
> > > +             max_seq = READ_ONCE(lruvec->lrugen.max_seq);
> > > +             max_gen = lru_gen_from_seq(max_seq);
> > > +             gen = lru_get_gen_flags(old_flags);
> > > +             refs = lru_get_refs_flags(old_flags) + 1;
> > > +             *type = folio_flags_is_file_lru(&old_flags);
> > > +             new_flags = old_flags;
> > > +
> > > +             if (gen >= 0 && gen != max_gen) {
> > > +                     ret = gen;
> > > +                     /* Promote second page table access or executable */
> > > +                     if (lru_refs_is_workingset(refs) || is_exec_file_folio(folio, vma_flags))
> > > +                             *new_gen = max_gen;
> > > +                     /* First access only defers eviction of an old generation */
> > > +                     else if (lru_gen_is_old(lruvec, *type, gen))
> > > +                             *new_gen = (gen + 1) % MAX_NR_GENS;
> > > +                     else
> > > +                             *new_gen = gen;
> > > +                     lru_set_gen_flags(&new_flags, *new_gen);
> >
> > I see that when folio_inc_lru_refs() sets gen, it checks
> > `if (gen != old_gen)`, a similar check may be needed here as well.
> >
> > > +                     lru_set_refs_flags(&new_flags, min(refs, LRU_REFS_PROTECTED));
> >
> > The old refs may also already be equal to LRU_REFS_PROTECTED, do we need
> > to check that as well?
> >
> > But I also looked at the implementation code for
> > lru_set_gen_flags()/lru_set_refs_flags(), which are simple clear/set
> > operations, so I'm wondering whether the check is really necessary?
>
> I tend not to bloat the code too much for too trivial optimizations..,
> aging produces new gen, so a next aging is very likely to have to
> promote privous folios IMO :-)
>

Yes, that's my thinking too. Trivial optimizations are not necessary and
instead make the code more complex.

In folio_inc_lru_refs() sets gen, removing checks `if (gen != old_gen)`
that as well would be better. It avoids someone else later being
confused like I was.

> >
> > > +             } else {
> > > +                     ret = -1;
> > > +                     lru_set_refs_flags(&new_flags, min(refs, LRU_REFS_MAX));
> > > +             }
> > > +             if (new_flags == old_flags)
> > > +                     break;
> > > +     } while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));
> > > +
> > > +     return ret;
> > > +}
> > > +
> > > +/**
> > > + * folio_inc_lru_refs_isolated - Update the folio's LRU refs
> > > + * @folio: The folio.
> > > + * @vma_flags: The flags of all the VMAs that referenced the folio.
> > > + *
> > > + * Similar to folio_inc_lru_refs(), but the folio is isolated.  Only used
> > > + * on mapped folios upon the final eviction RMAP walk. Since the folio is
> > > + * isolated, folio promotion needs to be done by the caller.
> > > + *
> > > + * Return: true if the caller should activate the folio, false to put it
> > > + * back in an older gen and wait for a second chance.
> > > + */
> > > +static bool folio_inc_lru_refs_isolated(struct folio *folio, const vma_flags_t *vma_flags)
> > > +{
> > > +     unsigned long new_flags, old_flags = READ_ONCE(*folio_flags(folio, 0));
> > > +     unsigned int refs;
> > > +
> > > +     do {
> > > +             new_flags = old_flags;
> > > +             refs = lru_get_refs_flags(old_flags) + 1;
> > > +             lru_set_refs_flags(&new_flags, min(refs, LRU_REFS_PROTECTED));
> >
> > When the old refs already be equal to LRU_REFS_PROTECTED, the following
> > checks may also be needed.
> >
> >                 if (new_flags == old_flags)
> >                         break;
>
> Same here I'm not sure if this is likely, folio_inc_lru_refs may hit
> folio in newest gen with max refs frequently, while here we are
> evicting cold folios.
>
> >
> > > +     } while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));
>
> But I think we really need to have a variant of try_cmpxchg later, to
> skip the barrier when the old equals the new, speculatively.

Looks good to me. Thanks!

>
> Anyway, really thank you for the careful review!
>

--
Cheers,
Vernon

