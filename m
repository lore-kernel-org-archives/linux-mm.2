Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DBE65606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 18:14:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FygQzmGU
Received: by kanga.kvack.org (Postfix)
	id 065BF6B065A; Wed,  2 Dec 2026 13:14:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 016806B065C; Wed,  2 Dec 2026 13:14:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E47656B065D; Wed,  2 Dec 2026 13:14:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 69D5C6B065A
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 13:14:11 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id E8B4212041E
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 18:14:10 +0000 (UTC)
X-FDA: 85499842260.23.4FF41A9
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	by imf29.hostedemail.com (Postfix) with ESMTP id 22E4B120006
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 18:14:08 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=FygQzmGU;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf29.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.210.181 as permitted sender) smtp.mailfrom=ryncsn@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796235249;
	b=cbMoc8w0IdiTuUQTB9XSJdTYND28++W3TnPbefdPwphWIXxgvkhodPH51RIz5RhG5v/DUm
	IvSNR6S06aaz/ZzfJIxD9BSipxUGTIqVEPM28Spoz2TryfMUaSWnw6P8MC3xITm9UbSFKf
	X2qPR8FUTqxLoJVQqRn+/upxRvR0M6s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796235249;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NorFQgkTV5u7CXrdpBQ/58KLJzh+XTgDBs7pawBMabQ=;
	b=UUoY3GT2Ob7UY1a3j4rqVp5sZjOTfwS3JYI71F9oXgXEWvdi1rsEnnGFw3bXHJn3k2vZbU
	zVFkc7YcLZPxrHAXl9ZVVODt7aPGUOgh32D6Z7FTCNkIzMpJ55Ng81FpO3CMsV5njFOoIy
	EzoQbYtLTcMa64wH4UT95R17IZGmjGo=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=FygQzmGU;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf29.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.210.181 as permitted sender) smtp.mailfrom=ryncsn@gmail.com
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8a0880a46e7so69007b3a.1
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 10:14:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796235248; x=1796840048; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NorFQgkTV5u7CXrdpBQ/58KLJzh+XTgDBs7pawBMabQ=;
        b=FygQzmGU+Sp+Q9UDmjFN2WXc2UB8Izq3GiyegmwuNLXmYT7wKSNt4J32KUNxWPMkgp
         6yLKqETH3DKcSHz732+o2lTQgUoInhlxW4o9NVtMEA98QFLuQ9q29U1PefVfudtgN3hd
         jcNw+xCRx25u2TsKzL8I15DWrVPwoJh/YQUZx7lqkshviCV9p3CYcjmekTqWapwlwV3d
         r3z9/a5FeQb869HylX0JUWDMy6zmDQCGwUeCEoNk5FxVO30extKO8qYEab20zg6Z9mWN
         tJqYd8S2Oswemut/oaeEC45XF3GSlweYzR59k75uau76g03LBXtUMbthjUqanXXlGgNc
         jt4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796235248; x=1796840048;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NorFQgkTV5u7CXrdpBQ/58KLJzh+XTgDBs7pawBMabQ=;
        b=Gga8+sD8qdw94rPsETnSuDPw/MKftCMtJUe95U6Xf6qfNX0vdaJfdx4895wATPVRpt
         Kd989gf39l/WM7Y2lEQaHxA4J1r5ENiudLfWkEpcRaTHFw2Ci03FtqtMvt9h0wQBifNh
         wkGaPwPnUBuro5m3gABwt66doWI+7L94I0zO3W1vYiGLreB7CjlxT25u/jAkTr77V+IW
         b8D20MAzCQJ0rZ8Mx1Mekojh2TR387RYBGjrFGbL+723COfNVmJbg/PGhghxSGDE7sNi
         le+x5h82M7inlvwxza6xWWouQOiy1whEGa0300qp50Ikx4su12wYi9xVjT41/tgxgrm7
         FmSw==
X-Forwarded-Encrypted: i=1; AL+hErFCfBlQzTE1ur6Esep9G1uR4J4PjKDFcLKatXb5QJGxXp1i3DIMPnRTePfLBh82ySnnCazkWL0OKg==@kvack.org
X-Gm-Message-State: APuU4Z8kKQjhY0SB5dNFcDt+f9JxPxR0fV+3CWV/UQ6xIrxt1jvnOIPA
	uZM8xzqf0Z0nf2wG/crf0HXF1Ggj+bsxPszC3q/PrmZWR/G8bzc9EvhV
X-Gm-Gg: AZFdTZeNs2fZgbJm1aNXPl2BH+017k1bNfKi6/ay132OCBLObkfdMkaNfBHke+rmHow
	hSNXU6BLEdDHrBqXUf9LBPr+yp6x1hTE3I5feFJgKLuO4GAeKdg5QNhksnPae520Lkhb6SuLqA7
	998o7oAYx8jeVukftAh9ZF5pvoHKPcBCcFsejWMlOPsy3QycKJffIGjdUr4johCAhA1nFKl6mM1
	LtYDxoO9g7MYfSS/ZCvA1/RWkoT7zT2E/E6OKu25v0Txi1YuHWTQz+fmnz+wmYdky0yXb222tG3
	v7ucV1FlGsVv4QW1uSAfpHPcuKLL3CJR2Kr+Gmc71+0WxWSLjhOsaJm5WlDNRAWb247gMEKJGHM
	o8SsZRWhn8z9TmFWx3r4VexjeMSA6YRY/yrJm1eyx4WIuQ00NFeBu3ad+V0Cqog5AhqwlHV5R+i
	01vNxCoOSsKl8ypBccZ7WEQoY/Ro0rRI/fi4kjCearWNGfSy0QOi88igepjNkRoNVHU7rgB1x7i
	nhsagiqGidyXTfTcmAAXdBrG4ZaXwuWDekcMNoPEo7r50reX0n5F03OPuUPTJjuJ6sH36bQqzMb
	NwkMBFda7uK0TRSB+KPmwx/Mq5o1QKVigZZhOdHvRH5WIf3AtMXErpZccGQ5a1MFU2Tl
X-Received: by 2002:a05:6a00:3d04:b0:8a0:adf:cc11 with SMTP id d2e1a72fcca58-8c7de586f85mr30589899b3a.41.1796235247748;
        Wed, 02 Dec 2026 10:14:07 -0800 (PST)
Received: from KASONG-MC4 ([101.32.222.185])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45756sm22490336b3a.27.2026.12.02.10.13.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 10:14:07 -0800 (PST)
Date: Thu, 3 Dec 2026 02:13:51 +0800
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
Subject: Re: [PATCH v7 17/19] mm/mglru: make PG_workingset helpers work based
 on folio LRU refs
Message-ID: <axBUhDdR2T99ILo5@KASONG-MC4>
References: <20261202-mglru-fg-v7-0-5965a96d86d0@tencent.com>
 <20261202-mglru-fg-v7-17-5965a96d86d0@tencent.com>
 <sashiko-outbox-244214@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-244214@kernel.org>
X-Stat-Signature: psrra81uc6z9ombeuc77m4n8qtm1jeuo
X-Rspamd-Queue-Id: 22E4B120006
X-Rspam-User:
X-Rspamd-Server: rspam04
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796235248-403209
X-HE-Meta: U2FsdGVkX19HEu757mHmswfdLQxRC1en5KY1GcmKHbXJ+t7wlPSUNGc7k5k9vJPd0kpQezZU4BKC8NYNG/Nhrk2/QUi5krjVOssmr2hac4d1tGd9PRxwluIKOAvEdDIy4IjFuHeh56pIMFBu0jlVweuWfMD+yyq7Td/rvldixwjZZj+AHUCepwcGklihF+gPR1VcWJ6mV4ldYnL0Wg+izV3D7YaoBtUpWnFfRID4lSSwJ3YrdhezYpbZDqyukvidrLVDUCenfOqLI/OSYEZPBoQGvyJD4EOdWPpJb/swyOkolPmddmeMCWXDkfvLn9qij0JT2CZlYPH8PHT46LPuFnlxMykBHSdwIhBo76CT9H/fgGdrwXvEAZ62OISiMuVHNlNcIlto1mSB/rAdjwoilByY07bxALxuP6TmMpoXBG2El9VslJ8y8non1+LjsuT+9AlhGA9bpzKQBWC7uFGVj6Xm3XRI7GSNq9fe7D9skT6S10Qu2Vp3kL0sPpmbwsd2liww1okKKWTgloV18yZgrknAz4MYDS5VoGS7XzSCKrcTTXGkXSsHdZZWVQ0OVaeqdP7lEznaxa+cfX/lI7AUs4IWdkBlQQyMb7tXSmSj0CHSX/S6zJyDskNv8z/15PCrxBjPsVTzmi4mnCVKcqv9FMo2+cthdyeR/YBv0hm3/RWnb02BZs7rIMYjUoHshKuwSnBkGXCE9cMBHoe8S+Kj91nCoFezOTy76VYxR/WK/AGoQCcYBGKB+cbj+rKzEu0+3sk4q+KBj2qXFdoDgQVMOlYpVlUpj+SV5QWHef3/wxcQ2IG6UsWsfD6QtNzesWDjiFwX6OfUAFaEHIp+t2jBXtMw1td9yltzn7c3LAPkgUrOcz4bblu5XrjWq/Qr0RRyTP01MY2fic6MTLrSZD1K9szDbBSMa6oJvwJPFzrwNLmjkdRKYxRkG8jYx71461JARYVy3qChIJ/gg9bjRGd
 2aslS1l4
 idiZReXQUCFzWH4R4Z55sPOxwUhBqSz/ropq5bCutt/IxWoiG+yvzd/OnhPmgC/lYIn5cZRFy0x60OaIkmHnToQXl9/9w54bm4jmxleto80/9c/7zdFva9E+wXCP6qLsFHlOfpeijyXHbLwKoomNIjYsaC1LNbGKUPS0AoL05Frejq+WnAM/GSWnE25BvXxOkPblvkso6XEACXXu5AGmyYSmuEUK/prNjR9ZiKOtQKOZEniYjVn2O25LlrG9PLXO2lDaToXY49Pkcd6+h1IPjJT1LYzKiL0meX7O1gAU1sJpu1An8Bb/9x8u59N9gASYkMWKyI/XkmRCZUSlhWI09dDqSkGc5ml9+HoVksmYTByCRvUQO0N9fGGpvmtb1p4nkSDelbrlxVMcYgiLyba/faid29OF4wIzKHv0Ov9VY1SsnwYdzBvvC+uw98UPUYk1SZyCknjdc1IhICpBTDuzeLiHqaO4us5ISgjQu3LtMPj8PlJudrmaC7QxFIQgqrKG20gMUtROSoCvY6BO/8+Tk5MheGn/5dM0nWj/5k5bd63ORXBLYX2RQH4KN5xG+F1o7fwBU50Nv2LPi5bLdmjgfl+yRfN512NbH8m3KgJYm4+KzrxgAICVcJhlDkaubQxEZ8eetFNOAmo4IN9oPH+mLTnkJmEuqpwrxZkVW3jtwSXKSOAn+qLlvqUkiXAQFXzkP4aGr0dmVVmW51/Ozii1VEz09HSbD42Tw4IehA5BsnYv2b16DJXBsBFmYRt367QSqjGTAxQmCWhnrXwkduLtb5ofw4AMbw/Yf3rrvrKX4d/iWjNBJpOenRuCzh+UsBABCb+mM
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 08:35:26PM +0800, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm/mglru: race in madvise_cold_prep_folio() calling
>   folio_set_workingset()
> --
> 
> commit e2fb2c7a825775390cc63d4b84ea016b798c9ab7
> Author: Kairui Song <kasong@tencent.com>
> 
> mm/mglru: make PG_workingset helpers work based on folio LRU refs
> 
> This commit replaces the page-flag generated workingset helpers with inline
> helpers in mm_inline.h so folio_test_workingset() checks the folio LRU refs
> count and folio_set_workingset() warns if called on a folio on an MGLRU
> generation list.
> 
> > diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
> > index 65bf16503b8bd..4dac237f5f57a 100644
> > --- a/include/linux/mm_inline.h
> > +++ b/include/linux/mm_inline.h
> [ ... ]
> > @@ -559,6 +574,21 @@ static inline void folio_clear_lru_refs(struct folio *folio)
> >  		folio_clear_referenced(folio);
> >  }
> >  
> > +/*
> > + * For the classical LRU or isolated folios only: with MGLRU the PG_workingset
> > + * bit is part of the folio refs count maintained by folio_inc_lru_refs(),
> > + * a raw set would corrupt it.  The warning below catches folios still on a
> > + * gen list, the classical paths in the switching window only see off-list ones.
> > + */
> > +static __always_inline void folio_set_workingset(struct folio *folio)
> > +{
> > +	unsigned long flags;
> > +
> > +	flags = set_mask_bits(folio_flags(folio, 0), BIT(PG_workingset),
> > +			      BIT(PG_workingset));
> > +	VM_WARN_ON_ONCE(lru_get_gen_flags(flags) != -1);
> > +}
> > +
> >  static __always_inline
> >  void lruvec_add_folio(struct lruvec *lruvec, struct folio *folio)
> >  {
> 
> [Severity: Medium]
> Can folio_set_workingset() race with lru_gen_change_state(true) when called
> from madvise_cold_prep_folio(), corrupting the MGLRU refs count and
> triggering this warning?
> 
> Unlike shrink_active_list() and workingset_refault(), which operate on
> isolated folios, madvise_cold_or_pageout_pte_range() calls
> madvise_cold_prep_folio() on a mapped on-LRU folio while holding only the
> page table lock:
> 
> mm/madvise.c:madvise_cold_prep_folio() {
> 	if (!lru_gen_enabled()) {
> 		folio_clear_lru_refs(folio);
> 		if (folio_test_active(folio))
> 			folio_set_workingset(folio);
> 	} else {
> ...
> }
> 
> If MGLRU is enabled concurrently via /sys/kernel/mm/lru_gen/enabled,
> fill_evictable() can move the folio onto a generation list between
> folio_test_active() and folio_set_workingset():
> 
> CPU0                                  CPU1
> madvise_cold_prep_folio(folio)
>   !lru_gen_enabled() -> true
>   folio_clear_lru_refs(folio)
>   folio_test_active(folio) -> true
>                                       lru_gen_change_state(true)
>                                         static_branch_enable(&lru_gen_caps[...])
>                                         fill_evictable(lruvec)
>                                           lru_gen_add_folio(lruvec, folio, ...)
>                                             /* clears PG_active, sets gen */
>   folio_set_workingset(folio)
>     set_mask_bits(..., BIT(PG_workingset))
>     VM_WARN_ON_ONCE(gen != -1)  <-- warns and mutates MGLRU refs on-list
> 
> Because set_mask_bits() unconditionally sets BIT(PG_workingset), it
> modifies bit 1 of the MGLRU refs encoding while the folio is on a
> generation list.  With the per-folio active/inactive accounting in commit
> "mm/mglru: folio LRU refs based active/inactive number accounting", if the
> folio reached refs == 1 before folio_set_workingset() ran, setting
> BIT(PG_workingset) bumps refs to 3 (LRU_REFS_ACTIVATED) without updating
> the active/inactive LRU size counters, causing permanent NR_ACTIVE and
> NR_INACTIVE counter drift.

My bad, sorry about this. I got it right from v1 - v6, but while doing
rebase in v7 I missed it. We just need to squash this here:

diff --git a/mm/madvise.c b/mm/madvise.c
index c6c2e8189f4b..7603d56a94fc 100644
--- a/mm/madvise.c
+++ b/mm/madvise.c
@@ -371,7 +371,7 @@ static void madvise_cold_prep_folio(struct folio *folio)
        if (!lru_gen_enabled()) {
                folio_clear_lru_refs(folio);
                if (folio_test_active(folio))
-                       folio_set_workingset(folio);
+                       folio_set_lru_refs(folio, LRU_REFS_WORKINGSET);
        } else {
                folio_test_clear_young(folio);
        }

> 
> -- 

In the next commit there will be a conflict, isn't hard to solve, the
diff in next commit for this part will be (just rename folio_set_lru_refs
to __folio_set_lru_refs):

diff --git a/mm/madvise.c b/mm/madvise.c
index 7603d56a94fc..a4a4df9f627c 100644
--- a/mm/madvise.c
+++ b/mm/madvise.c
@@ -371,7 +371,7 @@ static void madvise_cold_prep_folio(struct folio *folio)
        if (!lru_gen_enabled()) {
                folio_clear_lru_refs(folio);
                if (folio_test_active(folio))
-                       folio_set_lru_refs(folio, LRU_REFS_WORKINGSET);
+                       __folio_set_lru_refs(folio, LRU_REFS_WORKINGSET);
        } else {
                folio_test_clear_young(folio);
        }

---

Hi Andrew, do you think you can help update this part? Or I can send a v8
later to cover this.

