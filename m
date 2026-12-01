Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 960D3606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 20:31:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gx2yZf7y
Received: by kanga.kvack.org (Postfix)
	id A58496B0676; Tue,  1 Dec 2026 15:31:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A2F906B0677; Tue,  1 Dec 2026 15:31:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9453F6B067C; Tue,  1 Dec 2026 15:31:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 6D4756B0676
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:31:21 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 06EDB161009
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:31:20 +0000 (UTC)
X-FDA: 85496559162.08.5CFC603
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id 41DEB140003
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:31:19 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Gx2yZf7y;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796157079;
	b=pjWZJU57D9sfi8WBDcSjXwTf1LpXDTz2OKqafpO1Zg1VI7zQHfXjZ/XX7iobf9RzYrVcBm
	WVM/Rd1/6iKM4sheLsYLHo8ZYUnEX3EiyQts36qE8DaVZbOwPGJZs5YqyKK5LFPGOGTZKK
	32cy//YbzlUGtwQtyb4KE7gQQjzQRb0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796157079;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3BZDjM5CE4AsvtGdq7qqp9VaLDh/hgjcMJHDvHFNsM8=;
	b=pkr5UzD+vvVakeVM+KmYkXsFlaSMCBpscu8uslpPq/A6YAiaeNz9gkhItCG18iyKvZMtxL
	b/vzMbgyBiC0Eo04SrA6yr7YMru/SruwmGB4tcgJvGCaYk7Ie18+gYsTPgbn5pyHxlqjVi
	r4smCQK3MKtkjmfGl1r7TEUlz5SjGCc=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Gx2yZf7y;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 79DA041336;
	Tue,  1 Dec 2026 20:31:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28B881F00893;
	Tue,  1 Dec 2026 20:31:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796157077;
	bh=3BZDjM5CE4AsvtGdq7qqp9VaLDh/hgjcMJHDvHFNsM8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Gx2yZf7y+8yHpaGYjguk+BpMVWx/qJIyPCrV/Y5n3go7Y7lV/GmlAeWYU38JqfJ4r
	 tE1j55EsbqVRRbo3WGj1AjhaLDF9YNceVjIJWCwpm0/MTRjd0p6eJ38EpG6vdbIMxX
	 hO5Jql3DWc/zlpbSyOxOpOPjdWWjSA28JQRlBG2Ode0XWONTgjVtFBXbiPUIEDTdlC
	 HNduxpSJWNqsCO6Tg1KyejnZwqiSdx1/ijq+as8lssofCtKvKSbpyojp2mlU+LpBsO
	 bWJcveWqiCXV3pR88HosptW7yBkeXYCCEXlXdNYknSAEFY2luvDB1Fwjl4I6vuWYy7
	 Smd1BhpJgu81w==
Message-ID: <sashiko-outbox-244206@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 14/19] mm/madvise: adapt for LRU refs based
 operations for MGLRU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kairui Song" <kasong@tencent.com>, linux-mm@kvack.org
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Johannes Weiner" <hannes@cmpxchg.org>, "Muchun
 Song" <muchun.song@linux.dev>, "Qi Zheng" <qi.zheng@linux.dev>, "Ying Huang" <ying.huang@linux.alibaba.com>, "Chris
 Li" <chrisl@kernel.org>, "Baoquan He" <baoquan.he@linux.dev>, "Nico Pache" <nico.pache@linux.dev>, "Usama
 Arif" <usama.arif@linux.dev>, "Michal Hocko" <mhocko@kernel.org>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, "David
 Hildenbrand" <david@kernel.org>, "Lorenzo Stoakes" <ljs@kernel.org>, "Liam
 R. Howlett" <liam@infradead.org>, "Barry Song" <baohua@kernel.org>, "Axel
 Rasmussen" <axelrasmussen@google.com>, "Yuanchu Xie" <yuanchu@google.com>, "Wei
 Xu" <weixugc@google.com>, "Vlastimil Babka" <vbabka@kernel.org>, "Suren
 Baghdasaryan" <surenb@google.com>, "Nhat Pham" <nphamcs@gmail.com>, "Youngjun
 Park" <youngjun.park@lge.com>, "Zi Yan" <ziy@nvidia.com>, "Gregory Price" <gourry@gourry.net>,
 =?utf-8?b?TWF0dGhldyBXaWxjb3ggKE9yYWNsZSk=?= <willy@infradead.org>, "Baolin
 Wang" <baolin.wang@linux.alibaba.com>, "Ryan Roberts" <ryan.roberts@arm.com>, "Dev
 Jain" <dev.jain@arm.com>, "Lance Yang" <lance.yang@linux.dev>, "Hugh
 Dickins" <hughd@google.com>, "SJ Park" <sj@kernel.org>, "David Rientjes" <rientjes@google.com>, "Yu
 Zhao" <yuzhao@google.com>, "Vernon Yang" <vernon2gm@gmail.com>, "Zicheng
 Wang" <wangzicheng@honor.com>, "Tal Zussman" <tz2294@columbia.edu>, "Kairui
 Song" <ryncsn@gmail.com>, "Xiang Liu" <liuxiang.277@bytedance.com>, "Ehab
 Ababneh" <ehab.ababneh@intel.com>, "Zhao Zhenzhuo" <zhaozhengzhuo@uniontech.com>, "Lian
 Wang" <lianux.mm@gmail.com>, "Joanne Koong" <joannelkoong@gmail.com>, "Kunwu
 Chan" <kunwu.chan@gmail.com>, "Hui Zhu" <hui.zhu@linux.dev>, "Maxim
 Muzafarov" <maxmuzaf@gmail.com>, "Tianyi Chen" <hi@tychen.cc>, damon@lists.linux.dev, "Ridong
 Chen" <ridong.chen@linux.dev>, tj@kernel.org, mkoutny@suse.com
In-Reply-To: <20261202-mglru-fg-v7-14-5965a96d86d0@tencent.com>
References: <20261202-mglru-fg-v7-0-5965a96d86d0@tencent.com>
 <20261202-mglru-fg-v7-14-5965a96d86d0@tencent.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 20:31:15 +0000
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 41DEB140003
X-Stat-Signature: oeatc9gfghzow7wc8p4nykroih3tx8qa
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796157079-366000
X-HE-Meta: U2FsdGVkX18uvBzkPwJTaIP2T7f/wcyMCqRJGD8TPCmLq3eqil/97iffjcw/0t+m3KR3AN3c8VTWVmIF0tYlr45SE2ffY383GH+J66WKmTUClBqs8QuLA1LzmoAr7VOK1J96k7Cb7Pc4sgm8NoaI9J/yw2VVkFD3yqBSQNhlbM25g4etLr7P1dJgc4oxcP33k8uLPuBQ0O1n1kfRyndqTB9Qfwf3aI0DyiKaL0PE8xxowXWu9rf0NpXvZKV/lEsJt1YaT/j0TLf0pFKs7Hm54l6YVedsfMv7BTN0m2YvOys4FawBvDDoKYkzVd+yL8+3ScVBuPGgHs6QrX+JWLYDkY/knlYH/SJPsH2eL+3IU4+DVK6Xy9f9yvwD9jWZXfkz5/38uuJw7bFppm/hB1K6UXwI6tm+31i7WuiwOw/R4KXkxTfTCFAjAeLS77rc2sqCeUUjwWFks68MHXs2Fyv0TUoeyikP7mjYMlmvmHS+PoHZjJpRcawhY0akEpIt2rsU3vxYTRm1O/B2PR2GaWvcwstZmNDKeYEkJdBM67iT3Kd6Y/Km9GvhrrkB8Z95DX9KLfxv0Yv+xB3X7DtSlVWbHwXv950HRwD8hyX7MQ2tfIPllElYfDtNe/WzFf9YDS3x/uSCQdgmZduOVmx2Fd3FjyO/34v/O4QlTmchJvAxj6Jy2fun2BNymWxyUs57yj9dPO8ZxY5RBNnJ8ZDo+aLK+LsKKqEuIGimph19qzgG+gG/X+X8kyRk9/WmYSSF58z4PURgvSHgp3iB8HQyc2rLfeQ3JS44/mgyNri3IlPBZ6K69XsXLgM/eY0UF2hMIAHKyoCDgEqv7E3Ipf5OyxELIkHv3tFINI3Kna5gbxRvWIhZveTZsU9Ch4Bguknq3aLi1KMqsJ4kfu83H0NmwrayTviDE/HVNbEpWK1EST9TiZeJhGi3YqBuON6nP197LAwnuov14n4LZTOcRjoIsC/
 qVKSPAub
 KupDz3cXoaGN8ZaWe0QtNjmtZzKcYgYbPwkkobXkhytC2M8JS+MGrRtgW92F2H3slz6fhQBM8egjbzvJUtZ9JzIKCHeFN+k+fEK/2fRWREzjTALCkknViBlgk+BOxGylnFzEMn8zucxnEBS/NSxWumN8v8oc5JNz539zpvSgLLj2d+iTHFJLk0EfKL3eBTXpqlHNn4c80TJm5PvVbLLx5zBD3hkn1spDHW955IVHceLHEwj+RuyBYZk1JyFCO4RpsAwJeGGRy01tbDQuSyjgbtU76x8HwYJWn5wFHC0FeiVBJ/Hc5iHQf/9h6CsWUOhwOpNOQ+UGA4QpJupwlx2J93cm4oucxGo+A+1sBL8qPUkpSLNCmIO8C+Gz3Ha6FD0M08iUYVZBSQr3RFsm+w+UOTOBTsNwImgwRevEoKExGZl8x3kRMbpjHyHC7hL5oL72dBy9IhhTvFonfWJfelhwwK0zohdhA4djv/JsT9UGhIWV2zcSiuykTzBfMCyifh0wL46Huy3xvm9Wlk7NbPZ9m2sf+QDafLyMRfVwM68NW0GUk/U7DU2l+U/1fDnliM/Yrcq2vshR01jS8TvAtgroyjUMBgmfTM1Haxwy1F99ow90/rV3bFDOujJwZrR7gSGCMHyW3fml96lM6UporTgAWxE1yDgvDxC+yIkPNUYU7hUf6+lOPzfnJmQuA/oKtSVqCnMHauivOizxxzesKb2iEjRivRG/YqKE4sq5ZSZMgpSjFW2aqu497Akw5VG09ytWVN1+RJZksRU4tyDTvTvKdsw/CVsn0ziiFQjDMUCBgrF9V90tgDnN0q/D1jdHZMm138o3LM5ZX/7eNEKHK3LWcK86dx50IeZmiFc8T+onctqyj4UIT9yJvhJhABg/PAaavHx5RTB0wLms+KAcuo3BN5BpPZ1gKSuOApJnjWOCXACW1z/4XqWaq2GFUNJVKJRkUggFH
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm/madvise: open-coded LRU and MGLRU ref manipulation in
  mm/madvise.c
--

commit afb8e93f4729e4e9ddecb1a2901862b67ca1c853
Author: Kairui Song <kasong@tencent.com>

mm/madvise: adapt for LRU refs based operations for MGLRU

This commit introduces madvise_cold_prep_folio() and
madvise_pageout_prep_folio() in mm/madvise.c so that MADV_COLD and
MADV_PAGEOUT update folio LRU reference counts and workingset state
appropriately for both classical LRU and MGLRU.

> diff --git a/mm/madvise.c b/mm/madvise.c
> index 66600e82605c2..c6c2e8189f4b1 100644
> --- a/mm/madvise.c
> +++ b/mm/madvise.c
> @@ -359,6 +359,38 @@ static inline int madvise_folio_pte_batch(unsigned l=
ong addr, unsigned long end,
>  				     FPB_MERGE_YOUNG_DIRTY);
>  }
> =20
> +static void madvise_cold_prep_folio(struct folio *folio)
> +{
> +	/*
> +	 * For the active/inactive LRU, a folio demoted out of the active
> +	 * list should have PG_workingset so its refault is still accounted
> +	 * as a workingset refault, and the referenced bit always needs to
> +	 * be cleared even for inactive folios. For MGLRU, MADV_COLD clears
> +	 * refs in folio_deactivate(); MADV_PAGEOUT handles refs after isolatio=
n.
> +	 */
> +	if (!lru_gen_enabled()) {
> +		folio_clear_lru_refs(folio);
> +		if (folio_test_active(folio))
> +			folio_set_workingset(folio);
> +	} else {
> +		folio_test_clear_young(folio);
> +	}
> +}
> +
> +static void madvise_pageout_prep_folio(struct folio *folio)
> +{
> +	unsigned int refs =3D folio_lru_refs(folio);
> +
> +	/*
> +	 * For MGLRU, clear refs below LRU_REFS_WORKINGSET and cap
> +	 * the rest at it: MADV suggests the folio is cold, so the eviction sha=
dow
> +	 * should not record its hotness in the high tier counters, but
> +	 * the workingset classification is preserved for PSI.
> +	 */
> +	if (lru_gen_enabled())
> +		folio_set_lru_refs(folio, refs >=3D LRU_REFS_WORKINGSET ? LRU_REFS_WOR=
KINGSET : 0);
> +}

[Severity: Low]
As reported by David Hildenbrand (Arm) on v6 [1], can the LRU and MGLRU
reference, workingset, and young state handling in
madvise_cold_prep_folio() and madvise_pageout_prep_folio() be moved into
folio or reclaim helpers so mm/madvise.c does not have to branch on
lru_gen_enabled() and manipulate LRU internals directly?

[1] https://lore.kernel.org/r/fe08f69a-0e62-4e4c-b87f-d4f3f9fb2a0b@kernel.o=
rg

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202-mglru-fg-v=
7-0-5965a96d86d0@tencent.com?part=3D14

