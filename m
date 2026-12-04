Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D6B06606A32C
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 16:47:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O3c1gy0C
Received: by kanga.kvack.org (Postfix)
	id DA5B56B05B1; Fri,  4 Dec 2026 11:47:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D56B96B05B2; Fri,  4 Dec 2026 11:47:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C44866B05B3; Fri,  4 Dec 2026 11:47:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8D0646B05B1
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:47:00 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 2642180516
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 16:47:00 +0000 (UTC)
X-FDA: 85506880200.25.E5A6888
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	by imf30.hostedemail.com (Postfix) with ESMTP id 4867780012
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 16:46:58 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=O3c1gy0C;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf30.hostedemail.com: domain of ryncsn@gmail.com designates 74.125.82.41 as permitted sender) smtp.mailfrom=ryncsn@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796402818;
	b=xx5Kiyy20ca2bxPq4WBfp94hJHERxI0pp0Q0uuMpCMJXxho/eyIHJsNCdkH9DRLkbPEEJ2
	Jk5kldzq3Uf1Vs6eq/1sKm8sHZcckyTI6vj/E5wV92MmxuDZWICTGQAEArx15vr7ea1shl
	0mO+89jZvVFvsdfevI54dm64lzBw5Oc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796402818;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=y0iOpfDBwV49ciM7uSHt0gvJLAEdMuTW+CoaK+amzBM=;
	b=UCgLcKanD1nJ/14fv0AUhsiG8/L4d+I0Tl+4cub3EkrfLvyidkkLpSI+qW1ev40kpgp4M1
	L7kDH028cyI7Zaz8BM8lcPzpTAJvieCO64Kc9Pjy2dWqw7rbnwuZRIyMvVftN7hyxfefsJ
	ufQ6sRJtuUaK44NPfAvNkjvMT8a9VjA=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=O3c1gy0C;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf30.hostedemail.com: domain of ryncsn@gmail.com designates 74.125.82.41 as permitted sender) smtp.mailfrom=ryncsn@gmail.com
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b59dfe466bso1740367c88.1
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 08:46:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796402817; x=1797007617; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=y0iOpfDBwV49ciM7uSHt0gvJLAEdMuTW+CoaK+amzBM=;
        b=O3c1gy0CF8SoRTYFYJTrRytbYUc+UEAGOLKpOCAmjnECNFS03lMia4ZmywgLC4K5tU
         P1vz8mkDQH76V6AbqKmWG3BF/sNGAJuUf1mVyq4RrBMCFPhnYh9Ki7SBMeG7/OQe8Dp9
         E7IpEtM/QwyeEFcmNF4kDH+7fcmQrCFmRAVsPFGU3hHXJ2qHdjCder6WtXyzJqwxm3IT
         zWU7QM8MmzC0yLXlzI6gxuXsFouGNfpjP68bPkHULTuXG5dfRw3zw9DG/zVaWMf4L8Ec
         Sna0vn5TSDgU04vLWZcD600xSoMGNoIB0KssQxaXwmeSDojJQHwqSxd1hjw4UB2raOm+
         feQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796402817; x=1797007617;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y0iOpfDBwV49ciM7uSHt0gvJLAEdMuTW+CoaK+amzBM=;
        b=pg9WkQBZxtFBOxdY34sUOItaVGbRy6zfPbBKAGZt01dOegRjJWZFqzcAGwNLW93PSm
         TVT7YFHyYGY+3xo7QTKsLYREIgkObG8oKbe9XBe0ddbL1U595OOWJk9k8/WEhtr6/Frn
         SANGzU8qQ2g3/Df2wTk0GY1+oDo+hc+qT6u5lwDfR+LAT5VecYo2dyWk7VHS248XfPnh
         6evdPHaj/Nm8WanGkwiFZ03/6/TU8nG4PUGmTOfxmIDUaUsFxTZSejHbncMYLdaFpenv
         7BOco350Jn2g7BODcPQ+LD+eTbwYCoupqLlJm7MI2YCWZfUz/edexhqvDgfQoAxeTLSG
         nWYw==
X-Forwarded-Encrypted: i=1; AL+hErGVFQQjbR5XXTTFE0C2E1W6uBvv7YG2rJGEwEnYMaGtqNzXmXNbu1j8OzUgn8NvX5JFItnGKUeg6Q==@kvack.org
X-Gm-Message-State: APuU4Z86Qr4/2NgE/Z/vj/8U/iYkoRiaK+Zsd/bMVGNf/uQf+vwuRLcz
	259nkcCghYc+lVyBzWNF6tF3yT5jP4tsN8AQ2WmLglQoUKyN35irz7Kh
X-Gm-Gg: AZFdTZcRTPWqbn3eD8w7H1kVYMi12ufYibXwf9gTI3nIKuyNKV05VBSGJ7DVPtsaDdU
	L4sJjxiGxk2LY4SGglCPBMIzMfTjVCQL/9NXoWt2IDNpkl4d9Du0KlBLJ0GyEF/XKuVMgyOOSCW
	Z2cAklOH6nutMZA5vqWrGj+1Sm02xLUUI8UauBu2REvvDFPSOXK2SsyS7aGpQAzRQ4AAefCsckP
	CqhVgW/6Ld6NMXSsePQCgq7k2GwOkxiNBTgGmZqM5GpHVxXJhVmOksYLr94QIqci+OFLtaJZe8V
	GXtDnzdiE5ONDWSM2ci6Ct3zxX9iFTbO1eaX51V62PlP/uA/wOphh4NFSP8VuenNX6CKHcz9Tk8
	UA2JmiN8uRJ++bR5VbIpUY/ga7Sh9Mc+n1TObEgqXuv0ty+Q2pBtqIhY63HDmUfinZe1IvHfwj4
	LpkR3l/+OxncRu6LBEHQqzqy+G91Zz6vCoeZEx0UjTeY9x2GgD5h0B4AxgfbjsSKAoNb/y8dH5/
	fRH022iM3BlgyMmAPsBUif8+lF47Q5OMx9E5BJRWZY7fYGshxgvZsO64PKCl6UoTBy5XDK4X50N
	q1aO81tT3yccRTAD5y9XxzEwdiW+RRwva/mmmk36neK/mbmTnMYucnYtimQwfRVJtbrarw==
X-Received: by 2002:a05:7022:438d:b0:199:e38c:29a0 with SMTP id a92af1059eb24-1b5d7108db7mr3770860c88.31.1796402816786;
        Fri, 04 Dec 2026 08:46:56 -0800 (PST)
Received: from KASONG-MC4 ([101.32.222.185])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6487115sm8211723c88.15.2026.12.04.08.46.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:46:56 -0800 (PST)
Date: Sat, 5 Dec 2026 00:46:40 +0800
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
Subject: Re: [PATCH v8 14/19] mm/madvise: adapt for LRU refs based operations
 for MGLRU
Message-ID: <axLnpSLkjpuFBPzA@KASONG-MC4>
References: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
 <20261204-mglru-fg-v8-14-64f81c876c15@tencent.com>
 <sashiko-outbox-248681@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-248681@kernel.org>
X-Stat-Signature: o85e7aq146ffkykmy1usnktdcyte46k4
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 4867780012
X-Rspamd-Server: rspam07
X-HE-Tag: 1796402818-834138
X-HE-Meta: U2FsdGVkX180egqzmVIJUlOG556EmhHr01IhaomGgfFrkk8t9ibt7U+yfUeXxQYDBl4ZZ4sPLUvYfyMgJXfZvSxK/lfpV8EnP8I4klEyOJonTNocc86+WWa6z5MRsCDab+lmlT4Z8cTSYHMKn8S/i1kH3usdh4OADxtwMvEw3hh76ntJY5manxV6N1lHWCGsHKQ6AYjRHlO/SWIHS57YPFdmJN5nLuL607KBCLUYB8fZasZVIF4Jx6oEDVUfCHOtkqIiFBDPRaxzn2Aajzzgrp/J4U2O2nR8NyFvsViSpuj+Zxqq5Y5KruTsabyq/5o0gPNt3OS0cS8CvaeHVE95Aa1/7s6SkFvdmK6H8bAoAZWqc6M5v0g/zS9ejTCQaY42Z8iZcSo/SQz1RaANxZRBC1pbiUKLyQZ8FY5kfB4nzEAy+SdZwAVfQRI2hBbck4uW5D7s7eccu+VYj4JxA2EMzlAz3BR7mr1pZk9Ln4SlqwAgB4+/gLRITz6iAYTcRJVd9FSB8AnYTOgxD8omLDSa8QG+kUXYh9vcBGmlCSJiqYb6o1L2NSn+KpF15vOLSkVlFTd2DYMMuDSQL7jhdDc8+kRFur9/DpvSWrAK4j8EnWcsrRhRBkQx2Ih3ZTLd7rTtbIqUmPwlgSyE466BDj80YlWfBRLmRcx8v9Ky54kNdfC39j4iH1eM/amT9hcaGPnFFEb4v/vW6Xce6GJnGpop7qfwKowu4SoU8o82nSFd0/f0ss4y+FVL/Vuzg8lDEknbZVREs4IOT6M1YJyLLhMPP6k6sAj2ojXLOYjch/pMVOOfcP5SWsZTnmzvQ5tiSFSi9rtmPGP8M9tywIhcsFdtcctqpiKZh96fgiw09yfmCYuPzO1Z5a0XcyGBuTjAOpwRrKEXISYvDjNXPIq637v2wvw5HBfbc7BqwN905VFHQaWi80xIWLw88uaZ0OW8gppVsDyXWrXkCGO1jGFt8Pd
 n8kdPnGc
 cUgQfEBDm/HH2mwmlJL9Y14xMnIh9XypL0hYeLB/ODmvD2kBVBHz6Hv5w15KIZqXYrVbt3nv6Z/Pzpj2sKfTYAWqMtCnLUD28mMKXf94v1Y6VFZvsQO9zZ5J4RENCqA+Lo9Q0f7b59LGi8Lh2gQzWCZ7R7b6C8bRpLAMz+R0mjSHJ9dpze6vUkVOAIJSNrnNaiW+4ZiF5ehK7dIdxYU/EV27fSpU2cHZIBPd4N7BeoKDxuK2ju3m99SiUaSkzi1PGWd8hMd8L5ve3RtCGE01/R9s6S6UsLNpxKtptNQUJOyVtWBWJNFtOKWe1ZRDkTC/xsvlvK8588/ZvJVwnnX8z1IlhMmQizoPAgyUrnKQf1vkDqwOya5CIqZMRcNJ0Ls1QyZXF+EHEm+T5r4Fm8+Lo/Lw29+3Hg5mK6aRi7iwpLLjKghl4JTpVft+2cADG0ApFxzcvoUaTIcKPgUZI1LjKvI2KAY6eNKWmGl8qSuSJxLKSriTii//jLtPX12B3YLrJyNT/ApJhDB7r6eHEl0HSnfukWl3Ln+AX2igWlzOTCO+Cns3HqGCoYz8x7OxllPQxVni4SjrSaWMBUCWJ8u1D6JrvBEgXjtcOEalfcBfLlzUeImZndwiR88BB6FURFBzwL0v5aXcsJ5LQpyjfWwDAWCMhDnsZHbaZyCqf70GaSXIEDirQeHULf/A2VXwBRVcd8IGbqiCgeLgp9nJ5TFMYwBFUU1pIMHOyouAZVkN+qPHFT3qFwbgyVJ6A9Csbaf26mRVubXvTxSYDQSc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 09:20:52PM +0800, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mm/madvise: open-coded LRU and MGLRU ref manipulation in
>   mm/madvise.c
> --
> 
> commit fc7c744a30464213e9e1a5e43f610a1bb8e8a4d7
> Author: Kairui Song <kasong@tencent.com>
> 
> mm/madvise: adapt for LRU refs based operations for MGLRU
> 
> This commit adds madvise_cold_prep_folio() and madvise_pageout_prep_folio()
> to update folio young, workingset, and LRU reference state for both the
> active/inactive LRU and MGLRU during MADV_COLD and MADV_PAGEOUT.
> 
> > diff --git a/mm/madvise.c b/mm/madvise.c
> > index 227f1c759668c..28ffaf921e9f0 100644
> > --- a/mm/madvise.c
> > +++ b/mm/madvise.c
> > @@ -368,6 +368,38 @@ static inline int madvise_folio_pte_batch(unsigned long addr, unsigned long end,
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
> reference, workingset, and young state updates in
> madvise_cold_prep_folio() and madvise_pageout_prep_folio() be moved into
> folio or reclaim helpers?
> 
> Branching on lru_gen_enabled() and manipulating folio_lru_refs(),
> folio_set_lru_refs(), and LRU_REFS_WORKINGSET directly couples
> mm/madvise.c to MGLRU internals that otherwise stay inside LRU and
> reclaim code.

I already explained this part before twice, things will get cleaner
with further cleanup which need to touch more things later.

